%%----------------------------------------------------
%% 此文件由数据工具生成 day_goals_new_data.xml
%% 新七日目标配置数据
%%----------------------------------------------------
-module(day_goals_new_data).
-export([
	get_const/1,
	get_reward/1,
	get_quest/1,
	get_quest2/1,
	quest_list/1,
	quest_list2/1,
	get_exp_item/1,
	get_max/0,
	period_list/0,
	get_lev/1,
	get_lev_reward/1,
	lev_reward_list/1,
	get_icon/1,
	item_period/1,
	period_name/1
]).
-include("common.hrl").
-include("day_goals.hrl").
-include("gain.hrl").
-include("quest.hrl").

get_const(tips) -> 1; %% ?T("1.冒险者可以通过完成日记中的各项任务获取冒险阅历经验，提升日记等级可以获得奖励；\n2.每日任务进行每日轮换，0点刷新；\n3.累充任务是七天累计金额，不作每日刷新")
get_const(tips_1) -> 1; %% ?T("1.冒险者可以通过完成魔盒中的每日任务获取希望印记，积攒一定数量的希望印记可以解锁魔盒，获得奖励；\n2.每日任务进行每日轮换，0点刷新；\n3.累充任务是七天累计金额，不作每日刷新")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

get_reward(211) -> [{80212,10}];
get_reward(212) -> [{80212,10}];
get_reward(213) -> [{80212,10}];
get_reward(214) -> [{80212,10}];
get_reward(215) -> [{80212,10}];
get_reward(216) -> [{80212,10}];
get_reward(217) -> [{80212,15}];
get_reward(221) -> [{80212,10}];
get_reward(222) -> [{80212,10}];
get_reward(223) -> [{80212,10}];
get_reward(224) -> [{80212,10}];
get_reward(9901) -> [{80212,10}];
get_reward(226) -> [{80212,10}];
get_reward(227) -> [{80212,15}];
get_reward(231) -> [{80212,10}];
get_reward(232) -> [{80212,10}];
get_reward(233) -> [{80212,10}];
get_reward(234) -> [{80212,10}];
get_reward(235) -> [{80212,10}];
get_reward(236) -> [{80212,10}];
get_reward(237) -> [{80212,15}];
get_reward(241) -> [{80212,10}];
get_reward(242) -> [{80212,10}];
get_reward(243) -> [{80212,10}];
get_reward(244) -> [{80212,10}];
get_reward(9902) -> [{80212,10}];
get_reward(246) -> [{80212,10}];
get_reward(247) -> [{80212,15}];
get_reward(251) -> [{80212,10}];
get_reward(252) -> [{80212,10}];
get_reward(253) -> [{80212,10}];
get_reward(254) -> [{80212,10}];
get_reward(255) -> [{80212,10}];
get_reward(256) -> [{80212,10}];
get_reward(257) -> [{80212,15}];
get_reward(261) -> [{80212,10}];
get_reward(262) -> [{80212,10}];
get_reward(263) -> [{80212,10}];
get_reward(264) -> [{80212,10}];
get_reward(9903) -> [{80212,10}];
get_reward(266) -> [{80212,10}];
get_reward(267) -> [{80212,15}];
get_reward(271) -> [{80212,10}];
get_reward(272) -> [{80212,10}];
get_reward(273) -> [{80212,10}];
get_reward(274) -> [{80212,10}];
get_reward(275) -> [{80212,10}];
get_reward(276) -> [{80212,10}];
get_reward(277) -> [{80212,15}];
get_reward(311) -> [{80214,10}];
get_reward(312) -> [{80214,10}];
get_reward(313) -> [{80214,10}];
get_reward(314) -> [{80214,10}];
get_reward(315) -> [{80214,10}];
get_reward(316) -> [{80214,10}];
get_reward(321) -> [{80214,10}];
get_reward(322) -> [{80214,10}];
get_reward(323) -> [{80214,10}];
get_reward(9904) -> [{80214,10}];
get_reward(325) -> [{80214,10}];
get_reward(326) -> [{80214,10}];
get_reward(331) -> [{80214,10}];
get_reward(332) -> [{80214,10}];
get_reward(333) -> [{80214,10}];
get_reward(334) -> [{80214,10}];
get_reward(335) -> [{80214,10}];
get_reward(336) -> [{80214,10}];
get_reward(341) -> [{80214,10}];
get_reward(342) -> [{80214,10}];
get_reward(343) -> [{80214,10}];
get_reward(344) -> [{80214,10}];
get_reward(9905) -> [{80214,10}];
get_reward(346) -> [{80214,10}];
get_reward(351) -> [{80214,10}];
get_reward(352) -> [{80214,10}];
get_reward(353) -> [{80214,10}];
get_reward(354) -> [{80214,10}];
get_reward(355) -> [{80214,10}];
get_reward(356) -> [{80214,10}];
get_reward(361) -> [{80214,10}];
get_reward(362) -> [{80214,10}];
get_reward(363) -> [{80214,10}];
get_reward(364) -> [{80214,10}];
get_reward(9906) -> [{80214,10}];
get_reward(366) -> [{80214,10}];
get_reward(371) -> [{80214,10}];
get_reward(372) -> [{80214,10}];
get_reward(373) -> [{80214,10}];
get_reward(374) -> [{80214,10}];
get_reward(375) -> [{80214,10}];
get_reward(376) -> [{80214,10}];
get_reward(511) -> [{80213,10}];
get_reward(512) -> [{80213,10}];
get_reward(513) -> [{80213,10}];
get_reward(514) -> [{80213,10}];
get_reward(515) -> [{80213,10}];
get_reward(516) -> [{80213,10}];
get_reward(517) -> [{80213,15}];
get_reward(521) -> [{80213,10}];
get_reward(522) -> [{80213,10}];
get_reward(523) -> [{80213,10}];
get_reward(524) -> [{80213,10}];
get_reward(9907) -> [{80213,10}];
get_reward(526) -> [{80213,10}];
get_reward(527) -> [{80213,15}];
get_reward(531) -> [{80213,10}];
get_reward(532) -> [{80213,10}];
get_reward(533) -> [{80213,10}];
get_reward(534) -> [{80213,10}];
get_reward(535) -> [{80213,10}];
get_reward(536) -> [{80213,10}];
get_reward(537) -> [{80213,15}];
get_reward(541) -> [{80213,10}];
get_reward(542) -> [{80213,10}];
get_reward(543) -> [{80213,10}];
get_reward(544) -> [{80213,10}];
get_reward(9908) -> [{80213,10}];
get_reward(546) -> [{80213,10}];
get_reward(547) -> [{80213,15}];
get_reward(551) -> [{80213,10}];
get_reward(552) -> [{80213,10}];
get_reward(553) -> [{80213,10}];
get_reward(554) -> [{80213,10}];
get_reward(555) -> [{80213,10}];
get_reward(556) -> [{80213,10}];
get_reward(557) -> [{80213,15}];
get_reward(561) -> [{80213,10}];
get_reward(562) -> [{80213,10}];
get_reward(563) -> [{80213,10}];
get_reward(564) -> [{80213,10}];
get_reward(9909) -> [{80213,10}];
get_reward(566) -> [{80213,10}];
get_reward(567) -> [{80213,15}];
get_reward(571) -> [{80213,10}];
get_reward(572) -> [{80213,10}];
get_reward(573) -> [{80213,10}];
get_reward(574) -> [{80213,10}];
get_reward(575) -> [{80213,10}];
get_reward(576) -> [{80213,10}];
get_reward(577) -> [{80213,15}];
get_reward(611) -> [{80215,10}];
get_reward(612) -> [{80215,10}];
get_reward(613) -> [{80215,10}];
get_reward(614) -> [{80215,10}];
get_reward(615) -> [{80215,10}];
get_reward(616) -> [{80215,10}];
get_reward(621) -> [{80215,10}];
get_reward(622) -> [{80215,10}];
get_reward(623) -> [{80215,10}];
get_reward(9910) -> [{80215,10}];
get_reward(625) -> [{80215,10}];
get_reward(626) -> [{80215,10}];
get_reward(631) -> [{80215,10}];
get_reward(632) -> [{80215,10}];
get_reward(633) -> [{80215,10}];
get_reward(634) -> [{80215,10}];
get_reward(635) -> [{80215,10}];
get_reward(636) -> [{80215,10}];
get_reward(641) -> [{80215,10}];
get_reward(642) -> [{80215,10}];
get_reward(643) -> [{80215,10}];
get_reward(644) -> [{80215,10}];
get_reward(9911) -> [{80215,10}];
get_reward(646) -> [{80215,10}];
get_reward(651) -> [{80215,10}];
get_reward(652) -> [{80215,10}];
get_reward(653) -> [{80215,10}];
get_reward(654) -> [{80215,10}];
get_reward(655) -> [{80215,10}];
get_reward(656) -> [{80215,10}];
get_reward(661) -> [{80215,10}];
get_reward(662) -> [{80215,10}];
get_reward(663) -> [{80215,10}];
get_reward(664) -> [{80215,10}];
get_reward(9912) -> [{80215,10}];
get_reward(666) -> [{80215,10}];
get_reward(671) -> [{80215,10}];
get_reward(672) -> [{80215,10}];
get_reward(673) -> [{80215,10}];
get_reward(674) -> [{80215,10}];
get_reward(675) -> [{80215,10}];
get_reward(676) -> [{80215,10}];
get_reward(811) -> [{80216,10}];
get_reward(812) -> [{80216,10}];
get_reward(813) -> [{80216,10}];
get_reward(814) -> [{80216,10}];
get_reward(815) -> [{80216,10}];
get_reward(816) -> [{80216,10}];
get_reward(817) -> [{80216,15}];
get_reward(821) -> [{80216,10}];
get_reward(822) -> [{80216,10}];
get_reward(823) -> [{80216,10}];
get_reward(824) -> [{80216,10}];
get_reward(9913) -> [{80216,10}];
get_reward(826) -> [{80216,10}];
get_reward(827) -> [{80216,15}];
get_reward(831) -> [{80216,10}];
get_reward(832) -> [{80216,10}];
get_reward(833) -> [{80216,10}];
get_reward(834) -> [{80216,10}];
get_reward(835) -> [{80216,10}];
get_reward(836) -> [{80216,10}];
get_reward(837) -> [{80216,15}];
get_reward(841) -> [{80216,10}];
get_reward(842) -> [{80216,10}];
get_reward(843) -> [{80216,10}];
get_reward(844) -> [{80216,10}];
get_reward(9914) -> [{80216,10}];
get_reward(846) -> [{80216,10}];
get_reward(847) -> [{80216,15}];
get_reward(851) -> [{80216,10}];
get_reward(852) -> [{80216,10}];
get_reward(853) -> [{80216,10}];
get_reward(854) -> [{80216,10}];
get_reward(855) -> [{80216,10}];
get_reward(856) -> [{80216,10}];
get_reward(857) -> [{80216,15}];
get_reward(861) -> [{80216,10}];
get_reward(862) -> [{80216,10}];
get_reward(863) -> [{80216,10}];
get_reward(864) -> [{80216,10}];
get_reward(9915) -> [{80216,10}];
get_reward(866) -> [{80216,10}];
get_reward(867) -> [{80216,15}];
get_reward(871) -> [{80216,10}];
get_reward(872) -> [{80216,10}];
get_reward(873) -> [{80216,10}];
get_reward(874) -> [{80216,10}];
get_reward(875) -> [{80216,10}];
get_reward(876) -> [{80216,10}];
get_reward(877) -> [{80216,15}];
get_reward(911) -> [{80217,10}];
get_reward(912) -> [{80217,10}];
get_reward(913) -> [{80217,10}];
get_reward(914) -> [{80217,10}];
get_reward(915) -> [{80217,10}];
get_reward(916) -> [{80217,10}];
get_reward(917) -> [{80217,10}];
get_reward(918) -> [{80217,10}];
get_reward(919) -> [{80217,10}];
get_reward(9916) -> [{80217,10}];
get_reward(921) -> [{80217,10}];
get_reward(922) -> [{80217,10}];
get_reward(923) -> [{80217,10}];
get_reward(924) -> [{80217,10}];
get_reward(925) -> [{80217,10}];
get_reward(926) -> [{80217,10}];
get_reward(927) -> [{80217,10}];
get_reward(928) -> [{80217,10}];
get_reward(929) -> [{80217,10}];
get_reward(930) -> [{80217,10}];
get_reward(931) -> [{80217,10}];
get_reward(932) -> [{80217,10}];
get_reward(9917) -> [{80217,10}];
get_reward(934) -> [{80217,10}];
get_reward(935) -> [{80217,10}];
get_reward(936) -> [{80217,10}];
get_reward(937) -> [{80217,10}];
get_reward(938) -> [{80217,10}];
get_reward(939) -> [{80217,10}];
get_reward(940) -> [{80217,10}];
get_reward(941) -> [{80217,10}];
get_reward(942) -> [{80217,10}];
get_reward(943) -> [{80217,10}];
get_reward(944) -> [{80217,10}];
get_reward(9918) -> [{80217,10}];
get_reward(946) -> [{80217,10}];
get_reward(947) -> [{80217,10}];
get_reward(948) -> [{80217,10}];
get_reward(949) -> [{80217,10}];
get_reward(950) -> [{80217,10}];
get_reward(951) -> [{80217,10}];
get_reward(952) -> [{80217,10}];
get_reward(1011) -> [{80218,10}];
get_reward(1012) -> [{80218,10}];
get_reward(1013) -> [{80218,10}];
get_reward(1014) -> [{80218,10}];
get_reward(1015) -> [{80218,10}];
get_reward(1016) -> [{80218,10}];
get_reward(1017) -> [{80218,15}];
get_reward(1018) -> [{80218,10}];
get_reward(1019) -> [{80218,10}];
get_reward(1020) -> [{80218,10}];
get_reward(1021) -> [{80218,10}];
get_reward(9919) -> [{80218,10}];
get_reward(1023) -> [{80218,10}];
get_reward(1024) -> [{80218,15}];
get_reward(1025) -> [{80218,10}];
get_reward(1026) -> [{80218,10}];
get_reward(1027) -> [{80218,10}];
get_reward(1028) -> [{80218,10}];
get_reward(1029) -> [{80218,10}];
get_reward(1030) -> [{80218,10}];
get_reward(1031) -> [{80218,15}];
get_reward(1032) -> [{80218,10}];
get_reward(1033) -> [{80218,10}];
get_reward(1034) -> [{80218,10}];
get_reward(1035) -> [{80218,10}];
get_reward(9920) -> [{80218,10}];
get_reward(1037) -> [{80218,10}];
get_reward(1038) -> [{80218,15}];
get_reward(1039) -> [{80218,10}];
get_reward(1040) -> [{80218,10}];
get_reward(1041) -> [{80218,10}];
get_reward(1042) -> [{80218,10}];
get_reward(1043) -> [{80218,10}];
get_reward(1044) -> [{80218,10}];
get_reward(1045) -> [{80218,15}];
get_reward(1046) -> [{80218,10}];
get_reward(1047) -> [{80218,10}];
get_reward(1048) -> [{80218,10}];
get_reward(1049) -> [{80218,10}];
get_reward(9921) -> [{80218,10}];
get_reward(1051) -> [{80218,10}];
get_reward(1052) -> [{80218,15}];
get_reward(1053) -> [{80218,10}];
get_reward(1054) -> [{80218,10}];
get_reward(1055) -> [{80218,10}];
get_reward(1056) -> [{80218,10}];
get_reward(1057) -> [{80218,10}];
get_reward(1058) -> [{80218,10}];
get_reward(1059) -> [{80218,15}];
get_reward(1111) -> [{80219,10}];
get_reward(1112) -> [{80219,10}];
get_reward(1113) -> [{80219,10}];
get_reward(1114) -> [{80219,10}];
get_reward(1115) -> [{80219,10}];
get_reward(1116) -> [{80219,10}];
get_reward(1117) -> [{80219,10}];
get_reward(1118) -> [{80219,10}];
get_reward(1119) -> [{80219,10}];
get_reward(9922) -> [{80219,10}];
get_reward(1121) -> [{80219,10}];
get_reward(1122) -> [{80219,10}];
get_reward(1123) -> [{80219,10}];
get_reward(1124) -> [{80219,10}];
get_reward(1125) -> [{80219,10}];
get_reward(1126) -> [{80219,10}];
get_reward(1127) -> [{80219,10}];
get_reward(1128) -> [{80219,10}];
get_reward(1129) -> [{80219,10}];
get_reward(1130) -> [{80219,10}];
get_reward(1131) -> [{80219,10}];
get_reward(1132) -> [{80219,10}];
get_reward(9923) -> [{80219,10}];
get_reward(1134) -> [{80219,10}];
get_reward(1135) -> [{80219,10}];
get_reward(1136) -> [{80219,10}];
get_reward(1137) -> [{80219,10}];
get_reward(1138) -> [{80219,10}];
get_reward(1139) -> [{80219,10}];
get_reward(1140) -> [{80219,10}];
get_reward(1141) -> [{80219,10}];
get_reward(1142) -> [{80219,10}];
get_reward(1143) -> [{80219,10}];
get_reward(1144) -> [{80219,10}];
get_reward(9924) -> [{80219,10}];
get_reward(1146) -> [{80219,10}];
get_reward(1147) -> [{80219,10}];
get_reward(1148) -> [{80219,10}];
get_reward(1149) -> [{80219,10}];
get_reward(1150) -> [{80219,10}];
get_reward(1151) -> [{80219,10}];
get_reward(1152) -> [{80219,10}];
get_reward(1211) -> [{80220,10}];
get_reward(1212) -> [{80220,10}];
get_reward(1213) -> [{80220,10}];
get_reward(1214) -> [{80220,10}];
get_reward(1215) -> [{80220,10}];
get_reward(1216) -> [{80220,10}];
get_reward(1217) -> [{80220,15}];
get_reward(1218) -> [{80220,10}];
get_reward(1219) -> [{80220,10}];
get_reward(1220) -> [{80220,10}];
get_reward(1221) -> [{80220,10}];
get_reward(9925) -> [{80220,10}];
get_reward(1223) -> [{80220,10}];
get_reward(1224) -> [{80220,15}];
get_reward(1225) -> [{80220,10}];
get_reward(1226) -> [{80220,10}];
get_reward(1227) -> [{80220,10}];
get_reward(1228) -> [{80220,10}];
get_reward(1229) -> [{80220,10}];
get_reward(1230) -> [{80220,10}];
get_reward(1231) -> [{80220,15}];
get_reward(1232) -> [{80220,10}];
get_reward(1233) -> [{80220,10}];
get_reward(1234) -> [{80220,10}];
get_reward(1235) -> [{80220,10}];
get_reward(9926) -> [{80220,10}];
get_reward(1237) -> [{80220,10}];
get_reward(1238) -> [{80220,15}];
get_reward(1239) -> [{80220,10}];
get_reward(1240) -> [{80220,10}];
get_reward(1241) -> [{80220,10}];
get_reward(1242) -> [{80220,10}];
get_reward(1243) -> [{80220,10}];
get_reward(1244) -> [{80220,10}];
get_reward(1245) -> [{80220,15}];
get_reward(1246) -> [{80220,10}];
get_reward(1247) -> [{80220,10}];
get_reward(1248) -> [{80220,10}];
get_reward(1249) -> [{80220,10}];
get_reward(9927) -> [{80220,10}];
get_reward(1251) -> [{80220,10}];
get_reward(1252) -> [{80220,15}];
get_reward(1253) -> [{80220,10}];
get_reward(1254) -> [{80220,10}];
get_reward(1255) -> [{80220,10}];
get_reward(1256) -> [{80220,10}];
get_reward(1257) -> [{80220,10}];
get_reward(1258) -> [{80220,10}];
get_reward(1259) -> [{80220,15}];
get_reward(1311) -> [{80222,10}];
get_reward(1312) -> [{80222,10}];
get_reward(1313) -> [{80222,10}];
get_reward(1314) -> [{80222,10}];
get_reward(1315) -> [{80222,10}];
get_reward(1316) -> [{80222,10}];
get_reward(1317) -> [{80222,10}];
get_reward(1318) -> [{80222,10}];
get_reward(1319) -> [{80222,10}];
get_reward(9928) -> [{80222,10}];
get_reward(1321) -> [{80222,10}];
get_reward(1322) -> [{80222,10}];
get_reward(1323) -> [{80222,10}];
get_reward(1324) -> [{80222,10}];
get_reward(1325) -> [{80222,10}];
get_reward(1326) -> [{80222,10}];
get_reward(1327) -> [{80222,10}];
get_reward(1328) -> [{80222,10}];
get_reward(1329) -> [{80222,10}];
get_reward(1330) -> [{80222,10}];
get_reward(1331) -> [{80222,10}];
get_reward(1332) -> [{80222,10}];
get_reward(9929) -> [{80222,10}];
get_reward(1334) -> [{80222,10}];
get_reward(1335) -> [{80222,10}];
get_reward(1336) -> [{80222,10}];
get_reward(1337) -> [{80222,10}];
get_reward(1338) -> [{80222,10}];
get_reward(1339) -> [{80222,10}];
get_reward(1340) -> [{80222,10}];
get_reward(1341) -> [{80222,10}];
get_reward(1342) -> [{80222,10}];
get_reward(1343) -> [{80222,10}];
get_reward(1344) -> [{80222,10}];
get_reward(9930) -> [{80222,10}];
get_reward(1346) -> [{80222,10}];
get_reward(1347) -> [{80222,10}];
get_reward(1348) -> [{80222,10}];
get_reward(1349) -> [{80222,10}];
get_reward(1350) -> [{80222,10}];
get_reward(1351) -> [{80222,10}];
get_reward(1352) -> [{80222,10}];
get_reward(2001) -> [{3,200},{72001,50}];
get_reward(2002) -> [{3,400},{10403,3}];
get_reward(2003) -> [{3,1000},{37002,1}];
get_reward(2004) -> [{3,2000},{14001,1}];
get_reward(2005) -> [{3,3000},{10450,5000}];
get_reward(2006) -> [{3,5000},{38051,1}];
get_reward(2007) -> [{3,8000},{28904,50}];
get_reward(3001) -> [{3,200},{72001,50}];
get_reward(3002) -> [{3,400},{10403,3}];
get_reward(3003) -> [{3,1000},{37002,1}];
get_reward(3004) -> [{3,2000},{14001,1}];
get_reward(3005) -> [{3,3000},{10450,5000}];
get_reward(3006) -> [{3,5000},{38061,1}];
get_reward(3007) -> [{3,8000},{28903,50}];
get_reward(5001) -> [{3,200},{72001,50}];
get_reward(5002) -> [{3,400},{10403,3}];
get_reward(5003) -> [{3,1000},{37002,1}];
get_reward(5004) -> [{3,2000},{14001,1}];
get_reward(5005) -> [{3,3000},{10450,5000}];
get_reward(5006) -> [{3,5000},{38061,1}];
get_reward(5007) -> [{3,8000},{27902,50}];
get_reward(6001) -> [{3,200},{72001,50}];
get_reward(6002) -> [{3,400},{10403,3}];
get_reward(6003) -> [{3,1000},{37002,1}];
get_reward(6004) -> [{3,2000},{14001,1}];
get_reward(6005) -> [{3,3000},{10450,5000}];
get_reward(6006) -> [{3,5000},{38061,1}];
get_reward(6007) -> [{3,8000},{28903,50}];
get_reward(8001) -> [{3,200},{72001,50}];
get_reward(8002) -> [{3,400},{10403,3}];
get_reward(8003) -> [{3,1000},{37002,1}];
get_reward(8004) -> [{3,2000},{14001,1}];
get_reward(8005) -> [{3,3000},{10450,5000}];
get_reward(8006) -> [{3,5000},{38051,1}];
get_reward(8007) -> [{3,8000},{27903,50}];
get_reward(9001) -> [{3,200},{10450,1000}];
get_reward(9002) -> [{3,400},{10403,3}];
get_reward(9003) -> [{3,1000},{37002,1}];
get_reward(9004) -> [{3,2000},{14001,1}];
get_reward(9005) -> [{3,3000},{72001,350}];
get_reward(9006) -> [{3,5000},{38061,1}];
get_reward(9007) -> [{3,8000},{27905,50}];
get_reward(10001) -> [{3,200},{10450,1000}];
get_reward(10002) -> [{3,400},{10403,3}];
get_reward(10003) -> [{3,1000},{37002,1}];
get_reward(10004) -> [{3,2000},{14001,1}];
get_reward(10005) -> [{3,3000},{17009,250}];
get_reward(10006) -> [{3,5000},{38061,1}];
get_reward(10007) -> [{3,8000},{28901,50}];
get_reward(11001) -> [{3,200},{72001,50}];
get_reward(11002) -> [{3,400},{10403,3}];
get_reward(11003) -> [{3,1000},{37002,1}];
get_reward(11004) -> [{3,2000},{14001,1}];
get_reward(11005) -> [{3,3000},{10450,5000}];
get_reward(11006) -> [{3,5000},{38061,1}];
get_reward(11007) -> [{3,8000},{27902,50}];
get_reward(12001) -> [{3,200},{72001,50}];
get_reward(12002) -> [{3,400},{10403,3}];
get_reward(12003) -> [{3,1000},{37002,1}];
get_reward(12004) -> [{3,2000},{14001,1}];
get_reward(12005) -> [{3,3000},{17009,250}];
get_reward(12006) -> [{3,5000},{38061,1}];
get_reward(12007) -> [{3,8000},{28904,50}];
get_reward(13001) -> [{3,200},{72001,50}];
get_reward(13002) -> [{3,400},{10403,3}];
get_reward(13003) -> [{3,1000},{37002,1}];
get_reward(13004) -> [{3,2000},{14001,1}];
get_reward(13005) -> [{3,3000},{10450,5000}];
get_reward(13006) -> [{3,5000},{38061,1}];
get_reward(13007) -> [{3,8000},{27906,50}];
get_reward(_)->[].

