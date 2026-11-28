%%----------------------------------------------------
%% 此文件由数据工具生成 room_grow_data.xml
%% 个人空间成长之路数据
%%----------------------------------------------------
-module(room_grow_data).
-export([
	get_const/1,
	list/0,
	get/1,
	get_group/1,
	get_id_by_group/1,
	get_rand_id/1,
	get_is_repeat/1,
	get_rand_list/1,
	get_vals/1,
	get_carnival_ids/0
]).
-include("common.hrl").
-include("quest.hrl").
-include("gain.hrl").
-include("condition.hrl").

get_const(open_lev_limit) -> 55; %% ?T("55级开启个成长之路")
get_const(bbs_open_limit) -> 35; %% ?T("35级开启留言板功能")
get_const(bbs_time_limit) -> 30; %% ?T("留言冷却时间（秒）")
get_const(bbs_writing_number) -> 36; %% ?T("留言字数限制")
get_const(bbs_number_limit) -> 300; %% ?T("每个留言板的最大留言数")
get_const(_)->undefined.

list()->[10000, 10100, 10110, 10120, 10130, 10140, 10200, 10300, 10400, 10500, 10600, 10700, 10710, 10720, 10730, 10800, 10900, 11000, 11100, 11105, 11110, 11115, 11120, 11125, 11130, 11135, 11140, 11145, 11150, 11155, 11160, 11200, 11300, 11400, 11410, 11420, 11500, 11510, 11520, 11600, 11610, 11620, 11700, 11710, 11720, 11800, 11810, 11820, 11900, 11910, 11920, 11930, 11940, 12010, 12020, 12030, 12040, 12100, 12110, 12200, 12210, 12220, 12230, 12300, 12310, 12320, 12330, 12400, 12410, 12500, 12600, 12700, 12800, 12900, 13000, 13100, 13200, 13300, 13400, 13500, 13510, 13520, 13600, 13700, 13800, 13900, 13910].

get(10000) -> 
	#quest_data{
		id = 10000
		,progress = [#quest_progress{label = r_evt_role_create, target = 0, target_val = 1, param = []}]
	};
get(10100) -> 
	#quest_data{
		id = 10100
		,progress = [#quest_progress{label = r_evt_role_lev, target = 0, target_val = 30, param = []}]
	};
get(10110) -> 
	#quest_data{
		id = 10110
		,progress = [#quest_progress{label = r_evt_role_lev, target = 0, target_val = 55, param = []}]
	};
get(10120) -> 
	#quest_data{
		id = 10120
		,progress = [#quest_progress{label = r_evt_role_lev, target = 0, target_val = 90, param = []}]
	};
get(10130) -> 
	#quest_data{
		id = 10130
		,progress = [#quest_progress{label = r_evt_role_lev, target = 0, target_val = 105, param = []}]
	};
get(10140) -> 
	#quest_data{
		id = 10140
		,progress = [#quest_progress{label = r_evt_role_lev, target = 0, target_val = 200, param = []}]
	};
get(10200) -> 
	#quest_data{
		id = 10200
		,progress = [#quest_progress{label = r_evt_hero_compose, target = 1, target_val = 1, param = [{bind_star,6}]}]
	};
get(10300) -> 
	#quest_data{
		id = 10300
		,progress = [#quest_progress{label = r_evt_friend_add, target = 1, target_val = 1, param = []}]
	};
get(10400) -> 
	#quest_data{
		id = 10400
		,progress = [#quest_progress{label = r_evt_friend_add, target = 100, target_val = 1, param = []}]
	};
get(10500) -> 
	#quest_data{
		id = 10500
		,progress = [#quest_progress{label = r_evt_friend_cluster_add, target = 1, target_val = 1, param = []}]
	};
get(10600) -> 
	#quest_data{
		id = 10600
		,progress = [#quest_progress{label = r_evt_arena_firstrank_end, target = 10, target_val = 1, param = []}]
	};
get(10700) -> 
	#quest_data{
		id = 10700
		,progress = [#quest_progress{label = r_evt_arena_like_number, target = 0, target_val = 100, param = []}]
	};
get(10710) -> 
	#quest_data{
		id = 10710
		,progress = [#quest_progress{label = r_evt_arena_like_number, target = 0, target_val = 1000, param = []}]
	};
get(10720) -> 
	#quest_data{
		id = 10720
		,progress = [#quest_progress{label = r_evt_arena_like_number, target = 0, target_val = 10000, param = []}]
	};
get(10730) -> 
	#quest_data{
		id = 10730
		,progress = [#quest_progress{label = r_evt_arena_like_number, target = 0, target_val = 100000, param = []}]
	};
get(10800) -> 
	#quest_data{
		id = 10800
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 5, param = [{bind_star,5}]}]
	};
get(10900) -> 
	#quest_data{
		id = 10900
		,progress = [#quest_progress{label = r_evt_join_guild, target = 0, target_val = 1, param = []}]
	};
