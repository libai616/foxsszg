%%----------------------------------------------------
%% 此文件由数据工具生成 zs_war_data.xml
%% 配置数据
%%----------------------------------------------------
-module(zs_war_data).
-export([
	get_const/1,
	get_group/1,
	group_data/1,
	get_robot/1,
	list_skill/1,
	get_skill/1,
	get_score/1,
	combat_hurt/1,
	combat_items1/1,
	combat_items2/1,
	cont_win_score/1,
	cont_win_notice/1,
	buff_effect/1,
	buff_hurt/1,
	buff_attr/1,
	buff_msg/1,
	rank_items/1,
	list_acc_reward/1,
	acc_items/1,
	list_guard/1,
	get_guard/1
]).
-include("common.hrl").
-include("zs_war.hrl").

get_const(limit_lev) -> 30; %% ?T("玩法参与等级")
get_const(limit_day) -> 4; %% ?T("开服天数限制")
get_const(reward_times) -> 15; %% ?T("战斗前X次可获得积分")
get_const(move_reward_times) -> 20; %% ?T("达阵前Y次可获得积分")
get_const(week_days) -> [1,2,3,4,5,6,7]; %% ?T("周几开战")
get_const(start_time) -> [{12,30,0},{20,0,0}]; %% ?T("每天12:30开启")
get_const(pre_time) -> 300; %% ?T("报名时间")
get_const(match_time) -> 1500; %% ?T("正式时间")
get_const(zone_max) -> 32; %% ?T("战场最大人数")
get_const(zone_real) -> 20; %% ?T("准备阶段战场上限")
get_const(robot_limit) -> 10; %% ?T("机器人填充上限")
get_const(god_born) -> "H30058"; %% ?T("宙斯初始模型雅典娜")
get_const(god_change) -> "H30052"; %% ?T("宙斯连胜变身盖亚")
get_const(god_god) -> "H30031"; %% ?T("宙斯阵营变身宙斯")
get_const(imp_born) -> "H30062"; %% ?T("炎魔初始模型炽天使")
get_const(imp_change) -> "H30060"; %% ?T("炎魔连胜变身吸血伯爵")
get_const(imp_god) -> "H30061"; %% ?T("炎魔阵营变身炎魔")
get_const(god_guard) -> "H30031"; %% ?T("宙斯阵营建筑模型")
get_const(imp_guard) -> "H30061"; %% ?T("炎魔阵营建筑模型")
get_const(god_defeat) -> "E50079"; %% ?T("宙斯阵营连败buff光环")
get_const(imp_defeat) -> "E50079"; %% ?T("炎魔阵营连败buff光环")
get_const(god_name) -> 1; %% ?T("宙斯阵营")
get_const(imp_name) -> 2; %% ?T("炎魔之王阵营")
get_const(like_reward) -> [{2,3000}]; %% ?T("点赞奖励")
get_const(liked_reward) -> [{2,3000}]; %% ?T("被点赞奖励")
get_const(like_times) -> 5; %% ?T("最大点赞数量")
get_const(reward_type) -> 8; %% ?T("个人积分转化资产ID")
get_const(reward_firstblood) -> 10; %% ?T("战场首杀积分奖励")
get_const(attack_god) -> "E21000"; %% ?T("宙斯-眩晕释放")
get_const(attack_imp) -> "E53254"; %% ?T("炎魔-眩晕释放")
get_const(speed_up) -> "E21003"; %% ?T("技能-加速")
get_const(shield) -> "E52033"; %% ?T("技能-护盾")
get_const(attack_effect) -> "E52000"; %% ?T("被眩晕特效")
get_const(attack_kill) -> "E21004"; %% ?T("击杀特效")
get_const(news_kill) -> 6; %% ?T("全服击杀传闻条件（连续击杀数）")
get_const(_)->undefined.

get_group(Lev) when Lev >= 30 andalso Lev =< 39 -> 1;
get_group(Lev) when Lev >= 40 andalso Lev =< 49 -> 2;
get_group(Lev) when Lev >= 50 andalso Lev =< 59 -> 3;
get_group(Lev) when Lev >= 60 andalso Lev =< 69 -> 4;
get_group(Lev) when Lev >= 70 andalso Lev =< 79 -> 5;
get_group(Lev) when Lev >= 80 andalso Lev =< 100 -> 6;
get_group(_)->1.

group_data(1) -> 
	#{
		group => 1
		,min_lev => 30
		,max_lev => 39
		,name => ?T("星灵")
		,win_items => [{8,300}]
		,lose_items => [{8,240}]
		,draw_items => [{8,180}]
	};
group_data(2) -> 
	#{
		group => 2
		,min_lev => 40
		,max_lev => 49
		,name => ?T("月曜")
		,win_items => [{8,320}]
		,lose_items => [{8,260}]
		,draw_items => [{8,200}]
	};
group_data(3) -> 
	#{
		group => 3
		,min_lev => 50
		,max_lev => 59
		,name => ?T("神圣")
		,win_items => [{8,340}]
		,lose_items => [{8,280}]
		,draw_items => [{8,220}]
	};
group_data(4) -> 
	#{
		group => 4
		,min_lev => 60
		,max_lev => 69
		,name => ?T("天辉")
		,win_items => [{8,360}]
		,lose_items => [{8,300}]
		,draw_items => [{8,240}]
	};
group_data(5) -> 
	#{
		group => 5
		,min_lev => 70
		,max_lev => 79
		,name => ?T("夜魇")
		,win_items => [{8,380}]
		,lose_items => [{8,320}]
		,draw_items => [{8,260}]
	};
group_data(6) -> 
	#{
		group => 6
		,min_lev => 80
		,max_lev => 100
		,name => ?T("混沌")
		,win_items => [{8,400}]
		,lose_items => [{8,340}]
		,draw_items => [{8,280}]
	};
group_data(_Info)-> ?ERR("group_data_data_not_exist===>~w", [_Info]), undefined.

get_robot({1,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 1
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{900,950}]
		,lev_correction => [{1,4}]
		,a_robot_list => [30000,30001,30002,30003,30004,30005,30006,30007,30008,30009,30010,30011,30012,30013,30014,30015,30016,30017,30018,30019,30020,30021,30022,30023,30024,30025,30026,30027,30028,30029,30030]
		,b_robot_list => [30000,30001,30002,30003,30004,30005,30006,30007,30008,30009,30010,30011,30012,30013,30014,30015,30016,30017,30018,30019,30020,30021,30022,30023,30024,30025,30026,30027,30028,30029,30030]
	};
get_robot({1,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 1
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{850,900}]
		,lev_correction => [{1,4}]
		,a_robot_list => [30000,30001,30002,30003,30004,30005,30006,30007,30008,30009,30010,30011,30012,30013,30014,30015,30016,30017,30018,30019,30020,30021,30022,30023,30024,30025,30026,30027,30028,30029,30030]
		,b_robot_list => [30000,30001,30002,30003,30004,30005,30006,30007,30008,30009,30010,30011,30012,30013,30014,30015,30016,30017,30018,30019,30020,30021,30022,30023,30024,30025,30026,30027,30028,30029,30030]
	};
get_robot({2,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 2
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{900,950}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10050,10051,10052,10053,10054,10055,10056,10057,10058,10059,10060,10061,10062,10063,10064,10065,10066,10067,10068,10069,10070,10071,10072,10073,10074,10075,10076]
		,b_robot_list => [10050,10051,10052,10053,10054,10055,10056,10057,10058,10059,10060,10061,10062,10063,10064,10065,10066,10067,10068,10069,10070,10071,10072,10073,10074,10075,10076]
	};
