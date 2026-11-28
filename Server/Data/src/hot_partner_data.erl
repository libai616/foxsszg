%%----------------------------------------------------
%% 此文件由数据工具生成 hot_partner_data.xml
%% 配置数据
%%----------------------------------------------------
-module(hot_partner_data).
-export([
	get_const/1,
	group_list/0,
	list/1,
	rank_items/1,
	quest_ids/1,
	get_quest/1
]).
-include("common.hrl").

get_const(item_bid_1) -> 10420; %% ?T("一次夺宝券")
get_const(item_bid_5) -> 10421; %% ?T("五次夺宝券")
get_const(gold_1) -> 100; %% ?T("单次抽奖钻石")
get_const(gold_5) -> 450; %% ?T("5次抽奖钻石")
get_const(limit_lev) -> 30; %% ?T("等级限制")
get_const(start_time) -> 8; %% ?T("开始时间(开服多少天开始)")
get_const(cycle_time) -> 7; %% ?T("每个周期可持续多少天")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

group_list()->[	#{
		gid => 1900
		,bid => 30028
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 1
		,start_time => {2017,11,23,0,0,0}
		,end_time => {2017,11,28,23,59,59}
		,min_open_day => 0
		,max_open_day => 0
		,priority => 1
	}, 	#{
		gid => 1800
		,bid => 30026
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 1700
		,bid => 30003
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 1600
		,bid => 30025
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 1
		,start_time => {open_day,8}
		,end_time => {open_day,14,86399}
		,min_open_day => 0
		,max_open_day => 0
		,priority => 2
	}, 	#{
		gid => 1500
		,bid => 30007
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 1400
		,bid => 30005
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 1300
		,bid => 30009
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 1200
		,bid => 30024
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 1100
		,bid => 30023
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 1000
		,bid => 30022
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 900
		,bid => 30021
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 800
		,bid => 30017
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 700
		,bid => 30016
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 600
		,bid => 30014
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 500
		,bid => 30025
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 400
		,bid => 30007
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 300
		,bid => 30006
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 200
		,bid => 30005
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}, 	#{
		gid => 100
		,bid => 30002
		,rand => 100
		,show_rank => 0
		,status => 1
		,is_must_open => 0
		,min_open_day => 0
		,max_open_day => 0
		,priority => 99999999
	}].