get(11000) -> 
	#quest_data{
		id = 11000
		,progress = [#quest_progress{label = r_evt_build_guild, target = 0, target_val = 1, param = []}]
	};
get(11100) -> 
	#quest_data{
		id = 11100
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 100000, param = []}]
	};
get(11105) -> 
	#quest_data{
		id = 11105
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 500000, param = []}]
	};
get(11110) -> 
	#quest_data{
		id = 11110
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 1000000, param = []}]
	};
get(11115) -> 
	#quest_data{
		id = 11115
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 1500000, param = []}]
	};
get(11120) -> 
	#quest_data{
		id = 11120
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 2000000, param = []}]
	};
get(11125) -> 
	#quest_data{
		id = 11125
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 2500000, param = []}]
	};
get(11130) -> 
	#quest_data{
		id = 11130
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 3000000, param = []}]
	};
get(11135) -> 
	#quest_data{
		id = 11135
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 3500000, param = []}]
	};
get(11140) -> 
	#quest_data{
		id = 11140
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 4000000, param = []}]
	};
get(11145) -> 
	#quest_data{
		id = 11145
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 4500000, param = []}]
	};
get(11150) -> 
	#quest_data{
		id = 11150
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 5000000, param = []}]
	};
get(11155) -> 
	#quest_data{
		id = 11155
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 5500000, param = []}]
	};
get(11160) -> 
	#quest_data{
		id = 11160
		,progress = [#quest_progress{label = r_evt_power, target = 0, target_val = 6000000, param = []}]
	};
get(11200) -> 
	#quest_data{
		id = 11200
		,progress = [#quest_progress{label = r_evt_first_recruit, target = 200, target_val = 1, param = [{bind_star,5}]}]
	};
get(11300) -> 
	#quest_data{
		id = 11300
		,progress = [#quest_progress{label = r_evt_first_recruit, target = 100, target_val = 1, param = [{bind_star,5}]}]
	};
get(11400) -> 
	#quest_data{
		id = 11400
		,progress = [#quest_progress{label = r_evt_star_tower_floor, target = 0, target_val = 100, param = []}]
	};
get(11410) -> 
	#quest_data{
		id = 11410
		,progress = [#quest_progress{label = r_evt_star_tower_floor, target = 0, target_val = 500, param = []}]
	};
get(11420) -> 
	#quest_data{
		id = 11420
		,progress = [#quest_progress{label = r_evt_star_tower_floor, target = 0, target_val = 700, param = []}]
	};
get(11500) -> 
	#quest_data{
		id = 11500
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 1, param = [{bind_star,7}]}]
	};
get(11510) -> 
	#quest_data{
		id = 11510
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 1, param = [{bind_star,8}]}]
	};
get(11520) -> 
	#quest_data{
		id = 11520
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 1, param = [{bind_star,9}]}]
	};
get(11600) -> 
	#quest_data{
		id = 11600
		,progress = [#quest_progress{label = r_evt_expedition_pass, target = 1, target_val = 1, param = [{expedition_difficulty,1,15}]}]
	};
get(11610) -> 
	#quest_data{
		id = 11610
		,progress = [#quest_progress{label = r_evt_expedition_pass, target = 1, target_val = 1, param = [{expedition_difficulty,2,15}]}]
	};
get(11620) -> 
	#quest_data{
		id = 11620
		,progress = [#quest_progress{label = r_evt_expedition_pass, target = 1, target_val = 1, param = [{expedition_difficulty,3,15}]}]
	};
get(11700) -> 
	#quest_data{
		id = 11700
		,progress = [#quest_progress{label = r_evt_endless_pass, target = 100, target_val = 1, param = []}]
	};
get(11710) -> 
	#quest_data{
		id = 11710
		,progress = [#quest_progress{label = r_evt_endless_pass, target = 300, target_val = 1, param = []}]
	};
get(11720) -> 
	#quest_data{
		id = 11720
		,progress = [#quest_progress{label = r_evt_endless_pass, target = 500, target_val = 1, param = []}]
	};
get(11800) -> 
	#quest_data{
		id = 11800
		,progress = [#quest_progress{label = r_evt_championships_end_rank, target = 32, target_val = 1, param = []}]
	};
get(11810) -> 
	#quest_data{
		id = 11810
		,progress = [#quest_progress{label = r_evt_championships_end_rank, target = 8, target_val = 1, param = []}]
	};
get(11820) -> 
	#quest_data{
		id = 11820
		,progress = [#quest_progress{label = r_evt_championships_end_rank, target = 1, target_val = 1, param = []}]
	};
get(11900) -> 
	#quest_data{
		id = 11900
		,progress = [#quest_progress{label = r_evt_role_register_days, target = 30, target_val = 1, param = []}]
	};
get(11910) -> 
	#quest_data{
		id = 11910
		,progress = [#quest_progress{label = r_evt_role_register_days, target = 100, target_val = 1, param = []}]
	};
get(11920) -> 
	#quest_data{
		id = 11920
		,progress = [#quest_progress{label = r_evt_role_register_days, target = 365, target_val = 1, param = []}]
	};
