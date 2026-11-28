-module(main).
-export([cfg_file/1]).

%% 生成器兼容辅助函数：列出编辑器数据目录下的 .erl 模块。
%% 当前源码树没有 docs/trunk/editor/data/battle_map 时返回空列表，
%% 使 battle_map_data 这类纯客户端旧配置跳过生成而不是 undef 崩溃。
%% 注意：本模块仅在 Gen/Data/ebin 的生成器代码路径中生效，不进入服务端运行时。
cfg_file(Dir) ->
    case file:list_dir(Dir) of
        {ok, Files} ->
            [list_to_atom(filename:rootname(F))
             || F <- Files,
                filename:extension(F) =:= ".erl"];
        _ ->
            []
    end.
