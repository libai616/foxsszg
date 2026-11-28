%%----------------------------------------------------
%% 此文件由数据工具生成 halidom_data.xml
%% 圣物配置数据
%%----------------------------------------------------
-module(halidom_data).
-export([
	get_const/1,
	list/0,
	get/1,
	get_lev/1,
	get_step/1
]).
-include("common.hrl").

get_const(halidom_open_lev) -> 90; %% ?T("90级开启元素圣物")
get_const(water_halo) -> 8; %% ?T("水特效解锁阶数条件")
get_const(fire_halo) -> 8; %% ?T("火特效解锁阶数条件")
get_const(wind_halo) -> 8; %% ?T("风特效解锁阶数条件")
get_const(light_halo) -> 8; %% ?T("光特效解锁阶数条件")
get_const(dark_halo) -> 8; %% ?T("暗特效解锁阶数条件")
get_const(halidom_cost) -> {17001,17002,17003,17004,17005,17011,17012,17013,17014,17015,1}; %% ?T("圣物消耗物品ID汇总（客户端用）")
get_const(halidom_rule) -> 1; %% ?T("圣物共有5种系别，可使用同系4星英雄进行开启，开启后根据圣物属性提升所有同系英雄属性\n1.圣物开启后可使用金币和相应的元素结晶提升圣物等级和属性\n2.圣物每10级可进阶1次，进阶消耗相应系别英雄及元素之灵，进阶后额外提升圣物百分比属性\n3.英魂物品不可作为圣物进阶的材料")
get_const(_)->undefined.

list()->[1, 2, 3, 4, 5].

get(1) -> 
	#{
		id => 1
		,name => ?T("苍蓝之梦")
		,camp => 1
		,loss => [{1,4,1}]
		,attr_args => [{atk,1000},{hp_max,1000},{speed,1000}]
	};
get(2) -> 
	#{
		id => 2
		,name => ?T("绯红之炎")
		,camp => 2
		,loss => [{2,4,1}]
		,attr_args => [{atk,1000},{hp_max,1000},{speed,1000}]
	};
get(3) -> 
	#{
		id => 3
		,name => ?T("灵动之羽")
		,camp => 3
		,loss => [{3,4,1}]
		,attr_args => [{atk,1000},{hp_max,1000},{speed,1000}]
	};
get(4) -> 
	#{
		id => 4
		,name => ?T("辉煌圣光")
		,camp => 4
		,loss => [{4,4,1}]
		,attr_args => [{atk,1000},{hp_max,1000},{speed,1000}]
	};
get(5) -> 
	#{
		id => 5
		,name => ?T("噩梦深渊")
		,camp => 5
		,loss => [{5,4,1}]
		,attr_args => [{atk,1000},{hp_max,1000},{speed,1000}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

get_lev({1, 1}) -> 
	#{
		id => 1
		,lev => 1
		,loss => [{17001,5},{1,50000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,968},{atk,73}]
	};
get_lev({1, 2}) -> 
	#{
		id => 1
		,lev => 2
		,loss => [{17001,6},{1,80000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,1936},{atk,146}]
	};
get_lev({1, 3}) -> 
	#{
		id => 1
		,lev => 3
		,loss => [{17001,7},{1,110000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,2904},{atk,219}]
	};
get_lev({1, 4}) -> 
	#{
		id => 1
		,lev => 4
		,loss => [{17001,8},{1,140000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,3872},{atk,293}]
	};
get_lev({1, 5}) -> 
	#{
		id => 1
		,lev => 5
		,loss => [{17001,9},{1,170000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,4840},{atk,366}]
	};
get_lev({1, 6}) -> 
	#{
		id => 1
		,lev => 6
		,loss => [{17001,10},{1,200000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,5808},{atk,439}]
	};
get_lev({1, 7}) -> 
	#{
		id => 1
		,lev => 7
		,loss => [{17001,12},{1,230000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,6776},{atk,513}]
	};
get_lev({1, 8}) -> 
	#{
		id => 1
		,lev => 8
		,loss => [{17001,14},{1,260000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,7744},{atk,586}]
	};
get_lev({1, 9}) -> 
	#{
		id => 1
		,lev => 9
		,loss => [{17001,16},{1,290000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,8712},{atk,659}]
	};
get_lev({1, 10}) -> 
	#{
		id => 1
		,lev => 10
		,loss => [{17001,18},{1,320000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,9680},{atk,733}]
	};
get_lev({1, 11}) -> 
	#{
		id => 1
		,lev => 11
		,loss => [{17001,20},{1,350000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,10648},{atk,806}]
	};
get_lev({1, 12}) -> 
	#{
		id => 1
		,lev => 12
		,loss => [{17001,22},{1,380000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,12100},{atk,916}]
	};
get_lev({1, 13}) -> 
	#{
		id => 1
		,lev => 13
		,loss => [{17001,24},{1,410000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,13552},{atk,1026}]
	};
get_lev({1, 14}) -> 
	#{
		id => 1
		,lev => 14
		,loss => [{17001,26},{1,440000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,15005},{atk,1136}]
	};
get_lev({1, 15}) -> 
	#{
		id => 1
		,lev => 15
		,loss => [{17001,28},{1,470000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,16457},{atk,1246}]
	};
get_lev({1, 16}) -> 
	#{
		id => 1
		,lev => 16
		,loss => [{17001,30},{1,500000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,17909},{atk,1356}]
	};
get_lev({1, 17}) -> 
	#{
		id => 1
		,lev => 17
		,loss => [{17001,32},{1,530000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,19361},{atk,1466}]
	};
get_lev({1, 18}) -> 
	#{
		id => 1
		,lev => 18
		,loss => [{17001,34},{1,560000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,20813},{atk,1576}]
	};
get_lev({1, 19}) -> 
	#{
		id => 1
		,lev => 19
		,loss => [{17001,36},{1,590000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,22265},{atk,1686}]
	};
get_lev({1, 20}) -> 
	#{
		id => 1
		,lev => 20
		,loss => [{17001,38},{1,620000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,23717},{atk,1796}]
	};
get_lev({1, 21}) -> 
	#{
		id => 1
		,lev => 21
		,loss => [{17001,40},{1,650000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,25169},{atk,1906}]
	};
get_lev({1, 22}) -> 
	#{
		id => 1
		,lev => 22
		,loss => [{17001,42},{1,680000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,27105},{atk,2052}]
	};
get_lev({1, 23}) -> 
	#{
		id => 1
		,lev => 23
		,loss => [{17001,44},{1,710000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,29042},{atk,2199}]
	};
get_lev({1, 24}) -> 
	#{
		id => 1
		,lev => 24
		,loss => [{17001,46},{1,740000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,30978},{atk,2345}]
	};
get_lev({1, 25}) -> 
	#{
		id => 1
		,lev => 25
		,loss => [{17001,48},{1,770000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,32914},{atk,2492}]
	};
get_lev({1, 26}) -> 
	#{
		id => 1
		,lev => 26
		,loss => [{17001,50},{1,800000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,34850},{atk,2639}]
	};
get_lev({1, 27}) -> 
	#{
		id => 1
		,lev => 27
		,loss => [{17001,52},{1,830000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,36786},{atk,2785}]
	};
get_lev({1, 28}) -> 
	#{
		id => 1
		,lev => 28
		,loss => [{17001,54},{1,860000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,38722},{atk,2932}]
	};
get_lev({1, 29}) -> 
	#{
		id => 1
		,lev => 29
		,loss => [{17001,56},{1,890000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,40658},{atk,3079}]
	};
get_lev({1, 30}) -> 
	#{
		id => 1
		,lev => 30
		,loss => [{17001,58},{1,920000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,42594},{atk,3225}]
	};
get_lev({1, 31}) -> 
	#{
		id => 1
		,lev => 31
		,loss => [{17001,60},{1,950000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,44531},{atk,3372}]
	};
get_lev({1, 32}) -> 
	#{
		id => 1
		,lev => 32
		,loss => [{17001,62},{1,980000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,46951},{atk,3555}]
	};
get_lev({1, 33}) -> 
	#{
		id => 1
		,lev => 33
		,loss => [{17001,64},{1,1010000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,49371},{atk,3738}]
	};
get_lev({1, 34}) -> 
	#{
		id => 1
		,lev => 34
		,loss => [{17001,66},{1,1040000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,51791},{atk,3922}]
	};
get_lev({1, 35}) -> 
	#{
		id => 1
		,lev => 35
		,loss => [{17001,68},{1,1070000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,54211},{atk,4105}]
	};
get_lev({1, 36}) -> 
	#{
		id => 1
		,lev => 36
		,loss => [{17001,70},{1,1100000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,56631},{atk,4288}]
	};
get_lev({1, 37}) -> 
	#{
		id => 1
		,lev => 37
		,loss => [{17001,72},{1,1130000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,59052},{atk,4471}]
	};
get_lev({1, 38}) -> 
	#{
		id => 1
		,lev => 38
		,loss => [{17001,74},{1,1160000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,61472},{atk,4655}]
	};
get_lev({1, 39}) -> 
	#{
		id => 1
		,lev => 39
		,loss => [{17001,76},{1,1190000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,63892},{atk,4838}]
	};
get_lev({1, 40}) -> 
	#{
		id => 1
		,lev => 40
		,loss => [{17001,78},{1,1220000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,66312},{atk,5021}]
	};
get_lev({1, 41}) -> 
	#{
		id => 1
		,lev => 41
		,loss => [{17001,80},{1,1250000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,68732},{atk,5205}]
	};
get_lev({1, 42}) -> 
	#{
		id => 1
		,lev => 42
		,loss => [{17001,82},{1,1280000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,71637},{atk,5424}]
	};
get_lev({1, 43}) -> 
	#{
		id => 1
		,lev => 43
		,loss => [{17001,84},{1,1310000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,74541},{atk,5644}]
	};
get_lev({1, 44}) -> 
	#{
		id => 1
		,lev => 44
		,loss => [{17001,86},{1,1340000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,77445},{atk,5864}]
	};
get_lev({1, 45}) -> 
	#{
		id => 1
		,lev => 45
		,loss => [{17001,88},{1,1370000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,80349},{atk,6084}]
	};
get_lev({1, 46}) -> 
	#{
		id => 1
		,lev => 46
		,loss => [{17001,90},{1,1400000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,83253},{atk,6304}]
	};
get_lev({1, 47}) -> 
	#{
		id => 1
		,lev => 47
		,loss => [{17001,92},{1,1430000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,86158},{atk,6524}]
	};
get_lev({1, 48}) -> 
	#{
		id => 1
		,lev => 48
		,loss => [{17001,94},{1,1460000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,89062},{atk,6744}]
	};
get_lev({1, 49}) -> 
	#{
		id => 1
		,lev => 49
		,loss => [{17001,96},{1,1490000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,91966},{atk,6964}]
	};
get_lev({1, 50}) -> 
	#{
		id => 1
		,lev => 50
		,loss => [{17001,98},{1,1520000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,94870},{atk,7184}]
	};
get_lev({1, 51}) -> 
	#{
		id => 1
		,lev => 51
		,loss => [{17001,100},{1,1550000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,97774},{atk,7404}]
	};
get_lev({1, 52}) -> 
	#{
		id => 1
		,lev => 52
		,loss => [{17001,102},{1,1580000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,101163},{atk,7660}]
	};
get_lev({1, 53}) -> 
	#{
		id => 1
		,lev => 53
		,loss => [{17001,104},{1,1610000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,104551},{atk,7917}]
	};
get_lev({1, 54}) -> 
	#{
		id => 1
		,lev => 54
		,loss => [{17001,106},{1,1640000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,107939},{atk,8174}]
	};
get_lev({1, 55}) -> 
	#{
		id => 1
		,lev => 55
		,loss => [{17001,108},{1,1670000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,111327},{atk,8430}]
	};
get_lev({1, 56}) -> 
	#{
		id => 1
		,lev => 56
		,loss => [{17001,110},{1,1700000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,114716},{atk,8687}]
	};
get_lev({1, 57}) -> 
	#{
		id => 1
		,lev => 57
		,loss => [{17001,112},{1,1730000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,118104},{atk,8943}]
	};
get_lev({1, 58}) -> 
	#{
		id => 1
		,lev => 58
		,loss => [{17001,114},{1,1760000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,121492},{atk,9200}]
	};
get_lev({1, 59}) -> 
	#{
		id => 1
		,lev => 59
		,loss => [{17001,116},{1,1790000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,124880},{atk,9457}]
	};
get_lev({1, 60}) -> 
	#{
		id => 1
		,lev => 60
		,loss => [{17001,118},{1,1820000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,128268},{atk,9713}]
	};
get_lev({1, 61}) -> 
	#{
		id => 1
		,lev => 61
		,loss => [{17001,120},{1,1850000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,131657},{atk,9970}]
	};
get_lev({1, 62}) -> 
	#{
		id => 1
		,lev => 62
		,loss => [{17001,122},{1,1880000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,135529},{atk,10263}]
	};
