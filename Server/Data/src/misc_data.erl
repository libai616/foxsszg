%%----------------------------------------------------
%% 此文件由数据工具生成 misc_data.xml
%% 配置数据
%%----------------------------------------------------
-module(misc_data).
-export([
	get_const/1,
	list_time/0,
	get_time_items/1,
	list_ids/0,
	gift_info/0,
	loop_gift/1,
	loop_gift_reward/1
]).
-include("common.hrl").

get_const(cross_level) -> 50; %% ?T("跨服聊天等级限制")
get_const(province_level) -> 35; %% ?T("同省聊天等级限制")
get_const(touch_gold_tips) -> 1; %% ?T("1、每日点金会刷新3次，每次刷新都会重置点金的剩余次数\n2、点金每日刷新时间：0:00，9:00，19:00\n3、提升VIP等级可增加点金的金币获取量\n4、三档点金奖励分别对应玩家当前挂机1、2、5小时的金币收益")
get_const(auth_award) -> [{3,100},{10403,1},{10001,100}]; %% ?T("实名活动奖励")
get_const(hero_store_sign_time) -> 1581562800; %% ?T("英魂商店时间戳改动？")
get_const(_)->undefined.

list_time()->[60, 150, 210, 530, 840, 1680, 2400, 3600, 5400, 7200, 10800, 14400].

get_time_items(1) -> {60, [{3,50}]};
get_time_items(2) -> {150, [{1,50000}]};
get_time_items(3) -> {210, [{22,50000}]};
get_time_items(4) -> {530, [{26301,1}]};
get_time_items(5) -> {840, [{3,100}]};
get_time_items(6) -> {1680, [{1,150000}]};
get_time_items(7) -> {2400, [{22,150000}]};
get_time_items(8) -> {3600, [{27300,1}]};
get_time_items(9) -> {5400, [{3,200}]};
get_time_items(10) -> {7200, [{1,300000}]};
get_time_items(11) -> {10800, [{22,300000}]};
get_time_items(12) -> {14400, [{10403,5}]};
get_time_items(_Info)-> ?ERR("get_time_items_data_not_exist===>~w", [_Info]), undefined.

list_ids()->[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12].

gift_info()->[{417, 648}, {416, 648}, {415, 448}, {414, 328}, {413, 128}, {412, 68}, {411, 30}, {407, 648}, {406, 648}, {405, 448}, {404, 328}, {403, 128}, {402, 68}, {401, 30}].

loop_gift(401) -> {1, 3};
loop_gift(402) -> {1, 3};
loop_gift(403) -> {1, 3};
loop_gift(404) -> {1, 3};
loop_gift(405) -> {1, 3};
loop_gift(406) -> {1, 1};
loop_gift(407) -> {1, 1};
loop_gift(411) -> {2, 1};
loop_gift(412) -> {2, 1};
loop_gift(413) -> {2, 2};
loop_gift(414) -> {2, 3};
loop_gift(415) -> {2, 3};
loop_gift(416) -> {2, 3};
loop_gift(417) -> {2, 3};
loop_gift(_)->undefined.

