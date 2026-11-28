%%----------------------------------------------------
% 公共工具 xml配置生成工具
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(gen_data).
-export([gen/2, init_sheets/2]).

-include("common.hrl").
-include("data_config.hrl").
-include("xmerl.hrl").

%% @doc 配置生成入口
gen(Name, Options) ->
    do_gen(Name, gen_data_lib:init_opts(Options)).
do_gen(all, Options) ->
    List = gen_data_lib:cfg_file("./cfg", ".erl"),
    do_gen(List, Options);
do_gen(List = [Name | _], Options) when is_atom(Name) orelse is_list(Name) ->
    Num = length(List),
    Fun = fun(N, I) ->
            ?P("开始解析第[~w/~w]个文件:~ts ~n", [N, Num, I]),
            do_gen(I, Options)
    end,
    ets:new(error_file, [set, public, named_table, {keypos, 1}]),
    erlang:statistics(wall_clock),
    util:multi_exec(List, Fun, gen_data_lib:get_opts(Options, proc_num, ?PROC_NUM)),
    {_T, _Time} = erlang:statistics(wall_clock),
    ?P(error, "出错文件信息：~w~n", [ets:tab2list(error_file)]),
    ?P("总耗时量：~w/~w 文件数量:~w~n", [_T, _Time, Num]);
do_gen(Name, Options) when is_list(Name) ->
    do_gen(list_to_atom(Name), Options);
