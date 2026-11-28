# Flume 日志上报：原树方案 vs 现方案 对比与落地方案

> 对比对象
> - **原树（未升级）**：`D:\sszg_code\sszg_code`
> - **现树（OTP 27 升级版）**：`D:\SSZG\sszg_srv`
> - **实测环境**：`192.168.26.197`，zone `sszg_symlf_3225` / center `sszg_center_6`
>
> 本文只讨论 Flume / 日志上报，不涉及其他模块。

---

## 一、结论先行

**不用还原原树方案，也不用安装 Flume。**

你现在这套 HTTP 方案是**有意的重构，而且方向是对的**（原树的 Thrift 方案在你的内网环境根本跑不通）。当前唯一的故障是**少配了一个 URL**，以及**接收端（agenthost）没部署**。

三个事实决定了这个结论：

1. **原树方案依赖 sy 官方内网域名 `flume.cloudera.shiyuegame.com`，其中 `/opt/sszg_srv` 在当前 DNS 上解析到公网 `172.81.230.53`，但 VM 无外网出口（实测 `curl baidu` 失败），因此原实现必然连不上。** 还原它只会把 `econnrefused` 换成 `econnrefused/timeout`，问题不会解决。
2. **你的日志数据一条都没丢**：`log_file` 在写本地文件（今日 103 个文件 / 1.5 MB，内容完整 JSON），`log_proc` 有 dets 兜底（52 个 `log_*.dets` / 7.1 MB）。
3. **改造质量不错**：`log_flume.erl` 严格保持了与 `log_proc.erl` 的调用契约，`log_proc.erl` 的 MD5 与原树**完全一致**（`FD6C688D…`），说明改造没有侵入上游。

---

## 二、两套方案对比

### 2.1 原树：Thrift 直连 Flume

**文件**：`code/server/src/mod/log/log_flume.erl`（3,495 B / 96 行）

```erlang
-include("thrift_constants.hrl").
-include("flume_types.hrl").

%% 测试服
-define(log_flume_debug_host, "flume.game.shiyuegame.com").
-define(log_flume_debug_port, 60000).
%% 正式服
-define(log_flume_host, "flume.cloudera.shiyuegame.com").
-define(log_flume_port, 60000).

cfg() ->
    case sys_env:get(flume_host_group) of
        1 -> {?log_flume_host, ?log_flume_port, ...};      %% 国内
        2 -> {?log_flume_overseas_host, ...};              %% 海外
        _ -> {?log_flume_debug_host, ...}                  %% 测试
    end.

init() ->
    {H, P, H2, P2} = cfg(),
    case thrift_client_util:new(H, P, thrift_source_protocol_thrift,
                                [{protocol, compact}, {framed, true}, {connect_timeout, 10000}]) of
        {ok, C1} -> {ok, C1};
        _ -> thrift_client_util:new(H2, P2, ...)          %% 备用地址
    end.

submit(Client, Logs) ->
    Events = [#'ThriftFlumeEvent'{headers = #{"type" => Type},
                                  body = unicode:characters_to_binary(
                                           json:encode({struct, maps:to_list(Log)}))}
              || Log = #{"header_type" := Type} <- Logs],
    catch thrift_client:call(Client, appendBatch, [Events]).

submit(Logs) ->
    case init() of
        {ok, C0} -> submit(C0, Logs);
        Else -> Else
    end.

close(undefined) -> ok;
close(C0) -> thrift_client:close(C0).
```

**特征**：
- 协议：Thrift `compact` + `framed`
- 服务接口：`appendBatch/1`（`thrift_source_protocol_thrift`）
- 事件结构：`#'ThriftFlumeEvent'{headers = #{"type" => Type}, body = JSON二进制}`
- 地址：**硬编码常量**，靠 `flume_host_group` 在 1/2/其它 之间三选一
- 依赖：完整 Thrift 栈（28 个模块）+ `flume_types.hrl` / `thrift_*.hrl`

### 2.2 现树：HTTP POST JSON

**文件**：`Server/Business/src/mod/log/log_flume.erl`（153 行）