get_lev({1, 63}) -> 
	#{
		id => 1
		,lev => 63
		,loss => [{17001,124},{1,1910000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,139401},{atk,10556}]
	};
get_lev({1, 64}) -> 
	#{
		id => 1
		,lev => 64
		,loss => [{17001,126},{1,1940000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,143274},{atk,10849}]
	};
get_lev({1, 65}) -> 
	#{
		id => 1
		,lev => 65
		,loss => [{17001,128},{1,1970000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,147146},{atk,11143}]
	};
get_lev({1, 66}) -> 
	#{
		id => 1
		,lev => 66
		,loss => [{17001,130},{1,2000000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,151018},{atk,11436}]
	};
get_lev({1, 67}) -> 
	#{
		id => 1
		,lev => 67
		,loss => [{17001,132},{1,2030000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,154890},{atk,11729}]
	};
get_lev({1, 68}) -> 
	#{
		id => 1
		,lev => 68
		,loss => [{17001,134},{1,2060000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,158763},{atk,12022}]
	};
get_lev({1, 69}) -> 
	#{
		id => 1
		,lev => 69
		,loss => [{17001,136},{1,2090000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,162635},{atk,12316}]
	};
get_lev({1, 70}) -> 
	#{
		id => 1
		,lev => 70
		,loss => [{17001,138},{1,2120000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,166507},{atk,12609}]
	};
get_lev({1, 71}) -> 
	#{
		id => 1
		,lev => 71
		,loss => [{17001,140},{1,2150000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,170379},{atk,12902}]
	};
get_lev({1, 72}) -> 
	#{
		id => 1
		,lev => 72
		,loss => [{17001,142},{1,2180000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,174736},{atk,13232}]
	};
get_lev({1, 73}) -> 
	#{
		id => 1
		,lev => 73
		,loss => [{17001,144},{1,2210000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,179092},{atk,13562}]
	};
get_lev({1, 74}) -> 
	#{
		id => 1
		,lev => 74
		,loss => [{17001,146},{1,2240000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,183448},{atk,13892}]
	};
get_lev({1, 75}) -> 
	#{
		id => 1
		,lev => 75
		,loss => [{17001,148},{1,2270000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,187805},{atk,14222}]
	};
get_lev({1, 76}) -> 
	#{
		id => 1
		,lev => 76
		,loss => [{17001,150},{1,2300000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,192161},{atk,14552}]
	};
get_lev({1, 77}) -> 
	#{
		id => 1
		,lev => 77
		,loss => [{17001,152},{1,2330000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,196517},{atk,14882}]
	};
get_lev({1, 78}) -> 
	#{
		id => 1
		,lev => 78
		,loss => [{17001,154},{1,2360000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,200874},{atk,15211}]
	};
get_lev({1, 79}) -> 
	#{
		id => 1
		,lev => 79
		,loss => [{17001,156},{1,2390000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,205230},{atk,15541}]
	};
get_lev({1, 80}) -> 
	#{
		id => 1
		,lev => 80
		,loss => [{17001,158},{1,2420000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,209586},{atk,15871}]
	};
get_lev({1, 81}) -> 
	#{
		id => 1
		,lev => 81
		,loss => [{17001,160},{1,2450000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,213942},{atk,16201}]
	};
get_lev({1, 82}) -> 
	#{
		id => 1
		,lev => 82
		,loss => [{17001,162},{1,2480000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,218783},{atk,16568}]
	};
get_lev({1, 83}) -> 
	#{
		id => 1
		,lev => 83
		,loss => [{17001,164},{1,2510000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,223623},{atk,16934}]
	};
get_lev({1, 84}) -> 
	#{
		id => 1
		,lev => 84
		,loss => [{17001,166},{1,2540000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,228463},{atk,17301}]
	};
get_lev({1, 85}) -> 
	#{
		id => 1
		,lev => 85
		,loss => [{17001,168},{1,2570000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,233304},{atk,17667}]
	};
get_lev({1, 86}) -> 
	#{
		id => 1
		,lev => 86
		,loss => [{17001,170},{1,2600000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,238144},{atk,18034}]
	};
get_lev({1, 87}) -> 
	#{
		id => 1
		,lev => 87
		,loss => [{17001,172},{1,2630000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,242984},{atk,18401}]
	};
get_lev({1, 88}) -> 
	#{
		id => 1
		,lev => 88
		,loss => [{17001,174},{1,2660000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,247825},{atk,18767}]
	};
get_lev({1, 89}) -> 
	#{
		id => 1
		,lev => 89
		,loss => [{17001,176},{1,2690000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,252665},{atk,19134}]
	};
get_lev({1, 90}) -> 
	#{
		id => 1
		,lev => 90
		,loss => [{17001,178},{1,2720000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,257506},{atk,19500}]
	};
get_lev({1, 91}) -> 
	#{
		id => 1
		,lev => 91
		,loss => [{17001,180},{1,2750000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,262346},{atk,19867}]
	};
get_lev({1, 92}) -> 
	#{
		id => 1
		,lev => 92
		,loss => [{17001,182},{1,2780000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,268154},{atk,20307}]
	};
get_lev({1, 93}) -> 
	#{
		id => 1
		,lev => 93
		,loss => [{17001,184},{1,2810000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,273963},{atk,20746}]
	};
get_lev({1, 94}) -> 
	#{
		id => 1
		,lev => 94
		,loss => [{17001,186},{1,2840000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,279771},{atk,21186}]
	};
get_lev({1, 95}) -> 
	#{
		id => 1
		,lev => 95
		,loss => [{17001,188},{1,2870000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,285579},{atk,21626}]
	};
get_lev({1, 96}) -> 
	#{
		id => 1
		,lev => 96
		,loss => [{17001,190},{1,2900000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,291388},{atk,22066}]
	};
get_lev({1, 97}) -> 
	#{
		id => 1
		,lev => 97
		,loss => [{17001,192},{1,2930000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,297196},{atk,22506}]
	};
get_lev({1, 98}) -> 
	#{
		id => 1
		,lev => 98
		,loss => [{17001,194},{1,2960000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,303005},{atk,22946}]
	};
get_lev({1, 99}) -> 
	#{
		id => 1
		,lev => 99
		,loss => [{17001,196},{1,2990000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,308813},{atk,23386}]
	};
get_lev({1, 100}) -> 
	#{
		id => 1
		,lev => 100
		,loss => [{17001,198},{1,3020000}]
		,attr => [{hp_max,314622},{atk,23826}]
	};
get_lev({2, 1}) -> 
	#{
		id => 2
		,lev => 1
		,loss => [{17002,5},{1,50000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,921},{atk,77}]
	};
get_lev({2, 2}) -> 
	#{
		id => 2
		,lev => 2
		,loss => [{17002,6},{1,80000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,1843},{atk,154}]
	};
get_lev({2, 3}) -> 
	#{
		id => 2
		,lev => 3
		,loss => [{17002,7},{1,110000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,2765},{atk,231}]
	};
get_lev({2, 4}) -> 
	#{
		id => 2
		,lev => 4
		,loss => [{17002,8},{1,140000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,3687},{atk,308}]
	};
get_lev({2, 5}) -> 
	#{
		id => 2
		,lev => 5
		,loss => [{17002,9},{1,170000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,4609},{atk,385}]
	};
get_lev({2, 6}) -> 
	#{
		id => 2
		,lev => 6
		,loss => [{17002,10},{1,200000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,5531},{atk,463}]
	};
get_lev({2, 7}) -> 
	#{
		id => 2
		,lev => 7
		,loss => [{17002,12},{1,230000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,6453},{atk,540}]
	};
get_lev({2, 8}) -> 
	#{
		id => 2
		,lev => 8
		,loss => [{17002,14},{1,260000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,7375},{atk,617}]
	};
get_lev({2, 9}) -> 
	#{
		id => 2
		,lev => 9
		,loss => [{17002,16},{1,290000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,8297},{atk,694}]
	};
get_lev({2, 10}) -> 
	#{
		id => 2
		,lev => 10
		,loss => [{17002,18},{1,320000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,9219},{atk,771}]
	};
get_lev({2, 11}) -> 
	#{
		id => 2
		,lev => 11
		,loss => [{17002,20},{1,350000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,10141},{atk,848}]
	};
get_lev({2, 12}) -> 
	#{
		id => 2
		,lev => 12
		,loss => [{17002,22},{1,380000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,11524},{atk,964}]
	};
get_lev({2, 13}) -> 
	#{
		id => 2
		,lev => 13
		,loss => [{17002,24},{1,410000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,12907},{atk,1080}]
	};
get_lev({2, 14}) -> 
	#{
		id => 2
		,lev => 14
		,loss => [{17002,26},{1,440000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,14290},{atk,1196}]
	};
get_lev({2, 15}) -> 
	#{
		id => 2
		,lev => 15
		,loss => [{17002,28},{1,470000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,15673},{atk,1311}]
	};
get_lev({2, 16}) -> 
	#{
		id => 2
		,lev => 16
		,loss => [{17002,30},{1,500000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,17056},{atk,1427}]
	};
get_lev({2, 17}) -> 
	#{
		id => 2
		,lev => 17
		,loss => [{17002,32},{1,530000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,18439},{atk,1543}]
	};
get_lev({2, 18}) -> 
	#{
		id => 2
		,lev => 18
		,loss => [{17002,34},{1,560000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,19822},{atk,1659}]
	};
get_lev({2, 19}) -> 
	#{
		id => 2
		,lev => 19
		,loss => [{17002,36},{1,590000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,21205},{atk,1774}]
	};
get_lev({2, 20}) -> 
	#{
		id => 2
		,lev => 20
		,loss => [{17002,38},{1,620000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,22588},{atk,1890}]
	};
get_lev({2, 21}) -> 
	#{
		id => 2
		,lev => 21
		,loss => [{17002,40},{1,650000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,23971},{atk,2006}]
	};
get_lev({2, 22}) -> 
	#{
		id => 2
		,lev => 22
		,loss => [{17002,42},{1,680000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,25815},{atk,2160}]
	};
get_lev({2, 23}) -> 
	#{
		id => 2
		,lev => 23
		,loss => [{17002,44},{1,710000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,27659},{atk,2315}]
	};
get_lev({2, 24}) -> 
	#{
		id => 2
		,lev => 24
		,loss => [{17002,46},{1,740000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,29503},{atk,2469}]
	};
get_lev({2, 25}) -> 
	#{
		id => 2
		,lev => 25
		,loss => [{17002,48},{1,770000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,31346},{atk,2623}]
	};
get_lev({2, 26}) -> 
	#{
		id => 2
		,lev => 26
		,loss => [{17002,50},{1,800000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,33190},{atk,2778}]
	};
get_lev({2, 27}) -> 
	#{
		id => 2
		,lev => 27
		,loss => [{17002,52},{1,830000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,35034},{atk,2932}]
	};
get_lev({2, 28}) -> 
	#{
		id => 2
		,lev => 28
		,loss => [{17002,54},{1,860000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,36878},{atk,3086}]
	};
get_lev({2, 29}) -> 
	#{
		id => 2
		,lev => 29
		,loss => [{17002,56},{1,890000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,38722},{atk,3241}]
	};
get_lev({2, 30}) -> 
	#{
		id => 2
		,lev => 30
		,loss => [{17002,58},{1,920000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,40566},{atk,3395}]
	};
get_lev({2, 31}) -> 
	#{
		id => 2
		,lev => 31
		,loss => [{17002,60},{1,950000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,42410},{atk,3549}]
	};
get_lev({2, 32}) -> 
	#{
		id => 2
		,lev => 32
		,loss => [{17002,62},{1,980000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,44715},{atk,3742}]
	};
get_lev({2, 33}) -> 
	#{
		id => 2
		,lev => 33
		,loss => [{17002,64},{1,1010000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,47020},{atk,3935}]
	};
get_lev({2, 34}) -> 
	#{
		id => 2
		,lev => 34
		,loss => [{17002,66},{1,1040000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,49325},{atk,4128}]
	};
get_lev({2, 35}) -> 
	#{
		id => 2
		,lev => 35
		,loss => [{17002,68},{1,1070000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,51630},{atk,4321}]
	};
get_lev({2, 36}) -> 
	#{
		id => 2
		,lev => 36
		,loss => [{17002,70},{1,1100000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,53935},{atk,4514}]
	};
get_lev({2, 37}) -> 
	#{
		id => 2
		,lev => 37
		,loss => [{17002,72},{1,1130000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,56240},{atk,4707}]
	};
get_lev({2, 38}) -> 
	#{
		id => 2
		,lev => 38
		,loss => [{17002,74},{1,1160000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,58545},{atk,4900}]
	};
get_lev({2, 39}) -> 
	#{
		id => 2
		,lev => 39
		,loss => [{17002,76},{1,1190000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,60849},{atk,5093}]
	};
get_lev({2, 40}) -> 
	#{
		id => 2
		,lev => 40
		,loss => [{17002,78},{1,1220000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,63154},{atk,5286}]
	};
