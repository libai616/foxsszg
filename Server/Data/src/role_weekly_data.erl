%%----------------------------------------------------
%% 此文件由数据工具生成 role_weekly_data.xml
%% 周报数据
%%----------------------------------------------------
-module(role_weekly_data).
-export([
	get_const/1,
	limit_tag_list/0,
	tag_list/0,
	get_tag_name/1,
	get_limit_tag_name/1
]).
-include("common.hrl").

get_const(max_logout_day) -> 7; %% ?T("周报邮件离线时间限制")
get_const(min_reg_day) -> 7; %% ?T("周报邮件注册时间限制")
get_const(min_lev) -> 40; %% ?T("周报邮件等级限制")
get_const(arena_elite_lev_coe) -> 130; %% ?T("超凡段位赛最高段位")
get_const(arena_cluster_rank_coe) -> 110; %% ?T("跨服竞技场排名")
get_const(star_tower_rank_coe) -> 70; %% ?T("试练塔排名")
get_const(arena_score_coe) -> 100; %% ?T("竞技场最高积分")
get_const(endless_rank_coe) -> 70; %% ?T("无尽试炼排名")
get_const(sky_ladder_rank_coe) -> 105; %% ?T("跨服天梯排名")
get_const(cluster_champion_rank_coe) -> 140; %% ?T("周冠军赛排名")
get_const(arena_team_rank_coe) -> 105; %% ?T("组队竞技场排名")
get_const(element_rank_coe) -> 100; %% ?T("元素圣殿排名")
get_const(drama_rate_coe) -> 70; %% ?T("剧情进度")
get_const(show_beyond_num) -> 3; %% ?T("展示超越玩家最多的玩法前N个")
get_const(active_logout_day) -> 7; %% ?T("活跃玩家离线天数")
get_const(share_reward_week) -> [{3,100}]; %% ?T("周报分享获得奖励")
get_const(channel_list) -> [<<"sszg_sdk">>,<<"sszgsem2_sdk">>,<<"sszgsmzh">>,<<"sszgyqmx">>,<<"sszgfzcsyyb">>,<<"sszgmrjlyyb">>,<<"sszg_jl_yyb">>,<<"sszggdt1_sdk">>,<<"sszggdt3_sdk">>,<<"sszgx">>,<<"sszgttaz">>,<<"sszgllbaz">>,<<"yqmxoppo">>,<<"sszgoppolyml">>,<<"sszgvivolyml">>,<<"lygfb(72_1)">>,<<"lytaptap(16_32)">>,<<"ldmnq(16_33)">>,<<"66_1">>,<<"65_1">>,<<"51_1">>,<<"53_1">>,<<"52_1">>,<<"64_1">>,<<"69_1">>,<<"70_1">>,<<"55_1">>,<<"71_1">>,<<"58_1">>,<<"56_1">>,<<"54_1">>,<<"83_1">>,<<"release2">>]; %% ?T("官方渠道号")
get_const(limit_alive_num) -> 100; %% ?T("保底活跃人数")
get_const(_)->undefined.

limit_tag_list()->[{1008, 125}, {1007, 125}, {1006, 125}, {1005, 125}, {1004, 125}, {1003, 125}, {1002, 125}, {1001, 125}].

tag_list()->[{19, {evt_send_point,70}, 0}, {18, {evt_get_sprite,4,10}, 0}, {17, {evt_used_partner,50509}, 0}, {16, {evt_used_partner,40508}, 0}, {15, {evt_used_partner,50508}, 0}, {14, {evt_used_partner,30508}, 0}, {13, {evt_have_star_partner_num,12,6}, 0}, {12, {evt_arena_cluster_rank,20}, 0}, {11, {evt_power,3000000}, 0}, {10, {evt_element_rank,20}, 0}, {9, {evt_get_gold,50000}, 0}, {8, {evt_get_crystal,100}, 0}, {7, {evt_get_high_recruit,200}, 0}, {6, {evt_arena_elite_lev,10}, 0}, {5, {evt_get_partner,20}, 0}, {4, {evt_login_day,7}, 0}, {3, {evt_arena_team_rank,20}, 0}, {2, {evt_arena_elite_lev,18}, 1}, {1, {evt_arena_champion_rank,1}, 1}].

get_tag_name(1) -> ?T("我是冠军");
get_tag_name(2) -> ?T("王者之路");
get_tag_name(3) -> ?T("最佳损友");
get_tag_name(4) -> ?T("全勤三好学生");
get_tag_name(5) -> ?T("都到我的包里来");
get_tag_name(6) -> ?T("武运昌隆");
get_tag_name(7) -> ?T("我就是欧皇");
get_tag_name(8) -> ?T("请叫我先知");
get_tag_name(9) -> ?T("低调的土豪");
get_tag_name(10) -> ?T("元素潮汐");
get_tag_name(11) -> ?T("我只用实力说话");
get_tag_name(12) -> ?T("竞技场主宰");
get_tag_name(13) -> ?T("最闪亮的星");
get_tag_name(14) -> ?T("沙漠里的一只猫");
get_tag_name(15) -> ?T("冥界的镰刀");
get_tag_name(16) -> ?T("天使的翅膀");
get_tag_name(17) -> ?T("世界树的绝望");
get_tag_name(18) -> ?T("精灵大师");
get_tag_name(19) -> ?T("知心好友");
get_tag_name(_Info)-> ?ERR("get_tag_name_data_not_exist===>~w", [_Info]), undefined.

get_limit_tag_name(1001) -> ?T("小露锋芒");
get_limit_tag_name(1002) -> ?T("最靓的仔");
get_limit_tag_name(1003) -> ?T("我要成为mvp");
get_limit_tag_name(1004) -> ?T("小心斯芬克斯");
get_limit_tag_name(1005) -> ?T("公会后备兵");
get_limit_tag_name(1006) -> ?T("我还能抽");
get_limit_tag_name(1007) -> ?T("欧皇的自我修养");
get_limit_tag_name(1008) -> ?T("排兵布阵");
get_limit_tag_name(_Info)-> ?ERR("get_limit_tag_name_data_not_exist===>~w", [_Info]), undefined.