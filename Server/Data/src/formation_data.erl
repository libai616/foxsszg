%%----------------------------------------------------
%% 此文件由数据工具生成 formation_data.xml
%% 阵法配置数据
%%----------------------------------------------------
-module(formation_data).
-export([
	get_constant/1,
	get_all_formation/0,
	get_formation/1
]).
-include("formation.hrl").
-include("common.hrl").
-include("attr.hrl").

get_constant(lineup) -> 3;
get_constant(lineup_max) -> 5;
get_constant(lineup_unit) -> 5;
get_constant(exp_a) -> 200;
get_constant(exp_b) -> 100;
get_constant(item_zf) -> 10130;
get_constant(restrain_effect) -> [{dam,0},{res,0}];
get_constant(restrain_des) -> 0;
get_constant(_)->undefined.

get_all_formation()->[1, 2, 3, 5, 6, 4].

get_formation(1) -> 
	#formation_data{
		type = 1
		,name = ?T("锋矢阵")
		,pos = [{1,2},{2,4},{3,6},{4,7},{5,9}]
		,need_lev = 1
	};
get_formation(2) -> 
	#formation_data{
		type = 2
		,name = ?T("疾风阵")
		,pos = [{1,1},{2,3},{3,4},{4,6},{5,8}]
		,need_lev = 20
	};
get_formation(3) -> 
	#formation_data{
		type = 3
		,name = ?T("灵法阵")
		,pos = [{1,1},{2,2},{3,3},{4,5},{5,8}]
		,need_lev = 30
	};
get_formation(5) -> 
	#formation_data{
		type = 5
		,name = ?T("地绝阵")
		,pos = [{1,2},{2,5},{3,7},{4,8},{5,9}]
		,need_lev = 40
	};
get_formation(6) -> 
	#formation_data{
		type = 6
		,name = ?T("圣灵阵")
		,pos = [{1,1},{2,3},{3,5},{4,7},{5,9}]
		,need_lev = 50
	};
get_formation(4) -> 
	#formation_data{
		type = 4
		,name = ?T("天攻阵")
		,pos = [{1,2},{2,4},{3,5},{4,6},{5,8}]
		,need_lev = 60
	};
get_formation(_Info)-> ?ERR("get_formation_data_not_exist===>~w", [_Info]), undefined.