get_lev({2, 41}) -> 
	#{
		id => 2
		,lev => 41
		,loss => [{17002,80},{1,1250000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,65459},{atk,5479}]
	};
get_lev({2, 42}) -> 
	#{
		id => 2
		,lev => 42
		,loss => [{17002,82},{1,1280000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,68225},{atk,5710}]
	};
get_lev({2, 43}) -> 
	#{
		id => 2
		,lev => 43
		,loss => [{17002,84},{1,1310000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,70991},{atk,5942}]
	};
get_lev({2, 44}) -> 
	#{
		id => 2
		,lev => 44
		,loss => [{17002,86},{1,1340000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,73757},{atk,6173}]
	};
get_lev({2, 45}) -> 
	#{
		id => 2
		,lev => 45
		,loss => [{17002,88},{1,1370000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,76523},{atk,6405}]
	};
get_lev({2, 46}) -> 
	#{
		id => 2
		,lev => 46
		,loss => [{17002,90},{1,1400000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,79289},{atk,6636}]
	};
get_lev({2, 47}) -> 
	#{
		id => 2
		,lev => 47
		,loss => [{17002,92},{1,1430000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,82055},{atk,6868}]
	};
get_lev({2, 48}) -> 
	#{
		id => 2
		,lev => 48
		,loss => [{17002,94},{1,1460000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,84821},{atk,7099}]
	};
get_lev({2, 49}) -> 
	#{
		id => 2
		,lev => 49
		,loss => [{17002,96},{1,1490000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,87587},{atk,7331}]
	};
get_lev({2, 50}) -> 
	#{
		id => 2
		,lev => 50
		,loss => [{17002,98},{1,1520000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,90352},{atk,7562}]
	};
get_lev({2, 51}) -> 
	#{
		id => 2
		,lev => 51
		,loss => [{17002,100},{1,1550000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,93118},{atk,7794}]
	};
get_lev({2, 52}) -> 
	#{
		id => 2
		,lev => 52
		,loss => [{17002,102},{1,1580000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,96345},{atk,8064}]
	};
get_lev({2, 53}) -> 
	#{
		id => 2
		,lev => 53
		,loss => [{17002,104},{1,1610000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,99572},{atk,8334}]
	};
get_lev({2, 54}) -> 
	#{
		id => 2
		,lev => 54
		,loss => [{17002,106},{1,1640000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,102799},{atk,8604}]
	};
get_lev({2, 55}) -> 
	#{
		id => 2
		,lev => 55
		,loss => [{17002,108},{1,1670000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,106026},{atk,8874}]
	};
get_lev({2, 56}) -> 
	#{
		id => 2
		,lev => 56
		,loss => [{17002,110},{1,1700000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,109253},{atk,9144}]
	};
get_lev({2, 57}) -> 
	#{
		id => 2
		,lev => 57
		,loss => [{17002,112},{1,1730000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,112480},{atk,9414}]
	};
get_lev({2, 58}) -> 
	#{
		id => 2
		,lev => 58
		,loss => [{17002,114},{1,1760000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,115707},{atk,9684}]
	};
get_lev({2, 59}) -> 
	#{
		id => 2
		,lev => 59
		,loss => [{17002,116},{1,1790000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,118934},{atk,9954}]
	};
get_lev({2, 60}) -> 
	#{
		id => 2
		,lev => 60
		,loss => [{17002,118},{1,1820000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,122160},{atk,10224}]
	};
get_lev({2, 61}) -> 
	#{
		id => 2
		,lev => 61
		,loss => [{17002,120},{1,1850000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,125387},{atk,10495}]
	};
get_lev({2, 62}) -> 
	#{
		id => 2
		,lev => 62
		,loss => [{17002,122},{1,1880000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,129075},{atk,10803}]
	};
get_lev({2, 63}) -> 
	#{
		id => 2
		,lev => 63
		,loss => [{17002,124},{1,1910000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,132763},{atk,11112}]
	};
get_lev({2, 64}) -> 
	#{
		id => 2
		,lev => 64
		,loss => [{17002,126},{1,1940000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,136451},{atk,11421}]
	};
get_lev({2, 65}) -> 
	#{
		id => 2
		,lev => 65
		,loss => [{17002,128},{1,1970000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,140139},{atk,11729}]
	};
get_lev({2, 66}) -> 
	#{
		id => 2
		,lev => 66
		,loss => [{17002,130},{1,2000000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,143827},{atk,12038}]
	};
get_lev({2, 67}) -> 
	#{
		id => 2
		,lev => 67
		,loss => [{17002,132},{1,2030000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,147515},{atk,12347}]
	};
get_lev({2, 68}) -> 
	#{
		id => 2
		,lev => 68
		,loss => [{17002,134},{1,2060000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,151202},{atk,12655}]
	};
get_lev({2, 69}) -> 
	#{
		id => 2
		,lev => 69
		,loss => [{17002,136},{1,2090000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,154890},{atk,12964}]
	};
get_lev({2, 70}) -> 
	#{
		id => 2
		,lev => 70
		,loss => [{17002,138},{1,2120000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,158578},{atk,13273}]
	};
get_lev({2, 71}) -> 
	#{
		id => 2
		,lev => 71
		,loss => [{17002,140},{1,2150000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,162266},{atk,13581}]
	};
get_lev({2, 72}) -> 
	#{
		id => 2
		,lev => 72
		,loss => [{17002,142},{1,2180000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,166415},{atk,13929}]
	};
get_lev({2, 73}) -> 
	#{
		id => 2
		,lev => 73
		,loss => [{17002,144},{1,2210000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,170564},{atk,14276}]
	};
get_lev({2, 74}) -> 
	#{
		id => 2
		,lev => 74
		,loss => [{17002,146},{1,2240000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,174713},{atk,14623}]
	};
get_lev({2, 75}) -> 
	#{
		id => 2
		,lev => 75
		,loss => [{17002,148},{1,2270000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,178862},{atk,14970}]
	};
get_lev({2, 76}) -> 
	#{
		id => 2
		,lev => 76
		,loss => [{17002,150},{1,2300000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,183010},{atk,15318}]
	};
get_lev({2, 77}) -> 
	#{
		id => 2
		,lev => 77
		,loss => [{17002,152},{1,2330000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,187159},{atk,15665}]
	};
get_lev({2, 78}) -> 
	#{
		id => 2
		,lev => 78
		,loss => [{17002,154},{1,2360000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,191308},{atk,16012}]
	};
get_lev({2, 79}) -> 
	#{
		id => 2
		,lev => 79
		,loss => [{17002,156},{1,2390000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,195457},{atk,16359}]
	};
get_lev({2, 80}) -> 
	#{
		id => 2
		,lev => 80
		,loss => [{17002,158},{1,2420000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,199606},{atk,16707}]
	};
get_lev({2, 81}) -> 
	#{
		id => 2
		,lev => 81
		,loss => [{17002,160},{1,2450000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,203755},{atk,17054}]
	};
get_lev({2, 82}) -> 
	#{
		id => 2
		,lev => 82
		,loss => [{17002,162},{1,2480000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,208365},{atk,17440}]
	};
get_lev({2, 83}) -> 
	#{
		id => 2
		,lev => 83
		,loss => [{17002,164},{1,2510000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,212974},{atk,17826}]
	};
get_lev({2, 84}) -> 
	#{
		id => 2
		,lev => 84
		,loss => [{17002,166},{1,2540000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,217584},{atk,18211}]
	};
get_lev({2, 85}) -> 
	#{
		id => 2
		,lev => 85
		,loss => [{17002,168},{1,2570000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,222194},{atk,18597}]
	};
get_lev({2, 86}) -> 
	#{
		id => 2
		,lev => 86
		,loss => [{17002,170},{1,2600000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,226804},{atk,18983}]
	};
get_lev({2, 87}) -> 
	#{
		id => 2
		,lev => 87
		,loss => [{17002,172},{1,2630000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,231414},{atk,19369}]
	};
get_lev({2, 88}) -> 
	#{
		id => 2
		,lev => 88
		,loss => [{17002,174},{1,2660000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,236024},{atk,19755}]
	};
get_lev({2, 89}) -> 
	#{
		id => 2
		,lev => 89
		,loss => [{17002,176},{1,2690000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,240633},{atk,20141}]
	};
get_lev({2, 90}) -> 
	#{
		id => 2
		,lev => 90
		,loss => [{17002,178},{1,2720000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,245243},{atk,20527}]
	};
get_lev({2, 91}) -> 
	#{
		id => 2
		,lev => 91
		,loss => [{17002,180},{1,2750000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,249853},{atk,20912}]
	};
get_lev({2, 92}) -> 
	#{
		id => 2
		,lev => 92
		,loss => [{17002,182},{1,2780000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,255385},{atk,21375}]
	};
get_lev({2, 93}) -> 
	#{
		id => 2
		,lev => 93
		,loss => [{17002,184},{1,2810000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,260917},{atk,21838}]
	};
get_lev({2, 94}) -> 
	#{
		id => 2
		,lev => 94
		,loss => [{17002,186},{1,2840000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,266449},{atk,22301}]
	};
get_lev({2, 95}) -> 
	#{
		id => 2
		,lev => 95
		,loss => [{17002,188},{1,2870000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,271980},{atk,22764}]
	};
get_lev({2, 96}) -> 
	#{
		id => 2
		,lev => 96
		,loss => [{17002,190},{1,2900000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,277512},{atk,23227}]
	};
get_lev({2, 97}) -> 
	#{
		id => 2
		,lev => 97
		,loss => [{17002,192},{1,2930000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,283044},{atk,23690}]
	};
get_lev({2, 98}) -> 
	#{
		id => 2
		,lev => 98
		,loss => [{17002,194},{1,2960000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,288576},{atk,24153}]
	};
get_lev({2, 99}) -> 
	#{
		id => 2
		,lev => 99
		,loss => [{17002,196},{1,2990000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,294108},{atk,24616}]
	};
get_lev({2, 100}) -> 
	#{
		id => 2
		,lev => 100
		,loss => [{17002,198},{1,3020000}]
		,attr => [{hp_max,299640},{atk,25080}]
	};
get_lev({3, 1}) -> 
	#{
		id => 3
		,lev => 1
		,loss => [{17003,5},{1,50000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,875},{atk,81}]
	};
get_lev({3, 2}) -> 
	#{
		id => 3
		,lev => 2
		,loss => [{17003,6},{1,80000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,1751},{atk,162}]
	};
get_lev({3, 3}) -> 
	#{
		id => 3
		,lev => 3
		,loss => [{17003,7},{1,110000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,2627},{atk,243}]
	};
get_lev({3, 4}) -> 
	#{
		id => 3
		,lev => 4
		,loss => [{17003,8},{1,140000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,3503},{atk,324}]
	};
get_lev({3, 5}) -> 
	#{
		id => 3
		,lev => 5
		,loss => [{17003,9},{1,170000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,4379},{atk,405}]
	};
get_lev({3, 6}) -> 
	#{
		id => 3
		,lev => 6
		,loss => [{17003,10},{1,200000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,5255},{atk,486}]
	};
get_lev({3, 7}) -> 
	#{
		id => 3
		,lev => 7
		,loss => [{17003,12},{1,230000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,6131},{atk,567}]
	};
get_lev({3, 8}) -> 
	#{
		id => 3
		,lev => 8
		,loss => [{17003,14},{1,260000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,7006},{atk,648}]
	};
get_lev({3, 9}) -> 
	#{
		id => 3
		,lev => 9
		,loss => [{17003,16},{1,290000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,7882},{atk,729}]
	};
get_lev({3, 10}) -> 
	#{
		id => 3
		,lev => 10
		,loss => [{17003,18},{1,320000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,8758},{atk,810}]
	};
get_lev({3, 11}) -> 
	#{
		id => 3
		,lev => 11
		,loss => [{17003,20},{1,350000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,9634},{atk,891}]
	};
get_lev({3, 12}) -> 
	#{
		id => 3
		,lev => 12
		,loss => [{17003,22},{1,380000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,10948},{atk,1012}]
	};
get_lev({3, 13}) -> 
	#{
		id => 3
		,lev => 13
		,loss => [{17003,24},{1,410000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,12262},{atk,1134}]
	};
get_lev({3, 14}) -> 
	#{
		id => 3
		,lev => 14
		,loss => [{17003,26},{1,440000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,13575},{atk,1255}]
	};
get_lev({3, 15}) -> 
	#{
		id => 3
		,lev => 15
		,loss => [{17003,28},{1,470000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,14889},{atk,1377}]
	};
get_lev({3, 16}) -> 
	#{
		id => 3
		,lev => 16
		,loss => [{17003,30},{1,500000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,16203},{atk,1499}]
	};
get_lev({3, 17}) -> 
	#{
		id => 3
		,lev => 17
		,loss => [{17003,32},{1,530000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,17517},{atk,1620}]
	};
get_lev({3, 18}) -> 
	#{
		id => 3
		,lev => 18
		,loss => [{17003,34},{1,560000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,18831},{atk,1742}]
	};
