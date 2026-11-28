%%----------------------------------------------------
%% 此文件由数据工具生成 partner_skin_data.xml
%% 皮肤
%%----------------------------------------------------
-module(partner_skin_data).
-export([
	get_constant/1,
	get_name/1,
	get_skin_owner_id/1,
	get_face_id/1,
	get_looks_id/1,
	get_skins_by_partner_id/1,
	get_attr/1
]).
-include("common.hrl").

get_constant(skin_open) -> {lev,35};
get_constant(_)->undefined.

get_name(101) -> ?T("水色悠梦");
get_name(102) -> ?T("如梦令");
get_name(103) -> ?T("赤羽火舞");
get_name(104) -> ?T("御龙金甲");
get_name(105) -> ?T("赤魅海盗");
get_name(106) -> ?T("甜心女仆");
get_name(107) -> ?T("暗影暴君");
get_name(108) -> ?T("竹韵清风");
get_name(109) -> ?T("暴走青春");
get_name(110) -> ?T("绽放的誓约");
get_name(111) -> ?T("魅夜男爵");
get_name(112) -> ?T("冰雪圆舞曲");
get_name(113) -> ?T("圣诞天使");
get_name(114) -> ?T("锦绣霓裳");
get_name(115) -> ?T("一战封神");
get_name(116) -> ?T("黯灭金属");
get_name(117) -> ?T("玫瑰之恋");
get_name(118) -> ?T("岚月刃歌");
get_name(119) -> ?T("元气拉拉队");
get_name(_Info)-> ?ERR("get_name_data_not_exist===>~w", [_Info]), undefined.

get_skin_owner_id(101) -> 30508;
get_skin_owner_id(102) -> 40507;
get_skin_owner_id(103) -> 20508;
get_skin_owner_id(104) -> 10505;
get_skin_owner_id(105) -> 50507;
get_skin_owner_id(106) -> 10501;
get_skin_owner_id(107) -> 50504;
get_skin_owner_id(108) -> 30507;
get_skin_owner_id(109) -> 50508;
get_skin_owner_id(110) -> 40503;
get_skin_owner_id(111) -> 20507;
get_skin_owner_id(112) -> 40506;
get_skin_owner_id(113) -> 40508;
get_skin_owner_id(114) -> 30508;
get_skin_owner_id(115) -> 30507;
get_skin_owner_id(116) -> 50509;
get_skin_owner_id(117) -> 50508;
get_skin_owner_id(118) -> 30509;
get_skin_owner_id(119) -> 40508;
get_skin_owner_id(_Info)-> ?ERR("get_skin_owner_id_data_not_exist===>~w", [_Info]), undefined.

get_face_id(101) -> 2001;
get_face_id(102) -> 2002;
get_face_id(103) -> 2003;
get_face_id(104) -> 2004;
get_face_id(105) -> 2005;
get_face_id(106) -> 2006;
get_face_id(107) -> 2007;
get_face_id(108) -> 2008;
get_face_id(109) -> 2009;
get_face_id(110) -> 2010;
get_face_id(111) -> 2011;
get_face_id(112) -> 2012;
get_face_id(113) -> 2013;
get_face_id(114) -> 2014;
get_face_id(115) -> 2015;
get_face_id(116) -> 2016;
get_face_id(117) -> 2017;
get_face_id(118) -> 2018;
get_face_id(119) -> 2019;
get_face_id(_Info)-> ?ERR("get_face_id_data_not_exist===>~w", [_Info]), undefined.

get_looks_id(101) -> [500001,500002];
get_looks_id(102) -> [500011,500012];
get_looks_id(103) -> [500021,500022];
get_looks_id(104) -> [500031,500032];
get_looks_id(105) -> [500041,500042];
get_looks_id(106) -> [500051,500052];
get_looks_id(107) -> [500061,500062];
get_looks_id(108) -> [500071,500072];
get_looks_id(109) -> [500081,500082];
get_looks_id(110) -> [500091,500092];
get_looks_id(111) -> [500101,500102];
get_looks_id(112) -> [500111,500112];
get_looks_id(113) -> [500121,500122];
get_looks_id(114) -> [500131,500132];
get_looks_id(115) -> [500141,500142];
get_looks_id(116) -> [500151,500152];
get_looks_id(117) -> [500161,500162];
get_looks_id(118) -> [500171,500172];
get_looks_id(119) -> [500181,500182];
get_looks_id(_Info)-> ?ERR("get_looks_id_data_not_exist===>~w", [_Info]), undefined.

get_skins_by_partner_id(30509) ->   [118];
get_skins_by_partner_id(50509) ->   [116];
get_skins_by_partner_id(40508) ->   [113, 119];
get_skins_by_partner_id(40506) ->   [112];
get_skins_by_partner_id(20507) ->   [111];
get_skins_by_partner_id(40503) ->   [110];
get_skins_by_partner_id(50508) ->   [109, 117];
get_skins_by_partner_id(30507) ->   [108, 115];
get_skins_by_partner_id(50504) ->   [107];
get_skins_by_partner_id(10501) ->   [106];
get_skins_by_partner_id(50507) ->   [105];
get_skins_by_partner_id(10505) ->   [104];
get_skins_by_partner_id(20508) ->   [103];
get_skins_by_partner_id(40507) ->   [102];
get_skins_by_partner_id(30508) ->   [101, 114];
get_skins_by_partner_id(_)->[].

get_attr(101) -> [{atk_per,20},{hp_max_per,20},{crit_rate,20}];
get_attr(102) -> [{atk_per,20},{hp_max_per,20},{cure,30}];
get_attr(103) -> [{atk_per,10},{hp_max_per,10}];
get_attr(104) -> [{atk_per,10},{hp_max_per,10}];
get_attr(105) -> [{atk_per,20},{hp_max_per,20},{speed,3}];
get_attr(106) -> [{atk_per,20},{hp_max_per,20},{speed,3}];
get_attr(107) -> [{crit_ratio,30},{hp_max_per,20},{crit_rate,20}];
get_attr(108) -> [{atk_per,20},{hp_max_per,20},{cure,30}];
get_attr(109) -> [{atk_per,20},{hp_max_per,20},{crit_rate,20}];
get_attr(110) -> [{atk_per,20},{hp_max_per,20},{crit_rate,20}];
get_attr(111) -> [{hp_max_per,20},{def_per,20},{speed,3}];
get_attr(112) -> [{hp_max_per,20},{def_per,20},{speed,3}];
get_attr(113) -> [{atk_per,20},{hp_max_per,20},{speed,3}];
get_attr(114) -> [{atk_per,20},{hp_max_per,20},{crit_rate,20}];
get_attr(115) -> [{atk_per,20},{hp_max_per,20},{cure,30}];
get_attr(116) -> [{crit_ratio,30},{hp_max_per,20},{crit_rate,20}];
get_attr(117) -> [{crit_ratio,30},{hp_max_per,20},{crit_rate,20}];
get_attr(118) -> [{atk_per,20},{hp_max_per,20},{crit_ratio,30}];
get_attr(119) -> [{atk_per,20},{hp_max_per,20},{speed,3}];
get_attr(_Info)-> ?ERR("get_attr_data_not_exist===>~w", [_Info]), undefined.