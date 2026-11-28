%%----------------------------------------------------
%% @doc 日志上报传输层
%%
%% 原实现：Thrift (compact+framed) 推官方 flume 服务器
%% 新实现：HTTP POST JSON 批量 → 本机 agenthost ingest 接口
%%
%% 保持与 log_proc.erl 的调用契约完全一致（log_proc 零修改）：
%%   init()            -> {ok, Client} | Else       Client 即上报 URL
%%   submit(C, Logs)   -> {C, {ok, 0}}              成功
%%   submit(Logs)      -> {C1, {ok, 0}}             重连后成功
%%   _Else / {error,closed}                          失败 → log_proc 落 dets 兜底
%%
%% 上报地址从 env.cfg 的 log_report_url 读取（节点模板渲染时注入），
%% 缺省指向本机 agenthost。每条日志注入 node_name/srv_id 便于多节点汇聚区分。
%%----------------------------------------------------
-module(log_flume).
-export([
        cfg/0
        ,init/0
        ,submit/2
        ,submit/1
        ,close/1
    ]).

-include("common.hrl").

%% 默认上报地址（本机 agenthost）
-define(DEF_REPORT_URL, "http://127.0.0.1:9090/api/logs/ingest").
%% HTTP 超时（毫秒）—— 快速失败，让 log_proc 的 dets 兜底接管
-define(HTTP_TIMEOUT, 5000).

%% @doc 读取上报配置
cfg() ->
    case sys_env:get(log_report_url) of
        undefined ->
            NodeName = case sys_env:get(node_name) of
                undefined -> atom_to_list(node());
                N -> atom_to_list(N)
            end,
            io:format("[log_flume] log_report_url 未配置，使用默认: ~s (node=~s)~n",
                      [?DEF_REPORT_URL, NodeName]),
            {ok, ?DEF_REPORT_URL};
        Url when is_list(Url) -> {ok, Url};
        Url when is_binary(Url) -> {ok, binary_to_list(Url)}
    end.

%% @doc 初始化（Client 即上报 URL 字符串）
init() ->
    {ok, _} = application:ensure_all_started(inets),
    case cfg() of
        {ok, Url} -> {ok, Url};
        Else -> Else
    end.

%% @doc 批量提交（Client = URL）
submit(Url, Logs) when is_list(Url), is_list(Logs), Logs =/= [] ->
    Body = encode_batch(Logs),
    case http_post(Url, Body) of
        ok    -> {Url, {ok, 0}};
        error -> {error, closed}
    end;
submit(Url, []) ->
    {Url, {ok, 0}}.

%% @doc 无 Client 提交（重连场景），契约：成功返回 {NewC, {ok,0}}
submit(Logs) ->
    case init() of
        {ok, C0} -> submit(C0, Logs);
        Else -> Else
    end.

%% @doc 关闭连接（HTTP 无连接状态，no-op）
close(_Client) ->
    ok.

%%%===================================================================
%%% 内部实现
%%%===================================================================

%% @doc 批量编码为 JSON 数组，并注入节点标识字段
encode_batch(Logs) ->
    Meta = node_meta(),
    List = [encode_one(Log, Meta) || Log <- Logs],
    Joined = unicode:characters_to_binary(lists:join(<<",">>, List)),
    <<"[", Joined/binary, "]">>.

%% @doc 节点标识（srv_id / node_name / zone_id），多节点日志汇聚时区分来源
node_meta() ->
    SrvId = case sys_env:get(server_id) of
        undefined -> <<"unknown">>;
        S when is_binary(S) -> S;
        S -> unicode:characters_to_binary(io_lib:format("~p", [S]))
    end,
    NodeName = unicode:characters_to_binary(atom_to_list(node())),
    ZoneId = case sys_env:get(zone_id) of
        undefined -> 0;
        Z when is_integer(Z) -> Z;
        Z when is_atom(Z) ->
            case catch list_to_integer(atom_to_list(Z)) of
                N when is_integer(N) -> N;
                _ -> 0
            end;
        _ -> 0
    end,
    [{<<"node_srv_id">>, SrvId},
     {<<"node_name">>, NodeName},
     {<<"node_zone_id">>, ZoneId}].

%% @doc 单条日志编码：沿用原有 JSON 结构，追加节点标识
%% @doc 单条日志编码：沿用原有 JSON 结构，追加节点标识
%% 用 map 合并后再编码，避免对 json:encode 输出做字符串手术
encode_one(Log, Meta) when is_map(Log) ->
    Merged = maps:merge(Log, maps:from_list(Meta)),
    json:encode({struct, maps:to_list(Merged)});
encode_one(Other, _Meta) ->
    json:encode(Other).

%% @doc HTTP POST（inets httpc）
http_post(Url, Body) ->
    try
        case httpc:request(post,
                {Url, [], "application/json", Body},
                [{timeout, ?HTTP_TIMEOUT}, {connect_timeout, 3000}],
                []) of
            {ok, {{_, 200, _}, _, _}} ->
                ok;
            {ok, {{_, Code, _}, _, _}} ->
                ?ERR("[log_flume] 上报失败 HTTP ~w: ~s", [Code, Url]),
                error;
            Else ->
                ?ERR("[log_flume] 上报失败: ~p -> ~s", [Else, Url]),
                error
        end
    catch
        _:Reason ->
            ?ERR("[log_flume] 上报异常: ~p -> ~s", [Reason, Url]),
            error
    end.

-include_lib("eunit/include/eunit.hrl").
-ifdef(TEST).
encode_test() ->
    A = #{
        "account_id" => <<"22">>,
        "chr_name" => <<"中文"/utf8>>,
        "header_type" => <<"logout">>
    },
    Out = encode_batch([A]),
    true = is_binary(Out),
    true = binary:match(Out, <<"logout">>) =/= nomatch,
    true = binary:match(Out, <<"node_srv_id">>) =/= nomatch,
    ok.
-endif.
