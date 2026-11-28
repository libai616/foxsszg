%% @doc mochinum - 数字处理工具
%% 按官方 mochinum.beam 的导出重建：digits/1, frexp/1, int_ceil/1, int_pow/2
%% 来自 Mochiweb 项目
-module(mochinum).
-export([digits/1, frexp/1, int_ceil/1, int_pow/2]).

%% @doc 浮点数最短表示转字符串
digits(Float) when is_float(Float) ->
    %% io_lib 的 ~w 给出最短往返表示
    lists:flatten(io_lib:format("~w", [Float]));
digits(Int) when is_integer(Int) ->
    integer_to_list(Int).

%% @doc 分解浮点为 {Mantissa, Exponent}，满足 Value = Mantissa * 2^Exponent
%%      Mantissa 落在 [0.5, 1.0)
frexp(0.0) ->
    {0.0, 0};
frexp(Float) when is_float(Float) ->
    frexp_loop(Float, 0).

frexp_loop(F, E) when abs(F) >= 1.0 ->
    frexp_loop(F / 2.0, E + 1);
frexp_loop(F, E) when abs(F) < 0.5, F =/= 0.0 ->
    frexp_loop(F * 2.0, E - 1);
frexp_loop(F, E) ->
    {F, E}.

%% @doc 向上取整
int_ceil(Int) when is_integer(Int) ->
    Int;
int_ceil(Float) when is_float(Float) ->
    T = trunc(Float),
    case Float > T of
        true -> T + 1;
        false -> T
    end.

%% @doc 整数幂
int_pow(_X, 0) ->
    1;
int_pow(X, N) when is_integer(N), N > 0, is_integer(X) ->
    int_pow(X, N, 1).

int_pow(_X, 0, Acc) ->
    Acc;
int_pow(X, N, Acc) when N rem 2 =:= 0 ->
    int_pow(X * X, N div 2, Acc);
int_pow(X, N, Acc) ->
    int_pow(X, N - 1, Acc * X).
