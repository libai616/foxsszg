%%----------------------------------------------------
%% 此文件由数据工具生成 package_data.xml
%% 存储空间配置数据
%%----------------------------------------------------
-module(package_data).
-export([
	get/1,
	get_const/1
]).
-include("common.hrl").

get({3, 1}) -> [{3,50}];
get({3, 2}) -> [{3,100}];
get({3, 3}) -> [{3,150}];
get({3, 4}) -> [{3,200}];
get({3, 5}) -> [{3,200}];
get({3, 6}) -> [{3,200}];
get({3, 7}) -> [{3,200}];
get({3, 8}) -> [{3,200}];
get({3, 9}) -> [{3,200}];
get({3, 10}) -> [{3,200}];
get({3, 11}) -> [{3,200}];
get({3, 12}) -> [{3,200}];
get({3, 13}) -> [{3,200}];
get(_)->[].

get_const(bag_vol_def) -> 999; %% ?T("角色背包初始格子数")
get_const(bag_vol_max) -> 999; %% ?T("角色背包最大格子数")
get_const(partner_eqm_vol_def) -> 999; %% ?T("伙伴装备背包基础格子数")
get_const(bag_vol_open_def) -> 5; %% ?T("角色背包每次开启的格子数")
get_const(eqm_bag_vol_open_def) -> 10; %% ?T("装备背包每次开启的格子数")
get_const(eqm_bag_vol_max) -> 999; %% ?T("装备背包最大格子数")
get_const(open_lev) -> 70; %% ?T("装备背包一键出售按钮开启条件")
get_const(limit_lev) -> 100; %% ?T("装备背包一键出售限制条件")
get_const(_)->undefined.