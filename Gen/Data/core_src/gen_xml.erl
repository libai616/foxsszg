%%----------------------------------------------------
%% 公共工具 XML生成
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(gen_xml).
-export([
        gen/2
    ]).
-include("common.hrl").
-include("data_config.hrl").
-include("xmerl.hrl").

%% @doc xml生成入口
gen(Name, Options) ->
    do_gen(Name, gen_data_lib:init_opts(Options)).
do_gen(all, Options) ->
    List = gen_data_lib:cfg_file(),
    [do_gen(N, Options) || N <- List];
do_gen(Name, Options) when is_list(Name) ->
    do_gen(list_to_atom(Name), Options);
do_gen(Name, Options) ->
    io:setopts([{encoding, gen_data_lib:get_opts(Options, encoding, unicode)}]),
    put(options, Options),
    case gen_data_lib:get_cfg(Name) of
        not_found -> ?P(">error 找不到[~ts]的配置设定~n", [Name]);
        Cfg = #data_cfg{splitv = _Sv, add_data_xml = AddXml, source = Fname} ->
            [do_gen(Xml, Options) || Xml <- AddXml],
            erlang:statistics(wall_clock),
            put(add_style, ""),
            gen_head(Cfg),
            Vars = [
                {names, get_names()}
                ,{add_style, get(add_style)}
                ,{sheets, get_sheets()}
                ,{names_def, get_names_def()}
            ],
            [erase(Key) || {Key, _Val} <- get(), Key =/= options],
            erlang:garbage_collect(self()),
            %% Fname = ?S("~ts.xml", [Name]),
            case util:template("./tpl/data.xml", Vars) of
                {error, Reason} -> ?P(error, ">error 解析模板[data.xml]时发生异常: ~w~n", [Reason]);
                Tpl ->
                    erlang:garbage_collect(self()),
                    File = ?S("~s~ts", [gen_data_lib:get_opts(temp_path, "./template/"), Fname]),
                    case file:write_file(File, unicode:characters_to_binary(Tpl)) of
                        ok ->
                            {_, _Time} = erlang:statistics(wall_clock),
                            ?P(info, "> 已生成: ~ts 耗时:~w~n", [File, _Time]);
                        Err -> ?P(error, ">error 生成时发生异常: ~w~n", [Err])
                    end
            end
    end.

