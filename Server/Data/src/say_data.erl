%%----------------------------------------------------
%% 此文件由数据工具生成 say_data.xml
%% 聊天框数据
%%----------------------------------------------------
-module(say_data).
-export([
	get/1,
	const/1
]).
-include("common.hrl").
-include("say.hrl").

get(1000) -> 
	#say_frame_data{
		base_id = 1000
		,name = ?T("聊天气泡")
		,group = 100
		,expire_type = 0
	};
get(1001) -> 
	#say_frame_data{
		base_id = 1001
		,name = ?T("无人能挡")
		,group = 101
		,expire_type = 1
		,expire_time = 10080
	};
get(1002) -> 
	#say_frame_data{
		base_id = 1002
		,name = ?T("荣耀冠军")
		,group = 102
		,expire_type = 1
		,expire_time = 1440
	};
get(1003) -> 
	#say_frame_data{
		base_id = 1003
		,name = ?T("天梯宗师")
		,group = 103
		,expire_type = 1
		,expire_time = 10080
	};
get(1004) -> 
	#say_frame_data{
		base_id = 1004
		,name = ?T("首席霸主")
		,group = 104
		,loss = [{50104,1}]
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
	};
get(1100) -> 
	#say_frame_data{
		base_id = 1100
		,name = ?T("任性宝宝")
		,group = 110
		,loss = [{50100,1}]
		,overlap = 1
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
	};
get(1101) -> 
	#say_frame_data{
		base_id = 1101
		,name = ?T("任性宝宝")
		,group = 110
		,loss = [{50101,1}]
		,overlap = 1
		,expire_type = 1
		,expire_time = 21600
		,is_panel = 1
	};
get(1102) -> 
	#say_frame_data{
		base_id = 1102
		,name = ?T("任性宝宝")
		,group = 110
		,loss = [{50102,1}]
		,overlap = 1
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
	};
get(1103) -> 
	#say_frame_data{
		base_id = 1103
		,name = ?T("任性宝宝")
		,group = 110
		,loss = [{50103,1}]
		,overlap = 1
		,expire_type = 1
		,expire_time = 129600
		,is_panel = 1
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

const(default_bubble) -> 1000; %% ?T("默认聊天气泡")
const(say_repeak_vip) -> 4; %% ?T("VIPX以下限制")
const(say_repeak_lev) -> 80; %% ?T("X级以下限制")
const(say_repeak_span) -> 15; %% ?T("最近X分钟内的发言条数")
const(say_repeak_num) -> 3; %% ?T("筛选的发言条数")
const(say_repeak_similar) -> 60; %% ?T("封禁的相似度（百分比）")
const(say_repeak_time) -> 10; %% ?T("封禁的小时")
const(say_string_length) -> 28; %% ?T("限制的字符串长度（中文3个字符，英/数一个字符）")
const(cooldown_same_province) -> 5; %% ?T("同省发言冷却")
const(cooldown_cross_service) -> 10; %% ?T("跨服发言冷却")
const(cooldown_world) -> 10; %% ?T("世界发言冷却")
const(cooldown_guild) -> 5; %% ?T("公会发言冷却")
const(cooldown_team) -> 3; %% ?T("组队聊天发言冷却")
const(at_condition) -> 30; %% ?T("角色达到30级才可at其他玩家，请努力提升等级！")
const(_Info)-> ?ERR("const_data_not_exist===>~w", [_Info]), undefined.