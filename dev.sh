#!/bin/bash
#=============================================================================
# dev.sh —— SSZG 项目【统一构建入口】
#
#   四组命令：
#     Client  Lua / Res / Make / Update     客户端：加密、打包、热更
#     Server  Make / Clean / Pack           服务端：编译、清理、打包
#     Gen     Data / Proto / Clean          数据：配置表、协议、清理
#     Host    SSH / Scan / Run / Check      主机：凭据、扫描、更新
#
#   统一产出格式：
#     Scanning dependencies of target <目标>
#     [  0%] Building Erlang object src/xxx.erl
#     [100%] Building Success Out=>[<目录>] Count[<数量>] Time[<耗时>S]
#
#   目录：
#     Server/{Core,Data,CombatEngine,Business}/   服务端四层
#     Client/Android/                             客户端
#     Gen/{Data,Proto}/                           生成器
#     Shared/inc/                                 公共头文件
#     Release/Apk/                                客户端 APK 产物
#     Release/Update/                             热更包产物
#     Release/Server/<VER>/                       服务端版本包
#     Tools/SSH/                                  主机凭据
#=============================================================================

set -o pipefail

ROOT="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT" || { echo "无法进入 $ROOT"; exit 1; }

# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly RELEASE_APK="$ROOT/Release/Apk"
readonly RELEASE_UPDATE="$ROOT/Release/Update"
readonly RELEASE_SERVER="$ROOT/Release/Server"
readonly SSH_STORE="$ROOT/Tools/SSH"
readonly SCAN_DATA="$ROOT/Tools/SSH/.scan_result"

readonly SERVER_LAYERS=(Core Data CombatEngine Business)
readonly SRC_LAYER_MAP_Core="Core"
readonly SRC_LAYER_MAP_Data="Data"
readonly SRC_LAYER_MAP_CombatEngine="CombatEngine"
readonly SRC_LAYER_MAP_Business="Business"

#-----------------------------------------------------------------------------
# 内部工具
#-----------------------------------------------------------------------------
_call() {
    local sub="$1"; shift
    if [ ! -f "$ROOT/$sub/Dev.sh" ]; then
        log_err "子系统脚本缺失: $sub/Dev.sh"
        return 1
    fi
    if command -v stdbuf >/dev/null 2>&1; then
        stdbuf -oL -eL bash "$ROOT/$sub/Dev.sh" "$@"
    else
        bash "$ROOT/$sub/Dev.sh" "$@"
    fi
}

_elapsed() { echo $(( $(date +%s) - $1 )); }

# 从源码目录统计 .erl
_count_erl() { find "$1" -name '*.erl' 2>/dev/null | wc -l; }

#-----------------------------------------------------------------------------
# help
#-----------------------------------------------------------------------------
DOC[help]="显示所有可用指令"

fun_help() {
    echo
    printf '%s\n' "══════════════════════════════════════════════════════════════════════"
    printf '  %-24s %s\n' "指令" "说明"
    printf '%s\n' "══════════════════════════════════════════════════════════════════════"
    print_doc
    echo
}

#=============================================================================
#  Client —— 客户端
#=============================================================================

#-----------------------------------------------------------------------------
# Client Lua [名称]
#   带名称：只加密指定 lua（支持 a.b.c 或 路径不带扩展名）
#   不带：全量加密
#-----------------------------------------------------------------------------
DOC[Client_Lua]="[加密Lua] 编译加密指定Lua 用法：Client Lua <名称> --带名称只加密指定 不带全量加密"

