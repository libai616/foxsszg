#!/bin/bash
#=============================================================================
# Server_Business/Dev.sh —— SSZG 服务端【业务逻辑层】
#
#   源码：Server_Business/src/（785 个 .erl）
#         ├── mod/      54 个玩法目录
#         ├── proto/    45 个协议包
#         ├── adm/ gm/ merge/ lib/ db/ cluster/ lang/
#         └── mapping.erl services.erl sys_lib.erl ...
#   预编译：Server_Business/prebuilt/（无源码的官方 beam，如 test_erws_handler）
#   产出：Server_Business/ebin/*.beam
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly BIZ_SRC="$DIR/src"
readonly BIZ_EBIN="$DIR/ebin"
readonly BIZ_PRE="$DIR/prebuilt"

#-----------------------------------------------------------------------------
DOC[Server_Business_Make]="编译业务逻辑源码"
DOC[Server_Business_Clean]="清理业务层产物"
DOC[Server_Business_Status]="查看业务层状态"

#-----------------------------------------------------------------------------
_count_beam() { find "$BIZ_EBIN" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l; }

#-----------------------------------------------------------------------------
fun_Server_Business_Make() {
    log_info "Server_Business | 编译业务逻辑层"
    local t0; t0=$(date +%s)

    if [ ! -d "$BIZ_SRC" ]; then
        log_err "Server_Business | 源码目录不存在: $BIZ_SRC"
        return 1
    fi

    local n_src
    n_src=$(find "$BIZ_SRC" -name '*.erl' 2>/dev/null | wc -l)
    if [ "$n_src" -eq 0 ]; then
        log_err "Server_Business | 无源码"
        return 1
    fi
    log_info "Server_Business | 源码 $n_src 个"

    mkdir -p "$BIZ_EBIN"

    # 业务层用 debug_info（与官方一致，可调试）
    build_run "Server/Business" "$BIZ_SRC" "$BIZ_EBIN" "debug_info"
    local rc=$?

    local compiled; compiled=$(_count_beam)

    # ---- 合并 prebuilt（无源码的官方 beam）----
    if [ -d "$BIZ_PRE" ]; then
        local pn; pn=$(find "$BIZ_PRE" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l)
        if [ "$pn" -gt 0 ]; then
            local names
            names=$(find "$BIZ_PRE" -maxdepth 1 -name '*.beam' -printf '%f ' 2>/dev/null)
            log_info "Server_Business | 合并预编译模块 $pn 个: $names"
            cp -f "$BIZ_PRE"/*.beam "$BIZ_EBIN"/ 2>/dev/null
        fi
    fi

    local final; final=$(_count_beam)
    local t1; t1=$(date +%s)
    printf 'Server_Business: %s beam (%ss)\n' "$final" "$((t1 - t0))" > "$DIR/.build_status"

    # 关键模块校验（main/proto_lib 属 Core 层，不在本层）
    local m miss=0
    for m in services mapping role_data role_group role_rpc adm gm_cmd cluster_group db; do
        [ -f "$BIZ_EBIN/$m.beam" ] || { log_warn "Server_Business | 缺 $m"; miss=$((miss + 1)); }
    done
    [ "$miss" -eq 0 ] && log_ok "Server_Business | 关键模块齐备"

    if [ "$compiled" -lt "$n_src" ]; then
        build_finish "Server_Business" fail "编译 $compiled / $n_src beam" "$((t1 - t0))" "$BIZ_EBIN"
    else
        build_finish "Server_Business" ok "产出 $final beam（编译 $compiled + 预置 $((final - compiled))）" "$((t1 - t0))" "$BIZ_EBIN"
    fi
    return $rc
}

#-----------------------------------------------------------------------------
fun_Server_Business_Clean() {
    log_info "Server_Business | 清理编译产物"
    rm -f "$BIZ_EBIN"/*.beam 2>/dev/null
    rm -f "$DIR/.build_status" "$DIR/.make.log" "$DIR/Emakefile"
    log_ok "Server_Business | 已清理（prebuilt/ 保留）"
    return 0
}

#-----------------------------------------------------------------------------
fun_Server_Business_Status() {
    local src=0 bin=0 pre=0
    src=$(find "$BIZ_SRC" -name '*.erl' 2>/dev/null | wc -l)
    bin=$(_count_beam)
    pre=$(find "$BIZ_PRE" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l)
    local st="未构建"
    [ -f "$DIR/.build_status" ] && st=$(cat "$DIR/.build_status")

    printf '  %-22s %s\n' "Server/Business" "$st"
    printf '  %-22s src=%s  prebuilt=%s  ebin=%s\n' "  ebin" "$src" "$pre" "$bin"
    return 0
}

#-----------------------------------------------------------------------------
fun_Make()   { fun_Server_Business_Make   "$@"; }
fun_Clean()  { fun_Server_Business_Clean  "$@"; }
fun_Status() { fun_Server_Business_Status "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
