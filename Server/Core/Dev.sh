#!/bin/bash
#=============================================================================
# Server_Core/Dev.sh —— SSZG 服务端【核心框架层】
#
#   职责：Erlang 服务器基础框架
#         启动引导 / TCP 连接 / 集群通信 / MySQL 连接池 / 日志 / 运维接口
#
#   源码：Server_Core/src/（105 个 .erl）
#         ├── sys/          12 个  系统框架（sys_conn/sys_env/sys_boot/sys_listener...）
#         ├── cluster/       5 个  集群（cluster_srv/cli/msg + big_world_srv/cli）
#         ├── mysql/         2 个  MySQL 缓冲
#         ├── ejson/         5 个  JSON 编解码
#         ├── emysql/       11 个  MySQL 驱动
#         ├── thirdparty/   36 个  lager/goldrush/glc/mochinum
#         ├── thrift_flume/ 28 个  Thrift RPC + Flume 日志上报
#         └── 根目录         6 个  main/protocol/logger/json/dev/ptester
#
#   产出：Server_Core/ebin/*.beam
#
#   注意：本层是其它各层编译时的依赖（提供 lager_transform parse_transform
#         与各业务模块引用的函数），必须最先编译。
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly CORE_SRC="$DIR/src"
readonly CORE_EBIN="$DIR/ebin"
readonly CORE_INC="$ROOT/Shared/inc"
readonly CORE_KEYMODS="main protocol sys_conn sys_env sys_boot sys_listener
                       sys_acceptor sys_gc sys_rand sys_code sys_shutdown
                       cluster_srv cluster_cli cluster_msg big_world_srv big_world_cli
                       db_buffer db_buffer_server web_conn logger"

#-----------------------------------------------------------------------------
DOC[Server_Core_Make]="[Core]     编译核心框架层源码"
DOC[Server_Core_Clean]="[Core]     清理核心框架层产物"
DOC[Server_Core_Status]="[Core]     查看核心框架层状态"
DOC[Server_Core_Verify]="[Core]     校验关键模块与源码完整性"

#-----------------------------------------------------------------------------
_count_beam() { find "$CORE_EBIN" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l; }
_count_src()  { find "$CORE_SRC" -name '*.erl' 2>/dev/null | wc -l; }

#-----------------------------------------------------------------------------
# Make —— 编译核心框架层
#-----------------------------------------------------------------------------
fun_Server_Core_Make() {
    log_info "Server_Core | 编译核心框架层"
    local t0; t0=$(date +%s)

    if [ ! -d "$CORE_SRC" ]; then
        log_err "Server_Core | 源码目录不存在: $CORE_SRC"
        return 1
    fi

    local n_src; n_src=$(_count_src)
    if [ "$n_src" -eq 0 ]; then
        log_err "Server_Core | 无源码"
        return 1
    fi
    log_info "Server_Core | 源码 $n_src 个"

    mkdir -p "$CORE_EBIN"

    # 清理旧产物，避免残留（logger 改名等历史问题）
    find "$CORE_EBIN" -maxdepth 1 -name '*.beam' -delete 2>/dev/null

    # 官方参数为 encrypt_debug_info，但环境无 crypto key 会导致整轮中止。
    # 策略：使用 debug_info，保证一次编译全部成功。
    build_run "Server_Core" "$CORE_SRC" "$CORE_EBIN" "debug_info"
    local rc=$?

    local final; final=$(_count_beam)
    local t1; t1=$(date +%s)
    printf 'Server_Core: %s beam (%ss)\n' "$final" "$((t1 - t0))" > "$DIR/.build_status"

    if [ "$final" -lt "$n_src" ]; then
        _outdir="$ROOT/Server/Core/ebin"
        build_finish "Server_Core" fail "产出 $final / $n_src beam" "$((t1 - t0))" "$_outdir"
    else
        _outdir="$ROOT/Server/Core/ebin"
    build_finish "Server_Core" ok "产出 $final beam" "$((t1 - t0))" "$_outdir"
    fi
    return $rc
}

#-----------------------------------------------------------------------------
# Clean
#-----------------------------------------------------------------------------
fun_Server_Core_Clean() {
    log_info "Server_Core | 清理核心框架层产物"
    find "$CORE_EBIN" -maxdepth 1 -name '*.beam' -delete 2>/dev/null
    rm -f "$DIR/.build_status"
    log_ok "Server_Core | 已清理"
    return 0
}

#-----------------------------------------------------------------------------
# Status
#-----------------------------------------------------------------------------
fun_Server_Core_Status() {
    local n_beam n_src
    n_beam=$(_count_beam)
    n_src=$(_count_src)
    local st="未构建"
    [ -f "$DIR/.build_status" ] && st=$(cat "$DIR/.build_status")

    printf '  %-22s %s\n' "Server/Core" "$st"
    printf '  %-22s %s\n' "  源码" "$n_src 个 .erl"
    printf '  %-22s %s\n' "  产出" "$n_beam beam"
    return 0
}

#-----------------------------------------------------------------------------
# Verify —— 校验关键模块
#-----------------------------------------------------------------------------
fun_Server_Core_Verify() {
    log_info "Server_Core | 校验关键模块"
    local miss=0 misslist="" m
    for m in $CORE_KEYMODS; do
        if [ ! -f "$CORE_EBIN/$m.beam" ]; then
            miss=$((miss + 1))
            misslist="$misslist $m"
        fi
    done

    if [ "$miss" -eq 0 ]; then
        log_ok "Server_Core | 关键模块全部就位（$(echo $CORE_KEYMODS | wc -w) 个）"
    else
        log_warn "Server_Core | 缺 $miss 个关键模块:$misslist"
        return 1
    fi

    local n_beam n_src
    n_beam=$(_count_beam); n_src=$(_count_src)
    if [ "$n_beam" -eq "$n_src" ]; then
        log_ok "Server_Core | 源码与产出一致（$n_src）"
    else
        log_warn "Server_Core | 源码 $n_src，产出 $n_beam，不一致"
        return 1
    fi
    return 0
}

#-----------------------------------------------------------------------------

#-----------------------------------------------------------------------------
# 短名映射
#-----------------------------------------------------------------------------
fun_Make()   { fun_Server_Core_Make   "$@"; }
fun_Clean()  { fun_Server_Core_Clean  "$@"; }
fun_Status() { fun_Server_Core_Status "$@"; }
fun_Verify() { fun_Server_Core_Verify "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
