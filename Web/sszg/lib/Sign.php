<?php
/**
 * 签名校验（对应客户端 login_model.lua:getRequestExtend）
 *
 * 客户端算法：
 *   sign = md5(channelId .. time .. timeZone .. account .. SIGN_KEY)
 */
class Sign
{
    public static function check(string $signKey, int $expire = 600): bool
    {
        $channelId = (string)($_REQUEST['chanleId'] ?? $_REQUEST['channelId'] ?? '');
        $time      = (string)($_REQUEST['time'] ?? '');
        $timeZone  = (string)($_REQUEST['timeZone'] ?? '');
        $account   = (string)($_REQUEST['account'] ?? '');
        $sign      = (string)($_REQUEST['sign'] ?? '');

        // 无签名时（调试/GM）可选择放行：这里严格校验，但允许关闭
        if ($sign === '') return false;
        if ($time === '' || abs(time() - (int)$time) > $expire) return false;

        $expect = md5($channelId . $time . $timeZone . $account . $signKey);
        return hash_equals($expect, $sign);
    }
}