get_robot({2,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 2
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{850,900}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10050,10051,10052,10053,10054,10055,10056,10057,10058,10059,10060,10061,10062,10063,10064,10065,10066,10067,10068,10069,10070,10071,10072,10073,10074,10075,10076]
		,b_robot_list => [10050,10051,10052,10053,10054,10055,10056,10057,10058,10059,10060,10061,10062,10063,10064,10065,10066,10067,10068,10069,10070,10071,10072,10073,10074,10075,10076]
	};
get_robot({3,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 3
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{900,950}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot({3,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 3
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{850,900}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot({4,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 4
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{900,950}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot({4,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 4
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{850,900}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot({5,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 5
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{900,950}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot({5,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 5
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{850,900}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot({6,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 6
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{900,950}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot({6,Power}) when Power >= 1 andalso Power =< 9999999 -> 	#{
		group => 6
		,min_power => 1
		,max_power => 9999999
		,attr_correction => [{850,900}]
		,lev_correction => [{1,4}]
		,a_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
		,b_robot_list => [10100,10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10113,10114,10115,10116,10117,10118,10119,10120,10121,10122,10123,10124,10125,10126,10127,10128,10129,10130,10131,10132,10133,10134]
	};
get_robot(_Info)-> ?ERR("get_robot_data_not_exist===>~w", [_Info]), undefined.

list_skill(2) ->   [4, 5, 6];
list_skill(1) ->   [1, 2, 3];
list_skill(_)->[].

get_skill(1) -> 
	#zs_war_skill_data{
		camp = 1
		,id = 1
		,name = ?T("雷罚")
		,cd = 150
		,loss = [{15,20}]
		,free = 10
		,effect = [{stop,6,500}]
	};
get_skill(2) -> 
	#zs_war_skill_data{
		camp = 1
		,id = 2
		,name = ?T("冲锋")
		,cd = 150
		,loss = [{15,20}]
		,free = 10
		,effect = [{upspeed,4}]
	};
get_skill(3) -> 
	#zs_war_skill_data{
		camp = 1
		,id = 3
		,name = ?T("神佑")
		,cd = 150
		,loss = [{15,20}]
		,free = 5
		,effect = [{def,3}]
	};
get_skill(4) -> 
	#zs_war_skill_data{
		camp = 2
		,id = 4
		,name = ?T("炎爆")
		,cd = 150
		,loss = [{15,20}]
		,free = 10
		,effect = [{stop,6,500}]
	};
get_skill(5) -> 
	#zs_war_skill_data{
		camp = 2
		,id = 5
		,name = ?T("冲锋")
		,cd = 150
		,loss = [{15,20}]
		,free = 10
		,effect = [{upspeed,4}]
	};
get_skill(6) -> 
	#zs_war_skill_data{
		camp = 2
		,id = 6
		,name = ?T("炎盾")
		,cd = 150
		,loss = [{15,20}]
		,free = 5
		,effect = [{def,3}]
	};
get_skill(_Info)-> ?ERR("get_skill_data_not_exist===>~w", [_Info]), undefined.

get_score({1, 1}) -> 15;
get_score({1, 2}) -> 8;
get_score({1, 3}) -> 12;
get_score({1, 4}) -> 10;
get_score({2, 1}) -> 15;
get_score({2, 2}) -> 8;
get_score({2, 3}) -> 12;
get_score({2, 4}) -> 10;
get_score({3, 1}) -> 15;
get_score({3, 2}) -> 8;
get_score({3, 3}) -> 12;
get_score({3, 4}) -> 10;
get_score({4, 1}) -> 15;
get_score({4, 2}) -> 8;
get_score({4, 3}) -> 12;
get_score({4, 4}) -> 10;
get_score({5, 1}) -> 15;
get_score({5, 2}) -> 8;
get_score({5, 3}) -> 12;
get_score({5, 4}) -> 10;
get_score({6, 1}) -> 15;
get_score({6, 2}) -> 8;
get_score({6, 3}) -> 12;
get_score({6, 4}) -> 10;
get_score(_)->0.

combat_hurt({1, 1}) -> 12;
combat_hurt({1, 2}) -> 8;
combat_hurt({1, 3}) -> 10;
combat_hurt({1, 4}) -> 20;
combat_hurt({2, 1}) -> 12;
combat_hurt({2, 2}) -> 8;
combat_hurt({2, 3}) -> 10;
combat_hurt({2, 4}) -> 20;
combat_hurt({3, 1}) -> 12;
combat_hurt({3, 2}) -> 8;
combat_hurt({3, 3}) -> 10;
combat_hurt({3, 4}) -> 20;
combat_hurt({4, 1}) -> 12;
combat_hurt({4, 2}) -> 8;
combat_hurt({4, 3}) -> 10;
combat_hurt({4, 4}) -> 20;
combat_hurt({5, 1}) -> 12;
combat_hurt({5, 2}) -> 8;
combat_hurt({5, 3}) -> 10;
combat_hurt({5, 4}) -> 20;
combat_hurt({6, 1}) -> 12;
combat_hurt({6, 2}) -> 8;
combat_hurt({6, 3}) -> 10;
combat_hurt({6, 4}) -> 20;
combat_hurt(_)->0.

combat_items1({1, 1}) -> [{8,20},{2,4000}];
combat_items1({1, 2}) -> [{8,20},{2,4000}];
combat_items1({1, 3}) -> [{8,20},{2,4000}];
combat_items1({2, 1}) -> [{8,20},{2,4000}];
combat_items1({2, 2}) -> [{8,20},{2,4000}];
combat_items1({2, 3}) -> [{8,20},{2,4000}];
combat_items1({3, 1}) -> [{8,20},{2,4000}];
combat_items1({3, 2}) -> [{8,20},{2,4000}];
combat_items1({3, 3}) -> [{8,20},{2,4000}];
combat_items1({4, 1}) -> [{8,20},{2,4000}];
combat_items1({4, 2}) -> [{8,20},{2,4000}];
combat_items1({4, 3}) -> [{8,20},{2,4000}];
combat_items1({5, 1}) -> [{8,20},{2,4000}];
combat_items1({5, 2}) -> [{8,20},{2,4000}];
combat_items1({5, 3}) -> [{8,20},{2,4000}];
combat_items1({6, 1}) -> [{8,20},{2,4000}];
combat_items1({6, 2}) -> [{8,20},{2,4000}];
combat_items1({6, 3}) -> [{8,20},{2,4000}];
combat_items1(_)->[].

combat_items2({1, 1}) -> [{2,4000}];
combat_items2({1, 2}) -> [{2,4000}];
combat_items2({1, 3}) -> [{2,4000}];
combat_items2({2, 1}) -> [{2,4000}];
combat_items2({2, 2}) -> [{2,4000}];
combat_items2({2, 3}) -> [{2,4000}];
combat_items2({3, 1}) -> [{2,4000}];
combat_items2({3, 2}) -> [{2,4000}];
combat_items2({3, 3}) -> [{2,4000}];
combat_items2({4, 1}) -> [{2,4000}];
combat_items2({4, 2}) -> [{2,4000}];
combat_items2({4, 3}) -> [{2,4000}];
combat_items2({5, 1}) -> [{2,4000}];
combat_items2({5, 2}) -> [{2,4000}];
combat_items2({5, 3}) -> [{2,4000}];
combat_items2({6, 1}) -> [{2,4000}];
combat_items2({6, 2}) -> [{2,4000}];
combat_items2({6, 3}) -> [{2,4000}];
combat_items2(_)->[].

cont_win_score({1,1,Win}) when Win >= 2 andalso Win =< 2 -> 2;
cont_win_score({1,1,Win}) when Win >= 3 andalso Win =< 3 -> 3;
cont_win_score({1,1,Win}) when Win >= 4 andalso Win =< 4 -> 4;
cont_win_score({1,1,Win}) when Win >= 5 andalso Win =< 99 -> 5;
cont_win_score({1,2,Win}) when Win >= 3 andalso Win =< 99 -> 5;
cont_win_score({2,1,Win}) when Win >= 2 andalso Win =< 2 -> 2;
cont_win_score({2,1,Win}) when Win >= 3 andalso Win =< 3 -> 3;
cont_win_score({2,1,Win}) when Win >= 4 andalso Win =< 4 -> 4;
cont_win_score({2,1,Win}) when Win >= 5 andalso Win =< 99 -> 5;
cont_win_score({2,2,Win}) when Win >= 3 andalso Win =< 99 -> 5;
cont_win_score({3,1,Win}) when Win >= 2 andalso Win =< 2 -> 2;
cont_win_score({3,1,Win}) when Win >= 3 andalso Win =< 3 -> 3;
cont_win_score({3,1,Win}) when Win >= 4 andalso Win =< 4 -> 4;
cont_win_score({3,1,Win}) when Win >= 5 andalso Win =< 99 -> 5;
cont_win_score({3,2,Win}) when Win >= 3 andalso Win =< 99 -> 5;
cont_win_score({4,1,Win}) when Win >= 2 andalso Win =< 2 -> 2;
cont_win_score({4,1,Win}) when Win >= 3 andalso Win =< 3 -> 3;
cont_win_score({4,1,Win}) when Win >= 4 andalso Win =< 4 -> 4;
cont_win_score({4,1,Win}) when Win >= 5 andalso Win =< 99 -> 5;
cont_win_score({4,2,Win}) when Win >= 3 andalso Win =< 99 -> 5;
cont_win_score({5,1,Win}) when Win >= 2 andalso Win =< 2 -> 2;
cont_win_score({5,1,Win}) when Win >= 3 andalso Win =< 3 -> 3;
cont_win_score({5,1,Win}) when Win >= 4 andalso Win =< 4 -> 4;
cont_win_score({5,1,Win}) when Win >= 5 andalso Win =< 99 -> 5;
cont_win_score({5,2,Win}) when Win >= 3 andalso Win =< 99 -> 5;
cont_win_score({6,1,Win}) when Win >= 2 andalso Win =< 2 -> 2;
cont_win_score({6,1,Win}) when Win >= 3 andalso Win =< 3 -> 3;
cont_win_score({6,1,Win}) when Win >= 4 andalso Win =< 4 -> 4;
cont_win_score({6,1,Win}) when Win >= 5 andalso Win =< 99 -> 5;
cont_win_score({6,2,Win}) when Win >= 3 andalso Win =< 99 -> 5;
cont_win_score(_)->0.

cont_win_notice({1,1,Win}) when Win >= 2 andalso Win =< 2 -> 	#{
		group => 1
		,type => 1
		,min_win => 2
		,max_win => 2
		,score => 2
		,notice_type => 2
	};
cont_win_notice({1,1,Win}) when Win >= 3 andalso Win =< 3 -> 	#{
		group => 1
		,type => 1
		,min_win => 3
		,max_win => 3
		,score => 3
		,notice_type => 3
		,msg1 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人")
	};
cont_win_notice({1,1,Win}) when Win >= 4 andalso Win =< 4 -> 	#{
		group => 1
		,type => 1
		,min_win => 4
		,max_win => 4
		,score => 4
		,notice_type => 4
		,msg1 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人")
	};
cont_win_notice({1,1,Win}) when Win >= 5 andalso Win =< 99 -> 	#{
		group => 1
		,type => 1
		,min_win => 5
		,max_win => 99
		,score => 5
		,notice_type => 5
		,msg1 => ?T("~ts阵营的~ts已连续击杀了~ts人，额外获得~ts荣誉积分！犹如战神附体！")
		,msg2 => ?T("~ts阵营的~ts已连续击杀了~ts人，犹如战神附体！")
	};
cont_win_notice({1,2,Win}) when Win >= 3 andalso Win =< 99 -> 	#{
		group => 1
		,type => 2
		,min_win => 3
		,max_win => 99
		,score => 5
		,notice_type => 6
		,msg1 => ?T("~ts阵营的~ts成功终结了~ts，额外获得~ts荣誉积分！")
		,msg2 => ?T("~ts阵营的~ts成功终结了~ts")
	};
cont_win_notice({2,1,Win}) when Win >= 2 andalso Win =< 2 -> 	#{
		group => 2
		,type => 1
		,min_win => 2
		,max_win => 2
		,score => 2
		,notice_type => 2
	};
cont_win_notice({2,1,Win}) when Win >= 3 andalso Win =< 3 -> 	#{
		group => 2
		,type => 1
		,min_win => 3
		,max_win => 3
		,score => 3
		,notice_type => 3
		,msg1 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人")
	};
