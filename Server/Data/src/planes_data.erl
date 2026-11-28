%%----------------------------------------------------
%% 此文件由数据工具生成 planes_data.xml
%% 配置数据
%%----------------------------------------------------
-module(planes_data).
-export([
	get_const/1,
	get_map_id/1,
	get_event_id/0,
	get_events/1,
	get_evt/1,
	get_event_type/1,
	get_floor_reward/1,
	get_group/1,
	get_reward/1,
	get_robot_ids/1,
	get_guard_ext/1,
	get_monster_ids/1,
	get_buffs/0,
	get_buff/1,
	get_buff_client/1,
	get_session/1,
	get_buff_attr/1,
	get_businessman/0,
	get_businessman_item/1,
	get_match_power_type/0,
	get_macth_limit_match_power/1,
	get_macth_limit_match_power_robot/1,
	get_match_group_rand_list/1,
	get_match_pos_rand_list/1,
	get_event_name/1,
	get_guard_match/1,
	get_buff_group/1
]).
-include("common.hrl").
-include("planes.hrl").

get_const(planes_start_unixtime) -> {{2019,12,17},{5, 0, 0}}; %% ?T("起始时间")
get_const(planes_update_day) -> 2; %% ?T("刷新天数")
get_const(planes_filter_condition) -> {1,1,0}; %% val_not_exist
get_const(planes_calculating_coefficient) -> 5000; %% ?T("玩家匹配战力取值系数1")
get_const(planes_minimum_effectiveness) -> 10000; %% ?T("玩家匹配战力取值系数2（对应公式中的副本最低战力）")
get_const(planes_open_lev) -> 30; %% ?T("玩法达30级开启")
get_const(planes_number_player) -> 10; %% ?T("租借英雄匹配玩家数量")
get_const(planes_correction_factor) -> 1; %% ?T("租借英雄匹配英雄修正系数")
get_const(planes_combat_section) -> {850,1150}; %% ?T("租借英雄玩家战力匹配区间")
get_const(planes_rule) -> 0; %% ?T("1.位面开启时间为00:00，每48小时重置1次，重置前10分钟玩家将不能触发事件。\n2.重置后所有<div fontcolor=#d95014>事件将重新生成</div>，本轮累计获得的<div fontcolor=#d95014>遗物将消失</div>。\n3.玩家可以前往与当前格子<div fontcolor=#d95014>相邻的格子</div>进行探索。\n4.玩家每到达一个格子，同一行的其它格子将会被摧毁，请谨慎选择路线。\n5.击败位面守卫获得的<div fontcolor=#d95014>征战勋章</div>可以在<div fontcolor=#d95014>征战商店</div>中使用，兑换相应商品。\n6.遗物是一种特殊物品，只有在位面中可以生效和查看，不会对迷宫外的战斗有效果。\n7.更多奖励意味着更高的风险，通过<div fontcolor=#d95014>雇佣</div>借助好友的力量，能使旅途变得更平坦。")
get_const(planes_skip_battle_lev) -> 80; %% ?T("玩家到达80级开启")
get_const(planes_upper_limit_lev) -> 31; %% ?T("守卫匹配等级上限（弃用字段）")
get_const(planes_lower_limit_lev) -> 31; %% ?T("守卫匹配等级下限（弃用字段）")
get_const(planes_forever_rock_itemid) -> 10034; %% ?T("永恒晶石消耗的itemid")
get_const(planes_forever_dock_desc) -> 0; %% ?T("1.永恒晶石可以让所有英雄（包括雇佣的英雄和阵亡英雄）<div fontcolor=#d95014>恢复全部生命</div>\n2.通过<div fontcolor=#d95014>竞技积分商店和活动</div>可以获得永恒晶石\n3.未使用的永恒晶石不会随着位面的重置而消失")
get_const(planes_first_time_tips) -> {1001}; %% ?T("本次位面征战遇到的敌人，<div fontcolor=#d95014>不会随玩家强弱变化</div>")
get_const(planes_max_floor) -> 3; %% ?T("最大层数")
get_const(planes_first_map_max_power) -> 300000; %% ?T("使用第一地图的最小战力")
get_const(planes_difficult_max_power) -> 300000; %% ?T("开启选择难度的最小战力")
get_const(planes_faction_weight) -> 300; %% ?T("派系权重增加值")
get_const(planes_public_weight) -> 0.3; %% ?T("公共权重增加值")
get_const(planes_minimum_num) -> 30; %% ?T("保底机器人抽取最低数量")
get_const(planes_buff_partner_num) -> 7; %% ?T("玩家英雄背包战力前7名")
get_const(planes_buff_coefficient) -> 600; %% ?T("修正系数0.6")
get_const(planes_difficult_limit_lev) -> 300; %% ?T("困难难度开启的解锁条件：试练塔n层")
get_const(planes_task_limit_lev) -> 20; %% ?T("征战之证解锁条件：试练塔n层")
get_const(planes_reward_rate) -> {1000,2000}; %% ?T("奖励系数 {简单,困难}  千分比")
get_const(planes_challenge_rate) -> {1000,1500}; %% ?T("难度系数 {简单,困难}  千分比")
get_const(planes_feat_list) -> {46800,46810,46820,46830,46840}; %% ?T("通关成就列表")
get_const(planes_min_combat) -> 2000; %% ?T("雇佣时，最低匹配战力（个人最高战力/5不会小于该值）")
get_const(planes_lev_battle_min) -> 35; %% ?T("守卫等级匹配下限")
get_const(planes_lev_battle_max) -> 20; %% ?T("守卫等级匹配上限")
get_const(reborn_desc) -> 1; %% ?T("可以随机复活一位已阵亡的英雄并回复其<div fontcolor=289b14>70%</div>的生命值，若当前无阵亡英雄则回复生命值最低的一位英雄<div fontcolor=289b14>100%</div>的生命")
get_const(cure_desc) -> 1; %% ?T("浸泡泉水可使所有存活的英雄恢复<div fontcolor=289b14>30%</div>的生命值，泉水仅可使用一次")
get_const(planes_spar_atk_radio) -> 1300; %% ?T("永恒晶石加成比例（千分比）")
get_const(formation_role_13_start_num) -> 3; %% ?T("允许队伍中拥有的13星英雄最大数量")
get_const(_)->undefined.

get_map_id({1, 1}) -> {1001, 2001};
get_map_id({2, 1}) -> {1002, 2002};
get_map_id({3, 1}) -> {1003, 2003};
get_map_id({3, 2}) -> {1004, 2004};
get_map_id(_Info)-> ?ERR("get_map_id_data_not_exist===>~w", [_Info]), undefined.

get_event_id()->[{2004, 9, 0, 0, 8411, 0, 0}, {2004, 8, 0, 8410, 0, 8410, 0}, {2004, 7, 8409, 0, 84092, 0, 84093}, {2004, 6, 0, 8408, 0, 8408, 0}, {2004, 5, 8407, 0, 84072, 0, 84073}, {2004, 4, 0, 8404, 0, 8404, 0}, {2004, 3, 8403, 0, 8403, 0, 8403}, {2004, 2, 0, 8402, 0, 8402, 0}, {2004, 1, 0, 0, 1001, 0, 0}, {2003, 9, 0, 0, 8311, 0, 0}, {2003, 8, 0, 8310, 0, 8310, 0}, {2003, 7, 8309, 0, 8309, 0, 8309}, {2003, 6, 0, 8308, 0, 8308, 0}, {2003, 5, 8307, 0, 83072, 0, 83073}, {2003, 4, 0, 8304, 0, 8304, 0}, {2003, 3, 8303, 0, 8303, 0, 8303}, {2003, 2, 0, 8302, 0, 8302, 0}, {2003, 1, 0, 0, 1001, 0, 0}, {2002, 9, 0, 0, 8211, 0, 0}, {2002, 8, 0, 8210, 0, 8210, 0}, {2002, 7, 8209, 0, 82092, 0, 82093}, {2002, 6, 0, 8208, 0, 8208, 0}, {2002, 5, 8205, 0, 82052, 0, 82053}, {2002, 4, 0, 8204, 0, 8204, 0}, {2002, 3, 8203, 0, 8203, 0, 8203}, {2002, 2, 0, 8202, 0, 8202, 0}, {2002, 1, 0, 0, 1001, 0, 0}, {2001, 9, 0, 0, 8111, 0, 0}, {2001, 8, 0, 8110, 0, 8110, 0}, {2001, 7, 8109, 0, 8109, 0, 8109}, {2001, 6, 0, 8108, 0, 8108, 0}, {2001, 5, 8107, 0, 8107, 0, 8107}, {2001, 4, 0, 8106, 0, 8106, 0}, {2001, 3, 8103, 0, 81032, 0, 81033}, {2001, 2, 0, 8102, 0, 8102, 0}, {2001, 1, 0, 0, 1001, 0, 0}, {1004, 9, 0, 0, 7411, 0, 0}, {1004, 8, 0, 7410, 0, 7410, 0}, {1004, 7, 7409, 0, 74092, 0, 74093}, {1004, 6, 0, 7408, 0, 7408, 0}, {1004, 5, 7407, 0, 74072, 0, 74073}, {1004, 4, 0, 7404, 0, 7404, 0}, {1004, 3, 7403, 0, 7403, 0, 7403}, {1004, 2, 0, 7402, 0, 7402, 0}, {1004, 1, 0, 0, 1001, 0, 0}, {1003, 9, 0, 0, 7311, 0, 0}, {1003, 8, 0, 7310, 0, 7310, 0}, {1003, 7, 7309, 0, 7309, 0, 7309}, {1003, 6, 0, 7308, 0, 7308, 0}, {1003, 5, 7307, 0, 73072, 0, 73073}, {1003, 4, 0, 7304, 0, 7304, 0}, {1003, 3, 7303, 0, 7303, 0, 7303}, {1003, 2, 0, 7302, 0, 7302, 0}, {1003, 1, 0, 0, 1001, 0, 0}, {1002, 9, 0, 0, 7211, 0, 0}, {1002, 8, 0, 7210, 0, 7210, 0}, {1002, 7, 7209, 0, 72092, 0, 72093}, {1002, 6, 0, 7208, 0, 7208, 0}, {1002, 5, 7205, 0, 72052, 0, 72053}, {1002, 4, 0, 7204, 0, 7204, 0}, {1002, 3, 7203, 0, 7203, 0, 7203}, {1002, 2, 0, 7202, 0, 7202, 0}, {1002, 1, 0, 0, 1001, 0, 0}, {1001, 9, 0, 0, 7111, 0, 0}, {1001, 8, 0, 7110, 0, 7110, 0}, {1001, 7, 7109, 0, 7109, 0, 7109}, {1001, 6, 0, 7108, 0, 7108, 0}, {1001, 5, 7107, 0, 7107, 0, 7107}, {1001, 4, 0, 7106, 0, 7106, 0}, {1001, 3, 7103, 0, 71032, 0, 71033}, {1001, 2, 0, 7102, 0, 7102, 0}, {1001, 1, 0, 0, 1001, 0, 0}].

get_events(1001) -> [{0,1000,1}];
get_events(7102) -> [{710201, 100, 1},{710205, 100, 1}];
get_events(7103) -> [{710305, 100, 1}];
get_events(71032) -> [{710302, 100, 1}];
get_events(71033) -> [{710301, 100, 1}];
get_events(7104) -> [{710402, 100, 1},{710405, 100, 1}];
get_events(7105) -> [{710502, 100, 2},{710501, 100, 1}];
get_events(7106) -> [{710602, 100, 1},{710603, 100, 1}];
get_events(7107) -> [{710702, 100, 2},{710701, 100, 1}];
get_events(7108) -> [{710803, 100, 1},{710802, 100, 1}];
get_events(7109) -> [{710902, 100, 2},{710905, 100, 1}];
get_events(7110) -> [{711003, 100, 1},{711004, 100, 1}];
get_events(7111) -> [{711101, 100, 1}];
get_events(7202) -> [{720203, 100, 1},{720201, 100, 1}];
get_events(7203) -> [{720302, 100, 2},{720301, 100, 1}];
get_events(7204) -> [{720403, 100, 1},{720405, 100, 1}];
get_events(7205) -> [{720505, 100, 1}];
get_events(72052) -> [{720502, 100, 1}];
get_events(72053) -> [{720506, 100, 1}];
get_events(7206) -> [{720601, 100, 1},{720602, 100, 1}];
get_events(7207) -> [{720703, 100, 1},{720702, 100, 1},{720701, 100, 1}];
get_events(7208) -> [{720801, 100, 1},{720802, 100, 1}];
get_events(7209) -> [{720905, 100, 1}];
get_events(72092) -> [{720902, 100, 1}];
get_events(72093) -> [{720901, 100, 1}];
get_events(7210) -> [{721004, 100, 1},{721003, 100, 1}];
get_events(7211) -> [{721101, 100, 1}];
get_events(7302) -> [{730203, 100, 1},{730204, 100, 1}];
get_events(7303) -> [{730301, 100, 1},{730302, 100, 2}];
get_events(7304) -> [{730406, 100, 1},{730403, 100, 1}];
get_events(7305) -> [{730502, 100, 2},{730501, 100, 1}];
get_events(7306) -> [{730601, 100, 1},{730602, 100, 1}];
get_events(7307) -> [{730704, 100, 1}];
get_events(73072) -> [{730702, 100, 2}];
get_events(73073) -> [{730702, 100, 2}];
get_events(7308) -> [{730801, 100, 1},{730805, 100, 1}];
get_events(7309) -> [{730902, 100, 3}];
get_events(7310) -> [{731003, 100, 1},{731004, 100, 1}];
get_events(7311) -> [{731101, 100, 1}];
get_events(7402) -> [{740203, 100, 1},{740204, 100, 1}];
get_events(7403) -> [{740301, 100, 1},{740302, 100, 2}];
get_events(7404) -> [{740406, 100, 1},{740403, 100, 1}];
get_events(7405) -> [{740502, 100, 2},{740501, 100, 1}];
get_events(7406) -> [{740601, 100, 1},{740602, 100, 1}];
get_events(7407) -> [{740704, 100, 1}];
get_events(74072) -> [{740702, 100, 2}];
get_events(74073) -> [{740702, 100, 2}];
get_events(7408) -> [{740801, 100, 1},{740805, 100, 1}];
get_events(7409) -> [{740902, 100, 2}];
get_events(74092) -> [{740907, 100, 1}];
get_events(74093) -> [{740902, 100, 2}];
get_events(7410) -> [{741003, 100, 1},{741004, 100, 1}];
get_events(7411) -> [{741101, 100, 1}];
get_events(8102) -> [{810201, 100, 1},{810205, 100, 1}];
get_events(8103) -> [{810305, 100, 1}];
get_events(81032) -> [{810302, 100, 1}];
get_events(81033) -> [{810301, 100, 1}];
get_events(8104) -> [{810402, 100, 1},{810405, 100, 1}];
get_events(8105) -> [{810502, 100, 2},{810501, 100, 1}];
get_events(8106) -> [{810602, 100, 1},{810603, 100, 1}];
get_events(8107) -> [{810702, 100, 2},{810701, 100, 1}];
get_events(8108) -> [{810803, 100, 1},{810802, 100, 1}];
get_events(8109) -> [{810902, 100, 2},{810905, 100, 1}];
get_events(8110) -> [{811003, 100, 1},{811004, 100, 1}];
get_events(8111) -> [{811101, 100, 1}];
get_events(8202) -> [{820203, 100, 1},{820201, 100, 1}];
get_events(8203) -> [{820302, 100, 2},{820301, 100, 1}];
get_events(8204) -> [{820403, 100, 1},{820405, 100, 1}];
get_events(8205) -> [{820505, 100, 1}];
get_events(82052) -> [{820502, 100, 1}];
get_events(82053) -> [{820506, 100, 1}];
get_events(8206) -> [{820601, 100, 1},{820602, 100, 1}];
get_events(8207) -> [{820703, 100, 1},{820702, 100, 1},{820701, 100, 1}];
get_events(8208) -> [{820801, 100, 1},{820802, 100, 1}];
get_events(8209) -> [{820905, 100, 1}];
get_events(82092) -> [{820902, 100, 1}];
get_events(82093) -> [{820901, 100, 1}];
get_events(8210) -> [{821004, 100, 1},{821003, 100, 1}];
get_events(8211) -> [{821101, 100, 1}];
get_events(8302) -> [{830203, 100, 1},{830204, 100, 1}];
get_events(8303) -> [{830301, 100, 1},{830302, 100, 2}];
get_events(8304) -> [{830406, 100, 1},{830403, 100, 1}];
get_events(8305) -> [{830502, 100, 2},{830501, 100, 1}];
get_events(8306) -> [{830601, 100, 1},{830602, 100, 1}];
get_events(8307) -> [{830704, 100, 1}];
get_events(83072) -> [{830702, 100, 2}];
get_events(83073) -> [{830702, 100, 2}];
get_events(8308) -> [{830801, 100, 1},{830805, 100, 1}];
get_events(8309) -> [{830902, 100, 3}];
get_events(8310) -> [{831003, 100, 1},{831004, 100, 1}];
get_events(8311) -> [{831101, 100, 1}];
get_events(8402) -> [{840203, 100, 1},{840204, 100, 1}];
get_events(8403) -> [{840301, 100, 1},{840302, 100, 2}];
get_events(8404) -> [{840406, 100, 1},{840403, 100, 1}];
get_events(8405) -> [{840502, 100, 2},{840501, 100, 1}];
get_events(8406) -> [{840601, 100, 1},{840602, 100, 1}];
get_events(8407) -> [{840704, 100, 1}];
get_events(84072) -> [{840702, 100, 2}];
get_events(84073) -> [{840702, 100, 2}];
get_events(8408) -> [{840801, 100, 1},{840805, 100, 1}];
get_events(8409) -> [{840902, 100, 2}];
get_events(84092) -> [{840907, 100, 1}];
get_events(84093) -> [{840902, 100, 2}];
get_events(8410) -> [{841003, 100, 1},{841004, 100, 1}];
get_events(8411) -> [{841101, 100, 1}];
get_events(_)->undefined.

get_evt(0) -> 
	#planes_evt_data{
		id = 0
		,type = 0
		,exchange_id = 0
		,group_id = 0
	};
get_evt(710201) -> 
	#planes_evt_data{
		id = 710201
		,type = 1
		,ext = [{radio,1000},{group,10101},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1001]
		,exchange_id = 3021
		,group_id = 2
	};
get_evt(710202) -> 
	#planes_evt_data{
		id = 710202
		,type = 1
		,ext = [{radio,1000},{group,10201},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1101]
		,exchange_id = 3022
		,group_id = 2
	};
get_evt(710203) -> 
	#planes_evt_data{
		id = 710203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 2
	};
get_evt(710204) -> 
	#planes_evt_data{
		id = 710204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 2
	};
get_evt(710205) -> 
	#planes_evt_data{
		id = 710205
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 2
	};
get_evt(710206) -> 
	#planes_evt_data{
		id = 710206
		,type = 7
		,exchange_id = 0
		,group_id = 2
	};
get_evt(710301) -> 
	#planes_evt_data{
		id = 710301
		,type = 1
		,ext = [{radio,1000},{group,10102},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1002]
		,exchange_id = 3021
		,group_id = 3
	};
get_evt(710302) -> 
	#planes_evt_data{
		id = 710302
		,type = 1
		,ext = [{radio,1000},{group,10202},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1102]
		,exchange_id = 3022
		,group_id = 3
	};
get_evt(710303) -> 
	#planes_evt_data{
		id = 710303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 3
	};
get_evt(710304) -> 
	#planes_evt_data{
		id = 710304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 3
	};
get_evt(710305) -> 
	#planes_evt_data{
		id = 710305
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 3
	};
get_evt(710306) -> 
	#planes_evt_data{
		id = 710306
		,type = 7
		,exchange_id = 0
		,group_id = 3
	};
get_evt(710401) -> 
	#planes_evt_data{
		id = 710401
		,type = 1
		,ext = [{radio,1000},{group,10103},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1003]
		,exchange_id = 3021
		,group_id = 4
	};
get_evt(710402) -> 
	#planes_evt_data{
		id = 710402
		,type = 1
		,ext = [{radio,1000},{group,10203},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1103]
		,exchange_id = 3022
		,group_id = 4
	};
get_evt(710403) -> 
	#planes_evt_data{
		id = 710403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 4
	};
get_evt(710404) -> 
	#planes_evt_data{
		id = 710404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 4
	};
get_evt(710405) -> 
	#planes_evt_data{
		id = 710405
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 4
	};
get_evt(710406) -> 
	#planes_evt_data{
		id = 710406
		,type = 7
		,exchange_id = 0
		,group_id = 4
	};
get_evt(710501) -> 
	#planes_evt_data{
		id = 710501
		,type = 1
		,ext = [{radio,1000},{group,10104},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1004]
		,exchange_id = 3021
		,group_id = 5
	};
get_evt(710502) -> 
	#planes_evt_data{
		id = 710502
		,type = 1
		,ext = [{radio,1000},{group,10204},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1104]
		,exchange_id = 3022
		,group_id = 5
	};
get_evt(710503) -> 
	#planes_evt_data{
		id = 710503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 5
	};
get_evt(710504) -> 
	#planes_evt_data{
		id = 710504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 5
	};
get_evt(710505) -> 
	#planes_evt_data{
		id = 710505
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 5
	};
get_evt(710506) -> 
	#planes_evt_data{
		id = 710506
		,type = 7
		,exchange_id = 0
		,group_id = 5
	};
get_evt(710601) -> 
	#planes_evt_data{
		id = 710601
		,type = 1
		,ext = [{radio,1000},{group,10105},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1005]
		,exchange_id = 3021
		,group_id = 6
	};
get_evt(710602) -> 
	#planes_evt_data{
		id = 710602
		,type = 1
		,ext = [{radio,1000},{group,10205},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1105]
		,exchange_id = 3022
		,group_id = 6
	};
get_evt(710603) -> 
	#planes_evt_data{
		id = 710603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 6
	};
get_evt(710604) -> 
	#planes_evt_data{
		id = 710604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 6
	};
get_evt(710605) -> 
	#planes_evt_data{
		id = 710605
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 6
	};
get_evt(710606) -> 
	#planes_evt_data{
		id = 710606
		,type = 7
		,exchange_id = 0
		,group_id = 6
	};
get_evt(710701) -> 
	#planes_evt_data{
		id = 710701
		,type = 1
		,ext = [{radio,1000},{group,10106},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1006]
		,exchange_id = 3021
		,group_id = 7
	};
get_evt(710702) -> 
	#planes_evt_data{
		id = 710702
		,type = 1
		,ext = [{radio,1000},{group,10206},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1106]
		,exchange_id = 3022
		,group_id = 7
	};
get_evt(710703) -> 
	#planes_evt_data{
		id = 710703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 7
	};
get_evt(710704) -> 
	#planes_evt_data{
		id = 710704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 7
	};
get_evt(710705) -> 
	#planes_evt_data{
		id = 710705
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 7
	};
get_evt(710706) -> 
	#planes_evt_data{
		id = 710706
		,type = 7
		,exchange_id = 0
		,group_id = 7
	};
get_evt(710801) -> 
	#planes_evt_data{
		id = 710801
		,type = 1
		,ext = [{radio,1000},{group,10107},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1007]
		,exchange_id = 3021
		,group_id = 8
	};
get_evt(710802) -> 
	#planes_evt_data{
		id = 710802
		,type = 1
		,ext = [{radio,1000},{group,10207},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1107]
		,exchange_id = 3022
		,group_id = 8
	};
get_evt(710803) -> 
	#planes_evt_data{
		id = 710803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 8
	};
get_evt(710804) -> 
	#planes_evt_data{
		id = 710804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 8
	};
get_evt(710805) -> 
	#planes_evt_data{
		id = 710805
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 8
	};
get_evt(710806) -> 
	#planes_evt_data{
		id = 710806
		,type = 7
		,exchange_id = 0
		,group_id = 8
	};
get_evt(710901) -> 
	#planes_evt_data{
		id = 710901
		,type = 1
		,ext = [{radio,1000},{group,10108},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1008]
		,exchange_id = 3021
		,group_id = 9
	};
get_evt(710902) -> 
	#planes_evt_data{
		id = 710902
		,type = 1
		,ext = [{radio,1000},{group,10208},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1108]
		,exchange_id = 3022
		,group_id = 9
	};
get_evt(710903) -> 
	#planes_evt_data{
		id = 710903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 9
	};
get_evt(710904) -> 
	#planes_evt_data{
		id = 710904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 9
	};
get_evt(710905) -> 
	#planes_evt_data{
		id = 710905
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 9
	};
get_evt(710906) -> 
	#planes_evt_data{
		id = 710906
		,type = 7
		,exchange_id = 0
		,group_id = 9
	};
get_evt(711001) -> 
	#planes_evt_data{
		id = 711001
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1008]
		,exchange_id = 3021
		,group_id = 10
	};
get_evt(711002) -> 
	#planes_evt_data{
		id = 711002
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1108]
		,exchange_id = 3022
		,group_id = 10
	};
get_evt(711003) -> 
	#planes_evt_data{
		id = 711003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 10
	};
get_evt(711004) -> 
	#planes_evt_data{
		id = 711004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 10
	};
get_evt(711005) -> 
	#planes_evt_data{
		id = 711005
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 10
	};
get_evt(711006) -> 
	#planes_evt_data{
		id = 711006
		,type = 7
		,exchange_id = 0
		,group_id = 10
	};
get_evt(711101) -> 
	#planes_evt_data{
		id = 711101
		,type = 1
		,ext = [{radio,1000},{group,30101},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1009]
		,exchange_id = 3023
		,group_id = 11
	};
get_evt(720201) -> 
	#planes_evt_data{
		id = 720201
		,type = 1
		,ext = [{radio,1000},{group,10111},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2001]
		,exchange_id = 3021
		,group_id = 12
	};
get_evt(720202) -> 
	#planes_evt_data{
		id = 720202
		,type = 1
		,ext = [{radio,1000},{group,10211},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2101]
		,exchange_id = 3022
		,group_id = 12
	};
get_evt(720203) -> 
	#planes_evt_data{
		id = 720203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 12
	};
get_evt(720204) -> 
	#planes_evt_data{
		id = 720204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 12
	};
get_evt(720205) -> 
	#planes_evt_data{
		id = 720205
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 12
	};
get_evt(720206) -> 
	#planes_evt_data{
		id = 720206
		,type = 7
		,exchange_id = 0
		,group_id = 12
	};
get_evt(720301) -> 
	#planes_evt_data{
		id = 720301
		,type = 1
		,ext = [{radio,1000},{group,10112},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2002]
		,exchange_id = 3021
		,group_id = 13
	};
get_evt(720302) -> 
	#planes_evt_data{
		id = 720302
		,type = 1
		,ext = [{radio,1000},{group,10212},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2102]
		,exchange_id = 3022
		,group_id = 13
	};
get_evt(720303) -> 
	#planes_evt_data{
		id = 720303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 13
	};
get_evt(720304) -> 
	#planes_evt_data{
		id = 720304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 13
	};
get_evt(720305) -> 
	#planes_evt_data{
		id = 720305
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 13
	};
get_evt(720306) -> 
	#planes_evt_data{
		id = 720306
		,type = 7
		,exchange_id = 0
		,group_id = 13
	};
get_evt(720401) -> 
	#planes_evt_data{
		id = 720401
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2002]
		,exchange_id = 3021
		,group_id = 14
	};
get_evt(720402) -> 
	#planes_evt_data{
		id = 720402
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2102]
		,exchange_id = 3022
		,group_id = 14
	};
get_evt(720403) -> 
	#planes_evt_data{
		id = 720403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 14
	};
get_evt(720404) -> 
	#planes_evt_data{
		id = 720404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 14
	};
get_evt(720405) -> 
	#planes_evt_data{
		id = 720405
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 14
	};
get_evt(720406) -> 
	#planes_evt_data{
		id = 720406
		,type = 7
		,exchange_id = 0
		,group_id = 14
	};
get_evt(720501) -> 
	#planes_evt_data{
		id = 720501
		,type = 1
		,ext = [{radio,1000},{group,10113},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2003]
		,exchange_id = 3021
		,group_id = 15
	};
get_evt(720502) -> 
	#planes_evt_data{
		id = 720502
		,type = 1
		,ext = [{radio,1000},{group,10213},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2103]
		,exchange_id = 3022
		,group_id = 15
	};
get_evt(720503) -> 
	#planes_evt_data{
		id = 720503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 15
	};
get_evt(720504) -> 
	#planes_evt_data{
		id = 720504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 15
	};
get_evt(720505) -> 
	#planes_evt_data{
		id = 720505
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 15
	};
get_evt(720506) -> 
	#planes_evt_data{
		id = 720506
		,type = 7
		,exchange_id = 0
		,group_id = 15
	};
get_evt(720601) -> 
	#planes_evt_data{
		id = 720601
		,type = 1
		,ext = [{radio,1000},{group,10114},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2004]
		,exchange_id = 3021
		,group_id = 16
	};
get_evt(720602) -> 
	#planes_evt_data{
		id = 720602
		,type = 1
		,ext = [{radio,1000},{group,10214},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2104]
		,exchange_id = 3022
		,group_id = 16
	};
get_evt(720603) -> 
	#planes_evt_data{
		id = 720603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 16
	};
get_evt(720604) -> 
	#planes_evt_data{
		id = 720604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 16
	};
get_evt(720605) -> 
	#planes_evt_data{
		id = 720605
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 16
	};
get_evt(720606) -> 
	#planes_evt_data{
		id = 720606
		,type = 7
		,exchange_id = 0
		,group_id = 16
	};
get_evt(720701) -> 
	#planes_evt_data{
		id = 720701
		,type = 1
		,ext = [{radio,1000},{group,10115},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2005]
		,exchange_id = 3021
		,group_id = 17
	};
get_evt(720702) -> 
	#planes_evt_data{
		id = 720702
		,type = 1
		,ext = [{radio,1000},{group,10215},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2105]
		,exchange_id = 3022
		,group_id = 17
	};
get_evt(720703) -> 
	#planes_evt_data{
		id = 720703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 17
	};
get_evt(720704) -> 
	#planes_evt_data{
		id = 720704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 17
	};
get_evt(720705) -> 
	#planes_evt_data{
		id = 720705
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 17
	};
get_evt(720706) -> 
	#planes_evt_data{
		id = 720706
		,type = 7
		,exchange_id = 0
		,group_id = 17
	};
get_evt(720801) -> 
	#planes_evt_data{
		id = 720801
		,type = 1
		,ext = [{radio,1000},{group,10116},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2006]
		,exchange_id = 3021
		,group_id = 18
	};
get_evt(720802) -> 
	#planes_evt_data{
		id = 720802
		,type = 1
		,ext = [{radio,1000},{group,10216},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2106]
		,exchange_id = 3022
		,group_id = 18
	};
get_evt(720803) -> 
	#planes_evt_data{
		id = 720803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 18
	};
get_evt(720804) -> 
	#planes_evt_data{
		id = 720804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 18
	};
get_evt(720805) -> 
	#planes_evt_data{
		id = 720805
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 18
	};
get_evt(720806) -> 
	#planes_evt_data{
		id = 720806
		,type = 7
		,exchange_id = 0
		,group_id = 18
	};
get_evt(720901) -> 
	#planes_evt_data{
		id = 720901
		,type = 1
		,ext = [{radio,1000},{group,10117},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2007]
		,exchange_id = 3021
		,group_id = 19
	};
get_evt(720902) -> 
	#planes_evt_data{
		id = 720902
		,type = 1
		,ext = [{radio,1000},{group,10217},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2107]
		,exchange_id = 3022
		,group_id = 19
	};
get_evt(720903) -> 
	#planes_evt_data{
		id = 720903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 19
	};
get_evt(720904) -> 
	#planes_evt_data{
		id = 720904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 19
	};
get_evt(720905) -> 
	#planes_evt_data{
		id = 720905
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 19
	};
get_evt(720906) -> 
	#planes_evt_data{
		id = 720906
		,type = 7
		,exchange_id = 0
		,group_id = 19
	};
get_evt(721001) -> 
	#planes_evt_data{
		id = 721001
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2007]
		,exchange_id = 3021
		,group_id = 20
	};
get_evt(721002) -> 
	#planes_evt_data{
		id = 721002
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2107]
		,exchange_id = 3022
		,group_id = 20
	};
get_evt(721003) -> 
	#planes_evt_data{
		id = 721003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 20
	};
get_evt(721004) -> 
	#planes_evt_data{
		id = 721004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 20
	};
get_evt(721005) -> 
	#planes_evt_data{
		id = 721005
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 20
	};
get_evt(721006) -> 
	#planes_evt_data{
		id = 721006
		,type = 7
		,exchange_id = 0
		,group_id = 20
	};
get_evt(721101) -> 
	#planes_evt_data{
		id = 721101
		,type = 1
		,ext = [{radio,1000},{group,30102},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [2008]
		,exchange_id = 3023
		,group_id = 21
	};
get_evt(730201) -> 
	#planes_evt_data{
		id = 730201
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 22
	};
get_evt(730202) -> 
	#planes_evt_data{
		id = 730202
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 22
	};
get_evt(730203) -> 
	#planes_evt_data{
		id = 730203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 22
	};
get_evt(730204) -> 
	#planes_evt_data{
		id = 730204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 22
	};
get_evt(730205) -> 
	#planes_evt_data{
		id = 730205
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 22
	};
get_evt(730206) -> 
	#planes_evt_data{
		id = 730206
		,type = 7
		,exchange_id = 0
		,group_id = 22
	};
get_evt(730301) -> 
	#planes_evt_data{
		id = 730301
		,type = 1
		,ext = [{radio,1000},{group,10121},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 23
	};
get_evt(730302) -> 
	#planes_evt_data{
		id = 730302
		,type = 1
		,ext = [{radio,1000},{group,10221},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 23
	};
get_evt(730303) -> 
	#planes_evt_data{
		id = 730303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 23
	};
get_evt(730304) -> 
	#planes_evt_data{
		id = 730304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 23
	};
get_evt(730305) -> 
	#planes_evt_data{
		id = 730305
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 23
	};
get_evt(730306) -> 
	#planes_evt_data{
		id = 730306
		,type = 7
		,exchange_id = 0
		,group_id = 23
	};
get_evt(730401) -> 
	#planes_evt_data{
		id = 730401
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 24
	};
get_evt(730402) -> 
	#planes_evt_data{
		id = 730402
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 24
	};
get_evt(730403) -> 
	#planes_evt_data{
		id = 730403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 24
	};
get_evt(730404) -> 
	#planes_evt_data{
		id = 730404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 24
	};
get_evt(730405) -> 
	#planes_evt_data{
		id = 730405
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 24
	};
get_evt(730406) -> 
	#planes_evt_data{
		id = 730406
		,type = 7
		,exchange_id = 0
		,group_id = 24
	};
get_evt(730501) -> 
	#planes_evt_data{
		id = 730501
		,type = 1
		,ext = [{radio,1000},{group,10122},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 25
	};
get_evt(730502) -> 
	#planes_evt_data{
		id = 730502
		,type = 1
		,ext = [{radio,1000},{group,10222},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 25
	};
get_evt(730503) -> 
	#planes_evt_data{
		id = 730503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 25
	};
get_evt(730504) -> 
	#planes_evt_data{
		id = 730504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 25
	};
get_evt(730505) -> 
	#planes_evt_data{
		id = 730505
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 25
	};