list(1900) ->   [	#{
		id => 433
		,id2 => 1901
		,gid => 1900
		,name => ?T("雷神碎片")
		,item_id => 20084
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 434
		,id2 => 1901
		,gid => 1900
		,name => ?T("盖亚碎片")
		,item_id => 20025
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 435
		,id2 => 1901
		,gid => 1900
		,name => ?T("凯兰崔尔碎片")
		,item_id => 20028
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 436
		,id2 => 1901
		,gid => 1900
		,name => ?T("竖琴海妖碎片")
		,item_id => 20054
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 437
		,id2 => 1901
		,gid => 1900
		,name => ?T("阿瑞斯碎片")
		,item_id => 20048
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 438
		,id2 => 1906
		,gid => 1900
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 439
		,id2 => 1907
		,gid => 1900
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 440
		,id2 => 1908
		,gid => 1900
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 441
		,id2 => 1909
		,gid => 1900
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 442
		,id2 => 1910
		,gid => 1900
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 443
		,id2 => 1911
		,gid => 1900
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 444
		,id2 => 1912
		,gid => 1900
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 445
		,id2 => 1913
		,gid => 1900
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 446
		,id2 => 1914
		,gid => 1900
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 447
		,id2 => 1915
		,gid => 1900
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 448
		,id2 => 1916
		,gid => 1900
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 449
		,id2 => 1917
		,gid => 1900
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 450
		,id2 => 1918
		,gid => 1900
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 451
		,id2 => 1919
		,gid => 1900
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 452
		,id2 => 1920
		,gid => 1900
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 453
		,id2 => 1921
		,gid => 1900
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 454
		,id2 => 1922
		,gid => 1900
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 455
		,id2 => 1923
		,gid => 1900
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 456
		,id2 => 1924
		,gid => 1900
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1800) ->   [	#{
		id => 409
		,id2 => 1801
		,gid => 1800
		,name => ?T("伊西斯碎片")
		,item_id => 20082
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 410
		,id2 => 1801
		,gid => 1800
		,name => ?T("月之祭司碎片")
		,item_id => 20035
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 411
		,id2 => 1801
		,gid => 1800
		,name => ?T("奥丁碎片")
		,item_id => 20024
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 412
		,id2 => 1801
		,gid => 1800
		,name => ?T("吟游诗人碎片")
		,item_id => 20058
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 413
		,id2 => 1801
		,gid => 1800
		,name => ?T("雷霆狮鹫碎片")
		,item_id => 20057
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 414
		,id2 => 1806
		,gid => 1800
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 415
		,id2 => 1807
		,gid => 1800
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 416
		,id2 => 1808
		,gid => 1800
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 417
		,id2 => 1809
		,gid => 1800
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 418
		,id2 => 1810
		,gid => 1800
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 419
		,id2 => 1811
		,gid => 1800
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 420
		,id2 => 1812
		,gid => 1800
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 421
		,id2 => 1813
		,gid => 1800
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 422
		,id2 => 1814
		,gid => 1800
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 423
		,id2 => 1815
		,gid => 1800
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 424
		,id2 => 1816
		,gid => 1800
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 425
		,id2 => 1817
		,gid => 1800
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 426
		,id2 => 1818
		,gid => 1800
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 427
		,id2 => 1819
		,gid => 1800
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 428
		,id2 => 1820
		,gid => 1800
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 429
		,id2 => 1821
		,gid => 1800
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 430
		,id2 => 1822
		,gid => 1800
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 431
		,id2 => 1823
		,gid => 1800
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 432
		,id2 => 1824
		,gid => 1800
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1700) ->   [	#{
		id => 385
		,id2 => 1701
		,gid => 1700
		,name => ?T("波塞冬碎片")
		,item_id => 20022
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 386
		,id2 => 1701
		,gid => 1700
		,name => ?T("冰霜巨龙碎片")
		,item_id => 20041
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 387
		,id2 => 1701
		,gid => 1700
		,name => ?T("赫拉碎片")
		,item_id => 20081
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 388
		,id2 => 1701
		,gid => 1700
		,name => ?T("死亡骑士碎片")
		,item_id => 20069
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 389
		,id2 => 1701
		,gid => 1700
		,name => ?T("游侠射手碎片")
		,item_id => 20060
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 390
		,id2 => 1706
		,gid => 1700
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 391
		,id2 => 1707
		,gid => 1700
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 392
		,id2 => 1708
		,gid => 1700
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 393
		,id2 => 1709
		,gid => 1700
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 394
		,id2 => 1710
		,gid => 1700
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 395
		,id2 => 1711
		,gid => 1700
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 396
		,id2 => 1712
		,gid => 1700
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 397
		,id2 => 1713
		,gid => 1700
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 398
		,id2 => 1714
		,gid => 1700
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 399
		,id2 => 1715
		,gid => 1700
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 400
		,id2 => 1716
		,gid => 1700
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 401
		,id2 => 1717
		,gid => 1700
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 402
		,id2 => 1718
		,gid => 1700
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 403
		,id2 => 1719
		,gid => 1700
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 404
		,id2 => 1720
		,gid => 1700
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 405
		,id2 => 1721
		,gid => 1700
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 406
		,id2 => 1722
		,gid => 1700
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 407
		,id2 => 1723
		,gid => 1700
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 408
		,id2 => 1724
		,gid => 1700
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1600) ->   [	#{
		id => 361
		,id2 => 1601
		,gid => 1600
		,name => ?T("赫拉碎片")
		,item_id => 20081
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 362
		,id2 => 1601
		,gid => 1600
		,name => ?T("炽天使米迦勒碎片")
		,item_id => 20031
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 363
		,id2 => 1601
		,gid => 1600
		,name => ?T("艾蕾莉亚碎片")
		,item_id => 20042
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 364
		,id2 => 1601
		,gid => 1600
		,name => ?T("黑精灵秘言碎片")
		,item_id => 20068
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 365
		,id2 => 1601
		,gid => 1600
		,name => ?T("吟游诗人碎片")
		,item_id => 20058
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 366
		,id2 => 1606
		,gid => 1600
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 367
		,id2 => 1607
		,gid => 1600
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 368
		,id2 => 1608
		,gid => 1600
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 369
		,id2 => 1609
		,gid => 1600
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 370
		,id2 => 1610
		,gid => 1600
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 371
		,id2 => 1611
		,gid => 1600
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 372
		,id2 => 1612
		,gid => 1600
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 373
		,id2 => 1613
		,gid => 1600
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 374
		,id2 => 1614
		,gid => 1600
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 375
		,id2 => 1615
		,gid => 1600
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 376
		,id2 => 1616
		,gid => 1600
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 377
		,id2 => 1617
		,gid => 1600
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 378
		,id2 => 1618
		,gid => 1600
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 379
		,id2 => 1619
		,gid => 1600
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 380
		,id2 => 1620
		,gid => 1600
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 381
		,id2 => 1621
		,gid => 1600
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 382
		,id2 => 1622
		,gid => 1600
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 383
		,id2 => 1623
		,gid => 1600
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 384
		,id2 => 1624
		,gid => 1600
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1500) ->   [	#{
		id => 337
		,id2 => 1501
		,gid => 1500
		,name => ?T("阿努比斯碎片")
		,item_id => 20026
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 338
		,id2 => 1501
		,gid => 1500
		,name => ?T("月之祭司碎片")
		,item_id => 20035
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 339
		,id2 => 1501
		,gid => 1500
		,name => ?T("影刹碎片")
		,item_id => 20043
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 340
		,id2 => 1501
		,gid => 1500
		,name => ?T("黑精灵秘言碎片")
		,item_id => 20068
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 341
		,id2 => 1501
		,gid => 1500
		,name => ?T("竖琴海妖碎片")
		,item_id => 20054
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 342
		,id2 => 1506
		,gid => 1500
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 343
		,id2 => 1507
		,gid => 1500
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 344
		,id2 => 1508
		,gid => 1500
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 345
		,id2 => 1509
		,gid => 1500
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 346
		,id2 => 1510
		,gid => 1500
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 347
		,id2 => 1511
		,gid => 1500
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 348
		,id2 => 1512
		,gid => 1500
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 349
		,id2 => 1513
		,gid => 1500
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 350
		,id2 => 1514
		,gid => 1500
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 351
		,id2 => 1515
		,gid => 1500
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 352
		,id2 => 1516
		,gid => 1500
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 353
		,id2 => 1517
		,gid => 1500
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 354
		,id2 => 1518
		,gid => 1500
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 355
		,id2 => 1519
		,gid => 1500
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 356
		,id2 => 1520
		,gid => 1500
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 357
		,id2 => 1521
		,gid => 1500
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 358
		,id2 => 1522
		,gid => 1500
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 359
		,id2 => 1523
		,gid => 1500
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 360
		,id2 => 1524
		,gid => 1500
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1400) ->   [	#{
		id => 313
		,id2 => 1401
		,gid => 1400
		,name => ?T("奥丁碎片")
		,item_id => 20024
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 314
		,id2 => 1401
		,gid => 1400
		,name => ?T("魅魔女王碎片")
		,item_id => 20040
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 315
		,id2 => 1401
		,gid => 1400
		,name => ?T("月之祭司碎片")
		,item_id => 20035
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 316
		,id2 => 1401
		,gid => 1400
		,name => ?T("派西斯碎片")
		,item_id => 20053
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 317
		,id2 => 1401
		,gid => 1400
		,name => ?T("雷诺·蛮锤碎片")
		,item_id => 20046
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 318
		,id2 => 1406
		,gid => 1400
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 319
		,id2 => 1407
		,gid => 1400
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 320
		,id2 => 1408
		,gid => 1400
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 321
		,id2 => 1409
		,gid => 1400
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 322
		,id2 => 1410
		,gid => 1400
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 323
		,id2 => 1411
		,gid => 1400
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 324
		,id2 => 1412
		,gid => 1400
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 325
		,id2 => 1413
		,gid => 1400
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 326
		,id2 => 1414
		,gid => 1400
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 327
		,id2 => 1415
		,gid => 1400
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 328
		,id2 => 1416
		,gid => 1400
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 329
		,id2 => 1417
		,gid => 1400
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 330
		,id2 => 1418
		,gid => 1400
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 331
		,id2 => 1419
		,gid => 1400
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 332
		,id2 => 1420
		,gid => 1400
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 333
		,id2 => 1421
		,gid => 1400
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 334
		,id2 => 1422
		,gid => 1400
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 335
		,id2 => 1423
		,gid => 1400
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 336
		,id2 => 1424
		,gid => 1400
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1300) ->   [	#{
		id => 289
		,id2 => 1301
		,gid => 1300
		,name => ?T("凯兰崔尔碎片")
		,item_id => 20028
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 290
		,id2 => 1301
		,gid => 1300
		,name => ?T("美杜莎碎片")
		,item_id => 20033
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 291
		,id2 => 1301
		,gid => 1300
		,name => ?T("阿努比斯碎片")
		,item_id => 20026
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 292
		,id2 => 1301
		,gid => 1300
		,name => ?T("埃恩德隆碎片")
		,item_id => 20044
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 293
		,id2 => 1301
		,gid => 1300
		,name => ?T("翼女碎片")
		,item_id => 20055
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 294
		,id2 => 1306
		,gid => 1300
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 295
		,id2 => 1307
		,gid => 1300
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 296
		,id2 => 1308
		,gid => 1300
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 297
		,id2 => 1309
		,gid => 1300
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 298
		,id2 => 1310
		,gid => 1300
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 299
		,id2 => 1311
		,gid => 1300
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 300
		,id2 => 1312
		,gid => 1300
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 301
		,id2 => 1313
		,gid => 1300
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 302
		,id2 => 1314
		,gid => 1300
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 303
		,id2 => 1315
		,gid => 1300
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 304
		,id2 => 1316
		,gid => 1300
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 305
		,id2 => 1317
		,gid => 1300
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 306
		,id2 => 1318
		,gid => 1300
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 307
		,id2 => 1319
		,gid => 1300
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 308
		,id2 => 1320
		,gid => 1300
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 309
		,id2 => 1321
		,gid => 1300
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 310
		,id2 => 1322
		,gid => 1300
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 311
		,id2 => 1323
		,gid => 1300
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 312
		,id2 => 1324
		,gid => 1300
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1200) ->   [	#{
		id => 265
		,id2 => 1201
		,gid => 1200
		,name => ?T("影刹碎片")
		,item_id => 20043
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 266
		,id2 => 1201
		,gid => 1200
		,name => ?T("奥丁碎片")
		,item_id => 20024
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 267
		,id2 => 1201
		,gid => 1200
		,name => ?T("赫拉碎片")
		,item_id => 20081
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 268
		,id2 => 1201
		,gid => 1200
		,name => ?T("憎恶碎片")
		,item_id => 20062
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 269
		,id2 => 1201
		,gid => 1200
		,name => ?T("雷霆狮鹫碎片")
		,item_id => 20057
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 270
		,id2 => 1206
		,gid => 1200
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 271
		,id2 => 1207
		,gid => 1200
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 272
		,id2 => 1208
		,gid => 1200
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 273
		,id2 => 1209
		,gid => 1200
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 274
		,id2 => 1210
		,gid => 1200
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 275
		,id2 => 1211
		,gid => 1200
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 276
		,id2 => 1212
		,gid => 1200
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 277
		,id2 => 1213
		,gid => 1200
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 278
		,id2 => 1214
		,gid => 1200
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 279
		,id2 => 1215
		,gid => 1200
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 280
		,id2 => 1216
		,gid => 1200
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 281
		,id2 => 1217
		,gid => 1200
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 282
		,id2 => 1218
		,gid => 1200
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 283
		,id2 => 1219
		,gid => 1200
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 284
		,id2 => 1220
		,gid => 1200
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 285
		,id2 => 1221
		,gid => 1200
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 286
		,id2 => 1222
		,gid => 1200
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 287
		,id2 => 1223
		,gid => 1200
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 288
		,id2 => 1224
		,gid => 1200
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1100) ->   [	#{
		id => 241
		,id2 => 1101
		,gid => 1100
		,name => ?T("艾蕾莉亚碎片")
		,item_id => 20042
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 242
		,id2 => 1101
		,gid => 1100
		,name => ?T("精灵王子碎片")
		,item_id => 20034
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 243
		,id2 => 1101
		,gid => 1100
		,name => ?T("盖亚碎片")
		,item_id => 20025
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 244
		,id2 => 1101
		,gid => 1100
		,name => ?T("翼女碎片")
		,item_id => 20055
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 245
		,id2 => 1101
		,gid => 1100
		,name => ?T("岩石傀儡碎片")
		,item_id => 20066
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 246
		,id2 => 1106
		,gid => 1100
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 247
		,id2 => 1107
		,gid => 1100
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 248
		,id2 => 1108
		,gid => 1100
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 249
		,id2 => 1109
		,gid => 1100
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 250
		,id2 => 1110
		,gid => 1100
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 251
		,id2 => 1111
		,gid => 1100
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 252
		,id2 => 1112
		,gid => 1100
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 253
		,id2 => 1113
		,gid => 1100
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 254
		,id2 => 1114
		,gid => 1100
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 255
		,id2 => 1115
		,gid => 1100
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 256
		,id2 => 1116
		,gid => 1100
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 257
		,id2 => 1117
		,gid => 1100
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 258
		,id2 => 1118
		,gid => 1100
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 259
		,id2 => 1119
		,gid => 1100
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 260
		,id2 => 1120
		,gid => 1100
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 261
		,id2 => 1121
		,gid => 1100
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 262
		,id2 => 1122
		,gid => 1100
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 263
		,id2 => 1123
		,gid => 1100
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 264
		,id2 => 1124
		,gid => 1100
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(1000) ->   [	#{
		id => 217
		,id2 => 10001
		,gid => 1000
		,name => ?T("吸血伯爵碎片")
		,item_id => 20041
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 218
		,id2 => 10001
		,gid => 1000
		,name => ?T("哈迪斯碎片")
		,item_id => 20022
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 219
		,id2 => 10001
		,gid => 1000
		,name => ?T("兽人剑圣碎片")
		,item_id => 20036
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 220
		,id2 => 10001
		,gid => 1000
		,name => ?T("加鲁鲁碎片")
		,item_id => 20060
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 221
		,id2 => 10001
		,gid => 1000
		,name => ?T("死灵巫师碎片")
		,item_id => 20069
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 222
		,id2 => 10006
		,gid => 1000
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 223
		,id2 => 10007
		,gid => 1000
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 224
		,id2 => 10008
		,gid => 1000
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 225
		,id2 => 10009
		,gid => 1000
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 226
		,id2 => 10010
		,gid => 1000
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 227
		,id2 => 10011
		,gid => 1000
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 228
		,id2 => 10012
		,gid => 1000
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 229
		,id2 => 10013
		,gid => 1000
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 230
		,id2 => 10014
		,gid => 1000
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 231
		,id2 => 10015
		,gid => 1000
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 232
		,id2 => 10016
		,gid => 1000
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 233
		,id2 => 10017
		,gid => 1000
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 234
		,id2 => 10018
		,gid => 1000
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 235
		,id2 => 10019
		,gid => 1000
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 236
		,id2 => 10020
		,gid => 1000
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 237
		,id2 => 10021
		,gid => 1000
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 238
		,id2 => 10022
		,gid => 1000
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 239
		,id2 => 10023
		,gid => 1000
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 240
		,id2 => 10024
		,gid => 1000
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(900) ->   [	#{
		id => 193
		,id2 => 9001
		,gid => 900
		,name => ?T("魅魔女王碎片")
		,item_id => 20040
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 194
		,id2 => 9001
		,gid => 900
		,name => ?T("炽天使米迦勒碎片")
		,item_id => 20031
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 195
		,id2 => 9001
		,gid => 900
		,name => ?T("波塞冬碎片")
		,item_id => 20021
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 196
		,id2 => 9001
		,gid => 900
		,name => ?T("吟游诗人碎片")
		,item_id => 20058
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 197
		,id2 => 9001
		,gid => 900
		,name => ?T("库德兰·鹰眼碎片")
		,item_id => 20045
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 198
		,id2 => 9006
		,gid => 900
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 199
		,id2 => 9007
		,gid => 900
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 200
		,id2 => 9008
		,gid => 900
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 201
		,id2 => 9009
		,gid => 900
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 202
		,id2 => 9010
		,gid => 900
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 203
		,id2 => 9011
		,gid => 900
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 204
		,id2 => 9012
		,gid => 900
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 205
		,id2 => 9013
		,gid => 900
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 206
		,id2 => 9014
		,gid => 900
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 207
		,id2 => 9015
		,gid => 900
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 208
		,id2 => 9016
		,gid => 900
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 209
		,id2 => 9017
		,gid => 900
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 210
		,id2 => 9018
		,gid => 900
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 211
		,id2 => 9019
		,gid => 900
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 212
		,id2 => 9020
		,gid => 900
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 213
		,id2 => 9021
		,gid => 900
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 214
		,id2 => 9022
		,gid => 900
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 215
		,id2 => 9023
		,gid => 900
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 216
		,id2 => 9024
		,gid => 900
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(800) ->   [	#{
		id => 169
		,id2 => 8001
		,gid => 800
		,name => ?T("兽人剑圣碎片")
		,item_id => 20036
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 170
		,id2 => 8001
		,gid => 800
		,name => ?T("哈迪斯碎片")
		,item_id => 20022
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 171
		,id2 => 8001
		,gid => 800
		,name => ?T("美杜莎碎片")
		,item_id => 20033
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 172
		,id2 => 8001
		,gid => 800
		,name => ?T("亡灵收割者碎片")
		,item_id => 20063
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 173
		,id2 => 8001
		,gid => 800
		,name => ?T("末日守卫碎片")
		,item_id => 20064
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 174
		,id2 => 8006
		,gid => 800
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 175
		,id2 => 8007
		,gid => 800
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 176
		,id2 => 8008
		,gid => 800
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 177
		,id2 => 8009
		,gid => 800
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 178
		,id2 => 8010
		,gid => 800
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 179
		,id2 => 8011
		,gid => 800
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 180
		,id2 => 8012
		,gid => 800
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 181
		,id2 => 8013
		,gid => 800
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 182
		,id2 => 8014
		,gid => 800
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 183
		,id2 => 8015
		,gid => 800
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 184
		,id2 => 8016
		,gid => 800
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 185
		,id2 => 8017
		,gid => 800
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 186
		,id2 => 8018
		,gid => 800
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 187
		,id2 => 8019
		,gid => 800
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 188
		,id2 => 8020
		,gid => 800
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 189
		,id2 => 8021
		,gid => 800
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 190
		,id2 => 8022
		,gid => 800
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 191
		,id2 => 8023
		,gid => 800
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 192
		,id2 => 8024
		,gid => 800
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(700) ->   [	#{
		id => 145
		,id2 => 7001
		,gid => 700
		,name => ?T("月之祭司碎片")
		,item_id => 20035
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 146
		,id2 => 7001
		,gid => 700
		,name => ?T("阿努比斯碎片")
		,item_id => 20026
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 147
		,id2 => 7001
		,gid => 700
		,name => ?T("菲尼克斯碎片")
		,item_id => 20038
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 148
		,id2 => 7001
		,gid => 700
		,name => ?T("死亡骑士碎片")
		,item_id => 20049
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 149
		,id2 => 7001
		,gid => 700
		,name => ?T("水元素碎片")
		,item_id => 20056
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 150
		,id2 => 7006
		,gid => 700
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 151
		,id2 => 7007
		,gid => 700
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 152
		,id2 => 7008
		,gid => 700
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 153
		,id2 => 7009
		,gid => 700
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 154
		,id2 => 7010
		,gid => 700
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 155
		,id2 => 7011
		,gid => 700
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 156
		,id2 => 7012
		,gid => 700
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 157
		,id2 => 7013
		,gid => 700
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 158
		,id2 => 7014
		,gid => 700
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 159
		,id2 => 7015
		,gid => 700
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 160
		,id2 => 7016
		,gid => 700
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 161
		,id2 => 7017
		,gid => 700
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 162
		,id2 => 7018
		,gid => 700
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 163
		,id2 => 7019
		,gid => 700
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 164
		,id2 => 7020
		,gid => 700
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 165
		,id2 => 7021
		,gid => 700
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 166
		,id2 => 7022
		,gid => 700
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 167
		,id2 => 7023
		,gid => 700
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 168
		,id2 => 7024
		,gid => 700
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(600) ->   [	#{
		id => 121
		,id2 => 6001
		,gid => 600
		,name => ?T("美杜莎碎片")
		,item_id => 20033
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 122
		,id2 => 6001
		,gid => 600
		,name => ?T("兽人剑圣碎片")
		,item_id => 20036
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 123
		,id2 => 6001
		,gid => 600
		,name => ?T("吸血伯爵碎片")
		,item_id => 20041
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 124
		,id2 => 6001
		,gid => 600
		,name => ?T("死灵巫师碎片")
		,item_id => 20069
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 125
		,id2 => 6001
		,gid => 600
		,name => ?T("翼女碎片")
		,item_id => 20055
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 126
		,id2 => 6006
		,gid => 600
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 127
		,id2 => 6007
		,gid => 600
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 128
		,id2 => 6008
		,gid => 600
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 129
		,id2 => 6009
		,gid => 600
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 130
		,id2 => 6010
		,gid => 600
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 131
		,id2 => 6011
		,gid => 600
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 132
		,id2 => 6012
		,gid => 600
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 133
		,id2 => 6013
		,gid => 600
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 134
		,id2 => 6014
		,gid => 600
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 135
		,id2 => 6015
		,gid => 600
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 136
		,id2 => 6016
		,gid => 600
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 137
		,id2 => 6017
		,gid => 600
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 138
		,id2 => 6018
		,gid => 600
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 139
		,id2 => 6019
		,gid => 600
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 140
		,id2 => 6020
		,gid => 600
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 141
		,id2 => 6021
		,gid => 600
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 142
		,id2 => 6022
		,gid => 600
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 143
		,id2 => 6023
		,gid => 600
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 144
		,id2 => 6024
		,gid => 600
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(500) ->   [	#{
		id => 97
		,id2 => 5001
		,gid => 500
		,name => ?T("赫拉碎片")
		,item_id => 20081
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 98
		,id2 => 5001
		,gid => 500
		,name => ?T("魅魔女王碎片")
		,item_id => 20040
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 99
		,id2 => 5001
		,gid => 500
		,name => ?T("影刹碎片")
		,item_id => 20043
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 100
		,id2 => 5001
		,gid => 500
		,name => ?T("德鲁伊碎片")
		,item_id => 20059
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 101
		,id2 => 5001
		,gid => 500
		,name => ?T("光明牧师碎片")
		,item_id => 20047
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 102
		,id2 => 5006
		,gid => 500
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 103
		,id2 => 5007
		,gid => 500
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 104
		,id2 => 5008
		,gid => 500
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 105
		,id2 => 5009
		,gid => 500
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 106
		,id2 => 5010
		,gid => 500
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 107
		,id2 => 5011
		,gid => 500
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 108
		,id2 => 5012
		,gid => 500
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 109
		,id2 => 5013
		,gid => 500
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 110
		,id2 => 5014
		,gid => 500
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 111
		,id2 => 5015
		,gid => 500
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 112
		,id2 => 5016
		,gid => 500
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 113
		,id2 => 5017
		,gid => 500
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 114
		,id2 => 5018
		,gid => 500
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 115
		,id2 => 5019
		,gid => 500
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 116
		,id2 => 5020
		,gid => 500
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 117
		,id2 => 5021
		,gid => 500
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 118
		,id2 => 5022
		,gid => 500
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 119
		,id2 => 5023
		,gid => 500
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 120
		,id2 => 5024
		,gid => 500
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(400) ->   [	#{
		id => 73
		,id2 => 4001
		,gid => 400
		,name => ?T("阿努比斯碎片")
		,item_id => 20026
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 74
		,id2 => 4001
		,gid => 400
		,name => ?T("冰霜巨龙碎片")
		,item_id => 20037
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 75
		,id2 => 4001
		,gid => 400
		,name => ?T("艾蕾莉亚碎片")
		,item_id => 20042
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 76
		,id2 => 4001
		,gid => 400
		,name => ?T("背叛魔女碎片")
		,item_id => 20065
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 77
		,id2 => 4001
		,gid => 400
		,name => ?T("雷霆狮鹫碎片")
		,item_id => 20057
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 78
		,id2 => 4006
		,gid => 400
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 79
		,id2 => 4007
		,gid => 400
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 80
		,id2 => 4008
		,gid => 400
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 81
		,id2 => 4009
		,gid => 400
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 82
		,id2 => 4010
		,gid => 400
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 83
		,id2 => 4011
		,gid => 400
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 84
		,id2 => 4012
		,gid => 400
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 85
		,id2 => 4013
		,gid => 400
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 86
		,id2 => 4014
		,gid => 400
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 87
		,id2 => 4015
		,gid => 400
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 88
		,id2 => 4016
		,gid => 400
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 89
		,id2 => 4017
		,gid => 400
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 90
		,id2 => 4018
		,gid => 400
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 91
		,id2 => 4019
		,gid => 400
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 92
		,id2 => 4020
		,gid => 400
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 93
		,id2 => 4021
		,gid => 400
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 94
		,id2 => 4022
		,gid => 400
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 95
		,id2 => 4023
		,gid => 400
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 96
		,id2 => 4024
		,gid => 400
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(300) ->   [	#{
		id => 49
		,id2 => 3001
		,gid => 300
		,name => ?T("盖亚碎片")
		,item_id => 20025
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 50
		,id2 => 3001
		,gid => 300
		,name => ?T("精灵王子碎片")
		,item_id => 20034
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 51
		,id2 => 3001
		,gid => 300
		,name => ?T("影刹碎片")
		,item_id => 20043
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 52
		,id2 => 3001
		,gid => 300
		,name => ?T("娜迦公主碎片")
		,item_id => 20052
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 53
		,id2 => 3001
		,gid => 300
		,name => ?T("阿瑞斯碎片")
		,item_id => 20048
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 54
		,id2 => 3006
		,gid => 300
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 55
		,id2 => 3007
		,gid => 300
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 56
		,id2 => 3008
		,gid => 300
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 57
		,id2 => 3009
		,gid => 300
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 58
		,id2 => 3010
		,gid => 300
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 59
		,id2 => 3011
		,gid => 300
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 60
		,id2 => 3012
		,gid => 300
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 61
		,id2 => 3013
		,gid => 300
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 62
		,id2 => 3014
		,gid => 300
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 63
		,id2 => 3015
		,gid => 300
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 64
		,id2 => 3016
		,gid => 300
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 65
		,id2 => 3017
		,gid => 300
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 66
		,id2 => 3018
		,gid => 300
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 67
		,id2 => 3019
		,gid => 300
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 68
		,id2 => 3020
		,gid => 300
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 69
		,id2 => 3021
		,gid => 300
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 70
		,id2 => 3022
		,gid => 300
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 71
		,id2 => 3023
		,gid => 300
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 72
		,id2 => 3024
		,gid => 300
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(200) ->   [	#{
		id => 25
		,id2 => 2001
		,gid => 200
		,name => ?T("奥丁碎片")
		,item_id => 20024
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 26
		,id2 => 2001
		,gid => 200
		,name => ?T("菲尼克斯碎片")
		,item_id => 20038
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 27
		,id2 => 2001
		,gid => 200
		,name => ?T("凯兰崔尔碎片")
		,item_id => 20028
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 28
		,id2 => 2001
		,gid => 200
		,name => ?T("埃恩德隆碎片")
		,item_id => 20044
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 29
		,id2 => 2001
		,gid => 200
		,name => ?T("树界守卫碎片")
		,item_id => 20051
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 30
		,id2 => 2006
		,gid => 200
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 31
		,id2 => 2007
		,gid => 200
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 32
		,id2 => 2008
		,gid => 200
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 33
		,id2 => 2009
		,gid => 200
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 34
		,id2 => 2010
		,gid => 200
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 35
		,id2 => 2011
		,gid => 200
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 36
		,id2 => 2012
		,gid => 200
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 37
		,id2 => 2013
		,gid => 200
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 38
		,id2 => 2014
		,gid => 200
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 39
		,id2 => 2015
		,gid => 200
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 40
		,id2 => 2016
		,gid => 200
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 41
		,id2 => 2017
		,gid => 200
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 42
		,id2 => 2018
		,gid => 200
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 43
		,id2 => 2019
		,gid => 200
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 44
		,id2 => 2020
		,gid => 200
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 45
		,id2 => 2021
		,gid => 200
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 46
		,id2 => 2022
		,gid => 200
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 47
		,id2 => 2023
		,gid => 200
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 48
		,id2 => 2024
		,gid => 200
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(100) ->   [	#{
		id => 1
		,id2 => 1001
		,gid => 100
		,name => ?T("波塞冬碎片")
		,item_id => 20021
		,item_num => 5
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 2
		,id2 => 1001
		,gid => 100
		,name => ?T("冰霜巨龙碎片")
		,item_id => 20037
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 3
		,id2 => 1001
		,gid => 100
		,name => ?T("赫拉碎片")
		,item_id => 20081
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 4
		,id2 => 1001
		,gid => 100
		,name => ?T("死亡骑士碎片")
		,item_id => 20049
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 5
		,id2 => 1001
		,gid => 100
		,name => ?T("游侠射手碎片")
		,item_id => 20050
		,item_num => 5
		,pos => 1
		,rand => 100
		,not_hit_in_m => 0
		,not_hit_in_m_after => 4
		,must_out => 4
		,limit_count => 0
		,notice => 1
	}, 	#{
		id => 6
		,id2 => 1006
		,gid => 100
		,name => ?T("传说符石")
		,item_id => 10212
		,item_num => 1
		,pos => 1
		,rand => 30
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 2
		,notice => 1
	}, 	#{
		id => 7
		,id2 => 1007
		,gid => 100
		,name => ?T("稀有符石")
		,item_id => 10211
		,item_num => 1
		,pos => 1
		,rand => 50
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 3
		,notice => 0
	}, 	#{
		id => 8
		,id2 => 1008
		,gid => 100
		,name => ?T("精良符石")
		,item_id => 10210
		,item_num => 1
		,pos => 1
		,rand => 80
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 5
		,notice => 0
	}, 	#{
		id => 9
		,id2 => 1009
		,gid => 100
		,name => ?T("万能碎片")
		,item_id => 10213
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 20
		,notice => 0
	}, 	#{
		id => 10
		,id2 => 1010
		,gid => 100
		,name => ?T("金币")
		,item_id => 1
		,item_num => 50000
		,pos => 1
		,rand => 1500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 11
		,id2 => 1011
		,gid => 100
		,name => ?T("金币")
		,item_id => 1
		,item_num => 100000
		,pos => 1
		,rand => 1340
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 12
		,id2 => 1012
		,gid => 100
		,name => ?T("经验药水(大)")
		,item_id => 10302
		,item_num => 10
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 13
		,id2 => 1013
		,gid => 100
		,name => ?T("神格")
		,item_id => 13
		,item_num => 150
		,pos => 1
		,rand => 800
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 14
		,id2 => 1014
		,gid => 100
		,name => ?T("高级材料包")
		,item_id => 30050
		,item_num => 1
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 15
		,id2 => 1015
		,gid => 100
		,name => ?T("紫色+1材料宝箱")
		,item_id => 30036
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 16
		,id2 => 1016
		,gid => 100
		,name => ?T("紫色+2材料宝箱")
		,item_id => 30037
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 17
		,id2 => 1017
		,gid => 100
		,name => ?T("紫色+3材料宝箱")
		,item_id => 30038
		,item_num => 2
		,pos => 1
		,rand => 400
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 18
		,id2 => 1018
		,gid => 100
		,name => ?T("低级神魂")
		,item_id => 10204
		,item_num => 5
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 19
		,id2 => 1019
		,gid => 100
		,name => ?T("中级神魂")
		,item_id => 10205
		,item_num => 1
		,pos => 1
		,rand => 200
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 20
		,id2 => 1020
		,gid => 100
		,name => ?T("高级神魂")
		,item_id => 10206
		,item_num => 1
		,pos => 1
		,rand => 300
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 21
		,id2 => 1021
		,gid => 100
		,name => ?T("副本双倍令")
		,item_id => 10411
		,item_num => 2
		,pos => 1
		,rand => 600
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 22
		,id2 => 1022
		,gid => 100
		,name => ?T("主宰印迹")
		,item_id => 14600
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 23
		,id2 => 1023
		,gid => 100
		,name => ?T("诸神印迹")
		,item_id => 14601
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}, 	#{
		id => 24
		,id2 => 1024
		,gid => 100
		,name => ?T("死亡印迹")
		,item_id => 14602
		,item_num => 2
		,pos => 1
		,rand => 500
		,not_hit_in_m => 0
		,not_hit_in_m_after => 0
		,must_out => 0
		,limit_count => 0
		,notice => 0
	}];
list(_)->[].

rank_items({100,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({100,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({100,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({100,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({100,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({100,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({100,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items({200,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({200,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({200,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({200,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({200,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({200,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({200,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items({300,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({300,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({300,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({300,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({300,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({300,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({300,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items({400,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({400,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({400,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({400,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({400,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({400,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({400,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items({500,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({500,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({500,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({500,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({500,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({500,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({500,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items({600,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({600,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({600,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({600,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({600,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({600,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({600,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items({700,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({700,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({700,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({700,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({700,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({700,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({700,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items({800,Rank}) when Rank >= 1 andalso Rank =< 1 -> {1, 1, [{1,800}], [{5,9}]};
rank_items({800,Rank}) when Rank >= 2 andalso Rank =< 2 -> {2, 2, [{1,700}], [{5,7}]};
rank_items({800,Rank}) when Rank >= 3 andalso Rank =< 3 -> {3, 3, [{1,600}], [{5,5}]};
rank_items({800,Rank}) when Rank >= 4 andalso Rank =< 10 -> {4, 10, [{1,500}], [{5,3}]};
rank_items({800,Rank}) when Rank >= 11 andalso Rank =< 20 -> {11, 20, [{1,400}], [{4,9}]};
rank_items({800,Rank}) when Rank >= 21 andalso Rank =< 50 -> {21, 50, [{1,300}], [{4,7}]};
rank_items({800,Rank}) when Rank >= 51 andalso Rank =< 100 -> {51, 100, [{1,200}], [{4,5}]};
rank_items(_Info)-> ?ERR("rank_items_data_not_exist===>~w", [_Info]), undefined.

quest_ids(1900) ->   [127, 128, 129, 130, 131, 132, 133];
quest_ids(1800) ->   [120, 121, 122, 123, 124, 125, 126];
quest_ids(1700) ->   [113, 114, 115, 116, 117, 118, 119];
quest_ids(1600) ->   [106, 107, 108, 109, 110, 111, 112];
quest_ids(1500) ->   [99, 100, 101, 102, 103, 104, 105];
quest_ids(1400) ->   [92, 93, 94, 95, 96, 97, 98];
quest_ids(1300) ->   [85, 86, 87, 88, 89, 90, 91];
quest_ids(1200) ->   [78, 79, 80, 81, 82, 83, 84];
quest_ids(1100) ->   [71, 72, 73, 74, 75, 76, 77];
quest_ids(1000) ->   [64, 65, 66, 67, 68, 69, 70];
quest_ids(900) ->   [57, 58, 59, 60, 61, 62, 63];
quest_ids(800) ->   [50, 51, 52, 53, 54, 55, 56];
quest_ids(700) ->   [43, 44, 45, 46, 47, 48, 49];
quest_ids(600) ->   [36, 37, 38, 39, 40, 41, 42];
quest_ids(500) ->   [29, 30, 31, 32, 33, 34, 35];
quest_ids(400) ->   [22, 23, 24, 25, 26, 27, 28];
quest_ids(300) ->   [15, 16, 17, 18, 19, 20, 21];
quest_ids(200) ->   [8, 9, 10, 11, 12, 13, 14];
quest_ids(100) ->   [1, 2, 3, 4, 5, 6, 7];
quest_ids(_)->[].

get_quest(1) -> 
	#{
		gid => 100
		,id => 1
		,target_num => 10
		,rewards => [{20021,5},{10214,10},{1,20000}]
	};
get_quest(2) -> 
	#{
		gid => 100
		,id => 2
		,target_num => 30
		,rewards => [{20021,10},{10214,10},{1,30000}]
	};
get_quest(3) -> 
	#{
		gid => 100
		,id => 3
		,target_num => 60
		,rewards => [{20021,15},{10214,15},{1,50000}]
	};
get_quest(4) -> 
	#{
		gid => 100
		,id => 4
		,target_num => 100
		,rewards => [{20021,20},{10214,15},{1,80000}]
	};
get_quest(5) -> 
	#{
		gid => 100
		,id => 5
		,target_num => 150
		,rewards => [{20021,30},{10214,20},{1,100000}]
	};
get_quest(6) -> 
	#{
		gid => 100
		,id => 6
		,target_num => 250
		,rewards => [{20021,45},{10214,20},{1,120000}]
	};
get_quest(7) -> 
	#{
		gid => 100
		,id => 7
		,target_num => 400
		,rewards => [{20021,60},{10214,25},{1,150000}]
	};
get_quest(8) -> 
	#{
		gid => 200
		,id => 8
		,target_num => 10
		,rewards => [{20024,5},{10214,10},{1,20000}]
	};
get_quest(9) -> 
	#{
		gid => 200
		,id => 9
		,target_num => 30
		,rewards => [{20024,10},{10214,10},{1,30000}]
	};
get_quest(10) -> 
	#{
		gid => 200
		,id => 10
		,target_num => 60
		,rewards => [{20024,15},{10214,15},{1,50000}]
	};
get_quest(11) -> 
	#{
		gid => 200
		,id => 11
		,target_num => 100
		,rewards => [{20024,20},{10214,15},{1,80000}]
	};
get_quest(12) -> 
	#{
		gid => 200
		,id => 12
		,target_num => 150
		,rewards => [{20024,30},{10214,20},{1,100000}]
	};
get_quest(13) -> 
	#{
		gid => 200
		,id => 13
		,target_num => 250
		,rewards => [{20024,45},{10214,20},{1,120000}]
	};
get_quest(14) -> 
	#{
		gid => 200
		,id => 14
		,target_num => 400
		,rewards => [{20024,60},{10214,25},{1,150000}]
	};
get_quest(15) -> 
	#{
		gid => 300
		,id => 15
		,target_num => 10
		,rewards => [{20025,5},{10214,10},{1,20000}]
	};
get_quest(16) -> 
	#{
		gid => 300
		,id => 16
		,target_num => 30
		,rewards => [{20025,10},{10214,10},{1,30000}]
	};
get_quest(17) -> 
	#{
		gid => 300
		,id => 17
		,target_num => 60
		,rewards => [{20025,15},{10214,15},{1,50000}]
	};
get_quest(18) -> 
	#{
		gid => 300
		,id => 18
		,target_num => 100
		,rewards => [{20025,20},{10214,15},{1,80000}]
	};
get_quest(19) -> 
	#{
		gid => 300
		,id => 19
		,target_num => 150
		,rewards => [{20025,30},{10214,20},{1,100000}]
	};
get_quest(20) -> 
	#{
		gid => 300
		,id => 20
		,target_num => 250
		,rewards => [{20025,45},{10214,20},{1,120000}]
	};
get_quest(21) -> 
	#{
		gid => 300
		,id => 21
		,target_num => 400
		,rewards => [{20025,60},{10214,25},{1,150000}]
	};
get_quest(22) -> 
	#{
		gid => 400
		,id => 22
		,target_num => 10
		,rewards => [{20026,5},{10214,10},{1,20000}]
	};
get_quest(23) -> 
	#{
		gid => 400
		,id => 23
		,target_num => 30
		,rewards => [{20026,10},{10214,10},{1,30000}]
	};
get_quest(24) -> 
	#{
		gid => 400
		,id => 24
		,target_num => 60
		,rewards => [{20026,15},{10214,15},{1,50000}]
	};
get_quest(25) -> 
	#{
		gid => 400
		,id => 25
		,target_num => 100
		,rewards => [{20026,20},{10214,15},{1,80000}]
	};
get_quest(26) -> 
	#{
		gid => 400
		,id => 26
		,target_num => 150
		,rewards => [{20026,30},{10214,20},{1,100000}]
	};
get_quest(27) -> 
	#{
		gid => 400
		,id => 27
		,target_num => 250
		,rewards => [{20026,45},{10214,20},{1,120000}]
	};
get_quest(28) -> 
	#{
		gid => 400
		,id => 28
		,target_num => 400
		,rewards => [{20026,60},{10214,25},{1,150000}]
	};
get_quest(29) -> 
	#{
		gid => 500
		,id => 29
		,target_num => 10
		,rewards => [{20081,5},{10214,10},{1,20000}]
	};
get_quest(30) -> 
	#{
		gid => 500
		,id => 30
		,target_num => 30
		,rewards => [{20081,10},{10214,10},{1,30000}]
	};
get_quest(31) -> 
	#{
		gid => 500
		,id => 31
		,target_num => 60
		,rewards => [{20081,15},{10214,15},{1,50000}]
	};
get_quest(32) -> 
	#{
		gid => 500
		,id => 32
		,target_num => 100
		,rewards => [{20081,20},{10214,15},{1,80000}]
	};
get_quest(33) -> 
	#{
		gid => 500
		,id => 33
		,target_num => 150
		,rewards => [{20081,30},{10214,20},{1,100000}]
	};
get_quest(34) -> 
	#{
		gid => 500
		,id => 34
		,target_num => 250
		,rewards => [{20081,45},{10214,20},{1,120000}]
	};
get_quest(35) -> 
	#{
		gid => 500
		,id => 35
		,target_num => 400
		,rewards => [{20081,60},{10214,25},{1,150000}]
	};
get_quest(36) -> 
	#{
		gid => 600
		,id => 36
		,target_num => 10
		,rewards => [{20033,5},{10214,10},{1,20000}]
	};
get_quest(37) -> 
	#{
		gid => 600
		,id => 37
		,target_num => 30
		,rewards => [{20033,10},{10214,10},{1,30000}]
	};
get_quest(38) -> 
	#{
		gid => 600
		,id => 38
		,target_num => 60
		,rewards => [{20033,15},{10214,15},{1,50000}]
	};
get_quest(39) -> 
	#{
		gid => 600
		,id => 39
		,target_num => 100
		,rewards => [{20033,20},{10214,15},{1,80000}]
	};
get_quest(40) -> 
	#{
		gid => 600
		,id => 40
		,target_num => 150
		,rewards => [{20033,30},{10214,20},{1,100000}]
	};
get_quest(41) -> 
	#{
		gid => 600
		,id => 41
		,target_num => 250
		,rewards => [{20033,45},{10214,20},{1,120000}]
	};
get_quest(42) -> 
	#{
		gid => 600
		,id => 42
		,target_num => 400
		,rewards => [{20033,60},{10214,25},{1,150000}]
	};
get_quest(43) -> 
	#{
		gid => 700
		,id => 43
		,target_num => 10
		,rewards => [{20035,5},{10214,10},{1,20000}]
	};
get_quest(44) -> 
	#{
		gid => 700
		,id => 44
		,target_num => 30
		,rewards => [{20035,10},{10214,10},{1,30000}]
	};
get_quest(45) -> 
	#{
		gid => 700
		,id => 45
		,target_num => 60
		,rewards => [{20035,15},{10214,15},{1,50000}]
	};
get_quest(46) -> 
	#{
		gid => 700
		,id => 46
		,target_num => 100
		,rewards => [{20035,20},{10214,15},{1,80000}]
	};
get_quest(47) -> 
	#{
		gid => 700
		,id => 47
		,target_num => 150
		,rewards => [{20035,30},{10214,20},{1,100000}]
	};
get_quest(48) -> 
	#{
		gid => 700
		,id => 48
		,target_num => 250
		,rewards => [{20035,45},{10214,20},{1,120000}]
	};
get_quest(49) -> 
	#{
		gid => 700
		,id => 49
		,target_num => 400
		,rewards => [{20035,60},{10214,25},{1,150000}]
	};
get_quest(50) -> 
	#{
		gid => 800
		,id => 50
		,target_num => 10
		,rewards => [{20036,5},{10214,10},{1,20000}]
	};
get_quest(51) -> 
	#{
		gid => 800
		,id => 51
		,target_num => 30
		,rewards => [{20036,10},{10214,10},{1,30000}]
	};
get_quest(52) -> 
	#{
		gid => 800
		,id => 52
		,target_num => 60
		,rewards => [{20036,15},{10214,15},{1,50000}]
	};
get_quest(53) -> 
	#{
		gid => 800
		,id => 53
		,target_num => 100
		,rewards => [{20036,20},{10214,15},{1,80000}]
	};
get_quest(54) -> 
	#{
		gid => 800
		,id => 54
		,target_num => 150
		,rewards => [{20036,30},{10214,20},{1,100000}]
	};
get_quest(55) -> 
	#{
		gid => 800
		,id => 55
		,target_num => 250
		,rewards => [{20036,45},{10214,20},{1,120000}]
	};
get_quest(56) -> 
	#{
		gid => 800
		,id => 56
		,target_num => 400
		,rewards => [{20036,60},{10214,25},{1,150000}]
	};
get_quest(57) -> 
	#{
		gid => 900
		,id => 57
		,target_num => 10
		,rewards => [{20040,5},{10214,10},{1,20000}]
	};
get_quest(58) -> 
	#{
		gid => 900
		,id => 58
		,target_num => 30
		,rewards => [{20040,10},{10214,10},{1,30000}]
	};
get_quest(59) -> 
	#{
		gid => 900
		,id => 59
		,target_num => 60
		,rewards => [{20040,15},{10214,15},{1,50000}]
	};
get_quest(60) -> 
	#{
		gid => 900
		,id => 60
		,target_num => 100
		,rewards => [{20040,20},{10214,15},{1,80000}]
	};
get_quest(61) -> 
	#{
		gid => 900
		,id => 61
		,target_num => 150
		,rewards => [{20040,30},{10214,20},{1,100000}]
	};
get_quest(62) -> 
	#{
		gid => 900
		,id => 62
		,target_num => 250
		,rewards => [{20040,45},{10214,20},{1,120000}]
	};
get_quest(63) -> 
	#{
		gid => 900
		,id => 63
		,target_num => 400
		,rewards => [{20040,60},{10214,25},{1,150000}]
	};
get_quest(64) -> 
	#{
		gid => 1000
		,id => 64
		,target_num => 10
		,rewards => [{20041,5},{10214,10},{1,20000}]
	};
get_quest(65) -> 
	#{
		gid => 1000
		,id => 65
		,target_num => 30
		,rewards => [{20041,10},{10214,10},{1,30000}]
	};
get_quest(66) -> 
	#{
		gid => 1000
		,id => 66
		,target_num => 60
		,rewards => [{20041,15},{10214,15},{1,50000}]
	};
get_quest(67) -> 
	#{
		gid => 1000
		,id => 67
		,target_num => 100
		,rewards => [{20041,20},{10214,15},{1,80000}]
	};
get_quest(68) -> 
	#{
		gid => 1000
		,id => 68
		,target_num => 150
		,rewards => [{20041,30},{10214,20},{1,100000}]
	};
get_quest(69) -> 
	#{
		gid => 1000
		,id => 69
		,target_num => 250
		,rewards => [{20041,45},{10214,20},{1,120000}]
	};
get_quest(70) -> 
	#{
		gid => 1000
		,id => 70
		,target_num => 400
		,rewards => [{20041,60},{10214,25},{1,150000}]
	};
get_quest(71) -> 
	#{
		gid => 1100
		,id => 71
		,target_num => 10
		,rewards => [{20042,5},{10214,10},{1,20000}]
	};
get_quest(72) -> 
	#{
		gid => 1100
		,id => 72
		,target_num => 30
		,rewards => [{20042,10},{10214,10},{1,30000}]
	};
get_quest(73) -> 
	#{
		gid => 1100
		,id => 73
		,target_num => 60
		,rewards => [{20042,15},{10214,15},{1,50000}]
	};
get_quest(74) -> 
	#{
		gid => 1100
		,id => 74
		,target_num => 100
		,rewards => [{20042,20},{10214,15},{1,80000}]
	};
get_quest(75) -> 
	#{
		gid => 1100
		,id => 75
		,target_num => 150
		,rewards => [{20042,30},{10214,20},{1,100000}]
	};
get_quest(76) -> 
	#{
		gid => 1100
		,id => 76
		,target_num => 250
		,rewards => [{20042,45},{10214,20},{1,120000}]
	};
get_quest(77) -> 
	#{
		gid => 1100
		,id => 77
		,target_num => 400
		,rewards => [{20042,60},{10214,25},{1,150000}]
	};
get_quest(78) -> 
	#{
		gid => 1200
		,id => 78
		,target_num => 10
		,rewards => [{20043,5},{10214,10},{1,20000}]
	};
get_quest(79) -> 
	#{
		gid => 1200
		,id => 79
		,target_num => 30
		,rewards => [{20043,10},{10214,10},{1,30000}]
	};
get_quest(80) -> 
	#{
		gid => 1200
		,id => 80
		,target_num => 60
		,rewards => [{20043,15},{10214,15},{1,50000}]
	};
get_quest(81) -> 
	#{
		gid => 1200
		,id => 81
		,target_num => 100
		,rewards => [{20043,20},{10214,15},{1,80000}]
	};
get_quest(82) -> 
	#{
		gid => 1200
		,id => 82
		,target_num => 150
		,rewards => [{20043,30},{10214,20},{1,100000}]
	};
get_quest(83) -> 
	#{
		gid => 1200
		,id => 83
		,target_num => 250
		,rewards => [{20043,45},{10214,20},{1,120000}]
	};
get_quest(84) -> 
	#{
		gid => 1200
		,id => 84
		,target_num => 400
		,rewards => [{20043,60},{10214,25},{1,150000}]
	};
get_quest(85) -> 
	#{
		gid => 1300
		,id => 85
		,target_num => 10
		,rewards => [{20028,5},{10214,10},{1,20000}]
	};
get_quest(86) -> 
	#{
		gid => 1300
		,id => 86
		,target_num => 30
		,rewards => [{20028,10},{10214,10},{1,30000}]
	};
get_quest(87) -> 
	#{
		gid => 1300
		,id => 87
		,target_num => 60
		,rewards => [{20028,15},{10214,15},{1,50000}]
	};
get_quest(88) -> 
	#{
		gid => 1300
		,id => 88
		,target_num => 100
		,rewards => [{20028,20},{10214,15},{1,80000}]
	};
get_quest(89) -> 
	#{
		gid => 1300
		,id => 89
		,target_num => 150
		,rewards => [{20028,30},{10214,20},{1,100000}]
	};
get_quest(90) -> 
	#{
		gid => 1300
		,id => 90
		,target_num => 250
		,rewards => [{20028,45},{10214,20},{1,120000}]
	};
get_quest(91) -> 
	#{
		gid => 1300
		,id => 91
		,target_num => 400
		,rewards => [{20028,60},{10214,25},{1,150000}]
	};
get_quest(92) -> 
	#{
		gid => 1400
		,id => 92
		,target_num => 10
		,rewards => [{20024,5},{10214,10},{1,20000}]
	};
get_quest(93) -> 
	#{
		gid => 1400
		,id => 93
		,target_num => 30
		,rewards => [{20024,10},{10214,10},{1,30000}]
	};
get_quest(94) -> 
	#{
		gid => 1400
		,id => 94
		,target_num => 60
		,rewards => [{20024,15},{10214,15},{1,50000}]
	};
get_quest(95) -> 
	#{
		gid => 1400
		,id => 95
		,target_num => 100
		,rewards => [{20024,20},{10214,15},{1,80000}]
	};
get_quest(96) -> 
	#{
		gid => 1400
		,id => 96
		,target_num => 150
		,rewards => [{20024,30},{10214,20},{1,100000}]
	};
get_quest(97) -> 
	#{
		gid => 1400
		,id => 97
		,target_num => 250
		,rewards => [{20024,45},{10214,20},{1,120000}]
	};
get_quest(98) -> 
	#{
		gid => 1400
		,id => 98
		,target_num => 400
		,rewards => [{20024,60},{10214,25},{1,150000}]
	};
get_quest(99) -> 
	#{
		gid => 1500
		,id => 99
		,target_num => 10
		,rewards => [{20026,5},{10214,10},{1,20000}]
	};
get_quest(100) -> 
	#{
		gid => 1500
		,id => 100
		,target_num => 30
		,rewards => [{20026,10},{10214,10},{1,30000}]
	};
get_quest(101) -> 
	#{
		gid => 1500
		,id => 101
		,target_num => 60
		,rewards => [{20026,15},{10214,15},{1,50000}]
	};
