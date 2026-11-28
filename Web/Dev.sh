#!/bin/bash
#=============================================================================
# Web/Dev.sh —— SSZG Web 服务（PHP 后台 + API）
#
#   源码：Web/{api,framework,www,global.php,...}        4.2 MB / 231 文件
#   模板：Server/Tpl/{env.php, vhost.conf, default.cfg.php}（与官方节点模板共用）
#
#   部署方式（与官方一致）：
#     节点目录/www        -> Web/www                  （软链）
#     节点目录/env.php    -> 模板生成，LIB_DIR=Web/
#     nginx vhost         -> 指向节点目录 vhost.conf  （软链）
#=============================================================================

DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd -P "$DIR/.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/Tools/Dev_common.sh"

readonly WEB_SRC="$DIR"
readonly WEB_TPL="$ROOT/Server/Tpl"
readonly NODE_DIR="/data/zone/sszg_dev_1"
readonly VHOST_DIR="/data/nginx/conf/vhost"
readonly NGINX_BIN="/data/nginx/sbin/nginx"
readonly NODE_HOST="172.24.195.227"
readonly GAME_PORT="9001"

#-----------------------------------------------------------------------------
DOC[Web_Status]="[Web] 查看 Web 服务状态"
DOC[Web_Install]="[Web] 部署 Web（生成 env.php + www 软链 + nginx vhost）"
DOC[Web_Reload]="[Web] 重载 nginx"
DOC[Web_Test]="[Web] 测试接口（role.php / url_config）"
DOC[Web_Clean]="[Web] 清理部署（保留源码）"
DOC[Web_Diff]="[Web] 对比源码与部署的差异"

#-----------------------------------------------------------------------------
_cnt() { find "$1" -type f 2>/dev/null | wc -l; }

#-----------------------------------------------------------------------------
fun_Web_Status() {
    hr
    log_info "Web | 状态"

    printf '  %-22s %s (%s 文件)\n' "源码" "$(du -sh "$WEB_SRC" 2>/dev/null | cut -f1)" "$(_cnt "$WEB_SRC")"
    printf '  %-22s api=%s framework=%s www=%s\n' "  明细" \
        "$(_cnt "$WEB_SRC/api")" "$(_cnt "$WEB_SRC/framework")" "$(_cnt "$WEB_SRC/www")"

    echo
    printf '  %-22s %s\n' "节点目录" "$NODE_DIR"
    if [ -L "$NODE_DIR/www" ]; then
        local tgt; tgt=$(readlink "$NODE_DIR/www")
        printf '  %-22s %s\n' "  www ->" "$tgt"
        if [ -d "$tgt" ]; then
            printf '  %-22s OK\n' "  链接"
        else
            printf '  %-22s 断链!\n' "  链接"
        fi
    else
        printf '  %-22s 未部署\n' "  www"
    fi

    if [ -f "$NODE_DIR/env.php" ]; then
        local libdir; libdir=$(grep -oP "define\('LIB_DIR',\s*\"\K[^\"]*" "$NODE_DIR/env.php" 2>/dev/null)
        printf '  %-22s %s\n' "  env.php LIB_DIR" "$libdir"
        [ -f "$libdir/global.php" ] && printf '  %-22s OK\n' "  LIB_DIR 有效" || printf '  %-22s 无效!\n' "  LIB_DIR"
    else
        printf '  %-22s 缺\n' "  env.php"
    fi

    echo
    # 登录链 vhost（80 端口）
    local v1="$VHOST_DIR/ip-$NODE_HOST.conf"
    [ -f "$v1" ] \
        && printf '  %-22s OK (80, 登录链)\n' "vhost ip-$NODE_HOST" \
        || printf '  %-22s 缺\n' "vhost ip-$NODE_HOST"

    # Web vhost（8080 端口）
    local v2="$VHOST_DIR/web.$NODE_HOST.conf"
    if [ -f "$v2" ]; then
        local port; port=$(grep -oP 'listen\s+\K[0-9]+' "$v2" 2>/dev/null | head -1)
        local vroot; vroot=$(grep -oP 'root\s+\K[^;]+' "$v2" 2>/dev/null | head -1)
        printf '  %-22s OK (%s, root=%s)\n' "vhost web" "$port" "$vroot"
    else
        printf '  %-22s 缺\n' "vhost web"
    fi

    echo "  服务:"
    pgrep -f "php-fpm: master" >/dev/null 2>&1 \
        && printf '    %-18s running\n' "php-fpm" \
        || printf '    %-18s stopped\n' "php-fpm"
    ss -tln 2>/dev/null | grep -q ":10080" \
        && printf '    %-18s listening\n' "port 10080" \
        || printf '    %-18s not listening\n' "port 10080"
    pgrep -f "nginx: master" >/dev/null 2>&1 \
        && printf '    %-18s running\n' "nginx" \
        || printf '    %-18s stopped\n' "nginx"
    hr
    return 0
}

