%%----------------------------------------------------
%% 此文件由数据工具生成 charge_data.xml
%% 充值配置数据
%%----------------------------------------------------
-module(charge_data).
-export([
	list/0,
	list2/0,
	get_award/1,
	get_limit_charge/1,
	get/1,
	get_lose_gold/1,
	get_const/1,
	list_triple_rebate/0,
	get_triple_rebate/1,
	get_limit_triple/1,
	first_gift_list/0,
	first_gift_award/1,
	first_gift_list_id/0,
	get_first_gift_gold/1,
	day_first_gift_list/0,
	day_first_gift_award/1,
	get_need_exp/1,
	gte_first_gift_fid/1,
	day_first_gift_list2/0,
	day_first_gift_award2/1,
	get_need_exp2/1,
	gte_first_gift_fid2/1,
	day_first_gift_list4/0,
	day_first_gift_award4/1,
	get_need_exp4/1,
	gte_first_gift_fid4/1,
	day_first_gift_list_new/0,
	day_first_gift_award_new/1,
	get_need_exp_new/1,
	gte_first_gift_fid_new/1,
	day_gift/1,
	day_gift_open_id/1,
	day_gift_reward/1,
	get_vip_ext/1,
	day_charge_reward/1
]).
-include("common.hrl").
-include("charge.hrl").

list()->[3, 4, 5, 6, 7, 8, 20, 21, 31, 32, 33, 34, 101, 102, 103, 104, 201, 202, 203, 204, 205, 206, 207, 208, 209, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 401, 402, 403, 404, 405, 406, 407, 411, 412, 413, 414, 415, 416, 417, 501, 502, 503, 601, 602, 603, 604, 605, 606, 607, 608, 609, 700, 701, 702, 703, 704, 705, 706, 707, 708, 709, 710, 711, 715, 716, 717, 718, 719, 712, 713, 714, 721, 722, 725, 726, 727, 728, 801, 802, 803, 804, 805, 806, 807, 808, 901, 902, 903, 904, 907, 908, 909, 910, 911, 912, 1001, 1002, 1003, 1004, 1101, 1102, 1103, 1104, 1105, 1106, 1107, 1201, 1202, 1203, 1204, 1205, 1206, 1301, 1302, 1303, 1304, 1305, 1401, 1402, 1403, 1404, 1405, 1406, 1407, 1408, 1409, 1410, 1411, 1412, 1501, 1502, 1503, 1504, 1505, 1506, 1507, 1508, 1509, 1510, 1511, 1512, 1513, 1514, 1515, 1521, 1531, 1532, 1533, 1534, 1535, 1536, 1537, 1538, 1539, 1540, 1561, 1562, 1563, 1571, 1572, 1573, 1581, 1582, 1583, 1591, 1592, 1593, 1594, 1595, 1596, 1597, 1601, 1602, 1603, 1604, 1605, 1606, 1607, 1701, 1702, 1705, 1706, 1801, 1802, 1803, 1804, 1805, 1806, 8101, 8102, 8103, 8104, 8105, 8106, 8201, 8202, 8203, 8204, 8205, 8206, 8301, 8302, 8303, 8304, 8305, 8306, 8401, 8402, 8403, 8404, 8405, 8406, 8501, 8502, 8503, 8504, 8505, 8506, 8601, 8602, 8603, 8604, 8605, 8606, 8701, 8702, 8703, 8704, 8705, 8706, 8801, 8802, 8803, 8804, 8805, 8806].

list2()->[1, 2, 3, 4, 5, 6, 7, 8, 9, 10].

get_award(1) -> [{10007,100},{10102,200},{1,1000}];
get_award(2) -> [{44102,1},{10102,300},{1,2000}];
get_award(3) -> [{10030,5},{10151,1},{11,500},{1,3000}];
get_award(4) -> [{10420,1},{10102,500},{11,800},{1,5000}];
get_award(5) -> [{10430,5},{10151,2},{11,1000},{1,8000}];
get_award(6) -> [{10421,1},{10102,800},{11,1500},{1,10000}];
get_award(7) -> [{10431,5},{10152,1},{11,2000},{1,12000}];
get_award(8) -> [{30015,1},{10102,1000},{11,2500},{1,15000}];
get_award(9) -> [{44107,1},{10152,2},{11,3000},{1,18000}];
get_award(10) -> [{30019,1},{10102,2000},{11,4000},{1,20000}];
get_award(_Info)-> ?ERR("get_award_data_not_exist===>~w", [_Info]), undefined.

get_limit_charge(1) -> 200;
get_limit_charge(2) -> 1000;
get_limit_charge(3) -> 2000;
get_limit_charge(4) -> 5000;
get_limit_charge(5) -> 10000;
get_limit_charge(6) -> 15000;
get_limit_charge(7) -> 20000;
get_limit_charge(8) -> 30000;
get_limit_charge(9) -> 50000;
get_limit_charge(10) -> 100000;
get_limit_charge(_Info)-> ?ERR("get_limit_charge_data_not_exist===>~w", [_Info]), undefined.

get(3) -> 
	#charge_data{
		id = 3
		,name = ?T("普通充值6")
		,val = 6
		,gold = 60
		,first_add = 60
		,add = 0
		,vip_exp = 60
		,pic = 1
		,is_show = 1
		,type = 0
		,items = [{3,60}]
		,is_iosverify = 1
	};
get(4) -> 
	#charge_data{
		id = 4
		,name = ?T("普通充值30")
		,val = 30
		,gold = 300
		,first_add = 300
		,add = 58
		,vip_exp = 300
		,pic = 2
		,is_show = 1
		,type = 0
		,items = [{3,300}]
		,is_iosverify = 1
	};
get(5) -> 
	#charge_data{
		id = 5
		,name = ?T("普通充值98")
		,val = 98
		,gold = 980
		,first_add = 980
		,add = 198
		,vip_exp = 980
		,pic = 3
		,is_show = 0
		,type = 0
		,items = [{3,980}]
		,is_iosverify = 1
	};
get(6) -> 
	#charge_data{
		id = 6
		,name = ?T("普通充值198")
		,val = 198
		,gold = 1980
		,first_add = 1980
		,add = 398
		,vip_exp = 1980
		,pic = 4
		,is_show = 1
		,type = 0
		,items = [{3,1980}]
		,is_iosverify = 1
	};
get(7) -> 
	#charge_data{
		id = 7
		,name = ?T("普通充值328")
		,val = 328
		,gold = 3280
		,first_add = 3280
		,add = 658
		,vip_exp = 3280
		,pic = 5
		,is_show = 1
		,type = 0
		,items = [{3,3280}]
		,is_iosverify = 1
	};
get(8) -> 
	#charge_data{
		id = 8
		,name = ?T("普通充值648")
		,val = 648
		,gold = 6480
		,first_add = 6480
		,add = 1298
		,vip_exp = 6480
		,pic = 6
		,is_show = 1
		,type = 0
		,items = [{3,6480}]
		,is_iosverify = 1
	};
get(20) -> 
	#charge_data{
		id = 20
		,name = ?T("普通充值68")
		,val = 68
		,gold = 680
		,first_add = 680
		,add = 138
		,vip_exp = 680
		,pic = 3
		,is_show = 1
		,type = 0
		,items = [{3,680}]
		,is_iosverify = 1
	};
get(21) -> 
	#charge_data{
		id = 21
		,name = ?T("普通充值128")
		,val = 128
		,gold = 1280
		,first_add = 1280
		,add = 258
		,vip_exp = 1280
		,pic = 4
		,is_show = 1
		,type = 0
		,items = [{3,1280}]
		,is_iosverify = 1
	};
get(31) -> 
	#charge_data{
		id = 31
		,name = ?T("游戏充值25")
		,val = 25
		,gold = 250
		,first_add = 250
		,add = 50
		,vip_exp = 250
		,pic = 2
		,is_show = 0
		,type = 0
		,items = [{3,250}]
		,is_iosverify = 1
	};
