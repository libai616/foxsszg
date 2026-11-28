%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_dial_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_dial_data).
-export([
	get_rank/0,
	get_constant/1,
	get_award/1,
	get_award_ids/0,
	get_award_need_num/1,
	get_award_type/1
]).
-include("common.hrl").
-include("dial.hrl").

get_rank()->[	#holiday_dial_rand_data{
		zid = 12
		,id = 12
		,name = ?T("瓦尔基里碎片")
		,award_type = 0
		,item_id = 25907
		,item_num = 50
		,pro = 70
		,limit_lev_min = 0
		,limit_lev_max = 999
		,not_hit_in_m = 55
		,not_hit_in_m_after = 75
		,hit_when_m_after = 250
		,notice = 1
		,notice_rank = 1
		,limit_count = 7
	}, 	#holiday_dial_rand_data{
		zid = 11
		,id = 11
		,name = ?T("5星随机碎片")
		,award_type = 0
		,item_id = 29905
		,item_num = 50
		,pro = 160
		,limit_lev_min = 0
		,limit_lev_max = 999
		,not_hit_in_m_after = 90
		,notice = 1
		,notice_rank = 1
		,limit_count = 10
	}, 	#holiday_dial_rand_data{
		zid = 10
		,id = 10
		,name = ?T("钻石奖池10%")
		,award_type = 1
		,item_id = 3
		,gold_rate = 100
		,pro = 600
		,limit_lev_min = 0
		,limit_lev_max = 999
		,not_hit_in_m_after = 5
		,notice = 1
		,notice_rank = 1
	}, 	#holiday_dial_rand_data{
		zid = 9
		,id = 9
		,name = ?T("炼神石")
		,award_type = 0
		,item_id = 72001
		,item_num = 10
		,pro = 800
		,limit_lev_min = 0
		,limit_lev_max = 999
	}, 	#holiday_dial_rand_data{
		zid = 8
		,id = 8
		,name = ?T("5星随机碎片")
		,award_type = 0
		,item_id = 29905
		,item_num = 1
		,pro = 3300
		,limit_lev_min = 0
		,limit_lev_max = 999
	}, 	#holiday_dial_rand_data{
		zid = 7
		,id = 7
		,name = ?T("钻石奖池20%")
		,award_type = 1
		,item_id = 3
		,gold_rate = 200
		,pro = 60
		,limit_lev_min = 0
		,limit_lev_max = 999
		,not_hit_in_m = 10
		,not_hit_in_m_after = 11
		,notice = 1
		,notice_rank = 1
		,limit_count = 30
	}, 	#holiday_dial_rand_data{
		zid = 6
		,id = 6
		,name = ?T("符文精华")
		,award_type = 0
		,item_id = 10450
		,item_num = 100
		,pro = 3625
		,limit_lev_min = 0
		,limit_lev_max = 999
	}, 	#holiday_dial_rand_data{
		zid = 5
		,id = 5
		,name = ?T("符文精华")
		,award_type = 0
		,item_id = 10450
		,item_num = 200
		,pro = 800
		,limit_lev_min = 0
		,limit_lev_max = 999
	}, 	#holiday_dial_rand_data{
		zid = 4
		,id = 4
		,name = ?T("钻石奖池50%")
		,award_type = 1
		,item_id = 3
		,gold_rate = 500
		,pro = 15
		,limit_lev_min = 0
		,limit_lev_max = 999
		,not_hit_in_m = 30
		,not_hit_in_m_after = 30
		,notice = 1
		,notice_rank = 1
		,limit_count = 5
	}, 	#holiday_dial_rand_data{
		zid = 3
		,id = 3
		,name = ?T("符文精华")
		,award_type = 0
		,item_id = 10450
		,item_num = 500
		,pro = 100
		,limit_lev_min = 0
		,limit_lev_max = 999
		,not_hit_in_m = 10
		,not_hit_in_m_after = 15
	}, 	#holiday_dial_rand_data{
		zid = 2
		,id = 2
		,name = ?T("高级召唤卷")
		,award_type = 0
		,item_id = 10403
		,item_num = 1
		,pro = 500
		,limit_lev_min = 0
		,limit_lev_max = 999
	}, 	#holiday_dial_rand_data{
		zid = 1
		,id = 1
		,name = ?T("拉斐尔碎片")
		,award_type = 0
		,item_id = 27907
		,item_num = 50
		,pro = 55
		,limit_lev_min = 0
		,limit_lev_max = 999
		,not_hit_in_m = 70
		,not_hit_in_m_after = 90
		,hit_when_m_after = 300
		,notice = 1
		,notice_rank = 1
		,limit_count = 7
	}].

get_constant(cost_once) -> 100;
get_constant(cost_ten) -> 1000;
get_constant(lottery_ticket) -> 37003;
get_constant(holiday_rule) -> 1;
get_constant(continue_time) -> 10;
get_constant(min_reward) -> 1000;
get_constant(bouns_add) -> 10;
get_constant(item_price) -> 100;
get_constant(_)->undefined.

get_award({1, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{10450,100}];
get_award({2, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{38080,1}];
get_award({3, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{10450,1000}];
get_award({4, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{29905,50}];
get_award({5, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{10450,2000}];
get_award({6, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{27907,50}];
get_award({7, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{10450,5000}];
get_award({8, Lev}) when Lev >= 0 andalso Lev =< 999 -> [{72109,1}];
get_award(_)->[].

get_award_ids()->[{0, 999, 8}, {0, 999, 7}, {0, 999, 6}, {0, 999, 5}, {0, 999, 4}, {0, 999, 3}, {0, 999, 2}, {0, 999, 1}].

get_award_need_num(1) -> 10;
get_award_need_num(2) -> 30;
get_award_need_num(3) -> 50;
get_award_need_num(4) -> 100;
get_award_need_num(5) -> 200;
get_award_need_num(6) -> 500;
get_award_need_num(7) -> 800;
get_award_need_num(8) -> 1200;
get_award_need_num(_Info)-> ?ERR("get_award_need_num_data_not_exist===>~w", [_Info]), undefined.

get_award_type(1) ->   [4, 7, 10];
get_award_type(0) ->   [1, 2, 3, 5, 6, 8, 9, 11, 12];
get_award_type(_)->[].