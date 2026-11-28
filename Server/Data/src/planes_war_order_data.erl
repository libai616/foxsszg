%%----------------------------------------------------
%% 此文件由数据工具生成 planes_war_order_data.xml
%% 位面战令配置数据
%%----------------------------------------------------
-module(planes_war_order_data).
-export([
	get_const/1,
	get_lev/1,
	lev_reward_list/1,
	get_lev_reward/1,
	get_rmb_lev_reward/1,
	get_period_day/1,
	get_score/1,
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

get_const(open_srv_day) -> 15; %% ?T("开服天数限制")
get_const(limit_lev) -> 80; %% ?T("玩家等级限制")
get_const(rule_desc) -> 1; %% ?T("活动规则：\n1、参加位面征战，战胜每层最终boss，获取大量征战积分，获得超值奖励\n2、更多的奖励，可通过付费购买进阶卡解锁\n3、活动周期为44天，周期结束后，积分进度会被清除，请及时参与玩法，领取相应奖励！")
get_const(rule_desc_2) -> 1; %% ?T("第一层boss积分为100分\n第二层boss积分为250分\n第三层boss积分为400分")
get_const(warn_desc) -> 1; %% ?T("活动将于     %s     后结束\n活动结束后，进度将会清除。\n请及时完成任务，以免错过奖励！")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

get_lev({2, Exp}) when Exp >= 12000 -> 31;
get_lev({2, Exp}) when Exp >= 11600 -> 30;
get_lev({2, Exp}) when Exp >= 11200 -> 29;
get_lev({2, Exp}) when Exp >= 10800 -> 28;
get_lev({2, Exp}) when Exp >= 10400 -> 27;
get_lev({2, Exp}) when Exp >= 10000 -> 26;
get_lev({2, Exp}) when Exp >= 9600 -> 25;
get_lev({2, Exp}) when Exp >= 9200 -> 24;
get_lev({2, Exp}) when Exp >= 8800 -> 23;
get_lev({2, Exp}) when Exp >= 8400 -> 22;
get_lev({2, Exp}) when Exp >= 8000 -> 21;
get_lev({2, Exp}) when Exp >= 7600 -> 20;
get_lev({2, Exp}) when Exp >= 7200 -> 19;
get_lev({2, Exp}) when Exp >= 6800 -> 18;
get_lev({2, Exp}) when Exp >= 6400 -> 17;
get_lev({2, Exp}) when Exp >= 6000 -> 16;
get_lev({2, Exp}) when Exp >= 5600 -> 15;
get_lev({2, Exp}) when Exp >= 5200 -> 14;
get_lev({2, Exp}) when Exp >= 4800 -> 13;
get_lev({2, Exp}) when Exp >= 4400 -> 12;
get_lev({2, Exp}) when Exp >= 4000 -> 11;
get_lev({2, Exp}) when Exp >= 3600 -> 10;
get_lev({2, Exp}) when Exp >= 3200 -> 9;
get_lev({2, Exp}) when Exp >= 2800 -> 8;
get_lev({2, Exp}) when Exp >= 2400 -> 7;
get_lev({2, Exp}) when Exp >= 2000 -> 6;
get_lev({2, Exp}) when Exp >= 1600 -> 5;
get_lev({2, Exp}) when Exp >= 1200 -> 4;
get_lev({2, Exp}) when Exp >= 800 -> 3;
get_lev({2, Exp}) when Exp >= 400 -> 2;
get_lev({2, Exp}) when Exp >= 0 -> 1;
get_lev({1, Exp}) when Exp >= 12000 -> 31;
get_lev({1, Exp}) when Exp >= 11600 -> 30;
get_lev({1, Exp}) when Exp >= 11200 -> 29;
get_lev({1, Exp}) when Exp >= 10800 -> 28;
get_lev({1, Exp}) when Exp >= 10400 -> 27;
get_lev({1, Exp}) when Exp >= 10000 -> 26;
get_lev({1, Exp}) when Exp >= 9600 -> 25;
get_lev({1, Exp}) when Exp >= 9200 -> 24;
get_lev({1, Exp}) when Exp >= 8800 -> 23;
get_lev({1, Exp}) when Exp >= 8400 -> 22;
get_lev({1, Exp}) when Exp >= 8000 -> 21;
get_lev({1, Exp}) when Exp >= 7600 -> 20;
get_lev({1, Exp}) when Exp >= 7200 -> 19;
get_lev({1, Exp}) when Exp >= 6800 -> 18;
get_lev({1, Exp}) when Exp >= 6400 -> 17;
get_lev({1, Exp}) when Exp >= 6000 -> 16;
get_lev({1, Exp}) when Exp >= 5600 -> 15;
get_lev({1, Exp}) when Exp >= 5200 -> 14;
get_lev({1, Exp}) when Exp >= 4800 -> 13;
get_lev({1, Exp}) when Exp >= 4400 -> 12;
get_lev({1, Exp}) when Exp >= 4000 -> 11;
get_lev({1, Exp}) when Exp >= 3600 -> 10;
get_lev({1, Exp}) when Exp >= 3200 -> 9;
get_lev({1, Exp}) when Exp >= 2800 -> 8;
get_lev({1, Exp}) when Exp >= 2400 -> 7;
get_lev({1, Exp}) when Exp >= 2000 -> 6;
get_lev({1, Exp}) when Exp >= 1600 -> 5;
get_lev({1, Exp}) when Exp >= 1200 -> 4;
get_lev({1, Exp}) when Exp >= 800 -> 3;
get_lev({1, Exp}) when Exp >= 400 -> 2;
get_lev({1, Exp}) when Exp >= 0 -> 1;
get_lev(_)->0.

lev_reward_list(2) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31];
lev_reward_list(1) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31];
lev_reward_list(_)->[].

