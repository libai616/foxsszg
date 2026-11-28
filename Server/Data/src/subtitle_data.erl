%%----------------------------------------------------
%% 此文件由数据工具生成 subtitle_data.xml
%% 弹幕配置数据
%%----------------------------------------------------
-module(subtitle_data).
-export([
	list/0,
	get/1
]).
-include("common.hrl").

list()->[101, 102, 103].

get(101) -> 
	#{
		id => 101
		,name => ?T("冠军赛")
		,loss => [{2,500}]
		,msg_len => 40
		,save_len => 30
		,is_cross => 0
	};
get(102) -> 
	#{
		id => 102
		,name => ?T("跨服冠军赛")
		,loss => [{1,500}]
		,msg_len => 40
		,save_len => 30
		,is_cross => 1
	};
get(103) -> 
	#{
		id => 103
		,name => ?T("巅峰冠军赛")
		,loss => [{1,500}]
		,msg_len => 40
		,save_len => 30
		,is_cross => 2
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.