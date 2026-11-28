#!/bin/bash
#=============================================================================
# Client_Android/Dev.sh —— SSZG 客户端【Android 出包】
#
#   渠道：dev（包名 com.shiyue.game.dev，应用名 神明之光）
#
#   两种模式：
#     Client_Make    发布包（关 GM/调试/FPS/print）
#     Client_Debug   调试包（开 GM/调试/FPS/print）
#
#   工具链（Debian 13 / 现代管线，2026-11 全面对齐）：
#     JDK 21 + SDK 36 (android-36) + build-tools 35.0.0 + NDK r27c
#     打包：aapt2 + javac + d8 + zipalign -P 16 + apksigner（无 ant/gradle）
#     ABI  ：arm64-v8a + armeabi-v7a（Android 10+ 强制 64 位）
#     兼容  ：Android 5.0 (API 21) ~ Android 16
#
#   ★ arm64 适配记录（详见 analysis/10-APK闪退排查与修复实录.md）：
#     - Application.mk: gnustl→c++_static, -fexceptions, 16KB page 对齐
#     - libevent: 从随包源码重建 arm64（epoll.c 缺失→回落 poll）
#     - curl: 指向 cocos2d-x 自带 arm64 预编译库
#     - Bugly/讯飞语音: 无 arm64 库，用 stubs_android.cpp 替代
#     - CCLuaEngine.cpp: #pragma comment(lib) 加 _MSC_VER 保护
#     - lmathlib 大数区间: config.lua 里 math.random shim（Lua 5.1 vs LuaJIT 差异）
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly CLI_TOOLS="$DIR/Tools"
readonly CLI_SRC="$DIR/src"
readonly CLI_RES="$DIR/res"
readonly CLI_CORE="$DIR/core"
readonly CLI_PACKED="$DIR/packed"
readonly CLI_EBIN="$DIR/ebin"
readonly CLI_PROJ="$CLI_CORE/frameworks/runtime-src/proj.android"
readonly CLI_CFG="$CLI_SRC/config.lua"
readonly CLI_KEYSTORE="$CLI_CORE/game.keystore"
readonly CLI_KEY_PASS="game20161222"
readonly CLI_KEY_ALIAS="game"

#-----------------------------------------------------------------------------
# 工具链路径（Debian 13 实装版本）
#-----------------------------------------------------------------------------
cli_java_home()    { cfg_get JAVA_HOME    2>/dev/null || echo "/usr/lib/jvm/java-21-openjdk-amd64"; }
cli_android_home() { cfg_get ANDROID_HOME 2>/dev/null || echo "/opt/android"; }
cli_ndk_root()     { cfg_get NDK_ROOT     2>/dev/null || echo "/opt/android/ndk/27.2.12479018"; }
cli_build_tools()  { cfg_get BUILD_TOOLS  2>/dev/null || echo "35.0.0"; }
cli_platform()     { cfg_get PLATFORM_API 2>/dev/null || echo "36"; }
cli_min_sdk()      { cfg_get MIN_SDK      2>/dev/null || echo "21"; }
cli_target_sdk()   { cfg_get TARGET_SDK   2>/dev/null || echo "34"; }
cli_build_jobs()   { cfg_get CLI_BUILD_JOBS 2>/dev/null || echo "8"; }

# 构建工作目录（磁盘上，/tmp 是 tmpfs 会爆）
cli_build_dir()    { cfg_get CLI_BUILD_DIR 2>/dev/null || echo "/data/apkbuild"; }

cli_env() {
    export JAVA_HOME="$(cli_java_home)"
    export ANDROID_HOME="$(cli_android_home)"
    export ANDROID_SDK_ROOT="$ANDROID_HOME"
    export ANDROID_NDK_HOME="$(cli_ndk_root)"
    export NDK_ROOT="$ANDROID_NDK_HOME"
    export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$PATH"
}

cli_bt()            { echo "$(cli_android_home)/build-tools/$(cli_build_tools)"; }
cli_platform_jar()  { echo "$(cli_android_home)/platforms/android-$(cli_platform)/android.jar"; }

