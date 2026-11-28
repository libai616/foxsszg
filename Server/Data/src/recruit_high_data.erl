%%----------------------------------------------------
%% 此文件由数据工具生成 recruit_high_data.xml
%% 高级伙伴招募数据
%%----------------------------------------------------
-module(recruit_high_data).
-export([
	get_const/1,
	dun_list/0,
	get_group/1,
	group_list/0,
	rand_class/1,
	rand_type/1,
	is_best/1,
	group_items/1,
	group_must/1,
	must_type/1,
	rand_convert_class/1,
	convert_group_items/1
]).
-include("common.hrl").

get_const(common_limit) -> 20; %% ?T("开启等级")
get_const(hero_change4) -> [{14002,20}]; %% ?T("4星英雄置换消耗")
get_const(hero_change5) -> [{14002,100}]; %% ?T("5星英雄置换消耗")
get_const(hero_change) -> [1,2,3]; %% ?T("英雄转换类型")
get_const(game_rule1) -> 1; %% ?T("规则说明：\n1.每个先知水晶可从对应属性的先知卡牌中召唤1次英雄\n2.召唤有概率获得橙色或紫色品质的英雄整卡和碎片\n3.每次召唤必定获得1个先知结晶，先知结晶可在先知商店中兑换指定5星英雄　\n4.每次先知召唤必定获得50个星命卡牌，消耗一定数量的星命卡牌可以在星象占卜中召唤指定系别的五星随机英雄")
get_const(game_rule2) -> 2; %% ?T("1.消耗先知精华，可将除光明和黑暗以外阵营的4、5星英雄进行转换\n2.每次只能将英雄转化为同系的其他英雄\n3.新生的英雄将继承原有英雄的所有属性")
get_const(recruit_vip) -> 5; %% ?T("需要VIP5才能")
get_const(nature_score) -> 1000; %% ?T("水火风所需积分")
get_const(light_dark_score) -> 2000; %% ?T("光暗召唤所需积分")
get_const(_)->undefined.

dun_list()->[	#{
		group_id => 50000
		,draw_list => [1]
	}, 	#{
		group_id => 40000
		,draw_list => [1]
	}, 	#{
		group_id => 30000
		,draw_list => [1]
	}, 	#{
		group_id => 20000
		,draw_list => [1]
	}, 	#{
		group_id => 10000
		,draw_list => [1]
	}, 	#{
		group_id => 4000
		,draw_list => [1]
	}, 	#{
		group_id => 3000
		,draw_list => [1]
	}, 	#{
		group_id => 2000
		,draw_list => [1]
	}, 	#{
		group_id => 1000
		,draw_list => [1]
	}].

get_group(1000) -> 
	#{
		group_id => 1000
		,name => ?T("水")
		,draw_list => [1]
		,item_once => [{14001,1}]
		,exchange_once_gain => [{24,1},{14002,30},{39,50}]
		,must_n => 10
	};
get_group(2000) -> 
	#{
		group_id => 2000
		,name => ?T("火")
		,draw_list => [1]
		,item_once => [{14001,1}]
		,exchange_once_gain => [{24,1},{14002,30},{39,50}]
		,must_n => 10
	};
get_group(3000) -> 
	#{
		group_id => 3000
		,name => ?T("风")
		,draw_list => [1]
		,item_once => [{14001,1}]
		,exchange_once_gain => [{24,1},{14002,30},{39,50}]
		,must_n => 10
	};
get_group(4000) -> 
	#{
		group_id => 4000
		,name => ?T("光暗")
		,draw_list => [1]
		,item_once => [{14001,1}]
		,exchange_once_gain => [{24,1},{14002,30},{39,50}]
		,must_n => 20
	};
get_group(10000) -> 
	#{
		group_id => 10000
		,name => ?T("水")
		,draw_list => [1]
		,item_once => [{39,1000}]
		,must_n => 1
	};
get_group(20000) -> 
	#{
		group_id => 20000
		,name => ?T("火")
		,draw_list => [1]
		,item_once => [{39,1000}]
		,must_n => 1
	};
get_group(30000) -> 
	#{
		group_id => 30000
		,name => ?T("风")
		,draw_list => [1]
		,item_once => [{39,1000}]
		,must_n => 1
	};
get_group(40000) -> 
	#{
		group_id => 40000
		,name => ?T("光")
		,draw_list => [1]
		,item_once => [{39,2000}]
		,must_n => 1
	};
get_group(50000) -> 
	#{
		group_id => 50000
		,name => ?T("暗")
		,draw_list => [1]
		,item_once => [{39,2000}]
		,must_n => 1
	};
get_group(_Info)-> ?ERR("get_group_data_not_exist===>~w", [_Info]), undefined.

group_list()->[1000, 2000, 3000, 4000, 10000, 20000, 30000, 40000, 50000].

rand_class(50000) ->   [{50001, 1, 0, 900, 0}, {50002, 1, 0, 100, 0}];
rand_class(40000) ->   [{40001, 1, 0, 900, 0}, {40002, 1, 0, 100, 0}];
rand_class(30000) ->   [{30001, 1, 0, 900, 0}, {30002, 1, 0, 100, 0}];
rand_class(20000) ->   [{20001, 1, 0, 900, 0}, {20002, 1, 0, 100, 0}];
rand_class(10000) ->   [{10001, 1, 0, 900, 0}, {10002, 1, 0, 100, 0}];
rand_class(4000) ->   [{4001, 1, 400, 0, 0}, {4002, 1, 450, 0, 0}, {4003, 1, 82, 0, 0}, {4004, 1, 68, 1000, 3}];
rand_class(3000) ->   [{3001, 1, 0, 0, 0}, {3002, 1, 850, 0, 0}, {3003, 1, 0, 0, 0}, {3004, 1, 150, 1000, 2}];
rand_class(2000) ->   [{2001, 1, 0, 0, 0}, {2002, 1, 850, 0, 0}, {2003, 1, 0, 0, 0}, {2004, 1, 150, 1000, 2}];
rand_class(1000) ->   [{1001, 1, 0, 0, 0}, {1002, 1, 850, 0, 0}, {1003, 1, 0, 0, 0}, {1004, 1, 150, 1000, 2}];
rand_class(_)->[].

