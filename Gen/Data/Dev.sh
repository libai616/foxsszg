#!/bin/bash
#=============================================================================
# Gen_Data/Dev.sh —— SSZG 配置表生成器（XML → 服务端 Erl + 客户端 Lua）
#
#   输入：Data_Xml/xml_gy/{,core,core_s}/*.xml     209 个 XML
#   定义：Gen_Data/cfg/*.erl                       217 个配置定义
#   产出：★ 直接覆盖
#         Server_Data/src/*.erl                   服务端配置表源码
#         Client_Android/src/config/*.lua         客户端配置表源码（明文）
#
#   路径说明：
#     XML 分散在 xml_gy/core/、xml_gy/core_s/、xml_gy/ 三层，
#     生成器按 core_data_dir -> core_s_data_dir -> data_dir 顺序查找，
#     命中即用（同名文件以 core 优先），不做任何目录汇总。
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly GEN_CFG="$DIR/cfg"
readonly GEN_TPL="$DIR/tpl"
readonly GEN_INC="$DIR/inc"
readonly GEN_EBIN="$DIR/ebin"
readonly GEN_OUT="$DIR/out"

# XML 源：按官方机制分层查找，不做目录汇总
#   查找顺序 core/ -> core_s/ -> 根目录，命中即用（同名文件以 core 优先）
readonly GEN_DATA="$ROOT/Data/Xml/xml_gy"

readonly OUT_SRV="$ROOT/Server/Data/src"
readonly OUT_CLI="$ROOT/Client/Android/src/config"

ERL_BIN_DEFAULT="/usr/lib/erlang/bin/erl"

#-----------------------------------------------------------------------------
DOC[Gen_Data_Make]="[Gen] 从 XML 生成全部配置表（覆盖 Server_Data + Client_Android）"
DOC[Gen_Data_One]="[Gen] 生成单个配置表  用法: Gen_Data_One <模块名>"
DOC[Gen_Data_Clean]="[Gen] 清理生成器临时产物"
DOC[Gen_Data_Status]="[Gen] 查看生成器状态"

#-----------------------------------------------------------------------------
gen_erl() {
    local e; e=$(cfg_get ERL 2>/dev/null)
    if [ -n "$e" ] && [ -x "$e" ]; then printf '%s' "$e"; return 0; fi
    if [ -x "$ERL_BIN_DEFAULT" ]; then printf '%s' "$ERL_BIN_DEFAULT"; return 0; fi
    command -v erl 2>/dev/null || printf '%s' "$ERL_BIN_DEFAULT"
}

#-----------------------------------------------------------------------------
gen_prepare() {
    mkdir -p "$OUT_SRV" "$OUT_CLI" "$GEN_OUT" "$GEN_EBIN" 2>/dev/null
    return 0
}

