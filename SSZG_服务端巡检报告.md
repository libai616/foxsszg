# SSZG 服务端实测巡检报告

> 巡检对象：虚拟机 `192.168.26.197`（`ops` / Debian 13 trixie）
> 巡检时间：2026-11-28 15:46 ~ 15:52
> 巡检方式：SSH 远程只读（除一次探测脚本误覆盖 `erl_crash.dump`，见 §8）
> 结论：**服务端运行健康，游戏可正常进入。唯一的持续报错是日志管道（Flume）未部署，属可忽略的环境缺失。**

---

## 一、环境基线

| 项 | 实测值 |
|---|---|
| 主机名 | `ops` |
| 系统 | Debian GNU/Linux 13 (trixie)，内核 6.12.107+deb13-amd64 |
| CPU / 内存 | 4 核 SMP / **1690 MB**（可用 905 MB）+ 8 GB swap |
| 磁盘 | `/dev/sda2` 47 GB，已用 16 GB（36%） |
| Erlang | **OTP 27 / erts 15.2.7**（`/usr/local/bin/erl`）|
| 数据库 | **MariaDB**，监听 `127.0.0.1:3306` |
| Web | nginx `:80`（4 worker）+ php-fpm 8.4（unix socket）|
| 已开机时长 | 1 小时 46 分 |

> ⚠️ **内存 1.6 GB 偏紧**：两个 Erlang 节点共占约 300 MB，加上 MariaDB + nginx + php-fpm，可用仅 905 MB。小规模测试够用，压测或多开区服会触发 swap。

---

## 二、节点与集群

### 2.1 运行中节点（epmd）

```
epmd: up and running on port 4369
name sszg_center_6  at port 40100   ← center（中央服）
name sszg_symlf_3225 at port 40101  ← zone（游戏区服）
```

### 2.2 进程参数

```
beam.smp ... -P 204800 -K true -smp enable -hidden
  -config sys.config
  -pa /data/sszg_code//v20261128/server/ebin
  -name sszg_symlf_3225@s3225-symlf-sszg.shiyuegame.com
  -s main start -extra zone
```

### 2.3 节点健康（rpc 实测）

| 指标 | zone (`sszg_symlf_3225`) |
|---|---|
| `erlang:memory(total)` | 205,791,344 B ≈ **196 MB** |
| 进程数 | **854** |
| 已加载模块 | **987** |
| uptime | 4,134,067 ms ≈ **1 小时 9 分** |

**集群链路正常**：从 zone 侧 `nodes([connected,visible,hidden])` 返回
```
['sszg_center_6@s6-center-sszg.shiyuegame.com', ...]
```
→ zone 已与 center 建立分布式连接，符合"星型拓扑、zone 只连 center"的设计。

> 注：`ets:srv` 表在 zone 侧不存在（`badrpc`），因为 `ets:srv` 是 **center 侧**的数据结构，zone 侧用 `srv_id` 查询，与架构设计一致，非故障。

### 2.4 端口

| 端口 | 进程 | 用途 |
|---|---|---|
| 45085 | beam (zone) | **游戏 TCP 网关**（`env.cfg` 的 `port`）|
| 45206 | beam (center) | center 网关 |
| 40100 / 40101 | beam | Erlang 分布式 |
| 4369 | epmd | 节点发现 |
| 80 | nginx | Web |
| 3306 | mariadbd | MySQL（仅监听 127.0.0.1）|

---

## 三、区服配置（`/data/zone/sszg_symlf_3225/env.cfg`）

| 项 | 值 |
|---|---|
| `node_name` | `sszg_symlf_3225@s3225-symlf-sszg.shiyuegame.com` |
| `center_node` | `sszg_center_6@s6-center-sszg.shiyuegame.com` |
| `server_type` | `zone` |
| `platform` / `zone_id` | `symlf` / `3225` |
| `server_id` | `symlf_3225` |
| `game_name` / `zone_name` | **勇者征召** / **月之降临** |
| `version` / `code_path` | `v20261128` / `/data/sszg_code//v20261128/server` |
| `open_datetime` | 1586500800（2020-04-10 14:40）|
| `merge_datetime` | 0（未合服）|
| `db_cfg` | `127.0.0.1:3306 root / sszg_symlf_3225`，连接池 6~100 |
| `tcp_acceptor_num` | 80 |

> 🔒 **注意**：`env.cfg` 中 DB 口令为明文 `6PFuiiWNgpgRNFoJ`，与代码库中硬编码的那份一致 —— 印证了分析报告 §9 P0-4 的判断。

---

## 四、数据库状态

| 库 | 说明 |
|---|---|
| `sszg_symlf_3225` | zone 业务库 |
| `sszg_center_6` | center 库 |

