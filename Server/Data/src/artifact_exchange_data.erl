%%----------------------------------------------------
%% 此文件由数据工具生成 artifact_exchange_data.xml
%% 配置数据
%%----------------------------------------------------
-module(artifact_exchange_data).
-export([
	get_const/1,
	vip_free/1,
	vip_max_num/1,
	list1/1,
	list2/1
]).
-include("common.hrl").
-include("exchange.hrl").

get_const(open_lev) -> 35; %% ?T("解锁神器商城等级")
get_const(cost_gold) -> 10; %% ?T("刷新神秘商店的钻石数")
get_const(mall_def) -> 6; %% ?T("初始格子数")
get_const(mall_max) -> 6; %% ?T("最大格子数")
get_const(ref_time) -> {21,0,0}; %% ?T("商城刷新时间")
get_const(ref_cost) -> {20,50}; %% ?T("刷新商城消耗资产")
get_const(_)->undefined.

vip_free(0) -> 1;
vip_free(1) -> 2;
vip_free(2) -> 3;
vip_free(3) -> 4;
vip_free(4) -> 5;
vip_free(5) -> 6;
vip_free(6) -> 7;
vip_free(7) -> 8;
vip_free(8) -> 9;
vip_free(9) -> 10;
vip_free(10) -> 11;
vip_free(11) -> 12;
vip_free(12) -> 13;
vip_free(13) -> 14;
vip_free(14) -> 15;
vip_free(15) -> 16;
vip_free(_)->0.

vip_max_num(0) -> 10;
vip_max_num(1) -> 15;
vip_max_num(2) -> 20;
vip_max_num(3) -> 25;
vip_max_num(4) -> 30;
vip_max_num(5) -> 35;
vip_max_num(6) -> 40;
vip_max_num(7) -> 45;
vip_max_num(8) -> 50;
vip_max_num(9) -> 55;
vip_max_num(10) -> 60;
vip_max_num(11) -> 65;
vip_max_num(12) -> 70;
vip_max_num(13) -> 75;
vip_max_num(14) -> 80;
vip_max_num(15) -> 90;
vip_max_num(_)->0.

list1(12) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,pos => 1
		,pro => 50
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,pos => 1
		,pro => 250
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,pos => 1
		,pro => 700
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,pos => 2
		,pro => 50
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,pos => 2
		,pro => 250
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,pos => 2
		,pro => 700
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,pos => 3
		,pro => 50
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,pos => 3
		,pro => 250
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,pos => 3
		,pro => 700
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,pos => 4
		,pro => 50
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,pos => 4
		,pro => 250
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,pos => 4
		,pro => 700
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,pos => 5
		,pro => 50
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,pos => 5
		,pro => 150
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,pos => 5
		,pro => 350
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,pos => 5
		,pro => 450
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,pos => 5
		,pro => 150
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,pos => 5
		,pro => 450
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,pos => 5
		,pro => 1050
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,pos => 5
		,pro => 1350
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,pos => 6
		,pro => 50
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,pos => 6
		,pro => 150
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item13
		,pos => 6
		,pro => 250
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item14
		,pos => 6
		,pro => 550
	}];
list1(_)->[].

list2({12, item14}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item14
		,item => 15041
		,itemname => ?T("中阶炼神石")
		,item_num => 5
		,pro => 400
		,price => 375
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item14
		,item => 15042
		,itemname => ?T("高阶炼神石")
		,item_num => 5
		,pro => 500
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item14
		,item => 15050
		,itemname => ?T("突破石")
		,item_num => 1
		,pro => 100
		,price => 1250
		,pay_type => shenqi_point
		,item_type => 3
	}];
list2({12, item13}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item13
		,item => 15041
		,itemname => ?T("中阶炼神石")
		,item_num => 5
		,pro => 400
		,price => 150
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item13
		,item => 15042
		,itemname => ?T("高阶炼神石")
		,item_num => 5
		,pro => 500
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item13
		,item => 15050
		,itemname => ?T("突破石")
		,item_num => 1
		,pro => 100
		,price => 500
		,pay_type => gold
		,item_type => 3
	}];
