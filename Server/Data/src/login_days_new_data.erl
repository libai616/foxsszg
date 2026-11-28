%%----------------------------------------------------
%% 此文件由数据工具生成 login_days_new_data.xml
%% 新七日登录配置数据
%%----------------------------------------------------
-module(login_days_new_data).
-export([
	get/1,
	max_day/0,
	days/0
]).
-include("common.hrl").

get(1) -> 
	#{
		day => 1
		,name => ?T("第一天")
		,rewards => [{3,200}]
	};
get(2) -> 
	#{
		day => 2
		,name => ?T("第二天")
		,rewards => [{26901,50}]
	};
get(3) -> 
	#{
		day => 3
		,name => ?T("第三天")
		,rewards => [{10403,10}]
	};
get(4) -> 
	#{
		day => 4
		,name => ?T("第四天")
		,rewards => [{38093,1}]
	};
get(5) -> 
	#{
		day => 5
		,name => ?T("第五天")
		,rewards => [{37002,1}]
	};
get(6) -> 
	#{
		day => 6
		,name => ?T("第六天")
		,rewards => [{10453,1}]
	};
get(7) -> 
	#{
		day => 7
		,name => ?T("第七天")
		,rewards => [{14001,1}]
	};
get(8) -> 
	#{
		day => 8
		,name => ?T("第八天")
		,rewards => [{24909,50}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

max_day()->8.

days()->[8, 7, 6, 5, 4, 3, 2, 1].