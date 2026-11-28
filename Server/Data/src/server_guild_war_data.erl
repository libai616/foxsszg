%%----------------------------------------------------
%% 此文件由数据工具生成 server_guild_war_data.xml
%% 实时联盟战
%%----------------------------------------------------
-module(server_guild_war_data).
-export([
	get_constant/1,
	get_lev_range/1,
	get_power_range/1,
	get_server_reward/1,
	get_guild_reward/1
]).
-include("common.hrl").


get_constant(_)->undefined.

get_lev_range({1, 1}) -> {-4,3};
get_lev_range({1, 2}) -> {-5,4};
get_lev_range({1, 3}) -> {-7,5};
get_lev_range({1, 4}) -> {-8,6};
get_lev_range({2, 1}) -> {-8,6};
get_lev_range({2, 2}) -> {-9,7};
get_lev_range({2, 3}) -> {-9,8};
get_lev_range({2, 4}) -> {-9,9};
get_lev_range(_)->undefined.

get_power_range({1, 1}) -> {85,115};
get_power_range({1, 2}) -> {80,120};
get_power_range({1, 3}) -> {70,128};
get_power_range({1, 4}) -> {60,130};
get_power_range({2, 1}) -> {60,130};
get_power_range({2, 2}) -> {50,140};
get_power_range({2, 3}) -> {40,170};
get_power_range({2, 4}) -> {30,200};
get_power_range(_)->undefined.

get_server_reward(Rank) when Rank >= 1 andalso Rank =< 1 -> [{1,500000}];
get_server_reward(Rank) when Rank >= 2 andalso Rank =< 2 -> [{1,450000}];
get_server_reward(Rank) when Rank >= 3 andalso Rank =< 3 -> [{1,400000}];
get_server_reward(Rank) when Rank >= 4 andalso Rank =< 4 -> [{1,300000}];
get_server_reward(Rank) when Rank >= 5 andalso Rank =< 5 -> [{1,200000}];
get_server_reward(_)-> [].

get_guild_reward(Rank) when Rank >= 1 andalso Rank =< 1 -> [{2,100}];
get_guild_reward(Rank) when Rank >= 2 andalso Rank =< 2 -> [{2,90}];
get_guild_reward(Rank) when Rank >= 3 andalso Rank =< 3 -> [{2,80}];
get_guild_reward(Rank) when Rank >= 4 andalso Rank =< 4 -> [{2,70}];
get_guild_reward(Rank) when Rank >= 5 andalso Rank =< 5 -> [{2,60}];
get_guild_reward(_)-> [].