cli_ndk_module_path() {
    echo "$CLI_CORE/frameworks/cocos2d-x:$CLI_CORE/frameworks/cocos2d-x/cocos:$CLI_CORE/frameworks/cocos2d-x/external:$CLI_CORE/frameworks/cocos2d-x/cocos/scripting:$CLI_CORE/frameworks"
}

#-----------------------------------------------------------------------------
DOC[Client_Android_Make]="[客户端] 打【发布包】（关GM/调试/FPS/print）"
DOC[Client_Android_Debug]="[客户端] 打【调试包】（开GM/调试/FPS/print）"
DOC[Client_Android_Clean]="[客户端] 清理客户端编译产物"
DOC[Client_Android_Status]="[客户端] 查看客户端状态"
DOC[Client_Android_Encrypt]="[客户端] 仅加密 lua 源码"
DOC[Client_Android_ResList]="[客户端] 仅生成资源清单"
DOC[Client_Android_Pack]="[客户端] 仅打APK（跳过加密/原生，用当前config）"
DOC[Client_Android_Native]="[客户端] 仅编译原生库 (ndk-build, arm64+v7a)"
DOC[Client_Android_Verify]="[客户端] 验证 APK 合法性"
DOC[Client_Android_Update]="[客户端] 生成热更包 (diff→zip/inc_ver/url_config) [平台 目标，默认 android demo]"
DOC[Client_Android_All]="[客户端] APK + 热更包（一条命令）"

#-----------------------------------------------------------------------------
_count_apk()  { find "$CLI_EBIN" -maxdepth 1 -name '*.apk' 2>/dev/null | wc -l; }
_count_lua()  { find "$CLI_SRC" -name '*.lua' 2>/dev/null | wc -l; }
_count_luac() { find "$CLI_PACKED/src" -name '*.luac' 2>/dev/null | wc -l; }

#-----------------------------------------------------------------------------
# 工具链检查
#-----------------------------------------------------------------------------
cli_check_toolchain() {
    cli_env
    local bad=0
    _chk() {
        local name="$1" cmd="$2"
        if eval "$cmd" >/dev/null 2>&1; then
            printf '    %-14s OK\n' "$name"
        else
            printf '    %-14s MISSING\n' "$name"
            bad=$((bad + 1))
        fi
    }
    echo "  工具链:"
    _chk "java"       "command -v java"
    _chk "javac"      "command -v javac"
    _chk "python3"    "command -v python3"
    _chk "aapt2"      "[ -x \"$(cli_bt)/aapt2\" ]"
    _chk "d8"         "[ -x \"$(cli_bt)/d8\" ]"
    _chk "zipalign"   "[ -x \"$(cli_bt)/zipalign\" ]"
    _chk "apksigner"  "[ -x \"$(cli_bt)/apksigner\" ]"
    _chk "ndk-build"  "[ -x \"$NDK_ROOT/ndk-build\" ]"
    _chk "platform"   "[ -f \"$(cli_platform_jar)\" ]"
    echo "  工程:"
    [ -d "$CLI_PROJ" ] && echo "    proj.android   OK" || { echo "    proj.android   MISSING"; bad=$((bad + 1)); }
    [ -d "$CLI_CORE/frameworks/cocos2d-x" ] && echo "    cocos2d-x      OK" || { echo "    cocos2d-x      MISSING"; bad=$((bad + 1)); }
    [ -f "$CLI_KEYSTORE" ] && echo "    game.keystore  OK" || { echo "    game.keystore  MISSING"; bad=$((bad + 1)); }
    return $bad
}

#-----------------------------------------------------------------------------
# 模式切换（发布/调试开关）— apply_mode.sh 已迁移 python3
#-----------------------------------------------------------------------------
cli_apply_mode() {
    local mode="$1"
    local script="$CLI_TOOLS/apply_mode.sh"
    if [ ! -x "$script" ]; then
        log_err "缺少模式切换脚本: $script"
        return 1
    fi
    log_info "Client_Android | 应用配置: $mode"
    bash "$script" "$mode" "$CLI_CFG" 2>&1 | sed 's/^/  /'
    return 0
}