#-----------------------------------------------------------------------------
fun_Web_Install() {
    log_info "Web | 部署"
    local t0; t0=$(date +%s)

    [ -d "$NODE_DIR" ] || { log_err "Web | 节点目录不存在: $NODE_DIR"; return 1; }
    [ -f "$WEB_TPL/env.php" ] || { log_err "Web | 缺模板: $WEB_TPL/env.php"; return 1; }

    # ==== 1. www 软链 ====
    hr
    log_info "  1. www 软链"
    local old_tgt; old_tgt=$(readlink "$NODE_DIR/www" 2>/dev/null)
    [ -n "$old_tgt" ] && log_info "     旧: $old_tgt"
    rm -f "$NODE_DIR/www"
    ln -sfn "$WEB_SRC/www" "$NODE_DIR/www"
    log_info "     新: $WEB_SRC/www"

    # ==== 2. env.php ====
    hr
    log_info "  2. 生成 env.php"
    local bak="$NODE_DIR/env.php.bak.$(date +%Y%m%d_%H%M%S)"
    if [ -f "$NODE_DIR/env.php" ]; then
        cp -f "$NODE_DIR/env.php" "$bak"
        log_info "     备份: $(basename "$bak")"
    fi

    # 从旧 env.php 或 env.cfg 提取关键值
    local srv_key db_name db_user db_pass nodename cookie
    if [ -f "$bak" ]; then
        srv_key=$(grep -oP "define\('SERVER_KEY',\s*\"\K[^\"]*" "$bak" 2>/dev/null)
        db_name=$(grep -oP "'dbname' => '\K[^']*" "$bak" 2>/dev/null)
        db_user=$(grep -oP "'user' => '\K[^']*" "$bak" 2>/dev/null)
        db_pass=$(grep -oP "'pass' => '\K[^']*" "$bak" 2>/dev/null)
        nodename=$(grep -oP "'nodename' => '\K[^']*" "$bak" 2>/dev/null)
        cookie=$(grep -oP "'cookie' => '\K[^']*" "$bak" 2>/dev/null)
    fi
    : "${srv_key:=713493d68fead22e15dbf0fc4d7b24ad}"
    : "${db_name:=sszg_dev_1}"
    : "${db_user:=root}"
    : "${db_pass:=2ajw8FbpoIqbJg7Z}"
    : "${nodename:=sszg_dev_1@s1-symlf-sszg.shiyuegame.com}"
    : "${cookie:=n2su1x83b16,2uw2}"

    log_info "     srv_key=${srv_key:0:12}...  db=$db_name  node=$nodename"

    sed -e "s|{{platform}}|dev|g" \
        -e "s|{{zone_id}}|dev_1|g" \
        -e "s|{{zone_name}}|测试服|g" \
        -e "s|{{game_name}}|sszg|g" \
        -e "s|{{host}}|$NODE_HOST|g" \
        -e "s|{{ip}}|$NODE_HOST|g" \
        -e "s|{{port}}|$GAME_PORT|g" \
        -e "s|{{lang}}|zh-CN|g" \
        -e "s|{{timezone}}|Asia/Shanghai|g" \
        -e "s|{{srv_key}}|$srv_key|g" \
        -e "s|{{db_host}}|127.0.0.1|g" \
        -e "s|{{db_name}}|$db_name|g" \
        -e "s|{{db_user}}|$db_user|g" \
        -e "s|{{db_pass}}|$db_pass|g" \
        -e "s|{{nodename}}|$nodename|g" \
        -e "s|{{cookie}}|$cookie|g" \
        -e "s|{{open_time}}|1500000000|g" \
        -e "s|{{merge_time}}|0|g" \
        -e "s|{{combine}}||g" \
        -e "s|{{pay_key}}||g" \
        -e "s|{{pay_link}}||g" \
        -e "s|{{pay_allow_ips}}||g" \
        "$WEB_TPL/env.php" > /tmp/_env.$$ 2>/dev/null

    # LIB_DIR 指向新 Web 目录（关键）
    sed -i "s|define('LIB_DIR',.*|define('LIB_DIR',               \"$WEB_SRC\");|" /tmp/_env.$$

    # 清掉剩余未替换的占位符
    sed -i "s|{{[a-z_]*}}||g" /tmp/_env.$$ 2>/dev/null

    mv /tmp/_env.$$ "$NODE_DIR/env.php"
    chmod 644 "$NODE_DIR/env.php"
    log_info "     LIB_DIR = $WEB_SRC"

    # 语法检查
    if command -v php >/dev/null 2>&1; then
        if php -l "$NODE_DIR/env.php" 2>&1 | grep -q 'No syntax errors'; then
            log_info "     PHP 语法 OK"
        else
            log_warn "     PHP 语法有问题:"
            php -l "$NODE_DIR/env.php" 2>&1 | head -3 | sed 's/^/       /'
        fi
    fi

    # ==== 3. var 目录 ====
    hr
    log_info "  3. var 目录"
    mkdir -p "$NODE_DIR/var/sess" 2>/dev/null
    chmod -R 777 "$NODE_DIR/var" 2>/dev/null
    log_info "     $NODE_DIR/var/sess"

    # ==== 4. nginx vhost ====
    hr
    log_info "  4. nginx vhost"
    if [ -f "$VHOST_DIR/$NODE_HOST.conf" ]; then
        local vroot; vroot=$(grep -oP '^\s*root\s+\K[^;]*' "$VHOST_DIR/$NODE_HOST.conf" 2>/dev/null | head -1)
        log_info "     已存在，root=$vroot"
    else
        log_warn "     缺少 $VHOST_DIR/$NODE_HOST.conf"
    fi

    # ==== 5. 重载 ====
    hr
    fun_Web_Reload

    local t1; t1=$(date +%s)
    printf 'Web: installed (%ss)\n' "$((t1 - t0))" > "$DIR/.build_status"
    hr
    log_ok "Web | 部署完成，用时 $((t1 - t0))s"
    return 0
}

