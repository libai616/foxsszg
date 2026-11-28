%%----------------------------------------------------
%% 此文件由数据工具生成 dungeon_stone_data.xml
%% 配置数据
%%----------------------------------------------------
-module(dungeon_stone_data).
-export([
	get_const/1,
	list_id/0,
	get/1,
	buy_num/1,
	type_open/1
]).
-include("common.hrl").

get_const(hook_cost) -> 30; %% ?T("扫荡消耗钻石")
get_const(free_num) -> 2; %% ?T("每天免费次数")
get_const(desc_rule) -> 1; %% ?T("1、每个副本每天有2次免费挑战次数\n2、提升vip可购买额外次数")
get_const(dungeon_type) -> [1,4,2,3,5]; %% ?T("副本类型常量（增加副本类型在这里相应增加）")
get_const(_)->undefined.

list_id()->[101, 102, 103, 104, 105, 106, 107, 108, 109, 201, 202, 203, 204, 205, 206, 207, 208, 209, 301, 302, 303, 304, 305, 306, 307, 308, 309, 401, 402, 403, 404, 405, 406, 407, 408, 409, 501, 502, 503, 504, 505, 506, 507, 508, 509].

get(101) -> 
	#{
		id => 101
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 1
		,lev_limit => 1
		,power => 1000
		,unit_id => 86001
		,base_items => [{1,100000},{10001,10}]
	};
get(102) -> 
	#{
		id => 102
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 2
		,pre_id => 101
		,lev_limit => 1
		,power => 40000
		,unit_id => 86002
		,base_items => [{1,150000},{10001,20}]
	};
get(103) -> 
	#{
		id => 103
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 3
		,pre_id => 102
		,lev_limit => 1
		,power => 70000
		,unit_id => 86003
		,base_items => [{1,200000},{10001,30}]
	};
get(104) -> 
	#{
		id => 104
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 4
		,pre_id => 103
		,lev_limit => 1
		,power => 110000
		,unit_id => 86004
		,base_items => [{1,250000},{10001,40}]
	};
get(105) -> 
	#{
		id => 105
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 5
		,pre_id => 104
		,lev_limit => 1
		,power => 170000
		,unit_id => 86005
		,base_items => [{1,300000},{10001,50}]
	};
get(106) -> 
	#{
		id => 106
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 6
		,pre_id => 105
		,lev_limit => 1
		,power => 280000
		,unit_id => 86006
		,base_items => [{1,350000},{10001,60}]
	};
get(107) -> 
	#{
		id => 107
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 7
		,pre_id => 106
		,lev_limit => 1
		,power => 430000
		,unit_id => 86007
		,base_items => [{1,400000},{10001,70}]
	};
get(108) -> 
	#{
		id => 108
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 8
		,pre_id => 107
		,lev_limit => 1
		,power => 600000
		,unit_id => 86008
		,base_items => [{1,450000},{10001,80}]
	};
get(109) -> 
	#{
		id => 109
		,name => ?T("金币副本")
		,dun_type => 1
		,difficulty => 9
		,pre_id => 108
		,lev_limit => 1
		,power => 760000
		,unit_id => 86009
		,base_items => [{1,500000},{10001,100}]
	};
get(201) -> 
	#{
		id => 201
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 1
		,lev_limit => 1
		,power => 1000
		,unit_id => 86101
		,base_items => [{22,50000}]
	};
get(202) -> 
	#{
		id => 202
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 2
		,pre_id => 201
		,lev_limit => 1
		,power => 46000
		,unit_id => 86102
		,base_items => [{22,80000}]
	};
get(203) -> 
	#{
		id => 203
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 3
		,pre_id => 202
		,lev_limit => 1
		,power => 85000
		,unit_id => 86103
		,base_items => [{22,110000}]
	};
get(204) -> 
	#{
		id => 204
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 4
		,pre_id => 203
		,lev_limit => 1
		,power => 145000
		,unit_id => 86104
		,base_items => [{22,140000}]
	};
get(205) -> 
	#{
		id => 205
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 5
		,pre_id => 204
		,lev_limit => 1
		,power => 180000
		,unit_id => 86105
		,base_items => [{22,170000}]
	};
