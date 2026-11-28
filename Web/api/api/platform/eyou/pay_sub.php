<?php
/**
 * Created by PhpStorm.
 * User: weiming Email: 329403630@qq.com
 * Date: 2018/1/15
 * Time: 17:01
 * 充值订阅接口
 * 渠道商将通过 WEB/PC 充值结果反馈给游戏开发商请求发放虚拟物品(道具)
 * 文档地址：http://api.eyougame.com/html/webpay.html
 */
require CURR_PLATFORM_DIR.'EYouSDK.class.php';
//获取请求参数和
$p = API::param()->getParams();
$sdk = new EYouSDK();
if(EYouSDK::DEBUG) API::log($p, 'eyou_pay_sub', 'request');
if($p['sign'] !== $sdk->createSign($p, $p['game_id'])) out(0, 'sign验证失败');
//组织充值数据
$currency = $p['currency'];//货币类型
$amount   = (float)$p['amount']; //成功充值金额
$order_no = trim($p['ey_order_id']);
$status   = (int)$p['state']; //订阅状态
$expiredTime = (int)$p['expired_time'];
if(in_array($status, [1 ,2 ,3])) $sdk->out(['Success' => 0, 'Reason' => '订单购买结果错误']);

if((int)$status === 1) {
    if(empty($order_no) || empty($amount) || empty($currency)) $sdk->out(['Success' => 0, 'Reason' => '参数验证错误']);
} else {
    $order_no = time();
    $amount = 0.1;
    $currency = 'USD';
}

//匹配原订单号信息
$oldOrderId = $p['ori_ey_order_id'];
$check = Db::getInstance()->getRow("select * from mod_charge where sn='{$oldOrderId}'");
if (empty($check)) $sdk->out(['Success' => 0, 'Reason' => '匹配不到原订单号信息']);
//角色信息
list($platform, $zone_id) = explode('_', $check['srv_id']);
$rid  = (int)$check['rid'];
//充值额外参数
$ext  = [
    'pay_channel'  => 'eyou订阅充值',
    'channel'      => $platform .'_web',
    'package_id'   => (int)$check['package_id'],
    'package_name' => '',
];

API::log('充值账号:'.$check['account'], 'eyou_pay_sub', 'request');
$category = PayApi::NORMAL;
//充值发货
$api = new PayApi($rid, $platform, (int)$zone_id);
$ret = $api->pay_sub($order_no, $amount, $ext, $category, $currency, $status, $expiredTime);
if(EYouSDK::DEBUG) API::log($ret, 'eyou_pay_sub', 'pay_ret');
switch ($ret['error']) {
    case 'SUCCESS':
    case 'ORDER_EXISTS':
        out(1, '');break;
    case 'ORDER_HANDLE_FAILURE':
    default:
        out(0, $ret['msg']);break;
}

//充值信息返回
function out($code, $msg)
{
    global $sdk,$p;
    $sdk->out(['Success' => $code, 'Orderid' => $p['order_id'], 'Reason' => $msg]);
}