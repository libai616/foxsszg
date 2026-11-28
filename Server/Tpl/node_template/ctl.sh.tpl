#!/bin/bash
#=============================================================================
# SSZG 节点运维脚本（官方机制 + 增强命令版）
#   本文件是模板：{{...}} 占位符在节点安装时由平台渲染
#   渲染来源 = 平台填写的开服参数（与 env_zone.cfg.tpl 同一批变量）
#=============================================================================

# ---- 渲染区（平台填参）----
cfg_root="{{root}}"
cfg_code_path="{{code_path}}"
cfg_ver="{{ver}}"
cfg_platform="{{platform}}"
cfg_zone_id="{{zone_id}}"
cfg_type="{{type}}"
cfg_cookie="{{cookie}}"
cfg_host="{{host}}"
cfg_ip="{{ip}}"
cfg_port="{{port}}"
cfg_srv_key="{{srv_key}}"
cfg_nodename="{{nodename}}"
cfg_center_node="{{center_node}}"
cfg_group_id="{{group_id}}"
cfg_is_main="{{is_main}}"
cfg_is_maintain="{{is_maintain}}"
cfg_zone_name="{{zone_name}}"
cfg_game_name="{{game_name}}"
cfg_lang="{{lang}}"
cfg_db_host="{{db_host}}"
cfg_db_port="{{db_port}}"
cfg_db_user="{{db_user}}"
cfg_db_pass="{{db_pass}}"
cfg_db_name="{{db_name}}"
cfg_db_conn_min="{{db_conn_min}}"
cfg_db_conn_max="{{db_conn_max}}"
cfg_combine="{{combine}}"
cfg_flume_host_group="{{flume_host_group}}"
cfg_log_report_url="{{log_report_url}}"
cfg_erl_port_min="{{erl_port_min}}"
cfg_erl_port_max="{{erl_port_max}}"
cfg_server_id="{{server_id}}"
cfg_bind_ip="{{bind_ip}}"
cfg_dist_bind_ip="{{dist_bind_ip}}"
cfg_tcp_acceptor_num="{{tcp_acceptor_num}}"

