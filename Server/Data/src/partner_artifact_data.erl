%%----------------------------------------------------
%% 此文件由数据工具生成 partner_artifact_data.xml
%% 伙伴装备配置数据
%%----------------------------------------------------
-module(partner_artifact_data).
-export([
	get_info/1,
	get_com_limit_lev/1,
	get_attr_val/1,
	get_decompound_award/1,
	get_skill_rand_info1/1,
	get_skill_rand_info2/1,
	get_skill_rand_info3/1,
	get_skill_rand_info4/1,
	get_attr_rand_info1/1,
	get_attr_rand_info2/1,
	get_attr_rand_info3/1,
	get_skill_rands/1,
	get_attr_rands/1,
	get_compound_need_num/1,
	get_compound_need_id/1,
	get_compound_need_info/1,
	get_compound_other_expend/1,
	get_constant/1
]).
-include("partner.hrl").
-include("common.hrl").
-include("attr.hrl").

get_info(10451) -> {[{10450,30},{1,20000}], val_not_exist, val_not_exist};
get_info(10452) -> {[{10450,150},{1,100000}], val_not_exist, val_not_exist};
get_info(10453) -> {[{10450,500},{1,250000}], 10, val_not_exist};
get_info(10454) -> {[{10450,1500},{1,750000}], 25, val_not_exist};
get_info(10455) -> {[{10450,3750},{1,1500000}], 15, val_not_exist};
get_info(_)->undefined.

get_com_limit_lev(10451) -> 0;
get_com_limit_lev(10452) -> 30;
get_com_limit_lev(10453) -> 40;
get_com_limit_lev(10454) -> 50;
get_com_limit_lev(10455) -> 60;
get_com_limit_lev(_Info)-> ?ERR("get_com_limit_lev_data_not_exist===>~w", [_Info]), undefined.

get_attr_val({10451, atk}) -> 146;
get_attr_val({10452, atk}) -> 293;
get_attr_val({10453, atk}) -> 587;
get_attr_val({10454, atk}) -> 1174;
get_attr_val({10455, atk}) -> 2349;
get_attr_val({10451, hp_max}) -> 1476;
get_attr_val({10452, hp_max}) -> 2953;
get_attr_val({10453, hp_max}) -> 5907;
get_attr_val({10454, hp_max}) -> 11815;
get_attr_val({10455, hp_max}) -> 23631;
get_attr_val({10451, def}) -> 21;
get_attr_val({10452, def}) -> 43;
get_attr_val({10453, def}) -> 87;
get_attr_val({10454, def}) -> 175;
get_attr_val({10455, def}) -> 351;
get_attr_val({10451, speed}) -> 10;
get_attr_val({10452, speed}) -> 20;
get_attr_val({10453, speed}) -> 30;
get_attr_val({10454, speed}) -> 40;
get_attr_val({10455, speed}) -> 50;
get_attr_val({10451, crit_rate}) -> 10;
get_attr_val({10452, crit_rate}) -> 20;
get_attr_val({10453, crit_rate}) -> 30;
get_attr_val({10454, crit_rate}) -> 40;
get_attr_val({10455, crit_rate}) -> 50;
get_attr_val({10451, crit_ratio}) -> 20;
get_attr_val({10452, crit_ratio}) -> 40;
get_attr_val({10453, crit_ratio}) -> 60;
get_attr_val({10454, crit_ratio}) -> 80;
get_attr_val({10455, crit_ratio}) -> 100;
get_attr_val({10451, atk_per}) -> 5;
get_attr_val({10452, atk_per}) -> 10;
get_attr_val({10453, atk_per}) -> 15;
get_attr_val({10454, atk_per}) -> 20;
get_attr_val({10455, atk_per}) -> 30;
get_attr_val({10451, hp_max_per}) -> 10;
get_attr_val({10452, hp_max_per}) -> 20;
get_attr_val({10453, hp_max_per}) -> 30;
get_attr_val({10454, hp_max_per}) -> 40;
get_attr_val({10455, hp_max_per}) -> 50;
get_attr_val({10451, def_per}) -> 10;
get_attr_val({10452, def_per}) -> 20;
get_attr_val({10453, def_per}) -> 30;
get_attr_val({10454, def_per}) -> 40;
get_attr_val({10455, def_per}) -> 50;
get_attr_val({10451, res}) -> 10;
get_attr_val({10452, res}) -> 20;
get_attr_val({10453, res}) -> 30;
get_attr_val({10454, res}) -> 40;
get_attr_val({10455, res}) -> 50;
get_attr_val({10451, tenacity}) -> 10;
get_attr_val({10452, tenacity}) -> 20;
get_attr_val({10453, tenacity}) -> 30;
get_attr_val({10454, tenacity}) -> 40;
get_attr_val({10455, tenacity}) -> 50;
get_attr_val({10451, dam}) -> 10;
get_attr_val({10452, dam}) -> 20;
get_attr_val({10453, dam}) -> 30;
get_attr_val({10454, dam}) -> 40;
get_attr_val({10455, dam}) -> 50;
get_attr_val(_Info)-> ?ERR("get_attr_val_data_not_exist===>~w", [_Info]), undefined.