get_quest(211) -> 
	#grow_data{
		goal_id = 211
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(212) -> 
	#grow_data{
		goal_id = 212
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(213) -> 
	#grow_data{
		goal_id = 213
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(214) -> 
	#grow_data{
		goal_id = 214
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(215) -> 
	#grow_data{
		goal_id = 215
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(216) -> 
	#grow_data{
		goal_id = 216
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	};
get_quest(217) -> 
	#grow_data{
		goal_id = 217
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(221) -> 
	#grow_data{
		goal_id = 221
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(222) -> 
	#grow_data{
		goal_id = 222
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(223) -> 
	#grow_data{
		goal_id = 223
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(224) -> 
	#grow_data{
		goal_id = 224
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9901) -> 
	#grow_data{
		goal_id = 9901
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(226) -> 
	#grow_data{
		goal_id = 226
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(227) -> 
	#grow_data{
		goal_id = 227
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(231) -> 
	#grow_data{
		goal_id = 231
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(232) -> 
	#grow_data{
		goal_id = 232
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(233) -> 
	#grow_data{
		goal_id = 233
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(234) -> 
	#grow_data{
		goal_id = 234
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(235) -> 
	#grow_data{
		goal_id = 235
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(236) -> 
	#grow_data{
		goal_id = 236
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(237) -> 
	#grow_data{
		goal_id = 237
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(241) -> 
	#grow_data{
		goal_id = 241
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(242) -> 
	#grow_data{
		goal_id = 242
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(243) -> 
	#grow_data{
		goal_id = 243
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(244) -> 
	#grow_data{
		goal_id = 244
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9902) -> 
	#grow_data{
		goal_id = 9902
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(246) -> 
	#grow_data{
		goal_id = 246
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	};
get_quest(247) -> 
	#grow_data{
		goal_id = 247
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(251) -> 
	#grow_data{
		goal_id = 251
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(252) -> 
	#grow_data{
		goal_id = 252
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(253) -> 
	#grow_data{
		goal_id = 253
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(254) -> 
	#grow_data{
		goal_id = 254
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(255) -> 
	#grow_data{
		goal_id = 255
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(256) -> 
	#grow_data{
		goal_id = 256
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(257) -> 
	#grow_data{
		goal_id = 257
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(261) -> 
	#grow_data{
		goal_id = 261
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(262) -> 
	#grow_data{
		goal_id = 262
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(263) -> 
	#grow_data{
		goal_id = 263
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(264) -> 
	#grow_data{
		goal_id = 264
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9903) -> 
	#grow_data{
		goal_id = 9903
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(266) -> 
	#grow_data{
		goal_id = 266
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	};
get_quest(267) -> 
	#grow_data{
		goal_id = 267
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(271) -> 
	#grow_data{
		goal_id = 271
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(272) -> 
	#grow_data{
		goal_id = 272
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(273) -> 
	#grow_data{
		goal_id = 273
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(274) -> 
	#grow_data{
		goal_id = 274
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(275) -> 
	#grow_data{
		goal_id = 275
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(276) -> 
	#grow_data{
		goal_id = 276
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(277) -> 
	#grow_data{
		goal_id = 277
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(311) -> 
	#grow_data{
		goal_id = 311
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(312) -> 
	#grow_data{
		goal_id = 312
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(313) -> 
	#grow_data{
		goal_id = 313
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(314) -> 
	#grow_data{
		goal_id = 314
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(315) -> 
	#grow_data{
		goal_id = 315
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(316) -> 
	#grow_data{
		goal_id = 316
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(321) -> 
	#grow_data{
		goal_id = 321
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(322) -> 
	#grow_data{
		goal_id = 322
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(323) -> 
	#grow_data{
		goal_id = 323
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9904) -> 
	#grow_data{
		goal_id = 9904
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(325) -> 
	#grow_data{
		goal_id = 325
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(326) -> 
	#grow_data{
		goal_id = 326
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(331) -> 
	#grow_data{
		goal_id = 331
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(332) -> 
	#grow_data{
		goal_id = 332
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(333) -> 
	#grow_data{
		goal_id = 333
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(334) -> 
	#grow_data{
		goal_id = 334
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(335) -> 
	#grow_data{
		goal_id = 335
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(336) -> 
	#grow_data{
		goal_id = 336
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(341) -> 
	#grow_data{
		goal_id = 341
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(342) -> 
	#grow_data{
		goal_id = 342
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(343) -> 
	#grow_data{
		goal_id = 343
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(344) -> 
	#grow_data{
		goal_id = 344
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9905) -> 
	#grow_data{
		goal_id = 9905
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(346) -> 
	#grow_data{
		goal_id = 346
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(351) -> 
	#grow_data{
		goal_id = 351
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(352) -> 
	#grow_data{
		goal_id = 352
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(353) -> 
	#grow_data{
		goal_id = 353
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(354) -> 
	#grow_data{
		goal_id = 354
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(355) -> 
	#grow_data{
		goal_id = 355
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(356) -> 
	#grow_data{
		goal_id = 356
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(361) -> 
	#grow_data{
		goal_id = 361
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(362) -> 
	#grow_data{
		goal_id = 362
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(363) -> 
	#grow_data{
		goal_id = 363
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(364) -> 
	#grow_data{
		goal_id = 364
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9906) -> 
	#grow_data{
		goal_id = 9906
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(366) -> 
	#grow_data{
		goal_id = 366
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(371) -> 
	#grow_data{
		goal_id = 371
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(372) -> 
	#grow_data{
		goal_id = 372
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(373) -> 
	#grow_data{
		goal_id = 373
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(374) -> 
	#grow_data{
		goal_id = 374
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(375) -> 
	#grow_data{
		goal_id = 375
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(376) -> 
	#grow_data{
		goal_id = 376
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(511) -> 
	#grow_data{
		goal_id = 511
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(512) -> 
	#grow_data{
		goal_id = 512
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(513) -> 
	#grow_data{
		goal_id = 513
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(514) -> 
	#grow_data{
		goal_id = 514
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(515) -> 
	#grow_data{
		goal_id = 515
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(516) -> 
	#grow_data{
		goal_id = 516
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	};
get_quest(517) -> 
	#grow_data{
		goal_id = 517
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(521) -> 
	#grow_data{
		goal_id = 521
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(522) -> 
	#grow_data{
		goal_id = 522
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(523) -> 
	#grow_data{
		goal_id = 523
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(524) -> 
	#grow_data{
		goal_id = 524
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9907) -> 
	#grow_data{
		goal_id = 9907
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(526) -> 
	#grow_data{
		goal_id = 526
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(527) -> 
	#grow_data{
		goal_id = 527
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(531) -> 
	#grow_data{
		goal_id = 531
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(532) -> 
	#grow_data{
		goal_id = 532
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(533) -> 
	#grow_data{
		goal_id = 533
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(534) -> 
	#grow_data{
		goal_id = 534
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(535) -> 
	#grow_data{
		goal_id = 535
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(536) -> 
	#grow_data{
		goal_id = 536
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(537) -> 
	#grow_data{
		goal_id = 537
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(541) -> 
	#grow_data{
		goal_id = 541
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(542) -> 
	#grow_data{
		goal_id = 542
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(543) -> 
	#grow_data{
		goal_id = 543
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(544) -> 
	#grow_data{
		goal_id = 544
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9908) -> 
	#grow_data{
		goal_id = 9908
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(546) -> 
	#grow_data{
		goal_id = 546
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	};
get_quest(547) -> 
	#grow_data{
		goal_id = 547
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(551) -> 
	#grow_data{
		goal_id = 551
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(552) -> 
	#grow_data{
		goal_id = 552
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(553) -> 
	#grow_data{
		goal_id = 553
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(554) -> 
	#grow_data{
		goal_id = 554
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(555) -> 
	#grow_data{
		goal_id = 555
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(556) -> 
	#grow_data{
		goal_id = 556
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(557) -> 
	#grow_data{
		goal_id = 557
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(561) -> 
	#grow_data{
		goal_id = 561
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(562) -> 
	#grow_data{
		goal_id = 562
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(563) -> 
	#grow_data{
		goal_id = 563
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(564) -> 
	#grow_data{
		goal_id = 564
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9909) -> 
	#grow_data{
		goal_id = 9909
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(566) -> 
	#grow_data{
		goal_id = 566
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	};
get_quest(567) -> 
	#grow_data{
		goal_id = 567
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(571) -> 
	#grow_data{
		goal_id = 571
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(572) -> 
	#grow_data{
		goal_id = 572
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(573) -> 
	#grow_data{
		goal_id = 573
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(574) -> 
	#grow_data{
		goal_id = 574
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(575) -> 
	#grow_data{
		goal_id = 575
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(576) -> 
	#grow_data{
		goal_id = 576
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(577) -> 
	#grow_data{
		goal_id = 577
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(611) -> 
	#grow_data{
		goal_id = 611
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(612) -> 
	#grow_data{
		goal_id = 612
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(613) -> 
	#grow_data{
		goal_id = 613
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(614) -> 
	#grow_data{
		goal_id = 614
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(615) -> 
	#grow_data{
		goal_id = 615
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(616) -> 
	#grow_data{
		goal_id = 616
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(621) -> 
	#grow_data{
		goal_id = 621
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(622) -> 
	#grow_data{
		goal_id = 622
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(623) -> 
	#grow_data{
		goal_id = 623
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9910) -> 
	#grow_data{
		goal_id = 9910
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(625) -> 
	#grow_data{
		goal_id = 625
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(626) -> 
	#grow_data{
		goal_id = 626
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(631) -> 
	#grow_data{
		goal_id = 631
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(632) -> 
	#grow_data{
		goal_id = 632
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(633) -> 
	#grow_data{
		goal_id = 633
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(634) -> 
	#grow_data{
		goal_id = 634
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(635) -> 
	#grow_data{
		goal_id = 635
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(636) -> 
	#grow_data{
		goal_id = 636
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(641) -> 
	#grow_data{
		goal_id = 641
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(642) -> 
	#grow_data{
		goal_id = 642
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(643) -> 
	#grow_data{
		goal_id = 643
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(644) -> 
	#grow_data{
		goal_id = 644
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9911) -> 
	#grow_data{
		goal_id = 9911
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(646) -> 
	#grow_data{
		goal_id = 646
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(651) -> 
	#grow_data{
		goal_id = 651
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(652) -> 
	#grow_data{
		goal_id = 652
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(653) -> 
	#grow_data{
		goal_id = 653
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(654) -> 
	#grow_data{
		goal_id = 654
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	};
get_quest(655) -> 
	#grow_data{
		goal_id = 655
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(656) -> 
	#grow_data{
		goal_id = 656
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	};
get_quest(661) -> 
	#grow_data{
		goal_id = 661
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(662) -> 
	#grow_data{
		goal_id = 662
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(663) -> 
	#grow_data{
		goal_id = 663
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(664) -> 
	#grow_data{
		goal_id = 664
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9912) -> 
	#grow_data{
		goal_id = 9912
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(666) -> 
	#grow_data{
		goal_id = 666
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	};
get_quest(671) -> 
	#grow_data{
		goal_id = 671
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(672) -> 
	#grow_data{
		goal_id = 672
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(673) -> 
	#grow_data{
		goal_id = 673
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	};
get_quest(674) -> 
	#grow_data{
		goal_id = 674
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(675) -> 
	#grow_data{
		goal_id = 675
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(676) -> 
	#grow_data{
		goal_id = 676
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(811) -> 
	#grow_data{
		goal_id = 811
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(812) -> 
	#grow_data{
		goal_id = 812
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(813) -> 
	#grow_data{
		goal_id = 813
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [4]}]
	};
