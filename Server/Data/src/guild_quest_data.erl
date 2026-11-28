%%----------------------------------------------------
%% 此文件由数据工具生成 guild_quest_data.xml
%% 帮会任务配置数据
%%----------------------------------------------------
-module(guild_quest_data).
-export([
	get_const/1,
	get_lev/1,
	list/0,
	get/1
]).
-include("common.hrl").
-include("guild_quest.hrl").
-include("quest.hrl").

get_const(open_glev) -> 1; %% ?T("功能开放所需公会等级")
get_const(_)->undefined.

get_lev(0) -> 
	#guild_quest_lev_data{
		lev = 0
		,exp = 30
		,attr = [{atk,0},{hp_max,0}]
	};
get_lev(1) -> 
	#guild_quest_lev_data{
		lev = 1
		,exp = 70
		,items = [{10,100},{1,10000}]
		,attr = [{atk,10},{hp_max,50}]
	};
get_lev(2) -> 
	#guild_quest_lev_data{
		lev = 2
		,exp = 120
		,items = [{10,100},{1,20000}]
		,attr = [{atk,20},{hp_max,100}]
	};
get_lev(3) -> 
	#guild_quest_lev_data{
		lev = 3
		,exp = 180
		,items = [{10,100},{1,30000}]
		,attr = [{atk,30},{hp_max,150}]
	};
get_lev(4) -> 
	#guild_quest_lev_data{
		lev = 4
		,exp = 250
		,items = [{10,100},{1,40000}]
		,attr = [{atk,40},{hp_max,200}]
	};
get_lev(5) -> 
	#guild_quest_lev_data{
		lev = 5
		,exp = 330
		,items = [{10,100},{1,50000}]
		,attr = [{atk,50},{hp_max,250}]
	};
get_lev(6) -> 
	#guild_quest_lev_data{
		lev = 6
		,exp = 420
		,items = [{10,100},{1,60000}]
		,attr = [{atk,60},{hp_max,300}]
	};
get_lev(7) -> 
	#guild_quest_lev_data{
		lev = 7
		,exp = 520
		,items = [{10,100},{1,70000}]
		,attr = [{atk,70},{hp_max,350}]
	};
get_lev(8) -> 
	#guild_quest_lev_data{
		lev = 8
		,exp = 630
		,items = [{10,100},{1,80000}]
		,attr = [{atk,80},{hp_max,400}]
	};
get_lev(9) -> 
	#guild_quest_lev_data{
		lev = 9
		,exp = 750
		,items = [{10,100},{1,90000}]
		,attr = [{atk,90},{hp_max,450}]
	};
get_lev(10) -> 
	#guild_quest_lev_data{
		lev = 10
		,exp = 880
		,items = [{10,100},{1,100000}]
		,attr = [{atk,100},{hp_max,500}]
	};
get_lev(11) -> 
	#guild_quest_lev_data{
		lev = 11
		,exp = 1020
		,items = [{10,150},{1,110000}]
		,attr = [{atk,110},{hp_max,550}]
	};
get_lev(12) -> 
	#guild_quest_lev_data{
		lev = 12
		,exp = 1170
		,items = [{10,150},{1,120000}]
		,attr = [{atk,120},{hp_max,600}]
	};
get_lev(13) -> 
	#guild_quest_lev_data{
		lev = 13
		,exp = 1330
		,items = [{10,150},{1,130000}]
		,attr = [{atk,130},{hp_max,650}]
	};
get_lev(14) -> 
	#guild_quest_lev_data{
		lev = 14
		,exp = 1500
		,items = [{10,150},{1,140000}]
		,attr = [{atk,140},{hp_max,700}]
	};
get_lev(15) -> 
	#guild_quest_lev_data{
		lev = 15
		,exp = 1680
		,items = [{10,150},{1,150000}]
		,attr = [{atk,150},{hp_max,750}]
	};
get_lev(16) -> 
	#guild_quest_lev_data{
		lev = 16
		,exp = 1870
		,items = [{10,150},{1,160000}]
		,attr = [{atk,160},{hp_max,800}]
	};
get_lev(17) -> 
	#guild_quest_lev_data{
		lev = 17
		,exp = 2070
		,items = [{10,150},{1,170000}]
		,attr = [{atk,170},{hp_max,850}]
	};
get_lev(18) -> 
	#guild_quest_lev_data{
		lev = 18
		,exp = 2280
		,items = [{10,150},{1,180000}]
		,attr = [{atk,180},{hp_max,900}]
	};