```erlang
%% 原实现：Thrift (compact+framed) 推官方 flume 服务器
%% 新实现：HTTP POST JSON 批量 → 本机 agenthost ingest 接口
%% 保持与 log_proc.erl 的调用契约完全一致（log_proc 零修改）

-define(DEF_REPORT_URL, "http://127.0.0.1:9090/api/logs/ingest").
-define(HTTP_TIMEOUT, 5000).

cfg() ->
    case sys_env:get(log_report_url) of
        undefined -> {ok, ?DEF_REPORT_URL};        %% ← 当前走的就是这条
        Url when is_list(Url) -> {ok, Url};
        Url when is_binary(Url) -> {ok, binary_to_list(Url)}
    end.

init() ->
    {ok, _} = application:ensure_all_started(inets),
    case cfg() of {ok, Url} -> {ok, Url}; Else -> Else end.

submit(Url, Logs) when is_list(Url), is_list(Logs), Logs =/= [] ->
    case http_post(Url, encode_batch(Logs)) of
        ok    -> {Url, {ok, 0}};
        error -> {error, closed}
    end;
submit(Url, []) -> {Url, {ok, 0}}.

http_post(Url, Body) ->
    case httpc:request(post, {Url, [], "application/json", Body},
                       [{timeout, ?HTTP_TIMEOUT}, {connect_timeout, 3000}], []) of
        {ok, {{_, 200, _}, _, _}} -> ok;
        ...
    end.
```

**特征**：
- 协议：**HTTP POST + JSON 数组**（`inets:httpc`）
- Client 概念 = **URL 字符串**（无连接状态，`close/1` 是 no-op）
- 地址：从 `env.cfg` 的 `log_report_url` 读，缺省 `127.0.0.1:9090`
- **额外能力**：每条日志注入 `node_srv_id` / `node_name` / `node_zone_id`（多节点汇聚区分来源）
- **不再依赖 Thrift**（但 thrift 源码/beam 仍在）

### 2.3 对照表

| 维度 | 原树 Thrift | 现树 HTTP |
|---|---|---|
| 传输 | Thrift compact+framed over TCP:60000 | HTTP POST JSON over :9090 |
| 接口 | `appendBatch/1` | `POST /api/logs/ingest` |
| 地址来源 | **硬编码宏**（3 组常量，靠 `flume_host_group` 选） | `env.cfg` → `log_report_url`，可注入 |
| 兜底地址 | 备用 host2 | `127.0.0.1:9090` |
| 连接状态 | 长连接，失败可重连 | 无状态，每次 POST |
| 失败表现 | `{error, closed}` | `{error, closed}`（契约相同） |
| 多节点标识 | ✗ | ✅ 注入 3 个 node 字段 |
| 附加依赖 | Thrift 28 模块 + flume/thrift hrl | 仅 `inets`（OTP 自带） |
| 能否在本机自建接收端 | ❌ 需要真 Flume agent（Java/Cloudera） | ✅ 任意 HTTP 服务，20 行代码 |
| 无外网时可用性 | ❌ 连不上 sy 官方域名 | ✅ 本机即可闭环 |

**关键结论**：现方案不是"改坏了"，而是**为了在无外网环境跑通而做的正确替换**（Thrift 需要真 Flume agent 才能收，HTTP 本地一个 `php -S` 就能收）。**还原原树方案只会更糟。**

---

## 三、当前故障的真正原因

### 3.1 配置注入链断裂（根本原因）

现树的 `log_report_url` 设计有完整链路，但在**你这一轮渲染里走的是旧 `ctl.sh`，没有这条链路**：

```
Server/Tpl/node_template/conf/env_zone.cfg.tpl:19
        ,{log_report_url, "{{log_report_url}}"}      ← 模板里有 ✅
                          │
Server/Tpl/node_template/ctl.sh.tpl:37
        cfg_log_report_url="{{log_report_url}}"       ← 模板里有 ✅
        cfg_log_report_url=${cfg_log_report_url:-http://127.0.0.1:9090/api/logs/ingest}
                          │
Tools/render_install.sh:22,114
        LOG_URL="http://127.0.0.1:9090/api/logs/ingest"
        --log-url)  LOG_URL="$2"
        [log_report_url]="$LOG_URL"                   ← 渲染变量表里有 ✅
                          │
                          ▼
/data/zone/sszg_symlf_3225/env.cfg                 ← ❌ 实际没有这条！
```

**实测证据**：

| 检查项 | 结果 |
|---|---|
| `/data/zone/sszg_symlf_3225/env.cfg` 含 `log_report_url` | ❌ **没有** |
| `/data/zone/sszg_center_6/env.cfg` 含 `log_report_url` | ❌ **没有** |
| VM 上 `ctl.sh` 含 `log_report_url` 处理逻辑 | ❌ **没有**（`grep` 只命中 197 行 `flume_host_group`） |
| VM 上 `ctl.sh` 生成时间 | 11月28日 00:40（**旧版**） |
| 源码里 `ctl.sh.tpl` 含该逻辑 | ✅ 有（第 37、45 行） |

→ **你 VM 上的 `ctl.sh` 是用旧模板装的，早于 `log_report_url` 特性加入。**

