%%----------------------------------------------------
%% 此文件由数据工具生成 arena_data.xml
%% 竞技场
%%----------------------------------------------------
-module(arena_data).
-export([
	get_const/1,
	get_ref/1,
	get_score/1,
	cont_win/1,
	day_rank_reward/1,
	ref_num/1,
	rank_reward/1,
	vip_free/1,
	season_num_reward/1,
	season_reward_list/0
]).
-include("common.hrl").
-include("arena.hrl").

get_const(season_time) -> {6,23,59,59}; %% ?T("赛季持续时间")
get_const(init_score) -> 1000; %% ?T("初始积分")
get_const(protect_score) -> 1100; %% ?T("保护积分")
get_const(limit_lev) -> 8; %% ?T("开启等级")
get_const(dun_id) -> 0; %% ?T("通关卡达尔森林1开放竞技场")
get_const(face_list) -> [10508,20401,20402,20403]; %% ?T("机器人随机头像")
get_const(combat_num) -> 5; %% ?T("每天免费挑战次数")
get_const(in_rank_min_score) -> 801; %% ?T("上榜最小积分要求")
get_const(like_max) -> 3; %% ?T("膜拜点赞最大次数")
get_const(ref_time) -> 3; %% ?T("刷新列表CD时间")
get_const(lose_item_ratio) -> 600; %% ?T("战败可获得奖励（千分比）")
get_const(min_score) -> 800; %% ?T("最小积分")
get_const(hide_rank) -> 20; %% ?T("排行前X名为神秘人")
get_const(score_iocn) -> 9999; %% ?T("竞技积分图标ID")
get_const(hide_min_score) -> 1100; %% ?T("神秘人最低积分")
get_const(reward_time) -> {6,20,59,59}; %% ?T("赛季排名奖励结算时间")
get_const(reset_score) -> 700; %% ?T("赛季结算杯数保留系数（千分比）")
get_const(daily_reward_time) -> {21,0,0}; %% ?T("奖励每日21:00通过邮件发放")
get_const(arena_ticketcost) -> [{10103,1}]; %% ?T("挑战券消耗")
get_const(ticket_price) -> [{3,20}]; %% ?T("挑战券购买价格")
get_const(arena_ticket) -> 10103; %% ?T("挑战券ID")
get_const(win_drop) -> 20002; %% ?T("战斗胜利掉落")
get_const(lose_drop) -> 20003; %% ?T("战斗失败掉落")
get_const(arena_skip_count) -> 30; %% ?T("竞技场赛季可以跳过次数")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

get_ref(1) -> 
	#{
		id => 1
		,score_range => [{970,1030,7},{950,1050,7},{900,1100,7},{800,1200,7},{700,1300,7},{600,1400,7},{100,9999,7}]
		,power_range => [{1000,1050},{1000,1050},{1000,1100},{1000,1200},{1000,1300},{1000,1400},{1,9999999}]
		,robot => [10002,10003,10004,10005,10006,10007,10008]
		,robot_power => [{950,1050}]
	};
get_ref(2) -> 
	#{
		id => 2
		,score_range => [{970,1030,7},{950,1050,7},{900,1100,7},{800,1200,7},{700,1300,7},{600,1400,7},{100,9999,7}]
		,power_range => [{980,1020},{950,1050},{950,1100},{950,1200},{950,1300},{950,1400},{1,9999999}]
		,robot => [10002,10003,10004,10005,10006,10007,10008]
		,robot_power => [{901,949}]
	};
get_ref(3) -> 
	#{
		id => 3
		,score_range => [{970,1030,7},{950,1050,7},{900,1100,7},{800,1200,7},{700,1300,7},{600,1400,7},{100,9999,7}]
		,power_range => [{900,1000},{950,1050},{900,1100},{800,1200},{700,1300},{600,1400},{1,9999999}]
		,robot => [10000,10001,10002,10003,10004,10005]
		,robot_power => [{800,900}]
	};
get_ref(11) -> 
	#{
		id => 11
		,score_range => [{100,800,1}]
		,power_range => [{950,1000}]
		,robot => [11000,11001,11002]
		,robot_power => [{850,900}]
	};
get_ref(12) -> 
	#{
		id => 12
		,score_range => [{801,900,1}]
		,power_range => [{960,1000}]
		,robot => [11000,11001,11002]
		,robot_power => [{901,970}]
	};
get_ref(13) -> 
	#{
		id => 13
		,score_range => [{901,1000,1}]
		,power_range => [{980,1000}]
		,robot => [11000,11001,11002]
		,robot_power => [{971,1000}]
	};
get_ref(_Info)-> ?ERR("get_ref_data_not_exist===>~w", [_Info]), undefined.

get_score(Score) when Score >= 800 andalso Score =< 1099 -> 	#{
		index => 1
		,name => ?T("青铜")
		,min_score => 800
		,max_score => 1099
	};