#-----------------------------------------------------------------------------
# lua 源码 XXTEA 加密
#-----------------------------------------------------------------------------
cli_do_encrypt() {
    log_info "Client_Android | 加密 lua 源码"
    local tool="$ROOT/Tools/xxtea_pack.py"
    [ -f "$tool" ] || { log_err "缺少加密工具: $tool"; return 1; }

    local n_src; n_src=$(_count_lua)
    log_info "  源文件 $n_src 个 .lua"

    # 增量同步：只加密新增/修改的 lua，其余复用 packed 产物（用户指定的分工）
    mkdir -p "$CLI_PACKED/src"
    ( cd "$ROOT/Tools" && python3 xxtea_pack.py sync \
        "$CLI_SRC" "$CLI_PACKED/src" --keep=main.lua,config.lua ) 2>&1 | tail -2

    # 只复制【无 .lua 源码】的 .luac（纯预编译文件）。
    # 有 .lua 的必须以 .lua 加密结果为准，否则旧 .luac 会覆盖刚生成的产物。
    find "$CLI_SRC" -name '*.luac' 2>/dev/null | while IFS= read -r f; do
        rel="${f#$CLI_SRC/}"
        if [ -f "$CLI_SRC/${rel%.luac}.lua" ]; then
            continue
        fi
        mkdir -p "$CLI_PACKED/src/$(dirname "$rel")"
        cp -f "$f" "$CLI_PACKED/src/$rel"
    done
    find "$CLI_SRC" -type f ! -name '*.lua' ! -name '*.luac' 2>/dev/null | while IFS= read -r f; do
        rel="${f#$CLI_SRC/}"
        mkdir -p "$CLI_PACKED/src/$(dirname "$rel")"
        cp -f "$f" "$CLI_PACKED/src/$rel"
    done

    log_ok "Client_Android | 加密完成: $(_count_luac) 个 luac"
    return 0
}

#-----------------------------------------------------------------------------
# 图片资源 XXTEA 加密
#-----------------------------------------------------------------------------
cli_do_encrypt_res() {
    log_info "Client_Android | 加密图片资源（png/jpg）"
    local tool="$ROOT/Tools/xxtea_pack.py"
    [ -f "$tool" ] || { log_err "缺少加密工具"; return 1; }

    local n_png n_jpg
    n_png=$(find "$CLI_RES" -name '*.png' 2>/dev/null | wc -l)
    n_jpg=$(find "$CLI_RES" -name '*.jpg' 2>/dev/null | wc -l)
    log_info "  png=$n_png  jpg=$n_jpg"

    # 增量同步：只加密新增/修改的图片，其余复用 packed 产物
    mkdir -p "$CLI_PACKED/res"
    ( cd "$ROOT/Tools" && python3 xxtea_pack.py sync \
        "$CLI_RES" "$CLI_PACKED/res" --ext=png,jpg ) 2>&1 | tail -2

    ( cd "$CLI_RES" && find . -type f ! -name '*.png' ! -name '*.jpg' -print0 2>/dev/null \
        | while IFS= read -r -d '' f; do
            mkdir -p "$CLI_PACKED/res/$(dirname "$f")"
            cp -f "$f" "$CLI_PACKED/res/$f"
          done )

    local n_enc n_total
    n_enc=$(find "$CLI_PACKED/res" \( -name '*.png' -o -name '*.jpg' \) 2>/dev/null | wc -l)
    n_total=$(find "$CLI_PACKED/res" -type f 2>/dev/null | wc -l)
    log_ok "Client_Android | 图片加密完成: $n_enc 个 / 共 $n_total"
    return 0
}

