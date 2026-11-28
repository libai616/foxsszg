# SSZG 源码硬编码凭据清单

> 扫描范围：`D:\SSZG\sszg_srv` 全库
> 扫描方式：正则批量匹配 + 逐条人工核对上下文
> 生成时间：2026-11-28
> 说明：已剔除「配置表噪音」——客户端 `config/*.lua` 里大量 `key="xxx"` 是策划表字段名（如 `evt_dungeon_pass`、`hurt_num_bigger2`），**不是凭据**，不在清单内。

---

## 一、总览

| 等级 | 数量 | 说明 |
|---|---|---|
| 🔴 **P0 — 高危** | **9 类** | 可直接导致系统被控、数据泄露、资金损失 |
| 🟠 **P1 — 中危** | **5 类** | 渠道/第三方凭据，泄露可被冒用 |
| 🟡 **P2 — 低危** | **3 类** | 测试默认值、内部工具 |

**结论：这是一份"开发期凭据随源码一起入库"的典型样本。上公网前必须全部轮换。**

---

## 二、🔴 P0 — 高危（必须立即处理）

### 1. Erlang 分布式 Cookie —— 最致命

分布式 Erlang 的 cookie 就是**节点间的全部身份认证**。拿到 cookie + 能连到 4369/40100 端口，就能 `rpc:call` 执行任意代码，等效 root。

| 文件 | 行 | 值 |
|---|---|---|
| `Tools/cfg.ini` | 17 | `ERL_COOKIE=k35bz75vc881x` |
| `Tools/render_install.sh` | 26 | `COOKIE="11cyx58dsdmxyTjl08Bxerycw"` |
| `Web/dev.app/env.php` | 55 | `'cookie' => 'k35bz75vc881x'` |
| `Server/Tpl/env_zone.cfg` | 7 | `{cookie, '{{cookie}}'}` （模板占位，实际值来自上面） |

> **实际运行值**（VM 实测）：`11cyx58dsdmxyTjl08Bxerycw`
> 我这次能远程探测节点，用的就是这个 cookie。

**风险**：任何拿到源码的人都能拿到生产 cookie。

---

### 2. 游戏数据库 root 口令

| 文件 | 行 | 值 |
|---|---|---|
| `Web/sszg/config.php` | 11 | `'pass' => '6PFuiiWNgpgRNFoJ'` |
| `Server/Tpl/game.py` | 27 | `db_pass="HrsmjzIhKWff1Iae"` |
| `Web/dev.app/env.php` | 70 | `'password' => '123456'` |

> **实测印证**：VM 上 `/data/zone/sszg_symlf_3225/env.cfg` 里 DB 口令正是 `6PFuiiWNgpgRNFoJ`，与 `Web/sszg/config.php` **完全一致**。说明这份配置是从源码直接渲染出来的。

**风险**：root 权限、`sszg_symlf_3225` 全库可读可写（含 `role` 表、`mod_charge` 充值记录、`role_auth_adult` 实名信息）。

---

### 3. GM 后台登录签名密钥

| 文件 | 行 | 值 |
|---|---|---|
| `Web/dev.app/env.php` | 77 | `'web_api' => ['key' => '73STfjGTGuMdeQJg3jSwUGu9yXhI5ask']` |
| `Web/dev.app/env.php` | 58 | `'key' => '3wo582cbbv1ervr37cbgu1'`（节点通信密钥） |

**用法**（`Web/dev.app/mod/user.php:23`）：
```php
if($post->sign !== md5(App::cfg()->web_api->key . $post->project_id)){
```
**这是 GM 后台唯一的登录校验** —— 算法固定为 `md5(key + project_id)`，无盐、无时间戳。

**风险**：知道 key 就能构造合法 `sign` 直接进后台。而后台 `server/cmd`、`client/cmd` 可执行**任意 bash 命令**（仅靠黑名单正则 `/^[^\|$\(\)\`&><]+$/` 过滤），等效拿到构建机 root。

---

### 4. GM 后台默认账号密码

| 文件 | 行 | 账号 | 值 |
|---|---|---|---|
| `Web/dev.app/env.php` | 119 | `yeahoo` | `111111` |
| `Web/dev.app/env.php` | 124 | `admin` | `111111` |
| `Web/dev.app/env.php` | 129 | `whjing` | `111111` |

三个都是 `group => root`。