get_score(Score) when Score >= 1100 andalso Score =< 1299 -> 	#{
		index => 2
		,name => ?T("白银")
		,min_score => 1100
		,max_score => 1299
	};
get_score(Score) when Score >= 1300 andalso Score =< 1499 -> 	#{
		index => 3
		,name => ?T("黄金")
		,min_score => 1300
		,max_score => 1499
	};
get_score(Score) when Score >= 1500 andalso Score =< 1799 -> 	#{
		index => 4
		,name => ?T("铂金")
		,min_score => 1500
		,max_score => 1799
	};
get_score(Score) when Score >= 1800 andalso Score =< 9999 -> 	#{
		index => 5
		,name => ?T("钻石")
		,min_score => 1800
		,max_score => 9999
	};
get_score(_)->#{}.


cont_win(_)->#{}.

day_rank_reward(Num) when Num >= 1 andalso Num =< 1 -> [{3,200},{8,500}];
day_rank_reward(Num) when Num >= 2 andalso Num =< 2 -> [{3,150},{8,400}];
day_rank_reward(Num) when Num >= 3 andalso Num =< 3 -> [{3,120},{8,300}];
day_rank_reward(Num) when Num >= 4 andalso Num =< 5 -> [{3,100},{8,250}];
day_rank_reward(Num) when Num >= 6 andalso Num =< 10 -> [{3,80},{8,220}];
day_rank_reward(Num) when Num >= 11 andalso Num =< 20 -> [{3,60},{8,200}];
day_rank_reward(Num) when Num >= 21 andalso Num =< 50 -> [{3,50},{8,180}];
day_rank_reward(Num) when Num >= 51 andalso Num =< 100 -> [{3,40},{8,160}];
day_rank_reward(Num) when Num >= 101 andalso Num =< 200 -> [{3,30},{8,140}];
day_rank_reward(Num) when Num >= 201 andalso Num =< 500 -> [{3,20},{8,120}];
day_rank_reward(Num) when Num >= 501 andalso Num =< 1000 -> [{3,10},{8,100}];
day_rank_reward(Num) when Num >= 1001 andalso Num =< 99999 -> [{3,5},{8,80}];
day_rank_reward(_)->undefined.

ref_num(Num) when Num >= 1 andalso Num =< 2 -> 0;
ref_num(Num) when Num >= 3 andalso Num =< 5 -> 0;
ref_num(Num) when Num >= 6 andalso Num =< 10 -> 0;
ref_num(Num) when Num >= 11 andalso Num =< 999 -> 0;
ref_num(_)->-1.

rank_reward(Num) when Num >= 1 andalso Num =< 1 -> [{50001,1},{3,600},{8,5000}];
rank_reward(Num) when Num >= 2 andalso Num =< 2 -> [{50002,1},{3,400},{8,4000}];
rank_reward(Num) when Num >= 3 andalso Num =< 3 -> [{50003,1},{3,300},{8,3000}];
rank_reward(Num) when Num >= 4 andalso Num =< 5 -> [{3,260},{8,2500}];
rank_reward(Num) when Num >= 6 andalso Num =< 10 -> [{3,200},{8,2000}];
rank_reward(Num) when Num >= 11 andalso Num =< 20 -> [{3,160},{8,1500}];
rank_reward(Num) when Num >= 21 andalso Num =< 50 -> [{3,140},{8,1000}];
rank_reward(Num) when Num >= 51 andalso Num =< 100 -> [{3,120},{8,750}];
rank_reward(Num) when Num >= 101 andalso Num =< 200 -> [{3,100},{8,500}];
rank_reward(Num) when Num >= 201 andalso Num =< 500 -> [{3,80},{8,400}];
rank_reward(Num) when Num >= 501 andalso Num =< 1000 -> [{3,60},{8,300}];
rank_reward(Num) when Num >= 1001 andalso Num =< 99999 -> [{3,40},{8,200}];
rank_reward(_)->undefined.

vip_free(0) -> 3;
vip_free(1) -> 3;
vip_free(2) -> 3;
vip_free(3) -> 3;
vip_free(4) -> 3;
vip_free(5) -> 3;
vip_free(6) -> 3;
vip_free(7) -> 3;
vip_free(8) -> 3;
vip_free(9) -> 3;
vip_free(10) -> 3;
vip_free(11) -> 3;
vip_free(12) -> 3;
vip_free(13) -> 3;
vip_free(14) -> 3;
vip_free(15) -> 3;
vip_free(_)->0.

season_num_reward(10) -> [{10002,5}];
season_num_reward(20) -> [{10403,1}];
season_num_reward(35) -> [{10403,1}];
season_num_reward(50) -> [{37002,1}];
season_num_reward(70) -> [{37002,1}];
season_num_reward(90) -> [{14001,1}];
season_num_reward(120) -> [{14001,1}];
season_num_reward(_)->[].

season_reward_list()->[10, 20, 35, 50, 70, 90, 120].