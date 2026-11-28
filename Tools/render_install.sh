#!/bin/bash
#=============================================================================
# SSZG 鑺傜偣娓叉煋瀹夎?呭櫒锛堣繍缁村钩鍙?/agent 璋冪敤锛?
#
# 妯℃嫙瀹樻柟閮ㄧ讲娴佺▼锛?
#   1. 澶嶅埗妯℃澘鍒扮洰鏍囩洰褰?
#   2. 娓叉煋 ctl.sh + env_zone.cfg锛堟浛鎹? {{...}} 鍗犱綅绗︼級
#   3. 璋冪敤鑺傜偣鐨? ./ctl.sh install锛堝缓鐩?褰?+寤哄簱+瀵艰〃锛?
#
# 鐢ㄦ硶: render_install.sh --zone-id 9 --platform dev --ip 172.24.201.87 \
#           --center sszg_center_0@172.24.201.87 \
#           --code-path /data/sszg_code --ver V20261124 \
#           --port 9009 --name "娴嬭瘯鏈?9" \
#           [--db-host 127.0.0.1 --db-name sszg_dev_9 --db-user root --db-pass xxx]
#=============================================================================
set +e

# 妯℃澘璺?寰勶細浼樺厛婧愮爜鐩?褰曪紙浠ｇ爜鎵樼?★級锛岄??鍖栧埌杩愯?屾椂鍓?鏈?
#-----------------------------------------------------------------------------
# 模板来源
#   1) --tpl-url    从分发服务下载最新模板（推荐，开服前置准备的标准路径）
#   2) --tpl-dir    使用指定本地目录
#   3) 都不传        回退到本机源码/运行时目录
# 下载后解包到临时目录，校验完整性，失败则中止（避免用半套模板装机）
#-----------------------------------------------------------------------------
TMPL_WORK=""
cleanup_tmpl() {
    [ -n "$TMPL_WORK" ] && [ -d "$TMPL_WORK" ] && rm -rf "$TMPL_WORK"
}
trap cleanup_tmpl EXIT

fetch_template() {
    local url="$1" dst
    TMPL_WORK="$(mktemp -d /tmp/sszg_tpl.XXXXXX)" || {
        echo "FAIL 无法创建临时目录"; exit 1; }
    dst="$TMPL_WORK/node_template.tar.gz"
    echo ">> 下载模板: $url"
    if command -v curl >/dev/null 2>&1; then
        curl -fsS --max-time 60 -o "$dst" "$url" || {
            echo "FAIL 模板下载失败: $url"; exit 1; }
    elif command -v wget >/dev/null 2>&1; then
        wget -q -T 60 -O "$dst" "$url" || {
            echo "FAIL 模板下载失败: $url"; exit 1; }
    else
        echo "FAIL 需要 curl 或 wget"; exit 1
    fi
    [ -s "$dst" ] || { echo "FAIL 模板包为空"; exit 1; }

    # 校验：能解出 conf/env_zone.cfg.tpl 与 ctl.sh.tpl 才算有效模板
    tar xzf "$dst" -C "$TMPL_WORK" 2>/dev/null || {
        echo "FAIL 模板包解压失败"; exit 1; }
    if [ ! -f "$TMPL_WORK/node_template/ctl.sh.tpl" ] || \
       { [ ! -f "$TMPL_WORK/node_template/conf/env_zone.cfg.tpl" ] && \
         [ ! -f "$TMPL_WORK/node_template/conf/env_center.cfg.tpl" ]; }; then
        echo "FAIL 模板包内容不完整（缺 ctl.sh.tpl / env_*.cfg.tpl）"; exit 1
    fi
    # 留一个校验值便于审计
    local md5
    md5=$( (md5sum "$dst" 2>/dev/null || md5 -q "$dst" 2>/dev/null) | awk '{print $1}')
    echo ">> 模板校验 md5=$md5"
    TPL="$TMPL_WORK/node_template"
}

if [ -n "$TPL_URL" ]; then
    fetch_template "$TPL_URL"
elif [ -n "$TPL_DIR" ]; then
    TPL="$TPL_DIR"
    [ -d "$TPL" ] || { echo "FAIL 模板目录不存在: $TPL"; exit 1; }
else
    TPL=/opt/sszg_srv/Server/Tpl/node_template
    [ -d "$TPL" ] || TPL=/data/sszg_code/node_template
    [ -d "$TPL" ] || { echo "FAIL 找不到 node 模板，请用 --tpl-url 指定"; exit 1; }
