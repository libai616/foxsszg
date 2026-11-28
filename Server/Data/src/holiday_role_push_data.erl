%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_role_push_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_role_push_data).
-export([
	get_all/0,
	get_const/1
]).
-include("common.hrl").

get_all()->[{4, {2020,4,16,0,0,0}, {2020,4,22,23,59,59}, [{open_day,8},{lev,10}]}, {3, {2020,4,9,12,0,0}, {2020,4,15,23,59,59}, [{open_day,8},{lev,10}]}, {2, {2020,4,1,12,0,0}, {2020,4,8,23,59,59}, [{open_day,8},{lev,55}]}, {1, {2020,3,19,0,0,0}, {2020,3,25,23,59,59}, [{open_day,8},{lev,10}]}].

get_const(count) -> 1; %% ?T("每天推送次数")
get_const(off_time_push) -> 1800; %% ?T("离线间隔秒数")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.