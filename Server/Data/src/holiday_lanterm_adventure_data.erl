%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_lanterm_adventure_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_lanterm_adventure_data).
-export([
	get_constant/1,
	get/1,
	get_quest_by_camp_id/1,
	get_id/1
]).
-include("common.hrl").
-include("holiday_lanterm.hrl").
-include("quest.hrl").


get_constant(_)->undefined.

get(1) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 1
		,f_id = 1
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80201,5}]
	};
get(2) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 2
		,f_id = 2
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80201,5}]
	};
get(3) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 3
		,f_id = 3
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_holiday_make_dumplings, target = 0, target_val = 1, param = []}]
		,award = [{80201,5}]
	};
get(4) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 4
		,f_id = 3
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_holiday_make_dumplings, target = 0, target_val = 2, param = []}]
		,award = [{80201,5}]
	};
get(5) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 5
		,f_id = 4
		,s_id = 1
		,ref_day = 2
		,progress = [#quest_progress{label = evt_adventure_floor_count, target = 0, target_val = 1, param = []}]
		,award = [{80201,5}]
	};
get(6) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 6
		,f_id = 4
		,s_id = 2
		,ref_day = 2
		,progress = [#quest_progress{label = evt_adventure_floor_count, target = 0, target_val = 3, param = []}]
		,award = [{80201,5}]
	};
get(7) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 7
		,f_id = 4
		,s_id = 3
		,ref_day = 2
		,progress = [#quest_progress{label = evt_adventure_floor_count, target = 0, target_val = 5, param = []}]
		,award = [{80201,5}]
	};
get(8) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 8
		,f_id = 5
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_war, target = 0, target_val = 1, param = []}]
		,award = [{80201,5}]
	};
get(9) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 9
		,f_id = 5
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_war, target = 0, target_val = 3, param = []}]
		,award = [{80201,5}]
	};
get(10) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 10
		,f_id = 6
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_cross_server_ladder, target = 0, target_val = 1, param = []}]
		,award = [{80201,5}]
	};
get(11) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 11
		,f_id = 7
		,s_id = 1
		,ref_day = 4
		,progress = [#quest_progress{label = evt_championships_bet, target = 0, target_val = 1, param = []}]
		,award = [{80201,5}]
	};
get(12) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 13005
		,id = 12
		,f_id = 8
		,s_id = 1
		,ref_day = 4
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 1, param = []}]
		,award = [{80201,5}]
	};
get(101) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 101
		,f_id = 101
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(102) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 102
		,f_id = 102
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{10002,2}]
	};
get(103) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 103
		,f_id = 103
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_fight_holiday_boss, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(104) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 104
		,f_id = 103
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_fight_holiday_boss, target = 0, target_val = 3, param = []}]
		,award = [{37001,1}]
	};
get(105) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 105
		,f_id = 104
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss, target = 5, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(106) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 106
		,f_id = 104
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss, target = 10, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(107) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 107
		,f_id = 104
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss, target = 20, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(108) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 108
		,f_id = 104
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss, target = 30, target_val = 1, param = []}]
		,award = [{10403,1}]
	};
get(109) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 109
		,f_id = 105
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_boss_get_score, target = 0, target_val = 5000, param = []}]
		,award = [{10450,50}]
	};
get(110) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 110
		,f_id = 105
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_boss_get_score, target = 0, target_val = 20000, param = []}]
		,award = [{10450,100}]
	};
get(111) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 25013
		,id = 111
		,f_id = 105
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_boss_get_score, target = 0, target_val = 50000, param = []}]
		,award = [{10450,200}]
	};
get(201) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 26002
		,id = 201
		,f_id = 201
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(202) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 26002
		,id = 202
		,f_id = 202
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{3,50}]
	};
get(203) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 26002
		,id = 203
		,f_id = 203
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(204) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 26002
		,id = 204
		,f_id = 204
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 30509, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(205) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 26002
		,id = 205
		,f_id = 205
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 1, target_val = 3, param = [{use,30509}]}]
		,award = [{10450,50}]
	};
get(206) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 26002
		,id = 206
		,f_id = 205
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 1, target_val = 5, param = [{use,30509}]}]
		,award = [{10450,100}]
	};
get(207) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 26002
		,id = 207
		,f_id = 205
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 1, target_val = 10, param = [{use,30509}]}]
		,award = [{10450,200}]
	};
get(301) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 301
		,f_id = 301
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37004,1}]
	};
get(302) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 302
		,f_id = 302
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(303) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 303
		,f_id = 303
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(304) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 304
		,f_id = 304
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{37004,1}]
	};
get(305) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 305
		,f_id = 305
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{37004,1}]
	};
get(306) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 306
		,f_id = 306
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30508}]}]
		,award = [{3,50}]
	};
get(307) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 307
		,f_id = 306
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30508}]}]
		,award = [{3,50}]
	};
get(308) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 27010
		,id = 308
		,f_id = 306
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,30508}]}]
		,award = [{3,100}]
	};
get(401) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 28013
		,id = 401
		,f_id = 401
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(402) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 28013
		,id = 402
		,f_id = 402
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(403) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 28013
		,id = 403
		,f_id = 403
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{37003,1}]
	};
get(404) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 28013
		,id = 404
		,f_id = 404
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{29,1}]
	};
get(405) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 28013
		,id = 405
		,f_id = 405
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
		,award = [{3,50}]
	};
get(406) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 28013
		,id = 406
		,f_id = 405
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 20, param = []}]
		,award = [{3,50}]
	};
get(407) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 28013
		,id = 407
		,f_id = 405
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 30, param = []}]
		,award = [{3,100}]
	};
get(501) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 501
		,f_id = 501
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(502) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 502
		,f_id = 502
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{3,50}]
	};
get(503) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 503
		,f_id = 503
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(504) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 504
		,f_id = 504
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 50508, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(505) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 505
		,f_id = 504
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 50508, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(506) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 506
		,f_id = 505
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50508}]}]
		,award = [{10450,50}]
	};
get(507) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 507
		,f_id = 505
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50508}]}]
		,award = [{10450,100}]
	};
get(508) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 29013
		,id = 508
		,f_id = 505
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,50508}]}]
		,award = [{10450,200}]
	};
get(601) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 601
		,f_id = 601
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(602) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 602
		,f_id = 602
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{37006,1}]
	};
get(603) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 603
		,f_id = 603
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{29,1}]
	};
get(604) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 604
		,f_id = 604
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(605) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 605
		,f_id = 604
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{3,50}]
	};
get(606) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 606
		,f_id = 604
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{3,100}]
	};
get(607) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 607
		,f_id = 604
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{3,100}]
	};
get(608) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 608
		,f_id = 605
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{37006,1}]
	};
get(609) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 609
		,f_id = 605
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{37006,1}]
	};
get(610) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 30013
		,id = 610
		,f_id = 605
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{37006,1}]
	};
get(701) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 701
		,f_id = 701
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(702) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 702
		,f_id = 702
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(703) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 703
		,f_id = 703
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{10103,5}]
	};
get(704) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 704
		,f_id = 704
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{29,1}]
	};
get(705) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 705
		,f_id = 705
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(706) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 706
		,f_id = 705
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{3,50}]
	};
get(707) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 707
		,f_id = 705
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{3,100}]
	};
get(708) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 708
		,f_id = 705
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{3,100}]
	};
get(709) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 709
		,f_id = 706
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{10450,50}]
	};
get(710) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 710
		,f_id = 706
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{10450,100}]
	};
get(711) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 31013
		,id = 711
		,f_id = 706
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{10450,200}]
	};
get(801) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 801
		,f_id = 801
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(802) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 802
		,f_id = 802
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{3,50}]
	};
get(803) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 803
		,f_id = 803
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(804) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 804
		,f_id = 804
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 30510, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(805) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 805
		,f_id = 804
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 30510, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(806) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 806
		,f_id = 805
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30510}]}]
		,award = [{10450,50}]
	};
get(807) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 807
		,f_id = 805
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30510}]}]
		,award = [{10450,100}]
	};
get(808) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 32013
		,id = 808
		,f_id = 805
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,30510}]}]
		,award = [{10450,200}]
	};
get(901) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 901
		,f_id = 901
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(902) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 902
		,f_id = 902
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(903) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 903
		,f_id = 903
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(904) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 904
		,f_id = 904
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(905) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 905
		,f_id = 905
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(906) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 906
		,f_id = 906
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,300}]
	};
get(907) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 907
		,f_id = 907
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30508}]}]
		,award = [{10103,5}]
	};
get(908) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 908
		,f_id = 907
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30508}]}]
		,award = [{10103,5}]
	};
get(909) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33012
		,id = 909
		,f_id = 907
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,30508}]}]
		,award = [{10103,5}]
	};
get(1001) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1001
		,f_id = 1001
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(1002) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1002
		,f_id = 1001
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{25,200}]
	};
get(1003) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1003
		,f_id = 1001
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{25,300}]
	};
get(1004) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1004
		,f_id = 1001
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{25,500}]
	};
get(1005) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1005
		,f_id = 1005
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 1, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(1006) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1006
		,f_id = 1006
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{25,200}]
	};
get(1007) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1007
		,f_id = 1007
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(1008) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 33013
		,id = 1008
		,f_id = 1008
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{3,200}]
	};
get(1101) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1101
		,f_id = 1101
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(1102) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1102
		,f_id = 1102
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(1103) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1103
		,f_id = 1103
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(1104) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1104
		,f_id = 1104
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(1105) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1105
		,f_id = 1105
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(1106) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1106
		,f_id = 1106
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10505}]}]
		,award = [{10103,5}]
	};
get(1107) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1107
		,f_id = 1106
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10505}]}]
		,award = [{10103,5}]
	};
get(1108) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 34015
		,id = 1108
		,f_id = 1106
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,10505}]}]
		,award = [{10103,5}]
	};
get(1201) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1201
		,f_id = 1201
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(1202) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1202
		,f_id = 1202
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(1203) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1203
		,f_id = 1203
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(1204) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1204
		,f_id = 1204
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 10511, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(1205) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1205
		,f_id = 1204
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 10511, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(1206) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1206
		,f_id = 1205
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10511}]}]
		,award = [{10450,50}]
	};
get(1207) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1207
		,f_id = 1205
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10511}]}]
		,award = [{10450,100}]
	};
get(1208) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1208
		,f_id = 1205
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,10511}]}]
		,award = [{10450,200}]
	};
get(1209) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1209
		,f_id = 1206
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_fight_holiday_boss, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(1210) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1210
		,f_id = 1207
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss, target = 5, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(1211) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1211
		,f_id = 1207
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss, target = 10, target_val = 1, param = []}]
		,award = [{25,200}]
	};
get(1212) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1212
		,f_id = 1207
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss, target = 20, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(1213) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1213
		,f_id = 1208
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_boss_get_score, target = 0, target_val = 5000, param = []}]
		,award = [{10450,50}]
	};
get(1214) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1214
		,f_id = 1208
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_boss_get_score, target = 0, target_val = 10000, param = []}]
		,award = [{10450,100}]
	};
get(1215) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35014
		,id = 1215
		,f_id = 1208
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_boss_get_score, target = 0, target_val = 40000, param = []}]
		,award = [{10450,200}]
	};
get(1301) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1301
		,f_id = 1301
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_enter_home, target = 0, target_val = 1, param = []}]
		,award = [{31,100}]
	};
get(1302) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1302
		,f_id = 1302
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_home_coin, target = 0, target_val = 1, param = []}]
		,award = [{31,100}]
	};
get(1303) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1303
		,f_id = 1303
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_visit_home, target = 0, target_val = 1, param = []}]
		,award = [{31,100}]
	};
get(1304) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1304
		,f_id = 1304
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_worship, target = 5, target_val = 1, param = []}]
		,award = [{31,300}]
	};
get(1305) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1305
		,f_id = 1305
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_home_pet_set_items, target = 0, target_val = 1, param = []}]
		,award = [{100101,1}]
	};
get(1306) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1306
		,f_id = 1306
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_rename_home, target = 0, target_val = 1, param = []}]
		,award = [{31,200}]
	};
get(1307) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1307
		,f_id = 1307
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_exchange, target = 0, target_val = 1, param = [41]}]
		,award = [{31,100}]
	};
get(1308) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1308
		,f_id = 1307
		,s_id = 2
		,ref_day = 14
		,progress = [#quest_progress{label = evt_exchange, target = 0, target_val = 3, param = [41]}]
		,award = [{31,200}]
	};
get(1309) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1309
		,f_id = 1307
		,s_id = 3
		,ref_day = 14
		,progress = [#quest_progress{label = evt_exchange, target = 0, target_val = 5, param = [41]}]
		,award = [{31,200}]
	};
get(1310) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1310
		,f_id = 1308
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_home_soft, target = 0, target_val = 500, param = []}]
		,award = [{200101,1}]
	};
get(1311) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1311
		,f_id = 1308
		,s_id = 2
		,ref_day = 14
		,progress = [#quest_progress{label = evt_home_soft, target = 0, target_val = 1000, param = []}]
		,award = [{200105,1}]
	};
get(1312) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1312
		,f_id = 1308
		,s_id = 3
		,ref_day = 14
		,progress = [#quest_progress{label = evt_home_soft, target = 0, target_val = 1200, param = []}]
		,award = [{200107,1}]
	};
get(1313) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1313
		,f_id = 1309
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 1, param = [{home_pet_item,0}]}]
		,award = [{31,200}]
	};
get(1314) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1314
		,f_id = 1309
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 3, param = [{home_pet_item,0}]}]
		,award = [{31,200}]
	};
get(1315) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 35015
		,id = 1315
		,f_id = 1310
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 1, param = [{home_pet_item,33}]}]
		,award = [{31,300}]
	};
get(1401) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1401
		,f_id = 1401
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(1402) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1402
		,f_id = 1402
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{37008,1}]
	};
get(1403) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1403
		,f_id = 1403
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(1404) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1404
		,f_id = 1404
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(1405) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1405
		,f_id = 1405
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(1406) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1406
		,f_id = 1406
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 15, target_val = 1, param = [pass]}]
		,award = [{25,300}]
	};
get(1407) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1407
		,f_id = 1407
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50507}]}]
		,award = [{10103,5}]
	};
get(1408) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1408
		,f_id = 1407
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50507}]}]
		,award = [{10103,5}]
	};
get(1409) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 36018
		,id = 1409
		,f_id = 1407
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,50507}]}]
		,award = [{10103,5}]
	};
get(1501) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1501
		,f_id = 1501
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(1502) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1502
		,f_id = 1502
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(1503) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1503
		,f_id = 1503
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(1504) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1504
		,f_id = 1504
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 40509, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(1505) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1505
		,f_id = 1504
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 40509, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(1506) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1506
		,f_id = 1505
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40509}]}]
		,award = [{10450,50}]
	};
get(1507) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1507
		,f_id = 1505
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40509}]}]
		,award = [{10450,100}]
	};
get(1508) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37013
		,id = 1508
		,f_id = 1505
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,40509}]}]
		,award = [{10450,200}]
	};
get(1601) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1601
		,f_id = 1601
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_enter_adventure_mine, target = 0, target_val = 1, param = []}]
		,award = [{32,300}]
	};
get(1602) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1602
		,f_id = 1602
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_mine_save_defense, target = 0, target_val = 1, param = []}]
		,award = [{32,300}]
	};
get(1603) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1603
		,f_id = 1603
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_mine_buy_miner, target = 0, target_val = 1, param = []}]
		,award = [{32,300}]
	};
get(1604) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1604
		,f_id = 1604
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_hallows_refine, target = 0, target_val = 1, param = []}]
		,award = [{72001,20}]
	};
get(1605) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1605
		,f_id = 1604
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_hallows_refine, target = 0, target_val = 5, param = []}]
		,award = [{72001,30}]
	};
get(1606) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1606
		,f_id = 1604
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_hallows_refine, target = 0, target_val = 10, param = []}]
		,award = [{72001,50}]
	};
get(1607) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1607
		,f_id = 1605
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_mine_combat, target = 0, target_val = 1, param = []}]
		,award = [{32,800}]
	};
get(1608) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1608
		,f_id = 1605
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_mine_combat, target = 0, target_val = 5, param = []}]
		,award = [{32,800}]
	};
get(1609) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1609
		,f_id = 1605
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_mine_combat, target = 0, target_val = 10, param = []}]
		,award = [{32,800}]
	};
get(1610) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1610
		,f_id = 1606
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_mine_owned, target = 0, target_val = 1, param = []}]
		,award = [{32,800}]
	};
get(1611) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1611
		,f_id = 1606
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_mine_owned, target = 0, target_val = 5, param = []}]
		,award = [{32,800}]
	};
get(1612) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 37014
		,id = 1612
		,f_id = 1606
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_mine_owned, target = 0, target_val = 10, param = []}]
		,award = [{32,800}]
	};
get(1801) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1801
		,f_id = 1801
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(1802) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1802
		,f_id = 1802
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(1803) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1803
		,f_id = 1803
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_cluster_champion_join, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(1804) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1804
		,f_id = 1804
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_worship, target = 6, target_val = 1, param = []}]
		,award = [{34,100}]
	};
get(1805) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1805
		,f_id = 1805
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_cluster_champion_sub_count, target = 0, target_val = 1, param = []}]
		,award = [{34,100}]
	};
get(1806) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1806
		,f_id = 1806
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_cluster_championships_bet_cont_win_day, target = 0, target_val = 1, param = []}]
		,award = [{34,100}]
	};
get(1807) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1807
		,f_id = 1807
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_cluster_championships_bet_cont_win_day, target = 0, target_val = 3, param = []}]
		,award = [{34,200}]
	};
get(1808) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38014
		,id = 1808
		,f_id = 1808
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_cluster_championships_bet_cont_win_day, target = 0, target_val = 5, param = []}]
		,award = [{34,300}]
	};
get(1901) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1901
		,f_id = 1901
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(1902) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1902
		,f_id = 1901
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{25,200}]
	};
get(1903) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1903
		,f_id = 1901
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{25,300}]
	};
get(1904) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1904
		,f_id = 1901
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{25,500}]
	};
get(1905) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1905
		,f_id = 1902
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 1, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(1906) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1906
		,f_id = 1903
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{25,200}]
	};
get(1907) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1907
		,f_id = 1904
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(1908) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38015
		,id = 1908
		,f_id = 1905
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{3,200}]
	};
get(2101) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2101
		,f_id = 2101
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(2102) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2102
		,f_id = 2101
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{25,200}]
	};
get(2103) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2103
		,f_id = 2101
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{25,300}]
	};
get(2104) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2104
		,f_id = 2101
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{25,500}]
	};
get(2105) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2105
		,f_id = 2102
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 1, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(2106) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2106
		,f_id = 2103
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{25,200}]
	};
get(2107) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2107
		,f_id = 2104
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(2108) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 38018
		,id = 2108
		,f_id = 2105
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{3,200}]
	};
get(2001) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2001
		,f_id = 2001
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(2002) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2002
		,f_id = 2002
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(2003) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2003
		,f_id = 2003
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(2004) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2004
		,f_id = 2004
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(2005) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2005
		,f_id = 2005
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{10103,5}]
	};