fun_Client_Lua() {
    local name="${1:-}"
    local t0; t0=$(date +%s)
    build_begin "Client_Lua"

    local src="$ROOT/Client/Android/src"
    local packed="$ROOT/Client/Android/packed/src"
    local tool="$ROOT/Tools/xxtea_pack.py"

    [ -d "$src" ] || { build_fail "Client_Lua" "源码目录不存在"; return 1; }
    [ -f "$tool" ] || { build_fail "Client_Lua" "缺少加密工具"; return 1; }
    mkdir -p "$packed"

    if [ -z "$name" ]; then
        # 全量
        local n_src; n_src=$(find "$src" -name '*.lua' 2>/dev/null | wc -l)
        build_item 0 "Lua" "全部 $n_src 个 .lua（增量同步）"
        ( cd "$ROOT/Tools" && python3 xxtea_pack.py sync \
            "$src" "$packed" --keep=main.lua,config.lua ) 2>&1 | tail -2 | while IFS= read -r l; do
                printf '         %s\n' "$l"
            done
    else
        # 单个：名称可以是 a.b.c / a/b/c / a/b/c.lua
        local rel="${name//./\/}"
        rel="${rel%.lua}"
        local f="$src/$rel.lua"
        if [ ! -f "$f" ]; then
            build_fail "Client_Lua" "找不到源文件: src/$rel.lua"
            return 1
        fi
        build_item 0 "Lua" "src/$rel.lua"
        ( cd "$ROOT/Tools" && python3 xxtea_pack.py sync \
            "$src" "$packed" --keep=main.lua,config.lua ) >/dev/null 2>&1
        # 强制单文件重新加密（sync 靠 mtime，同秒内改动可能漏）
        python3 "$tool" encrypt "$f" --out="$packed/$rel.luac" >/dev/null 2>&1
        build_item 99 "Lua" "src/$rel.lua"
    fi

    # 同步 src 下无源码的 .luac（纯预编译）
    find "$src" -name '*.luac' 2>/dev/null | while IFS= read -r f; do
        local rel="${f#$src/}"
        [ -f "$src/${rel%.luac}.lua" ] && continue
        mkdir -p "$packed/$(dirname "$rel")"
        cp -f "$f" "$packed/$rel"
    done

    local n; n=$(find "$packed" -name '*.luac' 2>/dev/null | wc -l)
    build_success "$packed" "$n" "$(_elapsed $t0)"
    return 0
}

#-----------------------------------------------------------------------------
# Client Res —— 全量加密资源
#-----------------------------------------------------------------------------
DOC[Client_Res]="[加密Res] 编译加密全量res 用法：Client Res"

fun_Client_Res() {
    local t0; t0=$(date +%s)
    build_begin "Client_Res"

    local src="$ROOT/Client/Android/res"
    local packed="$ROOT/Client/Android/packed/res"
    local tool="$ROOT/Tools/xxtea_pack.py"

    [ -d "$src" ] || { build_fail "Client_Res" "res 目录不存在"; return 1; }
    [ -f "$tool" ] || { build_fail "Client_Res" "缺少加密工具"; return 1; }
    mkdir -p "$packed"

    local n_img; n_img=$(find "$src" -name '*.png' -o -name '*.jpg' 2>/dev/null | wc -l)
    build_item 0 "Res" "全量 $n_img 个 png/jpg（增量同步）"

    ( cd "$ROOT/Tools" && python3 xxtea_pack.py sync \
        "$src" "$packed" --ext=png,jpg ) 2>&1 | tail -2 | while IFS= read -r l; do
            printf '         %s\n' "$l"
        done

    # 非图片资源原样复制
    ( cd "$src" && find . -type f ! -name '*.png' ! -name '*.jpg' -print0 2>/dev/null \
        | while IFS= read -r -d '' f; do
            mkdir -p "$packed/$(dirname "$f")"
            cp -f "$f" "$packed/$f"
          done )

    local n; n=$(find "$packed" -type f 2>/dev/null | wc -l)
    build_success "$packed" "$n" "$(_elapsed $t0)"
    return 0
}

#-----------------------------------------------------------------------------
# Client Make [Publish|Debug]  —— 打包 APK 并签名，产物到 Release/Apk
#-----------------------------------------------------------------------------
DOC[Client_Make]="[打包客户端] 打包客户端并且签名 用法：Client Make <类型> [Publish|Debug] --不带类型默认Publish 产物到Release/Apk"

fun_Client_Make() {
    local type="${1:-Publish}"
    local label
    case "${type,,}" in
        publish) label="publish" ;;
        debug)   label="debug" ;;
        *) log_err "类型只能是 Publish / Debug"; return 1 ;;
    esac

    local t0; t0=$(date +%s)
    build_begin "Client_Make[$label]"

    # 调用客户端子系统出包（内部已是统一格式）
    _call "Client/Android" Make "$label"
    local rc=$?
    if [ $rc -ne 0 ]; then
        build_fail "Client_Make" "客户端出包失败"
        return 1
    fi

    local apk="$ROOT/Client/Android/ebin/sszg_publish.apk"
    [ "$label" = "debug" ] && apk="$ROOT/Client/Android/ebin/sszg_debug.apk"
    if [ ! -f "$apk" ]; then
        build_fail "Client_Make" "APK 未生成: $apk"
        return 1
    fi

    mkdir -p "$RELEASE_APK"
    local out="$RELEASE_APK/sszg_${label}.apk"
    cp -f "$apk" "$out"
    chmod 644 "$out"

    local sz; sz=$(du -h "$out" | cut -f1)
    local md5; md5=$(md5sum "$out" | cut -d' ' -f1)
    echo "         APK   : $out"
    echo "         Size  : $sz"
    echo "         MD5   : $md5"
    build_success "$RELEASE_APK" 1 "$(_elapsed $t0)"
    return 0
}

