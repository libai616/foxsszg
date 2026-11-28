%% ---------------------------------------
%% 大世界服务端（跨服地图）
%% 依据 cluster_srv 还原 + big_world_srv.beam 反汇编校对
%% 差异：
%%   ETS 表名加 b_ 前缀：b_srv / b_srv_id / b_srv_ver / b_srv_id_ver
%%   比 cluster_srv 多一张 b_srv_id_ver 表
%% ---------------------------------------
-module(big_world_srv).
-behaviour(gen_server).

-export([start_link/0, stop/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-include("common.hrl").
-include("cluster.hrl").

-record(state, {ver}).

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

stop() -> ok.

other_srvs(Node, _Platform) ->
    [XSrv || XSrv = #srv{node = XNode} <- ets:tab2list(b_srv), XNode /= Node].

init([]) ->
    ?ECHO_MODULE_START,
    process_flag(trap_exit, true),
    net_kernel:monitor_nodes(true, [{node_type, all}]),
    ets:new(b_srv, [ordered_set, named_table, public, {keypos, #srv.id}]),
    ets:new(b_srv_id, [set, named_table, public, {keypos, 1}]),
    ets:new(b_srv_ver, [ordered_set, named_table, public, {keypos, #srv.id}]),
    ets:new(b_srv_id_ver, [set, named_table, public, {keypos, 1}]),
    {ok, #state{ver = sys_env:get(version)}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info({link, Srv = #srv{id = ID, full_id = FullId, node = Node,
                              group_id = GroupId, ver = Ver, pid = Pid,
                              platform = Platform}},
            State = #state{ver = Ver}) ->
    ets:delete(b_srv_ver, ID),
    case ets:lookup(b_srv, ID) of
        [Exist] ->
            %% 已存在：更新信息并广播变更
            ets:insert(b_srv, Srv),
            [ets:insert(b_srv_id, {SubId, ID, Node}) || SubId <- FullId],
            OtherSrvs = other_srvs(Node, Platform),
            erlang:send(Pid, {center_ver, Ver}),
            erlang:send(Pid, {ready_cli, OtherSrvs}),
            [erlang:send(XPid, {srv_leave, Exist})
             || #srv{pid = XPid} <- OtherSrvs],
            [erlang:send(XPid, {ready_cli, [Srv]}) || #srv{pid = XPid} <- OtherSrvs],
            ?INFO("大世界服务器[~s]信息变化:~w", [ID, GroupId]);
        [] ->
            %% 新接入
            ets:insert(b_srv, Srv),
            [ets:insert(b_srv_id, {SubId, ID, Node}) || SubId <- FullId],
            erlang:send(Pid, {ready, Ver}),
            OtherSrvs = other_srvs(Node, Platform),
            erlang:send(Pid, {ready_cli, OtherSrvs}),
            [erlang:send(XPid, {ready_cli, [Srv]}) || #srv{pid = XPid} <- OtherSrvs],
            ?INFO("大世界服务器[~s]~w接入成功~p", [ID, Node, Ver])
    end,
    {noreply, State};

handle_info({link, Srv = #srv{id = ID, node = Node, ver = Ver1,
                              group_id = GroupId, pid = Pid}},
            State = #state{ver = Ver2}) when GroupId > 0 ->
    ?INFO("节点[~w:~w]版本号与大世界服不一致:~s=/=~s", [ID, Node, Ver1, Ver2]),
    case ets:lookup(b_srv_ver, ID) of
        [Srv] -> skip;
        [OldSrv = #srv{group_id = GroupId0, ver = Ver0}] when Ver0 =/= Ver1 ->
            OtherSrvs0 = [S || S = #srv{ver = Ver3, group_id = GroupId3}
                                   <- ets:tab2list(b_srv_ver),
                               Ver0 =:= Ver3, GroupId0 =:= GroupId3, GroupId3 > 0],
            [erlang:send(XPid, {srv_leave, OldSrv}) || #srv{pid = XPid} <- OtherSrvs0],
            OtherSrvs = [S || S = #srv{ver = Ver3, group_id = GroupId3}
                                  <- ets:tab2list(b_srv_ver),
                              Ver1 =:= Ver3, GroupId =:= GroupId3, GroupId3 > 0],
            erlang:send(Pid, {ready_cli, OtherSrvs}),
            [erlang:send(XPid, {ready_cli, [Srv]}) || #srv{pid = XPid} <- OtherSrvs],
            ets:insert(b_srv_ver, Srv);
        _ ->
            OtherSrvs = [S || S = #srv{ver = Ver3, group_id = GroupId3}
                                  <- ets:tab2list(b_srv_ver),
                              Ver1 =:= Ver3, GroupId =:= GroupId3, GroupId3 > 0],
            erlang:send(Pid, {ready_cli, OtherSrvs}),
            [erlang:send(XPid, {ready_cli, [Srv]}) || #srv{pid = XPid} <- OtherSrvs],
            ets:insert(b_srv_ver, Srv)
    end,
    {noreply, State};

handle_info({link, #srv{id = ID, node = Node, ver = Ver1}},
            State = #state{ver = Ver2}) ->
    ?INFO("节点[~w:~w]版本号与大世界服不一致:~s=/=~s", [ID, Node, Ver1, Ver2]),
    {noreply, State};

handle_info({ping, Pid}, State) ->
    erlang:send(Pid, reply_ping),
    {noreply, State};

handle_info({nodeup, _Node}, State) ->
    {noreply, State};
handle_info({nodeup, _Node, _}, State) ->
    {noreply, State};

handle_info({nodedown, Node}, State) ->
    do_nodedown(Node),
    {noreply, State};
handle_info({nodedown, Node, _}, State) ->
    do_nodedown(Node),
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

do_nodedown(Node) ->
    case ets:match_object(b_srv, #srv{node = Node, _ = '_'}) of
        [] -> ignore;
        [Srv = #srv{id = ID, full_id = FullId} | _] ->
            ets:delete(b_srv, ID),
            send_to_all({srv_leave, Srv}),
            [ets:delete(b_srv_id, SubId) || SubId <- FullId],
            ?INFO("大世界服务器[~s]~w断开连接", [ID, Node])
    end,
    case ets:match_object(b_srv_ver, #srv{node = Node, _ = '_'}) of
        [] -> skip;
        [Srv1 = #srv{id = ID1, group_id = GroupId1, ver = Ver1}] ->
            ets:delete(b_srv_ver, ID1),
            [erlang:send(XPid, {srv_leave, Srv1})
             || #srv{pid = XPid, group_id = Group2, ver = Ver2}
                    <- ets:tab2list(b_srv_ver),
                GroupId1 =:= Group2, Ver1 =:= Ver2, Group2 > 0],
            ?INFO("大世界服务器[~s]~w断开连接", [ID1, Node])
    end,
    case ets:match_object(b_srv_id_ver, {'_', '_', Node}) of
        [] -> ok;
        Rows ->
            [ets:delete(b_srv_id_ver, element(1, R)) || R <- Rows],
            ok
    end.

send_to_all(Msg) ->
    AllSrv = ets:tab2list(b_srv),
    [erlang:send(XPid, Msg) || #srv{pid = XPid} <- AllSrv].
