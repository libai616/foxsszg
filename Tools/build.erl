#!/usr/bin/env escript
%% -*- erlang -*-
%%! -smp enable
%%
%% build.erl —— Erlang 源码编译驱动器（CMake 风格进度输出）
%%
%% 用法：
%%   escript build.erl <Target> <SrcDir> <OutDir> <IncDir> <CoreEbin> <CryptOpt> [Macros...]
%%
%%   例：
%%     escript build.erl Server_Data ./src ./ebin ../../Shared/inc ../../Server_Core/ebin \
%%            debug_info '{d,' disable_auth}, '{d,' enable_gm_cmd}
%%
%% 输出样例：
%%   Scanning dependencies of target Server_Data
%%   [  0%] Building Erlang object src/attr_data.erl
%%   [  1%] Building Erlang object src/activity_data.erl
%%   ...
%%   Linking Erlang target Server_Data
%%   [100%] Built target Server_Data (199 files)
%%
-mode(compile).

main([Target, SrcDir0, OutDir, IncDir, CoreEbin, CryptOpt | MacroParts]) ->
    SrcDir = ensure_slash(SrcDir0),
    Macros = parse_macros(MacroParts),
    run(Target, SrcDir, OutDir, IncDir, CoreEbin, CryptOpt, Macros);
main(_) ->
    io:format(standard_error,
              "usage: build.erl Target SrcDir OutDir IncDir CoreEbin CryptOpt [Macros...]~n", []),
    halt(2).

%%=============================================================================
run(Target, SrcDir, OutDir, IncDir, CoreEbin, CryptOpt, Macros) ->
    ok = filelib:ensure_dir(filename:join(OutDir, "dummy")),
    ok = add_ebin(CoreEbin),
    %% 切到源目录的上级，让编译时文件路径保持相对形式（与官方 make 一致）
    Parent = filename:dirname(strip_slash(SrcDir)),
    ok = file:set_cwd(Parent),

    Files = all_erl(SrcDir),
    Total = length(Files),
    case Total of
        0 ->
            io:format(standard_error, ">> 未找到源码: ~s~n", [SrcDir]),
            halt(1);
        _ -> ok
    end,

    put(outdir, OutDir),
    io:format("Scanning dependencies of target ~s~n", [Target]),

    %% 收集所有 include 目录用于 .hrl 变更检查
    IncDirs = [IncDir | [D || D <- [filename:join([SrcDir, "inc"]),
                                    filename:join([filename:dirname(strip_slash(SrcDir)), "inc"])],
                             filelib:is_dir(D)]],
    Opts   = base_opts(OutDir, IncDir, CryptOpt, Macros),
    Result = build_all(Files, SrcDir, OutDir, Opts, Total, IncDirs),

    io:format("Linking Erlang target ~s~n", [Target]),
    finish(Target, Total, Result),
    halt(0).

%%=============================================================================
build_all(Files, SrcDir, OutDir, Opts, Total, IncDirs) ->
    Indexed = lists:zip(lists:seq(1, Total), Files),
    lists:foldl(
      fun({Idx, F}, {Ok, Err, Errs}) ->
              case up_to_date(F, OutDir, IncDirs) of
                  true ->
                      {Ok, Err, Errs};
                  false ->
                      Pct = pct(Idx, Total),
                      Rel = rel(F, SrcDir),
                      io:format("~s Building Erlang object ~s~n", [Pct, Rel]),
                      case do_compile(F, Opts) of
                          ok ->
                              {Ok + 1, Err, Errs};
                          {error, Lines} ->
                              io:format("~s Error building ~s~n", [Pct, Rel]),
                              [io:format("    ~ts~n", [L]) || L <- Lines],
                              {Ok, Err + 1, [{Rel, Lines} | Errs]}
                      end
              end
      end, {0, 0, []}, Indexed).

%%=============================================================================
finish(_Target, Total, {_Ok, 0, _}) ->
    %% 统一产出格式：Out/Count 由 build.erl 给出，Time 由 shell 层回填
    OutDir = get(outdir),
    io:format("[100%] Building Success Out=>[~s] Count[~w] Time[TSEC]~n", [OutDir, Total]);
finish(Target, Total, {Ok, Err, Errs}) ->
    io:format("[100%] Target ~s: ~w built, ~w failed, total ~w~n",
              [Target, Ok, Err, Total]),
    io:format("Failed:~n"),
    [io:format("  ~s~n", [R]) || {R, _} <- lists:reverse(Errs)].

%%=============================================================================
%% 编译选项
%%   完全对齐官方 make:all 生成的 options 顺序，使产物 MD5 与原始包一致：
%%     [error_summary, {hipe,[o3]}, CryptOpt, {i,Inc}, {outdir,Out},
%%      {parse_transform,lager_transform} | Macros]
%%=============================================================================
base_opts(OutDir, IncDir, CryptOpt, Macros) ->
    [error_summary]
        ++ hipe_opt()
        ++ [list_to_atom(CryptOpt),
            {i, IncDir},
            {outdir, OutDir}]
        ++ parse_transform_opt()
        ++ Macros.