get_decompound_award(10451) -> [{10450,60}];
get_decompound_award(10452) -> [{10450,300}];
get_decompound_award(10453) -> [{10450,1500}];
get_decompound_award(10454) -> [{10450,7500}];
get_decompound_award(10455) -> [{10450,37500}];
get_decompound_award(_Info)-> ?ERR("get_decompound_award_data_not_exist===>~w", [_Info]), undefined.

get_skill_rand_info1(10455) ->   [{[5,5], 150}, {[3,5], 850}, {[5,6], 0}, {[3,6], 0}];
get_skill_rand_info1(10454) ->   [{[5], 200}, {[3,3], 300}, {[1,5], 400}, {[3,5], 100}, {[3,6], 0}];
get_skill_rand_info1(10453) ->   [{[1,1], 500}, {[3], 400}, {[1,3], 100}];
get_skill_rand_info1(10452) ->   [{[1], 1000}];
get_skill_rand_info1(_)->[].

get_skill_rand_info2(10455) ->   [{[5,5], 0}, {[3,5], 0}, {[5,6], 200}, {[3,6], 800}];
get_skill_rand_info2(10454) ->   [{[5], 0}, {[3,3], 0}, {[1,5], 0}, {[3,5], 0}, {[3,6], 1000}];
get_skill_rand_info2(10453) ->   [{[1,1], 0}, {[3], 0}, {[1,3], 1000}];
get_skill_rand_info2(10452) ->   [{[1], 0}];
get_skill_rand_info2(_)->[].

get_skill_rand_info3(10455) ->   [{[5,5], 200}, {[3,5], 800}, {[5,6], 0}, {[3,6], 0}];
get_skill_rand_info3(10454) ->   [{[5], 200}, {[3,3], 300}, {[1,5], 350}, {[3,5], 150}, {[3,6], 0}];
get_skill_rand_info3(10453) ->   [{[1,1], 400}, {[3], 400}, {[1,3], 200}];
get_skill_rand_info3(10452) ->   [{[1], 1000}];
get_skill_rand_info3(_)->[].

get_skill_rand_info4(10455) ->   [{[5,5], 1000}, {[3,5], 0}, {[5,6], 0}, {[3,6], 0}];
get_skill_rand_info4(10454) ->   [{[5], 0}, {[3,3], 0}, {[1,5], 0}, {[3,5], 0}, {[3,6], 0}];
get_skill_rand_info4(10453) ->   [{[1,1], 0}, {[3], 0}, {[1,3], 0}];
get_skill_rand_info4(10452) ->   [{[1], 0}];
get_skill_rand_info4(_)->[].

get_attr_rand_info1(10455) ->   [{[1,2], 1000}];
get_attr_rand_info1(10454) ->   [{[1], 1000}];
get_attr_rand_info1(10453) ->   [{[1], 1000}];
get_attr_rand_info1(10452) ->   [{[1], 1000}];
get_attr_rand_info1(10451) ->   [{[1], 1000}];
get_attr_rand_info1(_)->[].

get_attr_rand_info2(10455) ->   [{[1,2], 0}];
get_attr_rand_info2(10454) ->   [{[1], 0}];
get_attr_rand_info2(10453) ->   [{[1], 0}];
get_attr_rand_info2(10452) ->   [{[1], 0}];
get_attr_rand_info2(10451) ->   [{[1], 0}];
get_attr_rand_info2(_)->[].