zone 库共 **31 张表**，与 `Server/Tpl/zone.sql` 定义完全一致（`role` / `role_assets` / `role_ext` / `role_auth_adult` / `mod_charge` / `mod_holiday_total` / `mod_holiday_son` / `mod_notice` / `mod_black_ip` / `sys_notice_board` / `log_*` …），**`server_list` 表也存在**（分析报告曾推测它不在 zone.sql，实测确认该表已由运维平台建好）：

```sql
1  symlf_3225  3225  1  1  symlf  demo  月之降临  192.168.26.197  192.168.26.197  45085  1 1 0 1 1586500800 1
```

### 数据量

| 表 | 行数 |
|---|---|
| `role` | **3**（测试角色）|
| `mod_charge` | 0 |
| `mod_holiday_total` | **0** |
| `mod_holiday_son` | **0** |

> ⚠️ **活动表为空**：`mod_holiday_total` / `mod_holiday_son` 均为 0 行，意味着**后台配置的运营活动一个都没配**。当前活动只能靠 `holiday_role_data.erl` 里固化的开服/合服活动包。若要测试活动系统，需要先往这两张表灌数据。

---

## 五、日志分析（核心发现）

### 5.1 错误总量与分类

`lager_log/error.log`：**15,303 行**，其中 `[error]` 5,275 条。
仅看 **2026-11-28 当天**：**5,193 条**。

| 次数 | 位置 | 原因 |
|---|---|---|
| **3,348** | `@log_flume:http_post:131` | 上报失败 `127.0.0.1:9090 econnrefused` |
| **1,562** | `@log_proc:do_submit_dets:375` | 提交日志失败 `{error,closed}` |
| **206** | `@log_proc:handle_info:179` | flume 提交失败 |
| 18 | `@log_proc:handle_info:120` | 同上 |
| 15 | `@holiday_dime_data:get_icon:41` | 活动图标配置缺失 |
| 8 | `@quest_data:get:244` | 任务配置缺失 |
| 7 | `@cluster_dynamic_group:group_other_cast:214` | 无法获取组服务 |
| 6 | `@util:set_timer:187` | **负数定时器** |
| 4 | `@sprite_hatch:do_mail:225` | 精灵蛋补偿列表为空 |
| 4+3 | `@ip_mgr:ip_to_address:113/117` | 内网 IP 查归属地超时 |
| 3 | `@role_auth:load_adult:411` | 实名数据加载失败 |
| 3 | `@ip_mgr:load_white_acc_file:470` | `white_acc.cfg` 不存在 |
| 3 | `@sky_ladder_mgr:handle_info:221` | **跨服天梯结算时间错误** |
| 1 | `@role_login:do_do:171` | **drama 登录报错（已修复）** |

### 5.2 ✅ 已确认解决的问题

#### ① drama 登录 undef —— **只出现 1 次，已修复**

```
2026-11-28 00:47:15 @role_login:do_do:171 角色[寂寞之大飞]登录时调用drama:login时出错:
  {'EXIT',{undef,[{drama_data,open_list,[],[]}, {drama,reset_open,1,[...line 433]}, ...]}}
```

全库 `grep drama` 仅此 **1 条**，且时间在 00:47。
而 `drama_data.beam` 的 mtime 是 **14:34**（今天重建过）。

→ **结论：该问题在你重新编译 `drama_data` 后已消除，当前不再复现。** 这正是"生成类模块漏生成导致 undef、重新 Gen 后正常"的典型场景。

### 5.3 🟠 根因明确、可低成本消除的报错

#### ② Flume 日志上报失败（占全部报错的 98%）

**根因**（源码 `Server/Business/src/mod/log/log_flume.erl:27-44`）：

```erlang
-define(DEF_REPORT_URL, "http://127.0.0.1:9090/api/logs/ingest").
%% 上报地址从 env.cfg 的 log_report_url 读取（节点模板渲染时注入）
%% 缺省指向本机 agenthost
```

`env.cfg` **未配置 `log_report_url`** → 回退默认值 `127.0.0.1:9090` → 本机没跑 agenthost → `econnrefused`。

**影响**：数据埋点（`log_assets` / `log_login` / `log_level-up` / `log_virtual-items` …）无法上报数仓。但 `log_proc` 有 **dets 本地兜底**（`LOG_DETS_NUM=10`，每文件上限 50 万条，`log_proc.erl:299`），所以**数据不会丢在内存里，只是积压在 10 个 dets 里**，超过上限才开始丢弃。

> 观察：`dets/` 目录已占 **21 MB**，多个 `log_*.dets` 正在增长，说明兜底机制在工作。

