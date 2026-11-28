%%----------------------------------------------------
%% 此文件由数据工具生成 combat_halo_data.xml
%% 战斗加成配置数据
%%----------------------------------------------------
-module(combat_halo_data).
-export([
	get_const/1,
	list_camp_halo/0,
	get_camp_halo/1,
	get_camp_type_dam/1,
	get_camp_type_hit_rate/1
]).
-include("common.hrl").


get_const(_)->undefined.

list_camp_halo()->[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23].

get_camp_halo(1) -> 
	#{
		id => 1
		,pos_info => [{1,5}]
		,attrs => [{hp_max_per,220},{atk_per,160},{hit_magic,30}]
	};
get_camp_halo(2) -> 
	#{
		id => 2
		,pos_info => [{2,5}]
		,attrs => [{hp_max_per,220},{atk_per,160},{crit_rate,30}]
	};
get_camp_halo(3) -> 
	#{
		id => 3
		,pos_info => [{3,5}]
		,attrs => [{hp_max_per,220},{atk_per,160},{dodge_rate,30}]
	};
get_camp_halo(4) -> 
	#{
		id => 4
		,pos_info => [{4,5}]
		,attrs => [{hp_max_per,300},{atk_per,200},{res,30}]
	};
get_camp_halo(5) -> 
	#{
		id => 5
		,pos_info => [{5,5}]
		,attrs => [{hp_max_per,300},{atk_per,200},{dam,30}]
	};
get_camp_halo(6) -> 
	#{
		id => 6
		,pos_info => [{1,4}]
		,attrs => [{hp_max_per,160},{atk_per,120}]
	};
get_camp_halo(7) -> 
	#{
		id => 7
		,pos_info => [{2,4}]
		,attrs => [{hp_max_per,160},{atk_per,120}]
	};
get_camp_halo(8) -> 
	#{
		id => 8
		,pos_info => [{3,4}]
		,attrs => [{hp_max_per,160},{atk_per,120}]
	};
get_camp_halo(9) -> 
	#{
		id => 9
		,pos_info => [{4,4}]
		,attrs => [{hp_max_per,220},{atk_per,150}]
	};
get_camp_halo(10) -> 
	#{
		id => 10
		,pos_info => [{5,4}]
		,attrs => [{hp_max_per,220},{atk_per,150}]
	};
get_camp_halo(11) -> 
	#{
		id => 11
		,pos_info => [{1,3}]
		,attrs => [{hp_max_per,110},{atk_per,80}]
	};
get_camp_halo(12) -> 
	#{
		id => 12
		,pos_info => [{2,3}]
		,attrs => [{hp_max_per,110},{atk_per,80}]
	};
get_camp_halo(13) -> 
	#{
		id => 13
		,pos_info => [{3,3}]
		,attrs => [{hp_max_per,110},{atk_per,80}]
	};
get_camp_halo(14) -> 
	#{
		id => 14
		,pos_info => [{4,3}]
		,attrs => [{hp_max_per,150},{atk_per,110}]
	};
get_camp_halo(15) -> 
	#{
		id => 15
		,pos_info => [{5,3}]
		,attrs => [{hp_max_per,150},{atk_per,110}]
	};
get_camp_halo(16) -> 
	#{
		id => 16
		,pos_info => [{1,2}]
		,attrs => [{hp_max_per,70},{atk_per,50}]
	};
get_camp_halo(17) -> 
	#{
		id => 17
		,pos_info => [{2,2}]
		,attrs => [{hp_max_per,70},{atk_per,50}]
	};
get_camp_halo(18) -> 
	#{
		id => 18
		,pos_info => [{3,2}]
		,attrs => [{hp_max_per,70},{atk_per,50}]
	};
get_camp_halo(19) -> 
	#{
		id => 19
		,pos_info => [{4,2}]
		,attrs => [{hp_max_per,100},{atk_per,70}]
	};
get_camp_halo(20) -> 
	#{
		id => 20
		,pos_info => [{5,2}]
		,attrs => [{hp_max_per,100},{atk_per,70}]
	};
get_camp_halo(21) -> 
	#{
		id => 21
		,pos_info => [{1,1},{2,1},{3,1},{4,1},{5,1}]
		,attrs => [{hp_max_per,170},{atk_per,120}]
	};
get_camp_halo(22) -> 
	#{
		id => 22
		,pos_info => [{4,1}]
		,attrs => [{hp_max_per,40},{atk_per,30}]
		,condition => 21
	};
get_camp_halo(23) -> 
	#{
		id => 23
		,pos_info => [{5,1}]
		,attrs => [{hp_max_per,40},{atk_per,30}]
		,condition => 21
	};
get_camp_halo(_Info)-> ?ERR("get_camp_halo_data_not_exist===>~w", [_Info]), undefined.

get_camp_type_dam({1, 2}) -> 250;
get_camp_type_dam({2, 3}) -> 250;
get_camp_type_dam({3, 1}) -> 250;
get_camp_type_dam({4, 5}) -> 250;
get_camp_type_dam({5, 4}) -> 250;
get_camp_type_dam(_)->0.

get_camp_type_hit_rate({1, 2}) -> 200;
get_camp_type_hit_rate({2, 3}) -> 200;
get_camp_type_hit_rate({3, 1}) -> 200;
get_camp_type_hit_rate({4, 5}) -> 200;
get_camp_type_hit_rate({5, 4}) -> 200;
get_camp_type_hit_rate(_)->0.