cont_win_notice({2,1,Win}) when Win >= 4 andalso Win =< 4 -> 	#{
		group => 2
		,type => 1
		,min_win => 4
		,max_win => 4
		,score => 4
		,notice_type => 4
		,msg1 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人")
	};
cont_win_notice({2,1,Win}) when Win >= 5 andalso Win =< 99 -> 	#{
		group => 2
		,type => 1
		,min_win => 5
		,max_win => 99
		,score => 5
		,notice_type => 5
		,msg1 => ?T("~ts阵营的~ts已连续击杀了~ts人，额外获得~ts荣誉积分！犹如战神附体！")
		,msg2 => ?T("~ts阵营的~ts已连续击杀了~ts人，犹如战神附体！")
	};
cont_win_notice({2,2,Win}) when Win >= 3 andalso Win =< 99 -> 	#{
		group => 2
		,type => 2
		,min_win => 3
		,max_win => 99
		,score => 5
		,notice_type => 6
		,msg1 => ?T("~ts阵营的~ts成功终结了~ts，额外获得~ts荣誉积分！")
		,msg2 => ?T("~ts阵营的~ts成功终结了~ts")
	};
cont_win_notice({3,1,Win}) when Win >= 2 andalso Win =< 2 -> 	#{
		group => 3
		,type => 1
		,min_win => 2
		,max_win => 2
		,score => 2
		,notice_type => 2
	};
cont_win_notice({3,1,Win}) when Win >= 3 andalso Win =< 3 -> 	#{
		group => 3
		,type => 1
		,min_win => 3
		,max_win => 3
		,score => 3
		,notice_type => 3
		,msg1 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人")
	};
cont_win_notice({3,1,Win}) when Win >= 4 andalso Win =< 4 -> 	#{
		group => 3
		,type => 1
		,min_win => 4
		,max_win => 4
		,score => 4
		,notice_type => 4
		,msg1 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人")
	};
cont_win_notice({3,1,Win}) when Win >= 5 andalso Win =< 99 -> 	#{
		group => 3
		,type => 1
		,min_win => 5
		,max_win => 99
		,score => 5
		,notice_type => 5
		,msg1 => ?T("~ts阵营的~ts已连续击杀了~ts人，额外获得~ts荣誉积分！犹如战神附体！")
		,msg2 => ?T("~ts阵营的~ts已连续击杀了~ts人，犹如战神附体！")
	};
