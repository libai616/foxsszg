#!/bin/bash
#=============================================================================
# Gen_Proto/Dev.sh —— SSZG 协议生成器
#
#   输入：Gen_Proto/cfg/proto_*.erl     103 个协议定义（手写）
#         Gen_Proto/tpl/*.tpl.*         4 个输出模板
#   产出：★ 直接覆盖
#         Server_Business/src/proto/proto_*.erl        服务端协议模块（105 个）
#         Client_Android/src/sys/net/proto_mate.lua    客户端打包解析表
#         Server_Business/src/proto/rpc_cfg.erl        服务端 RPC 配置
#
#   注意：gen_proto 的默认输出路径写死为 ../../server/src/proto/，
#         本脚本用符号链接桥接（Gen_Proto/server -> Server_Business 的父级）。
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly GP_CFG="$DIR/cfg"
readonly GP_TPL="$DIR/tpl"
readonly GP_CLI="$DIR/cli"
readonly GP_EBIN="$DIR/ebin"
# 运行目录（gen_proto 期望 ../../ = 项目根，故放两层深）
readonly GP_RUNDIR="$DIR/run/proto_gen"

readonly OUT_SRV="$ROOT/Server/Business/src/proto"
readonly OUT_CLI_DIR="$ROOT/Client/Android/src/sys/net"
readonly OUT_CLI="$OUT_CLI_DIR/proto_mate.lua"

readonly INC_DIR="$ROOT/Shared/inc"
readonly LIB_EBIN="$ROOT/Server/Core/ebin"

ERL_BIN_DEFAULT="/usr/local/lib/erlang/bin/erl"

#-----------------------------------------------------------------------------
DOC[Gen_Proto_Make]="[协议] 从 cfg 生成服务端协议 + 客户端 proto_mate"
DOC[Gen_Proto_Status]="[协议] 查看协议生成器状态"
DOC[Gen_Proto_Clean]="[协议] 清理协议生成临时产物"

#-----------------------------------------------------------------------------
gp_erl() {
    local e; e=$(cfg_get ERL 2>/dev/null)
    if [ -n "$e" ] && [ -x "$e" ]; then printf '%s' "$e"; return 0; fi
    if [ -x "$ERL_BIN_DEFAULT" ]; then printf '%s' "$ERL_BIN_DEFAULT"; return 0; fi
    command -v erl 2>/dev/null || printf '%s' "$ERL_BIN_DEFAULT"
}

#-----------------------------------------------------------------------------
# 【关键】搭建 gen_proto 期望的目录结构
#
#   gen_proto 把产物写到 "./../../server/src/proto/"
#   所以我们必须让 <根>/../../server/src/proto 指向真实位置。
#
#   做法：在 Gen_Proto/ 下建
#     Gen_Proto/gen_proto/   ← 运行目录（cwd）
#     Gen_Proto/server ->    ← 软链到 ROOT 的父级目标
#
#   实际：
#     cwd = Gen_Proto/gen_proto
#     ../../  = ROOT
#     ../../server/src/proto = ROOT/server/src/proto
#   → 需要 ROOT/server/src/proto 存在
#-----------------------------------------------------------------------------
gp_prepare() {
    mkdir -p "$OUT_SRV" "$OUT_CLI_DIR" "$GP_EBIN" 2>/dev/null

    # ★ gen_proto 硬编码输出到 ../../server/src/proto/
    #   （相对其源码树：tools/gen_proto/ -> ../../ = server_core/）
    #
    #   我们在 Gen_Proto/run/proto_gen/ 里运行：
    #     cwd   = Gen_Proto/run/proto_gen
    #     ../../ = Gen_Proto
    #   所以期望 Gen_Proto/server/src/proto 存在。
    #
    #   用真实目录 + 生成后搬运的方式，避免在项目根留下多余结构。
    local rundir="$GP_RUNDIR"
    rm -rf "$rundir" 2>/dev/null
    mkdir -p "$rundir" 2>/dev/null

    # gen_proto 用 ./tpl ./cfg ./cli（相对 cwd）
    ln -sfn "$GP_TPL" "$rundir/tpl"
    ln -sfn "$GP_CFG" "$rundir/cfg"
    ln -sfn "$GP_CLI" "$rundir/cli"

    # gen_proto 输出到 ../../server/src/proto/（相对 cwd = Gen_Proto/server/src/proto）
    # 这里用真实目录，生成后搬运到 OUT_SRV，然后删除
    mkdir -p "$DIR/server/src/proto" 2>/dev/null

    return 0
}

