#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
gen_update.py —— SSZG 热更包生成器（移植自官方 version_diff_file_adv.py，py3 化 + 增强）

用法:
  python3 gen_update.py <platform> <target> <rootdir> [path_filter]

例:
  python3 gen_update.py android demo /opt/sszg_srv

目录约定（rootdir 相对）:
  base (新产物)   = <rootdir>/Client/Android/packed            (src + res)
  old  (线上基线) = <rootdir>/Web/update/update_<platform>_<target>/assets
  out  (更新包)   = <rootdir>/Web/update/update_<platform>_<target>/
      ├── assets/            线上最新全量密文（下一轮 diff 基线）
      ├── zip/assets<N>.zip  增量整包
      ├── inc_ver/<N>/…g     增量单文件 + inc_ver.lua/.py 清单
      ├── version2.txt       全服版本号（自增）
      ├── tryver.txt         体验服版本号（可选）
      └── min_version2.txt   最低强制版本

流程:
  ① 两侧 MD5（base vs old）
  ② diff: add/change → 复制进 old（assets 成为新基线）; 源删除 → 从 old 删除（config.lua 除外）
  ③ 有差异 → 差异文件打 zip/assetsN.zip + inc_ver/N/ + version 自增 + inc_ver.lua/.py
  ④ 有差异 → 重新生成 url_config.lua（make_config）
