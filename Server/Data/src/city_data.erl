%%----------------------------------------------------
%% 此文件由数据工具生成 city_data.xml
%% 城市配置数据
%%----------------------------------------------------
-module(city_data).
-export([
	activate_cond/1
]).
-include("common.hrl").
-include("city.hrl").

activate_cond(1) -> [{lev,6}];
activate_cond(2) -> [{lev,5}];
activate_cond(3) -> [{lev,8}];
activate_cond(4) -> [{lev,16}];
activate_cond(5) -> [{lev,1}];
activate_cond(6) -> [{lev,1}];
activate_cond(7) -> [{lev,1}];
activate_cond(8) -> [{lev,20}];
activate_cond(9) -> [{lev,10}];
activate_cond(10) -> [{dun,10020}];
activate_cond(11) -> [{lev,50}];
activate_cond(12) -> [{lev,55}];
activate_cond(13) -> [{world_lev,100}];
activate_cond(14) -> [{lev,70}];
activate_cond(15) -> [{lev,90}];
activate_cond(16) -> [{lev,10}];
activate_cond(_Info)-> ?ERR("activate_cond_data_not_exist===>~w", [_Info]), undefined.