get_evt(730506) -> 
	#planes_evt_data{
		id = 730506
		,type = 7
		,exchange_id = 0
		,group_id = 25
	};
get_evt(730601) -> 
	#planes_evt_data{
		id = 730601
		,type = 1
		,ext = [{radio,1000},{group,10123},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3003]
		,exchange_id = 3021
		,group_id = 26
	};
get_evt(730602) -> 
	#planes_evt_data{
		id = 730602
		,type = 1
		,ext = [{radio,1000},{group,10223},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3103]
		,exchange_id = 3022
		,group_id = 26
	};
get_evt(730603) -> 
	#planes_evt_data{
		id = 730603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 26
	};
get_evt(730604) -> 
	#planes_evt_data{
		id = 730604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 26
	};
get_evt(730605) -> 
	#planes_evt_data{
		id = 730605
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 26
	};
get_evt(730606) -> 
	#planes_evt_data{
		id = 730606
		,type = 7
		,exchange_id = 0
		,group_id = 26
	};
get_evt(730701) -> 
	#planes_evt_data{
		id = 730701
		,type = 1
		,ext = [{radio,1000},{group,10124},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3004]
		,exchange_id = 3021
		,group_id = 27
	};
get_evt(730702) -> 
	#planes_evt_data{
		id = 730702
		,type = 1
		,ext = [{radio,1000},{group,10224},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3104]
		,exchange_id = 3022
		,group_id = 27
	};
get_evt(730703) -> 
	#planes_evt_data{
		id = 730703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 27
	};
get_evt(730704) -> 
	#planes_evt_data{
		id = 730704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 27
	};
get_evt(730705) -> 
	#planes_evt_data{
		id = 730705
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 27
	};
get_evt(730706) -> 
	#planes_evt_data{
		id = 730706
		,type = 7
		,exchange_id = 0
		,group_id = 27
	};
get_evt(730801) -> 
	#planes_evt_data{
		id = 730801
		,type = 1
		,ext = [{radio,1000},{group,10125},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3005]
		,exchange_id = 3021
		,group_id = 28
	};
get_evt(730802) -> 
	#planes_evt_data{
		id = 730802
		,type = 1
		,ext = [{radio,1000},{group,10225},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3105]
		,exchange_id = 3022
		,group_id = 28
	};
get_evt(730803) -> 
	#planes_evt_data{
		id = 730803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 28
	};
get_evt(730804) -> 
	#planes_evt_data{
		id = 730804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 28
	};
get_evt(730805) -> 
	#planes_evt_data{
		id = 730805
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 28
	};
get_evt(730806) -> 
	#planes_evt_data{
		id = 730806
		,type = 7
		,exchange_id = 0
		,group_id = 28
	};
get_evt(730901) -> 
	#planes_evt_data{
		id = 730901
		,type = 1
		,ext = [{radio,1000},{group,10126},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 29
	};
get_evt(730902) -> 
	#planes_evt_data{
		id = 730902
		,type = 1
		,ext = [{radio,1000},{group,10226},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 29
	};
get_evt(730903) -> 
	#planes_evt_data{
		id = 730903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 29
	};
get_evt(730904) -> 
	#planes_evt_data{
		id = 730904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 29
	};
get_evt(730905) -> 
	#planes_evt_data{
		id = 730905
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 29
	};
get_evt(730906) -> 
	#planes_evt_data{
		id = 730906
		,type = 7
		,exchange_id = 0
		,group_id = 29
	};
get_evt(731001) -> 
	#planes_evt_data{
		id = 731001
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 30
	};
get_evt(731002) -> 
	#planes_evt_data{
		id = 731002
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 30
	};
get_evt(731003) -> 
	#planes_evt_data{
		id = 731003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 30
	};
get_evt(731004) -> 
	#planes_evt_data{
		id = 731004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 30
	};
get_evt(731005) -> 
	#planes_evt_data{
		id = 731005
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 30
	};
get_evt(731006) -> 
	#planes_evt_data{
		id = 731006
		,type = 7
		,exchange_id = 0
		,group_id = 30
	};
get_evt(731101) -> 
	#planes_evt_data{
		id = 731101
		,type = 1
		,ext = [{radio,1000},{group,30103},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3007]
		,exchange_id = 0
		,group_id = 31
	};
get_evt(740201) -> 
	#planes_evt_data{
		id = 740201
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 32
	};
get_evt(740202) -> 
	#planes_evt_data{
		id = 740202
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 32
	};
get_evt(740203) -> 
	#planes_evt_data{
		id = 740203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 32
	};
get_evt(740204) -> 
	#planes_evt_data{
		id = 740204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 32
	};
get_evt(740205) -> 
	#planes_evt_data{
		id = 740205
		,type = 5
		,ext = [{num, 4},{group,1},{group,2}]
		,exchange_id = 0
		,group_id = 32
	};
get_evt(740206) -> 
	#planes_evt_data{
		id = 740206
		,type = 7
		,exchange_id = 0
		,group_id = 32
	};
get_evt(740301) -> 
	#planes_evt_data{
		id = 740301
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 33
	};
get_evt(740302) -> 
	#planes_evt_data{
		id = 740302
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 33
	};
get_evt(740303) -> 
	#planes_evt_data{
		id = 740303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 33
	};
get_evt(740304) -> 
	#planes_evt_data{
		id = 740304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 33
	};
get_evt(740305) -> 
	#planes_evt_data{
		id = 740305
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 33
	};
get_evt(740306) -> 
	#planes_evt_data{
		id = 740306
		,type = 7
		,exchange_id = 0
		,group_id = 33
	};
get_evt(740401) -> 
	#planes_evt_data{
		id = 740401
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 34
	};
get_evt(740402) -> 
	#planes_evt_data{
		id = 740402
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 34
	};
get_evt(740403) -> 
	#planes_evt_data{
		id = 740403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 34
	};
get_evt(740404) -> 
	#planes_evt_data{
		id = 740404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 34
	};
get_evt(740405) -> 
	#planes_evt_data{
		id = 740405
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 34
	};
get_evt(740406) -> 
	#planes_evt_data{
		id = 740406
		,type = 7
		,exchange_id = 0
		,group_id = 34
	};
get_evt(740501) -> 
	#planes_evt_data{
		id = 740501
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 35
	};
get_evt(740502) -> 
	#planes_evt_data{
		id = 740502
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 35
	};
get_evt(740503) -> 
	#planes_evt_data{
		id = 740503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 35
	};
get_evt(740504) -> 
	#planes_evt_data{
		id = 740504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 35
	};
get_evt(740505) -> 
	#planes_evt_data{
		id = 740505
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 35
	};
get_evt(740506) -> 
	#planes_evt_data{
		id = 740506
		,type = 7
		,exchange_id = 0
		,group_id = 35
	};
get_evt(740601) -> 
	#planes_evt_data{
		id = 740601
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3003]
		,exchange_id = 3021
		,group_id = 36
	};
get_evt(740602) -> 
	#planes_evt_data{
		id = 740602
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3103]
		,exchange_id = 3022
		,group_id = 36
	};
get_evt(740603) -> 
	#planes_evt_data{
		id = 740603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 36
	};
get_evt(740604) -> 
	#planes_evt_data{
		id = 740604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 36
	};
get_evt(740605) -> 
	#planes_evt_data{
		id = 740605
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 36
	};
get_evt(740606) -> 
	#planes_evt_data{
		id = 740606
		,type = 7
		,exchange_id = 0
		,group_id = 36
	};
get_evt(740701) -> 
	#planes_evt_data{
		id = 740701
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3004]
		,exchange_id = 3021
		,group_id = 37
	};
get_evt(740702) -> 
	#planes_evt_data{
		id = 740702
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3104]
		,exchange_id = 3022
		,group_id = 37
	};
get_evt(740703) -> 
	#planes_evt_data{
		id = 740703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 37
	};
get_evt(740704) -> 
	#planes_evt_data{
		id = 740704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 37
	};
get_evt(740705) -> 
	#planes_evt_data{
		id = 740705
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 37
	};
get_evt(740706) -> 
	#planes_evt_data{
		id = 740706
		,type = 7
		,exchange_id = 0
		,group_id = 37
	};
get_evt(740801) -> 
	#planes_evt_data{
		id = 740801
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3005]
		,exchange_id = 3021
		,group_id = 38
	};
get_evt(740802) -> 
	#planes_evt_data{
		id = 740802
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3105]
		,exchange_id = 3022
		,group_id = 38
	};
get_evt(740803) -> 
	#planes_evt_data{
		id = 740803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 38
	};
get_evt(740804) -> 
	#planes_evt_data{
		id = 740804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 38
	};
get_evt(740805) -> 
	#planes_evt_data{
		id = 740805
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 38
	};
get_evt(740806) -> 
	#planes_evt_data{
		id = 740806
		,type = 7
		,exchange_id = 0
		,group_id = 38
	};
get_evt(740901) -> 
	#planes_evt_data{
		id = 740901
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 39
	};
get_evt(740902) -> 
	#planes_evt_data{
		id = 740902
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 39
	};
get_evt(740903) -> 
	#planes_evt_data{
		id = 740903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(740904) -> 
	#planes_evt_data{
		id = 740904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(740905) -> 
	#planes_evt_data{
		id = 740905
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(740906) -> 
	#planes_evt_data{
		id = 740906
		,type = 7
		,exchange_id = 0
		,group_id = 39
	};
get_evt(740907) -> 
	#planes_evt_data{
		id = 740907
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [4001]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(741001) -> 
	#planes_evt_data{
		id = 741001
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 40
	};
get_evt(741002) -> 
	#planes_evt_data{
		id = 741002
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 40
	};
get_evt(741003) -> 
	#planes_evt_data{
		id = 741003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 40
	};
get_evt(741004) -> 
	#planes_evt_data{
		id = 741004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 40
	};
get_evt(741005) -> 
	#planes_evt_data{
		id = 741005
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 40
	};
get_evt(741006) -> 
	#planes_evt_data{
		id = 741006
		,type = 7
		,exchange_id = 0
		,group_id = 40
	};
get_evt(741101) -> 
	#planes_evt_data{
		id = 741101
		,type = 1
		,ext = [{radio,1000},{group,40301},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [3007]
		,exchange_id = 0
		,group_id = 41
	};
get_evt(810201) -> 
	#planes_evt_data{
		id = 810201
		,type = 2
		,ext = [{group,1101}]
		,reward_list = [1001]
		,exchange_id = 3021
		,group_id = 2
	};
get_evt(810202) -> 
	#planes_evt_data{
		id = 810202
		,type = 2
		,ext = [{group,2101}]
		,reward_list = [1101]
		,exchange_id = 3022
		,group_id = 2
	};
get_evt(810203) -> 
	#planes_evt_data{
		id = 810203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 2
	};
get_evt(810204) -> 
	#planes_evt_data{
		id = 810204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 2
	};
get_evt(810205) -> 
	#planes_evt_data{
		id = 810205
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 2
	};
get_evt(810206) -> 
	#planes_evt_data{
		id = 810206
		,type = 7
		,exchange_id = 0
		,group_id = 2
	};
get_evt(810301) -> 
	#planes_evt_data{
		id = 810301
		,type = 2
		,ext = [{group,1102}]
		,reward_list = [1002]
		,exchange_id = 3021
		,group_id = 3
	};
get_evt(810302) -> 
	#planes_evt_data{
		id = 810302
		,type = 2
		,ext = [{group,2102}]
		,reward_list = [1102]
		,exchange_id = 3022
		,group_id = 3
	};
get_evt(810303) -> 
	#planes_evt_data{
		id = 810303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 3
	};
get_evt(810304) -> 
	#planes_evt_data{
		id = 810304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 3
	};
get_evt(810305) -> 
	#planes_evt_data{
		id = 810305
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 3
	};
get_evt(810306) -> 
	#planes_evt_data{
		id = 810306
		,type = 7
		,exchange_id = 0
		,group_id = 3
	};
get_evt(810401) -> 
	#planes_evt_data{
		id = 810401
		,type = 2
		,ext = [{group,1103}]
		,reward_list = [1003]
		,exchange_id = 3021
		,group_id = 4
	};
get_evt(810402) -> 
	#planes_evt_data{
		id = 810402
		,type = 2
		,ext = [{group,2103}]
		,reward_list = [1103]
		,exchange_id = 3022
		,group_id = 4
	};
get_evt(810403) -> 
	#planes_evt_data{
		id = 810403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 4
	};
get_evt(810404) -> 
	#planes_evt_data{
		id = 810404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 4
	};
get_evt(810405) -> 
	#planes_evt_data{
		id = 810405
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 4
	};
get_evt(810406) -> 
	#planes_evt_data{
		id = 810406
		,type = 7
		,exchange_id = 0
		,group_id = 4
	};
get_evt(810501) -> 
	#planes_evt_data{
		id = 810501
		,type = 2
		,ext = [{group,1104}]
		,reward_list = [1004]
		,exchange_id = 3021
		,group_id = 5
	};
get_evt(810502) -> 
	#planes_evt_data{
		id = 810502
		,type = 2
		,ext = [{group,2104}]
		,reward_list = [1104]
		,exchange_id = 3022
		,group_id = 5
	};
get_evt(810503) -> 
	#planes_evt_data{
		id = 810503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 5
	};
get_evt(810504) -> 
	#planes_evt_data{
		id = 810504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 5
	};
get_evt(810505) -> 
	#planes_evt_data{
		id = 810505
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 5
	};
get_evt(810506) -> 
	#planes_evt_data{
		id = 810506
		,type = 7
		,exchange_id = 0
		,group_id = 5
	};
get_evt(810601) -> 
	#planes_evt_data{
		id = 810601
		,type = 2
		,ext = [{group,1103}]
		,reward_list = [1005]
		,exchange_id = 3021
		,group_id = 6
	};
get_evt(810602) -> 
	#planes_evt_data{
		id = 810602
		,type = 2
		,ext = [{group,2103}]
		,reward_list = [1105]
		,exchange_id = 3022
		,group_id = 6
	};
get_evt(810603) -> 
	#planes_evt_data{
		id = 810603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 6
	};
get_evt(810604) -> 
	#planes_evt_data{
		id = 810604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 6
	};
get_evt(810605) -> 
	#planes_evt_data{
		id = 810605
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 6
	};
get_evt(810606) -> 
	#planes_evt_data{
		id = 810606
		,type = 7
		,exchange_id = 0
		,group_id = 6
	};
get_evt(810701) -> 
	#planes_evt_data{
		id = 810701
		,type = 2
		,ext = [{group,1104}]
		,reward_list = [1006]
		,exchange_id = 3021
		,group_id = 7
	};
get_evt(810702) -> 
	#planes_evt_data{
		id = 810702
		,type = 2
		,ext = [{group,2104}]
		,reward_list = [1106]
		,exchange_id = 3022
		,group_id = 7
	};
get_evt(810703) -> 
	#planes_evt_data{
		id = 810703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 7
	};
get_evt(810704) -> 
	#planes_evt_data{
		id = 810704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 7
	};
get_evt(810705) -> 
	#planes_evt_data{
		id = 810705
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 7
	};
get_evt(810706) -> 
	#planes_evt_data{
		id = 810706
		,type = 7
		,exchange_id = 0
		,group_id = 7
	};
get_evt(810801) -> 
	#planes_evt_data{
		id = 810801
		,type = 2
		,ext = [{group,1105}]
		,reward_list = [1007]
		,exchange_id = 3021
		,group_id = 8
	};
get_evt(810802) -> 
	#planes_evt_data{
		id = 810802
		,type = 2
		,ext = [{group,2105}]
		,reward_list = [1107]
		,exchange_id = 3022
		,group_id = 8
	};
get_evt(810803) -> 
	#planes_evt_data{
		id = 810803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 8
	};
get_evt(810804) -> 
	#planes_evt_data{
		id = 810804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 8
	};
get_evt(810805) -> 
	#planes_evt_data{
		id = 810805
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 8
	};
get_evt(810806) -> 
	#planes_evt_data{
		id = 810806
		,type = 7
		,exchange_id = 0
		,group_id = 8
	};
get_evt(810901) -> 
	#planes_evt_data{
		id = 810901
		,type = 2
		,ext = [{group,1106}]
		,reward_list = [1008]
		,exchange_id = 3021
		,group_id = 9
	};
get_evt(810902) -> 
	#planes_evt_data{
		id = 810902
		,type = 2
		,ext = [{group,2106}]
		,reward_list = [1108]
		,exchange_id = 3022
		,group_id = 9
	};
get_evt(810903) -> 
	#planes_evt_data{
		id = 810903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 9
	};
get_evt(810904) -> 
	#planes_evt_data{
		id = 810904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 9
	};
get_evt(810905) -> 
	#planes_evt_data{
		id = 810905
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 9
	};
get_evt(810906) -> 
	#planes_evt_data{
		id = 810906
		,type = 7
		,exchange_id = 0
		,group_id = 9
	};
get_evt(811001) -> 
	#planes_evt_data{
		id = 811001
		,type = 2
		,ext = [{group,1106}]
		,reward_list = [1008]
		,exchange_id = 3021
		,group_id = 10
	};
get_evt(811002) -> 
	#planes_evt_data{
		id = 811002
		,type = 2
		,ext = [{group,2106}]
		,reward_list = [1108]
		,exchange_id = 3022
		,group_id = 10
	};
get_evt(811003) -> 
	#planes_evt_data{
		id = 811003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 10
	};
get_evt(811004) -> 
	#planes_evt_data{
		id = 811004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 10
	};
get_evt(811005) -> 
	#planes_evt_data{
		id = 811005
		,type = 5
		,ext = [{num, 4},{group,2}]
		,exchange_id = 0
		,group_id = 10
	};
get_evt(811006) -> 
	#planes_evt_data{
		id = 811006
		,type = 7
		,exchange_id = 0
		,group_id = 10
	};
get_evt(811101) -> 
	#planes_evt_data{
		id = 811101
		,type = 1
		,ext = [{radio,600},{group,40101},{strength,1000,{hp_max_per,1000},{atk_per,1000}}]
		,reward_list = [1009]
		,exchange_id = 3023
		,group_id = 11
	};
get_evt(820201) -> 
	#planes_evt_data{
		id = 820201
		,type = 2
		,ext = [{group,1201}]
		,reward_list = [2001]
		,exchange_id = 3021
		,group_id = 12
	};
get_evt(820202) -> 
	#planes_evt_data{
		id = 820202
		,type = 2
		,ext = [{group,2201}]
		,reward_list = [2101]
		,exchange_id = 3022
		,group_id = 12
	};
get_evt(820203) -> 
	#planes_evt_data{
		id = 820203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 12
	};
get_evt(820204) -> 
	#planes_evt_data{
		id = 820204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 12
	};
get_evt(820205) -> 
	#planes_evt_data{
		id = 820205
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 12
	};
get_evt(820206) -> 
	#planes_evt_data{
		id = 820206
		,type = 7
		,exchange_id = 0
		,group_id = 12
	};
get_evt(820301) -> 
	#planes_evt_data{
		id = 820301
		,type = 2
		,ext = [{group,1202}]
		,reward_list = [2002]
		,exchange_id = 3021
		,group_id = 13
	};
get_evt(820302) -> 
	#planes_evt_data{
		id = 820302
		,type = 2
		,ext = [{group,2202}]
		,reward_list = [2102]
		,exchange_id = 3022
		,group_id = 13
	};
get_evt(820303) -> 
	#planes_evt_data{
		id = 820303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 13
	};
get_evt(820304) -> 
	#planes_evt_data{
		id = 820304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 13
	};
get_evt(820305) -> 
	#planes_evt_data{
		id = 820305
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 13
	};
get_evt(820306) -> 
	#planes_evt_data{
		id = 820306
		,type = 7
		,exchange_id = 0
		,group_id = 13
	};
get_evt(820401) -> 
	#planes_evt_data{
		id = 820401
		,type = 2
		,ext = [{group,1202}]
		,reward_list = [2002]
		,exchange_id = 3021
		,group_id = 14
	};
get_evt(820402) -> 
	#planes_evt_data{
		id = 820402
		,type = 2
		,ext = [{group,2202}]
		,reward_list = [2102]
		,exchange_id = 3022
		,group_id = 14
	};
get_evt(820403) -> 
	#planes_evt_data{
		id = 820403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 14
	};
get_evt(820404) -> 
	#planes_evt_data{
		id = 820404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 14
	};
get_evt(820405) -> 
	#planes_evt_data{
		id = 820405
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 14
	};
get_evt(820406) -> 
	#planes_evt_data{
		id = 820406
		,type = 7
		,exchange_id = 0
		,group_id = 14
	};
get_evt(820501) -> 
	#planes_evt_data{
		id = 820501
		,type = 2
		,ext = [{group,1203}]
		,reward_list = [2003]
		,exchange_id = 3021
		,group_id = 15
	};
get_evt(820502) -> 
	#planes_evt_data{
		id = 820502
		,type = 2
		,ext = [{group,2203}]
		,reward_list = [2103]
		,exchange_id = 3022
		,group_id = 15
	};
get_evt(820503) -> 
	#planes_evt_data{
		id = 820503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 15
	};
get_evt(820504) -> 
	#planes_evt_data{
		id = 820504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 15
	};
get_evt(820505) -> 
	#planes_evt_data{
		id = 820505
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 15
	};
get_evt(820506) -> 
	#planes_evt_data{
		id = 820506
		,type = 7
		,exchange_id = 0
		,group_id = 15
	};
get_evt(820601) -> 
	#planes_evt_data{
		id = 820601
		,type = 2
		,ext = [{group,1204}]
		,reward_list = [2004]
		,exchange_id = 3021
		,group_id = 16
	};
get_evt(820602) -> 
	#planes_evt_data{
		id = 820602
		,type = 2
		,ext = [{group,2204}]
		,reward_list = [2104]
		,exchange_id = 3022
		,group_id = 16
	};
get_evt(820603) -> 
	#planes_evt_data{
		id = 820603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 16
	};
get_evt(820604) -> 
	#planes_evt_data{
		id = 820604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 16
	};
get_evt(820605) -> 
	#planes_evt_data{
		id = 820605
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 16
	};
get_evt(820606) -> 
	#planes_evt_data{
		id = 820606
		,type = 7
		,exchange_id = 0
		,group_id = 16
	};
get_evt(820701) -> 
	#planes_evt_data{
		id = 820701
		,type = 2
		,ext = [{group,1205}]
		,reward_list = [2005]
		,exchange_id = 3021
		,group_id = 17
	};
get_evt(820702) -> 
	#planes_evt_data{
		id = 820702
		,type = 2
		,ext = [{group,2205}]
		,reward_list = [2105]
		,exchange_id = 3022
		,group_id = 17
	};
get_evt(820703) -> 
	#planes_evt_data{
		id = 820703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 17
	};
get_evt(820704) -> 
	#planes_evt_data{
		id = 820704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 17
	};
get_evt(820705) -> 
	#planes_evt_data{
		id = 820705
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 17
	};
get_evt(820706) -> 
	#planes_evt_data{
		id = 820706
		,type = 7
		,exchange_id = 0
		,group_id = 17
	};
get_evt(820801) -> 
	#planes_evt_data{
		id = 820801
		,type = 2
		,ext = [{group,1204}]
		,reward_list = [2006]
		,exchange_id = 3021
		,group_id = 18
	};
get_evt(820802) -> 
	#planes_evt_data{
		id = 820802
		,type = 2
		,ext = [{group,2204}]
		,reward_list = [2106]
		,exchange_id = 3022
		,group_id = 18
	};
get_evt(820803) -> 
	#planes_evt_data{
		id = 820803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 18
	};
get_evt(820804) -> 
	#planes_evt_data{
		id = 820804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 18
	};
get_evt(820805) -> 
	#planes_evt_data{
		id = 820805
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 18
	};
get_evt(820806) -> 
	#planes_evt_data{
		id = 820806
		,type = 7
		,exchange_id = 0
		,group_id = 18
	};
get_evt(820901) -> 
	#planes_evt_data{
		id = 820901
		,type = 2
		,ext = [{group,1205}]
		,reward_list = [2007]
		,exchange_id = 3021
		,group_id = 19
	};
get_evt(820902) -> 
	#planes_evt_data{
		id = 820902
		,type = 2
		,ext = [{group,2205}]
		,reward_list = [2107]
		,exchange_id = 3022
		,group_id = 19
	};
get_evt(820903) -> 
	#planes_evt_data{
		id = 820903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 19
	};
get_evt(820904) -> 
	#planes_evt_data{
		id = 820904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 19
	};
get_evt(820905) -> 
	#planes_evt_data{
		id = 820905
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 19
	};
get_evt(820906) -> 
	#planes_evt_data{
		id = 820906
		,type = 7
		,exchange_id = 0
		,group_id = 19
	};
get_evt(821001) -> 
	#planes_evt_data{
		id = 821001
		,type = 2
		,ext = [{group,1205}]
		,reward_list = [2007]
		,exchange_id = 3021
		,group_id = 20
	};
get_evt(821002) -> 
	#planes_evt_data{
		id = 821002
		,type = 2
		,ext = [{group,2205}]
		,reward_list = [2107]
		,exchange_id = 3022
		,group_id = 20
	};
get_evt(821003) -> 
	#planes_evt_data{
		id = 821003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 20
	};
get_evt(821004) -> 
	#planes_evt_data{
		id = 821004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 20
	};
get_evt(821005) -> 
	#planes_evt_data{
		id = 821005
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 20
	};
get_evt(821006) -> 
	#planes_evt_data{
		id = 821006
		,type = 7
		,exchange_id = 0
		,group_id = 20
	};
get_evt(821101) -> 
	#planes_evt_data{
		id = 821101
		,type = 1
		,ext = [{radio,950},{group,40101},{strength,1300,{hp_max_per,1560},{atk_per,1040}}]
		,reward_list = [2008]
		,exchange_id = 3023
		,group_id = 21
	};
get_evt(830201) -> 
	#planes_evt_data{
		id = 830201
		,type = 2
		,ext = [{group,1311}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 22
	};
get_evt(830202) -> 
	#planes_evt_data{
		id = 830202
		,type = 2
		,ext = [{group,2311}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 22
	};
get_evt(830203) -> 
	#planes_evt_data{
		id = 830203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 22
	};
get_evt(830204) -> 
	#planes_evt_data{
		id = 830204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 22
	};
get_evt(830205) -> 
	#planes_evt_data{
		id = 830205
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 22
	};
get_evt(830206) -> 
	#planes_evt_data{
		id = 830206
		,type = 7
		,exchange_id = 0
		,group_id = 22
	};
get_evt(830301) -> 
	#planes_evt_data{
		id = 830301
		,type = 2
		,ext = [{group,1311}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 23
	};
get_evt(830302) -> 
	#planes_evt_data{
		id = 830302
		,type = 2
		,ext = [{group,2311}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 23
	};
get_evt(830303) -> 
	#planes_evt_data{
		id = 830303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 23
	};
get_evt(830304) -> 
	#planes_evt_data{
		id = 830304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 23
	};
get_evt(830305) -> 
	#planes_evt_data{
		id = 830305
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 23
	};
get_evt(830306) -> 
	#planes_evt_data{
		id = 830306
		,type = 7
		,exchange_id = 0
		,group_id = 23
	};
get_evt(830401) -> 
	#planes_evt_data{
		id = 830401
		,type = 2
		,ext = [{group,1311}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 24
	};
get_evt(830402) -> 
	#planes_evt_data{
		id = 830402
		,type = 2
		,ext = [{group,2311}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 24
	};
get_evt(830403) -> 
	#planes_evt_data{
		id = 830403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 24
	};
get_evt(830404) -> 
	#planes_evt_data{
		id = 830404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 24
	};
get_evt(830405) -> 
	#planes_evt_data{
		id = 830405
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 24
	};
get_evt(830406) -> 
	#planes_evt_data{
		id = 830406
		,type = 7
		,exchange_id = 0
		,group_id = 24
	};
get_evt(830501) -> 
	#planes_evt_data{
		id = 830501
		,type = 2
		,ext = [{group,1312}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 25
	};
get_evt(830502) -> 
	#planes_evt_data{
		id = 830502
		,type = 2
		,ext = [{group,2312}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 25
	};
get_evt(830503) -> 
	#planes_evt_data{
		id = 830503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 25
	};
get_evt(830504) -> 
	#planes_evt_data{
		id = 830504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 25
	};
get_evt(830505) -> 
	#planes_evt_data{
		id = 830505
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 25
	};
get_evt(830506) -> 
	#planes_evt_data{
		id = 830506
		,type = 7
		,exchange_id = 0
		,group_id = 25
	};
get_evt(830601) -> 
	#planes_evt_data{
		id = 830601
		,type = 2
		,ext = [{group,1312}]
		,reward_list = [3003]
		,exchange_id = 3021
		,group_id = 26
	};
get_evt(830602) -> 
	#planes_evt_data{
		id = 830602
		,type = 2
		,ext = [{group,2312}]
		,reward_list = [3103]
		,exchange_id = 3022
		,group_id = 26
	};
get_evt(830603) -> 
	#planes_evt_data{
		id = 830603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 26
	};
get_evt(830604) -> 
	#planes_evt_data{
		id = 830604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 26
	};
get_evt(830605) -> 
	#planes_evt_data{
		id = 830605
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 26
	};
get_evt(830606) -> 
	#planes_evt_data{
		id = 830606
		,type = 7
		,exchange_id = 0
		,group_id = 26
	};
get_evt(830701) -> 
	#planes_evt_data{
		id = 830701
		,type = 2
		,ext = [{group,1312}]
		,reward_list = [3004]
		,exchange_id = 3021
		,group_id = 27
	};
get_evt(830702) -> 
	#planes_evt_data{
		id = 830702
		,type = 2
		,ext = [{group,2312}]
		,reward_list = [3104]
		,exchange_id = 3022
		,group_id = 27
	};
get_evt(830703) -> 
	#planes_evt_data{
		id = 830703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 27
	};
get_evt(830704) -> 
	#planes_evt_data{
		id = 830704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 27
	};
get_evt(830705) -> 
	#planes_evt_data{
		id = 830705
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 27
	};
get_evt(830706) -> 
	#planes_evt_data{
		id = 830706
		,type = 7
		,exchange_id = 0
		,group_id = 27
	};
get_evt(830801) -> 
	#planes_evt_data{
		id = 830801
		,type = 2
		,ext = [{group,1313}]
		,reward_list = [3005]
		,exchange_id = 3021
		,group_id = 28
	};
get_evt(830802) -> 
	#planes_evt_data{
		id = 830802
		,type = 2
		,ext = [{group,2313}]
		,reward_list = [3105]
		,exchange_id = 3022
		,group_id = 28
	};
get_evt(830803) -> 
	#planes_evt_data{
		id = 830803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 28
	};
get_evt(830804) -> 
	#planes_evt_data{
		id = 830804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 28
	};
get_evt(830805) -> 
	#planes_evt_data{
		id = 830805
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 28
	};
get_evt(830806) -> 
	#planes_evt_data{
		id = 830806
		,type = 7
		,exchange_id = 0
		,group_id = 28
	};
get_evt(830901) -> 
	#planes_evt_data{
		id = 830901
		,type = 2
		,ext = [{group,1314}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 29
	};
get_evt(830902) -> 
	#planes_evt_data{
		id = 830902
		,type = 2
		,ext = [{group,2314}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 29
	};
get_evt(830903) -> 
	#planes_evt_data{
		id = 830903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 29
	};
get_evt(830904) -> 
	#planes_evt_data{
		id = 830904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 29
	};
get_evt(830905) -> 
	#planes_evt_data{
		id = 830905
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 29
	};
get_evt(830906) -> 
	#planes_evt_data{
		id = 830906
		,type = 7
		,exchange_id = 0
		,group_id = 29
	};
get_evt(831001) -> 
	#planes_evt_data{
		id = 831001
		,type = 2
		,ext = [{group,1314}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 30
	};
get_evt(831002) -> 
	#planes_evt_data{
		id = 831002
		,type = 2
		,ext = [{group,2314}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 30
	};
get_evt(831003) -> 
	#planes_evt_data{
		id = 831003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 30
	};
get_evt(831004) -> 
	#planes_evt_data{
		id = 831004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 30
	};
get_evt(831005) -> 
	#planes_evt_data{
		id = 831005
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 30
	};
get_evt(831006) -> 
	#planes_evt_data{
		id = 831006
		,type = 7
		,exchange_id = 0
		,group_id = 30
	};
get_evt(831101) -> 
	#planes_evt_data{
		id = 831101
		,type = 1
		,ext = [{radio,1000},{group,40102},{strength,1500,{hp_max_per,1800},{atk_per,1200}}]
		,reward_list = [3007]
		,exchange_id = 0
		,group_id = 31
	};
get_evt(840201) -> 
	#planes_evt_data{
		id = 840201
		,type = 2
		,ext = [{group,1321}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 32
	};
get_evt(840202) -> 
	#planes_evt_data{
		id = 840202
		,type = 2
		,ext = [{group,2321}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 32
	};
get_evt(840203) -> 
	#planes_evt_data{
		id = 840203
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 32
	};
get_evt(840204) -> 
	#planes_evt_data{
		id = 840204
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 32
	};
get_evt(840205) -> 
	#planes_evt_data{
		id = 840205
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 32
	};
get_evt(840206) -> 
	#planes_evt_data{
		id = 840206
		,type = 7
		,exchange_id = 0
		,group_id = 32
	};
get_evt(840301) -> 
	#planes_evt_data{
		id = 840301
		,type = 2
		,ext = [{group,1321}]
		,reward_list = [3001]
		,exchange_id = 3021
		,group_id = 33
	};
get_evt(840302) -> 
	#planes_evt_data{
		id = 840302
		,type = 2
		,ext = [{group,2321}]
		,reward_list = [3101]
		,exchange_id = 3022
		,group_id = 33
	};
get_evt(840303) -> 
	#planes_evt_data{
		id = 840303
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 33
	};
get_evt(840304) -> 
	#planes_evt_data{
		id = 840304
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 33
	};
get_evt(840305) -> 
	#planes_evt_data{
		id = 840305
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 33
	};
get_evt(840306) -> 
	#planes_evt_data{
		id = 840306
		,type = 7
		,exchange_id = 0
		,group_id = 33
	};
get_evt(840401) -> 
	#planes_evt_data{
		id = 840401
		,type = 2
		,ext = [{group,1321}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 34
	};
get_evt(840402) -> 
	#planes_evt_data{
		id = 840402
		,type = 2
		,ext = [{group,2321}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 34
	};
get_evt(840403) -> 
	#planes_evt_data{
		id = 840403
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 34
	};
get_evt(840404) -> 
	#planes_evt_data{
		id = 840404
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 34
	};
get_evt(840405) -> 
	#planes_evt_data{
		id = 840405
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 34
	};
get_evt(840406) -> 
	#planes_evt_data{
		id = 840406
		,type = 7
		,exchange_id = 0
		,group_id = 34
	};
get_evt(840501) -> 
	#planes_evt_data{
		id = 840501
		,type = 2
		,ext = [{group,1322}]
		,reward_list = [3002]
		,exchange_id = 3021
		,group_id = 35
	};
get_evt(840502) -> 
	#planes_evt_data{
		id = 840502
		,type = 2
		,ext = [{group,2322}]
		,reward_list = [3102]
		,exchange_id = 3022
		,group_id = 35
	};
get_evt(840503) -> 
	#planes_evt_data{
		id = 840503
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 35
	};
get_evt(840504) -> 
	#planes_evt_data{
		id = 840504
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 35
	};
get_evt(840505) -> 
	#planes_evt_data{
		id = 840505
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 35
	};
