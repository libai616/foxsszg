%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_term_begins_data.xml
%% 开学季副本
%%----------------------------------------------------
-module(holiday_term_begins_data).
-export([
	get_const/1,
	round_list/0,
	get_award/1,
	paper_award_list/0,
	order_buy_cost/1,
	get_unit_round/1,
	get_add_skills/1,
	get_unit_id/1,
	get_order_award/1,
	match_boss/1,
	rank_reward/1,
	all_rank/0
]).
-include("common.hrl").

get_const(action_time) -> 1; %% ?T("10月17日-10月30日")
get_const(action_pre_reward) -> [{80234,1},{29905,1},{35,1},{25,1}]; %% ?T("初始界面活动奖励")
get_const(action_num_espensive) -> {3,100}; %% ?T("关卡次数购买钻石价格")
get_const(free_fight_count) -> 2; %% ?T("关卡每日免费挑战次数")
get_const(limit_buy_count) -> 6; %% ?T("关卡每日限购次数")
get_const(entrance_exam_cost) -> {3,100}; %% ?T("准考证消耗")
get_const(boss_fight_cost) -> {80233,1}; %% ?T("boss挑战消耗")
get_const(collection_quantity) -> 113750; %% ?T("收集数量上限")
get_const(damage) -> 5; %% ?T("收集buff倍率")
get_const(buff_name) -> dam; %% ?T("收集buff")
get_const(collection_buff) -> 3080; %% ?T("收集伤害buff图标")
get_const(collection_damage_tips) -> 1; %% ?T("提交满分试卷可以增长进度，进度每增长1%为全服玩家提供5%伤害")
get_const(boss_descreption) -> 1; %% ?T("1.开学季活动每七天为一轮，后两天开放世界boss挑战。\n2.玩家可以在世界boss页面提交收集到的满分试卷，提交满分试卷会增长进度条的进度，根据玩家提交的数量会在世界boss阶段为所有玩家提供伤害加成。\n3.提交满分试卷，参与并击败世界boss均可获得丰厚奖励。\n4.挑战世界boss需要消耗“准考证”，当道具数量不足时，可以直接消耗钻石进行挑战。\n5.当玩家参与人数不足100时，按照参与人数100来发放排名奖励。\n6.boss挑战于9月11日23:30结束，请合理安排时间。")
get_const(level_descreption) -> 1; %% ?T("1.开学季活动每七天为一轮，后两天开放世界boss挑战。\n2.关卡挑战中，挑战任何一个关卡无论是否失败，都会消耗一次挑战次数\n3.每次挑战关卡结束后，关卡怪物的剩余血量将被保留至下一次挑战。\n4.通关每一个关卡都可以获得数量不等的满分试卷。\n5.玩家可以在世界boss页面提交收集到的满分试卷，提交满分试卷会增长进度条的进度，根据玩家提交的数量会在世界boss阶段为所有玩家提供伤害加成。\n6.玩家每天拥有2次免费挑战的机会，也可以使用钻石购买挑战次数，日限6次。\n7.关卡挑战于2019年9月11日23:30结束，请合理安排时间。")
get_const(paper_item_id) -> 80232; %% ?T("试卷id")
get_const(ticket_item_id) -> 80233; %% ?T("准考证id")
get_const(_)->undefined.

round_list()->[{2, {2019,9,12,0,0,0}, {2019,9,18,23,59,59}}, {1, {2019,9,5,0,0,0}, {2019,9,11,23,59,59}}].

get_award(1) -> [{80234,1},{35,1},{25,1000}];
get_award(2) -> [{80234,3},{35,1},{25,2000}];
get_award(3) -> [{80234,5},{35,2},{25,5000}];
get_award(_)->[].

paper_award_list()->[{3, 490}, {2, 330}, {1, 170}].


order_buy_cost(_Info)-> ?ERR("order_buy_cost_data_not_exist===>~w", [_Info]), undefined.

get_unit_round(1) -> 1;
get_unit_round(2) -> 2;
get_unit_round(_Info)-> ?ERR("get_unit_round_data_not_exist===>~w", [_Info]), undefined.

