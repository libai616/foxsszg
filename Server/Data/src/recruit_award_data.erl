%%----------------------------------------------------
%% 此文件由数据工具生成 recruit_award_data.xml
%% 配置数据
%%----------------------------------------------------
-module(recruit_award_data).
-export([
	list/0,
	get/1,
	const/1
]).
-include("common.hrl").
-include("dial.hrl").

list()->[1, 2, 3, 4, 5, 6, 7, 8, 9].

get(1) -> {0, 5, [{3,100}]};
get(2) -> {0, 10, [{3,100},{3,100}]};
get(3) -> {0, 20, [{3,100},{3,100}]};
get(4) -> {0, 30, [{3,100},{3,100}]};
get(5) -> {0, 50, [{3,100},{3,100}]};
get(6) -> {0, 80, [{3,100},{3,100}]};
get(7) -> {0, 100, [{3,100},{3,100}]};
get(8) -> {0, 150, [{3,100},{3,100}]};
get(9) -> {0, 200, [{3,100},{3,100}]};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

const(open_day) -> 0;
const(end_day) -> 0;
const(desc_rult) -> 0;
const(_Info)-> ?ERR("const_data_not_exist===>~w", [_Info]), undefined.