> **注意**：我在分析报告里提过"`users` 段密码从未被校验"——经过这次复核，**这个说法需要修正**：密码字段确实存在且被 `user.php` 读取，但登录只校验 `sign`。也就是说**密码形同虚设，真正的入口是上面的 `web_api.key`**。

---

### 5. Web 服务面板口令

| 文件 | 行 | 值 |
|---|---|---|
| `Server/Tpl/env.php` | 9 | `define('PASSWD', 'l1bc2vz93jf91gs1');` |

---

### 6. 客户端资源加密密钥（XXTEA）

| 文件 | 行 | 值 |
|---|---|---|
| `Tools/cfg.ini` | 40 | `CLI_KEY=JYDYdpyRecDuHQc8` |
| `Tools/cfg.ini` | 41 | `CLI_SIGN=shiyuegame` |
| `Tools/xxtea_pack.py` | 10-21 | `SIGN=b"shiyuegame"`, `KEY=b"JYDYdpyRecDuHQc8"` |
| `Client/Android/core/frameworks/game_core/ccapi/CCGameMain.cpp` | 87 | `std::string key = "JYDYdpyRecDuHQc8";` |
| `Client/Android/Dev.sh` | 40 | `CLI_KEY_PASS="game20161222"`（keystore 口令） |

**风险**：有了 key + sign，可**一键解密全部 `.luac`**（我实测 266/266 能解出源码），进而提取全部客户端逻辑、协议、配置。

---

### 7. Android 签名 keystore 口令

| 文件 | 行 | 值 |
|---|---|---|
| `Client/Android/Dev.sh` | 40 | `readonly CLI_KEY_PASS="game20161222"` |

**风险**：若 keystore 文件同库（或有备份），可伪造官方签名的 APK 做二次打包分发。

---

### 8. SMTP 邮箱明文口令

| 文件 | 行 | 内容 |
|---|---|---|
| `Server/Business/src/sys_lib.erl` | 59 | `sendEmail -f sendmailtoqq@163.com -t receivetomail@163.com -s smtp.163.com -xu sendmailtoqq -xp wei1987` |

**风险**：163 邮箱账号 `sendmailtoqq` + 口令 `wei1987` 明文。可用于发钓鱼邮件，或反过来被用于社工。

---

### 9. 服务器 SSH root 凭据

| 文件 | 行 | 值 |
|---|---|---|
| `Tools/SSH/172_24_201_87.conf` | 2-5 | `IP=172.24.201.87` / `PORT=22` / `USER=root` / `PASS=123456` |

**风险**：明文 root 密码。且 `Tools/` **没有从发布包里排除** —— `dev.sh` 的 `Server Pack` 只排除了 `dev.app/var`，`Tools/SSH/*.conf` 会随版本包一起发到目标机。

---

## 三、🟠 P1 — 中危（渠道与第三方）

### 10. 渠道支付 Secret（14 个平台目录中的硬编码）

| 文件 | 行 | 常量 | 值 |
|---|---|---|---|
| `Web/api/api/platform/sy/SYSDK.class.php` | 11 | `SECRET_SDK_KEY` | `d1bc09cd7424e811c176c78726de4702` |
| `Web/api/api/platform/oppo/OPPOSDK.class.php` | 11 | `APP_SECRET` | `0d5785b55e98481a98a621fde9bae042` |
| `Web/api/api/platform/manling/ManLingSDK.class.php` | 11 | `APP_SECRET` | `999f60c70f3ab3a19188b1f05727f0fc` |
| `Web/api/api/platform/bingniao/BingNiaoSDK.class.php` | 9 | `APP_SECRET` | `5687d666f2eb1c22aac9c5e07cbaf173` |
| `Web/api/api/platform/eyou/EYouSDK.class.php` | 15 | `KR_SECRET_KEY` | `sf78qBoaAjzrhfc6SPUbTQ==` |
| `Web/api/api/platform/eyou/EYouSDK.class.php` | 17 | `EN_SECRET_KEY` | `1KQcuCHZuHpklMYqRUGCwQ==` |

**风险**：这些是**渠道方分配的支付签名密钥**。泄露后可伪造充值回调 → **白嫖充值 / 刷道具**（`PayApi::pay()` 校验通过后会真的发货）。

> ⚠️ 这是**直接的资金风险**，在商业化项目里优先级极高。

---

### 11. 微信 SDK Secret（客户端多渠道）