#-----------------------------------------------------------------------------
fun_Web_Reload() {
    log_info "Web | 重载 nginx"
    [ -x "$NGINX_BIN" ] || { log_err "  找不到 $NGINX_BIN"; return 1; }

    local out; out=$("$NGINX_BIN" -t 2>&1)
    if echo "$out" | grep -q 'successful'; then
        log_info "  配置检查通过"
    else
        log_err "  配置有误:"
        echo "$out" | sed 's/^/    /'
        return 1
    fi

    "$NGINX_BIN" -s reload 2>&1 | head -3
    sleep 1
    pgrep -f "nginx: master" >/dev/null 2>&1 && log_ok "Web | nginx 已重载" || { log_err "Web | nginx 未运行"; return 1; }
    return 0
}

#-----------------------------------------------------------------------------
fun_Web_Test() {
    hr
    log_info "Web | 接口测试"
    local host="http://$NODE_HOST"

    echo "  1) role.php"
    local r1; r1=$(curl -s -m 5 "$host/api/role.php?account=test&platform=dev&chanleId=demo&srvid=1" 2>/dev/null)
    if [ -n "$r1" ]; then
        echo "     $(echo "$r1" | head -c 120 | tr '\n' ' ')"
    else
        echo "     ✗ 无响应"
    fi

    echo "  2) url_config"
    local r2; r2=$(curl -s -m 5 "$host/update/config/url_config_demo.lua" 2>/dev/null | head -3 | tr '\n' ' ')
    [ -n "$r2" ] && echo "     $(echo "$r2" | head -c 120)" || echo "     ✗ 无响应"

    echo "  3) api.php（直接走 php-fpm）"
    local code; code=$(curl -s -o /dev/null -w '%{http_code}' -m 5 "$host/api.php" 2>/dev/null)
    echo "     HTTP $code"

    echo "  4) env.php 可达性"
    if [ -f "$NODE_DIR/env.php" ]; then
        local libdir; libdir=$(grep -oP "define\('LIB_DIR',\s*\"\K[^\"]*" "$NODE_DIR/env.php" 2>/dev/null)
        [ -f "$libdir/global.php" ] && echo "     LIB_DIR OK: $libdir" || echo "     ✗ LIB_DIR 无效: $libdir"
    fi

    hr
    return 0
}

#-----------------------------------------------------------------------------
fun_Web_Diff() {
    hr
    log_info "Web | 源码 vs 旧部署对比"
    local old="/data/sszg_code/V261121/web"
    [ -d "$old" ] || { log_warn "  旧目录不存在: $old"; return 1; }

    printf '  %-24s %s  %s 文件\n' "旧 ($old)" "$(du -sh "$old" 2>/dev/null | cut -f1)" "$(_cnt "$old")"
    printf '  %-24s %s  %s 文件\n' "新 ($WEB_SRC)" "$(du -sh "$WEB_SRC" 2>/dev/null | cut -f1)" "$(_cnt "$WEB_SRC")"

    echo
    echo "  差异文件（前 15 个）:"
    diff -rq "$old" "$WEB_SRC" 2>/dev/null | head -15 | sed 's/^/    /'
    hr
    return 0
}

#-----------------------------------------------------------------------------
fun_Web_Clean() {
    log_info "Web | 清理部署"
    rm -f "$NODE_DIR/www" 2>/dev/null && log_info "  已删 www 软链"
    rm -f "$DIR/.build_status" 2>/dev/null
    log_ok "Web | 已清理（源码保留）"
    return 0
}

#-----------------------------------------------------------------------------
fun_Status()  { fun_Web_Status "$@"; }
fun_Install() { fun_Web_Install "$@"; }
fun_Reload()  { fun_Web_Reload "$@"; }
fun_Test()    { fun_Web_Test "$@"; }
fun_Diff()    { fun_Web_Diff "$@"; }
fun_Clean()   { fun_Web_Clean "$@"; }

#-----------------------------------------------------------------------------
dispatch "$@"
