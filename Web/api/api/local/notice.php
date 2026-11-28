<?php
/**
 * 公告接口（.php 形式，兼容 /notice.php）
 */
header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');
$days = (int)($_REQUEST['days'] ?? 0);
echo json_encode([
    'code' => 0, 'msg' => 'ok',
    'data' => ['notice' => '', 'list' => [], 'days' => $days],
], JSON_UNESCAPED_UNICODE);