get_quest(814) -> 
	#grow_data{
		goal_id = 814
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(815) -> 
	#grow_data{
		goal_id = 815
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(816) -> 
	#grow_data{
		goal_id = 816
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(817) -> 
	#grow_data{
		goal_id = 817
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(821) -> 
	#grow_data{
		goal_id = 821
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(822) -> 
	#grow_data{
		goal_id = 822
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(823) -> 
	#grow_data{
		goal_id = 823
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(824) -> 
	#grow_data{
		goal_id = 824
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9913) -> 
	#grow_data{
		goal_id = 9913
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(826) -> 
	#grow_data{
		goal_id = 826
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(827) -> 
	#grow_data{
		goal_id = 827
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(831) -> 
	#grow_data{
		goal_id = 831
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(832) -> 
	#grow_data{
		goal_id = 832
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(833) -> 
	#grow_data{
		goal_id = 833
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(834) -> 
	#grow_data{
		goal_id = 834
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(835) -> 
	#grow_data{
		goal_id = 835
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(836) -> 
	#grow_data{
		goal_id = 836
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(837) -> 
	#grow_data{
		goal_id = 837
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(841) -> 
	#grow_data{
		goal_id = 841
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(842) -> 
	#grow_data{
		goal_id = 842
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(843) -> 
	#grow_data{
		goal_id = 843
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [4]}]
	};