get(206) -> 
	#{
		id => 206
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 6
		,pre_id => 205
		,lev_limit => 1
		,power => 300000
		,unit_id => 86106
		,base_items => [{22,200000}]
	};
get(207) -> 
	#{
		id => 207
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 7
		,pre_id => 206
		,lev_limit => 1
		,power => 450000
		,unit_id => 86107
		,base_items => [{22,230000}]
	};
get(208) -> 
	#{
		id => 208
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 8
		,pre_id => 207
		,lev_limit => 1
		,power => 680000
		,unit_id => 86108
		,base_items => [{22,260000}]
	};
get(209) -> 
	#{
		id => 209
		,name => ?T("经验副本")
		,dun_type => 4
		,difficulty => 9
		,pre_id => 208
		,lev_limit => 1
		,power => 830000
		,unit_id => 86109
		,base_items => [{22,300000}]
	};
get(301) -> 
	#{
		id => 301
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 1
		,lev_limit => 1
		,power => 1000
		,unit_id => 86201
		,base_items => [{29903,10},{29904,2}]
	};
get(302) -> 
	#{
		id => 302
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 2
		,pre_id => 301
		,lev_limit => 1
		,power => 60000
		,unit_id => 86202
		,base_items => [{29903,20},{29904,5}]
	};
get(303) -> 
	#{
		id => 303
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 3
		,pre_id => 302
		,lev_limit => 1
		,power => 92000
		,unit_id => 86203
		,base_items => [{29903,20},{29904,10}]
	};
get(304) -> 
	#{
		id => 304
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 4
		,pre_id => 303
		,lev_limit => 1
		,power => 150000
		,unit_id => 86204
		,base_items => [{29903,20},{29904,15}]
	};
get(305) -> 
	#{
		id => 305
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 5
		,pre_id => 304
		,lev_limit => 1
		,power => 190000
		,unit_id => 86205
		,base_items => [{29903,20},{29904,20}]
	};
get(306) -> 
	#{
		id => 306
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 6
		,pre_id => 305
		,lev_limit => 1
		,power => 340000
		,unit_id => 86206
		,base_items => [{29903,30},{29904,25}]
	};
get(307) -> 
	#{
		id => 307
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 7
		,pre_id => 306
		,lev_limit => 1
		,power => 500000
		,unit_id => 86207
		,base_items => [{29903,30},{29904,30}]
	};
get(308) -> 
	#{
		id => 308
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 8
		,pre_id => 307
		,lev_limit => 1
		,power => 760000
		,unit_id => 86208
		,base_items => [{29904,30},{29905,1}]
	};
get(309) -> 
	#{
		id => 309
		,name => ?T("英雄副本")
		,dun_type => 2
		,difficulty => 9
		,pre_id => 308
		,lev_limit => 1
		,power => 950000
		,unit_id => 86209
		,base_items => [{29904,30},{29905,2}]
	};
get(401) -> 
	#{
		id => 401
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 1
		,lev_limit => 1
		,power => 1000
		,unit_id => 86301
		,base_items => [{72001,4}]
	};
get(402) -> 
	#{
		id => 402
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 2
		,pre_id => 401
		,lev_limit => 1
		,power => 50000
		,unit_id => 86302
		,base_items => [{72001,6}]
	};
get(403) -> 
	#{
		id => 403
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 3
		,pre_id => 402
		,lev_limit => 1
		,power => 90000
		,unit_id => 86303
		,base_items => [{72001,8}]
	};
get(404) -> 
	#{
		id => 404
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 4
		,pre_id => 403
		,lev_limit => 1
		,power => 155000
		,unit_id => 86304
		,base_items => [{72001,10}]
	};
get(405) -> 
	#{
		id => 405
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 5
		,pre_id => 404
		,lev_limit => 1
		,power => 186000
		,unit_id => 86305
		,base_items => [{72001,12}]
	};
get(406) -> 
	#{
		id => 406
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 6
		,pre_id => 405
		,lev_limit => 1
		,power => 315000
		,unit_id => 86306
		,base_items => [{72001,14}]
	};
get(407) -> 
	#{
		id => 407
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 7
		,pre_id => 406
		,lev_limit => 1
		,power => 465000
		,unit_id => 86307
		,base_items => [{72001,16}]
	};
