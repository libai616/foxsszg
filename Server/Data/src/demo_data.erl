%%----------------------------------------------------
%% 此文件由数据工具生成 demo_data.xml
%% 配置数据
%%----------------------------------------------------
-module(demo_data).
-export([
	get_const/1,
	get/1
]).
-include("common.hrl").

get_const(test) -> 1; %% ?T("测试")
get_const(_)->undefined.

get(test) -> 
	#{
		key => test
		,val => 1
		,desc => ?T("测试")
		,vals => 2
		,type1 => 1
		,type2 => 2
		,type3 => 0
		,type4 => bb
	};
get(_Info)-> ?DATA_ERR("get_data_not_exist===>~w", [_Info]), undefined.