cont_win_notice({3,2,Win}) when Win >= 3 andalso Win =< 99 -> 	#{
		group => 3
		,type => 2
		,min_win => 3
		,max_win => 99
		,score => 5
		,notice_type => 6
		,msg1 => ?T("~ts阵营的~ts成功终结了~ts，额外获得~ts荣誉积分！")
		,msg2 => ?T("~ts阵营的~ts成功终结了~ts")
	};
cont_win_notice({4,1,Win}) when Win >= 2 andalso Win =< 2 -> 	#{
		group => 4
		,type => 1
		,min_win => 2
		,max_win => 2
		,score => 2
		,notice_type => 2
	};
cont_win_notice({4,1,Win}) when Win >= 3 andalso Win =< 3 -> 	#{
		group => 4
		,type => 1
		,min_win => 3
		,max_win => 3
		,score => 3
		,notice_type => 3
		,msg1 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人")
	};
cont_win_notice({4,1,Win}) when Win >= 4 andalso Win =< 4 -> 	#{
		group => 4
		,type => 1
		,min_win => 4
		,max_win => 4
		,score => 4
		,notice_type => 4
		,msg1 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人")
	};
cont_win_notice({4,1,Win}) when Win >= 5 andalso Win =< 99 -> 	#{
		group => 4
		,type => 1
		,min_win => 5
		,max_win => 99
		,score => 5
		,notice_type => 5
		,msg1 => ?T("~ts阵营的~ts已连续击杀了~ts人，额外获得~ts荣誉积分！犹如战神附体！")
		,msg2 => ?T("~ts阵营的~ts已连续击杀了~ts人，犹如战神附体！")
	};
cont_win_notice({4,2,Win}) when Win >= 3 andalso Win =< 99 -> 	#{
		group => 4
		,type => 2
		,min_win => 3
		,max_win => 99
		,score => 5
		,notice_type => 6
		,msg1 => ?T("~ts阵营的~ts成功终结了~ts，额外获得~ts荣誉积分！")
		,msg2 => ?T("~ts阵营的~ts成功终结了~ts")
	};
cont_win_notice({5,1,Win}) when Win >= 2 andalso Win =< 2 -> 	#{
		group => 5
		,type => 1
		,min_win => 2
		,max_win => 2
		,score => 2
		,notice_type => 2
	};
cont_win_notice({5,1,Win}) when Win >= 3 andalso Win =< 3 -> 	#{
		group => 5
		,type => 1
		,min_win => 3
		,max_win => 3
		,score => 3
		,notice_type => 3
		,msg1 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人")
	};
cont_win_notice({5,1,Win}) when Win >= 4 andalso Win =< 4 -> 	#{
		group => 5
		,type => 1
		,min_win => 4
		,max_win => 4
		,score => 4
		,notice_type => 4
		,msg1 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人")
	};
cont_win_notice({5,1,Win}) when Win >= 5 andalso Win =< 99 -> 	#{
		group => 5
		,type => 1
		,min_win => 5
		,max_win => 99
		,score => 5
		,notice_type => 5
		,msg1 => ?T("~ts阵营的~ts已连续击杀了~ts人，额外获得~ts荣誉积分！犹如战神附体！")
		,msg2 => ?T("~ts阵营的~ts已连续击杀了~ts人，犹如战神附体！")
	};
cont_win_notice({5,2,Win}) when Win >= 3 andalso Win =< 99 -> 	#{
		group => 5
		,type => 2
		,min_win => 3
		,max_win => 99
		,score => 5
		,notice_type => 6
		,msg1 => ?T("~ts阵营的~ts成功终结了~ts，额外获得~ts荣誉积分！")
		,msg2 => ?T("~ts阵营的~ts成功终结了~ts")
	};
cont_win_notice({6,1,Win}) when Win >= 2 andalso Win =< 2 -> 	#{
		group => 6
		,type => 1
		,min_win => 2
		,max_win => 2
		,score => 2
		,notice_type => 2
	};
cont_win_notice({6,1,Win}) when Win >= 3 andalso Win =< 3 -> 	#{
		group => 6
		,type => 1
		,min_win => 3
		,max_win => 3
		,score => 3
		,notice_type => 3
		,msg1 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("快来阻止他！~ts阵营的~ts已击杀~ts人")
	};
cont_win_notice({6,1,Win}) when Win >= 4 andalso Win =< 4 -> 	#{
		group => 6
		,type => 1
		,min_win => 4
		,max_win => 4
		,score => 4
		,notice_type => 4
		,msg1 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人，额外获得~ts荣誉积分！")
		,msg2 => ?T("已经没有谁能阻挡他前进了吗？！~ts阵营的~ts竟连续击杀~ts人")
	};
cont_win_notice({6,1,Win}) when Win >= 5 andalso Win =< 99 -> 	#{
		group => 6
		,type => 1
		,min_win => 5
		,max_win => 99
		,score => 5
		,notice_type => 5
		,msg1 => ?T("~ts阵营的~ts已连续击杀了~ts人，额外获得~ts荣誉积分！犹如战神附体！")
		,msg2 => ?T("~ts阵营的~ts已连续击杀了~ts人，犹如战神附体！")
	};
cont_win_notice({6,2,Win}) when Win >= 3 andalso Win =< 99 -> 	#{
		group => 6
		,type => 2
		,min_win => 3
		,max_win => 99
		,score => 5
		,notice_type => 6
		,msg1 => ?T("~ts阵营的~ts成功终结了~ts，额外获得~ts荣誉积分！")
		,msg2 => ?T("~ts阵营的~ts成功终结了~ts")
	};
cont_win_notice(_)->undefined.

buff_effect({1,1,Num}) when Num >= 3 andalso Num =< 5 -> 1;
buff_effect({1,1,Num}) when Num >= 6 andalso Num =< 99 -> 1;
buff_effect({1,2,Num}) when Num >= 3 andalso Num =< 3 -> 2;
buff_effect({1,2,Num}) when Num >= 4 andalso Num =< 4 -> 2;
buff_effect({1,2,Num}) when Num >= 5 andalso Num =< 5 -> 2;
buff_effect({1,2,Num}) when Num >= 6 andalso Num =< 99 -> 2;
buff_effect({2,1,Num}) when Num >= 3 andalso Num =< 5 -> 1;
buff_effect({2,1,Num}) when Num >= 6 andalso Num =< 99 -> 1;
buff_effect({2,2,Num}) when Num >= 3 andalso Num =< 3 -> 2;
buff_effect({2,2,Num}) when Num >= 4 andalso Num =< 4 -> 2;
buff_effect({2,2,Num}) when Num >= 5 andalso Num =< 5 -> 2;
buff_effect({2,2,Num}) when Num >= 6 andalso Num =< 99 -> 2;
buff_effect({3,1,Num}) when Num >= 3 andalso Num =< 5 -> 1;
buff_effect({3,1,Num}) when Num >= 6 andalso Num =< 99 -> 1;
buff_effect({3,2,Num}) when Num >= 3 andalso Num =< 3 -> 2;
buff_effect({3,2,Num}) when Num >= 4 andalso Num =< 4 -> 2;
buff_effect({3,2,Num}) when Num >= 5 andalso Num =< 5 -> 2;
buff_effect({3,2,Num}) when Num >= 6 andalso Num =< 99 -> 2;
buff_effect({4,1,Num}) when Num >= 3 andalso Num =< 5 -> 1;
buff_effect({4,1,Num}) when Num >= 6 andalso Num =< 99 -> 1;
buff_effect({4,2,Num}) when Num >= 3 andalso Num =< 3 -> 2;
buff_effect({4,2,Num}) when Num >= 4 andalso Num =< 4 -> 2;
buff_effect({4,2,Num}) when Num >= 5 andalso Num =< 5 -> 2;
buff_effect({4,2,Num}) when Num >= 6 andalso Num =< 99 -> 2;
buff_effect({5,1,Num}) when Num >= 3 andalso Num =< 5 -> 1;
buff_effect({5,1,Num}) when Num >= 6 andalso Num =< 99 -> 1;
buff_effect({5,2,Num}) when Num >= 3 andalso Num =< 3 -> 2;
buff_effect({5,2,Num}) when Num >= 4 andalso Num =< 4 -> 2;
buff_effect({5,2,Num}) when Num >= 5 andalso Num =< 5 -> 2;
buff_effect({5,2,Num}) when Num >= 6 andalso Num =< 99 -> 2;
buff_effect({6,1,Num}) when Num >= 3 andalso Num =< 5 -> 1;
buff_effect({6,1,Num}) when Num >= 6 andalso Num =< 99 -> 1;
buff_effect({6,2,Num}) when Num >= 3 andalso Num =< 3 -> 2;
buff_effect({6,2,Num}) when Num >= 4 andalso Num =< 4 -> 2;
buff_effect({6,2,Num}) when Num >= 5 andalso Num =< 5 -> 2;
buff_effect({6,2,Num}) when Num >= 6 andalso Num =< 99 -> 2;
buff_effect(_)->0.

