[
    %%==========================================================
    %% SSZG 中央服节点配置（干净模板）
    %% 节点: fox_center_<N>@<IP>
    %%==========================================================
    {lang, "{{lang}}"}

    %% ── 集群 ────────────────────────────────────────────────
    %% magic cookie：所有 center 与 zone 必须完全一致
    ,{cookie, '{{cookie}}'}

    %% center 自身就是中心，不指向任何人
    ,{center_node, ''}

    %% ── 代码与版本 ──────────────────────────────────────────
    ,{code_path, "{{code_path}}/{{ver}}/server"}
    ,{version, "{{ver}}"}

    %% ── 节点身份 ────────────────────────────────────────────
    ,{node_name, '{{nodename}}'}
    ,{server_type, center}
    ,{platform, "center"}
    ,{zone_id, {{zone_id}}}
    ,{server_id, <<"{{server_id}}">>}
    ,{server_full_id, []}

    %% ── 集群分组 ────────────────────────────────────────────
    ,{group_id, 0}
    ,{is_main, 0}
    ,{need_register, 1}
    ,{is_maintain, 0}

    %% ── 对外信息 ────────────────────────────────────────────
    ,{game_name, <<"{{game_name}}"/utf8>>}
    ,{zone_name, <<"中央服"/utf8>>}
    ,{open_datetime, {{open_time}}}
    ,{merge_datetime, {{merge_time}}}

    %% ── 网络 ────────────────────────────────────────────────
    ,{host, "{{host}}"}
    ,{ip, "{{ip}}"}

    %% center 保留游戏网关，但只为本机 GM 后台（web_conn）服务：
    %%   port    = 独立端口（与 zone 客户端端口区分）
    %%   bind_ip = 127.0.0.1，外部不可达
    ,{port, {{port}}}
    ,{bind_ip, "{{bind_ip}}"}

    %% 分布式端口绑定地址：同机部署绑 127.0.0.1，跨机部署绑内网 IP
    ,{dist_bind_ip, "{{dist_bind_ip}}"}

    %% ── 登录与安全 ──────────────────────────────────────────
    ,{server_key, "{{srv_key}}"}

    %% ── 日志 ────────────────────────────────────────────────
    ,{flume_host_group, {{flume_host_group}}}
    ,{log_report_url, "{{log_report_url}}"}

    %% ── 数据库 ──────────────────────────────────────────────
    ,{db_options, [
        {host, "{{db_host}}"}
        ,{port, {{db_port}}}
        ,{user, "{{db_user}}"}
        ,{pass, "{{db_pass}}"}
        ,{database, "{{db_name}}"}
        ,{charset, utf8}
        ,{connection_min, {{db_conn_min}}}
        ,{connection_num, {{db_conn_max}}}
    ]}
    %% 兼容字段：部分代码也读 db_cfg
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

    %% center 网关参数：只给 GM 后台用，acceptor 数量减少即可
    ,{tcp_acceptor_num, {{tcp_acceptor_num}}}
    ,{tcp_options, [
            binary
            ,{packet, 0}
            ,{active, false}
            ,{reuseaddr, true}
            ,{nodelay, false}
            ,{delay_send, false}
            ,{exit_on_close, false}
            ,{send_timeout, 10000}
            ,{send_timeout_close, false}
        ]
    }
].
