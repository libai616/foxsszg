%%----------------------------------------------------
%% 此文件由数据工具生成 item_flag_data.xml
%% 道具配置数据
%%----------------------------------------------------
-module(item_flag_data).
-export([
	item_make_flag/1,
	item_del_flag/1
]).
-include("common.hrl").
-include("item_make_flag.hrl").
-include("item_del_flag.hrl").

item_make_flag(default_iflag) -> 0;
item_make_flag(make_arena) -> 1;
item_make_flag(make_sell_items) -> 2;
item_make_flag(make_recruit) -> 3;
item_make_flag(make_lev_gift) -> 4;
item_make_flag(make_power_gift) -> 5;
item_make_flag(Flag) ->
    ?ERR(" item make flag error ~w,~w", [Flag, util:get_stacktrace()]),
    ?default_iflag.

item_del_flag(default_del_iflag) -> 0;
item_del_flag(del_use_item) -> 1;
item_del_flag(del_strength_partner_eqm) -> 2;
item_del_flag(del_learn_formation) -> 3;
item_del_flag(del_upgrade_formation) -> 4;
item_del_flag(del_sell_items) -> 5;
item_del_flag(del_recruit) -> 6;
item_del_flag(del_marketsilver) -> 7;
item_del_flag(del_marketgold) -> 8;
item_del_flag(Flag) ->
    ?ERR(" item del flag error ~w,~w", [Flag, util:get_stacktrace()]),
    ?default_del_iflag.