get_lev({3, 19}) -> 
	#{
		id => 3
		,lev => 19
		,loss => [{17003,36},{1,590000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,20145},{atk,1863}]
	};
get_lev({3, 20}) -> 
	#{
		id => 3
		,lev => 20
		,loss => [{17003,38},{1,620000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,21458},{atk,1985}]
	};
get_lev({3, 21}) -> 
	#{
		id => 3
		,lev => 21
		,loss => [{17003,40},{1,650000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,22772},{atk,2106}]
	};
get_lev({3, 22}) -> 
	#{
		id => 3
		,lev => 22
		,loss => [{17003,42},{1,680000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,24524},{atk,2268}]
	};
get_lev({3, 23}) -> 
	#{
		id => 3
		,lev => 23
		,loss => [{17003,44},{1,710000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,26276},{atk,2430}]
	};
get_lev({3, 24}) -> 
	#{
		id => 3
		,lev => 24
		,loss => [{17003,46},{1,740000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,28027},{atk,2592}]
	};
get_lev({3, 25}) -> 
	#{
		id => 3
		,lev => 25
		,loss => [{17003,48},{1,770000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,29779},{atk,2754}]
	};
get_lev({3, 26}) -> 
	#{
		id => 3
		,lev => 26
		,loss => [{17003,50},{1,800000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,31531},{atk,2916}]
	};
get_lev({3, 27}) -> 
	#{
		id => 3
		,lev => 27
		,loss => [{17003,52},{1,830000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,33283},{atk,3079}]
	};
get_lev({3, 28}) -> 
	#{
		id => 3
		,lev => 28
		,loss => [{17003,54},{1,860000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,35034},{atk,3241}]
	};
get_lev({3, 29}) -> 
	#{
		id => 3
		,lev => 29
		,loss => [{17003,56},{1,890000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,36786},{atk,3403}]
	};
get_lev({3, 30}) -> 
	#{
		id => 3
		,lev => 30
		,loss => [{17003,58},{1,920000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,38538},{atk,3565}]
	};
get_lev({3, 31}) -> 
	#{
		id => 3
		,lev => 31
		,loss => [{17003,60},{1,950000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,40290},{atk,3727}]
	};
get_lev({3, 32}) -> 
	#{
		id => 3
		,lev => 32
		,loss => [{17003,62},{1,980000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,42479},{atk,3929}]
	};
get_lev({3, 33}) -> 
	#{
		id => 3
		,lev => 33
		,loss => [{17003,64},{1,1010000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,44669},{atk,4132}]
	};
get_lev({3, 34}) -> 
	#{
		id => 3
		,lev => 34
		,loss => [{17003,66},{1,1040000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,46859},{atk,4334}]
	};
get_lev({3, 35}) -> 
	#{
		id => 3
		,lev => 35
		,loss => [{17003,68},{1,1070000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,49048},{atk,4537}]
	};
get_lev({3, 36}) -> 
	#{
		id => 3
		,lev => 36
		,loss => [{17003,70},{1,1100000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,51238},{atk,4740}]
	};
get_lev({3, 37}) -> 
	#{
		id => 3
		,lev => 37
		,loss => [{17003,72},{1,1130000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,53428},{atk,4942}]
	};
get_lev({3, 38}) -> 
	#{
		id => 3
		,lev => 38
		,loss => [{17003,74},{1,1160000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,55617},{atk,5145}]
	};
get_lev({3, 39}) -> 
	#{
		id => 3
		,lev => 39
		,loss => [{17003,76},{1,1190000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,57807},{atk,5347}]
	};
get_lev({3, 40}) -> 
	#{
		id => 3
		,lev => 40
		,loss => [{17003,78},{1,1220000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,59997},{atk,5550}]
	};
get_lev({3, 41}) -> 
	#{
		id => 3
		,lev => 41
		,loss => [{17003,80},{1,1250000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,62186},{atk,5752}]
	};
get_lev({3, 42}) -> 
	#{
		id => 3
		,lev => 42
		,loss => [{17003,82},{1,1280000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,64814},{atk,5996}]
	};
get_lev({3, 43}) -> 
	#{
		id => 3
		,lev => 43
		,loss => [{17003,84},{1,1310000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,67442},{atk,6239}]
	};
get_lev({3, 44}) -> 
	#{
		id => 3
		,lev => 44
		,loss => [{17003,86},{1,1340000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,70069},{atk,6482}]
	};
get_lev({3, 45}) -> 
	#{
		id => 3
		,lev => 45
		,loss => [{17003,88},{1,1370000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,72697},{atk,6725}]
	};
get_lev({3, 46}) -> 
	#{
		id => 3
		,lev => 46
		,loss => [{17003,90},{1,1400000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,75324},{atk,6968}]
	};
get_lev({3, 47}) -> 
	#{
		id => 3
		,lev => 47
		,loss => [{17003,92},{1,1430000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,77952},{atk,7211}]
	};
get_lev({3, 48}) -> 
	#{
		id => 3
		,lev => 48
		,loss => [{17003,94},{1,1460000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,80580},{atk,7454}]
	};
get_lev({3, 49}) -> 
	#{
		id => 3
		,lev => 49
		,loss => [{17003,96},{1,1490000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,83207},{atk,7697}]
	};
get_lev({3, 50}) -> 
	#{
		id => 3
		,lev => 50
		,loss => [{17003,98},{1,1520000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,85835},{atk,7940}]
	};
get_lev({3, 51}) -> 
	#{
		id => 3
		,lev => 51
		,loss => [{17003,100},{1,1550000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,88462},{atk,8183}]
	};
get_lev({3, 52}) -> 
	#{
		id => 3
		,lev => 52
		,loss => [{17003,102},{1,1580000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,91528},{atk,8467}]
	};
get_lev({3, 53}) -> 
	#{
		id => 3
		,lev => 53
		,loss => [{17003,104},{1,1610000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,94594},{atk,8750}]
	};
get_lev({3, 54}) -> 
	#{
		id => 3
		,lev => 54
		,loss => [{17003,106},{1,1640000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,97659},{atk,9034}]
	};
get_lev({3, 55}) -> 
	#{
		id => 3
		,lev => 55
		,loss => [{17003,108},{1,1670000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,100725},{atk,9318}]
	};
get_lev({3, 56}) -> 
	#{
		id => 3
		,lev => 56
		,loss => [{17003,110},{1,1700000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,103790},{atk,9601}]
	};
get_lev({3, 57}) -> 
	#{
		id => 3
		,lev => 57
		,loss => [{17003,112},{1,1730000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,106856},{atk,9885}]
	};
get_lev({3, 58}) -> 
	#{
		id => 3
		,lev => 58
		,loss => [{17003,114},{1,1760000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,109921},{atk,10168}]
	};
get_lev({3, 59}) -> 
	#{
		id => 3
		,lev => 59
		,loss => [{17003,116},{1,1790000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,112987},{atk,10452}]
	};
get_lev({3, 60}) -> 
	#{
		id => 3
		,lev => 60
		,loss => [{17003,118},{1,1820000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,116052},{atk,10736}]
	};
get_lev({3, 61}) -> 
	#{
		id => 3
		,lev => 61
		,loss => [{17003,120},{1,1850000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,119118},{atk,11019}]
	};
get_lev({3, 62}) -> 
	#{
		id => 3
		,lev => 62
		,loss => [{17003,122},{1,1880000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,122621},{atk,11343}]
	};
get_lev({3, 63}) -> 
	#{
		id => 3
		,lev => 63
		,loss => [{17003,124},{1,1910000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,126125},{atk,11667}]
	};
get_lev({3, 64}) -> 
	#{
		id => 3
		,lev => 64
		,loss => [{17003,126},{1,1940000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,129628},{atk,11992}]
	};
get_lev({3, 65}) -> 
	#{
		id => 3
		,lev => 65
		,loss => [{17003,128},{1,1970000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,133132},{atk,12316}]
	};
get_lev({3, 66}) -> 
	#{
		id => 3
		,lev => 66
		,loss => [{17003,130},{1,2000000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,136635},{atk,12640}]
	};
get_lev({3, 67}) -> 
	#{
		id => 3
		,lev => 67
		,loss => [{17003,132},{1,2030000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,140139},{atk,12964}]
	};
get_lev({3, 68}) -> 
	#{
		id => 3
		,lev => 68
		,loss => [{17003,134},{1,2060000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,143642},{atk,13288}]
	};
get_lev({3, 69}) -> 
	#{
		id => 3
		,lev => 69
		,loss => [{17003,136},{1,2090000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,147146},{atk,13612}]
	};
get_lev({3, 70}) -> 
	#{
		id => 3
		,lev => 70
		,loss => [{17003,138},{1,2120000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,150649},{atk,13936}]
	};
get_lev({3, 71}) -> 
	#{
		id => 3
		,lev => 71
		,loss => [{17003,140},{1,2150000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,154153},{atk,14260}]
	};
get_lev({3, 72}) -> 
	#{
		id => 3
		,lev => 72
		,loss => [{17003,142},{1,2180000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,158094},{atk,14625}]
	};
get_lev({3, 73}) -> 
	#{
		id => 3
		,lev => 73
		,loss => [{17003,144},{1,2210000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,162036},{atk,14990}]
	};
get_lev({3, 74}) -> 
	#{
		id => 3
		,lev => 74
		,loss => [{17003,146},{1,2240000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,165977},{atk,15354}]
	};
get_lev({3, 75}) -> 
	#{
		id => 3
		,lev => 75
		,loss => [{17003,148},{1,2270000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,169918},{atk,15719}]
	};
get_lev({3, 76}) -> 
	#{
		id => 3
		,lev => 76
		,loss => [{17003,150},{1,2300000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,173860},{atk,16083}]
	};
get_lev({3, 77}) -> 
	#{
		id => 3
		,lev => 77
		,loss => [{17003,152},{1,2330000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,177801},{atk,16448}]
	};
get_lev({3, 78}) -> 
	#{
		id => 3
		,lev => 78
		,loss => [{17003,154},{1,2360000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,181743},{atk,16813}]
	};
get_lev({3, 79}) -> 
	#{
		id => 3
		,lev => 79
		,loss => [{17003,156},{1,2390000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,185684},{atk,17177}]
	};
get_lev({3, 80}) -> 
	#{
		id => 3
		,lev => 80
		,loss => [{17003,158},{1,2420000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,189626},{atk,17542}]
	};
get_lev({3, 81}) -> 
	#{
		id => 3
		,lev => 81
		,loss => [{17003,160},{1,2450000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,193567},{atk,17907}]
	};
get_lev({3, 82}) -> 
	#{
		id => 3
		,lev => 82
		,loss => [{17003,162},{1,2480000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,197946},{atk,18312}]
	};
get_lev({3, 83}) -> 
	#{
		id => 3
		,lev => 83
		,loss => [{17003,164},{1,2510000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,202326},{atk,18717}]
	};
get_lev({3, 84}) -> 
	#{
		id => 3
		,lev => 84
		,loss => [{17003,166},{1,2540000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,206705},{atk,19122}]
	};
get_lev({3, 85}) -> 
	#{
		id => 3
		,lev => 85
		,loss => [{17003,168},{1,2570000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,211084},{atk,19527}]
	};
get_lev({3, 86}) -> 
	#{
		id => 3
		,lev => 86
		,loss => [{17003,170},{1,2600000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,215464},{atk,19932}]
	};
get_lev({3, 87}) -> 
	#{
		id => 3
		,lev => 87
		,loss => [{17003,172},{1,2630000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,219843},{atk,20337}]
	};
get_lev({3, 88}) -> 
	#{
		id => 3
		,lev => 88
		,loss => [{17003,174},{1,2660000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,224222},{atk,20743}]
	};
get_lev({3, 89}) -> 
	#{
		id => 3
		,lev => 89
		,loss => [{17003,176},{1,2690000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,228602},{atk,21148}]
	};
get_lev({3, 90}) -> 
	#{
		id => 3
		,lev => 90
		,loss => [{17003,178},{1,2720000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,232981},{atk,21553}]
	};
get_lev({3, 91}) -> 
	#{
		id => 3
		,lev => 91
		,loss => [{17003,180},{1,2750000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,237360},{atk,21958}]
	};
get_lev({3, 92}) -> 
	#{
		id => 3
		,lev => 92
		,loss => [{17003,182},{1,2780000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,242616},{atk,22444}]
	};
get_lev({3, 93}) -> 
	#{
		id => 3
		,lev => 93
		,loss => [{17003,184},{1,2810000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,247871},{atk,22930}]
	};
get_lev({3, 94}) -> 
	#{
		id => 3
		,lev => 94
		,loss => [{17003,186},{1,2840000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,253126},{atk,23417}]
	};
get_lev({3, 95}) -> 
	#{
		id => 3
		,lev => 95
		,loss => [{17003,188},{1,2870000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,258381},{atk,23903}]
	};
