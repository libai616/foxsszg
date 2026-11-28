%%----------------------------------------------------
%% 此文件由数据工具生成 dailyplay_data.xml
%% 活动配置
%%----------------------------------------------------
-module(dailyplay_data).
-export([
	get_cond/1
]).
-include("common.hrl").

get_cond(1) -> [{lev,15}];
get_cond(2) -> [{lev,25}];
get_cond(3) -> [{lev,30}];
get_cond(4) -> [{lev,35}];
get_cond(_Info)-> ?ERR("get_cond_data_not_exist===>~w", [_Info]), undefined.