buff_hurt({1,1,Num}) when Num >= 3 andalso Num =< 5 -> 0;
buff_hurt({1,1,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({1,2,Num}) when Num >= 3 andalso Num =< 3 -> 0;
buff_hurt({1,2,Num}) when Num >= 4 andalso Num =< 4 -> 0;
buff_hurt({1,2,Num}) when Num >= 5 andalso Num =< 5 -> 0;
buff_hurt({1,2,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({2,1,Num}) when Num >= 3 andalso Num =< 5 -> 0;
buff_hurt({2,1,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({2,2,Num}) when Num >= 3 andalso Num =< 3 -> 0;
buff_hurt({2,2,Num}) when Num >= 4 andalso Num =< 4 -> 0;
buff_hurt({2,2,Num}) when Num >= 5 andalso Num =< 5 -> 0;
buff_hurt({2,2,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({3,1,Num}) when Num >= 3 andalso Num =< 5 -> 0;
buff_hurt({3,1,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({3,2,Num}) when Num >= 3 andalso Num =< 3 -> 0;
buff_hurt({3,2,Num}) when Num >= 4 andalso Num =< 4 -> 0;
buff_hurt({3,2,Num}) when Num >= 5 andalso Num =< 5 -> 0;
buff_hurt({3,2,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({4,1,Num}) when Num >= 3 andalso Num =< 5 -> 0;
buff_hurt({4,1,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({4,2,Num}) when Num >= 3 andalso Num =< 3 -> 0;
buff_hurt({4,2,Num}) when Num >= 4 andalso Num =< 4 -> 0;
buff_hurt({4,2,Num}) when Num >= 5 andalso Num =< 5 -> 0;
buff_hurt({4,2,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({5,1,Num}) when Num >= 3 andalso Num =< 5 -> 0;
buff_hurt({5,1,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({5,2,Num}) when Num >= 3 andalso Num =< 3 -> 0;
buff_hurt({5,2,Num}) when Num >= 4 andalso Num =< 4 -> 0;
buff_hurt({5,2,Num}) when Num >= 5 andalso Num =< 5 -> 0;
buff_hurt({5,2,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({6,1,Num}) when Num >= 3 andalso Num =< 5 -> 0;
buff_hurt({6,1,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt({6,2,Num}) when Num >= 3 andalso Num =< 3 -> 0;
buff_hurt({6,2,Num}) when Num >= 4 andalso Num =< 4 -> 0;
buff_hurt({6,2,Num}) when Num >= 5 andalso Num =< 5 -> 0;
buff_hurt({6,2,Num}) when Num >= 6 andalso Num =< 99 -> 0;
buff_hurt(_)->0.

buff_attr({1,2,Num}) when Num >= 3 andalso Num =< 3 -> [{hp_max_per, 100},{atk_per, 50},{def_per, 50},{speed_per, 50}];
buff_attr({1,2,Num}) when Num >= 4 andalso Num =< 4 -> [{hp_max_per, 200},{atk_per, 100},{def_per, 100},{speed_per, 100}];
buff_attr({1,2,Num}) when Num >= 5 andalso Num =< 5 -> [{hp_max_per, 300},{atk_per, 150},{def_per, 150},{speed_per, 150}];
buff_attr({1,2,Num}) when Num >= 6 andalso Num =< 99 -> [{hp_max_per, 400},{atk_per, 200},{def_per, 200},{speed_per, 200}];
buff_attr({2,2,Num}) when Num >= 3 andalso Num =< 3 -> [{hp_max_per, 100},{atk_per, 50},{def_per, 50},{speed_per, 50}];
buff_attr({2,2,Num}) when Num >= 4 andalso Num =< 4 -> [{hp_max_per, 200},{atk_per, 100},{def_per, 100},{speed_per, 100}];
buff_attr({2,2,Num}) when Num >= 5 andalso Num =< 5 -> [{hp_max_per, 300},{atk_per, 150},{def_per, 150},{speed_per, 150}];
buff_attr({2,2,Num}) when Num >= 6 andalso Num =< 99 -> [{hp_max_per, 400},{atk_per, 200},{def_per, 200},{speed_per, 200}];
buff_attr({3,2,Num}) when Num >= 3 andalso Num =< 3 -> [{hp_max_per, 100},{atk_per, 50},{def_per, 50},{speed_per, 50}];
buff_attr({3,2,Num}) when Num >= 4 andalso Num =< 4 -> [{hp_max_per, 200},{atk_per, 100},{def_per, 100},{speed_per, 100}];
buff_attr({3,2,Num}) when Num >= 5 andalso Num =< 5 -> [{hp_max_per, 300},{atk_per, 150},{def_per, 150},{speed_per, 150}];
buff_attr({3,2,Num}) when Num >= 6 andalso Num =< 99 -> [{hp_max_per, 400},{atk_per, 200},{def_per, 200},{speed_per, 200}];
buff_attr({4,2,Num}) when Num >= 3 andalso Num =< 3 -> [{hp_max_per, 100},{atk_per, 50},{def_per, 50},{speed_per, 50}];
buff_attr({4,2,Num}) when Num >= 4 andalso Num =< 4 -> [{hp_max_per, 200},{atk_per, 100},{def_per, 100},{speed_per, 100}];
buff_attr({4,2,Num}) when Num >= 5 andalso Num =< 5 -> [{hp_max_per, 300},{atk_per, 150},{def_per, 150},{speed_per, 150}];
buff_attr({4,2,Num}) when Num >= 6 andalso Num =< 99 -> [{hp_max_per, 400},{atk_per, 200},{def_per, 200},{speed_per, 200}];
buff_attr({5,2,Num}) when Num >= 3 andalso Num =< 3 -> [{hp_max_per, 100},{atk_per, 50},{def_per, 50},{speed_per, 50}];
buff_attr({5,2,Num}) when Num >= 4 andalso Num =< 4 -> [{hp_max_per, 200},{atk_per, 100},{def_per, 100},{speed_per, 100}];
buff_attr({5,2,Num}) when Num >= 5 andalso Num =< 5 -> [{hp_max_per, 300},{atk_per, 150},{def_per, 150},{speed_per, 150}];
buff_attr({5,2,Num}) when Num >= 6 andalso Num =< 99 -> [{hp_max_per, 400},{atk_per, 200},{def_per, 200},{speed_per, 200}];
buff_attr({6,2,Num}) when Num >= 3 andalso Num =< 3 -> [{hp_max_per, 100},{atk_per, 50},{def_per, 50},{speed_per, 50}];
buff_attr({6,2,Num}) when Num >= 4 andalso Num =< 4 -> [{hp_max_per, 200},{atk_per, 100},{def_per, 100},{speed_per, 100}];
buff_attr({6,2,Num}) when Num >= 5 andalso Num =< 5 -> [{hp_max_per, 300},{atk_per, 150},{def_per, 150},{speed_per, 150}];
buff_attr({6,2,Num}) when Num >= 6 andalso Num =< 99 -> [{hp_max_per, 400},{atk_per, 200},{def_per, 200},{speed_per, 200}];
buff_attr(_)->[].

buff_msg({1,2,Num}) when Num >= 3 andalso Num =< 3 -> ?T("你的英雄奋勇一击属性加成");
buff_msg({1,2,Num}) when Num >= 4 andalso Num =< 4 -> ?T("你的英雄孤注一掷属性加成");
buff_msg({1,2,Num}) when Num >= 5 andalso Num =< 5 -> ?T("你的英雄破釜沉舟属性加成");
buff_msg({1,2,Num}) when Num >= 6 andalso Num =< 99 -> ?T("你的英雄背水一战属性加成");
buff_msg({2,2,Num}) when Num >= 3 andalso Num =< 3 -> ?T("你的英雄奋勇一击属性加成");
buff_msg({2,2,Num}) when Num >= 4 andalso Num =< 4 -> ?T("你的英雄孤注一掷属性加成");
buff_msg({2,2,Num}) when Num >= 5 andalso Num =< 5 -> ?T("你的英雄破釜沉舟属性加成");
buff_msg({2,2,Num}) when Num >= 6 andalso Num =< 99 -> ?T("你的英雄背水一战属性加成");
buff_msg({3,2,Num}) when Num >= 3 andalso Num =< 3 -> ?T("你的英雄奋勇一击属性加成");
buff_msg({3,2,Num}) when Num >= 4 andalso Num =< 4 -> ?T("你的英雄孤注一掷属性加成");
buff_msg({3,2,Num}) when Num >= 5 andalso Num =< 5 -> ?T("你的英雄破釜沉舟属性加成");
buff_msg({3,2,Num}) when Num >= 6 andalso Num =< 99 -> ?T("你的英雄背水一战属性加成");
buff_msg({4,2,Num}) when Num >= 3 andalso Num =< 3 -> ?T("你的英雄奋勇一击属性加成");
buff_msg({4,2,Num}) when Num >= 4 andalso Num =< 4 -> ?T("你的英雄孤注一掷属性加成");
buff_msg({4,2,Num}) when Num >= 5 andalso Num =< 5 -> ?T("你的英雄破釜沉舟属性加成");
buff_msg({4,2,Num}) when Num >= 6 andalso Num =< 99 -> ?T("你的英雄背水一战属性加成");
buff_msg({5,2,Num}) when Num >= 3 andalso Num =< 3 -> ?T("你的英雄奋勇一击属性加成");
buff_msg({5,2,Num}) when Num >= 4 andalso Num =< 4 -> ?T("你的英雄孤注一掷属性加成");
buff_msg({5,2,Num}) when Num >= 5 andalso Num =< 5 -> ?T("你的英雄破釜沉舟属性加成");
buff_msg({5,2,Num}) when Num >= 6 andalso Num =< 99 -> ?T("你的英雄背水一战属性加成");
buff_msg({6,2,Num}) when Num >= 3 andalso Num =< 3 -> ?T("你的英雄奋勇一击属性加成");
buff_msg({6,2,Num}) when Num >= 4 andalso Num =< 4 -> ?T("你的英雄孤注一掷属性加成");
buff_msg({6,2,Num}) when Num >= 5 andalso Num =< 5 -> ?T("你的英雄破釜沉舟属性加成");
buff_msg({6,2,Num}) when Num >= 6 andalso Num =< 99 -> ?T("你的英雄背水一战属性加成");
buff_msg(_)->undefined.

rank_items({1,Rank}) when Rank >= 21 andalso Rank =< 32 -> 	#{
		group => 1
		,min => 21
		,max => 32
		,ratio => 0
		,items => [{8,300},{2,10000}]
	};
rank_items({1,Rank}) when Rank >= 11 andalso Rank =< 20 -> 	#{
		group => 1
		,min => 11
		,max => 20
		,ratio => 0
		,items => [{8,350},{2,20000}]
	};
rank_items({1,Rank}) when Rank >= 4 andalso Rank =< 10 -> 	#{
		group => 1
		,min => 4
		,max => 10
		,ratio => 0
		,items => [{8,400},{2,30000}]
	};
rank_items({1,Rank}) when Rank >= 3 andalso Rank =< 3 -> 	#{
		group => 1
		,min => 3
		,max => 3
		,ratio => 0
		,items => [{50601,1},{8,500},{2,40000}]
	};
rank_items({1,Rank}) when Rank >= 2 andalso Rank =< 2 -> 	#{
		group => 1
		,min => 2
		,max => 2
		,ratio => 0
		,items => [{50602,1},{8,600},{2,50000}]
	};
rank_items({1,Rank}) when Rank >= 1 andalso Rank =< 1 -> 	#{
		group => 1
		,min => 1
		,max => 1
		,ratio => 0
		,items => [{50603,1},{8,800},{2,66666}]
	};
rank_items({2,Rank}) when Rank >= 21 andalso Rank =< 32 -> 	#{
		group => 2
		,min => 21
		,max => 32
		,ratio => 0
		,items => [{8,300},{2,10000}]
	};
rank_items({2,Rank}) when Rank >= 11 andalso Rank =< 20 -> 	#{
		group => 2
		,min => 11
		,max => 20
		,ratio => 0
		,items => [{8,350},{2,20000}]
	};
rank_items({2,Rank}) when Rank >= 4 andalso Rank =< 10 -> 	#{
		group => 2
		,min => 4
		,max => 10
		,ratio => 0
		,items => [{8,400},{2,30000}]
	};
rank_items({2,Rank}) when Rank >= 3 andalso Rank =< 3 -> 	#{
		group => 2
		,min => 3
		,max => 3
		,ratio => 0
		,items => [{50601,1},{8,500},{2,40000}]
	};
rank_items({2,Rank}) when Rank >= 2 andalso Rank =< 2 -> 	#{
		group => 2
		,min => 2
		,max => 2
		,ratio => 0
		,items => [{50602,1},{8,600},{2,50000}]
	};
rank_items({2,Rank}) when Rank >= 1 andalso Rank =< 1 -> 	#{
		group => 2
		,min => 1
		,max => 1
		,ratio => 0
		,items => [{50603,1},{8,800},{2,66666}]
	};
rank_items({3,Rank}) when Rank >= 21 andalso Rank =< 32 -> 	#{
		group => 3
		,min => 21
		,max => 32
		,ratio => 0
		,items => [{8,300},{2,10000}]
	};
rank_items({3,Rank}) when Rank >= 11 andalso Rank =< 20 -> 	#{
		group => 3
		,min => 11
		,max => 20
		,ratio => 0
		,items => [{8,350},{2,20000}]
	};
rank_items({3,Rank}) when Rank >= 4 andalso Rank =< 10 -> 	#{
		group => 3
		,min => 4
		,max => 10
		,ratio => 0
		,items => [{8,400},{2,30000}]
	};
rank_items({3,Rank}) when Rank >= 3 andalso Rank =< 3 -> 	#{
		group => 3
		,min => 3
		,max => 3
		,ratio => 0
		,items => [{50601,1},{8,500},{2,40000}]
	};
rank_items({3,Rank}) when Rank >= 2 andalso Rank =< 2 -> 	#{
		group => 3
		,min => 2
		,max => 2
		,ratio => 0
		,items => [{50602,1},{8,600},{2,50000}]
	};
rank_items({3,Rank}) when Rank >= 1 andalso Rank =< 1 -> 	#{
		group => 3
		,min => 1
		,max => 1
		,ratio => 0
		,items => [{50603,1},{8,800},{2,66666}]
	};
rank_items({4,Rank}) when Rank >= 21 andalso Rank =< 32 -> 	#{
		group => 4
		,min => 21
		,max => 32
		,ratio => 0
		,items => [{8,300},{2,10000}]
	};
rank_items({4,Rank}) when Rank >= 11 andalso Rank =< 20 -> 	#{
		group => 4
		,min => 11
		,max => 20
		,ratio => 0
		,items => [{8,350},{2,20000}]
	};
rank_items({4,Rank}) when Rank >= 4 andalso Rank =< 10 -> 	#{
		group => 4
		,min => 4
		,max => 10
		,ratio => 0
		,items => [{8,400},{2,30000}]
	};
rank_items({4,Rank}) when Rank >= 3 andalso Rank =< 3 -> 	#{
		group => 4
		,min => 3
		,max => 3
		,ratio => 0
		,items => [{50601,1},{8,500},{2,40000}]
	};
