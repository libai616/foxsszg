<?php
/*-----------------------------------------------------+
 * SSZG Web 服务引导页 + 客户端埋点兼容路由
 *
 * 老客户端 (cli_log.lua) 会把埋点 POST 到:
 *   LOG_URL .. "/device/activation"   => /index.php/device/activation
 *   LOG_URL .. "/entry/step"          => /index.php/entry/step
 *   LOG_URL .. "/misc/log"            => /index.php/misc/log
 * 迁移后这些处理器不在了, 这里统一兼容: 记录到日志文件并返回成功。
 * 客户端不解析响应内容, 但需要 HTTP 200 以继续初始化流程。
 +-----------------------------------------------------*/

// ---- 兼容路由: 从 REQUEST_URI 取 index.php 之后的路径 ----
$uri  = $_SERVER['REQUEST_URI'] ?? '';
$path = '';
if (preg_match('#/index\.php(/[^?]*)#', $uri, $m)) {
    $path = trim($m[1], '/');
}

if ($path !== '') {
    // 记录埋点日志
    $logDir = '/data/logs/cli';
    if (!is_dir($logDir)) { @mkdir($logDir, 0755, true); }
    $line = sprintf("[%s] ip=%s path=%s query=%s\n",
        date('Y-m-d H:i:s'),
        $_SERVER['REMOTE_ADDR'] ?? '-',
        $path,
        $_SERVER['QUERY_STRING'] ?? '');
    @file_put_contents($logDir . '/cli_' . date('Ymd') . '.log', $line, FILE_APPEND | LOCK_EX);

    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['msg' => 'ok', 'data' => ['ret' => 1]]);
    exit;
}

// ---- 默认: 服务引导页 ----
header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>SSZG Web 服务</title>
<style>
body{font-family:-apple-system,"Segoe UI",Roboto,sans-serif;margin:40px;background:#f5f7fa;color:#333}
h1{color:#2c3e50;border-bottom:2px solid #3498db;padding-bottom:10px}
.box{background:#fff;border-radius:8px;padding:20px 28px;box-shadow:0 1px 4px rgba(0,0,0,.08);max-width:900px}
a{color:#3498db;text-decoration:none}
a:hover{text-decoration:underline}
code{background:#eef2f7;padding:2px 6px;border-radius:3px;font-size:13px}
table{border-collapse:collapse;width:100%;margin-top:12px}
td{padding:8px 12px;border-bottom:1px solid #eef2f7}
td:first-child{width:200px;font-weight:600}
</style>
</head>
<body>
<div class="box">
<h1>SSZG Web 服务</h1>
<table>
<tr><td>GM 后台</td><td><a href="/devapp/">/devapp/</a> &nbsp;<small>服务器管理 · 配置生成 · 版本发布</small></td></tr>
<tr><td>平台接口</td><td><code>/api.php/pf/&lt;平台&gt;/&lt;动作&gt;/</code> &nbsp;<small>渠道接口</small></td></tr>
<tr><td>本地接口</td><td><code>/api.php/local/&lt;动作&gt;/</code></td></tr>
<tr><td>注册服</td><td><code>/api/role.php</code></td></tr>
<tr><td>客户端埋点</td><td><code>/index.php/device/activation</code> · <code>/index.php/entry/step</code> <small>(兼容路由)</small></td></tr>
<tr><td>角色头像</td><td><code>/role_face_photo/</code></td></tr>
<tr><td>UI 资源</td><td><code>/sui/</code></td></tr>
<tr><td>APK 下载</td><td><code>/apk/sszg_dev_arm64.apk</code></td></tr>
</table>
<p style="margin-top:20px;color:#7f8c8d;font-size:13px">
SSZG Web subsystem · PHP <?= PHP_VERSION ?> · <?= date('Y-m-d H:i:s') ?>
</p>
</div>
</body>
</html>