get_quest(844) -> 
	#grow_data{
		goal_id = 844
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9914) -> 
	#grow_data{
		goal_id = 9914
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(846) -> 
	#grow_data{
		goal_id = 846
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(847) -> 
	#grow_data{
		goal_id = 847
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(851) -> 
	#grow_data{
		goal_id = 851
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(852) -> 
	#grow_data{
		goal_id = 852
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(853) -> 
	#grow_data{
		goal_id = 853
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(854) -> 
	#grow_data{
		goal_id = 854
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(855) -> 
	#grow_data{
		goal_id = 855
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(856) -> 
	#grow_data{
		goal_id = 856
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	};
get_quest(857) -> 
	#grow_data{
		goal_id = 857
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(861) -> 
	#grow_data{
		goal_id = 861
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(862) -> 
	#grow_data{
		goal_id = 862
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(863) -> 
	#grow_data{
		goal_id = 863
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(864) -> 
	#grow_data{
		goal_id = 864
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9915) -> 
	#grow_data{
		goal_id = 9915
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(866) -> 
	#grow_data{
		goal_id = 866
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(867) -> 
	#grow_data{
		goal_id = 867
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(871) -> 
	#grow_data{
		goal_id = 871
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(872) -> 
	#grow_data{
		goal_id = 872
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	};
get_quest(873) -> 
	#grow_data{
		goal_id = 873
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [4]}]
	};
