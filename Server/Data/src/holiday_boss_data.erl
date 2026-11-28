%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_boss_data.xml
%% 竞技场
%%----------------------------------------------------
-module(holiday_boss_data).
-export([
	get_const/1,
	max_order/0,
	get_add_skills/1,
	get_unit_id/1,
	get_score/1,
	buy_count/1,
	rank_reward/1,
	get_award_info/1,
	award_list/0
]).
-include("common.hrl").

get_const(action_time) -> 1; %% ?T("7月11日~7月17日")
get_const(action_pre_reward) -> [{55806,1},{29905,50},{200314,1},{200352,1}]; %% ?T("活动界面奖励预览")
get_const(fight_max_count) -> 5; %% ?T("显示挑战次数上限")
get_const(start_fight_count) -> 5; %% ?T("初始挑战次数")
get_const(game_rule1) -> 1; %% ?T("活动期间完成试炼可以获取五星英雄，稀有家具皮肤！\n1.冒险者大人在活动期间可以挑战<div fontcolor=#15ee5c>难度逐渐提升</div>的挑战关卡，击败关卡怪物可以获得试炼彩星\n2.每个关卡都有<div fontcolor=#15ee5c>独特的关卡效果</div>，请务必注意，合理使用英雄会事半功倍哦\n3.每层均有一个boss，击败关卡boss后将会解锁下一层，boss的血量是<div fontcolor=#15ee5c>实时保留</div>的，一次失败也没有关系，加油挑战吧\n4.积分计算：完全击败怪物会获得通关积分，对怪物造成伤害会按比例获取伤害积分（只会取最大伤害的百分比计算）\n5.活动奖励：获取指定数量的试炼彩星可以获取积分奖励，活动结束会统计全服排名，达到指定排名会获得专属勋章奖励哦。\n6.每日0点会重置免费次数，每日可额外购买5次调整机会，机会有限，<div fontcolor=#15ee5c>要珍惜机会</div>才能获得更高的分数哦\n7.活动会于<div fontcolor=#15ee5c>7月17日23：00</div>进入结算阶段，结算阶段<div fontcolor=#15ee5c>不能进行关卡挑战</div>")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

max_order()->50.

get_add_skills(1) -> [{3,650031},{0,650071}];
get_add_skills(2) -> [{3,650031},{0,650071}];
get_add_skills(3) -> [{3,650031},{0,650071}];
get_add_skills(4) -> [{3,650031},{0,650071}];
get_add_skills(5) -> [{0,650061}];
get_add_skills(6) -> [{1,650041},{0,650061}];
get_add_skills(7) -> [{1,650041},{0,650061}];
get_add_skills(8) -> [{1,650041},{0,650061}];
get_add_skills(9) -> [{1,650041},{0,650061}];
get_add_skills(10) -> [{0,650071}];
get_add_skills(11) -> [{2,650051},{0,650071}];
get_add_skills(12) -> [{2,650051},{0,650071}];
get_add_skills(13) -> [{2,650051},{0,650071}];
get_add_skills(14) -> [{2,650051},{0,650071}];
get_add_skills(15) -> [{0,650061},{0,650071}];
get_add_skills(16) -> [{3,650031},{0,650061}];
get_add_skills(17) -> [{1,650041},{0,650061}];
get_add_skills(18) -> [{2,650051},{0,650061}];
get_add_skills(19) -> [{5,650021},{0,650061}];
get_add_skills(20) -> [{0,650061},{0,650091}];
get_add_skills(21) -> [{3,650031},{0,650071}];
get_add_skills(22) -> [{1,650041},{0,650071}];
get_add_skills(23) -> [{2,650051},{0,650071}];
get_add_skills(24) -> [{4,650011},{0,650071}];
get_add_skills(25) -> [{0,650101},{0,650081}];
get_add_skills(26) -> [{3,650031},{0,650091}];
get_add_skills(27) -> [{1,650041},{0,650091}];
get_add_skills(28) -> [{2,650051},{0,650091}];
get_add_skills(29) -> [{5,650021},{0,650091}];
get_add_skills(30) -> [{0,650121}];
get_add_skills(31) -> [{3,650031},{0,650121}];
get_add_skills(32) -> [{1,650041},{0,650121}];
get_add_skills(33) -> [{2,650051},{0,650121}];
get_add_skills(34) -> [{4,650011},{0,650121}];
get_add_skills(35) -> [{0,650061}];
get_add_skills(36) -> [{3,650031},{0,650081}];
get_add_skills(37) -> [{1,650041},{0,650081}];
get_add_skills(38) -> [{2,650051},{0,650081}];
get_add_skills(39) -> [{5,650021},{0,650081}];
get_add_skills(40) -> [{0,650091}];
get_add_skills(41) -> [{0,650091},{0,650101}];
get_add_skills(42) -> [{0,650091},{0,650101}];
get_add_skills(43) -> [{0,650091},{0,650101}];
get_add_skills(44) -> [{0,650091},{0,650101}];
get_add_skills(45) -> [{0,650121}];
get_add_skills(46) -> [{0,650081}];
get_add_skills(47) -> [{0,650081}];
get_add_skills(48) -> [{0,650081}];
get_add_skills(49) -> [{0,650081}];
get_add_skills(50) -> [{0,650081}];
get_add_skills(_Info)-> ?ERR("get_add_skills_data_not_exist===>~w", [_Info]), undefined.