rank_items({4,Rank}) when Rank >= 2 andalso Rank =< 2 -> 	#{
		group => 4
		,min => 2
		,max => 2
		,ratio => 0
		,items => [{50602,1},{8,600},{2,50000}]
	};
rank_items({4,Rank}) when Rank >= 1 andalso Rank =< 1 -> 	#{
		group => 4
		,min => 1
		,max => 1
		,ratio => 0
		,items => [{50603,1},{8,800},{2,66666}]
	};
rank_items({5,Rank}) when Rank >= 21 andalso Rank =< 32 -> 	#{
		group => 5
		,min => 21
		,max => 32
		,ratio => 0
		,items => [{8,300},{2,10000}]
	};
rank_items({5,Rank}) when Rank >= 11 andalso Rank =< 20 -> 	#{
		group => 5
		,min => 11
		,max => 20
		,ratio => 0
		,items => [{8,350},{2,20000}]
	};
rank_items({5,Rank}) when Rank >= 4 andalso Rank =< 10 -> 	#{
		group => 5
		,min => 4
		,max => 10
		,ratio => 0
		,items => [{8,400},{2,30000}]
	};
rank_items({5,Rank}) when Rank >= 3 andalso Rank =< 3 -> 	#{
		group => 5
		,min => 3
		,max => 3
		,ratio => 0
		,items => [{50601,1},{8,500},{2,40000}]
	};