get_quest(102) -> 
	#{
		gid => 1500
		,id => 102
		,target_num => 100
		,rewards => [{20026,20},{10214,15},{1,80000}]
	};
get_quest(103) -> 
	#{
		gid => 1500
		,id => 103
		,target_num => 150
		,rewards => [{20026,30},{10214,20},{1,100000}]
	};
get_quest(104) -> 
	#{
		gid => 1500
		,id => 104
		,target_num => 250
		,rewards => [{20026,45},{10214,20},{1,120000}]
	};
get_quest(105) -> 
	#{
		gid => 1500
		,id => 105
		,target_num => 400
		,rewards => [{20026,60},{10214,25},{1,150000}]
	};
get_quest(106) -> 
	#{
		gid => 1600
		,id => 106
		,target_num => 10
		,rewards => [{20081,5},{10214,10},{1,20000}]
	};
get_quest(107) -> 
	#{
		gid => 1600
		,id => 107
		,target_num => 30
		,rewards => [{20081,10},{10214,10},{1,30000}]
	};
get_quest(108) -> 
	#{
		gid => 1600
		,id => 108
		,target_num => 60
		,rewards => [{20081,15},{10214,15},{1,50000}]
	};
get_quest(109) -> 
	#{
		gid => 1600
		,id => 109
		,target_num => 100
		,rewards => [{20081,20},{10214,15},{1,80000}]
	};