get(408) -> 
	#{
		id => 408
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 8
		,pre_id => 407
		,lev_limit => 1
		,power => 720000
		,unit_id => 86308
		,base_items => [{72001,18}]
	};
get(409) -> 
	#{
		id => 409
		,name => ?T("神器副本")
		,dun_type => 3
		,difficulty => 9
		,pre_id => 408
		,lev_limit => 1
		,power => 880000
		,unit_id => 86309
		,base_items => [{72001,20}]
	};
get(501) -> 
	#{
		id => 501
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 1
		,lev_limit => 70
		,power => 60000
		,unit_id => 86401
		,base_items => [{10450,60}]
	};
get(502) -> 
	#{
		id => 502
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 2
		,pre_id => 501
		,lev_limit => 75
		,power => 90000
		,unit_id => 86402
		,base_items => [{10450,90}]
	};
get(503) -> 
	#{
		id => 503
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 3
		,pre_id => 502
		,lev_limit => 80
		,power => 150000
		,unit_id => 86403
		,base_items => [{10450,120}]
	};
get(504) -> 
	#{
		id => 504
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 4
		,pre_id => 503
		,lev_limit => 85
		,power => 230000
		,unit_id => 86404
		,base_items => [{10450,150}]
	};
get(505) -> 
	#{
		id => 505
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 5
		,pre_id => 504
		,lev_limit => 90
		,power => 320000
		,unit_id => 86405
		,base_items => [{10450,180}]
	};
get(506) -> 
	#{
		id => 506
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 6
		,pre_id => 505
		,lev_limit => 95
		,power => 500000
		,unit_id => 86406
		,base_items => [{10450,210}]
	};
get(507) -> 
	#{
		id => 507
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 7
		,pre_id => 506
		,lev_limit => 100
		,power => 760000
		,unit_id => 86407
		,base_items => [{10450,240}]
	};
get(508) -> 
	#{
		id => 508
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 8
		,pre_id => 507
		,lev_limit => 105
		,power => 1050000
		,unit_id => 86408
		,base_items => [{10450,270}]
	};
get(509) -> 
	#{
		id => 509
		,name => ?T("符文副本")
		,dun_type => 5
		,difficulty => 9
		,pre_id => 508
		,lev_limit => 110
		,power => 1350000
		,unit_id => 86409
		,base_items => [{10450,300}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

buy_num({1, 1}) -> 
	#{
		id => 1
		,num => 1
		,vip => 0
		,cost => 0
	};
buy_num({1, 2}) -> 
	#{
		id => 1
		,num => 2
		,vip => 0
		,cost => 0
	};
buy_num({1, 3}) -> 
	#{
		id => 1
		,num => 3
		,vip => 1
		,cost => 50
	};
buy_num({1, 4}) -> 
	#{
		id => 1
		,num => 4
		,vip => 3
		,cost => 50
	};
buy_num({1, 5}) -> 
	#{
		id => 1
		,num => 5
		,vip => 5
		,cost => 50
	};
buy_num({1, 6}) -> 
	#{
		id => 1
		,num => 6
		,vip => 7
		,cost => 50
	};
buy_num({1, 7}) -> 
	#{
		id => 1
		,num => 7
		,vip => 9
		,cost => 50
	};
buy_num({1, 8}) -> 
	#{
		id => 1
		,num => 8
		,vip => 11
		,cost => 50
	};
buy_num({1, 9}) -> 
	#{
		id => 1
		,num => 9
		,vip => 13
		,cost => 50
	};
buy_num({2, 1}) -> 
	#{
		id => 2
		,num => 1
		,vip => 0
		,cost => 0
	};
buy_num({2, 2}) -> 
	#{
		id => 2
		,num => 2
		,vip => 0
		,cost => 0
	};
buy_num({2, 3}) -> 
	#{
		id => 2
		,num => 3
		,vip => 1
		,cost => 50
	};
buy_num({2, 4}) -> 
	#{
		id => 2
		,num => 4
		,vip => 3
		,cost => 50
	};
buy_num({2, 5}) -> 
	#{
		id => 2
		,num => 5
		,vip => 5
		,cost => 50
	};
buy_num({2, 6}) -> 
	#{
		id => 2
		,num => 6
		,vip => 7
		,cost => 50
	};
