%%----------------------------------------------------
%% 此文件由数据工具生成 vip_data.xml
%% VIP配置数据
%%----------------------------------------------------
-module(vip_data).
-export([
	get/1,
	get_effect/1,
	get_const/1,
	vip_list/0
]).
-include("common.hrl").
-include("vip.hrl").

get({normal, 0}) -> 
	#vip_data{
		lev = 0
		,gold = 0
		,price = [{3,0}]
		,old_price = [{3,238}]
		,items = [{1,200000},{22,100000},{37001,2}]
	};
get({normal, 1}) -> 
	#vip_data{
		lev = 1
		,gold = 60
		,price = [{3,238}]
		,old_price = [{3,888}]
		,items = [{10001,300},{37001,3},{1,2000000}]
	};
get({normal, 2}) -> 
	#vip_data{
		lev = 2
		,gold = 300
		,price = [{3,688}]
		,old_price = [{3,2880}]
		,items = [{29404,30},{29504,30},{22,2000000}]
	};
get({normal, 3}) -> 
	#vip_data{
		lev = 3
		,gold = 1000
		,price = [{3,988}]
		,old_price = [{3,4288}]
		,items = [{37002,1},{14001,1},{1,4000000}]
	};
get({normal, 4}) -> 
	#vip_data{
		lev = 4
		,gold = 2000
		,price = [{3,1888}]
		,old_price = [{3,8888}]
		,items = [{29905,50},{14001,1},{22,4000000}]
		,ext_reward = [{60001,1}]
	};
get({normal, 5}) -> 
	#vip_data{
		lev = 5
		,gold = 5000
		,price = [{3,2288}]
		,old_price = [{3,10880}]
		,items = [{26906,50},{14001,1},{1,6000000}]
		,ext_reward = [{60101,1}]
	};
get({normal, 6}) -> 
	#vip_data{
		lev = 6
		,gold = 10000
		,price = [{3,3888}]
		,old_price = [{3,18880}]
		,items = [{26907,50},{14001,2},{10453,1},{22,6000000}]
	};
get({normal, 7}) -> 
	#vip_data{
		lev = 7
		,gold = 15000
		,price = [{3,4188}]
		,old_price = [{3,20880}]
		,items = [{26907,50},{14001,3},{10453,1},{1,8000000}]
		,ext_reward = [{60002,1}]
	};
get({normal, 8}) -> 
	#vip_data{
		lev = 8
		,gold = 20000
		,price = [{3,4688}]
		,old_price = [{3,23880}]
		,items = [{28901,50},{14001,5},{40112,1},{22,8000000}]
	};
get({normal, 9}) -> 
	#vip_data{
		lev = 9
		,gold = 30000
		,price = [{3,4888}]
		,old_price = [{3,26880}]
		,items = [{27908,50},{14001,5},{40412,1},{10801,1},{1,10000000}]
	};
get({normal, 10}) -> 
	#vip_data{
		lev = 10
		,gold = 50000
		,price = [{3,6888}]
		,old_price = [{3,38880}]
		,items = [{28901,50},{10454,1},{40312,1},{22,10000000}]
		,ext_reward = [{60102,1}]
	};
get({normal, 11}) -> 
	#vip_data{
		lev = 11
		,gold = 100000
		,price = [{3,9880}]
		,old_price = [{3,58880}]
		,items = [{27908,50},{29906,50},{10454,1},{40212,1},{1,15000000}]
	};
get({normal, 12}) -> 
	#vip_data{
		lev = 12
		,gold = 150000
		,price = [{3,15880}]
		,old_price = [{3,98880}]
		,items = [{29906,100},{28903,50},{10454,1},{14001,10},{22,15000000}]
	};
get({normal, 13}) -> 
	#vip_data{
		lev = 13
		,gold = 300000
		,price = [{3,18880}]
		,old_price = [{3,118880}]
		,items = [{29906,150},{27906,50},{10454,2},{14001,10},{1,20000000}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

get_effect({normal, 1}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,100},{baglimit,25},{afktime,2}]
	};
get_effect({normal, 2}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,150},{baglimit,50},{afktime,3}]
	};
get_effect({normal, 3}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,200},{baglimit,75},{afktime,4}]
	};
get_effect({normal, 4}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,300},{baglimit,100},{afktime,5}]
	};
get_effect({normal, 5}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,400},{baglimit,125},{afktime,6}]
	};
get_effect({normal, 6}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,500},{baglimit,150},{afktime,8}]
	};
get_effect({normal, 7}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,600},{baglimit,175},{afktime,10}]
	};
get_effect({normal, 8}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,700},{baglimit,200},{afktime,12}]
	};
get_effect({normal, 9}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,800},{baglimit,230},{afktime,14}]
	};
get_effect({normal, 10}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,900},{baglimit,260},{afktime,16}]
	};
get_effect({normal, 11}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,1000},{baglimit,290},{afktime,18}]
	};
get_effect({normal, 12}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,1100},{baglimit,320},{afktime,20}]
	};
get_effect({normal, 13}) -> 
	#vip_effect_data{
		name = <<"dungeon">>
		,val = [{dungeon,1250},{baglimit,350},{afktime,22}]
	};
get_effect(_)->undefined.


get_const(_)->undefined.

vip_list()->[13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0].