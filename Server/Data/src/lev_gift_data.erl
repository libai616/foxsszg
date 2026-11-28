%%----------------------------------------------------
%% 此文件由数据工具生成 lev_gift_data.xml
%% 等级好礼配置数据
%%----------------------------------------------------
-module(lev_gift_data).
-export([
	lev_list/0,
	get_award/1,
	get_max_count/1,
	const/1
]).
-include("common.hrl").
-include("lev_gift.hrl").

lev_list()->[{6, 55}, {5, 50}, {4, 45}, {3, 35}, {2, 25}, {1, 15}].

get_award(1) -> [{3,100},{10001,100},{1,50000},{22,50000}];
get_award(2) -> [{10403,1},{10001,200},{1,100000},{22,100000}];
get_award(3) -> [{10403,2},{72002,3},{1,200000},{22,150000}];
get_award(4) -> [{10403,3},{40408,1},{1,300000},{22,200000}];
get_award(5) -> [{10403,5},{72003,1},{1,400000},{22,250000}];
get_award(6) -> [{10403,10},{40111,1},{1,500000},{22,300000}];
get_award(_Info)-> ?ERR("get_award_data_not_exist===>~w", [_Info]), undefined.

get_max_count(1) -> 5000;
get_max_count(2) -> 3000;
get_max_count(3) -> 1500;
get_max_count(4) -> 500;
get_max_count(5) -> 100;
get_max_count(6) -> 10;
get_max_count(_Info)-> ?ERR("get_max_count_data_not_exist===>~w", [_Info]), undefined.

const(open_ico_time) -> {reg_day,0}; %% ?T("图标显示开始时间")
const(close_ico_time) -> {reg_day,3}; %% ?T("图标显示结束时间")
const(_Info)-> ?ERR("const_data_not_exist===>~w", [_Info]), undefined.