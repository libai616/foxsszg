%%----------------------------------------------------
%% XML解析
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(xml_parse).
-export([
        sheets/1
        ,sheets/2
        ,sheet_rows/2
        ,rows/1
        ,cells/1
        ,attr/2
        ,cell_val/2
        ,cell_lines/2
        ,read_cell_val/3
        ,strip/1

        %% 测试方法
        ,dump/1
        ,t_row/1
        ,t_cell/1
        ,print/1
        ,print_sheet/1
        ,print_row/1
        ,print_cell/1
    ]).
-include("common.hrl").
-include("xmerl.hrl").

%% @获取所有工作区
-spec sheets(F::string()) -> [#xmlElement{}].
sheets(F) ->
    sheets(F, all).
sheets(F, Names) ->
     case catch xmerl_scan:file(F) of
        {error, _} -> 
            ?P(">error 文件[~ts]不存在或无法识别~n", [F]),
            false;
        {'EXIT', _Err} ->
            ?P(">error 文件[~ts]不存在或无法识别 或不是XML~n", [F]),
            false;
        {#xmlElement{content = Content}, _} ->
            ?P("加载数据表[~ts]完成~n", [F]),
            erlang:garbage_collect(self()),
            L = [#xmlElement{name = attr(Attrs, 'ss:Name'), content = [#xmlElement{content = SubSubContent, name='Table'} || #xmlElement{name='Table', content = SubSubContent} <- SubContent]}
                || #xmlElement{name='Worksheet', attributes = Attrs, content = SubContent} <- Content],
            [E || E <- L, (Names =:= all orelse lists:member(E#xmlElement.name, Names))]
    end.

%% @doc 获取指定工作区所有行
-spec sheet_rows([#xmlElement{}], string()) -> false | [#xmlElement{}].
sheet_rows(Eles, Name) ->
    case lists:keyfind(Name, #xmlElement.name, Eles) of 
        false -> false;
        Ele -> rows(Ele)
    end.

%% @doc 获取工作区所有行
-spec rows(#xmlElement{}) -> [#xmlElement{}].
rows(#xmlElement{content = [#xmlElement{content = Contents, name='Table'}]}) ->
    [#xmlElement{content = SubContents} || #xmlElement{name = 'Row', content = SubContents} <- Contents];
rows(#xmlElement{content = Content}) ->
    #xmlElement{content = SubContent} = lists:keyfind('Table', #xmlElement.name, Content),
    [#xmlElement{content = SubContent2} || #xmlElement{name = 'Row', content = SubContent2} <- SubContent].

%% @doc 获取行中所有列
-spec cells(#xmlElement{}) -> [#xmlElement{}].
cells(#xmlElement{content = Contents}) ->
    [E || E = #xmlElement{name = 'Cell'} <- Contents].

%% @doc 获取属性值
-spec attr(#xmlElement{}|list(), AttrName::atom()) -> string().
attr(#xmlElement{attributes = Attrs}, AttrName) ->
    attr(Attrs, AttrName);
attr(Attrs, AttrName) ->
    case lists:keyfind(AttrName, #xmlAttribute.name, Attrs) of 
        #xmlAttribute{value = Value} -> strip(Value);
        _ -> "" 
    end.

%% @doc 获取指定列的值
-spec cell_val(#xmlElement{}, Flag::true | false) -> string().
cell_val(Ele, Flag) ->
    Lines = cell_lines(Ele, Flag),
    string:join(Lines, "\n").

%% @doc 获取当前列的行值
-spec cell_lines(#xmlElement{}, Flag::true | false) -> [string()].
cell_lines(#xmlElement{content = Contents}, Flag) ->
    get_cell_lines(Contents, [], Flag).
get_cell_lines([], L, _Flag) ->
    lists:reverse(L);
get_cell_lines([#xmlElement{name = 'Data', content = Contents} | _], L, Flag) ->
    get_cell_lines(Contents, L, Flag);
get_cell_lines([#xmlElement{name = 'ss:Data', content = Contents} | _], L, Flag) ->
    get_cell_lines(Contents, L, Flag);
get_cell_lines([#xmlElement{content = Contents} | T], L, Flag) ->
    get_cell_lines(Contents ++ T, L, Flag);
get_cell_lines([#xmlText{parents = [{'PhoneticText', _} | _]} | T], L, Flag) -> %% 过滤自动拼音翻译
    get_cell_lines(T, L, Flag);
get_cell_lines([#xmlText{value = V = [I1 | _]} | T], L, Flag) ->
    case strip(bitstring_to_list(unicode:characters_to_binary(V))) of
        "" when Flag =:= false -> get_cell_lines(T, ["" | L], Flag);   %% 留下空行
        "" -> get_cell_lines(T, L, Flag);   %% 去掉空行
        Val  ->
            %% TypeStrL = [$", $<, $>, $&, $\n],
            TypeStrL = [$\n],
            case not lists:member(I1, TypeStrL) of
                true when length(L) > 0 -> %% 不是换行
                    %% ?P("====================== ~s~n", [Val]),
                    %% ?P("~ts==>~w==>~w==>~w~n", [V, V, I1, TypeStrL]),
                    [I | L1] = L,
                    get_cell_lines(T, [I ++ Val | L1], Flag);
                _ ->
                    get_cell_lines(T, [Val | L], Flag)
            end
    end;
get_cell_lines([_ | T], L, Flag) ->
    get_cell_lines(T, L, Flag).

%% 去掉前后的空白字符
strip(V) -> do_strip([$\n], V).
do_strip([], V) -> string:strip(V, both);
do_strip([H | T], V) ->
    do_strip(T, string:strip(V, both, H)).

%% 读取指定格子的值
read_cell_val(_Index, [], L) ->
    lists:reverse(L);
read_cell_val(Index, [H | T], L) ->
    {NewIndex, NewL} = case attr(H, 'ss:Index') of
        [] ->
            {Index, L};
        Idx0 ->
            Idx = list_to_integer(Idx0),
            case Idx > Index + 1 of
                true -> %% 列错位啦 需补列
                    L1 = lists:seq(Index, Idx - 2),
                    L2 = [{Id, []} || Id <- L1],
                    {Idx - 1, lists:reverse(L2) ++ L};
                _ ->
                    {Index, L}
            end
    end,
    Text = cell_lines(H, false),
    read_cell_val(NewIndex + 1, T, [{NewIndex, Text} | NewL]).

%%-----------------------------------------------
%% 测试
%%-----------------------------------------------

%% 获取一行数据
t_row(F) ->
    [S1 | _] = sheets(F),
    [R1 | _] = rows(S1),
    R1.
%% 获取一列数据
t_cell(F) ->
    [C1 | _] = cells(t_row(F)),
    C1.

%% 导出文件
dump(Data) ->
    file:write_file("./xml_info.erl", io_lib:format("~p", [Data])).

%% 指印数据表
print(F) ->
    Sheets = sheets(F),
    [print_sheet(Sheet) || Sheet <- Sheets],
    ok.
print_sheet(Ele = #xmlElement{name = Name}) ->
    ?P("sheet================================~w===========================[~s]~n", [Name, unicode:characters_to_binary(Name)]),
    Rows = rows(Ele),
    put(row_idx, 1),
    [print_row(Row) || Row <- Rows],
    ok.
print_row(Ele) ->
    ?P("row[~w]=======================start~n", [idx(row_idx)]),
    Cells = cells(Ele),
    put(cell_idx, 1),
    [print_cell(Cell) || Cell <- Cells],
    ok.
print_cell(Ele) ->
    Val = cell_val(Ele, false),
    ?P("cell[~w]==[~ts]~n", [idx(cell_idx), unicode:characters_to_binary(Val)]).

idx(Key) ->
    case get(Key) of 
        undefined -> 
            put(Key, 2),
            1;
        Idx ->
            put(Key, Idx + 1)
    end.
