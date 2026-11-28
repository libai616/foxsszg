#!/bin/bash
#=============================================================================
# Tools/Dev_common.sh —— SSZG 构建系统公共库
#   所有子系统 Dev.sh 与根 dev.sh 共享
#=============================================================================

C_INFO=$'\033[92m'; C_ERR=$'\033[91m'; C_WARN=$'\033[33m'
C_OK=$'\033[96m';   C_DIM=$'\033[90m'; C_RST=$'\033[0m'
C_GREEN=$'\033[92m'; C_RED=$'\033[91m'

log_info() { printf '%s=>%s %s\n' "$C_INFO" "$C_RST" "$*"; }
log_err()  { printf '%s>>%s %s\n' "$C_ERR"  "$C_RST" "$*" >&2; }
log_warn() { printf '%s!!%s %s\n' "$C_WARN" "$C_RST" "$*"; }
log_ok()   { printf '%s OK %s %s\n' "$C_OK"  "$C_RST" "$*"; }
log_dim()  { printf '%s   %s %s\n' "$C_DIM"  "$C_RST" "$*"; }

hr() { printf '%s\n' "────────────────────────────────────────────────────────────"; }

# 指令说明表（dispatch/print_doc 使用）
declare -A DOC

#=============================================================================
# 统一产出格式（全系统约定）
#
#   Scanning dependencies of target 目标
#   [  0%] Building Erlang object src/xxx.erl
#   [ 50%] Building Gen object cfg/xxx.erl
#   [100%] Building Success Out=>[输出目录] Count[数量] Time[耗时S]
#=============================================================================

# 开始：打印 target 行
#   build_begin <目标名>
build_begin() {
    printf 'Scanning dependencies of target %s\n' "$1"
}

# 单条进度：build_item <百分比> <类型> <源文件>
#   类型: Erlang | Gen | Lua | Res | Proto
build_item() {
    printf '[%3s%%] Building %s object %s\n' "$1" "$2" "$3"
}

# 完成：build_success <输出目录> <数量> <耗时秒>
build_success() {
    printf '[100%%] Building Success Out=>[%s] Count[%s] Time[%ss]\n' "$1" "$2" "$3"
}

# 失败：build_fail <目标> <原因>
build_fail() {
    printf '[FAIL] Building Failed target %s: %s\n' "$1" "$2" >&2
}

# 把 build.erl 的输出规整成统一格式
#   stdin: build.erl 原始输出
#   $1=outdir  $2=count  $3=elapsed
build_filter() {
    local outdir="$1" count="$2" secs="$3"
    local line
    while IFS= read -r line; do
        case "$line" in
            *"Scanning dependencies"*)  printf '%s\n' "$line" ;;
            *"Building Erlang object"*) printf '%s\n' "$line" ;;
            *"Linking Erlang target"*)  : ;;   # 丢弃
            *"[100%] Built target"*)    : ;;   # 丢弃，用统一格式替代
            *"[100%] Target"*)          : ;;
            *"Failed:"*)                printf '%s\n' "$line" >&2 ;;
            *)  printf '%s\n' "$line" >&2 ;;   # 错误明细走 stderr
        esac
    done
    build_success "$outdir" "$count" "$secs"
}

#=============================================================================
# 构建结果汇总
#=============================================================================
BUILD_RESULTS=()

build_record() {
    BUILD_RESULTS+=("$1|$2|$3|$4|$5")
}

build_finish() {
    local name="$1" ok="$2" desc="$3" secs="$4" outdir="$5"
    if [ "$ok" = "ok" ]; then
        printf '%s OK %s %s | %s，用时 %ss\n' "$C_GREEN" "$C_RST" "$name" "$desc" "$secs"
    else
        printf '%s FAIL %s %s | %s，用时 %ss\n' "$C_RED" "$C_RST" "$name" "$desc" "$secs"
    fi
    [ -n "$outdir" ] && printf '%s   %s 输出到 %s%s\n' "$C_DIM" "$C_RST" "$outdir" "$C_RST"
    build_record "$name" "$ok" "$desc" "$secs" "$outdir"
}

build_summary() {
    [ "${#BUILD_RESULTS[@]}" -eq 0 ] && return 0
    echo
    hr
    printf '  构建汇总\n'
    hr
    local r name ok desc secs outdir
    for r in "${BUILD_RESULTS[@]}"; do
        IFS='|' read -r name ok desc secs outdir <<< "$r"
        if [ "$ok" = "ok" ]; then
            printf '  %sOK  %s %-22s %s (%ss)%s\n' "$C_GREEN" "$C_RST" "$name" "$desc" "$secs" "$C_RST"
        else
            printf '  %sFAIL%s %-22s %s (%ss)\n' "$C_RED" "$C_RST" "$name" "$desc" "$secs"
        fi
    done
    hr
}

#=============================================================================
# 配置读取
#=============================================================================
cfg_get() {
    local key="$1"
    local f="$ROOT/Tools/cfg.ini"
    [ -f "$f" ] || return 1
    local v
    v=$(grep -m1 -E "^[[:space:]]*${key}[[:space:]]*=" "$f" 2>/dev/null \
        | sed 's/^[^=]*=[[:space:]]*//; s/[[:space:]]*$//; s/^"//; s/"$//')
    [ -n "$v" ] || return 1
    printf '%s' "$v"
}

erl_bin() {
    local e; e=$(cfg_get ERL 2>/dev/null)
    if [ -n "$e" ] && [ -x "$e" ]; then printf '%s' "$e"; return 0; fi
    command -v erl 2>/dev/null || printf '/usr/bin/erl'
}