loop_gift_reward({401, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 7 andalso RegTime >= 0 andalso RegTime =< 1581562799 -> [{3,300},{60305,2},{10002,5},{10403,3}];
loop_gift_reward({401, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 7 andalso RegTime >= 1581562800 andalso RegTime =< 2000000000 -> [{3,300},{39006,1},{10002,5},{10403,3}];
loop_gift_reward({401, OpenDay, RegTime}) when OpenDay >= 8 andalso OpenDay =< 28 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{60305,2},{10002,5},{10403,3}];
loop_gift_reward({401, OpenDay, RegTime}) when OpenDay >= 29 andalso OpenDay =< 56 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{60305,2},{10002,5},{10403,4}];
loop_gift_reward({401, OpenDay, RegTime}) when OpenDay >= 57 andalso OpenDay =< 84 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{60305,2},{10002,5},{10403,5}];
loop_gift_reward({401, OpenDay, RegTime}) when OpenDay >= 85 andalso OpenDay =< 112 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{60305,2},{10002,5},{10403,5}];
loop_gift_reward({401, OpenDay, RegTime}) when OpenDay >= 113 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{60305,2},{10002,5},{10403,5}];
loop_gift_reward({402, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 7 andalso RegTime >= 0 andalso RegTime =< 1581562799 -> [{3,680},{60305,5},{72001,50},{10403,6}];
loop_gift_reward({402, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 7 andalso RegTime >= 1581562800 andalso RegTime =< 2000000000 -> [{3,680},{39006,1},{72001,50},{10403,6}];
loop_gift_reward({402, OpenDay, RegTime}) when OpenDay >= 8 andalso OpenDay =< 28 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{60305,5},{10450,500},{10403,6}];
loop_gift_reward({402, OpenDay, RegTime}) when OpenDay >= 29 andalso OpenDay =< 56 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{60305,5},{10450,500},{10403,7}];
loop_gift_reward({402, OpenDay, RegTime}) when OpenDay >= 57 andalso OpenDay =< 84 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{60305,5},{10450,500},{10403,8}];
loop_gift_reward({402, OpenDay, RegTime}) when OpenDay >= 85 andalso OpenDay =< 112 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{60305,5},{10450,500},{10403,8}];
loop_gift_reward({402, OpenDay, RegTime}) when OpenDay >= 113 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{60305,5},{10450,500},{10403,8}];
loop_gift_reward({403, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 7 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{39002,1},{10,2000},{10403,11}];
loop_gift_reward({403, OpenDay, RegTime}) when OpenDay >= 8 andalso OpenDay =< 28 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{39002,1},{10450,1200},{10403,12}];
loop_gift_reward({403, OpenDay, RegTime}) when OpenDay >= 29 andalso OpenDay =< 35 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{39002,1},{10450,1200},{10403,13}];
loop_gift_reward({403, OpenDay, RegTime}) when OpenDay >= 36 andalso OpenDay =< 56 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{39022,1},{10450,1200},{10403,13}];
loop_gift_reward({403, OpenDay, RegTime}) when OpenDay >= 57 andalso OpenDay =< 84 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{39022,1},{10450,1200},{10403,15}];
loop_gift_reward({403, OpenDay, RegTime}) when OpenDay >= 85 andalso OpenDay =< 112 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{39022,1},{10450,1200},{10403,15}];
loop_gift_reward({403, OpenDay, RegTime}) when OpenDay >= 113 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{39022,1},{10450,1200},{10403,15}];
loop_gift_reward({404, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 7 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{39079,1},{1,3800000},{10403,18}];
loop_gift_reward({404, OpenDay, RegTime}) when OpenDay >= 8 andalso OpenDay =< 28 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{39079,1},{1,5500000},{10403,18}];
loop_gift_reward({404, OpenDay, RegTime}) when OpenDay >= 29 andalso OpenDay =< 56 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{39081,1},{1,8000000},{10403,20}];
loop_gift_reward({404, OpenDay, RegTime}) when OpenDay >= 57 andalso OpenDay =< 84 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{39081,1},{1,8000000},{10403,22}];
loop_gift_reward({404, OpenDay, RegTime}) when OpenDay >= 85 andalso OpenDay =< 112 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{39081,1},{1,8000000},{10403,22}];
loop_gift_reward({404, OpenDay, RegTime}) when OpenDay >= 113 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{39081,1},{1,8000000},{10403,22}];
loop_gift_reward({405, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 28 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{10450,10000},{1,5000000},{10403,26}];
loop_gift_reward({405, OpenDay, RegTime}) when OpenDay >= 29 andalso OpenDay =< 56 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{10450,10000},{1,7000000},{10403,30}];
loop_gift_reward({405, OpenDay, RegTime}) when OpenDay >= 57 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{10450,10000},{1,10000000},{10403,31}];
loop_gift_reward({405, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 84 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{10450,10000},{10470,1},{10403,31}];
loop_gift_reward({405, OpenDay, RegTime}) when OpenDay >= 85 andalso OpenDay =< 112 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{10450,10000},{10470,1},{10403,31}];
loop_gift_reward({405, OpenDay, RegTime}) when OpenDay >= 113 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{10450,10000},{10470,1},{10403,31}];
loop_gift_reward({406, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 28 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{10454,1},{29905,50},{10403,35}];
loop_gift_reward({406, OpenDay, RegTime}) when OpenDay >= 29 andalso OpenDay =< 56 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{10454,1},{29905,50},{10403,40}];
loop_gift_reward({406, OpenDay, RegTime}) when OpenDay >= 57 andalso OpenDay =< 84 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{10454,1},{29905,50},{10403,42}];
loop_gift_reward({406, OpenDay, RegTime}) when OpenDay >= 85 andalso OpenDay =< 112 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{10454,1},{29905,50},{10403,42}];
loop_gift_reward({406, OpenDay, RegTime}) when OpenDay >= 113 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{10454,1},{29905,50},{10403,42}];
loop_gift_reward({407, OpenDay, RegTime}) when OpenDay >= 8 andalso OpenDay =< 28 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{39056,1},{10040,600},{1,10000000}];
loop_gift_reward({407, OpenDay, RegTime}) when OpenDay >= 29 andalso OpenDay =< 56 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{39056,1},{10040,600},{1,10000000}];
loop_gift_reward({407, OpenDay, RegTime}) when OpenDay >= 57 andalso OpenDay =< 84 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{39056,1},{10040,600},{1,10000000}];
loop_gift_reward({407, OpenDay, RegTime}) when OpenDay >= 85 andalso OpenDay =< 112 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{39056,1},{10040,600},{1,10000000}];
loop_gift_reward({407, OpenDay, RegTime}) when OpenDay >= 113 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{39056,1},{10040,600},{1,10000000}];
loop_gift_reward({411, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 30 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{39001,1},{10403,6},{37001,5}];
loop_gift_reward({411, OpenDay, RegTime}) when OpenDay >= 31 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{39001,1},{10403,7},{37001,5}];
loop_gift_reward({411, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 90 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{39001,1},{10403,8},{37001,5}];
loop_gift_reward({411, OpenDay, RegTime}) when OpenDay >= 91 andalso OpenDay =< 120 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{39001,1},{10403,8},{37001,5}];
loop_gift_reward({411, OpenDay, RegTime}) when OpenDay >= 121 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,300},{39001,1},{10403,8},{37001,5}];
loop_gift_reward({412, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 30 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{39006,1},{10403,8},{37001,10}];
loop_gift_reward({412, OpenDay, RegTime}) when OpenDay >= 31 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{39006,1},{10403,9},{37001,10}];
loop_gift_reward({412, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 90 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{39006,1},{10403,10},{37001,10}];
loop_gift_reward({412, OpenDay, RegTime}) when OpenDay >= 91 andalso OpenDay =< 120 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{39006,1},{10403,10},{37001,10}];
loop_gift_reward({412, OpenDay, RegTime}) when OpenDay >= 121 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,680},{39006,1},{10403,10},{37001,10}];
loop_gift_reward({413, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 30 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{14001,2},{10403,11},{10450,2000}];
loop_gift_reward({413, OpenDay, RegTime}) when OpenDay >= 31 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{14001,2},{10403,13},{10450,2000}];
loop_gift_reward({413, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 90 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{14001,3},{10403,15},{10450,2000}];
loop_gift_reward({413, OpenDay, RegTime}) when OpenDay >= 91 andalso OpenDay =< 120 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{14001,3},{10403,15},{10450,2000}];
loop_gift_reward({413, OpenDay, RegTime}) when OpenDay >= 121 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,1280},{14001,3},{10403,15},{10450,2000}];
loop_gift_reward({414, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 30 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{14001,4},{10403,20},{1,20000000}];
loop_gift_reward({414, OpenDay, RegTime}) when OpenDay >= 31 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{14001,6},{10403,22},{1,20000000}];
loop_gift_reward({414, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 90 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{14001,7},{10403,24},{1,20000000}];
loop_gift_reward({414, OpenDay, RegTime}) when OpenDay >= 91 andalso OpenDay =< 120 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{14001,7},{10403,24},{1,20000000}];
loop_gift_reward({414, OpenDay, RegTime}) when OpenDay >= 121 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,3280},{14001,7},{10403,24},{1,20000000}];
loop_gift_reward({415, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 30 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{14001,7},{10403,26},{1,30000000}];
loop_gift_reward({415, OpenDay, RegTime}) when OpenDay >= 31 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{14001,8},{10403,30},{1,30000000}];
loop_gift_reward({415, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 90 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{14001,9},{10403,31},{1,30000000}];
loop_gift_reward({415, OpenDay, RegTime}) when OpenDay >= 91 andalso OpenDay =< 120 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{14001,9},{10403,31},{1,30000000}];
loop_gift_reward({415, OpenDay, RegTime}) when OpenDay >= 121 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,4480},{14001,9},{10403,31},{1,30000000}];
loop_gift_reward({416, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 30 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,11},{10403,35},{29405,50}];
loop_gift_reward({416, OpenDay, RegTime}) when OpenDay >= 31 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,12},{10403,40},{29405,50}];
loop_gift_reward({416, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 90 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,13},{10403,42},{29405,50}];
loop_gift_reward({416, OpenDay, RegTime}) when OpenDay >= 91 andalso OpenDay =< 120 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,13},{10403,42},{29405,50}];
loop_gift_reward({416, OpenDay, RegTime}) when OpenDay >= 121 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,13},{10403,42},{29405,50}];
loop_gift_reward({417, OpenDay, RegTime}) when OpenDay >= 1 andalso OpenDay =< 30 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,11},{10403,35},{29505,50}];
loop_gift_reward({417, OpenDay, RegTime}) when OpenDay >= 31 andalso OpenDay =< 60 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,12},{10403,40},{29505,50}];
loop_gift_reward({417, OpenDay, RegTime}) when OpenDay >= 61 andalso OpenDay =< 90 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,13},{10403,42},{29505,50}];
loop_gift_reward({417, OpenDay, RegTime}) when OpenDay >= 91 andalso OpenDay =< 120 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,13},{10403,42},{29505,50}];
loop_gift_reward({417, OpenDay, RegTime}) when OpenDay >= 121 andalso OpenDay =< 9999 andalso RegTime >= 0 andalso RegTime =< 2000000000 -> [{3,6480},{14001,13},{10403,42},{29505,50}];
loop_gift_reward(_)->[].