所以运行时 `sys_env:get(log_report_url)` 返回 `undefined` → `cfg/0` 走默认分支 → 打一行提示后指向 `127.0.0.1:9090`：

```erlang
io:format("[log_flume] log_report_url 未配置，使用默认: ~s (node=~s)~n", ...)
```

### 3.2 接收端不存在（直接原因）

```
ss -lntp | grep 9090   →  nothing on 9090
ps -ef | grep flume    →  none
```

**agenthost 这个服务在你机器上根本没装**。而它不在本仓库里（全库 grep `agenthost` 只有 `log_flume.erl` 注释和 `render_install.sh` 的默认 URL 两处）——它是 sy 官方日志平台的组件。

### 3.3 故障链

```
env.cfg 无 log_report_url
   ↓
cfg/0 用默认 http://127.0.0.1:9090/api/logs/ingest
   ↓
httpc:request(post, ...)  ← 9090 无人监听
   ↓
{error, {failed_connect, [{to_address,{"127.0.0.1",9090}}, {inet,[inet],econnrefused}]}}
   ↓
log_flume:submit 返回 {error, closed}
   ↓
log_proc:do_submit_dets:375  →  ?ERR("提交日志失败 {error,closed}")
   ↓
error.log 一天 5,275 条（其中 5,116 条是这个）
```

**`log_proc.erl:370-377` 的逻辑**（与原树完全一致）：
```erlang
case Ret of
    {NewClient, {ok, 0}} ->
        [dets:delete(Dets, Id) || #{"log_id" := Id} <- Logs],   %% 成功才删
        do_submit_dets(NewClient, Dets, N - 1);
    _Fail ->
        ?ERR("提交日志失败 ~w", [_Fail]),                        %% 失败保留
        Client                                                  %% 数据留在 dets
end.
```

→ **提交失败时数据不删，继续留在 dets。设计是对的，只是永远提交不出去，所以无限重试 + 无限刷错误日志。**

---

## 四、你的日志数据安全吗？——安全，一份都没丢

这一点很重要：**Flume 不通不等于丢数据**。日志有两条独立落地路径：

### 4.1 路径一：本地文本文件（`log_file`）—— 主路，完好

```
/data/zone/sszg_symlf_3225/log/20261128/
  今日 103 个文件 / 1.5 MB / 其中 10+ 个非空
```

实际内容（完整 JSON，字段齐全）：
```json
{"account_id":"6ZelAXT44LG5","career":"召唤师","category":"冒险情报",
 "channel_name":"demo","chr_id":"3_symlf_3225","chr_level":6,
 "chr_name":"英俊的巴比","date_time":"2026-11-28 15:17:35",
 "device_id":"windows","gameserver_no":3225,"header_type":"experience",
 "info":"快速战斗:10050","ip":"192.168.16.1","log_id":2681490,
 "op_count":1200,"platform_name":"symlf","product_name":"sszg",
 "quantity_before":2040,"session_id":"3_symlf_3225_1795850145_1",
 "version":"v20261128"}
```

`log_file.erl` 独立于 Flume 工作（`file:open(..., [append, raw, {delayed_write, 16*1024, 2}])`，按天分目录，保留 10 天）。

### 4.2 路径二：dets 兜底（`log_proc`）—— 积压中

```
/dets/log_*.dets   52 个文件 / 7.1 MB
最大单文件：893 KB / 877 KB / 329 KB
```

这些是**还没成功上报的**。`LOG_DETS_NUM = 10` 个逻辑分组，每文件上限 `LOG_DETS_FILE_NUM`（50 万条），超限才丢弃（`log_proc.erl:299`）。当前 7.1 MB 远未到上限。

> ⚠️ 唯一的真实风险：**如果一直不通，dets 会持续增长到上限后开始丢**。所以还是应该修。

---

## 五、三种可选方案

### 方案 A（推荐）：自建最小 HTTP 接收端，保住现有架构

**不动任何 Erlang 代码**，只在 VM 上起一个 9090 服务，把数据落成本地文件（或写库）。

**为什么推荐**
- 零代码改动、零回滚风险
- 现架构本来就为自建接收端设计（注释写明"本机 agenthost ingest 接口"）
- 以后要接真实日志平台，改 `log_report_url` 一个 URL 即可
- 顺便验证了 `log_flume` 的 HTTP 链路是好的

**实现**（任选一种，都是 ~20 行）：