"""
import os
import re
import sys
import json
import shutil
import hashlib
import zipfile
import datetime

# ---------------------------------------------------------------- helpers

def md5_file(path):
    h = hashlib.md5()
    with open(path, 'rb') as f:
        h.update(f.read())
    return h.hexdigest()

def get_md5_list(base, path, all_path, num):
    for fn in sorted(os.listdir(path)):
        num += 1
        if num % 2000 == 0:
            print("  md5 scan:", num)
        real = os.path.join(path, fn)
        rel = os.path.join('/', os.path.relpath(real, base))
        if '.svn' in real or '.git' in real:
            continue
        if os.path.isfile(real):
            all_path[rel] = [md5_file(real), path]
        elif os.path.isdir(real):
            all_path, num = get_md5_list(base, real, all_path, num)
    return all_path, num

def copy_file(src, to_dir):
    if not os.path.isdir(to_dir):
        os.makedirs(to_dir)
    shutil.copy(src, to_dir)

def remove_dir(path):
    if not os.path.isdir(path):
        return
    for root, dirs, files in os.walk(path, topdown=False):
        for name in files:
            os.remove(os.path.join(root, name))
        for name in dirs:
            os.rmdir(os.path.join(root, name))

# ---------------------------------------------------------------- config

class Cfg:
    def __init__(self, rootdir, platform, target):
        self.rootdir   = rootdir
        self.platform  = platform
        self.target    = target
        self.name      = 'update_%s_%s' % (platform, target)
        self.base      = os.path.join(rootdir, 'Client/Android/packed')
        self.updir     = os.path.join(rootdir, 'Web/update', self.name)
        self.old       = os.path.join(self.updir, 'assets')
        self.zip_dir   = os.path.join(self.updir, 'zip')
        self.inc_dir   = os.path.join(self.updir, 'inc_ver')
        self.ver_file  = os.path.join(self.updir, 'version2.txt')
        self.try_file  = os.path.join(self.updir, 'tryver.txt')
        self.min_file  = os.path.join(self.updir, 'min_version2.txt')
        self.conf_tpl  = os.path.join(rootdir, 'Web/update/config/url_config_%s.lua' % target)
        self.conf_out  = os.path.join(rootdir, 'Web/update/config/url_config_%s.lua' % target)
        # 永不删除 / 永不下发差异的文件
        self.protect   = ('config.lua', 'config_demo.lua')
        # 打包时剥离的文件（APK 内置，热更包不需要）
        self.strip     = ('all_res_file.luac',)

# ---------------------------------------------------------------- diff

def find_differ(cfg):
    """返回 (changed_list, is_update)；同时把差异落到线上基线 old"""
    changed = []
    base_md5 = {}
    old_md5 = {}

    print("[1/4] scan base:", cfg.base)
    base_md5, _ = get_md5_list(cfg.base, cfg.base, base_md5, 0)
    print("      %d files" % len(base_md5))

    os.makedirs(cfg.old, exist_ok=True)
    print("[2/4] scan old :", cfg.old)
    old_md5, _ = get_md5_list(cfg.old, cfg.old, old_md5, 0)
    print("      %d files" % len(old_md5))

    is_update = False

    # add / change
    for rel in sorted(base_md5.keys()):
        if rel.endswith(cfg.strip):
            continue
        b_md5 = base_md5[rel][0]
        o = old_md5.get(rel)
        if o is None:
            print("  add   ", rel)
            changed.append(rel); is_update = True
            _dst = os.path.join(cfg.old, os.path.dirname(rel.lstrip('/')))
            copy_file(os.path.join(cfg.base, rel.lstrip('/')), _dst)
        elif o[0] != b_md5:
            print("  change", rel)
            changed.append(rel); is_update = True
            _dst = os.path.join(cfg.old, os.path.dirname(rel.lstrip('/')))
            copy_file(os.path.join(cfg.base, rel.lstrip('/')), _dst)

    # delete（受保护文件除外）
    for rel in sorted(old_md5.keys()):
        if rel.endswith(cfg.protect):
            continue
        if rel not in base_md5:
            print("  del   ", rel)
            try:
                os.remove(os.path.join(cfg.old, rel))
            except OSError:
                pass

    return changed, is_update

# ---------------------------------------------------------------- pack zip

def pack_zip(cfg, changed):
    """差异文件 → zip/assetsN.zip + inc_ver/N/ + version 自增"""
    # 版本文件
    os.makedirs(cfg.updir, exist_ok=True)
    if not os.path.isfile(cfg.ver_file):
        open(cfg.ver_file, 'w').write('0')
    ver_path = cfg.ver_file
    if os.path.isfile(cfg.try_file):
        ver_path = cfg.try_file
    last_ver = int(open(ver_path).read().strip() or '0')
    new_ver = last_ver + 1

    zip_name = os.path.join(cfg.zip_dir, 'assets%d.zip' % new_ver)
    os.makedirs(cfg.zip_dir, exist_ok=True)
    new_inc_dir = os.path.join(cfg.inc_dir, str(new_ver))
    os.makedirs(new_inc_dir, exist_ok=True)

    # 累计清单：上一版的 inc_ver.py 为基础
    last_inc_py = os.path.join(cfg.inc_dir, str(last_ver), 'inc_ver.py')
    inc_list = {}
    if last_ver > 0 and os.path.isfile(last_inc_py):
        with open(last_inc_py, 'r', encoding='utf-8') as f:
            inc_list = eval(f.read())

    now = datetime.datetime.now()
    timestr = now.strftime('%y%m%d')

    print("[3/4] pack zip: %s (%d changed files)" % (zip_name, len(changed)))
    zf = zipfile.ZipFile(zip_name, 'w', zipfile.ZIP_DEFLATED)
    for rel in sorted(changed):
        src = os.path.join(cfg.old, rel.lstrip('/'))          # 已同步为新内容的线上基线
        if not os.path.isfile(src):
            continue
        # ★ zip 内路径必须带 assets/ 前缀：客户端解压到 getWritablePath()+<arcname>，
        #   而 main.lua 搜索路径是 <writable>/assets/{src,res}。
        arc = 'assets/' + rel.lstrip('/')
        zf.write(src, arc)
        with open(src, 'rb') as f:
            data = f.read()
        md5name = timestr + str(new_ver) + hashlib.md5(data).hexdigest()
        inc_list[rel.lstrip('/')] = {
            'file': md5name,
            'size': len(data),
            'ver': new_ver,
        }
        _reldir = os.path.dirname(rel.lstrip('/'))
        topath = os.path.join(new_inc_dir, _reldir)
        os.makedirs(topath, exist_ok=True)
        with open(os.path.join(topath, md5name + '.g'), 'wb') as f:
            f.write(data)
    zf.close()

    open(ver_path, 'w').write(str(new_ver))
    save_inc_file(new_inc_dir, inc_list)

    # 发布目录的发布命名 zip（可选，模仿官方 all_file_list）
    print("  version: %d -> %d, zip %s (%s)" % (
        last_ver, new_ver,
        os.path.basename(zip_name),
        os.path.getsize(zip_name)))
    return new_ver

def save_inc_file(new_inc_dir, inc_list):
    py = "{\n"
    lua = "return {\n"
    for k in sorted(inc_list.keys()):
        v = inc_list[k]
        py += " '%s':{'file':'%s','size':%d,'ver':%d},\n" % (k, v['file'], v['size'], v['ver'])
        lua += "['%s']={file='%s',size=%d,ver=%d},\n" % (k, v['file'], v['size'], v['ver'])
    py += "\n}"
    lua += "\n}"
    with open(os.path.join(new_inc_dir, 'inc_ver.py'), 'w', encoding='utf-8') as f:
        f.write(py)
    with open(os.path.join(new_inc_dir, 'inc_ver.lua'), 'w', encoding='utf-8') as f:
        f.write(lua)

# ---------------------------------------------------------------- make_config

def make_config(cfg, new_ver):
    """生成 url_config_<target>.lua：版本号 / VerPath / voice 等模板字段"""
    print("[4/4] make_config ->", cfg.conf_out)
    tpl = cfg.conf_tpl
    if not os.path.isfile(tpl):
        print("  WARN: template missing:", tpl, "- skip make_config")
        return

    # VerPath: 每个 zip 的 name/size（客户端 file_update.lua 的 tryver 合并逻辑用）
    ver_path_lines = []
    zip_dir = cfg.zip_dir
    if os.path.isdir(zip_dir):
        for fn in sorted(os.listdir(zip_dir)):
            if fn.startswith('assets') and fn.endswith('.zip'):
                ver = re.match(r'assets(\d+)\.zip', fn)
                if ver:
                    ver_path_lines.append("    [%s] = {name='%s', size=%d},"
                                          % (ver.group(1), fn[:-4], os.path.getsize(os.path.join(zip_dir, fn))))

    with open(tpl, 'r', encoding='utf-8') as f:
        s = f.read()

    # 注入/替换版本号
    s = re.sub(r'UPDATE_TRY_VERSION_MAX\s*=\s*\d+', 'UPDATE_TRY_VERSION_MAX = %d' % new_ver, s)
    s = re.sub(r'UPDATE_VERSION_MAX\s*=\s*\d+', 'UPDATE_VERSION_MAX = %d' % new_ver, s)

    # 注入/替换 VerPath 表（平衡替换到整个 table 结束）
    body = '\n'.join(ver_path_lines) if ver_path_lines else ''
    m = re.search(r'VerPath\s*=\s*\{', s)
    if m:
        i = m.end()
        depth = 1
        j = i
        while depth > 0 and j < len(s):
            if s[j] == '{':
                depth += 1
            elif s[j] == '}':
                depth -= 1
            j += 1
        s = s[:m.start()] + 'VerPath = {\n' + body + '\n}' + s[j:]

    with open(cfg.conf_out, 'w', encoding='utf-8') as f:
        f.write(s)
    print("  UPDATE_VERSION_MAX=%d, VerPath entries=%d" % (new_ver, len(ver_path_lines)))

# ---------------------------------------------------------------- main

# ---------------------------------------------------------------- publish

def publish(cfg, new_ver):
    """热更包发布收尾：版本文件 + CDN 同步 + 权限 + 自检"""
    import subprocess
    import shutil

    print("[5/5] publish (自动应用)")

    # A. min_version2.txt —— 低于此版本强制重启更新
    with open(cfg.min_file, 'w') as f:
        f.write(str(new_ver))
    print("  min_version2.txt = %d" % new_ver)

    # B. version2.txt 权威校准（pack_zip 若因 tryver 存在而写错目标，这里纠正）
    with open(cfg.ver_file, 'w') as f:
        f.write(str(new_ver))
    print("  version2.txt = %d (权威)" % new_ver)

    # B2. 体验服双轨：仅当 tryver.txt 已被人工启用时同步，不自动创建
    tryver = os.path.join(cfg.updir, 'tryver.txt')
    if os.path.isfile(tryver):
        with open(tryver, 'w') as f:
            f.write(str(new_ver))
        with open(os.path.join(cfg.updir, 'min_tryver.txt'), 'w') as f:
            f.write(str(new_ver))
        print("  tryver/min_tryver.txt = %d (双轨已启用)" % new_ver)
    else:
        print("  体验服双轨未启用（无 tryver.txt），跳过")

    # C. 同步 zip 到 CDN_PATH_BASE 目录（url_config 里的 update_all/）
    #    客户端优先走 CDN_PATH_BASE + VerPath[name]，双保险
    cdn_dir = os.path.join(cfg.rootdir, 'Web/update/update_all')
    os.makedirs(cdn_dir, exist_ok=True)
    n_cdn = 0
    if os.path.isdir(cfg.zip_dir):
        for fn in os.listdir(cfg.zip_dir):
            if fn.endswith('.zip'):
                shutil.copy2(os.path.join(cfg.zip_dir, fn), os.path.join(cdn_dir, fn))
                n_cdn += 1
    print("  CDN 同步 %d 个 zip → %s" % (n_cdn, cdn_dir))

    # D. 权限统一（nginx 用户 www-data 需要可读）
    for root, dirs, files in os.walk(cfg.updir):
        for d in dirs:
            os.chmod(os.path.join(root, d), 0o755)
        for f in files:
            os.chmod(os.path.join(root, f), 0o644)
    for root, dirs, files in os.walk(cdn_dir):
        for d in dirs:
            os.chmod(os.path.join(root, d), 0o755)
        for f in files:
            os.chmod(os.path.join(root, f), 0o644)
    print("  权限已统一 755/644")

    # E. 自检关键 URL
    base = 'http://127.0.0.1/update'
    targets = [
        '%s/%s/version2.txt' % (base, cfg.name),
        '%s/%s/min_version2.txt' % (base, cfg.name),
        '%s/%s/inc_ver/%d/inc_ver.lua' % (base, cfg.name, new_ver),
        '%s/%s/zip/assets%d.zip' % (base, cfg.name, new_ver),
        '%s/update_all/assets%d.zip' % (base, new_ver),
        '%s/config/url_config_%s.lua' % (base, cfg.target),
    ]
    ok = 0
    for u in targets:
        r = subprocess.run(['curl', '-s', '-o', '/dev/null', '-w', '%{http_code}',
                            '--max-time', '5', u], capture_output=True, text=True)
        code = (r.stdout or '').strip()
        path = u.replace(base, '')
        good = (code == '200')
        # min_version2.txt 必须是纯数字，不能是 HTML
        if 'min_version2' in u and good:
            r2 = subprocess.run(['curl', '-s', '--max-time', '5', u],
                                capture_output=True, text=True)
            body = (r2.stdout or '').strip()
            if not body.isdigit():
                good = False
                code += ' (内容非数字!)'
        print("  %-58s %s %s" % (path, code, 'OK' if good else 'FAIL'))
        if good:
            ok += 1

    print("  自检 %d/%d 通过" % (ok, len(targets)))

    # F. 应用清单
    print()
    print("  ┌─ 热更已生效 ─────────────────────────────────────────")
    print("  │ 版本号     : %d" % new_ver)
    print("  │ zip 包     : assets%d.zip (%d 字节)" % (
        new_ver, os.path.getsize(os.path.join(cfg.zip_dir, 'assets%d.zip' % new_ver))
        if os.path.isfile(os.path.join(cfg.zip_dir, 'assets%d.zip' % new_ver)) else 0))
    print("  │ 增量清单   : inc_ver/%d/inc_ver.lua" % new_ver)
    print("  │ 强制版本   : min_version2.txt = %d" % new_ver)
    print("  │ 客户端入口 : %s/update/%s/version2.txt" % (config_cdn(), cfg.name))
    print("  │ 玩家下次启动游戏即自动应用（无需重装 APK）")
    print("  └──────────────────────────────────────────────────────")
    return ok == len(targets)


def config_cdn():
    """从 url_config 里读 CDN_URL"""
    import re as _re
    try:
        tpl = '/opt/sszg_srv/Web/update/config/url_config_demo.lua'
        t = open(tpl, encoding='utf-8').read()
        m = _re.search(r'CDN_URL\s*=\s*"([^"]+)"', t)
        if m:
            return m.group(1)
    except Exception:
        pass
    return 'http://<cdn>'


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        sys.exit(2)
    platform, target, rootdir = sys.argv[1], sys.argv[2], sys.argv[3]
    cfg = Cfg(rootdir, platform, target)

    print("platform=%s target=%s" % (platform, target))
    print("base =", cfg.base)
    print("old  =", cfg.old)
    changed, is_update = find_differ(cfg)

    if not is_update:
        print("no change - nothing to pack")
        return 0

    new_ver = pack_zip(cfg, changed)
    make_config(cfg, new_ver)
    ok = publish(cfg, new_ver)
    print("done. version -> %d" % new_ver)
    return 0 if ok else 1

if __name__ == '__main__':
    sys.exit(main())
