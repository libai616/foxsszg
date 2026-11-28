%%----------------------------------------------------
%% 此文件由数据工具生成 primus_data.xml
%% 最强仙尊-神殿
%%----------------------------------------------------
-module(primus_data).
-export([
	get_const/1,
	list/0,
	get/1,
	get_unit/1
]).
-include("common.hrl").

get_const(open_lev) -> 35; %% ?T("达到35级后开启")
get_const(open_dun_id) -> 0; %% ?T("副本开启")
get_const(daily_challenge_limit) -> 1599; %% ?T("每日挑战次数限制")
get_const(evolution_limit) -> 1599; %% ?T("进化次数上限")
get_const(lose_challange_cd) -> 1200; %% ?T("挑战失败后的冷却cd")
get_const(game_rule) -> 1; %% ?T("1.竞技场排名达到指定名次内可挑战神位，3类神位分别对应排名条件为<div fontcolor=289b14>前10名</div>、<div fontcolor=289b14>前20名</div>、<div fontcolor=289b14>前50名</div>\n2.挑战成功后，玩家会取代神位上的Boss，并且获得对应的<div fontcolor=289b14>神位称号</div>，装配称号可享受强大<div fontcolor=289b14>属性加成</div>\n3.若在位玩家被其他挑战者挑战成功，则挑战者则替换该玩家成为新的神位主人，同时丧失神位的玩家称号将失效\n4.每位挑战者只可占有一个神位，在位期间若挑战其他神位成功，将丧失原有的神位\n5.挑战失败将进入<div fontcolor=289b14>20分钟</div>的冷却时间，期间无法挑战任何神位")
get_const(redpoint_close_condition) -> 60; %% ?T("红点关闭的等级")
get_const(_)->undefined.

list()->[1, 2, 3, 4, 5, 6].

get(1) -> 
	#{
		pos => 1
		,name => ?T("万殿之巅")
		,honor_id => 90801
		,look_id => 340502
		,arena_rank => 10
	};
get(2) -> 
	#{
		pos => 2
		,name => ?T("泰坦神耀")
		,honor_id => 90802
		,look_id => 320508
		,arena_rank => 20
	};
get(3) -> 
	#{
		pos => 3
		,name => ?T("泰坦神耀")
		,honor_id => 90802
		,look_id => 330506
		,arena_rank => 20
	};
get(4) -> 
	#{
		pos => 4
		,name => ?T("瀚海星灵")
		,honor_id => 90803
		,look_id => 310501
		,arena_rank => 50
	};
get(5) -> 
	#{
		pos => 5
		,name => ?T("瀚海星灵")
		,honor_id => 90803
		,look_id => 310501
		,arena_rank => 50
	};
get(6) -> 
	#{
		pos => 6
		,name => ?T("瀚海星灵")
		,honor_id => 90803
		,look_id => 310501
		,arena_rank => 50
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

get_unit({1,N}) when N >= 0 andalso N =< 99 -> 	#{
		pos => 1
		,min => 0
		,max => 99
		,unit_id => 81011
		,attr => [{atk_per,12},{def_per,6},{hp_max_per,11},{speed_per,6}]
		,lev => [{3,1}]
	};
get_unit({1,N}) when N >= 100 andalso N =< 199 -> 	#{
		pos => 1
		,min => 100
		,max => 199
		,unit_id => 81012
		,attr => [{atk_per,13},{def_per,5},{hp_max_per,14},{speed_per,4}]
		,lev => [{3,1}]
	};
get_unit({1,N}) when N >= 200 andalso N =< 299 -> 	#{
		pos => 1
		,min => 200
		,max => 299
		,unit_id => 81013
		,attr => [{atk_per,9},{def_per,3},{hp_max_per,10},{speed_per,3}]
		,lev => [{3,1}]
	};
get_unit({1,N}) when N >= 300 andalso N =< 399 -> 	#{
		pos => 1
		,min => 300
		,max => 399
		,unit_id => 81014
		,attr => [{atk_per,4},{def_per,3},{hp_max_per,7},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({1,N}) when N >= 400 andalso N =< 499 -> 	#{
		pos => 1
		,min => 400
		,max => 499
		,unit_id => 81015
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,3},{speed_per,2}]
		,lev => [{2,1}]
	};
get_unit({1,N}) when N >= 500 andalso N =< 799 -> 	#{
		pos => 1
		,min => 500
		,max => 799
		,unit_id => 81016
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,2},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({1,N}) when N >= 800 andalso N =< 999 -> 	#{
		pos => 1
		,min => 800
		,max => 999
		,unit_id => 81017
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,3},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({1,N}) when N >= 1000 andalso N =< 1599 -> 	#{
		pos => 1
		,min => 1000
		,max => 1599
		,unit_id => 81018
		,attr => [{atk_per,1},{def_per,0},{hp_max_per,1},{speed_per,0}]
		,lev => [{2,1}]
	};
get_unit({2,N}) when N >= 0 andalso N =< 99 -> 	#{
		pos => 2
		,min => 0
		,max => 99
		,unit_id => 81021
		,attr => [{atk_per,12},{def_per,8},{hp_max_per,13},{speed_per,7}]
		,lev => [{3,1}]
	};