#-----------------------------------------------------------------------------
# Client Update —— 打热更包，产物到 Release/Update
#-----------------------------------------------------------------------------
DOC[Client_Update]="[打热更包] 生成热更包 (diff→zip/inc_ver/url_config) 产物到Release/Update"

fun_Client_Update() {
    local t0; t0=$(date +%s)
    build_begin "Client_Update"

    local gen="$ROOT/Tools/gen_update.py"
    [ -f "$gen" ] || { build_fail "Client_Update" "缺少 gen_update.py"; return 1; }

    # gen_update 内部写 Web/update（nginx 服务目录）+ 自检 + publish
    python3 "$gen" android demo "$ROOT" 2>&1 \
        | grep -vE "^  md5 scan" \
        | while IFS= read -r l; do printf '         %s\n' "$l"; done
    local rc=${PIPESTATUS[0]}

    # 同步产物到 Release/Update
    local updir="$ROOT/Web/update/update_android_demo"
    if [ -d "$updir" ]; then
        if [ -L "$RELEASE_UPDATE" ]; then
            # Release/Update 是软链 → 与 updir 同一份，绝不能 rm/cp（会删真实基线）
            local ver; ver=$(cat "$updir/version2.txt" 2>/dev/null || echo '?')
            echo "         Version: $ver"
            echo "         Mirror : $RELEASE_UPDATE -> $updir（软链，无需复制）"
        else
            mkdir -p "$RELEASE_UPDATE"
            rm -rf "$RELEASE_UPDATE/assets" "$RELEASE_UPDATE/zip" "$RELEASE_UPDATE/inc_ver"
            [ -d "$updir/assets" ]  && cp -a "$updir/assets"  "$RELEASE_UPDATE/"
            [ -d "$updir/zip" ]     && cp -a "$updir/zip"     "$RELEASE_UPDATE/"
            [ -d "$updir/inc_ver" ] && cp -a "$updir/inc_ver" "$RELEASE_UPDATE/"
            cp -f "$updir"/*.txt "$RELEASE_UPDATE/" 2>/dev/null
            local ver; ver=$(cat "$updir/version2.txt" 2>/dev/null || echo '?')
            echo "         Version: $ver"
            echo "         Mirror : $RELEASE_UPDATE"
        fi
    fi

    local n; n=$(find -L "$RELEASE_UPDATE/zip" -name '*.zip' 2>/dev/null | wc -l)
    if [ $rc -ne 0 ]; then
        build_fail "Client_Update" "热更包生成失败"
        return 1
    fi
    build_success "$RELEASE_UPDATE" "$n" "$(_elapsed $t0)"
    return 0
}

#=============================================================================
#  Server —— 服务端
#=============================================================================

#-----------------------------------------------------------------------------
# Server Make [层名]
#   不带：全量编译（Core -> Data -> CombatEngine -> Business）
#   带：只编译指定层
#-----------------------------------------------------------------------------
DOC[Server_Make]="[编译服务] 编译指定服务 用法：Server Make <服务> [Business|CombatEngine|Core|Data] --产出到ebin/下，带服务名只编译指定，不带全量编译"

fun_Server_Make() {
    local layer="${1:-}"

    if [ -n "$layer" ]; then
        local ok=0 l
        for l in "${SERVER_LAYERS[@]}"; do
            [ "${l,,}" = "${layer,,}" ] && ok=1
        done
        [ $ok -eq 1 ] || { log_err "服务名只能是: ${SERVER_LAYERS[*]}"; return 1; }
        # 规范大小写
        for l in "${SERVER_LAYERS[@]}"; do
            [ "${l,,}" = "${layer,,}" ] && layer="$l"
        done
        _call "Server/$layer" Make
        return $?
    fi

    # 全量
    local t0; t0=$(date +%s)
    binary_printer() { :; }
    local l
    for l in "${SERVER_LAYERS[@]}"; do
        _call "Server/$l" Make || { log_err "$l 编译失败，中止"; return 1; }
    done

    local total=0 n
    for l in "${SERVER_LAYERS[@]}"; do
        n=$(find "$ROOT/Server/$l/ebin" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l)
        total=$((total + n))
    done
    build_success "$ROOT/Server" "$total" "$(_elapsed $t0)"
    return 0
}

#-----------------------------------------------------------------------------
# Server Clean [层名]
#-----------------------------------------------------------------------------
DOC[Server_Clean]="[清理产物] 清理指定服务产物 用法：Server Clean <服务> [Business|CombatEngine|Core|Data] --清理ebin/下所有产物 带服务名只清理指定，不带全量清理"

fun_Server_Clean() {
    local layer="${1:-}"
    local t0; t0=$(date +%s)
    build_begin "Server_Clean"

    if [ -n "$layer" ]; then
        local ok=0 l
        for l in "${SERVER_LAYERS[@]}"; do
            [ "${l,,}" = "${layer,,}" ] && { layer="$l"; ok=1; }
        done
        [ $ok -eq 1 ] || { log_err "服务名只能是: ${SERVER_LAYERS[*]}"; return 1; }
        build_item 0 "Clean" "Server/$layer/ebin"
        rm -f "$ROOT/Server/$layer/ebin"/*.beam 2>/dev/null
        rm -f "$ROOT/Server/$layer/.build_status" 2>/dev/null
        local n; n=$(find "$ROOT/Server/$layer/ebin" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l)
        build_success "$ROOT/Server/$layer/ebin" "$n" "$(_elapsed $t0)"
        return 0
    fi

    local l cnt=0
    for l in "${SERVER_LAYERS[@]}"; do
        build_item 0 "Clean" "Server/$l/ebin"
        cnt=$((cnt + $(find "$ROOT/Server/$l/ebin" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l)))
        rm -f "$ROOT/Server/$l/ebin"/*.beam 2>/dev/null
        rm -f "$ROOT/Server/$l/.build_status" 2>/dev/null
    done
    rm -f "$ROOT/Output/ebin"/*.beam 2>/dev/null
    build_success "$ROOT/Server" "0(清理 $cnt)" "$(_elapsed $t0)"
    return 0
}

#-----------------------------------------------------------------------------
# Server Pack <版本号> [all|server|web]
#   汇总四层 ebin 到 Release/Server/<VER>
#-----------------------------------------------------------------------------
DOC[Server_Pack]="[打包版本] 打包版本自动汇总[Business|CombatEngine|Core|Data]ebin下的产物到Release/Server 用法：Server Pack <版本号> [all|server|web]"

fun_Server_Pack() {
    local VER="$1"
    local PART="${2:-all}"
    if [ -z "$VER" ]; then
        log_err "用法: Server Pack <版本号> [all|server|web]"
        log_dim "例: Server Pack V20261126"
        return 1
    fi
    case "${PART,,}" in
        all|srv|server|web) ;;
        *) log_err "包含参数只能是 all / server / web"; return 1 ;;
    esac
    [ "${PART,,}" = "srv" ] && PART="server"

    local t0; t0=$(date +%s)
    build_begin "Server_Pack[$VER]"

    local base="$RELEASE_SERVER/$VER"
    local pub="$base/server"

    if [ "$PART" != "web" ]; then
        # 汇总四层
        mkdir -p "$ROOT/Output/ebin"
        rm -f "$ROOT/Output/ebin"/*.beam 2>/dev/null
        local l n sum=0
        for l in "${SERVER_LAYERS[@]}"; do
            n=$(find "$ROOT/Server/$l/ebin" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l)
            if [ "$n" -eq 0 ]; then
                build_fail "Server_Pack" "Server/$l 无产出，请先 Server Make"
                return 1
            fi
            cp -f "$ROOT/Server/$l/ebin"/*.beam "$ROOT/Output/ebin"/ 2>/dev/null
            cp -f "$ROOT/Server/$l/ebin"/*.app  "$ROOT/Output/ebin"/ 2>/dev/null
            sum=$((sum + n))
        done
        cp -f "$ROOT/Server/ebin_all"/*.app "$ROOT/Output/ebin"/ 2>/dev/null

        local beam; beam=$(find "$ROOT/Output/ebin" -maxdepth 1 -name '*.beam' 2>/dev/null | wc -l)
        if [ "$beam" -lt 100 ]; then
            build_fail "Server_Pack" "beam 数量异常($beam)，疑似编译不完整"
            return 1
        fi

        rm -rf "$base"
        mkdir -p "$pub/ebin"
        cp -f "$ROOT/Output/ebin"/*.beam "$pub/ebin"/
        cp -f "$ROOT/Server/ebin_all"/*.app "$pub/ebin"/ 2>/dev/null
        [ -d "$ROOT/Server/Tpl" ]         && cp -a "$ROOT/Server/Tpl"         "$pub/tpl"
        [ -d "$ROOT/Output/merge_tools" ] && cp -a "$ROOT/Output/merge_tools" "$pub/merge_tools"

        # 关键模块校验
        local m missing=0
        for m in main services mapping proto_lib combat; do
            [ -f "$pub/ebin/$m.beam" ] || { log_dim "  缺关键模块: $m"; missing=$((missing+1)); }
        done
        [ "$missing" -gt 0 ] && log_warn "共 $missing 个关键模块缺失"
        log_dim "  server/ebin: $(find "$pub/ebin" -maxdepth 1 -name '*.beam' | wc -l) beam"
    fi

    if [ "$PART" != "server" ]; then
        if [ -d "$ROOT/Web" ]; then
            mkdir -p "$base/web"
            rm -rf "$base/web"/* 2>/dev/null
            rsync -a \
                  --exclude '.git' --exclude '*.bak.*' --exclude '_backup_*' \
                  --exclude 'tpl_backup_*' --exclude '.build_status' \
                  --exclude 'dev.app/var' --exclude 'dev.app/workspace' \
                  --exclude '__pycache__' --exclude '*.pyc' \
                  "$ROOT/Web/" "$base/web/" 2>/dev/null \
              || cp -a "$ROOT/Web/." "$base/web/" 2>/dev/null
            mkdir -p "$base/web/dev.app/var/sess" 2>/dev/null
            log_dim "  web: $(find "$base/web" -type f | wc -l) 文件"
        else
            log_warn "找不到 Web 目录，跳过"
        fi
    fi

    local size; size=$(du -sh "$base" 2>/dev/null | cut -f1)
    echo "         Path  : $base"
    echo "         Mode  : $PART"
    echo "         Size  : $size"
    build_success "$base" "$(find "$base" -type f 2>/dev/null | wc -l)" "$(_elapsed $t0)"
    return 0
}

#=============================================================================
#  Gen —— 数据生成
#=============================================================================

#-----------------------------------------------------------------------------
# Gen Data [模块名]
#-----------------------------------------------------------------------------
DOC[Gen_Data]="[生成数据] 生成配置表，XML到erl/lua自动到data/src下 用法：Gen Data <模块名> 带模块名是单个生成，不带模块名为全量"

fun_Gen_Data() {
    local mod="${1:-}"
    local t0; t0=$(date +%s)

    if [ -z "$mod" ]; then
        build_begin "Gen_Data[all]"
        build_item 0 "Gen" "全部 XML → erl/lua"
        # 过滤子系统自带的 Scanning 行 + ANSI 颜色码，避免重复与脏输出
        _call "Gen/Data" Make 2>&1 \
            | grep --line-buffered -vE "Scanning dependencies|Linking target|Built target" \
            | sed -u -E 's/\x1b\[[0-9;]*m//g' \
            | while IFS= read -r l; do [ -n "$l" ] && printf '         %s\n' "$l"; done
        local rc=${PIPESTATUS[0]}
        local n; n=$(find "$ROOT/Server/Data/src" -name '*.erl' 2>/dev/null | wc -l)
        local nl; nl=$(find "$ROOT/Client/Android/src/config" -name '*.lua' 2>/dev/null | wc -l)
        log_dim "  erl: $n  lua: $nl"
        [ $rc -ne 0 ] && { build_fail "Gen_Data" "生成失败"; return 1; }
        build_success "$ROOT/Server/Data/src" "$n" "$(_elapsed $t0)"
        return 0
    fi

    build_begin "Gen_Data[$mod]"
    build_item 0 "Gen" "cfg/$mod"
    _call "Gen/Data" One "$mod" 2>&1 \
        | grep --line-buffered -vE "Scanning dependencies|Linking target|Built target" \
        | sed -u -E 's/\x1b\[[0-9;]*m//g' \
        | while IFS= read -r l; do [ -n "$l" ] && printf '         %s\n' "$l"; done
    local rc=${PIPESTATUS[0]}
    [ $rc -ne 0 ] && { build_fail "Gen_Data" "$mod 生成失败"; return 1; }
    # 单模块产出统计
    local cnt=0
    [ -f "$ROOT/Server/Data/src/$mod.erl" ] && cnt=$((cnt+1))
    [ -f "$ROOT/Client/Android/src/config/$mod.lua" ] && cnt=$((cnt+1))
    build_success "$ROOT/Server/Data/src" "$cnt" "$(_elapsed $t0)"
    return 0
}

#-----------------------------------------------------------------------------
# Gen Proto
#-----------------------------------------------------------------------------
DOC[Gen_Proto]="[生成协议] 生成协议"

fun_Gen_Proto() {
    local t0; t0=$(date +%s)
    build_begin "Gen_Proto"
    build_item 0 "Proto" "cfg/*.cfg → erl/lua"
    _call "Gen/Proto" Make 2>&1 \
        | grep --line-buffered -vE "Scanning dependencies|Linking target|Built target" \
        | sed -u -E 's/\x1b\[[0-9;]*m//g' \
        | while IFS= read -r l; do [ -n "$l" ] && printf '         %s\n' "$l"; done
    local rc=${PIPESTATUS[0]}
    [ $rc -ne 0 ] && { build_fail "Gen_Proto" "协议生成失败"; return 1; }
    # 产物：服务端 Server/Business/src/proto/*.erl + 客户端 proto_mate.lua
    local outdir="$ROOT/Server/Business/src/proto"
    [ -d "$outdir" ] || outdir="$ROOT/Server"
    local n; n=$(find "$outdir" -name '*.erl' 2>/dev/null | wc -l)
    build_success "$outdir" "$n" "$(_elapsed $t0)"
    return 0
}

#-----------------------------------------------------------------------------
# Gen Clean [Data|Proto]
#-----------------------------------------------------------------------------
DOC[Gen_Clean]="[清理数据] 清理生成产物 用法：Gen Clean <目标> [Data|Proto]"

fun_Gen_Clean() {
    local target="${1:-}"
    local t0; t0=$(date +%s)
    build_begin "Gen_Clean"

    if [ -z "$target" ]; then
        build_item 0 "Clean" "Gen/Data + Gen/Proto"
        _call "Gen/Data" Clean >/dev/null 2>&1
        _call "Gen/Proto" Clean >/dev/null 2>&1
        build_success "$ROOT/Gen" 0 "$(_elapsed $t0)"
        return 0
    fi

    case "${target,,}" in
        data)  _call "Gen/Data" Clean  >/dev/null 2>&1 ;;
        proto) _call "Gen/Proto" Clean >/dev/null 2>&1 ;;
        *) log_err "目标只能是 Data / Proto"; return 1 ;;
    esac
    build_item 0 "Clean" "Gen/$target"
    build_success "$ROOT/Gen" 0 "$(_elapsed $t0)"
    return 0
}

#=============================================================================
#  Host —— 主机管理
#=============================================================================

#-----------------------------------------------------------------------------
# Host SSH <IP> <端口> <账号> <密码>
#-----------------------------------------------------------------------------
DOC[Host_SSH]="[生成SSH配置] 生成配置包含机器的IP，端口，账号，密码 用法：Host SSH <IP> <端口> <账号> <密码> --产出/opt/sszg_srv/Tools/SSH下"

fun_Host_SSH() {
    local ip="$1" port="${2:-22}" user="${3:-root}" pass="$4"
    if [ -z "$ip" ] || [ -z "$pass" ]; then
        log_err "用法: Host SSH <IP> <端口> <账号> <密码>"
        log_dim "例: Host SSH 172.24.201.87 22 root 123456"
        return 1
    fi
    mkdir -p "$SSH_STORE"; chmod 700 "$SSH_STORE"

    local name="${ip//./_}"
    ssh_conf_write "$name" "$ip" "$port" "$user" "$pass"
    log_ok "已生成: $SSH_STORE/$name.conf"

    # 连通性测试
    local hostname
    hostname=$(ssh_exec "$ip" "$port" "$user" "$pass" "hostname" 2>/dev/null)
    if [ -n "$hostname" ]; then
        log_dim "  连通测试: OK ($hostname)"
    else
        log_warn "  连通测试失败（凭据已保存，可稍后重试）"
    fi
    return 0
}

#-----------------------------------------------------------------------------
# Host Scan [IP]
#   扫描目标机的版本/节点，与本机对比，生成更新数据
#-----------------------------------------------------------------------------
DOC[Host_Scan]="[扫描] 扫描目标机器上的版本/节点 用法：Host Scan <IP> --带IP指定，不带遍历Tools/SSH"

fun_Host_Scan() {
    local only_ip="${1:-}"
    local t0; t0=$(date +%s)
    build_begin "Host_Scan"

    # 本机基准
    local local_code="" local_assets=""
    local latest_srv
    latest_srv=$(ls -1dt "$RELEASE_SERVER"/V* 2>/dev/null | head -1)
    [ -n "$latest_srv" ] && local_code=$(basename "$latest_srv")
    local_assets=$(cat "$ROOT/Web/update/update_android_demo/version2.txt" 2>/dev/null || echo 0)
    log_dim "  本机 code=$( [ -n "$local_code" ] && echo "$local_code" || echo '无' )"
    log_dim "  本机 assets=$local_assets"

    mkdir -p "$SSH_STORE"
    : > "$SCAN_DATA.new"

    local f name ip port user pass
    local n_scan=0 n_need=0
    for f in "$SSH_STORE"/*.conf; do
        [ -f "$f" ] || continue
        name=$(basename "$f" .conf)
        ssh_conf_load "$name" || continue
        [ -n "$only_ip" ] && [ "$SSH_IP" != "$only_ip" ] && continue

        ip="$SSH_IP"; port="$SSH_PORT"; user="$SSH_USER"; pass="$SSH_PASS"
        n_scan=$((n_scan + 1))
        build_item $(( n_scan * 10 > 99 ? 99 : n_scan * 10 )) "Scan" "$name ($ip)"

        # 远程探测：最新版本目录 + 热更版本
        local r_code r_assets
        r_code=$(ssh_exec "$ip" "$port" "$user" "$pass" \
            "ls -1dt /opt/sszg_srv/Release/Server/V* 2>/dev/null | head -1 | xargs -r basename" 2>/dev/null)
        r_assets=$(ssh_exec "$ip" "$port" "$user" "$pass" \
            "cat /opt/sszg_srv/Web/update/update_android_demo/version2.txt 2>/dev/null" 2>/dev/null)

        [ -z "$r_code" ] && r_code="无"
        [ -z "$r_assets" ] && r_assets="0"

        # 判定
        local need=0
        if [ "$r_code" != "$local_code" ] && [ -n "$local_code" ]; then need=1; fi
        if [ "$r_assets" != "$local_assets" ]; then need=1; fi

        if [ $need -eq 1 ]; then
            n_need=$((n_need + 1))
            printf '%s|%s|%s|%s|%s|%s|%s|%s\n' \
                "$name" "$ip" "$port" "$user" "$pass" "$r_code" "$r_assets" "need" >> "$SCAN_DATA.new"
            log_dim "    需更新: code $r_code -> $local_code, assets $r_assets -> $local_assets"
        else
            printf '%s|%s|%s|%s|%s|%s|%s|%s\n' \
                "$name" "$ip" "$port" "$user" "$pass" "$r_code" "$r_assets" "ok" >> "$SCAN_DATA.new"
            log_dim "    一致，忽略"
        fi
    done

    mv -f "$SCAN_DATA.new" "$SCAN_DATA" 2>/dev/null

    echo "         扫描 $n_scan 台，需更新 $n_need 台"
    build_success "$SSH_STORE" "$n_need" "$(_elapsed $t0)"
    echo "         更新数据: $SCAN_DATA"
    return 0
}

#-----------------------------------------------------------------------------
# Host Check —— 列出需要更新的机器
#-----------------------------------------------------------------------------
DOC[Host_Check]="[检查更新] 列出需要更新的机器列表"

fun_Host_Check() {
    if [ ! -f "$SCAN_DATA" ]; then
        log_warn "无扫描数据，请先执行: ./dev.sh Host Scan"
        return 1
    fi
    echo
    printf '%s\n' "════════════════════════════════════════════════════════════"
    printf '  %-22s %-18s %-14s %-16s %s\n' "主机" "IP" "当前code" "当前assets" "状态"
    printf '%s\n' "════════════════════════════════════════════════════════════"
    local name ip port user pass code assets st cnt=0
    while IFS='|' read -r name ip port user pass code assets st; do
        [ -z "$name" ] && continue
        local tag=""
        if [ "$st" = "need" ]; then
            tag="${C_WARN}需更新${C_RST}"; cnt=$((cnt + 1))
        else
            tag="${C_DIM}已一致${C_RST}"
        fi
        printf '  %-22s %-18s %-14s %-16s %s\n' "$name" "$ip" "$code" "$assets" "$tag"
    done < "$SCAN_DATA"
    printf '%s\n' "════════════════════════════════════════════════════════════"
    echo "  共 $cnt 台需更新"
    echo
    return 0
}

#-----------------------------------------------------------------------------
# Host Run —— 执行更新
#-----------------------------------------------------------------------------
DOC[Host_Run]="[执行更新] 根据Scan生成的Update数据进行更新 --自动上传版本包并配置更新与热更"

fun_Host_Run() {
    if [ ! -f "$SCAN_DATA" ]; then
        log_warn "无扫描数据，请先执行: ./dev.sh Host Scan"
        return 1
    fi

    local t0; t0=$(date +%s)
    build_begin "Host_Run"

    local latest_srv; latest_srv=$(ls -1dt "$RELEASE_SERVER"/V* 2>/dev/null | head -1)
    if [ -z "$latest_srv" ]; then
        build_fail "Host_Run" "本机无服务端版本包，请先 Server Pack"
        return 1
    fi
    local srv_ver; srv_ver=$(basename "$latest_srv")
    local updir="$ROOT/Web/update/update_android_demo"
    local assets_ver; assets_ver=$(cat "$updir/version2.txt" 2>/dev/null || echo 0)

    local name ip port user pass code assets st
    local n_ok=0 n_fail=0 n_skip=0
    while IFS='|' read -r name ip port user pass code assets st; do
        [ -z "$name" ] && continue
        if [ "$st" != "need" ]; then
            n_skip=$((n_skip + 1)); continue
        fi
        build_item 10 "Update" "$name ($ip) -> $srv_ver / assets$assets_ver"

        # 1) 上传服务端版本包
        ssh_exec "$ip" "$port" "$user" "$pass" "mkdir -p /opt/sszg_srv/Release/Server" >/dev/null 2>&1
        if ssh_push "$ip" "$port" "$user" "$pass" "$latest_srv" "/opt/sszg_srv/Release/Server/" >/dev/null 2>&1; then
            log_dim "    服务端版本包已上传: $srv_ver"
        else
            log_warn "    服务端版本包上传失败"
            n_fail=$((n_fail + 1)); continue
        fi

        # 2) 上传热更包（zip + inc_ver + 版本文件）
        ssh_exec "$ip" "$port" "$user" "$pass" \
            "mkdir -p /opt/sszg_srv/Web/update/update_android_demo/{zip,inc_ver}" >/dev/null 2>&1
        local ok=1
        [ -d "$updir/zip" ] && ssh_push "$ip" "$port" "$user" "$pass" \
            "$updir/zip/." "/opt/sszg_srv/Web/update/update_android_demo/zip/" >/dev/null 2>&1 || ok=0
        [ -d "$updir/inc_ver" ] && ssh_push "$ip" "$port" "$user" "$pass" \
            "$updir/inc_ver/." "/opt/sszg_srv/Web/update/update_android_demo/inc_ver/" >/dev/null 2>&1 || ok=0
        for vf in version2.txt min_version2.txt; do
            [ -f "$updir/$vf" ] && ssh_push "$ip" "$port" "$user" "$pass" \
                "$updir/$vf" "/opt/sszg_srv/Web/update/update_android_demo/$vf" >/dev/null 2>&1
        done
        ssh_push "$ip" "$port" "$user" "$pass" \
            "$ROOT/Web/update/config/url_config_demo.lua" \
            "/opt/sszg_srv/Web/update/config/url_config_demo.lua" >/dev/null 2>&1

        if [ $ok -eq 1 ]; then
            log_dim "    热更包已同步: assets$assets_ver"
            # 3) 目标机上行标记
            ssh_exec "$ip" "$port" "$user" "$pass" \
                "sed -i 's/|need\$/|ok/' /opt/sszg_srv/Tools/SSH/.scan_result 2>/dev/null; true" >/dev/null 2>&1
            n_ok=$((n_ok + 1))
        else
            log_warn "    热更包同步失败"
            n_fail=$((n_fail + 1))
        fi
    done < "$SCAN_DATA"

    echo "         成功 $n_ok 台 / 失败 $n_fail 台 / 跳过 $n_skip 台"
    if [ $n_fail -gt 0 ]; then
        build_fail "Host_Run" "$n_fail 台更新失败"
        return 1
    fi
    build_success "/opt/sszg_srv (远程)" "$n_ok" "$(_elapsed $t0)"
    return 0
}

#=============================================================================
# 入口
#=============================================================================
if [ $# -eq 0 ]; then
    fun_help
    exit 0
fi

dispatch "$@"
