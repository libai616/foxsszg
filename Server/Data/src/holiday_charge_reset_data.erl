%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_charge_reset_data.xml
%% 新春限购重置活动配置数据
%%----------------------------------------------------
-module(holiday_charge_reset_data).
-export([
	get_const/1,
	period_list/0
]).
-include("common.hrl").

get_const(gold_mall_id_list) -> [3,4,6,7,8,20,21]; %% ?T("钻石商店充值的充值id列表")
get_const(privilege_id_list) -> [101]; %% ?T("特权商城重置的礼包id列表")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

period_list()->[{1, {2020,1,25,0,0,0}, {2020,1,31,23,59,59}, [{open_day_time,8,{2020,1,25,0,0,0}},{lev,10}]}].