get_add_skills({1, 1, 1}) -> [{0,660041},{4,660191}];
get_add_skills({1, 1, 2}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({1, 1, 3}) -> [{0,660021},{2,660121}];
get_add_skills({1, 1, 4}) -> [{0,650121},{3,660181}];
get_add_skills({1, 1, 5}) -> [{0,660011},{1,660131}];
get_add_skills({1, 2, 6}) -> [{0,660041},{4,660191}];
get_add_skills({1, 2, 7}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({1, 2, 8}) -> [{0,660021},{2,660121}];
get_add_skills({1, 2, 9}) -> [{0,650121},{3,660181}];
get_add_skills({1, 2, 10}) -> [{0,660011},{1,660131}];
get_add_skills({1, 3, 11}) -> [{0,660041},{4,660191}];
get_add_skills({1, 3, 12}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({1, 3, 13}) -> [{0,660021},{2,660121}];
get_add_skills({1, 3, 14}) -> [{0,650121},{3,660181}];
get_add_skills({1, 3, 15}) -> [{0,660011},{1,660131}];
get_add_skills({1, 4, 16}) -> [{0,660041},{4,660191}];
get_add_skills({1, 4, 17}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({1, 4, 18}) -> [{0,660021},{2,660121}];
get_add_skills({1, 4, 19}) -> [{0,650121},{3,660181}];
get_add_skills({1, 4, 20}) -> [{0,660011},{1,660131}];
get_add_skills({2, 1, 1}) -> [{0,660041},{4,660191}];
get_add_skills({2, 1, 2}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({2, 1, 3}) -> [{0,660021},{2,660121}];
get_add_skills({2, 1, 4}) -> [{0,650121},{3,660181}];
get_add_skills({2, 1, 5}) -> [{0,660011},{1,660131}];
get_add_skills({2, 2, 6}) -> [{0,660041},{4,660191}];
get_add_skills({2, 2, 7}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({2, 2, 8}) -> [{0,660021},{2,660121}];
get_add_skills({2, 2, 9}) -> [{0,650121},{3,660181}];
get_add_skills({2, 2, 10}) -> [{0,660011},{1,660131}];
get_add_skills({2, 3, 11}) -> [{0,660041},{4,660191}];
get_add_skills({2, 3, 12}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({2, 3, 13}) -> [{0,660021},{2,660121}];
get_add_skills({2, 3, 14}) -> [{0,650121},{3,660181}];
get_add_skills({2, 3, 15}) -> [{0,660011},{1,660131}];
get_add_skills({2, 4, 16}) -> [{0,660041},{4,660191}];
get_add_skills({2, 4, 17}) -> [{0,650081},{0,660111},{5,660171}];
get_add_skills({2, 4, 18}) -> [{0,660021},{2,660121}];
get_add_skills({2, 4, 19}) -> [{0,650121},{3,660181}];
get_add_skills({2, 4, 20}) -> [{0,660011},{1,660131}];
get_add_skills(_)->[].

get_unit_id({1, 1, 1}) -> 89307;
get_unit_id({1, 1, 2}) -> 89308;
get_unit_id({1, 1, 3}) -> 89309;
get_unit_id({1, 1, 4}) -> 89310;
get_unit_id({1, 1, 5}) -> 89311;
get_unit_id({1, 2, 6}) -> 89312;
get_unit_id({1, 2, 7}) -> 89313;
get_unit_id({1, 2, 8}) -> 89314;
get_unit_id({1, 2, 9}) -> 89315;
get_unit_id({1, 2, 10}) -> 89316;
get_unit_id({1, 3, 11}) -> 89317;
get_unit_id({1, 3, 12}) -> 89318;
get_unit_id({1, 3, 13}) -> 89319;
get_unit_id({1, 3, 14}) -> 89320;
get_unit_id({1, 3, 15}) -> 89321;
get_unit_id({1, 4, 16}) -> 89322;
get_unit_id({1, 4, 17}) -> 89323;
get_unit_id({1, 4, 18}) -> 89324;
get_unit_id({1, 4, 19}) -> 89325;
get_unit_id({1, 4, 20}) -> 89326;
get_unit_id({2, 1, 1}) -> 89359;
get_unit_id({2, 1, 2}) -> 89360;
get_unit_id({2, 1, 3}) -> 89361;
get_unit_id({2, 1, 4}) -> 89362;
get_unit_id({2, 1, 5}) -> 89363;
get_unit_id({2, 2, 6}) -> 89364;
get_unit_id({2, 2, 7}) -> 89365;
get_unit_id({2, 2, 8}) -> 89366;
get_unit_id({2, 2, 9}) -> 89367;
get_unit_id({2, 2, 10}) -> 89368;
get_unit_id({2, 3, 11}) -> 89369;
get_unit_id({2, 3, 12}) -> 89370;
get_unit_id({2, 3, 13}) -> 89371;
get_unit_id({2, 3, 14}) -> 89372;
get_unit_id({2, 3, 15}) -> 89373;
get_unit_id({2, 4, 16}) -> 89374;
get_unit_id({2, 4, 17}) -> 89375;
get_unit_id({2, 4, 18}) -> 89376;
get_unit_id({2, 4, 19}) -> 89377;
get_unit_id({2, 4, 20}) -> 89378;
get_unit_id(_Info)-> ?ERR("get_unit_id_data_not_exist===>~w", [_Info]), undefined.

get_order_award(89307) -> [{80233,1},{80232,10},{25,100}];
get_order_award(89308) -> [{80233,1},{80232,11},{25,100}];
get_order_award(89309) -> [{80233,1},{80232,12},{25,100}];
get_order_award(89310) -> [{80233,1},{80232,13},{25,100}];
get_order_award(89311) -> [{80233,1},{80232,14},{25,100}];
get_order_award(89312) -> [{80233,1},{80232,20},{25,100}];
get_order_award(89313) -> [{80233,1},{80232,21},{25,100}];
get_order_award(89314) -> [{80233,1},{80232,22},{25,100}];
get_order_award(89315) -> [{80233,1},{80232,23},{25,100}];
get_order_award(89316) -> [{80233,1},{80232,24},{25,100}];
get_order_award(89317) -> [{80233,1},{80232,30},{25,100}];
get_order_award(89318) -> [{80233,1},{80232,31},{25,100}];
get_order_award(89319) -> [{80233,1},{80232,32},{25,100}];
get_order_award(89320) -> [{80233,1},{80232,33},{25,100}];
get_order_award(89321) -> [{80233,1},{80232,34},{25,100}];
get_order_award(89322) -> [{80233,1},{80232,40},{25,100}];
get_order_award(89323) -> [{80233,1},{80232,41},{25,100}];
get_order_award(89324) -> [{80233,1},{80232,42},{25,100}];
get_order_award(89325) -> [{80233,1},{80232,43},{25,100}];
get_order_award(89326) -> [{80233,1},{80232,44},{25,100}];
get_order_award(89359) -> [{80233,1},{80232,10},{25,100}];
get_order_award(89360) -> [{80233,1},{80232,11},{25,100}];
get_order_award(89361) -> [{80233,1},{80232,12},{25,100}];
get_order_award(89362) -> [{80233,1},{80232,13},{25,100}];
get_order_award(89363) -> [{80233,1},{80232,14},{25,100}];
get_order_award(89364) -> [{80233,1},{80232,20},{25,100}];
get_order_award(89365) -> [{80233,1},{80232,21},{25,100}];
get_order_award(89366) -> [{80233,1},{80232,22},{25,100}];
get_order_award(89367) -> [{80233,1},{80232,23},{25,100}];
get_order_award(89368) -> [{80233,1},{80232,24},{25,100}];
get_order_award(89369) -> [{80233,1},{80232,30},{25,100}];
get_order_award(89370) -> [{80233,1},{80232,31},{25,100}];
get_order_award(89371) -> [{80233,1},{80232,32},{25,100}];
get_order_award(89372) -> [{80233,1},{80232,33},{25,100}];
get_order_award(89373) -> [{80233,1},{80232,34},{25,100}];
get_order_award(89374) -> [{80233,1},{80232,40},{25,100}];
get_order_award(89375) -> [{80233,1},{80232,41},{25,100}];
get_order_award(89376) -> [{80233,1},{80232,42},{25,100}];
get_order_award(89377) -> [{80233,1},{80232,43},{25,100}];
get_order_award(89378) -> [{80233,1},{80232,44},{25,100}];
get_order_award(_Info)-> ?ERR("get_order_award_data_not_exist===>~w", [_Info]), undefined.

match_boss({1, WorldLev}) when WorldLev >= 1 andalso WorldLev =< 50 -> {89327, 1, [{25,200}], [{80234,8}], 1};
match_boss({1, WorldLev}) when WorldLev >= 51 andalso WorldLev =< 55 -> {89327, 2, [{25,200}], [{80234,8}], 1.05};
match_boss({1, WorldLev}) when WorldLev >= 56 andalso WorldLev =< 60 -> {89327, 3, [{25,200}], [{80234,8}], 1.1};
match_boss({1, WorldLev}) when WorldLev >= 61 andalso WorldLev =< 65 -> {89327, 4, [{25,200}], [{80234,8}], 1.15};
match_boss({1, WorldLev}) when WorldLev >= 66 andalso WorldLev =< 70 -> {89327, 5, [{25,200}], [{80234,8}], 1.2};
match_boss({1, WorldLev}) when WorldLev >= 71 andalso WorldLev =< 75 -> {89327, 6, [{25,200}], [{80234,8}], 1.25};
match_boss({1, WorldLev}) when WorldLev >= 76 andalso WorldLev =< 80 -> {89327, 7, [{25,200}], [{80234,8}], 1.3};
match_boss({1, WorldLev}) when WorldLev >= 81 andalso WorldLev =< 85 -> {89327, 8, [{25,200}], [{80234,8}], 1.35};
match_boss({1, WorldLev}) when WorldLev >= 86 andalso WorldLev =< 90 -> {89327, 9, [{25,200}], [{80234,8}], 1.4};
match_boss({1, WorldLev}) when WorldLev >= 91 andalso WorldLev =< 95 -> {89327, 10, [{25,200}], [{80234,8}], 1.45};
match_boss({1, WorldLev}) when WorldLev >= 96 andalso WorldLev =< 100 -> {89327, 11, [{25,200}], [{80234,8}], 1.5};
match_boss({1, WorldLev}) when WorldLev >= 101 andalso WorldLev =< 105 -> {89327, 12, [{25,200}], [{80234,8}], 1.55};
match_boss({1, WorldLev}) when WorldLev >= 106 andalso WorldLev =< 110 -> {89327, 13, [{25,200}], [{80234,8}], 1.6};
match_boss({1, WorldLev}) when WorldLev >= 111 andalso WorldLev =< 115 -> {89327, 14, [{25,200}], [{80234,8}], 1.65};
match_boss({1, WorldLev}) when WorldLev >= 116 andalso WorldLev =< 120 -> {89327, 15, [{25,200}], [{80234,8}], 1.7};
match_boss({1, WorldLev}) when WorldLev >= 121 andalso WorldLev =< 125 -> {89327, 16, [{25,200}], [{80234,8}], 1.75};
match_boss({1, WorldLev}) when WorldLev >= 126 andalso WorldLev =< 130 -> {89327, 17, [{25,200}], [{80234,8}], 2.8};
match_boss({1, WorldLev}) when WorldLev >= 131 andalso WorldLev =< 135 -> {89327, 18, [{25,200}], [{80234,8}], 2.85};
match_boss({1, WorldLev}) when WorldLev >= 136 andalso WorldLev =< 140 -> {89327, 19, [{25,200}], [{80234,8}], 2.9};
match_boss({1, WorldLev}) when WorldLev >= 141 andalso WorldLev =< 145 -> {89327, 20, [{25,200}], [{80234,8}], 2.95};
match_boss({1, WorldLev}) when WorldLev >= 146 andalso WorldLev =< 150 -> {89327, 21, [{25,200}], [{80234,8}], 3};
match_boss({1, WorldLev}) when WorldLev >= 151 andalso WorldLev =< 155 -> {89327, 22, [{25,200}], [{80234,8}], 3.05};
match_boss({1, WorldLev}) when WorldLev >= 156 andalso WorldLev =< 160 -> {89327, 23, [{25,200}], [{80234,8}], 3.1};
match_boss({1, WorldLev}) when WorldLev >= 161 andalso WorldLev =< 165 -> {89327, 24, [{25,200}], [{80234,8}], 3.15};
match_boss({1, WorldLev}) when WorldLev >= 166 andalso WorldLev =< 170 -> {89327, 25, [{25,200}], [{80234,8}], 3.2};
match_boss({1, WorldLev}) when WorldLev >= 171 andalso WorldLev =< 175 -> {89327, 26, [{25,200}], [{80234,8}], 3.25};
match_boss({1, WorldLev}) when WorldLev >= 176 andalso WorldLev =< 180 -> {89327, 27, [{25,200}], [{80234,8}], 3.3};
match_boss({1, WorldLev}) when WorldLev >= 181 andalso WorldLev =< 185 -> {89327, 28, [{25,200}], [{80234,8}], 3.35};
match_boss({1, WorldLev}) when WorldLev >= 186 andalso WorldLev =< 190 -> {89327, 29, [{25,200}], [{80234,8}], 3.4};
match_boss({1, WorldLev}) when WorldLev >= 191 andalso WorldLev =< 195 -> {89327, 30, [{25,200}], [{80234,8}], 3.45};
match_boss({1, WorldLev}) when WorldLev >= 196 andalso WorldLev =< 200 -> {89327, 31, [{25,200}], [{80234,8}], 3.5};
match_boss({2, WorldLev}) when WorldLev >= 1 andalso WorldLev =< 50 -> {89358, 1, [{25,200}], [{80234,8}], 1};
match_boss({2, WorldLev}) when WorldLev >= 51 andalso WorldLev =< 55 -> {89358, 2, [{25,200}], [{80234,8}], 1.05};
match_boss({2, WorldLev}) when WorldLev >= 56 andalso WorldLev =< 60 -> {89358, 3, [{25,200}], [{80234,8}], 1.1};
match_boss({2, WorldLev}) when WorldLev >= 61 andalso WorldLev =< 65 -> {89358, 4, [{25,200}], [{80234,8}], 1.15};
match_boss({2, WorldLev}) when WorldLev >= 66 andalso WorldLev =< 70 -> {89358, 5, [{25,200}], [{80234,8}], 1.2};
match_boss({2, WorldLev}) when WorldLev >= 71 andalso WorldLev =< 75 -> {89358, 6, [{25,200}], [{80234,8}], 1.25};
match_boss({2, WorldLev}) when WorldLev >= 76 andalso WorldLev =< 80 -> {89358, 7, [{25,200}], [{80234,8}], 1.3};
match_boss({2, WorldLev}) when WorldLev >= 81 andalso WorldLev =< 85 -> {89358, 8, [{25,200}], [{80234,8}], 1.35};
match_boss({2, WorldLev}) when WorldLev >= 86 andalso WorldLev =< 90 -> {89358, 9, [{25,200}], [{80234,8}], 1.4};
match_boss({2, WorldLev}) when WorldLev >= 91 andalso WorldLev =< 95 -> {89358, 10, [{25,200}], [{80234,8}], 1.45};
match_boss({2, WorldLev}) when WorldLev >= 96 andalso WorldLev =< 100 -> {89358, 11, [{25,200}], [{80234,8}], 1.5};
match_boss({2, WorldLev}) when WorldLev >= 101 andalso WorldLev =< 105 -> {89358, 12, [{25,200}], [{80234,8}], 1.55};
match_boss({2, WorldLev}) when WorldLev >= 106 andalso WorldLev =< 110 -> {89358, 13, [{25,200}], [{80234,8}], 1.6};
match_boss({2, WorldLev}) when WorldLev >= 111 andalso WorldLev =< 115 -> {89358, 14, [{25,200}], [{80234,8}], 1.65};
match_boss({2, WorldLev}) when WorldLev >= 116 andalso WorldLev =< 120 -> {89358, 15, [{25,200}], [{80234,8}], 1.7};
match_boss({2, WorldLev}) when WorldLev >= 121 andalso WorldLev =< 125 -> {89358, 16, [{25,200}], [{80234,8}], 1.75};
match_boss({2, WorldLev}) when WorldLev >= 126 andalso WorldLev =< 130 -> {89358, 17, [{25,200}], [{80234,8}], 2.8};
match_boss({2, WorldLev}) when WorldLev >= 131 andalso WorldLev =< 135 -> {89358, 18, [{25,200}], [{80234,8}], 2.85};
match_boss({2, WorldLev}) when WorldLev >= 136 andalso WorldLev =< 140 -> {89358, 19, [{25,200}], [{80234,8}], 2.9};
match_boss({2, WorldLev}) when WorldLev >= 141 andalso WorldLev =< 145 -> {89358, 20, [{25,200}], [{80234,8}], 2.95};
match_boss({2, WorldLev}) when WorldLev >= 146 andalso WorldLev =< 150 -> {89358, 21, [{25,200}], [{80234,8}], 3};
match_boss({2, WorldLev}) when WorldLev >= 151 andalso WorldLev =< 155 -> {89358, 22, [{25,200}], [{80234,8}], 3.05};
match_boss({2, WorldLev}) when WorldLev >= 156 andalso WorldLev =< 160 -> {89358, 23, [{25,200}], [{80234,8}], 3.1};
match_boss({2, WorldLev}) when WorldLev >= 161 andalso WorldLev =< 165 -> {89358, 24, [{25,200}], [{80234,8}], 3.15};
match_boss({2, WorldLev}) when WorldLev >= 166 andalso WorldLev =< 170 -> {89358, 25, [{25,200}], [{80234,8}], 3.2};
match_boss({2, WorldLev}) when WorldLev >= 171 andalso WorldLev =< 175 -> {89358, 26, [{25,200}], [{80234,8}], 3.25};
match_boss({2, WorldLev}) when WorldLev >= 176 andalso WorldLev =< 180 -> {89358, 27, [{25,200}], [{80234,8}], 3.3};
match_boss({2, WorldLev}) when WorldLev >= 181 andalso WorldLev =< 185 -> {89358, 28, [{25,200}], [{80234,8}], 3.35};
match_boss({2, WorldLev}) when WorldLev >= 186 andalso WorldLev =< 190 -> {89358, 29, [{25,200}], [{80234,8}], 3.4};
match_boss({2, WorldLev}) when WorldLev >= 191 andalso WorldLev =< 195 -> {89358, 30, [{25,200}], [{80234,8}], 3.45};
match_boss({2, WorldLev}) when WorldLev >= 196 andalso WorldLev =< 200 -> {89358, 31, [{25,200}], [{80234,8}], 3.5};
match_boss(_Info)-> ?ERR("match_boss_data_not_exist===>~w", [_Info]), undefined.

rank_reward(Rank) when Rank >= 0 andalso Rank =< 1 -> [{3,1000},{35,10},{50016,1}];
rank_reward(Rank) when Rank >= 1 andalso Rank =< 5 -> [{3,800},{35,8},{50017,1}];
rank_reward(Rank) when Rank >= 5 andalso Rank =< 10 -> [{3,500},{35,5},{50018,1}];
rank_reward(Rank) when Rank >= 10 andalso Rank =< 20 -> [{3,200},{35,3}];
rank_reward(Rank) when Rank >= 20 andalso Rank =< 50 -> [{3,150},{35,2}];
rank_reward(Rank) when Rank >= 50 andalso Rank =< 80 -> [{3,100},{35,1}];
rank_reward(Rank) when Rank >= 80 andalso Rank =< 100 -> [{3,50}];
rank_reward(_Info)-> ?ERR("rank_reward_data_not_exist===>~w", [_Info]), undefined.

all_rank()->[{80, 100}, {50, 80}, {20, 50}, {10, 20}, {5, 10}, {1, 5}, {0, 1}].