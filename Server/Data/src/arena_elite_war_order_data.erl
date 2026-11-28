%%----------------------------------------------------
%% 此文件由数据工具生成 arena_elite_war_order_data.xml
%% 精英赛战令配置数据
%%----------------------------------------------------
-module(arena_elite_war_order_data).
-export([
	get_const/1,
	get_lev/1,
	lev_reward_list/1,
	get_lev_reward/1,
	get_rmb_lev_reward/1,
	get_period_day/1,
	max_period/0,
	period_name/1,
	charge/1,
	get_card_award/1,
	get_buy_get/1
]).
-include("common.hrl").
-include("war_order.hrl").
-include("gain.hrl").
-include("quest.hrl").

get_const(rule_desc) -> 1; %% ?T("活动规则：\n1、参加段位赛获取指定胜场可以获得超值奖励\n2、付费购买进阶卡可解锁进阶奖励，并获得【王者之辉】限时称号\n3、活动结束后，胜场进度会被清除，请及时完成任务，领取相应奖励！")
get_const(warn_desc) -> 1; %% ?T("活动将于     %s     后结束\n活动结束后，胜场进度将会清除。\n请及时完成任务，以免错过奖励！")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

get_lev({2, Exp}) when Exp >= 80 -> 17;
get_lev({2, Exp}) when Exp >= 75 -> 16;
get_lev({2, Exp}) when Exp >= 70 -> 15;
get_lev({2, Exp}) when Exp >= 65 -> 14;
get_lev({2, Exp}) when Exp >= 60 -> 13;
get_lev({2, Exp}) when Exp >= 55 -> 12;
get_lev({2, Exp}) when Exp >= 50 -> 11;
get_lev({2, Exp}) when Exp >= 45 -> 10;
get_lev({2, Exp}) when Exp >= 40 -> 9;
get_lev({2, Exp}) when Exp >= 35 -> 8;
get_lev({2, Exp}) when Exp >= 30 -> 7;
get_lev({2, Exp}) when Exp >= 25 -> 6;
get_lev({2, Exp}) when Exp >= 20 -> 5;
get_lev({2, Exp}) when Exp >= 15 -> 4;
get_lev({2, Exp}) when Exp >= 10 -> 3;
get_lev({2, Exp}) when Exp >= 5 -> 2;
get_lev({2, Exp}) when Exp >= 1 -> 1;
get_lev({1, Exp}) when Exp >= 100 -> 21;
get_lev({1, Exp}) when Exp >= 95 -> 20;
get_lev({1, Exp}) when Exp >= 90 -> 19;
get_lev({1, Exp}) when Exp >= 85 -> 18;
get_lev({1, Exp}) when Exp >= 80 -> 17;
get_lev({1, Exp}) when Exp >= 75 -> 16;
get_lev({1, Exp}) when Exp >= 70 -> 15;
get_lev({1, Exp}) when Exp >= 65 -> 14;
get_lev({1, Exp}) when Exp >= 60 -> 13;
get_lev({1, Exp}) when Exp >= 55 -> 12;
get_lev({1, Exp}) when Exp >= 50 -> 11;
get_lev({1, Exp}) when Exp >= 45 -> 10;
get_lev({1, Exp}) when Exp >= 40 -> 9;
get_lev({1, Exp}) when Exp >= 35 -> 8;
get_lev({1, Exp}) when Exp >= 30 -> 7;
get_lev({1, Exp}) when Exp >= 25 -> 6;
get_lev({1, Exp}) when Exp >= 20 -> 5;
get_lev({1, Exp}) when Exp >= 15 -> 4;
get_lev({1, Exp}) when Exp >= 10 -> 3;
get_lev({1, Exp}) when Exp >= 5 -> 2;
get_lev({1, Exp}) when Exp >= 1 -> 1;
get_lev(_)->0.

lev_reward_list(2) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17];
lev_reward_list(1) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21];
lev_reward_list(_)->[].