选项 A1：PHP（VM 已有 php 8.4 + nginx）
```php
<?php
// /data/www/sszg_web/api/logs/ingest.php
$raw = file_get_contents('php://input');
$arr = json_decode($raw, true);
if (!is_array($arr)) { http_response_code(400); exit('bad json'); }
$dir = '/data/logs/ingest/' . date('Ymd');
@mkdir($dir, 0755, true);
file_put_contents($dir . '/ingest_' . date('H') . '.jsonl',
                  rtrim($raw, "\n") === '[]' ? '' : $raw . "\n",
                  FILE_APPEND | LOCK_EX);
header('Content-Type: application/json');
echo '{"ok":true,"n":' . count($arr) . '}';
```

nginx 加一条 location（或直接用 `php -S 0.0.0.0:9090` 起独立服务）：
```nginx
location /api/logs/ingest {
    fastcgi_pass unix:/run/php/php8.4-fpm.sock;
    include fastcgi_params;
    fastcgi_param SCRIPT_FILENAME $document_root/api/logs/ingest.php;
}
```

选项 A2：Python（VM 已有 3.13.5，最简单，独立进程不占用 80）
```python
# /opt/logrecv/recv.py  →  python3 recv.py &
import json, os, time
from http.server import BaseHTTPRequestHandler, HTTPServer

class H(BaseHTTPRequestHandler):
    def do_POST(self):
        n = int(self.headers.get('Content-Length', 0))
        body = self.rfile.read(n).decode('utf-8', 'replace')
        try:
            arr = json.loads(body)
            d = '/data/logs/ingest/' + time.strftime('%Y%m%d')
            os.makedirs(d, exist_ok=True)
            with open(f"{d}/ingest_{time.strftime('%H')}.jsonl", 'a') as f:
                for item in arr:
                    f.write(json.dumps(item, ensure_ascii=False) + '\n')
            self.send_response(200); self.end_headers(); self.wfile.write(b'{"ok":true}')
        except Exception as e:
            self.send_response(400); self.end_headers(); self.wfile.write(str(e).encode())
    def log_message(self, *a): pass

HTTPServer(('127.0.0.1', 9090), H).serve_forever()
```

**验收**：
```bash
python3 /opt/logrecv/recv.py &          # 或 systemd
sleep 60
tail -3 /data/zone/sszg_symlf_3225/lager_log/error.log   # 应该不再新增
ls -la /data/logs/ingest/$(date +%Y%m%d)/                 # 应看到 jsonl 增长
```

成功后 dets 会自动清空（`log_proc` 提交成功即 `dets:delete`）。

---

### 方案 B：显式配置 `log_report_url`（配合方案 A，或指向远端）

即使有了接收端，也建议**把地址显式写进 `env.cfg`**，避免依赖默认值（否则重启会打那条 `io:format` 提示）。

**两种改法**：

**B1. 手工追加（最快，立即生效）**
```bash
# zone
sed -i 's/^\(\s*\),{flume_host_group, 1}/\1,{flume_host_group, 1}\n    ,{log_report_url, "http:\/\/127.0.0.1:9090\/api\/logs\/ingest"}/' \
  /data/zone/sszg_symlf_3225/env.cfg
# center 同理
sed -i 's/^\(\s*\),{flume_host_group ,1}/\1,{flume_host_group ,1}\n    ,{log_report_url   ,"http:\/\/127.0.0.1:9090\/api\/logs\/ingest"}/' \
  /data/zone/sszg_center_6/env.cfg

grep -n log_report_url /data/zone/*/env.cfg      # 确认
```

> 注意：`env.cfg` 改动需要**重启节点**才生效（`sys_env` 启动时读）。热更模式下 `sys_env:get` 读的是 ets/dets，不会自动重载文件。

**B2. 重新渲染节点（正规做法，让 `ctl.sh` 也带上逻辑）**

```bash
# 用新模板重装（注意：render_install.sh 有"已装过则拒绝"的保护，见第 71-74 行）
bash Tools/render_install.sh \
  --zone-id 3225 --platform symlf --ip 192.168.26.197 \
  --center sszg_center_6@s6-center-sszg.shiyuegame.com \
  --code-path /data/sszg_code --ver v20261128 \
  --port 45085 --log-url "http://127.0.0.1:9090/api/logs/ingest" \
  --db-name sszg_symlf_3225 --db-pass '***'
```
> ⚠️ `render_install.sh:72` 检测到 `$TARGET/dets` 存在就会 `FAIL 目标已安装过` 并退出。**不要为了这一条去重装节点**（会丢 dets/数据）。推荐 B1 手工追加。

---

### 方案 C：还原原树 Thrift 方案 —— **不推荐**

