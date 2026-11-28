%%----------------------------------------------------
% 公共工具 数据文件相关处理
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(gen_data_file).
-export([save/2, gen_cfg/2]).
-include("common.hrl").
-include("data_config.hrl").

%% @doc 生成cfg配置数据文件
gen_cfg(Name, Options0) ->
    Options = gen_data_lib:init_opts(Options0),
    io:setopts([{encoding, gen_data_lib:get_opts(Options, encoding, unicode)}]),
    TempFile = "./tpl/cfg.erl",
    Vars = [{name, Name}],
    save_file(TempFile, Vars, "", undefined, undefined, "./cfg/", ?DEF_PATH, lists:concat([Name, ".erl"])).

%% @doc 数据保存
-spec save(#data_cfg{}, list()) -> ok.
save(DataCfg, SheetDatas) ->
    case gen_data_lib:get_opts(mod, all) of
        erl ->
            save_hrl_file(DataCfg, SheetDatas),
            save_erl_file(DataCfg, SheetDatas);
        cli ->
            save_lua_file(DataCfg, SheetDatas);
        _ ->
            save_hrl_file(DataCfg, SheetDatas),
            save_erl_file(DataCfg, SheetDatas),
            save_lua_file(DataCfg, SheetDatas),
            save_php_file(DataCfg, SheetDatas)
    end.

%% 获取label
label(T) when is_tuple(T) -> element(1, T);
label(Label) -> Label.

%% 方法执行
exec_fun(Mod, Fun, Args) ->
    try
        erlang:apply(Mod, Fun, Args)
    catch
        T:X ->
            [_,_ | A] = Args,
            ?P("执行方法[~w:~w:~w]出错:~w:~w:~w", [Mod, Fun, A, T, X, erlang:get_stacktrace()]),
            exit(kill)
    end.


%% 数据生成调
do_callback(DataCfg, SheetDatas, CallBack) ->
    F = fun({_Label, SubCallBack}) when is_list(SubCallBack) ->
            %% 分组回调（如 {item_data1, [{unit, cb_fun_lua, handle, ...}]}）不产出独立 label，
            %% 原产物中亦无对应数据，跳过。
            skip;
        ({Label, Mod, Fun, Args}) ->
            {Label, element(1,Args), exec_fun(Mod, Fun, [DataCfg, SheetDatas, label(Label), Args])};
        ({Label, Mod, Fun, Args, ValidFun}) when is_function(ValidFun) -> %% 过滤行
            NewSheetDatas = [{SheetName, Cols, [Row || Row <- Rows, ValidFun(SheetName, Row) =:= true]} || {SheetName, Cols, Rows} <- SheetDatas],
            ResStr = exec_fun(Mod, Fun, [DataCfg, NewSheetDatas, Label, Args]),
            {Label, element(1,Args), ResStr};
        ({Label, Keys, Mod, Fun, Args}) when is_list(Keys) ->
            [put(Key, Val) || {Key, Val} <- Keys], %% 定义局部变量
            ResStr = exec_fun(Mod, Fun, [DataCfg, SheetDatas, label(Label), Args]),
            [erase(Key) || {Key, _Val} <- Keys], %% 注销局部变量
            {Label, element(1,Args), ResStr};
        ({Label, FunLabel, Mod, Fun, Args}) ->
            {Label, element(1,Args), exec_fun(Mod, Fun, [DataCfg, SheetDatas, FunLabel, Args])};
        ({Label, FunLabel, Keys, Mod, Fun, Args}) ->
            [put(Key, Val) || {Key, Val} <- Keys], %% 定义局部变量
            ResStr = exec_fun(Mod, Fun, [DataCfg, SheetDatas, FunLabel, Args]),
            [erase(Key) || {Key, _Val} <- Keys], %% 注销局部变量
            {Label, element(1,Args), ResStr};
        ({Label, FunLabel, Keys, Mod, Fun, Args, ValidFun}) -> %% 过滤行
            NewSheetDatas = [{SheetName, Cols, [Row || Row <- Rows, ValidFun(SheetName, Row) =:= true]} || {SheetName, Cols, Rows} <- SheetDatas],
            [put(Key, Val) || {Key, Val} <- Keys], %% 定义局部变量
            ResStr = exec_fun(Mod, Fun, [DataCfg, NewSheetDatas, FunLabel, Args]),
            [erase(Key) || {Key, _Val} <- Keys], %% 注销局部变量
            {Label, element(1,Args), ResStr}
    end,
    erlang:garbage_collect(self()),
    [R || R <- lists:map(F, CallBack), R =/= skip].

%% 保存文件
save_file(TempFile, Vars, Head, CFun, OptPath, FilePath, DefPath, FileName) ->
    erlang:garbage_collect(self()),
    Ret =
    case filelib:is_file(TempFile) of
        true -> util:template(TempFile, Vars);
        _ -> CFun()
    end,
    erlang:garbage_collect(self()),
    case Ret of
        {error, Reason} ->
            ?P(error, ">error 解析模板[~ts]时发生异常: ~w~n", [TempFile, Reason]),
            false;
        Tpl ->
            File =
            case filelib:is_dir(gen_data_lib:get_opts(OptPath, FilePath)) andalso get(error) =/= true of
                true -> lists:concat([gen_data_lib:get_opts(OptPath, FilePath), FileName]);
                _ -> lists:concat([DefPath, FileName])
            end,
            UnicodeList = unicode:characters_to_list(list_to_binary(Tpl)),
            util:make_dir(DefPath),
            Tpl1 = lists:concat([Head, "\n", UnicodeList]),
            case file:write_file(File, unicode:characters_to_binary(Tpl1)) of
                ok -> ?P(info, "> 已生成文件: ~ts~n", [File]), true;
                Err -> ?P(error, ">error 生成文件[~ts]时发生异常: ~w~n", [File, Err]), false
            end
    end.

%% 生成服务器端hrl数据
save_hrl_file(DataCfg = #data_cfg{name = Name, source = Source, desc = Desc, callback_hrl = CallBack = [_ | _]}, SheetDatas) ->
    FunVars = do_callback(DataCfg, SheetDatas, CallBack),
    Vars = [
        {desc, binary_to_list(unicode:characters_to_binary(Desc))}
        ,{name, Name} | [{label(K),V} || {K,_,V} <- FunVars]],
    TempFile = ?S("./tpl/~ts.hrl", [Name]),
    CFun = fun() ->
            F2 = fun({K,_,_}) when is_atom(K) -> {true, ?S("{{~w}}",[K])};
                ({{_K,DefV},_,_}) -> {true, util:to_list(DefV)};
                ({{K,Pv,Nv},_,_}) -> {true, ?S("~s\n{{~w}}\n~s",[util:to_list(Pv), K, util:to_list(Nv)])}
            end,
            Str = lists:concat(["%% {{desc}}\n%%----------------------------------------------------\n\n", string:join(lists:filtermap(F2,FunVars), "\n\n")]),
            V = [{lists:concat(["{{", K, "}}"]), util:to_list(V)} || {K, V} <- Vars],
            util:template_replace(unicode:characters_to_list(Str), V)
    end,
    Head = lists:concat(["%%----------------------------------------------------\n%% 此文件由数据工具生成 ", Source]),
    save_file(TempFile, Vars, Head, CFun, inc_path, ?SRV_INC_PATH, ?DEF_PATH, lists:concat([Name, ".hrl"]));
save_hrl_file(_DataCfg, _SheetDatas) ->
    ok.

%% 生成服务器端数据
save_erl_file(DataCfg = #data_cfg{name = Name, source = Source, inc = Inc0, desc = Desc, callback = CallBack = [_ | _], target = ErlFile, valid_file = ValidFile}, SheetDatas) when ErlFile =/= "" ->
    FunVars = do_callback(DataCfg, SheetDatas, CallBack),
    Inc = case lists:member("common.hrl", Inc0) of
              true -> Inc0;
              _ -> ["common.hrl" | Inc0]
          end,
    Vars = [
        {desc, binary_to_list(unicode:characters_to_binary(Desc))}
        ,{inc, [?S("-include(\"~s\").\n", [X]) || X <- Inc]}
        ,{name, Name} | [{label(K),V} || {K,_,V} <- FunVars]],
    TempFile = ?S("./tpl/~ts.erl", [Name]),
    CFun = fun() ->
            F1 = fun({{_K,null},_,_}) -> false;
                ({K,get_max,_}) -> {true, ?S("~w/0",[K])};
                ({{K,_},_,_}) -> {true, ?S("~w/1", [K])};
                ({{K,N,_},_,_}) when N < 0 -> {true, ?S("~w/~w", [K,abs(N)])};
                ({{K,N,_},_,_}) -> {true, ?S("~w/~w", [K,N])};
                ({K,list,_}) -> {true, ?S("~w/0", [K])};
                ({K,tuple_list,_}) -> {true, ?S("~w/0", [K])};
                ({K,record_list,_}) -> {true, ?S("~w/0", [K])};
                ({K,_,_}) -> {true, ?S("~w/1", [K])}
            end,
            F2 = fun({{K,null},_,_}) -> {true, ?S("{{~w}}\n",[K])};
                ({{K,_N,def},_,_}) -> {true, ?S("{{~w}}",[K])};
                ({{K,DefV},_,_}) -> {true, ?S("{{~w}}\n~w(_)->~ts.",[K,K,util:to_list(DefV)])};
                ({{_K,N,DefV},_,_}) when N < 0 -> {true, util:to_list(DefV)};
                ({{K,_N,DefV},_,_}) -> {true, ?S("{{~w}}\n~ts",[K,util:to_list(DefV)])};
                ({K,get_max,_}) -> {true, ?S("~w()->{{~w}}.",[K,K])};
                ({K,list,_}) -> {true, ?S("~w()->[{{~w}}].",[K,K])};
                ({K,tuple_list,_}) -> {true, ?S("~w()->[{{~w}}].",[K,K])};
                ({K,record_list,_}) -> {true, ?S("~w()->[{{~w}}].",[K,K])};
                ({K,tuple_type,_}) -> {true, ?S("{{~w}}\n~w(_)->[].",[K,K])};
                ({K,record_type,_}) -> {true, ?S("{{~w}}\n~w(_)->[].",[K,K])};
                ({K,_,_}) -> {true, ?S("{{~w}}\n~w(_Info)-> ?ERR(\"~w_data_not_exist===>~s\", [_Info]), undefined.",[K,K,K,"~w"])}
            end,
            Str = lists:concat(["%% {{desc}}\n%%----------------------------------------------------\n-module({{name}}).\n-export([\n\t",string:join(lists:filtermap(F1,FunVars), ",\n\t"),"\n]).\n{{inc}}\n", string:join(lists:filtermap(F2,FunVars), "\n\n")]),
            V = [{lists:concat(["{{", K, "}}"]), util:to_list(V)} || {K, V} <- Vars],
            util:template_replace(unicode:characters_to_list(Str), V)
    end,
    Head = lists:concat(["%%----------------------------------------------------\n%% 此文件由数据工具生成 ", Source]),
    case save_file(TempFile, Vars, Head, CFun, srv_path, ?SRV_PATH, ?DEF_PATH, ErlFile) of
        true when ValidFile =/= false ->
            Tpl2 = exec_fun(cb_fun, handle, [DataCfg, SheetDatas, do, {get_tuple, ValidFile, 1, {val, "true"}}]),
            Tpl3 = lists:concat(["-module(", Name, "_valid).\n-export([do/1]).\n", Tpl2, "\ndo(I) when is_list(I) -> do(list_to_integer(I));\ndo(I) when is_binary(I) -> do(list_to_integer(binary_to_list(I)));\ndo(_) -> false."]),
            file:write_file(?S("./valid_file/~ts_valid.erl", [Name]), Tpl3);
        _ -> false
    end;
save_erl_file(_DataCfg, _SheetDatas) ->
    ok.

%% 生成客户端lua数据文件
save_lua_file(DataCfg = #data_cfg{lua_name = LuaName, desc = Desc, source = Source, callback_cli = CallBack = [_ | _]}, SheetDatas) ->
    DataL0 = do_callback(DataCfg, SheetDatas, CallBack),
    DataL = [{K,V} || {K,_,V} <- DataL0],
    Vars = [
        {module, cb_fun_lua:to_lua_module(LuaName)}
        | DataL],
    TempFile = ?S("./tpl/~ts.lua", [LuaName]),
    CFun = fun() ->
            Str = "Config = Config or {} \nConfig.{{module}} = Config.{{module}} or {}\n\n" ++
            string:join([?S("{{~w}}", [Label]) || {Label, _} <- DataL], "\n\n"),
            V = [{lists:concat(["{{", K, "}}"]), util:to_list(V)} || {K, V} <- Vars],
            util:template_replace(unicode:characters_to_list(Str), V)
    end,
    Head = lists:concat(["----------------------------------------------------\n-- 此文件由数据工具生成\n-- ", Desc, "--", Source, "\n--------------------------------------\n"]),
    LuaFile = ?S("~ts.lua", [LuaName]),
    save_file(TempFile, Vars, Head, CFun, cli_path, ?CLI_PATH, ?DEF_PATH, LuaFile);
save_lua_file(_DataCfg, _SheetDatas) ->
    ok.

%% 生成PHP配置数据文件
save_php_file(DataCfg = #data_cfg{callback_php = CallBack}, SheetDatas) ->
    save_php_file(CallBack, DataCfg, SheetDatas).
save_php_file([Item | T], DataCfg, SheetDatas) ->
    {TempFile, NewItem} = case Item of
        {TempFile1, Item1} -> {TempFile1, Item1};
        _ -> {false, Item}
    end,
    {PhpFile, Str} = case NewItem of
        {PhpFile1, Mod, Fun, Args} ->
            {PhpFile1, Mod:Fun(DataCfg, SheetDatas, Args)};
        {PhpFile1, Mod, Fun, Args, Sheets} ->
            NewSheetDatas = [{SheetName, Cols, Rows} || {SheetName, Cols, Rows} <- SheetDatas, (Sheets =:= all orelse lists:member(SheetName, Sheets))],
            {PhpFile1, Mod:Fun(DataCfg, NewSheetDatas, Args)};
        {PhpFile1, Mod, Fun, Args, Sheets, ValidFun} ->
            NewSheetDatas = [{SheetName, Cols, [Row || Row <- Rows, ValidFun(SheetName, Row) =:= true]} || {SheetName, Cols, Rows} <- SheetDatas, (Sheets =:= all orelse lists:member(SheetName, Sheets))],
            {PhpFile1, Mod:Fun(DataCfg, NewSheetDatas, Args)}
    end,
    File = case filelib:is_dir(gen_data_lib:get_opts(php_path, ?PHP_PATH)) andalso get(error) =/= true of
        true -> lists:concat([gen_data_lib:get_opts(php_path, ?PHP_PATH), PhpFile]);
        _ -> lists:concat([?DEF_PATH, PhpFile])
    end,
    NewStr = case TempFile of
        false -> Str;
        true -> util:template(?S("./tpl/~ts", [PhpFile]), [{data, Str}]);
        _ -> util:template(?S("./tpl/~ts", [TempFile]), [{data, Str}])
    end,
    util:make_dir(?DEF_PATH),
    case file:write_file(File, unicode:characters_to_binary(NewStr)) of
        ok -> ?P("> 已生成文件: ~ts~n", [File]);
        Err1 -> ?P(error, ">error 生成文件[~ts]时发生异常: ~w~n", [PhpFile, Err1])
    end,
    save_php_file(T, DataCfg, SheetDatas);
save_php_file(_, _DataCfg, _SheetDatas) ->
    ok.
