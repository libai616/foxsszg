#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main([OldFile, NewFile]) ->
    {ok, _, Old} = beam_lib:all_chunks(OldFile),
    {ok, _, New} = beam_lib:all_chunks(NewFile),
    io:format("Chunk    OldSize    NewSize    Diff~n"),
    io:format("~s~n", [lists:duplicate(40, $-)]),
    lists:foreach(
      fun({Tag, OBin}) ->
              case lists:keyfind(Tag, 1, New) of
                  {Tag, NBin} ->
                      OS = byte_size(OBin),
                      NS = byte_size(NBin),
                      Mark = case OS =:= NS of true -> ""; false -> "  <<<" end,
                      io:format("~-8s ~10w ~10w ~8w~s~n", [Tag, OS, NS, NS - OS, Mark]);
                  false ->
                      io:format("~-8s ~10w ~10w ~8s~n", [Tag, byte_size(OBin), 0, "(missing)"])
              end
      end, Old),
    %% 新有旧无
    lists:foreach(
      fun({Tag, NBin}) ->
              case lists:keyfind(Tag, 1, Old) of
                  false -> io:format("~-8s ~10w ~10w   NEW~n", [Tag, 0, byte_size(NBin)]);
                  _ -> ok
              end
      end, New),
    halt(0).
