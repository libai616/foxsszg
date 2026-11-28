%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_time_award_data.xml
%% 定时领奖活动数据配置文件
%%----------------------------------------------------
-module(holiday_time_award_data).
-export([
	get_const/1,
	get_award_list/1
]).
-include("common.hrl").

get_const(time_quantum) -> {{12,0,0},{22,0,0}}; %% ?T("图标每日出现时间段")
get_const(award) -> [{39069,1}]; %% ?T("奖励")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

get_award_list(17440) ->   [{1, 120}, {2, 80}, {3, 80}, {4, 80}, {5, 80}, {6, 80}, {7, 80}, {8, 80}, {9, 80}, {10, 80}, {11, 80}, {12, 80}];
get_award_list(_)->[].