get_quest(110) -> 
	#{
		gid => 1600
		,id => 110
		,target_num => 150
		,rewards => [{20081,30},{10214,20},{1,100000}]
	};
get_quest(111) -> 
	#{
		gid => 1600
		,id => 111
		,target_num => 250
		,rewards => [{20081,45},{10214,20},{1,120000}]
	};
get_quest(112) -> 
	#{
		gid => 1600
		,id => 112
		,target_num => 400
		,rewards => [{20081,60},{10214,25},{1,150000}]
	};
get_quest(113) -> 
	#{
		gid => 1700
		,id => 113
		,target_num => 10
		,rewards => [{20022,5},{10214,10},{1,20000}]
	};
get_quest(114) -> 
	#{
		gid => 1700
		,id => 114
		,target_num => 30
		,rewards => [{20022,10},{10214,10},{1,30000}]
	};
get_quest(115) -> 
	#{
		gid => 1700
		,id => 115
		,target_num => 60
		,rewards => [{20022,15},{10214,15},{1,50000}]
	};
get_quest(116) -> 
	#{
		gid => 1700
		,id => 116
		,target_num => 100
		,rewards => [{20022,20},{10214,15},{1,80000}]
	};
get_quest(117) -> 
	#{
		gid => 1700
		,id => 117
		,target_num => 150
		,rewards => [{20022,30},{10214,20},{1,100000}]
	};
