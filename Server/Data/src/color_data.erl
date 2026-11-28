%%----------------------------------------------------
%% 此文件由数据工具生成 color_data.xml
%% 配置数据
%%----------------------------------------------------
-module(color_data).
-export([
	get/1
]).
-include("common.hrl").

get(white) -> <<"#52392e">>; %% 白
get(green) -> <<"#289b14">>; %% 绿
get(blue) -> <<"#186fb3">>; %% 蓝
get(purple) -> <<"#d63cfc">>; %% 紫
get(orange) -> <<"#c26706">>; %% 橙
get(default) -> <<"#ebebeb">>; %% 默认色
get(black) -> <<"#000000">>; %% 黑
get(red) -> <<"#ef3a3a">>; %% 红
get(yellow) -> <<"#fff000">>; %% 黄
get(golden) -> <<"#c41e1e">>; %% 金色
get(cyan) -> <<"#06ffea">>; %% 青
get(pink) -> <<"#ff00a8">>; %% 粉红
get(chocolate) -> <<"#7d4304">>; %% 巧克力色
get(rumor_role) -> <<"#13a5e2">>; %% 传闻名字颜色
get(rumor_guild) -> <<"#13a5e2">>; %% 传闻帮派名字
get(rumor_boss) -> <<"#13a5e2">>; %% 传闻boss名字
get(rumor_map) -> <<"#13a5e2">>; %% 传闻地图名字
get(role_name) -> <<"#13a5e2">>; %% 角色名字
get(deep_green) -> <<"#c26706">>; %% 邮件角色/帮会名
get(deep_red) -> <<"#c26706">>; %% 传闻中红色
get(curtain2) -> <<"#c26706">>; %% 传闻英雄名字
get(star1) -> <<"#c26706">>; %% 传闻观星文字颜色
get(mail_num) -> <<"#c26706">>; %% 邮件数字配色
get(orange_2) -> <<"#c26706">>; %% 橙2
get(godwar_score) -> <<"#c26706">>; %% 众神战场传闻积分颜色
get(godwar_team1) -> <<"#186fb3">>; %% 众神战场传闻宙斯颜色
get(godwar_team2) -> <<"#186fb3">>; %% 众神战场传闻炎魔颜色
get(store_enunciation) -> <<"#ffda2f">>; %% 飘字通用颜色
get(Color = <<$#:8, _Rest/binary>>) -> Color;
get(_) -> <<"#ffffff">>.