get_attr_rand_info3(10455) ->   [{[1,2], 1000}];
get_attr_rand_info3(10454) ->   [{[1], 1000}];
get_attr_rand_info3(10453) ->   [{[1], 1000}];
get_attr_rand_info3(10452) ->   [{[1], 1000}];
get_attr_rand_info3(10451) ->   [{[1], 1000}];
get_attr_rand_info3(_)->[].

get_skill_rands(6) ->   [{750002, 80}, {750202, 80}, {700075, 80}];
get_skill_rands(5) ->   [{700005, 20}, {700015, 20}, {700025, 30}, {700035, 30}, {700045, 20}, {700055, 20}, {700065, 30}, {700075, 10}, {700085, 40}, {700095, 40}, {700105, 40}, {700115, 40}, {700125, 40}, {700135, 40}, {700145, 30}, {700155, 40}, {700165, 40}, {700175, 20}, {700185, 30}, {700195, 30}, {700205, 20}, {700215, 30}, {700225, 30}, {700235, 20}, {700245, 20}, {700255, 30}, {700265, 20}, {700275, 20}, {700295, 30}, {700305, 40}, {700315, 20}, {700325, 20}, {750002, 10}, {750102, 20}, {750202, 10}, {750402, 20}, {700285, 20}, {700365, 20}, {700375, 30}, {700385, 30}, {700395, 20}, {700405, 20}, {700415, 20}, {700425, 20}, {700435, 30}, {700445, 30}, {700455, 20}];
get_skill_rands(3) ->   [{700003, 20}, {700013, 20}, {700023, 30}, {700033, 30}, {700043, 20}, {700053, 20}, {700063, 30}, {700073, 10}, {700083, 40}, {700093, 40}, {700103, 40}, {700113, 40}, {700123, 40}, {700133, 40}, {700143, 30}, {700153, 40}, {700163, 40}, {700173, 20}, {700183, 30}, {700193, 30}, {700203, 20}, {700213, 30}, {700223, 30}, {700233, 20}, {700243, 20}, {700253, 30}, {700263, 20}, {700273, 20}, {700293, 30}, {700303, 40}, {700313, 20}, {700323, 20}, {750001, 10}, {750101, 20}, {750201, 10}, {750401, 20}, {700283, 20}, {700363, 20}, {700373, 30}, {700383, 30}, {700393, 20}, {700403, 20}, {700413, 20}, {700423, 20}, {700433, 30}, {700443, 30}, {700453, 20}];
get_skill_rands(1) ->   [{700001, 20}, {700011, 20}, {700021, 30}, {700031, 30}, {700041, 20}, {700051, 20}, {700061, 30}, {700071, 10}, {700081, 40}, {700091, 40}, {700101, 40}, {700111, 40}, {700121, 40}, {700131, 40}, {700141, 30}, {700151, 40}, {700161, 40}, {700171, 20}, {700181, 30}, {700191, 30}, {700201, 20}, {700211, 30}, {700221, 30}, {700231, 20}, {700241, 20}, {700251, 30}, {700261, 20}, {700271, 20}, {700291, 30}, {700301, 40}, {700311, 20}, {700321, 20}, {750000, 10}, {750100, 20}, {750200, 10}, {750400, 20}, {700281, 20}, {700361, 20}, {700371, 30}, {700381, 30}, {700391, 20}, {700401, 20}, {700411, 20}, {700421, 20}, {700431, 30}, {700441, 30}, {700451, 20}];
get_skill_rands(_)->[].

get_attr_rands(2) ->   [{atk_per, 200}, {hp_max_per, 200}, {def_per, 200}, {dam, 50}, {res, 50}, {crit_rate, 100}, {crit_ratio, 100}, {tenacity, 100}];
get_attr_rands(1) ->   [{atk, 300}, {hp_max, 300}, {def, 300}, {speed, 100}];
get_attr_rands(_)->[].

get_compound_need_num(10455) ->   [2, 3, 4, 5];
get_compound_need_num(10454) ->   [2, 3, 4, 5];
get_compound_need_num(10453) ->   [2, 3, 4, 5];
get_compound_need_num(10452) ->   [2, 3, 4, 5];
get_compound_need_num(_)->[].

get_compound_need_id(10455) ->   [[10454]];
get_compound_need_id(10454) ->   [[10453]];
get_compound_need_id(10453) ->   [[10452]];
get_compound_need_id(10452) ->   [[10451]];
get_compound_need_id(_)->[].

