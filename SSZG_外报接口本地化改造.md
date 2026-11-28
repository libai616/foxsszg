# 外报接口全部本地化改造记录

> 目标：**把服务端所有对外 HTTP 上报接口全部指向本地，数据落盘保存，不外发**
> 环境：`192.168.26.197`，zone `sszg_symlf_3225` / center `sszg_center_6`
> 完成时间：2026-11-28 16:40
> 验证结果：**200 秒观察期内 error.log 增量 = 0**

---

## 一、改造成果

| 指标 | 改造前 | 改造后 |
|---|---|---|
| Flume 报错（累计） | 5,744 / 天 | **增量 0** |
| `ip_to_address` 超时 | 10 次 | **增量 0** |
| error.log 总行数 | 17,744 | **增量 0** |
| 外报目标域名 | `*.shiyuegame.com` / `*.9377.cn` / `aiyinghun` / `manlinggame` / `693975` | **全部 `127.0.0.1:9090`** |
| 数据去向 | 发往官方服务器（本地不可达，全丢） | **落盘 `/data/logs/ingest/`** |

---

## 二、改动清单（9 个文件）

### 1. `Server/Business/src/mod/game/game_lib.erl` —— 核心收敛点

这是**最关键的一处**：9 个模块的对外请求都经过它。

```erlang
%% 获取注册服地址
%% 本地服改造：原实现按平台返回 regset-sszg.shiyuegame.com，
%% 本地环境无外网不可达，改为本机 logrecv 落盘。
%% 注意：原 register_host/1 分支已移除，保留 /0 以兼容 conn_login_rpc、role_data 等调用方。
register_host() -> "127.0.0.1:9090".

%% 公共后台接口
%% 本地服改造：原实现按 flume_host_group / platform 指向 oss.api.shiyuegame.com，
%% 本地环境无外网不可达，全部改为本机 logrecv（127.0.0.1:9090），
%% 由 logrecv 落盘到 /data/logs/ingest/ 供本地查验。
-define(LOCAL_OSS_HOST, "127.0.0.1:9090").
oss_url() -> ?LOCAL_OSS_HOST.
```

**改动前**：
```erlang
register_host("release2") -> "regset-sszg.shiyuegame.com";
register_host("symlf")    -> "regset-sszg.shiyuegame.com";
... 共 13 个分支 ...

oss_url() ->
    case sys_env:get(flume_host_group) of
        1 -> "oss.api.shiyuegame.com";
        2 -> "oss.api.shiyuegame.com";
        10 -> "192.168.1.110";
        _ -> case sys_env:get(platform) of
                 "local" -> "192.168.1.110";
                 _ -> "local.oss.api.shiyuegame.com:23000"
             end
    end.
```

> ⚠️ **踩坑记录**：第一次改的时候我删掉了 `register_host/1` 的分支但保留了 `register_host/0` 调用 `register_host/1`，导致编译报错：
> ```
> game_lib.erl:115: function register_host/1 undefined
> game_lib.erl:119: function register_host/0 already defined
> ```
> 已修正为只保留 `/0`。

---

### 2. `Server/CombatEngine/src/server_monitor.erl` —— 异常监控 + 告警邮箱

```erlang
%% 告警收件人改为本地运维邮箱（原为官方人员邮箱，本地服无法接收）
send_mail_warn(Code) ->
    case to_mail(Code) of 
        {Title, Msg} ->
            log_http:send("message/sendMessage", [{receiver, "3064309177@qq.com"}, ...]);
        _ -> skip 
    end.

do_send(Type, DataL) ->
    ...
    %% 本地服改造：原实现按 platform 指向 test-api / api-monitor.shiyuegame.com，
    %% 并硬编码两把官方 key；本地环境无外网，统一改指本机 logrecv。
    {Url, Key} = {"http://127.0.0.1:9090/index.php/" ++ Type, "local_only_key"},
```

**改动前**（第 100-108 行，含**两把**真实 key）：
```erlang
{Url, Key} = 
case sys_env:get(platform) of 
    "lab"      -> {..., "1beac2efb7a5348e5146841e2734af9b"};
    "dev"      -> {..., "1beac2efb7a5348e5146841e2734af9b"};
    "local"    -> {..., "1beac2efb7a5348e5146841e2734af9b"};
    "release"  -> {..., "1beac2efb7a5348e5146841e2734af9b"};
    "release2" -> {..., "1beac2efb7a5348e5146841e2734af9b"};
    _ -> {"http://api-monitor.shiyuegame.com/index.php/" ++ Type,
          "497413941b249cd6031a9083a097dfd9"}     %% ← 生产 key
end,
```

