#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
xxtea_pack.py —— SSZG 客户端 lua 加解密工具

严格复现 cocos2d-x external/xxtea/xxtea.cpp ：
  - 小端字节序打包 uint32
  - key 不足 16 字节补 \0
  - 加密时数组尾部追加原始长度（include_length=1），解密时读取它
  - 输出 = "shiyuegame" + xxtea_encrypt(data, key="JYDYdpyRecDuHQc8")

用法:
  python xxtea_pack.py test
  python xxtea_pack.py decrypt <in.luac> [--out=x.lua]
  python xxtea_pack.py encrypt <in.lua>  [--out=x.luac]
  python xxtea_pack.py encryptdir <src目录> <out目录> [--keep=main.lua,config.lua]
"""
import os, sys, struct

SIGN = b"shiyuegame"
KEY  = b"JYDYdpyRecDuHQc8"

DELTA = 0x9E3779B9
MASK  = 0xFFFFFFFF

def _key16(key):
    """fix_key_length: 补到 16 字节"""
    if len(key) < 16:
        key = key + b'\0' * (16 - len(key))
    return key[:16]

def _to_long_array(data, include_length):
    """xxtea_to_long_array（小端）"""
    n = len(data) >> 2
    if (len(data) & 3) != 0:
        n += 1
    if include_length:
        v = [0] * (n + 1)
        v[n] = len(data)
    else:
        v = [0] * n
    for i in range(len(data)):
        v[i >> 2] |= (data[i] if isinstance(data[i], int) else ord(data[i])) << ((i & 3) << 3)
    return v

def _to_byte_array(v, include_length):
    """xxtea_to_byte_array（小端）"""
    n = len(v) << 2
    if include_length:
        m = v[len(v) - 1]
        # 校验：合法范围 [n-7, n-4]
        if m < n - 7 or m > n - 4:
            return None
        n = m
    out = bytearray(n)
    for i in range(n):
        out[i] = (v[i >> 2] >> ((i & 3) << 3)) & 0xff
    return bytes(bytearray(out))

def _mx(sum_, y, z, p, e, k):
    return ((((z >> 5) ^ (y << 2)) + ((y >> 3) ^ (z << 4))) ^ ((sum_ ^ y) + (k[(p & 3) ^ e] ^ z))) & MASK

def _long_encrypt(v, k):
    n = len(v) - 1
    if n < 1:
        return
    z = v[n]; y = v[0]
    q = 6 + 52 // (n + 1)
    sum_ = 0
    while q > 0:
        q -= 1
        sum_ = (sum_ + DELTA) & MASK
        e = (sum_ >> 2) & 3
        for p in range(n):
            y = v[p + 1]
            v[p] = (v[p] + _mx(sum_, y, z, p, e, k)) & MASK
            z = v[p]
        y = v[0]
        v[n] = (v[n] + _mx(sum_, y, z, n, e, k)) & MASK
        z = v[n]

def _long_decrypt(v, k):
    n = len(v) - 1
    if n < 1:
        return
    z = v[n]; y = v[0]
    q = 6 + 52 // (n + 1)
    sum_ = (q * DELTA) & MASK
    while sum_ != 0:
        e = (sum_ >> 2) & 3
        for p in range(n, 0, -1):
            z = v[p - 1]
            v[p] = (v[p] - _mx(sum_, y, z, p, e, k)) & MASK
            y = v[p]
        z = v[n]
        v[0] = (v[0] - _mx(sum_, y, z, 0, e, k)) & MASK
        y = v[0]
        sum_ = (sum_ - DELTA) & MASK

def xxtea_encrypt(data, key):
    k = _to_long_array(_key16(key), 0)
    v = _to_long_array(data, 1)
    _long_encrypt(v, k)
    return _to_byte_array(v, 0)

def xxtea_decrypt(data, key):
    k = _to_long_array(_key16(key), 0)
    v = _to_long_array(data, 0)
    _long_decrypt(v, k)
    return _to_byte_array(v, 1)

def pack_one(data):
    return SIGN + xxtea_encrypt(data, KEY)

def unpack_one(data):
    if len(data) >= len(SIGN) and data[:len(SIGN)] == SIGN:
        return xxtea_decrypt(data[len(SIGN):], KEY)
    return data

# ─────────────────────────────────────────────────────────────
def cmd_test():
    print("=== XXTEA 往返测试 ===")
    samples = [b'local a = 1\nreturn a\n', b'x' * 1000, os.urandom(777), os.urandom(3)]
    ok = True
    for i, s in enumerate(samples):
        enc = pack_one(s)
        dec = unpack_one(enc)
        good = (dec == s)
        ok = ok and good
        print("  [%d] %5d B -> %5d B -> %5d B  %s"
              % (i, len(s), len(enc), len(dec) if dec else 0, "OK" if good else "FAIL"))
    print("\n" + ("全部通过" if ok else "有失败"))
    return 0 if ok else 1

def cmd_one(inp, out, do_encrypt):
    data = open(inp, 'rb').read()
    res = pack_one(data) if do_encrypt else unpack_one(data)
    if out:
        open(out, 'wb').write(res)
        print("  %s: %s -> %s (%d -> %d B)"
              % ("encrypt" if do_encrypt else "decrypt", inp, out, len(data), len(res)))
    return res


def cmd_sync(src, dst, keep, exts=None, rename_lua=True):
    """增量同步加密：只加密新增/修改过的文件，产物跟随源删除

    src       : 源目录（明文）
    dst       : 产物目录（密文）
    keep      : 保持明文的文件名集合
    exts      : 要处理的扩展名列表
    rename_lua: .lua -> .luac（True）；其他扩展名保持原名（False）

    判定规则（对每个匹配的源文件）：
      packed 无产物            -> 加密
      源 mtime > 产物 mtime    -> 重新加密
      其他                     -> 跳过（复用产物）
      packed 有产物但源已删    -> 删除产物
    """
    keep = set(keep)
    if exts is None:
        exts = ['.lua']
    else:
        exts = [('.%s' % e if not e.startswith('.') else e) for e in exts]
    lua_exts = set(['.lua'])

    tot = 0; kept = 0; skip = 0; fail = 0; removed = 0
    seen = set()

    for root, dirs, files in os.walk(src):
        for fn in files:
            ext = os.path.splitext(fn)[1].lower()
            if ext not in exts:
                continue
            sp = os.path.join(root, fn)
            rel = os.path.relpath(sp, src)
            seen.add(rel)

            # 产物路径
            if ext in lua_exts and rename_lua:
                tp_rel = rel + 'c'
            else:
                tp_rel = rel
            tp = os.path.join(dst, tp_rel)

            # keep 的文件直接复制（始终覆盖，保证明文最新）
            if rel in keep or fn in keep:
                d = os.path.dirname(tp)
                if d and not os.path.isdir(d): os.makedirs(d)
                open(tp, 'wb').write(open(sp, 'rb').read())
                kept += 1
                continue

            # 增量判定
            need = True
            if os.path.isfile(tp):
                if os.path.getmtime(sp) <= os.path.getmtime(tp):
                    need = False

            if not need:
                skip += 1
                continue

            try:
                data = open(sp, 'rb').read()
                d = os.path.dirname(tp)
                if d and not os.path.isdir(d): os.makedirs(d)
                open(tp, 'wb').write(pack_one(data))
                tot += 1
            except Exception as e:
                print("  FAIL %s: %s" % (rel, e)); fail += 1

    # 跟随删除：源已不存在的产物
    # 仅删除本命令管辖的扩展名对应的产物（.luac / 处理过的 ext），
    # 其他步骤复制的文件（csb/plist/mp3 等非处理类型）不动。
    if os.path.isdir(dst):
        managed_exts = set()
        for e in exts:
            if e in lua_exts and rename_lua:
                managed_exts.add(e + 'c')     # .luac
            managed_exts.add(e)
        for root, dirs, files in os.walk(dst):
            for fn in files:
                ext = os.path.splitext(fn)[1].lower()
                if ext not in managed_exts:
                    continue
                fp = os.path.join(root, fn)
                rel = os.path.relpath(fp, dst)
                # 还原源文件名（.luac -> .lua）
                src_rel = rel[:-1] if rel.endswith('.luac') else rel
                if src_rel not in seen:
                    os.remove(fp)
                    removed += 1

    print("  加密 %d, 复用 %d, 明文 %d, 删除 %d, 失败 %d"
          % (tot, skip, kept, removed, fail))
    return 0 if fail == 0 else 1

def cmd_encryptdir(src, dst, keep, exts=None, rename_lua=True):
    """加密目录里的文件

    exts       : 要处理的扩展名列表，None 表示只处理 .lua
    rename_lua : .lua -> .luac（True）；其他扩展名保持原名（False）
    """
    keep = set(keep)
    if exts is None:
        exts = ['.lua']
    else:
        exts = [('.%s' % e if not e.startswith('.') else e) for e in exts]
    # 图片等非 lua 文件保持原名
    lua_exts = set(['.lua'])

    tot = 0; kept = 0; fail = 0; skip = 0
    for root, dirs, files in os.walk(src):
        for fn in files:
            ext = os.path.splitext(fn)[1].lower()
            if ext not in exts:
                skip += 1
                continue
            sp = os.path.join(root, fn)
            rel = os.path.relpath(sp, src)
            if rel in keep or fn in keep:
                tp = os.path.join(dst, rel)
                d = os.path.dirname(tp)
                if d and not os.path.isdir(d): os.makedirs(d)
                open(tp, 'wb').write(open(sp, 'rb').read())
                kept += 1
                continue
            try:
                data = open(sp, 'rb').read()
                # lua 改名加 c，其他类型保持原名
                if ext in lua_exts and rename_lua:
                    tp = os.path.join(dst, rel + 'c')
                else:
                    tp = os.path.join(dst, rel)
                d = os.path.dirname(tp)
                if d and not os.path.isdir(d): os.makedirs(d)
                open(tp, 'wb').write(pack_one(data))
                tot += 1
            except Exception as e:
                print("  FAIL %s: %s" % (rel, e)); fail += 1
    print("  加密 %d, 保留明文 %d, 跳过 %d, 失败 %d" % (tot, kept, skip, fail))
    return 0 if fail == 0 else 1

def cmd_encryptres(src, dst, exts):
    """只加密指定类型的资源文件（保持原文件名和目录结构）"""
    dst_exts = exts
    return cmd_encryptdir(src, dst, [], dst_exts, rename_lua=False)

def _arg(name, default=None):
    for a in sys.argv[2:]:
        if a.startswith('--' + name + '='):
            return a.split('=', 1)[1]
    return default

def _pos_args():
    return [a for a in sys.argv[2:] if not a.startswith('--')]

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print(__doc__); sys.exit(2)
    c = sys.argv[1]
    pos = _pos_args()
    if c == 'test':
        sys.exit(cmd_test())
    elif c == 'encrypt':
        cmd_one(pos[0], _arg('out', pos[1] if len(pos) > 1 else None), True)
    elif c == 'decrypt':
        r = cmd_one(pos[0], _arg('out'), False)
        if not _arg('out'):
            try: sys.stdout.buffer.write(r)
            except AttributeError: sys.stdout.write(r)
    elif c == 'encryptdir':
        # 兼容旧用法：只处理 .lua
        keep = (_arg('keep', '') or '').split(',')
        ext  = _arg('ext', '')
        exts = [x for x in ext.split(',') if x] if ext else ['.lua']
        rename = (ext == '') or ('.lua' in exts)
        sys.exit(cmd_encryptdir(pos[0], pos[1],
                                [x for x in keep if x], exts, rename))
    elif c == 'encryptres':
        # 只加密指定资源类型，保持原名
        ext = _arg('ext', 'png,jpg')
        exts = [x for x in ext.split(',') if x]
        sys.exit(cmd_encryptdir(pos[0], pos[1], [], exts, rename_lua=False))
    elif c == 'sync':
        # 增量加密同步：只处理新增/修改的文件
        keep = (_arg('keep', '') or '').split(',')
        ext  = _arg('ext', '')
        exts = [x for x in ext.split(',') if x] if ext else ['.lua']
        rename = (ext == '') or ('.lua' in exts)
        sys.exit(cmd_sync(pos[0], pos[1],
                          [x for x in keep if x], exts, rename))
    else:
        print("未知命令:", c); sys.exit(2)
