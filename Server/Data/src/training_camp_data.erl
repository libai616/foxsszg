%%----------------------------------------------------
%% 此文件由数据工具生成 training_camp_data.xml
%% 配置数据
%%----------------------------------------------------
-module(training_camp_data).
-export([
	get_const/1,
	get_low_level/0,
	get_unlock_id/1,
	get_formation_type/1,
	get_ban_pos/1,
	get_required_partner/1,
	get_partner/1,
	get_defend_id/1,
	get_reward/1,
	get_name/1
]).
-include("common.hrl").

get_const(training_camp_lev_limit) -> 20; %% ?T("开启条件")
get_const(tips_rule) -> 1; %% ?T("1.只有完成全部的初阶训练，才可以进入进阶训练！\n2.为了达到更好的训练效果，我们调整了部分英雄的属性，英雄实际属性请以游戏中实际数据为准！")
get_const(city_tips_cd) -> 60; %% ?T("主城小助手气泡CD（未完成全部初阶训练）")
get_const(camp_tips_cd) -> 10; %% ?T("训练营看板娘气泡CD")
get_const(city_complete_cd) -> 300; %% ?T("主城小助手气泡CD（已完成全部初阶训练）")
get_const(tips_title) -> 1; %% ?T("训练结束")
get_const(tips_content) -> 1; %% ?T("冒险者大人您已完成全部训练，您已经是位成熟的冒险家了；教官需要去训练其他的新晋冒险者，今后的冒险之路要靠您自己从实战中总结经验教训，提升自身实力！&&img1")
get_const(_)->undefined.

get_low_level()->[{8, 2}, {7, 1}, {6, 1}, {5, 1}, {4, 1}, {3, 1}, {2, 1}, {1, 1}].

get_unlock_id(1) -> [];
get_unlock_id(2) -> [1];
get_unlock_id(3) -> [2];
get_unlock_id(4) -> [3];
get_unlock_id(5) -> [4];
get_unlock_id(6) -> [5];
get_unlock_id(7) -> [6];
get_unlock_id(8) -> [1,2,3,4,5,6,7];
get_unlock_id(_Info)-> ?ERR("get_unlock_id_data_not_exist===>~w", [_Info]), undefined.

get_formation_type(1) -> {0, 1};
get_formation_type(2) -> {0, 1};
get_formation_type(3) -> {0, 1};
get_formation_type(4) -> {0, 1};
get_formation_type(5) -> {0, 1};
get_formation_type(6) -> {0, 5};
get_formation_type(7) -> {1, 0};
get_formation_type(8) -> {0, 6};
get_formation_type(_Info)-> ?ERR("get_formation_type_data_not_exist===>~w", [_Info]), undefined.

get_ban_pos(1) -> [2,3,4,5];
get_ban_pos(2) -> [2,3,5];
get_ban_pos(3) -> [2,3,5];
get_ban_pos(4) -> [2,3,5];
get_ban_pos(5) -> [2,3,5];
get_ban_pos(6) -> [2,3];
get_ban_pos(7) -> [];
get_ban_pos(8) -> [];
get_ban_pos(_Info)-> ?ERR("get_ban_pos_data_not_exist===>~w", [_Info]), undefined.

get_required_partner(2) -> [{96029,4}];
get_required_partner(3) -> [{96039,4}];
get_required_partner(4) -> [{96049,4}];
get_required_partner(5) -> [{96059,4}];
get_required_partner(6) -> [{96066,1}];
get_required_partner(7) -> [{96075,3},{96076,2},{96077,1},{96078,4},{96079,5}];
get_required_partner(8) -> [{96086,1},{96087,4},{96088,2},{96089,5}];
get_required_partner(_)->undefined.

get_partner(1) -> [96011,96012,96013];
get_partner(2) -> [96021,96022,96023];
get_partner(3) -> [96031,96032,96033];
get_partner(4) -> [96041,96042,96043];
get_partner(5) -> [96051,96052,96053];
get_partner(6) -> [96065];
get_partner(7) -> [];
get_partner(8) -> [96081,96082,96083];
get_partner(_Info)-> ?ERR("get_partner_data_not_exist===>~w", [_Info]), undefined.

get_defend_id(1) -> 96010;
get_defend_id(2) -> 96020;
get_defend_id(3) -> 96030;
get_defend_id(4) -> 96040;
get_defend_id(5) -> 96050;
get_defend_id(6) -> 96060;
get_defend_id(7) -> 96070;
get_defend_id(8) -> 96080;
get_defend_id(_Info)-> ?ERR("get_defend_id_data_not_exist===>~w", [_Info]), undefined.

get_reward(1) -> [{3,50}];
get_reward(2) -> [{3,50}];
get_reward(3) -> [{3,50}];
get_reward(4) -> [{3,50}];
get_reward(5) -> [{3,50}];
get_reward(6) -> [{3,50}];
get_reward(7) -> [{3,50}];
get_reward(8) -> [{3,100}];
get_reward(_Info)-> ?ERR("get_reward_data_not_exist===>~w", [_Info]), undefined.

get_name(1) -> ?T("种族克制教学");
get_name(2) -> ?T("控制教学");
get_name(3) -> ?T("减益buff教学");
get_name(4) -> ?T("出手顺序教学");
get_name(5) -> ?T("增益buff教学");
get_name(6) -> ?T("站位教学");
get_name(7) -> ?T("阵法教学");
get_name(8) -> ?T("阵容教学");
get_name(_Info)-> ?ERR("get_name_data_not_exist===>~w", [_Info]), undefined.