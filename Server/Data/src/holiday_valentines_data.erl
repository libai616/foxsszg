%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_valentines_data.xml
%% 情人节大作战
%%----------------------------------------------------
-module(holiday_valentines_data).
-export([
	get_const/1,
	score_pro_list/0,
	get_score_award/1,
	get_interval/1,
	get_all_interval/0,
	get_all_lev/0,
	rank_reward/1
]).
-include("common.hrl").

get_const(base_max_score) -> 100000; %% ?T("基础积分上限")
get_const(score_item_id) -> 81001; %% ?T("积分道具id")
get_const(holiday_item1) -> 81002; %% ?T("奶油道具id")
get_const(holiday_item2) -> 81003; %% ?T("糖果道具id")
get_const(holiday_item3) -> 81004; %% ?T("心形巧克力id")
get_const(holiday_score1) -> 1; %% ?T("奶油对应贡献积分")
get_const(holiday_score2) -> 5; %% ?T("糖果对应贡献积分")
get_const(holiday_score3) -> 10; %% ?T("心形巧克力对应贡献积分")
get_const(holiday_quester) -> 93018; %% ?T("情人节任务活动id")
get_const(item_gain) -> 991048; %% ?T("情人节道具获取id")
get_const(holiday_rule) -> 1; %% ?T("<div fontcolor=#fca000>活动时间：</div>2月13日至2月19日24点\n<div fontcolor=#fca000>玩法说明：</div>\n1.活动期间，通过完成情人节任务（巧克力猎人）获取道具，向巧克力蛋糕捐献道具（奶油/糖果/巧克力），可增加蛋糕经验从而提升蛋糕等级，同时也能获得<div fontcolor=#00ff00>个人积分</div>与<div fontcolor=#00ff00>积分币</div>\n2.蛋糕每提升一级，解锁的等级奖励就会更丰厚，全服可领，全民一起努力更容易获得奖励哦！\n3.捐献越多的冒险者排名越高，甜蜜积分排行榜在活动结束后会结算排行奖励，请在邮件查收哦\n4.积分币可在情人节<div fontcolor=#00ff00>积分币商城</div>兑换奖励，积分币的使用不会减少排行榜个人积分，<div fontcolor=#00ff00>2月19日24点活动结束后积分币会清零</div>，请及时使用！\n5.积分计算规则：1奶油=1积分，1糖果=5积分，1巧克力=10积分，1积分=1甜蜜积分币")
get_const(_)->undefined.

score_pro_list()->[{1, 1, 9999999, 1000}].

get_score_award(1) -> {160, [{37001,5}]};
get_score_award(2) -> {300, [{10403,2}]};
get_score_award(3) -> {440, [{37002,1}]};
get_score_award(4) -> {580, [{10403,3}]};
get_score_award(5) -> {720, [{37002,1}]};
get_score_award(6) -> {860, [{3,500}]};
get_score_award(7) -> {1000, [{29905,50}]};
get_score_award(_Info)-> ?ERR("get_score_award_data_not_exist===>~w", [_Info]), undefined.

get_interval(1) -> {160, 900, 24};
get_interval(2) -> {140, 900, 24};
get_interval(3) -> {140, 900, 24};
get_interval(4) -> {140, 900, 24};
get_interval(5) -> {140, 900, 24};
get_interval(6) -> {140, 900, 24};
get_interval(7) -> {140, 900, 23};
get_interval(_Info)-> ?ERR("get_interval_data_not_exist===>~w", [_Info]), undefined.

get_all_interval()->[{7, 140}, {6, 140}, {5, 140}, {4, 140}, {3, 140}, {2, 140}, {1, 160}].

get_all_lev()->[{7, 1000}, {6, 860}, {5, 720}, {4, 580}, {3, 440}, {2, 300}, {1, 160}].

rank_reward(Rank) when Rank >= 1 andalso Rank =< 1 -> [{50033,1},{10,5000}];
rank_reward(Rank) when Rank >= 2 andalso Rank =< 2 -> [{50033,1},{10,4000}];
rank_reward(Rank) when Rank >= 3 andalso Rank =< 3 -> [{50033,1},{10,3000}];
rank_reward(Rank) when Rank >= 4 andalso Rank =< 5 -> [{50033,1},{10,2000}];
rank_reward(Rank) when Rank >= 6 andalso Rank =< 10 -> [{50033,1},{10,1500}];
rank_reward(Rank) when Rank >= 11 andalso Rank =< 25 -> [{50033,1},{10,1000}];
rank_reward(_Info)-> ?ERR("rank_reward_data_not_exist===>~w", [_Info]), undefined.