get_evt(840506) -> 
	#planes_evt_data{
		id = 840506
		,type = 7
		,exchange_id = 0
		,group_id = 35
	};
get_evt(840601) -> 
	#planes_evt_data{
		id = 840601
		,type = 2
		,ext = [{group,1322}]
		,reward_list = [3003]
		,exchange_id = 3021
		,group_id = 36
	};
get_evt(840602) -> 
	#planes_evt_data{
		id = 840602
		,type = 2
		,ext = [{group,2322}]
		,reward_list = [3103]
		,exchange_id = 3022
		,group_id = 36
	};
get_evt(840603) -> 
	#planes_evt_data{
		id = 840603
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 36
	};
get_evt(840604) -> 
	#planes_evt_data{
		id = 840604
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 36
	};
get_evt(840605) -> 
	#planes_evt_data{
		id = 840605
		,type = 5
		,ext = [{num, 4}]
		,exchange_id = 0
		,group_id = 36
	};
get_evt(840606) -> 
	#planes_evt_data{
		id = 840606
		,type = 7
		,exchange_id = 0
		,group_id = 36
	};
get_evt(840701) -> 
	#planes_evt_data{
		id = 840701
		,type = 2
		,ext = [{group,1322}]
		,reward_list = [3004]
		,exchange_id = 3021
		,group_id = 37
	};
get_evt(840702) -> 
	#planes_evt_data{
		id = 840702
		,type = 2
		,ext = [{group,2322}]
		,reward_list = [3104]
		,exchange_id = 3022
		,group_id = 37
	};
get_evt(840703) -> 
	#planes_evt_data{
		id = 840703
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 37
	};
get_evt(840704) -> 
	#planes_evt_data{
		id = 840704
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 37
	};
get_evt(840705) -> 
	#planes_evt_data{
		id = 840705
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 37
	};
get_evt(840706) -> 
	#planes_evt_data{
		id = 840706
		,type = 7
		,exchange_id = 0
		,group_id = 37
	};
get_evt(840801) -> 
	#planes_evt_data{
		id = 840801
		,type = 2
		,ext = [{group,1323}]
		,reward_list = [3005]
		,exchange_id = 3021
		,group_id = 38
	};
get_evt(840802) -> 
	#planes_evt_data{
		id = 840802
		,type = 2
		,ext = [{group,2323}]
		,reward_list = [3105]
		,exchange_id = 3022
		,group_id = 38
	};
get_evt(840803) -> 
	#planes_evt_data{
		id = 840803
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 38
	};
get_evt(840804) -> 
	#planes_evt_data{
		id = 840804
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 38
	};
get_evt(840805) -> 
	#planes_evt_data{
		id = 840805
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 38
	};
get_evt(840806) -> 
	#planes_evt_data{
		id = 840806
		,type = 7
		,exchange_id = 0
		,group_id = 38
	};
get_evt(840901) -> 
	#planes_evt_data{
		id = 840901
		,type = 2
		,ext = [{group,1324}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 39
	};
get_evt(840902) -> 
	#planes_evt_data{
		id = 840902
		,type = 2
		,ext = [{group,2324}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 39
	};
get_evt(840903) -> 
	#planes_evt_data{
		id = 840903
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(840904) -> 
	#planes_evt_data{
		id = 840904
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(840905) -> 
	#planes_evt_data{
		id = 840905
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(840906) -> 
	#planes_evt_data{
		id = 840906
		,type = 7
		,exchange_id = 0
		,group_id = 39
	};
get_evt(840907) -> 
	#planes_evt_data{
		id = 840907
		,type = 1
		,ext = [{radio,1500},{group,20101},{strength,1000,{hp_max_per,1000},{atk_per,1100}}]
		,reward_list = [4001]
		,exchange_id = 0
		,group_id = 39
	};
get_evt(841001) -> 
	#planes_evt_data{
		id = 841001
		,type = 2
		,ext = [{group,1324}]
		,reward_list = [3006]
		,exchange_id = 3021
		,group_id = 40
	};
get_evt(841002) -> 
	#planes_evt_data{
		id = 841002
		,type = 2
		,ext = [{group,2324}]
		,reward_list = [3106]
		,exchange_id = 3022
		,group_id = 40
	};
get_evt(841003) -> 
	#planes_evt_data{
		id = 841003
		,type = 3
		,ext = [{all_add_hp, 30}]
		,exchange_id = 0
		,group_id = 40
	};
get_evt(841004) -> 
	#planes_evt_data{
		id = 841004
		,type = 4
		,ext = [{revive, 70, 100}]
		,exchange_id = 0
		,group_id = 40
	};
get_evt(841005) -> 
	#planes_evt_data{
		id = 841005
		,type = 5
		,ext = [{num, 4},{group,1}]
		,exchange_id = 0
		,group_id = 40
	};
get_evt(841006) -> 
	#planes_evt_data{
		id = 841006
		,type = 7
		,exchange_id = 0
		,group_id = 40
	};
get_evt(841101) -> 
	#planes_evt_data{
		id = 841101
		,type = 1
		,ext = [{radio,1000},{group,40102},{strength, 2000,{hp_max_per,2500},{atk_per,1400}}]
		,reward_list = [3007]
		,exchange_id = 0
		,group_id = 41
	};
get_evt(3021) -> 
	#planes_evt_data{
		id = 3021
		,type = 6
		,ext = [101,102,103]
		,exchange_id = 0
		,group_id = 0
	};
get_evt(3022) -> 
	#planes_evt_data{
		id = 3022
		,type = 6
		,ext = [201,202,203]
		,exchange_id = 0
		,group_id = 0
	};
get_evt(3023) -> 
	#planes_evt_data{
		id = 3023
		,type = 6
		,ext = [301,302,303]
		,exchange_id = 0
		,group_id = 0
	};
get_evt(_Info)-> ?ERR("get_evt_data_not_exist===>~w", [_Info]), undefined.

get_event_type(0) -> 0;
get_event_type(710201) -> 1;
get_event_type(710202) -> 1;
get_event_type(710203) -> 3;
get_event_type(710204) -> 4;
get_event_type(710205) -> 5;
get_event_type(710206) -> 7;
get_event_type(710301) -> 1;
get_event_type(710302) -> 1;
get_event_type(710303) -> 3;
get_event_type(710304) -> 4;
get_event_type(710305) -> 5;
get_event_type(710306) -> 7;
get_event_type(710401) -> 1;
get_event_type(710402) -> 1;
get_event_type(710403) -> 3;
get_event_type(710404) -> 4;
get_event_type(710405) -> 5;
get_event_type(710406) -> 7;
get_event_type(710501) -> 1;
get_event_type(710502) -> 1;
get_event_type(710503) -> 3;
get_event_type(710504) -> 4;
get_event_type(710505) -> 5;
get_event_type(710506) -> 7;
get_event_type(710601) -> 1;
get_event_type(710602) -> 1;
get_event_type(710603) -> 3;
get_event_type(710604) -> 4;
get_event_type(710605) -> 5;
get_event_type(710606) -> 7;
get_event_type(710701) -> 1;
get_event_type(710702) -> 1;
get_event_type(710703) -> 3;
get_event_type(710704) -> 4;
get_event_type(710705) -> 5;
get_event_type(710706) -> 7;
get_event_type(710801) -> 1;
get_event_type(710802) -> 1;
get_event_type(710803) -> 3;
get_event_type(710804) -> 4;
get_event_type(710805) -> 5;
get_event_type(710806) -> 7;
get_event_type(710901) -> 1;
get_event_type(710902) -> 1;
get_event_type(710903) -> 3;
get_event_type(710904) -> 4;
get_event_type(710905) -> 5;
get_event_type(710906) -> 7;
get_event_type(711001) -> 1;
get_event_type(711002) -> 1;
get_event_type(711003) -> 3;
get_event_type(711004) -> 4;
get_event_type(711005) -> 5;
get_event_type(711006) -> 7;
get_event_type(711101) -> 1;
get_event_type(720201) -> 1;
get_event_type(720202) -> 1;
get_event_type(720203) -> 3;
get_event_type(720204) -> 4;
get_event_type(720205) -> 5;
get_event_type(720206) -> 7;
get_event_type(720301) -> 1;
get_event_type(720302) -> 1;
get_event_type(720303) -> 3;
get_event_type(720304) -> 4;
get_event_type(720305) -> 5;
get_event_type(720306) -> 7;
get_event_type(720401) -> 1;
get_event_type(720402) -> 1;
get_event_type(720403) -> 3;
get_event_type(720404) -> 4;
get_event_type(720405) -> 5;
get_event_type(720406) -> 7;
get_event_type(720501) -> 1;
get_event_type(720502) -> 1;
get_event_type(720503) -> 3;
get_event_type(720504) -> 4;
get_event_type(720505) -> 5;
get_event_type(720506) -> 7;
get_event_type(720601) -> 1;
get_event_type(720602) -> 1;
get_event_type(720603) -> 3;
get_event_type(720604) -> 4;
get_event_type(720605) -> 5;
get_event_type(720606) -> 7;
get_event_type(720701) -> 1;
get_event_type(720702) -> 1;
get_event_type(720703) -> 3;
get_event_type(720704) -> 4;
get_event_type(720705) -> 5;
get_event_type(720706) -> 7;
get_event_type(720801) -> 1;
get_event_type(720802) -> 1;
get_event_type(720803) -> 3;
get_event_type(720804) -> 4;
get_event_type(720805) -> 5;
get_event_type(720806) -> 7;
get_event_type(720901) -> 1;
get_event_type(720902) -> 1;
get_event_type(720903) -> 3;
get_event_type(720904) -> 4;
get_event_type(720905) -> 5;
get_event_type(720906) -> 7;
get_event_type(721001) -> 1;
get_event_type(721002) -> 1;
get_event_type(721003) -> 3;
get_event_type(721004) -> 4;
get_event_type(721005) -> 5;
get_event_type(721006) -> 7;
get_event_type(721101) -> 1;
get_event_type(730201) -> 1;
get_event_type(730202) -> 1;
get_event_type(730203) -> 3;
get_event_type(730204) -> 4;
get_event_type(730205) -> 5;
get_event_type(730206) -> 7;
get_event_type(730301) -> 1;
get_event_type(730302) -> 1;
get_event_type(730303) -> 3;
get_event_type(730304) -> 4;
get_event_type(730305) -> 5;
get_event_type(730306) -> 7;
get_event_type(730401) -> 1;
get_event_type(730402) -> 1;
get_event_type(730403) -> 3;
get_event_type(730404) -> 4;
get_event_type(730405) -> 5;
get_event_type(730406) -> 7;
get_event_type(730501) -> 1;
get_event_type(730502) -> 1;
get_event_type(730503) -> 3;
get_event_type(730504) -> 4;
get_event_type(730505) -> 5;
get_event_type(730506) -> 7;
get_event_type(730601) -> 1;
get_event_type(730602) -> 1;
get_event_type(730603) -> 3;
get_event_type(730604) -> 4;
get_event_type(730605) -> 5;
get_event_type(730606) -> 7;
get_event_type(730701) -> 1;
get_event_type(730702) -> 1;
get_event_type(730703) -> 3;
get_event_type(730704) -> 4;
get_event_type(730705) -> 5;
get_event_type(730706) -> 7;
get_event_type(730801) -> 1;
get_event_type(730802) -> 1;
get_event_type(730803) -> 3;
get_event_type(730804) -> 4;
get_event_type(730805) -> 5;
get_event_type(730806) -> 7;
get_event_type(730901) -> 1;
get_event_type(730902) -> 1;
get_event_type(730903) -> 3;
get_event_type(730904) -> 4;
get_event_type(730905) -> 5;
get_event_type(730906) -> 7;
get_event_type(731001) -> 1;
get_event_type(731002) -> 1;
get_event_type(731003) -> 3;
get_event_type(731004) -> 4;
get_event_type(731005) -> 5;
get_event_type(731006) -> 7;
get_event_type(731101) -> 1;
get_event_type(740201) -> 1;
get_event_type(740202) -> 1;
get_event_type(740203) -> 3;
get_event_type(740204) -> 4;
get_event_type(740205) -> 5;
get_event_type(740206) -> 7;
get_event_type(740301) -> 1;
get_event_type(740302) -> 1;
get_event_type(740303) -> 3;
get_event_type(740304) -> 4;
get_event_type(740305) -> 5;
get_event_type(740306) -> 7;
get_event_type(740401) -> 1;
get_event_type(740402) -> 1;
get_event_type(740403) -> 3;
get_event_type(740404) -> 4;
get_event_type(740405) -> 5;
get_event_type(740406) -> 7;
get_event_type(740501) -> 1;
get_event_type(740502) -> 1;
get_event_type(740503) -> 3;
get_event_type(740504) -> 4;
get_event_type(740505) -> 5;
get_event_type(740506) -> 7;
get_event_type(740601) -> 1;
get_event_type(740602) -> 1;
get_event_type(740603) -> 3;
get_event_type(740604) -> 4;
get_event_type(740605) -> 5;
get_event_type(740606) -> 7;
get_event_type(740701) -> 1;
get_event_type(740702) -> 1;
get_event_type(740703) -> 3;
get_event_type(740704) -> 4;
get_event_type(740705) -> 5;
get_event_type(740706) -> 7;
get_event_type(740801) -> 1;
get_event_type(740802) -> 1;
get_event_type(740803) -> 3;
get_event_type(740804) -> 4;
get_event_type(740805) -> 5;
get_event_type(740806) -> 7;
get_event_type(740901) -> 1;
get_event_type(740902) -> 1;
get_event_type(740903) -> 3;
get_event_type(740904) -> 4;
get_event_type(740905) -> 5;
get_event_type(740906) -> 7;
get_event_type(740907) -> 1;
get_event_type(741001) -> 1;
get_event_type(741002) -> 1;
get_event_type(741003) -> 3;
get_event_type(741004) -> 4;
get_event_type(741005) -> 5;
get_event_type(741006) -> 7;
get_event_type(741101) -> 1;
get_event_type(810201) -> 2;
get_event_type(810202) -> 2;
get_event_type(810203) -> 3;
get_event_type(810204) -> 4;
get_event_type(810205) -> 5;
get_event_type(810206) -> 7;
get_event_type(810301) -> 2;
get_event_type(810302) -> 2;
get_event_type(810303) -> 3;
get_event_type(810304) -> 4;
get_event_type(810305) -> 5;
get_event_type(810306) -> 7;
get_event_type(810401) -> 2;
get_event_type(810402) -> 2;
get_event_type(810403) -> 3;
get_event_type(810404) -> 4;
get_event_type(810405) -> 5;
get_event_type(810406) -> 7;
get_event_type(810501) -> 2;
get_event_type(810502) -> 2;
get_event_type(810503) -> 3;
get_event_type(810504) -> 4;
get_event_type(810505) -> 5;
get_event_type(810506) -> 7;
get_event_type(810601) -> 2;
get_event_type(810602) -> 2;
get_event_type(810603) -> 3;
get_event_type(810604) -> 4;
get_event_type(810605) -> 5;
get_event_type(810606) -> 7;
get_event_type(810701) -> 2;
get_event_type(810702) -> 2;
get_event_type(810703) -> 3;
get_event_type(810704) -> 4;
get_event_type(810705) -> 5;
get_event_type(810706) -> 7;
get_event_type(810801) -> 2;
get_event_type(810802) -> 2;
get_event_type(810803) -> 3;
get_event_type(810804) -> 4;
get_event_type(810805) -> 5;
get_event_type(810806) -> 7;
get_event_type(810901) -> 2;
get_event_type(810902) -> 2;
get_event_type(810903) -> 3;
get_event_type(810904) -> 4;
get_event_type(810905) -> 5;
get_event_type(810906) -> 7;
get_event_type(811001) -> 2;
get_event_type(811002) -> 2;
get_event_type(811003) -> 3;
get_event_type(811004) -> 4;
get_event_type(811005) -> 5;
get_event_type(811006) -> 7;
get_event_type(811101) -> 1;
get_event_type(820201) -> 2;
get_event_type(820202) -> 2;
get_event_type(820203) -> 3;
get_event_type(820204) -> 4;
get_event_type(820205) -> 5;
get_event_type(820206) -> 7;
get_event_type(820301) -> 2;
get_event_type(820302) -> 2;
get_event_type(820303) -> 3;
get_event_type(820304) -> 4;
get_event_type(820305) -> 5;
get_event_type(820306) -> 7;
get_event_type(820401) -> 2;
get_event_type(820402) -> 2;
get_event_type(820403) -> 3;
get_event_type(820404) -> 4;
get_event_type(820405) -> 5;
get_event_type(820406) -> 7;
get_event_type(820501) -> 2;
get_event_type(820502) -> 2;
get_event_type(820503) -> 3;
get_event_type(820504) -> 4;
get_event_type(820505) -> 5;
get_event_type(820506) -> 7;
get_event_type(820601) -> 2;
get_event_type(820602) -> 2;
get_event_type(820603) -> 3;
get_event_type(820604) -> 4;
get_event_type(820605) -> 5;
get_event_type(820606) -> 7;
get_event_type(820701) -> 2;
get_event_type(820702) -> 2;
get_event_type(820703) -> 3;
get_event_type(820704) -> 4;
get_event_type(820705) -> 5;
get_event_type(820706) -> 7;
get_event_type(820801) -> 2;
get_event_type(820802) -> 2;
get_event_type(820803) -> 3;
get_event_type(820804) -> 4;
get_event_type(820805) -> 5;
get_event_type(820806) -> 7;
get_event_type(820901) -> 2;
get_event_type(820902) -> 2;
get_event_type(820903) -> 3;
get_event_type(820904) -> 4;
get_event_type(820905) -> 5;
get_event_type(820906) -> 7;
get_event_type(821001) -> 2;
get_event_type(821002) -> 2;
get_event_type(821003) -> 3;
get_event_type(821004) -> 4;
get_event_type(821005) -> 5;
get_event_type(821006) -> 7;
get_event_type(821101) -> 1;
get_event_type(830201) -> 2;
get_event_type(830202) -> 2;
get_event_type(830203) -> 3;
get_event_type(830204) -> 4;
get_event_type(830205) -> 5;
get_event_type(830206) -> 7;
get_event_type(830301) -> 2;
get_event_type(830302) -> 2;
get_event_type(830303) -> 3;
get_event_type(830304) -> 4;
get_event_type(830305) -> 5;
get_event_type(830306) -> 7;
get_event_type(830401) -> 2;
get_event_type(830402) -> 2;
get_event_type(830403) -> 3;
get_event_type(830404) -> 4;
get_event_type(830405) -> 5;
get_event_type(830406) -> 7;
get_event_type(830501) -> 2;
get_event_type(830502) -> 2;
get_event_type(830503) -> 3;
get_event_type(830504) -> 4;
get_event_type(830505) -> 5;
get_event_type(830506) -> 7;
get_event_type(830601) -> 2;
get_event_type(830602) -> 2;
get_event_type(830603) -> 3;
get_event_type(830604) -> 4;
get_event_type(830605) -> 5;
get_event_type(830606) -> 7;
get_event_type(830701) -> 2;
get_event_type(830702) -> 2;
get_event_type(830703) -> 3;
get_event_type(830704) -> 4;
get_event_type(830705) -> 5;
get_event_type(830706) -> 7;
get_event_type(830801) -> 2;
get_event_type(830802) -> 2;
get_event_type(830803) -> 3;
get_event_type(830804) -> 4;
get_event_type(830805) -> 5;
get_event_type(830806) -> 7;
get_event_type(830901) -> 2;
get_event_type(830902) -> 2;
get_event_type(830903) -> 3;
get_event_type(830904) -> 4;
get_event_type(830905) -> 5;
get_event_type(830906) -> 7;
get_event_type(831001) -> 2;
get_event_type(831002) -> 2;
get_event_type(831003) -> 3;
get_event_type(831004) -> 4;
get_event_type(831005) -> 5;
get_event_type(831006) -> 7;
get_event_type(831101) -> 1;
get_event_type(840201) -> 2;
get_event_type(840202) -> 2;
get_event_type(840203) -> 3;
get_event_type(840204) -> 4;
get_event_type(840205) -> 5;
get_event_type(840206) -> 7;
get_event_type(840301) -> 2;
get_event_type(840302) -> 2;
get_event_type(840303) -> 3;
get_event_type(840304) -> 4;
get_event_type(840305) -> 5;
get_event_type(840306) -> 7;
get_event_type(840401) -> 2;
get_event_type(840402) -> 2;
get_event_type(840403) -> 3;
get_event_type(840404) -> 4;
get_event_type(840405) -> 5;
get_event_type(840406) -> 7;
get_event_type(840501) -> 2;
get_event_type(840502) -> 2;
get_event_type(840503) -> 3;
get_event_type(840504) -> 4;
get_event_type(840505) -> 5;
get_event_type(840506) -> 7;
get_event_type(840601) -> 2;
get_event_type(840602) -> 2;
get_event_type(840603) -> 3;
get_event_type(840604) -> 4;
get_event_type(840605) -> 5;
get_event_type(840606) -> 7;
get_event_type(840701) -> 2;
get_event_type(840702) -> 2;
get_event_type(840703) -> 3;
get_event_type(840704) -> 4;
get_event_type(840705) -> 5;
get_event_type(840706) -> 7;
get_event_type(840801) -> 2;
get_event_type(840802) -> 2;
get_event_type(840803) -> 3;
get_event_type(840804) -> 4;
get_event_type(840805) -> 5;
get_event_type(840806) -> 7;
get_event_type(840901) -> 2;
get_event_type(840902) -> 2;
get_event_type(840903) -> 3;
get_event_type(840904) -> 4;
get_event_type(840905) -> 5;
get_event_type(840906) -> 7;
get_event_type(840907) -> 1;
get_event_type(841001) -> 2;
get_event_type(841002) -> 2;
get_event_type(841003) -> 3;
get_event_type(841004) -> 4;
get_event_type(841005) -> 5;
get_event_type(841006) -> 7;
get_event_type(841101) -> 1;
get_event_type(3021) -> 6;
get_event_type(3022) -> 6;
get_event_type(3023) -> 6;
get_event_type(_Info)-> ?ERR("get_event_type_data_not_exist===>~w", [_Info]), undefined.