get_lev({3, 96}) -> 
	#{
		id => 3
		,lev => 96
		,loss => [{17003,190},{1,2900000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,263637},{atk,24389}]
	};
get_lev({3, 97}) -> 
	#{
		id => 3
		,lev => 97
		,loss => [{17003,192},{1,2930000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,268892},{atk,24875}]
	};
get_lev({3, 98}) -> 
	#{
		id => 3
		,lev => 98
		,loss => [{17003,194},{1,2960000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,274147},{atk,25361}]
	};
get_lev({3, 99}) -> 
	#{
		id => 3
		,lev => 99
		,loss => [{17003,196},{1,2990000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,279402},{atk,25847}]
	};
get_lev({3, 100}) -> 
	#{
		id => 3
		,lev => 100
		,loss => [{17003,198},{1,3020000}]
		,attr => [{hp_max,284658},{atk,26334}]
	};
get_lev({4, 1}) -> 
	#{
		id => 4
		,lev => 1
		,loss => [{17004,5},{1,50000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,1014},{atk,84}]
	};
get_lev({4, 2}) -> 
	#{
		id => 4
		,lev => 2
		,loss => [{17004,6},{1,80000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,2028},{atk,169}]
	};
get_lev({4, 3}) -> 
	#{
		id => 4
		,lev => 3
		,loss => [{17004,7},{1,110000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,3042},{atk,254}]
	};
get_lev({4, 4}) -> 
	#{
		id => 4
		,lev => 4
		,loss => [{17004,8},{1,140000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,4056},{atk,339}]
	};
get_lev({4, 5}) -> 
	#{
		id => 4
		,lev => 5
		,loss => [{17004,9},{1,170000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,5070},{atk,424}]
	};
get_lev({4, 6}) -> 
	#{
		id => 4
		,lev => 6
		,loss => [{17004,10},{1,200000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,6084},{atk,509}]
	};
get_lev({4, 7}) -> 
	#{
		id => 4
		,lev => 7
		,loss => [{17004,12},{1,230000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,7099},{atk,594}]
	};
get_lev({4, 8}) -> 
	#{
		id => 4
		,lev => 8
		,loss => [{17004,14},{1,260000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,8113},{atk,679}]
	};
get_lev({4, 9}) -> 
	#{
		id => 4
		,lev => 9
		,loss => [{17004,16},{1,290000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,9127},{atk,763}]
	};
get_lev({4, 10}) -> 
	#{
		id => 4
		,lev => 10
		,loss => [{17004,18},{1,320000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,10141},{atk,848}]
	};
get_lev({4, 11}) -> 
	#{
		id => 4
		,lev => 11
		,loss => [{17004,20},{1,350000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,11155},{atk,933}]
	};
get_lev({4, 12}) -> 
	#{
		id => 4
		,lev => 12
		,loss => [{17004,22},{1,380000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,12677},{atk,1061}]
	};
get_lev({4, 13}) -> 
	#{
		id => 4
		,lev => 13
		,loss => [{17004,24},{1,410000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,14198},{atk,1188}]
	};
get_lev({4, 14}) -> 
	#{
		id => 4
		,lev => 14
		,loss => [{17004,26},{1,440000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,15719},{atk,1315}]
	};
get_lev({4, 15}) -> 
	#{
		id => 4
		,lev => 15
		,loss => [{17004,28},{1,470000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,17240},{atk,1443}]
	};
get_lev({4, 16}) -> 
	#{
		id => 4
		,lev => 16
		,loss => [{17004,30},{1,500000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,18762},{atk,1570}]
	};
get_lev({4, 17}) -> 
	#{
		id => 4
		,lev => 17
		,loss => [{17004,32},{1,530000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,20283},{atk,1697}]
	};
get_lev({4, 18}) -> 
	#{
		id => 4
		,lev => 18
		,loss => [{17004,34},{1,560000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,21804},{atk,1825}]
	};
get_lev({4, 19}) -> 
	#{
		id => 4
		,lev => 19
		,loss => [{17004,36},{1,590000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,23325},{atk,1952}]
	};
get_lev({4, 20}) -> 
	#{
		id => 4
		,lev => 20
		,loss => [{17004,38},{1,620000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,24847},{atk,2079}]
	};
get_lev({4, 21}) -> 
	#{
		id => 4
		,lev => 21
		,loss => [{17004,40},{1,650000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,26368},{atk,2207}]
	};
get_lev({4, 22}) -> 
	#{
		id => 4
		,lev => 22
		,loss => [{17004,42},{1,680000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,28396},{atk,2376}]
	};
get_lev({4, 23}) -> 
	#{
		id => 4
		,lev => 23
		,loss => [{17004,44},{1,710000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,30424},{atk,2546}]
	};
get_lev({4, 24}) -> 
	#{
		id => 4
		,lev => 24
		,loss => [{17004,46},{1,740000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,32453},{atk,2716}]
	};
get_lev({4, 25}) -> 
	#{
		id => 4
		,lev => 25
		,loss => [{17004,48},{1,770000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,34481},{atk,2886}]
	};
get_lev({4, 26}) -> 
	#{
		id => 4
		,lev => 26
		,loss => [{17004,50},{1,800000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,36509},{atk,3055}]
	};
get_lev({4, 27}) -> 
	#{
		id => 4
		,lev => 27
		,loss => [{17004,52},{1,830000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,38538},{atk,3225}]
	};
get_lev({4, 28}) -> 
	#{
		id => 4
		,lev => 28
		,loss => [{17004,54},{1,860000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,40566},{atk,3395}]
	};
get_lev({4, 29}) -> 
	#{
		id => 4
		,lev => 29
		,loss => [{17004,56},{1,890000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,42594},{atk,3565}]
	};
get_lev({4, 30}) -> 
	#{
		id => 4
		,lev => 30
		,loss => [{17004,58},{1,920000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,44623},{atk,3734}]
	};
get_lev({4, 31}) -> 
	#{
		id => 4
		,lev => 31
		,loss => [{17004,60},{1,950000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,46651},{atk,3904}]
	};
get_lev({4, 32}) -> 
	#{
		id => 4
		,lev => 32
		,loss => [{17004,62},{1,980000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,49187},{atk,4116}]
	};
get_lev({4, 33}) -> 
	#{
		id => 4
		,lev => 33
		,loss => [{17004,64},{1,1010000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,51722},{atk,4329}]
	};
get_lev({4, 34}) -> 
	#{
		id => 4
		,lev => 34
		,loss => [{17004,66},{1,1040000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,54257},{atk,4541}]
	};
get_lev({4, 35}) -> 
	#{
		id => 4
		,lev => 35
		,loss => [{17004,68},{1,1070000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,56793},{atk,4753}]
	};
get_lev({4, 36}) -> 
	#{
		id => 4
		,lev => 36
		,loss => [{17004,70},{1,1100000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,59328},{atk,4965}]
	};
get_lev({4, 37}) -> 
	#{
		id => 4
		,lev => 37
		,loss => [{17004,72},{1,1130000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,61864},{atk,5178}]
	};
get_lev({4, 38}) -> 
	#{
		id => 4
		,lev => 38
		,loss => [{17004,74},{1,1160000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,64399},{atk,5390}]
	};
get_lev({4, 39}) -> 
	#{
		id => 4
		,lev => 39
		,loss => [{17004,76},{1,1190000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,66934},{atk,5602}]
	};
get_lev({4, 40}) -> 
	#{
		id => 4
		,lev => 40
		,loss => [{17004,78},{1,1220000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,69470},{atk,5814}]
	};
get_lev({4, 41}) -> 
	#{
		id => 4
		,lev => 41
		,loss => [{17004,80},{1,1250000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,72005},{atk,6026}]
	};
get_lev({4, 42}) -> 
	#{
		id => 4
		,lev => 42
		,loss => [{17004,82},{1,1280000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,75048},{atk,6281}]
	};
get_lev({4, 43}) -> 
	#{
		id => 4
		,lev => 43
		,loss => [{17004,84},{1,1310000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,78090},{atk,6536}]
	};
get_lev({4, 44}) -> 
	#{
		id => 4
		,lev => 44
		,loss => [{17004,86},{1,1340000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,81133},{atk,6790}]
	};
get_lev({4, 45}) -> 
	#{
		id => 4
		,lev => 45
		,loss => [{17004,88},{1,1370000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,84175},{atk,7045}]
	};
get_lev({4, 46}) -> 
	#{
		id => 4
		,lev => 46
		,loss => [{17004,90},{1,1400000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,87218},{atk,7300}]
	};
get_lev({4, 47}) -> 
	#{
		id => 4
		,lev => 47
		,loss => [{17004,92},{1,1430000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,90260},{atk,7554}]
	};
get_lev({4, 48}) -> 
	#{
		id => 4
		,lev => 48
		,loss => [{17004,94},{1,1460000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,93303},{atk,7809}]
	};
get_lev({4, 49}) -> 
	#{
		id => 4
		,lev => 49
		,loss => [{17004,96},{1,1490000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,96345},{atk,8064}]
	};
get_lev({4, 50}) -> 
	#{
		id => 4
		,lev => 50
		,loss => [{17004,98},{1,1520000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,99388},{atk,8318}]
	};
get_lev({4, 51}) -> 
	#{
		id => 4
		,lev => 51
		,loss => [{17004,100},{1,1550000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,102430},{atk,8573}]
	};
get_lev({4, 52}) -> 
	#{
		id => 4
		,lev => 52
		,loss => [{17004,102},{1,1580000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,105980},{atk,8870}]
	};
get_lev({4, 53}) -> 
	#{
		id => 4
		,lev => 53
		,loss => [{17004,104},{1,1610000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,109529},{atk,9167}]
	};
get_lev({4, 54}) -> 
	#{
		id => 4
		,lev => 54
		,loss => [{17004,106},{1,1640000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,113079},{atk,9464}]
	};
get_lev({4, 55}) -> 
	#{
		id => 4
		,lev => 55
		,loss => [{17004,108},{1,1670000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,116629},{atk,9761}]
	};
get_lev({4, 56}) -> 
	#{
		id => 4
		,lev => 56
		,loss => [{17004,110},{1,1700000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,120178},{atk,10059}]
	};
get_lev({4, 57}) -> 
	#{
		id => 4
		,lev => 57
		,loss => [{17004,112},{1,1730000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,123728},{atk,10356}]
	};
get_lev({4, 58}) -> 
	#{
		id => 4
		,lev => 58
		,loss => [{17004,114},{1,1760000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,127277},{atk,10653}]
	};
get_lev({4, 59}) -> 
	#{
		id => 4
		,lev => 59
		,loss => [{17004,116},{1,1790000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,130827},{atk,10950}]
	};
get_lev({4, 60}) -> 
	#{
		id => 4
		,lev => 60
		,loss => [{17004,118},{1,1820000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,134377},{atk,11247}]
	};
get_lev({4, 61}) -> 
	#{
		id => 4
		,lev => 61
		,loss => [{17004,120},{1,1850000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,137926},{atk,11544}]
	};
get_lev({4, 62}) -> 
	#{
		id => 4
		,lev => 62
		,loss => [{17004,122},{1,1880000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,141983},{atk,11884}]
	};
get_lev({4, 63}) -> 
	#{
		id => 4
		,lev => 63
		,loss => [{17004,124},{1,1910000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,146039},{atk,12223}]
	};
get_lev({4, 64}) -> 
	#{
		id => 4
		,lev => 64
		,loss => [{17004,126},{1,1940000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,150096},{atk,12563}]
	};
get_lev({4, 65}) -> 
	#{
		id => 4
		,lev => 65
		,loss => [{17004,128},{1,1970000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,154153},{atk,12902}]
	};
get_lev({4, 66}) -> 
	#{
		id => 4
		,lev => 66
		,loss => [{17004,130},{1,2000000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,158209},{atk,13242}]
	};
get_lev({4, 67}) -> 
	#{
		id => 4
		,lev => 67
		,loss => [{17004,132},{1,2030000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,162266},{atk,13581}]
	};
get_lev({4, 68}) -> 
	#{
		id => 4
		,lev => 68
		,loss => [{17004,134},{1,2060000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,166323},{atk,13921}]
	};
get_lev({4, 69}) -> 
	#{
		id => 4
		,lev => 69
		,loss => [{17004,136},{1,2090000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,170379},{atk,14260}]
	};
get_lev({4, 70}) -> 
	#{
		id => 4
		,lev => 70
		,loss => [{17004,138},{1,2120000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,174436},{atk,14600}]
	};
get_lev({4, 71}) -> 
	#{
		id => 4
		,lev => 71
		,loss => [{17004,140},{1,2150000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,178493},{atk,14939}]
	};
get_lev({4, 72}) -> 
	#{
		id => 4
		,lev => 72
		,loss => [{17004,142},{1,2180000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,183056},{atk,15321}]
	};
get_lev({4, 73}) -> 
	#{
		id => 4
		,lev => 73
		,loss => [{17004,144},{1,2210000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,187620},{atk,15703}]
	};