fi
PGREP=$(ps -o ppid= -p $$ 2>/dev/null | tr -d ' ')

# ---- 鍙傛暟瑙ｆ瀽 ----
NODE_TYPE="zone" ZONE_ID="" PLATFORM="dev" NODE_IP="" CENTER_NODE="" CODE_PATH="" VER=""
PORT="" ZONE_NAME="" DB_HOST="127.0.0.1" DB_PORT=3306 DB_USER="root"
DB_PASS="" DB_NAME="" COOKIE="11cyx58dsdmxyTjl08Bxerycw"
LOG_URL="http://127.0.0.1:9090/api/logs/ingest" SRV_KEY="sszg_default_key"
TPL_URL="" TPL_DIR=""

while [ $# -gt 0 ]; do
    case "$1" in
        --type)      NODE_TYPE="$2"; shift 2;;
        --zone-id)   ZONE_ID="$2"; shift 2;;
        --platform)  PLATFORM="$2"; shift 2;;
        --ip)        NODE_IP="$2"; shift 2;;
        --center)    CENTER_NODE="$2"; shift 2;;
        --code-path) CODE_PATH="$2"; shift 2;;
        --ver)       VER="$2"; shift 2;;
        --port)      PORT="$2"; shift 2;;
        --name)      ZONE_NAME="$2"; shift 2;;
        --db-host)   DB_HOST="$2"; shift 2;;
        --db-port)   DB_PORT="$2"; shift 2;;
        --db-user)   DB_USER="$2"; shift 2;;
        --db-pass)   DB_PASS="$2"; shift 2;;
        --db-name)   DB_NAME="$2"; shift 2;;
        --cookie)    COOKIE="$2"; shift 2;;
        --log-url)   LOG_URL="$2"; shift 2;;
        --srv-key)   SRV_KEY="$2"; shift 2;;
        --tpl-url)   TPL_URL="$2"; shift 2;;
        --tpl-dir)   TPL_DIR="$2"; shift 2;;
        --dist-port-min) ERL_PORT_MIN="$2"; shift 2;;
        --dist-port-max) ERL_PORT_MAX="$2"; shift 2;;
        --center-idx) CENTER_IDX="$2"; shift 2;;
        --zone-idx)  ZONE_IDX="$2"; shift 2;;
        --bind-ip)   BIND_IP="$2"; shift 2;;
        --dist-bind-ip) DIST_BIND_IP="$2"; shift 2;;
        *) echo "鏈?鐭ュ弬鏁?: $1"; exit 1;;
    esac
done

# ---- 蹇呭～鏍￠獙 ----
if [ "$NODE_TYPE" = "center" ]; then
    ZONE_ID="${ZONE_ID:-0}"
    REQ_LIST=("NODE_IP:$NODE_IP" "CENTER_NODE:$CENTER_NODE" "CODE_PATH:$CODE_PATH" "VER:$VER")
else
    REQ_LIST=("ZONE_ID:$ZONE_ID" "NODE_IP:$NODE_IP" "CENTER_NODE:$CENTER_NODE" "CODE_PATH:$CODE_PATH" "VER:$VER")
fi
for req in "${REQ_LIST[@]}"; do
    k="${req%%:*}"; v="${req#*:}"
    [ -z "$v" ] && { echo "FAIL 缂哄皯蹇呭～鍙傛暟: --$(echo $k | tr 'A-Z' 'a-z')"; exit 1; }
done
PORT=${PORT:-$((9000 + ZONE_ID))}
if [ -z "$ZONE_NAME" ]; then
    if [ "$NODE_TYPE" = "center" ]; then ZONE_NAME="中央服"; else ZONE_NAME="${PLATFORM}_${ZONE_ID}区"; fi
fi
DB_NAME=${DB_NAME:-"sszg_${PLATFORM}_${ZONE_ID}"}

# 鎸夎妭鐐圭被鍨嬪尯鍒嗗懡鍚?
# 鍛藉悕瑙勮寖锛歠ox_center_<N>@<IP>  /  fox_zone_<N>@<IP>
if [ "$NODE_TYPE" = "center" ]; then
    CENTER_IDX="${CENTER_IDX:-0}"
    # center 只服务本机/内网：节点名用回环，zone 才能用
    # center_node='fox_center_N@127.0.0.1' 精确匹配（Erlang 节点名必须完全一致）
    CENTER_HOSTNAME="${CENTER_HOSTNAME:-127.0.0.1}"
    NODE_NAME="fox_center_${CENTER_IDX}@${CENTER_HOSTNAME}"
    TARGET="/data/zone/fox_center_${CENTER_IDX}"
    ZONE_ID="${ZONE_ID:-0}"
    PLATFORM="center"
    SERVER_ID="center_${CENTER_IDX}"
    DB_NAME="${DB_NAME:-sszg_center_${CENTER_IDX}}"
