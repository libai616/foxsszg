<?php
/**
 * SSZG 自建服 Web API 入口
 *
 * 路由方式：
 *   /sszg/?act=role     服务器列表（兼容 /api/role.php）
 *   /sszg/?act=log      客户端日志上报
 *   /sszg/?act=ping     健康检查
 *
 * 也支持 PATH_INFO：
 *   /sszg/role   /sszg/log   /sszg/ping
 */
declare(strict_types=1);

// ---------- 基础环境 ----------
$cfg = require __DIR__ . '/config.php';

require __DIR__ . '/lib/Db.php';
require __DIR__ . '/lib/Lua.php';
require __DIR__ . '/lib/Response.php';
require __DIR__ . '/lib/Sign.php';
require __DIR__ . '/routes/server.php';
require __DIR__ . '/routes/log.php';

Db::init($cfg['db']);

if (!empty($cfg['debug'])) {
    ini_set('display_errors', '1');
    error_reporting(E_ALL);
}

// ---------- 路由解析 ----------
$act = (string)($_REQUEST['act'] ?? '');
if ($act === '' && !empty($_SERVER['PATH_INFO'])) {
    $act = trim((string)$_SERVER['PATH_INFO'], '/');
    if (strpos($act, '/') !== false) {
        $act = explode('/', $act)[0];
    }
}

// ---------- 分发 ----------
try {
    switch ($act) {
        case 'role':
        case 'server':
        case 'server_list':
            ServerRoute::role($cfg);
            break;

        case 'log':
            LogRoute::report($cfg);
            break;

        case 'ping':
            Response::out([
                'msg'  => 'pong',
                'data' => [
                    'time'     => date('Y-m-d H:i:s'),
                    'php'      => PHP_VERSION,
                    'srv_id'   => $cfg['default_zone']['srv_id'],
                ],
            ]);
            break;

        default:
            Response::out([
                'msg'  => 'sszg api',
                'code' => -404,
                'data' => [
                    'actions' => ['role', 'log', 'ping'],
                ],
            ]);
    }
} catch (Throwable $e) {
    http_response_code(500);
    Response::out([
        'msg'  => 'error',
        'code' => -500,
        'data' => ['error' => $cfg['debug'] ? $e->getMessage() : 'internal error'],
    ]);
}