#-----------------------------------------------------------------------------
# 编译生成器本体（core_src/*.erl + 根目录 env_cfg.erl）
#   原先脚本只编 cfg/，把 core_src 当成"已存在的产物"检查，
#   一旦 ebin 被清理就无法自愈。这里改为按 mtime 增量编译。
#-----------------------------------------------------------------------------
gen_build_core() {
    local erl; erl=$(gen_erl)
    local SB=""; command -v stdbuf >/dev/null 2>&1 && SB="stdbuf -oL -eL"
    local erlc; erlc="$(dirname "$erl")/erlc"
    [ -x "$erlc" ] || erlc=$(command -v erlc 2>/dev/null)
    if [ ! -x "$erlc" ]; then
        log_err "Gen_Data | 找不到 erlc"
        return 1
    fi

    mkdir -p "$GEN_EBIN"

    # env_cfg.erl 是生成器的语言环境配置，可能缺失（历史包排除过），
    # 用 tpl/env_cfg.erl 兜底恢复。
    if [ ! -f "$DIR/env_cfg.erl" ] && [ -f "$GEN_TPL/env_cfg.erl" ]; then
        cp -f "$GEN_TPL/env_cfg.erl" "$DIR/env_cfg.erl"
        log_dim "Gen_Data | 从 tpl 恢复 env_cfg.erl"
    fi

    local missing=() f n b
    for f in "$DIR"/core_src/*.erl "$DIR"/env_cfg.erl "$DIR"/map_src/*.erl; do
        [ -f "$f" ] || continue
        n=$(basename "$f" .erl)
        b="$GEN_EBIN/$n.beam"
        if [ ! -f "$b" ] || [ "$f" -nt "$b" ]; then
            missing+=("$f")
        fi
    done

    local cnt=${#missing[@]}
    if [ "$cnt" -eq 0 ]; then
        log_dim "   生成器 beam 已齐全 ($(ls "$GEN_EBIN"/gen_data*.beam "$GEN_EBIN"/cb_fun*.beam 2>/dev/null | wc -l) 个)"
        return 0
    fi

    log_info "Gen_Data | 编译生成器 $cnt 个"
    "$erlc" -o "$GEN_EBIN" -I "$GEN_INC" -I "$ROOT/Shared/inc" -pa "$GEN_EBIN" "${missing[@]}" 2>&1 \
        | grep -vE 'Warning: (variable .* is unused|erlang:get_stacktrace)' | head -20

    # 编译失败时 erlc 仍返回 0 的情况较少，这里做产物存在性兜底
    for n in gen_data gen_data_lib gen_data_file xml_parse cb_fun_lua env_cfg; do
        [ -f "$GEN_EBIN/$n.beam" ] || { log_err "Gen_Data | 生成器编译失败: 缺 $n.beam"; return 1; }
    done
    return 0
}

#-----------------------------------------------------------------------------
gen_check_tools() {
    local bad=0
    _chk() {
        local name="$1" path="$2"
        if [ -e "$path" ]; then
            printf '    %-22s OK\n' "$name"
        else
            printf '    %-22s MISSING\n' "$name"
            bad=$((bad + 1))
        fi
    }

    echo "  工具链:"
    _chk "gen_data.beam"      "$GEN_EBIN/gen_data.beam"
    _chk "gen_data_file.beam" "$GEN_EBIN/gen_data_file.beam"
    _chk "gen_data_lib.beam"  "$GEN_EBIN/gen_data_lib.beam"
    _chk "gen_data_valid.beam" "$GEN_EBIN/gen_data_valid.beam"
    _chk "xml_parse.beam"     "$GEN_EBIN/xml_parse.beam"
    _chk "env_cfg.beam"       "$GEN_EBIN/env_cfg.beam"
    _chk "kv.beam"            "$GEN_EBIN/kv.beam"
    _chk "cb_fun_lua.beam"    "$GEN_EBIN/cb_fun_lua.beam"

    echo "  数据:"
    _chk "XML 源"             "$GEN_DATA"
    _chk "cfg 定义"           "$GEN_CFG"
    _chk "tpl 模板"           "$GEN_TPL"

    return $bad
}

#-----------------------------------------------------------------------------
gen_build_cfg() {
    local erl; erl=$(gen_erl)
    local SB=""; command -v stdbuf >/dev/null 2>&1 && SB="stdbuf -oL -eL"
    local erlc; erlc="$(dirname "$erl")/erlc"
    [ -x "$erlc" ] || erlc=$(command -v erlc 2>/dev/null)
    if [ ! -x "$erlc" ]; then
        log_err "Gen_Data | 找不到 erlc"
        return 1
    fi

    local missing=() f n b
    for f in "$GEN_CFG"/*.erl; do
        [ -f "$f" ] || continue
        n=$(basename "$f" .erl)
        b="$GEN_EBIN/$n.beam"
        # 缺失 或 源文件比 beam 新 → 需要重编（原逻辑只判缺失，改了 cfg 永不生效）
        if [ ! -f "$b" ] || [ "$f" -nt "$b" ]; then
            missing+=("$f")
        fi
    done

    local cnt=${#missing[@]}
    if [ "$cnt" -eq 0 ]; then
        log_dim "   cfg beam 已齐全 ($(find "$GEN_EBIN" -name '*data.beam' 2>/dev/null | wc -l) 个)"
        return 0
    fi

    log_info "Gen_Data | 编译 cfg 定义 $cnt 个"
    "$erlc" -o "$GEN_EBIN" -I "$GEN_INC" -pa "$GEN_EBIN" "${missing[@]}" 2>&1 \
        | grep -vE 'Warning: variable .* is unused' | head -20
    return 0
}

#-----------------------------------------------------------------------------
# 把生成器输出规整为 0~100 百分比进度
#   $1 = cfg 定义总数（进度分母）
#   每处理完一个配置模块输出一行，同一模块的 erl/lua/hrl 多文件只计一次。
gen_filter_output() {
    local total="${1:-0}"
    local done=0 pct
    local -A seen=()
    while IFS= read -r line; do
        case "$line" in
            *"正在处理工作区"*|*"正在分析数据"*|*"请留意分析结果"*) continue ;;
            *"自动生成模板"*|*"完成工作区"*|*"总耗时量"*) continue ;;
            *"加载数据表"*) continue ;;
        esac
        if [[ "$line" == *"已生成文件:"* ]]; then
            local f="${line##*已生成文件: }"
            f="${f##*/}"
            local mod="${f%.*}"
            # 同一配置模块会产出 erl/lua/hrl 等多个文件，只按模块计一次
            [ -n "${seen[$mod]:-}" ] && continue
            seen[$mod]=1
            done=$((done + 1))
            if [ "$total" -gt 0 ]; then
                pct=$((done * 100 / total))
                if [ "$pct" -gt 100 ]; then pct=100; fi
            else
                pct=0
            fi
            printf '[%3d%%] Generating %s\n' "$pct" "$f"
            continue
        fi
        if [[ "$line" == *"error"* ]] || [[ "$line" == *"出错"* ]]; then
            printf '  %s\n' "$line"
            continue
        fi
        if [[ "$line" == *"=== result"* ]]; then
            printf '\n%s\n' "$line"
            continue
        fi
    done
    # 出错模块不会产出文件，实际处理数可能小于 cfg 总数，
    # 终态的 [100%] Building Success 由上层 dev.sh 的 build_success 统一输出。
}