get_floor_reward({1, 1, Lev}) when Lev >= 1 andalso Lev =< 39 -> [{29904,10},{1,150000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 40 andalso Lev =< 49 -> [{29904,10},{1,165000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 50 andalso Lev =< 59 -> [{29904,10},{1,180000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 60 andalso Lev =< 69 -> [{29904,10},{1,195000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 70 andalso Lev =< 79 -> [{29904,10},{1,210000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 80 andalso Lev =< 89 -> [{29904,10},{1,225000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 90 andalso Lev =< 99 -> [{29904,10},{1,240000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 100 andalso Lev =< 119 -> [{29904,10},{1,255000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 120 andalso Lev =< 139 -> [{29904,10},{1,270000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 140 andalso Lev =< 159 -> [{29904,10},{1,285000},{10001,200}];
get_floor_reward({1, 1, Lev}) when Lev >= 160 andalso Lev =< 999 -> [{29904,10},{1,300000},{10001,200}];
get_floor_reward({2, 1, Lev}) when Lev >= 1 andalso Lev =< 39 -> [{29904,20},{1,200000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 40 andalso Lev =< 49 -> [{29904,20},{1,220000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 50 andalso Lev =< 59 -> [{29904,20},{1,240000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 60 andalso Lev =< 69 -> [{29904,20},{1,260000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 70 andalso Lev =< 79 -> [{29904,20},{1,280000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 80 andalso Lev =< 89 -> [{29904,20},{1,300000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 90 andalso Lev =< 99 -> [{29904,20},{1,320000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 100 andalso Lev =< 119 -> [{29904,20},{1,340000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 120 andalso Lev =< 139 -> [{29904,20},{1,360000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 140 andalso Lev =< 159 -> [{29904,20},{1,380000},{10001,300}];
get_floor_reward({2, 1, Lev}) when Lev >= 160 andalso Lev =< 999 -> [{29904,20},{1,400000},{10001,300}];
get_floor_reward({3, 1, Lev}) when Lev >= 1 andalso Lev =< 39 -> [{29905,5},{1,300000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 40 andalso Lev =< 49 -> [{29905,5},{1,330000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 50 andalso Lev =< 59 -> [{29905,5},{1,360000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 60 andalso Lev =< 69 -> [{29905,5},{1,390000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 70 andalso Lev =< 79 -> [{29905,5},{1,420000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 80 andalso Lev =< 89 -> [{29905,5},{1,450000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 90 andalso Lev =< 99 -> [{29905,5},{1,480000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 100 andalso Lev =< 119 -> [{29905,5},{1,510000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 120 andalso Lev =< 139 -> [{29905,5},{1,540000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 140 andalso Lev =< 159 -> [{29905,5},{1,570000},{10001,500}];
get_floor_reward({3, 1, Lev}) when Lev >= 160 andalso Lev =< 999 -> [{29905,5},{1,600000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 1 andalso Lev =< 39 -> [{29905,5},{1,300000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 40 andalso Lev =< 49 -> [{29905,5},{1,330000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 50 andalso Lev =< 59 -> [{29905,5},{1,360000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 60 andalso Lev =< 69 -> [{29905,5},{1,390000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 70 andalso Lev =< 79 -> [{29905,5},{1,420000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 80 andalso Lev =< 89 -> [{29905,5},{1,450000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 90 andalso Lev =< 99 -> [{29905,5},{1,480000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 100 andalso Lev =< 119 -> [{29905,5},{1,510000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 120 andalso Lev =< 139 -> [{29905,5},{1,540000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 140 andalso Lev =< 159 -> [{29905,5},{1,570000},{10001,500}];
get_floor_reward({3, 2, Lev}) when Lev >= 160 andalso Lev =< 999 -> [{29905,5},{1,600000},{10001,500}];
get_floor_reward(_Info)-> ?ERR("get_floor_reward_data_not_exist===>~w", [_Info]), undefined.

get_group(0) -> 0;
get_group(710201) -> 2;
get_group(710202) -> 2;
get_group(710203) -> 2;
get_group(710204) -> 2;
get_group(710205) -> 2;
get_group(710206) -> 2;
get_group(710301) -> 3;
get_group(710302) -> 3;
get_group(710303) -> 3;
get_group(710304) -> 3;
get_group(710305) -> 3;
get_group(710306) -> 3;
get_group(710401) -> 4;
get_group(710402) -> 4;
get_group(710403) -> 4;
get_group(710404) -> 4;
get_group(710405) -> 4;
get_group(710406) -> 4;
get_group(710501) -> 5;
get_group(710502) -> 5;
get_group(710503) -> 5;
get_group(710504) -> 5;
get_group(710505) -> 5;
get_group(710506) -> 5;
get_group(710601) -> 6;
get_group(710602) -> 6;
get_group(710603) -> 6;
get_group(710604) -> 6;
get_group(710605) -> 6;
get_group(710606) -> 6;
get_group(710701) -> 7;
get_group(710702) -> 7;
get_group(710703) -> 7;
get_group(710704) -> 7;
get_group(710705) -> 7;
get_group(710706) -> 7;
get_group(710801) -> 8;
get_group(710802) -> 8;
get_group(710803) -> 8;
get_group(710804) -> 8;
get_group(710805) -> 8;
get_group(710806) -> 8;
get_group(710901) -> 9;
get_group(710902) -> 9;
get_group(710903) -> 9;
get_group(710904) -> 9;
get_group(710905) -> 9;
get_group(710906) -> 9;
get_group(711001) -> 10;
get_group(711002) -> 10;
get_group(711003) -> 10;
get_group(711004) -> 10;
get_group(711005) -> 10;
get_group(711006) -> 10;
get_group(711101) -> 11;
get_group(720201) -> 12;
get_group(720202) -> 12;
get_group(720203) -> 12;
get_group(720204) -> 12;
get_group(720205) -> 12;
get_group(720206) -> 12;
get_group(720301) -> 13;
get_group(720302) -> 13;
get_group(720303) -> 13;
get_group(720304) -> 13;
get_group(720305) -> 13;
get_group(720306) -> 13;
get_group(720401) -> 14;
get_group(720402) -> 14;
get_group(720403) -> 14;
get_group(720404) -> 14;
get_group(720405) -> 14;
get_group(720406) -> 14;
get_group(720501) -> 15;
get_group(720502) -> 15;
get_group(720503) -> 15;
get_group(720504) -> 15;
get_group(720505) -> 15;
get_group(720506) -> 15;
get_group(720601) -> 16;
get_group(720602) -> 16;
get_group(720603) -> 16;
get_group(720604) -> 16;
get_group(720605) -> 16;
get_group(720606) -> 16;
get_group(720701) -> 17;
get_group(720702) -> 17;
get_group(720703) -> 17;
get_group(720704) -> 17;
get_group(720705) -> 17;
get_group(720706) -> 17;
get_group(720801) -> 18;
get_group(720802) -> 18;
get_group(720803) -> 18;
get_group(720804) -> 18;
get_group(720805) -> 18;
get_group(720806) -> 18;
get_group(720901) -> 19;
get_group(720902) -> 19;
get_group(720903) -> 19;
get_group(720904) -> 19;
get_group(720905) -> 19;
get_group(720906) -> 19;
get_group(721001) -> 20;
get_group(721002) -> 20;
get_group(721003) -> 20;
get_group(721004) -> 20;
get_group(721005) -> 20;
get_group(721006) -> 20;
get_group(721101) -> 21;
get_group(730201) -> 22;
get_group(730202) -> 22;
get_group(730203) -> 22;
get_group(730204) -> 22;
get_group(730205) -> 22;
get_group(730206) -> 22;
get_group(730301) -> 23;
get_group(730302) -> 23;
get_group(730303) -> 23;
get_group(730304) -> 23;
get_group(730305) -> 23;
get_group(730306) -> 23;
get_group(730401) -> 24;
get_group(730402) -> 24;
get_group(730403) -> 24;
get_group(730404) -> 24;
get_group(730405) -> 24;
get_group(730406) -> 24;
get_group(730501) -> 25;
get_group(730502) -> 25;
get_group(730503) -> 25;
get_group(730504) -> 25;
get_group(730505) -> 25;
get_group(730506) -> 25;
get_group(730601) -> 26;
get_group(730602) -> 26;
get_group(730603) -> 26;
get_group(730604) -> 26;
get_group(730605) -> 26;
get_group(730606) -> 26;
get_group(730701) -> 27;
get_group(730702) -> 27;
get_group(730703) -> 27;
get_group(730704) -> 27;
get_group(730705) -> 27;
get_group(730706) -> 27;
get_group(730801) -> 28;
get_group(730802) -> 28;
get_group(730803) -> 28;
get_group(730804) -> 28;
get_group(730805) -> 28;
get_group(730806) -> 28;
get_group(730901) -> 29;
get_group(730902) -> 29;
get_group(730903) -> 29;
get_group(730904) -> 29;
get_group(730905) -> 29;
get_group(730906) -> 29;
get_group(731001) -> 30;
get_group(731002) -> 30;
get_group(731003) -> 30;
get_group(731004) -> 30;
get_group(731005) -> 30;
get_group(731006) -> 30;
get_group(731101) -> 31;
get_group(740201) -> 32;
get_group(740202) -> 32;
get_group(740203) -> 32;
get_group(740204) -> 32;
get_group(740205) -> 32;
get_group(740206) -> 32;
get_group(740301) -> 33;
get_group(740302) -> 33;
get_group(740303) -> 33;
get_group(740304) -> 33;
get_group(740305) -> 33;
get_group(740306) -> 33;
get_group(740401) -> 34;
get_group(740402) -> 34;
get_group(740403) -> 34;
get_group(740404) -> 34;
get_group(740405) -> 34;
get_group(740406) -> 34;
get_group(740501) -> 35;
get_group(740502) -> 35;
get_group(740503) -> 35;
get_group(740504) -> 35;
get_group(740505) -> 35;
get_group(740506) -> 35;
get_group(740601) -> 36;
get_group(740602) -> 36;
get_group(740603) -> 36;
get_group(740604) -> 36;
get_group(740605) -> 36;
get_group(740606) -> 36;
get_group(740701) -> 37;
get_group(740702) -> 37;
get_group(740703) -> 37;
get_group(740704) -> 37;
get_group(740705) -> 37;
get_group(740706) -> 37;
get_group(740801) -> 38;
get_group(740802) -> 38;
get_group(740803) -> 38;
get_group(740804) -> 38;
get_group(740805) -> 38;
get_group(740806) -> 38;
get_group(740901) -> 39;
get_group(740902) -> 39;
get_group(740903) -> 39;
get_group(740904) -> 39;
get_group(740905) -> 39;
get_group(740906) -> 39;
get_group(740907) -> 39;
get_group(741001) -> 40;
get_group(741002) -> 40;
get_group(741003) -> 40;
get_group(741004) -> 40;
get_group(741005) -> 40;
get_group(741006) -> 40;
get_group(741101) -> 41;
get_group(810201) -> 2;
get_group(810202) -> 2;
get_group(810203) -> 2;
get_group(810204) -> 2;
get_group(810205) -> 2;
get_group(810206) -> 2;
get_group(810301) -> 3;
get_group(810302) -> 3;
get_group(810303) -> 3;
get_group(810304) -> 3;
get_group(810305) -> 3;
get_group(810306) -> 3;
get_group(810401) -> 4;
get_group(810402) -> 4;
get_group(810403) -> 4;
get_group(810404) -> 4;
get_group(810405) -> 4;
get_group(810406) -> 4;
get_group(810501) -> 5;
get_group(810502) -> 5;
get_group(810503) -> 5;
get_group(810504) -> 5;
get_group(810505) -> 5;
get_group(810506) -> 5;
get_group(810601) -> 6;
get_group(810602) -> 6;
get_group(810603) -> 6;
get_group(810604) -> 6;
get_group(810605) -> 6;
get_group(810606) -> 6;
get_group(810701) -> 7;
get_group(810702) -> 7;
get_group(810703) -> 7;
get_group(810704) -> 7;
get_group(810705) -> 7;
get_group(810706) -> 7;
get_group(810801) -> 8;
get_group(810802) -> 8;
get_group(810803) -> 8;
get_group(810804) -> 8;
get_group(810805) -> 8;
get_group(810806) -> 8;
get_group(810901) -> 9;
get_group(810902) -> 9;
get_group(810903) -> 9;
get_group(810904) -> 9;
get_group(810905) -> 9;
get_group(810906) -> 9;
get_group(811001) -> 10;
get_group(811002) -> 10;
get_group(811003) -> 10;
get_group(811004) -> 10;
get_group(811005) -> 10;
get_group(811006) -> 10;
get_group(811101) -> 11;
get_group(820201) -> 12;
get_group(820202) -> 12;
get_group(820203) -> 12;
get_group(820204) -> 12;
get_group(820205) -> 12;
get_group(820206) -> 12;
get_group(820301) -> 13;
get_group(820302) -> 13;
get_group(820303) -> 13;
get_group(820304) -> 13;
get_group(820305) -> 13;
get_group(820306) -> 13;
get_group(820401) -> 14;
get_group(820402) -> 14;
get_group(820403) -> 14;
get_group(820404) -> 14;
get_group(820405) -> 14;
get_group(820406) -> 14;
get_group(820501) -> 15;
get_group(820502) -> 15;
get_group(820503) -> 15;
get_group(820504) -> 15;
get_group(820505) -> 15;
get_group(820506) -> 15;
get_group(820601) -> 16;
get_group(820602) -> 16;
get_group(820603) -> 16;
get_group(820604) -> 16;
get_group(820605) -> 16;
get_group(820606) -> 16;
get_group(820701) -> 17;
get_group(820702) -> 17;
get_group(820703) -> 17;
get_group(820704) -> 17;
get_group(820705) -> 17;
get_group(820706) -> 17;
get_group(820801) -> 18;
get_group(820802) -> 18;
get_group(820803) -> 18;
get_group(820804) -> 18;
get_group(820805) -> 18;
get_group(820806) -> 18;
get_group(820901) -> 19;
get_group(820902) -> 19;
get_group(820903) -> 19;
get_group(820904) -> 19;
get_group(820905) -> 19;
get_group(820906) -> 19;
get_group(821001) -> 20;
get_group(821002) -> 20;
get_group(821003) -> 20;
get_group(821004) -> 20;
get_group(821005) -> 20;
get_group(821006) -> 20;
get_group(821101) -> 21;
get_group(830201) -> 22;
get_group(830202) -> 22;
get_group(830203) -> 22;
get_group(830204) -> 22;
get_group(830205) -> 22;
get_group(830206) -> 22;
get_group(830301) -> 23;
get_group(830302) -> 23;
get_group(830303) -> 23;
get_group(830304) -> 23;
get_group(830305) -> 23;
get_group(830306) -> 23;
get_group(830401) -> 24;
get_group(830402) -> 24;
get_group(830403) -> 24;
get_group(830404) -> 24;
get_group(830405) -> 24;
get_group(830406) -> 24;
get_group(830501) -> 25;
get_group(830502) -> 25;
get_group(830503) -> 25;
get_group(830504) -> 25;
get_group(830505) -> 25;
get_group(830506) -> 25;
get_group(830601) -> 26;
get_group(830602) -> 26;
get_group(830603) -> 26;
get_group(830604) -> 26;
get_group(830605) -> 26;
get_group(830606) -> 26;
get_group(830701) -> 27;
get_group(830702) -> 27;
get_group(830703) -> 27;
get_group(830704) -> 27;
get_group(830705) -> 27;
get_group(830706) -> 27;
get_group(830801) -> 28;
get_group(830802) -> 28;
get_group(830803) -> 28;
get_group(830804) -> 28;
get_group(830805) -> 28;
get_group(830806) -> 28;
get_group(830901) -> 29;
get_group(830902) -> 29;
get_group(830903) -> 29;
get_group(830904) -> 29;
get_group(830905) -> 29;
get_group(830906) -> 29;
get_group(831001) -> 30;
get_group(831002) -> 30;
get_group(831003) -> 30;
get_group(831004) -> 30;
get_group(831005) -> 30;
get_group(831006) -> 30;
get_group(831101) -> 31;
get_group(840201) -> 32;
get_group(840202) -> 32;
get_group(840203) -> 32;
get_group(840204) -> 32;
get_group(840205) -> 32;
get_group(840206) -> 32;
get_group(840301) -> 33;
get_group(840302) -> 33;
get_group(840303) -> 33;
get_group(840304) -> 33;
get_group(840305) -> 33;
get_group(840306) -> 33;
get_group(840401) -> 34;
get_group(840402) -> 34;
get_group(840403) -> 34;
get_group(840404) -> 34;
get_group(840405) -> 34;
get_group(840406) -> 34;
get_group(840501) -> 35;
get_group(840502) -> 35;
get_group(840503) -> 35;
get_group(840504) -> 35;
get_group(840505) -> 35;
get_group(840506) -> 35;
get_group(840601) -> 36;
get_group(840602) -> 36;
get_group(840603) -> 36;
get_group(840604) -> 36;
get_group(840605) -> 36;
get_group(840606) -> 36;
get_group(840701) -> 37;
get_group(840702) -> 37;
get_group(840703) -> 37;
get_group(840704) -> 37;
get_group(840705) -> 37;
get_group(840706) -> 37;
get_group(840801) -> 38;
get_group(840802) -> 38;
get_group(840803) -> 38;
get_group(840804) -> 38;
get_group(840805) -> 38;
get_group(840806) -> 38;
get_group(840901) -> 39;
get_group(840902) -> 39;
get_group(840903) -> 39;
get_group(840904) -> 39;
get_group(840905) -> 39;
get_group(840906) -> 39;
get_group(840907) -> 39;
get_group(841001) -> 40;
get_group(841002) -> 40;
get_group(841003) -> 40;
get_group(841004) -> 40;
get_group(841005) -> 40;
get_group(841006) -> 40;
get_group(841101) -> 41;
get_group(3021) -> 0;
get_group(3022) -> 0;
get_group(3023) -> 0;
get_group(_)->undefined.

get_reward({1001, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,100},{1,41200},{22,1200}]};
get_reward({1001, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,100},{1,45320},{22,1320}]};
get_reward({1001, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,100},{1,49440},{22,1440}]};
get_reward({1001, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,100},{1,53560},{22,1560}]};
get_reward({1001, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,100},{1,57680},{22,1680}]};
get_reward({1001, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,100},{1,61800},{22,1800}]};
get_reward({1001, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,100},{1,65920},{22,1920}]};
get_reward({1001, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,100},{1,70040},{22,2040}]};
get_reward({1001, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,100},{1,74160},{22,2160}]};
get_reward({1001, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,100},{1,78280},{22,2280}]};
get_reward({1001, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,100},{1,82400},{22,2400}]};
get_reward({1002, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,115},{1,42000},{22,1280}]};
get_reward({1002, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,115},{1,46200},{22,1408}]};
get_reward({1002, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,115},{1,50400},{22,1536}]};
get_reward({1002, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,115},{1,54600},{22,1664}]};
get_reward({1002, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,115},{1,58800},{22,1792}]};
get_reward({1002, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,115},{1,63000},{22,1920}]};
get_reward({1002, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,115},{1,67200},{22,2048}]};
get_reward({1002, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,115},{1,71400},{22,2176}]};
get_reward({1002, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,115},{1,75600},{22,2304}]};
get_reward({1002, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,115},{1,79800},{22,2432}]};
get_reward({1002, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,115},{1,84000},{22,2560}]};
get_reward({1003, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,110},{1,35200},{22,1100}]};
get_reward({1003, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,110},{1,38720},{22,1209}]};
get_reward({1003, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,110},{1,42240},{22,1320}]};
get_reward({1003, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,110},{1,45760},{22,1429}]};
get_reward({1003, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,110},{1,49280},{22,1540}]};
get_reward({1003, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,110},{1,52800},{22,1649}]};
get_reward({1003, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,110},{1,56320},{22,1760}]};
get_reward({1003, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,110},{1,59840},{22,1869}]};
get_reward({1003, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,110},{1,63360},{22,1980}]};
get_reward({1003, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,110},{1,66880},{22,2089}]};
get_reward({1003, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,110},{1,70400},{22,2200}]};
get_reward({1004, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,115},{1,36800},{22,1149}]};
get_reward({1004, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,115},{1,40480},{22,1264}]};
get_reward({1004, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,115},{1,44160},{22,1380}]};
get_reward({1004, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,115},{1,47840},{22,1494}]};
get_reward({1004, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,115},{1,51520},{22,1609}]};
get_reward({1004, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,115},{1,55200},{22,1724}]};
get_reward({1004, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,115},{1,58880},{22,1840}]};
get_reward({1004, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,115},{1,62560},{22,1954}]};
get_reward({1004, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,115},{1,66240},{22,2069}]};
get_reward({1004, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,115},{1,69920},{22,2184}]};
get_reward({1004, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,115},{1,73600},{22,2300}]};
get_reward({1005, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,130},{1,44000},{22,1360}]};
get_reward({1005, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,130},{1,48400},{22,1496}]};
get_reward({1005, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,130},{1,52800},{22,1632}]};
get_reward({1005, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,130},{1,57200},{22,1768}]};
get_reward({1005, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,130},{1,61600},{22,1904}]};
get_reward({1005, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,130},{1,66000},{22,2040}]};
get_reward({1005, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,130},{1,70400},{22,2176}]};
get_reward({1005, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,130},{1,74800},{22,2312}]};
get_reward({1005, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,130},{1,79200},{22,2448}]};
get_reward({1005, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,130},{1,83600},{22,2584}]};
get_reward({1005, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,130},{1,88000},{22,2720}]};
get_reward({1006, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,145},{1,46000},{22,1440}]};
get_reward({1006, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,145},{1,50600},{22,1584}]};
get_reward({1006, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,145},{1,55200},{22,1728}]};
get_reward({1006, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,145},{1,59800},{22,1872}]};
get_reward({1006, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,145},{1,64400},{22,2016}]};
get_reward({1006, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,145},{1,69000},{22,2160}]};
get_reward({1006, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,145},{1,73600},{22,2304}]};
get_reward({1006, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,145},{1,78200},{22,2448}]};
get_reward({1006, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,145},{1,82800},{22,2592}]};
get_reward({1006, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,145},{1,87400},{22,2736}]};
get_reward({1006, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,145},{1,92000},{22,2880}]};
get_reward({1007, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,160},{1,48000},{22,1520}]};
get_reward({1007, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,160},{1,52800},{22,1672}]};
get_reward({1007, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,160},{1,57600},{22,1824}]};
get_reward({1007, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,160},{1,62400},{22,1976}]};
get_reward({1007, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,160},{1,67200},{22,2128}]};
get_reward({1007, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,160},{1,72000},{22,2280}]};
get_reward({1007, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,160},{1,76800},{22,2432}]};
get_reward({1007, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,160},{1,81600},{22,2584}]};
get_reward({1007, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,160},{1,86400},{22,2736}]};
get_reward({1007, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,160},{1,91200},{22,2888}]};
get_reward({1007, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,160},{1,96000},{22,3040}]};
get_reward({1008, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,175},{1,50000},{22,1600}]};
get_reward({1008, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,175},{1,55000},{22,1760}]};
get_reward({1008, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,175},{1,60000},{22,1920}]};
get_reward({1008, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,175},{1,65000},{22,2080}]};
get_reward({1008, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,175},{1,70000},{22,2240}]};
get_reward({1008, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,175},{1,75000},{22,2400}]};
get_reward({1008, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,175},{1,80000},{22,2560}]};
get_reward({1008, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,175},{1,85000},{22,2720}]};
get_reward({1008, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,175},{1,90000},{22,2880}]};
get_reward({1008, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,175},{1,95000},{22,3040}]};
get_reward({1008, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,175},{1,100000},{22,3200}]};
get_reward({1009, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{32,2500},{25,200},{1,60000},{22,3200}]};
get_reward({1009, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{32,2500},{25,200},{1,66000},{22,3520}]};
get_reward({1009, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{32,2500},{25,200},{1,72000},{22,3840}]};
get_reward({1009, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{32,2500},{25,200},{1,78000},{22,4160}]};
get_reward({1009, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{32,2500},{25,200},{1,84000},{22,4480}]};
get_reward({1009, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{32,2500},{25,200},{1,90000},{22,4800}]};
get_reward({1009, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{32,2500},{25,200},{1,96000},{22,5120}]};
get_reward({1009, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{32,2500},{25,200},{1,102000},{22,5440}]};
get_reward({1009, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{32,2500},{25,200},{1,108000},{22,5760}]};
get_reward({1009, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{32,2500},{25,200},{1,114000},{22,6080}]};
get_reward({1009, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{32,2500},{25,200},{1,120000},{22,6400}]};
get_reward({2001, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,210},{1,52000},{22,1680}]};
get_reward({2001, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,210},{1,57200},{22,1848}]};
get_reward({2001, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,210},{1,62400},{22,2016}]};
get_reward({2001, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,210},{1,67600},{22,2184}]};
get_reward({2001, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,210},{1,72800},{22,2352}]};
get_reward({2001, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,210},{1,78000},{22,2520}]};
get_reward({2001, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,210},{1,83200},{22,2688}]};
get_reward({2001, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,210},{1,88400},{22,2856}]};
get_reward({2001, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,210},{1,93600},{22,3024}]};
get_reward({2001, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,210},{1,98800},{22,3192}]};
get_reward({2001, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,210},{1,104000},{22,3360}]};
get_reward({2002, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,220},{1,56000},{22,1800}]};
get_reward({2002, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,220},{1,61600},{22,1980}]};
get_reward({2002, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,220},{1,67200},{22,2160}]};
get_reward({2002, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,220},{1,72800},{22,2340}]};
get_reward({2002, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,220},{1,78400},{22,2520}]};
get_reward({2002, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,220},{1,84000},{22,2700}]};
get_reward({2002, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,220},{1,89600},{22,2880}]};
get_reward({2002, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,220},{1,95200},{22,3060}]};
get_reward({2002, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,220},{1,100800},{22,3240}]};
get_reward({2002, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,220},{1,106400},{22,3420}]};
get_reward({2002, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,220},{1,112000},{22,3600}]};
get_reward({2003, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,235},{1,60000},{22,1920}]};
get_reward({2003, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,235},{1,66000},{22,2112}]};
get_reward({2003, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,235},{1,72000},{22,2304}]};
get_reward({2003, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,235},{1,78000},{22,2496}]};
get_reward({2003, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,235},{1,84000},{22,2688}]};
get_reward({2003, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,235},{1,90000},{22,2880}]};
get_reward({2003, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,235},{1,96000},{22,3072}]};
get_reward({2003, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,235},{1,102000},{22,3264}]};
get_reward({2003, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,235},{1,108000},{22,3456}]};
get_reward({2003, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,235},{1,114000},{22,3648}]};
get_reward({2003, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,235},{1,120000},{22,3840}]};
get_reward({2004, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,170},{1,54400},{22,1700}]};
get_reward({2004, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,170},{1,59840},{22,1869}]};
get_reward({2004, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,170},{1,65280},{22,2040}]};
get_reward({2004, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,170},{1,70720},{22,2209}]};
get_reward({2004, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,170},{1,76160},{22,2380}]};
get_reward({2004, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,170},{1,81600},{22,2549}]};
get_reward({2004, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,170},{1,87040},{22,2720}]};
get_reward({2004, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,170},{1,92480},{22,2889}]};
get_reward({2004, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,170},{1,97920},{22,3060}]};
get_reward({2004, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,170},{1,103360},{22,3229}]};
get_reward({2004, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,170},{1,108800},{22,3400}]};
get_reward({2005, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,175},{1,56000},{22,1749}]};
get_reward({2005, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,175},{1,61600},{22,1924}]};
get_reward({2005, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,175},{1,67200},{22,2100}]};
get_reward({2005, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,175},{1,72800},{22,2274}]};
get_reward({2005, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,175},{1,78400},{22,2449}]};
get_reward({2005, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,175},{1,84000},{22,2624}]};
get_reward({2005, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,175},{1,89600},{22,2800}]};
get_reward({2005, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,175},{1,95200},{22,2974}]};
get_reward({2005, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,175},{1,100800},{22,3149}]};
get_reward({2005, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,175},{1,106400},{22,3324}]};
get_reward({2005, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,175},{1,112000},{22,3500}]};
get_reward({2006, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,250},{1,64000},{22,2040}]};
get_reward({2006, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,250},{1,70400},{22,2244}]};
get_reward({2006, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,250},{1,76800},{22,2448}]};
get_reward({2006, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,250},{1,83200},{22,2652}]};
get_reward({2006, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,250},{1,89600},{22,2856}]};
get_reward({2006, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,250},{1,96000},{22,3060}]};
get_reward({2006, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,250},{1,102400},{22,3264}]};
get_reward({2006, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,250},{1,108800},{22,3468}]};
get_reward({2006, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,250},{1,115200},{22,3672}]};
get_reward({2006, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,250},{1,121600},{22,3876}]};
get_reward({2006, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,250},{1,128000},{22,4080}]};
get_reward({2007, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,270},{1,68000},{22,2160}]};
get_reward({2007, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,270},{1,74800},{22,2376}]};
get_reward({2007, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,270},{1,81600},{22,2592}]};
get_reward({2007, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,270},{1,88400},{22,2808}]};
get_reward({2007, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,270},{1,95200},{22,3024}]};
get_reward({2007, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,270},{1,102000},{22,3240}]};
get_reward({2007, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,270},{1,108800},{22,3456}]};
get_reward({2007, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,270},{1,115600},{22,3672}]};
get_reward({2007, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,270},{1,122400},{22,3888}]};
get_reward({2007, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,270},{1,129200},{22,4104}]};
get_reward({2007, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,270},{1,136000},{22,4320}]};
get_reward({2008, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{32,5000},{25,300},{1,80000},{22,4000}]};
get_reward({2008, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{32,5000},{25,300},{1,88000},{22,4400}]};
get_reward({2008, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{32,5000},{25,300},{1,96000},{22,4800}]};
get_reward({2008, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{32,5000},{25,300},{1,104000},{22,5200}]};
get_reward({2008, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{32,5000},{25,300},{1,112000},{22,5600}]};
get_reward({2008, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{32,5000},{25,300},{1,120000},{22,6000}]};
get_reward({2008, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{32,5000},{25,300},{1,128000},{22,6400}]};
get_reward({2008, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{32,5000},{25,300},{1,136000},{22,6800}]};
get_reward({2008, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{32,5000},{25,300},{1,144000},{22,7200}]};
get_reward({2008, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{32,5000},{25,300},{1,152000},{22,7600}]};
get_reward({2008, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{32,5000},{25,300},{1,160000},{22,8000}]};
get_reward({3001, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,280},{1,72000},{22,2280}]};
get_reward({3001, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,280},{1,79200},{22,2508}]};
get_reward({3001, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,280},{1,86400},{22,2736}]};
get_reward({3001, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,280},{1,93600},{22,2964}]};
get_reward({3001, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,280},{1,100800},{22,3192}]};
get_reward({3001, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,280},{1,108000},{22,3420}]};
get_reward({3001, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,280},{1,115200},{22,3648}]};
get_reward({3001, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,280},{1,122400},{22,3876}]};
get_reward({3001, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,280},{1,129600},{22,4104}]};
get_reward({3001, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,280},{1,136800},{22,4332}]};
get_reward({3001, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,280},{1,144000},{22,4560}]};
get_reward({3002, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,210},{1,67200},{22,2100}]};
get_reward({3002, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,210},{1,73920},{22,2309}]};
get_reward({3002, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,210},{1,80640},{22,2520}]};
get_reward({3002, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,210},{1,87360},{22,2729}]};
get_reward({3002, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,210},{1,94080},{22,2940}]};
get_reward({3002, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,210},{1,100800},{22,3149}]};
get_reward({3002, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,210},{1,107520},{22,3360}]};
get_reward({3002, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,210},{1,114240},{22,3569}]};
get_reward({3002, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,210},{1,120960},{22,3780}]};
get_reward({3002, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,210},{1,127680},{22,3989}]};
get_reward({3002, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,210},{1,134400},{22,4200}]};
get_reward({3003, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,215},{1,68800},{22,2149}]};
get_reward({3003, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,215},{1,75680},{22,2364}]};
get_reward({3003, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,215},{1,82560},{22,2580}]};
get_reward({3003, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,215},{1,89440},{22,2794}]};
get_reward({3003, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,215},{1,96320},{22,3009}]};
get_reward({3003, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,215},{1,103200},{22,3224}]};
get_reward({3003, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,215},{1,110080},{22,3440}]};
get_reward({3003, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,215},{1,116960},{22,3654}]};
get_reward({3003, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,215},{1,123840},{22,3869}]};
get_reward({3003, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,215},{1,130720},{22,4084}]};
get_reward({3003, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,215},{1,137600},{22,4300}]};
get_reward({3004, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,300},{1,80000},{22,2400}]};
get_reward({3004, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,300},{1,88000},{22,2640}]};
get_reward({3004, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,300},{1,96000},{22,2880}]};
get_reward({3004, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,300},{1,104000},{22,3120}]};
get_reward({3004, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,300},{1,112000},{22,3360}]};
get_reward({3004, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,300},{1,120000},{22,3600}]};
get_reward({3004, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,300},{1,128000},{22,3840}]};
get_reward({3004, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,300},{1,136000},{22,4080}]};
get_reward({3004, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,300},{1,144000},{22,4320}]};
get_reward({3004, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,300},{1,152000},{22,4560}]};
get_reward({3004, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,300},{1,160000},{22,4800}]};
get_reward({3005, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,320},{1,88000},{22,2520}]};
get_reward({3005, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,320},{1,96800},{22,2772}]};
get_reward({3005, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,320},{1,105600},{22,3024}]};
get_reward({3005, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,320},{1,114400},{22,3276}]};
get_reward({3005, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,320},{1,123200},{22,3528}]};
get_reward({3005, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,320},{1,132000},{22,3780}]};
get_reward({3005, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,320},{1,140800},{22,4032}]};
get_reward({3005, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,320},{1,149600},{22,4284}]};
get_reward({3005, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,320},{1,158400},{22,4536}]};
get_reward({3005, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,320},{1,167200},{22,4788}]};
get_reward({3005, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,320},{1,176000},{22,5040}]};
get_reward({3006, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,340},{1,96000},{22,2640}]};
get_reward({3006, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,340},{1,105600},{22,2904}]};
get_reward({3006, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,340},{1,115200},{22,3168}]};
get_reward({3006, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,340},{1,124800},{22,3432}]};
get_reward({3006, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,340},{1,134400},{22,3696}]};
get_reward({3006, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,340},{1,144000},{22,3960}]};
get_reward({3006, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,340},{1,153600},{22,4224}]};
get_reward({3006, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,340},{1,163200},{22,4488}]};
get_reward({3006, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,340},{1,172800},{22,4752}]};
get_reward({3006, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,340},{1,182400},{22,5016}]};
get_reward({3006, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,340},{1,192000},{22,5280}]};
get_reward({3007, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{32,10000},{25,400},{1,120000},{22,4800}]};
get_reward({3007, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{32,10000},{25,400},{1,132000},{22,5280}]};
get_reward({3007, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{32,10000},{25,400},{1,144000},{22,5760}]};
get_reward({3007, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{32,10000},{25,400},{1,156000},{22,6240}]};
get_reward({3007, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{32,10000},{25,400},{1,168000},{22,6720}]};
get_reward({3007, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{32,10000},{25,400},{1,180000},{22,7200}]};
get_reward({3007, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{32,10000},{25,400},{1,192000},{22,7680}]};
get_reward({3007, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{32,10000},{25,400},{1,204000},{22,8160}]};
get_reward({3007, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{32,10000},{25,400},{1,216000},{22,8640}]};
get_reward({3007, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{32,10000},{25,400},{1,228000},{22,9120}]};
get_reward({3007, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{32,10000},{25,400},{1,240000},{22,9600}]};
get_reward({1101, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,100},{1,51500},{22,1500}]};
get_reward({1101, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,100},{1,56650},{22,1650}]};
get_reward({1101, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,100},{1,61800},{22,1800}]};
get_reward({1101, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,100},{1,66950},{22,1950}]};
get_reward({1101, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,100},{1,72100},{22,2100}]};
get_reward({1101, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,100},{1,77250},{22,2250}]};
get_reward({1101, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,100},{1,82400},{22,2400}]};
get_reward({1101, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,100},{1,87550},{22,2550}]};
get_reward({1101, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,100},{1,92700},{22,2700}]};
get_reward({1101, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,100},{1,97850},{22,2850}]};
get_reward({1101, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,100},{1,103000},{22,3000}]};
get_reward({1102, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,115},{1,52500},{22,1600}]};
get_reward({1102, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,115},{1,57750},{22,1760}]};
get_reward({1102, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,115},{1,63000},{22,1920}]};
get_reward({1102, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,115},{1,68250},{22,2080}]};
get_reward({1102, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,115},{1,73500},{22,2240}]};
get_reward({1102, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,115},{1,78750},{22,2400}]};
get_reward({1102, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,115},{1,84000},{22,2560}]};
get_reward({1102, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,115},{1,89250},{22,2720}]};
get_reward({1102, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,115},{1,94500},{22,2880}]};
get_reward({1102, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,115},{1,99750},{22,3040}]};
get_reward({1102, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,115},{1,105000},{22,3200}]};
get_reward({1103, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,110},{1,44000},{22,1375}]};
get_reward({1103, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,110},{1,48400},{22,1512}]};
get_reward({1103, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,110},{1,52800},{22,1650}]};
get_reward({1103, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,110},{1,57200},{22,1787}]};
get_reward({1103, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,110},{1,61600},{22,1925}]};
get_reward({1103, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,110},{1,66000},{22,2062}]};
get_reward({1103, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,110},{1,70400},{22,2200}]};
get_reward({1103, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,110},{1,74800},{22,2337}]};
get_reward({1103, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,110},{1,79200},{22,2475}]};
get_reward({1103, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,110},{1,83600},{22,2612}]};
get_reward({1103, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,110},{1,88000},{22,2750}]};
get_reward({1104, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,115},{1,46000},{22,1437}]};
get_reward({1104, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,115},{1,50600},{22,1581}]};
get_reward({1104, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,115},{1,55200},{22,1725}]};
get_reward({1104, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,115},{1,59800},{22,1868}]};
get_reward({1104, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,115},{1,64400},{22,2012}]};
get_reward({1104, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,115},{1,69000},{22,2156}]};
get_reward({1104, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,115},{1,73600},{22,2300}]};
get_reward({1104, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,115},{1,78200},{22,2443}]};
get_reward({1104, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,115},{1,82800},{22,2587}]};
get_reward({1104, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,115},{1,87400},{22,2731}]};
get_reward({1104, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,115},{1,92000},{22,2875}]};
get_reward({1105, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,130},{1,55000},{22,1700}]};
get_reward({1105, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,130},{1,60500},{22,1870}]};
get_reward({1105, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,130},{1,66000},{22,2040}]};
get_reward({1105, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,130},{1,71500},{22,2210}]};
get_reward({1105, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,130},{1,77000},{22,2380}]};
get_reward({1105, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,130},{1,82500},{22,2550}]};
get_reward({1105, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,130},{1,88000},{22,2720}]};
get_reward({1105, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,130},{1,93500},{22,2890}]};
get_reward({1105, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,130},{1,99000},{22,3060}]};
get_reward({1105, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,130},{1,104500},{22,3230}]};
get_reward({1105, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,130},{1,110000},{22,3400}]};
get_reward({1106, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,145},{1,57500},{22,1800}]};
get_reward({1106, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,145},{1,63250},{22,1980}]};
get_reward({1106, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,145},{1,69000},{22,2160}]};
get_reward({1106, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,145},{1,74750},{22,2340}]};
get_reward({1106, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,145},{1,80500},{22,2520}]};
get_reward({1106, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,145},{1,86250},{22,2700}]};
get_reward({1106, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,145},{1,92000},{22,2880}]};
get_reward({1106, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,145},{1,97750},{22,3060}]};
get_reward({1106, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,145},{1,103500},{22,3240}]};
get_reward({1106, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,145},{1,109250},{22,3420}]};
get_reward({1106, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,145},{1,115000},{22,3600}]};
get_reward({1107, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,160},{1,60000},{22,1900}]};
get_reward({1107, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,160},{1,66000},{22,2090}]};
get_reward({1107, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,160},{1,72000},{22,2280}]};
get_reward({1107, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,160},{1,78000},{22,2470}]};
get_reward({1107, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,160},{1,84000},{22,2660}]};
get_reward({1107, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,160},{1,90000},{22,2850}]};
get_reward({1107, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,160},{1,96000},{22,3040}]};
get_reward({1107, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,160},{1,102000},{22,3230}]};
get_reward({1107, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,160},{1,108000},{22,3420}]};
get_reward({1107, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,160},{1,114000},{22,3610}]};
get_reward({1107, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,160},{1,120000},{22,3800}]};
get_reward({1108, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,175},{1,62500},{22,2000}]};
get_reward({1108, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,175},{1,68750},{22,2200}]};
get_reward({1108, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,175},{1,75000},{22,2400}]};
get_reward({1108, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,175},{1,81250},{22,2600}]};
get_reward({1108, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,175},{1,87500},{22,2800}]};
get_reward({1108, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,175},{1,93750},{22,3000}]};
get_reward({1108, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,175},{1,100000},{22,3200}]};
get_reward({1108, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,175},{1,106250},{22,3400}]};
get_reward({1108, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,175},{1,112500},{22,3600}]};
get_reward({1108, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,175},{1,118750},{22,3800}]};
get_reward({1108, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,175},{1,125000},{22,4000}]};
get_reward({1109, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{32,2500},{25,200},{1,75000},{22,4000}]};
get_reward({1109, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{32,2500},{25,200},{1,82500},{22,4400}]};
get_reward({1109, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{32,2500},{25,200},{1,90000},{22,4800}]};
get_reward({1109, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{32,2500},{25,200},{1,97500},{22,5200}]};
get_reward({1109, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{32,2500},{25,200},{1,105000},{22,5600}]};
get_reward({1109, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{32,2500},{25,200},{1,112500},{22,6000}]};
get_reward({1109, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{32,2500},{25,200},{1,120000},{22,6400}]};
get_reward({1109, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{32,2500},{25,200},{1,127500},{22,6800}]};
get_reward({1109, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{32,2500},{25,200},{1,135000},{22,7200}]};
get_reward({1109, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{32,2500},{25,200},{1,142500},{22,7600}]};
get_reward({1109, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{32,2500},{25,200},{1,150000},{22,8000}]};
get_reward({2101, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,210},{1,65000},{22,2100}]};
get_reward({2101, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,210},{1,71500},{22,2310}]};
get_reward({2101, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,210},{1,78000},{22,2520}]};
get_reward({2101, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,210},{1,84500},{22,2730}]};
get_reward({2101, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,210},{1,91000},{22,2940}]};
get_reward({2101, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,210},{1,97500},{22,3150}]};
get_reward({2101, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,210},{1,104000},{22,3360}]};
get_reward({2101, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,210},{1,110500},{22,3570}]};
get_reward({2101, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,210},{1,117000},{22,3780}]};
get_reward({2101, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,210},{1,123500},{22,3990}]};
get_reward({2101, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,210},{1,130000},{22,4200}]};
get_reward({2102, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,220},{1,70000},{22,2250}]};
get_reward({2102, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,220},{1,77000},{22,2475}]};
get_reward({2102, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,220},{1,84000},{22,2700}]};
get_reward({2102, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,220},{1,91000},{22,2925}]};
get_reward({2102, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,220},{1,98000},{22,3150}]};
get_reward({2102, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,220},{1,105000},{22,3375}]};
get_reward({2102, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,220},{1,112000},{22,3600}]};
get_reward({2102, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,220},{1,119000},{22,3825}]};
get_reward({2102, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,220},{1,126000},{22,4050}]};
get_reward({2102, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,220},{1,133000},{22,4275}]};
get_reward({2102, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,220},{1,140000},{22,4500}]};
get_reward({2103, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,235},{1,75000},{22,2400}]};
get_reward({2103, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,235},{1,82500},{22,2640}]};
get_reward({2103, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,235},{1,90000},{22,2880}]};
get_reward({2103, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,235},{1,97500},{22,3120}]};
get_reward({2103, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,235},{1,105000},{22,3360}]};
get_reward({2103, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,235},{1,112500},{22,3600}]};
get_reward({2103, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,235},{1,120000},{22,3840}]};
get_reward({2103, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,235},{1,127500},{22,4080}]};
get_reward({2103, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,235},{1,135000},{22,4320}]};
get_reward({2103, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,235},{1,142500},{22,4560}]};
get_reward({2103, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,235},{1,150000},{22,4800}]};
get_reward({2104, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,170},{1,68000},{22,2125}]};
get_reward({2104, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,170},{1,74800},{22,2337}]};
get_reward({2104, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,170},{1,81600},{22,2550}]};
get_reward({2104, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,170},{1,88400},{22,2762}]};
get_reward({2104, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,170},{1,95200},{22,2975}]};
get_reward({2104, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,170},{1,102000},{22,3187}]};
get_reward({2104, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,170},{1,108800},{22,3400}]};
get_reward({2104, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,170},{1,115600},{22,3612}]};
get_reward({2104, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,170},{1,122400},{22,3825}]};
get_reward({2104, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,170},{1,129200},{22,4037}]};
get_reward({2104, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,170},{1,136000},{22,4250}]};
get_reward({2105, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,175},{1,70000},{22,2187}]};
get_reward({2105, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,175},{1,77000},{22,2406}]};
get_reward({2105, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,175},{1,84000},{22,2625}]};
get_reward({2105, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,175},{1,91000},{22,2843}]};
get_reward({2105, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,175},{1,98000},{22,3062}]};
get_reward({2105, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,175},{1,105000},{22,3281}]};
get_reward({2105, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,175},{1,112000},{22,3500}]};
get_reward({2105, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,175},{1,119000},{22,3718}]};
get_reward({2105, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,175},{1,126000},{22,3937}]};
get_reward({2105, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,175},{1,133000},{22,4156}]};
get_reward({2105, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,175},{1,140000},{22,4375}]};
get_reward({2106, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,250},{1,80000},{22,2550}]};
get_reward({2106, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,250},{1,88000},{22,2805}]};
get_reward({2106, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,250},{1,96000},{22,3060}]};
get_reward({2106, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,250},{1,104000},{22,3315}]};
get_reward({2106, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,250},{1,112000},{22,3570}]};
get_reward({2106, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,250},{1,120000},{22,3825}]};
get_reward({2106, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,250},{1,128000},{22,4080}]};
get_reward({2106, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,250},{1,136000},{22,4335}]};
get_reward({2106, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,250},{1,144000},{22,4590}]};
get_reward({2106, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,250},{1,152000},{22,4845}]};
get_reward({2106, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,250},{1,160000},{22,5100}]};
get_reward({2107, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,270},{1,85000},{22,2700}]};
get_reward({2107, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,270},{1,93500},{22,2970}]};
get_reward({2107, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,270},{1,102000},{22,3240}]};
get_reward({2107, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,270},{1,110500},{22,3510}]};
get_reward({2107, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,270},{1,119000},{22,3780}]};
get_reward({2107, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,270},{1,127500},{22,4050}]};
get_reward({2107, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,270},{1,136000},{22,4320}]};
get_reward({2107, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,270},{1,144500},{22,4590}]};
get_reward({2107, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,270},{1,153000},{22,4860}]};
get_reward({2107, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,270},{1,161500},{22,5130}]};
get_reward({2107, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,270},{1,170000},{22,5400}]};
get_reward({2108, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{32,5000},{25,300},{1,100000},{22,5000}]};
get_reward({2108, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{32,5000},{25,300},{1,110000},{22,5500}]};
get_reward({2108, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{32,5000},{25,300},{1,120000},{22,6000}]};
get_reward({2108, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{32,5000},{25,300},{1,130000},{22,6500}]};
get_reward({2108, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{32,5000},{25,300},{1,140000},{22,7000}]};
get_reward({2108, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{32,5000},{25,300},{1,150000},{22,7500}]};
get_reward({2108, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{32,5000},{25,300},{1,160000},{22,8000}]};
get_reward({2108, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{32,5000},{25,300},{1,170000},{22,8500}]};
get_reward({2108, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{32,5000},{25,300},{1,180000},{22,9000}]};
get_reward({2108, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{32,5000},{25,300},{1,190000},{22,9500}]};
get_reward({2108, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{32,5000},{25,300},{1,200000},{22,10000}]};
get_reward({3101, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,280},{1,90000},{22,2850}]};
get_reward({3101, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,280},{1,99000},{22,3135}]};
get_reward({3101, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,280},{1,108000},{22,3420}]};
get_reward({3101, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,280},{1,117000},{22,3705}]};
get_reward({3101, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,280},{1,126000},{22,3990}]};
get_reward({3101, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,280},{1,135000},{22,4275}]};
get_reward({3101, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,280},{1,144000},{22,4560}]};
get_reward({3101, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,280},{1,153000},{22,4845}]};
get_reward({3101, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,280},{1,162000},{22,5130}]};
get_reward({3101, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,280},{1,171000},{22,5415}]};
get_reward({3101, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,280},{1,180000},{22,5700}]};
get_reward({3102, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,210},{1,84000},{22,2625}]};
get_reward({3102, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,210},{1,92400},{22,2887}]};
get_reward({3102, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,210},{1,100800},{22,3150}]};
get_reward({3102, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,210},{1,109200},{22,3412}]};
get_reward({3102, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,210},{1,117600},{22,3675}]};
get_reward({3102, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,210},{1,126000},{22,3937}]};
get_reward({3102, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,210},{1,134400},{22,4200}]};
get_reward({3102, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,210},{1,142800},{22,4462}]};
get_reward({3102, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,210},{1,151200},{22,4725}]};
get_reward({3102, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,210},{1,159600},{22,4987}]};
get_reward({3102, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,210},{1,168000},{22,5250}]};
get_reward({3103, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,215},{1,86000},{22,2687}]};
get_reward({3103, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,215},{1,94600},{22,2956}]};
get_reward({3103, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,215},{1,103200},{22,3225}]};
get_reward({3103, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,215},{1,111800},{22,3493}]};
get_reward({3103, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,215},{1,120400},{22,3762}]};
get_reward({3103, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,215},{1,129000},{22,4031}]};
get_reward({3103, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,215},{1,137600},{22,4300}]};
get_reward({3103, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,215},{1,146200},{22,4568}]};
get_reward({3103, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,215},{1,154800},{22,4837}]};
get_reward({3103, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,215},{1,163400},{22,5106}]};
get_reward({3103, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,215},{1,172000},{22,5375}]};
get_reward({3104, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,300},{1,100000},{22,3000}]};
get_reward({3104, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,300},{1,110000},{22,3300}]};
get_reward({3104, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,300},{1,120000},{22,3600}]};
get_reward({3104, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,300},{1,130000},{22,3900}]};
get_reward({3104, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,300},{1,140000},{22,4200}]};
get_reward({3104, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,300},{1,150000},{22,4500}]};
get_reward({3104, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,300},{1,160000},{22,4800}]};
get_reward({3104, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,300},{1,170000},{22,5100}]};
get_reward({3104, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,300},{1,180000},{22,5400}]};
get_reward({3104, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,300},{1,190000},{22,5700}]};
get_reward({3104, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,300},{1,200000},{22,6000}]};
get_reward({3105, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,320},{1,110000},{22,3150}]};
get_reward({3105, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,320},{1,121000},{22,3465}]};
get_reward({3105, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,320},{1,132000},{22,3780}]};
get_reward({3105, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,320},{1,143000},{22,4095}]};
get_reward({3105, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,320},{1,154000},{22,4410}]};
get_reward({3105, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,320},{1,165000},{22,4725}]};
get_reward({3105, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,320},{1,176000},{22,5040}]};
get_reward({3105, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,320},{1,187000},{22,5355}]};
get_reward({3105, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,320},{1,198000},{22,5670}]};
get_reward({3105, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,320},{1,209000},{22,5985}]};
get_reward({3105, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,320},{1,220000},{22,6300}]};
get_reward({3106, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,340},{1,120000},{22,3300}]};
get_reward({3106, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,340},{1,132000},{22,3630}]};
get_reward({3106, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,340},{1,144000},{22,3960}]};
get_reward({3106, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,340},{1,156000},{22,4290}]};
get_reward({3106, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,340},{1,168000},{22,4620}]};
get_reward({3106, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,340},{1,180000},{22,4950}]};
get_reward({3106, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,340},{1,192000},{22,5280}]};
get_reward({3106, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,340},{1,204000},{22,5610}]};
get_reward({3106, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,340},{1,216000},{22,5940}]};
get_reward({3106, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,340},{1,228000},{22,6270}]};
get_reward({3106, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,340},{1,240000},{22,6600}]};
get_reward({3107, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{32,10000},{25,400},{1,150000},{22,6000}]};
get_reward({3107, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{32,10000},{25,400},{1,165000},{22,6600}]};
get_reward({3107, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{32,10000},{25,400},{1,180000},{22,7200}]};
get_reward({3107, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{32,10000},{25,400},{1,195000},{22,7800}]};
get_reward({3107, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{32,10000},{25,400},{1,210000},{22,8400}]};
get_reward({3107, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{32,10000},{25,400},{1,225000},{22,9000}]};
get_reward({3107, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{32,10000},{25,400},{1,240000},{22,9600}]};
get_reward({3107, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{32,10000},{25,400},{1,255000},{22,10200}]};
get_reward({3107, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{32,10000},{25,400},{1,270000},{22,10800}]};
get_reward({3107, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{32,10000},{25,400},{1,285000},{22,11400}]};
get_reward({3107, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{32,10000},{25,400},{1,300000},{22,12000}]};
get_reward({4001, Lev}) when Lev >= 1 andalso Lev =< 39 -> {1, [{25,2000},{1,125000},{22,4000}]};
get_reward({4001, Lev}) when Lev >= 40 andalso Lev =< 49 -> {1, [{25,2000},{1,137500},{22,4400}]};
get_reward({4001, Lev}) when Lev >= 50 andalso Lev =< 59 -> {1, [{25,2000},{1,150000},{22,4800}]};
get_reward({4001, Lev}) when Lev >= 60 andalso Lev =< 69 -> {1, [{25,2000},{1,162500},{22,5200}]};
get_reward({4001, Lev}) when Lev >= 70 andalso Lev =< 79 -> {1, [{25,2000},{1,175000},{22,5600}]};
get_reward({4001, Lev}) when Lev >= 80 andalso Lev =< 89 -> {1, [{25,2000},{1,187500},{22,6000}]};
get_reward({4001, Lev}) when Lev >= 90 andalso Lev =< 99 -> {1, [{25,2000},{1,200000},{22,6400}]};
get_reward({4001, Lev}) when Lev >= 100 andalso Lev =< 119 -> {1, [{25,2000},{1,212500},{22,6800}]};
get_reward({4001, Lev}) when Lev >= 120 andalso Lev =< 139 -> {1, [{25,2000},{1,225000},{22,7200}]};
get_reward({4001, Lev}) when Lev >= 140 andalso Lev =< 159 -> {1, [{25,2000},{1,237500},{22,7600}]};
get_reward({4001, Lev}) when Lev >= 160 andalso Lev =< 999 -> {1, [{25,2000},{1,250000},{22,8000}]};
get_reward(_Info)-> ?ERR("get_reward_data_not_exist===>~w", [_Info]), undefined.

