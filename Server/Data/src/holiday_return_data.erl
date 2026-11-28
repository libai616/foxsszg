%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_return_data.xml
%% 回归活动配置数据
%%----------------------------------------------------
-module(holiday_return_data).
-export([
	get_const/1,
	period_list/0,
	get_holiday_day/1,
	get_charge/1,
	get_buy_info/1,
	list/0,
	get_limit_info/1,
	get/1,
	max_day/0,
	days/0,
	discount_info/1,
	get_quest/1,
	get_quest_by_camp_id/1,
	get_id/1,
	get_max_day/1
]).
-include("common.hrl").
-include("holiday_return.hrl").
-include("quest.hrl").

get_const(privilege_rule) -> 1; %% ?T("1.回归特权共持续14天，包含加成，礼包以及币章获得\n2.荣耀臂章可在回归商店兑换超值奖励\n3.活动结束后商店会额外开启2日，但不能获得荣耀臂章\n4.活动商店关闭后荣耀臂章将无法使用！")
get_const(privilege_desc) -> 1; %% ?T("1.7天未登录且等级达到10级，即可领取回归特权\n2.推图3倍加速，挂机奖励加成20%，升级升星材料减半（金币，英雄经验，进阶石）\n3.活动期间完成任务和挂机战斗，可获得荣耀臂章（含快速战斗）")
get_const(store_rule) -> 1; %% ?T("1.消耗荣耀臂章兑换超值奖励\n2.活动结束后商店会额外开启2日，但不能获得荣耀臂章\n3.活动商店关闭后荣耀臂章将无法使用！")
get_const(item_id) -> 80120; %% ?T("活动道具")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

period_list()->[{1, {2018,6,20,0,0,0}, {2018,7,3,0,0,0}, [{lev,10},{open_day,8}]}].

get_holiday_day(1) -> 14;
get_holiday_day(_Info)-> ?ERR("get_holiday_day_data_not_exist===>~w", [_Info]), undefined.

get_charge(1) -> {1101, [{10403,10},{37001,2},{10002,3},{1,1000000}]};
get_charge(_)->undefined.

get_buy_info(1) -> {[{80120,1}], [{3,100}]};
get_buy_info(2) -> {[{80120,5}], [{10450,250}]};
get_buy_info(3) -> {[{80120,5}], [{37001,5}]};
get_buy_info(4) -> {[{80120,5}], [{10403,1}]};
get_buy_info(5) -> {[{80120,10}], [{38092,1}]};
get_buy_info(6) -> {[{80120,10}], [{37002,2}]};
get_buy_info(7) -> {[{80120,10}], [{14001,1}]};
get_buy_info(8) -> {[{80120,20}], [{10453,1}]};
get_buy_info(9) -> {[{80120,20}], [{29905,50}]};
get_buy_info(10) -> {[{80120,30}], [{27905,50}]};
get_buy_info(_Info)-> ?ERR("get_buy_info_data_not_exist===>~w", [_Info]), undefined.

list()->[1, 2, 3, 4, 5, 6, 7, 8, 9, 10].

get_limit_info(1) -> {1, 14};
get_limit_info(2) -> {3, 42};
get_limit_info(3) -> {3, 42};
get_limit_info(4) -> {3, 42};
get_limit_info(5) -> {0, 10};
get_limit_info(6) -> {0, 20};
get_limit_info(7) -> {0, 10};
get_limit_info(8) -> {0, 5};
get_limit_info(9) -> {0, 1};
get_limit_info(10) -> {0, 1};
get_limit_info(_Info)-> ?ERR("get_limit_info_data_not_exist===>~w", [_Info]), undefined.

get(1) -> 
	#{
		day => 1
		,name => ?T("第一天")
		,rewards => [{10403,1},{29905,5}]
	};
get(2) -> 
	#{
		day => 2
		,name => ?T("第二天")
		,rewards => [{3,200},{29905,5}]
	};
get(3) -> 
	#{
		day => 3
		,name => ?T("第三天")
		,rewards => [{37001,5},{29905,5}]
	};
get(4) -> 
	#{
		day => 4
		,name => ?T("第四天")
		,rewards => [{10403,1},{29905,5}]
	};
get(5) -> 
	#{
		day => 5
		,name => ?T("第五天")
		,rewards => [{10450,200},{29905,10}]
	};
get(6) -> 
	#{
		day => 6
		,name => ?T("第六天")
		,rewards => [{72001,20},{29905,10}]
	};
get(7) -> 
	#{
		day => 7
		,name => ?T("第七天")
		,rewards => [{50908,1},{29905,10}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

max_day()->7.

days()->[7, 6, 5, 4, 3, 2, 1].

discount_info({0, 1}) -> {1, [{37001,2},{10002,3},{10001,100},{80120,1}]};
discount_info({1102, 1}) -> {3, [{10403,3},{72001,30},{37001,2},{80120,5}]};
discount_info({1103, 1}) -> {3, [{10403,7},{10450,500},{10001,300},{80120,12}]};
discount_info({1104, 1}) -> {3, [{14001,2},{37002,1},{1,1000000},{80120,24}]};
discount_info({1105, 1}) -> {3, [{29905,50},{14001,2},{38081,1},{80120,65}]};
discount_info({1106, 1}) -> {2, [{14001,5},{37002,5},{1,5000000},{80120,88}]};
discount_info({1107, 1}) -> {1, [{29906,50},{14001,5},{38061,1},{80120,128}]};
discount_info(_)->undefined.

get_quest(1001) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1001
		,f_id = 1
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80120,1}]
	};
get_quest(1002) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1002
		,f_id = 2
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
		,award = [{80120,1}]
	};
get_quest(1003) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1003
		,f_id = 3
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_recruit, target = 0, target_val = 3, param = []}]
		,award = [{80120,2}]
	};
get_quest(1004) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1004
		,f_id = 4
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 3, param = []}]
		,award = [{80120,2}]
	};
get_quest(1005) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1005
		,f_id = 5
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
		,award = [{80120,2}]
	};
get_quest(1006) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1006
		,f_id = 6
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
		,award = [{80120,2}]
	};
get_quest(1007) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1007
		,f_id = 7
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80120,2}]
	};
get_quest(1008) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1008
		,f_id = 8
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = []}]
		,award = [{80120,5}]
	};
get_quest(1009) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1009
		,f_id = 9
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 2, param = []}]
		,award = [{80120,5}]
	};
get_quest(1010) -> 
	#holiday_return_feat_data{
		period = 1
		,id = 1010
		,f_id = 10
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 3, target_val = 1, param = [pass]}]
		,award = [{80120,5}]
	};
get_quest(_Info)-> ?ERR("get_quest_data_not_exist===>~w", [_Info]), undefined.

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
get_id(_Info)-> ?ERR("get_id_data_not_exist===>~w", [_Info]), undefined.

get_max_day(101) -> 14;
get_max_day(102) -> 14;
get_max_day(103) -> 14;
get_max_day(104) -> 16;
get_max_day(105) -> 14;
get_max_day(_Info)-> ?ERR("get_max_day_data_not_exist===>~w", [_Info]), undefined.