%%----------------------------------------------------
%% TCP Acceptor
%% 
%% @author yeahoo2000@gmail.com
%% @end
%%----------------------------------------------------
-module(sys_acceptor).

-behaviour(gen_server).
-export([start_link/1]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-include("common.hrl").

%% flash跨域策略文件内容
-define(FL_POLICY_FILE,         <<"<cross-domain-policy><allow-access-from domain='*' to-ports='*' /></cross-domain-policy>">>).

%% 监控服务器握手消息
-define(CLIENT_MONITOR,     <<"monitor_client---------">>).
%% WEB端通讯消息
-define(WEB_CONN,           <<"web_conn---------------">>).
%% 测试器握手消息
-define(CLIENT_TESTER,      <<"tester_client----------">>).
%% 游戏客户端握手消息
-define(CLIENT_GAME,        <<"game_client------------">>).
%% flash策略文件请求
-define(CLIENT_FL_POLICY_REQ,   <<"<policy-file-request/>\0">>).

%% 连接握手超时在DEBUG模式为2分钟，正常是10秒
-ifdef(debug).
-define(TIMEOUT_HANDSHAKE, 120000).
-else.
-define(TIMEOUT_HANDSHAKE, 10000).
-endif.

%%----------------------------------------------------
%% 对外接口
%%----------------------------------------------------

%% @doc 启动acceptor
-spec start_link(port()) -> ignore | {ok, pid()} | {error, term()}.
start_link(LSock) ->
    gen_server:start_link(?MODULE, [LSock], []).

%%----------------------------------------------------
%% 内部处理
%%----------------------------------------------------

init([LSock]) ->
    ?INFO("[~w] 已启动...", [?MODULE]),
	self() ! loop,
    {ok, {LSock}}.

handle_call(_Request, _From, State) ->
    {noreply, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(loop, State = {LSock}) ->
    case gen_tcp:accept(LSock) of
        {ok, Socket} ->
            %% OTP 27: controlling_process 必须由 socket 的 owner（本 acceptor 进程）调用。
            %% 先 spawn 处理进程，把 socket 所有权直接转给它，再由它执行握手。
            Pid = spawn(fun() ->
                            receive
                                {go, S} ->
                                    %% 执行握手 + 建连接；之后【保持存活】直到
                                    %% sys_conn 彻底接管 socket，否则 socket 会随
                                    %% 本进程退出而关闭（OTP 27 controlling_process
                                    %% 转移不是原子的，本进程仍是未完成 recv 的 owner）。
                                    case accept(S) of
                                        {conn, ConnPid} ->
                                            hold_socket_until_handoff(ConnPid);
                                        _ ->
                                            ok
                                    end
                            after 10000 ->
                                catch gen_tcp:close(Socket)
                            end
                        end),
            case gen_tcp:controlling_process(Socket, Pid) of
                ok -> Pid ! {go, Socket};
                _Err ->
                    ?ERR("[acceptor] controlling_process 失败: ~w", [_Err]),
                    catch gen_tcp:close(Socket),
                    exit(Pid, kill)
            end;
        {error, closed} ->
            ?DEBUG("连接关闭{error, closed}"),
            ignore;
        {error, Reason} ->
            ?ERR("接受socket连接时发生了未预料的错误:~w", [Reason])
    end,
    self() ! loop, %% 继续等待下一个
    {noreply, State};

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%%----------------------------------------------------
%% 私有函数
%%----------------------------------------------------

%% 接受一个连接
accept(Socket) ->
    case gen_tcp:recv(Socket, 23, ?TIMEOUT_HANDSHAKE) of
        {ok, ?CLIENT_FL_POLICY_REQ} ->
            gen_tcp:send(Socket, ?FL_POLICY_FILE),
            gen_tcp:close(Socket);

        {ok, ?WEB_CONN} ->
            web_conn:start(Socket);

        {ok, ?CLIENT_MONITOR} ->
            create_conn(monitor, 4, Socket);

        {ok, ?CLIENT_GAME} ->
            create_conn(game, 4, Socket);

        {ok, ?CLIENT_TESTER} ->
            create_conn(tester, 4, Socket);

        {error, closed} ->
            ?DEBUG("连接关闭{error, closed}"),
            gen_tcp:close(Socket);

        {error, timeout} ->
            ?DEBUG("建立连接失败:~w", [{error, timeout}]);

        _Else ->
            ?ERR("建立连接失败:~w", [_Else]),
            gen_tcp:close(Socket)
    end.

%% 创建连接进程
create_conn(ClientType, _Packet, Socket) ->
    try
        {ok, {Ip, Port}} = inet:peername(Socket),
        %% ok = inet:setopts(Socket, [{packet, Packet}]),
        {ok, Pid} = sys_conn:create(ClientType, Socket, Ip, Port),
        R = gen_tcp:controlling_process(Socket, Pid),
        case R of
            ok -> {conn, Pid};
            _ -> catch gen_tcp:close(Socket), closed
        end
    catch
        T:X:St ->
            ?ERR("[acceptor] 建立连接失败[~w : ~w] stack=~w", [T, X, St]),
            catch gen_tcp:close(Socket),
            closed
    end.

%% 在 sys_conn 完全接管 socket 前保持本进程存活。
%% OTP 27 下 controlling_process 转移后，若 owner 进程立即退出，
%% 内核会关闭该 socket，导致 sys_conn 收到 {error, closed} 而立即结束。
hold_socket_until_handoff(ConnPid) ->
    hold_loop(ConnPid, 20).

hold_loop(_ConnPid, 0) ->
    ok;
hold_loop(ConnPid, N) ->
    case is_process_alive(ConnPid) of
        true ->
            timer:sleep(200),
            hold_loop(ConnPid, N - 1);
        false ->
            ok
    end.
