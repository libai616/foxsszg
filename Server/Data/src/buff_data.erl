%%----------------------------------------------------
%% 此文件由数据工具生成 buff_data.xml
%% buff配置数据
%%----------------------------------------------------
-module(buff_data).
-export([
	get_buff/1
]).
-include("buff.hrl").
-include("common.hrl").

get_buff(1000) -> 
	#buff_data{
		bid = 1000
		,name = ?T("经验增幅")
		,type = add
		,time_type = system_time
		,group = 1000
		,effect = [{exp,2}]
		,seconds = 86400
	};
get_buff(1010) -> 
	#buff_data{
		bid = 1010
		,name = ?T("金币增幅")
		,type = add
		,time_type = system_time
		,group = 1010
		,effect = [{coin,2}]
		,seconds = 86400
	};
get_buff(1020) -> 
	#buff_data{
		bid = 1020
		,name = ?T("经验增幅")
		,type = add
		,time_type = system_time
		,group = 1000
		,effect = [{exp,2}]
		,seconds = 259200
	};
get_buff(1030) -> 
	#buff_data{
		bid = 1030
		,name = ?T("攻击加成")
		,type = add
		,time_type = system_time
		,group = 1030
		,effect = [{atk_per, 50}]
		,seconds = 0
	};
get_buff(1040) -> 
	#buff_data{
		bid = 1040
		,name = ?T("气血加成")
		,type = add
		,time_type = system_time
		,group = 1040
		,effect = [{hp_max_per, 100}]
		,seconds = 0
	};
get_buff(1050) -> 
	#buff_data{
		bid = 1050
		,name = ?T("伤害加成")
		,type = add
		,time_type = system_time
		,group = 1050
		,effect = [{dam,50}]
		,seconds = 0
	};
get_buff(1060) -> 
	#buff_data{
		bid = 1060
		,name = ?T("免伤加成")
		,type = add
		,time_type = system_time
		,group = 1060
		,effect = [{res,50}]
		,seconds = 0
	};
get_buff(1070) -> 
	#buff_data{
		bid = 1070
		,name = ?T("速度加成")
		,type = add
		,time_type = system_time
		,group = 1070
		,effect = [{speed_per,50}]
		,seconds = 0
	};
get_buff(2000) -> 
	#buff_data{
		bid = 2000
		,name = ?T("攻击+10%")
		,type = add
		,time_type = system_time
		,group = 2000
		,effect = [{atk_per, 50}]
		,seconds = 0
	};
get_buff(2010) -> 
	#buff_data{
		bid = 2010
		,name = ?T("攻击+15%")
		,type = add
		,time_type = system_time
		,group = 2010
		,effect = [{atk_per, 100}]
		,seconds = 0
	};
get_buff(2020) -> 
	#buff_data{
		bid = 2020
		,name = ?T("攻击+20%")
		,type = add
		,time_type = system_time
		,group = 2010
		,effect = [{atk_per, 150}]
		,seconds = 0
	};
get_buff(3000) -> 
	#buff_data{
		bid = 3000
		,name = ?T("攻击+10%")
		,type = add
		,time_type = system_time
		,group = 3000
		,effect = [{atk_per, 100}]
		,seconds = 3
	};
get_buff(3020) -> 
	#buff_data{
		bid = 3020
		,name = ?T("气血+10%")
		,type = add
		,time_type = system_time
		,group = 3020
		,effect = [{hp_max_per, 100}]
		,seconds = 3
	};
get_buff(3040) -> 
	#buff_data{
		bid = 3040
		,name = ?T("伤害+10%")
		,type = add
		,time_type = system_time
		,group = 3040
		,effect = [{dam,100}]
		,seconds = 3
	};
get_buff(3060) -> 
	#buff_data{
		bid = 3060
		,name = ?T("免伤+10%")
		,type = add
		,time_type = system_time
		,group = 3060
		,effect = [{res,100}]
		,seconds = 3
	};
get_buff(3080) -> 
	#buff_data{
		bid = 3080
		,name = ?T("速度+10%")
		,type = add
		,time_type = system_time
		,group = 3080
		,effect = [{speed_per,100}]
		,seconds = 3
	};
get_buff(3100) -> 
	#buff_data{
		bid = 3100
		,name = ?T("金币加成+10% ")
		,type = add
		,time_type = system_time
		,group = 3100
		,effect = [{adv_coin,100}]
		,seconds = 7200
	};
get_buff(3120) -> 
	#buff_data{
		bid = 3120
		,name = ?T("精炼石加成+20%")
		,type = add
		,time_type = system_time
		,group = 3120
		,effect = [{adv_item_10102,200}]
		,seconds = 7200
	};
get_buff(3140) -> 
	#buff_data{
		bid = 3140
		,name = ?T("怪物收益+10%")
		,type = add
		,time_type = system_time
		,group = 3140
		,effect = [{adv_mon,100}]
		,seconds = 7200
	};