rand_type(1001) -> 1;
rand_type(1002) -> 1;
rand_type(1003) -> 1;
rand_type(1004) -> 1;
rand_type(2001) -> 1;
rand_type(2002) -> 1;
rand_type(2003) -> 1;
rand_type(2004) -> 1;
rand_type(3001) -> 1;
rand_type(3002) -> 1;
rand_type(3003) -> 1;
rand_type(3004) -> 1;
rand_type(4001) -> 1;
rand_type(4002) -> 1;
rand_type(4003) -> 1;
rand_type(4004) -> 1;
rand_type(10001) -> 1;
rand_type(10002) -> 1;
rand_type(20001) -> 1;
rand_type(20002) -> 1;
rand_type(30001) -> 1;
rand_type(30002) -> 1;
rand_type(40001) -> 1;
rand_type(40002) -> 1;
rand_type(50001) -> 1;
rand_type(50002) -> 1;
rand_type(_Info)-> ?ERR("rand_type_data_not_exist===>~w", [_Info]), undefined.

is_best(1004) -> 1;
is_best(2004) -> 1;
is_best(3004) -> 1;
is_best(4004) -> 1;
is_best(10001) -> 1;
is_best(10002) -> 1;
is_best(20001) -> 1;
is_best(20002) -> 1;
is_best(30001) -> 1;
is_best(30002) -> 1;
is_best(40001) -> 1;
is_best(40002) -> 1;
is_best(50001) -> 1;
is_best(50002) -> 1;
is_best(_)->0.

