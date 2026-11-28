<?php
/**
 * SSZG 自建服 Web 配置
 */
return [
    // ---- 数据库 ----
    'db' => [
        'host'    => '127.0.0.1',
        'port'    => 3306,
        'user'    => 'root',
        'pass'    => '6PFuiiWNgpgRNFoJ',
        'name'    => 'sszg_symlf_3225',      // 账号库（后续独立可改）
        'charset' => 'utf8mb4',
    ],

    // ---- 默认区服（账号库所在服）----
    'default_zone' => [
        'srv_id'    => 'symlf_3225',
        'zone_id'   => 3225,
        'platform'  => 'symlf',
        'platform_name' => 'demo',
    ],

    // ---- 签名密钥（与客户端 getRequestExtend 对应）----
    'sign_key' => '232fgD0f3afBa1Tst88bH05727DFc',

    // ---- 服务器列表缓存（秒）----
    'server_list_cache' => 30,

    // ---- 日志 ----
    'log_dir' => '/var/log/sszg_web',

    // ---- 调试 ----
    'debug' => false,
];