#-----------------------------------------------------------------------------
# 生成后把 Gen_Proto/server/src/proto 的产物搬到真实位置
#-----------------------------------------------------------------------------
gp_collect() {
    local staged="$DIR/server/src/proto"
    if [ ! -d "$staged" ]; then
        log_warn "Gen_Proto | 暂存目录不存在，未搬运"
        return 1
    fi

    local n=0 f
    for f in "$staged"/*.erl; do
        [ -f "$f" ] || continue
        cp -f "$f" "$OUT_SRV/" && n=$((n + 1))
    done
    log_info "Gen_Proto | 搬运服务端协议 $n 个 -> Server_Business/src/proto/"

    # proto_200（战斗协议）的 pack_mate/convert_data 无法由当前生成器产出
    # （官方 main.erl 只预留模板占位符，未实现生成逻辑），
    # 因此固定使用官方产物覆盖，保证协议版本兼容功能不丢失。
    local official="$DIR/proto_200.official.erl"
    if [ -f "$official" ]; then
        cp -f "$official" "$OUT_SRV/proto_200.erl"
        log_info "Gen_Proto | proto_200 使用官方产物（含 pack_mate/convert_data）"
    else
        log_warn "Gen_Proto | 缺少 proto_200.official.erl，proto_200 将使用生成版（无版本兼容功能）"
    fi

    # 客户端产物
    if [ -f "$GP_CLI/proto_mate.lua" ]; then
        mkdir -p "$OUT_CLI_DIR"
        cp -f "$GP_CLI/proto_mate.lua" "$OUT_CLI"
        cp -f "$GP_CLI/proto_mate.js" "$OUT_CLI_DIR/proto_mate.js" 2>/dev/null
        log_info "Gen_Proto | 搬运客户端 proto_mate.lua/.js -> Client_Android/src/sys/net/"
    fi

    # 清理暂存（含空的 run 父目录）
    rm -rf "$DIR/server" 2>/dev/null
    rm -rf "$GP_RUNDIR" 2>/dev/null
    rmdir "$DIR/run" 2>/dev/null
    return 0
}

gp_check_tools() {
    local bad=0
    _chk() {
        local name="$1" path="$2"
        if [ -e "$path" ]; then
            printf '    %-20s OK\n' "$name"
        else
            printf '    %-20s MISSING\n' "$name"
            bad=$((bad + 1))
        fi
    }

    echo "  工具:"
    _chk "gen_proto.beam" "$GP_EBIN/gen_proto.beam"
    _chk "util.beam"      "$GP_EBIN/util.beam"
    echo "  数据:"
    _chk "cfg 定义"        "$GP_CFG"
    _chk "tpl 模板"        "$GP_TPL"
    _chk "protocol.hrl"    "$INC_DIR/protocol.hrl"

    return $bad
}

#-----------------------------------------------------------------------------
# 编译 cfg/proto_*.erl 成 beam（gen_proto 通过动态调用加载）
#-----------------------------------------------------------------------------
gp_build_cfg() {
    local erl; erl=$(gp_erl)
    local erlc; erlc="$(dirname "$erl")/erlc"
    [ -x "$erlc" ] || erlc=$(command -v erlc 2>/dev/null)
    if [ ! -x "$erlc" ]; then
        log_err "Gen_Proto | 找不到 erlc"
        return 1
    fi

    local missing=() f n
    for f in "$GP_CFG"/*.erl; do
        [ -f "$f" ] || continue
        n=$(basename "$f" .erl)
        [ -f "$GP_EBIN/$n.beam" ] || missing+=("$f")
    done

    local cnt=${#missing[@]}
    if [ "$cnt" -eq 0 ]; then
        log_dim "   cfg beam 已齐全 ($(find "$GP_EBIN" -name 'proto_*.beam' 2>/dev/null | wc -l) 个)"
        return 0
    fi

    log_info "Gen_Proto | 编译 cfg 定义 $cnt 个"
    "$erlc" -o "$GP_EBIN" -I "$INC_DIR" -pa "$GP_EBIN" "${missing[@]}" 2>&1 \
        | grep -vE 'Warning: .*(unused|export)' | head -20
    return 0
}

#-----------------------------------------------------------------------------
gp_filter_output() {
    local line total=0
    while IFS= read -r line; do
        case "$line" in
            *"===========proto_"*)
                total=$((total + 1))
                local n="${line##*===========}"
                printf '[%3d] Generating %s.erl\n' "$total" "$n"
                continue
                ;;
        esac
        case "$line" in
            *"正在生成协议"*|*"--------"*) continue ;;
        esac
        if [[ "$line" == *"> rpc_cfg.erl"* ]] || [[ "$line" == *"> proto_mate."* ]]; then
            printf '     CXX %s\n' "${line##*> }"
            continue
        fi
        if [[ "$line" == *"所有协议已生成"* ]]; then
            printf '\n  %s\n' "${line##*] }"
            continue
        fi
        if [[ "$line" == *"result:"* ]]; then
            printf '  %s\n' "$line"
            continue
        fi
    done
}

#-----------------------------------------------------------------------------
fun_Gen_Proto_Make() {
    log_info "══════ Gen_Proto 生成协议 ══════"
    local t0; t0=$(date +%s)

    hr
    local bad=0
    gp_check_tools || bad=$?
    if [ "$bad" -gt 0 ]; then
        log_err "Gen_Proto | 工具链不完整（缺 $bad 项），终止"
        return 1
    fi

    hr
    gp_prepare || return 1
    gp_build_cfg || return 1

    local n_cfg; n_cfg=$(find "$GP_CFG" -name '*.erl' 2>/dev/null | wc -l)
    log_info "Gen_Proto | cfg 定义 $n_cfg 个，开始生成"
    echo
    log_info "Scanning dependencies of target Gen_Proto"

    local erl; erl=$(gp_erl)

    ( cd "$GP_RUNDIR" && "$erl" -noshell \
        -pa "$GP_EBIN" -pa "$LIB_EBIN" \
        -eval "
        case catch gen_proto:module_info(exports) of
            L when is_list(L) -> ok;
            _ ->
                io:format(\"~n=== ERROR: gen_proto.beam 是 OTP19 编译产物，OTP27 无法加载 ===~n\"),
                io:format(\"=== 协议已由 V261121 预生成（proto_*.erl），无需重新生成 ===~n\"),
                halt(1)
        end,
        R = (catch gen_proto:compile(all)),
        io:format(\"~n=== result: ~p ===~n\", [R]),
        halt()." ) 2>&1 | gp_filter_output

    # 搬运产物并从暂存目录清理
    local rc=${PIPESTATUS[0]}

    # gen_proto 无法加载（OTP19 产物）——报告失败，保留已有协议
    if [ "$rc" -ne 0 ]; then
        hr
        local t_f; t_f=$(date +%s)
        build_finish "Gen_Proto" fail "协议生成器不可用，沿用现有协议" "$((t_f - t0))" ""
        return 1
    fi

    gp_collect

    local t1; t1=$(date +%s)
    local n_srv n_cli
    n_srv=$(find "$OUT_SRV" -name 'proto_*.erl' 2>/dev/null | wc -l)
    n_cli=$(find "$OUT_CLI_DIR" -name 'proto_mate.*' 2>/dev/null | wc -l)

    printf 'Gen_Proto: srv=%s cli=%s (%ss)\n' "$n_srv" "$n_cli" "$((t1 - t0))" > "$DIR/.build_status"

    hr
    log_ok "Linking target Gen_Proto"
    build_finish "Gen_Proto" ok "生成服务端协议 $n_srv / 客户端 $n_cli" "$((t1 - t0))" "$OUT_SRV"
    return 0
}

#-----------------------------------------------------------------------------
fun_Gen_Proto_Status() {
    local n_cfg n_beam n_srv n_cli n_rpc st
    n_cfg=$(find "$GP_CFG" -name '*.erl' 2>/dev/null | wc -l)
    n_beam=$(find "$GP_EBIN" -name 'proto_*.beam' 2>/dev/null | wc -l)
    n_srv=$(find "$OUT_SRV" -name 'proto_*.erl' 2>/dev/null | wc -l)
    n_cli=$(find "$OUT_CLI_DIR" -name 'proto_mate.*' 2>/dev/null | wc -l)
    if [ -f "$OUT_SRV/rpc_cfg.erl" ]; then n_rpc="有"; else n_rpc="缺"; fi
    st="未生成"
    [ -f "$DIR/.build_status" ] && st=$(cat "$DIR/.build_status")

    printf '  %-22s %s\n' "Gen_Proto" "$st"
    printf '  %-22s cfg=%-5s beam=%-5s srv=%-5s cli=%-3s rpc_cfg=%s\n' "  " "$n_cfg" "$n_beam" "$n_srv" "$n_cli" "$n_rpc"

    if [ -f "$OUT_CLI" ]; then
        printf '  %-22s %s  %s\n' "  proto_mate.lua" \
            "$(stat -c%s "$OUT_CLI" 2>/dev/null) B" \
            "$(md5sum "$OUT_CLI" 2>/dev/null | cut -c1-16)"
    fi
    return 0
}

#-----------------------------------------------------------------------------
fun_Gen_Proto_Clean() {
    log_info "Gen_Proto | 清理生成临时产物"
    rm -rf "$DIR/run" "$DIR/server" 2>/dev/null
    rm -f "$DIR/.build_status" 2>/dev/null
    log_ok "Gen_Proto | 已清理（源码和产物保留）"
    return 0
}

#-----------------------------------------------------------------------------
fun_Make()   { fun_Gen_Proto_Make   "$@"; }
fun_Clean()  { fun_Gen_Proto_Clean  "$@"; }
fun_Status() { fun_Gen_Proto_Status "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