get(32) -> 
	#charge_data{
		id = 32
		,name = ?T("游戏充值88")
		,val = 88
		,gold = 880
		,first_add = 880
		,add = 176
		,vip_exp = 880
		,pic = 2
		,is_show = 0
		,type = 0
		,items = [{3,880}]
		,is_iosverify = 1
	};
get(33) -> 
	#charge_data{
		id = 33
		,name = ?T("游戏充值258")
		,val = 258
		,gold = 2580
		,first_add = 2580
		,add = 516
		,vip_exp = 2580
		,pic = 2
		,is_show = 0
		,type = 0
		,items = [{3,2580}]
		,is_iosverify = 1
	};
get(34) -> 
	#charge_data{
		id = 34
		,name = ?T("游戏充值518")
		,val = 518
		,gold = 5180
		,first_add = 5180
		,add = 1036
		,vip_exp = 5180
		,pic = 2
		,is_show = 0
		,type = 0
		,items = [{3,5180}]
		,is_iosverify = 1
	};
get(101) -> 
	#charge_data{
		id = 101
		,name = ?T("成长基金")
		,val = 98
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(102) -> 
	#charge_data{
		id = 102
		,name = ?T("128基金")
		,val = 128
		,gold = 1280
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(103) -> 
	#charge_data{
		id = 103
		,name = ?T("328基金")
		,val = 328
		,gold = 3280
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(104) -> 
	#charge_data{
		id = 104
		,name = ?T("328开服皮肤礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(201) -> 
	#charge_data{
		id = 201
		,name = ?T("5星级养成")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(202) -> 
	#charge_data{
		id = 202
		,name = ?T("6星级养成")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(203) -> 
	#charge_data{
		id = 203
		,name = ?T("7星级养成")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(204) -> 
	#charge_data{
		id = 204
		,name = ?T("8星级养成")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(205) -> 
	#charge_data{
		id = 205
		,name = ?T("9星级养成")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(206) -> 
	#charge_data{
		id = 206
		,name = ?T("10星级养成")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(207) -> 
	#charge_data{
		id = 207
		,name = ?T("11星级养成")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(208) -> 
	#charge_data{
		id = 208
		,name = ?T("12星级养成")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(209) -> 
	#charge_data{
		id = 209
		,name = ?T("13星级养成")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(211) -> 
	#charge_data{
		id = 211
		,name = ?T("18等级礼包")
		,val = 18
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 180
		,pic = 9
		,is_show = 0
		,type = 2
		,items = [{3,180}]
		,is_iosverify = 1
	};