get_robot_ids({10101, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70001,100},{70002,100},{70003,100},{70004,100},{70005,100},{70006,100},{70007,100},{70008,100},{70009,100},{70010,100},{70011,100},{70012,100},{70013,100},{70014,100},{70015,100},{70016,100},{70017,100},{70018,100},{70019,100},{70020,100},{70021,100}];
get_robot_ids({10102, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70051,100},{70052,100},{70053,100},{70054,100},{70055,100},{70056,100},{70057,100},{70058,100},{70059,100},{70060,100},{70061,100},{70062,100},{70063,100},{70064,100},{70065,100},{70066,100},{70067,100},{70068,100},{70069,100},{70070,100},{70071,100}];
get_robot_ids({10103, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70101,100},{70102,100},{70103,100},{70104,100},{70105,100},{70106,100},{70107,100},{70108,100},{70109,100},{70110,100},{70111,100},{70112,100},{70113,100},{70114,100},{70115,100},{70116,100},{70117,100},{70118,100},{70119,100},{70120,100},{70121,100}];
get_robot_ids({10104, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70151,100},{70152,100},{70153,100},{70154,100},{70155,100},{70156,100},{70157,100},{70158,100},{70159,100},{70160,100},{70161,100},{70162,100},{70163,100},{70164,100},{70165,100},{70166,100},{70167,100},{70168,100},{70169,100},{70170,100},{70171,100}];
get_robot_ids({10105, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70201,100},{70202,100},{70203,100},{70204,100},{70205,100},{70206,100},{70207,100},{70208,100},{70209,100},{70210,100},{70211,100},{70212,100},{70213,100},{70214,100},{70215,100},{70216,100},{70217,100},{70218,100},{70219,100},{70220,100},{70221,100}];
get_robot_ids({10106, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70251,100},{70252,100},{70253,100},{70254,100},{70255,100},{70256,100},{70257,100},{70258,100},{70259,100},{70260,100},{70261,100},{70262,100},{70263,100},{70264,100},{70265,100},{70266,100},{70267,100},{70268,100},{70269,100},{70270,100},{70271,100}];
get_robot_ids({10107, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70301,100},{70302,100},{70303,100},{70304,100},{70305,100},{70306,100},{70307,100},{70308,100},{70309,100},{70310,100},{70311,100},{70312,100},{70313,100},{70314,100},{70315,100},{70316,100},{70317,100},{70318,100},{70319,100},{70320,100},{70321,100}];
get_robot_ids({10108, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70351,100},{70352,100},{70353,100},{70354,100},{70355,100},{70356,100},{70357,100},{70358,100},{70359,100},{70360,100},{70361,100},{70362,100},{70363,100},{70364,100},{70365,100},{70366,100},{70367,100},{70368,100},{70369,100},{70370,100},{70371,100}];
get_robot_ids({10111, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70401,100},{70402,100},{70403,100},{70404,100},{70405,100},{70406,100},{70407,100},{70408,100},{70409,100},{70410,100},{70411,100},{70412,100},{70413,100},{70414,100},{70415,100},{70416,100},{70417,100},{70418,100},{70419,100},{70420,100},{70421,100}];
get_robot_ids({10112, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70451,100},{70452,100},{70453,100},{70454,100},{70455,100},{70456,100},{70457,100},{70458,100},{70459,100},{70460,100},{70461,100},{70462,100},{70463,100},{70464,100},{70465,100},{70466,100},{70467,100},{70468,100},{70469,100},{70470,100},{70471,100}];
get_robot_ids({10113, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70501,100},{70502,100},{70503,100},{70504,100},{70505,100},{70506,100},{70507,100},{70508,100},{70509,100},{70510,100},{70511,100},{70512,100},{70513,100},{70514,100},{70515,100},{70516,100},{70517,100},{70518,100},{70519,100},{70520,100},{70521,100}];
get_robot_ids({10114, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70551,100},{70552,100},{70553,100},{70554,100},{70555,100},{70556,100},{70557,100},{70558,100},{70559,100},{70560,100},{70561,100},{70562,100},{70563,100},{70564,100},{70565,100},{70566,100},{70567,100},{70568,100},{70569,100},{70570,100},{70571,100}];
get_robot_ids({10115, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70601,100},{70602,100},{70603,100},{70604,100},{70605,100},{70606,100},{70607,100},{70608,100},{70609,100},{70610,100},{70611,100},{70612,100},{70613,100},{70614,100},{70615,100},{70616,100},{70617,100},{70618,100},{70619,100},{70620,100},{70621,100}];
get_robot_ids({10116, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70651,100},{70652,100},{70653,100},{70654,100},{70655,100},{70656,100},{70657,100},{70658,100},{70659,100},{70660,100},{70661,100},{70662,100},{70663,100},{70664,100},{70665,100},{70666,100},{70667,100},{70668,100},{70669,100},{70670,100},{70671,100}];
get_robot_ids({10117, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70701,100},{70702,100},{70703,100},{70704,100},{70705,100},{70706,100},{70707,100},{70708,100},{70709,100},{70710,100},{70711,100},{70712,100},{70713,100},{70714,100},{70715,100},{70716,100},{70717,100},{70718,100},{70719,100},{70720,100},{70721,100}];
get_robot_ids({10121, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70751,100},{70752,100},{70753,100},{70754,100},{70755,100},{70756,100},{70757,100},{70758,100},{70759,100},{70760,100},{70761,100},{70762,100},{70763,100},{70764,100},{70765,100},{70766,100},{70767,100},{70768,100},{70769,100},{70770,100},{70771,100}];
get_robot_ids({10122, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70801,100},{70802,100},{70803,100},{70804,100},{70805,100},{70806,100},{70807,100},{70808,100},{70809,100},{70810,100},{70811,100},{70812,100},{70813,100},{70814,100},{70815,100},{70816,100},{70817,100},{70818,100},{70819,100},{70820,100},{70821,100}];
get_robot_ids({10123, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70851,100},{70852,100},{70853,100},{70854,100},{70855,100},{70856,100},{70857,100},{70858,100},{70859,100},{70860,100},{70861,100},{70862,100},{70863,100},{70864,100},{70865,100},{70866,100},{70867,100},{70868,100},{70869,100},{70870,100},{70871,100}];
get_robot_ids({10124, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70901,100},{70902,100},{70903,100},{70904,100},{70905,100},{70906,100},{70907,100},{70908,100},{70909,100},{70910,100},{70911,100},{70912,100},{70913,100},{70914,100},{70915,100},{70916,100},{70917,100},{70918,100},{70919,100},{70920,100},{70921,100}];
get_robot_ids({10125, Power}) when Power >= 0 andalso Power =< 99999999 -> [{70951,100},{70952,100},{70953,100},{70954,100},{70955,100},{70956,100},{70957,100},{70958,100},{70959,100},{70960,100},{70961,100},{70962,100},{70963,100},{70964,100},{70965,100},{70966,100},{70967,100},{70968,100},{70969,100},{70970,100},{70971,100}];
get_robot_ids({10126, Power}) when Power >= 0 andalso Power =< 99999999 -> [{71001,100},{71002,100},{71003,100},{71004,100},{71005,100},{71006,100},{71007,100},{71008,100},{71009,100},{71010,100},{71011,100},{71012,100},{71013,100},{71014,100},{71015,100},{71016,100},{71017,100},{71018,100},{71019,100},{71020,100},{71021,100}];
get_robot_ids({10201, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72001,100},{72002,100},{72003,100},{72004,100},{72005,100},{72006,100},{72007,100},{72008,100},{72009,100},{72010,100},{72011,100},{72012,100},{72013,100},{72014,100},{72015,100},{72016,100},{72017,100},{72018,100},{72019,100},{72020,100},{72021,100},{72022,100},{72023,100},{72024,100},{72025,100},{72026,100},{72027,100},{72028,100},{72029,100},{72030,100},{72031,100},{72032,100},{72033,100},{72034,100},{72035,100},{72036,100},{72037,100},{72038,100},{72039,100},{72040,100},{72041,100},{72042,100}];
get_robot_ids({10202, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72051,100},{72052,100},{72053,100},{72054,100},{72055,100},{72056,100},{72057,100},{72058,100},{72059,100},{72060,100},{72061,100},{72062,100},{72063,100},{72064,100},{72065,100},{72066,100},{72067,100},{72068,100},{72069,100},{72070,100},{72071,100},{72072,100},{72073,100},{72074,100},{72075,100},{72076,100},{72077,100},{72078,100},{72079,100},{72080,100},{72081,100},{72082,100},{72083,100},{72084,100},{72085,100},{72086,100},{72087,100},{72088,100},{72089,100},{72090,100},{72091,100},{72092,100}];
get_robot_ids({10203, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72101,100},{72102,100},{72103,100},{72104,100},{72105,100},{72106,100},{72107,100},{72108,100},{72109,100},{72110,100},{72111,100},{72112,100},{72113,100},{72114,100},{72115,100},{72116,100},{72117,100},{72118,100},{72119,100},{72120,100},{72121,100},{72122,100},{72123,100},{72124,100},{72125,100},{72126,100},{72127,100},{72128,100},{72129,100},{72130,100},{72131,100},{72132,100},{72133,100},{72134,100},{72135,100},{72136,100},{72137,100},{72138,100},{72139,100},{72140,100},{72141,100},{72142,100}];
get_robot_ids({10204, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72151,100},{72152,100},{72153,100},{72154,100},{72155,100},{72156,100},{72157,100},{72158,100},{72159,100},{72160,100},{72161,100},{72162,100},{72163,100},{72164,100},{72165,100},{72166,100},{72167,100},{72168,100},{72169,100},{72170,100},{72171,100},{72172,100},{72173,100},{72174,100},{72175,100},{72176,100},{72177,100},{72178,100},{72179,100},{72180,100},{72181,100},{72182,100},{72183,100},{72184,100},{72185,100},{72186,100},{72187,100},{72188,100},{72189,100},{72190,100},{72191,100},{72192,100}];
get_robot_ids({10205, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72201,100},{72202,100},{72203,100},{72204,100},{72205,100},{72206,100},{72207,100},{72208,100},{72209,100},{72210,100},{72211,100},{72212,100},{72213,100},{72214,100},{72215,100},{72216,100},{72217,100},{72218,100},{72219,100},{72220,100},{72221,100},{72222,100},{72223,100},{72224,100},{72225,100},{72226,100},{72227,100},{72228,100},{72229,100},{72230,100},{72231,100},{72232,100},{72233,100},{72234,100},{72235,100},{72236,100},{72237,100},{72238,100},{72239,100},{72240,100},{72241,100},{72242,100}];
get_robot_ids({10206, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72251,100},{72252,100},{72253,100},{72254,100},{72255,100},{72256,100},{72257,100},{72258,100},{72259,100},{72260,100},{72261,100},{72262,100},{72263,100},{72264,100},{72265,100},{72266,100},{72267,100},{72268,100},{72269,100},{72270,100},{72271,100},{72272,100},{72273,100},{72274,100},{72275,100},{72276,100},{72277,100},{72278,100},{72279,100},{72280,100},{72281,100},{72282,100},{72283,100},{72284,100},{72285,100},{72286,100},{72287,100},{72288,100},{72289,100},{72290,100},{72291,100},{72292,100}];
get_robot_ids({10207, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72301,100},{72302,100},{72303,100},{72304,100},{72305,100},{72306,100},{72307,100},{72308,100},{72309,100},{72310,100},{72311,100},{72312,100},{72313,100},{72314,100},{72315,100},{72316,100},{72317,100},{72318,100},{72319,100},{72320,100},{72321,100},{72322,100},{72323,100},{72324,100},{72325,100},{72326,100},{72327,100},{72328,100},{72329,100},{72330,100},{72331,100},{72332,100},{72333,100},{72334,100},{72335,100},{72336,100},{72337,100},{72338,100},{72339,100},{72340,100},{72341,100},{72342,100}];
get_robot_ids({10208, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72351,100},{72352,100},{72353,100},{72354,100},{72355,100},{72356,100},{72357,100},{72358,100},{72359,100},{72360,100},{72361,100},{72362,100},{72363,100},{72364,100},{72365,100},{72366,100},{72367,100},{72368,100},{72369,100},{72370,100},{72371,100},{72372,100},{72373,100},{72374,100},{72375,100},{72376,100},{72377,100},{72378,100},{72379,100},{72380,100},{72381,100},{72382,100},{72383,100},{72384,100},{72385,100},{72386,100},{72387,100},{72388,100},{72389,100},{72390,100},{72391,100},{72392,100}];
get_robot_ids({10211, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72401,100},{72402,100},{72403,100},{72404,100},{72405,100},{72406,100},{72407,100},{72408,100},{72409,100},{72410,100},{72411,100},{72412,100},{72413,100},{72414,100},{72415,100},{72416,100},{72417,100},{72418,100},{72419,100},{72420,100},{72421,100},{72422,100},{72423,100},{72424,100},{72425,100},{72426,100},{72427,100},{72428,100},{72429,100},{72430,100},{72431,100},{72432,100},{72433,100},{72434,100},{72435,100},{72436,100},{72437,100},{72438,100},{72439,100},{72440,100},{72441,100},{72442,100}];
get_robot_ids({10212, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72451,100},{72452,100},{72453,100},{72454,100},{72455,100},{72456,100},{72457,100},{72458,100},{72459,100},{72460,100},{72461,100},{72462,100},{72463,100},{72464,100},{72465,100},{72466,100},{72467,100},{72468,100},{72469,100},{72470,100},{72471,100},{72472,100},{72473,100},{72474,100},{72475,100},{72476,100},{72477,100},{72478,100},{72479,100},{72480,100},{72481,100},{72482,100},{72483,100},{72484,100},{72485,100},{72486,100},{72487,100},{72488,100},{72489,100},{72490,100},{72491,100},{72492,100}];
get_robot_ids({10213, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72501,100},{72502,100},{72503,100},{72504,100},{72505,100},{72506,100},{72507,100},{72508,100},{72509,100},{72510,100},{72511,100},{72512,100},{72513,100},{72514,100},{72515,100},{72516,100},{72517,100},{72518,100},{72519,100},{72520,100},{72521,100},{72522,100},{72523,100},{72524,100},{72525,100},{72526,100},{72527,100},{72528,100},{72529,100},{72530,100},{72531,100},{72532,100},{72533,100},{72534,100},{72535,100},{72536,100},{72537,100},{72538,100},{72539,100},{72540,100},{72541,100},{72542,100}];
get_robot_ids({10214, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72551,100},{72552,100},{72553,100},{72554,100},{72555,100},{72556,100},{72557,100},{72558,100},{72559,100},{72560,100},{72561,100},{72562,100},{72563,100},{72564,100},{72565,100},{72566,100},{72567,100},{72568,100},{72569,100},{72570,100},{72571,100},{72572,100},{72573,100},{72574,100},{72575,100},{72576,100},{72577,100},{72578,100},{72579,100},{72580,100},{72581,100},{72582,100},{72583,100},{72584,100},{72585,100},{72586,100},{72587,100},{72588,100},{72589,100},{72590,100},{72591,100},{72592,100}];
get_robot_ids({10215, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72601,100},{72602,100},{72603,100},{72604,100},{72605,100},{72606,100},{72607,100},{72608,100},{72609,100},{72610,100},{72611,100},{72612,100},{72613,100},{72614,100},{72615,100},{72616,100},{72617,100},{72618,100},{72619,100},{72620,100},{72621,100},{72622,100},{72623,100},{72624,100},{72625,100},{72626,100},{72627,100},{72628,100},{72629,100},{72630,100},{72631,100},{72632,100},{72633,100},{72634,100},{72635,100},{72636,100},{72637,100},{72638,100},{72639,100},{72640,100},{72641,100},{72642,100}];
get_robot_ids({10216, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72651,100},{72652,100},{72653,100},{72654,100},{72655,100},{72656,100},{72657,100},{72658,100},{72659,100},{72660,100},{72661,100},{72662,100},{72663,100},{72664,100},{72665,100},{72666,100},{72667,100},{72668,100},{72669,100},{72670,100},{72671,100},{72672,100},{72673,100},{72674,100},{72675,100},{72676,100},{72677,100},{72678,100},{72679,100},{72680,100},{72681,100},{72682,100},{72683,100},{72684,100},{72685,100},{72686,100},{72687,100},{72688,100},{72689,100},{72690,100},{72691,100},{72692,100}];
get_robot_ids({10217, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72701,100},{72702,100},{72703,100},{72704,100},{72705,100},{72706,100},{72707,100},{72708,100},{72709,100},{72710,100},{72711,100},{72712,100},{72713,100},{72714,100},{72715,100},{72716,100},{72717,100},{72718,100},{72719,100},{72720,100},{72721,100},{72722,100},{72723,100},{72724,100},{72725,100},{72726,100},{72727,100},{72728,100},{72729,100},{72730,100},{72731,100},{72732,100},{72733,100},{72734,100},{72735,100},{72736,100},{72737,100},{72738,100},{72739,100},{72740,100},{72741,100},{72742,100}];
get_robot_ids({10221, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72751,100},{72752,100},{72753,100},{72754,100},{72755,100},{72756,100},{72757,100},{72758,100},{72759,100},{72760,100},{72761,100},{72762,100},{72763,100},{72764,100},{72765,100},{72766,100},{72767,100},{72768,100},{72769,100},{72770,100},{72771,100},{72772,100},{72773,100},{72774,100},{72775,100},{72776,100},{72777,100},{72778,100},{72779,100},{72780,100},{72781,100},{72782,100},{72783,100},{72784,100},{72785,100},{72786,100},{72787,100},{72788,100},{72789,100},{72790,100},{72791,100},{72792,100}];
get_robot_ids({10222, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72801,100},{72802,100},{72803,100},{72804,100},{72805,100},{72806,100},{72807,100},{72808,100},{72809,100},{72810,100},{72811,100},{72812,100},{72813,100},{72814,100},{72815,100},{72816,100},{72817,100},{72818,100},{72819,100},{72820,100},{72821,100},{72822,100},{72823,100},{72824,100},{72825,100},{72826,100},{72827,100},{72828,100},{72829,100},{72830,100},{72831,100},{72832,100},{72833,100},{72834,100},{72835,100},{72836,100},{72837,100},{72838,100},{72839,100},{72840,100},{72841,100},{72842,100}];
get_robot_ids({10223, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72851,100},{72852,100},{72853,100},{72854,100},{72855,100},{72856,100},{72857,100},{72858,100},{72859,100},{72860,100},{72861,100},{72862,100},{72863,100},{72864,100},{72865,100},{72866,100},{72867,100},{72868,100},{72869,100},{72870,100},{72871,100},{72872,100},{72873,100},{72874,100},{72875,100},{72876,100},{72877,100},{72878,100},{72879,100},{72880,100},{72881,100},{72882,100},{72883,100},{72884,100},{72885,100},{72886,100},{72887,100},{72888,100},{72889,100},{72890,100},{72891,100},{72892,100}];
get_robot_ids({10224, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72901,100},{72902,100},{72903,100},{72904,100},{72905,100},{72906,100},{72907,100},{72908,100},{72909,100},{72910,100},{72911,100},{72912,100},{72913,100},{72914,100},{72915,100},{72916,100},{72917,100},{72918,100},{72919,100},{72920,100},{72921,100},{72922,100},{72923,100},{72924,100},{72925,100},{72926,100},{72927,100},{72928,100},{72929,100},{72930,100},{72931,100},{72932,100},{72933,100},{72934,100},{72935,100},{72936,100},{72937,100},{72938,100},{72939,100},{72940,100},{72941,100},{72942,100}];
get_robot_ids({10225, Power}) when Power >= 0 andalso Power =< 99999999 -> [{72951,100},{72952,100},{72953,100},{72954,100},{72955,100},{72956,100},{72957,100},{72958,100},{72959,100},{72960,100},{72961,100},{72962,100},{72963,100},{72964,100},{72965,100},{72966,100},{72967,100},{72968,100},{72969,100},{72970,100},{72971,100},{72972,100},{72973,100},{72974,100},{72975,100},{72976,100},{72977,100},{72978,100},{72979,100},{72980,100},{72981,100},{72982,100},{72983,100},{72984,100},{72985,100},{72986,100},{72987,100},{72988,100},{72989,100},{72990,100},{72991,100},{72992,100}];
get_robot_ids({10226, Power}) when Power >= 0 andalso Power =< 99999999 -> [{73001,100},{73002,100},{73003,100},{73004,100},{73005,100},{73006,100},{73007,100},{73008,100},{73009,100},{73010,100},{73011,100},{73012,100},{73013,100},{73014,100},{73015,100},{73016,100},{73017,100},{73018,100},{73019,100},{73020,100},{73021,100},{73022,100},{73023,100},{73024,100},{73025,100},{73026,100},{73027,100},{73028,100},{73029,100},{73030,100},{73031,100},{73032,100},{73033,100},{73034,100},{73035,100},{73036,100},{73037,100},{73038,100},{73039,100},{73040,100},{73041,100},{73042,100}];
get_robot_ids({20101, Power}) when Power >= 0 andalso Power =< 160000 -> [{75001,100}];
get_robot_ids({20101, Power}) when Power >= 160001 andalso Power =< 200000 -> [{75002,100}];
get_robot_ids({20101, Power}) when Power >= 200001 andalso Power =< 250000 -> [{75003,100}];
get_robot_ids({20101, Power}) when Power >= 250001 andalso Power =< 350000 -> [{75004,100}];
get_robot_ids({20101, Power}) when Power >= 350001 andalso Power =< 600000 -> [{75005,100}];
get_robot_ids({20101, Power}) when Power >= 600001 andalso Power =< 1050000 -> [{75006,100}];
get_robot_ids({20101, Power}) when Power >= 1050001 andalso Power =< 1650000 -> [{75007,100}];
get_robot_ids({20101, Power}) when Power >= 1650001 andalso Power =< 2500000 -> [{75008,100}];
get_robot_ids({20101, Power}) when Power >= 2500001 andalso Power =< 3700000 -> [{75009,100}];
get_robot_ids({20101, Power}) when Power >= 3700001 andalso Power =< 99999999 -> [{75010,100}];
get_robot_ids({30101, Power}) when Power >= 0 andalso Power =< 99999999 -> [{74001,100},{74002,100}];
get_robot_ids({30102, Power}) when Power >= 0 andalso Power =< 99999999 -> [{74011,100},{74012,100}];
get_robot_ids({30103, Power}) when Power >= 0 andalso Power =< 99999999 -> [{74021,100},{74022,100}];
get_robot_ids({40101, Power}) when Power >= 0 andalso Power =< 160000 -> [{66051,100},{66052,100},{66151,100},{66152,100},{66201,100},{66202,100}];
get_robot_ids({40101, Power}) when Power >= 160001 andalso Power =< 200000 -> [{66053,100},{66054,100},{66153,100},{66154,100},{66203,100},{66204,100}];
get_robot_ids({40101, Power}) when Power >= 200001 andalso Power =< 250000 -> [{66055,100},{66056,100},{66155,100},{66156,100},{66205,100},{66206,100}];
get_robot_ids({40101, Power}) when Power >= 250001 andalso Power =< 350000 -> [{66057,100},{66058,100},{66157,100},{66158,100},{66207,100},{66208,100}];
get_robot_ids({40101, Power}) when Power >= 350001 andalso Power =< 600000 -> [{66059,100},{66060,100},{66159,100},{66160,100},{66209,100},{66210,100}];
get_robot_ids({40101, Power}) when Power >= 600001 andalso Power =< 1050000 -> [{66061,100},{66062,100},{66161,100},{66162,100},{66211,100},{66212,100}];
get_robot_ids({40101, Power}) when Power >= 1050001 andalso Power =< 1650000 -> [{66063,100},{66064,100},{66163,100},{66164,100},{66213,100},{66214,100}];
get_robot_ids({40101, Power}) when Power >= 1650001 andalso Power =< 2500000 -> [{66065,100},{66066,100},{66165,100},{66166,100},{66215,100},{66216,100}];
get_robot_ids({40101, Power}) when Power >= 2500001 andalso Power =< 3700000 -> [{66067,100},{66068,100},{66167,100},{66168,100},{66217,100},{66218,100}];
get_robot_ids({40101, Power}) when Power >= 3700001 andalso Power =< 99999999 -> [{66069,100},{66070,100},{66169,100},{66170,100},{66219,100},{66220,100}];
get_robot_ids({40102, Power}) when Power >= 0 andalso Power =< 160000 -> [{66301,100},{66302,100},{66401,100},{66402,100}];
get_robot_ids({40102, Power}) when Power >= 160001 andalso Power =< 200000 -> [{66303,100},{66304,100},{66403,100},{66404,100}];
get_robot_ids({40102, Power}) when Power >= 200001 andalso Power =< 250000 -> [{66305,100},{66306,100},{66405,100},{66406,100}];
get_robot_ids({40102, Power}) when Power >= 250001 andalso Power =< 350000 -> [{66307,100},{66308,100},{66407,100},{66408,100}];
get_robot_ids({40102, Power}) when Power >= 350001 andalso Power =< 600000 -> [{66309,100},{66310,100},{66409,100},{66410,100}];
get_robot_ids({40102, Power}) when Power >= 600001 andalso Power =< 1050000 -> [{66311,100},{66312,100},{66411,100},{66412,100}];
get_robot_ids({40102, Power}) when Power >= 1050001 andalso Power =< 1650000 -> [{66313,100},{66314,100},{66413,100},{66414,100}];
get_robot_ids({40102, Power}) when Power >= 1650001 andalso Power =< 2500000 -> [{66315,100},{66316,100},{66415,100},{66416,100}];
get_robot_ids({40102, Power}) when Power >= 2500001 andalso Power =< 3700000 -> [{66317,100},{66318,100},{66417,100},{66418,100}];
get_robot_ids({40102, Power}) when Power >= 3700001 andalso Power =< 99999999 -> [{66319,100},{66320,100},{66419,100},{66420,100}];
get_robot_ids(_Info)-> ?ERR("get_robot_ids_data_not_exist===>~w", [_Info]), undefined.