get_unit_id(1) -> 89257;
get_unit_id(2) -> 89258;
get_unit_id(3) -> 89259;
get_unit_id(4) -> 89260;
get_unit_id(5) -> 89261;
get_unit_id(6) -> 89262;
get_unit_id(7) -> 89263;
get_unit_id(8) -> 89264;
get_unit_id(9) -> 89265;
get_unit_id(10) -> 89266;
get_unit_id(11) -> 89267;
get_unit_id(12) -> 89268;
get_unit_id(13) -> 89269;
get_unit_id(14) -> 89270;
get_unit_id(15) -> 89271;
get_unit_id(16) -> 89272;
get_unit_id(17) -> 89273;
get_unit_id(18) -> 89274;
get_unit_id(19) -> 89275;
get_unit_id(20) -> 89276;
get_unit_id(21) -> 89277;
get_unit_id(22) -> 89278;
get_unit_id(23) -> 89279;
get_unit_id(24) -> 89280;
get_unit_id(25) -> 89281;
get_unit_id(26) -> 89282;
get_unit_id(27) -> 89283;
get_unit_id(28) -> 89284;
get_unit_id(29) -> 89285;
get_unit_id(30) -> 89286;
get_unit_id(31) -> 89287;
get_unit_id(32) -> 89288;
get_unit_id(33) -> 89289;
get_unit_id(34) -> 89290;
get_unit_id(35) -> 89291;
get_unit_id(36) -> 89292;
get_unit_id(37) -> 89293;
get_unit_id(38) -> 89294;
get_unit_id(39) -> 89295;
get_unit_id(40) -> 89296;
get_unit_id(41) -> 89297;
get_unit_id(42) -> 89298;
get_unit_id(43) -> 89299;
get_unit_id(44) -> 89300;
get_unit_id(45) -> 89301;
get_unit_id(46) -> 89302;
get_unit_id(47) -> 89303;
get_unit_id(48) -> 89304;
get_unit_id(49) -> 89305;
get_unit_id(50) -> 89306;
get_unit_id(_Info)-> ?ERR("get_unit_id_data_not_exist===>~w", [_Info]), undefined.

get_score(1) -> {100, 100};
get_score(2) -> {100, 100};
get_score(3) -> {100, 100};
get_score(4) -> {100, 100};
get_score(5) -> {100, 100};
get_score(6) -> {200, 200};
get_score(7) -> {200, 200};
get_score(8) -> {200, 200};
get_score(9) -> {200, 200};
get_score(10) -> {200, 200};
get_score(11) -> {400, 400};
get_score(12) -> {400, 400};
get_score(13) -> {400, 400};
get_score(14) -> {400, 400};
get_score(15) -> {400, 400};
get_score(16) -> {700, 700};
get_score(17) -> {700, 700};
get_score(18) -> {700, 700};
get_score(19) -> {700, 700};
get_score(20) -> {700, 700};
get_score(21) -> {1000, 1000};
get_score(22) -> {1000, 1000};
get_score(23) -> {1000, 1000};
get_score(24) -> {1000, 1000};
get_score(25) -> {1000, 1000};
get_score(26) -> {1400, 1400};
get_score(27) -> {1400, 1400};
get_score(28) -> {1400, 1400};
get_score(29) -> {1400, 1400};
get_score(30) -> {1400, 1400};
get_score(31) -> {2000, 2000};
get_score(32) -> {2000, 2000};
get_score(33) -> {2000, 2000};
get_score(34) -> {2000, 2000};
get_score(35) -> {2000, 2000};
get_score(36) -> {3000, 3000};
get_score(37) -> {3000, 3000};
get_score(38) -> {3000, 3000};
get_score(39) -> {3000, 3000};
get_score(40) -> {3000, 3000};
get_score(41) -> {4000, 4000};
get_score(42) -> {4000, 4000};
get_score(43) -> {4000, 4000};
get_score(44) -> {4000, 4000};
get_score(45) -> {4000, 4000};
get_score(46) -> {8000, 8000};
get_score(47) -> {8000, 8000};
get_score(48) -> {8000, 8000};
get_score(49) -> {8000, 8000};
get_score(50) -> {8000, 8000};
get_score(_)->{0, 0}.

buy_count(Num) when Num >= 0 andalso Num =< 0 -> [{3,50}];
buy_count(Num) when Num >= 1 andalso Num =< 2 -> [{3,100}];
buy_count(Num) when Num >= 3 andalso Num =< 5 -> [{3,200}];
buy_count(_)->undefined.

rank_reward(Num) when Num >= 1 andalso Num =< 1 -> [{3,1000},{14001,4},{55806,1}];
rank_reward(Num) when Num >= 2 andalso Num =< 2 -> [{3,800},{14001,3},{55806,1}];
rank_reward(Num) when Num >= 3 andalso Num =< 3 -> [{3,500},{14001,2},{55806,1}];
rank_reward(Num) when Num >= 4 andalso Num =< 10 -> [{3,300},{10403,10},{55806,1}];
rank_reward(Num) when Num >= 11 andalso Num =< 20 -> [{3,200},{10403,5}];
rank_reward(Num) when Num >= 21 andalso Num =< 50 -> [{3,150},{10403,3}];
rank_reward(Num) when Num >= 51 andalso Num =< 100 -> [{3,100},{10403,1}];
rank_reward(Num) when Num >= 101 andalso Num =< 200 -> [{3,50}];
rank_reward(_)->undefined.

get_award_info(1) -> {2000, [{10450,100}]};
get_award_info(2) -> {4000, [{10407,1}]};
get_award_info(3) -> {6000, [{29905,10}]};
get_award_info(4) -> {9000, [{200352,1}]};
get_award_info(5) -> {11000, [{10450,200}]};
get_award_info(6) -> {14000, [{29905,20}]};
get_award_info(7) -> {20000, [{10407,1}]};
get_award_info(8) -> {25000, [{10450,200}]};
get_award_info(9) -> {34000, [{29905,20}]};
get_award_info(10) -> {50000, [{200314,1}]};
get_award_info(_)->[].

award_list()->[1, 2, 3, 4, 5, 6, 7, 8, 9, 10].