get_lev_reward({1, 1}) -> [{10602,2}];
get_lev_reward({1, 2}) -> [{10040,5}];
get_lev_reward({1, 3}) -> [{10040,5}];
get_lev_reward({1, 4}) -> [{10040,5}];
get_lev_reward({1, 5}) -> [{10040,5}];
get_lev_reward({1, 6}) -> [{10602,2}];
get_lev_reward({1, 7}) -> [{10040,10}];
get_lev_reward({1, 8}) -> [{10040,10}];
get_lev_reward({1, 9}) -> [{10040,10}];
get_lev_reward({1, 10}) -> [{10040,10}];
get_lev_reward({1, 11}) -> [{10602,2}];
get_lev_reward({1, 12}) -> [{10040,15}];
get_lev_reward({1, 13}) -> [{10040,15}];
get_lev_reward({1, 14}) -> [{10040,15}];
get_lev_reward({1, 15}) -> [{10040,15}];
get_lev_reward({1, 16}) -> [{10602,2}];
get_lev_reward({1, 17}) -> [{10040,20}];
get_lev_reward({1, 18}) -> [{10040,20}];
get_lev_reward({1, 19}) -> [{10040,20}];
get_lev_reward({1, 20}) -> [{10040,20}];
get_lev_reward({1, 21}) -> [{10602,2}];
get_lev_reward({1, 22}) -> [{10040,25}];
get_lev_reward({1, 23}) -> [{10040,25}];
get_lev_reward({1, 24}) -> [{10040,25}];
get_lev_reward({1, 25}) -> [{10040,25}];
get_lev_reward({1, 26}) -> [{10603,2}];
get_lev_reward({1, 27}) -> [{10040,30}];
get_lev_reward({1, 28}) -> [{10040,30}];
get_lev_reward({1, 29}) -> [{10040,30}];
get_lev_reward({1, 30}) -> [{10040,30}];
get_lev_reward({1, 31}) -> [{10603,4}];
get_lev_reward({2, 1}) -> [{10602,2}];
get_lev_reward({2, 2}) -> [{10040,5}];
get_lev_reward({2, 3}) -> [{10040,5}];
get_lev_reward({2, 4}) -> [{10040,5}];
get_lev_reward({2, 5}) -> [{10040,5}];
get_lev_reward({2, 6}) -> [{10602,2}];
get_lev_reward({2, 7}) -> [{10040,10}];
get_lev_reward({2, 8}) -> [{10040,10}];
get_lev_reward({2, 9}) -> [{10040,10}];
get_lev_reward({2, 10}) -> [{10040,10}];
get_lev_reward({2, 11}) -> [{10602,2}];
get_lev_reward({2, 12}) -> [{10040,15}];
get_lev_reward({2, 13}) -> [{10040,15}];
get_lev_reward({2, 14}) -> [{10040,15}];
get_lev_reward({2, 15}) -> [{10040,15}];
get_lev_reward({2, 16}) -> [{10602,2}];
get_lev_reward({2, 17}) -> [{10040,20}];
get_lev_reward({2, 18}) -> [{10040,20}];
get_lev_reward({2, 19}) -> [{10040,20}];
get_lev_reward({2, 20}) -> [{10040,20}];
get_lev_reward({2, 21}) -> [{10602,2}];
get_lev_reward({2, 22}) -> [{10040,25}];
get_lev_reward({2, 23}) -> [{10040,25}];
get_lev_reward({2, 24}) -> [{10040,25}];
get_lev_reward({2, 25}) -> [{10040,25}];
get_lev_reward({2, 26}) -> [{10603,2}];
get_lev_reward({2, 27}) -> [{10040,30}];
get_lev_reward({2, 28}) -> [{10040,30}];
get_lev_reward({2, 29}) -> [{10040,30}];
get_lev_reward({2, 30}) -> [{10040,30}];
get_lev_reward({2, 31}) -> [{10603,4}];
get_lev_reward(_)->[].