#-----------------------------------------------------------------------------
# 资源清单（边玩边下用）
#-----------------------------------------------------------------------------
cli_do_reslist() {
    log_info "Client_Android | 生成资源清单（覆盖写入，成本低）"
    local assets="$CLI_PROJ/assets"
    [ -d "$assets" ] || { log_err "assets 不存在，请先同步"; return 1; }

    local out="$assets/src/all_res_file.luac"
    {
        echo "return {"
        ( cd "$assets" && find src -type f | sort | sed "s|^|'|;s|$|',|" )
        ( cd "$assets" && find res -type f | sort | sed "s|^|'|;s|$|',|" )
        echo "}"
    } > "$out"

    local n; n=$(grep -c "^'" "$out" 2>/dev/null)
    cp -f "$out" "$CLI_PACKED/src/all_res_file.luac" 2>/dev/null
    cp -f "$out" "$CLI_SRC/all_res_file.luac" 2>/dev/null
    log_ok "Client_Android | 资源清单 $n 条目"
    return 0
}

#-----------------------------------------------------------------------------
# 同步 packed → proj.android/assets
#-----------------------------------------------------------------------------
cli_do_sync_assets() {
    log_info "Client_Android | 同步资源到 proj.android/assets"
    mkdir -p "$CLI_PROJ/assets"

    # 增量同步：rsync 只复制变化的产物到 assets（不 rm 全量重建）
    if [ -d "$CLI_PACKED/src" ]; then
        rsync -a --delete "$CLI_PACKED/src/" "$CLI_PROJ/assets/src/"
        log_info "  src <- packed ($(find "$CLI_PROJ/assets/src" -name '*.luac' | wc -l) luac)"
    fi

    if [ -d "$CLI_PACKED/res" ]; then
        rsync -a --delete "$CLI_PACKED/res/" "$CLI_PROJ/assets/res/"
        log_info "  res <- packed（图片加密版）"
    fi
    log_info "  res 文件数: $(find "$CLI_PROJ/assets/res" -type f | wc -l)"

    [ -f "$DIR/config.json" ] && cp -f "$DIR/config.json" "$CLI_PROJ/assets/"
    return 0
}

#-----------------------------------------------------------------------------
# 原生库编译（NDK r27, arm64-v8a + armeabi-v7a, 16KB page 对齐）
#-----------------------------------------------------------------------------
cli_do_native() {
    local mode="${1:-release}"
    log_info "Client_Android | 编译原生库 (NDK r27c, arm64-v8a+armeabi-v7a, $mode)"
    cli_env
    export NDK_MODULE_PATH="$(cli_ndk_module_path)"

    local ndk_debug=0
    [ "$mode" = "debug" ] && ndk_debug=1
    local jobs; jobs=$(cli_build_jobs)

    ( cd "$CLI_PROJ" && "$NDK_ROOT/ndk-build" \
        NDK_PROJECT_PATH=. APP_BUILD_SCRIPT=./jni/Android.mk \
        NDK_APPLICATION_MK=./jni/Application.mk \
        NDK_DEBUG=$ndk_debug -j"$jobs" ) 2>&1 | tail -6

    local ok=0 abi
    for abi in arm64-v8a armeabi-v7a; do
        if [ -f "$CLI_PROJ/libs/$abi/libcocos2dlua.so" ]; then
            log_ok "  $abi: $(du -h "$CLI_PROJ/libs/$abi/libcocos2dlua.so" | cut -f1)"
            ok=$((ok + 1))
        fi
    done
    if [ "$ok" -lt 2 ]; then
        log_err "Client_Android | 原生库编译失败（$ok/2 ABI）"
        return 1
    fi
    return 0
}