get_quest(118) -> 
	#{
		gid => 1700
		,id => 118
		,target_num => 250
		,rewards => [{20022,45},{10214,20},{1,120000}]
	};
get_quest(119) -> 
	#{
		gid => 1700
		,id => 119
		,target_num => 400
		,rewards => [{20022,60},{10214,25},{1,150000}]
	};
get_quest(120) -> 
	#{
		gid => 1800
		,id => 120
		,target_num => 10
		,rewards => [{20082,5},{10214,10},{1,20000}]
	};
get_quest(121) -> 
	#{
		gid => 1800
		,id => 121
		,target_num => 30
		,rewards => [{20082,10},{10214,10},{1,30000}]
	};
get_quest(122) -> 
	#{
		gid => 1800
		,id => 122
		,target_num => 60
		,rewards => [{20082,15},{10214,15},{1,50000}]
	};
get_quest(123) -> 
	#{
		gid => 1800
		,id => 123
		,target_num => 100
		,rewards => [{20082,20},{10214,15},{1,80000}]
	};
get_quest(124) -> 
	#{
		gid => 1800
		,id => 124
		,target_num => 150
		,rewards => [{20082,30},{10214,20},{1,100000}]
	};
get_quest(125) -> 
	#{
		gid => 1800
		,id => 125
		,target_num => 250
		,rewards => [{20082,45},{10214,20},{1,120000}]
	};