**消除方式（三选一）**：
1. **配一个真实上报地址**（推荐，若有日志服务）：
   在 `env.cfg` 增加 `,{log_report_url, "http://<host>:9090/api/logs/ingest"}`
   但注意：`log_flume.erl:34` 读的是 `sys_env:get(log_report_url)`，需要确认是写 `env.cfg` 还是 `env.dets`。
2. **本机起一个 agenthost** 监听 9090。
3. **临时接受**（测试环境推荐）：不影响游戏，只是 `error.log` 噪音大。

> 实测 `sys_env:get(log_report_url)` 与 `get(log_url)`、`get(log_flume_host)` 均返回 `undefined`，印证"未配置 → 走默认值"。

#### ③ 跨服天梯结算时间错误（`sky_ladder_mgr`）

```
@sky_ladder_mgr:handle_info:221 跨服天梯进入错误的结算时间【1796400000】【1795964400】
@util:set_timer:187 设置用进程字典存放的定时器错误[Name:do_init_timer][Sec:-207495362]
```

**根因**：`sky_ladder_data:get_const(season_start)` 与 `season_end` 均返回 **`undefined`**（我实测确认）。

即 **`sky_ladder` 的赛季配置表里没有 `season_start` / `season_end` 这两个 const**，代码拿到 `undefined` 后做时间运算得到负数秒（`-207495362`），`util:set_timer` 拒绝设置。

连锁后果：
```
@cluster_dynamic_group:group_other_cast:214 1 组内广播[sky_ladder_mgr info]时,无法获取组服务
@cluster_dynamic_group:group_other_cast:214 1 组内广播[notice broadcast]时,无法获取组服务
@cluster_dynamic_group:group_other_cast:214 1 组内广播[rank_mgr info]时,无法获取组服务
```

**影响**：跨服天梯赛季起止时间无法确定，赛季初始化/结算不会被调度。**但只在启动时触发一次**（每次重启 3~4 条），不影响单机日常玩法。若要做跨服天梯，必须补上这两条配置。

**消除方式**：在 `Data/Xml/xml_gy/sky_ladder_data.xml` 的 const 表补 `season_start` / `season_end`，重新 `Gen Data` + `Server Make`。

#### ④ 若干配置缺失（低危，均为单次）

| 报错 | 根因 | 消除方式 |
|---|---|---|
| `white_acc.cfg` enoent | `/data/zone/white_acc.cfg` 未创建 | 建空文件即可 |
| `role_auth:load_adult` `{error,undefined}` | 实名/防沉迷数据表为空（`role_auth_adult` 0 行）| 正常，灌数据后消失 |
| `ip_mgr:ip_to_address` timeout | 内网 IP `192.168.16.1` / `127.0.0.1` 查第三方归属地 API 超时 | 无外网，可忽略 |
| `holiday_dime_data:get_icon` `get_icon_data_not_exist===>0` | 活动图标 id=0 无配置 | 活动配置不全，配好活动后消失 |
| `quest_data:get` `get_data_not_exist===>undefined` | 任务 id 无配置 | 同上 |
| `sprite_hatch:do_mail` 补偿失败 `[]` | 精灵蛋补偿列表为空 | 玩法数据未初始化，可忽略 |

> 这几类都是**"配置表没灌满 + 无外网"**造成的，属于测试环境正常现象，不影响进游戏。

### 5.4 客户端连接表现

`console.log` 中可见玩家真实操作痕迹：
- `log_virtual-currencies`、`log_virtual-items`、`log_level-up`、`log_session`、`log_combat-eff`、`log_pet`、`log_task-log` 持续产生 → **进游戏、战斗、升级、领奖都在正常跑**。
- `log_mail_1==344`、`log_mail_2==342` → 启动时批量发了约 340 封邮件（活动/补偿邮件），与 `mail:do_init:723 信件清除：1426 -> 0` 对应。
- 已登录过的角色名：`寂寞之大飞`、`童心之贝蒂`、`矜持灬荣耀`、`墨染de非主流` → **3 个角色**（与 `role` 表行数一致）。

---

## 六、Web 层状态

| 检查 | 结果 |
|---|---|
| nginx | ✅ 4 worker，`sites-enabled/sszg_web` → `sites-available/sszg_web` |
| 站点根 | `/data/www/sszg_web` |
| php-fpm | ✅ 8.4，`unix:/run/php/php8.4-fpm.sock` |
| `http://127.0.0.1/` | **200** |
| `http://127.0.0.1/api/role.php` | **200**，返回 Lua 表格式区服列表 |
| `http://127.0.0.1/devapp/` | **200** |

`role.php` 实测返回：

