[
    %%==========================================================
    %% SSZG 游戏区节点配置（干净模板）
    %% 节点: fox_zone_<N>@<IP>
    %%==========================================================
    {lang, "{{lang}}"}

    %% ── 集群 ────────────────────────────────────────────────
    %% magic cookie：必须与 center 完全一致，否则无法加入集群
    ,{cookie, '{{cookie}}'}

    %% 中央服节点名。center 与 zone 同机时用 127.0.0.1，
    %% 跨机时填 center 的实际内网 IP（不要填公网）
    ,{center_node, '{{center_node}}'}

    %% ── 代码与版本 ──────────────────────────────────────────
    ,{code_path, "{{code_path}}/{{ver}}/server"}
    ,{version, "{{ver}}"}

    %% ── 节点身份 ────────────────────────────────────────────
    ,{node_name, '{{nodename}}'}
    ,{server_type, {{type}}}                    %% center|zone
    ,{platform, "{{platform}}"}
    ,{zone_id, {{zone_id}}}
    ,{server_id, <<"{{server_id}}">>}
    ,{server_full_id, [{{combine}}]}

    %% ── 集群分组 ────────────────────────────────────────────
    ,{group_id, {{group_id}}}                   %% 跨服分组，同组才互通
    ,{is_main, {{is_main}}}                     %% 是否主服（合服后被并入方为 0）
    ,{need_register, {{need_register}}}
    ,{is_maintain, {{is_maintain}}}

    %% ── 对外信息 ────────────────────────────────────────────
    ,{game_name, <<"{{game_name}}"/utf8>>}
    ,{zone_name, <<"{{zone_name}}"/utf8>>}
    ,{open_datetime, {{open_time}}}
    ,{merge_datetime, {{merge_time}}}

    %% ── 网络 ────────────────────────────────────────────────
    %% host：对外域名或 IP，写入区服列表供客户端连接
    ,{host, "{{host}}"}
    %% ip：本机内网 IP，用于节点发现与日志
    ,{ip, "{{ip}}"}
    %% port：游戏网关端口，客户端连这个
    ,{port, {{port}}}
    %% bind_ip：游戏网关绑定的网卡地址。默认 0.0.0.0（对外）
    %% 若只想内网可达，改成内网 IP 或 127.0.0.1
    ,{bind_ip, "{{bind_ip}}"}

    %% ── 分布式端口范围 ──────────────────────────────────────
    %% zone 与 center 之间的 Erlang 集群通信端口
    %% 同机部署时绑定回环即可（dist_bind_ip=127.0.0.1）
    ,{dist_bind_ip, "{{dist_bind_ip}}"}

    %% ── 登录与安全 ──────────────────────────────────────────
    %% 与 Web 后台通信的密钥，切勿外泄
    ,{server_key, "{{srv_key}}"}

    %% ── 日志 ────────────────────────────────────────────────
    ,{flume_host_group, {{flume_host_group}}}
    ,{log_report_url, "{{log_report_url}}"}

    %% ── 数据库 ──────────────────────────────────────────────
    ,{db_cfg, [
        "{{db_host}}"
        ,{{db_port}}
        ,"{{db_user}}"
        ,"{{db_pass}}"
        ,"{{db_name}}"
        ,utf8
        ,{{db_conn_min}}
        ,{{db_conn_max}}
    ]}

    %% ── TCP 网关参数 ────────────────────────────────────────
    ,{tcp_acceptor_num, {{tcp_acceptor_num}}}
    ,{tcp_options, [
        binary
        ,{packet, 0}
        ,{active, false}
        ,{reuseaddr, true}
        ,{nodelay, false}
        ,{delay_send, true}
        ,{exit_on_close, false}
        ,{send_timeout, 10000}
        ,{send_timeout_close, false}
    ]}
].
