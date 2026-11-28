#!/bin/bash
#=============================================================================
# Server_CombatEngine/Dev.sh —— SSZG 服务端【战斗引擎 + 核心模块层】
#
#   源码：Server_CombatEngine/src/（23 个 .erl）
#         ├── mod/combat/   战斗引擎 12 个（combat/combat_effect/combat_buff...）
#         ├── mod/attr/     属性计算
#         ├── mod/skill/    技能库
#         ├── mod/login/    登录协议
#         ├── cluster/      跨服动态分组
#         ├── recon/        性能分析
#         └── proto_lib.erl / rpc_monitor.erl / server_monitor.erl
#
#   产出：Server_CombatEngine/ebin/*.beam
#
#   注意：本层会【覆盖】业务层同名模块。修改战斗逻辑必须改这里。
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly CMB_SRC="$DIR/src"
readonly CMB_EBIN="$DIR/ebin"

#-----------------------------------------------------------------------------
DOC[Server_CombatEngine_Make]="编译战斗引擎与核心模块"
DOC[Server_CombatEngine_Clean]="清理战斗引擎产物"
DOC[Server_CombatEngine_Status]="查看战斗引擎层状态"

#-----------------------------------------------------------------------------
_count_beam() { find "$CMB_EBIN" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l; }

#-----------------------------------------------------------------------------
fun_Server_CombatEngine_Make() {
    log_info "Server_CombatEngine | 编译战斗引擎与核心模块"
    local t0; t0=$(date +%s)

    if [ ! -d "$CMB_SRC" ]; then
        log_err "Server_CombatEngine | 源码目录不存在: $CMB_SRC"
        return 1
    fi

    local n_src
    n_src=$(find "$CMB_SRC" -name '*.erl' 2>/dev/null | wc -l)
    if [ "$n_src" -eq 0 ]; then
        log_err "Server_CombatEngine | 无源码"
        return 1
    fi
    log_info "Server_CombatEngine | 源码 $n_src 个"

    mkdir -p "$CMB_EBIN"

    # 官方参数为 encrypt_debug_info（无 crypto key 会整轮中止），此处用 debug_info
    build_run "Server/CombatEngine" "$CMB_SRC" "$CMB_EBIN" "debug_info"
    local rc=$?

    local final; final=$(_count_beam)
    local t1; t1=$(date +%s)
    printf 'Server_CombatEngine: %s beam (%ss)\n' "$final" "$((t1 - t0))" > "$DIR/.build_status"

    # 战斗引擎 12 模块校验
    local m miss=0
    for m in combat combat_effect combat_buff combat_util combat_target \
             combat_dict combat_ai combat_drama combat_mgr \
             combat_replay_mgr combat_replay_server combat_replay_cache_mgr; do
        [ -f "$CMB_EBIN/$m.beam" ] || { log_warn "Server_CombatEngine | 缺 $m"; miss=$((miss + 1)); }
    done
    [ "$miss" -eq 0 ] && log_ok "Server_CombatEngine | 战斗引擎 12 模块齐备"

    if [ "$final" -lt "$n_src" ]; then
        _outdir="$ROOT/Server/CombatEngine/ebin"
        build_finish "Server_CombatEngine" fail "产出 $final / $n_src beam" "$((t1 - t0))" "$_outdir"
    else
        _outdir="$ROOT/Server/CombatEngine/ebin"
    build_finish "Server_CombatEngine" ok "产出 $final beam" "$((t1 - t0))" "$_outdir"
    fi
    return $rc
}

#-----------------------------------------------------------------------------
fun_Server_CombatEngine_Clean() {
    log_info "Server_CombatEngine | 清理编译产物"
    rm -f "$CMB_EBIN"/*.beam 2>/dev/null
    rm -f "$DIR/.build_status" "$DIR/.make.log" "$DIR/Emakefile"
    log_ok "Server_CombatEngine | 已清理"
    return 0
}

#-----------------------------------------------------------------------------
fun_Server_CombatEngine_Status() {
    local src=0 bin=0
    src=$(find "$CMB_SRC" -name '*.erl' 2>/dev/null | wc -l)
    bin=$(_count_beam)
    local st="未构建"
    [ -f "$DIR/.build_status" ] && st=$(cat "$DIR/.build_status")

    printf '  %-22s %s\n' "Server/CombatEngine" "$st"
    printf '  %-22s src=%s  ebin=%s\n' "  ebin" "$src" "$bin"
    return 0
}

#-----------------------------------------------------------------------------
fun_Make()   { fun_Server_CombatEngine_Make   "$@"; }
fun_Clean()  { fun_Server_CombatEngine_Clean  "$@"; }
fun_Status() { fun_Server_CombatEngine_Status "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