#-----------------------------------------------------------------------------
fun_Gen_Data_Make() {
    log_info "══════ Gen_Data 生成全部配置表 ══════"
    local t0; t0=$(date +%s)

    hr
    gen_prepare || return 1
    gen_build_core || return 1

    hr
    local bad=0
    gen_check_tools || bad=$?
    if [ "$bad" -gt 0 ]; then
        log_err "Gen_Data | 工具链不完整（缺 $bad 项），终止"
        return 1
    fi

    hr
    gen_build_cfg || return 1

    local n_all; n_all=$(find "$GEN_CFG" -name '*.erl' 2>/dev/null | wc -l)
    local jobs; jobs=$(cfg_get GEN_JOBS 2>/dev/null); [ -z "$jobs" ] && jobs=4

    log_info "Gen_Data | cfg 定义 $n_all 个，开始生成（并行 $jobs 进程）"
    echo
    log_info "Scanning dependencies of target Gen_Data"

    local erl; erl=$(gen_erl)
    local SB=""; command -v stdbuf >/dev/null 2>&1 && SB="stdbuf -oL -eL"
    # ★ 必须 export，否则 eval 里 "$PROC_NUM"/"$GEN_MOD" 展开为空 → erl 语法错误
    export PROC_NUM="$jobs" GEN_MOD="all"
    ( cd "$DIR" && $SB "$erl" -noshell -pa ebin -eval '
        {ok, _} = application:ensure_all_started(xmerl),
        Opts = [{data_dir, "'"$GEN_DATA"'/"},
                {core_data_dir, "'"$GEN_DATA"'/core/"},
                {core_s_data_dir, "'"$GEN_DATA"'/core_s/"},
                {srv_path, "'"$OUT_SRV"'/"},
                {cli_path, "'"$OUT_CLI"'/"},
                {php_path, "'"$GEN_OUT"'/"},
                {inc_path, "'"$GEN_OUT"'/"},
                {temp_path, "'"$GEN_OUT"'/"},
                {lang, cn}, {encoding, unicode}, {proc_num, '"$PROC_NUM"'}],
        R = (catch gen_data:gen('"$GEN_MOD"', Opts)),
        io:format("~n=== result: ~p ===~n", [R]),
        case R of ok -> halt(0); _ -> halt(1) end.' ) 2>&1 | tee "$GEN_OUT/gen_data.raw.log" | gen_filter_output "$n_all"
    local rc=${PIPESTATUS[0]}

    local t1; t1=$(date +%s)
    local n_srv n_cli
    n_srv=$(find "$OUT_SRV" -name '*.erl' 2>/dev/null | wc -l)
    n_cli=$(find "$OUT_CLI" -name '*.lua' 2>/dev/null | wc -l)

    printf 'Gen_Data: srv=%s cli=%s (%ss)\n' "$n_srv" "$n_cli" "$((t1 - t0))" > "$DIR/.build_status"
    if [ "$rc" -ne 0 ]; then
        build_fail "Gen_Data" "生成器异常，详见 $GEN_OUT/gen_data.raw.log"
        return 1
    fi

    hr
    log_ok "Linking target Gen_Data"
    build_finish "Gen_Data" ok "生成服务端 $n_srv erl / 客户端 $n_cli lua" "$((t1 - t0))" "$OUT_SRV"
    return 0
}

#-----------------------------------------------------------------------------
fun_Gen_Data_One() {
    local mod="$1"
    if [ -z "$mod" ]; then
        log_err "用法: ./dev.sh Gen_Data_One <模块名>"
        return 1
    fi

    log_info "Gen_Data | 生成配置表: $mod"
    local t0; t0=$(date +%s)

    gen_prepare || return 1
    gen_build_core || return 1
    gen_build_cfg || return 1

    local erl; erl=$(gen_erl)
    local SB=""; command -v stdbuf >/dev/null 2>&1 && SB="stdbuf -oL -eL"
    local proc_num=1 gen_mod="$mod"
    export PROC_NUM="1" GEN_MOD="$mod"
    local MARK; MARK=$(mktemp)

    ( cd "$DIR" && $SB "$erl" -noshell -pa ebin -eval '
        {ok, _} = application:ensure_all_started(xmerl),
        Opts = [{data_dir, "'"$GEN_DATA"'/"},
                {core_data_dir, "'"$GEN_DATA"'/core/"},
                {core_s_data_dir, "'"$GEN_DATA"'/core_s/"},
                {srv_path, "'"$OUT_SRV"'/"},
                {cli_path, "'"$OUT_CLI"'/"},
                {php_path, "'"$GEN_OUT"'/"},
                {inc_path, "'"$GEN_OUT"'/"},
                {temp_path, "'"$GEN_OUT"'/"},
                {lang, cn}, {encoding, unicode}, {proc_num, '"$PROC_NUM"'}],
        R = (catch gen_data:gen('"$GEN_MOD"', Opts)),
        io:format("~n=== result: ~p ===~n", [R]),
        case R of ok -> halt(0); _ -> halt(1) end.' ) 2>&1 | tee "$GEN_OUT/gen_data_one.raw.log" | gen_filter_output 1
    local rc=${PIPESTATUS[0]}

    local t1; t1=$(date +%s)
    if [ "$rc" -ne 0 ]; then
        log_err "Gen_Data | $mod 生成器异常，详见 $GEN_OUT/gen_data_one.raw.log"
        return 1
    fi
    local changed=0 f
    for f in "$OUT_SRV/$mod.erl" "$OUT_CLI/$mod.lua"; do
        [ -f "$f" ] || continue
        [ "$f" -nt "$MARK" ] && changed=1
    done
    rm -f "$MARK"
    if [ "$changed" -eq 0 ]; then
        log_err "Gen_Data | $mod 生成失败（erl 报错或未产出，文件未更新）"
        return 1
    fi
    log_ok "Gen_Data | $mod 完成 ($((t1 - t0))s)"
    return 0
}

#-----------------------------------------------------------------------------
fun_Gen_Data_Clean() {
    log_info "Gen_Data | 清理生成器临时产物"
    rm -rf "$GEN_OUT" 2>/dev/null
    rm -f "$DIR/.build_status" 2>/dev/null
    log_ok "Gen_Data | 已清理（源码保留）"
    return 0
}

#-----------------------------------------------------------------------------
fun_Gen_Data_Status() {
    local n_xml n_cfg n_beam n_srv n_cli st
    n_xml=$(find "$GEN_DATA" -name '*.xml' 2>/dev/null | wc -l)
    n_cfg=$(find "$GEN_CFG" -name '*.erl' 2>/dev/null | wc -l)
    n_beam=$(find "$GEN_EBIN" -name '*.beam' 2>/dev/null | wc -l)
    n_srv=$(find "$OUT_SRV" -name '*.erl' 2>/dev/null | wc -l)
    n_cli=$(find "$OUT_CLI" -name '*.lua' 2>/dev/null | wc -l)
    st="未生成"
    [ -f "$DIR/.build_status" ] && st=$(cat "$DIR/.build_status")

    printf '  %-22s %s\n' "Gen_Data" "$st"
    printf '  %-22s xml=%-5s cfg=%-5s beam=%s\n' "  input" "$n_xml" "$n_cfg" "$n_beam"
    printf '  %-22s srv=%-5s cli=%s\n' "  output" "$n_srv" "$n_cli"
    printf '  %-22s %s\n' "  xml_path" "Data/Xml/xml_gy（绝对路径直接传参，无软链）"
    return 0
}

#-----------------------------------------------------------------------------
fun_Make()   { fun_Gen_Data_Make   "$@"; }
fun_One()    { fun_Gen_Data_One    "$@"; }
fun_Clean()  { fun_Gen_Data_Clean  "$@"; }
fun_Status() { fun_Gen_Data_Status "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