else
    ZONE_IDX="${ZONE_IDX:-${ZONE_ID}}"
    NODE_NAME="fox_zone_${ZONE_IDX}@${NODE_IP}"
    TARGET="/data/zone/fox_zone_${ZONE_IDX}"
    SERVER_ID="${PLATFORM}_${ZONE_ID}"
    DB_NAME="${DB_NAME:-sszg_${PLATFORM}_${ZONE_ID}}"
fi

# center 涓? zone 鍚屾満鏃讹紝zone 鎸囧悜 127.0.0.1锛坈enter 涓嶅?瑰?栨毚闇诧級
if [ -z "$CENTER_NODE" ]; then
    echo "FAIL 缂哄皯 --center锛堟牸寮忥細fox_center_0@127.0.0.1锛?"; exit 1
fi

# 派生变量（按节点类型区分）
if [ "$NODE_TYPE" = "center" ]; then
    COMBINE=""
    TCP_ACCEPTOR_NUM="${TCP_ACCEPTOR_NUM:-8}"
    BIND_IP="${BIND_IP:-127.0.0.1}"     # center 网关只绑回环，供本机 GM 使用
    PORT="${PORT:-45207}"               # 独立端口，与 zone 客户端端口区分
else
    COMBINE="<<\"${PLATFORM}_${ZONE_ID}\">>"
    TCP_ACCEPTOR_NUM="${TCP_ACCEPTOR_NUM:-80}"
    BIND_IP="${BIND_IP:-0.0.0.0}"
fi
# dist_bind_ip 默认值取决于节点名用的地址：
#   center 节点名是 @127.0.0.1  -> 绑回环
#   zone   节点名是 @<内网IP>   -> 必须绑定同网卡，否则 epmd 注册地址与监听地址不一致，
#                                  net_adm:ping / rpc 全部 pang（节点名解析不到监听端口）
if [ -z "$DIST_BIND_IP" ]; then
    if [ "$NODE_TYPE" = "center" ]; then
        DIST_BIND_IP="127.0.0.1"
    else
        DIST_BIND_IP="0.0.0.0"
    fi
fi
GAME_NAME="${GAME_NAME:-fox}"

#-----------------------------------------------------------------------------
# 端口分配（单机 1 center + N zone，必须全局唯一）
#   游戏网关: 9000 + zone_id   （center 固定 9520）
#   分布式段: 40100 + zone_id*10 ~ +9
# 允许用 --port / --dist-port-min 覆盖
#-----------------------------------------------------------------------------
# center 的 GM 网关固定走 9500 段，与 zone 的 9000+N 彻底分开，
# 避免 zone_id 很大时两者撞号
if [ "$NODE_TYPE" = "center" ]; then
    PORT="${PORT:-$((9500 + CENTER_IDX))}"
    DIST_BASE=40100
else
    PORT="${PORT:-$((9000 + ZONE_ID))}"
    DIST_BASE=$((40100 + ZONE_ID * 10))
fi
ERL_PORT_MIN="${ERL_PORT_MIN:-$DIST_BASE}"
ERL_PORT_MAX="${ERL_PORT_MAX:-$((DIST_BASE + 9))}"

# 装机前校验：端口已被别的实例占用则直接失败，不要静默装出个起不来的节点
check_port_free() {
    local pn="$1" what="$2"
    if ss -lnt 2>/dev/null | awk '{print $4}' | grep -qE "[:.]${pn}$"; then
        echo "FAIL 端口 $pn（$what）已被占用，请改用 --port 指定其他端口"
        echo "     当前占用:"
        ss -lntp 2>/dev/null | grep -E "[:.]${pn}\s" | sed 's/^/       /'
        exit 1
    fi
}
check_port_free "$PORT" "游戏网关"


echo ">> 娓叉煋瀹夎??: $NODE_NAME"
echo "   鐩?鏍?: $TARGET"
echo "   绔?鍙?: $PORT  鐗堟湰: $VER"

