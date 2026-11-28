#!/bin/bash
#=============================================================================
# Server_Data/Dev.sh —— SSZG 服务端【配置表数据层】
#
#   源码：Server_Data/src/*.erl（199 个，由 tools/gen_data 从 xml_gy 生成）
#   产出：Server_Data/ebin/*.beam
#
#   编译采用 CMake 风格逐文件进度输出：
#     Scanning dependencies of target Server_Data
#     [  0%] Building Erlang object src/attr_data.erl
#     ...
#     Linking Erlang target Server_Data
#     [100%] Built target Server_Data (199 files)
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly DATA_SRC="$DIR/src"
readonly DATA_EBIN="$DIR/ebin"

#-----------------------------------------------------------------------------
DOC[Server_Data_Make]="编译配置表源码"
DOC[Server_Data_Clean]="清理配置表产物"
DOC[Server_Data_Status]="查看配置表层状态"

#-----------------------------------------------------------------------------
# 统计当前 ebin 产出数
#-----------------------------------------------------------------------------
_count_beam() { find "$DATA_EBIN" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l; }

#-----------------------------------------------------------------------------
fun_Server_Data_Make() {
    log_info "Server_Data | 编译配置表"
    local t0; t0=$(date +%s)

    if [ ! -d "$DATA_SRC" ]; then
        log_err "Server_Data | 源码目录不存在: $DATA_SRC"
        return 1
    fi

    local n_src
    n_src=$(find "$DATA_SRC" -name '*.erl' 2>/dev/null | wc -l)
    if [ "$n_src" -eq 0 ]; then
        log_err "Server_Data | 无源码"
        return 1
    fi
    log_info "Server_Data | 源码 $n_src 个"

    mkdir -p "$DATA_EBIN"

    # ---- 编译（CMake 风格进度）----
    # 官方参数为 encrypt_debug_info，但环境无 crypto key 会导致整轮中止。
    # 策略：直接使用 debug_info，保证一次编译全部成功，避免二次重编浪费时间。
    #       若需启用加密，在 $HOME 放置 .erlang.crypt 后将下行改为 encrypt_debug_info。
    build_run "Server/Data" "$DATA_SRC" "$DATA_EBIN" "debug_info"
    local rc=$?

    local final; final=$(_count_beam)
    local t1; t1=$(date +%s)
    printf 'Server_Data: %s beam (%ss)\n' "$final" "$((t1 - t0))" > "$DIR/.build_status"

    if [ "$final" -lt "$n_src" ]; then
        _outdir="$ROOT/Server/Data/ebin"
        build_finish "Server_Data" fail "产出 $final / $n_src beam" "$((t1 - t0))" "$_outdir"
    else
        _outdir="$ROOT/Server/Data/ebin"
    build_finish "Server_Data" ok "产出 $final beam" "$((t1 - t0))" "$_outdir"
    fi
    return $rc
}

#-----------------------------------------------------------------------------
fun_Server_Data_Clean() {
    log_info "Server_Data | 清理编译产物"
    rm -f "$DATA_EBIN"/*.beam 2>/dev/null
    rm -f "$DIR/.build_status" "$DIR/.make.log" "$DIR/Emakefile"
    log_ok "Server_Data | 已清理"
    return 0
}

#-----------------------------------------------------------------------------
fun_Server_Data_Status() {
    local src=0 bin=0
    src=$(find "$DATA_SRC" -name '*.erl' 2>/dev/null | wc -l)
    bin=$(_count_beam)
    local st="未构建"
    [ -f "$DIR/.build_status" ] && st=$(cat "$DIR/.build_status")

    printf '  %-22s %s\n' "Server/Data" "$st"
    printf '  %-22s src=%s  ebin=%s\n' "  ebin" "$src" "$bin"
    return 0
}

#-----------------------------------------------------------------------------
# 短名映射（支持 ./Dev.sh Make 形式）
#-----------------------------------------------------------------------------
fun_Make()   { fun_Server_Data_Make   "$@"; }
fun_Clean()  { fun_Server_Data_Clean  "$@"; }
fun_Status() { fun_Server_Data_Status "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
