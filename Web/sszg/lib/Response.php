<?php
/**
 * 统一响应输出
 */
class Response
{
    /** 客户端要 Lua 格式（默认），显式传 type=json 时输出 JSON */
    public static function out(array $data, string $type = null): void
    {
        $type = $type ?: (isset($_REQUEST['type']) && $_REQUEST['type'] === 'json' ? 'json' : 'lua');
        if ($type === 'json') {
            header('Content-Type: application/json; charset=utf-8');
            header('Access-Control-Allow-Origin: *');
            echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        } else {
            header('Content-Type: text/plain; charset=utf-8');
            echo Lua::toLuaReturn($data);
        }
        exit;
    }

    public static function err(string $msg, int $code = -1): void
    {
        self::out(['msg' => $msg, 'code' => $code, 'data' => new stdClass()]);
    }
}