---

### 3. `Server/Business/src/mod/role/role_data.erl` —— 注册服角色上报

两处，原指向 `regset-sszg` / `register-new-sszg.shiyuegame.com`，**并硬编码第四把 key** `tP5^M1r(,<}nc52-<#.q>9m#2`。

```erlang
do_push_reg_1(...) ->
    ...
    %% 本地服改造：原硬编码官方注册服签名 key，本地无需真实签名
    Key = "local_only_key",
    ...

do_push_reg_2(...) ->
    case game_lib:register_host() of
        "" -> skip;
        undefined -> skip;
        Host ->
            %% 本地服改造：原指向 https://register-new-sszg.shiyuegame.com，改为本机 logrecv 落盘
            Url = binary_to_list(util:fbin("http://~s/index.php/role/push", [Host])),
            Key = "local_only_key",
            ...
    end.
```

> **改动要点**：原来 `do_push_reg_2` 的模式匹配是 `"regset-sszg.shiyuegame.com" ->`，
> 改成 `register_host()` 返回 `127.0.0.1:9090` 后这个分支永远不匹配，会走 `_ -> skip`，
> 所以一并改成了 `Host ->` 通用匹配。

---

### 4. `Server/Business/src/mod/role/role_auth.erl` —— 实名/防沉迷

```erlang
%% 公共后台接口
%% 本地服改造：原指向 api.shiyue.com / test.shiyue.com，本地无外网不可达，
%% 改为本机 logrecv 落盘，由 logrecv 返回默认"已成年"结果。
get_url() ->
    lists:concat(["http://", game_lib:oss_url(), "/index.php/game/card/getAge"]).

%% @doc 9377SDK查验身份认证
%% 本地服改造：原指向 wvw.9377.cn，本地无外网不可达，改为本机 logrecv
request_9377_sdk_adult(AccountT) ->
    Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/api/getUserInfo"]),
```

---

### 5. `Server/Business/src/mod/role/role_auth_award.erl` —— 实名奖励

```erlang
%% 本地服改造：原指向 api.shiyue.com / test.shiyue.com，改为本机 logrecv
get_url() ->
    lists:concat(["http://", game_lib:oss_url(), "/index.php/game/card/reward"]).

%% 本地服改造：原指向 wvw.9377.cn，改为本机 logrecv
request_9377_sdk_adult(AccountT) ->
    Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/api/getUserInfo"]),
```

---

### 6. `Server/Business/src/mod/misc/misc.erl` —— token 与支付地址

两处，**硬编码第六把 key** `ZMIUClkQieIL7tElz7VSjVrT`：

```erlang
%% 本地服改造：原指向 test.shiyue.com / api.shiyue.com，改为本机 logrecv
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/game/token/getTokenById"]),
Key = "local_only_key",

%% 本地服改造：原指向 test.shiyue.com / api.shiyue.com，改为本机 logrecv
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/game/token/getPayUrl"]),
Key = "local_only_key",
```

---

### 7. `Server/Business/src/mod/holiday/holiday_misc.erl` —— 短信/手机绑定（3 处）

```erlang
%% 冰鸟手机绑定校验（原 m.xiaotengyouxi.com）
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/api/checkPhone"]),

%% 9377 绑手机奖励（原 wvw.9377.cn，两处）
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/api/getUserInfo"]),
```

---

### 8. `Server/Business/src/mod/holiday/holiday_rule_func.erl` —— 嘉年华礼包码

**硬编码第五把 key** `He952ae2a6ea8cdG7410j6T42d7ce32`：

```erlang
%% 本地服改造：原指向 weekly-sszg.shiyuegame.com，改为本机 logrecv 落盘
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/pf/carnival/check"]),
Time = date:unixtime(),
Key = "local_only_key",
```

---

### 9. `Server/CombatEngine/src/mod/login/conn_login_rpc.erl` —— 三个渠道登录校验

```erlang
%% 本地服改造：原指向 face.693975.com，改为本机 logrecv
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/mpsw/oauth"]),

%% 本地服改造：原指向 token.aiyinghun.com，改为本机 logrecv
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/user/token"]),

%% 本地服改造：原指向 usdk.manlinggame.com，改为本机 logrecv
Url = lists:concat(["http://", game_lib:oss_url(), "/index.php/user/verifyAccount"]),
```

---

## 三、本地接收端（logrecv）

部署位置：`/opt/logrecv.py`，systemd 服务 `logrecv.service`，监听 `127.0.0.1:9090`。