get_lev({4, 74}) -> 
	#{
		id => 4
		,lev => 74
		,loss => [{17004,146},{1,2240000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,192184},{atk,16085}]
	};
get_lev({4, 75}) -> 
	#{
		id => 4
		,lev => 75
		,loss => [{17004,148},{1,2270000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,196748},{atk,16467}]
	};
get_lev({4, 76}) -> 
	#{
		id => 4
		,lev => 76
		,loss => [{17004,150},{1,2300000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,201311},{atk,16849}]
	};
get_lev({4, 77}) -> 
	#{
		id => 4
		,lev => 77
		,loss => [{17004,152},{1,2330000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,205875},{atk,17231}]
	};
get_lev({4, 78}) -> 
	#{
		id => 4
		,lev => 78
		,loss => [{17004,154},{1,2360000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,210439},{atk,17613}]
	};
get_lev({4, 79}) -> 
	#{
		id => 4
		,lev => 79
		,loss => [{17004,156},{1,2390000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,215003},{atk,17995}]
	};
get_lev({4, 80}) -> 
	#{
		id => 4
		,lev => 80
		,loss => [{17004,158},{1,2420000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,219566},{atk,18377}]
	};
get_lev({4, 81}) -> 
	#{
		id => 4
		,lev => 81
		,loss => [{17004,160},{1,2450000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,224130},{atk,18759}]
	};
get_lev({4, 82}) -> 
	#{
		id => 4
		,lev => 82
		,loss => [{17004,162},{1,2480000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,229201},{atk,19184}]
	};
get_lev({4, 83}) -> 
	#{
		id => 4
		,lev => 83
		,loss => [{17004,164},{1,2510000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,234272},{atk,19608}]
	};
get_lev({4, 84}) -> 
	#{
		id => 4
		,lev => 84
		,loss => [{17004,166},{1,2540000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,239343},{atk,20033}]
	};
get_lev({4, 85}) -> 
	#{
		id => 4
		,lev => 85
		,loss => [{17004,168},{1,2570000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,244414},{atk,20457}]
	};
get_lev({4, 86}) -> 
	#{
		id => 4
		,lev => 86
		,loss => [{17004,170},{1,2600000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,249484},{atk,20881}]
	};
get_lev({4, 87}) -> 
	#{
		id => 4
		,lev => 87
		,loss => [{17004,172},{1,2630000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,254555},{atk,21306}]
	};
get_lev({4, 88}) -> 
	#{
		id => 4
		,lev => 88
		,loss => [{17004,174},{1,2660000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,259626},{atk,21730}]
	};
get_lev({4, 89}) -> 
	#{
		id => 4
		,lev => 89
		,loss => [{17004,176},{1,2690000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,264697},{atk,22155}]
	};
get_lev({4, 90}) -> 
	#{
		id => 4
		,lev => 90
		,loss => [{17004,178},{1,2720000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,269768},{atk,22579}]
	};
get_lev({4, 91}) -> 
	#{
		id => 4
		,lev => 91
		,loss => [{17004,180},{1,2750000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,274839},{atk,23004}]
	};
get_lev({4, 92}) -> 
	#{
		id => 4
		,lev => 92
		,loss => [{17004,182},{1,2780000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,280924},{atk,23513}]
	};
get_lev({4, 93}) -> 
	#{
		id => 4
		,lev => 93
		,loss => [{17004,184},{1,2810000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,287009},{atk,24022}]
	};
get_lev({4, 94}) -> 
	#{
		id => 4
		,lev => 94
		,loss => [{17004,186},{1,2840000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,293094},{atk,24532}]
	};
get_lev({4, 95}) -> 
	#{
		id => 4
		,lev => 95
		,loss => [{17004,188},{1,2870000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,299179},{atk,25041}]
	};
get_lev({4, 96}) -> 
	#{
		id => 4
		,lev => 96
		,loss => [{17004,190},{1,2900000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,305264},{atk,25550}]
	};
get_lev({4, 97}) -> 
	#{
		id => 4
		,lev => 97
		,loss => [{17004,192},{1,2930000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,311349},{atk,26060}]
	};
get_lev({4, 98}) -> 
	#{
		id => 4
		,lev => 98
		,loss => [{17004,194},{1,2960000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,317434},{atk,26569}]
	};
get_lev({4, 99}) -> 
	#{
		id => 4
		,lev => 99
		,loss => [{17004,196},{1,2990000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,323519},{atk,27078}]
	};
get_lev({4, 100}) -> 
	#{
		id => 4
		,lev => 100
		,loss => [{17004,198},{1,3020000}]
		,attr => [{hp_max,329604},{atk,27588}]
	};
get_lev({5, 1}) -> 
	#{
		id => 5
		,lev => 1
		,loss => [{17005,5},{1,50000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,1014},{atk,84}]
	};
get_lev({5, 2}) -> 
	#{
		id => 5
		,lev => 2
		,loss => [{17005,6},{1,80000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,2028},{atk,169}]
	};
get_lev({5, 3}) -> 
	#{
		id => 5
		,lev => 3
		,loss => [{17005,7},{1,110000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,3042},{atk,254}]
	};
get_lev({5, 4}) -> 
	#{
		id => 5
		,lev => 4
		,loss => [{17005,8},{1,140000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,4056},{atk,339}]
	};
get_lev({5, 5}) -> 
	#{
		id => 5
		,lev => 5
		,loss => [{17005,9},{1,170000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,5070},{atk,424}]
	};
get_lev({5, 6}) -> 
	#{
		id => 5
		,lev => 6
		,loss => [{17005,10},{1,200000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,6084},{atk,509}]
	};
get_lev({5, 7}) -> 
	#{
		id => 5
		,lev => 7
		,loss => [{17005,12},{1,230000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,7099},{atk,594}]
	};
get_lev({5, 8}) -> 
	#{
		id => 5
		,lev => 8
		,loss => [{17005,14},{1,260000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,8113},{atk,679}]
	};
get_lev({5, 9}) -> 
	#{
		id => 5
		,lev => 9
		,loss => [{17005,16},{1,290000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,9127},{atk,763}]
	};
get_lev({5, 10}) -> 
	#{
		id => 5
		,lev => 10
		,loss => [{17005,18},{1,320000}]
		,exp => 10
		,total_exp => 20
		,exp_attr => [{hp_max,50},{atk,5}]
		,attr => [{hp_max,10141},{atk,848}]
	};
get_lev({5, 11}) -> 
	#{
		id => 5
		,lev => 11
		,loss => [{17005,20},{1,350000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,11155},{atk,933}]
	};
get_lev({5, 12}) -> 
	#{
		id => 5
		,lev => 12
		,loss => [{17005,22},{1,380000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,12677},{atk,1061}]
	};
get_lev({5, 13}) -> 
	#{
		id => 5
		,lev => 13
		,loss => [{17005,24},{1,410000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,14198},{atk,1188}]
	};
get_lev({5, 14}) -> 
	#{
		id => 5
		,lev => 14
		,loss => [{17005,26},{1,440000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,15719},{atk,1315}]
	};
get_lev({5, 15}) -> 
	#{
		id => 5
		,lev => 15
		,loss => [{17005,28},{1,470000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,17240},{atk,1443}]
	};
get_lev({5, 16}) -> 
	#{
		id => 5
		,lev => 16
		,loss => [{17005,30},{1,500000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,18762},{atk,1570}]
	};
get_lev({5, 17}) -> 
	#{
		id => 5
		,lev => 17
		,loss => [{17005,32},{1,530000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,20283},{atk,1697}]
	};
get_lev({5, 18}) -> 
	#{
		id => 5
		,lev => 18
		,loss => [{17005,34},{1,560000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,21804},{atk,1825}]
	};
get_lev({5, 19}) -> 
	#{
		id => 5
		,lev => 19
		,loss => [{17005,36},{1,590000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,23325},{atk,1952}]
	};
get_lev({5, 20}) -> 
	#{
		id => 5
		,lev => 20
		,loss => [{17005,38},{1,620000}]
		,exp => 10
		,total_exp => 30
		,exp_attr => [{hp_max,55},{atk,5}]
		,attr => [{hp_max,24847},{atk,2079}]
	};
get_lev({5, 21}) -> 
	#{
		id => 5
		,lev => 21
		,loss => [{17005,40},{1,650000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,26368},{atk,2207}]
	};
get_lev({5, 22}) -> 
	#{
		id => 5
		,lev => 22
		,loss => [{17005,42},{1,680000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,28396},{atk,2376}]
	};
get_lev({5, 23}) -> 
	#{
		id => 5
		,lev => 23
		,loss => [{17005,44},{1,710000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,30424},{atk,2546}]
	};
get_lev({5, 24}) -> 
	#{
		id => 5
		,lev => 24
		,loss => [{17005,46},{1,740000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,32453},{atk,2716}]
	};
get_lev({5, 25}) -> 
	#{
		id => 5
		,lev => 25
		,loss => [{17005,48},{1,770000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,34481},{atk,2886}]
	};
get_lev({5, 26}) -> 
	#{
		id => 5
		,lev => 26
		,loss => [{17005,50},{1,800000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,36509},{atk,3055}]
	};
get_lev({5, 27}) -> 
	#{
		id => 5
		,lev => 27
		,loss => [{17005,52},{1,830000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,38538},{atk,3225}]
	};
get_lev({5, 28}) -> 
	#{
		id => 5
		,lev => 28
		,loss => [{17005,54},{1,860000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,40566},{atk,3395}]
	};
get_lev({5, 29}) -> 
	#{
		id => 5
		,lev => 29
		,loss => [{17005,56},{1,890000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,42594},{atk,3565}]
	};
get_lev({5, 30}) -> 
	#{
		id => 5
		,lev => 30
		,loss => [{17005,58},{1,920000}]
		,exp => 10
		,total_exp => 40
		,exp_attr => [{hp_max,60},{atk,6}]
		,attr => [{hp_max,44623},{atk,3734}]
	};
get_lev({5, 31}) -> 
	#{
		id => 5
		,lev => 31
		,loss => [{17005,60},{1,950000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,46651},{atk,3904}]
	};
get_lev({5, 32}) -> 
	#{
		id => 5
		,lev => 32
		,loss => [{17005,62},{1,980000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,49187},{atk,4116}]
	};
get_lev({5, 33}) -> 
	#{
		id => 5
		,lev => 33
		,loss => [{17005,64},{1,1010000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,51722},{atk,4329}]
	};
get_lev({5, 34}) -> 
	#{
		id => 5
		,lev => 34
		,loss => [{17005,66},{1,1040000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,54257},{atk,4541}]
	};
get_lev({5, 35}) -> 
	#{
		id => 5
		,lev => 35
		,loss => [{17005,68},{1,1070000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,56793},{atk,4753}]
	};
get_lev({5, 36}) -> 
	#{
		id => 5
		,lev => 36
		,loss => [{17005,70},{1,1100000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,59328},{atk,4965}]
	};
get_lev({5, 37}) -> 
	#{
		id => 5
		,lev => 37
		,loss => [{17005,72},{1,1130000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,61864},{atk,5178}]
	};
get_lev({5, 38}) -> 
	#{
		id => 5
		,lev => 38
		,loss => [{17005,74},{1,1160000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,64399},{atk,5390}]
	};
get_lev({5, 39}) -> 
	#{
		id => 5
		,lev => 39
		,loss => [{17005,76},{1,1190000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,66934},{atk,5602}]
	};
get_lev({5, 40}) -> 
	#{
		id => 5
		,lev => 40
		,loss => [{17005,78},{1,1220000}]
		,exp => 10
		,total_exp => 50
		,exp_attr => [{hp_max,65},{atk,6}]
		,attr => [{hp_max,69470},{atk,5814}]
	};
get_lev({5, 41}) -> 
	#{
		id => 5
		,lev => 41
		,loss => [{17005,80},{1,1250000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,72005},{atk,6026}]
	};
get_lev({5, 42}) -> 
	#{
		id => 5
		,lev => 42
		,loss => [{17005,82},{1,1280000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,75048},{atk,6281}]
	};
get_lev({5, 43}) -> 
	#{
		id => 5
		,lev => 43
		,loss => [{17005,84},{1,1310000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,78090},{atk,6536}]
	};
get_lev({5, 44}) -> 
	#{
		id => 5
		,lev => 44
		,loss => [{17005,86},{1,1340000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,81133},{atk,6790}]
	};
get_lev({5, 45}) -> 
	#{
		id => 5
		,lev => 45
		,loss => [{17005,88},{1,1370000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,84175},{atk,7045}]
	};
get_lev({5, 46}) -> 
	#{
		id => 5
		,lev => 46
		,loss => [{17005,90},{1,1400000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,87218},{atk,7300}]
	};
get_lev({5, 47}) -> 
	#{
		id => 5
		,lev => 47
		,loss => [{17005,92},{1,1430000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,90260},{atk,7554}]
	};
get_lev({5, 48}) -> 
	#{
		id => 5
		,lev => 48
		,loss => [{17005,94},{1,1460000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,93303},{atk,7809}]
	};