get_quest(874) -> 
	#grow_data{
		goal_id = 874
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(875) -> 
	#grow_data{
		goal_id = 875
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(876) -> 
	#grow_data{
		goal_id = 876
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(877) -> 
	#grow_data{
		goal_id = 877
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(911) -> 
	#grow_data{
		goal_id = 911
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(912) -> 
	#grow_data{
		goal_id = 912
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(913) -> 
	#grow_data{
		goal_id = 913
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(914) -> 
	#grow_data{
		goal_id = 914
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(915) -> 
	#grow_data{
		goal_id = 915
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(916) -> 
	#grow_data{
		goal_id = 916
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(917) -> 
	#grow_data{
		goal_id = 917
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(918) -> 
	#grow_data{
		goal_id = 918
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(919) -> 
	#grow_data{
		goal_id = 919
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9916) -> 
	#grow_data{
		goal_id = 9916
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(921) -> 
	#grow_data{
		goal_id = 921
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(922) -> 
	#grow_data{
		goal_id = 922
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(923) -> 
	#grow_data{
		goal_id = 923
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(924) -> 
	#grow_data{
		goal_id = 924
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(925) -> 
	#grow_data{
		goal_id = 925
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(926) -> 
	#grow_data{
		goal_id = 926
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(927) -> 
	#grow_data{
		goal_id = 927
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(928) -> 
	#grow_data{
		goal_id = 928
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(929) -> 
	#grow_data{
		goal_id = 929
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(930) -> 
	#grow_data{
		goal_id = 930
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(931) -> 
	#grow_data{
		goal_id = 931
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(932) -> 
	#grow_data{
		goal_id = 932
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9917) -> 
	#grow_data{
		goal_id = 9917
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(934) -> 
	#grow_data{
		goal_id = 934
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(935) -> 
	#grow_data{
		goal_id = 935
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(936) -> 
	#grow_data{
		goal_id = 936
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(937) -> 
	#grow_data{
		goal_id = 937
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(938) -> 
	#grow_data{
		goal_id = 938
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(939) -> 
	#grow_data{
		goal_id = 939
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(940) -> 
	#grow_data{
		goal_id = 940
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(941) -> 
	#grow_data{
		goal_id = 941
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(942) -> 
	#grow_data{
		goal_id = 942
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(943) -> 
	#grow_data{
		goal_id = 943
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(944) -> 
	#grow_data{
		goal_id = 944
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9918) -> 
	#grow_data{
		goal_id = 9918
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(946) -> 
	#grow_data{
		goal_id = 946
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(947) -> 
	#grow_data{
		goal_id = 947
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(948) -> 
	#grow_data{
		goal_id = 948
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(949) -> 
	#grow_data{
		goal_id = 949
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(950) -> 
	#grow_data{
		goal_id = 950
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(951) -> 
	#grow_data{
		goal_id = 951
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(952) -> 
	#grow_data{
		goal_id = 952
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(1011) -> 
	#grow_data{
		goal_id = 1011
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1012) -> 
	#grow_data{
		goal_id = 1012
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1013) -> 
	#grow_data{
		goal_id = 1013
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1014) -> 
	#grow_data{
		goal_id = 1014
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1015) -> 
	#grow_data{
		goal_id = 1015
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1016) -> 
	#grow_data{
		goal_id = 1016
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(1017) -> 
	#grow_data{
		goal_id = 1017
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(1018) -> 
	#grow_data{
		goal_id = 1018
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1019) -> 
	#grow_data{
		goal_id = 1019
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1020) -> 
	#grow_data{
		goal_id = 1020
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(1021) -> 
	#grow_data{
		goal_id = 1021
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9919) -> 
	#grow_data{
		goal_id = 9919
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1023) -> 
	#grow_data{
		goal_id = 1023
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1024) -> 
	#grow_data{
		goal_id = 1024
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1025) -> 
	#grow_data{
		goal_id = 1025
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1026) -> 
	#grow_data{
		goal_id = 1026
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1027) -> 
	#grow_data{
		goal_id = 1027
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1028) -> 
	#grow_data{
		goal_id = 1028
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1029) -> 
	#grow_data{
		goal_id = 1029
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1030) -> 
	#grow_data{
		goal_id = 1030
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(1031) -> 
	#grow_data{
		goal_id = 1031
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1032) -> 
	#grow_data{
		goal_id = 1032
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1033) -> 
	#grow_data{
		goal_id = 1033
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1034) -> 
	#grow_data{
		goal_id = 1034
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1035) -> 
	#grow_data{
		goal_id = 1035
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9920) -> 
	#grow_data{
		goal_id = 9920
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1037) -> 
	#grow_data{
		goal_id = 1037
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(1038) -> 
	#grow_data{
		goal_id = 1038
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1039) -> 
	#grow_data{
		goal_id = 1039
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1040) -> 
	#grow_data{
		goal_id = 1040
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1041) -> 
	#grow_data{
		goal_id = 1041
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(1042) -> 
	#grow_data{
		goal_id = 1042
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1043) -> 
	#grow_data{
		goal_id = 1043
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1044) -> 
	#grow_data{
		goal_id = 1044
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1045) -> 
	#grow_data{
		goal_id = 1045
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1046) -> 
	#grow_data{
		goal_id = 1046
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1047) -> 
	#grow_data{
		goal_id = 1047
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1048) -> 
	#grow_data{
		goal_id = 1048
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1049) -> 
	#grow_data{
		goal_id = 1049
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9921) -> 
	#grow_data{
		goal_id = 9921
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1051) -> 
	#grow_data{
		goal_id = 1051
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(1052) -> 
	#grow_data{
		goal_id = 1052
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1053) -> 
	#grow_data{
		goal_id = 1053
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1054) -> 
	#grow_data{
		goal_id = 1054
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1055) -> 
	#grow_data{
		goal_id = 1055
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1056) -> 
	#grow_data{
		goal_id = 1056
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1057) -> 
	#grow_data{
		goal_id = 1057
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1058) -> 
	#grow_data{
		goal_id = 1058
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(1059) -> 
	#grow_data{
		goal_id = 1059
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1111) -> 
	#grow_data{
		goal_id = 1111
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1112) -> 
	#grow_data{
		goal_id = 1112
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1113) -> 
	#grow_data{
		goal_id = 1113
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1114) -> 
	#grow_data{
		goal_id = 1114
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1115) -> 
	#grow_data{
		goal_id = 1115
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1116) -> 
	#grow_data{
		goal_id = 1116
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(1117) -> 
	#grow_data{
		goal_id = 1117
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1118) -> 
	#grow_data{
		goal_id = 1118
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1119) -> 
	#grow_data{
		goal_id = 1119
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9922) -> 
	#grow_data{
		goal_id = 9922
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1121) -> 
	#grow_data{
		goal_id = 1121
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1122) -> 
	#grow_data{
		goal_id = 1122
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1123) -> 
	#grow_data{
		goal_id = 1123
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1124) -> 
	#grow_data{
		goal_id = 1124
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1125) -> 
	#grow_data{
		goal_id = 1125
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1126) -> 
	#grow_data{
		goal_id = 1126
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1127) -> 
	#grow_data{
		goal_id = 1127
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1128) -> 
	#grow_data{
		goal_id = 1128
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1129) -> 
	#grow_data{
		goal_id = 1129
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1130) -> 
	#grow_data{
		goal_id = 1130
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1131) -> 
	#grow_data{
		goal_id = 1131
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1132) -> 
	#grow_data{
		goal_id = 1132
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9923) -> 
	#grow_data{
		goal_id = 9923
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1134) -> 
	#grow_data{
		goal_id = 1134
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1135) -> 
	#grow_data{
		goal_id = 1135
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1136) -> 
	#grow_data{
		goal_id = 1136
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1137) -> 
	#grow_data{
		goal_id = 1137
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1138) -> 
	#grow_data{
		goal_id = 1138
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1139) -> 
	#grow_data{
		goal_id = 1139
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1140) -> 
	#grow_data{
		goal_id = 1140
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1141) -> 
	#grow_data{
		goal_id = 1141
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1142) -> 
	#grow_data{
		goal_id = 1142
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1143) -> 
	#grow_data{
		goal_id = 1143
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1144) -> 
	#grow_data{
		goal_id = 1144
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9924) -> 
	#grow_data{
		goal_id = 9924
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1146) -> 
	#grow_data{
		goal_id = 1146
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1147) -> 
	#grow_data{
		goal_id = 1147
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1148) -> 
	#grow_data{
		goal_id = 1148
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1149) -> 
	#grow_data{
		goal_id = 1149
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1150) -> 
	#grow_data{
		goal_id = 1150
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1151) -> 
	#grow_data{
		goal_id = 1151
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1152) -> 
	#grow_data{
		goal_id = 1152
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(1211) -> 
	#grow_data{
		goal_id = 1211
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1212) -> 
	#grow_data{
		goal_id = 1212
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1213) -> 
	#grow_data{
		goal_id = 1213
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1214) -> 
	#grow_data{
		goal_id = 1214
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1215) -> 
	#grow_data{
		goal_id = 1215
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1216) -> 
	#grow_data{
		goal_id = 1216
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(1217) -> 
	#grow_data{
		goal_id = 1217
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(1218) -> 
	#grow_data{
		goal_id = 1218
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1219) -> 
	#grow_data{
		goal_id = 1219
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1220) -> 
	#grow_data{
		goal_id = 1220
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(1221) -> 
	#grow_data{
		goal_id = 1221
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9925) -> 
	#grow_data{
		goal_id = 9925
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1223) -> 
	#grow_data{
		goal_id = 1223
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1224) -> 
	#grow_data{
		goal_id = 1224
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1225) -> 
	#grow_data{
		goal_id = 1225
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1226) -> 
	#grow_data{
		goal_id = 1226
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1227) -> 
	#grow_data{
		goal_id = 1227
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1228) -> 
	#grow_data{
		goal_id = 1228
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1229) -> 
	#grow_data{
		goal_id = 1229
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1230) -> 
	#grow_data{
		goal_id = 1230
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(1231) -> 
	#grow_data{
		goal_id = 1231
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1232) -> 
	#grow_data{
		goal_id = 1232
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1233) -> 
	#grow_data{
		goal_id = 1233
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1234) -> 
	#grow_data{
		goal_id = 1234
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1235) -> 
	#grow_data{
		goal_id = 1235
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9926) -> 
	#grow_data{
		goal_id = 9926
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1237) -> 
	#grow_data{
		goal_id = 1237
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(1238) -> 
	#grow_data{
		goal_id = 1238
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1239) -> 
	#grow_data{
		goal_id = 1239
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1240) -> 
	#grow_data{
		goal_id = 1240
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1241) -> 
	#grow_data{
		goal_id = 1241
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	};
get_quest(1242) -> 
	#grow_data{
		goal_id = 1242
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1243) -> 
	#grow_data{
		goal_id = 1243
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1244) -> 
	#grow_data{
		goal_id = 1244
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1245) -> 
	#grow_data{
		goal_id = 1245
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1246) -> 
	#grow_data{
		goal_id = 1246
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1247) -> 
	#grow_data{
		goal_id = 1247
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1248) -> 
	#grow_data{
		goal_id = 1248
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1249) -> 
	#grow_data{
		goal_id = 1249
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	};
get_quest(9927) -> 
	#grow_data{
		goal_id = 9927
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1251) -> 
	#grow_data{
		goal_id = 1251
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	};
get_quest(1252) -> 
	#grow_data{
		goal_id = 1252
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1253) -> 
	#grow_data{
		goal_id = 1253
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1254) -> 
	#grow_data{
		goal_id = 1254
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1255) -> 
	#grow_data{
		goal_id = 1255
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1256) -> 
	#grow_data{
		goal_id = 1256
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1257) -> 
	#grow_data{
		goal_id = 1257
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1258) -> 
	#grow_data{
		goal_id = 1258
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(1259) -> 
	#grow_data{
		goal_id = 1259
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1311) -> 
	#grow_data{
		goal_id = 1311
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1312) -> 
	#grow_data{
		goal_id = 1312
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1313) -> 
	#grow_data{
		goal_id = 1313
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1314) -> 
	#grow_data{
		goal_id = 1314
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1315) -> 
	#grow_data{
		goal_id = 1315
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1316) -> 
	#grow_data{
		goal_id = 1316
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	};
get_quest(1317) -> 
	#grow_data{
		goal_id = 1317
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1318) -> 
	#grow_data{
		goal_id = 1318
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1319) -> 
	#grow_data{
		goal_id = 1319
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9928) -> 
	#grow_data{
		goal_id = 9928
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1321) -> 
	#grow_data{
		goal_id = 1321
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1322) -> 
	#grow_data{
		goal_id = 1322
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1323) -> 
	#grow_data{
		goal_id = 1323
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1324) -> 
	#grow_data{
		goal_id = 1324
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1325) -> 
	#grow_data{
		goal_id = 1325
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1326) -> 
	#grow_data{
		goal_id = 1326
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1327) -> 
	#grow_data{
		goal_id = 1327
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1328) -> 
	#grow_data{
		goal_id = 1328
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1329) -> 
	#grow_data{
		goal_id = 1329
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1330) -> 
	#grow_data{
		goal_id = 1330
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1331) -> 
	#grow_data{
		goal_id = 1331
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1332) -> 
	#grow_data{
		goal_id = 1332
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9929) -> 
	#grow_data{
		goal_id = 9929
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1334) -> 
	#grow_data{
		goal_id = 1334
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1335) -> 
	#grow_data{
		goal_id = 1335
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1336) -> 
	#grow_data{
		goal_id = 1336
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	};
get_quest(1337) -> 
	#grow_data{
		goal_id = 1337
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1338) -> 
	#grow_data{
		goal_id = 1338
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	};
get_quest(1339) -> 
	#grow_data{
		goal_id = 1339
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	};
get_quest(1340) -> 
	#grow_data{
		goal_id = 1340
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	};
get_quest(1341) -> 
	#grow_data{
		goal_id = 1341
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1342) -> 
	#grow_data{
		goal_id = 1342
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	};
get_quest(1343) -> 
	#grow_data{
		goal_id = 1343
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	};
get_quest(1344) -> 
	#grow_data{
		goal_id = 1344
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	};
get_quest(9930) -> 
	#grow_data{
		goal_id = 9930
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	};
get_quest(1346) -> 
	#grow_data{
		goal_id = 1346
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	};
get_quest(1347) -> 
	#grow_data{
		goal_id = 1347
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	};
get_quest(1348) -> 
	#grow_data{
		goal_id = 1348
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	};
get_quest(1349) -> 
	#grow_data{
		goal_id = 1349
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	};
get_quest(1350) -> 
	#grow_data{
		goal_id = 1350
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	};
get_quest(1351) -> 
	#grow_data{
		goal_id = 1351
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	};
get_quest(1352) -> 
	#grow_data{
		goal_id = 1352
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	};
get_quest(_)->undefined.

