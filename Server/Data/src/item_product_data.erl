%%----------------------------------------------------
%% 此文件由数据工具生成 item_product_data.xml
%% 配置数据
%%----------------------------------------------------
-module(item_product_data).
-export([
	get/1
]).
-include("common.hrl").

get(10421) -> 
	#{
		bid => 10421
		,name => ?T("符文·神之耀")
		,lev => 0
		,need_items => [{10428,50}]
		,loss => []
	};
get(10441) -> 
	#{
		bid => 10441
		,name => ?T("符文·神之辉")
		,lev => 0
		,need_items => [{10429,30}]
		,loss => []
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.