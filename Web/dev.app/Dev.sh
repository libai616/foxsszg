#!/bin/bash
#=============================================================================
# Web/dev.app —— GM 后台管理
#
#   访问: http://172.24.195.227:8080/devapp/
#   登录: ?r=/login&username=admin&type=root&project_id=1&sign=<md5>
#
#   依赖：
#     - Web/framework（MVC 框架，与 Web/www 共用）
#     - PHP-FPM 127.0.0.1:10080
#     - nginx location /devapp/
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# dev.app 在 Web/ 下一层，所以 ROOT 要退两级
ROOT="$(cd -P "$DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly APP_DIR="$DIR"
readonly WEB_ROOT="$(cd -P "$DIR/.." && pwd)"
readonly NODE_HOST="172.24.195.227"
readonly WEB_PORT="8080"
readonly BASE_URL="http://$NODE_HOST:$WEB_PORT/devapp"

#-----------------------------------------------------------------------------
DOC[DevApp_Status]="[GM] 查看 GM 后台状态"
DOC[DevApp_Login]="[GM] 输出登录 URL（含正确 sign）"
DOC[DevApp_Test]="[GM] 测试各功能模块"
DOC[DevApp_Init]="[GM] 初始化部署（重建 workspace 软链 + var 目录）"
DOC[DevApp_FixPerm]="[GM] 修复 var 目录权限"
DOC[DevApp_Clean]="[GM] 清理 session 和日志"

#-----------------------------------------------------------------------------
_da_key() {
    # web_api 段里的 key（跨行匹配用 awk 提取段落后再 grep）
    awk "/'web_api'/,/\]/" "$APP_DIR/env.php" 2>/dev/null \
        | grep -oP "'key' => '\K[^']*" | head -1
}

_da_sign() {
    local key pid
    key=$(_da_key)
    pid="${1:-1}"
    printf '%s%s' "$key" "$pid" | md5sum | cut -d' ' -f1
}