get(212) -> 
	#charge_data{
		id = 212
		,name = ?T("48等级礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(213) -> 
	#charge_data{
		id = 213
		,name = ?T("68等级礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(214) -> 
	#charge_data{
		id = 214
		,name = ?T("78等级礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(215) -> 
	#charge_data{
		id = 215
		,name = ?T("88等级礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(216) -> 
	#charge_data{
		id = 216
		,name = ?T("98等级礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(217) -> 
	#charge_data{
		id = 217
		,name = ?T("108等级礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(218) -> 
	#charge_data{
		id = 218
		,name = ?T("118等级礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(219) -> 
	#charge_data{
		id = 219
		,name = ?T("128等级礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(220) -> 
	#charge_data{
		id = 220
		,name = ?T("138等级礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(221) -> 
	#charge_data{
		id = 221
		,name = ?T("150等级礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(301) -> 
	#charge_data{
		id = 301
		,name = ?T("1元礼包")
		,val = 1
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 10
		,pic = 9
		,is_show = 0
		,type = 2
		,items = [{3,10}]
		,is_iosverify = 1
	};
get(302) -> 
	#charge_data{
		id = 302
		,name = ?T("6元V1礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(303) -> 
	#charge_data{
		id = 303
		,name = ?T("12元V2礼包")
		,val = 12
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 120
		,pic = 9
		,is_show = 0
		,type = 2
		,items = [{3,120}]
		,is_iosverify = 1
	};
get(304) -> 
	#charge_data{
		id = 304
		,name = ?T("30先知水晶礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(305) -> 
	#charge_data{
		id = 305
		,name = ?T("68快速作战礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(306) -> 
	#charge_data{
		id = 306
		,name = ?T("3元礼包（备用）")
		,val = 3
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 30
		,pic = 9
		,is_show = 0
		,type = 2
		,items = [{3,30}]
		,is_iosverify = 1
	};
get(307) -> 
	#charge_data{
		id = 307
		,name = ?T("元素圣殿礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(308) -> 
	#charge_data{
		id = 308
		,name = ?T("68元每日礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(309) -> 
	#charge_data{
		id = 309
		,name = ?T("128元每日礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(310) -> 
	#charge_data{
		id = 310
		,name = ?T("30元精灵特权礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(311) -> 
	#charge_data{
		id = 311
		,name = ?T("30元每日礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(401) -> 
	#charge_data{
		id = 401
		,name = ?T("30每周常驻礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(402) -> 
	#charge_data{
		id = 402
		,name = ?T("68每周常驻礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(403) -> 
	#charge_data{
		id = 403
		,name = ?T("128每周常驻礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(404) -> 
	#charge_data{
		id = 404
		,name = ?T("328每周常驻礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(405) -> 
	#charge_data{
		id = 405
		,name = ?T("448每周常驻礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,items = [{3,4480}]
		,is_iosverify = 1
	};
get(406) -> 
	#charge_data{
		id = 406
		,name = ?T("648每周常驻礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(407) -> 
	#charge_data{
		id = 407
		,name = ?T("648周精灵礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(411) -> 
	#charge_data{
		id = 411
		,name = ?T("30月度常驻礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(412) -> 
	#charge_data{
		id = 412
		,name = ?T("68月度常驻礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(413) -> 
	#charge_data{
		id = 413
		,name = ?T("128月度常驻礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(414) -> 
	#charge_data{
		id = 414
		,name = ?T("328月度常驻礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(415) -> 
	#charge_data{
		id = 415
		,name = ?T("448月度常驻礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(416) -> 
	#charge_data{
		id = 416
		,name = ?T("648月度常驻礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(417) -> 
	#charge_data{
		id = 417
		,name = ?T("648月度常驻礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(501) -> 
	#charge_data{
		id = 501
		,name = ?T("低档红包")
		,val = 12
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 120
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(502) -> 
	#charge_data{
		id = 502
		,name = ?T("中档红包")
		,val = 50
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 500
		,pic = 9
		,is_show = 0
		,type = 2
		,items = [{3,500}]
		,is_iosverify = 1
	};
get(503) -> 
	#charge_data{
		id = 503
		,name = ?T("高档红包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(601) -> 
	#charge_data{
		id = 601
		,name = ?T("30元限时礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(602) -> 
	#charge_data{
		id = 602
		,name = ?T("68元限时礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(603) -> 
	#charge_data{
		id = 603
		,name = ?T("198元限时礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(604) -> 
	#charge_data{
		id = 604
		,name = ?T("328元限时礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(605) -> 
	#charge_data{
		id = 605
		,name = ?T("448元限时礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(606) -> 
	#charge_data{
		id = 606
		,name = ?T("648元限时礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(607) -> 
	#charge_data{
		id = 607
		,name = ?T("648元光暗限时礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(608) -> 
	#charge_data{
		id = 608
		,name = ?T("328元天启限时礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(609) -> 
	#charge_data{
		id = 609
		,name = ?T("198精灵抢购礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(700) -> 
	#charge_data{
		id = 700
		,name = ?T("68元活动礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(701) -> 
	#charge_data{
		id = 701
		,name = ?T("128元活动礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(702) -> 
	#charge_data{
		id = 702
		,name = ?T("328元活动礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(703) -> 
	#charge_data{
		id = 703
		,name = ?T("30元活动礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(704) -> 
	#charge_data{
		id = 704
		,name = ?T("198元活动礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(705) -> 
	#charge_data{
		id = 705
		,name = ?T("448元活动礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(706) -> 
	#charge_data{
		id = 706
		,name = ?T("648元活动礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(707) -> 
	#charge_data{
		id = 707
		,name = ?T("12元活动礼包")
		,val = 12
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 120
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(708) -> 
	#charge_data{
		id = 708
		,name = ?T("6元活动礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(709) -> 
	#charge_data{
		id = 709
		,name = ?T("6节日活动礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(710) -> 
	#charge_data{
		id = 710
		,name = ?T("18节日活动礼包")
		,val = 18
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 180
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(711) -> 
	#charge_data{
		id = 711
		,name = ?T("50节日活动礼包")
		,val = 50
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 500
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(715) -> 
	#charge_data{
		id = 715
		,name = ?T("128节日活动礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(716) -> 
	#charge_data{
		id = 716
		,name = ?T("328节日活动礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(717) -> 
	#charge_data{
		id = 717
		,name = ?T("198节日活动礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(718) -> 
	#charge_data{
		id = 718
		,name = ?T("98节日活动礼包")
		,val = 98
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(719) -> 
	#charge_data{
		id = 719
		,name = ?T("648节日活动礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(712) -> 
	#charge_data{
		id = 712
		,name = ?T("328置换商城礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(713) -> 
	#charge_data{
		id = 713
		,name = ?T("648置换商城礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(714) -> 
	#charge_data{
		id = 714
		,name = ?T("68周卡礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(721) -> 
	#charge_data{
		id = 721
		,name = ?T("128元神装限购礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(722) -> 
	#charge_data{
		id = 722
		,name = ?T("328元神装限购礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(725) -> 
	#charge_data{
		id = 725
		,name = ?T("128元神装超值礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(726) -> 
	#charge_data{
		id = 726
		,name = ?T("198元神装超值礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(727) -> 
	#charge_data{
		id = 727
		,name = ?T("328元神装超值礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(728) -> 
	#charge_data{
		id = 728
		,name = ?T("448元神装超值礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(801) -> 
	#charge_data{
		id = 801
		,name = ?T("3元限购礼包")
		,val = 3
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 30
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(802) -> 
	#charge_data{
		id = 802
		,name = ?T("6元限购礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(803) -> 
	#charge_data{
		id = 803
		,name = ?T("18元限购礼包")
		,val = 18
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 180
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(804) -> 
	#charge_data{
		id = 804
		,name = ?T("50元限购礼包")
		,val = 50
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 500
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(805) -> 
	#charge_data{
		id = 805
		,name = ?T("68元限购礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(806) -> 
	#charge_data{
		id = 806
		,name = ?T("98元限购礼包")
		,val = 98
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(807) -> 
	#charge_data{
		id = 807
		,name = ?T("198元限购礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 4
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(808) -> 
	#charge_data{
		id = 808
		,name = ?T("328元限购礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(901) -> 
	#charge_data{
		id = 901
		,name = ?T("198元进阶卡")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(902) -> 
	#charge_data{
		id = 902
		,name = ?T("328皮肤礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(903) -> 
	#charge_data{
		id = 903
		,name = ?T("198皮肤礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(904) -> 
	#charge_data{
		id = 904
		,name = ?T("1元节日小额礼包")
		,val = 1
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 10
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(907) -> 
	#charge_data{
		id = 907
		,name = ?T("6元节日小额礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(908) -> 
	#charge_data{
		id = 908
		,name = ?T("30元节日小额礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(909) -> 
	#charge_data{
		id = 909
		,name = ?T("98元王者之证进阶卡")
		,val = 98
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(910) -> 
	#charge_data{
		id = 910
		,name = ?T("198征战之证进阶卡")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(911) -> 
	#charge_data{
		id = 911
		,name = ?T("198英灵战令进阶卡")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(912) -> 
	#charge_data{
		id = 912
		,name = ?T("68元黑金周卡")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1001) -> 
	#charge_data{
		id = 1001
		,name = ?T("30元极品神装礼")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1002) -> 
	#charge_data{
		id = 1002
		,name = ?T("68元极品神装礼")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1003) -> 
	#charge_data{
		id = 1003
		,name = ?T("128元极品神装礼")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1004) -> 
	#charge_data{
		id = 1004
		,name = ?T("328元极品神装礼")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1101) -> 
	#charge_data{
		id = 1101
		,name = ?T("6元回归礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1102) -> 
	#charge_data{
		id = 1102
		,name = ?T("30元回归礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1103) -> 
	#charge_data{
		id = 1103
		,name = ?T("68元回归礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1104) -> 
	#charge_data{
		id = 1104
		,name = ?T("128元回归礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1105) -> 
	#charge_data{
		id = 1105
		,name = ?T("328元回归礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1106) -> 
	#charge_data{
		id = 1106
		,name = ?T("448元回归礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1107) -> 
	#charge_data{
		id = 1107
		,name = ?T("648元回归礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1201) -> 
	#charge_data{
		id = 1201
		,name = ?T("6元限时钜惠")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1202) -> 
	#charge_data{
		id = 1202
		,name = ?T("30元限时钜惠")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1203) -> 
	#charge_data{
		id = 1203
		,name = ?T("68元限时钜惠")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1204) -> 
	#charge_data{
		id = 1204
		,name = ?T("128元限时钜惠")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1205) -> 
	#charge_data{
		id = 1205
		,name = ?T("328元限时钜惠")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1206) -> 
	#charge_data{
		id = 1206
		,name = ?T("648元限时钜惠")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1301) -> 
	#charge_data{
		id = 1301
		,name = ?T("先知水晶合服礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1302) -> 
	#charge_data{
		id = 1302
		,name = ?T("圣灵蛋合服礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1303) -> 
	#charge_data{
		id = 1303
		,name = ?T("符文精华合服礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1304) -> 
	#charge_data{
		id = 1304
		,name = ?T("神装碎片合服礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1305) -> 
	#charge_data{
		id = 1305
		,name = ?T("原初结晶合服礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1401) -> 
	#charge_data{
		id = 1401
		,name = ?T("水色悠梦皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1402) -> 
	#charge_data{
		id = 1402
		,name = ?T("如梦令皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1403) -> 
	#charge_data{
		id = 1403
		,name = ?T("赤羽火舞皮肤")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1404) -> 
	#charge_data{
		id = 1404
		,name = ?T("御龙金甲皮肤")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1405) -> 
	#charge_data{
		id = 1405
		,name = ?T("赤魅海盗皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1406) -> 
	#charge_data{
		id = 1406
		,name = ?T("甜心女仆皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1407) -> 
	#charge_data{
		id = 1407
		,name = ?T("暗影暴君皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1408) -> 
	#charge_data{
		id = 1408
		,name = ?T("竹韵清风皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1409) -> 
	#charge_data{
		id = 1409
		,name = ?T("暴走青春皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1410) -> 
	#charge_data{
		id = 1410
		,name = ?T("绽放的誓约皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1411) -> 
	#charge_data{
		id = 1411
		,name = ?T("魅夜男爵皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1412) -> 
	#charge_data{
		id = 1412
		,name = ?T("冰雪圆舞曲皮肤")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1501) -> 
	#charge_data{
		id = 1501
		,name = ?T("128元神装超值礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1502) -> 
	#charge_data{
		id = 1502
		,name = ?T("128元神装限购礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1503) -> 
	#charge_data{
		id = 1503
		,name = ?T("328元神装限购礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1504) -> 
	#charge_data{
		id = 1504
		,name = ?T("198元神装超值礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1505) -> 
	#charge_data{
		id = 1505
		,name = ?T("128元神装限购礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1506) -> 
	#charge_data{
		id = 1506
		,name = ?T("328元神装限购礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1507) -> 
	#charge_data{
		id = 1507
		,name = ?T("328元神装超值礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1508) -> 
	#charge_data{
		id = 1508
		,name = ?T("128元神装限购礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1509) -> 
	#charge_data{
		id = 1509
		,name = ?T("328元神装限购礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1510) -> 
	#charge_data{
		id = 1510
		,name = ?T("448元神装超值礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1511) -> 
	#charge_data{
		id = 1511
		,name = ?T("128元神装限购礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1512) -> 
	#charge_data{
		id = 1512
		,name = ?T("328元神装限购礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1513) -> 
	#charge_data{
		id = 1513
		,name = ?T("448元神装超值礼包")
		,val = 448
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 4480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1514) -> 
	#charge_data{
		id = 1514
		,name = ?T("128元神装限购礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1515) -> 
	#charge_data{
		id = 1515
		,name = ?T("328元神装限购礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1521) -> 
	#charge_data{
		id = 1521
		,name = ?T("198精灵抢购礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1531) -> 
	#charge_data{
		id = 1531
		,name = ?T("328置换商城礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1532) -> 
	#charge_data{
		id = 1532
		,name = ?T("648置换商城礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1533) -> 
	#charge_data{
		id = 1533
		,name = ?T("328元天启限时礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1534) -> 
	#charge_data{
		id = 1534
		,name = ?T("128精灵召唤礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1535) -> 
	#charge_data{
		id = 1535
		,name = ?T("328精灵召唤礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1536) -> 
	#charge_data{
		id = 1536
		,name = ?T("128元大地神装礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1537) -> 
	#charge_data{
		id = 1537
		,name = ?T("328元大地神装礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1538) -> 
	#charge_data{
		id = 1538
		,name = ?T("128元圣洁神装礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1539) -> 
	#charge_data{
		id = 1539
		,name = ?T("328元圣洁神装礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1540) -> 
	#charge_data{
		id = 1540
		,name = ?T("328元13星觉醒礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1561) -> 
	#charge_data{
		id = 1561
		,name = ?T("6元钜惠A")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1562) -> 
	#charge_data{
		id = 1562
		,name = ?T("68元钜惠A")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1563) -> 
	#charge_data{
		id = 1563
		,name = ?T("198元钜惠A")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1571) -> 
	#charge_data{
		id = 1571
		,name = ?T("6元钜惠B")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1572) -> 
	#charge_data{
		id = 1572
		,name = ?T("68元钜惠B")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1573) -> 
	#charge_data{
		id = 1573
		,name = ?T("198元钜惠B")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1581) -> 
	#charge_data{
		id = 1581
		,name = ?T("6元钜惠C")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1582) -> 
	#charge_data{
		id = 1582
		,name = ?T("68元钜惠C")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1583) -> 
	#charge_data{
		id = 1583
		,name = ?T("328元钜惠C")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1591) -> 
	#charge_data{
		id = 1591
		,name = ?T("30元钜惠神装")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1592) -> 
	#charge_data{
		id = 1592
		,name = ?T("68元钜惠神装")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1593) -> 
	#charge_data{
		id = 1593
		,name = ?T("198元钜惠神装")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1594) -> 
	#charge_data{
		id = 1594
		,name = ?T("328元公会秘典礼A")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1595) -> 
	#charge_data{
		id = 1595
		,name = ?T("328元公会秘典礼B")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1596) -> 
	#charge_data{
		id = 1596
		,name = ?T("328元公会秘典礼C")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1597) -> 
	#charge_data{
		id = 1597
		,name = ?T("328元公会秘典礼D")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1601) -> 
	#charge_data{
		id = 1601
		,name = ?T("6元活动礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1602) -> 
	#charge_data{
		id = 1602
		,name = ?T("30元活动礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1603) -> 
	#charge_data{
		id = 1603
		,name = ?T("68元活动礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1604) -> 
	#charge_data{
		id = 1604
		,name = ?T("198元活动礼包")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1605) -> 
	#charge_data{
		id = 1605
		,name = ?T("128元活动礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1606) -> 
	#charge_data{
		id = 1606
		,name = ?T("328元活动礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1607) -> 
	#charge_data{
		id = 1607
		,name = ?T("648元活动礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1701) -> 
	#charge_data{
		id = 1701
		,name = ?T("30元月度特权")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1702) -> 
	#charge_data{
		id = 1702
		,name = ?T("68元季度特权")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1705) -> 
	#charge_data{
		id = 1705
		,name = ?T("主城特殊一毛礼包")
		,val = 0.1
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1706) -> 
	#charge_data{
		id = 1706
		,name = ?T("一元礼包")
		,val = 1
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 10
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1801) -> 
	#charge_data{
		id = 1801
		,name = ?T("6元萌新提升礼包")
		,val = 6
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 60
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1802) -> 
	#charge_data{
		id = 1802
		,name = ?T("30元战力直升礼包")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1803) -> 
	#charge_data{
		id = 1803
		,name = ?T("68元欧皇召唤礼包")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1804) -> 
	#charge_data{
		id = 1804
		,name = ?T("128元超值召唤礼包")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1805) -> 
	#charge_data{
		id = 1805
		,name = ?T("328元强力英雄礼包")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(1806) -> 
	#charge_data{
		id = 1806
		,name = ?T("648元实力碾压礼包")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8101) -> 
	#charge_data{
		id = 8101
		,name = ?T("触发礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8102) -> 
	#charge_data{
		id = 8102
		,name = ?T("触发礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8103) -> 
	#charge_data{
		id = 8103
		,name = ?T("触发礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8104) -> 
	#charge_data{
		id = 8104
		,name = ?T("触发礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8105) -> 
	#charge_data{
		id = 8105
		,name = ?T("触发礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8106) -> 
	#charge_data{
		id = 8106
		,name = ?T("触发礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8201) -> 
	#charge_data{
		id = 8201
		,name = ?T("符文礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8202) -> 
	#charge_data{
		id = 8202
		,name = ?T("符文礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8203) -> 
	#charge_data{
		id = 8203
		,name = ?T("符文礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8204) -> 
	#charge_data{
		id = 8204
		,name = ?T("符文礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8205) -> 
	#charge_data{
		id = 8205
		,name = ?T("符文礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8206) -> 
	#charge_data{
		id = 8206
		,name = ?T("符文礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8301) -> 
	#charge_data{
		id = 8301
		,name = ?T("等级礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8302) -> 
	#charge_data{
		id = 8302
		,name = ?T("等级礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8303) -> 
	#charge_data{
		id = 8303
		,name = ?T("等级礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8304) -> 
	#charge_data{
		id = 8304
		,name = ?T("等级礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8305) -> 
	#charge_data{
		id = 8305
		,name = ?T("等级礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8306) -> 
	#charge_data{
		id = 8306
		,name = ?T("等级礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8401) -> 
	#charge_data{
		id = 8401
		,name = ?T("星级礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8402) -> 
	#charge_data{
		id = 8402
		,name = ?T("星级礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8403) -> 
	#charge_data{
		id = 8403
		,name = ?T("星级礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8404) -> 
	#charge_data{
		id = 8404
		,name = ?T("星级礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8405) -> 
	#charge_data{
		id = 8405
		,name = ?T("星级礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8406) -> 
	#charge_data{
		id = 8406
		,name = ?T("星级礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8501) -> 
	#charge_data{
		id = 8501
		,name = ?T("13星星级礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8502) -> 
	#charge_data{
		id = 8502
		,name = ?T("13星星级礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8503) -> 
	#charge_data{
		id = 8503
		,name = ?T("13星星级礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8504) -> 
	#charge_data{
		id = 8504
		,name = ?T("13星星级礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8505) -> 
	#charge_data{
		id = 8505
		,name = ?T("13星星级礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8506) -> 
	#charge_data{
		id = 8506
		,name = ?T("13星星级礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8601) -> 
	#charge_data{
		id = 8601
		,name = ?T("神装触发礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8602) -> 
	#charge_data{
		id = 8602
		,name = ?T("神装触发礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8603) -> 
	#charge_data{
		id = 8603
		,name = ?T("神装触发礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8604) -> 
	#charge_data{
		id = 8604
		,name = ?T("神装触发礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8605) -> 
	#charge_data{
		id = 8605
		,name = ?T("神装触发礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8606) -> 
	#charge_data{
		id = 8606
		,name = ?T("神装触发礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8701) -> 
	#charge_data{
		id = 8701
		,name = ?T("元素神殿礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8702) -> 
	#charge_data{
		id = 8702
		,name = ?T("元素神殿礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8703) -> 
	#charge_data{
		id = 8703
		,name = ?T("元素神殿礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8704) -> 
	#charge_data{
		id = 8704
		,name = ?T("元素神殿礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8705) -> 
	#charge_data{
		id = 8705
		,name = ?T("元素神殿礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8706) -> 
	#charge_data{
		id = 8706
		,name = ?T("元素神殿礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8801) -> 
	#charge_data{
		id = 8801
		,name = ?T("天界副本礼包30元")
		,val = 30
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 300
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8802) -> 
	#charge_data{
		id = 8802
		,name = ?T("天界副本礼包68元")
		,val = 68
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 680
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8803) -> 
	#charge_data{
		id = 8803
		,name = ?T("天界副本礼包128元")
		,val = 128
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8804) -> 
	#charge_data{
		id = 8804
		,name = ?T("天界副本礼包198元")
		,val = 198
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 1980
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8805) -> 
	#charge_data{
		id = 8805
		,name = ?T("天界副本礼包328元")
		,val = 328
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 3280
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(8806) -> 
	#charge_data{
		id = 8806
		,name = ?T("天界副本礼包648元")
		,val = 648
		,gold = 0
		,first_add = 0
		,add = 0
		,vip_exp = 6480
		,pic = 9
		,is_show = 0
		,type = 2
		,is_iosverify = 0
	};
get(_)->undefined.

get_lose_gold(3) -> 0;
get_lose_gold(4) -> 0;
get_lose_gold(5) -> 0;
get_lose_gold(6) -> 0;
get_lose_gold(7) -> 0;
get_lose_gold(8) -> 0;
get_lose_gold(20) -> 0;
get_lose_gold(21) -> 0;
get_lose_gold(31) -> 0;
get_lose_gold(32) -> 0;
get_lose_gold(33) -> 0;
get_lose_gold(34) -> 0;
get_lose_gold(101) -> 0;
get_lose_gold(102) -> 0;
get_lose_gold(103) -> 0;
get_lose_gold(104) -> 0;
get_lose_gold(201) -> 0;
get_lose_gold(202) -> 0;
get_lose_gold(203) -> 0;
get_lose_gold(204) -> 0;
get_lose_gold(205) -> 0;
get_lose_gold(206) -> 0;
get_lose_gold(207) -> 0;
get_lose_gold(208) -> 0;
get_lose_gold(209) -> 0;
get_lose_gold(211) -> 0;
get_lose_gold(212) -> 0;
get_lose_gold(213) -> 0;
get_lose_gold(214) -> 0;
get_lose_gold(215) -> 0;
get_lose_gold(216) -> 0;
get_lose_gold(217) -> 0;
get_lose_gold(218) -> 0;
get_lose_gold(219) -> 0;
get_lose_gold(220) -> 0;
get_lose_gold(221) -> 0;
get_lose_gold(301) -> 0;
get_lose_gold(302) -> 0;
get_lose_gold(303) -> 0;
get_lose_gold(304) -> 0;
get_lose_gold(305) -> 0;
get_lose_gold(306) -> 0;
get_lose_gold(307) -> 0;
get_lose_gold(308) -> 0;
get_lose_gold(309) -> 0;
get_lose_gold(310) -> 0;
get_lose_gold(311) -> 0;
get_lose_gold(401) -> 0;
get_lose_gold(402) -> 0;
get_lose_gold(403) -> 0;
get_lose_gold(404) -> 0;
get_lose_gold(405) -> 0;
get_lose_gold(406) -> 0;
get_lose_gold(407) -> 0;
get_lose_gold(411) -> 0;
get_lose_gold(412) -> 0;
get_lose_gold(413) -> 0;
get_lose_gold(414) -> 0;
get_lose_gold(415) -> 0;
get_lose_gold(416) -> 0;
get_lose_gold(417) -> 0;
get_lose_gold(501) -> 0;
get_lose_gold(502) -> 0;
get_lose_gold(503) -> 0;
get_lose_gold(601) -> 0;
get_lose_gold(602) -> 0;
get_lose_gold(603) -> 0;
get_lose_gold(604) -> 0;
get_lose_gold(605) -> 0;
get_lose_gold(606) -> 0;
get_lose_gold(607) -> 0;
get_lose_gold(608) -> 0;
get_lose_gold(609) -> 0;
get_lose_gold(700) -> 0;
get_lose_gold(701) -> 0;
get_lose_gold(702) -> 0;
get_lose_gold(703) -> 0;
get_lose_gold(704) -> 0;
get_lose_gold(705) -> 0;
get_lose_gold(706) -> 0;
get_lose_gold(707) -> 0;
get_lose_gold(708) -> 0;
get_lose_gold(709) -> 0;
get_lose_gold(710) -> 0;
get_lose_gold(711) -> 0;
get_lose_gold(715) -> 0;
get_lose_gold(716) -> 0;
get_lose_gold(717) -> 0;
get_lose_gold(718) -> 0;
get_lose_gold(719) -> 0;
get_lose_gold(712) -> 0;
get_lose_gold(713) -> 0;
get_lose_gold(714) -> 0;
get_lose_gold(721) -> 0;
get_lose_gold(722) -> 0;
get_lose_gold(725) -> 0;
get_lose_gold(726) -> 0;
get_lose_gold(727) -> 0;
get_lose_gold(728) -> 0;
get_lose_gold(801) -> 0;
get_lose_gold(802) -> 0;
get_lose_gold(803) -> 0;
get_lose_gold(804) -> 0;
get_lose_gold(805) -> 0;
get_lose_gold(806) -> 0;
get_lose_gold(807) -> 0;
get_lose_gold(808) -> 0;
get_lose_gold(901) -> 0;
get_lose_gold(902) -> 0;
get_lose_gold(903) -> 0;
get_lose_gold(904) -> 0;
get_lose_gold(907) -> 0;
get_lose_gold(908) -> 0;
get_lose_gold(909) -> 0;
get_lose_gold(910) -> 0;
get_lose_gold(911) -> 0;
get_lose_gold(912) -> 0;
get_lose_gold(1001) -> 0;
get_lose_gold(1002) -> 0;
get_lose_gold(1003) -> 0;
get_lose_gold(1004) -> 0;
get_lose_gold(1101) -> 0;
get_lose_gold(1102) -> 0;
get_lose_gold(1103) -> 0;
get_lose_gold(1104) -> 0;
get_lose_gold(1105) -> 0;
get_lose_gold(1106) -> 0;
get_lose_gold(1107) -> 0;
get_lose_gold(1201) -> 0;
get_lose_gold(1202) -> 0;
get_lose_gold(1203) -> 0;
get_lose_gold(1204) -> 0;
get_lose_gold(1205) -> 0;
get_lose_gold(1206) -> 0;
get_lose_gold(1301) -> 0;
get_lose_gold(1302) -> 0;
get_lose_gold(1303) -> 0;
get_lose_gold(1304) -> 0;
get_lose_gold(1305) -> 0;
get_lose_gold(1401) -> 0;
get_lose_gold(1402) -> 0;
get_lose_gold(1403) -> 0;
get_lose_gold(1404) -> 0;
get_lose_gold(1405) -> 0;
get_lose_gold(1406) -> 0;
get_lose_gold(1407) -> 0;
get_lose_gold(1408) -> 0;
get_lose_gold(1409) -> 0;
get_lose_gold(1410) -> 0;
get_lose_gold(1411) -> 0;
get_lose_gold(1412) -> 0;
get_lose_gold(1501) -> 0;
get_lose_gold(1502) -> 0;
get_lose_gold(1503) -> 0;
get_lose_gold(1504) -> 0;
get_lose_gold(1505) -> 0;
get_lose_gold(1506) -> 0;
get_lose_gold(1507) -> 0;
get_lose_gold(1508) -> 0;
get_lose_gold(1509) -> 0;
get_lose_gold(1510) -> 0;
get_lose_gold(1511) -> 0;
get_lose_gold(1512) -> 0;
get_lose_gold(1513) -> 0;
get_lose_gold(1514) -> 0;
get_lose_gold(1515) -> 0;
get_lose_gold(1521) -> 0;
get_lose_gold(1531) -> 0;
get_lose_gold(1532) -> 0;
get_lose_gold(1533) -> 0;
get_lose_gold(1534) -> 0;
get_lose_gold(1535) -> 0;
get_lose_gold(1536) -> 0;
get_lose_gold(1537) -> 0;
get_lose_gold(1538) -> 0;
get_lose_gold(1539) -> 0;
get_lose_gold(1540) -> 0;
get_lose_gold(1561) -> 0;
get_lose_gold(1562) -> 0;
get_lose_gold(1563) -> 0;
get_lose_gold(1571) -> 0;
get_lose_gold(1572) -> 0;
get_lose_gold(1573) -> 0;
get_lose_gold(1581) -> 0;
get_lose_gold(1582) -> 0;
get_lose_gold(1583) -> 0;
get_lose_gold(1591) -> 0;
get_lose_gold(1592) -> 0;
get_lose_gold(1593) -> 0;
get_lose_gold(1594) -> 0;
get_lose_gold(1595) -> 0;
get_lose_gold(1596) -> 0;
get_lose_gold(1597) -> 0;
get_lose_gold(1601) -> 0;
get_lose_gold(1602) -> 0;
get_lose_gold(1603) -> 0;
get_lose_gold(1604) -> 0;
get_lose_gold(1605) -> 0;
get_lose_gold(1606) -> 0;
get_lose_gold(1607) -> 0;
get_lose_gold(1701) -> 0;
get_lose_gold(1702) -> 0;
get_lose_gold(1705) -> 0;
get_lose_gold(1706) -> 0;
get_lose_gold(1801) -> 0;
get_lose_gold(1802) -> 0;
get_lose_gold(1803) -> 0;
get_lose_gold(1804) -> 0;
get_lose_gold(1805) -> 0;
get_lose_gold(1806) -> 0;
get_lose_gold(8101) -> 0;
get_lose_gold(8102) -> 0;
get_lose_gold(8103) -> 0;
get_lose_gold(8104) -> 0;
get_lose_gold(8105) -> 0;
get_lose_gold(8106) -> 0;
get_lose_gold(8201) -> 0;
get_lose_gold(8202) -> 0;
get_lose_gold(8203) -> 0;
get_lose_gold(8204) -> 0;
get_lose_gold(8205) -> 0;
get_lose_gold(8206) -> 0;
get_lose_gold(8301) -> 0;
get_lose_gold(8302) -> 0;
get_lose_gold(8303) -> 0;
get_lose_gold(8304) -> 0;
get_lose_gold(8305) -> 0;
get_lose_gold(8306) -> 0;
get_lose_gold(8401) -> 0;
get_lose_gold(8402) -> 0;
get_lose_gold(8403) -> 0;
get_lose_gold(8404) -> 0;
get_lose_gold(8405) -> 0;
get_lose_gold(8406) -> 0;
get_lose_gold(8501) -> 0;
get_lose_gold(8502) -> 0;
get_lose_gold(8503) -> 0;
get_lose_gold(8504) -> 0;
get_lose_gold(8505) -> 0;
get_lose_gold(8506) -> 0;
get_lose_gold(8601) -> 0;
get_lose_gold(8602) -> 0;
get_lose_gold(8603) -> 0;
get_lose_gold(8604) -> 0;
get_lose_gold(8605) -> 0;
get_lose_gold(8606) -> 0;
get_lose_gold(8701) -> 0;
get_lose_gold(8702) -> 0;
get_lose_gold(8703) -> 0;
get_lose_gold(8704) -> 0;
get_lose_gold(8705) -> 0;
get_lose_gold(8706) -> 0;
get_lose_gold(8801) -> 0;
get_lose_gold(8802) -> 0;
get_lose_gold(8803) -> 0;
get_lose_gold(8804) -> 0;
get_lose_gold(8805) -> 0;
get_lose_gold(8806) -> 0;
get_lose_gold(_Info)-> ?ERR("get_lose_gold_data_not_exist===>~w", [_Info]), undefined.

get_const(month_card1_items) -> [{3,200}]; %% ?T("至尊月卡每日领取")
get_const(month_card2_items) -> [{3,120}]; %% ?T("荣耀月卡每日领取")
get_const(first_charge) -> [{26059,1,1},{44201,1,1},{44401,1,1},{10801,1},{10102,1,100},{2,1,100000}]; %% ?T("首充奖励")
get_const(chapter_first_charge) -> 10204; %% ?T("首次弹首充")
get_const(ally_id) -> 50015; %% ?T("首次试玩己方场景怪")
get_const(enemy_id) -> 50016; %% ?T("首次试玩敌方场景怪")
get_const(triple_charge_rule) -> 0; %% ?T("1、每次三倍返利机会可让你在下次充值时，额外获得充值钻石数目2倍的红钻；例如充值<div fontsize=24 fontcolor=#289b14>￥648</div>，可额外获得<div fontsize=24 fontcolor=#289b14>6480*2=12960红钻</div>。\n2、荣誉月卡和至尊月卡不计入三倍返利中。\n3、三倍返利状态下，投资计划、月卡不会触发三倍返利")
get_const(month_card1_text) -> 0; %% "</div></div>"
get_const(month_card2_text) -> 0; %% "</div></div>"
get_const(month_card1_bag_num) -> 40; %% ?T("荣耀月卡增加背包数")
get_const(month_card2_bag_num) -> 80; %% ?T("至尊月卡增加背包数")
get_const(month_card1_return) -> [{3,6000}]; %% ?T("至尊月卡返还")
get_const(month_card1_cont_day) -> 30; %% ?T("至尊月卡持续天数")
get_const(month_card1_sun) -> 98; %% ?T("至尊月卡充值累计可激活")
get_const(month_card2_return) -> [{3,3600}]; %% ?T("荣耀月卡返还")
get_const(month_card2_cont_day) -> 30; %% ?T("荣耀月卡持续天数")
get_const(month_card2_sun) -> 30; %% ?T("荣耀月卡充值累计可激活")
get_const(open_lv) -> 6; %% ?T("6级开启充值")
get_const(day_gift_gift) -> [{37001,1}]; %% ?T("每日礼包每日礼")
get_const(day_charge_goal) -> 180; %% ?T("每日首充钻石额度")
get_const(first_charge_new) -> [{1,25400},{2,26405},{3,24404}]; %% ?T("新版每日首冲")
get_const(week_gift_charge_sum) -> 100; %% ?T("周礼包显示条件金额大于等于X")
get_const(first_charge_invade_id) -> 99938; %% ?T("耶梦加得首充展示录像的进攻方怪物（unit表）")
get_const(first_charge_defend_id) -> 99939; %% ?T("耶梦加得首充展示录像的防守方怪物（unit表）")
get_const(charge_time_newchange) -> {{2020,3,12},{10,30,0}}; %% ?T("首充利维坦开服时间时间戳（控制新老版区分）")
get_const(first_charge_invade_new_id) -> 99918; %% ?T("利维坦首充展示录像的进攻方怪物（unit表）")
get_const(first_charge_defend_new_id) -> 99919; %% ?T("利维坦首充展示录像的防守方怪物（unit表）")
get_const(first_charge_ver4_time) -> {{2020,4,2},{9,59,0}}; %% ?T("第五版首充6元耶梦加得100元利维坦开服时间时间戳（控制新老版区分）")
get_const(_)->undefined.

list_triple_rebate()->[1, 2, 3, 4].

get_triple_rebate(1) -> 
	#triple_rebate_data{
		id = 1
		,charge_sum = 1
		,reward_times = 2
		,mail_title = ?T("充值三倍返利")
		,mail_content = ?T("首充福利！恭喜您获得<div fontsize=24 fontcolor=#289b14>一</div>次充值三倍返利的机会！每次三倍返利机会可让你在下次充值时，额外获得充值钻石数目2倍的红钻；例如充值<div fontsize=24 fontcolor=#289b14>￥648</div>，可额外获得<div fontsize=24 fontcolor=#289b14>6480*2=12960红钻</div>。合理利用返利机会可获海量钻石\n下次充值<div fontsize=24 fontcolor=#289b14>3倍返利机会</div>：累计充值10000蓝钻\n<div fontsize=24 fontcolor=#289b14 href='charge'> 点击前往充值</div>")
	};
get_triple_rebate(2) -> 
	#triple_rebate_data{
		id = 2
		,charge_sum = 10000
		,reward_times = 2
		,mail_title = ?T("充值三倍返利")
		,mail_content = ?T("恭喜您获得<div fontsize=24 fontcolor=#289b14>一</div>次充值三倍返利的机会！每次三倍返利机会可让你在下次充值时，额外获得充值蓝钻数目2倍的红钻；例如充值<div fontsize=24 fontcolor=#289b14>￥648</div>，可额外获得<div fontsize=24 fontcolor=#289b14>6480*2=12960红钻</div>。合理利用返利机会可获海量钻石\n下次充值<div fontsize=24 fontcolor=#289b14>3倍返利机会</div>：累计充值20000蓝钻\n<div fontsize=24 fontcolor=#289b14 href='charge'> 点击前往充值</div>")
	};
get_triple_rebate(3) -> 
	#triple_rebate_data{
		id = 3
		,charge_sum = 20000
		,reward_times = 2
		,mail_title = ?T("充值三倍返利")
		,mail_content = ?T("恭喜您获得<div fontsize=24 fontcolor=#289b14>一</div>次充值三倍返利的机会！每次三倍返利机会可让你在下次充值时，额外获得充值钻石数目2倍的红钻；例如充值<div fontsize=24 fontcolor=#289b14>￥648</div>，可额外获得<div fontsize=24 fontcolor=#289b14>6480*2=12960红钻</div>。合理利用返利机会可获海量钻石\n下次充值<div fontsize=24 fontcolor=#289b14>3倍返利机会</div>：累计充值50000蓝钻\n<div fontsize=24 fontcolor=#289b14 href='charge'> 点击前往充值</div>")
	};
get_triple_rebate(4) -> 
	#triple_rebate_data{
		id = 4
		,charge_sum = 50000
		,reward_times = 2
		,mail_title = ?T("充值三倍返利")
		,mail_content = ?T("恭喜您获得<div fontsize=24 fontcolor=#289b14>一</div>次充值三倍返利的机会！每次三倍返利机会可让你在下次充值时，额外获得充值钻石数目2倍的红钻；例如充值<div fontsize=24 fontcolor=#289b14>￥648</div>，可额外获得<div fontsize=24 fontcolor=#289b14>6480*2=12960红钻</div>。合理利用返利机会可获海量钻石\n<div fontsize=24 fontcolor=#289b14 href='charge'> 点击前往充值</div>")
	};
get_triple_rebate(_Info)-> ?ERR("get_triple_rebate_data_not_exist===>~w", [_Info]), undefined.

get_limit_triple(1) -> 1;
get_limit_triple(2) -> 10000;
get_limit_triple(3) -> 20000;
get_limit_triple(4) -> 50000;
get_limit_triple(_Info)-> ?ERR("get_limit_triple_data_not_exist===>~w", [_Info]), undefined.

first_gift_list()->[{3, 88}, {2, 10}, {1, 6}].


first_gift_award(_)->[].

first_gift_list_id()->[5, 20, 4, 3].

get_first_gift_gold(3) -> 240;
get_first_gift_gold(4) -> 1200;
get_first_gift_gold(20) -> 2800;
get_first_gift_gold(5) -> 4000;
get_first_gift_gold(_Info)-> ?ERR("get_first_gift_gold_data_not_exist===>~w", [_Info]), undefined.

day_first_gift_list()->[1, 2, 3, 4, 5, 6].

day_first_gift_award(1) -> [{24409,1},{10403,1}];
day_first_gift_award(2) -> [{40108,1},{40208,1}];
day_first_gift_award(3) -> [{40308,1},{40408,1}];
day_first_gift_award(4) -> [{40111,1},{40211,1}];
day_first_gift_award(5) -> [{40311,1},{14001,1}];
day_first_gift_award(6) -> [{40411,1},{14001,2}];
day_first_gift_award(_)->[].

get_need_exp(1) -> 60;
get_need_exp(2) -> 60;
get_need_exp(3) -> 60;
get_need_exp(4) -> 1000;
get_need_exp(5) -> 1000;
get_need_exp(6) -> 1000;
get_need_exp(_Info)-> ?ERR("get_need_exp_data_not_exist===>~w", [_Info]), undefined.

gte_first_gift_fid(1) -> 1;
gte_first_gift_fid(2) -> 1;
gte_first_gift_fid(3) -> 1;
gte_first_gift_fid(4) -> 2;
gte_first_gift_fid(5) -> 2;
gte_first_gift_fid(6) -> 2;
gte_first_gift_fid(_Info)-> ?ERR("gte_first_gift_fid_data_not_exist===>~w", [_Info]), undefined.

day_first_gift_list2()->[1, 2, 3, 4, 5, 6].

day_first_gift_award2(1) -> [{24411,1},{10403,1}];
day_first_gift_award2(2) -> [{40108,1},{40208,1}];
day_first_gift_award2(3) -> [{40308,1},{40408,1}];
day_first_gift_award2(4) -> [{40111,1},{40211,1}];
day_first_gift_award2(5) -> [{40311,1},{14001,1}];
day_first_gift_award2(6) -> [{40411,1},{14001,2}];
day_first_gift_award2(_)->[].

get_need_exp2(1) -> 60;
get_need_exp2(2) -> 60;
get_need_exp2(3) -> 60;
get_need_exp2(4) -> 1000;
get_need_exp2(5) -> 1000;
get_need_exp2(6) -> 1000;
get_need_exp2(_Info)-> ?ERR("get_need_exp2_data_not_exist===>~w", [_Info]), undefined.

gte_first_gift_fid2(1) -> 1;
gte_first_gift_fid2(2) -> 1;
gte_first_gift_fid2(3) -> 1;
gte_first_gift_fid2(4) -> 2;
gte_first_gift_fid2(5) -> 2;
gte_first_gift_fid2(6) -> 2;
gte_first_gift_fid2(_Info)-> ?ERR("gte_first_gift_fid2_data_not_exist===>~w", [_Info]), undefined.

day_first_gift_list4()->[1, 2, 3, 4, 5, 6].

day_first_gift_award4(1) -> [{24409,1},{10403,1}];
day_first_gift_award4(2) -> [{40108,1},{40208,1}];
day_first_gift_award4(3) -> [{40308,1},{40408,1}];
day_first_gift_award4(4) -> [{24411,1},{14001,1}];
day_first_gift_award4(5) -> [{40111,1},{40211,1}];
day_first_gift_award4(6) -> [{40311,1},{40411,1}];
day_first_gift_award4(_)->[].

get_need_exp4(1) -> 60;
get_need_exp4(2) -> 60;
get_need_exp4(3) -> 60;
get_need_exp4(4) -> 1000;
get_need_exp4(5) -> 1000;
get_need_exp4(6) -> 1000;
get_need_exp4(_Info)-> ?ERR("get_need_exp4_data_not_exist===>~w", [_Info]), undefined.

gte_first_gift_fid4(1) -> 1;
gte_first_gift_fid4(2) -> 1;
gte_first_gift_fid4(3) -> 1;
gte_first_gift_fid4(4) -> 2;
gte_first_gift_fid4(5) -> 2;
gte_first_gift_fid4(6) -> 2;
gte_first_gift_fid4(_Info)-> ?ERR("gte_first_gift_fid4_data_not_exist===>~w", [_Info]), undefined.

day_first_gift_list_new()->[1, 2, 3, 4, 5, 6].

day_first_gift_award_new(1) -> [{10403,1},{10001,100}];
day_first_gift_award_new(2) -> [{40108,1},{40208,1}];
day_first_gift_award_new(3) -> [{40308,1},{40408,1}];
day_first_gift_award_new(4) -> [{40111,1},{40211,1}];
day_first_gift_award_new(5) -> [{40311,1},{14001,1}];
day_first_gift_award_new(6) -> [{40411,1},{14001,2}];
day_first_gift_award_new(_)->[].

get_need_exp_new(1) -> 60;
get_need_exp_new(2) -> 60;
get_need_exp_new(3) -> 60;
get_need_exp_new(4) -> 1000;
get_need_exp_new(5) -> 1000;
get_need_exp_new(6) -> 1000;
get_need_exp_new(_Info)-> ?ERR("get_need_exp_new_data_not_exist===>~w", [_Info]), undefined.

gte_first_gift_fid_new(1) -> 1;
gte_first_gift_fid_new(2) -> 1;
gte_first_gift_fid_new(3) -> 1;
gte_first_gift_fid_new(4) -> 2;
gte_first_gift_fid_new(5) -> 2;
gte_first_gift_fid_new(6) -> 2;
gte_first_gift_fid_new(_Info)-> ?ERR("gte_first_gift_fid_new_data_not_exist===>~w", [_Info]), undefined.

day_gift(301) -> {201, 3, 0};
day_gift(302) -> {202, 3, 1};
day_gift(303) -> {203, 3, 2};
day_gift(_)->undefined.

day_gift_open_id(0) ->   [201, 202, 203];
day_gift_open_id(_)->undefined.

day_gift_reward({201, Lev}) when Lev >= 1 andalso Lev =< 60 -> [{3,20},{37001,3},{10002,3},{22,200000}];
day_gift_reward({201, Lev}) when Lev >= 61 andalso Lev =< 79 -> [{3,20},{37001,3},{10002,3},{10450,20}];
day_gift_reward({201, Lev}) when Lev >= 80 andalso Lev =< 89 -> [{3,20},{37001,3},{10002,3},{10040,2}];
day_gift_reward({201, Lev}) when Lev >= 90 andalso Lev =< 119 -> [{3,20},{37001,3},{10002,3},{17009,2}];
day_gift_reward({201, Lev}) when Lev >= 120 andalso Lev =< 300 -> [{3,20},{37001,3},{10002,3},{28,5}];
day_gift_reward({202, Lev}) when Lev >= 1 andalso Lev =< 60 -> [{3,120},{10403,1},{10002,6},{22,500000}];
day_gift_reward({202, Lev}) when Lev >= 61 andalso Lev =< 79 -> [{3,120},{10403,1},{10002,6},{10450,100}];
day_gift_reward({202, Lev}) when Lev >= 80 andalso Lev =< 89 -> [{3,120},{10403,1},{10002,6},{10040,6}];
day_gift_reward({202, Lev}) when Lev >= 90 andalso Lev =< 119 -> [{3,120},{10403,1},{10002,6},{17009,10}];
day_gift_reward({202, Lev}) when Lev >= 120 andalso Lev =< 300 -> [{3,120},{10403,1},{10002,6},{28,20}];
day_gift_reward({203, Lev}) when Lev >= 1 andalso Lev =< 60 -> [{3,240},{10403,2},{37001,8},{22,800000}];
day_gift_reward({203, Lev}) when Lev >= 61 andalso Lev =< 79 -> [{3,240},{10403,2},{37001,8},{10450,200}];
day_gift_reward({203, Lev}) when Lev >= 80 andalso Lev =< 89 -> [{3,240},{10403,2},{37001,8},{10040,12}];
day_gift_reward({203, Lev}) when Lev >= 90 andalso Lev =< 119 -> [{3,240},{10403,2},{37001,8},{17009,20}];
day_gift_reward({203, Lev}) when Lev >= 120 andalso Lev =< 300 -> [{3,240},{10403,2},{37001,8},{28,40}];
day_gift_reward(_Info)-> ?ERR("day_gift_reward_data_not_exist===>~w", [_Info]), undefined.

get_vip_ext({1, 0}) -> [{3,1},{37001,1}];
get_vip_ext({1, 1}) -> [{3,20},{37001,1}];
get_vip_ext({1, 2}) -> [{3,40},{37001,1}];
get_vip_ext({1, 3}) -> [{3,60},{37001,1}];
get_vip_ext({1, 4}) -> [{3,80},{37001,1}];
get_vip_ext({1, 5}) -> [{3,100},{37001,2}];
get_vip_ext({1, 6}) -> [{3,110},{29905,1}];
get_vip_ext({1, 7}) -> [{3,120},{29905,1}];
get_vip_ext({1, 8}) -> [{3,130},{29905,1}];
get_vip_ext({1, 9}) -> [{3,140},{29905,1}];
get_vip_ext({1, 10}) -> [{3,150},{29905,2}];
get_vip_ext({1, 11}) -> [{3,160},{29905,2}];
get_vip_ext({1, 12}) -> [{3,170},{29905,2}];
get_vip_ext({1, 13}) -> [{3,180},{29905,2}];
get_vip_ext({1, 14}) -> [{3,190},{29905,2}];
get_vip_ext({1, 15}) -> [{3,200},{29905,2}];
get_vip_ext(_)->[].

day_charge_reward(OpenDay) when OpenDay >= 1 andalso OpenDay =< 7 -> [{72003,1},{10403,1},{3,200},{39083,1}];
day_charge_reward(OpenDay) when OpenDay >= 8 andalso OpenDay =< 15 -> [{72003,1},{10403,1},{3,200},{39084,1}];
day_charge_reward(OpenDay) when OpenDay >= 16 andalso OpenDay =< 30 -> [{72003,1},{10403,1},{3,200},{39085,1}];
day_charge_reward(OpenDay) when OpenDay >= 31 andalso OpenDay =< 60 -> [{72003,1},{10403,1},{3,200},{39086,1}];
day_charge_reward(OpenDay) when OpenDay >= 61 andalso OpenDay =< 120 -> [{72003,1},{10403,1},{3,200},{39087,1}];
day_charge_reward(OpenDay) when OpenDay >= 121 andalso OpenDay =< 150 -> [{72003,1},{10403,1},{3,200},{39088,1}];
day_charge_reward(OpenDay) when OpenDay >= 151 andalso OpenDay =< 9999 -> [{72003,1},{10403,1},{3,200},{39089,1}];
day_charge_reward(_Info)-> ?ERR("day_charge_reward_data_not_exist===>~w", [_Info]), undefined.