list2({12, item12}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27101
		,itemname => ?T("大地之铠碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27102
		,itemname => ?T("雷霆之盾碎片")
		,item_num => 2
		,pro => 50
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27103
		,itemname => ?T("埃阿斯之盾碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27104
		,itemname => ?T("纯净月尘碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27105
		,itemname => ?T("烈焰之锤碎片")
		,item_num => 2
		,pro => 50
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27106
		,itemname => ?T("荼毒之鞭碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27107
		,itemname => ?T("涤罪利刃碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27108
		,itemname => ?T("斩裂剑提尔锋碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27109
		,itemname => ?T("精灵神弓碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27110
		,itemname => ?T("暮光之戒碎片")
		,item_num => 2
		,pro => 50
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27111
		,itemname => ?T("翡翠额环碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item12
		,item => 27112
		,itemname => ?T("神圣之翼碎片")
		,item_num => 2
		,pro => 100
		,price => 300
		,pay_type => shenqi_point
		,item_type => 3
	}];
list2({12, item11}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27001
		,itemname => ?T("命运之枪碎片")
		,item_num => 2
		,pro => 100
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27002
		,itemname => ?T("智慧之冠碎片")
		,item_num => 2
		,pro => 30
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27003
		,itemname => ?T("死神权杖碎片")
		,item_num => 2
		,pro => 100
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27004
		,itemname => ?T("群星之怒碎片")
		,item_num => 2
		,pro => 30
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27005
		,itemname => ?T("寒冰吊坠碎片")
		,item_num => 2
		,pro => 100
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27006
		,itemname => ?T("昆古尼尔碎片")
		,item_num => 2
		,pro => 50
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27007
		,itemname => ?T("诸神黄昏碎片")
		,item_num => 2
		,pro => 100
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item11
		,item => 27008
		,itemname => ?T("海神三叉戟碎片")
		,item_num => 2
		,pro => 100
		,price => 500
		,pay_type => shenqi_point
		,item_type => 3
	}];
list2({12, item10}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27101
		,itemname => ?T("大地之铠碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27102
		,itemname => ?T("雷霆之盾碎片")
		,item_num => 3
		,pro => 50
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27103
		,itemname => ?T("埃阿斯之盾碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27104
		,itemname => ?T("纯净月尘碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27105
		,itemname => ?T("烈焰之锤碎片")
		,item_num => 3
		,pro => 50
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27106
		,itemname => ?T("荼毒之鞭碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27107
		,itemname => ?T("涤罪利刃碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27108
		,itemname => ?T("斩裂剑提尔锋碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27109
		,itemname => ?T("精灵神弓碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27110
		,itemname => ?T("暮光之戒碎片")
		,item_num => 3
		,pro => 50
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27111
		,itemname => ?T("翡翠额环碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item10
		,item => 27112
		,itemname => ?T("神圣之翼碎片")
		,item_num => 3
		,pro => 100
		,price => 450
		,pay_type => shenqi_point
		,item_type => 3
	}];
list2({12, item9}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27001
		,itemname => ?T("命运之枪碎片")
		,item_num => 3
		,pro => 100
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27002
		,itemname => ?T("智慧之冠碎片")
		,item_num => 3
		,pro => 30
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27003
		,itemname => ?T("死神权杖碎片")
		,item_num => 3
		,pro => 100
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27004
		,itemname => ?T("群星之怒碎片")
		,item_num => 3
		,pro => 30
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27005
		,itemname => ?T("寒冰吊坠碎片")
		,item_num => 3
		,pro => 100
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27006
		,itemname => ?T("昆古尼尔碎片")
		,item_num => 3
		,pro => 50
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27007
		,itemname => ?T("诸神黄昏碎片")
		,item_num => 3
		,pro => 100
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item9
		,item => 27008
		,itemname => ?T("海神三叉戟碎片")
		,item_num => 3
		,pro => 100
		,price => 750
		,pay_type => shenqi_point
		,item_type => 3
	}];
list2({12, item8}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28101
		,itemname => ?T("大地之铠")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28102
		,itemname => ?T("雷霆之盾")
		,item_num => 1
		,pro => 50
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28103
		,itemname => ?T("埃阿斯之盾")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28104
		,itemname => ?T("纯净月尘")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28105
		,itemname => ?T("烈焰之锤")
		,item_num => 1
		,pro => 50
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28106
		,itemname => ?T("荼毒之鞭")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28107
		,itemname => ?T("涤罪利刃")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28108
		,itemname => ?T("斩裂剑提尔锋")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28109
		,itemname => ?T("精灵神弓")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28110
		,itemname => ?T("暮光之戒")
		,item_num => 1
		,pro => 50
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28111
		,itemname => ?T("翡翠额环")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item8
		,item => 28112
		,itemname => ?T("神圣之翼")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => shenqi_point
		,item_type => 3
	}];
list2({12, item7}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28001
		,itemname => ?T("命运之枪")
		,item_num => 1
		,pro => 100
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28002
		,itemname => ?T("智慧之冠")
		,item_num => 1
		,pro => 30
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28003
		,itemname => ?T("死神权杖")
		,item_num => 1
		,pro => 100
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28004
		,itemname => ?T("群星之怒")
		,item_num => 1
		,pro => 30
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28005
		,itemname => ?T("寒冰吊坠")
		,item_num => 1
		,pro => 100
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28006
		,itemname => ?T("昆古尼尔")
		,item_num => 1
		,pro => 50
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28007
		,itemname => ?T("诸神黄昏")
		,item_num => 1
		,pro => 100
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item7
		,item => 28008
		,itemname => ?T("海神三叉戟")
		,item_num => 1
		,pro => 100
		,price => 7500
		,pay_type => shenqi_point
		,item_type => 3
	}];
list2({12, item6}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27101
		,itemname => ?T("大地之铠碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27102
		,itemname => ?T("雷霆之盾碎片")
		,item_num => 2
		,pro => 50
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27103
		,itemname => ?T("埃阿斯之盾碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27104
		,itemname => ?T("纯净月尘碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27105
		,itemname => ?T("烈焰之锤碎片")
		,item_num => 2
		,pro => 50
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27106
		,itemname => ?T("荼毒之鞭碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27107
		,itemname => ?T("涤罪利刃碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27108
		,itemname => ?T("斩裂剑提尔锋碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27109
		,itemname => ?T("精灵神弓碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27110
		,itemname => ?T("暮光之戒碎片")
		,item_num => 2
		,pro => 50
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27111
		,itemname => ?T("翡翠额环碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item6
		,item => 27112
		,itemname => ?T("神圣之翼碎片")
		,item_num => 2
		,pro => 100
		,price => 120
		,pay_type => gold
		,item_type => 3
	}];
list2({12, item5}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27001
		,itemname => ?T("命运之枪碎片")
		,item_num => 2
		,pro => 100
		,price => 200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27002
		,itemname => ?T("智慧之冠碎片")
		,item_num => 2
		,pro => 30
		,price => 200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27003
		,itemname => ?T("死神权杖碎片")
		,item_num => 2
		,pro => 100
		,price => 200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27004
		,itemname => ?T("群星之怒碎片")
		,item_num => 2
		,pro => 30
		,price => 200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27005
		,itemname => ?T("寒冰吊坠碎片")
		,item_num => 2
		,pro => 100
		,price => 200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27006
		,itemname => ?T("昆古尼尔碎片")
		,item_num => 2
		,pro => 50
		,price => 200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27007
		,itemname => ?T("诸神黄昏碎片")
		,item_num => 2
		,pro => 100
		,price => 200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item5
		,item => 27008
		,itemname => ?T("海神三叉戟碎片")
		,item_num => 2
		,pro => 100
		,price => 200
		,pay_type => gold
		,item_type => 3
	}];
list2({12, item4}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27101
		,itemname => ?T("大地之铠碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27102
		,itemname => ?T("雷霆之盾碎片")
		,item_num => 3
		,pro => 50
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27103
		,itemname => ?T("埃阿斯之盾碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27104
		,itemname => ?T("纯净月尘碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27105
		,itemname => ?T("烈焰之锤碎片")
		,item_num => 3
		,pro => 50
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27106
		,itemname => ?T("荼毒之鞭碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27107
		,itemname => ?T("涤罪利刃碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27108
		,itemname => ?T("斩裂剑提尔锋碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27109
		,itemname => ?T("精灵神弓碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27110
		,itemname => ?T("暮光之戒碎片")
		,item_num => 3
		,pro => 50
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27111
		,itemname => ?T("翡翠额环碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item4
		,item => 27112
		,itemname => ?T("神圣之翼碎片")
		,item_num => 3
		,pro => 100
		,price => 180
		,pay_type => gold
		,item_type => 3
	}];
list2({12, item3}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27001
		,itemname => ?T("命运之枪碎片")
		,item_num => 3
		,pro => 100
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27002
		,itemname => ?T("智慧之冠碎片")
		,item_num => 3
		,pro => 30
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27003
		,itemname => ?T("死神权杖碎片")
		,item_num => 3
		,pro => 100
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27004
		,itemname => ?T("群星之怒碎片")
		,item_num => 3
		,pro => 30
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27005
		,itemname => ?T("寒冰吊坠碎片")
		,item_num => 3
		,pro => 100
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27006
		,itemname => ?T("昆古尼尔碎片")
		,item_num => 3
		,pro => 50
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27007
		,itemname => ?T("诸神黄昏碎片")
		,item_num => 3
		,pro => 100
		,price => 300
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item3
		,item => 27008
		,itemname => ?T("海神三叉戟碎片")
		,item_num => 3
		,pro => 100
		,price => 300
		,pay_type => gold
		,item_type => 3
	}];
list2({12, item2}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28101
		,itemname => ?T("大地之铠")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28102
		,itemname => ?T("雷霆之盾")
		,item_num => 1
		,pro => 50
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28103
		,itemname => ?T("埃阿斯之盾")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28104
		,itemname => ?T("纯净月尘")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28105
		,itemname => ?T("烈焰之锤")
		,item_num => 1
		,pro => 50
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28106
		,itemname => ?T("荼毒之鞭")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28107
		,itemname => ?T("涤罪利刃")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28108
		,itemname => ?T("斩裂剑提尔锋")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28109
		,itemname => ?T("精灵神弓")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28110
		,itemname => ?T("暮光之戒")
		,item_num => 1
		,pro => 50
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28111
		,itemname => ?T("翡翠额环")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item2
		,item => 28112
		,itemname => ?T("神圣之翼")
		,item_num => 1
		,pro => 100
		,price => 1200
		,pay_type => gold
		,item_type => 3
	}];
list2({12, item1}) ->   [	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28001
		,itemname => ?T("命运之枪")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28002
		,itemname => ?T("智慧之冠")
		,item_num => 1
		,pro => 30
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28003
		,itemname => ?T("死神权杖")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28004
		,itemname => ?T("群星之怒")
		,item_num => 1
		,pro => 30
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28005
		,itemname => ?T("寒冰吊坠")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28006
		,itemname => ?T("昆古尼尔")
		,item_num => 1
		,pro => 50
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28007
		,itemname => ?T("诸神黄昏")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}, 	#{
		tab => 12
		,lv => {1,99}
		,type => item1
		,item => 28008
		,itemname => ?T("海神三叉戟")
		,item_num => 1
		,pro => 100
		,price => 3000
		,pay_type => gold
		,item_type => 3
	}];
list2(_)->[].