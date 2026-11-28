%% ---------------------------------------
%% 大世界客户端（跨服地图）
%% 依据 cluster_cli 还原 + big_world_cli.beam 反汇编校对
%% 差异：
%%   ETS: b_srv_id
%%   sys_env: is_link_big_world / b_center_version
%%   中央服节点取自 big_world_lib:center_node/0
%%   回调走 big_world_lib:center_connect_callback/0
%%   去掉 cluster_group / cluster_dynamic_group 分组
%% ---------------------------------------
-module(big_world_cli).
-behaviour(gen_server).

-export([info/1, start_link/0, stop/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-include("common.hrl").
-include("cluster.hrl").

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

stop() -> ok.

info(Msg) -> ?MODULE ! Msg.

init([]) ->
    ?ECHO_MODULE_START,
    ets:new(b_srv_id, [set, named_table, public, {keypos, 1}]),
    sys_env:set(is_link_big_world, false),
    erlang:send_after(60000, self(), init),
    {ok, #srv{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(init, State) ->
    case sys_env:get(start_finish) of
        undefined -> erlang:send_after(30000, self(), init);
        _ -> self() ! link
    end,
    {noreply, State};

handle_info(link, Srv0) ->
    ?DEBUG("big_world link!!"),
    Srv1 = #srv{
        id        = sys_lib:srv_id()
        , full_id  = sys_lib:srv_full_id()
        , type     = sys_env:get(server_type)
        , pid      = self()
        , platform = sys_env:get(platform)
        , node     = node()
        , cookie   = erlang:get_cookie()
        , ver      = sys_env:get(version)
        , group_id = sys_env:get(group_id)
        , is_main  = sys_env:get(is_main)
    },
    case Srv0#srv.group_id =/= Srv1#srv.group_id
         orelse Srv0#srv.is_main =/= Srv1#srv.is_main of
        true -> erlang:send_after(10000, self(), sync_self);
        _ -> skip
    end,
    CenterNode = big_world_lib:center_node(),
    CenterCookie = sys_env:get(cookie),
    case erlang:is_atom(CenterCookie)
         andalso CenterNode /= undefined andalso CenterCookie /= undefined
         andalso CenterNode /= '' andalso CenterCookie /= ''
    of
        true ->
            util:set_timer(link, ?LINK_CENTER_NOTE_INTERVAL, link),
            erlang:set_cookie(CenterNode, CenterCookie),
            case net_adm:ping(CenterNode) of
                pong ->
                    erlang:monitor_node(CenterNode, true),
                    erlang:send({big_world_srv, CenterNode}, {link, Srv1}),
                    {noreply, Srv1};
                pang ->
                    ?INFO("无法连接大世界Node:~w，Cookie:~w!",
                          [CenterNode, CenterCookie]),
                    {noreply, Srv0}
            end;
        false ->
            ?ERR("尚未配置大世界中央服"),
            {noreply, Srv0}
    end;

handle_info({center_ver, Ver}, State) ->
    ?INFO("接收到大世界服版本号:~s", [Ver]),
    sys_env:set(b_center_version, Ver),
    {noreply, State};

handle_info({ready, CenterVer}, State) ->
    sys_env:set(b_center_version, CenterVer),
    sys_env:set(is_link_big_world, true),
    util:unset_timer(link),
    ?INFO("连接大世界服[~w]成功: center_ver=~s",
          [big_world_lib:center_node(), CenterVer]),
    fire(center_connect),
    self() ! ping,
    {noreply, State};

handle_info({ready_cli, Srvs}, State) ->
    ?INFO("big_world ready_cli Srvs ~w", [Srvs]),
    [begin
         erlang:set_cookie(Node, sys_env:get(cookie)),
         [ets:insert(b_srv_id, {SubId, ID, Node}) || SubId <- FullId]
     end
     || #srv{id = ID, full_id = FullId, node = Node} <- Srvs],
    {noreply, State};

handle_info(sync_self, State) ->
    {noreply, State};

handle_info(ping, State) ->
    erlang:send({big_world_srv, big_world_lib:center_node()}, {ping, self()}),
    {noreply, State};

handle_info(reply_ping, State) ->
    util:set_timer(ping, ?PING_INTERVAL, ping),
    {noreply, State};

handle_info({nodedown, Node}, State) ->
    case Node == big_world_lib:center_node()
         andalso sys_env:get(is_link_big_world) =:= true of
        true ->
            self() ! link,
            sys_env:set(is_link_big_world, false),
            fire(center_disconnect),
            ?ELOG("本服与大世界服断开连接~w", [Node]);
        false -> ignore
    end,
    {noreply, State};

handle_info({srv_leave, Srv = #srv{full_id = FullId}}, State) ->
    ?DEBUG("big_world FullId ~w", [FullId]),
    [ets:delete(b_srv_id, SubId) || SubId <- FullId],
    {noreply, State};

handle_info(_Info, State) ->
    ?ERR("未知消息~w", [_Info]),
    {noreply, State}.

terminate(normal, _State) ->
    util:unset_all_timer(),
    ok;
terminate(Reason, _State) ->
    util:unset_all_timer(),
    ?ERR("~w", [Reason]).

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

fire(center_connect) ->
    big_world_lib:center_connect_callback(),
    ok;

fire(center_disconnect) ->
    ok.
