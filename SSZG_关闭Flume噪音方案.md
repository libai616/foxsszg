# 关闭 Flume 噪声（不影响写日志）— 方案与执行

> 目标：**让 `error.log` 不再刷 Flume 报错，但日志照常写入**
> 环境：`192.168.26.197`，zone `sszg_symlf_3225` / center `sszg_center_6`
> 前提：`agenthost` 在 `D:\SSZG\sszg_ops\agenthost`，**本轮先不部署**

---

## 一、先确认：关掉 Flume 一定不影响写日志

这一点必须先证明，否则不敢动。

看 `log_proc.erl` 的 `handle_info({write,...})`（第 81-129 行）：

```erlang
handle_info({write, Id, Content}, State = #state{...}) ->
    Content2 = Content1#{"log_id" => Id},
    case write_file_log(F, EncodeFun, Content2) of     %% ← ① 先写本地文件
        true ->
            NewBuffer = [Content2 | Buffer],            %% ← ② 再进 flume buffer
            ...                                        %% ← ③ buffer 满了才提交
```

**顺序是「先写文件 → 再进 buffer」**，且：

- `write_file_log/3`（第 408-421 行）独立执行 `file:write(F, Bin)`，与 Flume 无关；
- 只有 `write_file_log` 返回 `true` 才继续走 Flume 分支；
- Flume 失败走 `buffer_to_dets`（落 dets），**只影响 buffer，不影响已写入的文件**；
- `flume_submit` 定时器（第 146 行）是**独立的定时回调**，和写文件路径不共享状态。

**结论：Flume 是纯附加的旁路。关掉它，`log/` 目录下的 `.txt` 日志照常产出。**

> 实测佐证：现在 Flume 一直失败，但 `log/20261128/` 依然有 103 个文件 / 1.5 MB，内容完整。

---

## 二、三种方案对比

| 方案 | 改动 | 生效 | 风险 | 噪音 | 日志 |
|---|---|---|---|---|---|
| **A. 停部署 agenthost** | 无 | — | — | ❌ 仍有 | ✅ 正常 |
| **B. 起 9090 黑洞接收端** | 零代码 | 立即 | 极低 | ✅ 消除 | ✅ 正常 |
| **C. 改代码跳过 Flume** | 改 `log_proc` | 需重编译+重启 | 中 | ✅ 消除 | ✅ 正常 |
| D. 调高 lager 阈值 | 改 sys.config | 需重启 | **高（会连带屏蔽真错误）** | ⚠️ 部分 | ✅ 正常 |

### ❌ 方案 D 为什么不推荐

最简单的"关掉 error 输出"是改 `sys.config` 把 `lager_file_backend` 的 `{level, error}` 抬高。**但这会连带屏蔽所有真实业务错误**（包括你之前那条 `drama_data:open_list` undef、`sky_ladder` 结算时间错误这类真正需要看的报错）。

**代价太大，直接排除。**

---

## 三、推荐方案 B：起一个 9090 黑洞接收端

### 3.1 为什么这是最优解

1. **零代码改动** —— 不改 Erlang，不用重编译，不用重启节点
2. **完全符合设计意图** —— `log_flume.erl` 注释就写着"本机 agenthost ingest 接口"，本机起个接收端正是它期望的
3. **顺便变成"暂存"而非"丢弃"** —— 数据落到本地 jsonl，以后部署真 agenthost 时可以回灌
4. **dets 会自动清空** —— 提交成功后 `log_proc` 立刻 `dets:delete`，52 个积压文件逐步归零
5. **噪音彻底消失** —— 因为它真的成功了，不是被静音

### 3.2 执行（VM 上操作）

```bash
# ── 1) 建接收端（Python，VM 自带 3.13.5） ─────────────────────
mkdir -p /opt/logrecv /data/logs/ingest
cat > /opt/opt_logrecv.py <<'PY'
import json, os, time
from http.server import BaseHTTPRequestHandler, HTTPServer

OUT = '/data/logs/ingest'

class H(BaseHTTPRequestHandler):
    def do_POST(self):
        n = int(self.headers.get('Content-Length') or 0)
        raw = self.rfile.read(n).decode('utf-8', 'replace')
        try:
            arr = json.loads(raw) if raw.strip() else []
            if not isinstance(arr, list):
                arr = [arr]
            d = os.path.join(OUT, time.strftime('%Y%m%d'))
            os.makedirs(d, exist_ok=True)
            with open(os.path.join(d, 'ingest_%s.jsonl' % time.strftime('%H')), 'a') as f:
                for it in arr:
                    f.write(json.dumps(it, ensure_ascii=False) + '\n')
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(('{"ok":true,"n":%d}' % len(arr)).encode())
        except Exception as e:
            self.send_response(400); self.end_headers()
            self.wfile.write(str(e).encode())

    def log_message(self, *a):
        pass

if __name__ == '__main__':
    HTTPServer(('127.0.0.1', 9090), H).serve_forever()
PY

# ── 2) 后台启动 ──────────────────────────────────────────────
nohup python3 /opt/opt_logrecv.py > /var/log/logrecv.out 2>&1 &
sleep 1

# ── 3) 自检 ──────────────────────────────────────────────────
ss -lntp | grep 9090
curl -s -X POST http://127.0.0.1:9090/api/logs/ingest \
     -H 'Content-Type: application/json' \
     -d '[{"header_type":"probe","log_id":0,"msg":"hello"}]'
echo
ls -la /data/logs/ingest/$(date +%Y%m%d)/
```