rank_items({5,Rank}) when Rank >= 2 andalso Rank =< 2 -> 	#{
		group => 5
		,min => 2
		,max => 2
		,ratio => 0
		,items => [{50602,1},{8,600},{2,50000}]
	};
rank_items({5,Rank}) when Rank >= 1 andalso Rank =< 1 -> 	#{
		group => 5
		,min => 1
		,max => 1
		,ratio => 0
		,items => [{50603,1},{8,800},{2,66666}]
	};
rank_items({6,Rank}) when Rank >= 21 andalso Rank =< 32 -> 	#{
		group => 6
		,min => 21
		,max => 32
		,ratio => 0
		,items => [{8,300},{2,10000}]
	};
rank_items({6,Rank}) when Rank >= 11 andalso Rank =< 20 -> 	#{
		group => 6
		,min => 11
		,max => 20
		,ratio => 0
		,items => [{8,350},{2,20000}]
	};
rank_items({6,Rank}) when Rank >= 4 andalso Rank =< 10 -> 	#{
		group => 6
		,min => 4
		,max => 10
		,ratio => 0
		,items => [{8,400},{2,30000}]
	};
rank_items({6,Rank}) when Rank >= 3 andalso Rank =< 3 -> 	#{
		group => 6
		,min => 3
		,max => 3
		,ratio => 0
		,items => [{50601,1},{8,500},{2,40000}]
	};
rank_items({6,Rank}) when Rank >= 2 andalso Rank =< 2 -> 	#{
		group => 6
		,min => 2
		,max => 2
		,ratio => 0
		,items => [{50602,1},{8,600},{2,50000}]
	};
rank_items({6,Rank}) when Rank >= 1 andalso Rank =< 1 -> 	#{
		group => 6
		,min => 1
		,max => 1
		,ratio => 0
		,items => [{50603,1},{8,800},{2,66666}]
	};
rank_items(_)->#{}.

list_acc_reward({6, 1}) ->   [3, 5, 8, 10];
list_acc_reward({6, 2}) ->   [1, 3, 5, 8];
list_acc_reward({5, 1}) ->   [3, 5, 8, 10];
list_acc_reward({5, 2}) ->   [1, 3, 5, 8];
list_acc_reward({4, 1}) ->   [3, 5, 8, 10];
list_acc_reward({4, 2}) ->   [1, 3, 5, 8];
list_acc_reward({3, 1}) ->   [3, 5, 8, 10];
list_acc_reward({3, 2}) ->   [1, 3, 5, 8];
list_acc_reward({2, 1}) ->   [3, 5, 8, 10];
list_acc_reward({2, 2}) ->   [1, 3, 5, 8];
list_acc_reward({1, 1}) ->   [3, 5, 8, 10];
list_acc_reward({1, 2}) ->   [1, 3, 5, 8];
list_acc_reward(_)->[].

acc_items({1, 2, 1}) -> 
	#{
		group => 1
		,type => 2
		,num => 1
		,items => [{8,30}]
	};
acc_items({1, 2, 3}) -> 
	#{
		group => 1
		,type => 2
		,num => 3
		,items => [{8,50}]
	};
acc_items({1, 1, 3}) -> 
	#{
		group => 1
		,type => 1
		,num => 3
		,items => [{8,50}]
	};
acc_items({1, 2, 5}) -> 
	#{
		group => 1
		,type => 2
		,num => 5
		,items => [{8,80}]
	};
acc_items({1, 1, 5}) -> 
	#{
		group => 1
		,type => 1
		,num => 5
		,items => [{8,100}]
	};
acc_items({1, 2, 8}) -> 
	#{
		group => 1
		,type => 2
		,num => 8
		,items => [{8,100}]
	};
acc_items({1, 1, 8}) -> 
	#{
		group => 1
		,type => 1
		,num => 8
		,items => [{8,150}]
	};
acc_items({1, 1, 10}) -> 
	#{
		group => 1
		,type => 1
		,num => 10
		,items => [{8,200}]
	};
acc_items({2, 2, 1}) -> 
	#{
		group => 2
		,type => 2
		,num => 1
		,items => [{8,30}]
	};
acc_items({2, 2, 3}) -> 
	#{
		group => 2
		,type => 2
		,num => 3
		,items => [{8,50}]
	};
acc_items({2, 1, 3}) -> 
	#{
		group => 2
		,type => 1
		,num => 3
		,items => [{8,50}]
	};
acc_items({2, 2, 5}) -> 
	#{
		group => 2
		,type => 2
		,num => 5
		,items => [{8,80}]
	};
acc_items({2, 1, 5}) -> 
	#{
		group => 2
		,type => 1
		,num => 5
		,items => [{8,100}]
	};
