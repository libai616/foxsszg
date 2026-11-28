%%----------------------------------------------------
%% 此文件由数据工具生成 charge_mall_data.xml
%% 充值商城配置数据
%%----------------------------------------------------
-module(charge_mall_data).
-export([
	get_constant/1,
	get_item/1,
	get_mall_list/0,
	get_son_mall/1,
	get_mall_cond2/1
]).
-include("common.hrl").

get_constant(skin_mall_lev) -> 35;
get_constant(_)->undefined.

get_item(1403) -> {[{3,1980},{23007,1}], 103};
get_item(1404) -> {[{3,1980},{23010,1}], 104};
get_item(1405) -> {[{3,3280},{23013,1}], 105};
get_item(1406) -> {[{3,3280},{23016,1}], 106};
get_item(1408) -> {[{3,3280},{23022,1}], 108};
get_item(1411) -> {[{3,3280},{23031,1}], 111};
get_item(_)->undefined.

get_mall_list()->[{9, [{lev,70}]}, {8, [{lev,10},{charge_num,100}]}, {7, [{lev,10}]}, {6, [{lev,10},{charge_num,100}]}, {5, []}, {4, []}, {3, []}, {2, [{lev,10}]}, {1, []}].

get_son_mall(1) -> [4,5,6,7];
get_son_mall(2) -> [8,9];
get_son_mall(_)->[].

get_mall_cond2(1) -> [];
get_mall_cond2(2) -> [{lev,10},{open_day,15}];
get_mall_cond2(3) -> [];
get_mall_cond2(4) -> [];
get_mall_cond2(5) -> [];
get_mall_cond2(6) -> [];
get_mall_cond2(7) -> [];
get_mall_cond2(8) -> [{lev,10},{open_day,15}];
get_mall_cond2(9) -> [];
get_mall_cond2(_Info)-> ?ERR("get_mall_cond2_data_not_exist===>~w", [_Info]), undefined.