get(2006) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2006
		,f_id = 2005
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 20, param = []}]
		,award = [{3,100}]
	};
get(2007) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2007
		,f_id = 2005
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 30, param = []}]
		,award = [{3,200}]
	};
get(2008) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2008
		,f_id = 2006
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_add_new_partner_bi_bid, target = 40404, target_val = 1, param = [{star,4}]}]
		,award = [{200410,1}]
	};
get(2009) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2009
		,f_id = 2007
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_add_new_partner_bi_bid, target = 50507, target_val = 1, param = [{star,5}]}]
		,award = [{200451,1}]
	};
get(2010) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 39013
		,id = 2010
		,f_id = 2008
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_add_new_partner_bi_bid, target = 40509, target_val = 1, param = [{star,5}]}]
		,award = [{200452,1}]
	};
get(2201) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2201
		,f_id = 2201
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(2202) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2202
		,f_id = 2202
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(2203) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2203
		,f_id = 2203
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(2204) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2204
		,f_id = 2204
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10501}]}]
		,award = [{10103,5}]
	};
get(2205) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2205
		,f_id = 2204
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10501}]}]
		,award = [{10103,5}]
	};
get(2206) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2206
		,f_id = 2205
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_add_new_partner_bi_bid, target = 10501, target_val = 1, param = [{star,5}]}]
		,award = [{10403,1}]
	};
get(2207) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2207
		,f_id = 2206
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_add_new_partner_bi_bid, target = 40502, target_val = 1, param = [{star,5}]}]
		,award = [{10403,1}]
	};
get(2208) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2208
		,f_id = 2207
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_extract_start, target = 0, target_val = 1, param = []}]
		,award = [{10095,1}]
	};
get(2209) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2209
		,f_id = 2208
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_extract_award, target = 0, target_val = 1, param = []}]
		,award = [{10095,1}]
	};
get(2210) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2210
		,f_id = 2209
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_resonate_levup, target = 0, target_val = 1, param = []}]
		,award = [{10095,1}]
	};
get(2211) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2211
		,f_id = 2209
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_resonate_levup, target = 0, target_val = 5, param = []}]
		,award = [{10095,5}]
	};
get(2212) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 40014
		,id = 2212
		,f_id = 2209
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_resonate_levup, target = 0, target_val = 10, param = []}]
		,award = [{10095,10}]
	};
get(2301) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2301
		,f_id = 2301
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(2302) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2302
		,f_id = 2302
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(2303) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2303
		,f_id = 2303
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(2304) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2304
		,f_id = 2304
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 20510, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(2305) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2305
		,f_id = 2304
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 20510, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(2306) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2306
		,f_id = 2305
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20510}]}]
		,award = [{10450,50}]
	};
get(2307) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2307
		,f_id = 2305
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20510}]}]
		,award = [{10450,100}]
	};
get(2308) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2308
		,f_id = 2305
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,20510}]}]
		,award = [{10450,200}]
	};
get(2309) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 41014
		,id = 2309
		,f_id = 2306
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(2401) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2401
		,f_id = 2401
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(2402) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2402
		,f_id = 2402
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(2403) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2403
		,f_id = 2403
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{37009,8}]
	};
get(2404) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2404
		,f_id = 2404
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(2405) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2405
		,f_id = 2405
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(2406) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2406
		,f_id = 2406
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50504}]}]
		,award = [{37009,1}]
	};
get(2407) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2407
		,f_id = 2406
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50504}]}]
		,award = [{37009,3}]
	};
get(2408) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2408
		,f_id = 2407
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40506}]}]
		,award = [{10103,5}]
	};
get(2409) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 42016
		,id = 2409
		,f_id = 2407
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40506}]}]
		,award = [{10103,5}]
	};
get(2501) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2501
		,f_id = 2501
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{10601,1}]
	};
get(2502) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2502
		,f_id = 2502
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 1, param = [{sprite_egg_quality,1}]}]
		,award = [{10702,1}]
	};
get(2503) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2503
		,f_id = 2503
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 1, param = []}]
		,award = [{10040,2}]
	};
get(2504) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2504
		,f_id = 2503
		,s_id = 2
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 3, param = []}]
		,award = [{10040,2}]
	};
get(2505) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2505
		,f_id = 2503
		,s_id = 3
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 5, param = []}]
		,award = [{10040,2}]
	};
get(2506) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2506
		,f_id = 2504
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_hatch_expedite, target = 0, target_val = 1, param = []}]
		,award = [{10703,1}]
	};
get(2507) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2507
		,f_id = 2505
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 1, param = [{sprite_quality,3}]}]
		,award = [{10040,10}]
	};
get(2508) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2508
		,f_id = 2506
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_compound, target = 0, target_val = 1, param = []}]
		,award = [{10601,1}]
	};
get(2509) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2509
		,f_id = 2507
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_set_pos, target = 0, target_val = 1, param = []}]
		,award = [{10040,2}]
	};
get(2510) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2510
		,f_id = 2508
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 0, target_val = 10, param = [{1,with_sprite}]}]
		,award = [{10040,5}]
	};
get(2511) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2511
		,f_id = 2508
		,s_id = 2
		,ref_day = 14
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 0, target_val = 20, param = [{1,with_sprite}]}]
		,award = [{10040,5}]
	};
get(2512) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2512
		,f_id = 2509
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 20, param = [{sprite_kill_num,[]}]}]
		,award = [{10602,1}]
	};
get(2513) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2513
		,f_id = 2510
		,s_id = 1
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_tree, target = 0, target_val = 1, param = [lev_up]}]
		,award = [{10040,5}]
	};
get(2514) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2514
		,f_id = 2510
		,s_id = 2
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_tree, target = 0, target_val = 10, param = [lev_up]}]
		,award = [{10040,10}]
	};
get(2515) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44014
		,id = 2515
		,f_id = 2510
		,s_id = 3
		,ref_day = 14
		,progress = [#quest_progress{label = evt_sprite_tree, target = 0, target_val = 30, param = [lev_up]}]
		,award = [{10040,20}]
	};
get(2601) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2601
		,f_id = 2601
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80232,10}]
	};
get(2602) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2602
		,f_id = 2602
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 110, param = []}]
		,award = [{80232,10}]
	};
get(2603) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2603
		,f_id = 2603
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_term_beigns_order, target = 0, target_val = 1, param = []}]
		,award = [{80232,10}]
	};
get(2604) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2604
		,f_id = 2603
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_term_beigns_order, target = 0, target_val = 3, param = []}]
		,award = [{80232,20}]
	};
get(2605) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2605
		,f_id = 2604
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_win_order, target = 0, target_val = 1, param = [{difficulty,1}]}]
		,award = [{80234,1}]
	};
get(2606) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2606
		,f_id = 2604
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_win_order, target = 0, target_val = 1, param = [{difficulty,2}]}]
		,award = [{80234,1}]
	};
get(2607) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2607
		,f_id = 2604
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_win_order, target = 0, target_val = 1, param = [{difficulty,3}]}]
		,award = [{80234,1}]
	};
get(2608) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2608
		,f_id = 2604
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_win_order, target = 0, target_val = 1, param = [{difficulty,4}]}]
		,award = [{80234,1}]
	};
get(2609) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2609
		,f_id = 2605
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_paper, target = 0, target_val = 100, param = []}]
		,award = [{80233,1}]
	};
get(2610) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2610
		,f_id = 2605
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_paper, target = 0, target_val = 500, param = []}]
		,award = [{80233,2}]
	};
get(2611) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2611
		,f_id = 2605
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_paper, target = 0, target_val = 1000, param = []}]
		,award = [{80233,3}]
	};
get(2612) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44015
		,id = 2612
		,f_id = 2606
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_term_beigns_boss, target = 0, target_val = 1, param = []}]
		,award = [{80234,1}]
	};
get(2701) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44018
		,id = 2701
		,f_id = 2701
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{37009,8}]
	};
get(2702) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44018
		,id = 2702
		,f_id = 2702
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(2703) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44018
		,id = 2703
		,f_id = 2702
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(2704) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44018
		,id = 2704
		,f_id = 2704
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30507}]}]
		,award = [{10103,5}]
	};
get(2705) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44018
		,id = 2705
		,f_id = 2704
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30507}]}]
		,award = [{3,100}]
	};
get(2706) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44018
		,id = 2706
		,f_id = 2706
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50508}]}]
		,award = [{10103,5}]
	};
get(2707) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 44018
		,id = 2707
		,f_id = 2706
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50508}]}]
		,award = [{3,100}]
	};
get(2801) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2801
		,f_id = 2801
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(2802) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2802
		,f_id = 2802
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(2803) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2803
		,f_id = 2803
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(2804) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2804
		,f_id = 2804
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 50509, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(2805) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2805
		,f_id = 2804
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 50509, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(2806) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2806
		,f_id = 2805
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50509}]}]
		,award = [{10450,50}]
	};
get(2807) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2807
		,f_id = 2805
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50509}]}]
		,award = [{10450,100}]
	};
get(2808) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 45014
		,id = 2808
		,f_id = 2805
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,50509}]}]
		,award = [{10450,200}]
	};
get(2901) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2901
		,f_id = 2901
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80237,1}]
	};
get(2902) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2902
		,f_id = 2902
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80237,1}]
	};
get(2903) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2903
		,f_id = 2903
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
		,award = [{80237,1}]
	};
get(2904) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2904
		,f_id = 2904
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80237,1}]
	};
get(2905) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2905
		,f_id = 2905
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_petard_red_packet, target = 0, target_val = 3, param = []}]
		,award = [{80237,1}]
	};
get(2906) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2906
		,f_id = 2906
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_use_petard, target = 0, target_val = 1, param = []}]
		,award = [{80237,1}]
	};
get(2907) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2907
		,f_id = 2907
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 5, param = [{bind_star,5}]}]
		,award = [{80238,1}]
	};
get(2908) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2908
		,f_id = 2908
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_petard_score, target = 0, target_val = 100, param = []}]
		,award = [{80238,1}]
	};
get(2909) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2909
		,f_id = 2909
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_petard_send_red_packet, target = 0, target_val = 1, param = []}]
		,award = [{80238,1}]
	};
get(2910) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2910
		,f_id = 2910
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 10, param = []}]
		,award = [{80238,1}]
	};
get(2911) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2911
		,f_id = 2910
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 20, param = []}]
		,award = [{80238,1}]
	};
get(2912) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2912
		,f_id = 2910
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 30, param = []}]
		,award = [{80238,1}]
	};
get(2913) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2913
		,f_id = 2910
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 40, param = []}]
		,award = [{80238,1}]
	};
get(2914) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2914
		,f_id = 2910
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 50, param = []}]
		,award = [{80238,1}]
	};
get(2915) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2915
		,f_id = 2910
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 60, param = []}]
		,award = [{80238,1}]
	};
get(2916) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2916
		,f_id = 2910
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 70, param = []}]
		,award = [{80238,1}]
	};
get(2917) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2917
		,f_id = 2910
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 80, param = []}]
		,award = [{80238,1}]
	};
get(2918) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2918
		,f_id = 2910
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 90, param = []}]
		,award = [{80238,1}]
	};
get(2919) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2919
		,f_id = 2910
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 100, param = []}]
		,award = [{80238,1}]
	};
get(2920) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2920
		,f_id = 2910
		,s_id = 11
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 110, param = []}]
		,award = [{80238,1}]
	};
get(2921) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2921
		,f_id = 2910
		,s_id = 12
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 120, param = []}]
		,award = [{80238,1}]
	};
get(2922) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2922
		,f_id = 2910
		,s_id = 13
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 130, param = []}]
		,award = [{80238,1}]
	};
get(2923) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2923
		,f_id = 2910
		,s_id = 14
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 140, param = []}]
		,award = [{80238,1}]
	};
get(2924) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2924
		,f_id = 2910
		,s_id = 15
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 150, param = []}]
		,award = [{80238,1}]
	};
get(2925) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2925
		,f_id = 2910
		,s_id = 16
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 160, param = []}]
		,award = [{80238,1}]
	};
get(2926) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2926
		,f_id = 2910
		,s_id = 17
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 170, param = []}]
		,award = [{80238,1}]
	};
get(2927) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2927
		,f_id = 2910
		,s_id = 18
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 180, param = []}]
		,award = [{80238,1}]
	};
get(2928) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2928
		,f_id = 2910
		,s_id = 19
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 190, param = []}]
		,award = [{80238,1}]
	};
get(2929) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2929
		,f_id = 2910
		,s_id = 20
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 200, param = []}]
		,award = [{80238,1}]
	};
get(2930) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2930
		,f_id = 2910
		,s_id = 21
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 210, param = []}]
		,award = [{80238,1}]
	};
get(2931) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2931
		,f_id = 2910
		,s_id = 22
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 220, param = []}]
		,award = [{80238,1}]
	};
get(2932) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2932
		,f_id = 2910
		,s_id = 23
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 230, param = []}]
		,award = [{80238,1}]
	};
get(2933) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2933
		,f_id = 2910
		,s_id = 24
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 240, param = []}]
		,award = [{80238,1}]
	};
get(2934) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2934
		,f_id = 2910
		,s_id = 25
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 250, param = []}]
		,award = [{80238,1}]
	};
get(2935) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2935
		,f_id = 2910
		,s_id = 26
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 260, param = []}]
		,award = [{80238,1}]
	};
get(2936) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2936
		,f_id = 2910
		,s_id = 27
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 270, param = []}]
		,award = [{80238,1}]
	};
get(2937) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2937
		,f_id = 2910
		,s_id = 28
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 280, param = []}]
		,award = [{80238,1}]
	};
get(2938) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2938
		,f_id = 2910
		,s_id = 29
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 290, param = []}]
		,award = [{80238,1}]
	};
get(2939) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2939
		,f_id = 2910
		,s_id = 30
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 300, param = []}]
		,award = [{80238,1}]
	};
get(2940) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2940
		,f_id = 2910
		,s_id = 31
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 310, param = []}]
		,award = [{80238,1}]
	};
get(2941) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2941
		,f_id = 2910
		,s_id = 32
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 320, param = []}]
		,award = [{80238,1}]
	};
get(2942) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2942
		,f_id = 2910
		,s_id = 33
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 330, param = []}]
		,award = [{80238,1}]
	};
get(2943) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2943
		,f_id = 2910
		,s_id = 34
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 340, param = []}]
		,award = [{80238,1}]
	};
get(2944) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2944
		,f_id = 2910
		,s_id = 35
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 350, param = []}]
		,award = [{80238,1}]
	};
get(2945) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2945
		,f_id = 2910
		,s_id = 36
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 360, param = []}]
		,award = [{80238,1}]
	};
get(2946) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2946
		,f_id = 2910
		,s_id = 37
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 370, param = []}]
		,award = [{80238,1}]
	};
get(2947) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2947
		,f_id = 2910
		,s_id = 38
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 380, param = []}]
		,award = [{80238,1}]
	};
get(2948) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2948
		,f_id = 2910
		,s_id = 39
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 390, param = []}]
		,award = [{80238,1}]
	};
get(2949) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2949
		,f_id = 2910
		,s_id = 40
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 400, param = []}]
		,award = [{80238,1}]
	};
get(2950) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2950
		,f_id = 2910
		,s_id = 41
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 410, param = []}]
		,award = [{80238,1}]
	};
get(2951) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2951
		,f_id = 2910
		,s_id = 42
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 420, param = []}]
		,award = [{80238,1}]
	};
get(2952) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2952
		,f_id = 2910
		,s_id = 43
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 430, param = []}]
		,award = [{80238,1}]
	};
get(2953) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2953
		,f_id = 2910
		,s_id = 44
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 440, param = []}]
		,award = [{80238,1}]
	};
get(2954) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2954
		,f_id = 2910
		,s_id = 45
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 450, param = []}]
		,award = [{80238,1}]
	};
get(2955) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2955
		,f_id = 2910
		,s_id = 46
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 460, param = []}]
		,award = [{80238,1}]
	};
get(2956) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2956
		,f_id = 2910
		,s_id = 47
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 470, param = []}]
		,award = [{80238,1}]
	};
get(2957) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2957
		,f_id = 2910
		,s_id = 48
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 480, param = []}]
		,award = [{80238,1}]
	};
get(2958) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2958
		,f_id = 2910
		,s_id = 49
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 490, param = []}]
		,award = [{80238,1}]
	};
get(2959) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2959
		,f_id = 2910
		,s_id = 50
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 500, param = []}]
		,award = [{80238,1}]
	};
get(2960) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2960
		,f_id = 2910
		,s_id = 51
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 510, param = []}]
		,award = [{80238,1}]
	};
get(2961) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2961
		,f_id = 2910
		,s_id = 52
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 520, param = []}]
		,award = [{80238,1}]
	};
get(2962) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2962
		,f_id = 2910
		,s_id = 53
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 530, param = []}]
		,award = [{80238,1}]
	};
get(2963) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2963
		,f_id = 2910
		,s_id = 54
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 540, param = []}]
		,award = [{80238,1}]
	};
get(2964) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2964
		,f_id = 2910
		,s_id = 55
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 550, param = []}]
		,award = [{80238,1}]
	};
get(2965) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2965
		,f_id = 2910
		,s_id = 56
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 560, param = []}]
		,award = [{80238,1}]
	};
get(2966) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2966
		,f_id = 2910
		,s_id = 57
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 570, param = []}]
		,award = [{80238,1}]
	};
get(2967) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2967
		,f_id = 2910
		,s_id = 58
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 580, param = []}]
		,award = [{80238,1}]
	};
get(2968) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2968
		,f_id = 2910
		,s_id = 59
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 590, param = []}]
		,award = [{80238,1}]
	};
get(2969) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2969
		,f_id = 2910
		,s_id = 60
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 600, param = []}]
		,award = [{80238,1}]
	};
get(2970) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2970
		,f_id = 2911
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 10, param = []}]
		,award = [{80238,1}]
	};
get(2971) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2971
		,f_id = 2911
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 20, param = []}]
		,award = [{80238,1}]
	};
get(2972) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2972
		,f_id = 2911
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{80238,1}]
	};
get(2973) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2973
		,f_id = 2911
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 40, param = []}]
		,award = [{80238,1}]
	};
get(2974) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2974
		,f_id = 2911
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 50, param = []}]
		,award = [{80238,1}]
	};
get(2975) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2975
		,f_id = 2911
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 60, param = []}]
		,award = [{80238,1}]
	};
get(2976) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2976
		,f_id = 2911
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 70, param = []}]
		,award = [{80238,1}]
	};
get(2977) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2977
		,f_id = 2911
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 80, param = []}]
		,award = [{80238,1}]
	};
get(2978) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2978
		,f_id = 2911
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 90, param = []}]
		,award = [{80238,1}]
	};
get(2979) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2979
		,f_id = 2911
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 100, param = []}]
		,award = [{80238,1}]
	};
get(2980) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2980
		,f_id = 2911
		,s_id = 11
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 110, param = []}]
		,award = [{80238,1}]
	};