#-----------------------------------------------------------------------------
fun_DevApp_Status() {
    hr
    log_info "DevApp | GM 后台状态"

    printf '  %-20s %s  %s 文件\n' "程序" "$(du -sh "$APP_DIR" 2>/dev/null | cut -f1)" "$(find "$APP_DIR" -type f 2>/dev/null | wc -l)"
    echo "  模块:"
    local f n
    for f in "$APP_DIR/mod"/*.php; do
        [ -f "$f" ] || continue
        n=$(basename "$f" .php)
        printf '    %-14s %s 行\n' "$n" "$(wc -l < "$f" 2>/dev/null)"
    done

    echo
    echo "  配置:"
    printf '    %-18s %s\n' "web_api.key" "$(_da_key)"
    printf '    %-18s %s\n' "默认首页" "$(grep -oP "App::route\('/', \['\K[^']*" "$APP_DIR/init.php" 2>/dev/null)"
    printf '    %-18s %s\n' "project_root" "$(grep -oP "'project_root' => '\K[^']*" "$APP_DIR/env.php" 2>/dev/null | head -1)"

    echo
    echo "  权限:"
    local w; w=$(stat -c '%a' "$APP_DIR/var" 2>/dev/null)
    printf '    %-18s %s  %s\n' "var/" "$w" "$([ "${w:-0}" -ge 777 ] && echo OK || echo '需要 777')"
    [ -f "$APP_DIR/var/error.log" ] && printf '    %-18s %s\n' "error.log" "$(du -h "$APP_DIR/var/error.log" 2>/dev/null | cut -f1)"

    echo
    echo "  访问:"
    local code; code=$(curl -s -o /dev/null -w '%{http_code}' -m 5 "$BASE_URL/" 2>/dev/null)
    printf '    %-18s HTTP %s\n' "$BASE_URL/" "$code"

    echo "  session 数: $(ls "$APP_DIR/var/sess" 2>/dev/null | wc -l)"
    hr
    return 0
}

#-----------------------------------------------------------------------------
fun_DevApp_Login() {
    hr
    log_info "DevApp | 登录 URL"

    local key; key=$(_da_key)
    [ -n "$key" ] || { log_err "  读不到 web_api.key"; return 1; }

    local pid="${1:-1}"
    local sign; sign=$(_da_sign "$pid")

    echo "  web_api.key = $key"
    echo "  project_id  = $pid"
    echo "  sign        = $sign"
    echo
    echo "  登录 URL:"
    echo "    $BASE_URL/?r=/login&username=admin&type=root&project_id=$pid&sign=$sign"
    echo
    echo "  可用账号（env.php 里配的）:"
    grep -oP "^\s{8}'\K[a-z]+(?=' => \[\s*$)" "$APP_DIR/env.php" 2>/dev/null | head -5 | sed 's/^/    /'
    echo "  （密码都是 111111，但当前登录只校验 sign，不校验密码）"
    hr
    return 0
}

#-----------------------------------------------------------------------------
fun_DevApp_Test() {
    hr
    log_info "DevApp | 功能测试"

    local pid="${1:-1}"
    local sign; sign=$(_da_sign "$pid")
    local ck="/tmp/_devapp_ck.$$"
    rm -f "$ck"

    # 登录
    local login_url="$BASE_URL/?r=/login&username=admin&type=root&project_id=$pid&sign=$sign"
    local code; code=$(curl -s -o /dev/null -w '%{http_code}' -m 5 -c "$ck" "$login_url" 2>/dev/null)
    printf '  %-16s HTTP %s  %s\n' "登录" "$code" \
        "$([ -s "$ck" ] && echo '✓ session 已建立' || echo '✗ 无 session')"

    echo
    echo "  功能模块:"
    local r resp sz errs
    for r in "server" "client" "log" "makedata" "diffdata" "tools" "release"; do
        resp=$(curl -s -m 10 -b "$ck" "$BASE_URL/?r=/$r" 2>/dev/null)
        sz=$(echo "$resp" | wc -c)
        errs=$(echo "$resp" | grep -c '\[ERROR\]' 2>/dev/null)
        if [ "$errs" -gt 0 ]; then
            printf '    %-12s %7s 字节  ✗ %s 个错误\n' "$r" "$sz" "$errs"
        elif [ "$sz" -gt 1000 ]; then
            printf '    %-12s %7s 字节  ✓\n' "$r" "$sz"
        else
            printf '    %-12s %7s 字节  ?\n' "$r" "$sz"
        fi
    done

    rm -f "$ck"
    hr
    return 0
}

#-----------------------------------------------------------------------------
# 初始化部署：重建 workspace 软链 + var 目录 + 权限
# （打包时排除了这两项，解包后跑一次这个命令即可）
#-----------------------------------------------------------------------------
fun_DevApp_Init() {
    log_info "DevApp | 初始化部署"

    # ---- 1. workspace 软链（dev.app 靠它找 git 仓库）----
    hr
    log_info "  1. workspace 软链"
    local WS="$APP_DIR/workspace"
    mkdir -p "$WS" 2>/dev/null
    ln -sfn ../../../Client/Android      "$WS/client"     2>/dev/null
    ln -sfn ../../../Server/Business     "$WS/server"     2>/dev/null
    ln -sfn ../../../Web                 "$WS/web"        2>/dev/null
    ln -sfn ../../../Client/Android/res  "$WS/resources"  2>/dev/null
    local d
    for d in client server web resources; do
        if [ -d "$WS/$d" ]; then
            printf '    ✓ %-12s -> %s\n' "$d" "$(readlink "$WS/$d")"
        else
            printf '    ✗ %-12s 目标不存在\n' "$d"
        fi
    done

    # ---- 2. var 目录 ----
    hr
    log_info "  2. var 目录"
    mkdir -p "$APP_DIR/var/sess" \
             "$APP_DIR/var/upload_file/server_dbin" \
             "$APP_DIR/var/upload_file/temp_xml" \
             "$APP_DIR/www/apks" 2>/dev/null
    log_info "     var/sess, var/upload_file/{server_dbin,temp_xml}, www/apks"

    # ---- 3. 权限 ----
    hr
    fun_DevApp_FixPerm

    # ---- 4. nginx 静态软链（Web/www/devapp -> dev.app/www）----
    hr
    log_info "  3. nginx 静态软链"
    local LINK="$(cd -P "$APP_DIR/.." && pwd)/www/devapp"
    if [ -L "$LINK" ] && [ -d "$LINK" ]; then
        log_info "     已存在: $LINK"
    else
        rm -f "$LINK" 2>/dev/null
        ln -sfn ../dev.app/www "$LINK" 2>/dev/null
        log_info "     已建: $LINK -> ../dev.app/www"
    fi
    [ -d "$LINK" ] && log_info "     可达 ✓" || log_warn "     不可达"

    hr
    log_ok "DevApp | 初始化完成（workspace + var + 权限 + 静态软链）"
    return 0
}

#-----------------------------------------------------------------------------
fun_DevApp_FixPerm() {
    log_info "DevApp | 修复权限"
    mkdir -p "$APP_DIR/var/sess" "$APP_DIR/var/upload_file" "$APP_DIR/www/apks" 2>/dev/null
    chmod -R 777 "$APP_DIR/var" 2>/dev/null
    touch "$APP_DIR/var/error.log" 2>/dev/null
    chmod 666 "$APP_DIR/var/error.log" 2>/dev/null
    log_ok "DevApp | 已修复 var/error.log/var/sess 权限"
    return 0
}

#-----------------------------------------------------------------------------
fun_DevApp_Clean() {
    log_info "DevApp | 清理"
    local n; n=$(ls "$APP_DIR/var/sess" 2>/dev/null | wc -l)
    rm -f "$APP_DIR/var/sess"/sess_* 2>/dev/null
    : > "$APP_DIR/var/error.log" 2>/dev/null
    log_ok "DevApp | 已清理 $n 个 session，error.log 已清空"
    return 0
}

#-----------------------------------------------------------------------------
fun_Status()  { fun_DevApp_Status "$@"; }
fun_Login()   { fun_DevApp_Login "$@"; }
fun_Test()    { fun_DevApp_Test "$@"; }
fun_Init()    { fun_DevApp_Init "$@"; }
fun_FixPerm() { fun_DevApp_FixPerm "$@"; }
fun_Clean()   { fun_DevApp_Clean "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