get_quest2(2001) -> 
	#grow_data{
		goal_id = 2001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(2002) -> 
	#grow_data{
		goal_id = 2002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(2003) -> 
	#grow_data{
		goal_id = 2003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(2004) -> 
	#grow_data{
		goal_id = 2004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(2005) -> 
	#grow_data{
		goal_id = 2005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(2006) -> 
	#grow_data{
		goal_id = 2006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(2007) -> 
	#grow_data{
		goal_id = 2007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(3001) -> 
	#grow_data{
		goal_id = 3001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(3002) -> 
	#grow_data{
		goal_id = 3002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(3003) -> 
	#grow_data{
		goal_id = 3003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(3004) -> 
	#grow_data{
		goal_id = 3004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(3005) -> 
	#grow_data{
		goal_id = 3005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(3006) -> 
	#grow_data{
		goal_id = 3006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(3007) -> 
	#grow_data{
		goal_id = 3007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(5001) -> 
	#grow_data{
		goal_id = 5001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(5002) -> 
	#grow_data{
		goal_id = 5002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(5003) -> 
	#grow_data{
		goal_id = 5003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(5004) -> 
	#grow_data{
		goal_id = 5004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(5005) -> 
	#grow_data{
		goal_id = 5005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(5006) -> 
	#grow_data{
		goal_id = 5006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(5007) -> 
	#grow_data{
		goal_id = 5007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(6001) -> 
	#grow_data{
		goal_id = 6001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(6002) -> 
	#grow_data{
		goal_id = 6002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(6003) -> 
	#grow_data{
		goal_id = 6003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(6004) -> 
	#grow_data{
		goal_id = 6004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(6005) -> 
	#grow_data{
		goal_id = 6005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(6006) -> 
	#grow_data{
		goal_id = 6006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(6007) -> 
	#grow_data{
		goal_id = 6007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(8001) -> 
	#grow_data{
		goal_id = 8001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(8002) -> 
	#grow_data{
		goal_id = 8002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(8003) -> 
	#grow_data{
		goal_id = 8003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(8004) -> 
	#grow_data{
		goal_id = 8004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(8005) -> 
	#grow_data{
		goal_id = 8005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(8006) -> 
	#grow_data{
		goal_id = 8006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(8007) -> 
	#grow_data{
		goal_id = 8007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(9001) -> 
	#grow_data{
		goal_id = 9001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(9002) -> 
	#grow_data{
		goal_id = 9002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(9003) -> 
	#grow_data{
		goal_id = 9003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(9004) -> 
	#grow_data{
		goal_id = 9004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(9005) -> 
	#grow_data{
		goal_id = 9005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(9006) -> 
	#grow_data{
		goal_id = 9006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(9007) -> 
	#grow_data{
		goal_id = 9007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(10001) -> 
	#grow_data{
		goal_id = 10001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(10002) -> 
	#grow_data{
		goal_id = 10002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(10003) -> 
	#grow_data{
		goal_id = 10003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(10004) -> 
	#grow_data{
		goal_id = 10004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(10005) -> 
	#grow_data{
		goal_id = 10005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(10006) -> 
	#grow_data{
		goal_id = 10006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(10007) -> 
	#grow_data{
		goal_id = 10007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(11001) -> 
	#grow_data{
		goal_id = 11001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(11002) -> 
	#grow_data{
		goal_id = 11002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(11003) -> 
	#grow_data{
		goal_id = 11003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(11004) -> 
	#grow_data{
		goal_id = 11004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(11005) -> 
	#grow_data{
		goal_id = 11005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(11006) -> 
	#grow_data{
		goal_id = 11006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(11007) -> 
	#grow_data{
		goal_id = 11007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(12001) -> 
	#grow_data{
		goal_id = 12001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(12002) -> 
	#grow_data{
		goal_id = 12002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(12003) -> 
	#grow_data{
		goal_id = 12003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(12004) -> 
	#grow_data{
		goal_id = 12004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(12005) -> 
	#grow_data{
		goal_id = 12005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(12006) -> 
	#grow_data{
		goal_id = 12006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(12007) -> 
	#grow_data{
		goal_id = 12007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(13001) -> 
	#grow_data{
		goal_id = 13001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	};
get_quest2(13002) -> 
	#grow_data{
		goal_id = 13002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	};
get_quest2(13003) -> 
	#grow_data{
		goal_id = 13003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	};
get_quest2(13004) -> 
	#grow_data{
		goal_id = 13004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	};
get_quest2(13005) -> 
	#grow_data{
		goal_id = 13005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	};
get_quest2(13006) -> 
	#grow_data{
		goal_id = 13006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	};
get_quest2(13007) -> 
	#grow_data{
		goal_id = 13007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	};
get_quest2(_Info)-> ?ERR("get_quest2_data_not_exist===>~w", [_Info]), undefined.