group_items(50000) ->   [	#{
		id => 5000101
		,class_id => 50001
		,group_id => 50000
		,bid => 28900
		,name => ?T("5星蛇女墨莎碎片")
		,num => 50
		,weight => 335
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000105
		,class_id => 50001
		,group_id => 50000
		,bid => 28904
		,name => ?T("5星阿努比斯碎片")
		,num => 50
		,weight => 330
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000106
		,class_id => 50001
		,group_id => 50000
		,bid => 28905
		,name => ?T("5星路西法碎片")
		,num => 50
		,weight => 335
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000103
		,class_id => 50002
		,group_id => 50000
		,bid => 28902
		,name => ?T("5星亚巴顿碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000102
		,class_id => 50002
		,group_id => 50000
		,bid => 28901
		,name => ?T("5星哈迪斯碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000104
		,class_id => 50002
		,group_id => 50000
		,bid => 28903
		,name => ?T("5星黑暗之主碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000107
		,class_id => 50002
		,group_id => 50000
		,bid => 28906
		,name => ?T("5星潘多拉碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000108
		,class_id => 50002
		,group_id => 50000
		,bid => 28907
		,name => ?T("5星海拉碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000109
		,class_id => 50002
		,group_id => 50000
		,bid => 28908
		,name => ?T("5星尼德霍格碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5000110
		,class_id => 50002
		,group_id => 50000
		,bid => 28909
		,name => ?T("5星阿蒙碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(40000) ->   [	#{
		id => 4000101
		,class_id => 40001
		,group_id => 40000
		,bid => 27900
		,name => ?T("5星伊西斯碎片")
		,num => 50
		,weight => 250
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000104
		,class_id => 40001
		,group_id => 40000
		,bid => 27903
		,name => ?T("5星雷神碎片")
		,num => 50
		,weight => 250
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000105
		,class_id => 40001
		,group_id => 40000
		,bid => 27904
		,name => ?T("5星盖亚碎片")
		,num => 50
		,weight => 250
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000106
		,class_id => 40001
		,group_id => 40000
		,bid => 27905
		,name => ?T("5星艾蕾莉亚碎片")
		,num => 50
		,weight => 250
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000102
		,class_id => 40002
		,group_id => 40000
		,bid => 27901
		,name => ?T("5星宙斯碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000103
		,class_id => 40002
		,group_id => 40000
		,bid => 27902
		,name => ?T("5星赫拉碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000107
		,class_id => 40002
		,group_id => 40000
		,bid => 27906
		,name => ?T("5星神灵大祭司碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000108
		,class_id => 40002
		,group_id => 40000
		,bid => 27907
		,name => ?T("5星拉菲尔碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000109
		,class_id => 40002
		,group_id => 40000
		,bid => 27908
		,name => ?T("5星维纳斯碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4000110
		,class_id => 40002
		,group_id => 40000
		,bid => 27909
		,name => ?T("5星加百列碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(30000) ->   [	#{
		id => 3000101
		,class_id => 30001
		,group_id => 30000
		,bid => 26900
		,name => ?T("5星奥丁碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000103
		,class_id => 30001
		,group_id => 30000
		,bid => 26902
		,name => ?T("5星凯兰崔尔碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000104
		,class_id => 30001
		,group_id => 30000
		,bid => 26903
		,name => ?T("5星魅魔女王碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000105
		,class_id => 30001
		,group_id => 30000
		,bid => 26904
		,name => ?T("5星美杜莎碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000106
		,class_id => 30001
		,group_id => 30000
		,bid => 26905
		,name => ?T("5星雅典娜碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000102
		,class_id => 30002
		,group_id => 30000
		,bid => 26901
		,name => ?T("5星影刹碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000107
		,class_id => 30002
		,group_id => 30000
		,bid => 26906
		,name => ?T("5星潘碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000108
		,class_id => 30002
		,group_id => 30000
		,bid => 26907
		,name => ?T("5星斯芬克斯碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000109
		,class_id => 30002
		,group_id => 30000
		,bid => 26908
		,name => ?T("5星芬尼尔碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000110
		,class_id => 30002
		,group_id => 30000
		,bid => 26909
		,name => ?T("5星拉塔托斯克碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000111
		,class_id => 30002
		,group_id => 30000
		,bid => 26910
		,name => ?T("5星辛西娅碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3000112
		,class_id => 30002
		,group_id => 30000
		,bid => 26911
		,name => ?T("5星塞莎特碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(20000) ->   [	#{
		id => 2000101
		,class_id => 20001
		,group_id => 20000
		,bid => 25900
		,name => ?T("5星炽天使碎片")
		,num => 50
		,weight => 160
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000102
		,class_id => 20001
		,group_id => 20000
		,bid => 25901
		,name => ?T("5星炎魔之王碎片")
		,num => 50
		,weight => 160
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000103
		,class_id => 20001
		,group_id => 20000
		,bid => 25902
		,name => ?T("5星剑豪卡赞碎片")
		,num => 50
		,weight => 220
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000104
		,class_id => 20001
		,group_id => 20000
		,bid => 25903
		,name => ?T("5星菲尼克斯碎片")
		,num => 50
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000105
		,class_id => 20001
		,group_id => 20000
		,bid => 25904
		,name => ?T("5星阿波罗碎片")
		,num => 50
		,weight => 190
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000106
		,class_id => 20001
		,group_id => 20000
		,bid => 25905
		,name => ?T("5星吸血伯爵碎片")
		,num => 50
		,weight => 220
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000107
		,class_id => 20002
		,group_id => 20000
		,bid => 25906
		,name => ?T("5星普罗米修斯碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000108
		,class_id => 20002
		,group_id => 20000
		,bid => 25907
		,name => ?T("5星瓦尔基里碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000109
		,class_id => 20002
		,group_id => 20000
		,bid => 25908
		,name => ?T("5星洛基碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000110
		,class_id => 20002
		,group_id => 20000
		,bid => 25909
		,name => ?T("5星哪吒碎片")
		,num => 50
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000111
		,class_id => 20002
		,group_id => 20000
		,bid => 25910
		,name => ?T("5星海姆达尔碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2000112
		,class_id => 20002
		,group_id => 20000
		,bid => 25911
		,name => ?T("5星阿奇丽碎片")
		,num => 50
		,weight => 5
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(10000) ->   [	#{
		id => 1000101
		,class_id => 10001
		,group_id => 10000
		,bid => 24900
		,name => ?T("5星娜迦公主碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000103
		,class_id => 10001
		,group_id => 10000
		,bid => 24902
		,name => ?T("5星冰霜巨龙碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000106
		,class_id => 10001
		,group_id => 10000
		,bid => 24905
		,name => ?T("5星派西斯碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000107
		,class_id => 10001
		,group_id => 10000
		,bid => 24906
		,name => ?T("5星少年梅林碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000108
		,class_id => 10001
		,group_id => 10000
		,bid => 24907
		,name => ?T("5星海宁芙碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000109
		,class_id => 10001
		,group_id => 10000
		,bid => 24908
		,name => ?T("5星阿瑞斯碎片")
		,num => 50
		,weight => 200
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000104
		,class_id => 10002
		,group_id => 10000
		,bid => 24903
		,name => ?T("5星泰坦碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000105
		,class_id => 10002
		,group_id => 10000
		,bid => 24904
		,name => ?T("5星波塞冬碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000102
		,class_id => 10002
		,group_id => 10000
		,bid => 24901
		,name => ?T("5星冰雪女王碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000110
		,class_id => 10002
		,group_id => 10000
		,bid => 24909
		,name => ?T("5星耶梦加得碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000111
		,class_id => 10002
		,group_id => 10000
		,bid => 24910
		,name => ?T("5星酒神碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 1000112
		,class_id => 10002
		,group_id => 10000
		,bid => 24911
		,name => ?T("5星利维坦碎片")
		,num => 50
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(4000) ->   [	#{
		id => 300
		,class_id => 4001
		,group_id => 4000
		,bid => 29404
		,name => ?T("光明4星英雄碎片")
		,num => 15
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 301
		,class_id => 4001
		,group_id => 4000
		,bid => 29504
		,name => ?T("黑暗4星英雄碎片")
		,num => 15
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 302
		,class_id => 4002
		,group_id => 4000
		,bid => 27800
		,name => ?T("4星光明牧师碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 303
		,class_id => 4002
		,group_id => 4000
		,bid => 27801
		,name => ?T("4星月之祭司碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 304
		,class_id => 4002
		,group_id => 4000
		,bid => 27802
		,name => ?T("4星精灵王子碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 305
		,class_id => 4002
		,group_id => 4000
		,bid => 27803
		,name => ?T("4星丘比特碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 306
		,class_id => 4002
		,group_id => 4000
		,bid => 28800
		,name => ?T("4星毒咒女巫碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 307
		,class_id => 4002
		,group_id => 4000
		,bid => 28801
		,name => ?T("4星死亡骑士碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 308
		,class_id => 4002
		,group_id => 4000
		,bid => 28802
		,name => ?T("4星阿喀琉斯碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 309
		,class_id => 4002
		,group_id => 4000
		,bid => 28803
		,name => ?T("4星黑精灵密言碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 310
		,class_id => 4003
		,group_id => 4000
		,bid => 29405
		,name => ?T("光明5星英雄碎片")
		,num => 15
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 311
		,class_id => 4003
		,group_id => 4000
		,bid => 29505
		,name => ?T("黑暗5星英雄碎片")
		,num => 15
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 312
		,class_id => 4004
		,group_id => 4000
		,bid => 27900
		,name => ?T("5星伊西斯碎片")
		,num => 50
		,weight => 250
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 313
		,class_id => 4004
		,group_id => 4000
		,bid => 27901
		,name => ?T("5星宙斯碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 314
		,class_id => 4004
		,group_id => 4000
		,bid => 27902
		,name => ?T("5星赫拉碎片")
		,num => 50
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 315
		,class_id => 4004
		,group_id => 4000
		,bid => 27903
		,name => ?T("5星雷神碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 316
		,class_id => 4004
		,group_id => 4000
		,bid => 27904
		,name => ?T("5星盖亚碎片")
		,num => 50
		,weight => 250
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 317
		,class_id => 4004
		,group_id => 4000
		,bid => 27905
		,name => ?T("5星艾蕾莉亚碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 318
		,class_id => 4004
		,group_id => 4000
		,bid => 27906
		,name => ?T("5星神灵大祭司碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 319
		,class_id => 4004
		,group_id => 4000
		,bid => 27907
		,name => ?T("5星拉菲尔碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 320
		,class_id => 4004
		,group_id => 4000
		,bid => 27908
		,name => ?T("5星维纳斯碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 321
		,class_id => 4004
		,group_id => 4000
		,bid => 27909
		,name => ?T("5星加百列碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 350
		,class_id => 4004
		,group_id => 4000
		,bid => 28900
		,name => ?T("5星蛇女墨莎碎片")
		,num => 50
		,weight => 275
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 351
		,class_id => 4004
		,group_id => 4000
		,bid => 28901
		,name => ?T("5星哈迪斯碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 352
		,class_id => 4004
		,group_id => 4000
		,bid => 28902
		,name => ?T("5星亚巴顿碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 353
		,class_id => 4004
		,group_id => 4000
		,bid => 28903
		,name => ?T("5星黑暗之主碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 354
		,class_id => 4004
		,group_id => 4000
		,bid => 28904
		,name => ?T("5星阿努比斯碎片")
		,num => 50
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 355
		,class_id => 4004
		,group_id => 4000
		,bid => 28905
		,name => ?T("5星路西法碎片")
		,num => 50
		,weight => 275
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 356
		,class_id => 4004
		,group_id => 4000
		,bid => 28906
		,name => ?T("5星潘多拉碎片")
		,num => 50
		,weight => 55
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 357
		,class_id => 4004
		,group_id => 4000
		,bid => 28907
		,name => ?T("5星海拉碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 358
		,class_id => 4004
		,group_id => 4000
		,bid => 28908
		,name => ?T("5星尼德霍格碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 359
		,class_id => 4004
		,group_id => 4000
		,bid => 28909
		,name => ?T("5星阿蒙碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 700
		,class_id => 4005
		,group_id => 4000
		,bid => 27800
		,name => ?T("4星光明牧师碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 701
		,class_id => 4005
		,group_id => 4000
		,bid => 27801
		,name => ?T("4星月之祭司碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 702
		,class_id => 4005
		,group_id => 4000
		,bid => 27802
		,name => ?T("4星精灵王子碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 703
		,class_id => 4005
		,group_id => 4000
		,bid => 27803
		,name => ?T("4星丘比特碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 704
		,class_id => 4005
		,group_id => 4000
		,bid => 28800
		,name => ?T("4星毒咒女巫碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 705
		,class_id => 4005
		,group_id => 4000
		,bid => 28801
		,name => ?T("4星死亡骑士碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 706
		,class_id => 4005
		,group_id => 4000
		,bid => 28802
		,name => ?T("4星阿喀琉斯碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 707
		,class_id => 4005
		,group_id => 4000
		,bid => 28803
		,name => ?T("4星黑精灵密言碎片")
		,num => 30
		,weight => 40
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 708
		,class_id => 4005
		,group_id => 4000
		,bid => 29405
		,name => ?T("光明5星英雄碎片")
		,num => 15
		,weight => 39
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 709
		,class_id => 4005
		,group_id => 4000
		,bid => 29505
		,name => ?T("黑暗5星英雄碎片")
		,num => 15
		,weight => 39
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 710
		,class_id => 4005
		,group_id => 4000
		,bid => 27900
		,name => ?T("5星伊西斯碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 711
		,class_id => 4005
		,group_id => 4000
		,bid => 27901
		,name => ?T("5星宙斯碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 712
		,class_id => 4005
		,group_id => 4000
		,bid => 27902
		,name => ?T("5星赫拉碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 713
		,class_id => 4005
		,group_id => 4000
		,bid => 27903
		,name => ?T("5星雷神碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 714
		,class_id => 4005
		,group_id => 4000
		,bid => 27904
		,name => ?T("5星盖亚碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 715
		,class_id => 4005
		,group_id => 4000
		,bid => 27905
		,name => ?T("5星艾蕾莉亚碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 716
		,class_id => 4005
		,group_id => 4000
		,bid => 27906
		,name => ?T("5星神灵大祭司碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 717
		,class_id => 4005
		,group_id => 4000
		,bid => 28900
		,name => ?T("5星蛇女墨莎碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 718
		,class_id => 4005
		,group_id => 4000
		,bid => 28901
		,name => ?T("5星哈迪斯碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 719
		,class_id => 4005
		,group_id => 4000
		,bid => 28902
		,name => ?T("5星亚巴顿碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 720
		,class_id => 4005
		,group_id => 4000
		,bid => 28903
		,name => ?T("5星黑暗之主碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 721
		,class_id => 4005
		,group_id => 4000
		,bid => 28904
		,name => ?T("5星阿努比斯碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 722
		,class_id => 4005
		,group_id => 4000
		,bid => 28905
		,name => ?T("5星路西法碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 723
		,class_id => 4005
		,group_id => 4000
		,bid => 28906
		,name => ?T("5星潘多拉碎片")
		,num => 50
		,weight => 43
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 950
		,class_id => 4006
		,group_id => 4000
		,bid => 27900
		,name => ?T("5星伊西斯碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 951
		,class_id => 4006
		,group_id => 4000
		,bid => 27901
		,name => ?T("5星宙斯碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 952
		,class_id => 4006
		,group_id => 4000
		,bid => 27902
		,name => ?T("5星赫拉碎片")
		,num => 50
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 953
		,class_id => 4006
		,group_id => 4000
		,bid => 27903
		,name => ?T("5星雷神碎片")
		,num => 50
		,weight => 60
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 954
		,class_id => 4006
		,group_id => 4000
		,bid => 27904
		,name => ?T("5星盖亚碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 955
		,class_id => 4006
		,group_id => 4000
		,bid => 27905
		,name => ?T("5星艾蕾莉亚碎片")
		,num => 50
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 956
		,class_id => 4006
		,group_id => 4000
		,bid => 27906
		,name => ?T("5星神灵大祭司碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 957
		,class_id => 4006
		,group_id => 4000
		,bid => 28900
		,name => ?T("5星蛇女墨莎碎片")
		,num => 50
		,weight => 180
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 958
		,class_id => 4006
		,group_id => 4000
		,bid => 28901
		,name => ?T("5星哈迪斯碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 959
		,class_id => 4006
		,group_id => 4000
		,bid => 28902
		,name => ?T("5星亚巴顿碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 960
		,class_id => 4006
		,group_id => 4000
		,bid => 28903
		,name => ?T("5星黑暗之主碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 961
		,class_id => 4006
		,group_id => 4000
		,bid => 28904
		,name => ?T("5星阿努比斯碎片")
		,num => 50
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 962
		,class_id => 4006
		,group_id => 4000
		,bid => 28905
		,name => ?T("5星路西法碎片")
		,num => 50
		,weight => 180
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 963
		,class_id => 4006
		,group_id => 4000
		,bid => 28906
		,name => ?T("5星潘多拉碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(3000) ->   [	#{
		id => 200
		,class_id => 3001
		,group_id => 3000
		,bid => 29304
		,name => ?T("自然4星英雄碎片")
		,num => 15
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 201
		,class_id => 3002
		,group_id => 3000
		,bid => 26800
		,name => ?T("4星吟游诗人碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 202
		,class_id => 3002
		,group_id => 3000
		,bid => 26801
		,name => ?T("4星亡灵收割者碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 203
		,class_id => 3002
		,group_id => 3000
		,bid => 26802
		,name => ?T("4星圣锤提尔碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 204
		,class_id => 3002
		,group_id => 3000
		,bid => 26803
		,name => ?T("4星甘道夫碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 205
		,class_id => 3002
		,group_id => 3000
		,bid => 26804
		,name => ?T("4星德鲁伊碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 206
		,class_id => 3003
		,group_id => 3000
		,bid => 29305
		,name => ?T("自然5星英雄碎片")
		,num => 15
		,weight => 120
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 207
		,class_id => 3003
		,group_id => 3000
		,bid => 29305
		,name => ?T("自然5星英雄碎片")
		,num => 20
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 208
		,class_id => 3003
		,group_id => 3000
		,bid => 29305
		,name => ?T("自然5星英雄碎片")
		,num => 25
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 209
		,class_id => 3004
		,group_id => 3000
		,bid => 26900
		,name => ?T("5星奥丁碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 210
		,class_id => 3004
		,group_id => 3000
		,bid => 26901
		,name => ?T("5星影刹碎片")
		,num => 50
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 211
		,class_id => 3004
		,group_id => 3000
		,bid => 26902
		,name => ?T("5星凯兰崔尔碎片")
		,num => 50
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 212
		,class_id => 3004
		,group_id => 3000
		,bid => 26903
		,name => ?T("5星魅魔女王碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 213
		,class_id => 3004
		,group_id => 3000
		,bid => 26904
		,name => ?T("5星美杜莎碎片")
		,num => 50
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 214
		,class_id => 3004
		,group_id => 3000
		,bid => 26905
		,name => ?T("5星雅典娜碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 215
		,class_id => 3004
		,group_id => 3000
		,bid => 26906
		,name => ?T("5星潘碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 216
		,class_id => 3004
		,group_id => 3000
		,bid => 26907
		,name => ?T("5星斯芬克斯碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 217
		,class_id => 3004
		,group_id => 3000
		,bid => 26908
		,name => ?T("5星芬尼尔碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 218
		,class_id => 3004
		,group_id => 3000
		,bid => 26909
		,name => ?T("5星拉塔托斯克碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 219
		,class_id => 3004
		,group_id => 3000
		,bid => 26910
		,name => ?T("5星辛西娅碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 220
		,class_id => 3004
		,group_id => 3000
		,bid => 26911
		,name => ?T("5星塞莎特碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 600
		,class_id => 3005
		,group_id => 3000
		,bid => 26800
		,name => ?T("4星吟游诗人碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 601
		,class_id => 3005
		,group_id => 3000
		,bid => 26801
		,name => ?T("4星亡灵收割者碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 602
		,class_id => 3005
		,group_id => 3000
		,bid => 26802
		,name => ?T("4星圣锤提尔碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 603
		,class_id => 3005
		,group_id => 3000
		,bid => 26803
		,name => ?T("4星甘道夫碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 604
		,class_id => 3005
		,group_id => 3000
		,bid => 26804
		,name => ?T("4星德鲁伊碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 605
		,class_id => 3005
		,group_id => 3000
		,bid => 29305
		,name => ?T("自然5星英雄碎片")
		,num => 25
		,weight => 0
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 606
		,class_id => 3005
		,group_id => 3000
		,bid => 26900
		,name => ?T("5星奥丁碎片")
		,num => 50
		,weight => 70
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 607
		,class_id => 3005
		,group_id => 3000
		,bid => 26901
		,name => ?T("5星影刹碎片")
		,num => 50
		,weight => 70
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 608
		,class_id => 3005
		,group_id => 3000
		,bid => 26902
		,name => ?T("5星凯兰崔尔碎片")
		,num => 50
		,weight => 70
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 609
		,class_id => 3005
		,group_id => 3000
		,bid => 26903
		,name => ?T("5星魅魔女王碎片")
		,num => 50
		,weight => 70
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 610
		,class_id => 3005
		,group_id => 3000
		,bid => 26904
		,name => ?T("5星美杜莎碎片")
		,num => 50
		,weight => 70
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 611
		,class_id => 3005
		,group_id => 3000
		,bid => 26905
		,name => ?T("5星雅典娜碎片")
		,num => 50
		,weight => 70
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 612
		,class_id => 3005
		,group_id => 3000
		,bid => 26906
		,name => ?T("5星潘碎片")
		,num => 50
		,weight => 36
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 613
		,class_id => 3005
		,group_id => 3000
		,bid => 26907
		,name => ?T("5星斯芬克斯碎片")
		,num => 50
		,weight => 36
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 614
		,class_id => 3005
		,group_id => 3000
		,bid => 26908
		,name => ?T("芬尼尔碎片")
		,num => 50
		,weight => 36
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 615
		,class_id => 3005
		,group_id => 3000
		,bid => 26909
		,name => ?T("5星拉塔托斯克碎片")
		,num => 50
		,weight => 36
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 616
		,class_id => 3005
		,group_id => 3000
		,bid => 26910
		,name => ?T("5星辛西娅碎片")
		,num => 50
		,weight => 36
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 900
		,class_id => 3006
		,group_id => 3000
		,bid => 26900
		,name => ?T("5星奥丁碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 901
		,class_id => 3006
		,group_id => 3000
		,bid => 26901
		,name => ?T("5星影刹碎片")
		,num => 50
		,weight => 125
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 902
		,class_id => 3006
		,group_id => 3000
		,bid => 26902
		,name => ?T("5星凯兰崔尔碎片")
		,num => 50
		,weight => 225
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 903
		,class_id => 3006
		,group_id => 3000
		,bid => 26903
		,name => ?T("5星魅魔女王碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 904
		,class_id => 3006
		,group_id => 3000
		,bid => 26904
		,name => ?T("5星美杜莎碎片")
		,num => 50
		,weight => 225
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 905
		,class_id => 3006
		,group_id => 3000
		,bid => 26905
		,name => ?T("5星雅典娜碎片")
		,num => 50
		,weight => 125
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 906
		,class_id => 3006
		,group_id => 3000
		,bid => 26906
		,name => ?T("5星潘碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 907
		,class_id => 3006
		,group_id => 3000
		,bid => 26907
		,name => ?T("5星斯芬克斯碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(2000) ->   [	#{
		id => 100
		,class_id => 2001
		,group_id => 2000
		,bid => 29204
		,name => ?T("火系4星英雄碎片")
		,num => 15
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 101
		,class_id => 2002
		,group_id => 2000
		,bid => 25800
		,name => ?T("4星火枪艾克碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 102
		,class_id => 2002
		,group_id => 2000
		,bid => 25801
		,name => ?T("4星凯瑟琳碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 103
		,class_id => 2002
		,group_id => 2000
		,bid => 25802
		,name => ?T("4星阿伽门农碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 104
		,class_id => 2002
		,group_id => 2000
		,bid => 25803
		,name => ?T("4星雷诺蛮锤碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 105
		,class_id => 2002
		,group_id => 2000
		,bid => 25804
		,name => ?T("4星翼女碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 106
		,class_id => 2003
		,group_id => 2000
		,bid => 29205
		,name => ?T("火系5星英雄碎片")
		,num => 15
		,weight => 120
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 107
		,class_id => 2003
		,group_id => 2000
		,bid => 29205
		,name => ?T("火系5星英雄碎片")
		,num => 20
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 108
		,class_id => 2003
		,group_id => 2000
		,bid => 29205
		,name => ?T("火系5星英雄碎片")
		,num => 25
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 109
		,class_id => 2004
		,group_id => 2000
		,bid => 25900
		,name => ?T("5星炽天使碎片")
		,num => 50
		,weight => 120
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 110
		,class_id => 2004
		,group_id => 2000
		,bid => 25901
		,name => ?T("5星炎魔之王碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 111
		,class_id => 2004
		,group_id => 2000
		,bid => 25902
		,name => ?T("5星剑豪卡赞碎片")
		,num => 50
		,weight => 220
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 112
		,class_id => 2004
		,group_id => 2000
		,bid => 25903
		,name => ?T("5星菲尼克斯碎片")
		,num => 50
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 113
		,class_id => 2004
		,group_id => 2000
		,bid => 25904
		,name => ?T("5星阿波罗碎片")
		,num => 50
		,weight => 190
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 114
		,class_id => 2004
		,group_id => 2000
		,bid => 25905
		,name => ?T("5星吸血伯爵碎片")
		,num => 50
		,weight => 220
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 115
		,class_id => 2004
		,group_id => 2000
		,bid => 25906
		,name => ?T("5星普罗米修斯碎片")
		,num => 50
		,weight => 17
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 116
		,class_id => 2004
		,group_id => 2000
		,bid => 25907
		,name => ?T("5星瓦尔基里碎片")
		,num => 50
		,weight => 17
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 117
		,class_id => 2004
		,group_id => 2000
		,bid => 25908
		,name => ?T("5星洛基碎片")
		,num => 50
		,weight => 17
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 118
		,class_id => 2004
		,group_id => 2000
		,bid => 25909
		,name => ?T("5星哪吒碎片")
		,num => 50
		,weight => 17
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 119
		,class_id => 2004
		,group_id => 2000
		,bid => 25910
		,name => ?T("5星海姆达尔碎片")
		,num => 50
		,weight => 16
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 120
		,class_id => 2004
		,group_id => 2000
		,bid => 25911
		,name => ?T("5星阿奇丽碎片")
		,num => 50
		,weight => 5
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 500
		,class_id => 2005
		,group_id => 2000
		,bid => 25800
		,name => ?T("4星火枪艾克碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 501
		,class_id => 2005
		,group_id => 2000
		,bid => 25801
		,name => ?T("4星凯瑟琳碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 502
		,class_id => 2005
		,group_id => 2000
		,bid => 25802
		,name => ?T("4星阿伽门农碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 503
		,class_id => 2005
		,group_id => 2000
		,bid => 25803
		,name => ?T("4星雷诺蛮锤碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 504
		,class_id => 2005
		,group_id => 2000
		,bid => 25804
		,name => ?T("4星翼女碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 505
		,class_id => 2005
		,group_id => 2000
		,bid => 29205
		,name => ?T("火系5星英雄碎片")
		,num => 25
		,weight => 0
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 506
		,class_id => 2005
		,group_id => 2000
		,bid => 25900
		,name => ?T("5星炽天使碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 507
		,class_id => 2005
		,group_id => 2000
		,bid => 25901
		,name => ?T("5星炎魔之王碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 508
		,class_id => 2005
		,group_id => 2000
		,bid => 25902
		,name => ?T("5星剑豪卡赞碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 509
		,class_id => 2005
		,group_id => 2000
		,bid => 25903
		,name => ?T("5星菲尼克斯碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 510
		,class_id => 2005
		,group_id => 2000
		,bid => 25904
		,name => ?T("5星阿波罗碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 511
		,class_id => 2005
		,group_id => 2000
		,bid => 25905
		,name => ?T("5星吸血伯爵碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 512
		,class_id => 2005
		,group_id => 2000
		,bid => 25906
		,name => ?T("5星普罗米修斯碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 513
		,class_id => 2005
		,group_id => 2000
		,bid => 25907
		,name => ?T("5星瓦尔基里碎片")
		,num => 50
		,weight => 75
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 850
		,class_id => 2006
		,group_id => 2000
		,bid => 25900
		,name => ?T("5星炽天使碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 851
		,class_id => 2006
		,group_id => 2000
		,bid => 25901
		,name => ?T("5星炎魔之王碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 852
		,class_id => 2006
		,group_id => 2000
		,bid => 25902
		,name => ?T("5星剑豪卡赞碎片")
		,num => 50
		,weight => 225
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 853
		,class_id => 2006
		,group_id => 2000
		,bid => 25903
		,name => ?T("5星菲尼克斯碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 854
		,class_id => 2006
		,group_id => 2000
		,bid => 25904
		,name => ?T("5星阿波罗碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 855
		,class_id => 2006
		,group_id => 2000
		,bid => 25905
		,name => ?T("5星吸血伯爵碎片")
		,num => 50
		,weight => 225
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 856
		,class_id => 2006
		,group_id => 2000
		,bid => 25906
		,name => ?T("5星普罗米修斯碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 857
		,class_id => 2006
		,group_id => 2000
		,bid => 25907
		,name => ?T("5星瓦尔基里碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(1000) ->   [	#{
		id => 1
		,class_id => 1001
		,group_id => 1000
		,bid => 29104
		,name => ?T("水系4星英雄碎片")
		,num => 15
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 2
		,class_id => 1002
		,group_id => 1000
		,bid => 24800
		,name => ?T("4星亚瑟碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 3
		,class_id => 1002
		,group_id => 1000
		,bid => 24801
		,name => ?T("4星竖琴海妖碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 4
		,class_id => 1002
		,group_id => 1000
		,bid => 24802
		,name => ?T("4星水元素碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 5
		,class_id => 1002
		,group_id => 1000
		,bid => 24803
		,name => ?T("4星冰晶女巫碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 6
		,class_id => 1002
		,group_id => 1000
		,bid => 24804
		,name => ?T("4星娜迦侍女碎片")
		,num => 30
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 7
		,class_id => 1003
		,group_id => 1000
		,bid => 29105
		,name => ?T("水系5星英雄碎片")
		,num => 15
		,weight => 120
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 8
		,class_id => 1003
		,group_id => 1000
		,bid => 29105
		,name => ?T("水系5星英雄碎片")
		,num => 20
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 9
		,class_id => 1003
		,group_id => 1000
		,bid => 29105
		,name => ?T("水系5星英雄碎片")
		,num => 25
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 10
		,class_id => 1004
		,group_id => 1000
		,bid => 24900
		,name => ?T("5星娜迦公主碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 11
		,class_id => 1004
		,group_id => 1000
		,bid => 24901
		,name => ?T("5星冰雪女王碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 12
		,class_id => 1004
		,group_id => 1000
		,bid => 24902
		,name => ?T("5星冰霜巨龙碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 13
		,class_id => 1004
		,group_id => 1000
		,bid => 24903
		,name => ?T("5星泰坦碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 14
		,class_id => 1004
		,group_id => 1000
		,bid => 24904
		,name => ?T("5星波塞冬碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 15
		,class_id => 1004
		,group_id => 1000
		,bid => 24905
		,name => ?T("5星派西斯碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 16
		,class_id => 1004
		,group_id => 1000
		,bid => 24906
		,name => ?T("5星少年梅林碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 17
		,class_id => 1004
		,group_id => 1000
		,bid => 24907
		,name => ?T("5星海宁芙碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 18
		,class_id => 1004
		,group_id => 1000
		,bid => 24908
		,name => ?T("5星阿瑞斯碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 19
		,class_id => 1004
		,group_id => 1000
		,bid => 24909
		,name => ?T("5星耶梦加得碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 20
		,class_id => 1004
		,group_id => 1000
		,bid => 24910
		,name => ?T("5星酒神碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 21
		,class_id => 1004
		,group_id => 1000
		,bid => 24911
		,name => ?T("5星利维坦碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 400
		,class_id => 1005
		,group_id => 1000
		,bid => 24800
		,name => ?T("4星亚瑟碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 401
		,class_id => 1005
		,group_id => 1000
		,bid => 24801
		,name => ?T("4星竖琴海妖碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 402
		,class_id => 1005
		,group_id => 1000
		,bid => 24802
		,name => ?T("4星水元素碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 403
		,class_id => 1005
		,group_id => 1000
		,bid => 24803
		,name => ?T("4星冰晶女巫碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 404
		,class_id => 1005
		,group_id => 1000
		,bid => 24804
		,name => ?T("4星娜迦侍女碎片")
		,num => 30
		,weight => 80
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 405
		,class_id => 1005
		,group_id => 1000
		,bid => 29105
		,name => ?T("水系5星英雄碎片")
		,num => 25
		,weight => 0
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 406
		,class_id => 1005
		,group_id => 1000
		,bid => 24900
		,name => ?T("5星娜迦公主碎片")
		,num => 50
		,weight => 54
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 407
		,class_id => 1005
		,group_id => 1000
		,bid => 24901
		,name => ?T("5星冰雪女王碎片")
		,num => 50
		,weight => 54
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 408
		,class_id => 1005
		,group_id => 1000
		,bid => 24902
		,name => ?T("5星冰霜巨龙碎片")
		,num => 50
		,weight => 55
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 409
		,class_id => 1005
		,group_id => 1000
		,bid => 24903
		,name => ?T("5星泰坦碎片")
		,num => 50
		,weight => 54
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 410
		,class_id => 1005
		,group_id => 1000
		,bid => 24904
		,name => ?T("5星波塞冬碎片")
		,num => 50
		,weight => 55
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 411
		,class_id => 1005
		,group_id => 1000
		,bid => 24905
		,name => ?T("5星派西斯碎片")
		,num => 50
		,weight => 55
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 412
		,class_id => 1005
		,group_id => 1000
		,bid => 24906
		,name => ?T("5星少年梅林碎片")
		,num => 50
		,weight => 55
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 413
		,class_id => 1005
		,group_id => 1000
		,bid => 24907
		,name => ?T("5星海宁芙碎片")
		,num => 50
		,weight => 55
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 414
		,class_id => 1005
		,group_id => 1000
		,bid => 24908
		,name => ?T("5星阿瑞斯碎片")
		,num => 50
		,weight => 55
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 415
		,class_id => 1005
		,group_id => 1000
		,bid => 24909
		,name => ?T("5星耶梦加得碎片")
		,num => 50
		,weight => 54
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 416
		,class_id => 1005
		,group_id => 1000
		,bid => 24910
		,name => ?T("5星狄俄尼索斯碎片")
		,num => 50
		,weight => 54
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 801
		,class_id => 1006
		,group_id => 1000
		,bid => 24900
		,name => ?T("5星娜迦公主碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 802
		,class_id => 1006
		,group_id => 1000
		,bid => 24901
		,name => ?T("5星冰雪女王碎片")
		,num => 50
		,weight => 20
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 803
		,class_id => 1006
		,group_id => 1000
		,bid => 24902
		,name => ?T("5星冰霜巨龙碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 804
		,class_id => 1006
		,group_id => 1000
		,bid => 24903
		,name => ?T("5星泰坦碎片")
		,num => 50
		,weight => 30
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 805
		,class_id => 1006
		,group_id => 1000
		,bid => 24904
		,name => ?T("5星波塞冬碎片")
		,num => 50
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 806
		,class_id => 1006
		,group_id => 1000
		,bid => 24905
		,name => ?T("5星派西斯碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 807
		,class_id => 1006
		,group_id => 1000
		,bid => 24906
		,name => ?T("5星少年梅林碎片")
		,num => 50
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 808
		,class_id => 1006
		,group_id => 1000
		,bid => 24907
		,name => ?T("5星海宁芙碎片")
		,num => 50
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}, 	#{
		id => 809
		,class_id => 1006
		,group_id => 1000
		,bid => 24908
		,name => ?T("5星阿瑞斯碎片")
		,num => 50
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
		,is_notice => 0
	}];
group_items(_)->[].

group_must({1000, 1}) -> 
	#{
		group_id => 1000
		,num => 1
		,class_id => 1005
		,is_all => 1
	};
group_must({2000, 1}) -> 
	#{
		group_id => 2000
		,num => 1
		,class_id => 2005
		,is_all => 1
	};
group_must({3000, 1}) -> 
	#{
		group_id => 3000
		,num => 1
		,class_id => 3005
		,is_all => 1
	};
group_must({4000, 1}) -> 
	#{
		group_id => 4000
		,num => 1
		,class_id => 4005
		,is_all => 1
	};
group_must({1000, 10}) -> 
	#{
		group_id => 1000
		,num => 10
		,class_id => 1006
		,is_all => 1
	};
group_must({2000, 10}) -> 
	#{
		group_id => 2000
		,num => 10
		,class_id => 2006
		,is_all => 1
	};
group_must({3000, 10}) -> 
	#{
		group_id => 3000
		,num => 10
		,class_id => 3006
		,is_all => 1
	};
group_must({4000, 10}) -> 
	#{
		group_id => 4000
		,num => 10
		,class_id => 4006
		,is_all => 1
	};
group_must(_)->undefined.

must_type(1) ->   [1, 10];
must_type(_)->[].

rand_convert_class({3, 5}) ->   [{310, 900}, {311, 0}];
rand_convert_class({3, 4}) ->   [{300, 900}, {301, 0}];
rand_convert_class({2, 5}) ->   [{210, 900}, {211, 0}];
rand_convert_class({2, 4}) ->   [{200, 900}, {201, 0}];
rand_convert_class({1, 5}) ->   [{110, 900}, {112, 0}];
rand_convert_class({1, 4}) ->   [{100, 900}, {101, 0}];
rand_convert_class(_)->[].

convert_group_items(310) ->   [	#{
		id => 500
		,class_id => 310
		,bid => 30501
		,name => ?T("5星风")
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 501
		,class_id => 310
		,bid => 30502
		,name => ?T("5星风")
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 502
		,class_id => 310
		,bid => 30503
		,name => ?T("5星风")
		,weight => 160
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 503
		,class_id => 310
		,bid => 30504
		,name => ?T("5星风")
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 504
		,class_id => 310
		,bid => 30505
		,name => ?T("5星风")
		,weight => 160
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 505
		,class_id => 310
		,bid => 30506
		,name => ?T("5星风")
		,weight => 150
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 506
		,class_id => 310
		,bid => 30507
		,name => ?T("5星风")
		,weight => 14
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 507
		,class_id => 310
		,bid => 30508
		,name => ?T("5星风")
		,weight => 14
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 508
		,class_id => 310
		,bid => 30509
		,name => ?T("5星风")
		,weight => 14
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 509
		,class_id => 310
		,bid => 30510
		,name => ?T("5星风")
		,weight => 14
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 510
		,class_id => 310
		,bid => 30511
		,name => ?T("5星风")
		,weight => 14
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 511
		,class_id => 310
		,bid => 30512
		,name => ?T("5星风")
		,weight => 10
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 30
	}];
convert_group_items(300) ->   [	#{
		id => 400
		,class_id => 300
		,bid => 30401
		,name => ?T("4星风")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 401
		,class_id => 300
		,bid => 30402
		,name => ?T("4星风")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 402
		,class_id => 300
		,bid => 30403
		,name => ?T("4星风")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 403
		,class_id => 300
		,bid => 30404
		,name => ?T("4星风")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 404
		,class_id => 300
		,bid => 30405
		,name => ?T("4星风")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}];
convert_group_items(210) ->   [	#{
		id => 300
		,class_id => 210
		,bid => 20501
		,name => ?T("5星火")
		,weight => 170
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 301
		,class_id => 210
		,bid => 20502
		,name => ?T("5星火")
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 302
		,class_id => 210
		,bid => 20503
		,name => ?T("5星火")
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 303
		,class_id => 210
		,bid => 20504
		,name => ?T("5星火")
		,weight => 50
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 304
		,class_id => 210
		,bid => 20505
		,name => ?T("5星火")
		,weight => 180
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 305
		,class_id => 210
		,bid => 20506
		,name => ?T("5星火")
		,weight => 175
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 306
		,class_id => 210
		,bid => 20507
		,name => ?T("5星火")
		,weight => 15
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 307
		,class_id => 210
		,bid => 20508
		,name => ?T("5星火")
		,weight => 16
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 308
		,class_id => 210
		,bid => 20509
		,name => ?T("5星火")
		,weight => 13
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 309
		,class_id => 210
		,bid => 20510
		,name => ?T("5星火")
		,weight => 13
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 310
		,class_id => 210
		,bid => 20511
		,name => ?T("5星火")
		,weight => 13
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 311
		,class_id => 210
		,bid => 20512
		,name => ?T("5星火")
		,weight => 5
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}];
convert_group_items(200) ->   [	#{
		id => 200
		,class_id => 200
		,bid => 20401
		,name => ?T("4星火")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 201
		,class_id => 200
		,bid => 20402
		,name => ?T("4星火")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 202
		,class_id => 200
		,bid => 20403
		,name => ?T("4星火")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 203
		,class_id => 200
		,bid => 20404
		,name => ?T("4星火")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 204
		,class_id => 200
		,bid => 20405
		,name => ?T("4星火")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}];
convert_group_items(110) ->   [	#{
		id => 100
		,class_id => 110
		,bid => 10501
		,name => ?T("5星水")
		,weight => 18
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 101
		,class_id => 110
		,bid => 10502
		,name => ?T("5星水")
		,weight => 16
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 102
		,class_id => 110
		,bid => 10503
		,name => ?T("5星水")
		,weight => 170
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 103
		,class_id => 110
		,bid => 10504
		,name => ?T("5星水")
		,weight => 16
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 104
		,class_id => 110
		,bid => 10505
		,name => ?T("5星水")
		,weight => 52
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 105
		,class_id => 110
		,bid => 10506
		,name => ?T("5星水")
		,weight => 170
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 106
		,class_id => 110
		,bid => 10507
		,name => ?T("5星水")
		,weight => 170
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 107
		,class_id => 110
		,bid => 10508
		,name => ?T("5星水")
		,weight => 170
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 108
		,class_id => 110
		,bid => 10509
		,name => ?T("5星水")
		,weight => 170
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 109
		,class_id => 110
		,bid => 10510
		,name => ?T("5星水")
		,weight => 16
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 110
		,class_id => 110
		,bid => 10511
		,name => ?T("5星水")
		,weight => 16
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 111
		,class_id => 110
		,bid => 10512
		,name => ?T("5星水")
		,weight => 16
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}];
convert_group_items(100) ->   [	#{
		id => 1
		,class_id => 100
		,bid => 10401
		,name => ?T("4星水")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 2
		,class_id => 100
		,bid => 10402
		,name => ?T("4星水")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 3
		,class_id => 100
		,bid => 10403
		,name => ?T("4星水")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 4
		,class_id => 100
		,bid => 10404
		,name => ?T("4星水")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}, 	#{
		id => 5
		,class_id => 100
		,bid => 10405
		,name => ?T("4星水")
		,weight => 100
		,must_not_in_m_times => 0
		,hit_must_not_after_m_times => 0
	}];
convert_group_items(_)->[].