# ---- 兜底：空值给默认 ----
# 注意：cookie 不再内置默认值。未配置时明确报错，
# 避免所有节点共用同一把已知 cookie（原默认值已随源码外泄）。
cfg_erl_port_min=${cfg_erl_port_min:-0}
cfg_erl_port_max=${cfg_erl_port_max:-0}
cfg_log_report_url=${cfg_log_report_url:-http://127.0.0.1:9090/api/logs/ingest}
cfg_db_port=${cfg_db_port:-3306}
cfg_group_id=${cfg_group_id:-0}
cfg_is_main=${cfg_is_main:-0}
cfg_is_maintain=${cfg_is_maintain:-0}
cfg_dist_bind_ip=${cfg_dist_bind_ip:-0.0.0.0}
cfg_bind_ip=${cfg_bind_ip:-0.0.0.0}
cfg_tcp_acceptor_num=${cfg_tcp_acceptor_num:-80}

require_cookie() {
    if [ -z "$cfg_cookie" ]; then
        fail "cookie 未配置。请在平台参数中为每个集群生成独立 cookie："
        fail "  openssl rand -hex 24"
        fail "同一集群内所有 center/zone 必须使用相同 cookie，不同集群必须不同。"
        exit 1
    fi
    # 粗检：过短或等于已外泄的旧默认值时告警
    if [ "$cfg_cookie" = "11cyx58dsdmxyTjl08Bxerycw" ] || [ "$cfg_cookie" = "k35bz75vc881x" ]; then
        warn "检测到 cookie 为已外泄的源码默认值，强烈建议更换：openssl rand -hex 24"
    fi
    if [ ${#cfg_cookie} -lt 16 ]; then
        warn "cookie 长度 <16，建议使用 openssl rand -hex 24 生成"
    fi
}

NODE_DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ERL_BIN="$(command -v erl || echo '/usr/lib/erlang/bin/erl')"
STOP_TIMEOUT=120

C_G='\033[92m'; C_R='\033[91m'; C_Y='\033[33m'; C_0='\033[0m'
ok()   { printf '%b OK %b %s\n' "$C_G" "$C_0" "$*"; }
fail() { printf '%bFAIL%b %s\n' "$C_R" "$C_0" "$*"; }
warn() { printf '%bWARN%b %s\n' "$C_Y" "$C_0" "$*"; }

# ebin 路径（兼容带/不带 /server）
EBIN_DIR="$cfg_code_path/$cfg_ver/server/ebin"
[ -d "$EBIN_DIR" ] || EBIN_DIR="$cfg_code_path/server/ebin"
[ -d "$EBIN_DIR" ] || EBIN_DIR="$cfg_code_path/ebin"

# 分布式端口（未配置则按 zone_id 派生）
if [ -z "$cfg_erl_port_min" ] || [ "$cfg_erl_port_min" = "0" ]; then
    ZNUM=$(echo "$cfg_zone_id" | grep -oE '[0-9]+' | tail -1)
    ZNUM=${ZNUM:-0}
    cfg_erl_port_min=$((40100 + ZNUM * 10))
    cfg_erl_port_max=$((cfg_erl_port_min + 9))
fi

node_ping() {
    # 优先用 epmd 判断节点是否已注册（不依赖主机名解析与分布式可达性）。
    # 背景：当 dist_bind_ip=127.0.0.1 而节点名形如 zone@<内网IP> 时，
    # net_adm:ping 可能因绑回环而 pang，但节点其实是健康的，
    # 只用 ping 会把"运行正常"误判成"未启动"。
    local short="${cfg_nodename%@*}"
    if command -v epmd >/dev/null 2>&1; then
        if epmd -names 2>/dev/null | grep -q "name ${short} at"; then
            return 0
        fi
        return 1
    fi
    # 无 epmd 命令时回退到 ping
    erl -noshell -hidden -name "ctlp$$@${cfg_ip}" -setcookie "$cfg_cookie" \
        -eval "case net_adm:ping('$cfg_nodename') of pong -> halt(0); pang -> halt(1) end." \
        >/dev/null 2>&1
}
node_pid() { pgrep -f -- "-name $cfg_nodename" | head -1; }

require_installed() {
    [ -d "$NODE_DIR/dets" ] || { fail "节点未安装，先执行 install"; exit 1; }
}

#---------------------------------------------------------------------
# 构造 erl 启动参数（供后台/前台两种模式共用，避免两处不一致）
build_erl_args() {
    # 分布式监听：默认绑 0.0.0.0；同机部署可设 127.0.0.1 收紧攻击面
    # 注意：inet_dist_use_interface 的值必须是 Erlang 元组语法且加引号，
    # 否则 erl 会当成字符串导致 {bad_environment_value,...} 启动失败
    ERL_ARGS=(
        -kernel inet_dist_listen_min "$cfg_erl_port_min"
        -kernel inet_dist_listen_max "$cfg_erl_port_max"
    )
    case "$cfg_dist_bind_ip" in
        ""|"0.0.0.0") : ;;
        *)
            local tuple
            tuple=$(echo "$cfg_dist_bind_ip" | awk -F. '{printf "{%s,%s,%s,%s}", $1,$2,$3,$4}')
            ERL_ARGS+=(-kernel inet_dist_use_interface "$tuple")
            ;;
    esac
    ERL_ARGS+=(
        +P 204800 +K true -smp enable -hidden
        -setcookie "$cfg_cookie"
        -config conf/sys.config
        -pa "$EBIN_DIR"
        -name "$cfg_nodename"
        -s main start -extra "$cfg_type"
    )
}

cmd_start() {
    local MODE="background"
    case "$1" in
        --shell|--fg|--console) MODE="shell" ;;
        "") ;;
        *) fail "未知参数: $1（可用 --shell 前台启动）"; exit 1 ;;
    esac

    require_installed
    require_cookie
    if node_ping; then warn "节点已在运行: $cfg_nodename"; exit 0; fi
    mkdir -p "$NODE_DIR/run"

    cd "$NODE_DIR"
    ulimit -SHn 102400
    mkdir -p lager_log
    local LOGF="lager_log/console_$(date +%Y%m%d).log"
    build_erl_args

    # ── 前台控制台模式 ────────────────────────────────────────
    # 直接在前台跑 erl，输出回显到当前终端，便于观察启动过程。
    # 用 -s main start 启动业务后进入 Erlang shell（不加 -noshell），
    # 这样启动过程全程可见，且启动完还能直接敲命令。
    # 不写 start.sh、不建 screen 会话；Ctrl+C 即停（不做优雅保存）。
    if [ "$MODE" = "shell" ]; then
        echo "=============================================================="
        echo "  前台控制台模式（Ctrl+C 直接终止，不会优雅保存数据）"
        echo "  节点   : $cfg_nodename"
        echo "  类型   : $cfg_type   端口: $cfg_port"
        echo "  日志   : 同时写入 $LOGF"
        echo "--------------------------------------------------------------"
        echo "  启动完成后会进入 Erlang shell，可直接调用模块。"
        echo "  退出: Ctrl+C，或 Ctrl+G 再 q"
        echo "=============================================================="
        echo
        # tee 让输出同时上屏与落盘（与后台模式日志口径一致）
        # PIPESTATUS 保留 erl 的退出码
        set -o pipefail
        "$ERL_BIN" "${ERL_ARGS[@]}" 2>&1 | tee -a "$LOGF"
        return
    fi

    # ── 后台模式（默认）──────────────────────────────────────
    if ! mkdir "$NODE_DIR/run/ctl.lock" 2>/dev/null; then
        fail "另一个操作进行中"; exit 1
    fi
    trap 'rmdir "$NODE_DIR/run/ctl.lock" 2>/dev/null' EXIT

    # 生成启动脚本（screen 内执行，SSH 断开也存活 —— 与官方一致）
    local START_SH="$NODE_DIR/run/start.sh"
    {
        echo "#!/bin/bash"
        echo "cd \"$NODE_DIR\""
        echo "ulimit -SHn 102400"
        printf 'exec "%s"' "$ERL_BIN"
        printf ' %q' "${ERL_ARGS[@]}"
        echo " >> \"$LOGF\" 2>&1"
    } > "$START_SH"
    chmod +x "$START_SH"

    local SESSION="${cfg_platform}_${cfg_zone_id}"
    screen -dmS "$SESSION" -s "$START_SH"
    sleep 1
    local SPID=$(pgrep -f -- "-name $cfg_nodename" | head -1)
    [ -n "$SPID" ] && echo $SPID > run/node.pid

    local i
    for i in $(seq 1 40); do
        if node_ping; then
            ok "启动成功: $cfg_nodename (pid=$(node_pid), dist=$cfg_erl_port_min-$cfg_erl_port_max)"
            exit 0
        fi
        sleep 1
    done
    fail "启动超时，查看 lager_log/console_*.log"
    exit 1
}

