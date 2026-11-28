%%----------------------------------------------------
% xml配置生成工具通用接口
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(gen_data_lib).
-export([
    filter_sheet/2
    ,filter_rows/2
    ,all_rows/2
    ,for_rows/3
    ,for_rows/4
    ,get_col/2
    ,is_null/2
    ,cfg_file/2
    ,get_cfg/1
    ,kv/1
    ,init_opts/1
    ,get_opts/2
    ,get_opts/3
    ,get_xml_file/1
    ,get_xml_file_path/2
    ,sheet_name/1
]).
-include("common.hrl").
-include("data_config.hrl").

%% @doc 过滤数据 
-spec filter_sheet(list(), all | list()) -> list().
filter_sheet(SheetDatas, SheetNames) ->
    Fun = fun(Rows) -> filter_rows([nonull, data_reverse, filter_row], Rows) end,
    [{SheetName, Cols, Fun(Rows)} || {SheetName, Cols, Rows} <- SheetDatas, (SheetNames =:= all orelse lists:member(SheetName, SheetNames))].

%% @doc 按规则链依次过滤行
%%   Keys 为规则列表，每条规则从进程字典取值后过滤 Rows。
%%   nonull       删除指定字段为空的行
%%   data_reverse 数据倒置
%%   filter_row   按列值过滤，值为函数时按谓词过滤
-spec filter_rows(list(), list()) -> list().
filter_rows([], Rows) ->
    Rows;
filter_rows([Key | Keys], Rows) ->
    filter_rows(Keys, filter_rows(Key, Rows));
filter_rows(nonull, Rows) ->
    case get(nonull) of
        Fields = [_ | _] ->
            [Row || Row <- Rows, lists:all(fun(F) -> not is_null(F, Row) end, Fields)];
        _ ->
            Rows
    end;
filter_rows(data_reverse, Rows) ->
    case get(data_reverse) of
        undefined -> Rows;
        _ -> lists:reverse(Rows)
    end;
filter_rows(filter_row, Rows) ->
    case get(filter_row) of
        Fun when is_function(Fun, 1) ->
            [Row || Row <- Rows, Fun(Row) =:= true];
        [_ | _] = Fields ->
            [Row || Row <- Rows, filter_row_match(Fields, Row)];
        _ ->
            Rows
    end.