get_guard_ext({1101, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{350,400}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1101, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{350,400}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1101, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{350,400}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1101, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{350,400}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1101, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{350,400}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1101, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{350,400}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1101, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{350,400}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1102, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{370,420}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1102, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{370,420}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1102, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{370,420}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1102, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{370,420}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1102, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{370,420}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1102, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{370,420}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1102, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{370,420}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1103, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{390,440}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1103, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{390,440}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1103, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{390,440}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1103, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{390,440}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1103, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{390,440}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1103, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{390,440}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1103, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{390,440}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1104, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{410,460}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1104, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{410,460}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1104, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{410,460}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1104, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{410,460}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1104, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{410,460}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1104, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{410,460}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1104, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{410,460}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1105, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{430,480}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1105, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{430,480}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1105, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{430,480}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1105, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{430,480}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1105, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{430,480}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1105, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{430,480}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1105, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{430,480}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1106, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{450,500}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1106, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{450,500}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1106, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{450,500}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1106, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{450,500}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1106, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{450,500}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1106, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{450,500}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1106, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{450,500}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1201, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{550,600}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1201, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{550,600}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1201, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{550,600}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1201, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{550,600}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1201, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{550,600}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1201, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{550,600}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1201, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{550,600}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1202, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{600,650}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1202, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{600,650}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1202, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{600,650}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1202, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{600,650}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1202, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{600,650}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1202, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{600,650}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1202, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{600,650}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1203, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{650,700}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({1203, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{650,700}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({1203, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{650,700}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({1203, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{650,700}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1203, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{650,700}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1203, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{650,700}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1203, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{650,700}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({1204, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{700,750}]},{strength,1003,{hp_max_per,704},{atk_per,700}}];
get_guard_ext({1204, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{700,750}]},{strength,1003,{hp_max_per,754},{atk_per,750}}];
get_guard_ext({1204, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{700,750}]},{strength,1003,{hp_max_per,905},{atk_per,900}}];
get_guard_ext({1204, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{700,750}]},{strength,1003,{hp_max_per,1006},{atk_per,1000}}];
get_guard_ext({1204, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{700,750}]},{strength,1003,{hp_max_per,1006},{atk_per,1000}}];
get_guard_ext({1204, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{700,750}]},{strength,1003,{hp_max_per,1006},{atk_per,1000}}];
get_guard_ext({1204, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{700,750}]},{strength,1003,{hp_max_per,1006},{atk_per,1000}}];
get_guard_ext({1205, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{750,800}]},{strength,1045,{hp_max_per,763},{atk_per,700}}];
get_guard_ext({1205, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{750,800}]},{strength,1045,{hp_max_per,817},{atk_per,750}}];
get_guard_ext({1205, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{750,800}]},{strength,1045,{hp_max_per,981},{atk_per,900}}];
get_guard_ext({1205, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{750,800}]},{strength,1045,{hp_max_per,1090},{atk_per,1000}}];
get_guard_ext({1205, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{750,800}]},{strength,1045,{hp_max_per,1090},{atk_per,1000}}];
get_guard_ext({1205, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{750,800}]},{strength,1045,{hp_max_per,1090},{atk_per,1000}}];
get_guard_ext({1205, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{750,800}]},{strength,1045,{hp_max_per,1090},{atk_per,1000}}];
get_guard_ext({1311, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{800,850}]},{strength,1147,{hp_max_per,905},{atk_per,700}}];
get_guard_ext({1311, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{800,850}]},{strength,1147,{hp_max_per,970},{atk_per,750}}];
get_guard_ext({1311, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{800,850}]},{strength,1147,{hp_max_per,1164},{atk_per,900}}];
get_guard_ext({1311, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{800,850}]},{strength,1147,{hp_max_per,1294},{atk_per,1000}}];
get_guard_ext({1311, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{800,850}]},{strength,1147,{hp_max_per,1294},{atk_per,1000}}];
get_guard_ext({1311, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{800,850}]},{strength,1147,{hp_max_per,1294},{atk_per,1000}}];
get_guard_ext({1311, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{800,850}]},{strength,1147,{hp_max_per,1294},{atk_per,1000}}];
get_guard_ext({1312, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{830,880}]},{strength,1173,{hp_max_per,942},{atk_per,700}}];
get_guard_ext({1312, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{830,880}]},{strength,1173,{hp_max_per,1009},{atk_per,750}}];
get_guard_ext({1312, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{830,880}]},{strength,1173,{hp_max_per,1211},{atk_per,900}}];
get_guard_ext({1312, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{830,880}]},{strength,1173,{hp_max_per,1346},{atk_per,1000}}];
get_guard_ext({1312, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{830,880}]},{strength,1173,{hp_max_per,1346},{atk_per,1000}}];
get_guard_ext({1312, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{830,880}]},{strength,1173,{hp_max_per,1346},{atk_per,1000}}];
get_guard_ext({1312, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{830,880}]},{strength,1173,{hp_max_per,1346},{atk_per,1000}}];
get_guard_ext({1313, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{860,910}]},{strength,1198,{hp_max_per,977},{atk_per,700}}];
get_guard_ext({1313, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{860,910}]},{strength,1198,{hp_max_per,1047},{atk_per,750}}];
get_guard_ext({1313, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{860,910}]},{strength,1198,{hp_max_per,1256},{atk_per,900}}];
get_guard_ext({1313, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{860,910}]},{strength,1198,{hp_max_per,1396},{atk_per,1000}}];
get_guard_ext({1313, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{860,910}]},{strength,1198,{hp_max_per,1396},{atk_per,1000}}];
get_guard_ext({1313, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{860,910}]},{strength,1198,{hp_max_per,1396},{atk_per,1000}}];
get_guard_ext({1313, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{860,910}]},{strength,1198,{hp_max_per,1396},{atk_per,1000}}];
get_guard_ext({1314, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{890,940}]},{strength,1224,{hp_max_per,1013},{atk_per,700}}];
get_guard_ext({1314, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{890,940}]},{strength,1224,{hp_max_per,1086},{atk_per,750}}];
get_guard_ext({1314, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{890,940}]},{strength,1224,{hp_max_per,1303},{atk_per,900}}];
get_guard_ext({1314, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{890,940}]},{strength,1224,{hp_max_per,1448},{atk_per,1000}}];
get_guard_ext({1314, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{890,940}]},{strength,1224,{hp_max_per,1448},{atk_per,1000}}];
get_guard_ext({1314, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{890,940}]},{strength,1224,{hp_max_per,1448},{atk_per,1000}}];
get_guard_ext({1314, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{890,940}]},{strength,1224,{hp_max_per,1448},{atk_per,1000}}];
get_guard_ext({1321, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{930,980}]},{strength,1275,{hp_max_per,1085},{atk_per,700}}];
get_guard_ext({1321, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{930,980}]},{strength,1275,{hp_max_per,1162},{atk_per,750}}];
get_guard_ext({1321, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{930,980}]},{strength,1275,{hp_max_per,1395},{atk_per,900}}];
get_guard_ext({1321, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{930,980}]},{strength,1275,{hp_max_per,1550},{atk_per,1000}}];
get_guard_ext({1321, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{930,980}]},{strength,1275,{hp_max_per,1550},{atk_per,1000}}];
get_guard_ext({1321, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{930,980}]},{strength,1275,{hp_max_per,1550},{atk_per,1000}}];
get_guard_ext({1321, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{930,980}]},{strength,1275,{hp_max_per,1550},{atk_per,1000}}];
get_guard_ext({1322, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{950,1000}]},{strength,1317,{hp_max_per,1143},{atk_per,700}}];
get_guard_ext({1322, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{950,1000}]},{strength,1317,{hp_max_per,1225},{atk_per,750}}];
get_guard_ext({1322, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{950,1000}]},{strength,1317,{hp_max_per,1470},{atk_per,900}}];
get_guard_ext({1322, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{950,1000}]},{strength,1317,{hp_max_per,1634},{atk_per,1000}}];
get_guard_ext({1322, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{950,1000}]},{strength,1317,{hp_max_per,1634},{atk_per,1000}}];
get_guard_ext({1322, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{950,1000}]},{strength,1317,{hp_max_per,1634},{atk_per,1000}}];
get_guard_ext({1322, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{950,1000}]},{strength,1317,{hp_max_per,1634},{atk_per,1000}}];
get_guard_ext({1323, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{970,1020}]},{strength,1360,{hp_max_per,1190},{atk_per,714}}];
get_guard_ext({1323, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{970,1020}]},{strength,1360,{hp_max_per,1275},{atk_per,765}}];
get_guard_ext({1323, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{970,1020}]},{strength,1360,{hp_max_per,1530},{atk_per,918}}];
get_guard_ext({1323, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{970,1020}]},{strength,1360,{hp_max_per,1700},{atk_per,1020}}];
get_guard_ext({1323, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{970,1020}]},{strength,1360,{hp_max_per,1700},{atk_per,1020}}];
get_guard_ext({1323, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{970,1020}]},{strength,1360,{hp_max_per,1700},{atk_per,1020}}];
get_guard_ext({1323, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{970,1020}]},{strength,1360,{hp_max_per,1700},{atk_per,1020}}];
get_guard_ext({1324, Power}) when Power >= 0 andalso Power =< 299999 -> [{power,[{990,1040}]},{strength,1402,{hp_max_per,1227},{atk_per,735}}];
get_guard_ext({1324, Power}) when Power >= 300001 andalso Power =< 499999 -> [{power,[{990,1040}]},{strength,1402,{hp_max_per,1314},{atk_per,788}}];
get_guard_ext({1324, Power}) when Power >= 500000 andalso Power =< 799999 -> [{power,[{990,1040}]},{strength,1402,{hp_max_per,1577},{atk_per,945}}];
get_guard_ext({1324, Power}) when Power >= 800000 andalso Power =< 1099999 -> [{power,[{990,1040}]},{strength,1402,{hp_max_per,1753},{atk_per,1051}}];
get_guard_ext({1324, Power}) when Power >= 1100000 andalso Power =< 1499999 -> [{power,[{990,1040}]},{strength,1402,{hp_max_per,1753},{atk_per,1051}}];
get_guard_ext({1324, Power}) when Power >= 1500000 andalso Power =< 1999999 -> [{power,[{990,1040}]},{strength,1402,{hp_max_per,1753},{atk_per,1051}}];
get_guard_ext({1324, Power}) when Power >= 2000000 andalso Power =< 99999999 -> [{power,[{990,1040}]},{strength,1402,{hp_max_per,1753},{atk_per,1051}}];
get_guard_ext({2101, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{400,450}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({2101, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{400,450}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({2101, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{400,450}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({2101, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{400,450}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2101, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{400,450}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2101, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{400,450}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2101, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{400,450}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2102, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{420,470}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({2102, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{420,470}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({2102, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{420,470}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({2102, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{420,470}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2102, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{420,470}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2102, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{420,470}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2102, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{420,470}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2103, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{440,490}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({2103, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{440,490}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({2103, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{440,490}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({2103, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{440,490}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2103, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{440,490}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2103, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{440,490}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2103, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{440,490}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2104, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{460,510}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({2104, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{460,510}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({2104, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{460,510}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({2104, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{460,510}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2104, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{460,510}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2104, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{460,510}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2104, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{460,510}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2105, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{480,530}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({2105, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{480,530}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({2105, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{480,530}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({2105, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{480,530}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2105, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{480,530}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2105, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{480,530}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2105, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{480,530}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2106, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{500,550}]},{strength,1000,{hp_max_per,700},{atk_per,700}}];
get_guard_ext({2106, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{500,550}]},{strength,1000,{hp_max_per,750},{atk_per,750}}];
get_guard_ext({2106, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{500,550}]},{strength,1000,{hp_max_per,900},{atk_per,900}}];
get_guard_ext({2106, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{500,550}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2106, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{500,550}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2106, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{500,550}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2106, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{500,550}]},{strength,1000,{hp_max_per,1000},{atk_per,1000}}];
get_guard_ext({2201, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{600,650}]},{strength,1030,{hp_max_per,742},{atk_per,700}}];
get_guard_ext({2201, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{600,650}]},{strength,1030,{hp_max_per,795},{atk_per,750}}];
get_guard_ext({2201, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{600,650}]},{strength,1030,{hp_max_per,954},{atk_per,900}}];
get_guard_ext({2201, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{600,650}]},{strength,1030,{hp_max_per,1060},{atk_per,1000}}];
get_guard_ext({2201, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{600,650}]},{strength,1030,{hp_max_per,1060},{atk_per,1000}}];
get_guard_ext({2201, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{600,650}]},{strength,1030,{hp_max_per,1060},{atk_per,1000}}];
get_guard_ext({2201, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{600,650}]},{strength,1030,{hp_max_per,1060},{atk_per,1000}}];
get_guard_ext({2202, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{650,700}]},{strength,1080,{hp_max_per,812},{atk_per,700}}];
get_guard_ext({2202, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{650,700}]},{strength,1080,{hp_max_per,870},{atk_per,750}}];
get_guard_ext({2202, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{650,700}]},{strength,1080,{hp_max_per,1044},{atk_per,900}}];
get_guard_ext({2202, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{650,700}]},{strength,1080,{hp_max_per,1160},{atk_per,1000}}];
get_guard_ext({2202, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{650,700}]},{strength,1080,{hp_max_per,1160},{atk_per,1000}}];
get_guard_ext({2202, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{650,700}]},{strength,1080,{hp_max_per,1160},{atk_per,1000}}];
get_guard_ext({2202, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{650,700}]},{strength,1080,{hp_max_per,1160},{atk_per,1000}}];
get_guard_ext({2203, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{700,750}]},{strength,1130,{hp_max_per,882},{atk_per,700}}];
get_guard_ext({2203, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{700,750}]},{strength,1130,{hp_max_per,945},{atk_per,750}}];
get_guard_ext({2203, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{700,750}]},{strength,1130,{hp_max_per,1134},{atk_per,900}}];
get_guard_ext({2203, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{700,750}]},{strength,1130,{hp_max_per,1260},{atk_per,1000}}];
get_guard_ext({2203, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{700,750}]},{strength,1130,{hp_max_per,1260},{atk_per,1000}}];
get_guard_ext({2203, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{700,750}]},{strength,1130,{hp_max_per,1260},{atk_per,1000}}];
get_guard_ext({2203, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{700,750}]},{strength,1130,{hp_max_per,1260},{atk_per,1000}}];
get_guard_ext({2204, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{750,800}]},{strength,1180,{hp_max_per,952},{atk_per,700}}];
get_guard_ext({2204, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{750,800}]},{strength,1180,{hp_max_per,1020},{atk_per,750}}];
get_guard_ext({2204, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{750,800}]},{strength,1180,{hp_max_per,1224},{atk_per,900}}];
get_guard_ext({2204, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{750,800}]},{strength,1180,{hp_max_per,1360},{atk_per,1000}}];
get_guard_ext({2204, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{750,800}]},{strength,1180,{hp_max_per,1360},{atk_per,1000}}];
get_guard_ext({2204, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{750,800}]},{strength,1180,{hp_max_per,1360},{atk_per,1000}}];
get_guard_ext({2204, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{750,800}]},{strength,1180,{hp_max_per,1360},{atk_per,1000}}];
get_guard_ext({2205, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{800,850}]},{strength,1230,{hp_max_per,1022},{atk_per,700}}];
get_guard_ext({2205, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{800,850}]},{strength,1230,{hp_max_per,1095},{atk_per,750}}];
get_guard_ext({2205, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{800,850}]},{strength,1230,{hp_max_per,1314},{atk_per,900}}];
get_guard_ext({2205, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{800,850}]},{strength,1230,{hp_max_per,1460},{atk_per,1000}}];
get_guard_ext({2205, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{800,850}]},{strength,1230,{hp_max_per,1460},{atk_per,1000}}];
get_guard_ext({2205, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{800,850}]},{strength,1230,{hp_max_per,1460},{atk_per,1000}}];
get_guard_ext({2205, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{800,850}]},{strength,1230,{hp_max_per,1460},{atk_per,1000}}];
get_guard_ext({2311, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{850,900}]},{strength,1350,{hp_max_per,1134},{atk_per,756}}];
get_guard_ext({2311, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{850,900}]},{strength,1350,{hp_max_per,1215},{atk_per,810}}];
get_guard_ext({2311, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{850,900}]},{strength,1350,{hp_max_per,1458},{atk_per,972}}];
get_guard_ext({2311, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{850,900}]},{strength,1350,{hp_max_per,1620},{atk_per,1080}}];
get_guard_ext({2311, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{850,900}]},{strength,1350,{hp_max_per,1620},{atk_per,1080}}];
get_guard_ext({2311, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{850,900}]},{strength,1350,{hp_max_per,1620},{atk_per,1080}}];
get_guard_ext({2311, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{850,900}]},{strength,1350,{hp_max_per,1620},{atk_per,1080}}];
get_guard_ext({2312, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{880,930}]},{strength,1380,{hp_max_per,1159},{atk_per,772}}];
get_guard_ext({2312, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{880,930}]},{strength,1380,{hp_max_per,1242},{atk_per,828}}];
get_guard_ext({2312, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{880,930}]},{strength,1380,{hp_max_per,1490},{atk_per,993}}];
get_guard_ext({2312, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{880,930}]},{strength,1380,{hp_max_per,1656},{atk_per,1104}}];
get_guard_ext({2312, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{880,930}]},{strength,1380,{hp_max_per,1656},{atk_per,1104}}];
get_guard_ext({2312, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{880,930}]},{strength,1380,{hp_max_per,1656},{atk_per,1104}}];
get_guard_ext({2312, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{880,930}]},{strength,1380,{hp_max_per,1656},{atk_per,1104}}];
get_guard_ext({2313, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{910,960}]},{strength,1410,{hp_max_per,1184},{atk_per,789}}];
get_guard_ext({2313, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{910,960}]},{strength,1410,{hp_max_per,1269},{atk_per,846}}];
get_guard_ext({2313, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{910,960}]},{strength,1410,{hp_max_per,1522},{atk_per,1015}}];
get_guard_ext({2313, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{910,960}]},{strength,1410,{hp_max_per,1692},{atk_per,1128}}];
get_guard_ext({2313, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{910,960}]},{strength,1410,{hp_max_per,1692},{atk_per,1128}}];
get_guard_ext({2313, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{910,960}]},{strength,1410,{hp_max_per,1692},{atk_per,1128}}];
get_guard_ext({2313, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{910,960}]},{strength,1410,{hp_max_per,1692},{atk_per,1128}}];
get_guard_ext({2314, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{940,990}]},{strength,1440,{hp_max_per,1209},{atk_per,806}}];
get_guard_ext({2314, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{940,990}]},{strength,1440,{hp_max_per,1296},{atk_per,864}}];
get_guard_ext({2314, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{940,990}]},{strength,1440,{hp_max_per,1555},{atk_per,1036}}];
get_guard_ext({2314, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{940,990}]},{strength,1440,{hp_max_per,1728},{atk_per,1152}}];
get_guard_ext({2314, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{940,990}]},{strength,1440,{hp_max_per,1728},{atk_per,1152}}];
get_guard_ext({2314, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{940,990}]},{strength,1440,{hp_max_per,1728},{atk_per,1152}}];
get_guard_ext({2314, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{940,990}]},{strength,1440,{hp_max_per,1728},{atk_per,1152}}];
get_guard_ext({2321, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{980,1030}]},{strength,1500,{hp_max_per,1260},{atk_per,840}}];
get_guard_ext({2321, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{980,1030}]},{strength,1500,{hp_max_per,1350},{atk_per,900}}];
get_guard_ext({2321, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{980,1030}]},{strength,1500,{hp_max_per,1620},{atk_per,1080}}];
get_guard_ext({2321, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{980,1030}]},{strength,1500,{hp_max_per,1800},{atk_per,1200}}];
get_guard_ext({2321, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{980,1030}]},{strength,1500,{hp_max_per,1800},{atk_per,1200}}];
get_guard_ext({2321, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{980,1030}]},{strength,1500,{hp_max_per,1800},{atk_per,1200}}];
get_guard_ext({2321, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{980,1030}]},{strength,1500,{hp_max_per,1800},{atk_per,1200}}];
get_guard_ext({2322, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{1000,1050}]},{strength,1550,{hp_max_per,1302},{atk_per,868}}];
get_guard_ext({2322, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{1000,1050}]},{strength,1550,{hp_max_per,1395},{atk_per,930}}];
get_guard_ext({2322, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{1000,1050}]},{strength,1550,{hp_max_per,1674},{atk_per,1116}}];
get_guard_ext({2322, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{1000,1050}]},{strength,1550,{hp_max_per,1860},{atk_per,1240}}];
get_guard_ext({2322, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{1000,1050}]},{strength,1550,{hp_max_per,1860},{atk_per,1240}}];
get_guard_ext({2322, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{1000,1050}]},{strength,1550,{hp_max_per,1860},{atk_per,1240}}];
get_guard_ext({2322, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{1000,1050}]},{strength,1550,{hp_max_per,1860},{atk_per,1240}}];
get_guard_ext({2323, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{1020,1070}]},{strength,1600,{hp_max_per,1344},{atk_per,896}}];
get_guard_ext({2323, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{1020,1070}]},{strength,1600,{hp_max_per,1440},{atk_per,960}}];
get_guard_ext({2323, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{1020,1070}]},{strength,1600,{hp_max_per,1728},{atk_per,1152}}];
get_guard_ext({2323, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{1020,1070}]},{strength,1600,{hp_max_per,1920},{atk_per,1280}}];
get_guard_ext({2323, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{1020,1070}]},{strength,1600,{hp_max_per,1920},{atk_per,1280}}];
get_guard_ext({2323, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{1020,1070}]},{strength,1600,{hp_max_per,1920},{atk_per,1280}}];
get_guard_ext({2323, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{1020,1070}]},{strength,1600,{hp_max_per,1920},{atk_per,1280}}];
get_guard_ext({2324, Power}) when Power >= 0 andalso Power =< 99999 -> [{power,[{1040,1090}]},{strength,1650,{hp_max_per,1386},{atk_per,924}}];
get_guard_ext({2324, Power}) when Power >= 100000 andalso Power =< 199999 -> [{power,[{1040,1090}]},{strength,1650,{hp_max_per,1485},{atk_per,990}}];
get_guard_ext({2324, Power}) when Power >= 200000 andalso Power =< 499999 -> [{power,[{1040,1090}]},{strength,1650,{hp_max_per,1782},{atk_per,1188}}];
get_guard_ext({2324, Power}) when Power >= 500000 andalso Power =< 999999 -> [{power,[{1040,1090}]},{strength,1650,{hp_max_per,1980},{atk_per,1320}}];
get_guard_ext({2324, Power}) when Power >= 1000000 andalso Power =< 1999999 -> [{power,[{1040,1090}]},{strength,1650,{hp_max_per,1980},{atk_per,1320}}];
get_guard_ext({2324, Power}) when Power >= 2000000 andalso Power =< 2999999 -> [{power,[{1040,1090}]},{strength,1650,{hp_max_per,1980},{atk_per,1320}}];
get_guard_ext({2324, Power}) when Power >= 3000000 andalso Power =< 99999999 -> [{power,[{1040,1090}]},{strength,1650,{hp_max_per,1980},{atk_per,1320}}];
get_guard_ext(_Info)-> ?ERR("get_guard_ext_data_not_exist===>~w", [_Info]), undefined.

get_monster_ids({1, 1, Power}) when Power >= 0 andalso Power =< 64220 -> [{20000,100},{20001,100},{20002,100},{20003,100},{20004,100},{20005,100}];
get_monster_ids({1, 1, Power}) when Power >= 64221 andalso Power =< 92925 -> [{20035,100},{20036,100},{20037,100},{20038,100},{20039,100},{20040,100},{20041,100}];
get_monster_ids({1, 1, Power}) when Power >= 92926 andalso Power =< 163295 -> [{20042,100},{20043,100},{20044,100},{20045,100},{20046,100},{20047,100},{20048,100},{20049,100},{20050,100},{20051,100},{20052,100},{20053,100}];
get_monster_ids({1, 1, Power}) when Power >= 163296 andalso Power =< 311675 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({1, 1, Power}) when Power >= 311676 andalso Power =< 1184460 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({1, 1, Power}) when Power >= 1184461 andalso Power =< 2500000 -> [{20123,100},{20124,100},{20125,100},{20126,100},{20127,100},{20128,100},{20129,100},{20130,100},{20131,100},{20132,100},{20150,100},{20151,100},{20152,100},{20153,100},{20154,100},{20155,100},{20156,100},{20157,100},{20158,100},{20159,100},{20160,100},{20161,100},{20162,100},{20163,100},{20164,100},{20165,100},{20166,100},{20167,100},{20168,100},{20169,100},{20170,100},{20171,100}];
get_monster_ids({1, 1, Power}) when Power >= 2500000 andalso Power =< 3700000 -> [{50001,100},{50002,100},{50003,100},{50004,100},{50005,100},{50006,100},{50007,100},{50008,100},{50009,100},{50010,100},{50011,100},{50012,100},{50013,100},{50014,100},{50015,100},{50016,100},{50017,100},{50018,100},{50019,100},{50020,100},{50021,100},{50022,100},{50023,100},{50024,100},{50025,100},{50026,100},{50027,100},{50028,100},{50029,100},{50030,100},{50031,100},{50032,100}];
get_monster_ids({1, 1, Power}) when Power >= 3700000 andalso Power =< 99999999 -> [{50033,100},{50034,100},{50035,100},{50036,100},{50037,100},{50038,100},{50039,100},{50040,100},{50041,100},{50042,100},{50043,100},{50044,100},{50045,100},{50046,100},{50047,100},{50048,100},{50049,100},{50050,100},{50051,100},{50052,100},{50053,100},{50054,100},{50055,100},{50056,100},{50057,100},{50058,100},{50059,100},{50060,100},{50061,100},{50062,100},{50063,100},{50064,100}];
get_monster_ids({2, 1, Power}) when Power >= 0 andalso Power =< 64220 -> [{20000,100},{20001,100},{20002,100},{20003,100},{20004,100},{20005,100}];
get_monster_ids({2, 1, Power}) when Power >= 64221 andalso Power =< 92925 -> [{20035,100},{20036,100},{20037,100},{20038,100},{20039,100},{20040,100},{20041,100}];
get_monster_ids({2, 1, Power}) when Power >= 92926 andalso Power =< 163295 -> [{20042,100},{20043,100},{20044,100},{20045,100},{20046,100},{20047,100},{20048,100},{20049,100},{20050,100},{20051,100},{20052,100},{20053,100}];
get_monster_ids({2, 1, Power}) when Power >= 163296 andalso Power =< 311675 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({2, 1, Power}) when Power >= 311676 andalso Power =< 1184460 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({2, 1, Power}) when Power >= 1184461 andalso Power =< 2500000 -> [{20123,100},{20124,100},{20125,100},{20126,100},{20127,100},{20128,100},{20129,100},{20130,100},{20131,100},{20132,100},{20150,100},{20151,100},{20152,100},{20153,100},{20154,100},{20155,100},{20156,100},{20157,100},{20158,100},{20159,100},{20160,100},{20161,100},{20162,100},{20163,100},{20164,100},{20165,100},{20166,100},{20167,100},{20168,100},{20169,100},{20170,100},{20171,100}];
get_monster_ids({2, 1, Power}) when Power >= 2500000 andalso Power =< 3700000 -> [{50001,100},{50002,100},{50003,100},{50004,100},{50005,100},{50006,100},{50007,100},{50008,100},{50009,100},{50010,100},{50011,100},{50012,100},{50013,100},{50014,100},{50015,100},{50016,100},{50017,100},{50018,100},{50019,100},{50020,100},{50021,100},{50022,100},{50023,100},{50024,100},{50025,100},{50026,100},{50027,100},{50028,100},{50029,100},{50030,100},{50031,100},{50032,100}];
get_monster_ids({2, 1, Power}) when Power >= 3700000 andalso Power =< 99999999 -> [{50033,100},{50034,100},{50035,100},{50036,100},{50037,100},{50038,100},{50039,100},{50040,100},{50041,100},{50042,100},{50043,100},{50044,100},{50045,100},{50046,100},{50047,100},{50048,100},{50049,100},{50050,100},{50051,100},{50052,100},{50053,100},{50054,100},{50055,100},{50056,100},{50057,100},{50058,100},{50059,100},{50060,100},{50061,100},{50062,100},{50063,100},{50064,100}];
get_monster_ids({3, 1, Power}) when Power >= 0 andalso Power =< 64220 -> [{20000,100},{20001,100},{20002,100},{20003,100},{20004,100},{20005,100}];
get_monster_ids({3, 1, Power}) when Power >= 64221 andalso Power =< 92925 -> [{20035,100},{20036,100},{20037,100},{20038,100},{20039,100},{20040,100},{20041,100}];
get_monster_ids({3, 1, Power}) when Power >= 92926 andalso Power =< 163295 -> [{20042,100},{20043,100},{20044,100},{20045,100},{20046,100},{20047,100},{20048,100},{20049,100},{20050,100},{20051,100},{20052,100},{20053,100}];
get_monster_ids({3, 1, Power}) when Power >= 163296 andalso Power =< 311675 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({3, 1, Power}) when Power >= 311676 andalso Power =< 1184460 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({3, 1, Power}) when Power >= 1184461 andalso Power =< 2500000 -> [{20123,100},{20124,100},{20125,100},{20126,100},{20127,100},{20128,100},{20129,100},{20130,100},{20131,100},{20132,100},{20150,100},{20151,100},{20152,100},{20153,100},{20154,100},{20155,100},{20156,100},{20157,100},{20158,100},{20159,100},{20160,100},{20161,100},{20162,100},{20163,100},{20164,100},{20165,100},{20166,100},{20167,100},{20168,100},{20169,100},{20170,100},{20171,100}];
get_monster_ids({3, 1, Power}) when Power >= 2500000 andalso Power =< 3700000 -> [{50001,100},{50002,100},{50003,100},{50004,100},{50005,100},{50006,100},{50007,100},{50008,100},{50009,100},{50010,100},{50011,100},{50012,100},{50013,100},{50014,100},{50015,100},{50016,100},{50017,100},{50018,100},{50019,100},{50020,100},{50021,100},{50022,100},{50023,100},{50024,100},{50025,100},{50026,100},{50027,100},{50028,100},{50029,100},{50030,100},{50031,100},{50032,100}];
get_monster_ids({3, 1, Power}) when Power >= 3700000 andalso Power =< 99999999 -> [{50033,100},{50034,100},{50035,100},{50036,100},{50037,100},{50038,100},{50039,100},{50040,100},{50041,100},{50042,100},{50043,100},{50044,100},{50045,100},{50046,100},{50047,100},{50048,100},{50049,100},{50050,100},{50051,100},{50052,100},{50053,100},{50054,100},{50055,100},{50056,100},{50057,100},{50058,100},{50059,100},{50060,100},{50061,100},{50062,100},{50063,100},{50064,100}];
get_monster_ids({3, 2, Power}) when Power >= 0 andalso Power =< 64220 -> [{20000,100},{20001,100},{20002,100},{20003,100},{20004,100},{20005,100}];
get_monster_ids({3, 2, Power}) when Power >= 64221 andalso Power =< 92925 -> [{20035,100},{20036,100},{20037,100},{20038,100},{20039,100},{20040,100},{20041,100}];
get_monster_ids({3, 2, Power}) when Power >= 92926 andalso Power =< 163295 -> [{20042,100},{20043,100},{20044,100},{20045,100},{20046,100},{20047,100},{20048,100},{20049,100},{20050,100},{20051,100},{20052,100},{20053,100}];
get_monster_ids({3, 2, Power}) when Power >= 163296 andalso Power =< 311675 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({3, 2, Power}) when Power >= 311676 andalso Power =< 1184460 -> [{20110,100},{20111,100},{20112,100},{20113,100},{20114,100},{20115,100},{20116,100},{20117,100},{20118,100},{20119,100},{20120,100},{20121,100},{20122,100}];
get_monster_ids({3, 2, Power}) when Power >= 1184461 andalso Power =< 2500000 -> [{20123,100},{20124,100},{20125,100},{20126,100},{20127,100},{20128,100},{20129,100},{20130,100},{20131,100},{20132,100},{20150,100},{20151,100},{20152,100},{20153,100},{20154,100},{20155,100},{20156,100},{20157,100},{20158,100},{20159,100},{20160,100},{20161,100},{20162,100},{20163,100},{20164,100},{20165,100},{20166,100},{20167,100},{20168,100},{20169,100},{20170,100},{20171,100}];
get_monster_ids({3, 2, Power}) when Power >= 2500000 andalso Power =< 3700000 -> [{50001,100},{50002,100},{50003,100},{50004,100},{50005,100},{50006,100},{50007,100},{50008,100},{50009,100},{50010,100},{50011,100},{50012,100},{50013,100},{50014,100},{50015,100},{50016,100},{50017,100},{50018,100},{50019,100},{50020,100},{50021,100},{50022,100},{50023,100},{50024,100},{50025,100},{50026,100},{50027,100},{50028,100},{50029,100},{50030,100},{50031,100},{50032,100}];
get_monster_ids({3, 2, Power}) when Power >= 3700000 andalso Power =< 99999999 -> [{50033,100},{50034,100},{50035,100},{50036,100},{50037,100},{50038,100},{50039,100},{50040,100},{50041,100},{50042,100},{50043,100},{50044,100},{50045,100},{50046,100},{50047,100},{50048,100},{50049,100},{50050,100},{50051,100},{50052,100},{50053,100},{50054,100},{50055,100},{50056,100},{50057,100},{50058,100},{50059,100},{50060,100},{50061,100},{50062,100},{50063,100},{50064,100}];
get_monster_ids(_Info)-> ?ERR("get_monster_ids_data_not_exist===>~w", [_Info]), undefined.