get_compound_need_info({10452, 2}) -> {200, [{10450,60}], 4};
get_compound_need_info({10452, 3}) -> {400, [{10450,90}], 6};
get_compound_need_info({10452, 4}) -> {700, [{10450,120}], 8};
get_compound_need_info({10452, 5}) -> {1000, [{10450,150}], 10};
get_compound_need_info({10453, 2}) -> {200, [{10450,300}], 20};
get_compound_need_info({10453, 3}) -> {400, [{10450,450}], 30};
get_compound_need_info({10453, 4}) -> {700, [{10450,600}], 40};
get_compound_need_info({10453, 5}) -> {1000, [{10450,750}], 50};
get_compound_need_info({10454, 2}) -> {200, [{10450,1500}], 100};
get_compound_need_info({10454, 3}) -> {400, [{10450,2250}], 150};
get_compound_need_info({10454, 4}) -> {700, [{10450,3000}], 200};
get_compound_need_info({10454, 5}) -> {1000, [{10450,3750}], 250};
get_compound_need_info({10455, 2}) -> {200, [{10450,7500}], 500};
get_compound_need_info({10455, 3}) -> {400, [{10450,11250}], 750};
get_compound_need_info({10455, 4}) -> {700, [{10450,15000}], 1000};
get_compound_need_info({10455, 5}) -> {1000, [{10450,18750}], 1250};
get_compound_need_info(_Info)-> ?ERR("get_compound_need_info_data_not_exist===>~w", [_Info]), undefined.

get_compound_other_expend({10452, 2}) -> [{1,20000}];
get_compound_other_expend({10452, 3}) -> [{1,40000}];
get_compound_other_expend({10452, 4}) -> [{1,60000}];
get_compound_other_expend({10452, 5}) -> [{1,80000}];
get_compound_other_expend({10453, 2}) -> [{1,100000}];
get_compound_other_expend({10453, 3}) -> [{1,200000}];
get_compound_other_expend({10453, 4}) -> [{1,300000}];
get_compound_other_expend({10453, 5}) -> [{1,400000}];
get_compound_other_expend({10454, 2}) -> [{1,300000}];
get_compound_other_expend({10454, 3}) -> [{1,600000}];
get_compound_other_expend({10454, 4}) -> [{1,900000}];
get_compound_other_expend({10454, 5}) -> [{1,1200000}];
get_compound_other_expend({10455, 2}) -> [{1,500000}];
get_compound_other_expend({10455, 3}) -> [{1,1000000}];
get_compound_other_expend({10455, 4}) -> [{1,1500000}];
get_compound_other_expend({10455, 5}) -> [{1,2000000}];
get_compound_other_expend(_Info)-> ?ERR("get_compound_other_expend_data_not_exist===>~w", [_Info]), undefined.

get_constant(recast_purple) -> 10430;
get_constant(recast_yellow) -> 10431;
get_constant(skill_score_1) -> 600;
get_constant(skill_score_2) -> 1200;
get_constant(skill_score_3) -> 1800;
get_constant(skill_score_4) -> 1800;
get_constant(skill_score_5) -> 1800;
get_constant(artifact_rule) -> 1;
get_constant(change_condition) -> 1000;
get_constant(change_gift) -> [{10454,1}];
get_constant(recast_rule) -> 1;
get_constant(recastskill_rule) -> 1;
get_constant(main_shenqi) -> 10451;
get_constant(recast_tag) -> {700075,750202,750002};
get_constant(recast_power_tag) -> {700005,700015,700045,700055,700175,700205,700235,700245,700265,700275,700315,700325,750102,750402,700285,700365,700395,700405,700415,700425,700455};
get_constant(lucky_item_id2) -> 10490;
get_constant(lucky_artifact_ids2) -> {{10455,1}};
get_constant(lucky_item_id) -> 10470;
get_constant(lucky_artifact_ids) -> {{10455,1}};
get_constant(lucky_artifact_skillids) -> {700005,700015,700045,700055,700075,700175,700205,700235,700245,700265,700275,700315,700325,750002,750102,750202,750402,700285,700365,700395,700405,700415,700425,700455};
get_constant(lucky_artifact_add_pro) -> 1500;
get_constant(lucky_artifact_desc) -> 1;
get_constant(backpack_tips_count) -> 200;
get_constant(_)->undefined.