quest_list({13, 7}) ->   [	#grow_data{
		goal_id = 1347
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1348
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1349
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1350
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1351
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1352
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}];
quest_list({13, 6}) ->   [	#grow_data{
		goal_id = 1341
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1342
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1343
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1344
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9930
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1346
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({13, 5}) ->   [	#grow_data{
		goal_id = 1335
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1336
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1337
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1338
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1339
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1340
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({13, 4}) ->   [	#grow_data{
		goal_id = 1329
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1330
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1331
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1332
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9929
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1334
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({13, 3}) ->   [	#grow_data{
		goal_id = 1323
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1324
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1325
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1326
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1327
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1328
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({13, 2}) ->   [	#grow_data{
		goal_id = 1317
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1318
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1319
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9928
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1321
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1322
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({13, 1}) ->   [	#grow_data{
		goal_id = 1311
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1312
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1313
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1314
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1315
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1316
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({12, 7}) ->   [	#grow_data{
		goal_id = 1253
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1254
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1255
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1256
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1257
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1258
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1259
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({12, 6}) ->   [	#grow_data{
		goal_id = 1246
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1247
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1248
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1249
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9927
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1251
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1252
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({12, 5}) ->   [	#grow_data{
		goal_id = 1239
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1240
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1241
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1242
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1243
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1244
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1245
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({12, 4}) ->   [	#grow_data{
		goal_id = 1232
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1233
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1234
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1235
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9926
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1237
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1238
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({12, 3}) ->   [	#grow_data{
		goal_id = 1225
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1226
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1227
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1228
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1229
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1230
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1231
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({12, 2}) ->   [	#grow_data{
		goal_id = 1218
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1219
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1220
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1221
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9925
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1223
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1224
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({12, 1}) ->   [	#grow_data{
		goal_id = 1211
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1212
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1213
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1214
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1215
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1216
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1217
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({11, 7}) ->   [	#grow_data{
		goal_id = 1147
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1148
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1149
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1150
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1151
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1152
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}];
quest_list({11, 6}) ->   [	#grow_data{
		goal_id = 1141
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1142
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1143
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1144
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9924
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1146
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({11, 5}) ->   [	#grow_data{
		goal_id = 1135
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1136
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1137
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1138
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1139
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1140
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({11, 4}) ->   [	#grow_data{
		goal_id = 1129
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1130
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1131
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1132
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9923
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1134
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({11, 3}) ->   [	#grow_data{
		goal_id = 1123
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1124
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1125
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1126
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1127
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1128
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({11, 2}) ->   [	#grow_data{
		goal_id = 1117
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1118
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1119
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9922
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1121
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1122
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({11, 1}) ->   [	#grow_data{
		goal_id = 1111
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1112
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1113
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1114
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1115
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1116
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({10, 7}) ->   [	#grow_data{
		goal_id = 1053
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1054
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1055
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1056
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1057
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1058
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1059
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({10, 6}) ->   [	#grow_data{
		goal_id = 1046
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1047
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1048
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1049
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9921
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1051
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1052
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({10, 5}) ->   [	#grow_data{
		goal_id = 1039
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1040
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1041
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1042
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1043
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1044
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1045
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({10, 4}) ->   [	#grow_data{
		goal_id = 1032
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1033
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1034
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1035
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9920
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1037
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1038
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({10, 3}) ->   [	#grow_data{
		goal_id = 1025
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1026
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 1027
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1028
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1029
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1030
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1031
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({10, 2}) ->   [	#grow_data{
		goal_id = 1018
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1019
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1020
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1021
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9919
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 1023
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 1024
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({10, 1}) ->   [	#grow_data{
		goal_id = 1011
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1012
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 1013
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 1014
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 1015
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1016
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 1017
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({9, 7}) ->   [	#grow_data{
		goal_id = 947
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 948
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 949
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 950
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 951
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 952
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}];
quest_list({9, 6}) ->   [	#grow_data{
		goal_id = 941
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 942
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 943
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 944
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9918
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 946
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({9, 5}) ->   [	#grow_data{
		goal_id = 935
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 936
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 937
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 938
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 939
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 940
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({9, 4}) ->   [	#grow_data{
		goal_id = 929
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 930
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 931
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 932
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9917
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 934
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({9, 3}) ->   [	#grow_data{
		goal_id = 923
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 924
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 925
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 926
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 927
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 928
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({9, 2}) ->   [	#grow_data{
		goal_id = 917
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 918
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 919
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9916
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 921
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 922
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({9, 1}) ->   [	#grow_data{
		goal_id = 911
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 912
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 913
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 3, param = [4]}]
	}, 	#grow_data{
		goal_id = 914
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 915
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 916
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({8, 7}) ->   [	#grow_data{
		goal_id = 871
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 872
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 873
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [4]}]
	}, 	#grow_data{
		goal_id = 874
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 875
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 876
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 877
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({8, 6}) ->   [	#grow_data{
		goal_id = 861
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 862
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 863
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 864
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9915
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 866
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 867
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({8, 5}) ->   [	#grow_data{
		goal_id = 851
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 852
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 853
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 854
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 855
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 856
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 857
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({8, 4}) ->   [	#grow_data{
		goal_id = 841
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 842
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 843
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [4]}]
	}, 	#grow_data{
		goal_id = 844
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9914
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 846
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 847
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({8, 3}) ->   [	#grow_data{
		goal_id = 831
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 832
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 833
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 834
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 835
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 836
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 837
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,6}]}]
	}];
quest_list({8, 2}) ->   [	#grow_data{
		goal_id = 821
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 822
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 823
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 824
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 9913
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 826
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 827
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 5, param = []}]
	}];
quest_list({8, 1}) ->   [	#grow_data{
		goal_id = 811
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 812
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 813
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [4]}]
	}, 	#grow_data{
		goal_id = 814
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 815
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 816
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 817
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({6, 7}) ->   [	#grow_data{
		goal_id = 671
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 672
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 673
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 674
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 675
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 676
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}];
quest_list({6, 6}) ->   [	#grow_data{
		goal_id = 661
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 662
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 663
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 664
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9912
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 666
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({6, 5}) ->   [	#grow_data{
		goal_id = 651
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 652
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 653
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 654
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 655
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 656
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({6, 4}) ->   [	#grow_data{
		goal_id = 641
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 642
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 643
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 644
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9911
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 646
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({6, 3}) ->   [	#grow_data{
		goal_id = 631
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 632
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 633
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 634
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 635
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 636
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({6, 2}) ->   [	#grow_data{
		goal_id = 621
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 622
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 623
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9910
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 625
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 626
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({6, 1}) ->   [	#grow_data{
		goal_id = 611
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 612
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 613
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 614
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 615
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 616
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({5, 7}) ->   [	#grow_data{
		goal_id = 571
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 572
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 573
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 574
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 575
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 576
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 577
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({5, 6}) ->   [	#grow_data{
		goal_id = 561
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 562
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 563
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 564
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9909
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 566
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 567
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({5, 5}) ->   [	#grow_data{
		goal_id = 551
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 552
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 553
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 554
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 555
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 556
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 557
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({5, 4}) ->   [	#grow_data{
		goal_id = 541
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 542
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 543
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 544
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9908
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 546
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 547
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({5, 3}) ->   [	#grow_data{
		goal_id = 531
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 532
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 533
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 534
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 535
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 536
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 537
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({5, 2}) ->   [	#grow_data{
		goal_id = 521
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 522
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 523
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 524
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9907
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 526
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 527
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({5, 1}) ->   [	#grow_data{
		goal_id = 511
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 512
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 513
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 514
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 515
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 516
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 517
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({3, 7}) ->   [	#grow_data{
		goal_id = 371
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 372
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 373
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 374
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 375
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 376
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}];
quest_list({3, 6}) ->   [	#grow_data{
		goal_id = 361
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 362
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 363
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 364
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9906
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 366
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({3, 5}) ->   [	#grow_data{
		goal_id = 351
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 352
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 353
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 354
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 355
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 356
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({3, 4}) ->   [	#grow_data{
		goal_id = 341
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 342
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 343
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 344
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9905
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 346
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({3, 3}) ->   [	#grow_data{
		goal_id = 331
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 332
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 333
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 334
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 335
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 336
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({3, 2}) ->   [	#grow_data{
		goal_id = 321
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 322
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 323
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9904
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 325
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 326
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({3, 1}) ->   [	#grow_data{
		goal_id = 311
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 312
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 313
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 314
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 315
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 316
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list({2, 7}) ->   [	#grow_data{
		goal_id = 271
		,day = 7
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 272
		,day = 7
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 273
		,day = 7
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 274
		,day = 7
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 275
		,day = 7
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 276
		,day = 7
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 277
		,day = 7
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({2, 6}) ->   [	#grow_data{
		goal_id = 261
		,day = 6
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 262
		,day = 6
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 263
		,day = 6
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 264
		,day = 6
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9903
		,day = 6
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 266
		,day = 6
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 267
		,day = 6
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({2, 5}) ->   [	#grow_data{
		goal_id = 251
		,day = 5
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 252
		,day = 5
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 253
		,day = 5
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 254
		,day = 5
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 255
		,day = 5
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 256
		,day = 5
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 257
		,day = 5
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({2, 4}) ->   [	#grow_data{
		goal_id = 241
		,day = 4
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 242
		,day = 4
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 243
		,day = 4
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 244
		,day = 4
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9902
		,day = 4
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 246
		,day = 4
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 247
		,day = 4
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 5, param = []}]
	}];
quest_list({2, 3}) ->   [	#grow_data{
		goal_id = 231
		,day = 3
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 232
		,day = 3
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 8, param = []}]
	}, 	#grow_data{
		goal_id = 233
		,day = 3
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 10, param = []}]
	}, 	#grow_data{
		goal_id = 234
		,day = 3
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 235
		,day = 3
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 236
		,day = 3
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 237
		,day = 3
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 1, param = [{bind_star,5}]}]
	}];
quest_list({2, 2}) ->   [	#grow_data{
		goal_id = 221
		,day = 2
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 222
		,day = 2
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 223
		,day = 2
		,progress = [#quest_progress{label = evt_friend_present, target = 14, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 224
		,day = 2
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 9901
		,day = 2
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#grow_data{
		goal_id = 226
		,day = 2
		,progress = [#quest_progress{label = evt_artifact_compose_quality, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 227
		,day = 2
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 3, param = []}]
	}];
quest_list({2, 1}) ->   [	#grow_data{
		goal_id = 211
		,day = 1
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 212
		,day = 1
		,progress = [#quest_progress{label = evt_arena_fight, target = 0, target_val = 5, param = []}]
	}, 	#grow_data{
		goal_id = 213
		,day = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [3]}]
	}, 	#grow_data{
		goal_id = 214
		,day = 1
		,progress = [#quest_progress{label = evt_guild_donate, target = 0, target_val = 1, param = []}]
	}, 	#grow_data{
		goal_id = 215
		,day = 1
		,progress = [#quest_progress{label = evt_dungeon_fast_combat, target = 0, target_val = 4, param = []}]
	}, 	#grow_data{
		goal_id = 216
		,day = 1
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 3, param = []}]
	}, 	#grow_data{
		goal_id = 217
		,day = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 1, param = []}]
	}];
quest_list(_)->[].

quest_list2(13) ->   [	#grow_data{
		goal_id = 13001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 13002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 13003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 13004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 13005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 13006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 13007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(12) ->   [	#grow_data{
		goal_id = 12001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 12002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 12003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 12004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 12005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 12006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 12007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(11) ->   [	#grow_data{
		goal_id = 11001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 11002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 11003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 11004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 11005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 11006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 11007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(10) ->   [	#grow_data{
		goal_id = 10001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 10002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 10003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 10004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 10005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 10006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 10007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(9) ->   [	#grow_data{
		goal_id = 9001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 9002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 9003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 9004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 9005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 9006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 9007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(8) ->   [	#grow_data{
		goal_id = 8001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 8002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 8003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 8004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 8005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 8006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 8007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(6) ->   [	#grow_data{
		goal_id = 6001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 6002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 6003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 6004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 6005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 6006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 6007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(5) ->   [	#grow_data{
		goal_id = 5001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 5002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 5003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 5004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 5005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 5006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 5007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(3) ->   [	#grow_data{
		goal_id = 3001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 3002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 3003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 3004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 3005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 3006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 3007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(2) ->   [	#grow_data{
		goal_id = 2001
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 100, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 2002
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 200, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 2003
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 500, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 2004
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 1000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 2005
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 2000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 2006
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 3000, param = [rmb]}]
	}, 	#grow_data{
		goal_id = 2007
		,progress = [#quest_progress{label = evt_pay, target = 0, target_val = 5000, param = [rmb]}]
	}];
quest_list2(_)->[].

get_exp_item(2) -> 80212;
get_exp_item(3) -> 80214;
get_exp_item(5) -> 80213;
get_exp_item(6) -> 80215;
get_exp_item(8) -> 80216;
get_exp_item(9) -> 80217;
get_exp_item(10) -> 80218;
get_exp_item(11) -> 80219;
get_exp_item(12) -> 80220;
get_exp_item(13) -> 80222;
get_exp_item(_)->undefined.

get_max()->13.

period_list()->[2, 3, 5, 6, 8, 9, 10, 11, 12, 13].

get_lev({13, Exp}) when Exp >= 350 -> 7;
get_lev({13, Exp}) when Exp >= 300 -> 6;
get_lev({13, Exp}) when Exp >= 250 -> 5;
get_lev({13, Exp}) when Exp >= 200 -> 4;
get_lev({13, Exp}) when Exp >= 150 -> 3;
get_lev({13, Exp}) when Exp >= 100 -> 2;
get_lev({13, Exp}) when Exp >= 50 -> 1;
get_lev({12, Exp}) when Exp >= 450 -> 8;
get_lev({12, Exp}) when Exp >= 390 -> 7;
get_lev({12, Exp}) when Exp >= 330 -> 6;
get_lev({12, Exp}) when Exp >= 270 -> 5;
get_lev({12, Exp}) when Exp >= 200 -> 4;
get_lev({12, Exp}) when Exp >= 140 -> 3;
get_lev({12, Exp}) when Exp >= 70 -> 2;
get_lev({12, Exp}) when Exp >= 0 -> 1;
get_lev({11, Exp}) when Exp >= 350 -> 7;
get_lev({11, Exp}) when Exp >= 300 -> 6;
get_lev({11, Exp}) when Exp >= 250 -> 5;
get_lev({11, Exp}) when Exp >= 200 -> 4;
get_lev({11, Exp}) when Exp >= 150 -> 3;
get_lev({11, Exp}) when Exp >= 100 -> 2;
get_lev({11, Exp}) when Exp >= 50 -> 1;
get_lev({10, Exp}) when Exp >= 450 -> 8;
get_lev({10, Exp}) when Exp >= 390 -> 7;
get_lev({10, Exp}) when Exp >= 330 -> 6;
get_lev({10, Exp}) when Exp >= 270 -> 5;
get_lev({10, Exp}) when Exp >= 200 -> 4;
get_lev({10, Exp}) when Exp >= 140 -> 3;
get_lev({10, Exp}) when Exp >= 70 -> 2;
get_lev({10, Exp}) when Exp >= 0 -> 1;
get_lev({9, Exp}) when Exp >= 350 -> 7;
get_lev({9, Exp}) when Exp >= 300 -> 6;
get_lev({9, Exp}) when Exp >= 250 -> 5;
get_lev({9, Exp}) when Exp >= 200 -> 4;
get_lev({9, Exp}) when Exp >= 150 -> 3;
get_lev({9, Exp}) when Exp >= 100 -> 2;
get_lev({9, Exp}) when Exp >= 50 -> 1;
get_lev({8, Exp}) when Exp >= 450 -> 8;
get_lev({8, Exp}) when Exp >= 390 -> 7;
get_lev({8, Exp}) when Exp >= 330 -> 6;
get_lev({8, Exp}) when Exp >= 270 -> 5;
get_lev({8, Exp}) when Exp >= 200 -> 4;
get_lev({8, Exp}) when Exp >= 140 -> 3;
get_lev({8, Exp}) when Exp >= 70 -> 2;
get_lev({8, Exp}) when Exp >= 0 -> 1;
get_lev({6, Exp}) when Exp >= 350 -> 7;
get_lev({6, Exp}) when Exp >= 300 -> 6;
get_lev({6, Exp}) when Exp >= 250 -> 5;
get_lev({6, Exp}) when Exp >= 200 -> 4;
get_lev({6, Exp}) when Exp >= 150 -> 3;
get_lev({6, Exp}) when Exp >= 100 -> 2;
get_lev({6, Exp}) when Exp >= 50 -> 1;
get_lev({5, Exp}) when Exp >= 450 -> 8;
get_lev({5, Exp}) when Exp >= 390 -> 7;
get_lev({5, Exp}) when Exp >= 330 -> 6;
get_lev({5, Exp}) when Exp >= 270 -> 5;
get_lev({5, Exp}) when Exp >= 200 -> 4;
get_lev({5, Exp}) when Exp >= 140 -> 3;
get_lev({5, Exp}) when Exp >= 70 -> 2;
get_lev({5, Exp}) when Exp >= 0 -> 1;
get_lev({3, Exp}) when Exp >= 350 -> 7;
get_lev({3, Exp}) when Exp >= 300 -> 6;
get_lev({3, Exp}) when Exp >= 250 -> 5;
get_lev({3, Exp}) when Exp >= 200 -> 4;
get_lev({3, Exp}) when Exp >= 150 -> 3;
get_lev({3, Exp}) when Exp >= 100 -> 2;
get_lev({3, Exp}) when Exp >= 50 -> 1;
get_lev({2, Exp}) when Exp >= 450 -> 8;
get_lev({2, Exp}) when Exp >= 390 -> 7;
get_lev({2, Exp}) when Exp >= 330 -> 6;
get_lev({2, Exp}) when Exp >= 270 -> 5;
get_lev({2, Exp}) when Exp >= 200 -> 4;
get_lev({2, Exp}) when Exp >= 140 -> 3;
get_lev({2, Exp}) when Exp >= 70 -> 2;
get_lev({2, Exp}) when Exp >= 0 -> 1;
get_lev(_)->undefined.

get_lev_reward({2, 1}) -> [{10403,1},{37001,5}];
get_lev_reward({2, 2}) -> [{10403,2},{37001,5}];
get_lev_reward({2, 3}) -> [{38080,1},{37001,5}];
get_lev_reward({2, 4}) -> [{38081,1},{37001,5}];
get_lev_reward({2, 5}) -> [{37002,1},{37001,5}];
get_lev_reward({2, 6}) -> [{3,2000},{37001,5}];
get_lev_reward({2, 7}) -> [{14001,1},{37001,5}];
get_lev_reward({2, 8}) -> [{24908,50},{37001,5}];
get_lev_reward({3, 1}) -> [{10403,1},{10450,200}];
get_lev_reward({3, 2}) -> [{10403,2},{10450,200}];
get_lev_reward({3, 3}) -> [{37002,1},{10450,200}];
get_lev_reward({3, 4}) -> [{38091,1},{10450,200}];
get_lev_reward({3, 5}) -> [{3,2000},{10450,200}];
get_lev_reward({3, 6}) -> [{14001,1},{10450,200}];
get_lev_reward({3, 7}) -> [{26902,50},{10450,200}];
get_lev_reward({5, 1}) -> [{10403,1},{72001,10}];
get_lev_reward({5, 2}) -> [{10403,2},{72001,10}];
get_lev_reward({5, 3}) -> [{38081,1},{72001,10}];
get_lev_reward({5, 4}) -> [{38091,1},{72001,10}];
get_lev_reward({5, 5}) -> [{37002,1},{72001,10}];
get_lev_reward({5, 6}) -> [{3,2000},{72001,10}];
get_lev_reward({5, 7}) -> [{14001,1},{72001,10}];
get_lev_reward({5, 8}) -> [{24903,50},{72001,10}];
get_lev_reward({6, 1}) -> [{10403,1},{10450,200}];
get_lev_reward({6, 2}) -> [{10403,2},{10450,200}];
get_lev_reward({6, 3}) -> [{37002,1},{10450,200}];
get_lev_reward({6, 4}) -> [{38091,1},{10450,200}];
get_lev_reward({6, 5}) -> [{3,2000},{10450,200}];
get_lev_reward({6, 6}) -> [{14001,1},{10450,200}];
get_lev_reward({6, 7}) -> [{25902,50},{10450,200}];
get_lev_reward({8, 1}) -> [{10403,1},{37001,5}];
get_lev_reward({8, 2}) -> [{10403,2},{37001,5}];
get_lev_reward({8, 3}) -> [{38080,1},{37001,5}];
get_lev_reward({8, 4}) -> [{38081,1},{37001,5}];
get_lev_reward({8, 5}) -> [{37002,1},{37001,5}];
get_lev_reward({8, 6}) -> [{3,2000},{37001,5}];
get_lev_reward({8, 7}) -> [{14001,1},{37001,5}];
get_lev_reward({8, 8}) -> [{26905,50},{37001,5}];
get_lev_reward({9, 1}) -> [{10403,1},{10450,200}];
get_lev_reward({9, 2}) -> [{10403,2},{10450,200}];
get_lev_reward({9, 3}) -> [{37002,1},{10450,200}];
get_lev_reward({9, 4}) -> [{38091,1},{10450,200}];
get_lev_reward({9, 5}) -> [{3,2000},{10450,200}];
get_lev_reward({9, 6}) -> [{14001,1},{10450,200}];
get_lev_reward({9, 7}) -> [{24905,50},{10450,200}];
get_lev_reward({10, 1}) -> [{10403,1},{72001,10}];
get_lev_reward({10, 2}) -> [{10403,2},{72001,10}];
get_lev_reward({10, 3}) -> [{38081,1},{72001,10}];
get_lev_reward({10, 4}) -> [{38091,1},{72001,10}];
get_lev_reward({10, 5}) -> [{37002,1},{72001,10}];
get_lev_reward({10, 6}) -> [{3,2000},{72001,10}];
get_lev_reward({10, 7}) -> [{14001,1},{72001,10}];
get_lev_reward({10, 8}) -> [{25905,50},{72001,10}];
get_lev_reward({11, 1}) -> [{10403,1},{10450,200}];
get_lev_reward({11, 2}) -> [{10403,2},{10450,200}];
get_lev_reward({11, 3}) -> [{37002,1},{10450,200}];
get_lev_reward({11, 4}) -> [{38091,1},{10450,200}];
get_lev_reward({11, 5}) -> [{3,2000},{10450,200}];
get_lev_reward({11, 6}) -> [{14001,1},{10450,200}];
get_lev_reward({11, 7}) -> [{26904,50},{10450,200}];
get_lev_reward({12, 1}) -> [{10403,1},{72001,10}];
get_lev_reward({12, 2}) -> [{10403,2},{72001,10}];
get_lev_reward({12, 3}) -> [{38081,1},{72001,10}];
get_lev_reward({12, 4}) -> [{38091,1},{72001,10}];
get_lev_reward({12, 5}) -> [{37002,1},{72001,10}];
get_lev_reward({12, 6}) -> [{3,2000},{72001,10}];
get_lev_reward({12, 7}) -> [{14001,1},{72001,10}];
get_lev_reward({12, 8}) -> [{24907,50},{72001,10}];
get_lev_reward({13, 1}) -> [{10403,1},{10450,200}];
get_lev_reward({13, 2}) -> [{10403,2},{10450,200}];
get_lev_reward({13, 3}) -> [{37002,1},{10450,200}];
get_lev_reward({13, 4}) -> [{38091,1},{10450,200}];
get_lev_reward({13, 5}) -> [{3,2000},{10450,200}];
get_lev_reward({13, 6}) -> [{14001,1},{10450,200}];
get_lev_reward({13, 7}) -> [{24908,50},{10450,200}];
get_lev_reward(_)->[].

lev_reward_list(13) ->   [1, 2, 3, 4, 5, 6, 7];
lev_reward_list(12) ->   [1, 2, 3, 4, 5, 6, 7, 8];
lev_reward_list(11) ->   [1, 2, 3, 4, 5, 6, 7];
lev_reward_list(10) ->   [1, 2, 3, 4, 5, 6, 7, 8];
lev_reward_list(9) ->   [1, 2, 3, 4, 5, 6, 7];
lev_reward_list(8) ->   [1, 2, 3, 4, 5, 6, 7, 8];
lev_reward_list(6) ->   [1, 2, 3, 4, 5, 6, 7];
lev_reward_list(5) ->   [1, 2, 3, 4, 5, 6, 7, 8];
lev_reward_list(3) ->   [1, 2, 3, 4, 5, 6, 7];
lev_reward_list(2) ->   [1, 2, 3, 4, 5, 6, 7, 8];
lev_reward_list(_)->[].

get_icon(2) -> 602;
get_icon(3) -> 603;
get_icon(5) -> 602;
get_icon(6) -> 603;
get_icon(8) -> 602;
get_icon(9) -> 603;
get_icon(10) -> 602;
get_icon(11) -> 603;
get_icon(12) -> 602;
get_icon(13) -> 603;
get_icon(_Info)-> ?ERR("get_icon_data_not_exist===>~w", [_Info]), undefined.

item_period(80212) -> 2;
item_period(80214) -> 3;
item_period(80213) -> 5;
item_period(80215) -> 6;
item_period(80216) -> 8;
item_period(80217) -> 9;
item_period(80218) -> 10;
item_period(80219) -> 11;
item_period(80220) -> 12;
item_period(80222) -> 13;
item_period(_Info)-> ?ERR("item_period_data_not_exist===>~w", [_Info]), undefined.

period_name(2) -> ?T("冒险日记");
period_name(3) -> ?T("魔盒秘密");
period_name(5) -> ?T("冒险日记");
period_name(6) -> ?T("魔盒秘密");
period_name(8) -> ?T("冒险日记");
period_name(9) -> ?T("魔盒秘密");
period_name(10) -> ?T("冒险日记");
period_name(11) -> ?T("魔盒秘密");
period_name(12) -> ?T("冒险日记");
period_name(13) -> ?T("魔盒秘密");
period_name(_Info)-> ?ERR("period_name_data_not_exist===>~w", [_Info]), undefined.