get_rmb_lev_reward({1, 1}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({1, 2}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({1, 3}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({1, 4}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({1, 5}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({1, 6}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({1, 7}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({1, 8}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({1, 9}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({1, 10}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({1, 11}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({1, 12}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({1, 13}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({1, 14}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({1, 15}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({1, 16}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({1, 17}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({1, 18}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({1, 19}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({1, 20}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({1, 21}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({1, 22}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({1, 23}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({1, 24}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({1, 25}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({1, 26}) -> [{10603,4},{3,1000}];
get_rmb_lev_reward({1, 27}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({1, 28}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({1, 29}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({1, 30}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({1, 31}) -> [{10603,8},{3,1000}];
get_rmb_lev_reward({2, 1}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({2, 2}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({2, 3}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({2, 4}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({2, 5}) -> [{10040,20},{3,100}];
get_rmb_lev_reward({2, 6}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({2, 7}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({2, 8}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({2, 9}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({2, 10}) -> [{10040,40},{3,100}];
get_rmb_lev_reward({2, 11}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({2, 12}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({2, 13}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({2, 14}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({2, 15}) -> [{10040,60},{3,100}];
get_rmb_lev_reward({2, 16}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({2, 17}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({2, 18}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({2, 19}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({2, 20}) -> [{10040,80},{3,100}];
get_rmb_lev_reward({2, 21}) -> [{10603,2},{3,1000}];
get_rmb_lev_reward({2, 22}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({2, 23}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({2, 24}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({2, 25}) -> [{10040,100},{3,100}];
get_rmb_lev_reward({2, 26}) -> [{10603,4},{3,1000}];
get_rmb_lev_reward({2, 27}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({2, 28}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({2, 29}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({2, 30}) -> [{10040,120},{3,100}];
get_rmb_lev_reward({2, 31}) -> [{10603,8},{3,1000}];
get_rmb_lev_reward(_)->[].

get_period_day(1) -> 44;
get_period_day(2) -> 44;
get_period_day(_Info)-> ?ERR("get_period_day_data_not_exist===>~w", [_Info]), undefined.

get_score({1, 1, 1}) -> 200;
get_score({1, 2, 1}) -> 400;
get_score({1, 3, 1}) -> 150;
get_score({1, 3, 2}) -> 150;
get_score({2, 1, 1}) -> 200;
get_score({2, 2, 1}) -> 400;
get_score({2, 3, 1}) -> 150;
get_score({2, 3, 2}) -> 150;
get_score(_)->0.

max_period()->2.

period_name(1) -> ?T("征战之证");
period_name(2) -> ?T("征战之证");
period_name(_Info)-> ?ERR("period_name_data_not_exist===>~w", [_Info]), undefined.

charge({1, 910}) -> 101;
charge({2, 910}) -> 201;
charge(_)->undefined.


get_card_award(_)->[].

get_buy_get(1) -> 2000;
get_buy_get(2) -> 2000;
get_buy_get(_)->0.