get(2981) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2981
		,f_id = 2911
		,s_id = 12
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 120, param = []}]
		,award = [{80238,1}]
	};
get(2982) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2982
		,f_id = 2911
		,s_id = 13
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 130, param = []}]
		,award = [{80238,1}]
	};
get(2983) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2983
		,f_id = 2911
		,s_id = 14
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 140, param = []}]
		,award = [{80238,1}]
	};
get(2984) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2984
		,f_id = 2911
		,s_id = 15
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 150, param = []}]
		,award = [{80238,1}]
	};
get(2985) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2985
		,f_id = 2911
		,s_id = 16
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 160, param = []}]
		,award = [{80238,1}]
	};
get(2986) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2986
		,f_id = 2911
		,s_id = 17
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 170, param = []}]
		,award = [{80238,1}]
	};
get(2987) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2987
		,f_id = 2911
		,s_id = 18
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 180, param = []}]
		,award = [{80238,1}]
	};
get(2988) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2988
		,f_id = 2911
		,s_id = 19
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 190, param = []}]
		,award = [{80238,1}]
	};
get(2989) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2989
		,f_id = 2911
		,s_id = 20
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 200, param = []}]
		,award = [{80238,1}]
	};
get(2990) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2990
		,f_id = 2911
		,s_id = 21
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 210, param = []}]
		,award = [{80238,1}]
	};
get(2991) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2991
		,f_id = 2911
		,s_id = 22
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 220, param = []}]
		,award = [{80238,1}]
	};
get(2992) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2992
		,f_id = 2911
		,s_id = 23
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 230, param = []}]
		,award = [{80238,1}]
	};
get(2993) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2993
		,f_id = 2911
		,s_id = 24
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 240, param = []}]
		,award = [{80238,1}]
	};
get(2994) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2994
		,f_id = 2911
		,s_id = 25
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 250, param = []}]
		,award = [{80238,1}]
	};
get(2995) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2995
		,f_id = 2911
		,s_id = 26
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 260, param = []}]
		,award = [{80238,1}]
	};
get(2996) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2996
		,f_id = 2911
		,s_id = 27
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 270, param = []}]
		,award = [{80238,1}]
	};
get(2997) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2997
		,f_id = 2911
		,s_id = 28
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 280, param = []}]
		,award = [{80238,1}]
	};
get(2998) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2998
		,f_id = 2911
		,s_id = 29
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 290, param = []}]
		,award = [{80238,1}]
	};
get(2999) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 2999
		,f_id = 2911
		,s_id = 30
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 300, param = []}]
		,award = [{80238,1}]
	};
get(3000) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3000
		,f_id = 2911
		,s_id = 31
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 310, param = []}]
		,award = [{80238,1}]
	};
get(3001) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3001
		,f_id = 2911
		,s_id = 32
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 320, param = []}]
		,award = [{80238,1}]
	};
get(3002) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3002
		,f_id = 2911
		,s_id = 33
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 330, param = []}]
		,award = [{80238,1}]
	};
get(3003) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3003
		,f_id = 2911
		,s_id = 34
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 340, param = []}]
		,award = [{80238,1}]
	};
get(3004) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3004
		,f_id = 2911
		,s_id = 35
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 350, param = []}]
		,award = [{80238,1}]
	};
get(3005) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3005
		,f_id = 2911
		,s_id = 36
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 360, param = []}]
		,award = [{80238,1}]
	};
get(3006) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3006
		,f_id = 2911
		,s_id = 37
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 370, param = []}]
		,award = [{80238,1}]
	};
get(3007) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3007
		,f_id = 2911
		,s_id = 38
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 380, param = []}]
		,award = [{80238,1}]
	};
get(3008) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3008
		,f_id = 2911
		,s_id = 39
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 390, param = []}]
		,award = [{80238,1}]
	};
get(3009) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3009
		,f_id = 2911
		,s_id = 40
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 400, param = []}]
		,award = [{80238,1}]
	};
get(3010) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3010
		,f_id = 2911
		,s_id = 41
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 410, param = []}]
		,award = [{80238,1}]
	};
get(3011) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3011
		,f_id = 2911
		,s_id = 42
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 420, param = []}]
		,award = [{80238,1}]
	};
get(3012) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3012
		,f_id = 2911
		,s_id = 43
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 430, param = []}]
		,award = [{80238,1}]
	};
get(3013) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3013
		,f_id = 2911
		,s_id = 44
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 440, param = []}]
		,award = [{80238,1}]
	};
get(3014) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3014
		,f_id = 2911
		,s_id = 45
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 450, param = []}]
		,award = [{80238,1}]
	};
get(3015) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3015
		,f_id = 2911
		,s_id = 46
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 460, param = []}]
		,award = [{80238,1}]
	};
get(3016) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3016
		,f_id = 2911
		,s_id = 47
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 470, param = []}]
		,award = [{80238,1}]
	};
get(3017) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3017
		,f_id = 2911
		,s_id = 48
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 480, param = []}]
		,award = [{80238,1}]
	};
get(3018) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3018
		,f_id = 2911
		,s_id = 49
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 490, param = []}]
		,award = [{80238,1}]
	};
get(3019) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3019
		,f_id = 2911
		,s_id = 50
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 500, param = []}]
		,award = [{80238,1}]
	};
get(3020) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3020
		,f_id = 2911
		,s_id = 51
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 510, param = []}]
		,award = [{80238,1}]
	};
get(3021) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3021
		,f_id = 2911
		,s_id = 52
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 520, param = []}]
		,award = [{80238,1}]
	};
get(3022) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3022
		,f_id = 2911
		,s_id = 53
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 530, param = []}]
		,award = [{80238,1}]
	};
get(3023) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3023
		,f_id = 2911
		,s_id = 54
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 540, param = []}]
		,award = [{80238,1}]
	};
get(3024) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3024
		,f_id = 2911
		,s_id = 55
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 550, param = []}]
		,award = [{80238,1}]
	};
get(3025) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3025
		,f_id = 2911
		,s_id = 56
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 560, param = []}]
		,award = [{80238,1}]
	};
get(3026) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3026
		,f_id = 2911
		,s_id = 57
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 570, param = []}]
		,award = [{80238,1}]
	};
get(3027) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3027
		,f_id = 2911
		,s_id = 58
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 580, param = []}]
		,award = [{80238,1}]
	};
get(3028) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3028
		,f_id = 2911
		,s_id = 59
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 590, param = []}]
		,award = [{80238,1}]
	};
get(3029) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3029
		,f_id = 2911
		,s_id = 60
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 600, param = []}]
		,award = [{80238,1}]
	};
get(3030) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3030
		,f_id = 2912
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 10, param = []}]
		,award = [{80237,1}]
	};
get(3031) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3031
		,f_id = 2912
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 20, param = []}]
		,award = [{80237,1}]
	};
get(3032) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3032
		,f_id = 2912
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 30, param = []}]
		,award = [{80237,1}]
	};
get(3033) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3033
		,f_id = 2912
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 40, param = []}]
		,award = [{80237,1}]
	};
get(3034) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3034
		,f_id = 2912
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 50, param = []}]
		,award = [{80237,1}]
	};
get(3035) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3035
		,f_id = 2912
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 60, param = []}]
		,award = [{80237,1}]
	};
get(3036) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3036
		,f_id = 2912
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 70, param = []}]
		,award = [{80237,1}]
	};
get(3037) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3037
		,f_id = 2912
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 80, param = []}]
		,award = [{80237,1}]
	};
get(3038) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3038
		,f_id = 2912
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 90, param = []}]
		,award = [{80237,1}]
	};
get(3039) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3039
		,f_id = 2912
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 100, param = []}]
		,award = [{80237,1}]
	};
get(3040) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3040
		,f_id = 2912
		,s_id = 11
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 110, param = []}]
		,award = [{80237,1}]
	};
get(3041) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3041
		,f_id = 2912
		,s_id = 12
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 120, param = []}]
		,award = [{80237,1}]
	};
get(3042) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3042
		,f_id = 2912
		,s_id = 13
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 130, param = []}]
		,award = [{80237,1}]
	};
get(3043) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3043
		,f_id = 2912
		,s_id = 14
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 140, param = []}]
		,award = [{80237,1}]
	};
get(3044) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3044
		,f_id = 2912
		,s_id = 15
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 150, param = []}]
		,award = [{80237,1}]
	};
get(3045) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3045
		,f_id = 2912
		,s_id = 16
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 160, param = []}]
		,award = [{80237,1}]
	};
get(3046) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3046
		,f_id = 2912
		,s_id = 17
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 170, param = []}]
		,award = [{80237,1}]
	};
get(3047) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3047
		,f_id = 2912
		,s_id = 18
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 180, param = []}]
		,award = [{80237,1}]
	};
get(3048) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3048
		,f_id = 2912
		,s_id = 19
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 190, param = []}]
		,award = [{80237,1}]
	};
get(3049) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3049
		,f_id = 2912
		,s_id = 20
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 200, param = []}]
		,award = [{80237,1}]
	};
get(3050) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3050
		,f_id = 2912
		,s_id = 21
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 210, param = []}]
		,award = [{80237,1}]
	};
get(3051) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3051
		,f_id = 2912
		,s_id = 22
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 220, param = []}]
		,award = [{80237,1}]
	};
get(3052) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3052
		,f_id = 2912
		,s_id = 23
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 230, param = []}]
		,award = [{80237,1}]
	};
get(3053) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3053
		,f_id = 2912
		,s_id = 24
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 240, param = []}]
		,award = [{80237,1}]
	};
get(3054) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3054
		,f_id = 2912
		,s_id = 25
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 250, param = []}]
		,award = [{80237,1}]
	};
get(3055) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3055
		,f_id = 2912
		,s_id = 26
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 260, param = []}]
		,award = [{80237,1}]
	};
get(3056) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3056
		,f_id = 2912
		,s_id = 27
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 270, param = []}]
		,award = [{80237,1}]
	};
get(3057) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3057
		,f_id = 2912
		,s_id = 28
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 280, param = []}]
		,award = [{80237,1}]
	};
get(3058) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3058
		,f_id = 2912
		,s_id = 29
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 290, param = []}]
		,award = [{80237,1}]
	};
get(3059) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3059
		,f_id = 2912
		,s_id = 30
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 300, param = []}]
		,award = [{80237,1}]
	};
get(3060) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3060
		,f_id = 2912
		,s_id = 31
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 310, param = []}]
		,award = [{80237,1}]
	};
get(3061) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3061
		,f_id = 2912
		,s_id = 32
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 320, param = []}]
		,award = [{80237,1}]
	};
get(3062) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3062
		,f_id = 2912
		,s_id = 33
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 330, param = []}]
		,award = [{80237,1}]
	};
get(3063) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3063
		,f_id = 2912
		,s_id = 34
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 340, param = []}]
		,award = [{80237,1}]
	};
get(3064) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3064
		,f_id = 2912
		,s_id = 35
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 350, param = []}]
		,award = [{80237,1}]
	};
get(3065) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3065
		,f_id = 2912
		,s_id = 36
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 360, param = []}]
		,award = [{80237,1}]
	};
get(3066) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3066
		,f_id = 2912
		,s_id = 37
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 370, param = []}]
		,award = [{80237,1}]
	};
get(3067) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3067
		,f_id = 2912
		,s_id = 38
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 380, param = []}]
		,award = [{80237,1}]
	};
get(3068) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3068
		,f_id = 2912
		,s_id = 39
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 390, param = []}]
		,award = [{80237,1}]
	};
get(3069) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3069
		,f_id = 2912
		,s_id = 40
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 400, param = []}]
		,award = [{80237,1}]
	};
get(3070) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3070
		,f_id = 2912
		,s_id = 41
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 410, param = []}]
		,award = [{80237,1}]
	};
get(3071) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3071
		,f_id = 2912
		,s_id = 42
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 420, param = []}]
		,award = [{80237,1}]
	};
get(3072) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3072
		,f_id = 2912
		,s_id = 43
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 430, param = []}]
		,award = [{80237,1}]
	};
get(3073) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3073
		,f_id = 2912
		,s_id = 44
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 440, param = []}]
		,award = [{80237,1}]
	};
get(3074) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3074
		,f_id = 2912
		,s_id = 45
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 450, param = []}]
		,award = [{80237,1}]
	};
get(3075) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3075
		,f_id = 2912
		,s_id = 46
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 460, param = []}]
		,award = [{80237,1}]
	};
get(3076) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3076
		,f_id = 2912
		,s_id = 47
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 470, param = []}]
		,award = [{80237,1}]
	};
get(3077) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3077
		,f_id = 2912
		,s_id = 48
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 480, param = []}]
		,award = [{80237,1}]
	};
get(3078) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3078
		,f_id = 2912
		,s_id = 49
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 490, param = []}]
		,award = [{80237,1}]
	};
get(3079) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3079
		,f_id = 2912
		,s_id = 50
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 500, param = []}]
		,award = [{80237,1}]
	};
get(3080) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3080
		,f_id = 2913
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 2, param = []}]
		,award = [{80238,1}]
	};
get(3081) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3081
		,f_id = 2913
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 4, param = []}]
		,award = [{80238,1}]
	};
get(3082) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3082
		,f_id = 2913
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 6, param = []}]
		,award = [{80238,1}]
	};
get(3083) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3083
		,f_id = 2913
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 8, param = []}]
		,award = [{80238,1}]
	};
get(3084) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3084
		,f_id = 2913
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 10, param = []}]
		,award = [{80238,1}]
	};
get(3085) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3085
		,f_id = 2913
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 12, param = []}]
		,award = [{80238,1}]
	};
get(3086) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3086
		,f_id = 2913
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 14, param = []}]
		,award = [{80238,1}]
	};
get(3087) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3087
		,f_id = 2913
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 16, param = []}]
		,award = [{80238,1}]
	};
get(3088) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3088
		,f_id = 2913
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 18, param = []}]
		,award = [{80238,1}]
	};
get(3089) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3089
		,f_id = 2913
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 20, param = []}]
		,award = [{80238,1}]
	};
get(3090) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3090
		,f_id = 2913
		,s_id = 11
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 22, param = []}]
		,award = [{80238,1}]
	};
get(3091) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3091
		,f_id = 2913
		,s_id = 12
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 24, param = []}]
		,award = [{80238,1}]
	};
get(3092) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3092
		,f_id = 2913
		,s_id = 13
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 26, param = []}]
		,award = [{80238,1}]
	};
get(3093) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3093
		,f_id = 2913
		,s_id = 14
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 28, param = []}]
		,award = [{80238,1}]
	};
get(3094) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3094
		,f_id = 2913
		,s_id = 15
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 30, param = []}]
		,award = [{80238,1}]
	};
get(3095) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3095
		,f_id = 2913
		,s_id = 16
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 32, param = []}]
		,award = [{80238,1}]
	};
get(3096) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3096
		,f_id = 2913
		,s_id = 17
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 34, param = []}]
		,award = [{80238,1}]
	};
get(3097) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3097
		,f_id = 2913
		,s_id = 18
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 36, param = []}]
		,award = [{80238,1}]
	};
get(3098) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3098
		,f_id = 2913
		,s_id = 19
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 38, param = []}]
		,award = [{80238,1}]
	};
get(3099) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3099
		,f_id = 2913
		,s_id = 20
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 40, param = []}]
		,award = [{80238,1}]
	};
get(3100) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3100
		,f_id = 2913
		,s_id = 21
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 42, param = []}]
		,award = [{80238,1}]
	};
get(3101) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3101
		,f_id = 2913
		,s_id = 22
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 44, param = []}]
		,award = [{80238,1}]
	};
get(3102) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3102
		,f_id = 2913
		,s_id = 23
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 46, param = []}]
		,award = [{80238,1}]
	};
get(3103) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3103
		,f_id = 2913
		,s_id = 24
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 48, param = []}]
		,award = [{80238,1}]
	};
get(3104) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3104
		,f_id = 2913
		,s_id = 25
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 50, param = []}]
		,award = [{80238,1}]
	};
get(3105) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3105
		,f_id = 2913
		,s_id = 26
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 52, param = []}]
		,award = [{80238,1}]
	};
get(3106) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3106
		,f_id = 2913
		,s_id = 27
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 54, param = []}]
		,award = [{80238,1}]
	};
get(3107) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3107
		,f_id = 2913
		,s_id = 28
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 56, param = []}]
		,award = [{80238,1}]
	};
get(3108) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3108
		,f_id = 2913
		,s_id = 29
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 58, param = []}]
		,award = [{80238,1}]
	};
get(3109) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3109
		,f_id = 2913
		,s_id = 30
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 60, param = []}]
		,award = [{80238,1}]
	};
get(3110) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3110
		,f_id = 2913
		,s_id = 31
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 62, param = []}]
		,award = [{80238,1}]
	};
get(3111) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3111
		,f_id = 2913
		,s_id = 32
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 64, param = []}]
		,award = [{80238,1}]
	};
get(3112) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3112
		,f_id = 2913
		,s_id = 33
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 66, param = []}]
		,award = [{80238,1}]
	};
get(3113) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3113
		,f_id = 2913
		,s_id = 34
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 68, param = []}]
		,award = [{80238,1}]
	};
get(3114) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3114
		,f_id = 2913
		,s_id = 35
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 70, param = []}]
		,award = [{80238,1}]
	};
get(3115) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3115
		,f_id = 2913
		,s_id = 36
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 72, param = []}]
		,award = [{80238,1}]
	};
get(3116) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3116
		,f_id = 2913
		,s_id = 37
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 74, param = []}]
		,award = [{80238,1}]
	};
get(3117) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3117
		,f_id = 2913
		,s_id = 38
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 76, param = []}]
		,award = [{80238,1}]
	};
get(3118) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3118
		,f_id = 2913
		,s_id = 39
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 78, param = []}]
		,award = [{80238,1}]
	};
get(3119) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3119
		,f_id = 2913
		,s_id = 40
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 80, param = []}]
		,award = [{80238,1}]
	};
get(3120) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3120
		,f_id = 2913
		,s_id = 41
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 82, param = []}]
		,award = [{80238,1}]
	};
get(3121) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3121
		,f_id = 2913
		,s_id = 42
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 84, param = []}]
		,award = [{80238,1}]
	};
get(3122) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3122
		,f_id = 2913
		,s_id = 43
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 86, param = []}]
		,award = [{80238,1}]
	};
get(3123) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3123
		,f_id = 2913
		,s_id = 44
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 88, param = []}]
		,award = [{80238,1}]
	};
get(3124) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3124
		,f_id = 2913
		,s_id = 45
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 90, param = []}]
		,award = [{80238,1}]
	};
get(3125) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3125
		,f_id = 2913
		,s_id = 46
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 92, param = []}]
		,award = [{80238,1}]
	};
get(3126) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3126
		,f_id = 2913
		,s_id = 47
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 94, param = []}]
		,award = [{80238,1}]
	};
get(3127) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3127
		,f_id = 2913
		,s_id = 48
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 96, param = []}]
		,award = [{80238,1}]
	};