get_quest(126) -> 
	#{
		gid => 1800
		,id => 126
		,target_num => 400
		,rewards => [{20082,60},{10214,25},{1,150000}]
	};
get_quest(127) -> 
	#{
		gid => 1900
		,id => 127
		,target_num => 10
		,rewards => [{20084,5},{10214,10},{1,20000}]
	};
get_quest(128) -> 
	#{
		gid => 1900
		,id => 128
		,target_num => 30
		,rewards => [{20084,10},{10214,10},{1,30000}]
	};
get_quest(129) -> 
	#{
		gid => 1900
		,id => 129
		,target_num => 60
		,rewards => [{20084,15},{10214,15},{1,50000}]
	};
get_quest(130) -> 
	#{
		gid => 1900
		,id => 130
		,target_num => 100
		,rewards => [{20084,20},{10214,15},{1,80000}]
	};
get_quest(131) -> 
	#{
		gid => 1900
		,id => 131
		,target_num => 150
		,rewards => [{20084,30},{10214,20},{1,100000}]
	};
get_quest(132) -> 
	#{
		gid => 1900
		,id => 132
		,target_num => 250
		,rewards => [{20084,45},{10214,20},{1,120000}]
	};
get_quest(133) -> 
	#{
		gid => 1900
		,id => 133
		,target_num => 400
		,rewards => [{20084,60},{10214,25},{1,150000}]
	};
get_quest(_Info)-> ?ERR("get_quest_data_not_exist===>~w", [_Info]), undefined.