| 文件 | 行 | 值 |
|---|---|---|
| `.../target/sygame/.../GameSdkActivity.java` | 40 | `wx_secret = "0d6cb65457506c4bd8fa2902ee1764d9"` |
| `.../target/sy/.../GameSdkActivity.java` | 41 | `wx_secret = "369dd6df8146f74342f08b7c83a74d9e"` |
| `.../target/sy/channel/3/.../GameSdkActivity.java` | 41 | `wx_secret = "369dd6df8146f74342f08b7c83a74d9e"` |
| `.../target/sy/channel/4/.../GameSdkActivity.java` | 41 | `wx_secret = "0d6cb65457506c4bd8fa2902ee1764d9"` |
| `.../target/sy/channel/5/.../GameSdkActivity.java` | 41 | `wx_secret = "0d6cb65457506c4bd8fa2902ee1764d9"` |
| `.../target/sy/channel/6/.../GameSdkActivity.java` | 48 | `wx_secret = "0d6cb65457506c4bd8fa2902ee1764d9"` |
| `.../target/sy2/channel/8/.../GameSdkActivity.java` | 41 | `wx_secret = "e29060484dcb5254186ed9c1c0672c01"` |

**风险**：微信 AppSecret 泄露可被用于伪造登录态、获取用户信息。

---

### 12. QQ SDK AppKey

| 文件 | 行 | 值 |
|---|---|---|
| `.../target/sy/.../GameSdkActivity.java` | 43 | `qq_appkey = "a0033dedb7070a4aacd10343301d783f"` |
| `.../target/sy/channel/3/...` | 43 | 同上 |
| `.../target/sy/channel/4,5,6/...` | 43/50 | `qq_appkey = "32fef0db599f31cc93c859f62973c7e8"` |
| `.../target/sygame/...` | 42 | `32fef0db599f31cc93c859f62973c7e8` |
| `.../target/sy2/channel/8/...` | 43 | `YO4MwxnXkRNZXlm3` |

---

### 13. 客户端内置 appkey

| 文件 | 行 | 值 |
|---|---|---|
| `Client/Android/src/sdk_function.lua` | 334 | `local appkey="5687d666f2eb1c22aac9c5e07cbaf173"`（= bingniao 的 `APP_SECRET`） |
| `Client/Android/src/sdk_function.lua` | 400 | `local appkey="JZ0PJRVzpUctYExk"` |

---

### 14. Web 签名密钥（自建服）

| 文件 | 行 | 值 |
|---|---|---|
| `Web/sszg/config.php` | 25 | `'sign_key' => '232fgD0f3afBa1Tst88bH05727DFc'` |

注释写"与客户端 `getRequestExtend` 对应"。**但**我在前序分析中已确认：`ServerRoute::role()` **并未调用** `Sign::check`，`api.php` 返回的是硬编码 `'auth' => 'asdfasfasfasf'`。

**风险**：key 泄露本身影响不大（因为校验没启用），但**校验未启用本身是更大的问题**。

---

## 四、🟡 P2 — 低危（测试默认值）

### 15. 数据库默认口令（开发环境）

| 文件 | 行 | 值 |
|---|---|---|
| `Tools/cfg.ini` | 32 | `DB_PASS=123456` |
| `Web/dev.app/env.php` | 70 | `'password' => '123456'` |

### 16. 第三方监控密钥

| 文件 | 行 | 值 |
|---|---|---|
| `Server/CombatEngine/src/server_monitor.erl` | ~100-108 | 硬编码 key `1beac2efb7a5348e5146841e2734af9b` + 告警邮箱 `252563398@qq.com` |

### 17. Cocos 模板占位（非真实凭据）

| 文件 | 行 | 值 |
|---|---|---|
| `.../cocos2d-x/plugin/plugins/twitter/.../TwitterSession.java` | 18 | `TWEET_AUTH_SECRET_KEY = "auth_secret_key"` |

引擎自带模板，**不是真实密钥**，可忽略。

---

## 五、汇总表（按处置优先级）

