%%----------------------------------------------------
%% 此文件由数据工具生成 world_lev_data.xml
%% 配置数据
%%----------------------------------------------------
-module(world_lev_data).
-export([
	get_const/1,
	list_rank/0
]).
-include("common.hrl").

get_const(worldlev_number) -> 50; %% ?T("世界等级计算最大人数")
get_const(worldlev_des) -> 0; %% ?T("世界等级由本服等级前50名玩家的等级决定")
get_const(_)->undefined.

list_rank()->[{1, 10, 800}, {11, 50, 200}].