get_lev(19) -> 
	#guild_quest_lev_data{
		lev = 19
		,exp = 2500
		,items = [{10,150},{1,190000}]
		,attr = [{atk,190},{hp_max,950}]
	};
get_lev(20) -> 
	#guild_quest_lev_data{
		lev = 20
		,exp = 2730
		,items = [{10,150},{1,200000}]
		,attr = [{atk,200},{hp_max,1000}]
	};
get_lev(21) -> 
	#guild_quest_lev_data{
		lev = 21
		,exp = 2970
		,items = [{10,200},{1,210000}]
		,attr = [{atk,210},{hp_max,1050}]
	};
get_lev(22) -> 
	#guild_quest_lev_data{
		lev = 22
		,exp = 3220
		,items = [{10,200},{1,220000}]
		,attr = [{atk,220},{hp_max,1100}]
	};
get_lev(23) -> 
	#guild_quest_lev_data{
		lev = 23
		,exp = 3480
		,items = [{10,200},{1,230000}]
		,attr = [{atk,230},{hp_max,1150}]
	};
get_lev(24) -> 
	#guild_quest_lev_data{
		lev = 24
		,exp = 3750
		,items = [{10,200},{1,240000}]
		,attr = [{atk,240},{hp_max,1200}]
	};
get_lev(25) -> 
	#guild_quest_lev_data{
		lev = 25
		,exp = 4030
		,items = [{10,200},{1,250000}]
		,attr = [{atk,250},{hp_max,1250}]
	};
get_lev(26) -> 
	#guild_quest_lev_data{
		lev = 26
		,exp = 4320
		,items = [{10,200},{1,260000}]
		,attr = [{atk,260},{hp_max,1300}]
	};
get_lev(27) -> 
	#guild_quest_lev_data{
		lev = 27
		,exp = 4620
		,items = [{10,200},{1,270000}]
		,attr = [{atk,270},{hp_max,1350}]
	};
get_lev(28) -> 
	#guild_quest_lev_data{
		lev = 28
		,exp = 4930
		,items = [{10,200},{1,280000}]
		,attr = [{atk,280},{hp_max,1400}]
	};
get_lev(29) -> 
	#guild_quest_lev_data{
		lev = 29
		,exp = 5250
		,items = [{10,200},{1,290000}]
		,attr = [{atk,290},{hp_max,1450}]
	};
get_lev(30) -> 
	#guild_quest_lev_data{
		lev = 30
		,exp = 5580
		,items = [{10,200},{1,300000}]
		,attr = [{atk,300},{hp_max,1500}]
	};
get_lev(31) -> 
	#guild_quest_lev_data{
		lev = 31
		,exp = 5920
		,items = [{10,250},{1,310000}]
		,attr = [{atk,310},{hp_max,1550}]
	};
get_lev(32) -> 
	#guild_quest_lev_data{
		lev = 32
		,exp = 6270
		,items = [{10,250},{1,320000}]
		,attr = [{atk,320},{hp_max,1600}]
	};
get_lev(33) -> 
	#guild_quest_lev_data{
		lev = 33
		,exp = 6630
		,items = [{10,250},{1,330000}]
		,attr = [{atk,330},{hp_max,1650}]
	};
get_lev(34) -> 
	#guild_quest_lev_data{
		lev = 34
		,exp = 7000
		,items = [{10,250},{1,340000}]
		,attr = [{atk,340},{hp_max,1700}]
	};
get_lev(35) -> 
	#guild_quest_lev_data{
		lev = 35
		,exp = 7380
		,items = [{10,250},{1,350000}]
		,attr = [{atk,350},{hp_max,1750}]
	};
get_lev(36) -> 
	#guild_quest_lev_data{
		lev = 36
		,exp = 7770
		,items = [{10,250},{1,360000}]
		,attr = [{atk,360},{hp_max,1800}]
	};
get_lev(37) -> 
	#guild_quest_lev_data{
		lev = 37
		,exp = 8170
		,items = [{10,250},{1,370000}]
		,attr = [{atk,370},{hp_max,1850}]
	};
get_lev(38) -> 
	#guild_quest_lev_data{
		lev = 38
		,exp = 8580
		,items = [{10,250},{1,380000}]
		,attr = [{atk,380},{hp_max,1900}]
	};
get_lev(39) -> 
	#guild_quest_lev_data{
		lev = 39
		,exp = 9000
		,items = [{10,250},{1,390000}]
		,attr = [{atk,390},{hp_max,1950}]
	};
