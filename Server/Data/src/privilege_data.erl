%%----------------------------------------------------
%% 此文件由数据工具生成 privilege_data.xml
%% 无尽试炼
%%----------------------------------------------------
-module(privilege_data).
-export([
	get_const/1,
	get/1,
	get_privilege/1,
	charge/1,
	fast_combat/1,
	fast_combat_max/0,
	gift_reward/1
]).
-include("common.hrl").
-include("privilege.hrl").


get_const(_)->undefined.

get(101) -> 
	#privilege_data{
		id = 101
		,name = ?T("先知水晶礼包")
		,pay_type = 1
		,charge_id = 304
		,loss = 30
		,limit_type = 1
		,limit_day = 7
	};
get(102) -> 
	#privilege_data{
		id = 102
		,name = ?T("快速作战特权")
		,pay_type = 1
		,charge_id = 305
		,loss = 68
		,limit_type = 1
		,limit_day = 30
	};
get(103) -> 
	#privilege_data{
		id = 103
		,name = ?T("远航高级特权")
		,pay_type = 2
		,loss = 980
		,limit_type = 0
	};
get(104) -> 
	#privilege_data{
		id = 104
		,name = ?T("远航豪华特权")
		,pay_type = 2
		,loss = 1980
		,limit_type = 0
	};
get(105) -> 
	#privilege_data{
		id = 105
		,name = ?T("元素神殿特权")
		,pay_type = 1
		,charge_id = 307
		,loss = 30
		,limit_type = 1
		,limit_day = 30
		,limit_lev = 90
	};
get(106) -> 
	#privilege_data{
		id = 106
		,name = ?T("精灵孵化特权")
		,pay_type = 1
		,charge_id = 310
		,loss = 30
		,limit_type = 1
		,limit_day = 7
		,limit_lev = 80
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

get_privilege(1) -> 
	#{
		id => 1
		,name => ?T("快速作战特权")
		,expire_type => 1
		,expire_time => 30
	};
get_privilege(2) -> 
	#{
		id => 2
		,name => ?T("远航高级特权")
		,expire_type => 0
	};
get_privilege(3) -> 
	#{
		id => 3
		,name => ?T("远航豪华特权")
		,expire_type => 0
	};
get_privilege(4) -> 
	#{
		id => 4
		,name => ?T("元素神殿特权")
		,expire_type => 1
		,expire_time => 30
	};
get_privilege(5) -> 
	#{
		id => 5
		,name => ?T("精灵孵化特权")
		,expire_type => 1
		,expire_time => 7
	};
get_privilege(_Info)-> ?ERR("get_privilege_data_not_exist===>~w", [_Info]), undefined.

charge(304) -> 101;
charge(305) -> 102;
charge(307) -> 105;
charge(310) -> 106;
charge(_)->undefined.

fast_combat(1) -> 200;
fast_combat(2) -> 200;
fast_combat(3) -> 200;
fast_combat(4) -> 200;
fast_combat(5) -> 200;
fast_combat(6) -> 200;
fast_combat(7) -> 200;
fast_combat(8) -> 200;
fast_combat(_)->undefined.

fast_combat_max()->8.

gift_reward({101, Lev}) when Lev >= 1 andalso Lev =< 70 -> [{14001,3},{10001,1000},{1,100000}];
gift_reward({101, Lev}) when Lev >= 71 andalso Lev =< 300 -> [{14001,3},{10001,1000},{1,100000}];
gift_reward({102, Lev}) when Lev >= 1 andalso Lev =< 70 -> [{30053,1},{10403,10},{10001,1000}];
gift_reward({102, Lev}) when Lev >= 71 andalso Lev =< 300 -> [{30053,1},{10403,10},{10001,1000}];
gift_reward({103, Lev}) when Lev >= 1 andalso Lev =< 300 -> [{30054,1},{10403,5},{10001,200}];
gift_reward({104, Lev}) when Lev >= 1 andalso Lev =< 300 -> [{30055,1},{14001,1},{10403,10}];
gift_reward({105, Lev}) when Lev >= 1 andalso Lev =< 300 -> [{30056,1},{14001,2},{10001,1000}];
gift_reward({106, Lev}) when Lev >= 80 andalso Lev =< 300 -> [{30057,1},{10603,3},{10040,10}];
gift_reward(_Info)-> ?ERR("gift_reward_data_not_exist===>~w", [_Info]), undefined.