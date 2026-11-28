%%----------------------------------------------------
%% 此文件由数据工具生成 cluster_dynamic_group_data.xml
%% 配置数据
%%----------------------------------------------------
-module(cluster_dynamic_group_data).
-export([
	get_const/1,
	get/1
]).
-include("common.hrl").

get_const(reset_week_num) -> 2; %% ?T("2周分组一次")
get_const(reset_time) -> {1,0,0,5}; %% ?T("跨服分组时间")
get_const(group_times) -> 2; %% ?T("跨服分组时取随机分组用到的参数，x含义：一组（6个）的x倍")
get_const(_)->undefined.

get({1,WLev}) when WLev >= 100 andalso WLev =< 115 -> 	#{
		type => 1
		,min_lev => 100
		,max_lev => 115
		,group_lev => 1
		,num => 6
		,min_num => 3
	};
get({1,WLev}) when WLev >= 116 andalso WLev =< 125 -> 	#{
		type => 1
		,min_lev => 116
		,max_lev => 125
		,group_lev => 2
		,num => 6
		,min_num => 3
	};
get({1,WLev}) when WLev >= 126 andalso WLev =< 135 -> 	#{
		type => 1
		,min_lev => 126
		,max_lev => 135
		,group_lev => 3
		,num => 6
		,min_num => 3
	};
get({1,WLev}) when WLev >= 136 andalso WLev =< 145 -> 	#{
		type => 1
		,min_lev => 136
		,max_lev => 145
		,group_lev => 4
		,num => 6
		,min_num => 3
	};
get({1,WLev}) when WLev >= 146 andalso WLev =< 155 -> 	#{
		type => 1
		,min_lev => 146
		,max_lev => 155
		,group_lev => 5
		,num => 6
		,min_num => 3
	};
get({1,WLev}) when WLev >= 156 andalso WLev =< 160 -> 	#{
		type => 1
		,min_lev => 156
		,max_lev => 160
		,group_lev => 6
		,num => 7
		,min_num => 3
	};
get({1,WLev}) when WLev >= 161 andalso WLev =< 165 -> 	#{
		type => 1
		,min_lev => 161
		,max_lev => 165
		,group_lev => 7
		,num => 7
		,min_num => 3
	};
get({1,WLev}) when WLev >= 166 andalso WLev =< 170 -> 	#{
		type => 1
		,min_lev => 166
		,max_lev => 170
		,group_lev => 8
		,num => 8
		,min_num => 4
	};
get({1,WLev}) when WLev >= 171 andalso WLev =< 175 -> 	#{
		type => 1
		,min_lev => 171
		,max_lev => 175
		,group_lev => 9
		,num => 8
		,min_num => 4
	};
get({1,WLev}) when WLev >= 176 andalso WLev =< 180 -> 	#{
		type => 1
		,min_lev => 176
		,max_lev => 180
		,group_lev => 10
		,num => 9
		,min_num => 4
	};
get({1,WLev}) when WLev >= 181 andalso WLev =< 185 -> 	#{
		type => 1
		,min_lev => 181
		,max_lev => 185
		,group_lev => 11
		,num => 9
		,min_num => 4
	};
get({1,WLev}) when WLev >= 186 andalso WLev =< 190 -> 	#{
		type => 1
		,min_lev => 186
		,max_lev => 190
		,group_lev => 12
		,num => 10
		,min_num => 5
	};
get({1,WLev}) when WLev >= 191 andalso WLev =< 195 -> 	#{
		type => 1
		,min_lev => 191
		,max_lev => 195
		,group_lev => 13
		,num => 10
		,min_num => 5
	};
get({1,WLev}) when WLev >= 196 andalso WLev =< 999 -> 	#{
		type => 1
		,min_lev => 196
		,max_lev => 999
		,group_lev => 14
		,num => 10
		,min_num => 5
	};
get(_)->undefined.