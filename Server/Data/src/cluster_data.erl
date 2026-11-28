%%----------------------------------------------------
%% 此文件由数据工具生成 cluster_data.xml
%%----------------------------------------------------
% 跨服分组处理
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(cluster_data).
-export([
     get_group/2
]).

get_group(SysFlag, {_, SrvId}) ->
    do_get_group(sys_group(SysFlag), SrvId);
get_group(SysFlag, P) ->
    do_get_group(sys_group(SysFlag), P).

sys_group(guild_war) -> 0;
sys_group(_) -> 0.

do_get_group(0, "dev") -> 1;
do_get_group(0, <<"dev">>) -> 1;
do_get_group(0, <<"dev_",_/binary>>) -> 1;
do_get_group(0, "local") -> 1;
do_get_group(0, <<"local">>) -> 1;
do_get_group(0, <<"local_",_/binary>>) -> 1;
do_get_group(_, _) -> 0.
