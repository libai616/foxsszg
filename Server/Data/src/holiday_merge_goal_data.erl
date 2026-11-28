%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_merge_goal_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_merge_goal_data).
-export([
	get_const/1,
	score_pro_list/0,
	get_score_award/1,
	get_interval/1,
	get_all_interval/0,
	get_all_lev/0
]).
-include("common.hrl").

get_const(base_max_score) -> 100000; %% ?T("基础目标")
get_const(goal_base_id) -> 80239; %% ?T("合服积分id")
get_const(goal_gift_id) -> 80240; %% ?T("合服礼包id")
get_const(goal_score) -> 1; %% ?T("礼包增加积分")
get_const(game_rule) -> 1; %% ?T("1、合服活动期间，全服玩家可以在合服任务活动中完成合服任务，每完成一个任务，即可贡献10点合服积分\n2、合服积分达到目标值即可打开宝箱领取奖励！\n3、丰厚的宝箱奖励一共七档，等你来拿，全服玩家请一起努力哦！")
get_const(_)->undefined.

score_pro_list()->[{1, 1, 999999, 1000}].

get_score_award(1) -> {160, [{10403,3}]};
get_score_award(2) -> {300, [{37002,1}]};
get_score_award(3) -> {440, [{10408,3}]};
get_score_award(4) -> {580, [{14001,1}]};
get_score_award(5) -> {720, [{3,888}]};
get_score_award(6) -> {860, [{10603,1}]};
get_score_award(7) -> {1000, [{29905,50}]};
get_score_award(_Info)-> ?ERR("get_score_award_data_not_exist===>~w", [_Info]), undefined.

get_interval(1) -> {160, 900, 24};
get_interval(2) -> {140, 900, 24};
get_interval(3) -> {140, 900, 24};
get_interval(4) -> {140, 900, 24};
get_interval(5) -> {140, 900, 24};
get_interval(6) -> {140, 900, 24};
get_interval(7) -> {140, 900, 20};
get_interval(_Info)-> ?ERR("get_interval_data_not_exist===>~w", [_Info]), undefined.

get_all_interval()->[{7, 140}, {6, 140}, {5, 140}, {4, 140}, {3, 140}, {2, 140}, {1, 160}].

get_all_lev()->[{7, 1000}, {6, 860}, {5, 720}, {4, 580}, {3, 440}, {2, 300}, {1, 160}].