get_lev({5, 49}) -> 
	#{
		id => 5
		,lev => 49
		,loss => [{17005,96},{1,1490000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,96345},{atk,8064}]
	};
get_lev({5, 50}) -> 
	#{
		id => 5
		,lev => 50
		,loss => [{17005,98},{1,1520000}]
		,exp => 10
		,total_exp => 60
		,exp_attr => [{hp_max,70},{atk,7}]
		,attr => [{hp_max,99388},{atk,8318}]
	};
get_lev({5, 51}) -> 
	#{
		id => 5
		,lev => 51
		,loss => [{17005,100},{1,1550000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,102430},{atk,8573}]
	};
get_lev({5, 52}) -> 
	#{
		id => 5
		,lev => 52
		,loss => [{17005,102},{1,1580000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,105980},{atk,8870}]
	};
get_lev({5, 53}) -> 
	#{
		id => 5
		,lev => 53
		,loss => [{17005,104},{1,1610000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,109529},{atk,9167}]
	};
get_lev({5, 54}) -> 
	#{
		id => 5
		,lev => 54
		,loss => [{17005,106},{1,1640000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,113079},{atk,9464}]
	};
get_lev({5, 55}) -> 
	#{
		id => 5
		,lev => 55
		,loss => [{17005,108},{1,1670000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,116629},{atk,9761}]
	};
get_lev({5, 56}) -> 
	#{
		id => 5
		,lev => 56
		,loss => [{17005,110},{1,1700000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,120178},{atk,10059}]
	};
get_lev({5, 57}) -> 
	#{
		id => 5
		,lev => 57
		,loss => [{17005,112},{1,1730000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,123728},{atk,10356}]
	};
get_lev({5, 58}) -> 
	#{
		id => 5
		,lev => 58
		,loss => [{17005,114},{1,1760000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,127277},{atk,10653}]
	};
get_lev({5, 59}) -> 
	#{
		id => 5
		,lev => 59
		,loss => [{17005,116},{1,1790000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,130827},{atk,10950}]
	};
get_lev({5, 60}) -> 
	#{
		id => 5
		,lev => 60
		,loss => [{17005,118},{1,1820000}]
		,exp => 10
		,total_exp => 70
		,exp_attr => [{hp_max,75},{atk,7}]
		,attr => [{hp_max,134377},{atk,11247}]
	};
get_lev({5, 61}) -> 
	#{
		id => 5
		,lev => 61
		,loss => [{17005,120},{1,1850000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,137926},{atk,11544}]
	};
get_lev({5, 62}) -> 
	#{
		id => 5
		,lev => 62
		,loss => [{17005,122},{1,1880000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,141983},{atk,11884}]
	};
get_lev({5, 63}) -> 
	#{
		id => 5
		,lev => 63
		,loss => [{17005,124},{1,1910000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,146039},{atk,12223}]
	};
get_lev({5, 64}) -> 
	#{
		id => 5
		,lev => 64
		,loss => [{17005,126},{1,1940000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,150096},{atk,12563}]
	};
get_lev({5, 65}) -> 
	#{
		id => 5
		,lev => 65
		,loss => [{17005,128},{1,1970000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,154153},{atk,12902}]
	};
get_lev({5, 66}) -> 
	#{
		id => 5
		,lev => 66
		,loss => [{17005,130},{1,2000000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,158209},{atk,13242}]
	};
get_lev({5, 67}) -> 
	#{
		id => 5
		,lev => 67
		,loss => [{17005,132},{1,2030000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,162266},{atk,13581}]
	};
get_lev({5, 68}) -> 
	#{
		id => 5
		,lev => 68
		,loss => [{17005,134},{1,2060000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,166323},{atk,13921}]
	};
get_lev({5, 69}) -> 
	#{
		id => 5
		,lev => 69
		,loss => [{17005,136},{1,2090000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,170379},{atk,14260}]
	};
get_lev({5, 70}) -> 
	#{
		id => 5
		,lev => 70
		,loss => [{17005,138},{1,2120000}]
		,exp => 10
		,total_exp => 80
		,exp_attr => [{hp_max,80},{atk,8}]
		,attr => [{hp_max,174436},{atk,14600}]
	};
get_lev({5, 71}) -> 
	#{
		id => 5
		,lev => 71
		,loss => [{17005,140},{1,2150000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,178493},{atk,14939}]
	};
get_lev({5, 72}) -> 
	#{
		id => 5
		,lev => 72
		,loss => [{17005,142},{1,2180000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,183056},{atk,15321}]
	};
get_lev({5, 73}) -> 
	#{
		id => 5
		,lev => 73
		,loss => [{17005,144},{1,2210000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,187620},{atk,15703}]
	};
get_lev({5, 74}) -> 
	#{
		id => 5
		,lev => 74
		,loss => [{17005,146},{1,2240000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,192184},{atk,16085}]
	};
get_lev({5, 75}) -> 
	#{
		id => 5
		,lev => 75
		,loss => [{17005,148},{1,2270000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,196748},{atk,16467}]
	};
get_lev({5, 76}) -> 
	#{
		id => 5
		,lev => 76
		,loss => [{17005,150},{1,2300000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,201311},{atk,16849}]
	};
get_lev({5, 77}) -> 
	#{
		id => 5
		,lev => 77
		,loss => [{17005,152},{1,2330000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,205875},{atk,17231}]
	};
get_lev({5, 78}) -> 
	#{
		id => 5
		,lev => 78
		,loss => [{17005,154},{1,2360000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,210439},{atk,17613}]
	};
get_lev({5, 79}) -> 
	#{
		id => 5
		,lev => 79
		,loss => [{17005,156},{1,2390000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,215003},{atk,17995}]
	};
get_lev({5, 80}) -> 
	#{
		id => 5
		,lev => 80
		,loss => [{17005,158},{1,2420000}]
		,exp => 10
		,total_exp => 90
		,exp_attr => [{hp_max,85},{atk,8}]
		,attr => [{hp_max,219566},{atk,18377}]
	};
get_lev({5, 81}) -> 
	#{
		id => 5
		,lev => 81
		,loss => [{17005,160},{1,2450000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,224130},{atk,18759}]
	};
get_lev({5, 82}) -> 
	#{
		id => 5
		,lev => 82
		,loss => [{17005,162},{1,2480000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,229201},{atk,19184}]
	};
get_lev({5, 83}) -> 
	#{
		id => 5
		,lev => 83
		,loss => [{17005,164},{1,2510000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,234272},{atk,19608}]
	};
get_lev({5, 84}) -> 
	#{
		id => 5
		,lev => 84
		,loss => [{17005,166},{1,2540000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,239343},{atk,20033}]
	};
get_lev({5, 85}) -> 
	#{
		id => 5
		,lev => 85
		,loss => [{17005,168},{1,2570000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,244414},{atk,20457}]
	};
get_lev({5, 86}) -> 
	#{
		id => 5
		,lev => 86
		,loss => [{17005,170},{1,2600000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,249484},{atk,20881}]
	};
get_lev({5, 87}) -> 
	#{
		id => 5
		,lev => 87
		,loss => [{17005,172},{1,2630000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,254555},{atk,21306}]
	};
get_lev({5, 88}) -> 
	#{
		id => 5
		,lev => 88
		,loss => [{17005,174},{1,2660000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,259626},{atk,21730}]
	};
get_lev({5, 89}) -> 
	#{
		id => 5
		,lev => 89
		,loss => [{17005,176},{1,2690000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,264697},{atk,22155}]
	};
get_lev({5, 90}) -> 
	#{
		id => 5
		,lev => 90
		,loss => [{17005,178},{1,2720000}]
		,exp => 10
		,total_exp => 100
		,exp_attr => [{hp_max,90},{atk,9}]
		,attr => [{hp_max,269768},{atk,22579}]
	};
get_lev({5, 91}) -> 
	#{
		id => 5
		,lev => 91
		,loss => [{17005,180},{1,2750000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,274839},{atk,23004}]
	};
get_lev({5, 92}) -> 
	#{
		id => 5
		,lev => 92
		,loss => [{17005,182},{1,2780000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,280924},{atk,23513}]
	};
get_lev({5, 93}) -> 
	#{
		id => 5
		,lev => 93
		,loss => [{17005,184},{1,2810000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,287009},{atk,24022}]
	};
get_lev({5, 94}) -> 
	#{
		id => 5
		,lev => 94
		,loss => [{17005,186},{1,2840000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,293094},{atk,24532}]
	};
get_lev({5, 95}) -> 
	#{
		id => 5
		,lev => 95
		,loss => [{17005,188},{1,2870000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,299179},{atk,25041}]
	};
get_lev({5, 96}) -> 
	#{
		id => 5
		,lev => 96
		,loss => [{17005,190},{1,2900000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,305264},{atk,25550}]
	};
get_lev({5, 97}) -> 
	#{
		id => 5
		,lev => 97
		,loss => [{17005,192},{1,2930000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,311349},{atk,26060}]
	};
get_lev({5, 98}) -> 
	#{
		id => 5
		,lev => 98
		,loss => [{17005,194},{1,2960000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,317434},{atk,26569}]
	};
get_lev({5, 99}) -> 
	#{
		id => 5
		,lev => 99
		,loss => [{17005,196},{1,2990000}]
		,exp => 10
		,total_exp => 120
		,exp_attr => [{hp_max,95},{atk,9}]
		,attr => [{hp_max,323519},{atk,27078}]
	};
get_lev({5, 100}) -> 
	#{
		id => 5
		,lev => 100
		,loss => [{17005,198},{1,3020000}]
		,attr => [{hp_max,329604},{atk,27588}]
	};
get_lev(_Info)-> ?ERR("get_lev_data_not_exist===>~w", [_Info]), undefined.

get_step({1, 0}) -> 
	#{
		id => 1
		,step => 0
	};
get_step({1, 1}) -> 
	#{
		id => 1
		,step => 1
		,conds => [{lev,10}]
		,loss_rand => [{1,4,1}]
		,loss_items => [{17011,50}]
		,dynamic_attr => [{hp_max_per,50},{atk_per,50}]
	};
get_step({1, 2}) -> 
	#{
		id => 1
		,step => 2
		,conds => [{lev,20}]
		,loss_rand => [{1,4,3}]
		,loss_items => [{17011,100}]
		,dynamic_attr => [{hp_max_per,100},{atk_per,100}]
	};
get_step({1, 3}) -> 
	#{
		id => 1
		,step => 3
		,conds => [{lev,30}]
		,loss_rand => [{1,5,1}]
		,loss_items => [{17011,200}]
		,dynamic_attr => [{hp_max_per,150},{atk_per,150}]
		,fixed_attr => [{speed,5}]
	};
get_step({1, 4}) -> 
	#{
		id => 1
		,step => 4
		,conds => [{lev,40}]
		,loss_rand => [{1,5,2}]
		,loss_items => [{17011,400}]
		,dynamic_attr => [{hp_max_per,200},{atk_per,200}]
		,fixed_attr => [{speed,10}]
	};
get_step({1, 5}) -> 
	#{
		id => 1
		,step => 5
		,conds => [{lev,50}]
		,loss_rand => [{1,5,3}]
		,loss_items => [{17011,600}]
		,dynamic_attr => [{hp_max_per,250},{atk_per,250}]
		,fixed_attr => [{speed,15}]
	};
get_step({1, 6}) -> 
	#{
		id => 1
		,step => 6
		,conds => [{lev,60}]
		,loss_rand => [{1,6,1}]
		,loss_items => [{17011,900}]
		,dynamic_attr => [{hp_max_per,300},{atk_per,300}]
		,fixed_attr => [{speed,20}]
	};
get_step({1, 7}) -> 
	#{
		id => 1
		,step => 7
		,conds => [{lev,70}]
		,loss_rand => [{1,7,1}]
		,loss_items => [{17011,1200}]
		,dynamic_attr => [{hp_max_per,350},{atk_per,350}]
		,fixed_attr => [{speed,30}]
	};
get_step({1, 8}) -> 
	#{
		id => 1
		,step => 8
		,conds => [{lev,80}]
		,loss_rand => [{1,8,1}]
		,loss_items => [{17011,1500}]
		,dynamic_attr => [{hp_max_per,400},{atk_per,400}]
		,fixed_attr => [{speed,40}]
	};
get_step({1, 9}) -> 
	#{
		id => 1
		,step => 9
		,conds => [{lev,90}]
		,loss_rand => [{1,9,1}]
		,loss_items => [{17011,1800}]
		,dynamic_attr => [{hp_max_per,500},{atk_per,500}]
		,fixed_attr => [{speed,55}]
	};
get_step({1, 10}) -> 
	#{
		id => 1
		,step => 10
		,conds => [{lev,100}]
		,loss_rand => [{1,10,1}]
		,loss_items => [{17011,2200}]
		,dynamic_attr => [{hp_max_per,600},{atk_per,600}]
		,fixed_attr => [{speed,75}]
	};
get_step({2, 0}) -> 
	#{
		id => 2
		,step => 0
	};
