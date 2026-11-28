%%----------------------------------------------------
%% 此文件由数据工具生成 monopoly_dungeons_data.xml
%% 配置数据
%%----------------------------------------------------
-module(monopoly_dungeons_data).
-export([
	get_const/1,
	get_boss_list/0,
	get_boss_develop/1,
	get_drop/1,
	get_reward/1,
	get_reward_dps/1,
	get_rank_reward/1,
	get_main_partner/1,
	get_main_buff/1
]).
-include("common.hrl").

get_const(monopoly_combat_id) -> [80245]; %% ?T("挑战券id")
get_const(monopoly_follow_combat_id) -> [4]; %% ?T("可追击的Boss_id")
get_const(monopoly_buff_max) -> [{attack, 1000000},{hp_max, 10000000}]; %% ?T("最大数值")
get_const(day_worship_max) -> [20]; %% ?T("每日点赞上限")
get_const(worship_reward) -> [{1,10000}]; %% ?T("点赞奖励")
get_const(_)->undefined.

get_boss_list()->[{4, 4, 910404}, {4, 3, 910403}, {4, 2, 910402}, {4, 1, 910401}, {3, 4, 910304}, {3, 3, 910303}, {3, 2, 910302}, {3, 1, 910301}, {2, 4, 910204}, {2, 3, 910203}, {2, 2, 910202}, {2, 1, 910201}, {1, 4, 910104}, {1, 3, 910103}, {1, 2, 910102}, {1, 1, 910101}].

get_boss_develop({1, 1}) -> 400;
get_boss_develop({1, 2}) -> 800;
get_boss_develop({1, 3}) -> 1200;
get_boss_develop({1, 4}) -> 1600;
get_boss_develop({2, 1}) -> 400;
get_boss_develop({2, 2}) -> 800;
get_boss_develop({2, 3}) -> 1200;
get_boss_develop({2, 4}) -> 1600;
get_boss_develop({3, 1}) -> 400;
get_boss_develop({3, 2}) -> 800;
get_boss_develop({3, 3}) -> 1200;
get_boss_develop({3, 4}) -> 1600;
get_boss_develop({4, 1}) -> 400;
get_boss_develop({4, 2}) -> 800;
get_boss_develop({4, 3}) -> 1200;
get_boss_develop({4, 4}) -> 1600;
get_boss_develop(_Info)-> ?ERR("get_boss_develop_data_not_exist===>~w", [_Info]), undefined.

get_drop({1, 1}) -> [{80244,5},{10,100}];
get_drop({1, 2}) -> [{80244,5},{10,100}];
get_drop({1, 3}) -> [{80244,5},{10,100}];
get_drop({1, 4}) -> [{80244,5},{10,100}];
get_drop({2, 1}) -> [{80244,5},{10,100}];
get_drop({2, 2}) -> [{80244,5},{10,100}];
get_drop({2, 3}) -> [{80244,5},{10,100}];
get_drop({2, 4}) -> [{80244,5},{10,100}];
get_drop({3, 1}) -> [{80244,5},{10,100}];
get_drop({3, 2}) -> [{80244,5},{10,100}];
get_drop({3, 3}) -> [{80244,5},{10,100}];
get_drop({3, 4}) -> [{80244,5},{10,100}];
get_drop({4, 1}) -> [{80244,5},{10,100}];
get_drop({4, 2}) -> [{80244,5},{10,100}];
get_drop({4, 3}) -> [{80244,5},{10,100}];
get_drop({4, 4}) -> [{80244,5},{10,100}];
get_drop(_Info)-> ?ERR("get_drop_data_not_exist===>~w", [_Info]), undefined.

get_reward({1, 1}) -> [{80244,100},{36,10},{10,1000}];
get_reward({1, 2}) -> [{80244,150},{36,20},{10,1500}];
get_reward({1, 3}) -> [{80244,200},{36,30},{10,2000}];
get_reward({1, 4}) -> [{80244,300},{36,50},{10,3000}];
get_reward({2, 1}) -> [{80244,100},{36,10},{10,1000}];
get_reward({2, 2}) -> [{80244,150},{36,20},{10,1500}];
get_reward({2, 3}) -> [{80244,200},{36,30},{10,2000}];
get_reward({2, 4}) -> [{80244,300},{36,50},{10,3000}];
get_reward({3, 1}) -> [{80244,100},{36,10},{10,1000}];
get_reward({3, 2}) -> [{80244,150},{36,20},{10,1500}];
get_reward({3, 3}) -> [{80244,200},{36,30},{10,2000}];
get_reward({3, 4}) -> [{80244,300},{36,50},{10,3000}];
get_reward({4, 1}) -> [{80244,100},{36,10},{10,1000}];
get_reward({4, 2}) -> [{80244,150},{36,20},{10,1500}];
get_reward({4, 3}) -> [{80244,200},{36,30},{10,2000}];
get_reward({4, 4}) -> [{80244,300},{36,50},{10,3000}];
get_reward(_Info)-> ?ERR("get_reward_data_not_exist===>~w", [_Info]), undefined.