%% @doc 单行过滤判定
%%   {Field, Idx, Vals} 中 Idx 为该字段在 #f_column 内的索引
%%   （如 #f_column.cell_val 展开为 22，#f_column.val_cli 为 24）。
%%   仅当 Vals 为字符串列表（cell_val 白名单场景）时按白名单保留所在行；
%%   其余形式（整数 Vals / 负索引）不做过滤，与原产物保持一致。
filter_row_match(Fields, Row) ->
    lists:all(fun({Field, Idx, Vals}) when is_integer(Idx), is_list(Vals), Vals =/= [] ->
                      case {is_list(hd(Vals)), get_col(Field, Row)} of
                          {true, #f_column{} = Col} ->
                              lists:member(element(abs(Idx), Col), Vals);
                          _ ->
                              true
                      end;
                 (_) ->
                      true
              end, Fields).

%% @doc 获取所有行数据
all_rows(SheetDatas, Sheets) ->
    NewSheetDatas = filter_sheet(SheetDatas, Sheets),
    lists:foldl(fun({_SheetName, _Cols, Rows}, L) ->
                Rows ++ L
        end,
        [],
        NewSheetDatas
    ).

%% @doc 循环历遍处理所有行
for_rows(Fun, Acc, SheetDatas) ->
    lists:reverse(lists:foldl(fun({SheetName, Cols, Rows}, A1) ->
                lists:foldl(fun(Row, A2) -> Fun({SheetName, Cols}, Row, A2) end, A1, Rows)
        end,
        Acc,
        SheetDatas
    )).
for_rows(Fun, Acc, SheetDatas, Sheets) ->
    NewSheetDatas = filter_sheet(SheetDatas, Sheets),
    for_rows(Fun, Acc, NewSheetDatas).

%% @doc 判断空值
is_null(Field, Row) ->
    case get_col(Field, Row) of 
        #f_column{cell_val = ""} -> true;
        _ -> false 
    end.

%% @doc 获取列
get_col(Fun, Row) when is_function(Fun) ->
    Fun(Row);
get_col(Field, Row) ->
    lists:keyfind(Field, #f_column.name, Row).

%% @doc 获取配置文件
-spec cfg_file(string(), string()) -> list().
cfg_file(Dir, Ext) ->
    case file:list_dir(Dir) of
        {ok, L} -> 
            [list_to_atom(filename:basename(filename:rootname(F))) || F <- L, filename:extension(F) =:= Ext];
        {error, Why} ->
            ?P("获取目录[~s]配置文件时发生异常: ~w~n", [Dir, Why]),
            []
    end.

%% @doc 获取配置设定
-spec get_cfg(Mod::atom()) -> not_found | #data_cfg{}.
get_cfg(Mod) ->
    case catch Mod:cfg() of
        Cfg = #data_cfg{lang = true, sheet = Sheets} ->
            Cfg#data_cfg{sheet = [{SheetNames, Cols ++ ?LANG_COLS} || {SheetNames, Cols} <- Sheets]};
        Cfg = #data_cfg{} -> Cfg;
        _ -> not_found
    end.

%% @doc 获取键值对数据
-spec kv(any()) -> list().
kv(Name) when is_atom(Name) ->
    case kv:get(Name) of
        false ->
            ?P("> 找不到键值对[~ts]的定义~n", [Name]),
            [];
        Kv -> Kv
    end;
kv({Fun, A}) ->
    erlang:apply(Fun, A);
kv({Mod, Fun, A}) ->
    erlang:apply(Mod, Fun, A);
kv(L) when is_list(L) ->
    L.

%% @初始化环境参数
-spec init_opts(list()) -> list().
init_opts(Options) ->
    Lang = case lists:keyfind(lang, 1, Options) of 
        {_, Lang1} -> Lang1;
        _ -> cn 
    end,
    AddOptions = case catch env_cfg:get(Lang) of 
        Opts = [_ | _] -> [{K,V} || {K, V} <- Opts, lists:keyfind(K, 1, Options) =:= false];
        _ -> [] 
    end,
    NewOptions = Options ++ AddOptions,
    put(options, NewOptions),
    NewOptions.

%% @doc 获取参数项
-spec get_opts(atom(), any()) -> any().
get_opts(Key, DefVal) ->
    get_opts(get(options), Key, DefVal).
get_opts(Options, Key, DefVal) ->
    case lists:keyfind(Key, 1, Options) of
        {Key, Val} -> Val;
        _ -> DefVal
    end.

%% @doc 在 data_dirs 列出的各层目录中查找 XML，返回完整路径
%%   XML 源按 xml_gy/core/、xml_gy/core_s/、xml_gy/ 分层存放，
%%   按 data_dirs 顺序逐个查找，命中即返回，不做目录汇总拷贝。
-spec get_xml_file(string()) -> string().
get_xml_file(FileName) ->
    Dirs = get_opts(data_dirs, [core_data_dir, core_s_data_dir, data_dir]),
    get_xml_file_path(Dirs, FileName).

%% @doc 依次尝试各层目录；命中即返回完整路径
-spec get_xml_file_path(list(), string()) -> string().
get_xml_file_path([], FileName) ->
    %% 全部未命中，回退到 data_dir（可能为空串，由调用方判断文件是否存在）
    get_opts(data_dir, "") ++ FileName;
get_xml_file_path([DirKey | T], FileName) ->
    Dir = get_opts(DirKey, ""),
    Path = case is_list(Dir) of
               true -> Dir ++ FileName;
               false -> ""
           end,
    case Path =/= "" andalso filelib:is_file(Path) of
        true -> Path;
        false -> get_xml_file_path(T, FileName)
    end;
get_xml_file_path(_, FileName) ->
    get_opts(data_dir, "") ++ FileName.

%% @doc 工作区名字转换
sheet_name(Name) when is_atom(Name) -> atom_to_list(Name);
sheet_name(Name) when is_binary(Name) -> unicode:characters_to_list(Name);
sheet_name(Name) -> Name.