get_unit({2,N}) when N >= 100 andalso N =< 199 -> 	#{
		pos => 2
		,min => 100
		,max => 199
		,unit_id => 81022
		,attr => [{atk_per,13},{def_per,4},{hp_max_per,13},{speed_per,5}]
		,lev => [{3,1}]
	};
get_unit({2,N}) when N >= 200 andalso N =< 299 -> 	#{
		pos => 2
		,min => 200
		,max => 299
		,unit_id => 81023
		,attr => [{atk_per,9},{def_per,3},{hp_max_per,10},{speed_per,3}]
		,lev => [{3,1}]
	};
get_unit({2,N}) when N >= 300 andalso N =< 399 -> 	#{
		pos => 2
		,min => 300
		,max => 399
		,unit_id => 81024
		,attr => [{atk_per,6},{def_per,3},{hp_max_per,6},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({2,N}) when N >= 400 andalso N =< 499 -> 	#{
		pos => 2
		,min => 400
		,max => 499
		,unit_id => 81025
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,4},{speed_per,1}]
		,lev => [{3,1}]
	};
get_unit({2,N}) when N >= 500 andalso N =< 799 -> 	#{
		pos => 2
		,min => 500
		,max => 799
		,unit_id => 81026
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,2},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({2,N}) when N >= 800 andalso N =< 999 -> 	#{
		pos => 2
		,min => 800
		,max => 999
		,unit_id => 81027
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,3},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({2,N}) when N >= 1000 andalso N =< 1599 -> 	#{
		pos => 2
		,min => 1000
		,max => 1599
		,unit_id => 81028
		,attr => [{atk_per,1},{def_per,1},{hp_max_per,1},{speed_per,0}]
		,lev => [{2,1}]
	};
get_unit({3,N}) when N >= 0 andalso N =< 99 -> 	#{
		pos => 3
		,min => 0
		,max => 99
		,unit_id => 81091
		,attr => [{atk_per,12},{def_per,8},{hp_max_per,13},{speed_per,7}]
		,lev => [{3,1}]
	};
get_unit({3,N}) when N >= 100 andalso N =< 199 -> 	#{
		pos => 3
		,min => 100
		,max => 199
		,unit_id => 81092
		,attr => [{atk_per,13},{def_per,4},{hp_max_per,13},{speed_per,5}]
		,lev => [{3,1}]
	};
get_unit({3,N}) when N >= 200 andalso N =< 299 -> 	#{
		pos => 3
		,min => 200
		,max => 299
		,unit_id => 81093
		,attr => [{atk_per,9},{def_per,3},{hp_max_per,10},{speed_per,3}]
		,lev => [{3,1}]
	};
get_unit({3,N}) when N >= 300 andalso N =< 399 -> 	#{
		pos => 3
		,min => 300
		,max => 399
		,unit_id => 81094
		,attr => [{atk_per,6},{def_per,3},{hp_max_per,6},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({3,N}) when N >= 400 andalso N =< 499 -> 	#{
		pos => 3
		,min => 400
		,max => 499
		,unit_id => 81095
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,4},{speed_per,1}]
		,lev => [{3,1}]
	};
get_unit({3,N}) when N >= 500 andalso N =< 799 -> 	#{
		pos => 3
		,min => 500
		,max => 799
		,unit_id => 81096
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,2},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({3,N}) when N >= 800 andalso N =< 999 -> 	#{
		pos => 3
		,min => 800
		,max => 999
		,unit_id => 81097
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,3},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({3,N}) when N >= 1000 andalso N =< 1599 -> 	#{
		pos => 3
		,min => 1000
		,max => 1599
		,unit_id => 81098
		,attr => [{atk_per,1},{def_per,1},{hp_max_per,1},{speed_per,0}]
		,lev => [{2,1}]
	};
get_unit({4,N}) when N >= 0 andalso N =< 99 -> 	#{
		pos => 4
		,min => 0
		,max => 99
		,unit_id => 81031
		,attr => [{atk_per,12},{def_per,8},{hp_max_per,13},{speed_per,9}]
		,lev => [{3,1}]
	};
get_unit({4,N}) when N >= 100 andalso N =< 199 -> 	#{
		pos => 4
		,min => 100
		,max => 199
		,unit_id => 81032
		,attr => [{atk_per,13},{def_per,5},{hp_max_per,13},{speed_per,4}]
		,lev => [{3,1}]
	};
get_unit({4,N}) when N >= 200 andalso N =< 299 -> 	#{
		pos => 4
		,min => 200
		,max => 299
		,unit_id => 81033
		,attr => [{atk_per,9},{def_per,4},{hp_max_per,11},{speed_per,3}]
		,lev => [{3,1}]
	};