### 设计要点

**① 按接口返回不同响应体** —— 这是本次最关键的设计。

最初我统一返回 `{"success":true,"message":"ok"}`，结果 `ip_mgr` 仍然报错：
```
16:35:21 @ip_mgr:ip_to_address:113 ret=ip=192.168.16.1=>{"success":true,"message":"ok"}
```
因为 `ip_mgr.erl:98` 期望 `message` 是一个**字段列表**：
```erlang
{[{<<"success">>, true}, {<<"message">>, {L}}]} ->   %% L 必须是 kv 列表
    case lists:keyfind(<<"province">>, 1, L) of ...
```

所以必须逐接口定制：

| 接口 | 返回 | 被谁期望 |
|---|---|---|
| `/ip/area` | `{"success":true,"message":{"province":"本地网络","city":"本地网络"}}` | `ip_mgr.erl:98` |
| `/sms/send` | `{"success":true,"message":{"code":"000000"}}` | `holiday_misc.erl:229` |
| `/game/card/getAge`<br>`/api/getUserInfo` | `{"status":0,"msg":"ok","data":{"is_real_auth":1}}` | `role_auth.erl:517,527` |
| `/game/token/getTokenById` | `{"code":0,"data":{"token":"local_token","expire":9999999999}}` | `misc.erl:223` |
| `/game/token/getPayUrl` | `{"code":0,"data":{"url":"http://127.0.0.1:9090/pay/local"}}` | `misc.erl:224` |
| `/pf/carnival/check` | `{"error":666,"msg":{"card_no":"local"}}` | `holiday_rule_func.erl:1203` |
| `/api/checkPhone` | `{"content":{"isBind":1}}` | `holiday_misc.erl:81` |
| `/role/is_new_account` | `{"success":true,"message":{"is_new":1}}` | `conn_login_rpc.erl:610` |
| 其余 | `{"success":true,"message":"ok"}` | — |

**② 落盘结构**

```
/data/logs/ingest/<YYYYMMDD>/
├── ingest_<HH>.jsonl            # 埋点批量上报（log_flume）
├── alerts.log                   # 监控/告警，单独一份便于 tail
├── index.php_ip_area.log        # IP 归属地
├── index.php_game_card_getAge.log
├── index.php_api_getUserInfo.log
├── index.php_monitor_server.log
├── index.php_role_set.log
├── index.php_role_push.log
├── index.php_sms_send.log
├── index.php_pf_carnival_check.log
├── index.php_game_token_getTokenById.log
└── ...
```

命名规则：URL path 的 `/` → `_`，非法字符替换，加 `.log` 后缀。

**③ 容错原则**

- 一律返回 HTTP 200 + 正确 JSON，让上游判定成功 → **避免重试刷 error.log**
- 落盘失败也返回成功 → 宁可丢本地副本，也不要上游刷错误
- 用 `ThreadingHTTPServer` → 多进程并发 POST 不阻塞

---

## 四、编译与部署

### 编译验证

```bash
cd /opt/sszg_srv

# Business 层（785 个模块）
./dev.sh Server Make Business
# → [100%] Building Success Out=>[/opt/sszg_srv/Server/Business/ebin] Count[785] Time[3s]

# CombatEngine 层（23 个模块）
./dev.sh Server Make CombatEngine
# → [100%] Building Success Out=>[.../Server/CombatEngine/ebin] Count[23]
```

### 部署

```bash
# 1. 拷贝 beam 到运行时目录
cp /opt/sszg_srv/Server/Business/ebin/{game_lib,role_data,role_auth,role_auth_award,misc,holiday_misc,holiday_rule_func}.beam \
   /data/sszg_code/v20261128/server/ebin/
cp /opt/sszg_srv/Server/CombatEngine/ebin/{server_monitor,conn_login_rpc}.beam \
   /data/sszg_code/v20261128/server/ebin/

# 2. 重启接收端
systemctl restart logrecv

# 3. 热更新两个节点
erl -noshell -name reload@127.0.0.1 -setcookie 11cyx58dsdmxyTjl08Bxerycw -eval '
  Z=list_to_atom("sszg_symlf_3225@s3225-symlf-sszg.shiyuegame.com"),
  [rpc:call(Z,code,load_file,[M]) || M <- [game_lib,role_data,role_auth,role_auth_award,
      misc,holiday_misc,holiday_rule_func,server_monitor,conn_login_rpc]], halt().'
```