期望输出：
```
LISTEN 0  5  127.0.0.1:9090  0.0.0.0:*  users:(("python3",...))
{"ok":true,"n":1}
-rw-r--r-- 1 root root 51 ... ingest_16.jsonl
```

### 3.3 验证效果（等 90~180 秒）

`log_proc` 的 `flume_submit` 定时器是 `util:rand(90000, 180000)`（90~180 秒），所以**要等一个周期**才看到效果。

```bash
# ① error.log 不再新增 flume 报错
BEFORE=$(grep -c 'log_flume\|do_submit_dets' /data/zone/sszg_symlf_3225/lager_log/error.log)
sleep 200
AFTER=$(grep -c 'log_flume\|do_submit_dets' /data/zone/sszg_symlf_3225/lager_log/error.log)
echo "flume errors: $BEFORE -> $AFTER   (应基本不变)"

# ② dets 积压开始下降
du -sh /data/zone/sszg_symlf_3225/dets/log_*.dets

# ③ 接收端有数据进来
ls -la /data/logs/ingest/$(date +%Y%m%d)/

# ④ 本地文件日志照常产出（证明没影响写日志）
ls /data/zone/sszg_symlf_3225/log/$(date +%Y%m%d)/ | wc -l
```

### 3.4 做成开机自启（可选）

```bash
cat > /etc/systemd/system/logrecv.service <<'EOF'
[Unit]
Description=SSZG log ingest receiver
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/opt_logrecv.py
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl enable --now logrecv
systemctl status logrecv --no-pager
```

> ⚠️ 若启用 systemd，先杀掉前面 `nohup` 起的进程，避免端口冲突。

---

## 四、如果你坚持"彻底不跑 Flume"（方案 C）

只有在**你确定不需要把这些埋点送去数仓**时才用。

改 `log_proc.erl` 两处，加一个开关：

**改动 1**：`init/1` 里读开关（第 63 行 `self() ! init` 附近）
```erlang
%% 原
self() ! init,
%% 改为
case sys_env:get(log_flume_enable, true) of
    false -> skip;              %% 不初始化 flume client
    _ -> self() ! init
end,
```

**改动 2**：`handle_info({write,...})` 的 Flume 分支加守卫（第 93 行）
```erlang
%% 原
case Idx + 1 >= ?LOG_BUFFER_MAX_NUM of
%% 改为
case sys_env:get(log_flume_enable, true) =/= false andalso Idx + 1 >= ?LOG_BUFFER_MAX_NUM of
```

**改动 3**：`flume_submit` 回调直接短路（第 146 行）
```erlang
handle_info(flume_submit, State) when 开关为false ->
    %% 重新挂定时器，什么也不做
    erlang:send_after(util:rand(90000,180000), self(), flume_submit),
    {noreply, State};
```

然后：
```bash
cd /opt/sszg_srv && ./dev.sh Server Make Business   # 重编译
# 热更：连节点执行 dev:u([log_proc])
# 或重启节点
```

**缺点**：改动上游核心文件（`log_proc.erl` 目前与原树 MD5 完全一致 `FD6C688D…`，改了就破坏了这个"零侵入"优势），且以后要恢复 Flume 得再改回来。**不推荐。**

---

## 五、我需要提醒的一个点

**`log_file` 和 `lager` 是两套完全独立的系统**，别混淆：

| 系统 | 产出 | 作用 | 关 Flume 影响 |
|---|---|---|---|
| `lager` | `lager_log/error.log`、`console.log` | **运维日志**（程序报错、启动信息） | ❌ 无影响 |
| `log_file` / `log_proc` | `log/<日期>/*.txt` | **数据埋点**（玩家行为、资产变动） | ❌ 无影响 |
| `log_flume` | 上报到 9090 | 把埋点送去数仓 | ✅ 就是要关的 |

所以"关闭 Flume 噪音"这件事，**既不碰 lager 的 error.log 内容来源，也不碰本地埋点文件**，只影响那一路上报。

---

## 六、结论

**用方案 B，起一个 9090 黑洞接收端。**

- 零代码改动、零重启、零风险
- 噪音不是"屏蔽"掉的，而是**根因消除**（Flume 真的成功了）
- 埋点变成本地 jsonl 暂存，将来部署 agenthost 可回灌
- 52 个积压 dets 会自动清空
- 本地文本日志完全不受影响（已经用代码顺序证明）

**不要用调高 lager 阈值的办法** —— 会连带屏蔽 `drama`、`sky_ladder` 那些你真正需要看的错误。