get_unit({4,N}) when N >= 300 andalso N =< 399 -> 	#{
		pos => 4
		,min => 300
		,max => 399
		,unit_id => 81034
		,attr => [{atk_per,6},{def_per,3},{hp_max_per,6},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({4,N}) when N >= 400 andalso N =< 499 -> 	#{
		pos => 4
		,min => 400
		,max => 499
		,unit_id => 81035
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,4},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({4,N}) when N >= 500 andalso N =< 799 -> 	#{
		pos => 4
		,min => 500
		,max => 799
		,unit_id => 81036
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,2},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({4,N}) when N >= 800 andalso N =< 999 -> 	#{
		pos => 4
		,min => 800
		,max => 999
		,unit_id => 81037
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,3},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({4,N}) when N >= 1000 andalso N =< 1599 -> 	#{
		pos => 4
		,min => 1000
		,max => 1599
		,unit_id => 81038
		,attr => [{atk_per,1},{def_per,1},{hp_max_per,1},{speed_per,0}]
		,lev => [{2,1}]
	};
get_unit({5,N}) when N >= 0 andalso N =< 99 -> 	#{
		pos => 5
		,min => 0
		,max => 99
		,unit_id => 81041
		,attr => [{atk_per,12},{def_per,8},{hp_max_per,13},{speed_per,9}]
		,lev => [{3,1}]
	};
get_unit({5,N}) when N >= 100 andalso N =< 199 -> 	#{
		pos => 5
		,min => 100
		,max => 199
		,unit_id => 81042
		,attr => [{atk_per,13},{def_per,5},{hp_max_per,13},{speed_per,4}]
		,lev => [{3,1}]
	};
get_unit({5,N}) when N >= 200 andalso N =< 299 -> 	#{
		pos => 5
		,min => 200
		,max => 299
		,unit_id => 81043
		,attr => [{atk_per,9},{def_per,4},{hp_max_per,11},{speed_per,3}]
		,lev => [{3,1}]
	};
get_unit({5,N}) when N >= 300 andalso N =< 399 -> 	#{
		pos => 5
		,min => 300
		,max => 399
		,unit_id => 81044
		,attr => [{atk_per,6},{def_per,3},{hp_max_per,6},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({5,N}) when N >= 400 andalso N =< 499 -> 	#{
		pos => 5
		,min => 400
		,max => 499
		,unit_id => 81045
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,4},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({5,N}) when N >= 500 andalso N =< 799 -> 	#{
		pos => 5
		,min => 500
		,max => 799
		,unit_id => 81046
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,2},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({5,N}) when N >= 800 andalso N =< 999 -> 	#{
		pos => 5
		,min => 800
		,max => 999
		,unit_id => 81047
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,3},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({5,N}) when N >= 1000 andalso N =< 1599 -> 	#{
		pos => 5
		,min => 1000
		,max => 1599
		,unit_id => 81048
		,attr => [{atk_per,1},{def_per,1},{hp_max_per,1},{speed_per,0}]
		,lev => [{2,1}]
	};
get_unit({6,N}) when N >= 0 andalso N =< 99 -> 	#{
		pos => 6
		,min => 0
		,max => 99
		,unit_id => 81051
		,attr => [{atk_per,12},{def_per,8},{hp_max_per,13},{speed_per,9}]
		,lev => [{3,1}]
	};
get_unit({6,N}) when N >= 100 andalso N =< 199 -> 	#{
		pos => 6
		,min => 100
		,max => 199
		,unit_id => 81052
		,attr => [{atk_per,13},{def_per,5},{hp_max_per,13},{speed_per,4}]
		,lev => [{3,1}]
	};
get_unit({6,N}) when N >= 200 andalso N =< 299 -> 	#{
		pos => 6
		,min => 200
		,max => 299
		,unit_id => 81053
		,attr => [{atk_per,9},{def_per,4},{hp_max_per,11},{speed_per,3}]
		,lev => [{3,1}]
	};
get_unit({6,N}) when N >= 300 andalso N =< 399 -> 	#{
		pos => 6
		,min => 300
		,max => 399
		,unit_id => 81054
		,attr => [{atk_per,6},{def_per,3},{hp_max_per,6},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({6,N}) when N >= 400 andalso N =< 499 -> 	#{
		pos => 6
		,min => 400
		,max => 499
		,unit_id => 81055
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,4},{speed_per,2}]
		,lev => [{3,1}]
	};
get_unit({6,N}) when N >= 500 andalso N =< 799 -> 	#{
		pos => 6
		,min => 500
		,max => 799
		,unit_id => 81056
		,attr => [{atk_per,2},{def_per,2},{hp_max_per,2},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({6,N}) when N >= 800 andalso N =< 999 -> 	#{
		pos => 6
		,min => 800
		,max => 999
		,unit_id => 81057
		,attr => [{atk_per,3},{def_per,2},{hp_max_per,3},{speed_per,1}]
		,lev => [{2,1}]
	};
get_unit({6,N}) when N >= 1000 andalso N =< 1599 -> 	#{
		pos => 6
		,min => 1000
		,max => 1599
		,unit_id => 81058
		,attr => [{atk_per,1},{def_per,1},{hp_max_per,1},{speed_per,0}]
		,lev => [{2,1}]
	};
get_unit(_Info)-> ?ERR("get_unit_data_not_exist===>~w", [_Info]), undefined.