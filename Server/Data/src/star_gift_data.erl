%%----------------------------------------------------
%% 此文件由数据工具生成 star_gift_data.xml
%% 星级养成礼配置数据
%%----------------------------------------------------
-module(star_gift_data).
-export([
	get_gift_id/1,
	gift_type_cond/1,
	get_gift_id_by_package_id/1,
	get_award/1,
	get_add_time/1,
	const/1
]).
-include("common.hrl").
-include("lev_gift.hrl").


get_gift_id(_)->undefined.


gift_type_cond(_)->[].


get_gift_id_by_package_id(_)->undefined.


get_award(_Info)-> ?ERR("get_award_data_not_exist===>~w", [_Info]), undefined.


get_add_time(_Info)-> ?ERR("get_add_time_data_not_exist===>~w", [_Info]), undefined.


const(_Info)-> ?ERR("const_data_not_exist===>~w", [_Info]), undefined.