# ---- 闃茶?嗙洊 ----
if [ -d "$TARGET/dets" ]; then
    echo "FAIL 鐩?鏍囧凡瀹夎?呰繃: $TARGET"; exit 1
fi

# ---- 1. 澶嶅埗妯℃澘 ----
mkdir -p "$(dirname $TARGET)"
cp -a "$TPL" "$TARGET"
cd "$TARGET"

# ---- 2. 娓叉煋鍙橀噺琛? ----
declare -A V=(
    [root]="$TARGET"
    [code_path]="$CODE_PATH"
    [ver]="$VER"
    [platform]="$PLATFORM"
    [zone_id]="$ZONE_ID"
    [type]="$NODE_TYPE"
    [cookie]="$COOKIE"
    [host]="$NODE_IP"
    [ip]="$NODE_IP"
    [port]="$PORT"
    [srv_key]="$SRV_KEY"
    [nodename]="$NODE_NAME"
    [center_node]="$CENTER_NODE"
    [group_id]="0"
    [is_main]="0"
    [is_maintain]="0"
    [zone_name]="$ZONE_NAME"
    [game_name]="$GAME_NAME"
    [lang]="zh-CN"
    [db_host]="$DB_HOST"
    [db_port]="$DB_PORT"
    [db_user]="$DB_USER"
    [db_pass]="$DB_PASS"
    [db_name]="$DB_NAME"
    [db_conn_min]="5"
    [db_conn_max]="20"
    [combine]="$COMBINE"
    [need_register]="1"
    [open_time]="$(date +%s)"
    [merge_time]="0"
    [flume_host_group]="1"
    [log_report_url]="$LOG_URL"
    [server_id]="$SERVER_ID"
    [bind_ip]="$BIND_IP"
    [dist_bind_ip]="$DIST_BIND_IP"
    [tcp_acceptor_num]="$TCP_ACCEPTOR_NUM"
    [erl_port_min]="$ERL_PORT_MIN"
    [erl_port_max]="$ERL_PORT_MAX"
)

# ---- 3. 娓叉煋鍑芥暟锛堝畼鏂规満鍒讹細bash 鍘熺敓鏇挎崲 + 绌哄?煎厹搴曪級----
render() {
    local src="$1" dst="$2"
    local lines
    lines=$(<"$src")
    # 瀹樻柟妯℃澘鐨勫崰浣嶇?﹀彲鑳藉甫绌烘牸锛堝?? {{need_register }}锛夛紝
    # 鍏堢敤 sed 瑙勮寖鍖栨墍鏈? {{ xx }} -> {{xx}}锛屽啀鍋氬彉閲忔浛鎹?
    lines=$(echo "${lines}" | sed -E 's/\{\{[[:space:]]*([a-z_]+)[[:space:]]*\}\}/{{\1}}/g')
    for k in ${!V[@]}; do
        lines=${lines//\{\{$k\}\}/${V[$k]}}
    done
    # 鍏滃簳锛氫粛鏈?鏇挎崲鐨勫崰浣嶇?︽竻绌猴紙涓庡畼鏂逛竴鑷达級
    echo "${lines}" | sed -e "s/{{.*}}//" > "$dst"
}

# 娓叉煋 ctl.sh锛堢儳鍏ラ厤缃?锛夊拰 env_zone.cfg锛堣妭鐐硅繍琛岄厤缃?锛?
render "$TARGET/ctl.sh.tpl" "$TARGET/ctl.sh"
chmod +x "$TARGET/ctl.sh"
CFG_TPL="$TARGET/conf/env_zone.cfg.tpl"
[ "$NODE_TYPE" = "center" ] && CFG_TPL="$TARGET/conf/env_center.cfg.tpl"
render "$CFG_TPL" "$TARGET/conf/env_zone.cfg"
rm -f "$TARGET/ctl.sh.tpl" "$TARGET/conf/env_zone.cfg.tpl"

# ---- 4. 璋冪敤鑺傜偣 install锛堝缓鐩?褰?+寤哄簱+瀵艰〃锛?----
if ./ctl.sh install; then
    echo "OK 瀹夎?呭畬鎴?: $TARGET"
    echo "  node:    $NODE_NAME"
    echo "  port:    $PORT"
    echo "  db:      $DB_NAME@$DB_HOST"
    echo "  涓嬩竴姝?: cd $TARGET && ./ctl.sh start"
    exit 0
else
    echo "FAIL install 澶辫触"
    exit 1
fi