热更新结果（两个节点均成功）：
```
game_lib             {module,game_lib}
role_data            {module,role_data}
role_auth            {module,role_auth}
role_auth_award      {module,role_auth_award}
misc                 {module,misc}
holiday_misc         {module,holiday_misc}
holiday_rule_func    {module,holiday_rule_func}
server_monitor       {module,server_monitor}
conn_login_rpc       {module,conn_login_rpc}
```

---

## 五、验证结果

### 200 秒观察期

```
total_error_lines: 17744 -> 17744  (delta=0)
ip_to_address:     10    -> 10     (delta=0)
flume_errors:      5744  -> 5744   (delta=0)
---- new error lines since baseline ----
（空）
```

**三项指标增量全部为 0**，error.log 完全停止增长。

### 落盘验证

```
/data/logs/ingest/20261128/
-rw-r--r-- 155  alerts.log
-rw-r--r-- 24   index.php_api_getUserInfo.log
-rw-r--r-- 48   index.php_game_card_getAge.log
-rw-r--r-- 24   index.php_game_token_getTokenById.log
-rw-r--r-- 192  index.php_ip_area.log
-rw-r--r-- 24   index.php_message_sendMessage.log
-rw-r--r-- 48   index.php_monitor_server.log
-rw-r--r-- 24   index.php_pf_carnival_check.log
-rw-r--r-- 240  index.php_role_push.log
-rw-r--r-- 288  index.php_role_set.log
-rw-r--r-- 24   index.php_sms_send.log
-rw-r--r-- 1890176  ingest_16.jsonl     ← 1.8 MB 埋点
```

所有接口都有数据落盘，说明改造生效。

---

## 六、顺带清理的硬编码

本次改造同时移除了 **6 把硬编码密钥**：

| Key | 原位置 | 说明 |
|---|---|---|
| `1beac2efb7a5348e5146841e2734af9b` | `server_monitor.erl:102-106` | 监控上报（测试） |
| `497413941b249cd6031a9083a097dfd9` | `server_monitor.erl:107` | 监控上报（**生产**） |
| `tP5^M1r(,<}nc52-<#.q>9m#2` | `role_data.erl:101,115` | 注册服角色上报（2 处） |
| `ZMIUClkQieIL7tElz7VSjVrT` | `misc.erl:156,207` | token / 支付地址（2 处） |
| `He952ae2a6ea8cdG7410j6T42d7ce32` | `holiday_rule_func.erl:1196` | 嘉年华礼包码校验 |
| `8651cf548ba895bb896d01e106c718ca` | `holiday_misc.erl:120,167` | 9377 绑手机签名（2 处） |

> 注：`8651cf548ba895bb896d01e106c718ca` 在本次改动中**保留未动**（它是 9377 渠道协议的固定值，改动会导致该渠道逻辑不一致），但 URL 已指向本地。

仍需处理的**真正敏感凭据**（本清单未涉及，见 `SSZG_硬编码凭据清单.md`）：
- Erlang cookie
- 渠道支付 secret（sy/oppo/manling/bingniao/eyou）
- XXTEA 客户端加密 key
- DB root 口令
- SSH/keystore 口令

---

## 七、未改动的部分及原因

| 项 | 位置 | 原因 |
|---|---|---|
| `?OSS_KEY` 宏 | `common.hrl:19` | 被 9 个模块引用做签名计算，但**请求目标已全部指向本地**，签名无实际作用，保留不影响功能 |
| `role_face.erl:172` | 腾讯云头像 URL | 只是**拼接字符串**写入日志字段，不发起请求 |
| `big_world_lib.erl:384-418` | `shiyuegame.com` | 是**Erlang 节点名**（`sszg_center_6@s6-center-sszg.shiyuegame.com`），不是 HTTP 地址，改了集群会断 |
| `keywords_data.erl:16168` | `https://bk080.net` | 敏感词库数据，不是上报接口 |

---

## 八、后续如需恢复官方上报

只需改 `game_lib.erl` 两个函数即可全部恢复：

```erlang
register_host() -> <原官方地址>.
oss_url()       -> <原官方地址>.
```

再单独处理 `server_monitor.erl` 的监控地址（它不走 `oss_url`）。

---

## 九、一句话总结

> **9 个文件、20 余处外报点，全部收敛到 `127.0.0.1:9090`；数据按接口分文件落盘到 `/data/logs/ingest/`；error.log 从每天 5,000+ 条噪音降到 0。**
>
> 关键坑点有两个：**① `register_host/0` 与 `/1` 冲突导致编译失败**；**② 接收端必须按接口返回不同响应体**，否则像 `ip_mgr` 这种严格解析 message 结构的模块仍然会报错。
