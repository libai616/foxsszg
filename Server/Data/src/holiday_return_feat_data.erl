%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_return_feat_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_return_feat_data).
-export([
	get_constant/1,
	get/1,
	get_quest_by_camp_id/1,
	get_id/1
]).
-include("common.hrl").
-include("holiday_return.hrl").
-include("quest.hrl").


get_constant(_)->undefined.

get(1001) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1001
		,f_id = 1
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1002) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1002
		,f_id = 2
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1003) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1003
		,f_id = 3
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_recruit, target = 0, target_val = 3, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1004) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1004
		,f_id = 4
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 3, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1005) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1005
		,f_id = 5
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1006) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1006
		,f_id = 6
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1007) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1007
		,f_id = 7
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1008) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1008
		,f_id = 8
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1009) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1009
		,f_id = 9
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 2, param = []}]
		,award = [{3,20},{9,5}]
	};
get(1010) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1010
		,f_id = 10
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 3, target_val = 1, param = [pass]}]
		,award = [{3,20},{9,5}]
	};
get(_Info)-> ?DATA_ERR("get_data_not_exist===>~w", [_Info]), undefined.

get_quest_by_camp_id(1) ->   [1001, 1002, 1003, 1004, 1005, 1006, 1007, 1008, 1009, 1010];
get_quest_by_camp_id(_)->[].

get_id({1, 1}) -> 1001;
get_id({2, 1}) -> 1002;
get_id({3, 1}) -> 1003;
get_id({4, 1}) -> 1004;
get_id({5, 1}) -> 1005;
get_id({6, 1}) -> 1006;
get_id({7, 1}) -> 1007;
get_id({8, 1}) -> 1008;
get_id({9, 1}) -> 1009;
get_id({10, 1}) -> 1010;
get_id(_Info)-> ?DATA_ERR("get_id_data_not_exist===>~w", [_Info]), undefined.