get(11930) -> 
	#quest_data{
		id = 11930
		,progress = [#quest_progress{label = r_evt_role_register_days, target = 730, target_val = 1, param = []}]
	};
get(11940) -> 
	#quest_data{
		id = 11940
		,progress = [#quest_progress{label = r_evt_role_register_days, target = 1095, target_val = 1, param = []}]
	};
get(12010) -> 
	#quest_data{
		id = 12010
		,progress = [#quest_progress{label = r_evt_room_liked, target = 1, target_val = 1, param = []}]
	};
get(12020) -> 
	#quest_data{
		id = 12020
		,progress = [#quest_progress{label = r_evt_room_liked, target = 100, target_val = 1, param = []}]
	};
get(12030) -> 
	#quest_data{
		id = 12030
		,progress = [#quest_progress{label = r_evt_room_liked, target = 1000, target_val = 1, param = []}]
	};
get(12040) -> 
	#quest_data{
		id = 12040
		,progress = [#quest_progress{label = r_evt_room_liked, target = 10000, target_val = 1, param = []}]
	};
get(12100) -> 
	#quest_data{
		id = 12100
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 1, param = [{bind_star,10}]}]
	};
get(12110) -> 
	#quest_data{
		id = 12110
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 5, param = [{bind_star,10}]}]
	};
get(12200) -> 
	#quest_data{
		id = 12200
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 1, param = [{bind_star,11}]}]
	};
get(12210) -> 
	#quest_data{
		id = 12210
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 5, param = [{bind_star,11}]}]
	};
get(12220) -> 
	#quest_data{
		id = 12220
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 10, param = [{bind_star,11}]}]
	};
get(12230) -> 
	#quest_data{
		id = 12230
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 15, param = [{bind_star,11}]}]
	};
get(12300) -> 
	#quest_data{
		id = 12300
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 1, param = [{bind_star,12}]}]
	};
get(12310) -> 
	#quest_data{
		id = 12310
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 5, param = [{bind_star,12}]}]
	};
get(12320) -> 
	#quest_data{
		id = 12320
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 10, param = [{bind_star,12}]}]
	};
get(12330) -> 
	#quest_data{
		id = 12330
		,progress = [#quest_progress{label = r_evt_partner_get, target = 1, target_val = 15, param = [{bind_star,12}]}]
	};
get(12400) -> 
	#quest_data{
		id = 12400
		,progress = [#quest_progress{label = r_evt_primus_first_fight_pass, target = 1, target_val = 1, param = []}]
	};
get(12410) -> 
	#quest_data{
		id = 12410
		,progress = [#quest_progress{label = r_evt_primus_first_fight_rank, target = 1, target_val = 1, param = []}]
	};
get(12500) -> 
	#quest_data{
		id = 12500
		,progress = [#quest_progress{label = r_evt_partner_eqpt_item, target = 10454, target_val = 1, param = []}]
	};
get(12600) -> 
	#quest_data{
		id = 12600
		,progress = [#quest_progress{label = r_evt_partner_eqpt_item, target = 10455, target_val = 1, param = []}]
	};
get(12700) -> 
	#quest_data{
		id = 12700
		,progress = [#quest_progress{label = r_evt_first_partnerskill_learn, target = 1, target_val = 1, param = [{skill_lev,3}]}]
	};
get(12800) -> 
	#quest_data{
		id = 12800
		,progress = [#quest_progress{label = r_evt_sky_ladder_end_rank, target = 50, target_val = 1, param = []}]
	};
get(12900) -> 
	#quest_data{
		id = 12900
		,progress = [#quest_progress{label = r_evt_sky_ladder_end_rank, target = 10, target_val = 1, param = []}]
	};
get(13000) -> 
	#quest_data{
		id = 13000
		,progress = [#quest_progress{label = r_evt_sky_ladder_end_rank, target = 1, target_val = 1, param = []}]
	};
get(13100) -> 
	#quest_data{
		id = 13100
		,progress = [#quest_progress{label = r_evt_guild_dun_rank, target = 3, target_val = 1, param = []}]
	};
get(13200) -> 
	#quest_data{
		id = 13200
		,progress = [#quest_progress{label = r_evt_guild_war_rank, target = 3, target_val = 1, param = []}]
	};
get(13300) -> 
	#quest_data{
		id = 13300
		,progress = [#quest_progress{label = r_evt_partner_holy_eqpt, target = 2, target_val = 1, param = []}]
	};
get(13400) -> 
	#quest_data{
		id = 13400
		,progress = [#quest_progress{label = r_evt_arena_elite_end_levget, target = 0, target_val = 1, param = []}]
	};
get(13500) -> 
	#quest_data{
		id = 13500
		,progress = [#quest_progress{label = r_evt_arena_elite_end_lev, target = 0, target_val = 1, param = [{lev,10}]}]
	};