get_buffs()->[{904, 99995, 100, 0, []}, {904, 99994, 100, 0, []}, {904, 99993, 100, 0, []}, {904, 99992, 100, 0, []}, {904, 99991, 100, 0, []}, {903, 10009, 100, 0, []}, {903, 10008, 100, 0, []}, {903, 10002, 100, 0, []}, {903, 10001, 100, 0, []}, {902, 21521, 100, 0, []}, {902, 21423, 100, 0, []}, {902, 21422, 100, 0, []}, {902, 21421, 100, 0, []}, {901, 32002, 1, 0, []}, {901, 32001, 10000, 0, []}, {303, 1015, 1, 0, [{partner,10501,45,1}]}, {303, 1014, 1, 0, [{partner,30510,45,1}]}, {303, 1013, 1, 0, [{partner,45504,45,1}]}, {303, 1012, 1, 0, [{partner,10510,45,1}]}, {303, 1011, 1, 0, [{partner,50502,45,1}]}, {303, 1010, 1, 0, [{partner,50508,45,1}]}, {303, 1009, 1, 0, [{partner,50504,45,1}]}, {303, 1008, 1, 0, [{partner,40507,45,1}]}, {303, 1007, 1, 0, [{partner,40509,45,1}]}, {303, 1006, 1, 0, [{partner,30509,45,1}]}, {303, 1005, 1, 0, [{partner,30508,45,1}]}, {303, 1004, 1, 0, [{partner,45507,45,1}]}, {303, 1003, 1, 0, [{partner,45508,45,1}]}, {303, 1002, 1, 0, [{partner,10502,45,1}]}, {303, 1001, 1, 0, [{partner,10505,45,1}]}, {302, 49303, 1, 0, [{career_type,4,33,2}]}, {302, 49203, 1, 0, [{career_type,4,33,2}]}, {302, 49103, 1, 0, [{career_type,4,33,2}]}, {302, 48303, 1, 0, [{career_type,5,33,2}]}, {302, 48203, 1, 0, [{career_type,5,33,2}]}, {302, 48103, 1, 0, [{career_type,5,33,2}]}, {303, 47303, 1, 0, [{career_type,2,23,2}]}, {303, 47203, 1, 0, [{career_type,2,23,2}]}, {303, 47103, 1, 0, [{career_type,2,23,2}]}, {301, 46303, 1, 0, [{career_type,3,38,2}]}, {301, 46203, 1, 0, [{career_type,3,38,2}]}, {301, 46103, 1, 0, [{career_type,3,38,2}]}, {301, 45203, 1, 0, [{camp_type,5,38,2}]}, {301, 45103, 1, 0, [{camp_type,5,38,2}]}, {302, 44103, 1, 0, [{camp_type,4,33,2}]}, {301, 43103, 1, 0, [{camp_type,3,38,2}]}, {301, 42203, 1, 0, [{camp_type,2,38,2}]}, {301, 42103, 1, 0, [{camp_type,2,38,2}]}, {301, 41203, 1, 0, [{camp_type,1,38,2}]}, {303, 41103, 1, 0, [{camp_type,1,23,2}]}, {303, 35103, 90, 0, []}, {301, 30803, 76, 0, []}, {303, 30703, 45, 0, []}, {302, 30603, 66, 0, []}, {302, 30503, 66, 0, []}, {302, 30403, 66, 0, []}, {302, 30303, 66, 0, []}, {302, 30203, 66, 0, []}, {301, 30103, 76, 0, []}, {301, 30003, 76, 0, []}, {302, 28102, 1, 0, [{camp_type,4,33,2}]}, {303, 27102, 1, 0, [{camp_type,3,23,2}]}, {303, 10603, 45, 0, []}, {302, 10503, 66, 0, []}, {303, 10303, 45, 0, []}, {302, 10203, 132, 0, []}, {301, 10103, 76, 0, []}, {203, 1015, 1, 0, [{partner,10501,45,1}]}, {203, 1014, 1, 0, [{partner,30510,45,1}]}, {203, 1013, 1, 0, [{partner,45504,45,1}]}, {203, 1012, 1, 0, [{partner,10510,45,1}]}, {203, 1011, 1, 0, [{partner,50502,45,1}]}, {203, 1010, 1, 0, [{partner,50508,45,1}]}, {203, 1009, 1, 0, [{partner,50504,45,1}]}, {203, 1008, 1, 0, [{partner,40507,45,1}]}, {203, 1007, 1, 0, [{partner,40509,45,1}]}, {203, 1006, 1, 0, [{partner,30509,45,1}]}, {203, 1005, 1, 0, [{partner,30508,45,1}]}, {203, 1004, 1, 0, [{partner,45507,45,1}]}, {203, 1003, 1, 0, [{partner,45508,45,1}]}, {203, 1002, 1, 0, [{partner,10502,45,1}]}, {203, 1001, 1, 0, [{partner,10505,45,1}]}, {203, 60202, 900, 0, []}, {203, 60102, 900, 0, []}, {202, 49303, 1, 0, [{career_type,4,33,2}]}, {202, 49203, 1, 0, [{career_type,4,33,2}]}, {202, 49103, 1, 0, [{career_type,4,33,2}]}, {202, 48303, 1, 0, [{career_type,5,33,2}]}, {202, 48203, 1, 0, [{career_type,5,33,2}]}, {202, 48103, 1, 0, [{career_type,5,33,2}]}, {203, 47303, 1, 0, [{career_type,2,23,2}]}, {203, 47203, 1, 0, [{career_type,2,23,2}]}, {203, 47103, 1, 0, [{career_type,2,23,2}]}, {201, 46303, 1, 0, [{career_type,3,38,2}]}, {201, 46203, 1, 0, [{career_type,3,38,2}]}, {201, 46103, 1, 0, [{career_type,3,38,2}]}, {201, 45203, 1, 0, [{camp_type,5,38,2}]}, {201, 45202, 1, 0, [{camp_type,5,250,2}]}, {201, 45103, 1, 0, [{camp_type,5,38,2}]}, {201, 45102, 1, 0, [{camp_type,5,250,2}]}, {202, 44103, 1, 0, [{camp_type,4,33,2}]}, {202, 44102, 1, 0, [{camp_type,4,300,2}]}, {201, 43103, 1, 0, [{camp_type,3,38,2}]}, {201, 43102, 1, 0, [{camp_type,3,250,2}]}, {201, 42203, 1, 0, [{camp_type,2,38,2}]}, {201, 42202, 1, 0, [{camp_type,2,250,2}]}, {201, 42103, 1, 0, [{camp_type,2,38,2}]}, {201, 42102, 1, 0, [{camp_type,2,250,2}]}, {201, 41203, 1, 0, [{camp_type,1,38,2}]}, {201, 41202, 1, 0, [{camp_type,1,250,2}]}, {203, 41103, 1, 0, [{camp_type,1,23,2}]}, {203, 41102, 1, 0, [{camp_type,1,450,2}]}, {203, 35103, 90, 0, []}, {203, 35102, 1800, 0, []}, {201, 30803, 76, 0, []}, {201, 30802, 500, 0, []}, {203, 30703, 45, 0, []}, {203, 30702, 900, 0, []}, {202, 30603, 66, 0, []}, {202, 30602, 600, 0, []}, {202, 30503, 66, 0, []}, {202, 30502, 600, 0, []}, {202, 30403, 66, 0, []}, {202, 30402, 600, 0, []}, {202, 30303, 66, 0, []}, {202, 30302, 600, 0, []}, {202, 30203, 66, 0, []}, {202, 30202, 600, 0, []}, {201, 30103, 76, 0, []}, {201, 30102, 500, 0, []}, {201, 30003, 76, 0, []}, {201, 30002, 500, 0, []}, {202, 28102, 1, 0, [{camp_type,4,33,2}]}, {202, 28101, 1, 0, [{camp_type,4,300,2}]}, {203, 27102, 1, 0, [{camp_type,3,23,2}]}, {203, 27101, 1, 0, [{camp_type,3,450,2}]}, {202, 23402, 1, 0, [{career_type,4,300,2}]}, {203, 23302, 1, 0, [{career_type,4,450,2}]}, {202, 23202, 1, 0, [{career_type,4,300,2}]}, {202, 23102, 1, 0, [{career_type,4,300,2}]}, {202, 22402, 1, 0, [{career_type,5,300,2}]}, {203, 22302, 1, 0, [{career_type,5,450,2}]}, {202, 22202, 1, 0, [{career_type,5,300,2}]}, {202, 22102, 1, 0, [{career_type,5,300,2}]}, {201, 21402, 1, 0, [{career_type,2,250,2}]}, {201, 21302, 1, 0, [{career_type,2,250,2}]}, {201, 21202, 1, 0, [{career_type,2,250,2}]}, {201, 21102, 1, 0, [{career_type,2,250,2}]}, {201, 20402, 1, 0, [{career_type,3,250,2}]}, {201, 20302, 1, 0, [{career_type,3,250,2}]}, {201, 20202, 1, 0, [{career_type,3,250,2}]}, {201, 20102, 1, 0, [{career_type,3,250,2}]}, {201, 21602, 1, 0, [{career_type,2,250,2}]}, {201, 21502, 1, 0, [{career_type,2,250,2}]}, {201, 20502, 1, 0, [{career_type,3,250,2}]}, {203, 10603, 45, 0, []}, {203, 10602, 900, 0, []}, {202, 10503, 66, 0, []}, {202, 10502, 600, 0, []}, {203, 10303, 45, 0, []}, {203, 10302, 900, 0, []}, {202, 10803, 132, 0, []}, {202, 10802, 1200, 0, []}, {202, 10703, 132, 0, []}, {202, 10702, 1200, 0, []}, {202, 10203, 132, 0, []}, {202, 10202, 1200, 0, []}, {201, 10103, 76, 0, []}, {201, 10102, 500, 0, []}, {103, 60202, 66, 0, []}, {103, 60102, 66, 0, []}, {101, 45202, 1, 0, [{camp_type,5,28,2}]}, {101, 45102, 1, 0, [{camp_type,5,28,2}]}, {102, 44102, 1, 0, [{camp_type,4,31,2}]}, {101, 43102, 1, 0, [{camp_type,3,28,2}]}, {101, 42202, 1, 0, [{camp_type,2,28,2}]}, {101, 42102, 1, 0, [{camp_type,2,28,2}]}, {101, 41202, 1, 0, [{camp_type,1,28,2}]}, {103, 41102, 1, 0, [{camp_type,1,33,2}]}, {103, 35102, 132, 0, []}, {103, 35101, 1800, 0, []}, {101, 30802, 55, 0, []}, {103, 30702, 66, 0, []}, {103, 30701, 900, 0, []}, {102, 30602, 62, 0, []}, {102, 30502, 62, 0, []}, {102, 30501, 375, 0, []}, {102, 30402, 62, 0, []}, {102, 30401, 375, 0, []}, {102, 30302, 62, 0, []}, {102, 30301, 375, 0, []}, {102, 30202, 62, 0, []}, {102, 30201, 375, 0, []}, {101, 30102, 55, 0, []}, {101, 30101, 409, 0, []}, {101, 30002, 55, 0, []}, {101, 30001, 409, 0, []}, {102, 28101, 1, 0, [{camp_type,4,31,2}]}, {103, 27101, 1, 0, [{camp_type,3,33,2}]}, {102, 23402, 1, 0, [{career_type,4,31,2}]}, {102, 23401, 1, 0, [{career_type,4,375,2}]}, {103, 23302, 1, 0, [{career_type,4,33,2}]}, {103, 23301, 1, 0, [{career_type,4,900,2}]}, {102, 23202, 1, 0, [{career_type,4,31,2}]}, {102, 23201, 1, 0, [{career_type,4,375,2}]}, {102, 23102, 1, 0, [{career_type,4,31,2}]}, {102, 23101, 1, 0, [{career_type,4,375,2}]}, {102, 22402, 1, 0, [{career_type,5,31,2}]}, {102, 22401, 1, 0, [{career_type,5,375,2}]}, {103, 22302, 1, 0, [{career_type,5,33,2}]}, {103, 22301, 1, 0, [{career_type,5,900,2}]}, {102, 22202, 1, 0, [{career_type,5,31,2}]}, {102, 22201, 1, 0, [{career_type,5,375,2}]}, {102, 22102, 1, 0, [{career_type,5,31,2}]}, {102, 22101, 1, 0, [{career_type,5,375,2}]}, {101, 21602, 1, 0, [{career_type,2,28,2}]}, {101, 21601, 1, 0, [{career_type,2,409,2}]}, {101, 21502, 1, 0, [{career_type,2,28,2}]}, {101, 21501, 1, 0, [{career_type,2,409,2}]}, {101, 21402, 1, 0, [{career_type,2,28,2}]}, {101, 21401, 1, 0, [{career_type,2,409,2}]}, {101, 21302, 1, 0, [{career_type,2,28,2}]}, {101, 21301, 1, 0, [{career_type,2,409,2}]}, {101, 21202, 1, 0, [{career_type,2,28,2}]}, {101, 21201, 1, 0, [{career_type,2,409,2}]}, {101, 21102, 1, 0, [{career_type,2,28,2}]}, {101, 21101, 1, 0, [{career_type,2,409,2}]}, {101, 20502, 1, 0, [{career_type,3,28,2}]}, {101, 20501, 1, 0, [{career_type,3,409,2}]}, {101, 20402, 1, 0, [{career_type,3,28,2}]}, {101, 20401, 1, 0, [{career_type,3,409,2}]}, {101, 20302, 1, 0, [{career_type,3,28,2}]}, {101, 20301, 1, 0, [{career_type,3,409,2}]}, {101, 20202, 1, 0, [{career_type,3,28,2}]}, {101, 20201, 1, 0, [{career_type,3,409,2}]}, {101, 20102, 1, 0, [{career_type,3,28,2}]}, {101, 20101, 1, 0, [{career_type,3,409,2}]}, {103, 10602, 33, 0, []}, {102, 10802, 62, 0, []}, {102, 10801, 750, 0, []}, {102, 10702, 62, 0, []}, {102, 10701, 750, 0, []}, {102, 10502, 31, 0, []}, {102, 10501, 375, 0, []}, {103, 10302, 33, 0, []}, {103, 10301, 900, 0, []}, {102, 10202, 62, 0, []}, {102, 10201, 714, 0, []}, {101, 10102, 26, 0, []}, {101, 10101, 409, 0, []}].

get_buff(10101) -> {[], [{attr, 10101}], [1,2,3]};
get_buff(10102) -> {[], [{attr, 10102}], [1,2,3]};
get_buff(10103) -> {[], [{attr, 10103}], [1,2,3]};
get_buff(10201) -> {[], [{attr, 10201}], [1,2,3]};
get_buff(10202) -> {[], [{attr, 10202}], [1,2,3]};
get_buff(10203) -> {[], [{attr, 10203}], [1,2,3]};
get_buff(10301) -> {[], [{attr, 11701}], [1,2,3]};
get_buff(10302) -> {[], [{attr, 11702}], [1,2,3]};
get_buff(10303) -> {[], [{attr, 11703}], [1,2,3]};
get_buff(10501) -> {[], [{attr, 10301}], [1,2,3]};
get_buff(10502) -> {[], [{attr, 10302}], [1,2,3]};
get_buff(10503) -> {[], [{attr, 10303}], [1,2,3]};
get_buff(10602) -> {[], [{attr, 10402}], [3]};
get_buff(10603) -> {[], [{attr, 10403}], [3]};
get_buff(10701) -> {[], [{attr, 12001}], [1,2,3]};
get_buff(10702) -> {[], [{attr, 12002}], [1,2,3]};
get_buff(10703) -> {[], [{attr, 12003}], [1,2,3]};
get_buff(10801) -> {[], [{attr, 13001}], [1,2,3]};
get_buff(10802) -> {[], [{attr, 13002}], [1,2,3]};
get_buff(10803) -> {[], [{attr, 13003}], [1,2,3]};
get_buff(20101) -> {[{career_type,3}], [{attr, 10501}], [1,2,3]};
get_buff(20102) -> {[{career_type,3}], [{attr, 10502}], [1,2,3]};
get_buff(20201) -> {[{career_type,3}], [{attr, 10601}], [1,2,3]};
get_buff(20202) -> {[{career_type,3}], [{attr, 10602}], [1,2,3]};
get_buff(20301) -> {[{career_type,3}], [{attr, 10701}], [1,2,3]};
get_buff(20302) -> {[{career_type,3}], [{attr, 10702}], [1,2,3]};
get_buff(20401) -> {[{career_type,3}], [{attr, 10801}], [1,2,3]};
get_buff(20402) -> {[{career_type,3}], [{attr, 10802}], [1,2,3]};
get_buff(20501) -> {[{career_type,3}], [{attr, 11801}], [1,2,3]};
get_buff(20502) -> {[{career_type,3}], [{attr, 11802}], [1,2,3]};
get_buff(21101) -> {[{career_type,2}], [{attr, 10501}], [1,2,3]};
get_buff(21102) -> {[{career_type,2}], [{attr, 10502}], [1,2,3]};
get_buff(21201) -> {[{career_type,2}], [{attr, 10601}], [1,2,3]};
get_buff(21202) -> {[{career_type,2}], [{attr, 10602}], [1,2,3]};
get_buff(21301) -> {[{career_type,2}], [{attr, 10701}], [1,2,3]};
get_buff(21302) -> {[{career_type,2}], [{attr, 10702}], [1,2,3]};
get_buff(21401) -> {[{career_type,2}], [{attr, 10901}], [1,2,3]};
get_buff(21402) -> {[{career_type,2}], [{attr, 10902}], [1,2,3]};
get_buff(21501) -> {[{career_type,2}], [{attr, 11801}], [1,2,3]};
get_buff(21502) -> {[{career_type,2}], [{attr, 11802}], [1,2,3]};
get_buff(21601) -> {[{career_type,2}], [{attr, 11901}], [1,2,3]};
get_buff(21602) -> {[{career_type,2}], [{attr, 11902}], [1,2,3]};
get_buff(22101) -> {[{career_type,5}], [{attr, 11001}], [1,2,3]};
get_buff(22102) -> {[{career_type,5}], [{attr, 11002}], [1,2,3]};
get_buff(22201) -> {[{career_type,5}], [{attr, 11101}], [1,2,3]};
get_buff(22202) -> {[{career_type,5}], [{attr, 11102}], [1,2,3]};
get_buff(22301) -> {[{career_type,5}], [{attr, 11201}], [1,2,3]};
get_buff(22302) -> {[{career_type,5}], [{attr, 11202}], [1,2,3]};
get_buff(22401) -> {[{career_type,5}], [{attr, 11301}], [1,2,3]};
get_buff(22402) -> {[{career_type,5}], [{attr, 11302}], [1,2,3]};
get_buff(23101) -> {[{career_type,4}], [{attr, 11001}], [1,2,3]};
get_buff(23102) -> {[{career_type,4}], [{attr, 11002}], [1,2,3]};
get_buff(23201) -> {[{career_type,4}], [{attr, 11101}], [1,2,3]};
get_buff(23202) -> {[{career_type,4}], [{attr, 11102}], [1,2,3]};
get_buff(23301) -> {[{career_type,4}], [{attr, 11201}], [1,2,3]};
get_buff(23302) -> {[{career_type,4}], [{attr, 11202}], [1,2,3]};
get_buff(23401) -> {[{career_type,4}], [{attr, 11401}], [1,2,3]};
get_buff(23402) -> {[{career_type,4}], [{attr, 11402}], [1,2,3]};
get_buff(27101) -> {[{camp_type,3}], [{attr, 11502}], [1,2,3]};
get_buff(27102) -> {[{camp_type,3}], [{attr, 11503}], [1,2,3]};
get_buff(28101) -> {[{camp_type,4}], [{attr, 11602}], [1,2,3]};
get_buff(28102) -> {[{camp_type,4}], [{attr, 11603}], [1,2,3]};
get_buff(30001) -> {[], [{skill, 50001}], [1,2,3]};
get_buff(30002) -> {[], [{skill, 50002}], [1,2,3]};
get_buff(30003) -> {[], [{skill, 50003}], [1,2,3]};
get_buff(30101) -> {[], [{skill, 50101}], [1,2,3]};
get_buff(30102) -> {[], [{skill, 50102}], [1,2,3]};
get_buff(30103) -> {[], [{skill, 50103}], [1,2,3]};
get_buff(30201) -> {[], [{skill, 50201}], [1,2,3]};
get_buff(30202) -> {[], [{skill, 50202}], [1,2,3]};
get_buff(30203) -> {[], [{skill, 50203}], [1,2,3]};
get_buff(30301) -> {[], [{skill, 50301}], [1,2,3]};
get_buff(30302) -> {[], [{skill, 50302}], [1,2,3]};
get_buff(30303) -> {[], [{skill, 50303}], [1,2,3]};
get_buff(30401) -> {[], [{skill, 50401}], [1,2,3]};
get_buff(30402) -> {[], [{skill, 50402}], [1,2,3]};
get_buff(30403) -> {[], [{skill, 50403}], [1,2,3]};
get_buff(30501) -> {[], [{skill, 50501}], [1,2,3]};
get_buff(30502) -> {[], [{skill, 50502}], [1,2,3]};
get_buff(30503) -> {[], [{skill, 50503}], [1,2,3]};
get_buff(30602) -> {[], [{skill, 50602}], [1,2,3]};
get_buff(30603) -> {[], [{skill, 50603}], [1,2,3]};
get_buff(30701) -> {[], [{skill, 50701}], [1,2,3]};
get_buff(30702) -> {[], [{skill, 50702}], [1,2,3]};
get_buff(30703) -> {[], [{skill, 50703}], [1,2,3]};
get_buff(30802) -> {[], [{skill, 50802}], [1,2,3]};
get_buff(30803) -> {[], [{skill, 50803}], [1,2,3]};
get_buff(30902) -> {[], [{skill, 51702}], [1,2,3]};
get_buff(30903) -> {[], [{skill, 51703}], [1,2,3]};
get_buff(35101) -> {[], [{skill, 63201}], [1,2,3]};
get_buff(35102) -> {[], [{skill, 63202}], [1,2,3]};
get_buff(35103) -> {[], [{skill, 63203}], [1,2,3]};
get_buff(41102) -> {[{camp_type,1}], [{skill, 50902}], [1,2,3]};
get_buff(41103) -> {[{camp_type,1}], [{skill, 50903}], [1,2,3]};
get_buff(41202) -> {[{camp_type,1}], [{skill, 51002}], [1,2,3]};
get_buff(41203) -> {[{camp_type,1}], [{skill, 51003}], [1,2,3]};
get_buff(42102) -> {[{camp_type,2}], [{skill, 51102}], [1,2,3]};
get_buff(42103) -> {[{camp_type,2}], [{skill, 51103}], [1,2,3]};
get_buff(42202) -> {[{camp_type,2}], [{skill, 51202}], [1,2,3]};
get_buff(42203) -> {[{camp_type,2}], [{skill, 51203}], [1,2,3]};
get_buff(43102) -> {[{camp_type,3}], [{skill, 51302}], [1,2,3]};
get_buff(43103) -> {[{camp_type,3}], [{skill, 51303}], [1,2,3]};
get_buff(44102) -> {[{camp_type,4}], [{skill, 51402}], [1,2,3]};
get_buff(44103) -> {[{camp_type,4}], [{skill, 51403}], [1,2,3]};
get_buff(45102) -> {[{camp_type,5}], [{skill, 51502}], [1,2,3]};
get_buff(45103) -> {[{camp_type,5}], [{skill, 51503}], [1,2,3]};
get_buff(45202) -> {[{camp_type,5}], [{skill, 51602}], [1,2,3]};
get_buff(45203) -> {[{camp_type,5}], [{skill, 51603}], [1,2,3]};
get_buff(46103) -> {[], [{skill, 60103}], [1,2,3]};
get_buff(46203) -> {[], [{skill, 60203}], [1,2,3]};
get_buff(46303) -> {[], [{skill, 60303}], [1,2,3]};
get_buff(47103) -> {[], [{skill, 61103}], [1,2,3]};
get_buff(47203) -> {[], [{skill, 61203}], [1,2,3]};
get_buff(47303) -> {[], [{skill, 61303}], [1,2,3]};
get_buff(48103) -> {[], [{skill, 62301}], [1,2,3]};
get_buff(48203) -> {[], [{skill, 62302}], [1,2,3]};
get_buff(48303) -> {[], [{skill, 62303}], [1,2,3]};
get_buff(49103) -> {[], [{skill, 62301}], [1,2,3]};
get_buff(49203) -> {[], [{skill, 62302}], [1,2,3]};
get_buff(49303) -> {[], [{skill, 62303}], [1,2,3]};
get_buff(60102) -> {[], [{revive_item, 60102, 3}], [1,2,3]};
get_buff(60202) -> {[], [{battle_win, 60202, 3}], [1,2,3]};
get_buff(1001) -> {[{partner,10505}], [{skill,70103}], [1,2,3]};
get_buff(1002) -> {[{partner,10502}], [{attr, 70301}], [1,2,3]};
get_buff(1003) -> {[{partner,20508}], [{skill,70303}], [1,2,3]};
get_buff(1004) -> {[{partner,20507}], [{skill,70403}], [1,2,3]};
get_buff(1005) -> {[{partner,30508}], [{skill,70503}], [1,2,3]};
get_buff(1006) -> {[{partner,30509}], [{skill,70603}], [1,2,3]};
get_buff(1007) -> {[{partner,40509}], [{skill,70703}], [1,2,3]};
get_buff(1008) -> {[{partner,40507}], [{attr, 70302}], [1,2,3]};
get_buff(1009) -> {[{partner,50504}], [{skill,70903}], [1,2,3]};
get_buff(1010) -> {[{partner,50508}], [{attr, 70303}], [1,2,3]};
get_buff(1011) -> {[{partner,50502}], [{skill, 71003}], [1,2,3]};
get_buff(1012) -> {[{partner,10510}], [{skill, 71103}], [1,2,3]};
get_buff(1013) -> {[{partner,20504}], [{skill, 71203}], [1,2,3]};
get_buff(1014) -> {[{partner,30510}], [{skill, 71303}], [1,2,3]};
get_buff(1015) -> {[{partner,10501}], [{skill, 71403}], [1,2,3]};
get_buff(99991) -> {[], [{attr,99991}], [1]};
get_buff(99992) -> {[], [{attr,99992}], [1]};
get_buff(99993) -> {[], [{attr,99993}], [1]};
get_buff(99994) -> {[], [{attr,99994}], [1]};
get_buff(99995) -> {[], [{attr,99995}], [1]};
get_buff(99996) -> {[], [{attr,99996}], [1]};
get_buff(_Info)-> ?ERR("get_buff_data_not_exist===>~w", [_Info]), undefined.

get_buff_client(10101) -> {1, 27, [1,2,3]};
get_buff_client(10102) -> {2, 42, [1,2,3]};
get_buff_client(10103) -> {3, 55, [1,2,3]};
get_buff_client(10201) -> {1, 58, [1,2,3]};
get_buff_client(10202) -> {2, 85, [1,2,3]};
get_buff_client(10203) -> {3, 117, [1,2,3]};
get_buff_client(10301) -> {1, 19, [1,2,3]};
get_buff_client(10302) -> {2, 39, [1,2,3]};
get_buff_client(10303) -> {3, 58, [1,2,3]};
get_buff_client(10501) -> {1, 36, [1,2,3]};
get_buff_client(10502) -> {2, 63, [1,2,3]};
get_buff_client(10503) -> {3, 90, [1,2,3]};
get_buff_client(10602) -> {2, 90, [3]};
get_buff_client(10603) -> {3, 135, [3]};
get_buff_client(10701) -> {1, 54, [1,2,3]};
get_buff_client(10702) -> {2, 76, [1,2,3]};
get_buff_client(10703) -> {3, 104, [1,2,3]};
get_buff_client(10801) -> {1, 54, [1,2,3]};
get_buff_client(10802) -> {2, 88, [1,2,3]};
get_buff_client(10803) -> {3, 90, [1,2,3]};
get_buff_client(20101) -> {1, 23, [1,2,3]};
get_buff_client(20102) -> {2, 45, [1,2,3]};
get_buff_client(20201) -> {1, 27, [1,2,3]};
get_buff_client(20202) -> {2, 54, [1,2,3]};
get_buff_client(20301) -> {1, 27, [1,2,3]};
get_buff_client(20302) -> {2, 54, [1,2,3]};
get_buff_client(20401) -> {1, 23, [1,2,3]};
get_buff_client(20402) -> {2, 45, [1,2,3]};
get_buff_client(20501) -> {1, 27, [1,2,3]};
get_buff_client(20502) -> {2, 54, [1,2,3]};
get_buff_client(21101) -> {1, 23, [1,2,3]};
get_buff_client(21102) -> {2, 45, [1,2,3]};
get_buff_client(21201) -> {1, 27, [1,2,3]};
get_buff_client(21202) -> {2, 54, [1,2,3]};
get_buff_client(21301) -> {1, 27, [1,2,3]};
get_buff_client(21302) -> {2, 54, [1,2,3]};
get_buff_client(21401) -> {1, 23, [1,2,3]};
get_buff_client(21402) -> {2, 45, [1,2,3]};
get_buff_client(21501) -> {1, 27, [1,2,3]};
get_buff_client(21502) -> {2, 54, [1,2,3]};
get_buff_client(21601) -> {1, 54, [1,2,3]};
get_buff_client(21602) -> {2, 81, [1,2,3]};
get_buff_client(22101) -> {1, 32, [1,2,3]};
get_buff_client(22102) -> {2, 63, [1,2,3]};
get_buff_client(22201) -> {1, 36, [1,2,3]};
get_buff_client(22202) -> {2, 54, [1,2,3]};
get_buff_client(22301) -> {1, 21, [1,2,3]};
get_buff_client(22302) -> {2, 42, [1,2,3]};
get_buff_client(22401) -> {1, 54, [1,2,3]};
get_buff_client(22402) -> {2, 90, [1,2,3]};
get_buff_client(23101) -> {1, 32, [1,2,3]};
get_buff_client(23102) -> {2, 63, [1,2,3]};
get_buff_client(23201) -> {1, 36, [1,2,3]};
get_buff_client(23202) -> {2, 54, [1,2,3]};
get_buff_client(23301) -> {1, 21, [1,2,3]};
get_buff_client(23302) -> {2, 42, [1,2,3]};
get_buff_client(23401) -> {1, 54, [1,2,3]};
get_buff_client(23402) -> {2, 90, [1,2,3]};
get_buff_client(27101) -> {2, 180, [1,2,3]};
get_buff_client(27102) -> {3, 270, [1,2,3]};
get_buff_client(28101) -> {2, 180, [1,2,3]};
get_buff_client(28102) -> {3, 270, [1,2,3]};
get_buff_client(30001) -> {1, 54, [1,2,3]};
get_buff_client(30002) -> {2, 81, [1,2,3]};
get_buff_client(30003) -> {3, 108, [1,2,3]};
get_buff_client(30101) -> {1, 44, [1,2,3]};
get_buff_client(30102) -> {2, 58, [1,2,3]};
get_buff_client(30103) -> {3, 72, [1,2,3]};
get_buff_client(30201) -> {1, 63, [1,2,3]};
get_buff_client(30202) -> {2, 126, [1,2,3]};
get_buff_client(30203) -> {3, 189, [1,2,3]};
get_buff_client(30301) -> {1, 81, [1,2,3]};
get_buff_client(30302) -> {2, 108, [1,2,3]};
get_buff_client(30303) -> {3, 135, [1,2,3]};
get_buff_client(30401) -> {1, 68, [1,2,3]};
get_buff_client(30402) -> {2, 101, [1,2,3]};
get_buff_client(30403) -> {3, 135, [1,2,3]};
get_buff_client(30501) -> {1, 37, [1,2,3]};
get_buff_client(30502) -> {2, 55, [1,2,3]};
get_buff_client(30503) -> {3, 74, [1,2,3]};
get_buff_client(30602) -> {2, 72, [1,2,3]};
get_buff_client(30603) -> {3, 108, [1,2,3]};
get_buff_client(30701) -> {1, 39, [1,2,3]};
get_buff_client(30702) -> {2, 58, [1,2,3]};
get_buff_client(30703) -> {3, 78, [1,2,3]};
get_buff_client(30802) -> {2, 90, [1,2,3]};
get_buff_client(30803) -> {3, 144, [1,2,3]};
get_buff_client(30902) -> {2, 72, [1,2,3]};
get_buff_client(30903) -> {3, 108, [1,2,3]};
get_buff_client(35101) -> {1, 81, [1,2,3]};
get_buff_client(35102) -> {2, 108, [1,2,3]};
get_buff_client(35103) -> {3, 135, [1,2,3]};
get_buff_client(41102) -> {2, 144, [1,2,3]};
get_buff_client(41103) -> {3, 216, [1,2,3]};
get_buff_client(41202) -> {2, 68, [1,2,3]};
get_buff_client(41203) -> {3, 135, [1,2,3]};
get_buff_client(42102) -> {2, 144, [1,2,3]};
get_buff_client(42103) -> {3, 216, [1,2,3]};
get_buff_client(42202) -> {2, 144, [1,2,3]};
get_buff_client(42203) -> {3, 216, [1,2,3]};
get_buff_client(43102) -> {2, 126, [1,2,3]};
get_buff_client(43103) -> {3, 189, [1,2,3]};
get_buff_client(44102) -> {2, 144, [1,2,3]};
get_buff_client(44103) -> {3, 216, [1,2,3]};
get_buff_client(45102) -> {2, 126, [1,2,3]};
get_buff_client(45103) -> {3, 180, [1,2,3]};
get_buff_client(45202) -> {2, 180, [1,2,3]};
get_buff_client(45203) -> {3, 270, [1,2,3]};
get_buff_client(46103) -> {3, 225, [1,2,3]};
get_buff_client(46203) -> {3, 225, [1,2,3]};
get_buff_client(46303) -> {3, 225, [1,2,3]};
get_buff_client(47103) -> {3, 225, [1,2,3]};
get_buff_client(47203) -> {3, 225, [1,2,3]};
get_buff_client(47303) -> {3, 225, [1,2,3]};
get_buff_client(48103) -> {3, 225, [1,2,3]};
get_buff_client(48203) -> {3, 225, [1,2,3]};
get_buff_client(48303) -> {3, 225, [1,2,3]};
get_buff_client(49103) -> {3, 225, [1,2,3]};
get_buff_client(49203) -> {3, 225, [1,2,3]};
get_buff_client(49303) -> {3, 225, [1,2,3]};
get_buff_client(60102) -> {2, 14, [1,2,3]};
get_buff_client(60202) -> {2, 60, [1,2,3]};
get_buff_client(1001) -> {3, 360, [1,2,3]};
get_buff_client(1002) -> {3, 360, [1,2,3]};
get_buff_client(1003) -> {3, 360, [1,2,3]};
get_buff_client(1004) -> {3, 360, [1,2,3]};
get_buff_client(1005) -> {3, 360, [1,2,3]};
get_buff_client(1006) -> {3, 360, [1,2,3]};
get_buff_client(1007) -> {3, 360, [1,2,3]};
get_buff_client(1008) -> {3, 360, [1,2,3]};
get_buff_client(1009) -> {3, 360, [1,2,3]};
get_buff_client(1010) -> {3, 360, [1,2,3]};
get_buff_client(1011) -> {3, 360, [1,2,3]};
get_buff_client(1012) -> {3, 360, [1,2,3]};
get_buff_client(1013) -> {3, 360, [1,2,3]};
get_buff_client(1014) -> {3, 360, [1,2,3]};
get_buff_client(1015) -> {3, 360, [1,2,3]};
get_buff_client(99991) -> {1, 70, [1]};
get_buff_client(99992) -> {1, 70, [1]};
get_buff_client(99993) -> {1, 70, [1]};
get_buff_client(99994) -> {1, 70, [1]};
get_buff_client(99995) -> {1, 70, [1]};
get_buff_client(99996) -> {1, 70, [1]};
get_buff_client(_Info)-> ?ERR("get_buff_client_data_not_exist===>~w", [_Info]), undefined.

get_session([{1,1}]) -> 1;
get_session(_)->undefined.

get_buff_attr(10101) -> [{atk_per ,80}];
get_buff_attr(10102) -> [{atk_per ,110}];
get_buff_attr(10103) -> [{atk_per ,150}];
get_buff_attr(10201) -> [{hp_max_per,150}];
get_buff_attr(10202) -> [{hp_max_per,220}];
get_buff_attr(10203) -> [{hp_max_per,300}];
get_buff_attr(10301) -> [{be_cure, 200}];
get_buff_attr(10302) -> [{be_cure, 350}];
get_buff_attr(10303) -> [{be_cure, 500}];
get_buff_attr(10402) -> [{atk_per ,150}, {def_per, 100}];
get_buff_attr(10403) -> [{atk_per ,250}, {def_per, 150}];
get_buff_attr(10501) -> [{atk_per ,60}];
get_buff_attr(10502) -> [{atk_per ,120}];
get_buff_attr(10601) -> [{crit_rate ,50}];
get_buff_attr(10602) -> [{crit_rate ,100}];
get_buff_attr(10701) -> [{crit_ratio , 100}];
get_buff_attr(10702) -> [{crit_ratio , 150}];
get_buff_attr(10801) -> [{dam_p ,60}];
get_buff_attr(10802) -> [{dam_p ,120}];
get_buff_attr(10901) -> [{dam_s ,60}];
get_buff_attr(10902) -> [{dam_s ,120}];
get_buff_attr(11001) -> [{dodge_rate, 50}];
get_buff_attr(11002) -> [{dodge_rate, 100}];
get_buff_attr(11101) -> [{dodge_magic , 100}];
get_buff_attr(11102) -> [{dodge_magic , 150}];
get_buff_attr(11201) -> [{speed_per, 60}];
get_buff_attr(11202) -> [{speed_per, 120}];
get_buff_attr(11301) -> [{cure, 150}];
get_buff_attr(11302) -> [{cure, 250}];
get_buff_attr(11401) -> [{be_cure, 150}];
get_buff_attr(11402) -> [{be_cure, 250}];
get_buff_attr(11502) -> [{dam, 150},{speed_per, 100}];
get_buff_attr(11503) -> [{dam, 250},{speed_per, 150}];
get_buff_attr(11602) -> [{dodge_magic, 200},{tenacity, 200}];
get_buff_attr(11603) -> [{dodge_magic, 300},{tenacity, 300}];
get_buff_attr(11701) -> [{speed_per ,50}];
get_buff_attr(11702) -> [{speed_per ,100}];
get_buff_attr(11703) -> [{speed_per ,150}];
get_buff_attr(11801) -> [{crit_rate ,40},{crit_ratio ,70}];
get_buff_attr(11802) -> [{crit_rate ,60},{crit_ratio ,100}];
get_buff_attr(11901) -> [{hit_magic, 120}];
get_buff_attr(11902) -> [{hit_magic, 180}];
get_buff_attr(12001) -> [{hp_max, 80},{res ,60}];
get_buff_attr(12002) -> [{hp_max, 110},{res ,90}];
get_buff_attr(12003) -> [{hp_max, 150},{res ,120}];
get_buff_attr(13001) -> [{hp_max, 80},{be_cure , 60}];
get_buff_attr(13002) -> [{hp_max, 110},{be_cure , 120}];
get_buff_attr(13003) -> [{hp_max, 150},{be_cure , 180}];
get_buff_attr(60102) -> [{atk_per ,100}];
get_buff_attr(60202) -> [{atk_per ,100},{def_per ,50}];
get_buff_attr(70301) -> [{hit_magic, 150},{speed_per, 100}];
get_buff_attr(70302) -> [{cure, 300}];
get_buff_attr(70303) -> [{dam_p, 300}];
get_buff_attr(99991) -> [{atk_per ,10000}];
get_buff_attr(99992) -> [{dam,10000}];
get_buff_attr(99993) -> [{crit_rate,10000}];
get_buff_attr(99994) -> [{dodge_rate ,10000}];
get_buff_attr(99995) -> [{res ,10000}];
get_buff_attr(99996) -> [{hp_max_per ,10000}];
get_buff_attr(_Info)-> ?ERR("get_buff_attr_data_not_exist===>~w", [_Info]), undefined.