get_lev_reward({1, 1}) -> [{10403,1}];
get_lev_reward({1, 2}) -> [{27,200}];
get_lev_reward({1, 3}) -> [{10450,200}];
get_lev_reward({1, 4}) -> [{27,200}];
get_lev_reward({1, 5}) -> [{14001,1}];
get_lev_reward({1, 6}) -> [{27,200}];
get_lev_reward({1, 7}) -> [{10450,200}];
get_lev_reward({1, 8}) -> [{27,200}];
get_lev_reward({1, 9}) -> [{37002,1}];
get_lev_reward({1, 10}) -> [{27,200}];
get_lev_reward({1, 11}) -> [{10450,200}];
get_lev_reward({1, 12}) -> [{27,200}];
get_lev_reward({1, 13}) -> [{29905,50}];
get_lev_reward({1, 14}) -> [{27,200}];
get_lev_reward({1, 15}) -> [{10450,200}];
get_lev_reward({1, 16}) -> [{27,200}];
get_lev_reward({1, 17}) -> [{10603,1}];
get_lev_reward({1, 18}) -> [{27,200}];
get_lev_reward({1, 19}) -> [{10450,200}];
get_lev_reward({1, 20}) -> [{27,200}];
get_lev_reward({1, 21}) -> [{14001,1}];
get_lev_reward({2, 1}) -> [{29905,10}];
get_lev_reward({2, 2}) -> [{10403,1}];
get_lev_reward({2, 3}) -> [{10403,1}];
get_lev_reward({2, 4}) -> [{10403,1}];
get_lev_reward({2, 5}) -> [{29905,10}];
get_lev_reward({2, 6}) -> [{10403,1}];
get_lev_reward({2, 7}) -> [{10403,1}];
get_lev_reward({2, 8}) -> [{10403,1}];
get_lev_reward({2, 9}) -> [{29905,10}];
get_lev_reward({2, 10}) -> [{10403,1}];
get_lev_reward({2, 11}) -> [{10403,1}];
get_lev_reward({2, 12}) -> [{10403,1}];
get_lev_reward({2, 13}) -> [{29905,10}];
get_lev_reward({2, 14}) -> [{10403,1}];
get_lev_reward({2, 15}) -> [{10403,1}];
get_lev_reward({2, 16}) -> [{10403,1}];
get_lev_reward({2, 17}) -> [{10603,1}];
get_lev_reward(_)->[].

get_rmb_lev_reward({1, 1}) -> [{14001,1},{10450,1000}];
get_rmb_lev_reward({1, 2}) -> [{27,500}];
get_rmb_lev_reward({1, 3}) -> [{10450,500}];
get_rmb_lev_reward({1, 4}) -> [{27,500}];
get_rmb_lev_reward({1, 5}) -> [{29905,50},{10450,1000}];
get_rmb_lev_reward({1, 6}) -> [{27,500}];
get_rmb_lev_reward({1, 7}) -> [{10450,500}];
get_rmb_lev_reward({1, 8}) -> [{27,500}];
get_rmb_lev_reward({1, 9}) -> [{14001,1},{10450,1000}];
get_rmb_lev_reward({1, 10}) -> [{27,500}];
get_rmb_lev_reward({1, 11}) -> [{10450,500}];
get_rmb_lev_reward({1, 12}) -> [{27,500}];
get_rmb_lev_reward({1, 13}) -> [{10603,1},{10450,1000}];
get_rmb_lev_reward({1, 14}) -> [{27,500}];
get_rmb_lev_reward({1, 15}) -> [{10450,500}];
get_rmb_lev_reward({1, 16}) -> [{27,500}];
get_rmb_lev_reward({1, 17}) -> [{29905,50},{10450,1000}];
get_rmb_lev_reward({1, 18}) -> [{27,500}];
get_rmb_lev_reward({1, 19}) -> [{10450,500}];
get_rmb_lev_reward({1, 20}) -> [{27,500}];
get_rmb_lev_reward({1, 21}) -> [{39058,1},{10450,1000}];
get_rmb_lev_reward({2, 1}) -> [{29905,50},{28,50}];
get_rmb_lev_reward({2, 2}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 3}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 4}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 5}) -> [{14001,1},{28,50}];
get_rmb_lev_reward({2, 6}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 7}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 8}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 9}) -> [{29905,50},{28,50}];
get_rmb_lev_reward({2, 10}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 11}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 12}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 13}) -> [{14001,1},{28,50}];
get_rmb_lev_reward({2, 14}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 15}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 16}) -> [{29905,5},{28,10}];
get_rmb_lev_reward({2, 17}) -> [{39056,1},{28,50}];
get_rmb_lev_reward(_)->[].

get_period_day(1) -> 30;
get_period_day(2) -> 30;
get_period_day(_Info)-> ?ERR("get_period_day_data_not_exist===>~w", [_Info]), undefined.

max_period()->2.

period_name(1) -> ?T("王者之证");
period_name(2) -> ?T("王者之证");
period_name(_Info)-> ?ERR("period_name_data_not_exist===>~w", [_Info]), undefined.

charge({1, 909}) -> 101;
charge({2, 909}) -> 201;
charge(_)->undefined.

get_card_award({1, 101}) -> [{3,980},{50916,1}];
get_card_award({2, 201}) -> [{3,980},{50916,1}];
get_card_award(_)->[].

get_buy_get(1) -> 20;
get_buy_get(2) -> 20;
get_buy_get(_)->0.