get_reward_dps(1) -> 1466844622;
get_reward_dps(2) -> 1817446695;
get_reward_dps(3) -> 2289610341;
get_reward_dps(4) -> 2721564168;
get_reward_dps(_Info)-> ?ERR("get_reward_dps_data_not_exist===>~w", [_Info]), undefined.

get_rank_reward({1, 1}) -> {[{14001,5},{10403,30},{39047,8}], ?T("魔女之森")};
get_rank_reward({1, 2}) -> {[{14001,4},{10403,24},{39047,6}], ?T("魔女之森")};
get_rank_reward({1, 3}) -> {[{14001,3},{10403,18},{39047,4}], ?T("魔女之森")};
get_rank_reward({1, 4}) -> {[{14001,2},{10403,12},{39047,2}], ?T("魔女之森")};
get_rank_reward({1, 5}) -> {[{14001,2},{10403,12},{39047,2}], ?T("魔女之森")};
get_rank_reward({2, 1}) -> {[{14001,5},{10403,30},{39047,8}], ?T("蔷薇庭院")};
get_rank_reward({2, 2}) -> {[{14001,4},{10403,24},{39047,6}], ?T("蔷薇庭院")};
get_rank_reward({2, 3}) -> {[{14001,3},{10403,18},{39047,4}], ?T("蔷薇庭院")};
get_rank_reward({2, 4}) -> {[{14001,2},{10403,12},{39047,2}], ?T("蔷薇庭院")};
get_rank_reward({2, 5}) -> {[{14001,2},{10403,12},{39047,2}], ?T("蔷薇庭院")};
get_rank_reward({3, 1}) -> {[{14001,5},{10403,30},{39047,8}], ?T("魔王之城")};
get_rank_reward({3, 2}) -> {[{14001,4},{10403,24},{39047,6}], ?T("魔王之城")};
get_rank_reward({3, 3}) -> {[{14001,3},{10403,18},{39047,4}], ?T("魔王之城")};
get_rank_reward({3, 4}) -> {[{14001,2},{10403,12},{39047,2}], ?T("魔王之城")};
get_rank_reward({3, 5}) -> {[{14001,2},{10403,12},{39047,2}], ?T("魔王之城")};
get_rank_reward({4, 1}) -> {[{14001,5},{10403,30},{39047,8}], ?T("时之隙间")};
get_rank_reward({4, 2}) -> {[{14001,4},{10403,24},{39047,6}], ?T("时之隙间")};
get_rank_reward({4, 3}) -> {[{14001,3},{10403,18},{39047,4}], ?T("时之隙间")};
get_rank_reward({4, 4}) -> {[{14001,2},{10403,12},{39047,2}], ?T("时之隙间")};
get_rank_reward({4, 5}) -> {[{14001,2},{10403,12},{39047,2}], ?T("时之隙间")};
get_rank_reward(_Info)-> ?ERR("get_rank_reward_data_not_exist===>~w", [_Info]), undefined.

get_main_partner(1) -> [50509,30509,10502];
get_main_partner(2) -> [50504,10510,20510];
get_main_partner(3) -> [40506,30508,20509];
get_main_partner(4) -> [40503,30510,20508];
get_main_partner(_Info)-> ?ERR("get_main_partner_data_not_exist===>~w", [_Info]), undefined.

get_main_buff(1) -> {[50509,30509,10502], [670011]};
get_main_buff(2) -> {[50504,10510,20510], [670011]};
get_main_buff(3) -> {[40506,30508,20509], [670011]};
get_main_buff(4) -> {[40503,30510,20508], [670011]};
get_main_buff(_Info)-> ?ERR("get_main_buff_data_not_exist===>~w", [_Info]), undefined.