get_buff(3160) -> 
	#buff_data{
		bid = 3160
		,name = ?T("采集翻倍+10%")
		,type = add
		,time_type = system_time
		,group = 3160
		,effect = [{adv_effect,100}]
		,seconds = 7200
	};
get_buff(3200) -> 
	#buff_data{
		bid = 3200
		,name = ?T("伤害+10%")
		,type = add
		,time_type = system_time
		,group = 3200
		,effect = [{dam,100}]
		,seconds = 600
	};
get_buff(900101) -> 
	#buff_data{
		bid = 900101
		,name = ?T("暴击+0.5%")
		,type = add
		,time_type = system_time
		,group = 900101
		,effect = [{crit_rate,5}]
		,seconds = 0
	};
get_buff(900102) -> 
	#buff_data{
		bid = 900102
		,name = ?T("防御+0.5%")
		,type = add
		,time_type = system_time
		,group = 900102
		,effect = [{def_per,5}]
		,seconds = 0
	};
get_buff(900103) -> 
	#buff_data{
		bid = 900103
		,name = ?T("攻击+0.5%")
		,type = add
		,time_type = system_time
		,group = 900103
		,effect = [{atk_per, 5}]
		,seconds = 0
	};
get_buff(900104) -> 
	#buff_data{
		bid = 900104
		,name = ?T("生命+0.5%")
		,type = add
		,time_type = system_time
		,group = 900104
		,effect = [{hp_max_per,5}]
		,seconds = 0
	};
get_buff(900105) -> 
	#buff_data{
		bid = 900105
		,name = ?T("伤害+0.5%")
		,type = add
		,time_type = system_time
		,group = 900105
		,effect = [{dam,5}]
		,seconds = 0
	};
get_buff(900106) -> 
	#buff_data{
		bid = 900106
		,name = ?T("免伤+0.5%")
		,type = add
		,time_type = system_time
		,group = 900106
		,effect = [{res,5}]
		,seconds = 0
	};
get_buff(900903) -> 
	#buff_data{
		bid = 900903
		,name = ?T("攻击+10%")
		,type = add
		,time_type = system_time
		,group = 900103
		,effect = [{atk_per, 100}]
		,seconds = 0
	};
get_buff(900503) -> 
	#buff_data{
		bid = 900503
		,name = ?T("攻击+2%")
		,type = add
		,time_type = system_time
		,group = 900503
		,effect = [{atk_per, 20}]
		,seconds = 0
	};
get_buff(900513) -> 
	#buff_data{
		bid = 900513
		,name = ?T("攻击+2%")
		,type = add
		,time_type = system_time
		,group = 900513
		,effect = [{atk_per, 20}]
		,seconds = 0
	};
get_buff(900523) -> 
	#buff_data{
		bid = 900523
		,name = ?T("攻击+3%")
		,type = add
		,time_type = system_time
		,group = 900523
		,effect = [{atk_per, 30}]
		,seconds = 0
	};
get_buff(900533) -> 
	#buff_data{
		bid = 900533
		,name = ?T("攻击+4%")
		,type = add
		,time_type = system_time
		,group = 900533
		,effect = [{atk_per, 40}]
		,seconds = 0
	};
get_buff(900543) -> 
	#buff_data{
		bid = 900543
		,name = ?T("攻击+5%")
		,type = add
		,time_type = system_time
		,group = 900543
		,effect = [{atk_per, 50}]
		,seconds = 0
	};
get_buff(900502) -> 
	#buff_data{
		bid = 900502
		,name = ?T("防御+2%")
		,type = add
		,time_type = system_time
		,group = 900502
		,effect = [{def_per,20}]
		,seconds = 0
	};
get_buff(900512) -> 
	#buff_data{
		bid = 900512
		,name = ?T("防御+2%")
		,type = add
		,time_type = system_time
		,group = 900512
		,effect = [{def_per,20}]
		,seconds = 0
	};
get_buff(900522) -> 
	#buff_data{
		bid = 900522
		,name = ?T("防御+3%")
		,type = add
		,time_type = system_time
		,group = 900522
		,effect = [{def_per,30}]
		,seconds = 0
	};
get_buff(900532) -> 
	#buff_data{
		bid = 900532
		,name = ?T("防御+4%")
		,type = add
		,time_type = system_time
		,group = 900532
		,effect = [{def_per,40}]
		,seconds = 0
	};
get_buff(900542) -> 
	#buff_data{
		bid = 900542
		,name = ?T("防御+5%")
		,type = add
		,time_type = system_time
		,group = 900542
		,effect = [{def_per,50}]
		,seconds = 0
	};
get_buff(_Info)-> ?ERR("get_buff_data_not_exist===>~w", [_Info]), undefined.