acc_items({2, 2, 8}) -> 
	#{
		group => 2
		,type => 2
		,num => 8
		,items => [{8,100}]
	};
acc_items({2, 1, 8}) -> 
	#{
		group => 2
		,type => 1
		,num => 8
		,items => [{8,150}]
	};
acc_items({2, 1, 10}) -> 
	#{
		group => 2
		,type => 1
		,num => 10
		,items => [{8,200}]
	};
acc_items({3, 2, 1}) -> 
	#{
		group => 3
		,type => 2
		,num => 1
		,items => [{8,30}]
	};
acc_items({3, 2, 3}) -> 
	#{
		group => 3
		,type => 2
		,num => 3
		,items => [{8,50}]
	};
acc_items({3, 1, 3}) -> 
	#{
		group => 3
		,type => 1
		,num => 3
		,items => [{8,50}]
	};
acc_items({3, 2, 5}) -> 
	#{
		group => 3
		,type => 2
		,num => 5
		,items => [{8,80}]
	};
acc_items({3, 1, 5}) -> 
	#{
		group => 3
		,type => 1
		,num => 5
		,items => [{8,100}]
	};
acc_items({3, 2, 8}) -> 
	#{
		group => 3
		,type => 2
		,num => 8
		,items => [{8,100}]
	};
acc_items({3, 1, 8}) -> 
	#{
		group => 3
		,type => 1
		,num => 8
		,items => [{8,150}]
	};
acc_items({3, 1, 10}) -> 
	#{
		group => 3
		,type => 1
		,num => 10
		,items => [{8,200}]
	};
acc_items({4, 2, 1}) -> 
	#{
		group => 4
		,type => 2
		,num => 1
		,items => [{8,30}]
	};
acc_items({4, 2, 3}) -> 
	#{
		group => 4
		,type => 2
		,num => 3
		,items => [{8,50}]
	};
acc_items({4, 1, 3}) -> 
	#{
		group => 4
		,type => 1
		,num => 3
		,items => [{8,50}]
	};
acc_items({4, 2, 5}) -> 
	#{
		group => 4
		,type => 2
		,num => 5
		,items => [{8,80}]
	};
acc_items({4, 1, 5}) -> 
	#{
		group => 4
		,type => 1
		,num => 5
		,items => [{8,100}]
	};
acc_items({4, 2, 8}) -> 
	#{
		group => 4
		,type => 2
		,num => 8
		,items => [{8,100}]
	};
acc_items({4, 1, 8}) -> 
	#{
		group => 4
		,type => 1
		,num => 8
		,items => [{8,150}]
	};
acc_items({4, 1, 10}) -> 
	#{
		group => 4
		,type => 1
		,num => 10
		,items => [{8,200}]
	};
acc_items({5, 2, 1}) -> 
	#{
		group => 5
		,type => 2
		,num => 1
		,items => [{8,30}]
	};
acc_items({5, 2, 3}) -> 
	#{
		group => 5
		,type => 2
		,num => 3
		,items => [{8,50}]
	};
acc_items({5, 1, 3}) -> 
	#{
		group => 5
		,type => 1
		,num => 3
		,items => [{8,50}]
	};
acc_items({5, 2, 5}) -> 
	#{
		group => 5
		,type => 2
		,num => 5
		,items => [{8,80}]
	};
acc_items({5, 1, 5}) -> 
	#{
		group => 5
		,type => 1
		,num => 5
		,items => [{8,100}]
	};
acc_items({5, 2, 8}) -> 
	#{
		group => 5
		,type => 2
		,num => 8
		,items => [{8,100}]
	};
acc_items({5, 1, 8}) -> 
	#{
		group => 5
		,type => 1
		,num => 8
		,items => [{8,150}]
	};
acc_items({5, 1, 10}) -> 
	#{
		group => 5
		,type => 1
		,num => 10
		,items => [{8,200}]
	};
acc_items({6, 2, 1}) -> 
	#{
		group => 6
		,type => 2
		,num => 1
		,items => [{8,30}]
	};
acc_items({6, 2, 3}) -> 
	#{
		group => 6
		,type => 2
		,num => 3
		,items => [{8,50}]
	};
acc_items({6, 1, 3}) -> 
	#{
		group => 6
		,type => 1
		,num => 3
		,items => [{8,50}]
	};
acc_items({6, 2, 5}) -> 
	#{
		group => 6
		,type => 2
		,num => 5
		,items => [{8,80}]
	};
acc_items({6, 1, 5}) -> 
	#{
		group => 6
		,type => 1
		,num => 5
		,items => [{8,100}]
	};
acc_items({6, 2, 8}) -> 
	#{
		group => 6
		,type => 2
		,num => 8
		,items => [{8,100}]
	};
acc_items({6, 1, 8}) -> 
	#{
		group => 6
		,type => 1
		,num => 8
		,items => [{8,150}]
	};
acc_items({6, 1, 10}) -> 
	#{
		group => 6
		,type => 1
		,num => 10
		,items => [{8,200}]
	};
acc_items(_Info)-> ?ERR("acc_items_data_not_exist===>~w", [_Info]), undefined.

list_guard(6) ->   [1, 2];
list_guard(5) ->   [1, 2];
list_guard(4) ->   [1, 2];
list_guard(3) ->   [1, 2];
list_guard(2) ->   [1, 2];
list_guard(1) ->   [1, 2];
list_guard(_)->[].

get_guard({1, 1}) -> 
	#zs_war_guard_data{
		id = 1
		,camp = 1
		,bid = 70014
		,pos_x = 1
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({1, 2}) -> 
	#zs_war_guard_data{
		id = 2
		,camp = 2
		,bid = 70015
		,pos_x = 15
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({2, 1}) -> 
	#zs_war_guard_data{
		id = 1
		,camp = 1
		,bid = 70014
		,pos_x = 1
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({2, 2}) -> 
	#zs_war_guard_data{
		id = 2
		,camp = 2
		,bid = 70015
		,pos_x = 15
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({3, 1}) -> 
	#zs_war_guard_data{
		id = 1
		,camp = 1
		,bid = 70014
		,pos_x = 1
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({3, 2}) -> 
	#zs_war_guard_data{
		id = 2
		,camp = 2
		,bid = 70015
		,pos_x = 15
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({4, 1}) -> 
	#zs_war_guard_data{
		id = 1
		,camp = 1
		,bid = 70014
		,pos_x = 1
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({4, 2}) -> 
	#zs_war_guard_data{
		id = 2
		,camp = 2
		,bid = 70015
		,pos_x = 15
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({5, 1}) -> 
	#zs_war_guard_data{
		id = 1
		,camp = 1
		,bid = 70014
		,pos_x = 1
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({5, 2}) -> 
	#zs_war_guard_data{
		id = 2
		,camp = 2
		,bid = 70015
		,pos_x = 15
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({6, 1}) -> 
	#zs_war_guard_data{
		id = 1
		,camp = 1
		,bid = 70014
		,pos_x = 1
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard({6, 2}) -> 
	#zs_war_guard_data{
		id = 2
		,camp = 2
		,bid = 70015
		,pos_x = 15
		,pos_y = 2
		,max_hp = 5000
		,diff_hp = 150
		,role_attr = [{hp_max_per, 1000},{atk_per, 150},{def_per, 100},{speed_per, 50}]
		,camp_attr = [{atk_per, 100}]
		,time = 120
		,cd = 10
	};
get_guard(_Info)-> ?ERR("get_guard_data_not_exist===>~w", [_Info]), undefined.