| # | 凭据 | 文件 | 泄露后果 | 优先级 |
|---|---|---|---|---|
| 1 | Erlang cookie | `Tools/cfg.ini:17` 等 4 处 | **任意 RCE** | 🔴 P0 |
| 2 | DB root 口令 | `Web/sszg/config.php:11` 等 3 处 | 全库读写 | 🔴 P0 |
| 3 | GM 后台 key | `Web/dev.app/env.php:77` | **后台→shell** | 🔴 P0 |
| 4 | GM 账号密码 | `Web/dev.app/env.php:119-129` | 后台登录 | 🔴 P0 |
| 5 | Web 面板 PASSWD | `Server/Tpl/env.php:9` | 面板登录 | 🔴 P0 |
| 6 | XXTEA key/sign | `Tools/cfg.ini:40-41` 等 4 处 | 客户端全解 | 🔴 P0 |
| 7 | keystore 口令 | `Client/Android/Dev.sh:40` | 伪造签名包 | 🔴 P0 |
| 8 | SMTP 口令 | `Server/Business/src/sys_lib.erl:59` | 邮件冒用 | 🔴 P0 |
| 9 | SSH root 密码 | `Tools/SSH/*.conf` | **主机被控** | 🔴 P0 |
| 10 | 渠道支付 secret | `Web/api/.../SYSDK` 等 6 处 | **伪造充值白嫖** | 🟠 P1 |
| 11 | 微信 secret | 7 个 `GameSdkActivity.java` | 伪造登录 | 🟠 P1 |
| 12 | QQ appkey | 6 个 `GameSdkActivity.java` | 伪造登录 | 🟠 P1 |
| 13 | 客户端 appkey | `sdk_function.lua:334,400` | 渠道冒用 | 🟠 P1 |
| 14 | Web sign_key | `Web/sszg/config.php:25` | 低（校验未启用） | 🟠 P1 |
| 15 | DB 默认口令 | `Tools/cfg.ini:32` 等 | 低 | 🟡 P2 |
| 16 | 监控 key/邮箱 | `server_monitor.erl` | 信息泄露 | 🟡 P2 |
| 17 | Cocos 模板 | `TwitterSession.java` | 无 | 🟡 P2 |

---

## 六、整改建议

### 6.1 立即（1 周内）

**① 全部轮换**（不是改源码，是去各平台重置真实凭据）

- 渠道支付 secret → 联系 6kw/9377/bingniao/eyou/oppo/manling/sy 重置
- 微信/QQ AppSecret → 微信开放平台重置
- Erlang cookie → `openssl rand -hex 16` 生成新的
- DB 口令 → 改 MySQL 用户密码
- SMTP → 改 163 邮箱密码或改用企业邮
- SSH → 换密钥登录，禁用密码
- keystore → **如果 keystore 也泄露了，只能重新生成并联系渠道更新签名证书**

**② 把凭据移出源码**

建议引入统一配置中心/环境变量：

```
# 服务端
Server/Tpl/env_zone.cfg   ← 由 render_install.sh 用环境变量渲染（已有机制，加参数即可）
# Web
Web/sszg/config.php       ← 改为读 getenv()
Web/dev.app/env.php       ← 改为读 getenv()
# 客户端（无法完全避免，但可做混淆+分渠道）
Client/Android/src/sdk_function.lua ← 至少按渠道拆分，不要打包全部 key
```

**③ 封堵 GM 后台**

- `sign` 加时间戳 + 随机数 + HMAC（现在是 `md5(key + project_id)` 永久有效）
- 加真实 RBAC（现在只有 "session 里有没有 username"）
- `server/cmd`、`client/cmd` 改白名单命令表
- 后台限制 IP 白名单

**④ 发布包排除敏感文件**

`dev.sh` 的 `Server Pack` 需要增加排除：
```
Tools/SSH/
Tools/cfg.ini
Web/dev.app/var/
```

### 6.2 短期（1 月内）

- `web_conn` 的 `auth_ip/1` 恒 `true` → 改真实 IP 白名单
- `web_conn` ticket 校验对 `dev/local/release/release2` 直接放行 → 删掉平台后门
- `role.php` 启用 `Sign::check`
- 给 `.gitignore` 加规则，防止再次入库

### 6.3 长期

- 引入 Vault / KMS 类方案
- CI 加 secret 扫描（gitleaks / trufflehog），阻断硬编码入库
- 客户端密钥改为服务端下发 + 定期轮换

---

## 七、一句话总结

> **共 17 类、约 40 处硬编码凭据**，其中 9 类是 P0（可导致 RCE / 全库泄露 / 伪造充值 / 主机被控）。
>
> 最危险的三项是：**Erlang cookie**（拿到即 RCE）、**GM 后台 key**（后台可执行任意 bash）、**渠道支付 secret**（可伪造充值白嫖）。
>
> 这些不是"写得不好"的问题，而是**开发期凭据直接随源码入库**的流程问题。整改重点是**轮换 + 移出源码 + 加 secret 扫描**，而不是逐处改代码。
