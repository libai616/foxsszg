<?php
/**
 * 公告接口（客户端 get_notice_url 调用）
 * 支持 /api/api/local/notice/ 与 /notice/?xxx
 */
header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');

$days = (int)($_REQUEST['days'] ?? 0);
echo json_encode([
    'code' => 0,
    'msg'  => 'ok',
    'data' => [
        'notice' => '',
        'list'   => [],
        'days'   => $days,
    ],
], JSON_UNESCAPED_UNICODE);
