%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_practise_tower_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_practise_tower_data).
-export([
	get_const/1,
	get_boss_id/1,
	get_buff_ext/1,
	get_reward/1,
	get_reward_rank/1
]).
-include("common.hrl").

get_const(holiday_practise_tower_free_time) -> 4; %% ?T("每日免费次数")
get_const(holiday_practise_tower_buy_time) -> 4; %% ?T("每日可购买次数")
get_const(holiday_practise_tower_max_buy_time) -> 8; %% ?T("每日可购买次数最大值")
get_const(holiday_practise_tower_reset_time) -> 15; %% ?T("每日重新挑战次数")
get_const(rules) -> 1; %% ?T("<div fontcolor=#c23f35>活动规则：</div>\n1、活动期间，布阵英雄挑战武神殿，击杀每层Boss可领取丰厚奖励！\n2、每次挑战消耗1点挑战次数，每场战斗对Boss造成伤害将被继承，Boss生命值为0则视为成功击杀（非Boss的单位的生命值损失不会被继承）\n3、战斗结束后若对战斗结果不满意，可选择重新挑战，重新挑战不额外消耗挑战次数\n4、排行榜根据各位冒险者大人最大通关层数排名，最大通关层数相同则视较先到达成者排名靠前\n5、活动排行奖励将在活动结束后进行邮件发放，请注意查收\n6、活动在结束后仍会公示一天，期间无法进行挑战，请各位冒险大大努力通关吧！")
get_const(holiday_practise_tower_buy_loss) -> [{3,100}]; %% ?T("购买挑战次数消耗")
get_const(item_show) -> [{25911,50},{24909,50},{50037,1},{3,3000}]; %% ?T("奖励展示")
get_const(special_floor) -> [5,10,15,20,25,30,35,40]; %% ?T("特殊楼层节点")
get_const(holiday_practise_tower_max_rank) -> 200; %% ?T("排行榜最大数量")
get_const(_)->undefined.

get_boss_id(1) -> 97300;
get_boss_id(2) -> 97301;
get_boss_id(3) -> 97302;
get_boss_id(4) -> 97303;
get_boss_id(5) -> 97304;
get_boss_id(6) -> 97305;
get_boss_id(7) -> 97306;
get_boss_id(8) -> 97307;
get_boss_id(9) -> 97308;
get_boss_id(10) -> 97309;
get_boss_id(11) -> 97310;
get_boss_id(12) -> 97311;
get_boss_id(13) -> 97312;
get_boss_id(14) -> 97313;
get_boss_id(15) -> 97314;
get_boss_id(16) -> 97315;
get_boss_id(17) -> 97316;
get_boss_id(18) -> 97317;
get_boss_id(19) -> 97318;
get_boss_id(20) -> 97319;
get_boss_id(21) -> 97320;
get_boss_id(22) -> 97321;
get_boss_id(23) -> 97322;
get_boss_id(24) -> 97323;
get_boss_id(25) -> 97324;
get_boss_id(26) -> 97325;
get_boss_id(27) -> 97326;
get_boss_id(28) -> 97327;
get_boss_id(29) -> 97328;
get_boss_id(30) -> 97329;
get_boss_id(31) -> 97330;
get_boss_id(32) -> 97331;
get_boss_id(33) -> 97332;
get_boss_id(34) -> 97333;
get_boss_id(35) -> 97334;
get_boss_id(36) -> 97335;
get_boss_id(37) -> 97336;
get_boss_id(38) -> 97337;
get_boss_id(39) -> 97338;
get_boss_id(40) -> 97339;
get_boss_id(_Info)-> ?ERR("get_boss_id_data_not_exist===>~w", [_Info]), undefined.

