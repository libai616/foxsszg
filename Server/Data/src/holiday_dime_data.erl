%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_dime_data.xml
%% 战力飞升0.1元礼包活动配置数据
%%----------------------------------------------------
-module(holiday_dime_data).
-export([
	get_const/1,
	period_list/0,
	get_charge_id/1,
	award_list/1,
	get_award/1,
	get_icon/1
]).
-include("common.hrl").

get_const(original_price) -> 648; %% ?T("原价")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

period_list()->[{2, {open_day,1}, {open_day,2,86399}, [{lev,6},{reg_day_less,1},{channel,[<<"release">>,<<"release2">>,<<"syios_zsry">>,<<"syios_smzhs">>,<<"syios_djsdmm">>,<<"syios_gmzhs">>,<<"syios_supersszg">>,<<"syios_fzyz">>,<<"syios_symphony">>,<<"syios_sszgzssx">>]}]}, {1, {open_day,1}, {open_day,2,86399}, [{lev,6},{reg_day_less,1},{channel,[<<"16_18">>,<<"16_32">>,<<"16_33">>,<<"16_34">>,<<"16_35">>,<<"16_36">>,<<"16_37">>,<<"16_38">>,<<"16_39">>,<<"16_40">>,<<"16_41">>,<<"16_42">>,<<"16_43">>,<<"16_44">>,<<"16_45">>,<<"16_46">>,<<"16_47">>,<<"16_48">>,<<"16_49">>,<<"16_50">>,<<"16_51">>,<<"16_52">>,<<"16_53">>,<<"16_54">>,<<"16_55">>,<<"16_56">>,<<"47_1">>,<<"72_1">>,<<"16_57">>,<<"16_58">>,<<"16_59">>,<<"16_60">>,<<"16_63">>,<<"16_64">>]}]}].

get_charge_id(1) -> 1705;
get_charge_id(2) -> 1706;
get_charge_id(_Info)-> ?ERR("get_charge_id_data_not_exist===>~w", [_Info]), undefined.

award_list(2) ->   [{5, 0, [{3,200}]}, {6, 50000, [{10403,1}]}, {7, 150000, [{10001,200}]}, {8, 300000, [{29905,50}]}];
award_list(1) ->   [{1, 0, [{3,200}]}, {2, 50000, [{10403,1}]}, {3, 150000, [{10001,200}]}, {4, 300000, [{29905,50}]}];
award_list(_)->[].

get_award({1, 1}) -> {0, [{3,200}]};
get_award({1, 2}) -> {50000, [{10403,1}]};
get_award({1, 3}) -> {150000, [{10001,200}]};
get_award({1, 4}) -> {300000, [{29905,50}]};
get_award({2, 5}) -> {0, [{3,200}]};
get_award({2, 6}) -> {50000, [{10403,1}]};
get_award({2, 7}) -> {150000, [{10001,200}]};
get_award({2, 8}) -> {300000, [{29905,50}]};
get_award(_Info)-> ?ERR("get_award_data_not_exist===>~w", [_Info]), undefined.

get_icon(1) -> 530;
get_icon(2) -> 531;
get_icon(_Info)-> ?ERR("get_icon_data_not_exist===>~w", [_Info]), undefined.