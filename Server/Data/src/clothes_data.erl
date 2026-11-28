%%----------------------------------------------------
%% 此文件由数据工具生成 clothes_data.xml
%% 时装配置数据
%%----------------------------------------------------
-module(clothes_data).
-export([
	get_base/1,
	get_face_id/1
]).
-include("partner.hrl").
-include("common.hrl").
-include("attr.hrl").

get_base(0) -> 
	#partner_clothes_data{
		id = 0
		,clothes_name = ?T("经典")
		,partner_bid = 30008
		,item_id = 0
		,day = 0
		,piece_num = 0
	};
get_base(1000) -> 
	#partner_clothes_data{
		id = 1000
		,clothes_name = ?T("圣诞恋歌")
		,partner_bid = 30008
		,item_id = 90000
		,attr = [{atk_per,50},{hp_max_per,50}]
		,day = 0
		,piece_num = 3000
	};
get_base(1) -> 
	#partner_clothes_data{
		id = 1
		,clothes_name = ?T("经典")
		,partner_bid = 30004
		,item_id = 0
		,day = 0
		,piece_num = 0
	};
get_base(1003) -> 
	#partner_clothes_data{
		id = 1003
		,clothes_name = ?T("双马尾萝莉")
		,partner_bid = 30004
		,item_id = 90001
		,attr = [{atk_per,50},{hp_max_per,50}]
		,day = 0
		,piece_num = 3000
	};
get_base(2) -> 
	#partner_clothes_data{
		id = 2
		,clothes_name = ?T("经典")
		,partner_bid = 30022
		,item_id = 0
		,day = 0
		,piece_num = 0
	};
get_base(1004) -> 
	#partner_clothes_data{
		id = 1004
		,clothes_name = ?T("纯白绅士")
		,partner_bid = 30022
		,item_id = 90002
		,attr = [{atk_per,50},{hp_max_per,50}]
		,day = 0
		,piece_num = 3000
	};
get_base(3) -> 
	#partner_clothes_data{
		id = 3
		,clothes_name = ?T("经典")
		,partner_bid = 30024
		,item_id = 0
		,day = 0
		,piece_num = 0
	};
get_base(1005) -> 
	#partner_clothes_data{
		id = 1005
		,clothes_name = ?T("大侠之道")
		,partner_bid = 30024
		,item_id = 90003
		,attr = [{atk_per,50},{hp_max_per,50}]
		,day = 0
		,piece_num = 3000
	};
get_base(4) -> 
	#partner_clothes_data{
		id = 4
		,clothes_name = ?T("经典")
		,partner_bid = 10001
		,item_id = 0
		,day = 0
		,piece_num = 0
	};
get_base(1006) -> 
	#partner_clothes_data{
		id = 1006
		,clothes_name = ?T("胜利之剑")
		,partner_bid = 10001
		,item_id = 90004
		,attr = [{atk_per,50},{hp_max_per,50}]
		,day = 0
		,piece_num = 2500
	};
get_base(_Info)-> ?ERR("get_base_data_not_exist===>~w", [_Info]), undefined.

get_face_id(1000) -> 31008;
get_face_id(1003) -> 31004;
get_face_id(1004) -> 31022;
get_face_id(1005) -> 31024;
get_face_id(1006) -> 11001;
get_face_id(_)-> 0.