%% 读取旧数据文件数据
read_old_data(#data_cfg{source = Fname, sheet = Sheets}) ->
    put(other_sheet_name, []),
    put(other_sheet, ""),
    F = gen_data_lib:get_opts(data_dir, ?DEF_DATA) ++ Fname,
    ?P("-------------------------------------------------------~n"),
    ?P("> 正在扫描~ts旧数据文件~n", [Fname]),
    case xmerl_scan:file(F) of
        {error, _} ->
            ?P("> 旧数据文件[~ts]不存在或无法识别~n", [Fname]),
            [];
        {#xmlElement{content = Contents}, _} ->
            ?P("-------------------------------------------------------~n"),
            erlang:garbage_collect(self()),
            ?P("> 正在分析数据，分析结果会在下面输出，请留意分析结果:~n"),
            NewSheets = lists:concat([[{gen_data_lib:sheet_name(Name)} || Name <- Names] || {Names, _Cols} <- Sheets]),
            put(other_sheet, []),
            do_read_old_data(Contents, NewSheets)
    end.

do_read_old_data([], L) -> 
    [?P("旧数据中不存在工作表[~ts]~n", [SheetName]) || {SheetName} <- L],
    put(other_sheet, string:join(lists:reverse(get(other_sheet)), "\n")),
    erlang:garbage_collect(self());
do_read_old_data([#xmlElement{name='Styles', content = StyleEles} | T], L) -> %% 样式内容
    Fun = 
    fun(StyleEle = #xmlElement{name='Style'}) ->
            StyleId = xml_parse:attr(StyleEle, 'ss:ID'), lists:member(StyleId, ["Default", "s1", "s63", "s73"]) =:= false;
       (_) -> false
    end,
    put(add_style, node_str(StyleEles, [], Fun)),
    erlang:garbage_collect(self()),
    do_read_old_data(T, L);
do_read_old_data([Elem = #xmlElement{name='Worksheet'} | T], L) -> %% 工作区内容
    SheetName = xml_parse:attr(Elem, 'ss:Name'),
    erlang:garbage_collect(self()),
    case lists:keyfind(SheetName, 1, L) of 
        {_} ->
            put(formula_flag, true),  %% 数据工作区去掉公式属性
            put(index_flag, true),  %% 数据工作区去掉位置属性
            [Head | Rows] = xml_parse:rows(Elem),
            HeadCells = xml_parse:cells(Head),
            HeadRow = [Cell || {_Pos, Cell} <- xml_parse:read_cell_val(0, HeadCells, [])],
            ?P("读取原工作区[~ts]列: [~ts] ~n", [SheetName, list_to_binary(string:join(HeadRow, ", "))]),
            Fun = 
            fun(Row, L2) ->
                    Cells = xml_parse:cells(Row),
                    RowDatas = revise_node(Cells, []),
                    [{ele_attr_str(Row), RowDatas} | L2]
            end,
            RowsData = lists:reverse(lists:foldl(Fun, [], Rows)),
            NewHeadRow = [util:to_binary(HeadCell) || HeadCell <- HeadRow],
            NewRowsData = [{RowAttr, list_zip(NewHeadRow, Row)} || {RowAttr, Row} <- RowsData],
            ?P("完成工作区[~ts]解析，数据量：~p ~n", [SheetName, length(RowsData)]),
            erlang:garbage_collect(self()),
            put({sheet_rows_data, SheetName}, NewRowsData),
            erase(formula_flag),
            erase(index_flag),
            do_read_old_data(T, lists:keydelete(SheetName, 1, L));
        _ -> 
            ?P("读取策划附加区[~ts]~n", [unicode:characters_to_binary(SheetName)]), 
            put(other_sheet, [node_str(Elem) | get(other_sheet)]),
            put(other_sheet_name, [SheetName | get(other_sheet_name)]),
            do_read_old_data(T, L)
    end;
do_read_old_data([_ | T], L) ->
    do_read_old_data(T, L).

%% 取得节点内容
%% 取得节点内容
get_text(Ele, Flag) ->
    Text = xmerl_xpath:string("child::text()", Ele),
    get_text(Text, [], Flag).
get_text([], L, _Flag) ->
    lists:reverse(L);
get_text([#xmlText{value = V} | T], L, Flag) ->
    case xml_parse:strip(unicode:characters_to_list(unicode:characters_to_binary(V))) of
        "" when Flag =:= false -> get_text(T, ["" | L], Flag);   %% 留下空行
        "" -> get_text(T, L, Flag);   %% 去掉空行
        Val = [I1 | _]  ->
            TypeStrL = [$", $<, $>, $&],
            case lists:member(I1, TypeStrL) of
                true when length(L) > 0 -> %% 不是换行
                    %% ?P("====================== ~ts~n", [Val]),
                    [I | L1] = L,
                    get_text(T, [I ++ Val | L1], Flag);
                _ ->
                    get_text(T, [Val | L], Flag)
            end
    end.

%% 列表合并
list_zip(L1, L2) ->
    list_zip(L1, L2, []).
list_zip([], _, L) ->
    L;
list_zip([I | T], [], L) ->
    list_zip(T, [], [{I, ""} | L]);
list_zip([I1 | T1], [I2 | T2], L) ->
    list_zip(T1, T2, [{I1, I2} | L]).

%% 生成模板表头
gen_head(Cfg) ->
    init_dict(),
    gen_sheets(Cfg),
    %% gen_cells(Cols),
    ok.

%% 生成一个工作表
gen_sheets(DataCfg = #data_cfg{sheet = Sheets, splitv = Sv}) ->
    put(splitv, Sv),
    NewSheets = gen_data:init_sheets(Sheets, []),
    read_old_data(DataCfg),
    erlang:garbage_collect(self()),
    gen_sheets(NewSheets, []).
gen_sheets([], _SheetDatas) ->
    %% SheetNames = [add_sheet(SheetName, none, OtherSheetDatas) || {SheetName, _RowDatas} <- OtherSheetDatas],
    put(sheets, [get(other_sheet) | get(sheets)]),
    ?P("复制策划附加区：[~ts] ~n", [unicode:characters_to_binary(string:join(get(other_sheet_name), ", "))]);
gen_sheets([{SheetNames, Cols} | T], SheetDatas) ->
    Cols0 = lists:ukeysort(#f_column.col_pos, Cols), %% 去除重复项
    NewCols0 = lists:keysort(#f_column.col_pos, Cols0),
    NewCols = reset_cell(NewCols0, []),
    [add_sheet(SheetName, NewCols, SheetDatas) || SheetName <- SheetNames],
    erlang:garbage_collect(self()),
    gen_sheets(T, SheetDatas).

%% 初始化
init_dict() ->
    ?reset_names,
    ?reset_sheets,
    put(valid_name_list, []).

%% 生成表头格子
gen_head_row(none) ->
    ok;
gen_head_row([]) -> add_row(head);
gen_head_row([Col = #f_column{desc = Desc, width = Width, comment = Comment} | T]) ->
    put(cell_comment, ""),
    add_names(Col),
    add_width_def(Width),
    add_cell(Desc, lists:concat([Comment, get(cell_comment)])),
    gen_head_row(T).

%% 生成数据行
gen_data_row([], _DataRow, RowAttr) ->
    add_row({row_attr, RowAttr});
gen_data_row([#f_column{desc = Desc} | T], DataRow, RowAttr) ->
    %% DescBin = if is_list(Desc) -> unicode:characters_to_binary(Desc); true -> util:to_binary(Desc) end,
    %% case lists:keyfind(DescBin, 1, DataRow) of
    case lists:keyfind(unicode:characters_to_binary(Desc), 1, DataRow) of
        {_, Data} -> put(cells, [Data | get(cells)]);
        false -> add_cell("")
    end,
    gen_data_row(T, DataRow, RowAttr).

%% 获取格子
get_cells() -> lists:concat(lists:reverse(get(cells))).
%% 获取行
get_rows() -> lists:concat(lists:reverse(get(rows))).
%% 获取数据有效性列定义
get_valid() -> lists:concat(get(valid)).

%% 获取names
get_names() -> lists:concat(lists:reverse(get(names))).
get_sheets() -> lists:concat(lists:reverse(get(sheets))).
get_names_def() -> lists:concat(lists:reverse(get(names_def))).

%% 添加一个列宽度定义
add_width_def(0) -> ignore;
add_width_def(W) ->
    put(width_def, [?S("<Column ss:Index='~w' ss:AutoFitWidth='0' ss:Width='~w' />\n", [get(col_idx), W]) | get(width_def)]).
get_width_def() -> lists:concat(lists:reverse(get(width_def))).

%% 列内容数据转换
revise_col_data(Str) ->
    case [1 || [_ | _] <- Str] of
        [] -> [];
        _ ->
            S0 = util:replace(Str, "&", "&amp;"),
            S1 = string:join(S0, "&#10;"),
            S2 = util:replace(S1, "<", "&lt;"),
            S3 = util:replace(S2, ">", "&gt;"),
            S4 = util:replace(S3, "\n", "&#10;"),
            util:replace(S4, "\"", "&quot;")
    end.

%% 补充不足格子
reset_cell([], Cols) ->
    lists:reverse(Cols);
reset_cell([#f_column{type = const} | T], Cols) ->
    reset_cell(T, Cols);
reset_cell([Col = #f_column{col_pos = Pos} | T], Cols) ->
    Val = length(Cols),
    case Pos > Val of
        true -> %% 需要补充格子
            reset_cell([Col | T], [#f_column{type = str, desc = lists:concat(["补充格子_", Val+1]), col_pos = Val + 1} | Cols]);
        _ ->
            reset_cell(T, [Col | Cols])
    end.

%% 获取指定节点字符串表示形式
revise_node([], L) ->
    lists:reverse(L);
revise_node([H | T], L) ->
    case xml_parse:attr(H, 'ss:Index') of
        [] -> revise_node(T, [node_str(H) | L]);
        IdS ->
            Idx = list_to_integer(IdS),
            case Idx > length(L) + 1 of
                true ->
                    AddNodes = ["<Cell></Cell>" || _ <- lists:seq(length(L), Idx-2)],
                    revise_node(T, [node_str(H) | (AddNodes ++ L)]);
                _ -> revise_node(T, [node_str(H) | L])
            end
    end.

node_str(Ele) ->
    NodeName = element(2, Ele),
    ChildNodeL = xmerl_xpath:string("child::*", Ele),
    %% ?LOG("~w============= ~w", [Ele, ChildNodeL]),
    TextL = get_text(Ele, false),
    Text = revise_col_data(TextL),
    case node_str(ChildNodeL, [], fun(_) -> true end) of
        [] ->
            lists:concat(["<", NodeName, " ", ele_attr_str(Ele), ">", Text, "</", NodeName , ">"]);
        ChildNodeStr ->
            lists:concat(["<", NodeName, " ", ele_attr_str(Ele), ">", ChildNodeStr, Text, "</", NodeName , ">"])
    end.
node_str([], NodeL, _Fun) ->
    string:join(lists:reverse(NodeL), "");
node_str([Ele | T], NodeL, Fun) ->
    case Fun(Ele) of
        true -> node_str(T, [node_str(Ele) | NodeL], Fun);
        _ -> node_str(T, NodeL, Fun)
    end.

%% 获取指定节点元素属性字符串表示形式
ele_attr_str(L) when is_list(L) ->
    NewL = [lists:concat([Name, "=\"", revise_col_data([Val]), "\""]) || {Name, Val} <- L],
    string:join(NewL, " ");
ele_attr_str(Ele) ->
    L = ele_attr(Ele),
    ele_attr_str(L).

%% 获取当前节点元素所有属性
ele_attr(Ele) ->
    AttrEleL = xmerl_xpath:string("attribute::*", Ele),
    do_ele_attr(AttrEleL, []).
do_ele_attr([], AttrL) ->
    lists:reverse(AttrL);
do_ele_attr([#xmlAttribute{name = Name = 'ss:Index', value = Val} | T], AttrL) -> %% 位置属性去掉
    case get(index_flag) of
        true -> do_ele_attr(T, AttrL);
        _ -> do_ele_attr(T, [{Name, xml_parse:strip(unicode:characters_to_list(unicode:characters_to_binary(Val)))} | AttrL])
    end;
do_ele_attr([#xmlAttribute{name = Name = 'ss:Formula', value = Val} | T], AttrL) -> %% 公式映射属性去掉
    case get(formula_flag) of
        true -> do_ele_attr(T, AttrL);
        _ ->
            %% ?P("================= ~ts", [Val]),
            do_ele_attr(T, [{Name, xml_parse:strip(unicode:characters_to_list(unicode:characters_to_binary(Val)))} | AttrL])
    end;
do_ele_attr([#xmlAttribute{name = Name, value = Val} | T], AttrL) ->
    do_ele_attr(T, [{Name, unicode:characters_to_list(unicode:characters_to_binary(Val))} | AttrL]).
    %% do_ele_attr(T, [{Name, bitstring_to_list(unicode:characters_to_binary(Val))} | AttrL]).

%% 添加格子
add_cell(Cell) ->
    NCell = revise_col_data(Cell),
    C = case catch list_to_integer(NCell) of
        {'EXIT', _} -> lists:concat(["<Cell ss:StyleID='s73'><Data ss:Type='String'>", NCell, "</Data></Cell>\n"]);
        _ -> lists:concat(["<Cell ss:StyleID='s73'><Data ss:Type='Number'>", NCell, "</Data></Cell>\n"])
    end,
    put(cells, [C | get(cells)]),
    ?inc_col.
add_cell(Cell, "") ->
    C = lists:concat(["<Cell><Data ss:Type='String'>", Cell, "</Data></Cell>\n"]),
    put(cells, [C | get(cells)]),
    ?inc_col;
add_cell(Cell, Comment) ->
    NComm = revise_col_data([Comment]),
    C = lists:concat(["<Cell><Data ss:Type='String'>", Cell, "</Data><Comment ss:Author='gen_data'><ss:Data>", NComm, "</ss:Data></Comment></Cell>\n"]),
    put(cells, [C | get(cells)]),
    ?inc_col.

%% 添加工作区
add_sheet(SheetName, Cols, _SheetDatas) ->
    ?reset_row,
    ?reset_col,
    put(valid, []),
    put(width_def, []),
    gen_head_row(Cols),
    case erase({sheet_rows_data, SheetName}) of
        RowsData = [_ | _] ->
            ?P("开始生成工作区[~ts] ~w ~n", [SheetName, length(RowsData)]),
            [gen_data_row(Cols, RowData, RowAttr) || {RowAttr, RowData} <- RowsData];
        _ ->
            ?P("开始生成工作区[~ts] ~n", [SheetName]),
            skip
    end,
    R = lists:concat([
            "<Worksheet ss:Name='"
            ,SheetName
            ,"'><Table ss:DefaultColumnWidth='76' ss:DefaultRowHeight='13.5'>"
            ,get_width_def()
            ,unicode:characters_to_list(list_to_binary(get_rows()))
            ,"</Table><WorksheetOptions xmlns='urn:schemas-microsoft-com:office:excel'>
            <!-- 冻结窗体 -->
            <FreezePanes/>
            <!-- 拆分行首 -->
            <SplitHorizontal>1</SplitHorizontal>
            <TopRowBottomPane>1</TopRowBottomPane>
            <!-- 拆分列 -->
            <SplitVertical>"
            ,get(splitv)
            ,"</SplitVertical><LeftColumnRightPane>"
            ,get(splitv)
            ,"</LeftColumnRightPane><ActivePane>0</ActivePane></WorksheetOptions><!-- 数据有效性列设定 -->"
            ,get_valid()
            ,"</Worksheet>\n"
        ]),
    %% put(sheets, [binary_to_list(unicode:characters_to_binary(R)) | get(sheets)]),
    put(sheets, [R | get(sheets)]),
    ?inc_sheets,
    SheetName.

%% 添加行
add_row(Type) ->
    Cells = get_cells(),
    NewCells = case [1 || Ch <- Cells, Ch > 255] of
                   [_ | _] ->
                       binary_to_list(unicode:characters_to_binary(Cells));
                   _ -> Cells
               end,
    R = case Type of
        head -> lists:concat(["<Row ss:StyleID='s1'>", NewCells, "</Row>\n"]);
        {data, Max} when is_integer(Max) -> lists:concat(["<Row ss:AutoFitHeight='0' ss:Height='", Max * 12.5 + 2 ,"'>", NewCells, "</Row>\n"]);
        {row_attr, RowAttr} -> lists:concat(["<Row ", RowAttr ,">", NewCells, "</Row>\n"])
    end,
    put(rows, [R | get(rows)]),
    ?inc_row,
    ?reset_col.

%% 添加一个数据有校性定义
add_names(#f_column{type = int, min = Min, max = Max, primary = Primary}) ->
    case Primary of
        true1 ->
            V1 = lists:concat([
                    "<DataValidation xmlns='urn:schemas-microsoft-com:office:excel'>
                    <Range>C", get(col_idx),"</Range>
                    <Type>Custom</Type>
                    <Value>COUNTIF(R1:R65535, R)=1</Value>
                    <ErrorMessage>此列要求唯一值</ErrorMessage>
                    <ErrorTitle>输入有误</ErrorTitle>
                    </DataValidation>"
                ]),
            put(valid, [V1 | get(valid)]),
            skip;
        _ when Min < Max ->
            V2 = lists:concat([
                    "<DataValidation xmlns='urn:schemas-microsoft-com:office:excel'>
                    <Range>C", get(col_idx), "</Range>
                    <Type>Whole</Type>
                    <Min>", Min, "</Min>
                    <Max>", Max, "</Max>
                    <ErrorMessage>数值只能为(", Min, " ~ ", Max, ")</ErrorMessage>
                    <ErrorTitle>输入有误</ErrorTitle>
                    </DataValidation>"
                ]),
            put(valid, [V2 | get(valid)]);
        _ ->
            ok
    end;
add_names(#f_column{type = float, min = Min, max = Max}) when Min < Max ->
    V2 = lists:concat([
            "<DataValidation xmlns='urn:schemas-microsoft-com:office:excel'>
            <Range>C", get(col_idx), "</Range>
            <Type>Decimal</Type>
            <Min>", Min, "</Min>
            <Max>", Max, "</Max>
            <ErrorMessage>小数值只能为(", Min, " ~ ", Max, ")</ErrorMessage>
            <ErrorTitle>输入有误</ErrorTitle>
            </DataValidation>"
        ]),
    put(valid, [V2 | get(valid)]);
add_names(#f_column{type = Type, min = Min, max = Max}) when Min < Max andalso (Type =:= str orelse Type =:= bstr orelse Type =:= term orelse Type =:= nstr) ->
    V1 = lists:concat([
            "<DataValidation xmlns='urn:schemas-microsoft-com:office:excel'>
            <Range>C", get(col_idx), "</Range>
            <Type>TextLength</Type>
            <Min>", Min, "</Min>
            <Max>", lists:min([Max, 65535]), "</Max>
            <ErrorMessage>文本内容大长(", Min , " ~ ", Max,")</ErrorMessage>
            <ErrorTitle>输入有误</ErrorTitle>
            </DataValidation>"
        ]),
    put(valid, [V1 | get(valid)]);
add_names(#f_column{type = kv, name = _Name, kv_type = KVType}) ->
    Kvs = gen_data_lib:kv(KVType),
    Fun = fun({K,_}) -> K;
        ({K,_,_}) -> K
          end,
    V = lists:concat([
            "<DataValidation xmlns='urn:schemas-microsoft-com:office:excel'>
            <Range>R2C", get(col_idx), ":R1048576C", get(col_idx), "</Range>
            <Type>List</Type>
            <Value>&quot;", string:join([Fun(I) || I <- Kvs], ","), "&quot;</Value>
            </DataValidation>\n"
        ]),
    put(cell_comment, lists:concat([get(cell_comment), "\n可填项：", string:join([K || {K, _} <- Kvs], ",")])),
    put(valid, [V | get(valid)]),
    ok;
add_names(#f_column{type = Type, fields = Fields, spilt_str = SpiltStr, spilt_line = SpiltLine}) when Type =:= rec orelse Type =:= tuple orelse Type =:= list orelse Type =:= single ->
    Fields0 = [F || F = #f_column{type = Type1} <- Fields, Type1 =/= const],
    NameL = [util:to_list(Name) || #f_column{name = Name} <- Fields0],
    put(cell_comment, lists:concat([get(cell_comment), "多个数据格符为[", SpiltLine, "]，数据项之间分隔符为[", SpiltStr, "]\n 填写说明：", string:join(NameL, SpiltStr)])),
    Fun = fun(#f_column{name = Name, comment = Comment = [_ | _]}) -> %% 存在自定义描述
            put(cell_comment, lists:concat([get(cell_comment), "\n[", Name, "]内容：", Comment]));
        (#f_column{type = kv, name = Name, kv_type = KVType}) ->
            Fun1 = fun({K,_}) -> K;
                ({K,_,_}) -> K
                end,
            KVS = string:join([Fun1(I) || I <- gen_data_lib:kv(KVType)], ","),
            put(cell_comment, lists:concat([get(cell_comment), "\n[", Name, "]选项包括：", KVS]));
        (#f_column{type = int, name = Name, min = Min, max = Max}) ->
            put(cell_comment, lists:concat([get(cell_comment), "\n[", Name, "]内容：数值(", Min, "~", Max,")"]));
        (#f_column{type = term, name = Name, valid_list = ValidList = [_ | _]}) ->
            ValidListStr = [util:to_string(I) || I <- ValidList],
            put(cell_comment, lists:concat([get(cell_comment), "\n[", Name, "]内容格式：", string:join(ValidListStr, "、")]));
        (#f_column{name = Name, type = SubType}) when SubType =:= bstr orelse SubType =:= str ->
            put(cell_comment, lists:concat([get(cell_comment), "\n[", Name, "]内容：描述信息"]));
        (#f_column{name = Name}) ->
            put(cell_comment, lists:concat([get(cell_comment), "\n[", Name, "]内容：数值, [], {}, 描述信息等等"]))
    end,
    lists:foreach(Fun, Fields0),
    ok;
add_names(_Col) ->
    ok.