**技术上可行**（依赖都在）：
| 检查 | 结果 |
|---|---|
| `Server/Core/src/thrift_flume/` 源码 | ✅ 28 个 `.erl` |
| `Shared/inc/flume_types.hrl` 等 7 个头文件 | ✅ 都在 |
| VM 上 thrift/flume beam | ✅ 29 个（11月28日 00:29 编译） |
| `flume_types.erl` / `thrift_source_protocol_thrift.erl` | ✅ 905 B / 971 B |

**但实际不可行**：
| 障碍 | 证据 |
|---|---|
| 原树地址是 sy 官方内网域名 | `flume.cloudera.shiyuegame.com:60000` |
| 该域名现在解析到**公网** | `getent hosts` → `172.81.230.53` / `113.108.148.74` |
| **VM 无外网出口** | `curl baidu` → `no internet` |
| 自建接收端需真 Flume agent | 要部署 Java + Cloudera Flume + Thrift Source，几百 MB 且极复杂 |
| 地址硬编码，改起来要重编译 | 宏常量在 `log_flume.erl` 头部 |

**还原后的结果**：`econnrefused` → `timeout/nxdomain`，**问题依旧，且更难排查**，还要引入 Thrift 栈维护成本。

> 结论：**只在"你确实要接 sy 官方 Flume 集群且网络可达"时才考虑还原**。当前环境不支持。

---

## 六、推荐执行顺序

```bash
# 1) 起一个最小接收端（方案 A2，Python，最省事）
mkdir -p /opt/logrecv /data/logs/ingest
cat > /opt/logrecv/recv.py <<'PY'
import json, os, time
from http.server import BaseHTTPRequestHandler, HTTPServer
class H(BaseHTTPRequestHandler):
    def do_POST(self):
        n = int(self.headers.get('Content-Length', 0))
        body = self.rfile.read(n).decode('utf-8', 'replace')
        try:
            arr = json.loads(body)
            d = '/data/logs/ingest/' + time.strftime('%Y%m%d')
            os.makedirs(d, exist_ok=True)
            with open(d + '/ingest_' + time.strftime('%H') + '.jsonl', 'a') as f:
                for it in arr: f.write(json.dumps(it, ensure_ascii=False) + '\n')
            self.send_response(200); self.end_headers(); self.wfile.write(b'{"ok":true}')
        except Exception as e:
            self.send_response(400); self.end_headers(); self.wfile.write(str(e).encode())
    def log_message(self, *a): pass
HTTPServer(('127.0.0.1', 9090), H).serve_forever()
PY
nohup python3 /opt/logrecv/recv.py >/var/log/logrecv.log 2>&1 &

# 2) 验证接收端
sleep 2; ss -lntp | grep 9090
curl -s -X POST http://127.0.0.1:9090/api/logs/ingest \
     -H 'Content-Type: application/json' -d '[{"header_type":"probe","log_id":1}]'

# 3) 把地址显式写进两个节点的 env.cfg（方案 B1），然后重启节点
#    （或至少等下一轮启动生效；不重启也会因默认值指向同地址而继续工作）

# 4) 观察 error.log 停止增长、dets 自动清空
sleep 90
tail -5 /data/zone/sszg_symlf_3225/lager_log/error.log
du -sh /data/zone/sszg_symlf_3225/dets/log_*.dets
ls -la /data/logs/ingest/$(date +%Y%m%d)/
```

**预期结果**：
- `error.log` 不再新增 `log_flume` / `do_submit_dets` 报错
- 52 个 `log_*.dets` 逐步清空至接近 0
- `/data/logs/ingest/<今日>/ingest_<小时>.jsonl` 持续增长

---

## 七、两个顺带提醒

1. **`flume_host_group` 已经没用了**
   `env.cfg` 里还留着 `,{flume_host_group, 1}`（zone 和 center 都有），但现版 `log_flume.erl` **完全不读这个键**（原树才用它选 3 组硬编码地址）。留着无害，可以删掉以免误导。

2. **`Sys.config` 里 lager 只写本地文件，与 Flume 无关**
   `lager` 负责的是 `lager_log/error.log`、`console.log` 这类**运维日志**；`log_file` / `log_proc` / `log_flume` 负责的是**数据埋点**。两者独立 —— 修 Flume 不会影响 lager，反之亦然。这也是为什么 error.log 刷屏但游戏照常跑。

---

## 八、一句话总结

> 你现在这套 **HTTP + JSON 的 Flume 替身方案是对的、该保留**。故障不是"升级改坏了"，而是 **`env.cfg` 缺 `log_report_url` + 本机没起 9090 接收端**。原树的 Thrift 方案在无外网环境跑不通，不必还原。**起一个 20 行的本地接收端，补一条配置，问题就闭环了**，而且日志数据至今一条都没丢。