parse_transform_opt() ->
    %% OTP 27 迁移：lib_log.hrl 的宏已直接展开为 lager:log/4，
    %% 不再需要 lager_transform（其 make_varname 与 OTP 27 line 元组不兼容）。
    [].

hipe_opt() ->
    case code:which(hipe) of
        non_existing -> [];
        _            -> [{hipe, [o3]}]
    end.

%%=============================================================================
%% 宏参数解析
%%   shell 可能把 "{d, disable_auth}, {d, debug}" 按空格拆成多个参数，
%%   这里先拼回完整字符串再解析。
%%=============================================================================
parse_macros(Parts) when is_list(Parts) ->
    Str = case Parts of
              [] -> "";
              _  -> string:join([to_str(P) || P <- Parts], " ")
          end,
    parse_macros_str(Str).

to_str(S) when is_list(S)   -> S;
to_str(A) when is_atom(A)   -> atom_to_list(A);
to_str(X)                   -> lists:flatten(io_lib:format("~p", [X])).

parse_macros_str("") -> [];
parse_macros_str(Str) ->
    Src = "[" ++ Str ++ "].",
    case erl_scan:string(Src) of
        {ok, Toks, _} ->
            case erl_parse:parse_term(Toks) of
                {ok, L} when is_list(L) -> L;
                _                       -> []
            end;
        _ -> []
    end.

%%=============================================================================
%% 编译单个文件
%%=============================================================================
do_compile(File, Opts) ->
    try compile:file(File, Opts) of
        {ok, _}          -> ok;
        {ok, _, _}       -> ok;
        {error, Es, _Ws} -> {error, fmt_errs(Es)};
        error            -> {error, ["compile:file/2 returned error"]};
        Other            -> {error, [io_lib:format("~p", [Other])]}
    catch
        Class:Reason ->
            {error, [io_lib:format("~p:~p", [Class, Reason])]}
    end.

fmt_errs(Es) ->
    lists:foldr(
      fun({File, Diags}, Acc) ->
              [fmt_diag(File, D) || D <- Diags] ++ Acc
      end, [], Es).

fmt_diag(File, {Line, Mod, Desc}) ->
    Msg = try Mod:format_error(Desc)
          catch _:_ -> io_lib:format("~p", [Desc])
          end,
    io_lib:format("~s:~w: ~ts", [File, Line, Msg]).

%%=============================================================================
%% 工具
%%=============================================================================
all_erl(SrcDir) ->
    %% 返回相对当前工作目录的路径（当前已切到 SrcDir 的上级）
    lists:sort(filelib:wildcard(filename:join([filename:basename(SrcDir), "**", "*.erl"]))).

up_to_date(Erl, OutDir) ->
    up_to_date(Erl, OutDir, []).

%% 带 include 目录列表的版本：同时检查 .erl 和所有 .hrl 的修改时间
%% 修复：原先只比 .erl，改了 .hrl（如 lib_log.hrl）不会触发重编译
up_to_date(Erl, OutDir, IncDirs) ->
    Beam = filename:join(OutDir, filename:basename(Erl, ".erl") ++ ".beam"),
    case filelib:last_modified(Beam) of
        0 -> false;
        B ->
            ErlM = filelib:last_modified(Erl),
            HrlM = latest_hrl_mtime(IncDirs),
            max(ErlM, HrlM) =< B
    end.

%% 所有 include 目录下最新的 .hrl 修改时间
latest_hrl_mtime(IncDirs) ->
    lists:foldl(fun(Dir, Acc) ->
        case filelib:wildcard(filename:join([Dir, "*.hrl"])) of
            [] -> Acc;
            Files -> lists:max([Acc | [filelib:last_modified(F) || F <- Files]])
        end
    end, 0, IncDirs).

rel(F, _SrcDir) -> F.

pct(_Idx, 0) -> io_lib:format("[~3w%]", [100]);
pct(Idx, Total) ->
    P  = (Idx * 100) div Total,
    P1 = case P > 99 of true -> 99; false -> P end,
    io_lib:format("[~3w%]", [P1]).

ensure_slash(S) ->
    case lists:last(S) of
        $/ -> S;
        _  -> S ++ "/"
    end.

strip_slash(S) ->
    case lists:reverse(S) of
        [$/ | R] -> lists:reverse(R);
        _        -> S
    end.

add_ebin(Dir) ->
    case filelib:is_dir(Dir) of
        true ->
            _ = code:add_patha(Dir),
            ok;
        false -> ok
    end.
