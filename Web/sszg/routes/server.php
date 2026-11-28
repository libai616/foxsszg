<?php
/**
 * 服务器列表接口
 * 兼容原 /api/role.php 的请求与返回格式
 *
 * 请求: GET /api/role.php?account=xxx&platform=demo&chanleId=dev&srvid=dev_1
 * 返回: Lua 表 {msg=info, data={server_list=[...], default_zone={...}, auth=xxx}}
 */
class ServerRoute
{
    public static function role(array $cfg): void
    {
        $account  = (string)($_REQUEST['account']  ?? '');
        $platform = (string)($_REQUEST['platform'] ?? ($cfg['default_zone']['platform_name'] ?? 'demo'));
        $srvid    = (string)($_REQUEST['srvid']    ?? '');

        // 从数据库读区服列表（运维平台维护）
        $rows = Db::all(
            "SELECT srv_id, zone_id, group_id, group_num, platform, platform_name, srv_name,
                    ip, host, erl_port, isnew, recomed, maintain, first_zone, begin_time
               FROM server_list
              WHERE maintain = 0 OR :show_all = 1
              ORDER BY group_id ASC, sort ASC, zone_id ASC",
            [':show_all' => (int)($_REQUEST['show_all'] ?? 0)]
        );

        $roleInfo = [];
        if ($account !== '') {
            $roleInfo = self::rolesOfAccount($account);
        }
        $bySrv = [];
        foreach ($roleInfo as $r) {
            $bySrv[$r['srv_id']][] = [
                'rid'        => (int)$r['rid'],
                'name'       => $r['name'],
                'lev'        => (int)$r['lev'],
                'login_time' => (int)($r['login_time'] ?? 0),
            ];
        }
        $list = [];
        foreach ($rows as $r) {
            $list[] = [
                'srv_id'        => $r['srv_id'],
                'zone_id'       => (int)$r['zone_id'],
                'group_id'      => (int)($r['group_id'] ?? 1),
                'group_num'     => (int)($r['group_num'] ?? 1),
                'platform'      => $r['platform'],
                'platform_name' => $r['platform_name'],
                'first_zone'    => (int)$r['first_zone'],
                'ip'            => $r['ip'],
                'host'          => $r['host'],
                'erl_port'      => (int)$r['erl_port'],
                'srv_name'      => $r['srv_name'],
                'isnew'         => (string)$r['isnew'],
                'begin_time'    => (int)$r['begin_time'],
                'recomed'       => (int)$r['recomed'],
                'maintain'      => (int)$r['maintain'],
                'roles'         => $bySrv[$r['srv_id']] ?? [],
            ];
        }

        // 默认区服：优先匹配请求的 srvid，否则取第一个
        $def = $list[0] ?? [];
        $def['roles'] = $bySrv[$def['srv_id']] ?? [];
        if ($srvid !== '') {
            foreach ($list as $v) {
                if ($v['srv_id'] === $srvid) { $def = $v; break; }
            }
        }

        Response::out([
            'msg'  => 'info',
            'data' => [
                'role_info'    => $roleInfo,
                'server_list'  => $list,
                'default_zone' => $def,
                'auth'         => 'asdfasfasfasf',   // 与原实现保持一致
                'new_account'  => empty($roleInfo) ? 1 : 0,
                'ip'           => $_SERVER['REMOTE_ADDR'] ?? '',
            ],
        ]);
    }

    /** 查询某账号的角色（多服时返回 [{srv_id=>rid,...}]） */
    private static function rolesOfAccount(string $account): array
    {
        try {
            $rows = Db::all(
                "SELECT rid, name, lev, srv_id, login_time, UNIX_TIMESTAMP() AS ctime
                   FROM role WHERE account = :a LIMIT 20",
                [':a' => $account]
            );
            $out = [];
            foreach ($rows as $r) {
                $out[] = [
                    'rid'        => (int)$r['rid'],
                    'name'       => $r['name'],
                    'lev'        => (int)$r['lev'],
                    'srv_id'     => $r['srv_id'],
                    'login_time' => (int)($r['login_time'] ?? 0),
                ];
            }
            return $out;
        } catch (Throwable $e) {
            return [];
        }
    }
}
