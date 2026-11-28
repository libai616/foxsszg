%%----------------------------------------------------
%% 此文件由数据工具生成 group_control_data.xml
%% 跨服进程配置
%%----------------------------------------------------
-module(group_control_data).
-export([
	get_group_control_data/1,
	get_group_control_quest/1,
	get_constant/1
]).
-include("common.hrl").
-include("group_control.hrl").

get_group_control_data(1) -> 
	#group_control_data{
		step = 1
		,name = ?T("跨服社交")
		,need_value = 7000
		,timeout_day = 4
		,step_quest = [104]
		,step_function = [1000,1001,1004]
		,step_reward = [{2,30},{1,30000}]
		,desc = ?T("领主参与<div fontcolor=#14ff32>众神战场</div>可增加本阶段进程值！")
	};
get_group_control_data(2) -> 
	#group_control_data{
		step = 2
		,name = ?T("跨服战场")
		,need_value = 14000
		,timeout_day = 4
		,step_quest = [103]
		,step_function = [1003,1005]
		,step_reward = [{2,40},{1,50000}]
		,desc = ?T("领主参与<div fontcolor=#14ff32>段位赛</div>可增加本阶段进程值！")
	};
get_group_control_data(3) -> 
	#group_control_data{
		step = 3
		,name = ?T("跨服段位赛")
		,need_value = 21000
		,timeout_day = 4
		,step_quest = [101,102]
		,step_function = [1002,1006]
		,step_reward = [{2,50},{1,80000}]
		,desc = ?T("领主参与<div fontcolor=#14ff32>剧情/地下城副本</div>可增加进程值！")
	};
get_group_control_data(4) -> 
	#group_control_data{
		step = 4
		,name = ?T("时空融合")
	};
get_group_control_data(_Info)-> ?ERR("get_group_control_data_data_not_exist===>~w", [_Info]), undefined.

get_group_control_quest(101) -> 
	#group_control_quest_data{
		quest_id = 101
		,desc = ?T("参与一次地下城副本")
		,add_value = 2
	};
get_group_control_quest(102) -> 
	#group_control_quest_data{
		quest_id = 102
		,desc = ?T("参与一次剧情副本")
		,add_value = 2
	};
get_group_control_quest(103) -> 
	#group_control_quest_data{
		quest_id = 103
		,desc = ?T("参与一次段位赛")
		,add_value = 20
	};
get_group_control_quest(104) -> 
	#group_control_quest_data{
		quest_id = 104
		,desc = ?T("参与一次众神战场")
		,add_value = 200
	};
get_group_control_quest(_Info)-> ?ERR("get_group_control_quest_data_not_exist===>~w", [_Info]), undefined.

get_constant(rule_desc) -> 1;
get_constant(max_level) -> 4;
get_constant(original_value) -> 7000;
get_constant(_Info)-> ?ERR("get_constant_data_not_exist===>~w", [_Info]), undefined.