cmd_stop() {
    require_installed
    if ! node_ping; then
        warn "节点不在线"
        rm -f run/node.pid
        exit 0
    fi
    echo "  优雅关闭 ($STOP_TIMEOUT s 超时)..."
    erl -noshell -hidden -name "ctls$$@${cfg_ip}" -setcookie "$cfg_cookie" -eval "
        R = rpc:call('$cfg_nodename', main, stop, [], $((STOP_TIMEOUT * 1000))),
        io:format(\"~p~n\", [R]), halt()." >/dev/null 2>&1
    local i
    for i in $(seq 1 $((STOP_TIMEOUT / 2))); do
        if ! node_ping; then
            rm -f run/node.pid
            ok "已优雅关闭（数据已保存）"
            exit 0
        fi
        sleep 2
    done
    local PID=$(node_pid)
    [ -n "$PID" ] && { warn "超时强制结束 $PID"; kill -9 "$PID" 2>/dev/null; }
    rm -f run/node.pid
}

cmd_restart() { cmd_stop; sleep 2; cmd_start; }

cmd_status() {
    require_installed
    local PID=$(node_pid)
    local ST="stopped"
    node_ping && ST="running"
    local PLISTEN=$(ss -tln 2>/dev/null | grep -c ":$cfg_port ")
    local UPTIME=0
    if [ "$ST" = "running" ] && [ -f run/node.pid ]; then
        local PS=$(stat -c%Y run/node.pid 2>/dev/null || echo 0)
        [ "$PS" -gt 0 ] && UPTIME=$(( $(date +%s) - PS ))
    fi
    if [ "$1" = "--json" ]; then
        printf '{\n  "node": "%s",\n  "srv_type": "%s",\n  "zone_id": "%s",\n  "version": "%s",\n  "status": "%s",\n  "pid": %s,\n  "port": %s,\n  "port_listen": %s,\n  "dist": "%s-%s",\n  "uptime": %s\n}\n' \
            "$cfg_nodename" "$cfg_type" "$cfg_zone_id" "$cfg_ver" "$ST" \
            "$([ -n "$PID" ] && echo $PID || echo 0)" "$cfg_port" "$PLISTEN" \
            "$cfg_erl_port_min" "$cfg_erl_port_max" "$UPTIME"
    else
        printf '  node    : %s\n  type    : %s zone=%s\n  version : %s\n  status  : %s\n  pid     : %s\n  port    : %s (listen=%s)\n  dist    : %s-%s\n' \
            "$cfg_nodename" "$cfg_type" "$cfg_zone_id" "$cfg_ver" "$ST" \
            "${PID:--}" "$cfg_port" "$PLISTEN" "$cfg_erl_port_min" "$cfg_erl_port_max"
    fi
    [ "$ST" = "running" ]
}

cmd_stats() {
    require_installed
    node_ping || { [ "$1" = "--json" ] && echo '{"status":"stopped"}' || fail "不在线"; exit 1; }
    local OUT=$(erl -noshell -hidden -name "ctlst$$@${cfg_ip}" -setcookie "$cfg_cookie" -eval '
        io:format("PROCS=~w~n", [length(erlang:processes())]),
        io:format("MEM=~w~n", [erlang:memory(total) div 1048576]),
        {_, Reds} = erlang:statistics(io),
        io:format("IO_IN=~w~n", [element(1,Reds) div 1024]),
        io:format("IO_OUT=~w~n", [element(2,Reds) div 1024]),
        io:format("UPTIME=~w~n", [element(1, erlang:statistics(wall_clock)) div 1000]),
        Online = case ets:info(role_online) of undefined -> 0; _ -> ets:info(role_online, size) end,
        io:format("ONLINE=~w~n", [Online]),
        halt().' 2>/dev/null)
    local PROCS MEM IO_IN IO_OUT UPTIME ONLINE
    eval "$OUT"
    local PID=$(node_pid) CPU=0 RSS=0
    if [ -n "$PID" ] && [ -d "/proc/$PID" ]; then
        CPU=$(ps -p $PID -o %cpu= 2>/dev/null | tr -d ' ')
        RSS=$(( $(ps -p $PID -o rss= 2>/dev/null | tr -d ' ') / 1024 ))
    fi
    if [ "$1" = "--json" ]; then
        printf '{\n  "node": "%s",\n  "status": "running",\n  "cpu_percent": "%s",\n  "mem_rss_mb": %s,\n  "erlang_mem_mb": %s,\n  "erlang_processes": %s,\n  "online_players": %s,\n  "io_kb": "%s/%s",\n  "uptime": %s\n}\n' \
            "$cfg_nodename" "$CPU" "$RSS" "$MEM" "$PROCS" "$ONLINE" "$IO_IN" "$IO_OUT" "$UPTIME"
    else
        printf '  cpu: %s%%  mem: %sMB(erl %sMB)\n  processes: %s  online: %s\n  io(kb): in=%s out=%s  uptime: %ss\n' \
            "$CPU" "$RSS" "$MEM" "$PROCS" "$ONLINE" "$IO_IN" "$IO_OUT" "$UPTIME"
    fi
}

cmd_log() {
    require_installed
    local FILE
    case "$1" in
        --error) FILE="lager_log/error.log";;
        --game)  FILE=$(ls -t log/*.log 2>/dev/null | head -1);;
        *)       FILE="lager_log/console.log";;
    esac
    [ -f "$FILE" ] || { fail "无日志: $FILE"; exit 1; }
    if [ "$2" = "--tail" ]; then tail -n "${3:-100}" "$FILE"; else tail -f "$FILE"; fi
}

cmd_eval() {
    require_installed
    node_ping || { fail "不在线"; exit 1; }
    # 与节点同源绑定：节点若绑回环，控制节点也从回环发起，否则连不上
    local -a DOPT=()
    local t
    case "$cfg_dist_bind_ip" in
        ""|"0.0.0.0") : ;;
        *)
            t=$(echo "$cfg_dist_bind_ip" | awk -F. '{printf "{%s,%s,%s,%s}", $1,$2,$3,$4}')
            DOPT=(-kernel inet_dist_use_interface "$t")
            ;;
    esac
    # 控制节点自身名必须与绑定地址一致：
    #   节点绑回环 -> 控制节点用 name@127.0.0.1（否则要解析主机名，可能 nodedown）
    #   节点绑公网/内网 -> 沿用 cfg_ip
    local CTL_HOST="127.0.0.1"
    case "$cfg_dist_bind_ip" in
        ""|"0.0.0.0") CTL_HOST="$cfg_ip" ;;
        * ) CTL_HOST="$cfg_dist_bind_ip" ;;
    esac
    erl -noshell -hidden "${DOPT[@]}" -name "ctle$$@${CTL_HOST}" -setcookie "$cfg_cookie" \
        -eval "R = rpc:call('$cfg_nodename', erlang, apply, [fun() -> $1 end, []]),
               io:format(\"~p~n\", [R]), halt()."
}

cmd_shell() {
    require_installed
    node_ping || { fail "节点不在线，无法进入控制台"; exit 1; }

    echo "=============================================================="
    echo "  Erlang 远程控制台"
    echo "  节点   : $cfg_nodename"
    echo "  Cookie : ${cfg_cookie:0:8}...(已隐藏)"
    echo "--------------------------------------------------------------"
    echo "  提示: 断开用 Ctrl+G 然后按 q，或输入 q(). 回车"
    echo "        进入后当前节点即是远程节点，可直接调用模块"
    echo "=============================================================="
    echo

    # -remsh 直接附着到远端节点 shell。
    # 用 exec 保证信号（Ctrl+C）直达 erl，不留残进程。
    local -a DOPT=()
    local t
    case "$cfg_dist_bind_ip" in
        ""|"0.0.0.0") : ;;
        *)
            t=$(echo "$cfg_dist_bind_ip" | awk -F. '{printf "{%s,%s,%s,%s}", $1,$2,$3,$4}')
            DOPT=(-kernel inet_dist_use_interface "$t")
            ;;
    esac
    local CTL_HOST="127.0.0.1"
    case "$cfg_dist_bind_ip" in
        ""|"0.0.0.0") CTL_HOST="$cfg_ip" ;;
        * ) CTL_HOST="$cfg_dist_bind_ip" ;;
    esac
    exec erl -hidden "${DOPT[@]}" -name "ctls$$@${CTL_HOST}" -setcookie "$cfg_cookie" \
        -remsh "$cfg_nodename"
}

cmd_backup() {
    require_installed
    local BK="/data/sszg_ops/backups/$(basename $NODE_DIR)_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$BK"
    local STOPPED=0
    if node_ping; then warn "运行中，先优雅停服"; cmd_stop; STOPPED=1; fi
    tar czf "$BK/data.tar.gz" -C "$NODE_DIR" dets log log_file lager_log combat_replay 2>/dev/null
    command -v mysqldump >/dev/null 2>&1 && [ -n "$cfg_db_name" ] && \
        mysqldump -h"$cfg_db_host" -P"$cfg_db_port" -u"$cfg_db_user" -p"$cfg_db_pass" "$cfg_db_name" 2>/dev/null | \
        gzip > "$BK/db_${cfg_db_name}.sql.gz"
    ok "备份: $BK ($(du -sh $BK | cut -f1))"
    [ "$STOPPED" = "1" ] && cmd_start
}

cmd_help() {
    cat <<HELP
SSZG 节点运维 v2（官方渲染机制 + 增强命令）

  节点: ${cfg_nodename}
  类型: ${cfg_type}   端口: ${cfg_port}   目录: ${NODE_DIR}

── 生命周期 ──────────────────────────────────────────────
  start                       启动（screen 后台，SSH 断开不影响）
  start --shell               前台控制台启动，输出直接上屏，便于观察启动过程
                              启动完成后进入 Erlang shell；退出用 Ctrl+C
  stop                        优雅停服（先保存角色数据再退出）
  restart                     重启（stop + 2s + start）

── 观测 ──────────────────────────────────────────────────
  status [--json]             运行状态
  stats [--json]              指标（cpu/mem/proc/online/io/uptime）
  log [--error|--game] [--tail N]
                              看日志，默认 console.log 并 tail -f
                                --error  lager_log/error.log
                                --game   游戏业务日志
                                --tail N 只打印最后 N 行后退出

── 调试 ──────────────────────────────────────────────────
  shell                       进入 Erlang 远程控制台（Ctrl+G 再 q 退出）
  eval "Expr"                 执行单条 Erlang 表达式并打印结果

── 运维 ──────────────────────────────────────────────────
  install                     安装（平台渲染后调用：建目录+建库+导表）
  backup                      备份 dets/日志/数据库（自动停启）
  help                        显示本帮助

示例:
  ./ctl.sh start --shell      前台启动并观察输出
  ./ctl.sh stats --json
  ./ctl.sh eval "erlang:memory(total)"
  ./ctl.sh log --error --tail 50
  ./ctl.sh shell
HELP
}

cmd_install() {
    # 平台渲染本脚本与 env_zone.cfg 后调用：建目录、建库、导表
    [ -d dets ] && { warn "已安装过（dets 存在）"; exit 0; }
    local TPLDIR="$NODE_DIR/conf"
    [ -f "$TPLDIR/env_zone.cfg" ] || { fail "缺少渲染后的 env_zone.cfg"; exit 1; }

    # 1. 数据库（分离式：db_host 可为远端）
    if command -v mysql >/dev/null 2>&1; then
        mysql -h"$cfg_db_host" -P"$cfg_db_port" -u"$cfg_db_user" -p"$cfg_db_pass" \
            -e "CREATE DATABASE IF NOT EXISTS \`$cfg_db_name\` DEFAULT CHARACTER SET utf8mb4" 2>/dev/null \
            && ok "数据库已创建: $cfg_db_name@$cfg_db_host" \
            || warn "数据库创建失败（可能已存在或无权限，跳过）"
        # 导表（zone.sql 在版本包里）
        local SQL="$cfg_code_path/$cfg_ver/server/tpl/zone.sql"
        [ -f "$SQL" ] && {
            mysql -h"$cfg_db_host" -P"$cfg_db_port" -u"$cfg_db_user" -p"$cfg_db_pass" \
                -D"$cfg_db_name" < "$SQL" 2>/dev/null \
                && ok "表结构已导入: zone.sql" || warn "zone.sql 导入失败"
        } || warn "未找到 zone.sql（跳过导表）"
    else
        warn "本机无 mysql 客户端，跳过建库"
    fi

    # 2. 目录
    mkdir -p dets var/sess log/pack log_file log_eflame lager_log combat_replay voice www run
    chmod -R 777 var 2>/dev/null

    # 3. 配置就位
    cp -f "$TPLDIR/env_zone.cfg" "$NODE_DIR/env.cfg"
    cp -f "$NODE_DIR/apps"/*.app "$NODE_DIR/" 2>/dev/null

    # 4. web 软链（与官方一致）
    [ -d "$cfg_code_path/$cfg_ver/web/www" ] && ln -sfn "$cfg_code_path/$cfg_ver/web/www" www
    [ -d "$cfg_code_path/web/www" ] && ln -sfn "$cfg_code_path/web/www" www

    ok "节点安装完成: $(basename $NODE_DIR) (zone=$cfg_zone_id port=$cfg_port)"
    echo "  下一步: ./ctl.sh start"
}

#---------------------------------------------------------------------
case "$1" in
    start)   shift; cmd_start "$@";;
    stop)    cmd_stop;;
    restart) cmd_restart;;
    status)  shift; cmd_status "$@";;
    stats)   shift; cmd_stats "$@";;
    log)     shift; cmd_log "$@";;
    eval)    shift; cmd_eval "$1";;
    shell|sh|console) cmd_shell;;
    backup)  cmd_backup;;
    install) cmd_install;;
    help|--help|-h) cmd_help;;
    *) cmd_help; exit 1;;
esac
