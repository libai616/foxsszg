%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_full_exchange_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_full_exchange_data).
-export([
	get/1
]).
-include("common.hrl").

get(Price) when Price >= 0 andalso Price =< 998 -> 0;
get(Price) when Price >= 1999 andalso Price =< 4998 -> 800;
get(Price) when Price >= 4999 andalso Price =< 9998 -> 2250;
get(Price) when Price >= 9999 andalso Price =< 999999 -> 5000;
get(_)->0.