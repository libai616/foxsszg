# 《闪烁之光》(SSZG) 项目技术分析报告

> 分析对象：`D:\SSZG\sszg_srv`
> 分析方式：全库静态代码审查（只读，未修改任何项目文件）
> 分析日期：2026-11-28
> 报告范围：服务端内核 / 业务玩法 / 协议与配表管线 / 客户端 / Web 后台与运维部署

---

## 目录

- [一、项目速览](#一项目速览)
- [二、总体架构](#二总体架构)
- [三、服务端内核](#三服务端内核)
- [四、业务玩法系统](#四业务玩法系统)
- [五、协议与配表管线](#五协议与配表管线)
- [六、客户端](#六客户端)
- [七、Web 后台与支付](#七web-后台与支付)
- [八、构建与运维部署](#八构建与运维部署)
- [九、风险清单](#九风险清单)
- [十、改进建议](#十改进建议)
- [附录：关键数据汇总](#附录关键数据汇总)

---

## 一、项目速览

### 1.1 基本身份

| 项 | 值 | 证据 |
|---|---|---|
| 产品代号 | `sszg` | `Client/Android/src/config.lua:7` |
| 游戏名称 | **闪烁之光** | `Client/Android/src/config.lua:7` |
| 发行商线索 | 诗悦网络（`shiyuegame.com`） | `Server/CombatEngine/src/server_monitor.erl` |
| 引擎 | cocos2d-x **3.13.1**（2016-09） | `Client/Android/core/.cocos-project.json` |
| 客户端语言 | Lua（5.1.4 / LuaJIT 双运行时） | `core/frameworks/cocos2d-x/external/lua/` |
| 服务端 | **Erlang/OTP**（基线 OTP 19 → 现迁移至 **OTP 27**） | `Server/Tpl/ctl.sh:35`、`Tools/build.erl:114` |
| 后台 | PHP（自研轻量 MVC）+ MySQL 5.5+ | `Web/framework/`、`Server/Tpl/zone.sql` |
| 版本控制 | **无 `.git`**（源码快照，非工作仓库） | 根目录检查 |
| 仓库规模 | **27,637 文件 / 2.08 GB** | 全库统计 |

### 1.2 项目性质判断

**这是一款已经运营多年、高度成熟的仙侠题材卡牌 MMO 商业手游的完整源码包**（含服务端、客户端、运营后台与构建体系），**不是新项目、不是学习项目、不是 Demo**。

判断依据：

1. **活动数量**：340 个活动 ID 宏、33 个 `holiday_*` 模块目录。
2. **数据迁移深度**：`role_data_convert.erl` 有 **79 段**手写版本迁移链。
3. **系统广度**：120 个业务子模块、6 条并行 PVP 赛道、14 个渠道平台接入。
4. **运营痕迹**：`merge/`（合服工具，21 文件）、`voting`（合服投票）、`holiday_merge_goal`（合服活动）。
5. **后期系统**：`arena_peak_champion`（巅峰冠军赛）、`planes`（位面改版）、`element_temple` 等明显是运营后期追加。

### 1.3 代码量（区分手写与生成）

> **重要**：若直接统计全库 `.erl` 会得到「332 万行 Erlang」的虚高结论，其中 **约 88% 是工具生成的配置字面量**。下表区分手写与生成。

| 部分 | 路径 | 文件数 | 行数 | 性质 |
|---|---|---|---|---|
| 业务逻辑 | `Server/Business/src` | 785 | **324,932** | 手写（核心资产） |
| 服务端内核 | `Server/Core/src` | 105 | 21,465 | 手写（含 emysql/lager/thrift 第三方） |
| 战斗内核 | `Server/CombatEngine/src` | 23 | 14,720 | 手写 |
| 共享契约 | `Shared/inc` | 183 | 13,348 | 手写（973 record + 3290 define） |
| **配表产物** | `Server/Data/src` | 200 | **2,883,655** | **工具生成** |
| 协议产物 | `Server/Business/src/proto` | 105 | — | 工具生成 |
| 客户端 Lua | `Client/Android/src` | 1,743 | 566,794 | 手写 |
| PHP 后台 | `Web/` | 124 | 9,989 | 手写 |
| 美术资源 | `Client/Android/res` | 14,956 | — | 资产（819.7 MB） |
| 策划源表 | `Data/Xml/xml_gy` | 211 | — | SpreadsheetML（282.1 MB） |

**真实手写服务端代码约 37 万行**（Business + Core + CombatEngine + Shared）。

### 1.4 各子系统体积

| 目录 | 文件数 | 体积 |
|---|---|---|
| `Client/Android/res` | 14,956 | 819.7 MB |
| `Client/Android/core` | 7,592 | 515.1 MB |
| `Client/Android/src` | 2,012 | 50.0 MB |
| `Data/Xml` | 211 | 282.1 MB |
| `Server/Data/src` | 200 | 86.2 MB |
| `Server/Business/src` | 785 | 14.5 MB |
| `Web` | 650 | 10.7 MB |

---

## 二、总体架构

### 2.1 架构全景

```
┌── 客户端 Cocos2d-x 3.13.1 + Lua ───┐      ┌── 渠道 SDK (14 平台 / 64 文件) ──┐
│ src/  190 配置表 + 108 玩法模块     │      │ 6kw 9377 bingniao eyou funplus  │
│ res/  1,225 套 Spine + 1,055 csb    │      │ manling oppo r2 reyun t31wan …  │
│ XXTEA: .lua → .luac                 │      └───────────────┬─────────────────┘
└─────────┬───────────────────────────┘                      │ HTTP 回调
          │ TCP  [Len:32][Code:16][Payload]                  ▼
          │                                        ┌──────────────────────────┐
          │                                        │ PHP Web 层 (Web/)        │
          │                                        │ /api.php/pf/<平台>/<动作>│
          ▼                                        │ /devapp/  GM 运营后台    │
┌──────────────────────────────────────┐           │ /update/  热更 CDN       │
│ zone 游戏节点（约 120 个常驻进程）    │◄─web_conn─┤ /api/role.php 区列表     │
│   一角色一 gen_server                │ 本地socket└──────────────────────────┘
│   #role{} 215 字段 / 91 子系统        │
│   战斗 = 进程内 gen_fsm               │           ┌──────────────────────────┐
├──────────────────────────────────────┤           │ Gen/ 代码生成管线         │
│ center 中央服（c_*_mgr，跨服权威）    │           │ XML → erl/lua  (配表)    │
│ big_world 跨服大世界（第二套注册中心）│           │ cfg → proto    (协议)    │
├──────────────────────────────────────┤           └──────────────────────────┘
│ MySQL + 20×dets 分片 + ets 缓存       │
└──────────────────────────────────────┘
```

### 2.2 节点类型

| 类型 | 职责 | 配置证据 |
|---|---|---|
| `zone` | 游戏区服，跑玩家角色 | `Server/Tpl/env_zone.cfg`（有 `node_name`/`center_node`） |
| `center` | 中央服，跨服权威数据 | `Server/Tpl/env_center.cfg`（无 `node_name`，自身即中心） |
| `big_world` | 跨服大世界（平级第二套注册中心） | `Server/Core/src/cluster/big_world_srv.erl` |
| `shell` | 运维 shell | `services.erl:36-73` |

`env_zone.cfg` 中 `server_type` 字段取值 `center|zone`，`is_main`、`need_register`、`is_maintain`、`server_full_id`（合服子服列表）等参数印证了"中心服 + 区服"架构。

### 2.3 分层与编译顺序

声明顺序（`dev.sh:31`）：`Core → Data → CombatEngine → Business`

> ⚠️ 实际已被打破：`Server/Core/src/sys/sys_shutdown.erl:51` 依赖 `proto_lib`（位于 CombatEngine），形成 **Core → CombatEngine 的反向依赖**。

---

## 三、服务端内核

### 3.1 启动与监督树

```
main (application)
 └─ lager:start() → application:start([crypto, inets, asn1, public_key, ssl, emysql, main])
     └─ main:start/2 → sup_node:start_link(Type)     %% Type 来自 -extra 参数
         └─ sup_node (one_for_one, 50, 1)
             ├─ sys_env    (transient)  ets:env / ets:game_lock / dets:env.dets
             ├─ sys_code   (transient)  ets:sys_code = {Mod, md5}   热更基础
             ├─ sys_rand   (transient)  随机种子
             ├─ sys_boot   (transient)  db:init() → services:config(Type) 动态挂子进程
             └─ sup_acceptor (simple_one_for_one) ── sys_acceptor × N
```

关键文件：

| 文件 | 职责 |
|---|---|
| `Server/Core/src/main.erl` | 启动器，`APPS` 列表、启停顺序 |
| `Server/Core/src/sys/sup_node.erl` | 顶层监督者 |
| `Server/Core/src/sys/sys_boot.erl` | 引导，动态挂载业务进程 |
| `Server/Core/src/sys/sys_env.erl` | 全局配置（ets + dets 双写） |
| `Server/Core/src/sys/sys_code.erl` | 代码热加载（MD5 增量） |
| `Server/Business/src/services.erl` | 服务中心：`cfg(center)` / `cfg(zone)` 定义进程清单 |

**问题**：`#service.depend_on` 字段（`service.hrl:21`）在 `services.erl` 只有 3 处声明，**全代码库无人读取**，实际启动顺序完全依赖列表书写顺序。

### 3.2 网络层

**模型：多 acceptor + 每连接一进程**（非单进程 handler）。

| 文件 | 行数/大小 | 职责 |
|---|---|---|
| `sys_listener.erl` | 2.3 KB | 建 listen socket，起 80 个 acceptor |
| `sup_acceptor.erl` | 0.6 KB | simple_one_for_one 动态套 |
| `sys_acceptor.erl` | 5.9 KB | accept 循环 + **23 字节握手分流** |
| `sys_conn.erl` | 16.9 KB | 每连接 gen_server：编解码 / 心跳 / 路由 |
| `web_conn.erl` | 7.8 KB | PHP → Erlang 一次性短连接 RPC |

#### 握手分流（23 字节魔数）

| 魔数 | 处理 |
|---|---|
| `game_client------------` | `create_conn(game, 4, Socket)` 游戏连接 |
| `web_conn---------------` | PHP 后台连接 |
| `monitor----------------` / `tester` | 监控 / 测试 |
| `<policy-file-request/>` | Flash 跨域策略 |

#### 包格式

```
[ Len:32 ][ Code:16 ][ Payload ]
```
- 长度上限 `?MAX_LEN = 524288`（512 KB），超限直接断开。
- 分派：`Code div 100` → 模块号 → `mapping:module(game_server, Code)`。

#### 流控（全篇最精妙的设计）

```erlang
%% sys_conn.erl:374-385  简化示意
call(object, Object, Mod, Code, Data) ->
    Object:rpc(ObjectPid, Mod, Code, Data),
    {noreply}.            %% 不调用 read_next
%% 角色进程处理完后回送：ConnPid ! read_next，才读下一包
```

**好处**：连接进程天然背压，防止刷包攻击（源码注释明确写"否则容易被攻击"）。
**代价**：一个卡住的角色会阻塞自己的连接。

#### 心跳与断线

- 服务端每 180s 下发 `1199`（服务器时间）。
- 客户端 10s 一次 `1199`/`1198` 保活；偏差 >5 次判定"加速器"并断开。
- `client_check` 每 60s 检查 `recv_count` 未增长即判掉线。
- 登录 30s 未鉴权强断。

#### OTP 27 迁移补丁（技术债信号）

`sys_acceptor.erl:60-96` 为绕开 OTP 27 的 `controlling_process` 限制，额外 spawn 一个 `hold_socket_until_handoff/1` 进程：

- 最多 sleep 200ms × 20 = **4 秒空转**。
- 连接峰值时进程数翻倍。
- `sys_conn` 发送从 `port_command` 全面改回 `gen_tcp:send`（`:192-206`），注释称 port_command 会丢前几字节。

### 3.3 集群

**真分布式，星型拓扑 + 自研 ETS 注册表。**

| 模块 | 职责 |
|---|---|
| `Server/Core/src/cluster/cluster_srv.erl` | 中心节点侧：登记 zone、维护 `ets:srv` / `ets:srv_id` |
| `cluster_cli.erl` | zone 侧：ping 中心、注册、心跳（3 分钟） |
| `cluster_msg.erl` | 节点级并包器：按 node 分组，一包多发 |
| `big_world_srv/cli.erl` | 第二套平级的跨服大世界注册中心 |
| `Server/Business/src/cluster/cluster_lib.erl` | 跨服调用封装 |
| `cluster_group.erl` | 分组（联盟战等） |
| `cluster_dynamic_group` | **按周动态分组**（跨服赛事调度核心） |

#### 路由机制

```
ets:srv_id  // {子服ID, 主服ID} → Node
  ├─ 本地命中 → apply(M, F, A)
  └─ 否则 → 查 srv_id 拿 Node
       ├─ 有直连 → rpc:call(Node, M, F, A, 20000)
       └─ 无直连 → 绕道中央服转发  ← 避免 O(N²) 全连接
```

**设计亮点**：zone 只与 center 建链，跨服调用绕道中央服转发（`cluster_lib.erl:241-250`），`srv_id` 表天然支持合服后的 ID 映射。

> 🐛 **已确认缺陷**：`cluster_srv.erl:38-50` 的 `case ets:lookup(srv, ID) of [Srv] -> ...; [OldSrv] -> ...` —— 第二个分支 **永远不可达**（`[Srv]` 已匹配所有单元素结果）。意味着节点重连/换 group_id/换 pid 的"信息变更"路径不生效。对照 `big_world_srv.erl:49-70` 用的是 `[Exist] / []`，写法正确 —— 说明这是复制时改错。

### 3.4 热更新

三级链路：

```
main:hotswap_from_shell/0         %% Tools 脚本调用
  → rpc:call(Node, dev, u, [], 120000)
  → dev:u/0 → dev:do_up/2
  → sys_code:up/0
```

`sys_code` 是 **mtime/MD5 增量加载器**：

1. 启动时把 `{Mod, md5}` 灌进 `ets:sys_code`。
2. `up/0` 用 `beam_lib:md5/1` 重扫 `ebin`。
3. 只对 hash 变化的模块 `code:soft_purge/1` + `code:load_file/1`。
4. `up(force)` 用 `code:purge/1` 强清。

**风险**：
- `soft_purge` 失败仅打印，需人工 `u(force)`。
- `ets:sys_code` 与 ebin 不同步时（回滚 beam）会漏更。
- **进程状态跨版本兼容靠 `code_change/3`，而全库绝大多数是空实现** → 热更 record 结构变更必炸。

### 3.5 数据持久化

| 数据类别 | 机制 | 一致性 |
|---|---|---|
| **角色数据** | 内存 → 20 个 dets 分片（`role_1..20.dets`）→ 每 30s 异步搬进 MySQL | 崩溃最多丢 30s，dets 可补 |
| **日志数据** | `db_buffer_server` 内存队列 → 定时批量写 | **可丢** |
| 热数据 | ets + dets 双写（guild/rank/arena/holiday/market） | 靠人工约定 |

#### `db_buffer` 的明确缺陷

1. **写库失败只 `?ERR` 后继续出队**（`db_buffer_server.erl:147-154`）→ **静默丢日志，无重试、无落地**。
2. 队列仅在内存，进程被 `kill`（非正常 terminate）时整批丢失。
3. `batch` 模式拼单条超长 SQL，受 `max_allowed_packet` 与 `send_timeout=10000` 硬约束。
4. `do_insert` 只判断 `is_pid(whereis(Name))`，缓冲进程重建窗口内数据直接丢弃。
5. **覆盖面远小于设计意图**：全库 `db_buffer:send_query` 仅 2 处调用（`log.erl:907,1180`）。

**MySQL 驱动**：emysql 0.2（连接池 + `?` 占位符预编译），默认查询超时 5s。

### 3.6 战斗内核（CombatEngine）

**战斗不是独立战斗服，而是每场战斗一个 `gen_fsm` 进程，跑在角色所在节点。**

```
combat:start/1 → gen_fsm:start(?MODULE, Combat, [])

状态机：
in_init → in_load_map → [in_drama] → in_ready
        → in_round_begin_play → in_action ⇄ in_play → … → combat_end
```

**客户端参与驱动**：`take_ready` / `play_over` / `load_map_finish` / `drama_finish` 都是客户端回调推进状态机。掉线走 `role_disconnect` → 10 分钟兜底。

#### 模块职责

| 模块 | 大小 | 真实职责 |
|---|---|---|
| `combat.erl` | — | 战斗 FSM 主体 |
| `combat_effect.erl` | 157 KB | 伤害计算 |
| `combat_buff.erl` | 108 KB | Buff 系统 |
| `combat_target.erl` | — | 目标选择 |
| `combat_ai.erl` / `combat_util.erl` | 81 KB | AI / 工具 |
| `proto_lib.erl` | 6.9 KB | 协议编解码 + **兼容重打包** |
| `rpc_monitor.erl` | 35 KB | **外挂/脚本号风控**（非协议监控） |
| `server_monitor.erl` | 5.0 KB | 错误聚合上报（HTTP） |
| `recon/` | — | 第三方生产诊断工具 recon 2.3.5 |

> ⚠️ **分层错位**：`rpc_monitor`（风控封号）与 `recon`（运维诊断）放在 CombatEngine 属目录归类错误。`proto_lib` 被 Core 与 Business 依赖，造成反向依赖。

#### `rpc_monitor` 实际能力（防外挂）

- 校验包序号连续性 `Idx =:= CmdIdx + 1`。
- 校验混淆码 `Code0 - (Idx+5) rem 16`。
- 累计 `cmd_err` 达 6 次即按等级/VIP/钻石/高抽道具/IP 数/IDFA 数打标。
- 触发 `auto_lock` → `interdict_time = now + 3650 天` **直接封号**。
- `check_need_captcha` 触发验证码。

#### `proto_lib:repack/2`（技术含量最高的兼容层）

用旧协议描述解析二进制，再按新描述重写 —— 用于**老客户端 / 老录像跨协议版本回放**。仅对战斗协议 `[20000,20002,20004,20020,20027]` 启用。

#### 真正的战斗回放（另有一套）

- `combat_replay_mgr.erl`：`#combat_replay{}` 存 ETS + 定时落 DB，60s 增量清过期录像。
- `combat_replay_server.erl`：gen_server 状态机，按客户端 `play_over` 逐帧推进。
- 分享类型 9 种（切磋/掠夺/天梯/竞技场/公会战…）。
- `replay_hall` 录像大厅可看他人战报。

### 3.7 第三方库清单

| 库 | 用途 | 备注 |
|---|---|---|
| **lager 3.4.1** | 唯一日志后端 | console + 滚动文件（count 10） |
| **goldrush (glc_\*)** | **不是 Protocol Buffers**！是 lager 的查询/过滤器引擎依赖 | `lager_util.erl:478` 用于 trace |
| **gproc (gr_\*)** | **实际未使用** | 全库无 `gproc:` 调用，仅被 goldrush 内部当键值表 |
| **thrift_flume** | Thrift RPC + Flume 日志上报 | **已被 HTTP 取代**，仅剩编译产物 |
| **emysql 0.2** | MySQL 连接池 | — |
| **ranch 1.6.2** | 仅有 `.app` 无源码 | 未启动 |

---

## 四、业务玩法系统

### 4.1 通用骨架

#### 4.1.1 玩家进程模型

**一角色一 `gen_server`**，进程名注册为 `'role_账户_Rid_SrvId'`。

`#role{}` 记录（`Shared/inc/role.hrl`，306 行）：
- **约 215 个字段**
- 其中 **91 个 `m_*` 子系统子记录**（`m_partner`、`m_arena`、`m_holiday_*`、`m_sprite_tree`…）

即"角色 = 巨型扁平元组"，所有系统共享一次 `#role{}` 传参。

进程字典做热缓存：`'@is_role_process'`、`'@role_id'`、`'@conn_pid'`、`send_buff`（批量合包）。

#### 4.1.2 统一 MFA 调度（核心设计）

```erlang
role:apply(sync | async, Pid, {M, F, A})
role:apply(async, all, {M, F, A})     %% 全服广播
%% 回调约定：F([Role | A]) -> {ok} | {ok, NewRole}
```

整个项目的系统间调用都靠这一条通道，**不写死消息类型**，这是非常好的设计。

#### 4.1.3 协议分发

```erlang
handle_info({rpc, Mod, Cmd, Data, IsScript}) ->
    Mod:handle(Cmd, Data, Role)

%% 返回值统一：
ok | {ok} | {ok, Role} | {reply, R} | {reply, R, Role}
   | {sync, Role} | {sync, R, Role}

%% 之后必过两道校验：
role_monitor:check/6        %% 结构校验
rpc_monitor:rpc_do_check/4  %% 风控埋点
```

#### 4.1.4 声明式钩子表（扩展点）

| 钩子表 | 位置 | 条目数 | 作用 |
|---|---|---|---|
| `?do_login` | `role_login.erl` | **约 120 个模块** | 登录时按固定顺序依次调用 |
| `?do_logout` | `role_logout.erl` | 约 120 | 登出同构 |
| `?role_zero_flush` | `misc/var.erl` | **70 条** | 每日 0 点刷新 |
| `?role_five_flush` | `misc/var.erl` | **12 条** | 每日 5 点刷新 |

```erlang
%% var.erl 示例
{all, arena, zero_flush, []},
{all, holiday_dial, zero_flush, []} ...
```

**加新系统 = 在列表里加一行。** 这是全项目最重要的时间轴骨架。

#### 4.1.5 命名约定（读目录名即可懂一半代码）

| 后缀 | 数量 | 职责 |
|---|---|---|
| `*_rpc.erl` | 101 | 协议入口，`handle/3` 巨型 case |
| `*_mgr.erl` | 87 | 单例 gen_server（服务器级状态） |
| `*_lib.erl` | 51 | 无状态算法/工具 |
| `*_ver.erl` | 59 | **数据版本迁移** |
| `c_*_mgr.erl` | 15 | 中央服进程（跨服权威） |
| `*_convert.erl` | — | 记录结构转换 |
| `*_db.erl` / `*_share.erl` / `*_evt.erl` | 少量 | 持久化 / 对外广播 / 事件表 |

**行为统计**：119 个 `gen_server` + 13 个 `gen_fsm`。`gen_fsm` 全部用于赛事/战场状态机。

### 4.2 核心系统清单

#### 4.2.1 角色 / 属性 / 成长

| 模块 | 大小 | 职责 |
|---|---|---|
| `role.erl` | 37 KB | 角色进程本体：MFA 调度、协议分发、定时器、发送缓冲、存盘节流 |
| `role_data.erl` | 29 KB | 加载/保存、`update_power/1`（战力变化扇出同步到 arena/sky_ladder/guild/robot/invite_code） |
| **`role_gain.erl`** | **92 KB** | **全项目最关键的"资产事务"**：`#gain{}`/`#loss{}` 原子执行，失败全回滚 |
| `role_trigger.erl` | — | 事件总线，**316 个 `#evt_*{}` 记录** |
| `role_data_convert.erl` | **312 KB** | **79 段手写版本迁移链** |
| `role_misc.erl` | 45 KB | 改名/称号/膜拜/`calc_power`/`check_open_cond`（30+ 种开服条件 DSL） |
| `role_query.erl` / `role_match.erl` / `role_robot.erl` | — | 跨进程查角色 / 战力匹配池 / **离线镜像机器人**（缓存 3000 个） |
| `feat.erl` / `star.erl` / `planes.erl` / `training_camp.erl` / `role_room.erl` | — | 成就 / 星命 / 位面 / 新手训练营 / 个人空间 |

**`role_gain` 的原子损益 + 回滚是防复制/防刷的核心资产**，配合 `rpc_monitor` + `role_monitor` 双校验。

#### 4.2.2 战斗与关卡

| 玩法 | 模块 | 特点 |
|---|---|---|
| 主线副本 | `dungeon`（5 文件） | 含 `dungeon_stone` 扫荡石、`dungeon_ver` 版本迁移 |
| 神界冒险 | `adventure`（9 文件） | 含 `adventure_action` 54 KB 事件表、`adventure_mine` 矿战 |
| 无尽试炼 | `endless` | 4 系轮流 + buff 选择 |
| 跨服天梯 | `sky_ladder` | 跨服 |
| 世界 BOSS | `boss` / `world_boss` | — |
| 联盟副本 | `guild_dun`（6 文件） | 排行 |
| 位面 | `secret_dun`（7 文件） | `secret_dun_evt` 66 KB 事件格 |
| 神装副本 | `dungeon_heaven`（6 文件） | — |
| 远征 | `expedition`（5 文件） | — |
| 圣夜奇境 | `monopoly_dungeons` / `monopoly_maps` | 大富翁玩法 |
| 最强仙尊 | `primus` | — |
| 位面改版 | `planes`（6 文件） | 含 `planes_war_order` 战令 |
| 元素神殿 | `element_temple` | — |
| 奇遇 | `encounter` | — |

业务侧与战斗内核通过 `Args = #{on_role_combat_end => {Mod, Fun, A}}` 回调解耦，玩法模块只需实现 `combat_over/4`。

#### 4.2.3 PVP（6 条并行赛道 —— 本作最"卷"的部分）

| 赛道 | 模块 | 特点 |
|---|---|---|
| 竞技场 | `arena` + `arena_mgr` + `arena_champion_mgr`(97 KB, FSM) | 排名 + 段位 + 赛季奖励 + 周冠军赛 |
| 精英赛 | `arena_elite`（13 文件） | 中央服/本地两套、镜像、匹配、宣言、战令 |
| 组队竞技 | `arena_team`（10 文件） | 队伍进程 + 大厅匹配 |
| 跨服竞技 | `arena_cluster`(86 KB) + `arena_cluster_champion_mgr`(110 KB) | 按动态分组跨服 |
| 巅峰冠军赛 | `arena_peak_champion` + `c_arena_peak_champion_mgr`(92 KB) | 全球赛 |
| 众神战场 | `zs_war`（4 文件） | 区级战场 + 技能/阵法 |

**统一模式**：`c_*` 中央服权威 + 本地镜像 + `gen_fsm` 阶段推进 + `rank` 排行 + 战斗录像。

#### 4.2.4 养成 / 收集（卡牌 RPG 标准 8 件套）

| 系统 | 模块 | 说明 |
|---|---|---|
| 英雄本体 | `partner`（16 文件） | `partner_lib` 44 KB 属性计算 |
| 英雄装备 | `partner_eqm` | — |
| 神器 | `partner_artifact` | 41 KB，洗练/合成/星级 |
| 神装 | `partner_holy_eqm` | 39 KB |
| 英雄技能 | `partner_skill` | — |
| 皮肤 | `partner_skin` | — |
| 分解 | `partner_decompose` | — |
| 英雄评论 | `partner_comment` | 带中央服 `partner_comment_mgr` |
| 抽卡 | `recruit`（10 文件） | 保底字段 `last_hit_five_star` / `draw_times`，跨服共享卡池 |
| 精灵 | `sprite`（7 文件） | 孵化 / 古树 / 阵型 / 抽奖 |
| 圣器 | `hallows`（6 文件） | 激活/升阶/技能 / `hallows_refine` |
| 圣物 | `halidom` | — |
| 共鸣 | `resonate`（6 文件） | 共鸣石碑 + 提炼 + 水晶共鸣 |
| 阵法 | `formation` + `formation_role` | 中央服 `c_formation_role_mgr` |
| 星命 | `star`（8 文件） | `star_divination` / `star_natal` / `star_tower` |
| 成就 | `feat` | — |
| 称号 | `honor` | — |
| 头像框 | `avatar` | — |

#### 4.2.5 社交

| 系统 | 模块 | 说明 |
|---|---|---|
| 公会 | `guild`（11 文件） | **一公会一 gen_server**，`guild_handle` 70 KB 全部操作入口 |
| 公会附属 | `guild_skill` / `guild_quest` / `guild_mem_red_packet` / `guild_merge` / `guild_log` / `guild_rank` | 技能树 / 活跃 / 红包 / 合会 / 日志 / 排行 |
| 联盟战 | `guild_war2`（8 文件） | 中心服 `c_guild_war_mgr` FSM |
| 公会秘境 | `guild_secret_area`（5 文件） | BOSS + 排行 |
| 公会宝库 | `guild_marketplace`（4 文件） | 一公会一进程 |
| 好友 | `friend`（`sns` 6 文件） | 亲密度 + 跨服好友 `friend_cross` |
| 聊天 | `say`（8 文件） | 世界/私聊/语音/弹幕/举报/敏感词（22 KB） |
| 邮件 | `mail`（6 文件） | `mail.erl` 30 KB，`mail_send_data.erl` **2.2 MB** 批量名单 |
| 交易 | `market`（6 文件） | 金币行 + 银币行（121 KB，玩家自由交易） |
| 排行 | `rank`（8 文件） | 5 个本地区 + 5 个跨服 zone，`rank_listener` 挂 trigger 自动上榜 |

#### 4.2.6 商业化

| 系统 | 模块 | 说明 |
|---|---|---|
| 支付主流程 | `charge`（8 文件） | `charge_mgr` **每 120s 轮询 `mod_charge` 表补未完成订单** |
| 礼包杂项 | `charge_misc` | 53 KB：首充/每日首充/循环礼包/周礼包/三倍返利/皮肤商城 |
| 充值商城 | `charge_mall` | — |
| VIP | `vip` | 经验/等级/特权 + 累充奖励 |
| 卡类 | `month_card` / `week_card` / `month_fund` / `subscriber` / `privilege` | 月卡/周卡/月基金/订阅/特权卡 |
| 礼包 | `lev_gift` / `power_gift` | 等级礼包 / 战力礼包 |
| 战令 | `war_order` / `new_war_order` / `planes_war_order` / `holiday_war_order` | 4 套并行 |

**`charge.erl:gm_fire` 有一张 29 项付费后置钩子表** —— 每一笔订单要扇出到 29 个系统。

### 4.3 `holiday_*` 活动框架（全项目最聪明的设计）

#### 4.3.1 规模

- **33 个 `holiday*` 目录**
- **约 146 个 `.erl`**（占 `mod` 的 **23%**）
- `holiday.hrl` 中 **340 个 `#hd_*` 活动 ID 宏**
- `Server/Data/src` 中 40 个 `holiday_*_data.erl`（`holiday_role_data` 965 KB、`holiday_war_order_data` 936 KB、`holiday_rebirth_data` 500 KB）

#### 4.3.2 数据结构

| 记录 | 职责 |
|---|---|
| `#holiday_total{}` | 总活动：icon / start / end / open_day / merge_day / is_show |
| `#holiday{}` | 子活动：bid / tbid / camp_id / title / ico / **reward** / cli_reward / item_effect / panel_type / condition / sort_val / mail_subject |

**奖励、特效、标题、规则文案全部存在 DB 里，不在代码里。**

#### 4.3.3 编号编址（核心机制）

`holiday_lib:get_tbid/1` —— **加偏移量即可把同一套子活动复用到四条时间线**：

| ID 区间 | 类型 | 地址换算 |
|---|---|---|
| 1000–8999 | 运营活动（`?holiday_type_normal`） | 直接用 |
| 90000+ | **开服活动**（`?holiday_type_opensrv`） | `Bid - 90000` |
| 990000+ | **个人活动**（`?holiday_type_role`） | `Bid - 990000` |
| 9990000+ | **合服活动**（`?holiday_type_mergesrv`） | `Bid - 9990000` |

```erlang
%% holiday_lib.erl:50-53
get_tbid(Bid) when Bid > 9990000 -> Bid - 9990000;
get_tbid(Bid) when Bid >  990000 -> Bid -  990000;
get_tbid(Bid) when Bid >   90000 -> Bid -   90000;
get_tbid(Bid) -> Bid.
```

#### 4.3.4 规则类分发

`holiday_lib:get_mod/1` 按换算后 tbid 的千位段分派：

| tbid 段 | 规则模块 | 规模 |
|---|---|---|
| 1000–1999 | `holiday_rule_charge`（充值） | 118 KB / 32 个 `qry` 子句 |
| 2000–2999 | `holiday_rule_spend`（消费） | ⚠️ 见下 |
| 3001 | `holiday_rule_boss`（活动 BOSS） | — |
| 3000–3999 | `holiday_rule_func`（功能） | 85 KB / 41 个 `qry` 子句 |
| 4000–4999 | `holiday_rule_online`（在线） | ⚠️ 见下 |
| 5000–5999 | `holiday_rule_interest`（趣味） | — |
| 6000–6999 | `holiday_rule_other`（其它） | ⚠️ 见下 |
| 7000–7999 | `holiday_rule_rank`（排行） | 52 KB |
| 8000–8999 | `holiday_rule_desc`（纯展示） | 极小 |
| 90000+ | 递归 `get_mod(get_tbid(Bid))` | — |
| 特殊 | `holiday_accumulate` / `1021` 新版积天豪礼 | — |

统一接口：

```erlang
qry(Holiday, Role)
  -> {RemainSec, MyAim, AimList, ItemEff, IntArgList, CliReward, RankList}
take/4
zero_flush/2
```

> **关于三个缺失模块的实测结论**
>
> `holiday_rule_spend`、`holiday_rule_online`、`holiday_rule_other` 三个模块**在全库中不存在**。初看像是会崩溃的缺陷，但进一步提取 `holiday_role_data.erl` 中全部 **78 个不同 `bid`**（实际全部落在 91000+ 命名空间）后确认：**这三段是历史遗留的死分支，不会在线上被触发**。
>
> 属于"配置收紧后代码没跟上"的技术债，**不是现网故障**。但若将来有人新增 2000–2999 / 4000–4999 / 6000–6999 段的活动配置，会立即 `undef` 崩溃 —— 建议清理或补桩。

#### 4.3.5 开关与计时

| 机制 | 说明 |
|---|---|
| **加载来源（两条）** | ① MySQL `mod_holiday_total` / `mod_holiday_son`（后台实时运营）<br>② 生成的 `holiday_role_data.erl`（开服/合服/精彩的固化活动包） |
| 开服条件 | `open_day_min/max`、`start_open_day`、`condition` DSL |
| 平台定向 | `platform_id` 白名单 / `platform_exclude_id` / `hide_srv_ids` 黑名单 |
| 时间偏移 | `holiday_hour` 全局偏移（测试用），所有 start/end 统一减去 |
| 定时复查 | 上限 20 天一次，防长时间 sleep 漂移 |
| 零点重载 | `handle_info(zero)` → `load/1` 重载 + `holiday_role:zero_flush(all)` |
| 多活动叠加 | 按 `camp_id` 独立计进度，进度存 `var` 的 `tv_val`（带 expire 自动清） |

#### 4.3.6 结论

**活动框架 = 配置驱动（DB 表 + 生成配置）× 编号编址（tbid 偏移）× 规则类模板方法 × 事件总线 × 统一刷新/图标/红点。**

**"新增活动" = 加一个 `#hd_` 宏 + 一个 `qry` 子句 + 一条 DB 配置，不改框架。** 运营节奏完全由后台 SQL + 活动模板决定，**版本迭代不需要发版** —— 这正是长线买量产品（月流水导向）的标准做法。

### 4.4 运营 / 后台能力

| 目录 | 关键文件 | 作用 |
|---|---|---|
| `gm/` | **`gm_cmd.erl` 167 KB**、`info.erl` 40 KB | 数百条 GM 命令；`eprof` 性能采样、进程 dump、按协议号统计 |
| `adm/` | **`adm.erl` 60 KB** | 后台统一 RPC：发邮件、禁言、封号、补单 `pay/9`、改资产、公会管理、`sync_*` 配置下发 |
| `lang/` | `lang.erl`（**仅 9 行**） | `get(Text) -> Text.` **纯直通，i18n 未实现**；但全项目到处 `?T()` 钩子 |
| `merge/` | 21 文件，`merge_main` application | **独立合服工具**：`merge_dao_behaviour` 四钩子 + `merge_dets_*` 处理非 SQL 数据 |
| `db/` | `db.erl` 14 KB | SQL 封装 |
| `log/` | **`log.erl` 62 KB** | 结构化埋点：每一次资产变动 `log:log_assets/3` |
| `eflame/` | `eflame2.erl` | 火焰图性能剖析 |
| `cluster/` | `cluster_lib` / `big_world_lib` / `cluster_group` | 跨服寻址 / 动态分组 |

### 4.5 产品定位与规模估算

**类型**：仙侠题材、**卡牌 + MMO 混合的"重养成 + 重运营"手游**（非纯卡牌，也非真 MMO —— 有 map/unit 场景，但主循环靠菜单式副本）。

**核心循环**：

```
抽卡(recruit) → 英雄养成（10+ 条成长线 → 战力）→ 推图
    → 竞技与排行（6 条 PVP 线）→ 公会长线（副本/联盟战/秘境/宝库）
    → 活动与付费（每日/每周/每档期）→ 回到抽卡
```

**目标用户**：25–40 岁男性，仙侠存量用户；重度日活 + 强公会社交 + 大 R 排行驱动。膜拜 / 红包 / 弹幕 / 头像框 / 空间留言板 —— 完整的大 R 炫耀链路。

**开发规模估算**：

| 部分 | 估算 |
|---|---|
| 服务端 | ~55–70 人月（3–5 名 Erlang 工程师 × 3 年 + 持续运营迭代） |
| 客户端 | ~100–150 人月 |
| **全产品** | **250–350 人月（约 20–30 人团队 3 年）** |

且已迭代数十个版本（`role_data_convert` 79 段、340 个活动 ID、`arena_peak_champion` 等后期系统）。

---

## 五、协议与配表管线

### 5.1 管线总览

```
Data/Xml/xml_gy (282 MB SpreadsheetML)
        │
        ├─── Gen/Data/cfg/*.erl (217 个声明式 schema)
        │         │  「哪张 sheet、哪列、生成什么访问器」
        │         ▼
        │    Gen/Data/core_src (gen_data + cb_fun_* + xml_parse)
        │         ├──► Server/Data/src/*.erl   ← 288 万行字面量 → Server/Data/ebin/*.beam
        │         ├──► Client/Android/src/config/*.lua (明文)
        │         └──► Gen/Data/out/           ← 兜底目录
        │
Gen/Proto/cfg/*.erl (103 个手写 #rpc{})
        │
        └─── gen_proto.erl
                  ├──► tpl/server.tpl.erl  → Server/Business/src/proto/proto_*.erl (105)
                  ├──► tpl/rpc_cfg.tpl.erl → rpc_cfg.erl (1479 条 get/1)
                  └──► tpl/client.tpl.lua  → Gen/Proto/cli/proto_mate.lua (628 KB)
                                                  → Client/Android/src/sys/net/
```

### 5.2 协议管线

#### 定义位置

**协议不是 XML/Excel，而是手写 Erlang 的 `#rpc{}` record 列表。**

每个 `Gen/Proto/cfg/proto_XXX.erl` 导出：
- `info/0` —— 描述 + 需要 `-include` 的 hrl 列表
- `cfg/0` —— `#rpc{}` 列表

`#rpc{}` 结构在 `Shared/inc/protocol.hrl`：`code / req / reply / req_desc / log_title / autozip / condition`。

字段类型：`int8/uint8/int16/uint16/int32/uint32/int64/uint64/float/double/string/binary/byte` + 复合 `{array, ...}` / `{tuple, ...}` / `{rec, ...}`。

#### 编号规则

**模块号 = 协议号 div 100**（`mapping.erl:37`）。

| 段 | 系统 | 示例 |
|---|---|---|
| 100–199 | 基础系统 | 101 登录、102 地图、103 角色、104 任务、105 背包、108 邮件、110 伙伴、113 星命、127 聊天、129 排行、130 副本、135 公会、141 签到、164 成就、166 活动、199 录像 |
| 200–299 | 战斗/活动/跨服 | 200 战斗、202 竞技场、206 冒险、210 充值、231 位面、249 精英赛、256 跨服竞技、262 跨服冠军赛、272 组队竞技、277 巅峰冠军赛、291 英灵武神殿 |

编号越大越新。空洞编号（106/107/140/204/240/244）是被注释或未启用的系统。

#### 运行时

```
proto_lib:pack(Cmd, Data) → mapping:parser_mod(Code) → proto_XXX:pack(Code, srv, Data)
```

生成的 pack 子句是**直接位语法拼二进制**：

```erlang
<<(byte_size(D_a_t_a)+2):32, Code:16, D_a_t_a/binary>>
```

客户端**不执行生成函数**：`require("sys.net.proto_mate")` 后交 `cc.SmartSocket:loadSendMateData/loadRecvMateData`，由 C++ 层按 `{name, type}` 描述表编解码。

#### ⚠️ 关键问题：协议生成器已跑不动

| 证据 | 内容 |
|---|---|
| `Gen/Proto/Dev.sh:248` | 明确检测 `gen_proto.beam` 是 OTP19 产物、OTP27 无法加载 |
| `Gen/Proto/.build_status` | `Gen_Proto: srv=104 cli=2 (0s)` —— **0 秒即"成功"** |
| 对比 `Gen/Data/.build_status` | `Gen_Data: srv=200 cli=190 (41s)` —— 正常的 41 秒 |

**结论：协议全是历史预生成产物，改 cfg 不会生效。** 任何协议变更必须在 Linux + OTP19 环境重建生成器。**这是当前最大的工程风险点。**

#### `proto_200.official.erl` 是什么

**不是渠道/官方版本差异，而是"官方预构建产物"。**

`gen_proto.erl:69-70` 把模板占位符 `{{pack_mate_fun}}` / `{{convert_data}}` 填成空串 → **当前生成器无法产出** `pack_mate/1` 和 `convert_data/2`。于是 `Gen/Proto/Dev.sh:114-120` 无条件用该文件覆盖 `proto_200.erl`（两者 MD5 相同）。

它的作用是为**老客户端协议兼容**服务：`pack_mate(Code)` 返回字段类型码序列（如 `pack_mate(20002) -> <<11,4,6,7,9,1,...>>`），`proto_lib:repack/2` 拿旧端上报的 mate 与新 mate 逐字段比对，缺失字段补默认值重打包。

### 5.3 配表管线

#### 源数据

`Data/Xml/xml_gy/` 是 **Excel/WPS 另存的 SpreadsheetML 2003 XML**，一个 `<Workbook>` 内含多个 `<Worksheet>`。

| 超大表 | 体积 |
|---|---|
| `planes_robot_data.xml` | **77 MB** |
| `unit_part1_data.xml` | 36 MB |
| `unit_part3_data.xml` | 14 MB |
| `robot_data.xml` | 12 MB |
| `repair_data.xml` | 11 MB |

#### 为什么 cfg 与产物差 100 倍

**二者根本不是同一类东西：**

| | `Gen/Data/cfg/arena_peak_champion_data.erl` | `Server/Data/src/arena_peak_champion_data.erl` |
|---|---|---|
| 体积 | 5,652 B | 1,558,533 B（**276×**） |
| 性质 | **配方**（schema） | **数据本体** |
| 内容 | 哪张 sheet、哪列、生成 `get_robot/1`、`rank_reward/1` | 上万行 `get_robot(101) -> #{...};` 字面量函数子句 |

#### 不是 1:1 映射

217 个 cfg → 200 个服务端模块，因为存在：
- **共用 target**：`unit_other_part_data → unit_data.erl`、`skill_other_part_data → skill_data.erl`、`role_data → role_career_data.erl`
- **分片合并**：`unit_part1/2/3_data` 由 `unit_data.erl:86` 的 `all_ids()` 汇总
- **43 个 src 模块无同名 cfg**（来自 `map_src/`、`tpl/` 手写或旧产物）

#### `Gen/Data/out/` 不是"双份输出"

而是 `?DEF_PATH "./out/"` 的**兜底目录**：目标目录不存在或该模块 `error` 标志为真时回退到这里。

现存 3 个文件正是兜底/失败的痕迹。其中 `game_assets.hrl` 由 `item_data.erl:533` 的 `write_file("../../server/inc/", "./out/", ...)` 产生 —— `server/inc` 已不存在故落 `out/`，与 `Shared/inc/game_assets.hrl` 哈希相同。

#### ⚠️ 最大的资源隐患

| 文件 | 源大小 | beam 大小 |
|---|---|---|
| `planes_robot_data` | 40 MB / **1,020,486 行** | **51 MB** |
| `unit_part1_data` | 9.08 MB | 7.79 MB |
| `repair_data` | 2.05 MB | 3.07 MB |
| `unit_part3_data` | 3.56 MB | 3.05 MB |
| `robot_data` | 2.53 MB | 2.47 MB |
| **`Server/Data/ebin` 合计** | — | **95.3 MB** |

且 `Tools/build.erl:118` 默认带 `{hipe, [o3]}` —— 对 100 万行字面量子句是"编译分钟级 + 数 GB 峰值内存"的组合。

### 5.4 `Shared/inc/` 的作用

**183 个 `.hrl`、686 KB、973 个 `-record` + 3290 个 `-define`。**

被 `Tools/Dev_common.sh:build_run` 以 `-I $ROOT/Shared/inc` 注入**所有服务端层**（Core/Data/CombatEngine/Business）的编译。

它是「服务端四层 + 生成器」的公共结构层。**客户端并不直接读它** —— 客户端只通过 `proto_mate` 的类型码 + lua 配置镜像同样的数值语义。

| 头文件 | 内容 | 作用 |
|---|---|---|
| `protocol.hrl` | `#rpc{}`、`#module{}` + `?proto_int8=1 … ?proto_uint64=12` | 协议管线的中心契约 |
| `attr.hrl` | 注释"由 attr.xml 自动生成"，`?attr_type_atk=1` | 属性枚举 |
| `item.hrl` | `#item{id, base_id, type, enchant}` + `?item_ver=3` | 物品结构 |
| `game_assets.hrl` | `?assets_coin=1`、`?assets_gold=3` | 资产生成枚举 |
| `role.hrl` | `#role{}` 215 字段 + `?ROLE_VER = 78` | 角色结构 |

### 5.5 客户端配置加密与热更

- **配置**：`Client/Android/src/config/` 428 个文件（明文 `.lua` + 密文 `.luac`）。
- **加密**：`Tools/xxtea_pack.py sync src packed --keep=main.lua,config.lua`
  - `SIGN = b"shiyuegame"`、`KEY = b"JYDYdpyRecDuHQc8"`
  - 严格复刻 cocos2d-x xxtea（小端、`include_length=1`）
- **差分**：`Tools/gen_update.py`（412 行）对 `packed/` 与线上基线做 MD5 diff → `zip/assetsN.zip`、`inc_ver/<N>/`、`version2.txt` 自增、`url_config.lua`
- **`abstdiff.erl` / `chunkdiff.erl` 与客户端无关**：它们比对 beam 的 `raw_abstract_v1` 抽象码 form 差异与各 chunk 大小，用于服务端热更包一致性验证

### 5.6 管线问题汇总

| 问题 | 证据 | 影响 |
|---|---|---|
| **协议生成器不可运行** | `Gen/Proto/Dev.sh:248`、`.build_status` 0 秒 | 改协议需重建 OTP19 环境 |
| **巨型配表** | 40 MB erl / 51 MB beam / ebin 95 MB | 编译慢、内存高 |
| `proto_114.erl` 是孤儿 | 47 个 `pack/3` 全是 `113xx`，mapping 无 114 | 死代码 |
| `mapping.erl:41` 引用 `proto_12` | 但 `cfg/` 与产物**都没有 proto_12** | 该协议号一旦调用直接 `undef` 崩溃 |
| `proto_200` 双源维护 | cfg + official 两份，脚本强制覆盖 | 改 cfg 会静默丢失兼容层 |
| 客户端产物漂移 | `proto_mate.js` 比 `.lua` 旧 4 天 | H5/JS 端协议表可能过期 |
| 路径硬编码 | `gen_proto.erl:15` 写死 `../../server/src/proto/` | 靠脚本造目录+搬运，任一变化即失败 |

---

## 六、客户端

### 6.1 技术栈

| 项 | 结论 | 证据 |
|---|---|---|
| 引擎 | **cocos2d-x 3.13.1**（2016-09-13），完整源码在库内 | `core/.cocos-project.json`、`core/frameworks/cocos2d-x/CHANGELOG` |
| Lua 运行时 | **双运行时**：arm64-v8a 用 **Lua 5.1.4**（`lua_static`），armeabi-v7a 等旧 ABI 用 **LuaJIT** | `external/lua/lua/lua.h:9`、`lua-bindings/proj.android/Android.mk:24-32` |
| 渲染 | OpenGL ES **2.0**（无 GLES3/Vulkan），RGBA8888 + 24 深度 | `AndroidManifest.xml:13`、`AppDelegate.cpp:31-37` |
| 分辨率 | 设计 **720×1280 竖屏**，`FIXED_WIDTH`，宽高比 >1.78 回落 `FIXED_HEIGHT` | `config_init.lua:15-27` |
| 音频 | Fmod Ex + CocosDenshion | `runtime/Debug.win32/fmodexL.dll` |
| 网络 | 自研 C++ `SmartSocket`（libevent + curl + openssl） | `game_core/net/SmartSocket.cpp` |
| 骨骼动画 | **Spine 3.4 二进制**（`.skel`），1,225 套；无 DragonBones | `res/spine/E20000/action.skel` 头部 `3.4.0` |
| UI 框架 | **Cocos Studio 2.x（`.csb`）**，非 FairyGUI | `base/baseview.lua:630-640` |

**`core/`** 既有引擎与自研 C++ 完整源码（`cocos2d-x` 6,204 文件 + `game_core` 1,323 文件），也有预编译静态库。**没有**预先构建的 `libcocos2dlua.so` —— 必须由 ndk-build 现场编译。

**`runtime/`** 只有 `Debug.win32/`（22 文件，含 `game.exe`、`lua51.dll`、135 MB `game.pdb`），是 Windows 调试运行时，**不是热更运行时**。

**`build_tools/`** 没有 ant/gradle，是手工现代管线：NDK `27.2.12479018` + JDK 21 + build-tools 35.0.0 + platform android-36，`aapt2 → javac → d8 → zip -0 → zipalign -P 16 → apksigner`；`minSdk 21 / targetSdk 34`，ABI **arm64-v8a + armeabi-v7a**，强制 16 KB 页对齐。

### 6.2 架构

**风格：自研轻量 MVC + 单例控制器**（不是标准 MVVM）。

基类链：`BaseClass → BaseController / BaseView / UITemplate`（`base/baseclass.lua` 手写元表继承）。

| 层 | 文件数 | 职责 |
|---|---|---|
| `base/` | 4 | 引擎无关基类 |
| `sys/` | 15 | 全局基础设施：`render_mgr` 主循环、`global_time_ticket`、`global_event`、`net/{gamenet,proto_mgr,smartsocket}`、`sys_env` |
| `util/` | 17 | 纯算法：astar、heap、tile_util、gamemath、sorttool |
| `common/` | 42 | 通用控件与资源管理：`resources_cache/load/load_mgr`、`view_manager`、`queue_manager` |
| `game/` | 108 个玩法模块 | 其中 view **805** / controller **108** / model **105** |
| `config/` | 190 lua + 238 luac | 31.3 MB 策划表 |

典型模块结构：`hero_controller.lua` + `hero_model.lua` + `hero_vo.lua` + `view/hero_*.lua`。

> `src/packages/mvc/{AppBase,ViewBase}.lua` 存在但**从未被 require** —— MVVM 迁移的半成品死代码。

### 6.3 启动流程

```
main.lua
  ├─ 设置 cc.FileUtils 搜索路径（可写目录 unzip/ tryver/ 优先于包内）
  ├─ require config_init / config（失败回落 config_demo）
  └─ cocos.init
       ▼
   sdk_function → FileUpdate:create():ver_load_start()
        ├─ 判强更、清缓存、播开屏 resource/login/logo.mp4
        ├─ 下载 url_config_<platform>.lua → 拿 URL_PATH / VerPath / UPDATE_VERSION_MAX
        ├─ 拉 web_func 插更脚本
        └─ update_net_version()  二选一：增量 / 整包
             ▼
        update_finish()
        ├─ 分批 require GameModule 与预载图集（每帧 4 个模块 / 1 个图集）
        └─ initInstance() 逐帧实例化所有带 getInstance 的全局表
             ▼
        beginGame()
        ├─ replaceScene(ViewManager:getMainScene())
        └─ LoginController:openView(user_input)
```

### 6.4 资源体系（`res/` 14,956 文件 / 819.7 MB）

| 类型 | 数量 | 体积 | 说明 |
|---|---|---|---|
| `.png` | 7,801 | **704.0 MB** | spine 2,997 + resource 4,804；均值 92 KB，>500 KB 有 232 张 |
| `.jpg` | 222 | 43.0 MB | 大背景 / 活动图 |
| `.mp3` | 334 | 27.8 MB | battle 185 / dubbing 70 / common 40 / drama 25 / scene 11 |
| `.ttf` | 2 | 15.4 MB | `mini.ttf`、`title.ttf` 各 ~8 MB |
| `.skel` + `.atlas` | 2,658 + 2,658 | 15.4 + 3.6 MB | **1,225 套 Spine**（957 特效 / 268 角色） |
| `.csb` | 1,055 | 7.9 MB | 99 个 UI 目录 |
| `.plist` | 215 | 1.7 MB | **215 个图集**，与同名 `.png` 100% 配对 |
| `.fsh` | 6 | ~0 | grey / grey@alpha / darkness / frozen / stroke / blur |

> ⚠️ **图集使用率极低**：`resource/` 里 4,804 张 png 只有 215 张属于图集，**4,589 张（95.5%）是散图** —— `item/` 1,154、`skillicon/` 480、`action_icon/` 272、`functionicon/` 139、`headicon/` 129、`bufficon/` 120 全无 plist。**这是 DrawCall 的结构性隐患。**

### 6.5 两个需要纠正的常见误判

#### ① `.luac` 不是 Lua 字节码

用仓库自带 `xxtea_pack.py decrypt` 对 **266 个 `.luac` 全量解密**实测：

- 265 个带 sign，1 个（`all_res_file.luac`）明文
- **266/266 解出的都是 Lua 源码，字节码 0 个**

**结论：加密层级 = 「源码级 XXTEA」，零编译、零混淆增益。一条命令即可还原全部客户端逻辑。**

且 `.csb / .skel / .atlas / .mp3 / .ttf` **完全不加密**（`Dev.sh:142-204` 只处理 `.lua` 与 `.png/.jpg`）。

密钥硬编码：`Tools/xxtea_pack.py:20-21`、`core/frameworks/game_core/ccapi/CCGameMain.cpp:87-91`、`Tools/cfg.ini`。

#### ② `abstdiff.erl` / `chunkdiff.erl` 与客户端热更无关

它们是**服务端 Erlang beam** 的抽象码/chunk 调试脚本（`beam_lib:all_chunks` / `abstract_code`），用于判断两个 beam 实质是否等价。

### 6.6 热更新

**双轨并存**，由 `UPDATE_MODE_BY_INC` 切换（`file_update.lua:365-373`）：

| 方式 | 机制 |
|---|---|
| **整包 zip** | cocos 原生 `cc.AssetsManager:new(url, "%s/version2.txt")`，下载 `zip/assets<N>.zip` |
| **自研单文件差分** | 拉 `inc_ver/<N>/inc_ver.lua` 清单（`path → {file=<md5名>, size, ver}`），按 `size` 校验去重，用 `cc.CCGameDownload` **多线程**下载 `inc_ver/<N>/xxx.g`，每帧 10 个 `renameFile` 合并 |

> **没有二进制 diff（bsdiff）** —— 差分粒度是**整文件替换**。

**强更与清理**：`BUILD_VERSION` / `NOW_VERSION` 变化或 `__clear_ver_file` 时删除 `writable/{assets,tryver,voice}` 全量重下。另有 `tryver/` 体验服双轨目录。

**脚本加密流水线**：

```
xxtea_pack.py sync src → packed/src（增量，keep main.lua/config.lua）
  → sync res --ext=png,jpg
    → rsync --delete 到 proj.android/assets/{src,res}
      → 生成 all_res_file.luac 清单（16,787 行）
        → zip -0 打 APK
```

### 6.7 SDK 与渠道

统一入口：`sdkCallFunc(funname, str1, num1, num2, str2)`
→ `src/sdk_function.lua` → `device.sdkCallFunc`（toluabind）
→ `game_core/platform/android/java/src/com/game/core/GameHelper.java:47-105` 的 `switch`
→ 各渠道 `GameSdkActivity`

**多渠道打包靠目录覆盖**：`game_core/platform/android/target/` 下 **12 个平台 × 16 个二级渠道**（`manling` 8 个；`sy` 6 个含各自 `wxapi/WXEntryActivity.java`），每个 target 带自己的 `GameSdkActivity.java` + `AndroidManifest.xml` + 五套 density 图标。

接入的三方 SDK：世纪月 `SYSDK`、微信、QQ、腾讯统计 MTA、`trackingIOsdk`、`safekeyboard`、Bugly、讯飞语音、**Youme 语音**、腾讯云 COS 头像存储。

> ⚠️ **arm64 阉割**：`stubs_android.cpp` 给 Bugly 与讯飞语音打空实现；`GameHelper.java` 中 `if(funname.startsWith("speech")||funname.startsWith("audio")) return -1;`（标注 `SSZG_NO_SPEECH`）。**64 位包语音识别与崩溃上报已关闭**。

### 6.8 性能与包体

#### 包体（最大工程风险）

- 估算 **APK 约 830–870 MB**。
- `Dev.sh:232-250` 把 `packed/res` 全量 rsync 进 assets（819.7 MB）。
- `:378-393` 两个 ABI 的 `.so` + dex + `zip -0` **存储不压缩**。
- 脚本里**找不到任何首包裁剪/白名单/obb 逻辑**。

> **对比**：边玩边下模式（`IS_REQUIRE_RES_GY` + `all_res_file.luac` 清单 + `resources_load_mgr.lua`）本可以把首包压到几十 MB，但 `src/config.lua:33` 当前为 `false`。
>
> 该包体**无法满足 Google Play 100 MB 限制**，只能走自渠道分发。

#### 优化手段（存在但不成体系）

1. `SkeletonCache` 按前缀复用 `spSkeletonData` + LRU 释放。
2. 默认像素格式 **RGBA4444**，`EQUIPMENT_QUALITY == 3`（高配）时切 8888。
3. 列表项对象池复用（`pool_list`）、战斗单位池（`battle_role_pool`）。
4. `ResourcesCacheMgr` 引用计数 + 延迟回收。
5. 6 个自定义 `.fsh`（描边/灰度/冻结/模糊/暗化）替代多次渲染。
6. **分帧加载三处**：模块每帧 4 个、图集每帧 1 个、控制器每帧 4 个。

未见 `SpriteBatchNode` / 自动合批，未见资源级 LOD。`main.lua:24-26` 注释直接承认"手机高低配"只在 5 处参与。

---

## 七、Web 后台与支付

### 7.1 定位

`Web/` **不是官网**，是三套东西拼在一个 PHP 部署根：

| 入口 | 物理路径 | 角色 | 鉴权 |
|---|---|---|---|
| `/api.php/pf/<平台>/<动作>/` | `Web/www/api.php` → `Web/api/api/platform/` | 渠道支付/登录/礼包 | 各渠道 SDK 自签 |
| `/api/role.php` | `Web/api/role.php` → `Web/sszg/routes/server.php` | 客户端服务器列表 | **无**（`Sign.php` 已写但未调用） |
| `/devapp/` | `Web/dev.app/www/index.php` | GM / 研发后台 | 仅 `sign`，无密码 |
| `/update/` | `Web/update/` | 热更包 CDN | 无 |
| `/`、`/index.php/*` | `Web/index.php` | 引导页 + 埋点兼容 | 无 |

### 7.2 PHP 框架

- **路由是"文件即路由"**：`api.php` 把 `PATH_INFO` 切 3 段，`pf` 前缀映射到 `api/api/platform/<平台>/<动作>.php`。
- `_init.php` 用 `getenv('ROOT')` 拿部署根 —— `ROOT` 由 nginx `fastcgi_param ROOT` 注入（`vhost.conf`），这是整机模板与代码目录解耦的关键。
- 自研 MVC（`Web/framework/`，21 文件）：`App.php` 单例 kernel（`funcs/classes/instances/routes` 四张表实现服务定位器），`DB.php` 是 PDO 封装带嵌套事务计数器，另有 `Form/Pager/Upload/Util/OS/SSH/Git`。
- **`Router.php` 只有 12 行空壳**，真实路由表硬写在 `dev.app/init.php` 的 40 余条 `App::route()`，且只做**全等匹配**。
- **没有 RBAC** —— 只有"session 里有没有 username"一个开关。

### 7.3 PHP → Erlang 通道

`Erlang.php` 依赖 PEB 扩展，是**历史遗留**。实际在用 `Web/global.php` 的 `erl()`：

```php
// 原生 socket 连 127.0.0.1:$cfg['port']
// 先写握手串 "web_conn---------------"
// 再发 pack('n', len) + json
// 报文：[platform, ts, md5(platform.ts.server_key), format, M, F, args]
```

对端 `Server/Core/src/sys/web_conn.erl` 做三件事：
1. `auth_web_ticket`（时间差 <30s 且 ticket = `md5(Platform.Ts.ServerKey)`）
2. `auth_mfa`（**只放行 `adm` 模块**）
3. `format_web_args` 按 `[i,b,[{i,b,i}]]` 格式串把 JSON 值转成 Erlang 类型

### 7.4 `Web/www` vs `Web/dev.app`

- `www/` 是 nginx 站点根。
- `dev.app/` 是独立的 MVC 应用（240 文件）。
- ⚠️ **`Web/www/devapp` 是 `Web/dev.app/www` 的完整副本**（163 文件、3,618,421 字节完全一致）—— 打包时未做软链留下的冗余。

### 7.5 后台功能模块

| 模块 | 能力（全部通过 SSH 在构建机执行 `bash dev.sh ...`） |
|---|---|
| `server` | 编译服/配置、热更、更新 SVN、生成地图、启停、状态、数据校验、**任意命令** `server/cmd` |
| `client` | 加密 Lua/Res、生成协议、打 APK/IPA、热更 zip、rsync 资源、**任意命令** `client/cmd` |
| `release` | 基于 git tag 的版本浏览与 diff 汇总 |
| `diffdata` | `dev.sh git diff` 比对 data/*.erl、config/*.lua，红绿高亮 |
| `makedata` / `tools` | 单表重生成、上传配置、下载 beam/luac |
| `lab` | 活动测试服：改系统时间、改开服时间、同步代码、热更、reload_shop |

### 7.6 充值链路

```
渠道服务器
  │ ① POST /api.php/pf/<pf>/callback|pay|dan
  ▼
Web/api/api/platform/<pf>/*.php
  ├ ② 渠道签名校验（md5 / sha1+RSA / AES）
  ├ ③ API::getExt(透传串) 解析 rid$$platform$$zone$$channel$$pkg_id$$pkg_name$$cps
  ├ ③' checkPayAccount(rid, platform, zone, 渠道账号)  ← 直查 role.account 防串号
  ├ ④ 回调网关卡：API::getUrlHost(zone, pf) 拼 s{zone}-{pf}-sszg.shiyuegame.com
  │     → callRemoteApi() curl 转发到"角色所在区服"
  ▼
PayApi::pay(orderId, amount, ext, category, currency)
  ├ ⑤ SELECT sn FROM mod_charge（幂等）
  └ ⑥ erl('adm','pay', "[i,i,b,i,b,f,b,i,b]", [...])
        ▼ web_conn.erl → auth(ticket<30s) → apply(adm, pay, Args)
        ▼ adm:pay/9
             ├ 按 srv_id+rid|name 查 role
             ├ charge_data:get(PackageId) 校验金额档位（不符则降级 PackageId=0）
             ├ INSERT mod_charge（sn UNIQUE，重复返回 ORDER_EXISTS）
             └ charge:notice(Rid, SrvId, Sn)
                   ├ 在线 → role:apply(async, ...) 立即发货
                   └ 离线 → ets:insert(charge_sn) 上线补发
        ▼ charge:pay/3 读 status=0 订单 → do_deal_charge 发 gold/vip_exp/items
             → update status=1, time_deal → 写 log_assets
```

**回调网关模式很聪明**：渠道只配一个回调域名，网关解析出 platform/zone 后用 `API::getUrlHost()` 按 `s{zone}-{platform}-sszg.shiyuegame.com` 转发到具体区服，省掉每服配置。

### 7.7 渠道清单

**14 个 platform 目录 / 64 文件**：`6kw / 9377 / bingniao / eyou / funplus / manling / oppo / r2 / reyun / sszg / sy / sygame / syhw / t31wan`

签名方式不统一（历史包袱）：

| 渠道 | 签名方式 |
|---|---|
| `SYGAMESDK` | `sha1(rawurlencode(k=v)&… + secret)` |
| `SYSDK.verifyPaySign` | `md5` 与 **RSA `openssl_verify`** 双模 |
| `EYouSDK.createSign` | `md5(依次拼接值 + secret)` |
| `OPPOSDK` | **`AES-128-CBC`**（`APP_SECRET` 前 16 字节做 key 和 IV，`OPENSSL_NO_PADDING`） |

**账号比对是防串号的关键**：`9377_<username>`、`bingniao_<userId>`、`6kw_<uid>`、`EYouSDK::setPayAcc()` 按 gameid 加地域前缀。

> **OPPO 特殊**：`api/platform/oppo/` 只有 `callback.php`、`gift.php`、`OPPOSDK.class.php`，**没有支付接口** —— OPPO 支付走 `sy`/`sygame` 融合 SDK。`charge_oppo_acc_data.erl` 是一张 `get(OPPO账号id) -> uid` 纯映射表，说明做过 OPPO 账号体系迁移/合并。

### 7.8 账号与登录

**Web 侧不承担账号登录** —— 登录是 TCP 网关（Erlang）的事。Web 只做两件：

1. `role.php` 输出服务器列表 + 该账号已有角色（Lua 表格式）。
2. `api.php/pf/<pf>/login` 代校验第三方 session。

> ⚠️ `sszg/config.php` 里 `sign_key` 与 `Sign::check` 虽已实现，但 `ServerRoute::role()` **并未调用**；`api.php` 只返回硬编码 `'auth' => 'asdfasfasfasf'`。`server_list` 表也**不在** `zone.sql` 里。

**防沉迷/实名**：`zone.sql` 有 `role_auth_adult` 和 `role.identity`，但 `Web/` 全目录 grep `防沉迷|实名|identity|idcard|adult` **零命中** —— 未成年限制完全在 Erlang 内，PHP 未参与。

### 7.9 热更新分发

- **加密**：`xxtea_pack.py` 严格复现 cocos2d-x xxtea，输出 `"shiyuegame" + xxtea(data, key="JYDYdpyRecDuHQc8")`；按 mtime 增量。
- **打包**：`gen_update.py`（412 行）：
  - `base = Client/Android/packed`，`old = Web/update/update_android_demo/assets`（线上最新全量基线）
  - 双侧 MD5 全扫 → add/change 复制进 `old`（**`old` 同时充当下一轮 diff 基线**）
  - `zip/assets<N>.zip`（arcname 必须带 `assets/` 前缀）
  - `inc_ver/<N>/<md5>.g` 单文件 + `inc_ver.py/.lua` 累计清单
  - `version2.txt` 自增、`min_version2.txt`（低于此版本强制重启更新）、`tryver.txt` 体验服双轨
  - `publish()`：共享 zip 到 `Web/update/update_all/`，curl 自检 6 个 URL

> 当前 `version2.txt = 0`、`min_version2.txt = 0`、`VerPath = {}` —— **尚未发过版**。

---

## 八、构建与运维部署

### 8.1 统一构建入口

根 `dev.sh`（764 行，**GBK 编码**）+ 9 个子系统 `Dev.sh`（`Client/Android`、`Gen/Data`、`Gen/Proto`、`Server/{Core,Data,CombatEngine,Business}`、`Web`、`Web/dev.app`），共享 `Tools/Dev_common.sh`。

**自定义 `dispatch()`**：最长前缀拼接派发 —— `Server Make Data` → 先试 `fun_Server_Make_Data`，再 `fun_Server_Make`，再 `fun_Server`。

**统一 CMake 风格输出**：`Scanning dependencies of target <目标>` / `[ 0%] Building Erlang object src/xxx.erl` / `[100%] Building Success Out=>[<目录>] Count[<数量>] Time[<耗时>S]`。

### 8.2 运维命令矩阵

| 组 | 命令 | 作用 / 产物 |
|---|---|---|
| **Client** | `Lua [名称]` | xxtea 加密 lua（带名单个 / 不带全量增量）→ `packed/src` |
| | `Res` | 全量加密 png/jpg → `packed/res` |
| | `Make [Publish\|Debug]` | 出 APK 并签名 → `Release/Apk/sszg_<label>.apk` |
| | `Update` | `gen_update.py android demo` → `Web/update/update_android_demo` |
| **Server** | `Make [层]` | 四层顺序 Core→Data→CombatEngine→Business |
| | `Clean [层]` | 清 beam + `.build_status` |
| | `Pack <VER> [all\|server\|web]` | 汇总 → `Release/Server/<VER>/`，**beam <100 视为编译不全** |
| **Gen** | `Data [模块]` / `Proto` / `Clean` | XML→erl/lua；cfg→协议 erl + `proto_mate.lua` |
| **Host** | `SSH <IP> <端口> <账号> <密码>` | 写 `Tools/SSH/<ip>.conf` |
| | `Scan [IP]` | 远程探测版本目录与 `version2.txt`，与本机比对写 `.scan_result` |
| | `Check` | 打印需更新主机表 |
| | `Run` | 上传版本包 + 热更包，回写状态 |
| **Web** | `Status/Install/Reload/Test/Clean/Diff` | `www` 软链、渲染 `env.php`、`nginx -t && -s reload`、curl 冒烟 |
| **DevApp** | `Status/Login/Test/Init/FixPerm/Clean` | 算 `sign=md5(web_api.key+project_id)` 生成登录 URL、重建软链 |

### 8.3 部署模板（`Server/Tpl/`）

| 文件 | 作用 |
|---|---|
| `sys.config` | **只配 lager**（console + `lager_log/error.log` + `console.log`，滚动 10 份） |
| `env_zone.cfg` | zone 节点配置：`node_name / center_node / group_id / is_main / need_register / is_maintain / platform / zone_id / server_id / server_full_id（合服列表） / server_type / open_datetime / merge_datetime / db_cfg` |
| `env_center.cfg` | 中心服配置：`lang / cookie / code_path / version / host / port / server_key / db_options / tcp_*`，**没有 node_name/center_node** |
| `vhost.conf` | `root {{root}}/www`，`.php` 全交 `fastcgi_pass 127.0.0.1:10080`，`fastcgi_param ROOT` |
| `ctl.sh`（22.7 KB, GBK） | `cfg_init` → `install` 渲染全部配置 + 建库 + 建目录 + 软链 + iptables；启动走 `screen -dmSL <nodename> start.sh` |
| `zone.sql`（**31 张表**） | 角色域 / 日志域 / 运营域 / 风控域 |
| `ver_db.sql` | **0 字节空占位** |
| `node_template/` | 给运维平台/agent 用的渲染源 |
| `game.py` | **老 OMS 时代的遗迹**，已被 `render_install.sh` 取代 |

#### `zone.sql` 31 张表分类

| 类别 | 表 |
|---|---|
| 角色域 | `role`（含 `identity/reg_idfa/device_id/banned_time/interdict_time/capacity`）、`role_assets`、`role_ext`、`role_auth_adult` |
| 日志域 | `log_gm`、`log_mail`、`log_error`、`log_cli_error` |
| 运营域 | `mod_charge`、`mod_self_charge`、`mod_notice`、`mod_holiday_total`、`mod_holiday_son`、`mod_vip_exclusive`、`sys_notice_board`、`mod_questionnaire(+son)`、`mod_comment`、`log_feedback_topic` |
| 风控域 | `mod_black_ip`、`mod_white_ip`、`mod_white_acc`、`mod_black_device`、`mod_keywords`、`mod_keyword_ad` |

### 8.4 多机部署

`Tools/SSH/` **不是 ansible**，是自研 shell：

- `<ip下划线>.conf`（`IP/PORT/USER/PASS`，chmod 600）
- `Dev_common.sh` 的 `ssh_exec/ssh_push`（sshpass 优先）
- `.scan_result` 竖线表 `name|ip|port|user|pass|code|assets|status`

流程：`Host Scan`（只读探测）→ `Host Check`（出表）→ `Host Run`（差量推送）。无 agent、无中心化配置管理，适合十几台小规模机群。

### 8.5 增量编译（做得好的地方）

`Tools/build.erl` 按 `beam` 与 `erl` mtime 判定，并把**所有 include 目录下最新 `.hrl` 的 mtime** 纳入 —— 注释明确写了"原版改 .hrl 不触发重编译"的修复。**这是热更安全的关键。**

### 8.6 部署架构图

```
                ┌────────── 物理机 (nginx :80 / php-fpm :10080) ──────────┐
 渠道服务器 ───►│ vhost.conf: root={{root}}/www, fastcgi_param ROOT       │
 客户端     ───►│   /api.php/pf/<pf>/<act>/ ─► Web/api/api/platform/...  │
                │   /api/role.php           ─► Web/sszg/routes/server.php │
                │   /devapp/                ─► Web/dev.app (MVC 后台)     │
                │   /update/                ─► Web/update (热更 CDN)      │
                └───────────┬──────────────────────────┬─────────────────┘
                            │ erl() socket             │ SSH::exec
                            ▼                          ▼
            ┌── 游戏节点 /data/zone/<pf>_<zone> ──┐  ┌── 构建机 /opt/sszg_srv ──┐
            │ ctl.sh 渲染 env.cfg/vhost.conf       │  │ dev.sh 统一入口          │
            │ screen -dmSL <nodename> erl -name …  │  │ build.erl 增量编译        │
            │ zone.sql 31 表, www→code/web/www     │  │ gen_update.py 热更        │
            │ center_node = <中心节点>             │  │ Host Scan/Run 多机推送    │
            └──────────────────────────────────────┘  └──────────────────────────┘
                        ▲                                    │
                        └──── Host Run: scp 版本包+热更 ──────┘
```

---

## 九、风险清单

### 🔴 P0 — 安全（应立即处置）

| # | 问题 | 证据 | 后果 |
|---|---|---|---|
| 1 | **后台等于远程 shell** | `dev.app` 的 `server/cmd`、`client/cmd` 可执行任意 bash，仅靠黑名单正则 `/^[^\|$\(\)\`&><]+$/` + 可预测的 `sign = md5(web_api.key + project_id)`；`env.php` 里 `users` 段密码 `'111111'` **从未被校验** | 拿到后台 = 拿到构建机 root |
| 2 | **`web_conn` 是 RCE 面** | `auth_ip/1` 恒返回 `true`（源码 TODO 自问"怎么维护后台 IP 白名单"）；ticket 仅校验 `now - Ts < 30`，**无符号比较，未来时间戳可绕过**；`dev/local/release/release2` **四平台完全跳过 ticket** | 任意 IP 可调 `adm:*` |
| 3 | **`role.php` 无签名校验** | `Sign.php` 已实现但 `ServerRoute::role()` 未调用，只返回硬编码 `'auth' => 'asdfasfasfasf'` | 任意拉取区服/角色信息 |
| 4 | **密钥全面硬编码** | DB 口令、渠道 `APP_SECRET`、Erlang cookie `k35bz75vc881x`、XXTEA key `JYDYdpyRecDuHQc8`、keystore 口令 `game20161222`、`Tools/SSH/*.conf` 明文 root 密码 `123456` | 全部在库内，随代码泄露 |
| 5 | **监控硬编码凭据** | `server_monitor.erl:100-108` 写死 key，告警收件人写死 `252563398@qq.com` | 信息泄露 |

### 🟠 P1 — 工程与运维

| # | 问题 | 影响 |
|---|---|---|
| 6 | **协议生成器已失效**（`Gen/Proto/.build_status` 0 秒"成功"） | 任何协议变更需重建 OTP19 环境，**最大工程风险** |
| 7 | **配表 95 MB beam + `hipe o3`** | 编译分钟级、数 GB 峰值内存 |
| 8 | **`db_buffer` 静默丢日志**（失败不重试不落盘），且全库仅 2 处调用 | 数据可观测性缺失 |
| 9 | **`sys_listener:stop/0` 必然崩溃** | `sys_env:get(sup_name)` 全库从未 set → `supervisor:terminate_child(undefined,...)` `badarg` |
| 10 | **`cluster_srv.erl:38-50` 不可达分支** | 节点重连/换 group 不生效，长跑后 `srv` 表漂移 |
| 11 | **`sys_conn` 无发送队列上限** | 慢客户端堆内存；`bad_send_count_limit=10` 定义了却未使用 |
| 12 | **`sys_acceptor` listen 关闭时忙转** | `{error, closed}` 后仍 `self() ! loop` → 100% CPU 空转 |
| 13 | **`gen_fsm` 已 deprecated**，战斗与客户端强耦合 | 压测/断线场景易堆积进程 |
| 14 | **APK 830 MB+ 不可发布** | Google Play 限 100 MB |
| 15 | **`case catch` 吞异常 112 处** | 真实 bug 被静默，只能靠邮件告警兜底 |
| 16 | **全局 ETS 裸奔** | `sys_env:env` 全部 `public`，任何进程可覆盖 `cookie`/`db_cfg` |

### 🟡 P2 — 可维护性长期税

| # | 问题 | 规模 |
|---|---|---|
| 17 | **上帝对象 `#role{}`** | 215 字段 / 91 个子系统 |
| 18 | **上帝模块** | **51 个文件 >50 KB**：`map_silver` 121 KB、`holiday_rule_charge` 118 KB、`arena_cluster_champion_mgr` 110 KB、`guild_handle` 70 KB |
| 19 | **手写版本迁移链** | `role_data_convert.erl` **312 KB / 79 段**，解构式全字段展开，字段错位即全服数据错乱 |
| 20 | **裸 SQL 满天飞** | 无 ORM、无 migration；`mod_holiday_son` 用 `binary_to_term` 存 Erlang term 到 MySQL |
| 21 | **GM 代码混入业务** | `-compile(export_all)` + `?d(enable_gm_cmd)` 若误开到生产包风险极高 |
| 22 | **客户端双 Lua 运行时** | Lua 5.1 / LuaJIT 差异；已发生过线上崩溃（`luaL_checkint` 截断 → `interval is empty`） |
| 23 | **2016 引擎硬扛 NDK r27** | `-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0` 强关加固；Bugly/讯飞直接 stub |
| 24 | **全局命名空间污染** | 所有模块挂 `_G`，`restart()` 需遍历 `_G` 清理，源码注释写"这个坑啊" |
| 25 | **`file_update.lua` 单文件 1052 行** | 双轨更新 + 第三态 + 递归自调用 |
| 26 | **`.luac` 加密形同虚设** | 266/266 可解出源码；资源完全不加密 |
| 27 | **95.5% 散图无图集** | DrawCall 结构性隐患 |
| 28 | **全库无单元测试** | 无 eunit / ct |
| 29 | **死代码/残留** | `proto_114` 孤儿、`mapping` 引用不存在的 `proto_12`、3 个缺规则模块、`packages/mvc/*`、`Web/www/devapp` 完整重复副本、`ver_db.sql` 空文件 |
| 30 | **`lang.erl` 仅 9 行** | i18n 未实现，但全项目到处 `?T()` 钩子 |

---

## 十、改进建议

### 10.1 立刻（安全，1 周内）

1. **轮换全部密钥**：DB 口令、渠道 `APP_SECRET`、Erlang cookie、XXTEA key、keystore、`Tools/SSH/*.conf`。
2. **封堵 `web_conn`**：强制 IP 白名单 + 双向 TLS + **删掉 `dev/local/release/release2` 平台后门** + ticket 改用带符号安全比较。
3. **给 GM 后台加真实 RBAC**：现在只有"session 里有没有 username"。
4. **`role.php` 启用 `Sign::check`**。
5. 把 `server/cmd`、`client/cmd`、`lab/sudo()` 改为白名单命令表，取消任意 shell。

### 10.2 短期（工程，1–2 月）

1. **重建协议生成器**：在 Linux + OTP19 环境跑通 `gen_proto`，纳入 CI，杜绝"0 秒成功"的假象。
2. **拆解巨型配表**：`planes_robot_data` 等改为 `persistent_term` + 外部数据文件，只保留少量访问器模块；去掉 `hipe o3`（或其对 Data 层禁用）。
3. **`db_buffer` 加失败重试 + 溢出落盘**，并把覆盖面从 2 处扩到所有异步写。
4. **修 `sys_listener:stop`、`cluster_srv` 死分支、`sys_acceptor` 忙转**。
5. **`#role{}` 按子系统拆 record**，降低迁移链成本。
6. **清理死代码**：3 个缺失规则模块补桩或删分支、`proto_114`、`mapping:proto_12`、`Web/www/devapp` 副本、`ver_db.sql`。

### 10.3 中期（架构，3–6 月）

1. **客户端分包**（收益最大）：
   - 基础设施**已就绪**（`all_res_file.luac` 清单 16,787 行 + `ResourcesLoadMgr` + 队列管理）。
   - 只需 `config.lua:33` 打开 `IS_REQUIRE_RES_GY`，配置首包白名单。
   - **包体可从 830 MB 降到几十 MB**，同时解锁 Google Play 上架。
2. **合并散图到图集**：4,589 张散图按 UI 模块合图，DrawCall 可显著下降。
3. **统一 Lua 运行时**：彻底消除 5.1 / LuaJIT 差异，或建立双运行时回归测试。
4. **`.luac` 换真字节码 + 资源加密覆盖 csb/skel**。
5. **拆分 `file_update.lua`** 双轨逻辑，把 zip / inc / tryver 三态拆成独立模块 + 状态机。
6. **`gen_fsm` → `gen_statem`**，把风控从 CombatEngine 剥离到独立 `anti_cheat/`。
7. **抽取公共 `cluster_core`**，消除 `cluster_*` 与 `big_world_*` 双份实现（约 90% 同构）。

### 10.4 认知层面（做二次开发时的重点）

这个项目真正的护城河**不是代码质量**，而是：

- **`holiday_*` 活动框架**（编号编址 + 规则类 + 配置驱动）
- **79 版数据迁移链**沉淀的兼容能力
- **340 个活动配置**形成的运营节奏
- **`role_gain` 原子损益回滚**这类防刷核心资产

**若要做二次开发或移植，优先吃透这三处标准入口：**

| 入口 | 文件 | 作用 |
|---|---|---|
| 系统间调用 | `role:apply/3` | 统一 MFA 调度，回调 `F([Role\|A]) -> {ok, NewRole}` |
| 登录/登出扩展 | `role_login.erl` / `role_logout.erl` 的顺序表 | 约 120 个模块的调用顺序 |
| 定时刷新 | `misc/var.erl` 的 `?role_zero_flush` / `?role_five_flush` | 70 + 12 条声明式钩子 |

**加新系统的标准动作**：写 `xxx_rpc.erl`（协议入口）→ 写 `xxx_mgr.erl`（gen_server）→ 在 `role_login` 顺序表加一行 → 在 `var.erl` 刷新表加一行 → 在 `#role{}` 加一个 `m_xxx` 字段 → 在 `role_data_convert` 补一段迁移。

---

## 附录：关键数据汇总

### A. 规模

| 指标 | 值 |
|---|---|
| 总文件数 | 27,637 |
| 总大小 | 2.08 GB |
| 手写服务端 Erlang | ~37 万行 |
| 生成配表 | 288 万行 |
| 客户端 Lua | 56.7 万行（1,743 文件） |
| PHP | ~1 万行 |
| 资源配置 | 819.7 MB / 14,956 文件 |
| 策划源表 | 282.1 MB / 211 文件 |

### B. 结构

| 指标 | 值 |
|---|---|
| 业务模块目录 | 120 |
| `holiday_*` 目录 | 33 |
| 活动 ID 宏 | 340 |
| `#role{}` 字段 | ~215 |
| `#role{}` 子系统 | 91 |
| `Shared/inc` record | 973 |
| `Shared/inc` define | 3,290 |
| 协议 cfg 文件 | 103 |
| 协议产物 | 105 |
| gen_server | 119 |
| gen_fsm | 13 |
| 客户端玩法模块 | 108 |
| Spine 套数 | 1,225 |
| csb 文件 | 1,055 |
| 图集 | 215 |
| 渠道平台 | 14 |
| `zone.sql` 表 | 31 |

### C. 关键技术决策

| 决策 | 评价 |
|---|---|
| 一角色一进程 | ✅ 经典且有效，隔离性好 |
| `#role{}` 巨型记录 | ❌ 上帝对象，迁移成本极高 |
| `role:apply/3` 统一 MFA | ✅ 极好的解耦设计 |
| `Code div 100` 协议路由 | ✅ 零反射、零注册表，极轻 |
| 战斗 = 进程内 gen_fsm | ⚠️ 简单但耦合客户端 |
| 活动编号编址 + 偏移复用 | ✅ **全项目最聪明的设计** |
| 声明式钩子表（login/zero_flush） | ✅ 扩展性极佳 |
| 配表编译进 beam | ❌ 95 MB beam + 巨型源文件 |
| 协议手写 record + 代码生成 | ⚠️ 设计合理但生成器已失效 |
| XXTEA 源码级加密 | ❌ 几乎无保护效果 |
| 全量资源进 APK | ❌ 830 MB 不可发布 |
| 星型集群 + 绕道转发 | ✅ 避免 O(N²)，聪明 |

---

**报告结束**

> 本报告基于全库静态代码审查得出，全程**只读**，未修改项目内任何源文件（本报告文件除外）。
> 所有数据均经实测校验；对早期版本中几处易误判的点（`.luac` 是否字节码、`Gen/Data/out` 是否双份输出、`abstdiff` 是否客户端热更工具、缺失规则模块是否线上故障）已做实地查证并给出修正结论。
