#!/bin/bash
#=============================================================================
# apply_mode.sh —— 配置切换：发布包 vs 调试包 (python3 版)
#
#   Publish (发布包)：
#     DATA_DEBUG=false      关闭数据调试
#     SHOW_GM=false         关闭 GM
#     CC_SHOW_FPS=false     关闭帧率显示
#     is_change_print=false 关闭原生 print
#     SOCKET_DEBUG=nil      关闭 socket 调试
#
#   Debug (调试包)：以上全部开启
#
# 兼容性：原版用 python2，Debian 13 无 python2，改为 python3（语法不变）
#=============================================================================

apply_mode() {
    local MODE="$1"
    local CFG="$2"

    if [ ! -f "$CFG" ]; then
        echo "  ✗ config.lua 不存在: $CFG"
        return 1
    fi

    python3 -c "
# -*- coding: utf-8 -*-
import io, re, sys
p = '$CFG'
mode = '$MODE'

with io.open(p, 'r', encoding='utf-8') as f:
    s = f.read()

def setval(s, key, val):
    # 匹配 'KEY = xxx -- 注释' 或 'KEY = xxx'
    pat = r'^(\s*' + re.escape(key) + r'\s*=\s*)(\S+?)(\s*(?:--.*)?)\$'
    def rep(m):
        return m.group(1) + val + m.group(3)
    s2, n = re.subn(pat, rep, s, count=1, flags=re.MULTILINE)
    return s2, n

if mode == 'publish':
    rules = [
        ('DATA_DEBUG',      'false'),
        ('SHOW_GM',         'false'),
        ('CC_SHOW_FPS',     'false'),
        ('is_change_print', 'false'),
        ('SOCKET_DEBUG',    'nil'),
    ]
else:
    rules = [
        ('DATA_DEBUG',      'true'),
        ('SHOW_GM',         'true'),
        ('CC_SHOW_FPS',     'true'),
        ('is_change_print', 'true'),
        ('SOCKET_DEBUG',    'nil'),
    ]

changed = 0
for k, v in rules:
    s, n = setval(s, k, v)
    if n:
        changed += 1
        print('    %-18s = %s' % (k, v))
    else:
        print('    %-18s (未找到)' % k)

with io.open(p, 'w', encoding='utf-8') as f:
    f.write(s)

print('  已应用 %d 项' % changed)
"

    return 0
}

CFG="${2:-/opt/sszg_srv/Client/Android/src/config.lua}"
MODE="${1:-publish}"

echo "======== 应用配置: $MODE ========  $CFG"
apply_mode "$MODE" "$CFG"

echo
echo "======== 验证 ========"
grep -nE '^\s*(DATA_DEBUG|SHOW_GM|CC_SHOW_FPS|is_change_print|SOCKET_DEBUG)\s*=' "$CFG" | sed 's/^/  /'