get(3128) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3128
		,f_id = 2913
		,s_id = 49
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 98, param = []}]
		,award = [{80238,1}]
	};
get(3129) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46017
		,id = 3129
		,f_id = 2913
		,s_id = 50
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 100, param = []}]
		,award = [{80238,1}]
	};
get(3201) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3201
		,f_id = 3201
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(3202) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3202
		,f_id = 3202
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(3203) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3203
		,f_id = 3203
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [991032]}]
		,award = [{3,100}]
	};
get(3204) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3204
		,f_id = 3204
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(3205) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3205
		,f_id = 3204
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(3206) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3206
		,f_id = 3205
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30507}]}]
		,award = [{10103,5}]
	};
get(3207) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3207
		,f_id = 3205
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30507}]}]
		,award = [{3,100}]
	};
get(3208) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3208
		,f_id = 3206
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50508}]}]
		,award = [{10103,5}]
	};
get(3209) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3209
		,f_id = 3206
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50508}]}]
		,award = [{3,100}]
	};
get(3210) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3210
		,f_id = 3207
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(3211) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3211
		,f_id = 3207
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{25,200}]
	};
get(3212) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3212
		,f_id = 3207
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{25,300}]
	};
get(3213) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3213
		,f_id = 3207
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{25,500}]
	};
get(3214) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3214
		,f_id = 3208
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 1, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(3215) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3215
		,f_id = 3209
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{25,200}]
	};
get(3216) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3216
		,f_id = 3210
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(3217) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 46047
		,id = 3217
		,f_id = 3211
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{3,200}]
	};
get(99901) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99901
		,f_id = 99901
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1},{80239,10}]
	};
get(99902) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99902
		,f_id = 99902
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = r_evt_friend_add, target = 0, target_val = 1, param = []}]
		,award = [{37001,1},{80239,10}]
	};
get(99903) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99903
		,f_id = 99902
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = r_evt_friend_add, target = 0, target_val = 5, param = []}]
		,award = [{37001,1},{80239,10}]
	};
get(99904) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99904
		,f_id = 99902
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = r_evt_friend_add, target = 0, target_val = 10, param = []}]
		,award = [{37001,1},{80239,10}]
	};
get(99905) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99905
		,f_id = 99903
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 10, param = []}]
		,award = [{14,2},{80239,10}]
	};
get(99906) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99906
		,f_id = 99903
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 20, param = []}]
		,award = [{14,2},{80239,10}]
	};
get(99907) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99907
		,f_id = 99903
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 30, param = []}]
		,award = [{14,2},{80239,10}]
	};
get(99908) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99908
		,f_id = 99903
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 40, param = []}]
		,award = [{14,2},{80239,10}]
	};
get(99909) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99909
		,f_id = 99903
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 50, param = []}]
		,award = [{14,2},{80239,10}]
	};
get(99910) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99910
		,f_id = 99903
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 60, param = []}]
		,award = [{14,2},{80239,10}]
	};
get(99911) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99911
		,f_id = 99903
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 70, param = []}]
		,award = [{14,2},{80239,10}]
	};
get(99912) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99912
		,f_id = 99904
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{10103,5},{80239,10}]
	};
get(99913) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99913
		,f_id = 99904
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 20, param = []}]
		,award = [{10103,10},{80239,10}]
	};
get(99914) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99914
		,f_id = 99904
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 30, param = []}]
		,award = [{10103,15},{80239,10}]
	};
get(99915) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99915
		,f_id = 99904
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 40, param = []}]
		,award = [{25,300},{80239,10}]
	};
get(99916) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99916
		,f_id = 99904
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{25,400},{80239,10}]
	};
get(99917) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99917
		,f_id = 99904
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 60, param = []}]
		,award = [{25,500},{80239,10}]
	};
get(99918) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99918
		,f_id = 99905
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_war, target = 0, target_val = 1, param = []}]
		,award = [{10,100},{80239,10}]
	};
get(99919) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99919
		,f_id = 99906
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
		,award = [{10,50},{80239,10}]
	};
get(99920) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99920
		,f_id = 99906
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 2, param = []}]
		,award = [{10,50},{80239,10}]
	};
get(99921) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99921
		,f_id = 99906
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 3, param = []}]
		,award = [{10,80},{80239,10}]
	};
get(99922) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99922
		,f_id = 99906
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 4, param = []}]
		,award = [{10,100},{80239,10}]
	};
get(99923) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99923
		,f_id = 99906
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 5, param = []}]
		,award = [{10,100},{80239,10}]
	};
get(99924) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99924
		,f_id = 99906
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 6, param = []}]
		,award = [{10,120},{80239,10}]
	};
get(99925) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99925
		,f_id = 99906
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 7, param = []}]
		,award = [{10,150},{80239,10}]
	};
get(99926) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99926
		,f_id = 99907
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 2, param = []}]
		,award = [{10,100},{80239,10}]
	};
get(99927) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99927
		,f_id = 99907
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 5, param = []}]
		,award = [{10,100},{80239,10}]
	};
get(99928) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99928
		,f_id = 99907
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 10, param = []}]
		,award = [{10,150},{80239,10}]
	};
get(99929) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99929
		,f_id = 99907
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 15, param = []}]
		,award = [{10,150},{80239,10}]
	};
get(99930) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99930
		,f_id = 99907
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 20, param = []}]
		,award = [{10,200},{80239,10}]
	};
get(99931) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99931
		,f_id = 99907
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 24, param = []}]
		,award = [{10,200},{80239,10}]
	};
get(99932) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99932
		,f_id = 99907
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 28, param = []}]
		,award = [{10,200},{80239,10}]
	};
get(99933) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99933
		,f_id = 99908
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_primus_fight, target = 0, target_val = 1, param = []}]
		,award = [{3,100},{80239,10}]
	};
get(99934) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99934
		,f_id = 99909
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{10403,1},{80239,10}]
	};
get(99935) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99935
		,f_id = 99910
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 1, param = []}]
		,award = [{3,100},{80239,10}]
	};
get(99936) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99936
		,f_id = 99911
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 5, param = [{bind_star,5}]}]
		,award = [{3,200},{80239,10}]
	};
get(99937) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99937
		,f_id = 99911
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 10, param = [{bind_star,5}]}]
		,award = [{3,200},{80239,10}]
	};
get(99938) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99938
		,f_id = 99911
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 15, param = [{bind_star,5}]}]
		,award = [{10403,1},{80239,10}]
	};
get(99939) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 999001
		,id = 99939
		,f_id = 99911
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 20, param = [{bind_star,5}]}]
		,award = [{10403,1},{80239,10}]
	};
get(3301) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3301
		,f_id = 3301
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(3302) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3302
		,f_id = 3302
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(3303) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3303
		,f_id = 3303
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [93019]}]
		,award = [{3,50}]
	};
get(3304) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3304
		,f_id = 3304
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 30511, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(3305) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3305
		,f_id = 3304
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 30511, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(3306) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3306
		,f_id = 3305
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30511}]}]
		,award = [{10450,50}]
	};
get(3307) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3307
		,f_id = 3305
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30511}]}]
		,award = [{10450,100}]
	};
get(3308) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 47014
		,id = 3308
		,f_id = 3305
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,30511}]}]
		,award = [{10450,200}]
	};
get(3401) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48018
		,id = 3401
		,f_id = 3401
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(3402) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48018
		,id = 3402
		,f_id = 3402
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(3403) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48018
		,id = 3403
		,f_id = 3403
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [991032]}]
		,award = [{3,100}]
	};
get(3404) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48018
		,id = 3404
		,f_id = 3404
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(3405) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48018
		,id = 3405
		,f_id = 3404
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(3406) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48018
		,id = 3406
		,f_id = 3405
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40503}]}]
		,award = [{10103,5}]
	};
get(3407) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48018
		,id = 3407
		,f_id = 3405
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40503}]}]
		,award = [{3,100}]
	};
get(3501) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3501
		,f_id = 3501
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_double_kill, target = 0, target_val = 1, param = []}]
		,award = [{30,50}]
	};
get(3502) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3502
		,f_id = 3502
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 1, param = []}]
		,award = [{30,50}]
	};
get(3503) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3503
		,f_id = 3502
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 3, param = []}]
		,award = [{30,80}]
	};
get(3504) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3504
		,f_id = 3502
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{30,100}]
	};
get(3505) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3505
		,f_id = 3503
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_win, target = 0, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(3506) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3506
		,f_id = 3504
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_win, target = 0, target_val = 2, param = []}]
		,award = [{3,150}]
	};
get(3507) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3507
		,f_id = 3505
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_win, target = 0, target_val = 3, param = []}]
		,award = [{3,200}]
	};
get(3508) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3508
		,f_id = 3506
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_defense_success, target = 0, target_val = 1, param = []}]
		,award = [{30,50}]
	};
get(3509) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3509
		,f_id = 3506
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_defense_success, target = 0, target_val = 2, param = []}]
		,award = [{30,80}]
	};
get(3510) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48019
		,id = 3510
		,f_id = 3506
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_team_defense_success, target = 0, target_val = 3, param = []}]
		,award = [{30,100}]
	};
get(3601) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3601
		,f_id = 3601
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80246,1}]
	};
get(3602) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3602
		,f_id = 3602
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80246,2}]
	};
get(3603) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3603
		,f_id = 3603
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_enter_monopoly, target = 0, target_val = 1, param = []}]
		,award = [{80246,3}]
	};
get(3604) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3604
		,f_id = 3604
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_gain_home_coin, target = 0, target_val = 1, param = []}]
		,award = [{80246,3}]
	};
get(3605) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3605
		,f_id = 3605
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_monopoly_dice, target = 1, target_val = 5, param = []}]
		,award = [{80247,1}]
	};
get(3606) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3606
		,f_id = 3605
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_monopoly_dice, target = 1, target_val = 20, param = []}]
		,award = [{80247,1}]
	};
get(3607) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3607
		,f_id = 3605
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_monopoly_dice, target = 1, target_val = 20, param = []}]
		,award = [{80247,1}]
	};
get(3608) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3608
		,f_id = 3606
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_monopoly_dice, target = 2, target_val = 1, param = []}]
		,award = [{80246,3}]
	};
get(3609) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3609
		,f_id = 3607
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80246,2}]
	};
get(3610) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3610
		,f_id = 3607
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 20, param = []}]
		,award = [{80246,2}]
	};
get(3611) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3611
		,f_id = 3607
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 30, param = []}]
		,award = [{80247,1}]
	};
get(3612) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3612
		,f_id = 3607
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 40, param = []}]
		,award = [{80247,1}]
	};
get(3613) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3613
		,f_id = 3608
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
		,award = [{80246,2}]
	};
get(3614) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3614
		,f_id = 3609
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 1, param = []}]
		,award = [{80246,2}]
	};
get(3615) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3615
		,f_id = 3609
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 2, param = []}]
		,award = [{80246,2}]
	};
get(3616) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3616
		,f_id = 3610
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_dungeon, target = 0, target_val = 1, param = []}]
		,award = [{80246,5}]
	};
get(3617) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3617
		,f_id = 3610
		,s_id = 2
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_dungeon, target = 0, target_val = 5, param = []}]
		,award = [{80246,5}]
	};
get(3618) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3618
		,f_id = 3610
		,s_id = 3
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_dungeon, target = 0, target_val = 10, param = []}]
		,award = [{80246,5}]
	};
get(3619) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3619
		,f_id = 3610
		,s_id = 4
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_dungeon, target = 0, target_val = 15, param = []}]
		,award = [{80246,5}]
	};
get(3620) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3620
		,f_id = 3610
		,s_id = 5
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_dungeon, target = 0, target_val = 20, param = []}]
		,award = [{80246,5}]
	};
get(3621) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3621
		,f_id = 3610
		,s_id = 6
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_dungeon, target = 0, target_val = 25, param = []}]
		,award = [{80246,5}]
	};
get(3622) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3622
		,f_id = 3611
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_kill_boss, target = 0, target_val = 1, param = []}]
		,award = [{80246,5}]
	};
get(3623) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3623
		,f_id = 3611
		,s_id = 2
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_kill_boss, target = 0, target_val = 4, param = []}]
		,award = [{80246,5}]
	};
get(3624) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3624
		,f_id = 3611
		,s_id = 3
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_kill_boss, target = 0, target_val = 8, param = []}]
		,award = [{80246,5}]
	};
get(3625) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3625
		,f_id = 3611
		,s_id = 4
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_kill_boss, target = 0, target_val = 10, param = []}]
		,award = [{80246,5}]
	};
get(3626) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3626
		,f_id = 3611
		,s_id = 5
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_kill_boss, target = 0, target_val = 12, param = []}]
		,award = [{55807,1}]
	};
get(3627) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3627
		,f_id = 3612
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 1, target_val = 100, param = []}]
		,award = [{80246,5}]
	};
get(3628) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3628
		,f_id = 3612
		,s_id = 2
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 1, target_val = 500, param = []}]
		,award = [{80246,5}]
	};
get(3629) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3629
		,f_id = 3612
		,s_id = 3
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 1, target_val = 1000, param = []}]
		,award = [{80246,5}]
	};
get(3630) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3630
		,f_id = 3612
		,s_id = 4
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 1, target_val = 1500, param = []}]
		,award = [{80246,5}]
	};
get(3631) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3631
		,f_id = 3613
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 2, target_val = 100, param = []}]
		,award = [{80246,5}]
	};
get(3632) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3632
		,f_id = 3613
		,s_id = 2
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 2, target_val = 500, param = []}]
		,award = [{80246,5}]
	};
get(3633) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3633
		,f_id = 3613
		,s_id = 3
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 2, target_val = 1000, param = []}]
		,award = [{80246,5}]
	};
get(3634) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3634
		,f_id = 3613
		,s_id = 4
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 2, target_val = 1500, param = []}]
		,award = [{80246,5}]
	};
get(3635) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3635
		,f_id = 3614
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 3, target_val = 100, param = []}]
		,award = [{80246,5}]
	};
get(3636) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3636
		,f_id = 3614
		,s_id = 2
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 3, target_val = 500, param = []}]
		,award = [{80246,5}]
	};
get(3637) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3637
		,f_id = 3614
		,s_id = 3
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 3, target_val = 1000, param = []}]
		,award = [{80246,5}]
	};
get(3638) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3638
		,f_id = 3614
		,s_id = 4
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 3, target_val = 1500, param = []}]
		,award = [{80246,5}]
	};
get(3639) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3639
		,f_id = 3615
		,s_id = 1
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 4, target_val = 100, param = []}]
		,award = [{80246,5}]
	};
get(3640) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3640
		,f_id = 3615
		,s_id = 2
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 4, target_val = 500, param = []}]
		,award = [{80246,5}]
	};
get(3641) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3641
		,f_id = 3615
		,s_id = 3
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 4, target_val = 1000, param = []}]
		,award = [{80246,5}]
	};
get(3642) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48033
		,id = 3642
		,f_id = 3615
		,s_id = 4
		,ref_day = 28
		,progress = [#quest_progress{label = evt_monopoly_develop, target = 4, target_val = 1500, param = []}]
		,award = [{80246,5}]
	};
get(3701) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48036
		,id = 3701
		,f_id = 3701
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_sprite_lottery, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(3702) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48036
		,id = 3702
		,f_id = 3702
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [93041]}]
		,award = [{3,50}]
	};
get(3703) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48036
		,id = 3703
		,f_id = 3703
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_appoint_sprite, target = 0, target_val = 1, param = [113006]}]
		,award = [{10415,1}]
	};
get(3704) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48036
		,id = 3704
		,f_id = 3704
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_appoint_sprite, target = 0, target_val = 1, param = [113007]}]
		,award = [{10415,1}]
	};
get(3705) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48036
		,id = 3705
		,f_id = 3705
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_sprite, target = 0, target_val = 10, param = [{sprite_bid,[113006,113106,113206,113306,113406]}]}]
		,award = [{10450,50}]
	};
get(3706) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48036
		,id = 3706
		,f_id = 3705
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_sprite, target = 0, target_val = 20, param = [{sprite_bid,[113006,113106,113206,113306,113406]}]}]
		,award = [{10450,100}]
	};
get(3707) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 48036
		,id = 3707
		,f_id = 3705
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_sprite, target = 0, target_val = 30, param = [{sprite_bid,[113006,113106,113206,113306,113406]}]}]
		,award = [{10450,200}]
	};
get(3803) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49113
		,id = 3803
		,f_id = 3803
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [991032]}]
		,award = [{3,100}]
	};
get(3804) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49113
		,id = 3804
		,f_id = 3804
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(3805) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49113
		,id = 3805
		,f_id = 3804
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(3806) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49113
		,id = 3806
		,f_id = 3805
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40506}]}]
		,award = [{10103,5}]
	};
get(3807) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49113
		,id = 3807
		,f_id = 3805
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40506}]}]
		,award = [{3,100}]
	};
get(3808) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49113
		,id = 3808
		,f_id = 3806
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40508}]}]
		,award = [{10103,5}]
	};
get(3809) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49113
		,id = 3809
		,f_id = 3806
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40508}]}]
		,award = [{3,100}]
	};
get(3901) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3901
		,f_id = 3901
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_lottery, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(3902) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3902
		,f_id = 3902
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_add_new_partner_bi_bid, target = 20511, target_val = 1, param = [{star,5}]}]
		,award = [{10407,1}]
	};
get(3903) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3903
		,f_id = 3903
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [93019]}]
		,award = [{3,50}]
	};
get(3904) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3904
		,f_id = 3904
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 20511, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(3905) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3905
		,f_id = 3904
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 20511, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(3906) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3906
		,f_id = 3905
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20511}]}]
		,award = [{10450,50}]
	};
get(3907) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3907
		,f_id = 3905
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20511}]}]
		,award = [{10450,100}]
	};
get(3908) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49212
		,id = 3908
		,f_id = 3905
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,20511}]}]
		,award = [{10450,200}]
	};
get(4001) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4001
		,f_id = 4001
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4002) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4002
		,f_id = 4002
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4003) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4003
		,f_id = 4003
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [991032]}]
		,award = [{3,100}]
	};
get(4004) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4004
		,f_id = 4004
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(4005) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4005
		,f_id = 4004
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(4006) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4006
		,f_id = 4005
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40507}]}]
		,award = [{10103,5}]
	};
get(4007) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4007
		,f_id = 4005
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40507}]}]
		,award = [{3,100}]
	};
get(4008) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4008
		,f_id = 4006
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30507}]}]
		,award = [{10103,5}]
	};
get(4009) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4009
		,f_id = 4006
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30507}]}]
		,award = [{3,100}]
	};
get(4010) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4010
		,f_id = 4007
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20508}]}]
		,award = [{10103,5}]
	};
get(4011) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49312
		,id = 4011
		,f_id = 4007
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20508}]}]
		,award = [{3,100}]
	};
get(4101) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4101
		,f_id = 4101
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4102) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4102
		,f_id = 4102
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4103) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4103
		,f_id = 4103
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [991032]}]
		,award = [{3,100}]
	};
