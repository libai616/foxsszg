%%----------------------------------------------------
%% 此文件由数据工具生成 welfare_data.xml
%% 活跃度
%%----------------------------------------------------
-module(welfare_data).
-export([
	get_constant/1,
	list/0,
	get_award/1,
	get_cond/1
]).
-include("common.hrl").

get_constant(award) -> [{26907,50}];
get_constant(min_reg_day) -> 1;
get_constant(max_reg_day) -> 3;
get_constant(dun_max_id) -> 75;
get_constant(invade_id) -> 99940;
get_constant(defend_id) -> 99941;
get_constant(limit_open_srv_date) -> {{2020,4,2},{9,59,00}};
get_constant(_)->undefined.

list()->[1, 2, 3].

get_award(3) -> [{26903,50}];
get_award(_Info)-> ?ERR("get_award_data_not_exist===>~w", [_Info]), undefined.

get_cond(1) -> {login_days,2};
get_cond(2) -> {dungeon_id,75,12};
get_cond(3) -> {month_card,1};
get_cond(_Info)-> ?ERR("get_cond_data_not_exist===>~w", [_Info]), undefined.