do_gen(Name, Options) ->
    io:setopts([{encoding, gen_data_lib:get_opts(Options, encoding, unicode)}]),
    put(options, Options),
    erlang:statistics(wall_clock),
    put(lang, gen_data_lib:get_opts(Options, lang, ?LANGUAGE)),
    erase(error),
    case read_data(Name) of
        {DataCfg0 = #data_cfg{}, SheetDatas0} ->
            erlang:garbage_collect(self()),
            {DataCfg, SheetDatas} = case util:is_exists_fun(Name, {init_data,2}) of
                true -> Name:init_data(DataCfg0, SheetDatas0);
                _ -> {DataCfg0, SheetDatas0}
            end,
            insert_error_file(get(error), Name),
            gen_data_file:save(DataCfg, SheetDatas),
            {_, _Time} = erlang:statistics(wall_clock),
            ?P("[~ts]总耗时量：~w~n", [Name, _Time]);
        _ ->
            ?P("> 读取文件[~ts]失败~n", [Name])
    end.
insert_error_file(true, Name) ->
    case ets:info(error_file, size) of
        undefined -> skip;
        _ -> ets:insert(error_file, {Name, error})
    end;
insert_error_file(_Flag, _Name) ->
    skip.

%% 读取指定文件数据
read_data(DataCfg = #data_cfg{add_data_xml = AddXml}) ->
    case do_read_data(DataCfg) of
        {_, SheetDatas} ->
            read_data(AddXml, DataCfg, SheetDatas);
        _Ret ->
            _Ret
    end;
read_data(Name) ->
    case gen_data_lib:get_cfg(Name) of
        not_found ->
            ?P(error, ">error 找不到[~ts]的配置设定~n", [Name]),
            false;
        DataCfg ->
            read_data(DataCfg)
    end.
read_data([], DataCfg = #data_cfg{merge_data = MergeData}, SheetDatas) ->
    {DataCfg, merge_data(MergeData, SheetDatas)};
read_data([I | T], DataCfg, SheetDatas) ->
    case read_data(I) of
        {_, SheetDatas1} -> read_data(T, DataCfg, SheetDatas ++ SheetDatas1);
        _Ret -> _Ret
    end.
do_read_data(DataCfg = #data_cfg{source = undefined}) ->
    {DataCfg, []};
do_read_data(DataCfg = #data_cfg{source = Fname, sheet = Sheets}) ->
    %% XML 按 xml_gy/{core,core_s} 分层存放，先按 data_dirs 顺序查找；
    %% 找不到再退回 data_dir 直接拼接（兼容单目录场景）。
    F = case gen_data_lib:get_xml_file(Fname) of
            Path when is_list(Path) ->
                case filelib:is_file(Path) of
                    true -> Path;
                    false -> gen_data_lib:get_opts(data_dir, ?DEF_DATA) ++ Fname
                end;
            _ ->
                gen_data_lib:get_opts(data_dir, ?DEF_DATA) ++ Fname
        end,
    ?P("-------------------------------------------------------~n"),
    Names = lists:concat([SNames || {SNames, _} <- Sheets]),
    ?P("> 正在扫描~ts文件~n", [Fname]),
    case xml_parse:sheets(F, Names) of
        false ->
            false;
        XmlElems ->
            erlang:garbage_collect(self()),
            ?P("-------------------------------------------------------~n"),
            ?P("> 正在分析数据，分析结果会在下面输出，请留意分析结果:~n"),
            %% SheetDatas = [{SheetName, Cols, [[{column_name, Val}...]...]}...]
            NewSheets = init_sheets(Sheets, []),
            put(primary_list, []),
            do_read_sheet_data(NewSheets, XmlElems, DataCfg, [])
    end.
do_read_sheet_data([], _, DataCfg, SheetDatas) ->
    {DataCfg, lists:reverse(SheetDatas)};
do_read_sheet_data([{[], _Cols} | T], XmlElems, DataCfg, SheetDatas) ->
    put(primary_list, []),
    do_read_sheet_data(T, XmlElems, DataCfg, SheetDatas);
do_read_sheet_data([{[SheetName | T1], Cols} | T], XmlElems, DataCfg, SheetDatas) ->
    UnicodeSheetName = gen_data_lib:sheet_name(SheetName),
    put(sheet_name, SheetName),
    ?P("正在处理工作区[~ts]:~n", [SheetName]),
    case xml_parse:sheet_rows(XmlElems, UnicodeSheetName) of
        [_Header | Rows0] ->
            %% head_rows 表示表头占几行（默认 1，即只跳过字段名行）。
            %% 为 2 时说明还有一行中文注释行，需再跳一行。
            %% 原始实现就是这样处理的，重构时丢失导致字段名行被当成数据。
            Rows = case DataCfg#data_cfg.head_rows of
                       2 when Rows0 =/= [] -> tl(Rows0);
                       _ -> Rows0
                   end,
            erlang:garbage_collect(self()),
            ?reset_row,
            Fun =
            fun(Row, L2) ->
                    ?inc_row,
                    Cells = xml_parse:cells(Row),
                    case read_cells(Cells, Cols) of
                        false -> L2;
                        RowDatas ->
                            valid_primary(RowDatas),
                            [RowDatas | L2]
                    end
            end,
            Data = lists:foldl(Fun, [], Rows),
            erlang:garbage_collect(self()),
            ?P("完成工作区[~ts]解析，数据量：~p~n", [SheetName, length(Data)]),
            NewXmlElems = lists:keydelete(SheetName, #xmlElement.name, XmlElems),
            do_read_sheet_data([{T1, Cols} | T], NewXmlElems, DataCfg, [{SheetName,Cols,lists:reverse(Data)} | SheetDatas]);
        _ ->
            put(error, true),
            ?P("error 错误=======================》不存在工作区[~ts]---error~n", [SheetName]),
            do_read_sheet_data([{T1, Cols} | T], XmlElems, DataCfg, SheetDatas)
    end.

%% 合并数据
merge_data([], SheetDatas) ->
    SheetDatas;
merge_data([{Name, Name1, Name2, Keys} | T], SheetDatas) ->
    case {lists:keyfind(Name1, 1, SheetDatas), lists:keyfind(Name2, 1, SheetDatas)} of
        {false, _} ->
            put(error, true),
            ?P(error, ">error 合并数据时发生错误, 无法找到工作区[~ts]数据~n", [Name1]),
            SheetDatas;
        {_, false} ->
            put(error, true),
            ?P(error, ">error 合并数据时发生错误, 无法找到工作区[~ts]数据~n", [Name2]),
            SheetDatas;
        {{_, Cols1, RowsData1}, {_, Cols2, RowsData2}} ->
            ?P("开始合并[~ts, ~ts]数据到新工作区[~ts]~n", [Name1, Name2, Name]),
            RowsData = do_merge_data(RowsData1, RowsData2, Keys, []),
            merge_data(T, [{Name, Cols1 ++ [F || F = #f_column{name = FName} <- Cols2, lists:member(FName, Keys) =:= false], RowsData} | SheetDatas])
    end.
do_merge_data([], _RowsData2, _Keys, RowsData) ->
    lists:reverse(RowsData);
do_merge_data([RowData1 | RowsData1], RowsData2, Keys, RowsData) ->
    KeyData = [Val || #f_column{name = FName, val = Val} <- RowData1, lists:member(FName, Keys) =:= true],
    case [RowData2 || RowData2 <- RowsData2, [Val || #f_column{name = FName, val = Val} <- RowData2, lists:member(FName, Keys) =:= true] =:= KeyData] of
        [RowData2 | _] ->
            RowData = RowData1 ++ [Data || Data = #f_column{name = FName} <- RowData2, lists:member(FName, Keys) =:= false],
            do_merge_data(RowsData1, RowsData2, Keys, [RowData | RowsData]);
        _ when KeyData =:= [val_not_exist] ->
            do_merge_data(RowsData1, RowsData2, Keys, RowsData);
        _ ->
            ?P(error, ">error 合并数据时无法查找到键值为[~ts]的数据~n", [string:join(KeyData, ",")]),
            put(error, true),
            do_merge_data(RowsData1, RowsData2, Keys, RowsData)
    end.

%% @doc 主键效验
valid_primary(RowDatas) ->
    case [{util:to_list(Desc), V} || #f_column{primary = true, desc = Desc, val = V} <- RowDatas] of
        [] -> skip;
        [{Name, Val}] ->
            L = get(primary_list),
            put(primary_list, [Val | L]),
            case lists:member(Val, L) of
                false -> ok;
                _ -> ?P(">警告 工作区[~ts]第[~w]行第[~w:~ts]列要求为主键的数据内容出现重复值[~ts]~n", [get(sheet_name), get(row_idx), get(col_idx), Name, util:to_list(Val)])
            end;
        PriL ->
            L = get(primary_list),
            {Names, Val} = lists:unzip(PriL),
            put(primary_list, [Val | L]),
            case lists:member(Val, L) of
                false -> ok;
                _ -> ?P(">警告 工作区[~ts]第[~w]行[~ts]复合列要求为主键的数据内容出现重复值[~ts]~n", [get(sheet_name), get(row_idx), string:join(Names, ","), util:to_list(Val)])
            end
    end.

%% 读取格子内数据
read_cells(Cells, Cols) ->
    case xml_parse:read_cell_val(0, Cells, []) of
        [] -> %% 一行都没有内容
            false;
        [{0, []} | _] -> %% 第一列空值 不处理
            false;
        NewCells ->
            read_cells(NewCells, Cols, [])
    end.
read_cells(_Cells, [], L) ->
    lists:reverse(L);
read_cells(Cells, [F = #f_column{type = const} | T2], L) ->
    read_cells(Cells, T2, [F | L]);
read_cells(Cells, [F = #f_column{name = _Name, col_pos = CellPos, desc = Desc} | T2], L) ->
    put(col_idx, CellPos),
    put(col_name, _Name),
    put(col_desc, Desc),
    V0 = case lists:keyfind(CellPos, 1, Cells) of
        false ->
            gen_data_valid:valid(F#f_column{cell_val = ""}, []);
        {_, Text} ->
            CellText = string:join(Text, "\n"),
            gen_data_valid:valid(F#f_column{cell_val = CellText}, Text)
    end,
    debug_col(V0, get(row_idx)),
    case check_lang(V0) of
        null ->
            gen_data_valid:valid_cell(V0),
            V = convert(V0),
            read_cells(Cells, T2, [V | L]);
        true ->
            read_cells(Cells, T2, L);
        false ->
            false
    end.

%% 初始化sheet中列值位置
init_sheets([], Sheets) ->
    lists:reverse(Sheets);
init_sheets([{SheetNames, Cols} | T], Sheets) ->
    NewCols = init_sheet_col(0, Cols, []),
    init_sheets(T, [{SheetNames, NewCols} | Sheets]).
init_sheet_col(_ColPos, [], Cols) ->
    lists:reverse(Cols);
init_sheet_col(ColPos, [Col = #f_column{type = const} | T], Cols) ->
    init_sheet_col(ColPos, T, [Col | Cols]);
init_sheet_col(ColPos, [Col = #f_column{name = Name, col_pos = Pos} | T], Cols) ->
    case lists:keyfind(Name, #f_column.name, Cols) of
        false -> skip;
        _ -> ?P("同一工作区指定的列[~w]名称重复了\n", [Name])
    end,
    if
        is_integer(Pos) andalso Pos >= 0 -> %% 采用用户填写位置
            init_sheet_col(Pos + 1, T, [Col | Cols]);
        true -> %% 采用默认位置
            init_sheet_col(ColPos + 1, T, [Col#f_column{col_pos = ColPos} | Cols])
    end.

%% 判断语言
check_lang(#f_column{name = lang_white, mod = lang, val = Val}) ->
    {ok, L} = util:string_to_term(Val),
    L =:= [] orelse lists:member(get(lang), L);
check_lang(#f_column{name = lang_black, mod = lang, val = Val}) ->
    {ok, L} = util:string_to_term(Val),
    L =:= [] orelse lists:member(get(lang), L) =:= false;
check_lang(_F) -> null.

%% DEBUG输出
debug_col(#f_column{debug = srv, name = Name, val = V}, RowIdx) ->
    ?P("第~w行列[~ts]内容为~ts ~n", [RowIdx, Name, cb_fun:to_list(V)]);
debug_col(#f_column{debug = cli, name = Name, val_cli = ValCli}, RowIdx) ->
    ?P("第~w行列[~ts]客户端内容: ~ts ~n", [RowIdx, Name, ValCli]);
debug_col(#f_column{debug = true, name = Name, val = V, val_cli = ValCli}, RowIdx) ->
    ?P("第~w行列[~ts]内容为~ts，客户端内容: ~ts ~n", [RowIdx, Name, cb_fun:to_list(V), ValCli]);
debug_col(#f_column{debug = RowIdx, name = Name, val = V, val_cli = ValCli}, RowIdx) ->
    ?P("第~w行列[~ts]内容为~ts，客户端内容: ~ts ~n", [RowIdx, Name, cb_fun:to_list(V), ValCli]);
debug_col(#f_column{debug = {Min, Max}, name = Name, val = V, val_cli = ValCli}, RowIdx) when RowIdx >= Min andalso RowIdx =< Max ->
    ?P("第~w行列[~ts]内容为~ts，客户端内容: ~ts ~n", [RowIdx, Name, cb_fun:to_list(V), ValCli]);
debug_col(_F, _RowIdx) ->
    ok.

%% @doc 字段值提前预转换处理 减少实际代码中转换压力
convert(F = #f_column{convert = time, val = Val}) ->
    case catch util:string_to_term(Val) of
        {ok, {Year, Month, Day, Hour, Minute, Second}} ->
            Time = util:to_list(date:datetime_to_seconds({{Year, Month, Day}, {Hour, Minute, Second}})),
            F#f_column{val = Time, cell_val = Time};
         {ok, {{Year, Month, Day}, {Hour, Minute, Second}}} ->
            F#f_column{val = util:to_list(date:datetime_to_seconds({{Year, Month, Day}, {Hour, Minute, Second}}))};
        _ ->
            F
    end;
convert(F = #f_column{convert = {SrvFun, CliFun}, val = Val}) when is_function(SrvFun) andalso is_function(CliFun) ->
    F#f_column{val = SrvFun(Val), val_cli = CliFun(Val)};
convert(F = #f_column{convert = Fun, val = Val}) when is_function(Fun) ->
    F#f_column{val = Fun(Val), val_cli = Fun(Val)};
convert(F = #f_column{type = Type, val = Val, convert = Convert}) when Convert =/= false ->
    case lists:member(Type, [str, bstr, term, list, tuple, single, rec, kv]) of
        true when is_list(Val) ->
            BVal = unicode:characters_to_binary(list_to_binary(Val)),
            NewVal = binary_to_list(replace_international(BVal)),
            F#f_column{val = NewVal};
        true when is_binary(Val) ->
            NewVal = replace_international(Val),
            F#f_column{val = NewVal};
        true ->
            F;
        false ->
            F
    end;
convert(F) ->
    F.

%% @doc 国际化功能需要翻译中文数据
%%--------------------------------------------------------------------
-spec replace_international(Val :: binary()) -> binary() | error.
replace_international(Val) ->
    case re:run(Val, "(?<!\\?T\\()(\".*\")", [unicode, {capture, [1], list}, global, ungreedy]) of
        {match, MatchList} ->
            F = fun([BStr], AccIn) ->
                        do_replace_international(BStr, AccIn);
                   (BStr, AccIn) ->
                        do_replace_international(BStr, AccIn)
                end,
            NewMatchList = lists:reverse(rm_duplicates(MatchList, [])),
            unicode:characters_to_binary(lists:foldl(F, unicode:characters_to_list(Val), NewMatchList));
        nomatch ->
            Val;
        {error, _Err} ->
            exit(abnormal)
    end.

do_replace_international(BStr, AccIn) ->
    case re:run(BStr, "[\x{4e00}-\x{9fa5}]+", [unicode]) of
        {match, _} ->
            Hold = BStr,
            Replace = "?T(" ++ BStr ++ ")",
            AccOut = util:replace(AccIn, Hold, Replace),
            %% ?P("国际化处理：~ts~n", [list_to_binary(AccOut)]),
            AccOut;
        nomatch ->
            AccIn
    end.

%% @doc 去除列表中的重复项
-spec rm_duplicates(list(), Acc :: list())-> Acc :: list().
rm_duplicates([], L) -> L;
rm_duplicates([[S] | T], L) ->
    case lists:member(S, L) of
        true -> rm_duplicates(T, L);
        false -> rm_duplicates(T, [S | L])
    end;
rm_duplicates([S | T], L) ->
    case lists:member(S, L) of
        true -> rm_duplicates(T, L);
        false -> rm_duplicates(T, [S | L])
    end.