get(4104) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4104
		,f_id = 4104
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(4105) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4105
		,f_id = 4104
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(4106) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4106
		,f_id = 4105
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40509}]}]
		,award = [{10103,5}]
	};
get(4107) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4107
		,f_id = 4105
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40509}]}]
		,award = [{3,100}]
	};
get(4108) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4108
		,f_id = 4106
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10502}]}]
		,award = [{10103,5}]
	};
get(4109) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4109
		,f_id = 4106
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10502}]}]
		,award = [{3,100}]
	};
get(4110) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4110
		,f_id = 4107
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20510}]}]
		,award = [{10103,5}]
	};
get(4111) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49412
		,id = 4111
		,f_id = 4107
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20510}]}]
		,award = [{3,100}]
	};
get(4201) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4201
		,f_id = 4201
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4202) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4202
		,f_id = 4202
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4203) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4203
		,f_id = 4203
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [991032]}]
		,award = [{3,100}]
	};
get(4204) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4204
		,f_id = 4204
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 5, target_val = 1, param = [pass]}]
		,award = [{25,100}]
	};
get(4205) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4205
		,f_id = 4204
		,s_id = 2
		,ref_day = 1
		,progress = [#quest_progress{label = evt_expedition_fight, target = 10, target_val = 1, param = [pass]}]
		,award = [{25,200}]
	};
get(4206) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4206
		,f_id = 4205
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50508}]}]
		,award = [{10103,5}]
	};
get(4207) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4207
		,f_id = 4205
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50508}]}]
		,award = [{3,100}]
	};
get(4208) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4208
		,f_id = 4206
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10505}]}]
		,award = [{10103,5}]
	};
get(4209) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4209
		,f_id = 4206
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10505}]}]
		,award = [{3,100}]
	};
get(4210) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4210
		,f_id = 4207
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30509}]}]
		,award = [{10103,5}]
	};
get(4211) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49512
		,id = 4211
		,f_id = 4207
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30509}]}]
		,award = [{3,100}]
	};
get(4301) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4301
		,f_id = 4301
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4302) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4302
		,f_id = 4302
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4303) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4303
		,f_id = 4303
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_lottery, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(4305) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4305
		,f_id = 4304
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [93019]}]
		,award = [{3,50}]
	};
get(4306) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4306
		,f_id = 4305
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 50510, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(4307) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4307
		,f_id = 4305
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 50510, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(4308) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4308
		,f_id = 4306
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50510}]}]
		,award = [{10450,50}]
	};
get(4309) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4309
		,f_id = 4306
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50510}]}]
		,award = [{10450,100}]
	};
get(4310) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49612
		,id = 4310
		,f_id = 4306
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,50510}]}]
		,award = [{10450,200}]
	};
get(4401) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49613
		,id = 4401
		,f_id = 4401
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_dun, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(4402) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49613
		,id = 4402
		,f_id = 4402
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 3, param = []}]
		,award = [{25,100}]
	};
get(4403) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49613
		,id = 4403
		,f_id = 4402
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 5, param = []}]
		,award = [{25,150}]
	};
get(4404) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49613
		,id = 4404
		,f_id = 4402
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 8, param = []}]
		,award = [{25,200}]
	};
get(4405) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49613
		,id = 4405
		,f_id = 4402
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 12, param = []}]
		,award = [{25,200}]
	};
get(4406) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49613
		,id = 4406
		,f_id = 4403
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_reply, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(4407) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49613
		,id = 4407
		,f_id = 4404
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_loan, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(4501) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4501
		,f_id = 4501
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4502) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4502
		,f_id = 4502
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4503) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4503
		,f_id = 4503
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_loan, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(4504) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4504
		,f_id = 4504
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50509}]}]
		,award = [{10103,5}]
	};
get(4505) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4505
		,f_id = 4504
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50509}]}]
		,award = [{3,100}]
	};
get(4506) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4506
		,f_id = 4505
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20507}]}]
		,award = [{10103,5}]
	};
get(4507) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4507
		,f_id = 4505
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20507}]}]
		,award = [{3,100}]
	};
get(4508) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4508
		,f_id = 4506
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10511}]}]
		,award = [{10103,5}]
	};
get(4509) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49635
		,id = 4509
		,f_id = 4506
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10511}]}]
		,award = [{3,100}]
	};
get(4601) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4601
		,f_id = 4601
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4602) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4602
		,f_id = 4602
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4603) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4603
		,f_id = 4603
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 4, param = []}]
		,award = [{25,100}]
	};
get(4604) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4604
		,f_id = 4603
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 8, param = []}]
		,award = [{25,150}]
	};
get(4605) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4605
		,f_id = 4604
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40508}]}]
		,award = [{10103,5}]
	};
get(4606) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4606
		,f_id = 4604
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40508}]}]
		,award = [{3,100}]
	};
get(4607) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4607
		,f_id = 4605
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20511}]}]
		,award = [{10103,5}]
	};
get(4608) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4608
		,f_id = 4605
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20511}]}]
		,award = [{3,100}]
	};
get(4609) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4609
		,f_id = 4606
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30507}]}]
		,award = [{10103,5}]
	};
get(4610) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49712
		,id = 4610
		,f_id = 4606
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30507}]}]
		,award = [{3,100}]
	};
get(4701) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4701
		,f_id = 4701
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4702) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4702
		,f_id = 4702
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4703) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4703
		,f_id = 4703
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 4, param = []}]
		,award = [{25,100}]
	};
get(4704) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4704
		,f_id = 4703
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 8, param = []}]
		,award = [{25,150}]
	};
get(4705) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4705
		,f_id = 4704
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50504}]}]
		,award = [{10103,5}]
	};
get(4706) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4706
		,f_id = 4704
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50504}]}]
		,award = [{3,100}]
	};
get(4707) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4707
		,f_id = 4705
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10510}]}]
		,award = [{10103,5}]
	};
get(4708) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4708
		,f_id = 4705
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10510}]}]
		,award = [{3,100}]
	};
get(4709) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4709
		,f_id = 4706
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20510}]}]
		,award = [{10103,5}]
	};
get(4710) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49812
		,id = 4710
		,f_id = 4706
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20510}]}]
		,award = [{3,100}]
	};
get(4801) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4801
		,f_id = 4801
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4802) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4802
		,f_id = 4802
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(4803) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4803
		,f_id = 4803
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_lottery, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(4804) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4804
		,f_id = 4804
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [93019]}]
		,award = [{3,50}]
	};
get(4805) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4805
		,f_id = 4805
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 40510, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(4806) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4806
		,f_id = 4805
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 40510, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(4807) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4807
		,f_id = 4806
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40510}]}]
		,award = [{10450,50}]
	};
get(4808) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4808
		,f_id = 4806
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40510}]}]
		,award = [{10450,100}]
	};
get(4809) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49832
		,id = 4809
		,f_id = 4806
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,40510}]}]
		,award = [{10450,200}]
	};
get(4901) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4901
		,f_id = 4901
		,s_id = 1
		,ref_day = 6
		,progress = [#quest_progress{label = evt_enter_nian, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(4902) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4902
		,f_id = 4902
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_nian_firework, target = 0, target_val = 1, param = []}]
		,award = [{10002,2}]
	};
get(4903) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4903
		,f_id = 4903
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_nian_red_packet, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(4904) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4904
		,f_id = 4904
		,s_id = 1
		,ref_day = 6
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 1, param = []}]
		,award = [{10450,50}]
	};
get(4905) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4905
		,f_id = 4904
		,s_id = 2
		,ref_day = 6
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 5, param = []}]
		,award = [{10450,100}]
	};
get(4906) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4906
		,f_id = 4904
		,s_id = 3
		,ref_day = 6
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 10, param = []}]
		,award = [{10450,100}]
	};
get(4907) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4907
		,f_id = 4904
		,s_id = 4
		,ref_day = 6
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 15, param = []}]
		,award = [{10450,200}]
	};
get(4908) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4908
		,f_id = 4905
		,s_id = 1
		,ref_day = 6
		,progress = [#quest_progress{label = evt_nian_fight_big_monster, target = 0, target_val = 1, param = []}]
		,award = [{10450,50}]
	};
get(4909) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4909
		,f_id = 4905
		,s_id = 2
		,ref_day = 6
		,progress = [#quest_progress{label = evt_nian_fight_big_monster, target = 0, target_val = 3, param = []}]
		,award = [{10450,100}]
	};
get(4910) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49833
		,id = 4910
		,f_id = 4905
		,s_id = 3
		,ref_day = 6
		,progress = [#quest_progress{label = evt_nian_fight_big_monster, target = 0, target_val = 6, param = []}]
		,award = [{10450,200}]
	};
get(5001) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5001
		,f_id = 5001
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_nian, target = 0, target_val = 1, param = []}]
		,award = [{37010,1}]
	};
get(5002) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5002
		,f_id = 5002
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_nian_firework, target = 0, target_val = 1, param = []}]
		,award = [{10002,2}]
	};
get(5003) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5003
		,f_id = 5003
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_nian_red_packet, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(5004) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5004
		,f_id = 5004
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 1, param = []}]
		,award = [{37010,1}]
	};
get(5005) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5005
		,f_id = 5004
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 5, param = []}]
		,award = [{37010,1}]
	};
get(5006) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5006
		,f_id = 5004
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 10, param = []}]
		,award = [{37010,1}]
	};
get(5007) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5007
		,f_id = 5004
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_monster, target = 0, target_val = 15, param = []}]
		,award = [{37010,1}]
	};
get(5008) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5008
		,f_id = 5005
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_big_monster, target = 0, target_val = 1, param = []}]
		,award = [{37010,1}]
	};
get(5009) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5009
		,f_id = 5005
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_big_monster, target = 0, target_val = 3, param = []}]
		,award = [{37010,1}]
	};
get(5010) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5010
		,f_id = 5005
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_big_monster, target = 0, target_val = 6, param = []}]
		,award = [{37010,1}]
	};
get(5011) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49880
		,id = 5011
		,f_id = 5006
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_nian_fight_gold_monster, target = 0, target_val = 10, param = []}]
		,award = [{55809,1}]
	};
get(5101) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5101
		,f_id = 5101
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(5102) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5102
		,f_id = 5102
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(5103) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5103
		,f_id = 5103
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 4, param = []}]
		,award = [{25,100}]
	};
get(5104) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5104
		,f_id = 5103
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 8, param = []}]
		,award = [{25,150}]
	};
get(5105) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5105
		,f_id = 5104
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50508}]}]
		,award = [{10103,5}]
	};
get(5106) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5106
		,f_id = 5104
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50508}]}]
		,award = [{3,100}]
	};
get(5107) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5107
		,f_id = 5105
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30511}]}]
		,award = [{10103,5}]
	};
get(5108) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5108
		,f_id = 5105
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30511}]}]
		,award = [{3,100}]
	};
get(5109) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5109
		,f_id = 5106
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20507}]}]
		,award = [{10103,5}]
	};
get(5110) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49881
		,id = 5110
		,f_id = 5106
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20507}]}]
		,award = [{3,100}]
	};
get(5201) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5201
		,f_id = 5201
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(5202) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5202
		,f_id = 5202
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(5203) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5203
		,f_id = 5203
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 4, param = []}]
		,award = [{25,100}]
	};
get(5204) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5204
		,f_id = 5203
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_secret_kill_monster, target = 0, target_val = 8, param = []}]
		,award = [{25,150}]
	};
get(5205) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5205
		,f_id = 5204
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,50509}]}]
		,award = [{10103,5}]
	};
get(5206) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5206
		,f_id = 5204
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,50509}]}]
		,award = [{3,100}]
	};
get(5207) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5207
		,f_id = 5205
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30509}]}]
		,award = [{10103,5}]
	};
get(5208) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5208
		,f_id = 5205
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30509}]}]
		,award = [{3,100}]
	};
get(5209) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5209
		,f_id = 5206
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10502}]}]
		,award = [{10103,5}]
	};
get(5210) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49901
		,id = 5210
		,f_id = 5206
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10502}]}]
		,award = [{3,100}]
	};
get(5301) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5301
		,f_id = 5301
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(5302) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5302
		,f_id = 5301
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{25,200}]
	};
get(5303) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5303
		,f_id = 5301
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{25,300}]
	};
get(5304) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5304
		,f_id = 5301
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{25,500}]
	};
get(5305) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5305
		,f_id = 5302
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 1, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(5306) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5306
		,f_id = 5303
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{25,200}]
	};
get(5307) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5307
		,f_id = 5304
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(5308) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49903
		,id = 5308
		,f_id = 5305
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{3,200}]
	};
get(5401) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5401
		,f_id = 5401
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(5402) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5402
		,f_id = 5401
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 5, param = []}]
		,award = [{25,200}]
	};
get(5403) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5403
		,f_id = 5401
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 10, param = []}]
		,award = [{25,300}]
	};
get(5404) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5404
		,f_id = 5401
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_fight_holiday_boss_new, target = 0, target_val = 15, param = []}]
		,award = [{25,500}]
	};
get(5405) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5405
		,f_id = 5402
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 1, target_val = 1, param = []}]
		,award = [{25,100}]
	};
get(5406) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5406
		,f_id = 5403
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 5, target_val = 1, param = []}]
		,award = [{25,200}]
	};
get(5407) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5407
		,f_id = 5404
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 10, target_val = 1, param = []}]
		,award = [{3,100}]
	};
get(5408) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49904
		,id = 5408
		,f_id = 5405
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_pass_holiday_boss_new, target = 15, target_val = 1, param = []}]
		,award = [{3,200}]
	};
get(5601) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5601
		,f_id = 5601
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{81002,1}]
	};
get(5602) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5602
		,f_id = 5602
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{81002,1}]
	};
get(5603) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5603
		,f_id = 5603
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
		,award = [{81002,1}]
	};
get(5604) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5604
		,f_id = 5604
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 5, param = []}]
		,award = [{81002,1}]
	};
get(5605) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5605
		,f_id = 5605
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_donate_sweet_score, target = 0, target_val = 100, param = []}]
		,award = [{81004,1}]
	};
get(5606) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5606
		,f_id = 5606
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 10, param = []}]
		,award = [{81004,2}]
	};
get(5607) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5607
		,f_id = 5606
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 20, param = []}]
		,award = [{81004,2}]
	};
get(5608) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5608
		,f_id = 5606
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 30, param = []}]
		,award = [{81004,2}]
	};
get(5609) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5609
		,f_id = 5606
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 40, param = []}]
		,award = [{81004,2}]
	};
get(5610) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5610
		,f_id = 5606
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 50, param = []}]
		,award = [{81004,2}]
	};
get(5611) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5611
		,f_id = 5606
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 60, param = []}]
		,award = [{81004,2}]
	};
get(5612) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5612
		,f_id = 5606
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 70, param = []}]
		,award = [{81004,2}]
	};
get(5613) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5613
		,f_id = 5606
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 80, param = []}]
		,award = [{81004,2}]
	};
get(5614) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5614
		,f_id = 5606
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 90, param = []}]
		,award = [{81004,2}]
	};
get(5615) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5615
		,f_id = 5606
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 100, param = []}]
		,award = [{81004,2}]
	};
get(5616) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5616
		,f_id = 5606
		,s_id = 11
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 110, param = []}]
		,award = [{81004,2}]
	};
get(5617) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5617
		,f_id = 5606
		,s_id = 12
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 120, param = []}]
		,award = [{81004,2}]
	};
get(5618) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5618
		,f_id = 5606
		,s_id = 13
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 130, param = []}]
		,award = [{81004,2}]
	};
get(5619) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5619
		,f_id = 5606
		,s_id = 14
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 140, param = []}]
		,award = [{81004,2}]
	};
get(5620) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5620
		,f_id = 5606
		,s_id = 15
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 150, param = []}]
		,award = [{81004,2}]
	};
get(5621) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5621
		,f_id = 5606
		,s_id = 16
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 160, param = []}]
		,award = [{81004,2}]
	};
get(5622) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5622
		,f_id = 5606
		,s_id = 17
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 170, param = []}]
		,award = [{81004,2}]
	};
get(5623) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5623
		,f_id = 5606
		,s_id = 18
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 180, param = []}]
		,award = [{81004,2}]
	};
get(5624) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5624
		,f_id = 5606
		,s_id = 19
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 190, param = []}]
		,award = [{81004,2}]
	};
get(5625) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5625
		,f_id = 5606
		,s_id = 20
		,ref_day = 7
		,progress = [#quest_progress{label = evt_elite_recruit, target = 0, target_val = 200, param = []}]
		,award = [{81004,2}]
	};
get(5626) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5626
		,f_id = 5607
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 10, param = []}]
		,award = [{81003,1}]
	};
get(5627) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5627
		,f_id = 5607
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 20, param = []}]
		,award = [{81003,1}]
	};
get(5628) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5628
		,f_id = 5607
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{81003,1}]
	};
get(5629) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5629
		,f_id = 5607
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 40, param = []}]
		,award = [{81003,1}]
	};
get(5630) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5630
		,f_id = 5607
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 50, param = []}]
		,award = [{81003,1}]
	};
get(5631) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5631
		,f_id = 5607
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 60, param = []}]
		,award = [{81003,1}]
	};
get(5632) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5632
		,f_id = 5607
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 70, param = []}]
		,award = [{81003,1}]
	};
get(5633) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5633
		,f_id = 5607
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 80, param = []}]
		,award = [{81003,1}]
	};
get(5634) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5634
		,f_id = 5607
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 90, param = []}]
		,award = [{81003,1}]
	};
get(5635) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5635
		,f_id = 5607
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 100, param = []}]
		,award = [{81003,1}]
	};
get(5636) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5636
		,f_id = 5607
		,s_id = 11
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 110, param = []}]
		,award = [{81003,1}]
	};
get(5637) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5637
		,f_id = 5607
		,s_id = 12
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 120, param = []}]
		,award = [{81003,1}]
	};
get(5638) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5638
		,f_id = 5607
		,s_id = 13
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 130, param = []}]
		,award = [{81003,1}]
	};
get(5639) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5639
		,f_id = 5607
		,s_id = 14
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 140, param = []}]
		,award = [{81003,1}]
	};
get(5640) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5640
		,f_id = 5607
		,s_id = 15
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 150, param = []}]
		,award = [{81003,1}]
	};
get(5641) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5641
		,f_id = 5607
		,s_id = 16
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 160, param = []}]
		,award = [{81003,1}]
	};
get(5642) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5642
		,f_id = 5607
		,s_id = 17
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 170, param = []}]
		,award = [{81003,1}]
	};
get(5643) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5643
		,f_id = 5607
		,s_id = 18
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 180, param = []}]
		,award = [{81003,1}]
	};
get(5644) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5644
		,f_id = 5607
		,s_id = 19
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 190, param = []}]
		,award = [{81003,1}]
	};
get(5645) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5645
		,f_id = 5607
		,s_id = 20
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 200, param = []}]
		,award = [{81003,1}]
	};
get(5646) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5646
		,f_id = 5608
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 10, param = []}]
		,award = [{81002,1}]
	};
get(5647) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5647
		,f_id = 5608
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 20, param = []}]
		,award = [{81002,1}]
	};
