#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main([OldFile, NewFile]) ->
    {ok, {_, [{abstract_code, {raw_abstract_v1, OF}}]}} =
        beam_lib:chunks(OldFile, [abstract_code]),
    {ok, {_, [{abstract_code, {raw_abstract_v1, NF}}]}} =
        beam_lib:chunks(NewFile, [abstract_code]),

    io:format("原始 forms: ~w~n新   forms: ~w~n~n", [length(OF), length(NF)]),

    %% 对比两侧的文件属性（file attribute 里含路径）
    OFileAttr = [A || F <- OF, A <- file_attrs(F)],
    NFileAttr = [A || F <- NF, A <- file_attrs(F)],
    io:format("原始 file 属性: ~p~n", [lists:sublist(OFileAttr, 3)]),
    io:format("新   file 属性: ~p~n", [lists:sublist(NFileAttr, 3)]),

    %% 对比每个 form 的匿名/位置信息差异数量
    Zip = lists:zip(lists:sublist(OF, min(length(OF), length(NF))),
                    lists:sublist(NF, min(length(OF), length(NF)))),
    DiffIdx = [I || {I, {A, B}} <- lists:zip(lists:seq(1, length(Zip)), Zip),
                    erl_parse:anno_to_term(element(2, A)) =/=
                        erl_parse:anno_to_term(element(2, B))],
    io:format("~n形式(去注释后)不一致的序号: ~w~n", [lists:sublist(DiffIdx, 20)]),
    io:format("总不一致数: ~w~n", [length(DiffIdx)]),

    %% 打印第一个差异
    case DiffIdx of
        [First | _] ->
            {A, B} = lists:nth(First, Zip),
            io:format("~n第一个差异 form #~w:~n  原始: ~P~n  新:   ~P~n",
                      [First,
                       erl_parse:anno_to_term(A), 25,
                       erl_parse:anno_to_term(B), 25]);
        [] -> ok
    end,
    halt(0).

file_attrs({attribute, _, file, _}=F) -> [F];
file_attrs(_) -> [].
