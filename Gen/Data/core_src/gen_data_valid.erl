%%----------------------------------------------------
% 公共工具 数据校验处理
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(gen_data_valid).
-export([valid_cell/1, valid/2, check_term/2]).
-include("common.hrl").
-include("data_config.hrl").

%% 列校验
valid_cell(#f_column{name = _Name, col_pos = CellPos, valid_list = [Fun | _], cell_val = Text}) when is_function(Fun) ->
    case Fun(Text) of
        true -> ok;
        _Err ->
             ?P(error, ">error 第[~w]行第[~w:~ts]列数据内容[~ts]不符合规则[fun] ~w ~n", [get(row_idx), CellPos, _Name, Text, _Err]),
             put(error, true)
     end;
valid_cell(#f_column{name = _Name, col_pos = CellPos, valid_list = [{match, Match} | _], cell_val = Text}) ->
    case re:run(Text, Match, [{capture, none}, caseless, unicode]) of
        match -> ok;
        _Err ->
             ?P(error, ">error 第[~w]行第[~w:~ts]列数据内容[~ts]不符合规则[~ts] ~w ~n", [get(row_idx), CellPos, _Name, Text, Match, _Err]),
             put(error, true)
     end;
valid_cell(#f_column{name = _Name, col_pos = CellPos, valid_list = [item | ValidList], val = Text}) ->
    case filelib:is_file("./ebin/item_data_valid.beam") of
        true ->
            Flag = lists:member(Text, ValidList),
            case item_data_valid:do(Text) of
                false when Flag =:= false ->
                    ?P(error, ">error 第[~w]行第[~w:~ts]列数据内容[~ts]不符合规则,要求为物品基础ID~n", [get(row_idx), CellPos, _Name, Text]),
                    put(error, true);
                _ -> ok
            end;
        _ ->
            ok
     end;
valid_cell(_F) ->
    ok.

%% @doc 数据校验解析
valid(F = #f_column{primary = true, name = N, desc = Desc}, []) ->
    ?P(error, ">error 第[~w]行的主键字段[~w:~ts]的空值无效~n", [get(row_idx), N, Desc]),
    put(error, true),
    F#f_column{val = "Error_value", val_cli = <<>>};
valid(F = #f_column{is_null = false, name = N, desc = Desc}, []) ->
    ?P(error, ">error 第[~w]行的字段[~w:~ts]不允许空值~n", [get(row_idx), N, Desc]),
    put(error, true),
    F#f_column{val = "Error_value", val_cli = <<>>};
%% valid(F = #f_column{type = kv, name = N, desc = Desc, def_cli_val = undefined}, []) ->
%%    ?P("> 第[~w]行的字段[~w:~ts]的键值对不允许空值~n", [get(row_idx), N, Desc]),
%%    F#f_column{val = "Error_value", val_cli = <<>>};
valid(F = #f_column{type = func, type_func = Fun, name = N, desc = Desc}, Lines) ->
    case Fun of
        {Mod, FunName} ->
            Mod:FunName(F, Lines);
        _ when is_function(Fun) ->
            Fun(F, Lines);
        _ ->
            put(error, true),
            ?P(error, ">error 第[~w]行的字段[~w:~ts]没有设置处理方法type_func=~w~n", [get(row_idx), N, Desc, Fun]),
            F#f_column{val = "undefined", val_cli = "nil"}
    end;
valid(F = #f_column{type = Type, def_cli_val = DefCliVal, val = Val, val_cli = ValCli}, []) ->
    NewVal = case Val of
        undefined -> val_not_exist;
        _ -> Val
    end,
    NewValCli = case ValCli of
        undefined when DefCliVal =/= undefined -> DefCliVal;
        undefined when Type =:= int -> 0;
        undefined when Type =:= float -> 0;
        undefined when Type =:= nstr -> 0;
        undefined when Type =:= kv -> 0;
        undefined -> <<>>;
        _ -> ValCli
    end,
    F#f_column{val = NewVal, val_cli = NewValCli};
valid(F = #f_column{type = int, name = N, min = Min, max = Max, desc = Desc}, [Val]) ->
    {V, VCli} = case catch list_to_integer(Val) of
        V1 when V1 >= Min andalso V1 =< Max ->
            {Val, V1};
        _ ->
            ?P(error, ">error 第[~w]行的字段[~w:~ts]的值[~ts]无效~n", [get(row_idx), N, Desc, Val]),
            put(error, true),
            {"Error_value", 0}
    end,
    F#f_column{val = V, val_cli = VCli};
valid(F = #f_column{type = float, name = _N, min = Min, max = Max, desc = _Desc}, [Val]) ->
    case catch list_to_float(Val) of
        V1 when V1 >= Min andalso V1 =< Max ->
            F#f_column{val = Val, val_cli = V1};
        _ ->
            valid(F#f_column{type = int}, [Val])
    end;
valid(F = #f_column{type = nstr, name = N, min = Min, max = Max, desc = Desc}, Lines) ->
    [IStr | _] = string:tokens(lists:concat(Lines), ":"),
    {V, VCli} = case catch list_to_integer(IStr) of
        V1 when V1 >= Min andalso V1 =< Max ->
            {IStr, V1};
        _ ->
            ?P(error, ">error 第[~w]行的字段[~w:~ts]的值[~ts]无效~n", [get(row_idx), N, Desc, IStr]),
            put(error, true),
            {"Error_value", 0}
    end,
    F#f_column{val = V, val_cli = VCli};
valid(F = #f_column{type = str, min = 0, add_list_sign = false}, []) ->
    F#f_column{val = "", val_cli = <<>>};
valid(F = #f_column{type = str, min = 0}, []) ->
    F#f_column{val = "\"\"", val_cli = <<>>};
valid(F = #f_column{type = str, name = N, desc = Desc, min = Min, max = Max, add_list_sign = Sign, convert = Convert, replace = Replace}, Lines) ->
    Val0 = string:join(Lines, "\n"),
    Val = val_replace(Replace, Val0),
    V = case catch length(Val) of
        L when L >= Min andalso L =< Max ->
            Val;
        _ ->
            ?P(error, ">error 第[~w]行的字段[~w:~ts]的值[~ts]无效~n", [get(row_idx), N, Desc, Val]),
            put(error, true),
            "Error_value"
    end,
    case Sign of
        false -> F#f_column{val = lists:concat([V]), val_cli = V};
        _ ->
            case [1 || Ch <- unicode:characters_to_list(list_to_binary(V)), Ch > 255, Convert =/= false] of
                [] -> F#f_column{val = lists:concat(["\"", V, "\""]), val_cli = V};
                _ -> F#f_column{val = lists:concat(["?T(\"", V, "\")"]), val_cli = V}
            end
    end;
valid(F = #f_column{type = func, fields = Func}, Lines) ->
    case Func of
        {Mod, Fun} -> Mod:Fun(F, Lines);
        _ -> Func(F, Lines)
    end;
valid(F = #f_column{type =term, min = 0, add_list_sign = true}, []) ->
    F#f_column{val = "[]", val_cli = "{}"};
valid(F = #f_column{type = term, min = 0}, []) ->
    F#f_column{val = "undefined", val_cli = "nil"};
valid(F = #f_column{type = term, name = N, replace = Replace, desc = Desc, min = Min, max = Max, add_list_sign = AddListSign, valid_list = ValidList}, Lines) ->
    Val0 = string:join(Lines, "\n"),
    Val = val_replace(Replace, Val0),
    V = case catch length(Val) of
        L when L >= Min andalso L =< Max ->
            NewVal = case AddListSign of true -> lists:concat(["[", Val, "]"]); _ -> Val end,
            case ValidList =:= false of
                true -> NewVal;
                false ->
                    NVal = case NewVal of [$[ | _] -> NewVal; [${ | _] -> NewVal; _ -> lists:concat(["[", NewVal, "]"]) end,
                    case util:string_to_term(NVal) of
                        {ok, Term} ->
                            case check_term(Term, ValidList) of
                                true ->
                                    NewVal;
                                _ ->
                                    ?P(error, ">error 第[~w]行的字段[~w:~ts]的值[~ts]无效 要求为:~w ~n", [get(row_idx), N, Desc, Val, ValidList]),
                                    put(error, true),
                                    "Error_value"
                            end;
                        _ ->
                            ?P(error, ">error 第[~w]行的字段[~w:~ts]的值[~ts]无效~n", [get(row_idx), N, Desc, list_to_binary(Val)]),
                            put(error, true),
                            "Error_value"
                    end
            end;
        _ ->
            ?P(error, ">error 第[~w]行的字段[~w:~ts]的值[~ts]无效~n", [get(row_idx), N, Desc, list_to_binary(Val)]),
            put(error, true),
            "Error_value"
    end,
    CliV0 = util:replace(Val, "[", "{"),
    CliV = util:replace(CliV0, "]", "}"),
    F#f_column{val = V, val_cli = CliV};
valid(F = #f_column{type = bstr, min = 0}, []) ->
    F#f_column{val = "<<>>", val_cli = <<>>};
valid(F = #f_column{type = bstr, name = N, desc = Desc, min = Min, max = Max, convert = Convert}, Lines) ->
    Val = string:join(Lines, "\n"),
    V = case catch length(Val) of
        L when L >= Min andalso L =< Max ->
            Val;
        _ ->
            ?P(error, ">error 第[~w]行的字段[~w:~ts]的值[~ts]无效~n", [get(row_idx), N, Desc, Val]),
            put(error, true),
            "Error_value"
    end,
    case [1 || Ch <- unicode:characters_to_list(list_to_binary(V)), Ch > 255, Convert =/= false] of
        [] -> F#f_column{val = lists:concat(["<<\"", V, "\">>"]), val_cli = Val};
        _ -> F#f_column{val = lists:concat(["?T(\"", V, "\")"]), val_cli = Val}
    end;
valid(F = #f_column{type = tuple}, []) ->
    F#f_column{val = "[]", val_cli = ""};
valid(F = #f_column{type = tuple, add_list_sign = false, spilt_line = SpiltLine}, Lines) ->
    NewLines = lists:concat([string:tokens(Line, SpiltLine) || Line <- Lines]),
    {V1, V2} = do_lines(NewLines, F, [], []),
    F#f_column{val = V1, val_cli = V2};
valid(F = #f_column{type = tuple, spilt_line = SpiltLine}, Lines) ->
    NewLines = lists:concat([string:tokens(Line, SpiltLine) || Line <- Lines]),
    {V1, V2} = do_lines(NewLines, F, [], []),
    F#f_column{val = lists:concat(["[", V1, "]"]), val_cli = V2};
valid(F = #f_column{type = single}, []) ->
    F#f_column{val = "[]", val_cli = ""};
valid(F = #f_column{type = single, add_list_sign = false, spilt_line = SpiltLine}, Lines) ->
    NewLines = lists:concat([string:tokens(Line, SpiltLine) || Line <- Lines]),
    {V1, V2} = do_lines(NewLines, F, [], []),
    F#f_column{val = V1, val_cli = V2};
valid(F = #f_column{type = single, spilt_line = SpiltLine}, Lines) ->
    NewLines = lists:concat([string:tokens(Line, SpiltLine) || Line <- Lines]),
    {V1, V2} = do_lines(NewLines, F, [], []),
    F#f_column{val = lists:concat(["[", V1, "]"]), val_cli = V2};
valid(F = #f_column{type = list}, []) ->
    F#f_column{val = "[]", val_cli = ""};
valid(F = #f_column{type = list, spilt_line = SpiltLine}, Lines) ->
    NewLines = lists:concat([string:tokens(Line, SpiltLine) || Line <- Lines]),
    {V1, V2} = do_lines(NewLines, F, [], []),
    F#f_column{val = lists:concat(["[", V1, "]"]), val_cli = V2};
valid(F = #f_column{type = rec}, []) ->
    F#f_column{val = "[]", val_cli = ""};
valid(F = #f_column{type = rec, add_list_sign = false, spilt_line = SpiltLine}, Lines) ->
    NewLines = lists:concat([string:tokens(Line, SpiltLine) || Line <- Lines]),
    {V1, V2} = do_lines(NewLines, F, [], []),
    F#f_column{val = V1, val_cli = V2};
valid(F = #f_column{type = rec, spilt_line = SpiltLine}, Lines) ->
    NewLines = lists:concat([string:tokens(Line, SpiltLine) || Line <- Lines]),
    {V1, V2} = do_lines(NewLines, F, [], []),
    F#f_column{val = lists:concat(["[", V1, "]"]), val_cli = V2};
valid(F = #f_column{type = atom}, [Val]) ->
    F#f_column{val = Val, val_cli = Val};
valid(F = #f_column{type = kv, name = N, desc = Desc, kv_type = KVType}, Lines) ->
    RawVal = lists:concat(Lines),
    Val = unicode:characters_to_list(list_to_binary(RawVal)),
    Kvs = gen_data_lib:kv(KVType),
    {Vs,Vc} = case lists:keyfind(Val, 1, Kvs) of
        false ->
            ?P(error, ">error 第[~w]行字段[~w:~ts]的值[~ts]无效，不在有效范围[~ts]~n", [get(row_idx), N, Desc, Val, string:join([util:to_list(Key) || {Key, _} <- Kvs], ",")]),
            put(error, true),
            {RawVal, RawVal};
        {_K, V1, V2} ->
            {V1, V2};
        {_K, V} ->
            {V, V}
    end,
    F#f_column{val = Vs, val_cli = Vc};
valid(F, Lines) ->
    ?P(error, ">error 第[~w]行[~w:~ts]列出现了无法识别的数据: ~w~n[~ts]~n", [get(row_idx), get(col_name), get(col_desc), F, Lines]),
    put(error, true),
    F#f_column{val = "Error_value", val_cli = <<>>}.

%% 处理子项数据行
do_lines([], #f_column{type = single}, L1, L2) ->
    {string:join(lists:reverse(L1), ", "), string:join(lists:reverse(L2), ",")};
do_lines([], _F, L1, L2) ->
    {string:join(lists:reverse(L1), ", "), string:join(lists:reverse(L2), ",")};
do_lines([H | T], F = #f_column{type = Type, rec = Rec, fields = Fields, spilt_str = SpiltStr, is_cli_kv = IsCliKv, ext_valid = ExtValid}, L1, L2) ->
    Items = str_tokens(H, SpiltStr),
    Items0 = do_items(Items, Fields, []),
    ServItems = [F1 || F1 = #f_column{mod = Mod} <- Items0, (Mod =:= all orelse Mod =:= server)],
    CliItems = [F1 || F1 = #f_column{mod = Mod} <- Items0, (Mod =:= all orelse Mod =:= client)],
    I1 = case Type of
        single -> %%
            string:join([V || #f_column{val = V} <- ServItems], ", ");
        tuple -> %% tuple()
            "{" ++ string:join([V || #f_column{val = V} <- ServItems], ", ") ++ "}";
        list -> %% list
            string:join([V || #f_column{val = V} <- ServItems], ", ");
        rec when Rec =:= "*" -> %% record() 取第一个值作为record
            [#f_column{val = Rec1} | Items1] = ServItems,
            lists:concat(["#", Rec1, "{", string:join([lists:concat([N, " = ", V]) || #f_column{name = N, val = V} <- Items1], ", "), "}"]);
        rec -> %% record()
            lists:concat(["#", Rec, "{", string:join([lists:concat([N, " = ", V]) || #f_column{name = N, val = V} <- ServItems], ", "), "}"])
    end,
    I2 = case Type of
        %% list -> string:join([V || #f_column{val_cli = V} <- CliItems], SpiltStr);
        %% single -> string:join([V || #f_column{val_cli = V} <- CliItems], SpiltStr);
        _ -> "{" ++ string:join([cb_fun_lua:col_to_value(SubName, IsCliKv, SubF) || SubF = #f_column{name = SubName} <- CliItems], ",") ++ "}"
    end,
    {NewL1, NewL2} = case ExtValid of
        {SerVF, CliVF} ->
            {
                case is_function(SerVF) andalso SerVF(Items0) =:= false of true -> L1; false -> [I1 | L1] end,
                case is_function(CliVF) andalso CliVF(Items0) =:= false of true -> L2; false -> [I2 | L2] end
            };
        _ -> {[I1 | L1], [I2 | L2]}
    end,
    do_lines(T, F, NewL1, NewL2).
%% 处理子项数据列
do_items([], [], L) ->
    lists:reverse(L);
do_items([], [#f_column{name = Name, desc = Desc} | _], L) ->
    put(error, true),
    ?P(error, ">error 第[~w]行第[~w]列[~w:~ts]子项[~w:~ts]数据不完整~n", [get(row_idx), get(col_idx), get(col_name), get(col_desc), Name, Desc]),
    lists:reverse(L);
do_items(_T, [], L) ->
    ?P(">警告 第[~w]行第[~w]列[~w:~ts]数据字段太长, 丢失内容：~ts~n", [get(row_idx), get(col_idx), get(col_name), get(col_desc), string:join(_T, ";")]),
    lists:reverse(L);
do_items(T, [H = #f_column{type = const} | T2], L) ->
    do_items(T, T2, [H | L]);
do_items([H | T], [F = #f_column{type = kv} | T2], L) ->
    NewF = #f_column{val = V1} = valid(F, [xml_parse:strip(H)]),
    do_items(T, T2, [NewF#f_column{val = lists:concat([V1])} | L]);
do_items([H | T], [F | T2], L) ->
    NewF = #f_column{val = V1, val_cli = V2} = valid(F, [xml_parse:strip(H)]),
    do_items(T, T2, [NewF#f_column{val = lists:concat([V1]), val_cli = lists:concat([V2])} | L]).

%% 按指定分格符划分字符串
str_tokens(Str, SpiltStr) ->
    Index = string:rstr(Str, SpiltStr),
    Len = length(Str),
    case Index =:= Len of
        true -> string:tokens(Str, SpiltStr) ++ [[]];
        false -> string:tokens(Str, SpiltStr)
    end.

%% 预转换 term
val_replace([], Val) -> Val;
val_replace([{K,V} | T], Val) ->
    val_replace(T, util:replace(Val, K, V)).

%% 值校验
%% integer(), integer
%% [L1, L2], list
%% [[integer()..], [integer()..]], [integer]
%% [{integer(), integer()}..] [{integer, integer}]
%% [integer()...] [integer]
%% {integer(), integer()} {integer, integer}
check_term(_, []) -> %% 不用校验数据
    true;
check_term([], _ValidList) ->
    true;
check_term([I | T], ValidList) when is_list(ValidList) ->
    case do_check_val(I, ValidList) of
        true ->
            check_term(T, ValidList);
        false ->
            false
    end;
check_term(I, ValidList) ->
    do_check_val(I, ValidList).

do_check_val(_I, term) -> true;
do_check_val(I, I) -> true;
do_check_val(I, int) when is_integer(I) -> true;
do_check_val(I, integer) when is_integer(I) -> true;
do_check_val(I, atom) when is_atom(I) -> true;
do_check_val(I, binary) when is_binary(I) -> true;
do_check_val(I, list) when is_list(I) -> true;
do_check_val(I, str) when is_list(I) -> true;
do_check_val(I, string) when is_list(I) -> true;
do_check_val(I, bitstring) when is_bitstring(I) -> true;
do_check_val(I, float) when is_float(I) -> true;
do_check_val(I, tuple) when is_tuple(I) -> true;
do_check_val(I, {function, Fun}) when is_function(Fun) -> Fun(I);
do_check_val(I, item) ->
    case filelib:is_file("./ebin/item_data_valid.beam") of
        true ->

           case item_data_valid:do(I) of
               false ->
                    ?P(error, ">error 第[~w]行数据内容[~w]不符合规则,要求为物品基础ID~n", [get(row_idx), I]),
                    false;
                _ -> true
            end;
        _ -> true
    end;
do_check_val({I1}, {V1}) ->
    do_check_val(I1, V1);
do_check_val({I1, I2}, {V1, V2}) ->
    do_check_val(I1, V1) andalso do_check_val(I2, V2);
do_check_val({I1, I2, I3}, {V1, V2, V3}) ->
    do_check_val(I1, V1) andalso do_check_val(I2, V2) andalso do_check_val(I3, V3);
do_check_val({I1, I2, I3, I4}, {V1, V2, V3, V4}) ->
    do_check_val(I1, V1) andalso do_check_val(I2, V2) andalso do_check_val(I3, V3) andalso do_check_val(I4, V4);
do_check_val({I1, I2, I3, I4, I5}, {V1, V2, V3, V4, V5}) ->
    do_check_val(I1, V1) andalso do_check_val(I2, V2) andalso do_check_val(I3, V3) andalso do_check_val(I4, V4) andalso do_check_val(I5, V5);
do_check_val({I1, I2, I3, I4, I5, I6}, {V1, V2, V3, V4, V5, V6}) ->
    do_check_val(I1, V1) andalso do_check_val(I2, V2) andalso do_check_val(I3, V3) andalso do_check_val(I4, V4) andalso do_check_val(I5, V5) andalso do_check_val(I6, V6);
do_check_val({I1, I2, I3, I4, I5, I6, I7}, {V1, V2, V3, V4, V5, V6, V7}) ->
    do_check_val(I1, V1) andalso do_check_val(I2, V2) andalso do_check_val(I3, V3) andalso do_check_val(I4, V4) andalso do_check_val(I5, V5) andalso do_check_val(I6, V6) andalso do_check_val(I7, V7);
do_check_val([I | L], ValidList) when is_list(ValidList) ->
    case do_check_val(I, ValidList) of
        false -> false;
        true -> do_check_val(L, ValidList)
    end;
do_check_val(I, [{match, _} | T]) ->
    do_check_val(I, T);
do_check_val(I, [Fun | T]) when is_function(Fun) ->
    do_check_val(I, T);
do_check_val(I, [I1 | T]) ->
    case do_check_val(I, I1) of
        true -> true; %% 多个格式中，满足一个即为满足
        false -> do_check_val(I, T)
    end;
do_check_val(_, _) ->
    false.