get(13510) -> 
	#quest_data{
		id = 13510
		,progress = [#quest_progress{label = r_evt_arena_elite_end_lev, target = 0, target_val = 1, param = [{lev,14}]}]
	};
get(13520) -> 
	#quest_data{
		id = 13520
		,progress = [#quest_progress{label = r_evt_arena_elite_end_lev, target = 0, target_val = 1, param = [{lev,18}]}]
	};
get(13600) -> 
	#quest_data{
		id = 13600
		,progress = [#quest_progress{label = r_evt_arena_elite_end_rankget, target = 6, target_val = 1, param = []}]
	};
get(13700) -> 
	#quest_data{
		id = 13700
		,progress = [#quest_progress{label = r_evt_hallows_rank, target = 0, target_val = 1, param = [{lev,24}]}]
	};
get(13800) -> 
	#quest_data{
		id = 13800
		,progress = [#quest_progress{label = r_evt_arena_cluster_rankget, target = 0, target_val = 1, param = []}]
	};
get(13900) -> 
	#quest_data{
		id = 13900
		,progress = [#quest_progress{label = r_evt_arena_cluster_rank, target = 20, target_val = 1, param = []}]
	};
get(13910) -> 
	#quest_data{
		id = 13910
		,progress = [#quest_progress{label = r_evt_arena_cluster_rank, target = 1, target_val = 1, param = []}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

get_group(10000) -> {100, 100};
get_group(10100) -> {101, 100};
get_group(10110) -> {101, 200};
get_group(10120) -> {101, 300};
get_group(10130) -> {101, 400};
get_group(10140) -> {101, 500};
get_group(10200) -> {102, 100};
get_group(10300) -> {103, 100};
get_group(10400) -> {104, 200};
get_group(10500) -> {105, 100};
get_group(10600) -> {106, 100};
get_group(10700) -> {107, 100};
get_group(10710) -> {107, 200};
get_group(10720) -> {107, 300};
get_group(10730) -> {107, 400};
get_group(10800) -> {108, 100};
get_group(10900) -> {109, 100};
get_group(11000) -> {110, 100};
get_group(11100) -> {111, 100};
get_group(11105) -> {111, 200};
get_group(11110) -> {111, 300};
get_group(11115) -> {111, 400};
get_group(11120) -> {111, 500};
get_group(11125) -> {111, 600};
get_group(11130) -> {111, 700};
get_group(11135) -> {111, 800};
get_group(11140) -> {111, 900};
get_group(11145) -> {111, 1000};
get_group(11150) -> {111, 1100};
get_group(11155) -> {111, 1200};
get_group(11160) -> {111, 1300};
get_group(11200) -> {112, 100};
get_group(11300) -> {113, 100};
get_group(11400) -> {114, 100};
get_group(11410) -> {114, 200};
get_group(11420) -> {114, 300};
get_group(11500) -> {val_not_exist, val_not_exist};
get_group(11510) -> {val_not_exist, val_not_exist};
get_group(11520) -> {val_not_exist, val_not_exist};
get_group(11600) -> {116, 100};
get_group(11610) -> {116, 200};
get_group(11620) -> {116, 300};
get_group(11700) -> {117, 100};
get_group(11710) -> {117, 200};
get_group(11720) -> {117, 300};
get_group(11800) -> {118, 100};
get_group(11810) -> {118, 200};
get_group(11820) -> {118, 300};
get_group(11900) -> {val_not_exist, val_not_exist};
get_group(11910) -> {val_not_exist, val_not_exist};
get_group(11920) -> {val_not_exist, val_not_exist};
get_group(11930) -> {val_not_exist, val_not_exist};
get_group(11940) -> {val_not_exist, val_not_exist};
get_group(12010) -> {120, 100};
get_group(12020) -> {120, 200};
get_group(12030) -> {120, 300};
get_group(12040) -> {120, 400};
get_group(12100) -> {121, 100};
get_group(12110) -> {121, 200};
get_group(12200) -> {122, 100};
get_group(12210) -> {122, 200};
get_group(12220) -> {122, 300};
get_group(12230) -> {122, 400};
get_group(12300) -> {123, 100};
get_group(12310) -> {123, 200};
get_group(12320) -> {123, 300};
get_group(12330) -> {123, 400};
get_group(12400) -> {124, 100};
get_group(12410) -> {124, 200};
get_group(12500) -> {125, 100};
get_group(12600) -> {126, 100};
get_group(12700) -> {127, 100};
get_group(12800) -> {128, 100};
get_group(12900) -> {128, 200};
get_group(13000) -> {128, 300};
get_group(13100) -> {131, 100};
get_group(13200) -> {132, 100};
get_group(13300) -> {133, 100};
get_group(13400) -> {135, 100};
get_group(13500) -> {135, 200};
get_group(13510) -> {135, 300};
get_group(13520) -> {135, 400};
get_group(13600) -> {136, 100};
get_group(13700) -> {137, 100};
get_group(13800) -> {139, 100};
get_group(13900) -> {139, 200};
get_group(13910) -> {139, 300};
get_group(_Info)-> ?ERR("get_group_data_not_exist===>~w", [_Info]), undefined.

get_id_by_group(139) ->   [{13800, 100}, {13900, 200}, {13910, 300}];
get_id_by_group(137) ->   [{13700, 100}];
get_id_by_group(136) ->   [{13600, 100}];
get_id_by_group(135) ->   [{13400, 100}, {13500, 200}, {13510, 300}, {13520, 400}];
get_id_by_group(133) ->   [{13300, 100}];
get_id_by_group(132) ->   [{13200, 100}];
get_id_by_group(131) ->   [{13100, 100}];
get_id_by_group(128) ->   [{12800, 100}, {12900, 200}, {13000, 300}];
get_id_by_group(127) ->   [{12700, 100}];
get_id_by_group(126) ->   [{12600, 100}];
get_id_by_group(125) ->   [{12500, 100}];
get_id_by_group(124) ->   [{12400, 100}, {12410, 200}];
get_id_by_group(123) ->   [{12300, 100}, {12310, 200}, {12320, 300}, {12330, 400}];
get_id_by_group(122) ->   [{12200, 100}, {12210, 200}, {12220, 300}, {12230, 400}];
get_id_by_group(121) ->   [{12100, 100}, {12110, 200}];
get_id_by_group(120) ->   [{12010, 100}, {12020, 200}, {12030, 300}, {12040, 400}];
get_id_by_group(118) ->   [{11800, 100}, {11810, 200}, {11820, 300}];
get_id_by_group(117) ->   [{11700, 100}, {11710, 200}, {11720, 300}];
get_id_by_group(116) ->   [{11600, 100}, {11610, 200}, {11620, 300}];
get_id_by_group(val_not_exist) ->   [{11500, val_not_exist}, {11510, val_not_exist}, {11520, val_not_exist}, {11900, val_not_exist}, {11910, val_not_exist}, {11920, val_not_exist}, {11930, val_not_exist}, {11940, val_not_exist}];
get_id_by_group(114) ->   [{11400, 100}, {11410, 200}, {11420, 300}];
get_id_by_group(113) ->   [{11300, 100}];
get_id_by_group(112) ->   [{11200, 100}];
get_id_by_group(111) ->   [{11100, 100}, {11105, 200}, {11110, 300}, {11115, 400}, {11120, 500}, {11125, 600}, {11130, 700}, {11135, 800}, {11140, 900}, {11145, 1000}, {11150, 1100}, {11155, 1200}, {11160, 1300}];
get_id_by_group(110) ->   [{11000, 100}];
get_id_by_group(109) ->   [{10900, 100}];
get_id_by_group(108) ->   [{10800, 100}];
get_id_by_group(107) ->   [{10700, 100}, {10710, 200}, {10720, 300}, {10730, 400}];
get_id_by_group(106) ->   [{10600, 100}];
get_id_by_group(105) ->   [{10500, 100}];
get_id_by_group(104) ->   [{10400, 200}];
get_id_by_group(103) ->   [{10300, 100}];
get_id_by_group(102) ->   [{10200, 100}];
get_id_by_group(101) ->   [{10100, 100}, {10110, 200}, {10120, 300}, {10130, 400}, {10140, 500}];
get_id_by_group(100) ->   [{10000, 100}];
get_id_by_group(_)->[].

get_rand_id(10000) -> 10000;
get_rand_id(10100) -> 10100;
get_rand_id(10110) -> 10110;
get_rand_id(10120) -> 10120;
get_rand_id(10130) -> 10130;
get_rand_id(10140) -> 10140;
get_rand_id(10200) -> 10200;
get_rand_id(10300) -> 10300;
get_rand_id(10400) -> 10400;
get_rand_id(10500) -> 10500;
get_rand_id(10600) -> 10600;
get_rand_id(10700) -> 10700;
get_rand_id(10710) -> 10710;
get_rand_id(10720) -> 10720;
get_rand_id(10730) -> 10730;
get_rand_id(10800) -> 10800;
get_rand_id(10900) -> 10900;
get_rand_id(11000) -> 11000;
get_rand_id(11100) -> 11100;
get_rand_id(11105) -> 11105;
get_rand_id(11110) -> 11110;
get_rand_id(11115) -> 11115;
get_rand_id(11120) -> 11120;
get_rand_id(11125) -> 11125;
get_rand_id(11130) -> 11130;
get_rand_id(11135) -> 11135;
get_rand_id(11140) -> 11140;
get_rand_id(11145) -> 11145;
get_rand_id(11150) -> 11150;
get_rand_id(11155) -> 11155;
get_rand_id(11160) -> 11160;
get_rand_id(11200) -> 11200;
get_rand_id(11300) -> 11300;
get_rand_id(11400) -> 11400;
get_rand_id(11410) -> 11410;
get_rand_id(11420) -> 11420;
get_rand_id(11500) -> 11500;
get_rand_id(11510) -> 11510;
get_rand_id(11520) -> 11520;
get_rand_id(11600) -> 11600;
get_rand_id(11610) -> 11610;
get_rand_id(11620) -> 11620;
get_rand_id(11700) -> 11700;
get_rand_id(11710) -> 11710;
get_rand_id(11720) -> 11720;
get_rand_id(11800) -> 11800;
get_rand_id(11810) -> 11810;
get_rand_id(11820) -> 11820;
get_rand_id(11900) -> 11900;
get_rand_id(11910) -> 11910;
get_rand_id(11920) -> 11920;
get_rand_id(11930) -> 11930;
get_rand_id(11940) -> 11940;
get_rand_id(12010) -> 12010;
get_rand_id(12020) -> 12020;
get_rand_id(12030) -> 12030;
get_rand_id(12040) -> 12040;
get_rand_id(12100) -> 12100;
get_rand_id(12110) -> 12110;
get_rand_id(12200) -> 12200;
get_rand_id(12210) -> 12210;
get_rand_id(12220) -> 12220;
get_rand_id(12230) -> 12230;
get_rand_id(12300) -> 12300;
get_rand_id(12310) -> 12310;
get_rand_id(12320) -> 12320;
get_rand_id(12330) -> 12330;
get_rand_id(12400) -> 12400;
get_rand_id(12410) -> 12410;
get_rand_id(12500) -> 12500;
get_rand_id(12600) -> 12600;
get_rand_id(12700) -> 12700;
get_rand_id(12800) -> 12800;
get_rand_id(12900) -> 12900;
get_rand_id(13000) -> 13000;
get_rand_id(13100) -> 13100;
get_rand_id(13200) -> 13200;
get_rand_id(13300) -> 13300;
get_rand_id(13400) -> 13400;
get_rand_id(13500) -> 13500;
get_rand_id(13510) -> 13510;
get_rand_id(13520) -> 13520;
get_rand_id(13600) -> 13600;
get_rand_id(13700) -> 13700;
get_rand_id(13800) -> 13800;
get_rand_id(13900) -> 13900;
get_rand_id(13910) -> 13910;
get_rand_id(_Info)-> ?ERR("get_rand_id_data_not_exist===>~w", [_Info]), undefined.

get_is_repeat(10900) -> 1;
get_is_repeat(11000) -> 1;
get_is_repeat(13600) -> 1;
get_is_repeat(_)->0.

get_rand_list(13910) ->   [139101, 139102, 139103];
get_rand_list(13900) ->   [139001, 139002, 139003];
get_rand_list(13800) ->   [138001, 138002, 138003];
get_rand_list(13700) ->   [137001, 137002, 137003];
get_rand_list(13600) ->   [136001, 136002, 136003];
get_rand_list(13520) ->   [135201, 135202, 135203];
get_rand_list(13510) ->   [135101, 135102, 135103];
get_rand_list(13500) ->   [135001, 135002, 135003];
get_rand_list(13400) ->   [134001, 134002, 134003];
get_rand_list(13300) ->   [133001];
get_rand_list(13200) ->   [132001, 132002, 132003];
get_rand_list(13100) ->   [131001, 131002, 131003];
get_rand_list(13000) ->   [130001, 130002, 130003];
get_rand_list(12900) ->   [129001, 129002, 129003];
get_rand_list(12800) ->   [128001, 128002, 128003];
get_rand_list(12700) ->   [127001, 127002, 127003];
get_rand_list(12600) ->   [126001, 126002, 126003];
get_rand_list(12500) ->   [125001, 125002];
get_rand_list(12410) ->   [124101, 124102, 124103];
get_rand_list(12400) ->   [124001, 124002, 124003];
get_rand_list(12330) ->   [123301, 123302];
get_rand_list(12320) ->   [123201, 123202];
get_rand_list(12310) ->   [123101, 123102];
get_rand_list(12300) ->   [123001, 123002];
get_rand_list(12230) ->   [122301, 122302];
get_rand_list(12220) ->   [122201, 122202];
get_rand_list(12210) ->   [122101, 122102];
get_rand_list(12200) ->   [122001, 122002];
get_rand_list(12110) ->   [121101, 121102];
get_rand_list(12100) ->   [121001, 121002];
get_rand_list(12040) ->   [120401, 120402, 120403];
get_rand_list(12030) ->   [120301, 120302, 120303];
get_rand_list(12020) ->   [120201, 120202, 120203];
get_rand_list(12010) ->   [120101, 120102, 120103];
get_rand_list(11940) ->   [119401];
get_rand_list(11930) ->   [119301];
get_rand_list(11920) ->   [119201];
get_rand_list(11910) ->   [119101];
get_rand_list(11900) ->   [119001];
get_rand_list(11820) ->   [118201, 118202, 118203];
get_rand_list(11810) ->   [118101, 118102, 118103];
get_rand_list(11800) ->   [118001, 118002, 118003];
get_rand_list(11720) ->   [117201, 117202, 117203];
get_rand_list(11710) ->   [117101, 117102, 117103];
get_rand_list(11700) ->   [117001, 117002, 117003];
get_rand_list(11620) ->   [116201, 116202, 116203];
get_rand_list(11610) ->   [116101, 116102, 116103];
get_rand_list(11600) ->   [116001, 116002, 116003];
get_rand_list(11520) ->   [115201, 115202, 115203];
get_rand_list(11510) ->   [115101, 115102, 115103];
get_rand_list(11500) ->   [115001, 115002, 115003];
get_rand_list(11420) ->   [114201, 114202];
get_rand_list(11410) ->   [114101, 114102];
get_rand_list(11400) ->   [114001, 114002];
get_rand_list(11300) ->   [113001, 113002, 113003, 113004];
get_rand_list(11200) ->   [112001, 112002, 112003];
get_rand_list(11150) ->   [111501, 111502];
get_rand_list(11145) ->   [111451, 111452];
get_rand_list(11140) ->   [111401, 111402];
get_rand_list(11135) ->   [111351, 111352];
get_rand_list(11130) ->   [111301, 111302];
get_rand_list(11125) ->   [111251, 111252];
get_rand_list(11120) ->   [111201, 111202];
get_rand_list(11115) ->   [111151, 111152];
get_rand_list(11110) ->   [111101, 111102];
get_rand_list(11105) ->   [111051, 111052];
get_rand_list(11100) ->   [111001, 111002];
get_rand_list(11000) ->   [110001, 110002, 110003, 110004];
get_rand_list(10900) ->   [109001, 109002, 109003, 109004];
get_rand_list(10800) ->   [108001, 108002, 108003];
get_rand_list(10730) ->   [107301, 107302];
get_rand_list(10720) ->   [107201, 107202, 107203];
get_rand_list(10710) ->   [107101, 107102, 107103];
get_rand_list(10700) ->   [107001, 107002, 107003];
get_rand_list(10600) ->   [106001, 106002, 106003, 106004];
get_rand_list(10500) ->   [105001, 105002, 105003, 105004];
get_rand_list(10400) ->   [104001, 104002, 104003, 104004];
get_rand_list(10300) ->   [103001, 103002, 103003, 103004];
get_rand_list(10200) ->   [102001, 102002, 102003, 102004];
get_rand_list(10140) ->   [101401, 101402, 101403];
get_rand_list(10130) ->   [101301, 101302, 101303];
get_rand_list(10120) ->   [101201, 101202, 101203];
get_rand_list(10110) ->   [101101, 101102, 101103];
get_rand_list(10100) ->   [101001, 101002, 101003, 101004];
get_rand_list(10000) ->   [100001, 100002, 100003, 100004];
get_rand_list(_)->[].

get_vals(10000) -> [undefined, undefined, undefined, undefined];
get_vals(10100) -> [role_lev, undefined, undefined, undefined];
get_vals(10110) -> [role_lev, undefined, undefined, undefined];
get_vals(10120) -> [role_lev, undefined, undefined, undefined];
get_vals(10130) -> [role_lev, undefined, undefined, undefined];
get_vals(10140) -> [role_lev, undefined, undefined, undefined];
get_vals(10200) -> [hero_name, undefined, undefined, undefined];
get_vals(10300) -> [friend_name, undefined, undefined, undefined];
get_vals(10400) -> [friend_name, undefined, undefined, undefined];
get_vals(10500) -> [friend_name, service_name, undefined, undefined];
get_vals(10600) -> [arena_rank, undefined, undefined, undefined];
get_vals(10700) -> [arena_like_role_name, arena_like_number, undefined, undefined];
get_vals(10710) -> [arena_like_role_name, arena_like_number, undefined, undefined];
get_vals(10720) -> [arena_like_role_name, arena_like_number, undefined, undefined];
get_vals(10730) -> [arena_like_role_name, arena_like_number, undefined, undefined];
get_vals(10800) -> [hero_name, undefined, undefined, undefined];
get_vals(10900) -> [guild_name, guild_leader_role_name, undefined, undefined];
get_vals(11000) -> [guild_name, undefined, undefined, undefined];
get_vals(11100) -> [power_number, undefined, undefined, undefined];
get_vals(11105) -> [power_number, undefined, undefined, undefined];
get_vals(11110) -> [power_number, undefined, undefined, undefined];
get_vals(11115) -> [power_number, undefined, undefined, undefined];
get_vals(11120) -> [power_number, undefined, undefined, undefined];
get_vals(11125) -> [power_number, undefined, undefined, undefined];
get_vals(11130) -> [power_number, undefined, undefined, undefined];
get_vals(11135) -> [power_number, undefined, undefined, undefined];
get_vals(11140) -> [power_number, undefined, undefined, undefined];
get_vals(11145) -> [power_number, undefined, undefined, undefined];
get_vals(11150) -> [power_number, undefined, undefined, undefined];
get_vals(11155) -> [power_number, undefined, undefined, undefined];
get_vals(11160) -> [power_number, undefined, undefined, undefined];
get_vals(11200) -> [hero_name, undefined, undefined, undefined];
get_vals(11300) -> [hero_name, undefined, undefined, undefined];
get_vals(11400) -> [tower_dun_number, undefined, undefined, undefined];
get_vals(11410) -> [tower_dun_number, undefined, undefined, undefined];
get_vals(11420) -> [tower_dun_number, undefined, undefined, undefined];
get_vals(11500) -> [hero_name, undefined, undefined, undefined];
get_vals(11510) -> [hero_name, undefined, undefined, undefined];
get_vals(11520) -> [hero_name, undefined, undefined, undefined];
get_vals(11600) -> [undefined, undefined, undefined, undefined];
get_vals(11610) -> [undefined, undefined, undefined, undefined];
get_vals(11620) -> [undefined, undefined, undefined, undefined];
get_vals(11700) -> [end_less_dun_number, undefined, undefined, undefined];
get_vals(11710) -> [end_less_dun_number, undefined, undefined, undefined];
get_vals(11720) -> [end_less_dun_number, undefined, undefined, undefined];
get_vals(11800) -> [arena_champion_rank, undefined, undefined, undefined];
get_vals(11810) -> [arena_champion_rank, undefined, undefined, undefined];
get_vals(11820) -> [undefined, undefined, undefined, undefined];
get_vals(11900) -> [max_power, best_power_rank, max_power_partne_rteam, undefined];
get_vals(11910) -> [max_power, best_power_rank, max_power_partne_rteam, undefined];
get_vals(11920) -> [max_power, best_power_rank, max_power_partne_rteam, undefined];
get_vals(11930) -> [max_power, best_power_rank, max_power_partne_rteam, undefined];
get_vals(11940) -> [max_power, best_power_rank, max_power_partne_rteam, undefined];
get_vals(12010) -> [room_like_role_name, room_like_role_number, undefined, undefined];
get_vals(12020) -> [room_like_role_name, room_like_role_number, undefined, undefined];
get_vals(12030) -> [room_like_role_name, room_like_role_number, undefined, undefined];
get_vals(12040) -> [room_like_role_name, room_like_role_number, undefined, undefined];
get_vals(12100) -> [hero_name, undefined, undefined, undefined];
get_vals(12110) -> [hero_name, undefined, undefined, undefined];
get_vals(12200) -> [hero_name, undefined, undefined, undefined];
get_vals(12210) -> [hero_name, undefined, undefined, undefined];
get_vals(12220) -> [hero_name, undefined, undefined, undefined];
get_vals(12230) -> [hero_name, undefined, undefined, undefined];
get_vals(12300) -> [hero_name, undefined, undefined, undefined];
get_vals(12310) -> [hero_name, undefined, undefined, undefined];
get_vals(12320) -> [hero_name, undefined, undefined, undefined];
get_vals(12330) -> [hero_name, undefined, undefined, undefined];
get_vals(12400) -> [primus_name, undefined, undefined, undefined];
get_vals(12410) -> [undefined, undefined, undefined, undefined];
get_vals(12500) -> [hero_name, undefined, undefined, undefined];
get_vals(12600) -> [hero_name, undefined, undefined, undefined];
get_vals(12700) -> [hero_name, skill_name, undefined, undefined];
get_vals(12800) -> [sky_ladder_rank, undefined, undefined, undefined];
get_vals(12900) -> [sky_ladder_rank, undefined, undefined, undefined];
get_vals(13000) -> [undefined, undefined, undefined, undefined];
get_vals(13100) -> [guild_name, guild_dun_chapter, guild_dun_rank, undefined];
get_vals(13200) -> [guild_name, guild_war_enemy_name, guild_war_score, guild_war_rank];
get_vals(13300) -> [hero_name, holy_eqpt_star, holy_eqpt_name, undefined];
get_vals(13400) -> [arena_elite_lev_name, undefined, undefined, undefined];
get_vals(13500) -> [undefined, undefined, undefined, undefined];
get_vals(13510) -> [undefined, undefined, undefined, undefined];
get_vals(13520) -> [undefined, undefined, undefined, undefined];
get_vals(13600) -> [arena_elite_area, arena_elite_rank, undefined, undefined];
get_vals(13700) -> [hallows_name, undefined, undefined, undefined];
get_vals(13800) -> [arena_cluster_rank, undefined, undefined, undefined];
get_vals(13900) -> [arena_cluster_rank, undefined, undefined, undefined];
get_vals(13910) -> [arena_cluster_rank, undefined, undefined, undefined];
get_vals(_Info)-> ?ERR("get_vals_data_not_exist===>~w", [_Info]), undefined.

get_carnival_ids()->[108001, 108002, 108003, 102001, 102002, 102003, 102004, 115001, 115002, 115003, 115101, 115102, 115103, 115201, 115202, 115203, 121001, 121002, 121101, 121102, 122001, 122002, 122101, 122102, 122201, 122202, 122301, 122302, 123001, 123002, 123101, 123102, 123201, 123202, 123301, 123302].