escript_bin() {
    local e; e=$(cfg_get ESCRIPT 2>/dev/null)
    if [ -n "$e" ] && [ -x "$e" ]; then printf '%s' "$e"; return 0; fi
    command -v escript 2>/dev/null || printf '/usr/bin/escript'
}

erl_make_param() {
    local p; p=$(cfg_get ERL_MAKE_PARAM 2>/dev/null)
    [ -n "$p" ] && printf '%s' "$p"
}

#=============================================================================
# Erlang 增量编译（调用 Tools/build.erl）
#   build_run <目标> <源目录> <输出目录> [crypt]
#=============================================================================
build_run() {
    local target="$1" srcdir="$2" outdir="$3" crypt="${4:-debug_info}"
    local es; es=$(escript_bin)
    local builder="$ROOT/Tools/build.erl"
    local macros; macros=$(erl_make_param)

    if [ ! -f "$builder" ]; then
        log_err "缺少编译驱动器: $builder"
        return 1
    fi

    local t0; t0=$(date +%s)
    "$es" "$builder" \
        "$target" \
        "$srcdir" \
        "$outdir" \
        "$ROOT/Shared/inc" \
        "$ROOT/Server/Core/ebin" \
        "$crypt" \
        "$macros" \
        2>&1 | sed -E "s/Time\[TSEC\]/Time[$(($(date +%s) - t0))s]/"
    return ${PIPESTATUS[0]}
}

#=============================================================================
# 版本号工具
#   ver_next  生成 V<YYYYMMDD><HHMMSS> 形式
#=============================================================================
ver_now() {
    date +V%Y%m%d%H%M%S
}

#=============================================================================
# dispatch —— 逐级拼 fun_ 前缀函数名执行（最长匹配优先）
#=============================================================================
dispatch() {
    local total=$#
    [ "$total" -eq 0 ] && return 1

    local -a args=("$@")
    local idx k fname

    if [ "$total" -ge 2 ]; then
        for (( idx = total; idx >= 2; idx-- )); do
            fname="fun"
            for (( k = 0; k < idx; k++ )); do
                fname="${fname}_${args[$k]}"
            done
            if declare -F "$fname" >/dev/null 2>&1; then
                local -a rest=()
                for (( k = idx; k < total; k++ )); do rest+=("${args[$k]}"); done
                "$fname" "${rest[@]}"
                return $?
            fi
        done
    fi

    fname="fun_${args[0]}"
    if declare -F "$fname" >/dev/null 2>&1; then
        local -a rest=()
        for (( k = 1; k < total; k++ )); do rest+=("${args[$k]}"); done
        "$fname" "${rest[@]}"
        return $?
    fi

    log_err "无效的指令: $*"
    echo
    print_doc
    return 1
}

print_doc() {
    local key
    for key in $(printf '%s\n' "${!DOC[@]}" | sort); do
        [ -n "$key" ] || continue
        printf '  %-36s %s\n' "$key" "${DOC[$key]}"
    done
}

#=============================================================================
# SSH 配置库（Host 子系统）
#   Tools/SSH/<name>.conf   key=value 格式
#=============================================================================
SSH_DIR() { printf '%s/Tools/SSH' "$ROOT"; }

ssh_conf_write() {
    local name="$1" ip="$2" port="$3" user="$4" pass="$5"
    local d; d=$(SSH_DIR); mkdir -p "$d"
    cat > "$d/$name.conf" <<EOF
# SSZG 主机凭据（生成时间 $(date '+%Y-%m-%d %H:%M:%S')）
IP=$ip
PORT=$port
USER=$user
PASS=$pass
EOF
    chmod 600 "$d/$name.conf"
}

ssh_conf_load() {
    local name="$1"
    local f; f="$(SSH_DIR)/$name.conf"
    [ -f "$f" ] || return 1
    SSH_IP=""; SSH_PORT=""; SSH_USER=""; SSH_PASS=""
    while IFS='=' read -r k v; do
        case "$k" in
            IP)   SSH_IP="$v" ;;
            PORT) SSH_PORT="$v" ;;
            USER) SSH_USER="$v" ;;
            PASS) SSH_PASS="$v" ;;
        esac
    done < "$f"
    [ -n "$SSH_IP" ] || return 1
    return 0
}

# 在目标机执行命令（sshpass 优先，缺失则提示）
ssh_exec() {
    local ip="$1" port="$2" user="$3" pass="$4"; shift 4
    local cmd="$*"
    if command -v sshpass >/dev/null 2>&1; then
        sshpass -p "$pass" ssh -o StrictHostKeyChecking=no \
            -o UserKnownHostsFile=/dev/null -o ConnectTimeout=10 \
            -p "$port" "$user@$ip" "$cmd" 2>/dev/null
    else
        ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
            -o ConnectTimeout=10 -o BatchMode=yes \
            -p "$port" "$user@$ip" "$cmd" 2>/dev/null
    fi
}

# 传文件到目标机
ssh_push() {
    local ip="$1" port="$2" user="$3" pass="$4" src="$5" dst="$6"
    if command -v sshpass >/dev/null 2>&1; then
        sshpass -p "$pass" scp -r -o StrictHostKeyChecking=no \
            -o UserKnownHostsFile=/dev/null -o ConnectTimeout=10 \
            -P "$port" "$src" "$user@$ip:$dst" 2>/dev/null
    else
        scp -r -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
            -o ConnectTimeout=10 -P "$port" "$src" "$user@$ip:$dst" 2>/dev/null
    fi
}
