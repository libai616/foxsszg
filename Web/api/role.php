<?php
/**
 * 服务器列表接口（兼容原 /api/role.php 路径）
 * 实际逻辑委托给 sszg/routes/server.php
 */
declare(strict_types=1);

$cfg = require __DIR__ . '/../sszg/config.php';
require __DIR__ . '/../sszg/lib/Db.php';
require __DIR__ . '/../sszg/lib/Lua.php';
require __DIR__ . '/../sszg/lib/Response.php';
require __DIR__ . '/../sszg/routes/server.php';

Db::init($cfg['db']);
if (!empty($cfg['debug'])) { ini_set('display_errors','1'); error_reporting(E_ALL); }

try {
    ServerRoute::role($cfg);
} catch (Throwable $e) {
    http_response_code(500);
    Response::out(['msg'=>'error','code'=>-500,
        'data'=>['error'=>$cfg['debug'] ? $e->getMessage() : 'internal error']]);
}