get_step({2, 1}) -> 
	#{
		id => 2
		,step => 1
		,conds => [{lev,10}]
		,loss_rand => [{2,4,1}]
		,loss_items => [{17011,50}]
		,dynamic_attr => [{hp_max_per,50},{atk_per,50}]
	};
get_step({2, 2}) -> 
	#{
		id => 2
		,step => 2
		,conds => [{lev,20}]
		,loss_rand => [{2,4,3}]
		,loss_items => [{17011,100}]
		,dynamic_attr => [{hp_max_per,100},{atk_per,100}]
	};
get_step({2, 3}) -> 
	#{
		id => 2
		,step => 3
		,conds => [{lev,30}]
		,loss_rand => [{2,5,1}]
		,loss_items => [{17011,200}]
		,dynamic_attr => [{hp_max_per,150},{atk_per,150}]
		,fixed_attr => [{speed,5}]
	};
get_step({2, 4}) -> 
	#{
		id => 2
		,step => 4
		,conds => [{lev,40}]
		,loss_rand => [{2,5,2}]
		,loss_items => [{17011,400}]
		,dynamic_attr => [{hp_max_per,200},{atk_per,200}]
		,fixed_attr => [{speed,10}]
	};
get_step({2, 5}) -> 
	#{
		id => 2
		,step => 5
		,conds => [{lev,50}]
		,loss_rand => [{2,5,3}]
		,loss_items => [{17011,600}]
		,dynamic_attr => [{hp_max_per,250},{atk_per,250}]
		,fixed_attr => [{speed,15}]
	};
get_step({2, 6}) -> 
	#{
		id => 2
		,step => 6
		,conds => [{lev,60}]
		,loss_rand => [{2,6,1}]
		,loss_items => [{17011,900}]
		,dynamic_attr => [{hp_max_per,300},{atk_per,300}]
		,fixed_attr => [{speed,20}]
	};
get_step({2, 7}) -> 
	#{
		id => 2
		,step => 7
		,conds => [{lev,70}]
		,loss_rand => [{2,7,1}]
		,loss_items => [{17011,1200}]
		,dynamic_attr => [{hp_max_per,350},{atk_per,350}]
		,fixed_attr => [{speed,30}]
	};
get_step({2, 8}) -> 
	#{
		id => 2
		,step => 8
		,conds => [{lev,80}]
		,loss_rand => [{2,8,1}]
		,loss_items => [{17011,1500}]
		,dynamic_attr => [{hp_max_per,400},{atk_per,400}]
		,fixed_attr => [{speed,40}]
	};
get_step({2, 9}) -> 
	#{
		id => 2
		,step => 9
		,conds => [{lev,90}]
		,loss_rand => [{2,9,1}]
		,loss_items => [{17011,1800}]
		,dynamic_attr => [{hp_max_per,500},{atk_per,500}]
		,fixed_attr => [{speed,55}]
	};
get_step({2, 10}) -> 
	#{
		id => 2
		,step => 10
		,conds => [{lev,100}]
		,loss_rand => [{2,10,1}]
		,loss_items => [{17011,2200}]
		,dynamic_attr => [{hp_max_per,600},{atk_per,600}]
		,fixed_attr => [{speed,75}]
	};
get_step({3, 0}) -> 
	#{
		id => 3
		,step => 0
	};
get_step({3, 1}) -> 
	#{
		id => 3
		,step => 1
		,conds => [{lev,10}]
		,loss_rand => [{3,4,1}]
		,loss_items => [{17011,50}]
		,dynamic_attr => [{hp_max_per,50},{atk_per,50}]
	};
get_step({3, 2}) -> 
	#{
		id => 3
		,step => 2
		,conds => [{lev,20}]
		,loss_rand => [{3,4,3}]
		,loss_items => [{17011,100}]
		,dynamic_attr => [{hp_max_per,100},{atk_per,100}]
	};
get_step({3, 3}) -> 
	#{
		id => 3
		,step => 3
		,conds => [{lev,30}]
		,loss_rand => [{3,5,1}]
		,loss_items => [{17011,200}]
		,dynamic_attr => [{hp_max_per,150},{atk_per,150}]
		,fixed_attr => [{speed,5}]
	};
get_step({3, 4}) -> 
	#{
		id => 3
		,step => 4
		,conds => [{lev,40}]
		,loss_rand => [{3,5,2}]
		,loss_items => [{17011,400}]
		,dynamic_attr => [{hp_max_per,200},{atk_per,200}]
		,fixed_attr => [{speed,10}]
	};
get_step({3, 5}) -> 
	#{
		id => 3
		,step => 5
		,conds => [{lev,50}]
		,loss_rand => [{3,5,3}]
		,loss_items => [{17011,600}]
		,dynamic_attr => [{hp_max_per,250},{atk_per,250}]
		,fixed_attr => [{speed,15}]
	};
get_step({3, 6}) -> 
	#{
		id => 3
		,step => 6
		,conds => [{lev,60}]
		,loss_rand => [{3,6,1}]
		,loss_items => [{17011,900}]
		,dynamic_attr => [{hp_max_per,300},{atk_per,300}]
		,fixed_attr => [{speed,20}]
	};
get_step({3, 7}) -> 
	#{
		id => 3
		,step => 7
		,conds => [{lev,70}]
		,loss_rand => [{3,7,1}]
		,loss_items => [{17011,1200}]
		,dynamic_attr => [{hp_max_per,350},{atk_per,350}]
		,fixed_attr => [{speed,30}]
	};
get_step({3, 8}) -> 
	#{
		id => 3
		,step => 8
		,conds => [{lev,80}]
		,loss_rand => [{3,8,1}]
		,loss_items => [{17011,1500}]
		,dynamic_attr => [{hp_max_per,400},{atk_per,400}]
		,fixed_attr => [{speed,40}]
	};
get_step({3, 9}) -> 
	#{
		id => 3
		,step => 9
		,conds => [{lev,90}]
		,loss_rand => [{3,9,1}]
		,loss_items => [{17011,1800}]
		,dynamic_attr => [{hp_max_per,500},{atk_per,500}]
		,fixed_attr => [{speed,55}]
	};
get_step({3, 10}) -> 
	#{
		id => 3
		,step => 10
		,conds => [{lev,100}]
		,loss_rand => [{3,10,1}]
		,loss_items => [{17011,2200}]
		,dynamic_attr => [{hp_max_per,600},{atk_per,600}]
		,fixed_attr => [{speed,75}]
	};
get_step({4, 0}) -> 
	#{
		id => 4
		,step => 0
	};
get_step({4, 1}) -> 
	#{
		id => 4
		,step => 1
		,conds => [{lev,10}]
		,loss_rand => [{4,4,1}]
		,loss_items => [{17011,50}]
		,dynamic_attr => [{hp_max_per,50},{atk_per,50}]
	};
get_step({4, 2}) -> 
	#{
		id => 4
		,step => 2
		,conds => [{lev,20}]
		,loss_rand => [{4,4,3}]
		,loss_items => [{17011,100}]
		,dynamic_attr => [{hp_max_per,100},{atk_per,100}]
	};
get_step({4, 3}) -> 
	#{
		id => 4
		,step => 3
		,conds => [{lev,30}]
		,loss_rand => [{4,5,1}]
		,loss_items => [{17011,200}]
		,dynamic_attr => [{hp_max_per,150},{atk_per,150}]
		,fixed_attr => [{speed,5}]
	};
get_step({4, 4}) -> 
	#{
		id => 4
		,step => 4
		,conds => [{lev,40}]
		,loss_rand => [{4,5,2}]
		,loss_items => [{17011,400}]
		,dynamic_attr => [{hp_max_per,200},{atk_per,200}]
		,fixed_attr => [{speed,10}]
	};
get_step({4, 5}) -> 
	#{
		id => 4
		,step => 5
		,conds => [{lev,50}]
		,loss_rand => [{4,5,3}]
		,loss_items => [{17011,600}]
		,dynamic_attr => [{hp_max_per,250},{atk_per,250}]
		,fixed_attr => [{speed,15}]
	};
get_step({4, 6}) -> 
	#{
		id => 4
		,step => 6
		,conds => [{lev,60}]
		,loss_rand => [{4,6,1}]
		,loss_items => [{17011,900}]
		,dynamic_attr => [{hp_max_per,300},{atk_per,300}]
		,fixed_attr => [{speed,20}]
	};
get_step({4, 7}) -> 
	#{
		id => 4
		,step => 7
		,conds => [{lev,70}]
		,loss_rand => [{4,7,1}]
		,loss_items => [{17011,1200}]
		,dynamic_attr => [{hp_max_per,350},{atk_per,350}]
		,fixed_attr => [{speed,30}]
	};
get_step({4, 8}) -> 
	#{
		id => 4
		,step => 8
		,conds => [{lev,80}]
		,loss_rand => [{4,8,1}]
		,loss_items => [{17011,1500}]
		,dynamic_attr => [{hp_max_per,400},{atk_per,400}]
		,fixed_attr => [{speed,40}]
	};
get_step({4, 9}) -> 
	#{
		id => 4
		,step => 9
		,conds => [{lev,90}]
		,loss_rand => [{4,9,1}]
		,loss_items => [{17011,1800}]
		,dynamic_attr => [{hp_max_per,500},{atk_per,500}]
		,fixed_attr => [{speed,55}]
	};
get_step({4, 10}) -> 
	#{
		id => 4
		,step => 10
		,conds => [{lev,100}]
		,loss_rand => [{4,10,1}]
		,loss_items => [{17011,2200}]
		,dynamic_attr => [{hp_max_per,600},{atk_per,600}]
		,fixed_attr => [{speed,75}]
	};
get_step({5, 0}) -> 
	#{
		id => 5
		,step => 0
	};
get_step({5, 1}) -> 
	#{
		id => 5
		,step => 1
		,conds => [{lev,10}]
		,loss_rand => [{5,4,1}]
		,loss_items => [{17011,50}]
		,dynamic_attr => [{hp_max_per,50},{atk_per,50}]
	};
get_step({5, 2}) -> 
	#{
		id => 5
		,step => 2
		,conds => [{lev,20}]
		,loss_rand => [{5,4,3}]
		,loss_items => [{17011,100}]
		,dynamic_attr => [{hp_max_per,100},{atk_per,100}]
	};
get_step({5, 3}) -> 
	#{
		id => 5
		,step => 3
		,conds => [{lev,30}]
		,loss_rand => [{5,5,1}]
		,loss_items => [{17011,200}]
		,dynamic_attr => [{hp_max_per,150},{atk_per,150}]
		,fixed_attr => [{speed,5}]
	};
get_step({5, 4}) -> 
	#{
		id => 5
		,step => 4
		,conds => [{lev,40}]
		,loss_rand => [{5,5,2}]
		,loss_items => [{17011,400}]
		,dynamic_attr => [{hp_max_per,200},{atk_per,200}]
		,fixed_attr => [{speed,10}]
	};
get_step({5, 5}) -> 
	#{
		id => 5
		,step => 5
		,conds => [{lev,50}]
		,loss_rand => [{5,5,3}]
		,loss_items => [{17011,600}]
		,dynamic_attr => [{hp_max_per,250},{atk_per,250}]
		,fixed_attr => [{speed,15}]
	};
get_step({5, 6}) -> 
	#{
		id => 5
		,step => 6
		,conds => [{lev,60}]
		,loss_rand => [{5,6,1}]
		,loss_items => [{17011,900}]
		,dynamic_attr => [{hp_max_per,300},{atk_per,300}]
		,fixed_attr => [{speed,20}]
	};
get_step({5, 7}) -> 
	#{
		id => 5
		,step => 7
		,conds => [{lev,70}]
		,loss_rand => [{5,7,1}]
		,loss_items => [{17011,1200}]
		,dynamic_attr => [{hp_max_per,350},{atk_per,350}]
		,fixed_attr => [{speed,30}]
	};
get_step({5, 8}) -> 
	#{
		id => 5
		,step => 8
		,conds => [{lev,80}]
		,loss_rand => [{5,8,1}]
		,loss_items => [{17011,1500}]
		,dynamic_attr => [{hp_max_per,400},{atk_per,400}]
		,fixed_attr => [{speed,40}]
	};
get_step({5, 9}) -> 
	#{
		id => 5
		,step => 9
		,conds => [{lev,90}]
		,loss_rand => [{5,9,1}]
		,loss_items => [{17011,1800}]
		,dynamic_attr => [{hp_max_per,500},{atk_per,500}]
		,fixed_attr => [{speed,55}]
	};
get_step({5, 10}) -> 
	#{
		id => 5
		,step => 10
		,conds => [{lev,100}]
		,loss_rand => [{5,10,1}]
		,loss_items => [{17011,2200}]
		,dynamic_attr => [{hp_max_per,600},{atk_per,600}]
		,fixed_attr => [{speed,75}]
	};
get_step(_Info)-> ?ERR("get_step_data_not_exist===>~w", [_Info]), undefined.