get(5648) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5648
		,f_id = 5608
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 30, param = []}]
		,award = [{81002,1}]
	};
get(5649) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5649
		,f_id = 5608
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 40, param = []}]
		,award = [{81002,1}]
	};
get(5650) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5650
		,f_id = 5608
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 50, param = []}]
		,award = [{81002,1}]
	};
get(5651) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5651
		,f_id = 5608
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 60, param = []}]
		,award = [{81002,1}]
	};
get(5652) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5652
		,f_id = 5608
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 70, param = []}]
		,award = [{81002,1}]
	};
get(5653) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5653
		,f_id = 5608
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 80, param = []}]
		,award = [{81002,1}]
	};
get(5654) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5654
		,f_id = 5608
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 90, param = []}]
		,award = [{81002,1}]
	};
get(5655) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5655
		,f_id = 5608
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_normal_recruit, target = 0, target_val = 100, param = []}]
		,award = [{81002,1}]
	};
get(5656) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5656
		,f_id = 5609
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 5, param = []}]
		,award = [{81004,2}]
	};
get(5657) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5657
		,f_id = 5609
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 10, param = []}]
		,award = [{81004,2}]
	};
get(5658) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5658
		,f_id = 5609
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 15, param = []}]
		,award = [{81004,2}]
	};
get(5659) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5659
		,f_id = 5609
		,s_id = 4
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 20, param = []}]
		,award = [{81004,2}]
	};
get(5660) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5660
		,f_id = 5609
		,s_id = 5
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 25, param = []}]
		,award = [{81004,2}]
	};
get(5661) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5661
		,f_id = 5609
		,s_id = 6
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 30, param = []}]
		,award = [{81004,2}]
	};
get(5662) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5662
		,f_id = 5609
		,s_id = 7
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 35, param = []}]
		,award = [{81004,2}]
	};
get(5663) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5663
		,f_id = 5609
		,s_id = 8
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 40, param = []}]
		,award = [{81004,2}]
	};
get(5664) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5664
		,f_id = 5609
		,s_id = 9
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 45, param = []}]
		,award = [{81004,2}]
	};
get(5665) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49906
		,id = 5665
		,f_id = 5609
		,s_id = 10
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 50, param = []}]
		,award = [{81004,2}]
	};
get(5701) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5701
		,f_id = 5701
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(5702) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5702
		,f_id = 5702
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(5703) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5703
		,f_id = 5703
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_lottery, target = 0, target_val = 1, param = []}]
		,award = [{3,50}]
	};
get(5704) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5704
		,f_id = 5704
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_recruit_trial_partner, target = 0, target_val = 1, param = [93019]}]
		,award = [{3,50}]
	};
get(5705) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5705
		,f_id = 5705
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 10512, target_val = 100, param = []}]
		,award = [{10001,500}]
	};
get(5706) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5706
		,f_id = 5705
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_partner_levelup, target = 10512, target_val = 205, param = []}]
		,award = [{10001,1000}]
	};
get(5707) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5707
		,f_id = 5706
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,10512}]}]
		,award = [{10450,50}]
	};
get(5708) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5708
		,f_id = 5706
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,10512}]}]
		,award = [{10450,100}]
	};
get(5709) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49932
		,id = 5709
		,f_id = 5706
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 30, param = [{use,10512}]}]
		,award = [{10450,200}]
	};
get(5801) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5801
		,f_id = 5801
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(5802) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5802
		,f_id = 5802
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(5803) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5803
		,f_id = 5803
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 10, param = []}]
		,award = [{25,100}]
	};
get(5804) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5804
		,f_id = 5803
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 20, param = []}]
		,award = [{25,150}]
	};
get(5805) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5805
		,f_id = 5804
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40508}]}]
		,award = [{10103,5}]
	};
get(5806) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5806
		,f_id = 5804
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40508}]}]
		,award = [{3,100}]
	};
get(5807) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5807
		,f_id = 5805
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30502}]}]
		,award = [{10103,5}]
	};
get(5808) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5808
		,f_id = 5805
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30502}]}]
		,award = [{3,100}]
	};
get(5809) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5809
		,f_id = 5806
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20508}]}]
		,award = [{10103,5}]
	};
get(5810) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49951
		,id = 5810
		,f_id = 5806
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20508}]}]
		,award = [{3,100}]
	};
get(5901) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5901
		,f_id = 5901
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{37001,1}]
	};
get(5902) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5902
		,f_id = 5902
		,s_id = 1
		,ref_day = 1
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{29,1}]
	};
get(5903) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5903
		,f_id = 5903
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 20, param = []}]
		,award = [{25,100}]
	};
get(5904) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5904
		,f_id = 5903
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 40, param = []}]
		,award = [{25,150}]
	};
get(5905) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5905
		,f_id = 5904
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,40510}]}]
		,award = [{10103,5}]
	};
get(5906) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5906
		,f_id = 5904
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,40510}]}]
		,award = [{3,100}]
	};
get(5907) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5907
		,f_id = 5905
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,30508}]}]
		,award = [{10103,5}]
	};
get(5908) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5908
		,f_id = 5905
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,30508}]}]
		,award = [{3,100}]
	};
get(5909) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5909
		,f_id = 5906
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 10, param = [{use,20507}]}]
		,award = [{10103,5}]
	};
get(5910) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 49966
		,id = 5910
		,f_id = 5906
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_arena_use_partner, target = 0, target_val = 20, param = [{use,20507}]}]
		,award = [{3,100}]
	};
get(6001) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6001
		,f_id = 6001
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_enter_holiday_arena_team, target = 0, target_val = 1, param = []}]
		,award = [{80267,150}]
	};
get(6002) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6002
		,f_id = 6002
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_lev_up, target = 0, target_val = 1, param = []}]
		,award = [{80267,700}]
	};
get(6003) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6003
		,f_id = 6003
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_join_team, target = 0, target_val = 1, param = []}]
		,award = [{80267,200}]
	};
get(6004) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6004
		,f_id = 6004
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_combat_win_count, target = 0, target_val = 1, param = []}]
		,award = [{80267,200}]
	};
get(6005) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6005
		,f_id = 6004
		,s_id = 2
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_combat_win_count, target = 0, target_val = 4, param = []}]
		,award = [{80267,400}]
	};
get(6006) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6006
		,f_id = 6004
		,s_id = 3
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_combat_win_count, target = 0, target_val = 8, param = []}]
		,award = [{80267,700}]
	};
get(6007) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6007
		,f_id = 6005
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_combat_count, target = 0, target_val = 1, param = []}]
		,award = [{80267,200}]
	};
get(6008) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6008
		,f_id = 6006
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_combat_count, target = 0, target_val = 5, param = []}]
		,award = [{80267,400}]
	};
get(6009) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6009
		,f_id = 6007
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_combat_count, target = 0, target_val = 10, param = []}]
		,award = [{80267,800}]
	};