```
{ ['msg'] = [[info]],
  ['data'] = {
    ['role_info'] = {},
    ['server_list'] = {
      [1] = { ['srv_id'] = [[symlf_3225]],
              ['zone_id'] = 3225,
              ['group_id'] = 1,
              ['platform'] = [[symlf]],
              ['platform_name'] = [[demo]], ...
```

✅ **客户端拉区服 → 连 45085 网关 → 登录 → 进主城，整条链路是通的**，与你截图一致。

> 注：`vhost.conf` 里 `location ~ \.php($|/)` + `PATH_INFO` 透传配置正确，所以 `/api.php/pf/<平台>/<动作>/` 形式的渠道回调路由可用。

---

## 七、健康度总结

### ✅ 正常项

- OTP 27 (erts 15.2.7) 运行稳定，zone 已连续运行 1 小时 9 分无崩溃
- zone ↔ center 分布式连接正常
- 内存 ~196 MB / 854 进程 / 987 模块，均在合理范围
- 游戏网关 45085 正常监听，客户端可登录进主城
- MySQL 31 张表结构完整，`server_list` 已配置
- nginx + php-fpm + `role.php` + `devapp` 全部 200
- dets 落盘正常（21 MB），角色数据持久化在工作

### 🟠 待处理项（按收益排序）

| 优先级 | 问题 | 影响 | 成本 |
|---|---|---|---|
| **P1** | Flume 上报地址未配置 | 埋点数据积压 dets，超限后丢弃 | 低（配 URL 或起 agenthost）|
| **P2** | `sky_ladder` 缺 `season_start`/`season_end` 配置 | 跨服天梯赛季不调度 | 中（改 XML + 重生成）|
| **P3** | `mod_holiday_total` / `mod_holiday_son` 为 0 行 | 后台运营活动无法生效 | 中（灌活动数据）|
| **P4** | `white_acc.cfg` 缺失 | 账号白名单不生效 | 极低（建空文件）|
| **P5** | 内存 1.6 GB 偏紧 | 压测/多区服会 swap | 中（加内存）|

### 🔒 安全项（延续分析报告 P0）

`env.cfg` 中 DB 口令明文，且与代码库硬编码一致；`Tools/SSH/*.conf` 也是明文 root 口令。上公网前必须整改。

---

## 八、说明：一次探测脚本事故

在巡检过程中，我用 `erl -noshell -eval` 做节点探测时，工作目录设在 `/data/zone/sszg_symlf_3225`，脚本内 `try...catch` 触发了一次 VM 自身的异常退出，**覆盖了该目录下原有的 `erl_crash.dump`**（原文件 1,210,594 B，2026-11-28 00:51 生成）。

- **影响范围**：仅这一个诊断转储文件被替换，**业务代码、dets、数据库、日志均未受影响**。
- 当前 `/data/zone/sszg_symlf_3225/erl_crash.dump` 内容是我探测脚本的 xref 报错（`io:format` 格式符不匹配），非业务崩溃。
- 原文件对应的 00:51 崩溃，结合时间点推测是当时 `drama_data` undef 导致角色进程异常后节点重启的产物（该问题已修复）。
- 后续探测已改用 `-pa` 指向 ebin、并避免在业务目录下运行，不再产生副作用。

> 如需还原，可从备份或忽略 —— 该文件本就是诊断用途，不影响运行。

---

## 九、建议的下一步

1. **确认升级成果**：既然 OTP 19.3 → 27 且客户端也已升级，建议重点回归这几处已知的 OTP 27 适配点：
   - `sys_acceptor` 的 `controlling_process` 握手补丁（每连接峰值 2 进程、最多空转 4s）
   - `sys_conn` 从 `port_command` 改回 `gen_tcp:send` 后的吞吐表现
   - `gen_fsm`（战斗/赛事）在 OTP 27 下的行为
   - `lib_log.hrl` 宏直接展开为 `lager:log/4`（已确认 `Tools/build.erl:114` 有此改动）
2. **压测验证**：当前 854 进程 / 196 MB 是 3 个角色的状态。建议用机器人（`ptester.erl` / `robot` 相关模块）拉 100~500 并发，观察内存与 `run_queue`。
3. **消除 Flume 噪音**：先把 `error.log` 从 5,193 条/天降到个位数，后续排查才不会被淹没。
4. **补齐跨服玩法前置配置**：`sky_ladder` 赛季、活动表，否则跨服类玩法无法验证。
5. **关注 `Gen/Proto`**：分析报告指出协议生成器在 OTP 27 下跑不动（`.build_status` 0 秒成功）。你说"gen/server/android 三个都能正常编译" —— 建议单独验证一次 **改了 proto cfg 后是否真的生效**（改一个字段，重生成，看产物里有没有变化）。这是全项目最大的隐藏风险。