#-----------------------------------------------------------------------------
# APK 组装（aapt2 + javac + d8 + zipalign -P 16 + apksigner）
#   $1 = ndktype(release|debug)  $2 = 包名后缀(publish|debug)
#
#   ★ 签名统一用 game.keystore（同官方），publish/debug 可互相覆盖安装。
#   ★ assets 用 zip -0 存储：mp4 必须可 openFd（开屏视频），否则卡进度条。
#-----------------------------------------------------------------------------
cli_do_apk() {
    local ndktype="${1:-release}"
    local label="${2:-publish}"

    log_info "Client_Android | 组装 APK (aapt2 管线 / $label)"
    cli_env

    local SDK="$(cli_android_home)"
    local BT="$(cli_bt)"
    local PLATFORM_JAR="$(cli_platform_jar)"
    local HTTP_LEGACY="$SDK/platforms/android-$(cli_platform)/optional/org.apache.http.legacy.jar"
    local OUT="$(cli_build_dir)"
    local F="$CLI_CORE/frameworks"
    local proj="$CLI_PROJ"

    rm -rf "$OUT" && mkdir -p "$OUT"/{res,gen,classes,dex,apk,staging}

    # ---- 1. 资源 ----
    log_info "  [1/6] aapt2 compile/link"
    "$BT/aapt2" compile --dir "$proj/res" -o "$OUT/res.zip" || return 1
    "$BT/aapt2" link \
        -o "$OUT/apk/base.apk" \
        -I "$PLATFORM_JAR" \
        --manifest "$proj/AndroidManifest.xml" \
        --java "$OUT/gen" \
        --min-sdk-version "$(cli_min_sdk)" \
        --target-sdk-version "$(cli_target_sdk)" \
        --version-code 1 \
        --version-name 1.0 \
        -0 mp4 -0 ogg -0 wav -0 fmod -0 so -0 luac -0 png -0 jpg -0 pvr -0 ccz \
        "$OUT/res.zip" || return 1

    # ---- 2. Java 源码收集 ----
    log_info "  [2/6] 收集 java 源码"
    local SRC_LIST="$OUT/srcs.txt"
    : > "$SRC_LIST"
    find "$F/cocos2d-x/cocos/platform/android/java/src"    -name '*.java' >> "$SRC_LIST"
    find "$F/game_core/platform/android/java/src"          -name '*.java' >> "$SRC_LIST"
    find "$proj/src"                                       -name '*.java' >> "$SRC_LIST"
    find "$OUT/gen"                                        -name '*.java' >> "$SRC_LIST"
    log_info "      $(wc -l < "$SRC_LIST") java 文件"

    # 编译期 classpath（含 http legacy）
    local CP="$HTTP_LEGACY"
    for j in \
        "$F/game_core/platform/android/java/libs/android-support-v4.jar" \
        "$F/game_core/platform/android/java/libs/commons-httpclient-3.1.jar" \
        "$F/game_core/platform/android/java/libs/javabase64-1.3.1.jar" \
        "$F/cocos2d-x/cocos/platform/android/java/libs/android-async-http-1.4.8.jar" \
        "$F/cocos2d-x/cocos/platform/android/java/libs/com.android.vending.expansion.zipfile.jar" ; do
        [ -f "$j" ] && CP="$CP:$j"
    done

    # 需要打进 dex 的第三方 jar（不是仅 classpath！）
    local DEPS_JARS="$F/cocos2d-x/cocos/platform/android/java/libs/com.android.vending.expansion.zipfile.jar"
    DEPS_JARS="$DEPS_JARS $F/cocos2d-x/cocos/platform/android/java/libs/android-async-http-1.4.8.jar"
    DEPS_JARS="$DEPS_JARS $F/game_core/platform/android/java/libs/android-support-v4.jar"
    DEPS_JARS="$DEPS_JARS $F/game_core/platform/android/java/libs/commons-httpclient-3.1.jar"
    DEPS_JARS="$DEPS_JARS $F/game_core/platform/android/java/libs/javabase64-1.3.1.jar"

    # ---- 3. javac ----
    log_info "  [3/6] javac"
    javac -source 8 -target 8 \
          -bootclasspath "$PLATFORM_JAR" \
          -classpath "$CP" \
          -encoding UTF-8 -nowarn \
          -d "$OUT/classes" \
          @"$SRC_LIST" 2>&1 | grep -vE "^Note:|警告|warning" | head -20 || true
    local nclass; nclass=$(find "$OUT/classes" -name '*.class' 2>/dev/null | wc -l)
    log_info "      $nclass classes"
    [ "$nclass" -eq 0 ] && { log_err "javac 无输出"; return 1; }

    # ---- 4. d8 ----
    log_info "  [4/6] d8"
    find "$OUT/classes" -name '*.class' > "$OUT/classes.txt"
    "$BT/d8" --release --min-api "$(cli_min_sdk)" \
        --lib "$PLATFORM_JAR" \
        --output "$OUT/dex" \
        $(cat "$OUT/classes.txt" | tr '\n' ' ') $DEPS_JARS 2>&1 | tail -3
    [ -f "$OUT/dex/classes.dex" ] || { log_err "d8 失败"; return 1; }
    log_info "      $(du -h "$OUT/dex/classes.dex" | cut -f1) dex"

    # ---- 5. 组装 ----
    log_info "  [5/6] 组装 (dex + lib + assets)"
    cp "$OUT/apk/base.apk" "$OUT/apk/unsigned.apk"
    ( cd "$OUT/dex" && zip -q -j "$OUT/apk/unsigned.apk" classes*.dex )

    for abi in arm64-v8a armeabi-v7a; do
        if [ -d "$proj/libs/$abi" ] && [ -n "$(ls -A "$proj/libs/$abi" 2>/dev/null)" ]; then
            mkdir -p "$OUT/staging/lib/$abi"
            cp -f "$proj/libs/$abi"/*.so "$OUT/staging/lib/$abi/"
            log_info "      lib/$abi: $(ls "$proj/libs/$abi"/*.so | wc -l) so"
        fi
    done

    if [ -d "$proj/assets" ]; then
        mkdir -p "$OUT/staging/assets"
        cp -a "$proj/assets/." "$OUT/staging/assets/"
        log_info "      assets: $(find "$OUT/staging/assets" -type f | wc -l) files"
    fi

    # zip -0: assets 存储（mp4 可 openFd / 图片已是加密态无需再压）
    ( cd "$OUT/staging" && zip -q -r -0 "$OUT/apk/unsigned.apk" . )

    # ---- 6. 对齐 + 签名 ----
    log_info "  [6/6] zipalign -P 16 + apksigner"
    "$BT/zipalign" -f -P 16 4 "$OUT/apk/unsigned.apk" "$OUT/apk/aligned.apk" || return 1
    "$BT/apksigner" sign \
        --ks "$CLI_KEYSTORE" \
        --ks-pass "pass:$CLI_KEY_PASS" \
        --key-pass "pass:$CLI_KEY_PASS" \
        --ks-key-alias "$CLI_KEY_ALIAS" \
        --v1-signing-enabled true --v2-signing-enabled true \
        --min-sdk-version "$(cli_min_sdk)" \
        --out "$OUT/apk/sszg_dev_${label}.apk" \
        "$OUT/apk/aligned.apk" || return 1

    mkdir -p "$CLI_EBIN"
    cp -f "$OUT/apk/sszg_dev_${label}.apk" "$CLI_EBIN/sszg_${label}.apk"

    local sz; sz=$(du -h "$CLI_EBIN/sszg_${label}.apk" | cut -f1)
    build_finish "Client_Android" ok "打包 sszg_${label}.apk ($sz)" "0" "$CLI_EBIN"
    return 0
}

#-----------------------------------------------------------------------------
# 完整出包内部函数
#   $1 = publish|debug
#-----------------------------------------------------------------------------
cli_full_build() {
    local label="$1"          # publish | debug
    local buildtype="release"
    [ "$label" = "debug" ] && buildtype="debug"

    log_info "══════ Client_Android 出包 [$label] ══════"
    local t0; t0=$(date +%s)

    hr
    local bad=0
    cli_check_toolchain || bad=$?
    if [ "$bad" -gt 0 ]; then
        log_err "工具链不完整（缺 $bad 项），终止"
        return 1
    fi

    hr
    cli_apply_mode "$label" || return 1
    hr
    cli_do_encrypt          || return 1
    hr
    cli_do_encrypt_res      || return 1
    hr
    cli_do_sync_assets      || return 1
    hr
    cli_do_reslist          || return 1
    hr
    cli_do_native "$buildtype" || return 1
    hr
    cli_do_apk "$buildtype" "$label" || return 1

    local t1; t1=$(date +%s)
    printf 'Client_Android: %s (%ss)\n' "$label" "$((t1 - t0))" > "$DIR/.build_status"

    hr
    log_ok "══════ Client_Android 出包完成 [$label] 用时 $((t1 - t0))s ══════"
    fun_Client_Android_Status
    return 0
}

#-----------------------------------------------------------------------------
# 命令入口
#-----------------------------------------------------------------------------
fun_Client_Android_Make() {
    # 支持: Make [Publish|Debug]
    # 原实现写死 "publish"，导致 `Client Make Debug` 出出来的仍是发布包，
    # 且 cli_full_build 内的产物校验按 debug 找 sszg_debug.apk 会报 FAIL。
    local type="${1:-publish}"
    case "${type,,}" in
        publish) cli_full_build "publish" ;;
        debug)   cli_full_build "debug"   ;;
        *)
            log_err "类型只能是 Publish / Debug"
            return 1
            ;;
    esac
}

fun_Client_Android_Debug() {
    cli_full_build "debug"
}

fun_Client_Android_Pack() {
    local label="${1:-publish}"
    local buildtype="release"
    [ "$label" = "debug" ] && buildtype="debug"
    log_info "Client_Android | 仅打 APK [$label]"
    cli_do_apk "$buildtype" "$label"
}

fun_Client_Android_Native() {
    local mode="${1:-release}"
    log_info "Client_Android | 仅编原生库 [$mode]"
    cli_do_native "$mode"
}

fun_Client_Android_Encrypt() { cli_do_encrypt; }
fun_Client_Android_ResList() { cli_do_reslist "$@"; }

#-----------------------------------------------------------------------------
fun_Client_Android_Verify() {
    local apk="$1"
    [ -z "$apk" ] && apk=$(find "$CLI_EBIN" -name '*.apk' 2>/dev/null | head -1)
    [ -f "$apk" ] || { log_err "无 APK 可验证"; return 1; }

    cli_env
    local BT="$(cli_bt)"
    local TC="$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-x86_64"

    hr
    log_info "Client_Android | 验证 $(basename "$apk")"
    printf '  %-18s %s\n' "大小" "$(du -h "$apk" | cut -f1)"
    printf '  %-18s %s\n' "MD5" "$(md5sum "$apk" | cut -c1-32)"
    echo "  内容:"
    printf '    %-10s %s\n' ".luac" "$(unzip -l "$apk" 2>/dev/null | grep -c 'assets/src/.*\.luac$')"
    printf '    %-10s %s\n' ".lua"  "$(unzip -l "$apk" 2>/dev/null | grep -c 'assets/src/.*\.lua$')"
    printf '    %-10s %s\n' "res"   "$(unzip -l "$apk" 2>/dev/null | grep -c 'assets/res/')"
    echo "  ABI:"
    unzip -l "$apk" 2>/dev/null | grep "lib/" | sed 's/^/    /'
    echo "  调试开关（打包进 APK 的 config.lua）:"
    unzip -p "$apk" assets/src/config.lua 2>/dev/null | \
        grep -E '^\s*(DATA_DEBUG|SHOW_GM|CC_SHOW_FPS|is_change_print)\s*=' | sed 's/^/    /'
    echo "  服务器配置:"
    unzip -p "$apk" assets/src/config.lua 2>/dev/null | \
        grep -E '^URL_LUA_CONFIG=|^LOG_URL =' | sed 's/^/    /'
    echo "  签名:"
    "$BT/apksigner" verify --print-certs "$apk" 2>/dev/null | head -3 | sed 's/^/    /'
    echo "  16KB 对齐 (Android 15+):"
    local so; so=$(unzip -l "$apk" 2>/dev/null | grep 'lib/arm64-v8a/libcocos2dlua.so' | awk '{print $4}')
    if [ -n "$so" ]; then
        ( cd /tmp && rm -rf _vrfy && mkdir _vrfy && cd _vrfy \
            && unzip -q -o "$apk" "lib/arm64-v8a/*" \
            && "$TC/bin/llvm-readelf" -l lib/arm64-v8a/libcocos2dlua.so | grep LOAD \
            | awk '{print "    p_align = " $NF}' )
    fi
    hr
    return 0
}

#-----------------------------------------------------------------------------
# 热更包生成：diff(packed vs 线上基线) → zip/inc_ver/version自增 → url_config
#   $1 = platform (默认 android)   $2 = target (默认 demo)
#-----------------------------------------------------------------------------
fun_Client_Android_Update() {
    local platform="${1:-android}"
    local target="${2:-demo}"
    cli_env
    log_info "Client_Android | 生成热更包 [$platform/$target]"
    python3 "$ROOT/Tools/gen_update.py" "$platform" "$target" "$ROOT" 2>&1 | grep -vE "md5 scan" | sed 's/^/  /'
    local rc=$?
    [ $rc -eq 0 ] && log_ok "Client_Android | 热更包生成完成"
    return $rc
}

#-----------------------------------------------------------------------------
# APK + 热更包（一条命令）
fun_Client_Android_All() {
    cli_full_build "publish" || return 1
    fun_Client_Android_Update || return 1
    return 0
}

#-----------------------------------------------------------------------------
fun_Client_Android_Clean() {
    log_info "Client_Android | 清理编译产物"
    rm -rf "$CLI_PROJ/obj" "$CLI_PROJ/gen" 2>/dev/null
    rm -rf "$(cli_build_dir)" 2>/dev/null
    log_ok "Client_Android | 已清理（保留 libs/ 和 packed/）"
    return 0
}

#-----------------------------------------------------------------------------
fun_Client_Android_Status() {
    local n_lua n_luac n_apk st
    n_lua=$(_count_lua)
    n_luac=$(_count_luac)
    n_apk=$(_count_apk)
    st="未打包"
    [ -f "$DIR/.build_status" ] && st=$(cat "$DIR/.build_status")

    printf '  %-22s %s\n' "Client_Android" "$st"
    printf '  %-22s src=%-6s packed=%-6s apk=%s\n' "  " "$n_lua" "$n_luac" "$n_apk"

    local apk
    for apk in "$CLI_EBIN"/*.apk; do
        [ -f "$apk" ] || continue
        printf '  %-22s %s  %s\n' "  $(basename "$apk")" "$(du -h "$apk" | cut -f1)" "$(md5sum "$apk" | cut -c1-16)"
    done

    if [ -f "$CLI_CFG" ]; then
        local gm dbg
        gm=$(grep -m1 -oE '^SHOW_GM\s*=\s*\w+' "$CLI_CFG" 2>/dev/null | awk '{print $NF}')
        dbg=$(grep -m1 -oE '^DATA_DEBUG\s*=\s*\w+' "$CLI_CFG" 2>/dev/null | awk '{print $NF}')
        printf '  %-22s SHOW_GM=%s  DATA_DEBUG=%s\n' "  当前config" "$gm" "$dbg"
    fi

    # 工具链版本摘要
    cli_env
    printf '  %-22s JDK=%s NDK=%s BT=%s\n' "  工具链" \
        "$(java -version 2>&1 | head -1 | grep -oE '"[^"]+"' | tr -d '"')" \
        "$(basename "$ANDROID_NDK_HOME" 2>/dev/null)" \
        "$(cli_build_tools)"
    return 0
}

#-----------------------------------------------------------------------------
fun_Make()     { fun_Client_Android_Make   "$@"; }
fun_Debug()    { fun_Client_Android_Debug  "$@"; }
fun_Clean()    { fun_Client_Android_Clean  "$@"; }
fun_Status()   { fun_Client_Android_Status "$@"; }
fun_Encrypt()  { fun_Client_Android_Encrypt "$@"; }
fun_ResList()  { fun_Client_Android_ResList "$@"; }
fun_Pack()     { fun_Client_Android_Pack    "$@"; }
fun_Native()   { fun_Client_Android_Native  "$@"; }
fun_Verify()   { fun_Client_Android_Verify  "$@"; }
fun_Update()   { fun_Client_Android_Update  "$@"; }
fun_Client_Update()   { fun_Client_Android_Update  "$@"; }
fun_All()   { fun_Client_Android_All  "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