get(6010) -> 
	#holiday_lanterm_adventure_data{
		camp_id = 50023
		,id = 6010
		,f_id = 6008
		,s_id = 1
		,ref_day = 7
		,progress = [#quest_progress{label = evt_holiday_arena_team_combat_count, target = 0, target_val = 20, param = []}]
		,award = [{60134,1}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

get_quest_by_camp_id(50023) ->   [6001, 6002, 6003, 6004, 6005, 6006, 6007, 6008, 6009, 6010];
get_quest_by_camp_id(49966) ->   [5901, 5902, 5903, 5904, 5905, 5906, 5907, 5908, 5909, 5910];
get_quest_by_camp_id(49951) ->   [5801, 5802, 5803, 5804, 5805, 5806, 5807, 5808, 5809, 5810];
get_quest_by_camp_id(49932) ->   [5701, 5702, 5703, 5704, 5705, 5706, 5707, 5708, 5709];
get_quest_by_camp_id(49906) ->   [5601, 5602, 5603, 5604, 5605, 5606, 5607, 5608, 5609, 5610, 5611, 5612, 5613, 5614, 5615, 5616, 5617, 5618, 5619, 5620, 5621, 5622, 5623, 5624, 5625, 5626, 5627, 5628, 5629, 5630, 5631, 5632, 5633, 5634, 5635, 5636, 5637, 5638, 5639, 5640, 5641, 5642, 5643, 5644, 5645, 5646, 5647, 5648, 5649, 5650, 5651, 5652, 5653, 5654, 5655, 5656, 5657, 5658, 5659, 5660, 5661, 5662, 5663, 5664, 5665];
get_quest_by_camp_id(49904) ->   [5401, 5402, 5403, 5404, 5405, 5406, 5407, 5408];
get_quest_by_camp_id(49903) ->   [5301, 5302, 5303, 5304, 5305, 5306, 5307, 5308];
get_quest_by_camp_id(49901) ->   [5201, 5202, 5203, 5204, 5205, 5206, 5207, 5208, 5209, 5210];
get_quest_by_camp_id(49881) ->   [5101, 5102, 5103, 5104, 5105, 5106, 5107, 5108, 5109, 5110];
get_quest_by_camp_id(49880) ->   [5001, 5002, 5003, 5004, 5005, 5006, 5007, 5008, 5009, 5010, 5011];
get_quest_by_camp_id(49833) ->   [4901, 4902, 4903, 4904, 4905, 4906, 4907, 4908, 4909, 4910];
get_quest_by_camp_id(49832) ->   [4801, 4802, 4803, 4804, 4805, 4806, 4807, 4808, 4809];
get_quest_by_camp_id(49812) ->   [4701, 4702, 4703, 4704, 4705, 4706, 4707, 4708, 4709, 4710];
get_quest_by_camp_id(49712) ->   [4601, 4602, 4603, 4604, 4605, 4606, 4607, 4608, 4609, 4610];
get_quest_by_camp_id(49635) ->   [4501, 4502, 4503, 4504, 4505, 4506, 4507, 4508, 4509];
get_quest_by_camp_id(49613) ->   [4401, 4402, 4403, 4404, 4405, 4406, 4407];
get_quest_by_camp_id(49612) ->   [4301, 4302, 4303, 4305, 4306, 4307, 4308, 4309, 4310];
get_quest_by_camp_id(49512) ->   [4201, 4202, 4203, 4204, 4205, 4206, 4207, 4208, 4209, 4210, 4211];
get_quest_by_camp_id(49412) ->   [4101, 4102, 4103, 4104, 4105, 4106, 4107, 4108, 4109, 4110, 4111];
get_quest_by_camp_id(49312) ->   [4001, 4002, 4003, 4004, 4005, 4006, 4007, 4008, 4009, 4010, 4011];
get_quest_by_camp_id(49212) ->   [3901, 3902, 3903, 3904, 3905, 3906, 3907, 3908];
get_quest_by_camp_id(49113) ->   [3803, 3804, 3805, 3806, 3807, 3808, 3809];
get_quest_by_camp_id(48036) ->   [3701, 3702, 3703, 3704, 3705, 3706, 3707];
get_quest_by_camp_id(48033) ->   [3601, 3602, 3603, 3604, 3605, 3606, 3607, 3608, 3609, 3610, 3611, 3612, 3613, 3614, 3615, 3616, 3617, 3618, 3619, 3620, 3621, 3622, 3623, 3624, 3625, 3626, 3627, 3628, 3629, 3630, 3631, 3632, 3633, 3634, 3635, 3636, 3637, 3638, 3639, 3640, 3641, 3642];
get_quest_by_camp_id(48019) ->   [3501, 3502, 3503, 3504, 3505, 3506, 3507, 3508, 3509, 3510];
get_quest_by_camp_id(48018) ->   [3401, 3402, 3403, 3404, 3405, 3406, 3407];
get_quest_by_camp_id(47014) ->   [3301, 3302, 3303, 3304, 3305, 3306, 3307, 3308];
get_quest_by_camp_id(999001) ->   [99901, 99902, 99903, 99904, 99905, 99906, 99907, 99908, 99909, 99910, 99911, 99912, 99913, 99914, 99915, 99916, 99917, 99918, 99919, 99920, 99921, 99922, 99923, 99924, 99925, 99926, 99927, 99928, 99929, 99930, 99931, 99932, 99933, 99934, 99935, 99936, 99937, 99938, 99939];
get_quest_by_camp_id(46047) ->   [3201, 3202, 3203, 3204, 3205, 3206, 3207, 3208, 3209, 3210, 3211, 3212, 3213, 3214, 3215, 3216, 3217];
get_quest_by_camp_id(46017) ->   [2901, 2902, 2903, 2904, 2905, 2906, 2907, 2908, 2909, 2910, 2911, 2912, 2913, 2914, 2915, 2916, 2917, 2918, 2919, 2920, 2921, 2922, 2923, 2924, 2925, 2926, 2927, 2928, 2929, 2930, 2931, 2932, 2933, 2934, 2935, 2936, 2937, 2938, 2939, 2940, 2941, 2942, 2943, 2944, 2945, 2946, 2947, 2948, 2949, 2950, 2951, 2952, 2953, 2954, 2955, 2956, 2957, 2958, 2959, 2960, 2961, 2962, 2963, 2964, 2965, 2966, 2967, 2968, 2969, 2970, 2971, 2972, 2973, 2974, 2975, 2976, 2977, 2978, 2979, 2980, 2981, 2982, 2983, 2984, 2985, 2986, 2987, 2988, 2989, 2990, 2991, 2992, 2993, 2994, 2995, 2996, 2997, 2998, 2999, 3000, 3001, 3002, 3003, 3004, 3005, 3006, 3007, 3008, 3009, 3010, 3011, 3012, 3013, 3014, 3015, 3016, 3017, 3018, 3019, 3020, 3021, 3022, 3023, 3024, 3025, 3026, 3027, 3028, 3029, 3030, 3031, 3032, 3033, 3034, 3035, 3036, 3037, 3038, 3039, 3040, 3041, 3042, 3043, 3044, 3045, 3046, 3047, 3048, 3049, 3050, 3051, 3052, 3053, 3054, 3055, 3056, 3057, 3058, 3059, 3060, 3061, 3062, 3063, 3064, 3065, 3066, 3067, 3068, 3069, 3070, 3071, 3072, 3073, 3074, 3075, 3076, 3077, 3078, 3079, 3080, 3081, 3082, 3083, 3084, 3085, 3086, 3087, 3088, 3089, 3090, 3091, 3092, 3093, 3094, 3095, 3096, 3097, 3098, 3099, 3100, 3101, 3102, 3103, 3104, 3105, 3106, 3107, 3108, 3109, 3110, 3111, 3112, 3113, 3114, 3115, 3116, 3117, 3118, 3119, 3120, 3121, 3122, 3123, 3124, 3125, 3126, 3127, 3128, 3129];
get_quest_by_camp_id(45014) ->   [2801, 2802, 2803, 2804, 2805, 2806, 2807, 2808];
get_quest_by_camp_id(44018) ->   [2701, 2702, 2703, 2704, 2705, 2706, 2707];
get_quest_by_camp_id(44015) ->   [2601, 2602, 2603, 2604, 2605, 2606, 2607, 2608, 2609, 2610, 2611, 2612];
get_quest_by_camp_id(44014) ->   [2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515];
get_quest_by_camp_id(42016) ->   [2401, 2402, 2403, 2404, 2405, 2406, 2407, 2408, 2409];
get_quest_by_camp_id(41014) ->   [2301, 2302, 2303, 2304, 2305, 2306, 2307, 2308, 2309];
get_quest_by_camp_id(40014) ->   [2201, 2202, 2203, 2204, 2205, 2206, 2207, 2208, 2209, 2210, 2211, 2212];
get_quest_by_camp_id(39013) ->   [2001, 2002, 2003, 2004, 2005, 2006, 2007, 2008, 2009, 2010];
get_quest_by_camp_id(38018) ->   [2101, 2102, 2103, 2104, 2105, 2106, 2107, 2108];
get_quest_by_camp_id(38015) ->   [1901, 1902, 1903, 1904, 1905, 1906, 1907, 1908];
get_quest_by_camp_id(38014) ->   [1801, 1802, 1803, 1804, 1805, 1806, 1807, 1808];
get_quest_by_camp_id(37014) ->   [1601, 1602, 1603, 1604, 1605, 1606, 1607, 1608, 1609, 1610, 1611, 1612];
get_quest_by_camp_id(37013) ->   [1501, 1502, 1503, 1504, 1505, 1506, 1507, 1508];
get_quest_by_camp_id(36018) ->   [1401, 1402, 1403, 1404, 1405, 1406, 1407, 1408, 1409];
get_quest_by_camp_id(35015) ->   [1301, 1302, 1303, 1304, 1305, 1306, 1307, 1308, 1309, 1310, 1311, 1312, 1313, 1314, 1315];
get_quest_by_camp_id(35014) ->   [1201, 1202, 1203, 1204, 1205, 1206, 1207, 1208, 1209, 1210, 1211, 1212, 1213, 1214, 1215];
get_quest_by_camp_id(34015) ->   [1101, 1102, 1103, 1104, 1105, 1106, 1107, 1108];
get_quest_by_camp_id(33013) ->   [1001, 1002, 1003, 1004, 1005, 1006, 1007, 1008];
get_quest_by_camp_id(33012) ->   [901, 902, 903, 904, 905, 906, 907, 908, 909];
get_quest_by_camp_id(32013) ->   [801, 802, 803, 804, 805, 806, 807, 808];
get_quest_by_camp_id(31013) ->   [701, 702, 703, 704, 705, 706, 707, 708, 709, 710, 711];
get_quest_by_camp_id(30013) ->   [601, 602, 603, 604, 605, 606, 607, 608, 609, 610];
get_quest_by_camp_id(29013) ->   [501, 502, 503, 504, 505, 506, 507, 508];
get_quest_by_camp_id(28013) ->   [401, 402, 403, 404, 405, 406, 407];
get_quest_by_camp_id(27010) ->   [301, 302, 303, 304, 305, 306, 307, 308];
get_quest_by_camp_id(26002) ->   [201, 202, 203, 204, 205, 206, 207];
get_quest_by_camp_id(25013) ->   [101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111];
get_quest_by_camp_id(13005) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
get_quest_by_camp_id(_)->[].

get_id({1, 1}) -> 1;
get_id({2, 1}) -> 2;
get_id({3, 1}) -> 3;
get_id({3, 2}) -> 4;
get_id({4, 1}) -> 5;
get_id({4, 2}) -> 6;
get_id({4, 3}) -> 7;
get_id({5, 1}) -> 8;
get_id({5, 2}) -> 9;
get_id({6, 1}) -> 10;
get_id({7, 1}) -> 11;
get_id({8, 1}) -> 12;
get_id({101, 1}) -> 101;
get_id({102, 1}) -> 102;
get_id({103, 1}) -> 103;
get_id({103, 2}) -> 104;
get_id({104, 1}) -> 105;
get_id({104, 2}) -> 106;
get_id({104, 3}) -> 107;
get_id({104, 4}) -> 108;
get_id({105, 1}) -> 109;
get_id({105, 2}) -> 110;
get_id({105, 3}) -> 111;
get_id({201, 1}) -> 201;
get_id({202, 1}) -> 202;
get_id({203, 1}) -> 203;
get_id({204, 1}) -> 204;
get_id({205, 1}) -> 205;
get_id({205, 2}) -> 206;
get_id({205, 3}) -> 207;
get_id({301, 1}) -> 301;
get_id({302, 1}) -> 302;
get_id({303, 1}) -> 303;
get_id({304, 1}) -> 304;
get_id({305, 1}) -> 305;
get_id({306, 1}) -> 306;
get_id({306, 2}) -> 307;
get_id({306, 3}) -> 308;
get_id({401, 1}) -> 401;
get_id({402, 1}) -> 402;
get_id({403, 1}) -> 403;
get_id({404, 1}) -> 404;
get_id({405, 1}) -> 405;
get_id({405, 2}) -> 406;
get_id({405, 3}) -> 407;
get_id({501, 1}) -> 501;
get_id({502, 1}) -> 502;
get_id({503, 1}) -> 503;
get_id({504, 1}) -> 504;
get_id({504, 2}) -> 505;
get_id({505, 1}) -> 506;
get_id({505, 2}) -> 507;
get_id({505, 3}) -> 508;
get_id({601, 1}) -> 601;
get_id({602, 1}) -> 602;
get_id({603, 1}) -> 603;
get_id({604, 1}) -> 604;
get_id({604, 2}) -> 605;
get_id({604, 3}) -> 606;
get_id({604, 4}) -> 607;
get_id({605, 1}) -> 608;
get_id({605, 2}) -> 609;
get_id({605, 3}) -> 610;
get_id({701, 1}) -> 701;
get_id({702, 1}) -> 702;
get_id({703, 1}) -> 703;
get_id({704, 1}) -> 704;
get_id({705, 1}) -> 705;
get_id({705, 2}) -> 706;
get_id({705, 3}) -> 707;
get_id({705, 4}) -> 708;
get_id({706, 1}) -> 709;
get_id({706, 2}) -> 710;
get_id({706, 3}) -> 711;
get_id({801, 1}) -> 801;
get_id({802, 1}) -> 802;
get_id({803, 1}) -> 803;
get_id({804, 1}) -> 804;
get_id({804, 2}) -> 805;
get_id({805, 1}) -> 806;
get_id({805, 2}) -> 807;
get_id({805, 3}) -> 808;
get_id({901, 1}) -> 901;
get_id({902, 1}) -> 902;
get_id({903, 1}) -> 903;
get_id({904, 1}) -> 904;
get_id({905, 1}) -> 905;
get_id({906, 1}) -> 906;
get_id({907, 1}) -> 907;
get_id({907, 2}) -> 908;
get_id({907, 3}) -> 909;
get_id({1001, 1}) -> 1001;
get_id({1001, 2}) -> 1002;
get_id({1001, 3}) -> 1003;
get_id({1001, 4}) -> 1004;
get_id({1005, 1}) -> 1005;
get_id({1006, 1}) -> 1006;
get_id({1007, 1}) -> 1007;
get_id({1008, 1}) -> 1008;
get_id({1101, 1}) -> 1101;
get_id({1102, 1}) -> 1102;
get_id({1103, 1}) -> 1103;
get_id({1104, 1}) -> 1104;
get_id({1105, 1}) -> 1105;
get_id({1106, 1}) -> 1106;
get_id({1106, 2}) -> 1107;
get_id({1106, 3}) -> 1108;
get_id({1201, 1}) -> 1201;
get_id({1202, 1}) -> 1202;
get_id({1203, 1}) -> 1203;
get_id({1204, 1}) -> 1204;
get_id({1204, 2}) -> 1205;
get_id({1205, 1}) -> 1206;
get_id({1205, 2}) -> 1207;
get_id({1205, 3}) -> 1208;
get_id({1206, 1}) -> 1209;
get_id({1207, 1}) -> 1210;
get_id({1207, 2}) -> 1211;
get_id({1207, 3}) -> 1212;
get_id({1208, 1}) -> 1213;
get_id({1208, 2}) -> 1214;
get_id({1208, 3}) -> 1215;
get_id({1301, 1}) -> 1301;
get_id({1302, 1}) -> 1302;
get_id({1303, 1}) -> 1303;
get_id({1304, 1}) -> 1304;
get_id({1305, 1}) -> 1305;
get_id({1306, 1}) -> 1306;
get_id({1307, 1}) -> 1307;
get_id({1307, 2}) -> 1308;
get_id({1307, 3}) -> 1309;
get_id({1308, 1}) -> 1310;
get_id({1308, 2}) -> 1311;
get_id({1308, 3}) -> 1312;
get_id({1309, 1}) -> 1313;
get_id({1309, 2}) -> 1314;
get_id({1310, 1}) -> 1315;
get_id({1401, 1}) -> 1401;
get_id({1402, 1}) -> 1402;
get_id({1403, 1}) -> 1403;
get_id({1404, 1}) -> 1404;
get_id({1405, 1}) -> 1405;
get_id({1406, 1}) -> 1406;
get_id({1407, 1}) -> 1407;
get_id({1407, 2}) -> 1408;
get_id({1407, 3}) -> 1409;
get_id({1501, 1}) -> 1501;
get_id({1502, 1}) -> 1502;
get_id({1503, 1}) -> 1503;
get_id({1504, 1}) -> 1504;
get_id({1504, 2}) -> 1505;
get_id({1505, 1}) -> 1506;
get_id({1505, 2}) -> 1507;
get_id({1505, 3}) -> 1508;
get_id({1601, 1}) -> 1601;
get_id({1602, 1}) -> 1602;
get_id({1603, 1}) -> 1603;
get_id({1604, 1}) -> 1604;
get_id({1604, 2}) -> 1605;
get_id({1604, 3}) -> 1606;
get_id({1605, 1}) -> 1607;
get_id({1605, 2}) -> 1608;
get_id({1605, 3}) -> 1609;
get_id({1606, 1}) -> 1610;
get_id({1606, 2}) -> 1611;
get_id({1606, 3}) -> 1612;
get_id({1801, 1}) -> 1801;
get_id({1802, 1}) -> 1802;
get_id({1803, 1}) -> 1803;
get_id({1804, 1}) -> 1804;
get_id({1805, 1}) -> 1805;
get_id({1806, 1}) -> 1806;
get_id({1807, 1}) -> 1807;
get_id({1808, 1}) -> 1808;
get_id({1901, 1}) -> 1901;
get_id({1901, 2}) -> 1902;
get_id({1901, 3}) -> 1903;
get_id({1901, 4}) -> 1904;
get_id({1902, 1}) -> 1905;
get_id({1903, 1}) -> 1906;
get_id({1904, 1}) -> 1907;
get_id({1905, 1}) -> 1908;
get_id({2101, 1}) -> 2101;
get_id({2101, 2}) -> 2102;
get_id({2101, 3}) -> 2103;
get_id({2101, 4}) -> 2104;
get_id({2102, 1}) -> 2105;
get_id({2103, 1}) -> 2106;
get_id({2104, 1}) -> 2107;
get_id({2105, 1}) -> 2108;
get_id({2001, 1}) -> 2001;
get_id({2002, 1}) -> 2002;
get_id({2003, 1}) -> 2003;
get_id({2004, 1}) -> 2004;
get_id({2005, 1}) -> 2005;
get_id({2005, 2}) -> 2006;
get_id({2005, 3}) -> 2007;
get_id({2006, 1}) -> 2008;
get_id({2007, 1}) -> 2009;
get_id({2008, 1}) -> 2010;
get_id({2201, 1}) -> 2201;
get_id({2202, 1}) -> 2202;
get_id({2203, 1}) -> 2203;
get_id({2204, 1}) -> 2204;
get_id({2204, 2}) -> 2205;
get_id({2205, 1}) -> 2206;
get_id({2206, 1}) -> 2207;
get_id({2207, 1}) -> 2208;
get_id({2208, 1}) -> 2209;
get_id({2209, 1}) -> 2210;
get_id({2209, 2}) -> 2211;
get_id({2209, 3}) -> 2212;
get_id({2301, 1}) -> 2301;
get_id({2302, 1}) -> 2302;
get_id({2303, 1}) -> 2303;
get_id({2304, 1}) -> 2304;
get_id({2304, 2}) -> 2305;
get_id({2305, 1}) -> 2306;
get_id({2305, 2}) -> 2307;
get_id({2305, 3}) -> 2308;
get_id({2306, 1}) -> 2309;
get_id({2401, 1}) -> 2401;
get_id({2402, 1}) -> 2402;
get_id({2403, 1}) -> 2403;
get_id({2404, 1}) -> 2404;
get_id({2405, 1}) -> 2405;
get_id({2406, 1}) -> 2406;
get_id({2406, 2}) -> 2407;
get_id({2407, 1}) -> 2408;
get_id({2407, 2}) -> 2409;
get_id({2501, 1}) -> 2501;
get_id({2502, 1}) -> 2502;
get_id({2503, 1}) -> 2503;
get_id({2503, 2}) -> 2504;
get_id({2503, 3}) -> 2505;
get_id({2504, 1}) -> 2506;
get_id({2505, 1}) -> 2507;
get_id({2506, 1}) -> 2508;
get_id({2507, 1}) -> 2509;
get_id({2508, 1}) -> 2510;
get_id({2508, 2}) -> 2511;
get_id({2509, 1}) -> 2512;
get_id({2510, 1}) -> 2513;
get_id({2510, 2}) -> 2514;
get_id({2510, 3}) -> 2515;
get_id({2601, 1}) -> 2601;
get_id({2602, 1}) -> 2602;
get_id({2603, 1}) -> 2603;
get_id({2603, 2}) -> 2604;
get_id({2604, 1}) -> 2605;
get_id({2604, 2}) -> 2606;
get_id({2604, 3}) -> 2607;
get_id({2604, 4}) -> 2608;
get_id({2605, 1}) -> 2609;
get_id({2605, 2}) -> 2610;
get_id({2605, 3}) -> 2611;
get_id({2606, 1}) -> 2612;
get_id({2701, 1}) -> 2701;
get_id({2702, 1}) -> 2702;
get_id({2702, 2}) -> 2703;
get_id({2704, 1}) -> 2704;
get_id({2704, 2}) -> 2705;
get_id({2706, 1}) -> 2706;
get_id({2706, 2}) -> 2707;
get_id({2801, 1}) -> 2801;
get_id({2802, 1}) -> 2802;
get_id({2803, 1}) -> 2803;
get_id({2804, 1}) -> 2804;
get_id({2804, 2}) -> 2805;
get_id({2805, 1}) -> 2806;
get_id({2805, 2}) -> 2807;
get_id({2805, 3}) -> 2808;
get_id({2901, 1}) -> 2901;
get_id({2902, 1}) -> 2902;
get_id({2903, 1}) -> 2903;
get_id({2904, 1}) -> 2904;
get_id({2905, 1}) -> 2905;
get_id({2906, 1}) -> 2906;
get_id({2907, 1}) -> 2907;
get_id({2908, 1}) -> 2908;
get_id({2909, 1}) -> 2909;
get_id({2910, 1}) -> 2910;
get_id({2910, 2}) -> 2911;
get_id({2910, 3}) -> 2912;
get_id({2910, 4}) -> 2913;
get_id({2910, 5}) -> 2914;
get_id({2910, 6}) -> 2915;
get_id({2910, 7}) -> 2916;
get_id({2910, 8}) -> 2917;
get_id({2910, 9}) -> 2918;
get_id({2910, 10}) -> 2919;
get_id({2910, 11}) -> 2920;
get_id({2910, 12}) -> 2921;
get_id({2910, 13}) -> 2922;
get_id({2910, 14}) -> 2923;
get_id({2910, 15}) -> 2924;
get_id({2910, 16}) -> 2925;
get_id({2910, 17}) -> 2926;
get_id({2910, 18}) -> 2927;
get_id({2910, 19}) -> 2928;
get_id({2910, 20}) -> 2929;
get_id({2910, 21}) -> 2930;
get_id({2910, 22}) -> 2931;
get_id({2910, 23}) -> 2932;
get_id({2910, 24}) -> 2933;
get_id({2910, 25}) -> 2934;
get_id({2910, 26}) -> 2935;
get_id({2910, 27}) -> 2936;
get_id({2910, 28}) -> 2937;
get_id({2910, 29}) -> 2938;
get_id({2910, 30}) -> 2939;
get_id({2910, 31}) -> 2940;
get_id({2910, 32}) -> 2941;
get_id({2910, 33}) -> 2942;
get_id({2910, 34}) -> 2943;
get_id({2910, 35}) -> 2944;
get_id({2910, 36}) -> 2945;
get_id({2910, 37}) -> 2946;
get_id({2910, 38}) -> 2947;
get_id({2910, 39}) -> 2948;
get_id({2910, 40}) -> 2949;
get_id({2910, 41}) -> 2950;
get_id({2910, 42}) -> 2951;
get_id({2910, 43}) -> 2952;
get_id({2910, 44}) -> 2953;
get_id({2910, 45}) -> 2954;
get_id({2910, 46}) -> 2955;
get_id({2910, 47}) -> 2956;
get_id({2910, 48}) -> 2957;
get_id({2910, 49}) -> 2958;
get_id({2910, 50}) -> 2959;
get_id({2910, 51}) -> 2960;
get_id({2910, 52}) -> 2961;
get_id({2910, 53}) -> 2962;
get_id({2910, 54}) -> 2963;
get_id({2910, 55}) -> 2964;
get_id({2910, 56}) -> 2965;
get_id({2910, 57}) -> 2966;
get_id({2910, 58}) -> 2967;
get_id({2910, 59}) -> 2968;
get_id({2910, 60}) -> 2969;
get_id({2911, 1}) -> 2970;
get_id({2911, 2}) -> 2971;
get_id({2911, 3}) -> 2972;
get_id({2911, 4}) -> 2973;
get_id({2911, 5}) -> 2974;
get_id({2911, 6}) -> 2975;
get_id({2911, 7}) -> 2976;
get_id({2911, 8}) -> 2977;
get_id({2911, 9}) -> 2978;
get_id({2911, 10}) -> 2979;
get_id({2911, 11}) -> 2980;
get_id({2911, 12}) -> 2981;
get_id({2911, 13}) -> 2982;
get_id({2911, 14}) -> 2983;
get_id({2911, 15}) -> 2984;
get_id({2911, 16}) -> 2985;
get_id({2911, 17}) -> 2986;
get_id({2911, 18}) -> 2987;
get_id({2911, 19}) -> 2988;
get_id({2911, 20}) -> 2989;
get_id({2911, 21}) -> 2990;
get_id({2911, 22}) -> 2991;
get_id({2911, 23}) -> 2992;
get_id({2911, 24}) -> 2993;
get_id({2911, 25}) -> 2994;
get_id({2911, 26}) -> 2995;
get_id({2911, 27}) -> 2996;
get_id({2911, 28}) -> 2997;
get_id({2911, 29}) -> 2998;
get_id({2911, 30}) -> 2999;
get_id({2911, 31}) -> 3000;
get_id({2911, 32}) -> 3001;
get_id({2911, 33}) -> 3002;
get_id({2911, 34}) -> 3003;
get_id({2911, 35}) -> 3004;
get_id({2911, 36}) -> 3005;
get_id({2911, 37}) -> 3006;
get_id({2911, 38}) -> 3007;
get_id({2911, 39}) -> 3008;
get_id({2911, 40}) -> 3009;
get_id({2911, 41}) -> 3010;
get_id({2911, 42}) -> 3011;
get_id({2911, 43}) -> 3012;
get_id({2911, 44}) -> 3013;
get_id({2911, 45}) -> 3014;
get_id({2911, 46}) -> 3015;
get_id({2911, 47}) -> 3016;
get_id({2911, 48}) -> 3017;
get_id({2911, 49}) -> 3018;
get_id({2911, 50}) -> 3019;
get_id({2911, 51}) -> 3020;
get_id({2911, 52}) -> 3021;
get_id({2911, 53}) -> 3022;
get_id({2911, 54}) -> 3023;
get_id({2911, 55}) -> 3024;
get_id({2911, 56}) -> 3025;
get_id({2911, 57}) -> 3026;
get_id({2911, 58}) -> 3027;
get_id({2911, 59}) -> 3028;
get_id({2911, 60}) -> 3029;
get_id({2912, 1}) -> 3030;
get_id({2912, 2}) -> 3031;
get_id({2912, 3}) -> 3032;
get_id({2912, 4}) -> 3033;
get_id({2912, 5}) -> 3034;
get_id({2912, 6}) -> 3035;
get_id({2912, 7}) -> 3036;
get_id({2912, 8}) -> 3037;
get_id({2912, 9}) -> 3038;
get_id({2912, 10}) -> 3039;
get_id({2912, 11}) -> 3040;
get_id({2912, 12}) -> 3041;
get_id({2912, 13}) -> 3042;
get_id({2912, 14}) -> 3043;
get_id({2912, 15}) -> 3044;
get_id({2912, 16}) -> 3045;
get_id({2912, 17}) -> 3046;
get_id({2912, 18}) -> 3047;
get_id({2912, 19}) -> 3048;
get_id({2912, 20}) -> 3049;
get_id({2912, 21}) -> 3050;
get_id({2912, 22}) -> 3051;
get_id({2912, 23}) -> 3052;
get_id({2912, 24}) -> 3053;
get_id({2912, 25}) -> 3054;
get_id({2912, 26}) -> 3055;
get_id({2912, 27}) -> 3056;
get_id({2912, 28}) -> 3057;
get_id({2912, 29}) -> 3058;
get_id({2912, 30}) -> 3059;
get_id({2912, 31}) -> 3060;
get_id({2912, 32}) -> 3061;
get_id({2912, 33}) -> 3062;
get_id({2912, 34}) -> 3063;
get_id({2912, 35}) -> 3064;
get_id({2912, 36}) -> 3065;
get_id({2912, 37}) -> 3066;
get_id({2912, 38}) -> 3067;
get_id({2912, 39}) -> 3068;
get_id({2912, 40}) -> 3069;
get_id({2912, 41}) -> 3070;
get_id({2912, 42}) -> 3071;
get_id({2912, 43}) -> 3072;
get_id({2912, 44}) -> 3073;
get_id({2912, 45}) -> 3074;
get_id({2912, 46}) -> 3075;
get_id({2912, 47}) -> 3076;
get_id({2912, 48}) -> 3077;
get_id({2912, 49}) -> 3078;
get_id({2912, 50}) -> 3079;
get_id({2913, 1}) -> 3080;
get_id({2913, 2}) -> 3081;
get_id({2913, 3}) -> 3082;
get_id({2913, 4}) -> 3083;
get_id({2913, 5}) -> 3084;
get_id({2913, 6}) -> 3085;
get_id({2913, 7}) -> 3086;
get_id({2913, 8}) -> 3087;
get_id({2913, 9}) -> 3088;
get_id({2913, 10}) -> 3089;
get_id({2913, 11}) -> 3090;
get_id({2913, 12}) -> 3091;
get_id({2913, 13}) -> 3092;
get_id({2913, 14}) -> 3093;
get_id({2913, 15}) -> 3094;
get_id({2913, 16}) -> 3095;
get_id({2913, 17}) -> 3096;
get_id({2913, 18}) -> 3097;
get_id({2913, 19}) -> 3098;
get_id({2913, 20}) -> 3099;
get_id({2913, 21}) -> 3100;
get_id({2913, 22}) -> 3101;
get_id({2913, 23}) -> 3102;
get_id({2913, 24}) -> 3103;
get_id({2913, 25}) -> 3104;
get_id({2913, 26}) -> 3105;
get_id({2913, 27}) -> 3106;
get_id({2913, 28}) -> 3107;
get_id({2913, 29}) -> 3108;
get_id({2913, 30}) -> 3109;
get_id({2913, 31}) -> 3110;
get_id({2913, 32}) -> 3111;
get_id({2913, 33}) -> 3112;
get_id({2913, 34}) -> 3113;
get_id({2913, 35}) -> 3114;
get_id({2913, 36}) -> 3115;
get_id({2913, 37}) -> 3116;
get_id({2913, 38}) -> 3117;
get_id({2913, 39}) -> 3118;
get_id({2913, 40}) -> 3119;
get_id({2913, 41}) -> 3120;
get_id({2913, 42}) -> 3121;
get_id({2913, 43}) -> 3122;
get_id({2913, 44}) -> 3123;
get_id({2913, 45}) -> 3124;
get_id({2913, 46}) -> 3125;
get_id({2913, 47}) -> 3126;
get_id({2913, 48}) -> 3127;
get_id({2913, 49}) -> 3128;
get_id({2913, 50}) -> 3129;
get_id({3201, 1}) -> 3201;
get_id({3202, 1}) -> 3202;
get_id({3203, 1}) -> 3203;
get_id({3204, 1}) -> 3204;
get_id({3204, 2}) -> 3205;
get_id({3205, 1}) -> 3206;
get_id({3205, 2}) -> 3207;
get_id({3206, 1}) -> 3208;
get_id({3206, 2}) -> 3209;
get_id({3207, 1}) -> 3210;
get_id({3207, 2}) -> 3211;
get_id({3207, 3}) -> 3212;
get_id({3207, 4}) -> 3213;
get_id({3208, 1}) -> 3214;
get_id({3209, 1}) -> 3215;
get_id({3210, 1}) -> 3216;
get_id({3211, 1}) -> 3217;
get_id({99901, 1}) -> 99901;
get_id({99902, 1}) -> 99902;
get_id({99902, 2}) -> 99903;
get_id({99902, 3}) -> 99904;
get_id({99903, 1}) -> 99905;
get_id({99903, 2}) -> 99906;
get_id({99903, 3}) -> 99907;
get_id({99903, 4}) -> 99908;
get_id({99903, 5}) -> 99909;
get_id({99903, 6}) -> 99910;
get_id({99903, 7}) -> 99911;
get_id({99904, 1}) -> 99912;
get_id({99904, 2}) -> 99913;
get_id({99904, 3}) -> 99914;
get_id({99904, 4}) -> 99915;
get_id({99904, 5}) -> 99916;
get_id({99904, 6}) -> 99917;
get_id({99905, 1}) -> 99918;
get_id({99906, 1}) -> 99919;
get_id({99906, 2}) -> 99920;
get_id({99906, 3}) -> 99921;
get_id({99906, 4}) -> 99922;
get_id({99906, 5}) -> 99923;
get_id({99906, 6}) -> 99924;
get_id({99906, 7}) -> 99925;
get_id({99907, 1}) -> 99926;
get_id({99907, 2}) -> 99927;
get_id({99907, 3}) -> 99928;
get_id({99907, 4}) -> 99929;
get_id({99907, 5}) -> 99930;
get_id({99907, 6}) -> 99931;
get_id({99907, 7}) -> 99932;
get_id({99908, 1}) -> 99933;
get_id({99909, 1}) -> 99934;
get_id({99910, 1}) -> 99935;
get_id({99911, 1}) -> 99936;
get_id({99911, 2}) -> 99937;
get_id({99911, 3}) -> 99938;
get_id({99911, 4}) -> 99939;
get_id({3301, 1}) -> 3301;
get_id({3302, 1}) -> 3302;
get_id({3303, 1}) -> 3303;
get_id({3304, 1}) -> 3304;
get_id({3304, 2}) -> 3305;
get_id({3305, 1}) -> 3306;
get_id({3305, 2}) -> 3307;
get_id({3305, 3}) -> 3308;
get_id({3401, 1}) -> 3401;
get_id({3402, 1}) -> 3402;
get_id({3403, 1}) -> 3403;
get_id({3404, 1}) -> 3404;
get_id({3404, 2}) -> 3405;
get_id({3405, 1}) -> 3406;
get_id({3405, 2}) -> 3407;
get_id({3501, 1}) -> 3501;
get_id({3502, 1}) -> 3502;
get_id({3502, 2}) -> 3503;
get_id({3502, 3}) -> 3504;
get_id({3503, 1}) -> 3505;
get_id({3504, 1}) -> 3506;
get_id({3505, 1}) -> 3507;
get_id({3506, 1}) -> 3508;
get_id({3506, 2}) -> 3509;
get_id({3506, 3}) -> 3510;
get_id({3601, 1}) -> 3601;
get_id({3602, 1}) -> 3602;
get_id({3603, 1}) -> 3603;
get_id({3604, 1}) -> 3604;
get_id({3605, 1}) -> 3605;
get_id({3605, 2}) -> 3606;
get_id({3605, 3}) -> 3607;
get_id({3606, 1}) -> 3608;
get_id({3607, 1}) -> 3609;
get_id({3607, 2}) -> 3610;
get_id({3607, 3}) -> 3611;
get_id({3607, 4}) -> 3612;
get_id({3608, 1}) -> 3613;
get_id({3609, 1}) -> 3614;
get_id({3609, 2}) -> 3615;
get_id({3610, 1}) -> 3616;
get_id({3610, 2}) -> 3617;
get_id({3610, 3}) -> 3618;
get_id({3610, 4}) -> 3619;
get_id({3610, 5}) -> 3620;
get_id({3610, 6}) -> 3621;
get_id({3611, 1}) -> 3622;
get_id({3611, 2}) -> 3623;
get_id({3611, 3}) -> 3624;
get_id({3611, 4}) -> 3625;
get_id({3611, 5}) -> 3626;
get_id({3612, 1}) -> 3627;
get_id({3612, 2}) -> 3628;
get_id({3612, 3}) -> 3629;
get_id({3612, 4}) -> 3630;
get_id({3613, 1}) -> 3631;
get_id({3613, 2}) -> 3632;
get_id({3613, 3}) -> 3633;
get_id({3613, 4}) -> 3634;
get_id({3614, 1}) -> 3635;
get_id({3614, 2}) -> 3636;
get_id({3614, 3}) -> 3637;
get_id({3614, 4}) -> 3638;
get_id({3615, 1}) -> 3639;
get_id({3615, 2}) -> 3640;
get_id({3615, 3}) -> 3641;
get_id({3615, 4}) -> 3642;
get_id({3701, 1}) -> 3701;
get_id({3702, 1}) -> 3702;
get_id({3703, 1}) -> 3703;
get_id({3704, 1}) -> 3704;
get_id({3705, 1}) -> 3705;
get_id({3705, 2}) -> 3706;
get_id({3705, 3}) -> 3707;
get_id({3803, 1}) -> 3803;
get_id({3804, 1}) -> 3804;
get_id({3804, 2}) -> 3805;
get_id({3805, 1}) -> 3806;
get_id({3805, 2}) -> 3807;
get_id({3806, 1}) -> 3808;
get_id({3806, 2}) -> 3809;
get_id({3901, 1}) -> 3901;
get_id({3902, 1}) -> 3902;
get_id({3903, 1}) -> 3903;
get_id({3904, 1}) -> 3904;
get_id({3904, 2}) -> 3905;
get_id({3905, 1}) -> 3906;
get_id({3905, 2}) -> 3907;
get_id({3905, 3}) -> 3908;
get_id({4001, 1}) -> 4001;
get_id({4002, 1}) -> 4002;
get_id({4003, 1}) -> 4003;
get_id({4004, 1}) -> 4004;
get_id({4004, 2}) -> 4005;
get_id({4005, 1}) -> 4006;
get_id({4005, 2}) -> 4007;
get_id({4006, 1}) -> 4008;
get_id({4006, 2}) -> 4009;
get_id({4007, 1}) -> 4010;
get_id({4007, 2}) -> 4011;
get_id({4101, 1}) -> 4101;
get_id({4102, 1}) -> 4102;
get_id({4103, 1}) -> 4103;
get_id({4104, 1}) -> 4104;
get_id({4104, 2}) -> 4105;
get_id({4105, 1}) -> 4106;
get_id({4105, 2}) -> 4107;
get_id({4106, 1}) -> 4108;
get_id({4106, 2}) -> 4109;
get_id({4107, 1}) -> 4110;
get_id({4107, 2}) -> 4111;
get_id({4201, 1}) -> 4201;
get_id({4202, 1}) -> 4202;
get_id({4203, 1}) -> 4203;
get_id({4204, 1}) -> 4204;
get_id({4204, 2}) -> 4205;
get_id({4205, 1}) -> 4206;
get_id({4205, 2}) -> 4207;
get_id({4206, 1}) -> 4208;
get_id({4206, 2}) -> 4209;
get_id({4207, 1}) -> 4210;
get_id({4207, 2}) -> 4211;
get_id({4301, 1}) -> 4301;
get_id({4302, 1}) -> 4302;
get_id({4303, 1}) -> 4303;
get_id({4304, 1}) -> 4305;
get_id({4305, 1}) -> 4306;
get_id({4305, 2}) -> 4307;
get_id({4306, 1}) -> 4308;
get_id({4306, 2}) -> 4309;
get_id({4306, 3}) -> 4310;
get_id({4401, 1}) -> 4401;
get_id({4402, 1}) -> 4402;
get_id({4402, 2}) -> 4403;
get_id({4402, 3}) -> 4404;
get_id({4402, 4}) -> 4405;
get_id({4403, 1}) -> 4406;
get_id({4404, 1}) -> 4407;
get_id({4501, 1}) -> 4501;
get_id({4502, 1}) -> 4502;
get_id({4503, 1}) -> 4503;
get_id({4504, 1}) -> 4504;
get_id({4504, 2}) -> 4505;
get_id({4505, 1}) -> 4506;
get_id({4505, 2}) -> 4507;
get_id({4506, 1}) -> 4508;
get_id({4506, 2}) -> 4509;
get_id({4601, 1}) -> 4601;
get_id({4602, 1}) -> 4602;
get_id({4603, 1}) -> 4603;
get_id({4603, 2}) -> 4604;
get_id({4604, 1}) -> 4605;
get_id({4604, 2}) -> 4606;
get_id({4605, 1}) -> 4607;
get_id({4605, 2}) -> 4608;
get_id({4606, 1}) -> 4609;
get_id({4606, 2}) -> 4610;
get_id({4701, 1}) -> 4701;
get_id({4702, 1}) -> 4702;
get_id({4703, 1}) -> 4703;
get_id({4703, 2}) -> 4704;
get_id({4704, 1}) -> 4705;
get_id({4704, 2}) -> 4706;
get_id({4705, 1}) -> 4707;
get_id({4705, 2}) -> 4708;
get_id({4706, 1}) -> 4709;
get_id({4706, 2}) -> 4710;
get_id({4801, 1}) -> 4801;
get_id({4802, 1}) -> 4802;
get_id({4803, 1}) -> 4803;
get_id({4804, 1}) -> 4804;
get_id({4805, 1}) -> 4805;
get_id({4805, 2}) -> 4806;
get_id({4806, 1}) -> 4807;
get_id({4806, 2}) -> 4808;
get_id({4806, 3}) -> 4809;
get_id({4901, 1}) -> 4901;
get_id({4902, 1}) -> 4902;
get_id({4903, 1}) -> 4903;
get_id({4904, 1}) -> 4904;
get_id({4904, 2}) -> 4905;
get_id({4904, 3}) -> 4906;
get_id({4904, 4}) -> 4907;
get_id({4905, 1}) -> 4908;
get_id({4905, 2}) -> 4909;
get_id({4905, 3}) -> 4910;
get_id({5001, 1}) -> 5001;
get_id({5002, 1}) -> 5002;
get_id({5003, 1}) -> 5003;
get_id({5004, 1}) -> 5004;
get_id({5004, 2}) -> 5005;
get_id({5004, 3}) -> 5006;
get_id({5004, 4}) -> 5007;
get_id({5005, 1}) -> 5008;
get_id({5005, 2}) -> 5009;
get_id({5005, 3}) -> 5010;
get_id({5006, 1}) -> 5011;
get_id({5101, 1}) -> 5101;
get_id({5102, 1}) -> 5102;
get_id({5103, 1}) -> 5103;
get_id({5103, 2}) -> 5104;
get_id({5104, 1}) -> 5105;
get_id({5104, 2}) -> 5106;
get_id({5105, 1}) -> 5107;
get_id({5105, 2}) -> 5108;
get_id({5106, 1}) -> 5109;
get_id({5106, 2}) -> 5110;
get_id({5201, 1}) -> 5201;
get_id({5202, 1}) -> 5202;
get_id({5203, 1}) -> 5203;
get_id({5203, 2}) -> 5204;
get_id({5204, 1}) -> 5205;
get_id({5204, 2}) -> 5206;
get_id({5205, 1}) -> 5207;
get_id({5205, 2}) -> 5208;
get_id({5206, 1}) -> 5209;
get_id({5206, 2}) -> 5210;
get_id({5301, 1}) -> 5301;
get_id({5301, 2}) -> 5302;
get_id({5301, 3}) -> 5303;
get_id({5301, 4}) -> 5304;
get_id({5302, 1}) -> 5305;
get_id({5303, 1}) -> 5306;
get_id({5304, 1}) -> 5307;
get_id({5305, 1}) -> 5308;
get_id({5401, 1}) -> 5401;
get_id({5401, 2}) -> 5402;
get_id({5401, 3}) -> 5403;
get_id({5401, 4}) -> 5404;
get_id({5402, 1}) -> 5405;
get_id({5403, 1}) -> 5406;
get_id({5404, 1}) -> 5407;
get_id({5405, 1}) -> 5408;
get_id({5601, 1}) -> 5601;
get_id({5602, 1}) -> 5602;
get_id({5603, 1}) -> 5603;
get_id({5604, 1}) -> 5604;
get_id({5605, 1}) -> 5605;
get_id({5606, 1}) -> 5606;
get_id({5606, 2}) -> 5607;
get_id({5606, 3}) -> 5608;
get_id({5606, 4}) -> 5609;
get_id({5606, 5}) -> 5610;
get_id({5606, 6}) -> 5611;
get_id({5606, 7}) -> 5612;
get_id({5606, 8}) -> 5613;
get_id({5606, 9}) -> 5614;
get_id({5606, 10}) -> 5615;
get_id({5606, 11}) -> 5616;
get_id({5606, 12}) -> 5617;
get_id({5606, 13}) -> 5618;
get_id({5606, 14}) -> 5619;
get_id({5606, 15}) -> 5620;
get_id({5606, 16}) -> 5621;
get_id({5606, 17}) -> 5622;
get_id({5606, 18}) -> 5623;
get_id({5606, 19}) -> 5624;
get_id({5606, 20}) -> 5625;
get_id({5607, 1}) -> 5626;
get_id({5607, 2}) -> 5627;
get_id({5607, 3}) -> 5628;
get_id({5607, 4}) -> 5629;
get_id({5607, 5}) -> 5630;
get_id({5607, 6}) -> 5631;
get_id({5607, 7}) -> 5632;
get_id({5607, 8}) -> 5633;
get_id({5607, 9}) -> 5634;
get_id({5607, 10}) -> 5635;
get_id({5607, 11}) -> 5636;
get_id({5607, 12}) -> 5637;
get_id({5607, 13}) -> 5638;
get_id({5607, 14}) -> 5639;
get_id({5607, 15}) -> 5640;
get_id({5607, 16}) -> 5641;
get_id({5607, 17}) -> 5642;
get_id({5607, 18}) -> 5643;
get_id({5607, 19}) -> 5644;
get_id({5607, 20}) -> 5645;
get_id({5608, 1}) -> 5646;
get_id({5608, 2}) -> 5647;
get_id({5608, 3}) -> 5648;
get_id({5608, 4}) -> 5649;
get_id({5608, 5}) -> 5650;
get_id({5608, 6}) -> 5651;
get_id({5608, 7}) -> 5652;
get_id({5608, 8}) -> 5653;
get_id({5608, 9}) -> 5654;
get_id({5608, 10}) -> 5655;
get_id({5609, 1}) -> 5656;
get_id({5609, 2}) -> 5657;
get_id({5609, 3}) -> 5658;
get_id({5609, 4}) -> 5659;
get_id({5609, 5}) -> 5660;
get_id({5609, 6}) -> 5661;
get_id({5609, 7}) -> 5662;
get_id({5609, 8}) -> 5663;
get_id({5609, 9}) -> 5664;
get_id({5609, 10}) -> 5665;
get_id({5701, 1}) -> 5701;
get_id({5702, 1}) -> 5702;
get_id({5703, 1}) -> 5703;
get_id({5704, 1}) -> 5704;
get_id({5705, 1}) -> 5705;
get_id({5705, 2}) -> 5706;
get_id({5706, 1}) -> 5707;
get_id({5706, 2}) -> 5708;
get_id({5706, 3}) -> 5709;
get_id({5801, 1}) -> 5801;
get_id({5802, 1}) -> 5802;
get_id({5803, 1}) -> 5803;
get_id({5803, 2}) -> 5804;
get_id({5804, 1}) -> 5805;
get_id({5804, 2}) -> 5806;
get_id({5805, 1}) -> 5807;
get_id({5805, 2}) -> 5808;
get_id({5806, 1}) -> 5809;
get_id({5806, 2}) -> 5810;
get_id({5901, 1}) -> 5901;
get_id({5902, 1}) -> 5902;
get_id({5903, 1}) -> 5903;
get_id({5903, 2}) -> 5904;
get_id({5904, 1}) -> 5905;
get_id({5904, 2}) -> 5906;
get_id({5905, 1}) -> 5907;
get_id({5905, 2}) -> 5908;
get_id({5906, 1}) -> 5909;
get_id({5906, 2}) -> 5910;
get_id({6001, 1}) -> 6001;
get_id({6002, 1}) -> 6002;
get_id({6003, 1}) -> 6003;
get_id({6004, 1}) -> 6004;
get_id({6004, 2}) -> 6005;
get_id({6004, 3}) -> 6006;
get_id({6005, 1}) -> 6007;
get_id({6006, 1}) -> 6008;
get_id({6007, 1}) -> 6009;
get_id({6008, 1}) -> 6010;
get_id(_Info)-> ?ERR("get_id_data_not_exist===>~w", [_Info]), undefined.