get_lev(40) -> 
	#guild_quest_lev_data{
		lev = 40
		,exp = 9430
		,items = [{10,250},{1,400000}]
		,attr = [{atk,400},{hp_max,2000}]
	};
get_lev(41) -> 
	#guild_quest_lev_data{
		lev = 41
		,exp = 9870
		,items = [{10,300},{1,410000}]
		,attr = [{atk,410},{hp_max,2050}]
	};
get_lev(42) -> 
	#guild_quest_lev_data{
		lev = 42
		,exp = 10320
		,items = [{10,300},{1,420000}]
		,attr = [{atk,420},{hp_max,2100}]
	};
get_lev(43) -> 
	#guild_quest_lev_data{
		lev = 43
		,exp = 10780
		,items = [{10,300},{1,430000}]
		,attr = [{atk,430},{hp_max,2150}]
	};
get_lev(44) -> 
	#guild_quest_lev_data{
		lev = 44
		,exp = 11250
		,items = [{10,300},{1,440000}]
		,attr = [{atk,440},{hp_max,2200}]
	};
get_lev(45) -> 
	#guild_quest_lev_data{
		lev = 45
		,exp = 11730
		,items = [{10,300},{1,450000}]
		,attr = [{atk,450},{hp_max,2250}]
	};
get_lev(46) -> 
	#guild_quest_lev_data{
		lev = 46
		,exp = 12220
		,items = [{10,300},{1,460000}]
		,attr = [{atk,460},{hp_max,2300}]
	};
get_lev(47) -> 
	#guild_quest_lev_data{
		lev = 47
		,exp = 12720
		,items = [{10,300},{1,470000}]
		,attr = [{atk,470},{hp_max,2350}]
	};
get_lev(48) -> 
	#guild_quest_lev_data{
		lev = 48
		,exp = 13230
		,items = [{10,300},{1,480000}]
		,attr = [{atk,480},{hp_max,2400}]
	};
get_lev(49) -> 
	#guild_quest_lev_data{
		lev = 49
		,exp = 13750
		,items = [{10,300},{1,490000}]
		,attr = [{atk,490},{hp_max,2450}]
	};
get_lev(50) -> 
	#guild_quest_lev_data{
		lev = 50
		,items = [{10,300},{1,500000}]
		,attr = [{atk,500},{hp_max,2500}]
	};
get_lev(_)->undefined.

list()->[101, 102, 107, 108, 109, 110, 111, 112, 201].

get(101) -> 
	#guild_quest_data{
		id = 101
		,name = ?T("升级公会技能")
		,type = 1
		,exp = 10
		,progress = [#quest_progress{label = evt_guild_skill, target = 0, target_val = 3, param = []}]
	};
get(102) -> 
	#guild_quest_data{
		id = 102
		,name = ?T("挑战公会副本")
		,type = 1
		,exp = 5
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get(107) -> 
	#guild_quest_data{
		id = 107
		,name = ?T("公会商店消费")
		,type = 1
		,exp = 5
		,progress = [#quest_progress{label = evt_exchange, target = 0, target_val = 2, param = [5]}]
	};
get(108) -> 
	#guild_quest_data{
		id = 108
		,name = ?T("金币捐献")
		,type = 1
		,exp = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 1, target_val = 1, param = []}]
	};
get(109) -> 
	#guild_quest_data{
		id = 109
		,name = ?T("钻石捐献")
		,type = 1
		,exp = 10
		,progress = [#quest_progress{label = evt_guild_donate, target = 2, target_val = 1, param = []}]
	};
get(110) -> 
	#guild_quest_data{
		id = 110
		,name = ?T("至尊钻石捐献")
		,type = 1
		,exp = 20
		,progress = [#quest_progress{label = evt_guild_donate, target = 3, target_val = 1, param = []}]
	};
get(111) -> 
	#guild_quest_data{
		id = 111
		,name = ?T("发送任意红包")
		,type = 1
		,exp = 20
		,progress = [#quest_progress{label = evt_guild_mem_red_packet_send, target = 0, target_val = 1, param = []}]
	};
get(112) -> 
	#guild_quest_data{
		id = 112
		,name = ?T("参与1次公会战挑战")
		,type = 1
		,exp = 10
		,progress = [#quest_progress{label = evt_guild_war, target = 0, target_val = 1, param = []}]
	};
get(201) -> 
	#guild_quest_data{
		id = 201
		,name = ?T("公会副本增益加成")
		,type = 2
		,exp = 50
		,progress = [#quest_progress{label = evt_guild_dun_buff, target = 0, target_val = 1, param = []}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.