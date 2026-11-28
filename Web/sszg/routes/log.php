<?php
/**
 * 客户端日志上报
 * 兼容原 /index.php/misc/log
 *
 * 请求: GET/POST /sszg/?act=log&name=xxx&msg=xxx&filetxt=xxx
 * 落盘: $cfg['log_dir']/cli_YYYYMMDD.log
 */
class LogRoute
{
    public static function report(array $cfg): void
    {
        $name   = (string)($_REQUEST['name']    ?? 'unknown');
        $msg    = (string)($_REQUEST['msg']     ?? '');
        $file   = (string)($_REQUEST['filetxt'] ?? '');
        $dt     = (string)($_REQUEST['date_time'] ?? '');
        $ip     = $_SERVER['REMOTE_ADDR'] ?? '-';

        $dir = $cfg['log_dir'];
        if (!is_dir($dir)) { @mkdir($dir, 0755, true); }
        $filePath = rtrim($dir, '/') . '/cli_' . date('Ymd') . '.log';

        $line = sprintf("[%s] ip=%s app=%s dt=%s\n  msg=%s\n  file=%s\n",
            date('Y-m-d H:i:s'), $ip, $name, $dt,
            str_replace(["\r", "\n"], ' ', $msg),
            str_replace(["\r", "\n"], ' ', $file));

        @file_put_contents($filePath, $line, FILE_APPEND | LOCK_EX);

        // 返回简单成功（客户端不解析）
        Response::out(['msg' => 'ok', 'data' => ['ret' => 1]]);
    }
}