buy_num({2, 7}) -> 
	#{
		id => 2
		,num => 7
		,vip => 9
		,cost => 50
	};
buy_num({2, 8}) -> 
	#{
		id => 2
		,num => 8
		,vip => 11
		,cost => 50
	};
buy_num({2, 9}) -> 
	#{
		id => 2
		,num => 9
		,vip => 13
		,cost => 50
	};
buy_num({3, 1}) -> 
	#{
		id => 3
		,num => 1
		,vip => 0
		,cost => 0
	};
buy_num({3, 2}) -> 
	#{
		id => 3
		,num => 2
		,vip => 0
		,cost => 0
	};
buy_num({3, 3}) -> 
	#{
		id => 3
		,num => 3
		,vip => 1
		,cost => 50
	};
buy_num({3, 4}) -> 
	#{
		id => 3
		,num => 4
		,vip => 3
		,cost => 50
	};
buy_num({3, 5}) -> 
	#{
		id => 3
		,num => 5
		,vip => 5
		,cost => 50
	};
buy_num({3, 6}) -> 
	#{
		id => 3
		,num => 6
		,vip => 7
		,cost => 50
	};
buy_num({3, 7}) -> 
	#{
		id => 3
		,num => 7
		,vip => 9
		,cost => 50
	};
buy_num({3, 8}) -> 
	#{
		id => 3
		,num => 8
		,vip => 11
		,cost => 50
	};
buy_num({3, 9}) -> 
	#{
		id => 3
		,num => 9
		,vip => 13
		,cost => 50
	};
buy_num({4, 1}) -> 
	#{
		id => 4
		,num => 1
		,vip => 0
		,cost => 0
	};
buy_num({4, 2}) -> 
	#{
		id => 4
		,num => 2
		,vip => 0
		,cost => 0
	};
buy_num({4, 3}) -> 
	#{
		id => 4
		,num => 3
		,vip => 1
		,cost => 50
	};
buy_num({4, 4}) -> 
	#{
		id => 4
		,num => 4
		,vip => 3
		,cost => 50
	};
buy_num({4, 5}) -> 
	#{
		id => 4
		,num => 5
		,vip => 5
		,cost => 50
	};
buy_num({4, 6}) -> 
	#{
		id => 4
		,num => 6
		,vip => 7
		,cost => 50
	};
buy_num({4, 7}) -> 
	#{
		id => 4
		,num => 7
		,vip => 9
		,cost => 50
	};
buy_num({4, 8}) -> 
	#{
		id => 4
		,num => 8
		,vip => 11
		,cost => 50
	};
buy_num({4, 9}) -> 
	#{
		id => 4
		,num => 9
		,vip => 13
		,cost => 50
	};
buy_num({5, 1}) -> 
	#{
		id => 5
		,num => 1
		,vip => 0
		,cost => 0
	};
buy_num({5, 2}) -> 
	#{
		id => 5
		,num => 2
		,vip => 0
		,cost => 0
	};
buy_num({5, 3}) -> 
	#{
		id => 5
		,num => 3
		,vip => 1
		,cost => 100
	};
buy_num({5, 4}) -> 
	#{
		id => 5
		,num => 4
		,vip => 3
		,cost => 100
	};
buy_num({5, 5}) -> 
	#{
		id => 5
		,num => 5
		,vip => 5
		,cost => 100
	};
buy_num({5, 6}) -> 
	#{
		id => 5
		,num => 6
		,vip => 7
		,cost => 100
	};
buy_num({5, 7}) -> 
	#{
		id => 5
		,num => 7
		,vip => 9
		,cost => 100
	};
buy_num({5, 8}) -> 
	#{
		id => 5
		,num => 8
		,vip => 11
		,cost => 100
	};
buy_num({5, 9}) -> 
	#{
		id => 5
		,num => 9
		,vip => 13
		,cost => 100
	};
buy_num(_Info)-> ?ERR("buy_num_data_not_exist===>~w", [_Info]), undefined.

type_open(1) -> [{lev,15}];
type_open(4) -> [{lev,17}];
type_open(2) -> [{lev,18}];
type_open(3) -> [{lev,20}];
type_open(5) -> [{lev,70}];
type_open(_Info)-> ?ERR("type_open_data_not_exist===>~w", [_Info]), undefined.