get_buff_ext(1) -> {30000, [{atk_per,150}], [10512,30508]};
get_buff_ext(2) -> {37000, [{atk_per,150}], [10512,30508]};
get_buff_ext(3) -> {44000, [{atk_per,150}], [10512,30508]};
get_buff_ext(4) -> {51000, [{atk_per,150}], [10512,30508]};
get_buff_ext(5) -> {58000, [{atk_per,150}], [10512,30508]};
get_buff_ext(6) -> {65000, [{atk_per,150}], [10512,30508]};
get_buff_ext(7) -> {72000, [{atk_per,150}], [10512,30508]};
get_buff_ext(8) -> {79000, [{atk_per,150}], [10512,30508]};
get_buff_ext(9) -> {86000, [{atk_per,150}], [10512,30508]};
get_buff_ext(10) -> {93000, [{atk_per,150}], [10512,30508]};
get_buff_ext(11) -> {100000, [{atk_per,150}], [10512,30508]};
get_buff_ext(12) -> {107000, [{atk_per,150}], [10512,30508]};
get_buff_ext(13) -> {114000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(14) -> {121000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(15) -> {128000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(16) -> {135000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(17) -> {142000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(18) -> {149000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(19) -> {156000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(20) -> {163000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(21) -> {170000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(22) -> {177000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(23) -> {184000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(24) -> {191000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(25) -> {198000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(26) -> {205000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(27) -> {212000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(28) -> {219000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(29) -> {226000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(30) -> {233000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(31) -> {240000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(32) -> {247000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(33) -> {254000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(34) -> {261000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(35) -> {268000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(36) -> {275000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(37) -> {282000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(38) -> {289000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(39) -> {296000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(40) -> {303000, [{atk_per,150}], [10512,30508,40503,50502]};
get_buff_ext(_Info)-> ?ERR("get_buff_ext_data_not_exist===>~w", [_Info]), undefined.

get_reward(1) -> [{10403,1}];
get_reward(2) -> [{3,50}];
get_reward(3) -> [{3,50}];
get_reward(4) -> [{3,50}];
get_reward(5) -> [{10403,5}];
get_reward(6) -> [{3,50}];
get_reward(7) -> [{3,50}];
get_reward(8) -> [{3,50}];
get_reward(9) -> [{3,50}];
get_reward(10) -> [{3,200},{10403,10}];
get_reward(11) -> [{3,50}];
get_reward(12) -> [{3,50}];
get_reward(13) -> [{3,50}];
get_reward(14) -> [{3,50}];
get_reward(15) -> [{10403,5}];
get_reward(16) -> [{3,50}];
get_reward(17) -> [{3,50}];
get_reward(18) -> [{3,50}];
get_reward(19) -> [{3,50}];
get_reward(20) -> [{3,300},{29905,50}];
get_reward(21) -> [{3,50}];
get_reward(22) -> [{3,50}];
get_reward(23) -> [{3,50}];
get_reward(24) -> [{3,50}];
get_reward(25) -> [{10403,5}];
get_reward(26) -> [{3,50}];
get_reward(27) -> [{3,50}];
get_reward(28) -> [{3,50}];
get_reward(29) -> [{3,50}];
get_reward(30) -> [{3,400},{24909,50}];
get_reward(31) -> [{3,50}];
get_reward(32) -> [{3,50}];
get_reward(33) -> [{3,50}];
get_reward(34) -> [{3,50}];
get_reward(35) -> [{10403,5}];
get_reward(36) -> [{3,50}];
get_reward(37) -> [{3,50}];
get_reward(38) -> [{3,50}];
get_reward(39) -> [{3,50}];
get_reward(40) -> [{3,500},{25911,50}];
get_reward(_Info)-> ?ERR("get_reward_data_not_exist===>~w", [_Info]), undefined.

get_reward_rank(Rank) when Rank >= 1 andalso Rank =< 1 -> [{3,2000},{10403,20},{50037,1}];
get_reward_rank(Rank) when Rank >= 2 andalso Rank =< 2 -> [{3,1500},{10403,15},{50037,1}];
get_reward_rank(Rank) when Rank >= 3 andalso Rank =< 3 -> [{3,1000},{10403,12},{50037,1}];
get_reward_rank(Rank) when Rank >= 4 andalso Rank =< 10 -> [{3,800},{10403,10}];
get_reward_rank(Rank) when Rank >= 11 andalso Rank =< 20 -> [{3,500},{10403,8}];
get_reward_rank(Rank) when Rank >= 21 andalso Rank =< 50 -> [{3,300},{10403,6}];
get_reward_rank(Rank) when Rank >= 51 andalso Rank =< 100 -> [{3,200},{10403,4}];
get_reward_rank(Rank) when Rank >= 101 andalso Rank =< 200 -> [{3,100},{10403,2}];
get_reward_rank(_)->undefined.