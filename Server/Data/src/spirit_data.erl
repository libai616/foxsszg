%%----------------------------------------------------
%% 此文件由数据工具生成 spirit_data.xml
%% 精灵配置表
%%----------------------------------------------------
-module(spirit_data).
-export([
	get_const/1,
	get_need_time/1,
	get_lev_expend/1,
	get_need_piont/1,
	get_hatch_award/1,
	get_del_piont/1
]).
-include("common.hrl").


get_const(_)->undefined.


get_need_time(_Info)-> ?DATA_ERR("get_need_time_data_not_exist===>~w", [_Info]), undefined.


get_lev_expend(_Info)-> ?DATA_ERR("get_lev_expend_data_not_exist===>~w", [_Info]), undefined.


get_need_piont(_Info)-> ?DATA_ERR("get_need_piont_data_not_exist===>~w", [_Info]), undefined.


get_hatch_award(_Info)-> ?DATA_ERR("get_hatch_award_data_not_exist===>~w", [_Info]), undefined.


get_del_piont(_Info)-> ?DATA_ERR("get_del_piont_data_not_exist===>~w", [_Info]), undefined.