get_businessman()->[{80, 999, 4, 22, 50}, {80, 999, 4, 21, 100}, {30, 999, 4, 20, 150}, {1, 999, 4, 19, 100}, {1, 999, 4, 18, 600}, {80, 999, 3, 17, 50}, {80, 999, 3, 16, 100}, {30, 999, 3, 15, 150}, {1, 999, 3, 14, 100}, {1, 999, 3, 13, 600}, {120, 999, 2, 12, 120}, {120, 999, 2, 11, 120}, {90, 999, 2, 10, 120}, {80, 999, 2, 9, 120}, {55, 999, 2, 8, 120}, {1, 999, 2, 7, 50}, {1, 999, 2, 6, 350}, {1, 999, 1, 5, 50}, {1, 999, 1, 4, 50}, {1, 999, 1, 3, 300}, {1, 999, 1, 2, 300}, {1, 999, 1, 1, 300}].

get_businessman_item(1) -> {29105, 10, 600, gold};
get_businessman_item(2) -> {29305, 10, 600, gold};
get_businessman_item(3) -> {29205, 10, 600, gold};
get_businessman_item(4) -> {29405, 10, 1440, gold};
get_businessman_item(5) -> {29505, 10, 1440, gold};
get_businessman_item(6) -> {72001, 30, 360, gold};
get_businessman_item(7) -> {72002, 3, 270, gold};
get_businessman_item(8) -> {32, 20000, 200, gold};
get_businessman_item(9) -> {10040, 10, 270, gold};
get_businessman_item(10) -> {17009, 30, 480, gold};
get_businessman_item(11) -> {10030, 20, 500, gold};
get_businessman_item(12) -> {28, 30, 270, gold};
get_businessman_item(13) -> {10403, 1, 150, gold};
get_businessman_item(14) -> {14001, 1, 1000, gold};
get_businessman_item(15) -> {10034, 1, 500, gold};
get_businessman_item(16) -> {10602, 1, 300, gold};
get_businessman_item(17) -> {10603, 1, 720, gold};
get_businessman_item(18) -> {10403, 1, 150, gold};
get_businessman_item(19) -> {14001, 1, 1000, gold};
get_businessman_item(20) -> {10034, 1, 500, gold};
get_businessman_item(21) -> {10602, 1, 300, gold};
get_businessman_item(22) -> {10603, 1, 720, gold};
get_businessman_item(_Info)-> ?ERR("get_businessman_item_data_not_exist===>~w", [_Info]), undefined.

get_match_power_type()->[{56, 1200001, 9999999, 25, 13}, {55, 1150001, 1200000, 25, 13}, {54, 1100001, 1150000, 25, 13}, {53, 1050001, 1100000, 25, 13}, {52, 1000001, 1050000, 25, 13}, {51, 920001, 1000000, 25, 13}, {50, 1, 920000, 25, 13}, {49, 1000001, 99999999, 25, 12}, {48, 900001, 1000000, 25, 12}, {47, 850001, 900000, 25, 12}, {46, 800001, 850001, 25, 12}, {45, 750001, 800000, 25, 12}, {44, 700001, 750000, 25, 12}, {43, 1, 700000, 25, 12}, {42, 600001, 9999999, 5, 11}, {41, 550001, 600000, 15, 11}, {40, 520001, 550000, 15, 11}, {39, 490001, 520000, 40, 11}, {38, 450001, 490000, 40, 11}, {37, 1, 450000, 5, 11}, {36, 460001, 9999999, 5, 10}, {35, 420001, 460000, 20, 10}, {34, 380001, 420000, 20, 10}, {33, 350001, 380000, 30, 10}, {32, 330001, 350000, 30, 10}, {31, 1, 330000, 15, 10}, {30, 285001, 9999999, 5, 9}, {29, 255501, 285000, 10, 9}, {28, 225001, 255501, 25, 9}, {27, 195001, 225000, 40, 9}, {26, 165001, 195000, 35, 9}, {25, 1, 165000, 5, 9}, {24, 200001, 9999999, 5, 8}, {23, 175001, 200000, 10, 8}, {22, 150001, 175000, 25, 8}, {21, 125001, 150000, 40, 8}, {20, 100001, 125000, 35, 8}, {19, 1, 100000, 5, 8}, {18, 130001, 9999999, 10, 7}, {17, 105001, 130000, 15, 7}, {16, 90001, 105000, 25, 7}, {15, 75001, 90000, 40, 7}, {14, 60001, 75000, 25, 7}, {13, 1, 60000, 5, 7}, {12, 105001, 9999999, 10, 6}, {11, 90001, 105000, 10, 6}, {10, 75001, 90000, 20, 6}, {9, 60001, 75000, 25, 6}, {8, 45001, 60000, 35, 6}, {7, 1, 45000, 20, 6}, {6, 72001, 99999999, 10, 5}, {5, 59001, 72000, 10, 5}, {4, 46001, 59000, 40, 5}, {3, 33001, 46000, 40, 5}, {2, 20001, 33000, 20, 5}, {1, 1, 20000, 10, 5}].

get_macth_limit_match_power(Power) when Power >= 0 andalso Power =< 99999999 -> [{1,1000,1030},{2,1000,1060},{3,1000,1090},{4,990,1120},{5,970,1150},{6,950,1180}];
get_macth_limit_match_power(_Info)-> ?ERR("get_macth_limit_match_power_data_not_exist===>~w", [_Info]), undefined.

get_macth_limit_match_power_robot(Power) when Power >= 0 andalso Power =< 99999999 -> [{1,1000,1030},{2,1000,1060},{3,1000,1090},{4,990,1120},{5,970,1150},{6,950,1180},{7,900,1300},{8,900,1500},{9,900,2000},{10,900,3000},{11,850,4000},{12,800,5000},{13,750,7000},{14,700,9000},{15,600,9999}];
get_macth_limit_match_power_robot(_Info)-> ?ERR("get_macth_limit_match_power_robot_data_not_exist===>~w", [_Info]), undefined.

get_match_group_rand_list({2, 4}) ->   [{10504, 100}, {20504, 33}, {20511, 100}, {30501, 33}, {30502, 100}, {40510, 150}, {50503, 50}];
get_match_group_rand_list({2, 3}) ->   [{10501, 33}, {30511, 100}, {40506, 50}, {40508, 150}, {50507, 150}, {50510, 150}];
get_match_group_rand_list({2, 2}) ->   [{10511, 150}, {30507, 150}, {40507, 150}];
get_match_group_rand_list({2, 1}) ->   [{10502, 100}, {10503, 33}, {10505, 100}, {10507, 33}, {10510, 100}, {20501, 33}, {20502, 33}, {20505, 33}, {20508, 100}, {20509, 100}, {20510, 100}, {30504, 33}, {30506, 33}, {30508, 100}, {30509, 100}, {30510, 100}, {40502, 150}, {40503, 50}, {40504, 50}, {40509, 150}, {50502, 150}, {50504, 150}, {50505, 50}, {50508, 150}, {50509, 150}];
get_match_group_rand_list({1, 4}) ->   [{10504, 100}, {20504, 33}, {20511, 100}, {30501, 33}, {30502, 100}, {40510, 150}, {50503, 50}];
get_match_group_rand_list({1, 3}) ->   [{10501, 33}, {30511, 100}, {40506, 50}, {40508, 150}, {50507, 150}, {50510, 150}];
get_match_group_rand_list({1, 2}) ->   [{10501, 100}, {10511, 150}, {20507, 100}, {30511, 100}, {30507, 150}, {40507, 150}, {50510, 150}, {40506, 100}];
get_match_group_rand_list({1, 1}) ->   [{10502, 100}, {10503, 33}, {10505, 100}, {10507, 33}, {10510, 100}, {20501, 33}, {20502, 33}, {20505, 33}, {20508, 100}, {20509, 100}, {20510, 100}, {30504, 33}, {30506, 33}, {30508, 100}, {30509, 100}, {30510, 100}, {40502, 150}, {40503, 50}, {40504, 50}, {40509, 150}, {50502, 150}, {50504, 150}, {50505, 50}, {50508, 150}, {50509, 150}];
get_match_group_rand_list(_)->[].

get_match_pos_rand_list(1) -> [{1,1000}];
get_match_pos_rand_list(2) -> [{2,1000}];
get_match_pos_rand_list(3) -> [{3,600},{4,400}];
get_match_pos_rand_list(4) -> [{1,400},{2,300},{3,200},{4,100}];
get_match_pos_rand_list(_Info)-> ?ERR("get_match_pos_rand_list_data_not_exist===>~w", [_Info]), undefined.

get_event_name(710201) -> ?T("守卫");
get_event_name(710202) -> ?T("高级守卫");
get_event_name(710203) -> ?T("回复泉水");
get_event_name(710204) -> ?T("复活十字架");
get_event_name(710205) -> ?T("英雄雇佣");
get_event_name(710206) -> ?T("旅行商人");
get_event_name(710301) -> ?T("守卫");
get_event_name(710302) -> ?T("高级守卫");
get_event_name(710303) -> ?T("回复泉水");
get_event_name(710304) -> ?T("复活十字架");
get_event_name(710305) -> ?T("英雄雇佣");
get_event_name(710306) -> ?T("旅行商人");
get_event_name(710401) -> ?T("守卫");
get_event_name(710402) -> ?T("高级守卫");
get_event_name(710403) -> ?T("回复泉水");
get_event_name(710404) -> ?T("复活十字架");
get_event_name(710405) -> ?T("英雄雇佣");
get_event_name(710406) -> ?T("旅行商人");
get_event_name(710501) -> ?T("守卫");
get_event_name(710502) -> ?T("高级守卫");
get_event_name(710503) -> ?T("回复泉水");
get_event_name(710504) -> ?T("复活十字架");
get_event_name(710505) -> ?T("英雄雇佣");
get_event_name(710506) -> ?T("旅行商人");
get_event_name(710601) -> ?T("守卫");
get_event_name(710602) -> ?T("高级守卫");
get_event_name(710603) -> ?T("回复泉水");
get_event_name(710604) -> ?T("复活十字架");
get_event_name(710605) -> ?T("英雄雇佣");
get_event_name(710606) -> ?T("旅行商人");
get_event_name(710701) -> ?T("守卫");
get_event_name(710702) -> ?T("高级守卫");
get_event_name(710703) -> ?T("回复泉水");
get_event_name(710704) -> ?T("复活十字架");
get_event_name(710705) -> ?T("英雄雇佣");
get_event_name(710706) -> ?T("旅行商人");
get_event_name(710801) -> ?T("守卫");
get_event_name(710802) -> ?T("高级守卫");
get_event_name(710803) -> ?T("回复泉水");
get_event_name(710804) -> ?T("复活十字架");
get_event_name(710805) -> ?T("英雄雇佣");
get_event_name(710806) -> ?T("旅行商人");
get_event_name(710901) -> ?T("守卫");
get_event_name(710902) -> ?T("高级守卫");
get_event_name(710903) -> ?T("回复泉水");
get_event_name(710904) -> ?T("复活十字架");
get_event_name(710905) -> ?T("英雄雇佣");
get_event_name(710906) -> ?T("旅行商人");
get_event_name(711001) -> ?T("守卫");
get_event_name(711002) -> ?T("高级守卫");
get_event_name(711003) -> ?T("回复泉水");
get_event_name(711004) -> ?T("复活十字架");
get_event_name(711005) -> ?T("英雄雇佣");
get_event_name(711006) -> ?T("旅行商人");
get_event_name(711101) -> ?T("首领怪物");
get_event_name(720201) -> ?T("守卫");
get_event_name(720202) -> ?T("高级守卫");
get_event_name(720203) -> ?T("回复泉水");
get_event_name(720204) -> ?T("复活十字架");
get_event_name(720205) -> ?T("英雄雇佣");
get_event_name(720206) -> ?T("旅行商人");
get_event_name(720301) -> ?T("守卫");
get_event_name(720302) -> ?T("高级守卫");
get_event_name(720303) -> ?T("回复泉水");
get_event_name(720304) -> ?T("复活十字架");
get_event_name(720305) -> ?T("英雄雇佣");
get_event_name(720306) -> ?T("旅行商人");
get_event_name(720401) -> ?T("守卫");
get_event_name(720402) -> ?T("高级守卫");
get_event_name(720403) -> ?T("回复泉水");
get_event_name(720404) -> ?T("复活十字架");
get_event_name(720405) -> ?T("英雄雇佣");
get_event_name(720406) -> ?T("旅行商人");
get_event_name(720501) -> ?T("守卫");
get_event_name(720502) -> ?T("高级守卫");
get_event_name(720503) -> ?T("回复泉水");
get_event_name(720504) -> ?T("复活十字架");
get_event_name(720505) -> ?T("英雄雇佣");
get_event_name(720506) -> ?T("旅行商人");
get_event_name(720601) -> ?T("守卫");
get_event_name(720602) -> ?T("高级守卫");
get_event_name(720603) -> ?T("回复泉水");
get_event_name(720604) -> ?T("复活十字架");
get_event_name(720605) -> ?T("英雄雇佣");
get_event_name(720606) -> ?T("旅行商人");
get_event_name(720701) -> ?T("守卫");
get_event_name(720702) -> ?T("高级守卫");
get_event_name(720703) -> ?T("回复泉水");
get_event_name(720704) -> ?T("复活十字架");
get_event_name(720705) -> ?T("英雄雇佣");
get_event_name(720706) -> ?T("旅行商人");
get_event_name(720801) -> ?T("守卫");
get_event_name(720802) -> ?T("高级守卫");
get_event_name(720803) -> ?T("回复泉水");
get_event_name(720804) -> ?T("复活十字架");
get_event_name(720805) -> ?T("英雄雇佣");
get_event_name(720806) -> ?T("旅行商人");
get_event_name(720901) -> ?T("守卫");
get_event_name(720902) -> ?T("高级守卫");
get_event_name(720903) -> ?T("回复泉水");
get_event_name(720904) -> ?T("复活十字架");
get_event_name(720905) -> ?T("英雄雇佣");
get_event_name(720906) -> ?T("旅行商人");
get_event_name(721001) -> ?T("守卫");
get_event_name(721002) -> ?T("高级守卫");
get_event_name(721003) -> ?T("回复泉水");
get_event_name(721004) -> ?T("复活十字架");
get_event_name(721005) -> ?T("英雄雇佣");
get_event_name(721006) -> ?T("旅行商人");
get_event_name(721101) -> ?T("首领怪物");
get_event_name(730201) -> ?T("守卫");
get_event_name(730202) -> ?T("高级守卫");
get_event_name(730203) -> ?T("回复泉水");
get_event_name(730204) -> ?T("复活十字架");
get_event_name(730205) -> ?T("英雄雇佣");
get_event_name(730206) -> ?T("旅行商人");
get_event_name(730301) -> ?T("守卫");
get_event_name(730302) -> ?T("高级守卫");
get_event_name(730303) -> ?T("回复泉水");
get_event_name(730304) -> ?T("复活十字架");
get_event_name(730305) -> ?T("英雄雇佣");
get_event_name(730306) -> ?T("旅行商人");
get_event_name(730401) -> ?T("守卫");
get_event_name(730402) -> ?T("高级守卫");
get_event_name(730403) -> ?T("回复泉水");
get_event_name(730404) -> ?T("复活十字架");
get_event_name(730405) -> ?T("英雄雇佣");
get_event_name(730406) -> ?T("旅行商人");
get_event_name(730501) -> ?T("守卫");
get_event_name(730502) -> ?T("高级守卫");
get_event_name(730503) -> ?T("回复泉水");
get_event_name(730504) -> ?T("复活十字架");
get_event_name(730505) -> ?T("英雄雇佣");
get_event_name(730506) -> ?T("旅行商人");
get_event_name(730601) -> ?T("守卫");
get_event_name(730602) -> ?T("高级守卫");
get_event_name(730603) -> ?T("回复泉水");
get_event_name(730604) -> ?T("复活十字架");
get_event_name(730605) -> ?T("英雄雇佣");
get_event_name(730606) -> ?T("旅行商人");
get_event_name(730701) -> ?T("守卫");
get_event_name(730702) -> ?T("高级守卫");
get_event_name(730703) -> ?T("回复泉水");
get_event_name(730704) -> ?T("复活十字架");
get_event_name(730705) -> ?T("英雄雇佣");
get_event_name(730706) -> ?T("旅行商人");
get_event_name(730801) -> ?T("守卫");
get_event_name(730802) -> ?T("高级守卫");
get_event_name(730803) -> ?T("回复泉水");
get_event_name(730804) -> ?T("复活十字架");
get_event_name(730805) -> ?T("英雄雇佣");
get_event_name(730806) -> ?T("旅行商人");
get_event_name(730901) -> ?T("守卫");
get_event_name(730902) -> ?T("高级守卫");
get_event_name(730903) -> ?T("回复泉水");
get_event_name(730904) -> ?T("复活十字架");
get_event_name(730905) -> ?T("英雄雇佣");
get_event_name(730906) -> ?T("旅行商人");
get_event_name(731001) -> ?T("守卫");
get_event_name(731002) -> ?T("高级守卫");
get_event_name(731003) -> ?T("回复泉水");
get_event_name(731004) -> ?T("复活十字架");
get_event_name(731005) -> ?T("英雄雇佣");
get_event_name(731006) -> ?T("旅行商人");
get_event_name(731101) -> ?T("首领怪物");
get_event_name(740201) -> ?T("守卫");
get_event_name(740202) -> ?T("高级守卫");
get_event_name(740203) -> ?T("回复泉水");
get_event_name(740204) -> ?T("复活十字架");
get_event_name(740205) -> ?T("英雄雇佣");
get_event_name(740206) -> ?T("旅行商人");
get_event_name(740301) -> ?T("守卫");
get_event_name(740302) -> ?T("高级守卫");
get_event_name(740303) -> ?T("回复泉水");
get_event_name(740304) -> ?T("复活十字架");
get_event_name(740305) -> ?T("英雄雇佣");
get_event_name(740306) -> ?T("旅行商人");
get_event_name(740401) -> ?T("守卫");
get_event_name(740402) -> ?T("高级守卫");
get_event_name(740403) -> ?T("回复泉水");
get_event_name(740404) -> ?T("复活十字架");
get_event_name(740405) -> ?T("英雄雇佣");
get_event_name(740406) -> ?T("旅行商人");
get_event_name(740501) -> ?T("守卫");
get_event_name(740502) -> ?T("高级守卫");
get_event_name(740503) -> ?T("回复泉水");
get_event_name(740504) -> ?T("复活十字架");
get_event_name(740505) -> ?T("英雄雇佣");
get_event_name(740506) -> ?T("旅行商人");
get_event_name(740601) -> ?T("守卫");
get_event_name(740602) -> ?T("高级守卫");
get_event_name(740603) -> ?T("回复泉水");
get_event_name(740604) -> ?T("复活十字架");
get_event_name(740605) -> ?T("英雄雇佣");
get_event_name(740606) -> ?T("旅行商人");
get_event_name(740701) -> ?T("守卫");
get_event_name(740702) -> ?T("高级守卫");
get_event_name(740703) -> ?T("回复泉水");
get_event_name(740704) -> ?T("复活十字架");
get_event_name(740705) -> ?T("英雄雇佣");
get_event_name(740706) -> ?T("旅行商人");
get_event_name(740801) -> ?T("守卫");
get_event_name(740802) -> ?T("高级守卫");
get_event_name(740803) -> ?T("回复泉水");
get_event_name(740804) -> ?T("复活十字架");
get_event_name(740805) -> ?T("英雄雇佣");
get_event_name(740806) -> ?T("旅行商人");
get_event_name(740901) -> ?T("守卫");
get_event_name(740902) -> ?T("高级守卫");
get_event_name(740903) -> ?T("回复泉水");
get_event_name(740904) -> ?T("复活十字架");
get_event_name(740905) -> ?T("英雄雇佣");
get_event_name(740906) -> ?T("旅行商人");
get_event_name(740907) -> ?T("藏宝洞穴");
get_event_name(741001) -> ?T("守卫");
get_event_name(741002) -> ?T("高级守卫");
get_event_name(741003) -> ?T("回复泉水");
get_event_name(741004) -> ?T("复活十字架");
get_event_name(741005) -> ?T("英雄雇佣");
get_event_name(741006) -> ?T("旅行商人");
get_event_name(741101) -> ?T("首领怪物");
get_event_name(810201) -> ?T("守卫");
get_event_name(810202) -> ?T("高级守卫");
get_event_name(810203) -> ?T("回复泉水");
get_event_name(810204) -> ?T("复活十字架");
get_event_name(810205) -> ?T("英雄雇佣");
get_event_name(810206) -> ?T("旅行商人");
get_event_name(810301) -> ?T("守卫");
get_event_name(810302) -> ?T("高级守卫");
get_event_name(810303) -> ?T("回复泉水");
get_event_name(810304) -> ?T("复活十字架");
get_event_name(810305) -> ?T("英雄雇佣");
get_event_name(810306) -> ?T("旅行商人");
get_event_name(810401) -> ?T("守卫");
get_event_name(810402) -> ?T("高级守卫");
get_event_name(810403) -> ?T("回复泉水");
get_event_name(810404) -> ?T("复活十字架");
get_event_name(810405) -> ?T("英雄雇佣");
get_event_name(810406) -> ?T("旅行商人");
get_event_name(810501) -> ?T("守卫");
get_event_name(810502) -> ?T("高级守卫");
get_event_name(810503) -> ?T("回复泉水");
get_event_name(810504) -> ?T("复活十字架");
get_event_name(810505) -> ?T("英雄雇佣");
get_event_name(810506) -> ?T("旅行商人");
get_event_name(810601) -> ?T("守卫");
get_event_name(810602) -> ?T("高级守卫");
get_event_name(810603) -> ?T("回复泉水");
get_event_name(810604) -> ?T("复活十字架");
get_event_name(810605) -> ?T("英雄雇佣");
get_event_name(810606) -> ?T("旅行商人");
get_event_name(810701) -> ?T("守卫");
get_event_name(810702) -> ?T("高级守卫");
get_event_name(810703) -> ?T("回复泉水");
get_event_name(810704) -> ?T("复活十字架");
get_event_name(810705) -> ?T("英雄雇佣");
get_event_name(810706) -> ?T("旅行商人");
get_event_name(810801) -> ?T("守卫");
get_event_name(810802) -> ?T("高级守卫");
get_event_name(810803) -> ?T("回复泉水");
get_event_name(810804) -> ?T("复活十字架");
get_event_name(810805) -> ?T("英雄雇佣");
get_event_name(810806) -> ?T("旅行商人");
get_event_name(810901) -> ?T("守卫");
get_event_name(810902) -> ?T("高级守卫");
get_event_name(810903) -> ?T("回复泉水");
get_event_name(810904) -> ?T("复活十字架");
get_event_name(810905) -> ?T("英雄雇佣");
get_event_name(810906) -> ?T("旅行商人");
get_event_name(811001) -> ?T("守卫");
get_event_name(811002) -> ?T("高级守卫");
get_event_name(811003) -> ?T("回复泉水");
get_event_name(811004) -> ?T("复活十字架");
get_event_name(811005) -> ?T("英雄雇佣");
get_event_name(811006) -> ?T("旅行商人");
get_event_name(811101) -> ?T("首领怪物");
get_event_name(820201) -> ?T("守卫");
get_event_name(820202) -> ?T("高级守卫");
get_event_name(820203) -> ?T("回复泉水");
get_event_name(820204) -> ?T("复活十字架");
get_event_name(820205) -> ?T("英雄雇佣");
get_event_name(820206) -> ?T("旅行商人");
get_event_name(820301) -> ?T("守卫");
get_event_name(820302) -> ?T("高级守卫");
get_event_name(820303) -> ?T("回复泉水");
get_event_name(820304) -> ?T("复活十字架");
get_event_name(820305) -> ?T("英雄雇佣");
get_event_name(820306) -> ?T("旅行商人");
get_event_name(820401) -> ?T("守卫");
get_event_name(820402) -> ?T("高级守卫");
get_event_name(820403) -> ?T("回复泉水");
get_event_name(820404) -> ?T("复活十字架");
get_event_name(820405) -> ?T("英雄雇佣");
get_event_name(820406) -> ?T("旅行商人");
get_event_name(820501) -> ?T("守卫");
get_event_name(820502) -> ?T("高级守卫");
get_event_name(820503) -> ?T("回复泉水");
get_event_name(820504) -> ?T("复活十字架");
get_event_name(820505) -> ?T("英雄雇佣");
get_event_name(820506) -> ?T("旅行商人");
get_event_name(820601) -> ?T("守卫");
get_event_name(820602) -> ?T("高级守卫");
get_event_name(820603) -> ?T("回复泉水");
get_event_name(820604) -> ?T("复活十字架");
get_event_name(820605) -> ?T("英雄雇佣");
get_event_name(820606) -> ?T("旅行商人");
get_event_name(820701) -> ?T("守卫");
get_event_name(820702) -> ?T("高级守卫");
get_event_name(820703) -> ?T("回复泉水");
get_event_name(820704) -> ?T("复活十字架");
get_event_name(820705) -> ?T("英雄雇佣");
get_event_name(820706) -> ?T("旅行商人");
get_event_name(820801) -> ?T("守卫");
get_event_name(820802) -> ?T("高级守卫");
get_event_name(820803) -> ?T("回复泉水");
get_event_name(820804) -> ?T("复活十字架");
get_event_name(820805) -> ?T("英雄雇佣");
get_event_name(820806) -> ?T("旅行商人");
get_event_name(820901) -> ?T("守卫");
get_event_name(820902) -> ?T("高级守卫");
get_event_name(820903) -> ?T("回复泉水");
get_event_name(820904) -> ?T("复活十字架");
get_event_name(820905) -> ?T("英雄雇佣");
get_event_name(820906) -> ?T("旅行商人");
get_event_name(821001) -> ?T("守卫");
get_event_name(821002) -> ?T("高级守卫");
get_event_name(821003) -> ?T("回复泉水");
get_event_name(821004) -> ?T("复活十字架");
get_event_name(821005) -> ?T("英雄雇佣");
get_event_name(821006) -> ?T("旅行商人");
get_event_name(821101) -> ?T("首领怪物");
get_event_name(830201) -> ?T("守卫");
get_event_name(830202) -> ?T("高级守卫");
get_event_name(830203) -> ?T("回复泉水");
get_event_name(830204) -> ?T("复活十字架");
get_event_name(830205) -> ?T("英雄雇佣");
get_event_name(830206) -> ?T("旅行商人");
get_event_name(830301) -> ?T("守卫");
get_event_name(830302) -> ?T("高级守卫");
get_event_name(830303) -> ?T("回复泉水");
get_event_name(830304) -> ?T("复活十字架");
get_event_name(830305) -> ?T("英雄雇佣");
get_event_name(830306) -> ?T("旅行商人");
get_event_name(830401) -> ?T("守卫");
get_event_name(830402) -> ?T("高级守卫");
get_event_name(830403) -> ?T("回复泉水");
get_event_name(830404) -> ?T("复活十字架");
get_event_name(830405) -> ?T("英雄雇佣");
get_event_name(830406) -> ?T("旅行商人");
get_event_name(830501) -> ?T("守卫");
get_event_name(830502) -> ?T("高级守卫");
get_event_name(830503) -> ?T("回复泉水");
get_event_name(830504) -> ?T("复活十字架");
get_event_name(830505) -> ?T("英雄雇佣");
get_event_name(830506) -> ?T("旅行商人");
get_event_name(830601) -> ?T("守卫");
get_event_name(830602) -> ?T("高级守卫");
get_event_name(830603) -> ?T("回复泉水");
get_event_name(830604) -> ?T("复活十字架");
get_event_name(830605) -> ?T("英雄雇佣");
get_event_name(830606) -> ?T("旅行商人");
get_event_name(830701) -> ?T("守卫");
get_event_name(830702) -> ?T("高级守卫");
get_event_name(830703) -> ?T("回复泉水");
get_event_name(830704) -> ?T("复活十字架");
get_event_name(830705) -> ?T("英雄雇佣");
get_event_name(830706) -> ?T("旅行商人");
get_event_name(830801) -> ?T("守卫");
get_event_name(830802) -> ?T("高级守卫");
get_event_name(830803) -> ?T("回复泉水");
get_event_name(830804) -> ?T("复活十字架");
get_event_name(830805) -> ?T("英雄雇佣");
get_event_name(830806) -> ?T("旅行商人");
get_event_name(830901) -> ?T("守卫");
get_event_name(830902) -> ?T("高级守卫");
get_event_name(830903) -> ?T("回复泉水");
get_event_name(830904) -> ?T("复活十字架");
get_event_name(830905) -> ?T("英雄雇佣");
get_event_name(830906) -> ?T("旅行商人");
get_event_name(831001) -> ?T("守卫");
get_event_name(831002) -> ?T("高级守卫");
get_event_name(831003) -> ?T("回复泉水");
get_event_name(831004) -> ?T("复活十字架");
get_event_name(831005) -> ?T("英雄雇佣");
get_event_name(831006) -> ?T("旅行商人");
get_event_name(831101) -> ?T("首领怪物");
get_event_name(840201) -> ?T("守卫");
get_event_name(840202) -> ?T("高级守卫");
get_event_name(840203) -> ?T("回复泉水");
get_event_name(840204) -> ?T("复活十字架");
get_event_name(840205) -> ?T("英雄雇佣");
get_event_name(840206) -> ?T("旅行商人");
get_event_name(840301) -> ?T("守卫");
get_event_name(840302) -> ?T("高级守卫");
get_event_name(840303) -> ?T("回复泉水");
get_event_name(840304) -> ?T("复活十字架");
get_event_name(840305) -> ?T("英雄雇佣");
get_event_name(840306) -> ?T("旅行商人");
get_event_name(840401) -> ?T("守卫");
get_event_name(840402) -> ?T("高级守卫");
get_event_name(840403) -> ?T("回复泉水");
get_event_name(840404) -> ?T("复活十字架");
get_event_name(840405) -> ?T("英雄雇佣");
get_event_name(840406) -> ?T("旅行商人");
get_event_name(840501) -> ?T("守卫");
get_event_name(840502) -> ?T("高级守卫");
get_event_name(840503) -> ?T("回复泉水");
get_event_name(840504) -> ?T("复活十字架");
get_event_name(840505) -> ?T("英雄雇佣");
get_event_name(840506) -> ?T("旅行商人");
get_event_name(840601) -> ?T("守卫");
get_event_name(840602) -> ?T("高级守卫");
get_event_name(840603) -> ?T("回复泉水");
get_event_name(840604) -> ?T("复活十字架");
get_event_name(840605) -> ?T("英雄雇佣");
get_event_name(840606) -> ?T("旅行商人");
get_event_name(840701) -> ?T("守卫");
get_event_name(840702) -> ?T("高级守卫");
get_event_name(840703) -> ?T("回复泉水");
get_event_name(840704) -> ?T("复活十字架");
get_event_name(840705) -> ?T("英雄雇佣");
get_event_name(840706) -> ?T("旅行商人");
get_event_name(840801) -> ?T("守卫");
get_event_name(840802) -> ?T("高级守卫");
get_event_name(840803) -> ?T("回复泉水");
get_event_name(840804) -> ?T("复活十字架");
get_event_name(840805) -> ?T("英雄雇佣");
get_event_name(840806) -> ?T("旅行商人");
get_event_name(840901) -> ?T("守卫");
get_event_name(840902) -> ?T("高级守卫");
get_event_name(840903) -> ?T("回复泉水");
get_event_name(840904) -> ?T("复活十字架");
get_event_name(840905) -> ?T("英雄雇佣");
get_event_name(840906) -> ?T("旅行商人");
get_event_name(840907) -> ?T("藏宝洞穴");
get_event_name(841001) -> ?T("守卫");
get_event_name(841002) -> ?T("高级守卫");
get_event_name(841003) -> ?T("回复泉水");
get_event_name(841004) -> ?T("复活十字架");
get_event_name(841005) -> ?T("英雄雇佣");
get_event_name(841006) -> ?T("旅行商人");
get_event_name(841101) -> ?T("首领怪物");
get_event_name(3021) -> ?T("遗物");
get_event_name(3022) -> ?T("高级遗物");
get_event_name(3023) -> ?T("极品遗物");
get_event_name(_Info)-> ?ERR("get_event_name_data_not_exist===>~w", [_Info]), undefined.

get_guard_match(WorldLev) when WorldLev >= 1 andalso WorldLev =< 30 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 31 andalso WorldLev =< 50 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 51 andalso WorldLev =< 70 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 71 andalso WorldLev =< 80 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 81 andalso WorldLev =< 90 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 91 andalso WorldLev =< 100 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 101 andalso WorldLev =< 110 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 111 andalso WorldLev =< 120 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 121 andalso WorldLev =< 130 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 131 andalso WorldLev =< 140 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 141 andalso WorldLev =< 150 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 151 andalso WorldLev =< 160 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 161 andalso WorldLev =< 170 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 171 andalso WorldLev =< 180 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 181 andalso WorldLev =< 190 -> {15,15};
get_guard_match(WorldLev) when WorldLev >= 191 andalso WorldLev =< 200 -> {15,15};
get_guard_match(_Info)-> ?ERR("get_guard_match_data_not_exist===>~w", [_Info]), undefined.

get_buff_group(30001) -> {300, 10};
get_buff_group(30002) -> {300, 20};
get_buff_group(30003) -> {300, 30};
get_buff_group(30101) -> {301, 10};
get_buff_group(30102) -> {301, 20};
get_buff_group(30103) -> {301, 30};
get_buff_group(30201) -> {302, 10};
get_buff_group(30202) -> {302, 20};
get_buff_group(30203) -> {302, 30};
get_buff_group(30301) -> {303, 10};
get_buff_group(30302) -> {303, 20};
get_buff_group(30303) -> {303, 30};
get_buff_group(30401) -> {304, 10};
get_buff_group(30402) -> {304, 20};
get_buff_group(30403) -> {304, 30};
get_buff_group(30501) -> {305, 10};
get_buff_group(30502) -> {305, 20};
get_buff_group(30503) -> {305, 30};
get_buff_group(30602) -> {306, 20};
get_buff_group(30603) -> {306, 30};
get_buff_group(30701) -> {307, 10};
get_buff_group(30702) -> {307, 20};
get_buff_group(30703) -> {307, 30};
get_buff_group(30802) -> {308, 20};
get_buff_group(30803) -> {308, 30};
get_buff_group(30902) -> {309, 20};
get_buff_group(30903) -> {309, 30};
get_buff_group(35101) -> {351, 10};
get_buff_group(35102) -> {351, 20};
get_buff_group(35103) -> {351, 30};
get_buff_group(41102) -> {411, 20};
get_buff_group(41103) -> {411, 30};
get_buff_group(41202) -> {412, 20};
get_buff_group(41203) -> {412, 30};
get_buff_group(42102) -> {421, 20};
get_buff_group(42103) -> {421, 30};
get_buff_group(42202) -> {422, 20};
get_buff_group(42203) -> {422, 30};
get_buff_group(43102) -> {431, 20};
get_buff_group(43103) -> {431, 30};
get_buff_group(44102) -> {441, 20};
get_buff_group(44103) -> {441, 30};
get_buff_group(45102) -> {451, 20};
get_buff_group(45103) -> {451, 30};
get_buff_group(45202) -> {452, 20};
get_buff_group(45203) -> {452, 30};
get_buff_group(_)->undefined.