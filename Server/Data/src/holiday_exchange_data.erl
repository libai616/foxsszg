%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_exchange_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_exchange_data).
-export([
	get_buy_info/1,
	list/0,
	get_limit/1,
	get_limit_info/1
]).
-include("common.hrl").

get_buy_info(1) -> {[{80268,1600}], [{27906,50}]};
get_buy_info(2) -> {[{80268,1600}], [{28906,50}]};
get_buy_info(3) -> {[{80268,1600}], [{28908,50}]};
get_buy_info(4) -> {[{80268,1200}], [{26908,50}]};
get_buy_info(5) -> {[{80268,1200}], [{24910,50}]};
get_buy_info(6) -> {[{80268,1200}], [{25909,50}]};
get_buy_info(7) -> {[{80268,1400}], [{113006,1}]};
get_buy_info(8) -> {[{80268,1400}], [{113004,1}]};
get_buy_info(9) -> {[{80268,1400}], [{113003,1}]};
get_buy_info(10) -> {[{80268,1400}], [{5050204,1}]};
get_buy_info(11) -> {[{80268,1400}], [{5050203,1}]};
get_buy_info(12) -> {[{80268,1400}], [{5050201,1}]};
get_buy_info(13) -> {[{80268,1400}], [{5050202,1}]};
get_buy_info(14) -> {[{80268,1600}], [{10454,1}]};
get_buy_info(15) -> {[{80268,500}], [{39082,1}]};
get_buy_info(16) -> {[{80268,1000}], [{29906,50}]};
get_buy_info(17) -> {[{80268,600}], [{29905,50}]};
get_buy_info(18) -> {[{80268,150}], [{10403,10}]};
get_buy_info(19) -> {[{80268,150}], [{10415,10}]};
get_buy_info(20) -> {[{80268,100}], [{10460,1}]};
get_buy_info(21) -> {[{80268,100}], [{10040,35}]};
get_buy_info(22) -> {[{80268,100}], [{10030,20}]};
get_buy_info(23) -> {[{80268,100}], [{10450,1000}]};
get_buy_info(24) -> {[{80268,100}], [{32,50000}]};
get_buy_info(25) -> {[{80268,10}], [{10001,100}]};
get_buy_info(26) -> {[{80268,1}], [{1,50000}]};
get_buy_info(_Info)-> ?ERR("get_buy_info_data_not_exist===>~w", [_Info]), undefined.

list()->[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26].

get_limit(1) -> [{lev,1,200}];
get_limit(2) -> [{lev,1,200}];
get_limit(3) -> [{lev,1,200}];
get_limit(4) -> [{lev,1,200}];
get_limit(5) -> [{lev,1,200}];
get_limit(6) -> [{lev,1,200}];
get_limit(7) -> [{lev,80,200}];
get_limit(8) -> [{lev,80,200}];
get_limit(9) -> [{lev,80,200}];
get_limit(10) -> [{lev,105,200}];
get_limit(11) -> [{lev,105,200}];
get_limit(12) -> [{lev,105,200}];
get_limit(13) -> [{lev,105,200}];
get_limit(14) -> [{lev,1,200}];
get_limit(15) -> [{lev,1,200}];
get_limit(16) -> [{lev,1,200}];
get_limit(17) -> [{lev,1,200}];
get_limit(18) -> [{lev,1,200}];
get_limit(19) -> [{lev,80,200}];
get_limit(20) -> [{lev,180,200}];
get_limit(21) -> [{lev,90,200}];
get_limit(22) -> [{lev,105,200}];
get_limit(23) -> [{lev,1,200}];
get_limit(24) -> [{lev,80,200}];
get_limit(25) -> [{lev,1,200}];
get_limit(26) -> [{lev,1,200}];
get_limit(_Info)-> ?ERR("get_limit_data_not_exist===>~w", [_Info]), undefined.

get_limit_info(1) -> {0, 1, 0, 0};
get_limit_info(2) -> {0, 1, 0, 0};
get_limit_info(3) -> {0, 1, 0, 0};
get_limit_info(4) -> {0, 1, 0, 0};
get_limit_info(5) -> {0, 1, 0, 0};
get_limit_info(6) -> {0, 1, 0, 0};
get_limit_info(7) -> {0, 1, 0, 0};
get_limit_info(8) -> {0, 1, 0, 0};
get_limit_info(9) -> {0, 1, 0, 0};
get_limit_info(10) -> {0, 1, 0, 0};
get_limit_info(11) -> {0, 1, 0, 0};
get_limit_info(12) -> {0, 1, 0, 0};
get_limit_info(13) -> {0, 1, 0, 0};
get_limit_info(14) -> {0, 1, 0, 0};
get_limit_info(15) -> {0, 1, 0, 0};
get_limit_info(16) -> {0, 1, 0, 0};
get_limit_info(17) -> {0, 1, 0, 0};
get_limit_info(18) -> {0, 3, 0, 0};
get_limit_info(19) -> {0, 3, 0, 0};
get_limit_info(20) -> {0, 5, 0, 0};
get_limit_info(21) -> {0, 30, 0, 0};
get_limit_info(22) -> {0, 30, 0, 0};
get_limit_info(23) -> {0, 30, 0, 0};
get_limit_info(24) -> {0, 30, 0, 0};
get_limit_info(25) -> {50, 0, 0, 0};
get_limit_info(26) -> {100, 0, 0, 0};
get_limit_info(_Info)-> ?ERR("get_limit_info_data_not_exist===>~w", [_Info]), undefined.