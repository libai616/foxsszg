%%----------------------------------------------------
%% 此文件由数据工具生成 gift_data.xml
%% 礼包配置数据
%%----------------------------------------------------
-module(gift_data).
-export([
	get/1,
	rand_list/1,
	chose_list/1,
	sort_id_list/1,
	get_week_reward/1,
	get_week_mail_reward/1,
	get_week_mail_day/1
]).
-include("common.hrl").
-include("gift.hrl").

get(10995) -> 
	#gift_data{
		id = 10995
		,name = ?T("紫色珍宝礼包")
		,rand_num = 1
	};
get(10996) -> 
	#gift_data{
		id = 10996
		,name = ?T("橙色珍宝礼包")
		,rand_num = 1
	};
get(10200) -> 
	#gift_data{
		id = 10200
		,name = ?T("竞技宝箱")
		,items = [{8,300}]
	};
get(10201) -> 
	#gift_data{
		id = 10201
		,name = ?T("战神宝箱")
		,items = [{8,600}]
	};
get(908) -> 
	#gift_data{
		id = 908
		,name = ?T("普通礼包")
		,items = [{900,1},{901,1},{902,1},{903,1},{904,1},{10102,100}]
		,rand_num = 1
	};
get(10204) -> 
	#gift_data{
		id = 10204
		,name = ?T("高级礼包")
		,rand_num = 1
	};
get(10301) -> 
	#gift_data{
		id = 10301
		,name = ?T("冠军之心")
		,notice_items = [{29905,50},10453]
		,rand_num = 1
	};
get(10407) -> 
	#gift_data{
		id = 10407
		,name = ?T("限定召唤卷")
		,items = [{10408,1}]
	};
get(10499) -> 
	#gift_data{
		id = 10499
		,name = ?T("随机技能书")
		,rand_num = 1
	};
get(16201) -> 
	#gift_data{
		id = 16201
		,name = ?T("随机觉醒符石")
		,rand_num = 1
	};
get(16202) -> 
	#gift_data{
		id = 16202
		,name = ?T("自选觉醒符石礼包")
	};
get(30000) -> 
	#gift_data{
		id = 30000
		,name = ?T("超值经验礼包")
		,items = [{10007,100},{10008,50},{10009,8}]
	};
get(30001) -> 
	#gift_data{
		id = 30001
		,name = ?T("超值精炼礼包")
		,items = [{10102,1000}]
	};
get(30002) -> 
	#gift_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,notice_items = [10500,10501,10504,10505,10526,10527,10531]
		,rand_num = 1
	};
get(30003) -> 
	#gift_data{
		id = 30003
		,name = ?T("星命提升礼包")
		,items = [{10301,5000}]
		,rand_num = 1
	};
get(30004) -> 
	#gift_data{
		id = 30004
		,name = ?T("神器超值礼包")
		,items = [{10430,1}]
		,notice_items = [10420,10421]
		,rand_num = 1
	};
get(30005) -> 
	#gift_data{
		id = 30005
		,name = ?T("随机阵法书礼包")
		,rand_num = 1
	};
get(30006) -> 
	#gift_data{
		id = 30006
		,name = ?T("圣器精华礼包")
		,items = [{72001,30}]
	};
get(30007) -> 
	#gift_data{
		id = 30007
		,name = ?T("橙装碎片宝盒")
		,items = [{13,20}]
	};
get(30008) -> 
	#gift_data{
		id = 30008
		,name = ?T("精炼石袋子")
		,items = [{10102,100}]
	};
get(30009) -> 
	#gift_data{
		id = 30009
		,name = ?T("精炼宝盒")
		,items = [{10102,500}]
	};
get(30011) -> 
	#gift_data{
		id = 30011
		,name = ?T("白羊座红色命格")
		,items = [{60040,1},{60041,1},{60042,1},{60043,1}]
	};
get(30012) -> 
	#gift_data{
		id = 30012
		,name = ?T("金牛座红色命格")
		,items = [{60140,1},{60141,1},{60142,1},{60143,1}]
	};
get(30013) -> 
	#gift_data{
		id = 30013
		,name = ?T("双子座红色命格")
		,items = [{60240,1},{60241,1},{60242,1},{60243,1}]
	};
get(30014) -> 
	#gift_data{
		id = 30014
		,name = ?T("巨蟹座红色命格")
		,items = [{60340,1},{60341,1},{60342,1},{60343,1}]
	};
get(30016) -> 
	#gift_data{
		id = 30016
		,name = ?T("白羊座紫色命格")
		,items = [{60020,1},{60021,1},{60022,1},{60023,1}]
	};
get(30017) -> 
	#gift_data{
		id = 30017
		,name = ?T("金牛座紫色命格")
		,items = [{60120,1},{60121,1},{60122,1},{60123,1}]
	};
get(30018) -> 
	#gift_data{
		id = 30018
		,name = ?T("双子座紫色命格")
		,items = [{60220,1},{60221,1},{60222,1},{60223,1}]
	};
get(30020) -> 
	#gift_data{
		id = 30020
		,name = ?T("白羊座红色命格")
		,items = [{60030,1},{60031,1},{60032,1},{60033,1}]
	};
get(30021) -> 
	#gift_data{
		id = 30021
		,name = ?T("金牛座红色命格")
		,items = [{60130,1},{60131,1},{60132,1},{60133,1}]
	};
get(30022) -> 
	#gift_data{
		id = 30022
		,name = ?T("双子座红色命格")
		,items = [{60230,1},{60231,1},{60232,1},{60233,1}]
	};
get(30023) -> 
	#gift_data{
		id = 30023
		,name = ?T("巨蟹座红色命格")
		,items = [{60330,1},{60331,1},{60332,1},{60333,1}]
	};
get(30024) -> 
	#gift_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,rand_num = 1
	};
get(30025) -> 
	#gift_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,rand_num = 1
	};
get(30026) -> 
	#gift_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,rand_num = 1
	};
get(30027) -> 
	#gift_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,rand_num = 1
	};
get(30028) -> 
	#gift_data{
		id = 30028
		,name = ?T("随机2阶橙装礼包")
		,rand_num = 1
	};
get(30029) -> 
	#gift_data{
		id = 30029
		,name = ?T("随机3阶橙装礼包")
		,rand_num = 1
	};
get(30030) -> 
	#gift_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,rand_num = 1
	};
get(30031) -> 
	#gift_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,rand_num = 1
	};
get(30050) -> 
	#gift_data{
		id = 30050
		,name = ?T("英雄升星红钻包")
		,items = [{4,280}]
	};
get(30051) -> 
	#gift_data{
		id = 30051
		,name = ?T("绝版头像蓝钻包")
		,items = [{3,400}]
	};
get(30052) -> 
	#gift_data{
		id = 30052
		,name = ?T("极品橙武蓝钻包")
		,items = [{3,800}]
	};
get(30053) -> 
	#gift_data{
		id = 30053
		,name = ?T("英雄升星红钻包")
		,items = [{4,280}]
	};
get(30054) -> 
	#gift_data{
		id = 30054
		,name = ?T("英雄升星红钻包")
		,items = [{4,280}]
	};
get(30100) -> 
	#gift_data{
		id = 30100
		,name = ?T("英雄技能符石礼包")
		,items = [{10030,1}]
		,rand_num = 1
	};
get(30110) -> 
	#gift_data{
		id = 30110
		,name = ?T("帮会技能晶石礼包")
		,rand_num = 1
	};
get(30150) -> 
	#gift_data{
		id = 30150
		,name = ?T("S级星灵礼包")
		,rand_num = 1
	};
get(30151) -> 
	#gift_data{
		id = 30151
		,name = ?T("SS级星灵礼包")
		,rand_num = 1
	};
get(30152) -> 
	#gift_data{
		id = 30152
		,name = ?T("A级星灵礼包")
		,rand_num = 1
	};
get(30153) -> 
	#gift_data{
		id = 30153
		,name = ?T("S级月曜礼包")
		,rand_num = 1
	};
get(30154) -> 
	#gift_data{
		id = 30154
		,name = ?T("SS级月曜礼包")
		,rand_num = 1
	};
get(30155) -> 
	#gift_data{
		id = 30155
		,name = ?T("S级神圣礼包")
		,rand_num = 1
	};
get(30156) -> 
	#gift_data{
		id = 30156
		,name = ?T("SS级神圣礼包")
		,rand_num = 1
	};
get(30200) -> 
	#gift_data{
		id = 30200
		,name = ?T("30级橙装四件套")
		,items = [{44103,1},{44203,1},{44303,1},{44403,1}]
	};
get(30201) -> 
	#gift_data{
		id = 30201
		,name = ?T("20级橙装四件套")
		,items = [{44102,1},{44202,1},{44302,1},{44402,1}]
	};
get(30202) -> 
	#gift_data{
		id = 30202
		,name = ?T("40级橙装四件套")
		,items = [{44104,1},{44204,1},{44304,1},{44404,1}]
	};
get(30203) -> 
	#gift_data{
		id = 30203
		,name = ?T("50级橙装四件套")
		,items = [{44105,1},{44205,1},{44305,1},{44405,1}]
	};
get(30204) -> 
	#gift_data{
		id = 30204
		,name = ?T("60级橙装四件套")
		,items = [{44106,1},{44206,1},{44306,1},{44406,1}]
	};
get(30300) -> 
	#gift_data{
		id = 30300
		,name = ?T("宝石礼包")
		,items = [{70003,5}]
	};
get(30301) -> 
	#gift_data{
		id = 30301
		,name = ?T("特惠金币礼包")
		,items = [{1,66666},{10004,1}]
		,rand_type = 1
		,rand_num = 5
	};
get(30302) -> 
	#gift_data{
		id = 30302
		,name = ?T("大袋金币")
		,items = [{1,3000}]
		,rand_type = 1
		,rand_num = 5
	};
get(30303) -> 
	#gift_data{
		id = 30303
		,name = ?T("小袋金币")
		,items = [{1,1000}]
	};
get(30304) -> 
	#gift_data{
		id = 30304
		,name = ?T("特大袋金币")
		,items = [{1,9000}]
	};
get(30305) -> 
	#gift_data{
		id = 30305
		,name = ?T("大袋银币")
		,items = [{2,300000}]
	};
get(30306) -> 
	#gift_data{
		id = 30306
		,name = ?T("特大袋银币")
		,items = [{2,900000}]
	};
get(30307) -> 
	#gift_data{
		id = 30307
		,name = ?T("圣器飞升宝盒")
		,items = [{72001,5}]
	};
get(30308) -> 
	#gift_data{
		id = 30308
		,name = ?T("冒险笔记")
		,items = [{7,1000}]
	};
get(30309) -> 
	#gift_data{
		id = 30309
		,name = ?T("冒险宝典")
		,items = [{7,3000}]
	};
get(30310) -> 
	#gift_data{
		id = 30310
		,name = ?T("星命精华袋")
		,items = [{10301,500}]
	};
get(30311) -> 
	#gift_data{
		id = 30311
		,name = ?T("星命典藏礼盒")
		,items = [{10301,2000}]
	};
get(30312) -> 
	#gift_data{
		id = 30312
		,name = ?T("星灵石")
		,items = [{18,1000}]
	};
get(30350) -> 
	#gift_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,notice_items = [30400]
		,rand_num = 1
	};
get(30351) -> 
	#gift_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,notice_items = [30400,10310,10401,60020,60021,60022,60023,60120,60121,60122,60123,60220,60221,60222,60223]
		,rand_num = 1
	};
get(30400) -> 
	#gift_data{
		id = 30400
		,name = ?T("百万银币")
		,items = [{2,1000000}]
	};
get(30401) -> 
	#gift_data{
		id = 30401
		,name = ?T("阵法书自选礼包")
		,rand_num = 1
	};
get(31000) -> 
	#gift_data{
		id = 31000
		,name = ?T("星灵碎片礼包")
		,rand_num = 1
	};
get(31001) -> 
	#gift_data{
		id = 31001
		,name = ?T("SS星灵碎片礼包")
		,rand_num = 1
	};
get(31002) -> 
	#gift_data{
		id = 31002
		,name = ?T("月曜碎片礼包")
		,rand_num = 1
	};
get(31003) -> 
	#gift_data{
		id = 31003
		,name = ?T("SS月曜碎片礼包")
		,rand_num = 1
	};
get(31004) -> 
	#gift_data{
		id = 31004
		,name = ?T("神圣碎片礼包")
		,rand_num = 1
	};
get(31005) -> 
	#gift_data{
		id = 31005
		,name = ?T("SS神圣碎片礼包")
		,rand_num = 1
	};
get(32000) -> 
	#gift_data{
		id = 32000
		,name = ?T("初级宝石碎片礼包")
		,items = [{70003,1}]
		,rand_num = 1
	};
get(32001) -> 
	#gift_data{
		id = 32001
		,name = ?T("高级宝石碎片礼包")
		,items = [{70003,9}]
		,rand_num = 1
	};
get(32002) -> 
	#gift_data{
		id = 32002
		,name = ?T("中级宝石碎片礼包")
		,items = [{70003,3}]
		,rand_num = 1
	};
get(32050) -> 
	#gift_data{
		id = 32050
		,name = ?T("秘宝碎片礼包")
		,rand_num = 1
	};
get(33000) -> 
	#gift_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,notice_items = [10420,10421,10430,10431]
		,rand_num = 1
	};
get(33001) -> 
	#gift_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,notice_items = [10420,10421,10430,10431]
		,rand_num = 1
	};
get(33002) -> 
	#gift_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,notice_items = [10430,10431]
		,rand_num = 1
	};
get(34001) -> 
	#gift_data{
		id = 34001
		,name = ?T("4阶橙装礼盒")
		,rand_num = 1
	};
get(34002) -> 
	#gift_data{
		id = 34002
		,name = ?T("5阶橙装礼盒")
		,rand_num = 1
	};
get(34003) -> 
	#gift_data{
		id = 34003
		,name = ?T("6阶橙装礼盒")
		,rand_num = 1
	};
get(34004) -> 
	#gift_data{
		id = 34004
		,name = ?T("高级宝石碎片礼包")
		,items = [{70003,9}]
	};
get(34005) -> 
	#gift_data{
		id = 34005
		,name = ?T("上级宝石碎片礼包")
		,items = [{70003,27}]
	};
get(34006) -> 
	#gift_data{
		id = 34006
		,name = ?T("顶级宝石碎片礼包")
		,items = [{70003,81}]
	};
get(34007) -> 
	#gift_data{
		id = 34007
		,name = ?T("紫色圣器礼盒")
		,rand_num = 1
	};
get(34008) -> 
	#gift_data{
		id = 34008
		,name = ?T("橙色圣器礼盒")
		,rand_num = 1
	};
get(34009) -> 
	#gift_data{
		id = 34009
		,name = ?T("随机神将礼包")
		,notice_items = [28001,28002]
		,rand_num = 1
	};
get(34010) -> 
	#gift_data{
		id = 34010
		,name = ?T("8阶橙装礼盒")
		,rand_num = 1
	};
get(34011) -> 
	#gift_data{
		id = 34011
		,name = ?T("初级突破礼包")
		,rand_num = 1
	};
get(34012) -> 
	#gift_data{
		id = 34012
		,name = ?T("中级突破礼包")
		,rand_num = 1
	};
get(34013) -> 
	#gift_data{
		id = 34013
		,name = ?T("7阶橙装礼盒")
		,rand_num = 1
	};
get(34014) -> 
	#gift_data{
		id = 34014
		,name = ?T("9阶橙装礼盒")
		,rand_num = 1
	};
get(35001) -> 
	#gift_data{
		id = 35001
		,name = ?T("神将碎片自选礼包")
	};
get(35010) -> 
	#gift_data{
		id = 35010
		,name = ?T("圣魂之灵宝盒")
		,rand_num = 1
	};
get(35011) -> 
	#gift_data{
		id = 35011
		,name = ?T("圣魄之灵宝盒")
		,rand_num = 1
	};
get(35012) -> 
	#gift_data{
		id = 35012
		,name = ?T("圣意之灵宝盒")
		,rand_num = 1
	};
get(35013) -> 
	#gift_data{
		id = 35013
		,name = ?T("圣念之灵宝盒")
		,rand_num = 1
	};
get(35020) -> 
	#gift_data{
		id = 35020
		,name = ?T("圣魂之灵神盒")
		,rand_num = 1
	};
get(35021) -> 
	#gift_data{
		id = 35021
		,name = ?T("圣魄之灵神盒")
		,rand_num = 1
	};
get(35022) -> 
	#gift_data{
		id = 35022
		,name = ?T("圣意之灵神盒")
		,rand_num = 1
	};
get(35023) -> 
	#gift_data{
		id = 35023
		,name = ?T("圣念之灵神盒")
		,rand_num = 1
	};
get(35100) -> 
	#gift_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,rand_num = 1
	};
get(35111) -> 
	#gift_data{
		id = 35111
		,name = ?T("中品宝石矿")
		,items = [{70003,10}]
	};
get(35112) -> 
	#gift_data{
		id = 35112
		,name = ?T("上品宝石矿")
		,items = [{70003,30}]
	};
get(35113) -> 
	#gift_data{
		id = 35113
		,name = ?T("极品宝石矿")
		,items = [{70003,50}]
	};
get(36001) -> 
	#gift_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,rand_num = 1
	};
get(36002) -> 
	#gift_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,notice_items = [71020,71021,71022,71023,71030,71031,71032,71033]
		,rand_num = 1
	};
get(36003) -> 
	#gift_data{
		id = 36003
		,name = ?T("帮会战安慰宝箱")
		,notice_items = [71020,71021,71022,71023]
		,rand_num = 1
	};
get(37006) -> 
	#gift_data{
		id = 37006
		,name = ?T("夺宝币")
		,items = [{3,10}]
	};
get(37008) -> 
	#gift_data{
		id = 37008
		,name = ?T("松果币")
		,items = [{3,10}]
	};
get(37010) -> 
	#gift_data{
		id = 37010
		,name = ?T("中国结")
		,items = [{1,20000}]
	};
get(37011) -> 
	#gift_data{
		id = 37011
		,name = ?T("玫瑰之钥")
		,items = [{1,200}]
	};
get(10402) -> 
	#gift_data{
		id = 10402
		,name = ?T("五连召唤券")
	};
get(99000) -> 
	#gift_data{
		id = 99000
		,name = ?T("投资计划")
		,items = [{3,888},{4,4028},{1,270000}]
	};
get(38010) -> 
	#gift_data{
		id = 38010
		,name = ?T("先知水晶礼包")
		,items = [{14001,3},{10001,1000},{1,100000}]
	};
get(38020) -> 
	#gift_data{
		id = 38020
		,name = ?T("快速作战特权礼包")
		,items = [{30053,1},{10403,10},{10001,1000}]
	};
get(38030) -> 
	#gift_data{
		id = 38030
		,name = ?T("远航高级特权礼包")
		,items = [{30054,1},{10403,5},{10001,300}]
	};
get(38040) -> 
	#gift_data{
		id = 38040
		,name = ?T("远航豪华特权礼包")
		,items = [{30055,1},{14001,1},{10403,10}]
	};
get(38041) -> 
	#gift_data{
		id = 38041
		,name = ?T("幸运探宝礼包")
		,rand_num = 1
	};
get(38042) -> 
	#gift_data{
		id = 38042
		,name = ?T("高级探宝礼包")
		,rand_num = 1
	};
get(38101) -> 
	#gift_data{
		id = 38101
		,name = ?T("3星橙装礼包")
		,rand_num = 1
	};
get(38051) -> 
	#gift_data{
		id = 38051
		,name = ?T("随机红装礼包")
		,rand_num = 1
	};
get(38061) -> 
	#gift_data{
		id = 38061
		,name = ?T("随机2星红装礼包")
		,rand_num = 1
	};
get(38071) -> 
	#gift_data{
		id = 38071
		,name = ?T("随机3星红装礼包")
		,rand_num = 1
	};
get(38080) -> 
	#gift_data{
		id = 38080
		,name = ?T("随机橙装礼包")
		,rand_num = 1
	};
get(38081) -> 
	#gift_data{
		id = 38081
		,name = ?T("随机2星橙装礼包")
		,rand_num = 1
	};
get(38091) -> 
	#gift_data{
		id = 38091
		,name = ?T("随机3星橙装礼包")
		,rand_num = 1
	};
get(38092) -> 
	#gift_data{
		id = 38092
		,name = ?T("随机4星橙装礼包")
		,rand_num = 1
	};
get(38093) -> 
	#gift_data{
		id = 38093
		,name = ?T("珍稀橙装套")
		,items = [{40108,1},{40208,1},{40308,1},{40408,1}]
	};
get(39000) -> 
	#gift_data{
		id = 39000
		,name = ?T("幸运宝盒")
		,rand_num = 1
	};
get(39001) -> 
	#gift_data{
		id = 39001
		,name = ?T("幸运召唤福袋")
		,rand_num = 1
	};
get(39002) -> 
	#gift_data{
		id = 39002
		,name = ?T("英雄碎片福袋")
		,rand_num = 1
	};
get(39003) -> 
	#gift_data{
		id = 39003
		,name = ?T("自然英雄碎片福袋")
		,rand_num = 1
	};
get(39004) -> 
	#gift_data{
		id = 39004
		,name = ?T("水系英雄碎片福袋")
		,rand_num = 1
	};
get(39005) -> 
	#gift_data{
		id = 39005
		,name = ?T("火系英雄碎片福袋")
		,rand_num = 1
	};
get(39006) -> 
	#gift_data{
		id = 39006
		,name = ?T("先知召唤福袋")
		,rand_num = 1
	};
get(39007) -> 
	#gift_data{
		id = 39007
		,name = ?T("寻宝达人福袋")
		,rand_num = 1
	};
get(39008) -> 
	#gift_data{
		id = 39008
		,name = ?T("豪华自选材料包")
	};
get(39009) -> 
	#gift_data{
		id = 39009
		,name = ?T("尊享自选材料包")
	};
get(39010) -> 
	#gift_data{
		id = 39010
		,name = ?T("圣物结晶随机礼包")
		,rand_num = 1
	};
get(39011) -> 
	#gift_data{
		id = 39011
		,name = ?T("限定召唤福袋")
		,rand_num = 1
	};
get(39012) -> 
	#gift_data{
		id = 39012
		,name = ?T("星辰钥匙福袋")
		,rand_num = 1
	};
get(39013) -> 
	#gift_data{
		id = 39013
		,name = ?T("春日钻石福袋")
		,rand_num = 1
	};
get(39014) -> 
	#gift_data{
		id = 39014
		,name = ?T("春日钻石礼盒")
		,rand_num = 1
	};
get(39015) -> 
	#gift_data{
		id = 39015
		,name = ?T("春日钻石补给箱")
		,rand_num = 1
	};
get(39016) -> 
	#gift_data{
		id = 39016
		,name = ?T("春日钻石宝藏")
		,rand_num = 1
	};
get(39017) -> 
	#gift_data{
		id = 39017
		,name = ?T("春日暖阳礼包")
		,rand_num = 1
	};
get(39018) -> 
	#gift_data{
		id = 39018
		,name = ?T("春日暖心福利")
		,rand_num = 1
	};
get(39019) -> 
	#gift_data{
		id = 39019
		,name = ?T("幸运福蛋")
		,rand_num = 1
	};
get(39020) -> 
	#gift_data{
		id = 39020
		,name = ?T("天使降临福袋")
		,rand_num = 1
	};
get(39021) -> 
	#gift_data{
		id = 39021
		,name = ?T("先知珍宝福袋")
		,rand_num = 1
	};
get(39022) -> 
	#gift_data{
		id = 39022
		,name = ?T("2星2阶套装礼盒")
		,rand_num = 1
	};
get(39023) -> 
	#gift_data{
		id = 39023
		,name = ?T("2星2阶狂怒套")
		,items = [{2020201,1},{2020202,1},{2020203,1},{2020204,1}]
	};
get(39024) -> 
	#gift_data{
		id = 39024
		,name = ?T("2星2阶斗志套")
		,items = [{3020201,1},{3020202,1},{3020203,1},{3020204,1}]
	};
get(39025) -> 
	#gift_data{
		id = 39025
		,name = ?T("2星2阶灵域套")
		,items = [{4020201,1},{4020202,1},{4020203,1},{4020204,1}]
	};
get(39027) -> 
	#gift_data{
		id = 39027
		,name = ?T("精英自选礼")
	};
get(39028) -> 
	#gift_data{
		id = 39028
		,name = ?T("清凉一夏礼包")
		,rand_num = 1
	};
get(39029) -> 
	#gift_data{
		id = 39029
		,name = ?T("盛夏之约礼包")
		,rand_num = 1
	};
get(39030) -> 
	#gift_data{
		id = 39030
		,name = ?T("魔狼宝藏")
		,rand_num = 1
	};
get(39031) -> 
	#gift_data{
		id = 39031
		,name = ?T("金蛋好礼")
		,rand_num = 1
	};
get(39032) -> 
	#gift_data{
		id = 39032
		,name = ?T("巨镰之礼")
		,rand_num = 1
	};
get(39033) -> 
	#gift_data{
		id = 39033
		,name = ?T("夏日皮肤礼包")
		,items = [{23007,1}]
	};
get(39034) -> 
	#gift_data{
		id = 39034
		,name = ?T("粽夏之礼")
		,rand_num = 1
	};
get(39035) -> 
	#gift_data{
		id = 39035
		,name = ?T("5星碎片礼盒")
		,rand_num = 1
	};
get(39036) -> 
	#gift_data{
		id = 39036
		,name = ?T("松果宝盒")
		,rand_num = 1
	};
get(39037) -> 
	#gift_data{
		id = 39037
		,name = ?T("幸运精英宝盒")
		,rand_num = 1
	};
get(39038) -> 
	#gift_data{
		id = 39038
		,name = ?T("庆典礼盒")
		,rand_num = 1
	};
get(39039) -> 
	#gift_data{
		id = 39039
		,name = ?T("强力英雄自选礼盒")
	};
get(39040) -> 
	#gift_data{
		id = 39040
		,name = ?T("三系英雄自选礼盒")
	};
get(39041) -> 
	#gift_data{
		id = 39041
		,name = ?T("天籁之音")
		,rand_num = 1
	};
get(39042) -> 
	#gift_data{
		id = 39042
		,name = ?T("七夕臻礼")
		,items = [{200413,1},{200414,1}]
	};
get(39043) -> 
	#gift_data{
		id = 39043
		,name = ?T("三昧真火礼包")
		,rand_num = 1
	};
get(39044) -> 
	#gift_data{
		id = 39044
		,name = ?T("玉兔宝盒")
		,rand_num = 1
	};
get(39045) -> 
	#gift_data{
		id = 39045
		,name = ?T("双蛋黄莲蓉月饼")
		,rand_num = 1
	};
get(39046) -> 
	#gift_data{
		id = 39046
		,name = ?T("绝黯之礼")
		,rand_num = 1
	};
get(39047) -> 
	#gift_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,rand_num = 1
	};
get(39048) -> 
	#gift_data{
		id = 39048
		,name = ?T("月神礼盒")
		,rand_num = 1
	};
get(39049) -> 
	#gift_data{
		id = 39049
		,name = ?T("幸运钻石福袋")
		,rand_num = 1
	};
get(39050) -> 
	#gift_data{
		id = 39050
		,name = ?T("小鬼南瓜礼包")
		,rand_num = 1
	};
get(39051) -> 
	#gift_data{
		id = 39051
		,name = ?T("精灵扭蛋礼包")
		,rand_num = 1
	};
get(39052) -> 
	#gift_data{
		id = 39052
		,name = ?T("百万金币礼盒")
		,items = [{1,1000000}]
	};
get(39053) -> 
	#gift_data{
		id = 39053
		,name = ?T("精英召唤礼包")
		,rand_num = 1
	};
get(39054) -> 
	#gift_data{
		id = 39054
		,name = ?T("高级召唤礼包")
		,rand_num = 1
	};
get(39055) -> 
	#gift_data{
		id = 39055
		,name = ?T("守护之礼")
		,rand_num = 1
	};
get(39056) -> 
	#gift_data{
		id = 39056
		,name = ?T("橙色精灵自选礼盒")
	};
get(39057) -> 
	#gift_data{
		id = 39057
		,name = ?T("感恩宴礼")
		,rand_num = 1
	};
get(39058) -> 
	#gift_data{
		id = 39058
		,name = ?T("极品五星神装自选礼包")
	};
get(39059) -> 
	#gift_data{
		id = 39059
		,name = ?T("回归福袋")
		,rand_num = 1
	};
get(39060) -> 
	#gift_data{
		id = 39060
		,name = ?T("英雄祈愿自选礼盒")
	};
get(39061) -> 
	#gift_data{
		id = 39061
		,name = ?T("时光漂流分享礼包")
		,rand_num = 1
	};
get(39063) -> 
	#gift_data{
		id = 39063
		,name = ?T("幸运宝袋")
		,rand_num = 1
	};
get(39062) -> 
	#gift_data{
		id = 39062
		,name = ?T("欧皇礼盒")
		,rand_num = 1
	};
get(39064) -> 
	#gift_data{
		id = 39064
		,name = ?T("圣诞礼盒")
		,rand_num = 1
	};
get(39065) -> 
	#gift_data{
		id = 39065
		,name = ?T("岁初礼盒")
		,items = [{3,188},{10403,1}]
	};
get(39066) -> 
	#gift_data{
		id = 39066
		,name = ?T("新年礼盒")
		,rand_num = 1
	};
get(39068) -> 
	#gift_data{
		id = 39068
		,name = ?T("恭贺新禧VIP礼盒")
		,items = [{10403,2},{10450,1000},{1,1880000}]
	};
get(39069) -> 
	#gift_data{
		id = 39069
		,name = ?T("新春利是")
		,rand_num = 1
	};
get(39070) -> 
	#gift_data{
		id = 39070
		,name = ?T("天使礼盒")
		,rand_num = 1
	};
get(39071) -> 
	#gift_data{
		id = 39071
		,name = ?T("新春宝箱")
		,rand_num = 1
	};
get(39072) -> 
	#gift_data{
		id = 39072
		,name = ?T("新春福袋")
		,rand_num = 1
	};
get(39073) -> 
	#gift_data{
		id = 39073
		,name = ?T("幸运碎片礼盒")
		,rand_num = 1
	};
get(39074) -> 
	#gift_data{
		id = 39074
		,name = ?T("精英碎片礼盒")
		,rand_num = 1
	};
get(39075) -> 
	#gift_data{
		id = 39075
		,name = ?T("春节礼包")
		,items = [{10403,2},{10450,1000},{1,1880000}]
	};
get(39076) -> 
	#gift_data{
		id = 39076
		,name = ?T("精英碎片宝盒")
		,rand_num = 1
	};
get(39077) -> 
	#gift_data{
		id = 39077
		,name = ?T("甜蜜礼盒")
		,rand_num = 1
	};
get(39079) -> 
	#gift_data{
		id = 39079
		,name = ?T("材料自选福袋")
	};
get(39080) -> 
	#gift_data{
		id = 39080
		,name = ?T("珍稀宝盒")
		,rand_num = 1
	};
get(39081) -> 
	#gift_data{
		id = 39081
		,name = ?T("材料自选礼包")
	};
get(39083) -> 
	#gift_data{
		id = 39083
		,name = ?T("每日首充特惠礼包")
		,rand_num = 1
	};
get(39084) -> 
	#gift_data{
		id = 39084
		,name = ?T("每日首充幸运礼包")
		,rand_num = 1
	};
get(39085) -> 
	#gift_data{
		id = 39085
		,name = ?T("每日首充精英礼包")
		,rand_num = 1
	};
get(39086) -> 
	#gift_data{
		id = 39086
		,name = ?T("每日首充高级礼包")
		,rand_num = 1
	};
get(39087) -> 
	#gift_data{
		id = 39087
		,name = ?T("每日首充特级礼包")
		,rand_num = 1
	};
get(39088) -> 
	#gift_data{
		id = 39088
		,name = ?T("每日首充专属礼包")
		,rand_num = 1
	};
get(39089) -> 
	#gift_data{
		id = 39089
		,name = ?T("每日首充尊享礼包")
		,rand_num = 1
	};
get(39090) -> 
	#gift_data{
		id = 39090
		,name = ?T("精英召唤自选礼盒")
	};
get(39091) -> 
	#gift_data{
		id = 39091
		,name = ?T("森林宝盒")
		,rand_num = 1
	};
get(39092) -> 
	#gift_data{
		id = 39092
		,name = ?T("白色情人节礼盒")
		,rand_num = 1
	};
get(39094) -> 
	#gift_data{
		id = 39094
		,name = ?T("精英自选宝箱")
	};
get(39095) -> 
	#gift_data{
		id = 39095
		,name = ?T("红色5星装备自选箱")
	};
get(39096) -> 
	#gift_data{
		id = 39096
		,name = ?T("红色4星装备自选箱")
	};
get(39097) -> 
	#gift_data{
		id = 39097
		,name = ?T("红色3星装备自选箱")
	};
get(39098) -> 
	#gift_data{
		id = 39098
		,name = ?T("红色2星装备自选箱")
	};
get(39099) -> 
	#gift_data{
		id = 39099
		,name = ?T("红色1星装备自选箱")
	};
get(39100) -> 
	#gift_data{
		id = 39100
		,name = ?T("橙色4星装备自选箱")
	};
get(39101) -> 
	#gift_data{
		id = 39101
		,name = ?T("【极品】2星勇气自选神装")
	};
get(39102) -> 
	#gift_data{
		id = 39102
		,name = ?T("【极品】2星狂怒自选神装")
	};
get(39103) -> 
	#gift_data{
		id = 39103
		,name = ?T("【极品】2星斗志自选神装")
	};
get(39104) -> 
	#gift_data{
		id = 39104
		,name = ?T("【极品】2星灵咏自选神装")
	};
get(39105) -> 
	#gift_data{
		id = 39105
		,name = ?T("【极品】2星穿甲自选神装")
	};
get(39106) -> 
	#gift_data{
		id = 39106
		,name = ?T("【极品】2星破法自选神装")
	};
get(39107) -> 
	#gift_data{
		id = 39107
		,name = ?T("【极品】2星斗战自选神装")
	};
get(39108) -> 
	#gift_data{
		id = 39108
		,name = ?T("【极品】2星镇灵自选神装")
	};
get(39109) -> 
	#gift_data{
		id = 39109
		,name = ?T("【极品】2星魔甲自选神装")
	};
get(39110) -> 
	#gift_data{
		id = 39110
		,name = ?T("【极品】2星神战自选神装")
	};
get(39111) -> 
	#gift_data{
		id = 39111
		,name = ?T("【极品】2星龙威自选神装")
	};
get(39112) -> 
	#gift_data{
		id = 39112
		,name = ?T("【极品】2星神愈自选神装")
	};
get(39113) -> 
	#gift_data{
		id = 39113
		,name = ?T("【极品】2星极速自选神装")
	};
get(39114) -> 
	#gift_data{
		id = 39114
		,name = ?T("【极品】2星玄护自选神装")
	};
get(39115) -> 
	#gift_data{
		id = 39115
		,name = ?T("【极品】3星勇气自选神装")
	};
get(39116) -> 
	#gift_data{
		id = 39116
		,name = ?T("【极品】3星狂怒自选神装")
	};
get(39117) -> 
	#gift_data{
		id = 39117
		,name = ?T("【极品】3星斗志自选神装")
	};
get(39118) -> 
	#gift_data{
		id = 39118
		,name = ?T("【极品】3星灵咏自选神装")
	};
get(39119) -> 
	#gift_data{
		id = 39119
		,name = ?T("【极品】3星穿甲自选神装")
	};
get(39120) -> 
	#gift_data{
		id = 39120
		,name = ?T("【极品】3星破法自选神装")
	};
get(39121) -> 
	#gift_data{
		id = 39121
		,name = ?T("【极品】3星斗战自选神装")
	};
get(39122) -> 
	#gift_data{
		id = 39122
		,name = ?T("【极品】3星镇灵自选神装")
	};
get(39123) -> 
	#gift_data{
		id = 39123
		,name = ?T("【极品】3星魔甲自选神装")
	};
get(39124) -> 
	#gift_data{
		id = 39124
		,name = ?T("【极品】3星神战自选神装")
	};
get(39125) -> 
	#gift_data{
		id = 39125
		,name = ?T("【极品】3星龙威自选神装")
	};
get(39126) -> 
	#gift_data{
		id = 39126
		,name = ?T("【极品】3星神愈自选神装")
	};
get(39127) -> 
	#gift_data{
		id = 39127
		,name = ?T("【极品】3星极速自选神装")
	};
get(39128) -> 
	#gift_data{
		id = 39128
		,name = ?T("【极品】3星玄护自选神装")
	};
get(39129) -> 
	#gift_data{
		id = 39129
		,name = ?T("【极品】4星勇气自选神装")
	};
get(39130) -> 
	#gift_data{
		id = 39130
		,name = ?T("【极品】4星狂怒自选神装")
	};
get(39131) -> 
	#gift_data{
		id = 39131
		,name = ?T("【极品】4星斗志自选神装")
	};
get(39132) -> 
	#gift_data{
		id = 39132
		,name = ?T("【极品】4星灵咏自选神装")
	};
get(39133) -> 
	#gift_data{
		id = 39133
		,name = ?T("【极品】4星穿甲自选神装")
	};
get(39134) -> 
	#gift_data{
		id = 39134
		,name = ?T("【极品】4星破法自选神装")
	};
get(39135) -> 
	#gift_data{
		id = 39135
		,name = ?T("【极品】4星斗战自选神装")
	};
get(39136) -> 
	#gift_data{
		id = 39136
		,name = ?T("【极品】4星镇灵自选神装")
	};
get(39137) -> 
	#gift_data{
		id = 39137
		,name = ?T("【极品】4星魔甲自选神装")
	};
get(39138) -> 
	#gift_data{
		id = 39138
		,name = ?T("【极品】4星神战自选神装")
	};
get(39139) -> 
	#gift_data{
		id = 39139
		,name = ?T("【极品】4星龙威自选神装")
	};
get(39140) -> 
	#gift_data{
		id = 39140
		,name = ?T("【极品】4星神愈自选神装")
	};
get(39141) -> 
	#gift_data{
		id = 39141
		,name = ?T("【极品】4星极速自选神装")
	};
get(39142) -> 
	#gift_data{
		id = 39142
		,name = ?T("【极品】4星玄护自选神装")
	};
get(39143) -> 
	#gift_data{
		id = 39143
		,name = ?T("【极品】5星勇气自选神装")
	};
get(39144) -> 
	#gift_data{
		id = 39144
		,name = ?T("【极品】5星狂怒自选神装")
	};
get(39145) -> 
	#gift_data{
		id = 39145
		,name = ?T("【极品】5星斗志自选神装")
	};
get(39146) -> 
	#gift_data{
		id = 39146
		,name = ?T("【极品】5星灵咏自选神装")
	};
get(39147) -> 
	#gift_data{
		id = 39147
		,name = ?T("【极品】5星穿甲自选神装")
	};
get(39148) -> 
	#gift_data{
		id = 39148
		,name = ?T("【极品】5星破法自选神装")
	};
get(39149) -> 
	#gift_data{
		id = 39149
		,name = ?T("【极品】5星斗战自选神装")
	};
get(39150) -> 
	#gift_data{
		id = 39150
		,name = ?T("【极品】5星镇灵自选神装")
	};
get(39151) -> 
	#gift_data{
		id = 39151
		,name = ?T("【极品】5星魔甲自选神装")
	};
get(39152) -> 
	#gift_data{
		id = 39152
		,name = ?T("【极品】5星神战自选神装")
	};
get(39153) -> 
	#gift_data{
		id = 39153
		,name = ?T("【极品】5星龙威自选神装")
	};
get(39154) -> 
	#gift_data{
		id = 39154
		,name = ?T("【极品】5星神愈自选神装")
	};
get(39155) -> 
	#gift_data{
		id = 39155
		,name = ?T("【极品】5星极速自选神装")
	};
get(39156) -> 
	#gift_data{
		id = 39156
		,name = ?T("【极品】5星玄护自选神装")
	};
get(39157) -> 
	#gift_data{
		id = 39157
		,name = ?T("5系英雄碎片自选宝箱")
	};
get(39158) -> 
	#gift_data{
		id = 39158
		,name = ?T("自选信物")
	};
get(39159) -> 
	#gift_data{
		id = 39159
		,name = ?T("【极品】5星精选神装自选箱")
	};
get(39160) -> 
	#gift_data{
		id = 39160
		,name = ?T("冒险礼盒")
		,rand_num = 1
	};
get(39161) -> 
	#gift_data{
		id = 39161
		,name = ?T("精英自选卡")
	};
get(39162) -> 
	#gift_data{
		id = 39162
		,name = ?T("精英召唤自选卡")
	};
get(39163) -> 
	#gift_data{
		id = 39163
		,name = ?T("欧皇宝箱")
		,rand_num = 1
	};
get(39164) -> 
	#gift_data{
		id = 39164
		,name = ?T("3系碎片自选宝箱")
	};
get(39165) -> 
	#gift_data{
		id = 39165
		,name = ?T("限定精英自选卡")
	};
get(39166) -> 
	#gift_data{
		id = 39166
		,name = ?T("火灵礼盒")
		,rand_num = 1
	};
get(39493) -> 
	#gift_data{
		id = 39493
		,name = ?T("1星极品套装自选礼盒")
	};
get(39494) -> 
	#gift_data{
		id = 39494
		,name = ?T("1星极品狂怒套")
		,items = [{2010201,1},{2010202,1},{2010203,1},{2010204,1}]
	};
get(39495) -> 
	#gift_data{
		id = 39495
		,name = ?T("1星极品斗志套")
		,items = [{3010201,1},{3010202,1},{3010203,1},{3010204,1}]
	};
get(39496) -> 
	#gift_data{
		id = 39496
		,name = ?T("1星极品灵咏套")
		,items = [{4010201,1},{4010202,1},{4010203,1},{4010204,1}]
	};
get(39497) -> 
	#gift_data{
		id = 39497
		,name = ?T("2星极品套装自选礼盒")
	};
get(39498) -> 
	#gift_data{
		id = 39498
		,name = ?T("2星极品狂怒套")
		,items = [{2020201,1},{2020202,1},{2020203,1},{2020204,1}]
	};
get(39499) -> 
	#gift_data{
		id = 39499
		,name = ?T("2星极品斗志套")
		,items = [{3020201,1},{3020202,1},{3020203,1},{3020204,1}]
	};
get(39500) -> 
	#gift_data{
		id = 39500
		,name = ?T("2星极品灵咏套")
		,items = [{4020201,1},{4020202,1},{4020203,1},{4020204,1}]
	};
get(39501) -> 
	#gift_data{
		id = 39501
		,name = ?T("3星极品套装自选礼盒")
	};
get(39502) -> 
	#gift_data{
		id = 39502
		,name = ?T("3星极品狂怒套")
		,items = [{2030201,1},{2030202,1},{2030203,1},{2030204,1}]
	};
get(39503) -> 
	#gift_data{
		id = 39503
		,name = ?T("3星极品斗志套")
		,items = [{3030201,1},{3030202,1},{3030203,1},{3030204,1}]
	};
get(39504) -> 
	#gift_data{
		id = 39504
		,name = ?T("3星极品灵咏套")
		,items = [{4030201,1},{4030202,1},{4030203,1},{4030204,1}]
	};
get(39505) -> 
	#gift_data{
		id = 39505
		,name = ?T("4星极品套装自选礼盒")
	};
get(39506) -> 
	#gift_data{
		id = 39506
		,name = ?T("4星极品狂怒套")
		,items = [{2040201,1},{2040202,1},{2040203,1},{2040204,1}]
	};
get(39507) -> 
	#gift_data{
		id = 39507
		,name = ?T("4星极品斗志套")
		,items = [{3040201,1},{3040202,1},{3040203,1},{3040204,1}]
	};
get(39508) -> 
	#gift_data{
		id = 39508
		,name = ?T("4星极品灵咏套")
		,items = [{4040201,1},{4040202,1},{4040203,1},{4040204,1}]
	};
get(39509) -> 
	#gift_data{
		id = 39509
		,name = ?T("5星极品套装自选礼盒")
	};
get(39510) -> 
	#gift_data{
		id = 39510
		,name = ?T("5星极品狂怒套")
		,items = [{2050201,1},{2050202,1},{2050203,1},{2050204,1}]
	};
get(39511) -> 
	#gift_data{
		id = 39511
		,name = ?T("5星极品斗志套")
		,items = [{3050201,1},{3050202,1},{3050203,1},{3050204,1}]
	};
get(39512) -> 
	#gift_data{
		id = 39512
		,name = ?T("5星极品灵咏套")
		,items = [{4050201,1},{4050202,1},{4050203,1},{4050204,1}]
	};
get(39513) -> 
	#gift_data{
		id = 39513
		,name = ?T("6星极品套装自选礼盒")
	};
get(39514) -> 
	#gift_data{
		id = 39514
		,name = ?T("6星极品狂怒套")
		,items = [{2060201,1},{2060202,1},{2060203,1},{2060204,1}]
	};
get(39515) -> 
	#gift_data{
		id = 39515
		,name = ?T("6星极品斗志套")
		,items = [{3060201,1},{3060202,1},{3060203,1},{3060204,1}]
	};
get(39516) -> 
	#gift_data{
		id = 39516
		,name = ?T("6星极品灵咏套")
		,items = [{4060201,1},{4060202,1},{4060203,1},{4060204,1}]
	};
get(39517) -> 
	#gift_data{
		id = 39517
		,name = ?T("3星新神装自选礼盒")
	};
get(39518) -> 
	#gift_data{
		id = 39518
		,name = ?T("3星极品极速套")
		,items = [{13030201,1},{13030202,1},{13030203,1},{13030204,1}]
	};
get(39519) -> 
	#gift_data{
		id = 39519
		,name = ?T("3星极品玄护套")
		,items = [{14030201,1},{14030202,1},{14030203,1},{14030204,1}]
	};
get(60201) -> 
	#gift_data{
		id = 60201
		,name = ?T("三系辅助自选礼包")
	};
get(60202) -> 
	#gift_data{
		id = 60202
		,name = ?T("三系输出自选礼包")
	};
get(60203) -> 
	#gift_data{
		id = 60203
		,name = ?T("水系输出自选礼包")
	};
get(60204) -> 
	#gift_data{
		id = 60204
		,name = ?T("三系材料5星自选宝箱")
	};
get(60301) -> 
	#gift_data{
		id = 60301
		,name = ?T("VIP专属礼包")
		,items = [{3,300},{10403,1}]
	};
get(60302) -> 
	#gift_data{
		id = 60302
		,name = ?T("VIP国庆专属礼包")
		,items = [{3,500},{10403,2},{37001,10}]
	};
get(60305) -> 
	#gift_data{
		id = 60305
		,name = ?T("英魂礼包")
		,rand_num = 1
	};
get(80240) -> 
	#gift_data{
		id = 80240
		,name = ?T("合服宝箱")
		,rand_num = 1
	};
get(81002) -> 
	#gift_data{
		id = 81002
		,name = ?T("奶油")
		,items = [{1,10000}]
	};
get(81003) -> 
	#gift_data{
		id = 81003
		,name = ?T("糖果")
		,items = [{1,50000}]
	};
get(81004) -> 
	#gift_data{
		id = 81004
		,name = ?T("巧克力")
		,items = [{1,100000}]
	};
get(80266) -> 
	#gift_data{
		id = 80266
		,name = ?T("魔法之书")
		,items = [{3,5}]
	};
get(80267) -> 
	#gift_data{
		id = 80267
		,name = ?T("竞技作战心得")
		,items = [{1,200}]
	};
get(99001) -> 
	#gift_data{
		id = 99001
		,name = ?T("新春红包")
		,rand_num = 1
	};
get(80202) -> 
	#gift_data{
		id = 80202
		,name = ?T("欢庆元宵")
		,items = [{10002,1},{80201,5}]
	};
get(80203) -> 
	#gift_data{
		id = 80203
		,name = ?T("纳福元宵")
		,items = [{37001,1},{80201,5}]
	};
get(80204) -> 
	#gift_data{
		id = 80204
		,name = ?T("丰登元宵")
		,items = [{10450,50},{80201,5}]
	};
get(80205) -> 
	#gift_data{
		id = 80205
		,name = ?T("八宝元宵")
		,items = [{80201,5}]
		,rand_num = 1
	};
get(80206) -> 
	#gift_data{
		id = 80206
		,name = ?T("发光的元宵")
		,items = [{10403,1},{80201,5}]
	};
get(80207) -> 
	#gift_data{
		id = 80207
		,name = ?T("神秘的元宵")
		,items = [{14001,1},{80201,5}]
	};
get(80208) -> 
	#gift_data{
		id = 80208
		,name = ?T("不可名状之物")
		,items = [{1,88888},{80201,5}]
	};
get(80209) -> 
	#gift_data{
		id = 80209
		,name = ?T("特级糖粉")
		,items = [{1,666}]
	};
get(80210) -> 
	#gift_data{
		id = 80210
		,name = ?T("黑芝麻")
		,items = [{1,666}]
	};
get(80211) -> 
	#gift_data{
		id = 80211
		,name = ?T("糯米粉")
		,items = [{1,666}]
	};
get(80234) -> 
	#gift_data{
		id = 80234
		,name = ?T("最强冒险家认定书")
		,rand_num = 1
	};
get(17009) -> 
	#gift_data{
		id = 17009
		,name = ?T("原初结晶")
	};
get(17008) -> 
	#gift_data{
		id = 17008
		,name = ?T("混沌结晶")
		,rand_num = 1
	};
get(99010101) -> 
	#gift_data{
		id = 99010101
		,name = ?T("1星勇气耳环")
		,rand_num = 1
	};
get(99010201) -> 
	#gift_data{
		id = 99010201
		,name = ?T("2星勇气耳环")
		,rand_num = 1
	};
get(99010301) -> 
	#gift_data{
		id = 99010301
		,name = ?T("3星勇气耳环")
		,rand_num = 1
	};
get(99010401) -> 
	#gift_data{
		id = 99010401
		,name = ?T("4星勇气耳环")
		,rand_num = 1
	};
get(99010501) -> 
	#gift_data{
		id = 99010501
		,name = ?T("5星勇气耳环")
		,rand_num = 1
	};
get(99010601) -> 
	#gift_data{
		id = 99010601
		,name = ?T("6星勇气耳环")
		,rand_num = 1
	};
get(99010701) -> 
	#gift_data{
		id = 99010701
		,name = ?T("7星勇气耳环")
		,rand_num = 1
	};
get(99010801) -> 
	#gift_data{
		id = 99010801
		,name = ?T("8星勇气耳环")
		,rand_num = 1
	};
get(99010901) -> 
	#gift_data{
		id = 99010901
		,name = ?T("9星勇气耳环")
		,rand_num = 1
	};
get(99011001) -> 
	#gift_data{
		id = 99011001
		,name = ?T("10星勇气耳环")
		,rand_num = 1
	};
get(99010102) -> 
	#gift_data{
		id = 99010102
		,name = ?T("1星勇气项链")
		,rand_num = 1
	};
get(99010202) -> 
	#gift_data{
		id = 99010202
		,name = ?T("2星勇气项链")
		,rand_num = 1
	};
get(99010302) -> 
	#gift_data{
		id = 99010302
		,name = ?T("3星勇气项链")
		,rand_num = 1
	};
get(99010402) -> 
	#gift_data{
		id = 99010402
		,name = ?T("4星勇气项链")
		,rand_num = 1
	};
get(99010502) -> 
	#gift_data{
		id = 99010502
		,name = ?T("5星勇气项链")
		,rand_num = 1
	};
get(99010602) -> 
	#gift_data{
		id = 99010602
		,name = ?T("6星勇气项链")
		,rand_num = 1
	};
get(99010702) -> 
	#gift_data{
		id = 99010702
		,name = ?T("7星勇气项链")
		,rand_num = 1
	};
get(99010802) -> 
	#gift_data{
		id = 99010802
		,name = ?T("8星勇气项链")
		,rand_num = 1
	};
get(99010902) -> 
	#gift_data{
		id = 99010902
		,name = ?T("9星勇气项链")
		,rand_num = 1
	};
get(99011002) -> 
	#gift_data{
		id = 99011002
		,name = ?T("10星勇气项链")
		,rand_num = 1
	};
get(99010103) -> 
	#gift_data{
		id = 99010103
		,name = ?T("1星勇气戒指")
		,rand_num = 1
	};
get(99010203) -> 
	#gift_data{
		id = 99010203
		,name = ?T("2星勇气戒指")
		,rand_num = 1
	};
get(99010303) -> 
	#gift_data{
		id = 99010303
		,name = ?T("3星勇气戒指")
		,rand_num = 1
	};
get(99010403) -> 
	#gift_data{
		id = 99010403
		,name = ?T("4星勇气戒指")
		,rand_num = 1
	};
get(99010503) -> 
	#gift_data{
		id = 99010503
		,name = ?T("5星勇气戒指")
		,rand_num = 1
	};
get(99010603) -> 
	#gift_data{
		id = 99010603
		,name = ?T("6星勇气戒指")
		,rand_num = 1
	};
get(99010703) -> 
	#gift_data{
		id = 99010703
		,name = ?T("7星勇气戒指")
		,rand_num = 1
	};
get(99010803) -> 
	#gift_data{
		id = 99010803
		,name = ?T("8星勇气戒指")
		,rand_num = 1
	};
get(99010903) -> 
	#gift_data{
		id = 99010903
		,name = ?T("9星勇气戒指")
		,rand_num = 1
	};
get(99011003) -> 
	#gift_data{
		id = 99011003
		,name = ?T("10星勇气戒指")
		,rand_num = 1
	};
get(99010104) -> 
	#gift_data{
		id = 99010104
		,name = ?T("1星勇气手镯")
		,rand_num = 1
	};
get(99010204) -> 
	#gift_data{
		id = 99010204
		,name = ?T("2星勇气手镯")
		,rand_num = 1
	};
get(99010304) -> 
	#gift_data{
		id = 99010304
		,name = ?T("3星勇气手镯")
		,rand_num = 1
	};
get(99010404) -> 
	#gift_data{
		id = 99010404
		,name = ?T("4星勇气手镯")
		,rand_num = 1
	};
get(99010504) -> 
	#gift_data{
		id = 99010504
		,name = ?T("5星勇气手镯")
		,rand_num = 1
	};
get(99010604) -> 
	#gift_data{
		id = 99010604
		,name = ?T("6星勇气手镯")
		,rand_num = 1
	};
get(99010704) -> 
	#gift_data{
		id = 99010704
		,name = ?T("7星勇气手镯")
		,rand_num = 1
	};
get(99010804) -> 
	#gift_data{
		id = 99010804
		,name = ?T("8星勇气手镯")
		,rand_num = 1
	};
get(99010904) -> 
	#gift_data{
		id = 99010904
		,name = ?T("9星勇气手镯")
		,rand_num = 1
	};
get(99011004) -> 
	#gift_data{
		id = 99011004
		,name = ?T("10星勇气手镯")
		,rand_num = 1
	};
get(99020101) -> 
	#gift_data{
		id = 99020101
		,name = ?T("1星狂怒耳环")
		,rand_num = 1
	};
get(99020201) -> 
	#gift_data{
		id = 99020201
		,name = ?T("2星狂怒耳环")
		,rand_num = 1
	};
get(99020301) -> 
	#gift_data{
		id = 99020301
		,name = ?T("3星狂怒耳环")
		,rand_num = 1
	};
get(99020401) -> 
	#gift_data{
		id = 99020401
		,name = ?T("4星狂怒耳环")
		,rand_num = 1
	};
get(99020501) -> 
	#gift_data{
		id = 99020501
		,name = ?T("5星狂怒耳环")
		,rand_num = 1
	};
get(99020601) -> 
	#gift_data{
		id = 99020601
		,name = ?T("6星狂怒耳环")
		,rand_num = 1
	};
get(99020701) -> 
	#gift_data{
		id = 99020701
		,name = ?T("7星狂怒耳环")
		,rand_num = 1
	};
get(99020801) -> 
	#gift_data{
		id = 99020801
		,name = ?T("8星狂怒耳环")
		,rand_num = 1
	};
get(99020901) -> 
	#gift_data{
		id = 99020901
		,name = ?T("9星狂怒耳环")
		,rand_num = 1
	};
get(99021001) -> 
	#gift_data{
		id = 99021001
		,name = ?T("10星狂怒耳环")
		,rand_num = 1
	};
get(99020102) -> 
	#gift_data{
		id = 99020102
		,name = ?T("1星狂怒项链")
		,rand_num = 1
	};
get(99020202) -> 
	#gift_data{
		id = 99020202
		,name = ?T("2星狂怒项链")
		,rand_num = 1
	};
get(99020302) -> 
	#gift_data{
		id = 99020302
		,name = ?T("3星狂怒项链")
		,rand_num = 1
	};
get(99020402) -> 
	#gift_data{
		id = 99020402
		,name = ?T("4星狂怒项链")
		,rand_num = 1
	};
get(99020502) -> 
	#gift_data{
		id = 99020502
		,name = ?T("5星狂怒项链")
		,rand_num = 1
	};
get(99020602) -> 
	#gift_data{
		id = 99020602
		,name = ?T("6星狂怒项链")
		,rand_num = 1
	};
get(99020702) -> 
	#gift_data{
		id = 99020702
		,name = ?T("7星狂怒项链")
		,rand_num = 1
	};
get(99020802) -> 
	#gift_data{
		id = 99020802
		,name = ?T("8星狂怒项链")
		,rand_num = 1
	};
get(99020902) -> 
	#gift_data{
		id = 99020902
		,name = ?T("9星狂怒项链")
		,rand_num = 1
	};
get(99021002) -> 
	#gift_data{
		id = 99021002
		,name = ?T("10星狂怒项链")
		,rand_num = 1
	};
get(99020103) -> 
	#gift_data{
		id = 99020103
		,name = ?T("1星狂怒戒指")
		,rand_num = 1
	};
get(99020203) -> 
	#gift_data{
		id = 99020203
		,name = ?T("2星狂怒戒指")
		,rand_num = 1
	};
get(99020303) -> 
	#gift_data{
		id = 99020303
		,name = ?T("3星狂怒戒指")
		,rand_num = 1
	};
get(99020403) -> 
	#gift_data{
		id = 99020403
		,name = ?T("4星狂怒戒指")
		,rand_num = 1
	};
get(99020503) -> 
	#gift_data{
		id = 99020503
		,name = ?T("5星狂怒戒指")
		,rand_num = 1
	};
get(99020603) -> 
	#gift_data{
		id = 99020603
		,name = ?T("6星狂怒戒指")
		,rand_num = 1
	};
get(99020703) -> 
	#gift_data{
		id = 99020703
		,name = ?T("7星狂怒戒指")
		,rand_num = 1
	};
get(99020803) -> 
	#gift_data{
		id = 99020803
		,name = ?T("8星狂怒戒指")
		,rand_num = 1
	};
get(99020903) -> 
	#gift_data{
		id = 99020903
		,name = ?T("9星狂怒戒指")
		,rand_num = 1
	};
get(99021003) -> 
	#gift_data{
		id = 99021003
		,name = ?T("10星狂怒戒指")
		,rand_num = 1
	};
get(99020104) -> 
	#gift_data{
		id = 99020104
		,name = ?T("1星狂怒手镯")
		,rand_num = 1
	};
get(99020204) -> 
	#gift_data{
		id = 99020204
		,name = ?T("2星狂怒手镯")
		,rand_num = 1
	};
get(99020304) -> 
	#gift_data{
		id = 99020304
		,name = ?T("3星狂怒手镯")
		,rand_num = 1
	};
get(99020404) -> 
	#gift_data{
		id = 99020404
		,name = ?T("4星狂怒手镯")
		,rand_num = 1
	};
get(99020504) -> 
	#gift_data{
		id = 99020504
		,name = ?T("5星狂怒手镯")
		,rand_num = 1
	};
get(99020604) -> 
	#gift_data{
		id = 99020604
		,name = ?T("6星狂怒手镯")
		,rand_num = 1
	};
get(99020704) -> 
	#gift_data{
		id = 99020704
		,name = ?T("7星狂怒手镯")
		,rand_num = 1
	};
get(99020804) -> 
	#gift_data{
		id = 99020804
		,name = ?T("8星狂怒手镯")
		,rand_num = 1
	};
get(99020904) -> 
	#gift_data{
		id = 99020904
		,name = ?T("9星狂怒手镯")
		,rand_num = 1
	};
get(99021004) -> 
	#gift_data{
		id = 99021004
		,name = ?T("10星狂怒手镯")
		,rand_num = 1
	};
get(99030101) -> 
	#gift_data{
		id = 99030101
		,name = ?T("1星斗志耳环")
		,rand_num = 1
	};
get(99030201) -> 
	#gift_data{
		id = 99030201
		,name = ?T("2星斗志耳环")
		,rand_num = 1
	};
get(99030301) -> 
	#gift_data{
		id = 99030301
		,name = ?T("3星斗志耳环")
		,rand_num = 1
	};
get(99030401) -> 
	#gift_data{
		id = 99030401
		,name = ?T("4星斗志耳环")
		,rand_num = 1
	};
get(99030501) -> 
	#gift_data{
		id = 99030501
		,name = ?T("5星斗志耳环")
		,rand_num = 1
	};
get(99030601) -> 
	#gift_data{
		id = 99030601
		,name = ?T("6星斗志耳环")
		,rand_num = 1
	};
get(99030701) -> 
	#gift_data{
		id = 99030701
		,name = ?T("7星斗志耳环")
		,rand_num = 1
	};
get(99030801) -> 
	#gift_data{
		id = 99030801
		,name = ?T("8星斗志耳环")
		,rand_num = 1
	};
get(99030901) -> 
	#gift_data{
		id = 99030901
		,name = ?T("9星斗志耳环")
		,rand_num = 1
	};
get(99031001) -> 
	#gift_data{
		id = 99031001
		,name = ?T("10星斗志耳环")
		,rand_num = 1
	};
get(99030102) -> 
	#gift_data{
		id = 99030102
		,name = ?T("1星斗志项链")
		,rand_num = 1
	};
get(99030202) -> 
	#gift_data{
		id = 99030202
		,name = ?T("2星斗志项链")
		,rand_num = 1
	};
get(99030302) -> 
	#gift_data{
		id = 99030302
		,name = ?T("3星斗志项链")
		,rand_num = 1
	};
get(99030402) -> 
	#gift_data{
		id = 99030402
		,name = ?T("4星斗志项链")
		,rand_num = 1
	};
get(99030502) -> 
	#gift_data{
		id = 99030502
		,name = ?T("5星斗志项链")
		,rand_num = 1
	};
get(99030602) -> 
	#gift_data{
		id = 99030602
		,name = ?T("6星斗志项链")
		,rand_num = 1
	};
get(99030702) -> 
	#gift_data{
		id = 99030702
		,name = ?T("7星斗志项链")
		,rand_num = 1
	};
get(99030802) -> 
	#gift_data{
		id = 99030802
		,name = ?T("8星斗志项链")
		,rand_num = 1
	};
get(99030902) -> 
	#gift_data{
		id = 99030902
		,name = ?T("9星斗志项链")
		,rand_num = 1
	};
get(99031002) -> 
	#gift_data{
		id = 99031002
		,name = ?T("10星斗志项链")
		,rand_num = 1
	};
get(99030103) -> 
	#gift_data{
		id = 99030103
		,name = ?T("1星斗志戒指")
		,rand_num = 1
	};
get(99030203) -> 
	#gift_data{
		id = 99030203
		,name = ?T("2星斗志戒指")
		,rand_num = 1
	};
get(99030303) -> 
	#gift_data{
		id = 99030303
		,name = ?T("3星斗志戒指")
		,rand_num = 1
	};
get(99030403) -> 
	#gift_data{
		id = 99030403
		,name = ?T("4星斗志戒指")
		,rand_num = 1
	};
get(99030503) -> 
	#gift_data{
		id = 99030503
		,name = ?T("5星斗志戒指")
		,rand_num = 1
	};
get(99030603) -> 
	#gift_data{
		id = 99030603
		,name = ?T("6星斗志戒指")
		,rand_num = 1
	};
get(99030703) -> 
	#gift_data{
		id = 99030703
		,name = ?T("7星斗志戒指")
		,rand_num = 1
	};
get(99030803) -> 
	#gift_data{
		id = 99030803
		,name = ?T("8星斗志戒指")
		,rand_num = 1
	};
get(99030903) -> 
	#gift_data{
		id = 99030903
		,name = ?T("9星斗志戒指")
		,rand_num = 1
	};
get(99031003) -> 
	#gift_data{
		id = 99031003
		,name = ?T("10星斗志戒指")
		,rand_num = 1
	};
get(99030104) -> 
	#gift_data{
		id = 99030104
		,name = ?T("1星斗志手镯")
		,rand_num = 1
	};
get(99030204) -> 
	#gift_data{
		id = 99030204
		,name = ?T("2星斗志手镯")
		,rand_num = 1
	};
get(99030304) -> 
	#gift_data{
		id = 99030304
		,name = ?T("3星斗志手镯")
		,rand_num = 1
	};
get(99030404) -> 
	#gift_data{
		id = 99030404
		,name = ?T("4星斗志手镯")
		,rand_num = 1
	};
get(99030504) -> 
	#gift_data{
		id = 99030504
		,name = ?T("5星斗志手镯")
		,rand_num = 1
	};
get(99030604) -> 
	#gift_data{
		id = 99030604
		,name = ?T("6星斗志手镯")
		,rand_num = 1
	};
get(99030704) -> 
	#gift_data{
		id = 99030704
		,name = ?T("7星斗志手镯")
		,rand_num = 1
	};
get(99030804) -> 
	#gift_data{
		id = 99030804
		,name = ?T("8星斗志手镯")
		,rand_num = 1
	};
get(99030904) -> 
	#gift_data{
		id = 99030904
		,name = ?T("9星斗志手镯")
		,rand_num = 1
	};
get(99031004) -> 
	#gift_data{
		id = 99031004
		,name = ?T("10星斗志手镯")
		,rand_num = 1
	};
get(99040101) -> 
	#gift_data{
		id = 99040101
		,name = ?T("1星灵咏耳环")
		,rand_num = 1
	};
get(99040201) -> 
	#gift_data{
		id = 99040201
		,name = ?T("2星灵咏耳环")
		,rand_num = 1
	};
get(99040301) -> 
	#gift_data{
		id = 99040301
		,name = ?T("3星灵咏耳环")
		,rand_num = 1
	};
get(99040401) -> 
	#gift_data{
		id = 99040401
		,name = ?T("4星灵咏耳环")
		,rand_num = 1
	};
get(99040501) -> 
	#gift_data{
		id = 99040501
		,name = ?T("5星灵咏耳环")
		,rand_num = 1
	};
get(99040601) -> 
	#gift_data{
		id = 99040601
		,name = ?T("6星灵咏耳环")
		,rand_num = 1
	};
get(99040701) -> 
	#gift_data{
		id = 99040701
		,name = ?T("7星灵咏耳环")
		,rand_num = 1
	};
get(99040801) -> 
	#gift_data{
		id = 99040801
		,name = ?T("8星灵咏耳环")
		,rand_num = 1
	};
get(99040901) -> 
	#gift_data{
		id = 99040901
		,name = ?T("9星灵咏耳环")
		,rand_num = 1
	};
get(99041001) -> 
	#gift_data{
		id = 99041001
		,name = ?T("10星灵咏耳环")
		,rand_num = 1
	};
get(99040102) -> 
	#gift_data{
		id = 99040102
		,name = ?T("1星灵咏项链")
		,rand_num = 1
	};
get(99040202) -> 
	#gift_data{
		id = 99040202
		,name = ?T("2星灵咏项链")
		,rand_num = 1
	};
get(99040302) -> 
	#gift_data{
		id = 99040302
		,name = ?T("3星灵咏项链")
		,rand_num = 1
	};
get(99040402) -> 
	#gift_data{
		id = 99040402
		,name = ?T("4星灵咏项链")
		,rand_num = 1
	};
get(99040502) -> 
	#gift_data{
		id = 99040502
		,name = ?T("5星灵咏项链")
		,rand_num = 1
	};
get(99040602) -> 
	#gift_data{
		id = 99040602
		,name = ?T("6星灵咏项链")
		,rand_num = 1
	};
get(99040702) -> 
	#gift_data{
		id = 99040702
		,name = ?T("7星灵咏项链")
		,rand_num = 1
	};
get(99040802) -> 
	#gift_data{
		id = 99040802
		,name = ?T("8星灵咏项链")
		,rand_num = 1
	};
get(99040902) -> 
	#gift_data{
		id = 99040902
		,name = ?T("9星灵咏项链")
		,rand_num = 1
	};
get(99041002) -> 
	#gift_data{
		id = 99041002
		,name = ?T("10星灵咏项链")
		,rand_num = 1
	};
get(99040103) -> 
	#gift_data{
		id = 99040103
		,name = ?T("1星灵咏戒指")
		,rand_num = 1
	};
get(99040203) -> 
	#gift_data{
		id = 99040203
		,name = ?T("2星灵咏戒指")
		,rand_num = 1
	};
get(99040303) -> 
	#gift_data{
		id = 99040303
		,name = ?T("3星灵咏戒指")
		,rand_num = 1
	};
get(99040403) -> 
	#gift_data{
		id = 99040403
		,name = ?T("4星灵咏戒指")
		,rand_num = 1
	};
get(99040503) -> 
	#gift_data{
		id = 99040503
		,name = ?T("5星灵咏戒指")
		,rand_num = 1
	};
get(99040603) -> 
	#gift_data{
		id = 99040603
		,name = ?T("6星灵咏戒指")
		,rand_num = 1
	};
get(99040703) -> 
	#gift_data{
		id = 99040703
		,name = ?T("7星灵咏戒指")
		,rand_num = 1
	};
get(99040803) -> 
	#gift_data{
		id = 99040803
		,name = ?T("8星灵咏戒指")
		,rand_num = 1
	};
get(99040903) -> 
	#gift_data{
		id = 99040903
		,name = ?T("9星灵咏戒指")
		,rand_num = 1
	};
get(99041003) -> 
	#gift_data{
		id = 99041003
		,name = ?T("10星灵咏戒指")
		,rand_num = 1
	};
get(99040104) -> 
	#gift_data{
		id = 99040104
		,name = ?T("1星灵咏手镯")
		,rand_num = 1
	};
get(99040204) -> 
	#gift_data{
		id = 99040204
		,name = ?T("2星灵咏手镯")
		,rand_num = 1
	};
get(99040304) -> 
	#gift_data{
		id = 99040304
		,name = ?T("3星灵咏手镯")
		,rand_num = 1
	};
get(99040404) -> 
	#gift_data{
		id = 99040404
		,name = ?T("4星灵咏手镯")
		,rand_num = 1
	};
get(99040504) -> 
	#gift_data{
		id = 99040504
		,name = ?T("5星灵咏手镯")
		,rand_num = 1
	};
get(99040604) -> 
	#gift_data{
		id = 99040604
		,name = ?T("6星灵咏手镯")
		,rand_num = 1
	};
get(99040704) -> 
	#gift_data{
		id = 99040704
		,name = ?T("7星灵咏手镯")
		,rand_num = 1
	};
get(99040804) -> 
	#gift_data{
		id = 99040804
		,name = ?T("8星灵咏手镯")
		,rand_num = 1
	};
get(99040904) -> 
	#gift_data{
		id = 99040904
		,name = ?T("9星灵咏手镯")
		,rand_num = 1
	};
get(99041004) -> 
	#gift_data{
		id = 99041004
		,name = ?T("10星灵咏手镯")
		,rand_num = 1
	};
get(99050101) -> 
	#gift_data{
		id = 99050101
		,name = ?T("1星穿甲耳环")
		,rand_num = 1
	};
get(99050201) -> 
	#gift_data{
		id = 99050201
		,name = ?T("2星穿甲耳环")
		,rand_num = 1
	};
get(99050301) -> 
	#gift_data{
		id = 99050301
		,name = ?T("3星穿甲耳环")
		,rand_num = 1
	};
get(99050401) -> 
	#gift_data{
		id = 99050401
		,name = ?T("4星穿甲耳环")
		,rand_num = 1
	};
get(99050501) -> 
	#gift_data{
		id = 99050501
		,name = ?T("5星穿甲耳环")
		,rand_num = 1
	};
get(99050601) -> 
	#gift_data{
		id = 99050601
		,name = ?T("6星穿甲耳环")
		,rand_num = 1
	};
get(99050701) -> 
	#gift_data{
		id = 99050701
		,name = ?T("7星穿甲耳环")
		,rand_num = 1
	};
get(99050801) -> 
	#gift_data{
		id = 99050801
		,name = ?T("8星穿甲耳环")
		,rand_num = 1
	};
get(99050901) -> 
	#gift_data{
		id = 99050901
		,name = ?T("9星穿甲耳环")
		,rand_num = 1
	};
get(99051001) -> 
	#gift_data{
		id = 99051001
		,name = ?T("10星穿甲耳环")
		,rand_num = 1
	};
get(99050102) -> 
	#gift_data{
		id = 99050102
		,name = ?T("1星穿甲项链")
		,rand_num = 1
	};
get(99050202) -> 
	#gift_data{
		id = 99050202
		,name = ?T("2星穿甲项链")
		,rand_num = 1
	};
get(99050302) -> 
	#gift_data{
		id = 99050302
		,name = ?T("3星穿甲项链")
		,rand_num = 1
	};
get(99050402) -> 
	#gift_data{
		id = 99050402
		,name = ?T("4星穿甲项链")
		,rand_num = 1
	};
get(99050502) -> 
	#gift_data{
		id = 99050502
		,name = ?T("5星穿甲项链")
		,rand_num = 1
	};
get(99050602) -> 
	#gift_data{
		id = 99050602
		,name = ?T("6星穿甲项链")
		,rand_num = 1
	};
get(99050702) -> 
	#gift_data{
		id = 99050702
		,name = ?T("7星穿甲项链")
		,rand_num = 1
	};
get(99050802) -> 
	#gift_data{
		id = 99050802
		,name = ?T("8星穿甲项链")
		,rand_num = 1
	};
get(99050902) -> 
	#gift_data{
		id = 99050902
		,name = ?T("9星穿甲项链")
		,rand_num = 1
	};
get(99051002) -> 
	#gift_data{
		id = 99051002
		,name = ?T("10星穿甲项链")
		,rand_num = 1
	};
get(99050103) -> 
	#gift_data{
		id = 99050103
		,name = ?T("1星穿甲戒指")
		,rand_num = 1
	};
get(99050203) -> 
	#gift_data{
		id = 99050203
		,name = ?T("2星穿甲戒指")
		,rand_num = 1
	};
get(99050303) -> 
	#gift_data{
		id = 99050303
		,name = ?T("3星穿甲戒指")
		,rand_num = 1
	};
get(99050403) -> 
	#gift_data{
		id = 99050403
		,name = ?T("4星穿甲戒指")
		,rand_num = 1
	};
get(99050503) -> 
	#gift_data{
		id = 99050503
		,name = ?T("5星穿甲戒指")
		,rand_num = 1
	};
get(99050603) -> 
	#gift_data{
		id = 99050603
		,name = ?T("6星穿甲戒指")
		,rand_num = 1
	};
get(99050703) -> 
	#gift_data{
		id = 99050703
		,name = ?T("7星穿甲戒指")
		,rand_num = 1
	};
get(99050803) -> 
	#gift_data{
		id = 99050803
		,name = ?T("8星穿甲戒指")
		,rand_num = 1
	};
get(99050903) -> 
	#gift_data{
		id = 99050903
		,name = ?T("9星穿甲戒指")
		,rand_num = 1
	};
get(99051003) -> 
	#gift_data{
		id = 99051003
		,name = ?T("10星穿甲戒指")
		,rand_num = 1
	};
get(99050104) -> 
	#gift_data{
		id = 99050104
		,name = ?T("1星穿甲手镯")
		,rand_num = 1
	};
get(99050204) -> 
	#gift_data{
		id = 99050204
		,name = ?T("2星穿甲手镯")
		,rand_num = 1
	};
get(99050304) -> 
	#gift_data{
		id = 99050304
		,name = ?T("3星穿甲手镯")
		,rand_num = 1
	};
get(99050404) -> 
	#gift_data{
		id = 99050404
		,name = ?T("4星穿甲手镯")
		,rand_num = 1
	};
get(99050504) -> 
	#gift_data{
		id = 99050504
		,name = ?T("5星穿甲手镯")
		,rand_num = 1
	};
get(99050604) -> 
	#gift_data{
		id = 99050604
		,name = ?T("6星穿甲手镯")
		,rand_num = 1
	};
get(99050704) -> 
	#gift_data{
		id = 99050704
		,name = ?T("7星穿甲手镯")
		,rand_num = 1
	};
get(99050804) -> 
	#gift_data{
		id = 99050804
		,name = ?T("8星穿甲手镯")
		,rand_num = 1
	};
get(99050904) -> 
	#gift_data{
		id = 99050904
		,name = ?T("9星穿甲手镯")
		,rand_num = 1
	};
get(99051004) -> 
	#gift_data{
		id = 99051004
		,name = ?T("10星穿甲手镯")
		,rand_num = 1
	};
get(99060101) -> 
	#gift_data{
		id = 99060101
		,name = ?T("1星破法耳环")
		,rand_num = 1
	};
get(99060201) -> 
	#gift_data{
		id = 99060201
		,name = ?T("2星破法耳环")
		,rand_num = 1
	};
get(99060301) -> 
	#gift_data{
		id = 99060301
		,name = ?T("3星破法耳环")
		,rand_num = 1
	};
get(99060401) -> 
	#gift_data{
		id = 99060401
		,name = ?T("4星破法耳环")
		,rand_num = 1
	};
get(99060501) -> 
	#gift_data{
		id = 99060501
		,name = ?T("5星破法耳环")
		,rand_num = 1
	};
get(99060601) -> 
	#gift_data{
		id = 99060601
		,name = ?T("6星破法耳环")
		,rand_num = 1
	};
get(99060701) -> 
	#gift_data{
		id = 99060701
		,name = ?T("7星破法耳环")
		,rand_num = 1
	};
get(99060801) -> 
	#gift_data{
		id = 99060801
		,name = ?T("8星破法耳环")
		,rand_num = 1
	};
get(99060901) -> 
	#gift_data{
		id = 99060901
		,name = ?T("9星破法耳环")
		,rand_num = 1
	};
get(99061001) -> 
	#gift_data{
		id = 99061001
		,name = ?T("10星破法耳环")
		,rand_num = 1
	};
get(99060102) -> 
	#gift_data{
		id = 99060102
		,name = ?T("1星破法项链")
		,rand_num = 1
	};
get(99060202) -> 
	#gift_data{
		id = 99060202
		,name = ?T("2星破法项链")
		,rand_num = 1
	};
get(99060302) -> 
	#gift_data{
		id = 99060302
		,name = ?T("3星破法项链")
		,rand_num = 1
	};
get(99060402) -> 
	#gift_data{
		id = 99060402
		,name = ?T("4星破法项链")
		,rand_num = 1
	};
get(99060502) -> 
	#gift_data{
		id = 99060502
		,name = ?T("5星破法项链")
		,rand_num = 1
	};
get(99060602) -> 
	#gift_data{
		id = 99060602
		,name = ?T("6星破法项链")
		,rand_num = 1
	};
get(99060702) -> 
	#gift_data{
		id = 99060702
		,name = ?T("7星破法项链")
		,rand_num = 1
	};
get(99060802) -> 
	#gift_data{
		id = 99060802
		,name = ?T("8星破法项链")
		,rand_num = 1
	};
get(99060902) -> 
	#gift_data{
		id = 99060902
		,name = ?T("9星破法项链")
		,rand_num = 1
	};
get(99061002) -> 
	#gift_data{
		id = 99061002
		,name = ?T("10星破法项链")
		,rand_num = 1
	};
get(99060103) -> 
	#gift_data{
		id = 99060103
		,name = ?T("1星破法戒指")
		,rand_num = 1
	};
get(99060203) -> 
	#gift_data{
		id = 99060203
		,name = ?T("2星破法戒指")
		,rand_num = 1
	};
get(99060303) -> 
	#gift_data{
		id = 99060303
		,name = ?T("3星破法戒指")
		,rand_num = 1
	};
get(99060403) -> 
	#gift_data{
		id = 99060403
		,name = ?T("4星破法戒指")
		,rand_num = 1
	};
get(99060503) -> 
	#gift_data{
		id = 99060503
		,name = ?T("5星破法戒指")
		,rand_num = 1
	};
get(99060603) -> 
	#gift_data{
		id = 99060603
		,name = ?T("6星破法戒指")
		,rand_num = 1
	};
get(99060703) -> 
	#gift_data{
		id = 99060703
		,name = ?T("7星破法戒指")
		,rand_num = 1
	};
get(99060803) -> 
	#gift_data{
		id = 99060803
		,name = ?T("8星破法戒指")
		,rand_num = 1
	};
get(99060903) -> 
	#gift_data{
		id = 99060903
		,name = ?T("9星破法戒指")
		,rand_num = 1
	};
get(99061003) -> 
	#gift_data{
		id = 99061003
		,name = ?T("10星破法戒指")
		,rand_num = 1
	};
get(99060104) -> 
	#gift_data{
		id = 99060104
		,name = ?T("1星破法手镯")
		,rand_num = 1
	};
get(99060204) -> 
	#gift_data{
		id = 99060204
		,name = ?T("2星破法手镯")
		,rand_num = 1
	};
get(99060304) -> 
	#gift_data{
		id = 99060304
		,name = ?T("3星破法手镯")
		,rand_num = 1
	};
get(99060404) -> 
	#gift_data{
		id = 99060404
		,name = ?T("4星破法手镯")
		,rand_num = 1
	};
get(99060504) -> 
	#gift_data{
		id = 99060504
		,name = ?T("5星破法手镯")
		,rand_num = 1
	};
get(99060604) -> 
	#gift_data{
		id = 99060604
		,name = ?T("6星破法手镯")
		,rand_num = 1
	};
get(99060704) -> 
	#gift_data{
		id = 99060704
		,name = ?T("7星破法手镯")
		,rand_num = 1
	};
get(99060804) -> 
	#gift_data{
		id = 99060804
		,name = ?T("8星破法手镯")
		,rand_num = 1
	};
get(99060904) -> 
	#gift_data{
		id = 99060904
		,name = ?T("9星破法手镯")
		,rand_num = 1
	};
get(99061004) -> 
	#gift_data{
		id = 99061004
		,name = ?T("10星破法手镯")
		,rand_num = 1
	};
get(99070101) -> 
	#gift_data{
		id = 99070101
		,name = ?T("1星斗战耳环")
		,rand_num = 1
	};
get(99070201) -> 
	#gift_data{
		id = 99070201
		,name = ?T("2星斗战耳环")
		,rand_num = 1
	};
get(99070301) -> 
	#gift_data{
		id = 99070301
		,name = ?T("3星斗战耳环")
		,rand_num = 1
	};
get(99070401) -> 
	#gift_data{
		id = 99070401
		,name = ?T("4星斗战耳环")
		,rand_num = 1
	};
get(99070501) -> 
	#gift_data{
		id = 99070501
		,name = ?T("5星斗战耳环")
		,rand_num = 1
	};
get(99070601) -> 
	#gift_data{
		id = 99070601
		,name = ?T("6星斗战耳环")
		,rand_num = 1
	};
get(99070701) -> 
	#gift_data{
		id = 99070701
		,name = ?T("7星斗战耳环")
		,rand_num = 1
	};
get(99070801) -> 
	#gift_data{
		id = 99070801
		,name = ?T("8星斗战耳环")
		,rand_num = 1
	};
get(99070901) -> 
	#gift_data{
		id = 99070901
		,name = ?T("9星斗战耳环")
		,rand_num = 1
	};
get(99071001) -> 
	#gift_data{
		id = 99071001
		,name = ?T("10星斗战耳环")
		,rand_num = 1
	};
get(99070102) -> 
	#gift_data{
		id = 99070102
		,name = ?T("1星斗战项链")
		,rand_num = 1
	};
get(99070202) -> 
	#gift_data{
		id = 99070202
		,name = ?T("2星斗战项链")
		,rand_num = 1
	};
get(99070302) -> 
	#gift_data{
		id = 99070302
		,name = ?T("3星斗战项链")
		,rand_num = 1
	};
get(99070402) -> 
	#gift_data{
		id = 99070402
		,name = ?T("4星斗战项链")
		,rand_num = 1
	};
get(99070502) -> 
	#gift_data{
		id = 99070502
		,name = ?T("5星斗战项链")
		,rand_num = 1
	};
get(99070602) -> 
	#gift_data{
		id = 99070602
		,name = ?T("6星斗战项链")
		,rand_num = 1
	};
get(99070702) -> 
	#gift_data{
		id = 99070702
		,name = ?T("7星斗战项链")
		,rand_num = 1
	};
get(99070802) -> 
	#gift_data{
		id = 99070802
		,name = ?T("8星斗战项链")
		,rand_num = 1
	};
get(99070902) -> 
	#gift_data{
		id = 99070902
		,name = ?T("9星斗战项链")
		,rand_num = 1
	};
get(99071002) -> 
	#gift_data{
		id = 99071002
		,name = ?T("10星斗战项链")
		,rand_num = 1
	};
get(99070103) -> 
	#gift_data{
		id = 99070103
		,name = ?T("1星斗战戒指")
		,rand_num = 1
	};
get(99070203) -> 
	#gift_data{
		id = 99070203
		,name = ?T("2星斗战戒指")
		,rand_num = 1
	};
get(99070303) -> 
	#gift_data{
		id = 99070303
		,name = ?T("3星斗战戒指")
		,rand_num = 1
	};
get(99070403) -> 
	#gift_data{
		id = 99070403
		,name = ?T("4星斗战戒指")
		,rand_num = 1
	};
get(99070503) -> 
	#gift_data{
		id = 99070503
		,name = ?T("5星斗战戒指")
		,rand_num = 1
	};
get(99070603) -> 
	#gift_data{
		id = 99070603
		,name = ?T("6星斗战戒指")
		,rand_num = 1
	};
get(99070703) -> 
	#gift_data{
		id = 99070703
		,name = ?T("7星斗战戒指")
		,rand_num = 1
	};
get(99070803) -> 
	#gift_data{
		id = 99070803
		,name = ?T("8星斗战戒指")
		,rand_num = 1
	};
get(99070903) -> 
	#gift_data{
		id = 99070903
		,name = ?T("9星斗战戒指")
		,rand_num = 1
	};
get(99071003) -> 
	#gift_data{
		id = 99071003
		,name = ?T("10星斗战戒指")
		,rand_num = 1
	};
get(99070104) -> 
	#gift_data{
		id = 99070104
		,name = ?T("1星斗战手镯")
		,rand_num = 1
	};
get(99070204) -> 
	#gift_data{
		id = 99070204
		,name = ?T("2星斗战手镯")
		,rand_num = 1
	};
get(99070304) -> 
	#gift_data{
		id = 99070304
		,name = ?T("3星斗战手镯")
		,rand_num = 1
	};
get(99070404) -> 
	#gift_data{
		id = 99070404
		,name = ?T("4星斗战手镯")
		,rand_num = 1
	};
get(99070504) -> 
	#gift_data{
		id = 99070504
		,name = ?T("5星斗战手镯")
		,rand_num = 1
	};
get(99070604) -> 
	#gift_data{
		id = 99070604
		,name = ?T("6星斗战手镯")
		,rand_num = 1
	};
get(99070704) -> 
	#gift_data{
		id = 99070704
		,name = ?T("7星斗战手镯")
		,rand_num = 1
	};
get(99070804) -> 
	#gift_data{
		id = 99070804
		,name = ?T("8星斗战手镯")
		,rand_num = 1
	};
get(99070904) -> 
	#gift_data{
		id = 99070904
		,name = ?T("9星斗战手镯")
		,rand_num = 1
	};
get(99071004) -> 
	#gift_data{
		id = 99071004
		,name = ?T("10星斗战手镯")
		,rand_num = 1
	};
get(99080101) -> 
	#gift_data{
		id = 99080101
		,name = ?T("1星镇灵耳环")
		,rand_num = 1
	};
get(99080201) -> 
	#gift_data{
		id = 99080201
		,name = ?T("2星镇灵耳环")
		,rand_num = 1
	};
get(99080301) -> 
	#gift_data{
		id = 99080301
		,name = ?T("3星镇灵耳环")
		,rand_num = 1
	};
get(99080401) -> 
	#gift_data{
		id = 99080401
		,name = ?T("4星镇灵耳环")
		,rand_num = 1
	};
get(99080501) -> 
	#gift_data{
		id = 99080501
		,name = ?T("5星镇灵耳环")
		,rand_num = 1
	};
get(99080601) -> 
	#gift_data{
		id = 99080601
		,name = ?T("6星镇灵耳环")
		,rand_num = 1
	};
get(99080701) -> 
	#gift_data{
		id = 99080701
		,name = ?T("7星镇灵耳环")
		,rand_num = 1
	};
get(99080801) -> 
	#gift_data{
		id = 99080801
		,name = ?T("8星镇灵耳环")
		,rand_num = 1
	};
get(99080901) -> 
	#gift_data{
		id = 99080901
		,name = ?T("9星镇灵耳环")
		,rand_num = 1
	};
get(99081001) -> 
	#gift_data{
		id = 99081001
		,name = ?T("10星镇灵耳环")
		,rand_num = 1
	};
get(99080102) -> 
	#gift_data{
		id = 99080102
		,name = ?T("1星镇灵项链")
		,rand_num = 1
	};
get(99080202) -> 
	#gift_data{
		id = 99080202
		,name = ?T("2星镇灵项链")
		,rand_num = 1
	};
get(99080302) -> 
	#gift_data{
		id = 99080302
		,name = ?T("3星镇灵项链")
		,rand_num = 1
	};
get(99080402) -> 
	#gift_data{
		id = 99080402
		,name = ?T("4星镇灵项链")
		,rand_num = 1
	};
get(99080502) -> 
	#gift_data{
		id = 99080502
		,name = ?T("5星镇灵项链")
		,rand_num = 1
	};
get(99080602) -> 
	#gift_data{
		id = 99080602
		,name = ?T("6星镇灵项链")
		,rand_num = 1
	};
get(99080702) -> 
	#gift_data{
		id = 99080702
		,name = ?T("7星镇灵项链")
		,rand_num = 1
	};
get(99080802) -> 
	#gift_data{
		id = 99080802
		,name = ?T("8星镇灵项链")
		,rand_num = 1
	};
get(99080902) -> 
	#gift_data{
		id = 99080902
		,name = ?T("9星镇灵项链")
		,rand_num = 1
	};
get(99081002) -> 
	#gift_data{
		id = 99081002
		,name = ?T("10星镇灵项链")
		,rand_num = 1
	};
get(99080103) -> 
	#gift_data{
		id = 99080103
		,name = ?T("1星镇灵戒指")
		,rand_num = 1
	};
get(99080203) -> 
	#gift_data{
		id = 99080203
		,name = ?T("2星镇灵戒指")
		,rand_num = 1
	};
get(99080303) -> 
	#gift_data{
		id = 99080303
		,name = ?T("3星镇灵戒指")
		,rand_num = 1
	};
get(99080403) -> 
	#gift_data{
		id = 99080403
		,name = ?T("4星镇灵戒指")
		,rand_num = 1
	};
get(99080503) -> 
	#gift_data{
		id = 99080503
		,name = ?T("5星镇灵戒指")
		,rand_num = 1
	};
get(99080603) -> 
	#gift_data{
		id = 99080603
		,name = ?T("6星镇灵戒指")
		,rand_num = 1
	};
get(99080703) -> 
	#gift_data{
		id = 99080703
		,name = ?T("7星镇灵戒指")
		,rand_num = 1
	};
get(99080803) -> 
	#gift_data{
		id = 99080803
		,name = ?T("8星镇灵戒指")
		,rand_num = 1
	};
get(99080903) -> 
	#gift_data{
		id = 99080903
		,name = ?T("9星镇灵戒指")
		,rand_num = 1
	};
get(99081003) -> 
	#gift_data{
		id = 99081003
		,name = ?T("10星镇灵戒指")
		,rand_num = 1
	};
get(99080104) -> 
	#gift_data{
		id = 99080104
		,name = ?T("1星镇灵手镯")
		,rand_num = 1
	};
get(99080204) -> 
	#gift_data{
		id = 99080204
		,name = ?T("2星镇灵手镯")
		,rand_num = 1
	};
get(99080304) -> 
	#gift_data{
		id = 99080304
		,name = ?T("3星镇灵手镯")
		,rand_num = 1
	};
get(99080404) -> 
	#gift_data{
		id = 99080404
		,name = ?T("4星镇灵手镯")
		,rand_num = 1
	};
get(99080504) -> 
	#gift_data{
		id = 99080504
		,name = ?T("5星镇灵手镯")
		,rand_num = 1
	};
get(99080604) -> 
	#gift_data{
		id = 99080604
		,name = ?T("6星镇灵手镯")
		,rand_num = 1
	};
get(99080704) -> 
	#gift_data{
		id = 99080704
		,name = ?T("7星镇灵手镯")
		,rand_num = 1
	};
get(99080804) -> 
	#gift_data{
		id = 99080804
		,name = ?T("8星镇灵手镯")
		,rand_num = 1
	};
get(99080904) -> 
	#gift_data{
		id = 99080904
		,name = ?T("9星镇灵手镯")
		,rand_num = 1
	};
get(99081004) -> 
	#gift_data{
		id = 99081004
		,name = ?T("10星镇灵手镯")
		,rand_num = 1
	};
get(99090101) -> 
	#gift_data{
		id = 99090101
		,name = ?T("1星魔甲耳环")
		,rand_num = 1
	};
get(99090201) -> 
	#gift_data{
		id = 99090201
		,name = ?T("2星魔甲耳环")
		,rand_num = 1
	};
get(99090301) -> 
	#gift_data{
		id = 99090301
		,name = ?T("3星魔甲耳环")
		,rand_num = 1
	};
get(99090401) -> 
	#gift_data{
		id = 99090401
		,name = ?T("4星魔甲耳环")
		,rand_num = 1
	};
get(99090501) -> 
	#gift_data{
		id = 99090501
		,name = ?T("5星魔甲耳环")
		,rand_num = 1
	};
get(99090601) -> 
	#gift_data{
		id = 99090601
		,name = ?T("6星魔甲耳环")
		,rand_num = 1
	};
get(99090701) -> 
	#gift_data{
		id = 99090701
		,name = ?T("7星魔甲耳环")
		,rand_num = 1
	};
get(99090801) -> 
	#gift_data{
		id = 99090801
		,name = ?T("8星魔甲耳环")
		,rand_num = 1
	};
get(99090901) -> 
	#gift_data{
		id = 99090901
		,name = ?T("9星魔甲耳环")
		,rand_num = 1
	};
get(99091001) -> 
	#gift_data{
		id = 99091001
		,name = ?T("10星魔甲耳环")
		,rand_num = 1
	};
get(99090102) -> 
	#gift_data{
		id = 99090102
		,name = ?T("1星魔甲项链")
		,rand_num = 1
	};
get(99090202) -> 
	#gift_data{
		id = 99090202
		,name = ?T("2星魔甲项链")
		,rand_num = 1
	};
get(99090302) -> 
	#gift_data{
		id = 99090302
		,name = ?T("3星魔甲项链")
		,rand_num = 1
	};
get(99090402) -> 
	#gift_data{
		id = 99090402
		,name = ?T("4星魔甲项链")
		,rand_num = 1
	};
get(99090502) -> 
	#gift_data{
		id = 99090502
		,name = ?T("5星魔甲项链")
		,rand_num = 1
	};
get(99090602) -> 
	#gift_data{
		id = 99090602
		,name = ?T("6星魔甲项链")
		,rand_num = 1
	};
get(99090702) -> 
	#gift_data{
		id = 99090702
		,name = ?T("7星魔甲项链")
		,rand_num = 1
	};
get(99090802) -> 
	#gift_data{
		id = 99090802
		,name = ?T("8星魔甲项链")
		,rand_num = 1
	};
get(99090902) -> 
	#gift_data{
		id = 99090902
		,name = ?T("9星魔甲项链")
		,rand_num = 1
	};
get(99091002) -> 
	#gift_data{
		id = 99091002
		,name = ?T("10星魔甲项链")
		,rand_num = 1
	};
get(99090103) -> 
	#gift_data{
		id = 99090103
		,name = ?T("1星魔甲戒指")
		,rand_num = 1
	};
get(99090203) -> 
	#gift_data{
		id = 99090203
		,name = ?T("2星魔甲戒指")
		,rand_num = 1
	};
get(99090303) -> 
	#gift_data{
		id = 99090303
		,name = ?T("3星魔甲戒指")
		,rand_num = 1
	};
get(99090403) -> 
	#gift_data{
		id = 99090403
		,name = ?T("4星魔甲戒指")
		,rand_num = 1
	};
get(99090503) -> 
	#gift_data{
		id = 99090503
		,name = ?T("5星魔甲戒指")
		,rand_num = 1
	};
get(99090603) -> 
	#gift_data{
		id = 99090603
		,name = ?T("6星魔甲戒指")
		,rand_num = 1
	};
get(99090703) -> 
	#gift_data{
		id = 99090703
		,name = ?T("7星魔甲戒指")
		,rand_num = 1
	};
get(99090803) -> 
	#gift_data{
		id = 99090803
		,name = ?T("8星魔甲戒指")
		,rand_num = 1
	};
get(99090903) -> 
	#gift_data{
		id = 99090903
		,name = ?T("9星魔甲戒指")
		,rand_num = 1
	};
get(99091003) -> 
	#gift_data{
		id = 99091003
		,name = ?T("10星魔甲戒指")
		,rand_num = 1
	};
get(99090104) -> 
	#gift_data{
		id = 99090104
		,name = ?T("1星魔甲手镯")
		,rand_num = 1
	};
get(99090204) -> 
	#gift_data{
		id = 99090204
		,name = ?T("2星魔甲手镯")
		,rand_num = 1
	};
get(99090304) -> 
	#gift_data{
		id = 99090304
		,name = ?T("3星魔甲手镯")
		,rand_num = 1
	};
get(99090404) -> 
	#gift_data{
		id = 99090404
		,name = ?T("4星魔甲手镯")
		,rand_num = 1
	};
get(99090504) -> 
	#gift_data{
		id = 99090504
		,name = ?T("5星魔甲手镯")
		,rand_num = 1
	};
get(99090604) -> 
	#gift_data{
		id = 99090604
		,name = ?T("6星魔甲手镯")
		,rand_num = 1
	};
get(99090704) -> 
	#gift_data{
		id = 99090704
		,name = ?T("7星魔甲手镯")
		,rand_num = 1
	};
get(99090804) -> 
	#gift_data{
		id = 99090804
		,name = ?T("8星魔甲手镯")
		,rand_num = 1
	};
get(99090904) -> 
	#gift_data{
		id = 99090904
		,name = ?T("9星魔甲手镯")
		,rand_num = 1
	};
get(99091004) -> 
	#gift_data{
		id = 99091004
		,name = ?T("10星魔甲手镯")
		,rand_num = 1
	};
get(99100101) -> 
	#gift_data{
		id = 99100101
		,name = ?T("1星神战耳环")
		,rand_num = 1
	};
get(99100201) -> 
	#gift_data{
		id = 99100201
		,name = ?T("2星神战耳环")
		,rand_num = 1
	};
get(99100301) -> 
	#gift_data{
		id = 99100301
		,name = ?T("3星神战耳环")
		,rand_num = 1
	};
get(99100401) -> 
	#gift_data{
		id = 99100401
		,name = ?T("4星神战耳环")
		,rand_num = 1
	};
get(99100501) -> 
	#gift_data{
		id = 99100501
		,name = ?T("5星神战耳环")
		,rand_num = 1
	};
get(99100601) -> 
	#gift_data{
		id = 99100601
		,name = ?T("6星神战耳环")
		,rand_num = 1
	};
get(99100701) -> 
	#gift_data{
		id = 99100701
		,name = ?T("7星神战耳环")
		,rand_num = 1
	};
get(99100801) -> 
	#gift_data{
		id = 99100801
		,name = ?T("8星神战耳环")
		,rand_num = 1
	};
get(99100901) -> 
	#gift_data{
		id = 99100901
		,name = ?T("9星神战耳环")
		,rand_num = 1
	};
get(99101001) -> 
	#gift_data{
		id = 99101001
		,name = ?T("10星神战耳环")
		,rand_num = 1
	};
get(99100102) -> 
	#gift_data{
		id = 99100102
		,name = ?T("1星神战项链")
		,rand_num = 1
	};
get(99100202) -> 
	#gift_data{
		id = 99100202
		,name = ?T("2星神战项链")
		,rand_num = 1
	};
get(99100302) -> 
	#gift_data{
		id = 99100302
		,name = ?T("3星神战项链")
		,rand_num = 1
	};
get(99100402) -> 
	#gift_data{
		id = 99100402
		,name = ?T("4星神战项链")
		,rand_num = 1
	};
get(99100502) -> 
	#gift_data{
		id = 99100502
		,name = ?T("5星神战项链")
		,rand_num = 1
	};
get(99100602) -> 
	#gift_data{
		id = 99100602
		,name = ?T("6星神战项链")
		,rand_num = 1
	};
get(99100702) -> 
	#gift_data{
		id = 99100702
		,name = ?T("7星神战项链")
		,rand_num = 1
	};
get(99100802) -> 
	#gift_data{
		id = 99100802
		,name = ?T("8星神战项链")
		,rand_num = 1
	};
get(99100902) -> 
	#gift_data{
		id = 99100902
		,name = ?T("9星神战项链")
		,rand_num = 1
	};
get(99101002) -> 
	#gift_data{
		id = 99101002
		,name = ?T("10星神战项链")
		,rand_num = 1
	};
get(99100103) -> 
	#gift_data{
		id = 99100103
		,name = ?T("1星神战戒指")
		,rand_num = 1
	};
get(99100203) -> 
	#gift_data{
		id = 99100203
		,name = ?T("2星神战戒指")
		,rand_num = 1
	};
get(99100303) -> 
	#gift_data{
		id = 99100303
		,name = ?T("3星神战戒指")
		,rand_num = 1
	};
get(99100403) -> 
	#gift_data{
		id = 99100403
		,name = ?T("4星神战戒指")
		,rand_num = 1
	};
get(99100503) -> 
	#gift_data{
		id = 99100503
		,name = ?T("5星神战戒指")
		,rand_num = 1
	};
get(99100603) -> 
	#gift_data{
		id = 99100603
		,name = ?T("6星神战戒指")
		,rand_num = 1
	};
get(99100703) -> 
	#gift_data{
		id = 99100703
		,name = ?T("7星神战戒指")
		,rand_num = 1
	};
get(99100803) -> 
	#gift_data{
		id = 99100803
		,name = ?T("8星神战戒指")
		,rand_num = 1
	};
get(99100903) -> 
	#gift_data{
		id = 99100903
		,name = ?T("9星神战戒指")
		,rand_num = 1
	};
get(99101003) -> 
	#gift_data{
		id = 99101003
		,name = ?T("10星神战戒指")
		,rand_num = 1
	};
get(99100104) -> 
	#gift_data{
		id = 99100104
		,name = ?T("1星神战手镯")
		,rand_num = 1
	};
get(99100204) -> 
	#gift_data{
		id = 99100204
		,name = ?T("2星神战手镯")
		,rand_num = 1
	};
get(99100304) -> 
	#gift_data{
		id = 99100304
		,name = ?T("3星神战手镯")
		,rand_num = 1
	};
get(99100404) -> 
	#gift_data{
		id = 99100404
		,name = ?T("4星神战手镯")
		,rand_num = 1
	};
get(99100504) -> 
	#gift_data{
		id = 99100504
		,name = ?T("5星神战手镯")
		,rand_num = 1
	};
get(99100604) -> 
	#gift_data{
		id = 99100604
		,name = ?T("6星神战手镯")
		,rand_num = 1
	};
get(99100704) -> 
	#gift_data{
		id = 99100704
		,name = ?T("7星神战手镯")
		,rand_num = 1
	};
get(99100804) -> 
	#gift_data{
		id = 99100804
		,name = ?T("8星神战手镯")
		,rand_num = 1
	};
get(99100904) -> 
	#gift_data{
		id = 99100904
		,name = ?T("9星神战手镯")
		,rand_num = 1
	};
get(99101004) -> 
	#gift_data{
		id = 99101004
		,name = ?T("10星神战手镯")
		,rand_num = 1
	};
get(99110101) -> 
	#gift_data{
		id = 99110101
		,name = ?T("1星龙威耳环")
		,rand_num = 1
	};
get(99110201) -> 
	#gift_data{
		id = 99110201
		,name = ?T("2星龙威耳环")
		,rand_num = 1
	};
get(99110301) -> 
	#gift_data{
		id = 99110301
		,name = ?T("3星龙威耳环")
		,rand_num = 1
	};
get(99110401) -> 
	#gift_data{
		id = 99110401
		,name = ?T("4星龙威耳环")
		,rand_num = 1
	};
get(99110501) -> 
	#gift_data{
		id = 99110501
		,name = ?T("5星龙威耳环")
		,rand_num = 1
	};
get(99110601) -> 
	#gift_data{
		id = 99110601
		,name = ?T("6星龙威耳环")
		,rand_num = 1
	};
get(99110701) -> 
	#gift_data{
		id = 99110701
		,name = ?T("7星龙威耳环")
		,rand_num = 1
	};
get(99110801) -> 
	#gift_data{
		id = 99110801
		,name = ?T("8星龙威耳环")
		,rand_num = 1
	};
get(99110901) -> 
	#gift_data{
		id = 99110901
		,name = ?T("9星龙威耳环")
		,rand_num = 1
	};
get(99111001) -> 
	#gift_data{
		id = 99111001
		,name = ?T("10星龙威耳环")
		,rand_num = 1
	};
get(99110102) -> 
	#gift_data{
		id = 99110102
		,name = ?T("1星龙威项链")
		,rand_num = 1
	};
get(99110202) -> 
	#gift_data{
		id = 99110202
		,name = ?T("2星龙威项链")
		,rand_num = 1
	};
get(99110302) -> 
	#gift_data{
		id = 99110302
		,name = ?T("3星龙威项链")
		,rand_num = 1
	};
get(99110402) -> 
	#gift_data{
		id = 99110402
		,name = ?T("4星龙威项链")
		,rand_num = 1
	};
get(99110502) -> 
	#gift_data{
		id = 99110502
		,name = ?T("5星龙威项链")
		,rand_num = 1
	};
get(99110602) -> 
	#gift_data{
		id = 99110602
		,name = ?T("6星龙威项链")
		,rand_num = 1
	};
get(99110702) -> 
	#gift_data{
		id = 99110702
		,name = ?T("7星龙威项链")
		,rand_num = 1
	};
get(99110802) -> 
	#gift_data{
		id = 99110802
		,name = ?T("8星龙威项链")
		,rand_num = 1
	};
get(99110902) -> 
	#gift_data{
		id = 99110902
		,name = ?T("9星龙威项链")
		,rand_num = 1
	};
get(99111002) -> 
	#gift_data{
		id = 99111002
		,name = ?T("10星龙威项链")
		,rand_num = 1
	};
get(99110103) -> 
	#gift_data{
		id = 99110103
		,name = ?T("1星龙威戒指")
		,rand_num = 1
	};
get(99110203) -> 
	#gift_data{
		id = 99110203
		,name = ?T("2星龙威戒指")
		,rand_num = 1
	};
get(99110303) -> 
	#gift_data{
		id = 99110303
		,name = ?T("3星龙威戒指")
		,rand_num = 1
	};
get(99110403) -> 
	#gift_data{
		id = 99110403
		,name = ?T("4星龙威戒指")
		,rand_num = 1
	};
get(99110503) -> 
	#gift_data{
		id = 99110503
		,name = ?T("5星龙威戒指")
		,rand_num = 1
	};
get(99110603) -> 
	#gift_data{
		id = 99110603
		,name = ?T("6星龙威戒指")
		,rand_num = 1
	};
get(99110703) -> 
	#gift_data{
		id = 99110703
		,name = ?T("7星龙威戒指")
		,rand_num = 1
	};
get(99110803) -> 
	#gift_data{
		id = 99110803
		,name = ?T("8星龙威戒指")
		,rand_num = 1
	};
get(99110903) -> 
	#gift_data{
		id = 99110903
		,name = ?T("9星龙威戒指")
		,rand_num = 1
	};
get(99111003) -> 
	#gift_data{
		id = 99111003
		,name = ?T("10星龙威戒指")
		,rand_num = 1
	};
get(99110104) -> 
	#gift_data{
		id = 99110104
		,name = ?T("1星龙威手镯")
		,rand_num = 1
	};
get(99110204) -> 
	#gift_data{
		id = 99110204
		,name = ?T("2星龙威手镯")
		,rand_num = 1
	};
get(99110304) -> 
	#gift_data{
		id = 99110304
		,name = ?T("3星龙威手镯")
		,rand_num = 1
	};
get(99110404) -> 
	#gift_data{
		id = 99110404
		,name = ?T("4星龙威手镯")
		,rand_num = 1
	};
get(99110504) -> 
	#gift_data{
		id = 99110504
		,name = ?T("5星龙威手镯")
		,rand_num = 1
	};
get(99110604) -> 
	#gift_data{
		id = 99110604
		,name = ?T("6星龙威手镯")
		,rand_num = 1
	};
get(99110704) -> 
	#gift_data{
		id = 99110704
		,name = ?T("7星龙威手镯")
		,rand_num = 1
	};
get(99110804) -> 
	#gift_data{
		id = 99110804
		,name = ?T("8星龙威手镯")
		,rand_num = 1
	};
get(99110904) -> 
	#gift_data{
		id = 99110904
		,name = ?T("9星龙威手镯")
		,rand_num = 1
	};
get(99111004) -> 
	#gift_data{
		id = 99111004
		,name = ?T("10星龙威手镯")
		,rand_num = 1
	};
get(99120101) -> 
	#gift_data{
		id = 99120101
		,name = ?T("1星神愈耳环")
		,rand_num = 1
	};
get(99120201) -> 
	#gift_data{
		id = 99120201
		,name = ?T("2星神愈耳环")
		,rand_num = 1
	};
get(99120301) -> 
	#gift_data{
		id = 99120301
		,name = ?T("3星神愈耳环")
		,rand_num = 1
	};
get(99120401) -> 
	#gift_data{
		id = 99120401
		,name = ?T("4星神愈耳环")
		,rand_num = 1
	};
get(99120501) -> 
	#gift_data{
		id = 99120501
		,name = ?T("5星神愈耳环")
		,rand_num = 1
	};
get(99120601) -> 
	#gift_data{
		id = 99120601
		,name = ?T("6星神愈耳环")
		,rand_num = 1
	};
get(99120701) -> 
	#gift_data{
		id = 99120701
		,name = ?T("7星神愈耳环")
		,rand_num = 1
	};
get(99120801) -> 
	#gift_data{
		id = 99120801
		,name = ?T("8星神愈耳环")
		,rand_num = 1
	};
get(99120901) -> 
	#gift_data{
		id = 99120901
		,name = ?T("9星神愈耳环")
		,rand_num = 1
	};
get(99121001) -> 
	#gift_data{
		id = 99121001
		,name = ?T("10星神愈耳环")
		,rand_num = 1
	};
get(99120102) -> 
	#gift_data{
		id = 99120102
		,name = ?T("1星神愈项链")
		,rand_num = 1
	};
get(99120202) -> 
	#gift_data{
		id = 99120202
		,name = ?T("2星神愈项链")
		,rand_num = 1
	};
get(99120302) -> 
	#gift_data{
		id = 99120302
		,name = ?T("3星神愈项链")
		,rand_num = 1
	};
get(99120402) -> 
	#gift_data{
		id = 99120402
		,name = ?T("4星神愈项链")
		,rand_num = 1
	};
get(99120502) -> 
	#gift_data{
		id = 99120502
		,name = ?T("5星神愈项链")
		,rand_num = 1
	};
get(99120602) -> 
	#gift_data{
		id = 99120602
		,name = ?T("6星神愈项链")
		,rand_num = 1
	};
get(99120702) -> 
	#gift_data{
		id = 99120702
		,name = ?T("7星神愈项链")
		,rand_num = 1
	};
get(99120802) -> 
	#gift_data{
		id = 99120802
		,name = ?T("8星神愈项链")
		,rand_num = 1
	};
get(99120902) -> 
	#gift_data{
		id = 99120902
		,name = ?T("9星神愈项链")
		,rand_num = 1
	};
get(99121002) -> 
	#gift_data{
		id = 99121002
		,name = ?T("10星神愈项链")
		,rand_num = 1
	};
get(99120103) -> 
	#gift_data{
		id = 99120103
		,name = ?T("1星神愈戒指")
		,rand_num = 1
	};
get(99120203) -> 
	#gift_data{
		id = 99120203
		,name = ?T("2星神愈戒指")
		,rand_num = 1
	};
get(99120303) -> 
	#gift_data{
		id = 99120303
		,name = ?T("3星神愈戒指")
		,rand_num = 1
	};
get(99120403) -> 
	#gift_data{
		id = 99120403
		,name = ?T("4星神愈戒指")
		,rand_num = 1
	};
get(99120503) -> 
	#gift_data{
		id = 99120503
		,name = ?T("5星神愈戒指")
		,rand_num = 1
	};
get(99120603) -> 
	#gift_data{
		id = 99120603
		,name = ?T("6星神愈戒指")
		,rand_num = 1
	};
get(99120703) -> 
	#gift_data{
		id = 99120703
		,name = ?T("7星神愈戒指")
		,rand_num = 1
	};
get(99120803) -> 
	#gift_data{
		id = 99120803
		,name = ?T("8星神愈戒指")
		,rand_num = 1
	};
get(99120903) -> 
	#gift_data{
		id = 99120903
		,name = ?T("9星神愈戒指")
		,rand_num = 1
	};
get(99121003) -> 
	#gift_data{
		id = 99121003
		,name = ?T("10星神愈戒指")
		,rand_num = 1
	};
get(99120104) -> 
	#gift_data{
		id = 99120104
		,name = ?T("1星神愈手镯")
		,rand_num = 1
	};
get(99120204) -> 
	#gift_data{
		id = 99120204
		,name = ?T("2星神愈手镯")
		,rand_num = 1
	};
get(99120304) -> 
	#gift_data{
		id = 99120304
		,name = ?T("3星神愈手镯")
		,rand_num = 1
	};
get(99120404) -> 
	#gift_data{
		id = 99120404
		,name = ?T("4星神愈手镯")
		,rand_num = 1
	};
get(99120504) -> 
	#gift_data{
		id = 99120504
		,name = ?T("5星神愈手镯")
		,rand_num = 1
	};
get(99120604) -> 
	#gift_data{
		id = 99120604
		,name = ?T("6星神愈手镯")
		,rand_num = 1
	};
get(99120704) -> 
	#gift_data{
		id = 99120704
		,name = ?T("7星神愈手镯")
		,rand_num = 1
	};
get(99120804) -> 
	#gift_data{
		id = 99120804
		,name = ?T("8星神愈手镯")
		,rand_num = 1
	};
get(99120904) -> 
	#gift_data{
		id = 99120904
		,name = ?T("9星神愈手镯")
		,rand_num = 1
	};
get(99121004) -> 
	#gift_data{
		id = 99121004
		,name = ?T("10星神愈手镯")
		,rand_num = 1
	};
get(99130101) -> 
	#gift_data{
		id = 99130101
		,name = ?T("1星极速耳环")
		,rand_num = 1
	};
get(99130201) -> 
	#gift_data{
		id = 99130201
		,name = ?T("2星极速耳环")
		,rand_num = 1
	};
get(99130301) -> 
	#gift_data{
		id = 99130301
		,name = ?T("3星极速耳环")
		,rand_num = 1
	};
get(99130401) -> 
	#gift_data{
		id = 99130401
		,name = ?T("4星极速耳环")
		,rand_num = 1
	};
get(99130501) -> 
	#gift_data{
		id = 99130501
		,name = ?T("5星极速耳环")
		,rand_num = 1
	};
get(99130601) -> 
	#gift_data{
		id = 99130601
		,name = ?T("6星极速耳环")
		,rand_num = 1
	};
get(99130701) -> 
	#gift_data{
		id = 99130701
		,name = ?T("7星极速耳环")
		,rand_num = 1
	};
get(99130801) -> 
	#gift_data{
		id = 99130801
		,name = ?T("8星极速耳环")
		,rand_num = 1
	};
get(99130901) -> 
	#gift_data{
		id = 99130901
		,name = ?T("9星极速耳环")
		,rand_num = 1
	};
get(99131001) -> 
	#gift_data{
		id = 99131001
		,name = ?T("10星极速耳环")
		,rand_num = 1
	};
get(99130102) -> 
	#gift_data{
		id = 99130102
		,name = ?T("1星极速项链")
		,rand_num = 1
	};
get(99130202) -> 
	#gift_data{
		id = 99130202
		,name = ?T("2星极速项链")
		,rand_num = 1
	};
get(99130302) -> 
	#gift_data{
		id = 99130302
		,name = ?T("3星极速项链")
		,rand_num = 1
	};
get(99130402) -> 
	#gift_data{
		id = 99130402
		,name = ?T("4星极速项链")
		,rand_num = 1
	};
get(99130502) -> 
	#gift_data{
		id = 99130502
		,name = ?T("5星极速项链")
		,rand_num = 1
	};
get(99130602) -> 
	#gift_data{
		id = 99130602
		,name = ?T("6星极速项链")
		,rand_num = 1
	};
get(99130702) -> 
	#gift_data{
		id = 99130702
		,name = ?T("7星极速项链")
		,rand_num = 1
	};
get(99130802) -> 
	#gift_data{
		id = 99130802
		,name = ?T("8星极速项链")
		,rand_num = 1
	};
get(99130902) -> 
	#gift_data{
		id = 99130902
		,name = ?T("9星极速项链")
		,rand_num = 1
	};
get(99131002) -> 
	#gift_data{
		id = 99131002
		,name = ?T("10星极速项链")
		,rand_num = 1
	};
get(99130103) -> 
	#gift_data{
		id = 99130103
		,name = ?T("1星极速戒指")
		,rand_num = 1
	};
get(99130203) -> 
	#gift_data{
		id = 99130203
		,name = ?T("2星极速戒指")
		,rand_num = 1
	};
get(99130303) -> 
	#gift_data{
		id = 99130303
		,name = ?T("3星极速戒指")
		,rand_num = 1
	};
get(99130403) -> 
	#gift_data{
		id = 99130403
		,name = ?T("4星极速戒指")
		,rand_num = 1
	};
get(99130503) -> 
	#gift_data{
		id = 99130503
		,name = ?T("5星极速戒指")
		,rand_num = 1
	};
get(99130603) -> 
	#gift_data{
		id = 99130603
		,name = ?T("6星极速戒指")
		,rand_num = 1
	};
get(99130703) -> 
	#gift_data{
		id = 99130703
		,name = ?T("7星极速戒指")
		,rand_num = 1
	};
get(99130803) -> 
	#gift_data{
		id = 99130803
		,name = ?T("8星极速戒指")
		,rand_num = 1
	};
get(99130903) -> 
	#gift_data{
		id = 99130903
		,name = ?T("9星极速戒指")
		,rand_num = 1
	};
get(99131003) -> 
	#gift_data{
		id = 99131003
		,name = ?T("10星极速戒指")
		,rand_num = 1
	};
get(99130104) -> 
	#gift_data{
		id = 99130104
		,name = ?T("1星极速手镯")
		,rand_num = 1
	};
get(99130204) -> 
	#gift_data{
		id = 99130204
		,name = ?T("2星极速手镯")
		,rand_num = 1
	};
get(99130304) -> 
	#gift_data{
		id = 99130304
		,name = ?T("3星极速手镯")
		,rand_num = 1
	};
get(99130404) -> 
	#gift_data{
		id = 99130404
		,name = ?T("4星极速手镯")
		,rand_num = 1
	};
get(99130504) -> 
	#gift_data{
		id = 99130504
		,name = ?T("5星极速手镯")
		,rand_num = 1
	};
get(99130604) -> 
	#gift_data{
		id = 99130604
		,name = ?T("6星极速手镯")
		,rand_num = 1
	};
get(99130704) -> 
	#gift_data{
		id = 99130704
		,name = ?T("7星极速手镯")
		,rand_num = 1
	};
get(99130804) -> 
	#gift_data{
		id = 99130804
		,name = ?T("8星极速手镯")
		,rand_num = 1
	};
get(99130904) -> 
	#gift_data{
		id = 99130904
		,name = ?T("9星极速手镯")
		,rand_num = 1
	};
get(99131004) -> 
	#gift_data{
		id = 99131004
		,name = ?T("10星极速手镯")
		,rand_num = 1
	};
get(99140101) -> 
	#gift_data{
		id = 99140101
		,name = ?T("1星玄护耳环")
		,rand_num = 1
	};
get(99140201) -> 
	#gift_data{
		id = 99140201
		,name = ?T("2星玄护耳环")
		,rand_num = 1
	};
get(99140301) -> 
	#gift_data{
		id = 99140301
		,name = ?T("3星玄护耳环")
		,rand_num = 1
	};
get(99140401) -> 
	#gift_data{
		id = 99140401
		,name = ?T("4星玄护耳环")
		,rand_num = 1
	};
get(99140501) -> 
	#gift_data{
		id = 99140501
		,name = ?T("5星玄护耳环")
		,rand_num = 1
	};
get(99140601) -> 
	#gift_data{
		id = 99140601
		,name = ?T("6星玄护耳环")
		,rand_num = 1
	};
get(99140701) -> 
	#gift_data{
		id = 99140701
		,name = ?T("7星玄护耳环")
		,rand_num = 1
	};
get(99140801) -> 
	#gift_data{
		id = 99140801
		,name = ?T("8星玄护耳环")
		,rand_num = 1
	};
get(99140901) -> 
	#gift_data{
		id = 99140901
		,name = ?T("9星玄护耳环")
		,rand_num = 1
	};
get(99141001) -> 
	#gift_data{
		id = 99141001
		,name = ?T("10星玄护耳环")
		,rand_num = 1
	};
get(99140102) -> 
	#gift_data{
		id = 99140102
		,name = ?T("1星玄护项链")
		,rand_num = 1
	};
get(99140202) -> 
	#gift_data{
		id = 99140202
		,name = ?T("2星玄护项链")
		,rand_num = 1
	};
get(99140302) -> 
	#gift_data{
		id = 99140302
		,name = ?T("3星玄护项链")
		,rand_num = 1
	};
get(99140402) -> 
	#gift_data{
		id = 99140402
		,name = ?T("4星玄护项链")
		,rand_num = 1
	};
get(99140502) -> 
	#gift_data{
		id = 99140502
		,name = ?T("5星玄护项链")
		,rand_num = 1
	};
get(99140602) -> 
	#gift_data{
		id = 99140602
		,name = ?T("6星玄护项链")
		,rand_num = 1
	};
get(99140702) -> 
	#gift_data{
		id = 99140702
		,name = ?T("7星玄护项链")
		,rand_num = 1
	};
get(99140802) -> 
	#gift_data{
		id = 99140802
		,name = ?T("8星玄护项链")
		,rand_num = 1
	};
get(99140902) -> 
	#gift_data{
		id = 99140902
		,name = ?T("9星玄护项链")
		,rand_num = 1
	};
get(99141002) -> 
	#gift_data{
		id = 99141002
		,name = ?T("10星玄护项链")
		,rand_num = 1
	};
get(99140103) -> 
	#gift_data{
		id = 99140103
		,name = ?T("1星玄护戒指")
		,rand_num = 1
	};
get(99140203) -> 
	#gift_data{
		id = 99140203
		,name = ?T("2星玄护戒指")
		,rand_num = 1
	};
get(99140303) -> 
	#gift_data{
		id = 99140303
		,name = ?T("3星玄护戒指")
		,rand_num = 1
	};
get(99140403) -> 
	#gift_data{
		id = 99140403
		,name = ?T("4星玄护戒指")
		,rand_num = 1
	};
get(99140503) -> 
	#gift_data{
		id = 99140503
		,name = ?T("5星玄护戒指")
		,rand_num = 1
	};
get(99140603) -> 
	#gift_data{
		id = 99140603
		,name = ?T("6星玄护戒指")
		,rand_num = 1
	};
get(99140703) -> 
	#gift_data{
		id = 99140703
		,name = ?T("7星玄护戒指")
		,rand_num = 1
	};
get(99140803) -> 
	#gift_data{
		id = 99140803
		,name = ?T("8星玄护戒指")
		,rand_num = 1
	};
get(99140903) -> 
	#gift_data{
		id = 99140903
		,name = ?T("9星玄护戒指")
		,rand_num = 1
	};
get(99141003) -> 
	#gift_data{
		id = 99141003
		,name = ?T("10星玄护戒指")
		,rand_num = 1
	};
get(99140104) -> 
	#gift_data{
		id = 99140104
		,name = ?T("1星玄护手镯")
		,rand_num = 1
	};
get(99140204) -> 
	#gift_data{
		id = 99140204
		,name = ?T("2星玄护手镯")
		,rand_num = 1
	};
get(99140304) -> 
	#gift_data{
		id = 99140304
		,name = ?T("3星玄护手镯")
		,rand_num = 1
	};
get(99140404) -> 
	#gift_data{
		id = 99140404
		,name = ?T("4星玄护手镯")
		,rand_num = 1
	};
get(99140504) -> 
	#gift_data{
		id = 99140504
		,name = ?T("5星玄护手镯")
		,rand_num = 1
	};
get(99140604) -> 
	#gift_data{
		id = 99140604
		,name = ?T("6星玄护手镯")
		,rand_num = 1
	};
get(99140704) -> 
	#gift_data{
		id = 99140704
		,name = ?T("7星玄护手镯")
		,rand_num = 1
	};
get(99140804) -> 
	#gift_data{
		id = 99140804
		,name = ?T("8星玄护手镯")
		,rand_num = 1
	};
get(99140904) -> 
	#gift_data{
		id = 99140904
		,name = ?T("9星玄护手镯")
		,rand_num = 1
	};
get(99141004) -> 
	#gift_data{
		id = 99141004
		,name = ?T("10星玄护手镯")
		,rand_num = 1
	};
get(89010301) -> 
	#gift_data{
		id = 89010301
		,name = ?T("3星勇气")
		,rand_num = 1
	};
get(89020301) -> 
	#gift_data{
		id = 89020301
		,name = ?T("3星狂怒")
		,rand_num = 1
	};
get(89030301) -> 
	#gift_data{
		id = 89030301
		,name = ?T("3星斗志")
		,rand_num = 1
	};
get(89040301) -> 
	#gift_data{
		id = 89040301
		,name = ?T("3星灵咏")
		,rand_num = 1
	};
get(89050301) -> 
	#gift_data{
		id = 89050301
		,name = ?T("3星穿甲")
		,rand_num = 1
	};
get(89060301) -> 
	#gift_data{
		id = 89060301
		,name = ?T("3星破法")
		,rand_num = 1
	};
get(89070301) -> 
	#gift_data{
		id = 89070301
		,name = ?T("3星斗战")
		,rand_num = 1
	};
get(89080301) -> 
	#gift_data{
		id = 89080301
		,name = ?T("3星镇灵")
		,rand_num = 1
	};
get(89090301) -> 
	#gift_data{
		id = 89090301
		,name = ?T("3星魔甲")
		,rand_num = 1
	};
get(89100301) -> 
	#gift_data{
		id = 89100301
		,name = ?T("3星神战")
		,rand_num = 1
	};
get(89110301) -> 
	#gift_data{
		id = 89110301
		,name = ?T("3星龙威")
		,rand_num = 1
	};
get(89120301) -> 
	#gift_data{
		id = 89120301
		,name = ?T("3星神愈")
		,rand_num = 1
	};
get(89130301) -> 
	#gift_data{
		id = 89130301
		,name = ?T("3星极速")
		,rand_num = 1
	};
get(89140301) -> 
	#gift_data{
		id = 89140301
		,name = ?T("3星玄护")
		,rand_num = 1
	};
get(89150301) -> 
	#gift_data{
		id = 89150301
		,name = ?T("3星芊佑")
		,rand_num = 1
	};
get(89010501) -> 
	#gift_data{
		id = 89010501
		,name = ?T("5星勇气")
		,rand_num = 1
	};
get(89020501) -> 
	#gift_data{
		id = 89020501
		,name = ?T("5星狂怒")
		,rand_num = 1
	};
get(89030501) -> 
	#gift_data{
		id = 89030501
		,name = ?T("5星斗志")
		,rand_num = 1
	};
get(89040501) -> 
	#gift_data{
		id = 89040501
		,name = ?T("5星灵咏")
		,rand_num = 1
	};
get(89050501) -> 
	#gift_data{
		id = 89050501
		,name = ?T("5星穿甲")
		,rand_num = 1
	};
get(89060501) -> 
	#gift_data{
		id = 89060501
		,name = ?T("5星破法")
		,rand_num = 1
	};
get(89070501) -> 
	#gift_data{
		id = 89070501
		,name = ?T("5星斗战")
		,rand_num = 1
	};
get(89080501) -> 
	#gift_data{
		id = 89080501
		,name = ?T("5星镇灵")
		,rand_num = 1
	};
get(89090501) -> 
	#gift_data{
		id = 89090501
		,name = ?T("5星魔甲")
		,rand_num = 1
	};
get(89100501) -> 
	#gift_data{
		id = 89100501
		,name = ?T("5星神战")
		,rand_num = 1
	};
get(89110501) -> 
	#gift_data{
		id = 89110501
		,name = ?T("5星龙威")
		,rand_num = 1
	};
get(89120501) -> 
	#gift_data{
		id = 89120501
		,name = ?T("5星神愈")
		,rand_num = 1
	};
get(89130501) -> 
	#gift_data{
		id = 89130501
		,name = ?T("5星极速")
		,rand_num = 1
	};
get(89140501) -> 
	#gift_data{
		id = 89140501
		,name = ?T("5星玄护")
		,rand_num = 1
	};
get(89150501) -> 
	#gift_data{
		id = 89150501
		,name = ?T("5星芊佑")
		,rand_num = 1
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

rand_list(89140501) ->   [	#gift_rand_data{
		id = 89140501
		,name = ?T("5星玄护耳环")
		,bid = 14050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89140501
		,name = ?T("5星玄护项链")
		,bid = 14050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89140501
		,name = ?T("5星玄护戒指")
		,bid = 14050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89140501
		,name = ?T("5星玄护手镯")
		,bid = 14050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89130501) ->   [	#gift_rand_data{
		id = 89130501
		,name = ?T("5星极速耳环")
		,bid = 13050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89130501
		,name = ?T("5星极速项链")
		,bid = 13050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89130501
		,name = ?T("5星极速戒指")
		,bid = 13050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89130501
		,name = ?T("5星极速手镯")
		,bid = 13050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89120501) ->   [	#gift_rand_data{
		id = 89120501
		,name = ?T("5星神愈耳环")
		,bid = 12050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89120501
		,name = ?T("5星神愈项链")
		,bid = 12050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89120501
		,name = ?T("5星神愈戒指")
		,bid = 12050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89120501
		,name = ?T("5星神愈手镯")
		,bid = 12050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89110501) ->   [	#gift_rand_data{
		id = 89110501
		,name = ?T("5星龙威耳环")
		,bid = 11050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89110501
		,name = ?T("5星龙威项链")
		,bid = 11050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89110501
		,name = ?T("5星龙威戒指")
		,bid = 11050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89110501
		,name = ?T("5星龙威手镯")
		,bid = 11050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89100501) ->   [	#gift_rand_data{
		id = 89100501
		,name = ?T("5星神战耳环")
		,bid = 10050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89100501
		,name = ?T("5星神战项链")
		,bid = 10050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89100501
		,name = ?T("5星神战戒指")
		,bid = 10050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89100501
		,name = ?T("5星神战手镯")
		,bid = 10050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89090501) ->   [	#gift_rand_data{
		id = 89090501
		,name = ?T("5星魔甲耳环")
		,bid = 9050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89090501
		,name = ?T("5星魔甲项链")
		,bid = 9050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89090501
		,name = ?T("5星魔甲戒指")
		,bid = 9050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89090501
		,name = ?T("5星魔甲手镯")
		,bid = 9050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89080501) ->   [	#gift_rand_data{
		id = 89080501
		,name = ?T("5星镇灵耳环")
		,bid = 8050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89080501
		,name = ?T("5星镇灵项链")
		,bid = 8050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89080501
		,name = ?T("5星镇灵戒指")
		,bid = 8050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89080501
		,name = ?T("5星镇灵手镯")
		,bid = 8050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89070501) ->   [	#gift_rand_data{
		id = 89070501
		,name = ?T("5星斗战耳环")
		,bid = 7050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89070501
		,name = ?T("5星斗战项链")
		,bid = 7050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89070501
		,name = ?T("5星斗战戒指")
		,bid = 7050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89070501
		,name = ?T("5星斗战手镯")
		,bid = 7050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89060501) ->   [	#gift_rand_data{
		id = 89060501
		,name = ?T("5星破法耳环")
		,bid = 6050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89060501
		,name = ?T("5星破法项链")
		,bid = 6050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89060501
		,name = ?T("5星破法戒指")
		,bid = 6050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89060501
		,name = ?T("5星破法手镯")
		,bid = 6050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89050501) ->   [	#gift_rand_data{
		id = 89050501
		,name = ?T("5星穿甲耳环")
		,bid = 5050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89050501
		,name = ?T("5星穿甲项链")
		,bid = 5050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89050501
		,name = ?T("5星穿甲戒指")
		,bid = 5050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89050501
		,name = ?T("5星穿甲手镯")
		,bid = 5050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89040501) ->   [	#gift_rand_data{
		id = 89040501
		,name = ?T("5星灵咏耳环")
		,bid = 4050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89040501
		,name = ?T("5星灵咏项链")
		,bid = 4050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89040501
		,name = ?T("5星灵咏戒指")
		,bid = 4050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89040501
		,name = ?T("5星灵咏手镯")
		,bid = 4050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89030501) ->   [	#gift_rand_data{
		id = 89030501
		,name = ?T("5星斗志耳环")
		,bid = 3050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89030501
		,name = ?T("5星斗志项链")
		,bid = 3050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89030501
		,name = ?T("5星斗志戒指")
		,bid = 3050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89030501
		,name = ?T("5星斗志手镯")
		,bid = 3050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89020501) ->   [	#gift_rand_data{
		id = 89020501
		,name = ?T("5星狂怒耳环")
		,bid = 2050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89020501
		,name = ?T("5星狂怒项链")
		,bid = 2050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89020501
		,name = ?T("5星狂怒戒指")
		,bid = 2050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89020501
		,name = ?T("5星狂怒手镯")
		,bid = 2050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89010501) ->   [	#gift_rand_data{
		id = 89010501
		,name = ?T("5星勇气耳环")
		,bid = 1050201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89010501
		,name = ?T("5星勇气项链")
		,bid = 1050202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89010501
		,name = ?T("5星勇气戒指")
		,bid = 1050203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89010501
		,name = ?T("5星勇气手镯")
		,bid = 1050204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89140301) ->   [	#gift_rand_data{
		id = 89140301
		,name = ?T("3星玄护耳环")
		,bid = 14030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89140301
		,name = ?T("3星玄护项链")
		,bid = 14030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89140301
		,name = ?T("3星玄护戒指")
		,bid = 14030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89140301
		,name = ?T("3星玄护手镯")
		,bid = 14030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89130301) ->   [	#gift_rand_data{
		id = 89130301
		,name = ?T("3星极速耳环")
		,bid = 13030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89130301
		,name = ?T("3星极速项链")
		,bid = 13030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89130301
		,name = ?T("3星极速戒指")
		,bid = 13030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89130301
		,name = ?T("3星极速手镯")
		,bid = 13030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89120301) ->   [	#gift_rand_data{
		id = 89120301
		,name = ?T("3星神愈耳环")
		,bid = 12030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89120301
		,name = ?T("3星神愈项链")
		,bid = 12030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89120301
		,name = ?T("3星神愈戒指")
		,bid = 12030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89120301
		,name = ?T("3星神愈手镯")
		,bid = 12030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89110301) ->   [	#gift_rand_data{
		id = 89110301
		,name = ?T("3星龙威耳环")
		,bid = 11030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89110301
		,name = ?T("3星龙威项链")
		,bid = 11030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89110301
		,name = ?T("3星龙威戒指")
		,bid = 11030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89110301
		,name = ?T("3星龙威手镯")
		,bid = 11030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89100301) ->   [	#gift_rand_data{
		id = 89100301
		,name = ?T("3星神战耳环")
		,bid = 10030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89100301
		,name = ?T("3星神战项链")
		,bid = 10030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89100301
		,name = ?T("3星神战戒指")
		,bid = 10030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89100301
		,name = ?T("3星神战手镯")
		,bid = 10030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89090301) ->   [	#gift_rand_data{
		id = 89090301
		,name = ?T("3星魔甲耳环")
		,bid = 9030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89090301
		,name = ?T("3星魔甲项链")
		,bid = 9030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89090301
		,name = ?T("3星魔甲戒指")
		,bid = 9030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89090301
		,name = ?T("3星魔甲手镯")
		,bid = 9030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89080301) ->   [	#gift_rand_data{
		id = 89080301
		,name = ?T("3星镇灵耳环")
		,bid = 8030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89080301
		,name = ?T("3星镇灵项链")
		,bid = 8030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89080301
		,name = ?T("3星镇灵戒指")
		,bid = 8030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89080301
		,name = ?T("3星镇灵手镯")
		,bid = 8030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89070301) ->   [	#gift_rand_data{
		id = 89070301
		,name = ?T("3星斗战耳环")
		,bid = 7030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89070301
		,name = ?T("3星斗战项链")
		,bid = 7030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89070301
		,name = ?T("3星斗战戒指")
		,bid = 7030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89070301
		,name = ?T("3星斗战手镯")
		,bid = 7030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89060301) ->   [	#gift_rand_data{
		id = 89060301
		,name = ?T("3星破法耳环")
		,bid = 6030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89060301
		,name = ?T("3星破法项链")
		,bid = 6030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89060301
		,name = ?T("3星破法戒指")
		,bid = 6030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89060301
		,name = ?T("3星破法手镯")
		,bid = 6030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89050301) ->   [	#gift_rand_data{
		id = 89050301
		,name = ?T("3星穿甲耳环")
		,bid = 5030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89050301
		,name = ?T("3星穿甲项链")
		,bid = 5030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89050301
		,name = ?T("3星穿甲戒指")
		,bid = 5030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89050301
		,name = ?T("3星穿甲手镯")
		,bid = 5030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89040301) ->   [	#gift_rand_data{
		id = 89040301
		,name = ?T("3星灵咏耳环")
		,bid = 4030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89040301
		,name = ?T("3星灵咏项链")
		,bid = 4030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89040301
		,name = ?T("3星灵咏戒指")
		,bid = 4030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89040301
		,name = ?T("3星灵咏手镯")
		,bid = 4030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89030301) ->   [	#gift_rand_data{
		id = 89030301
		,name = ?T("3星斗志耳环")
		,bid = 3030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89030301
		,name = ?T("3星斗志项链")
		,bid = 3030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89030301
		,name = ?T("3星斗志戒指")
		,bid = 3030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89030301
		,name = ?T("3星斗志手镯")
		,bid = 3030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89020301) ->   [	#gift_rand_data{
		id = 89020301
		,name = ?T("3星狂怒耳环")
		,bid = 2030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89020301
		,name = ?T("3星狂怒项链")
		,bid = 2030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89020301
		,name = ?T("3星狂怒戒指")
		,bid = 2030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89020301
		,name = ?T("3星狂怒手镯")
		,bid = 2030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(89010301) ->   [	#gift_rand_data{
		id = 89010301
		,name = ?T("3星勇气耳环")
		,bid = 1030201
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89010301
		,name = ?T("3星勇气项链")
		,bid = 1030202
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89010301
		,name = ?T("3星勇气戒指")
		,bid = 1030203
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 89010301
		,name = ?T("3星勇气手镯")
		,bid = 1030204
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99141004) ->   [	#gift_rand_data{
		id = 99141004
		,name = ?T("10星玄护手镯")
		,bid = 14100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141004
		,name = ?T("10星玄护手镯")
		,bid = 14100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141004
		,name = ?T("10星玄护手镯")
		,bid = 14100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140904) ->   [	#gift_rand_data{
		id = 99140904
		,name = ?T("9星玄护手镯")
		,bid = 14090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140904
		,name = ?T("9星玄护手镯")
		,bid = 14090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140904
		,name = ?T("9星玄护手镯")
		,bid = 14090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140804) ->   [	#gift_rand_data{
		id = 99140804
		,name = ?T("8星玄护手镯")
		,bid = 14080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140804
		,name = ?T("8星玄护手镯")
		,bid = 14080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140804
		,name = ?T("8星玄护手镯")
		,bid = 14080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140704) ->   [	#gift_rand_data{
		id = 99140704
		,name = ?T("7星玄护手镯")
		,bid = 14070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140704
		,name = ?T("7星玄护手镯")
		,bid = 14070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140704
		,name = ?T("7星玄护手镯")
		,bid = 14070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140604) ->   [	#gift_rand_data{
		id = 99140604
		,name = ?T("6星玄护手镯")
		,bid = 14060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140604
		,name = ?T("6星玄护手镯")
		,bid = 14060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140604
		,name = ?T("6星玄护手镯")
		,bid = 14060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140504) ->   [	#gift_rand_data{
		id = 99140504
		,name = ?T("5星玄护手镯")
		,bid = 14050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140504
		,name = ?T("5星玄护手镯")
		,bid = 14050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140504
		,name = ?T("5星玄护手镯")
		,bid = 14050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140404) ->   [	#gift_rand_data{
		id = 99140404
		,name = ?T("4星玄护手镯")
		,bid = 14040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140404
		,name = ?T("4星玄护手镯")
		,bid = 14040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140404
		,name = ?T("4星玄护手镯")
		,bid = 14040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140304) ->   [	#gift_rand_data{
		id = 99140304
		,name = ?T("3星玄护手镯")
		,bid = 14030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140304
		,name = ?T("3星玄护手镯")
		,bid = 14030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140304
		,name = ?T("3星玄护手镯")
		,bid = 14030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140204) ->   [	#gift_rand_data{
		id = 99140204
		,name = ?T("2星玄护手镯")
		,bid = 14020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140204
		,name = ?T("2星玄护手镯")
		,bid = 14020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140204
		,name = ?T("2星玄护手镯")
		,bid = 14020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140104) ->   [	#gift_rand_data{
		id = 99140104
		,name = ?T("1星玄护手镯")
		,bid = 14010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140104
		,name = ?T("1星玄护手镯")
		,bid = 14010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140104
		,name = ?T("1星玄护手镯")
		,bid = 14010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99141003) ->   [	#gift_rand_data{
		id = 99141003
		,name = ?T("10星玄护戒指")
		,bid = 14100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141003
		,name = ?T("10星玄护戒指")
		,bid = 14100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141003
		,name = ?T("10星玄护戒指")
		,bid = 14100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140903) ->   [	#gift_rand_data{
		id = 99140903
		,name = ?T("9星玄护戒指")
		,bid = 14090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140903
		,name = ?T("9星玄护戒指")
		,bid = 14090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140903
		,name = ?T("9星玄护戒指")
		,bid = 14090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140803) ->   [	#gift_rand_data{
		id = 99140803
		,name = ?T("8星玄护戒指")
		,bid = 14080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140803
		,name = ?T("8星玄护戒指")
		,bid = 14080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140803
		,name = ?T("8星玄护戒指")
		,bid = 14080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140703) ->   [	#gift_rand_data{
		id = 99140703
		,name = ?T("7星玄护戒指")
		,bid = 14070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140703
		,name = ?T("7星玄护戒指")
		,bid = 14070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140703
		,name = ?T("7星玄护戒指")
		,bid = 14070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140603) ->   [	#gift_rand_data{
		id = 99140603
		,name = ?T("6星玄护戒指")
		,bid = 14060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140603
		,name = ?T("6星玄护戒指")
		,bid = 14060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140603
		,name = ?T("6星玄护戒指")
		,bid = 14060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140503) ->   [	#gift_rand_data{
		id = 99140503
		,name = ?T("5星玄护戒指")
		,bid = 14050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140503
		,name = ?T("5星玄护戒指")
		,bid = 14050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140503
		,name = ?T("5星玄护戒指")
		,bid = 14050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140403) ->   [	#gift_rand_data{
		id = 99140403
		,name = ?T("4星玄护戒指")
		,bid = 14040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140403
		,name = ?T("4星玄护戒指")
		,bid = 14040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140403
		,name = ?T("4星玄护戒指")
		,bid = 14040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140303) ->   [	#gift_rand_data{
		id = 99140303
		,name = ?T("3星玄护戒指")
		,bid = 14030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140303
		,name = ?T("3星玄护戒指")
		,bid = 14030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140303
		,name = ?T("3星玄护戒指")
		,bid = 14030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140203) ->   [	#gift_rand_data{
		id = 99140203
		,name = ?T("2星玄护戒指")
		,bid = 14020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140203
		,name = ?T("2星玄护戒指")
		,bid = 14020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140203
		,name = ?T("2星玄护戒指")
		,bid = 14020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140103) ->   [	#gift_rand_data{
		id = 99140103
		,name = ?T("1星玄护戒指")
		,bid = 14010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140103
		,name = ?T("1星玄护戒指")
		,bid = 14010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140103
		,name = ?T("1星玄护戒指")
		,bid = 14010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99141002) ->   [	#gift_rand_data{
		id = 99141002
		,name = ?T("10星玄护项链")
		,bid = 14100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141002
		,name = ?T("10星玄护项链")
		,bid = 14100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141002
		,name = ?T("10星玄护项链")
		,bid = 14100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140902) ->   [	#gift_rand_data{
		id = 99140902
		,name = ?T("9星玄护项链")
		,bid = 14090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140902
		,name = ?T("9星玄护项链")
		,bid = 14090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140902
		,name = ?T("9星玄护项链")
		,bid = 14090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140802) ->   [	#gift_rand_data{
		id = 99140802
		,name = ?T("8星玄护项链")
		,bid = 14080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140802
		,name = ?T("8星玄护项链")
		,bid = 14080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140802
		,name = ?T("8星玄护项链")
		,bid = 14080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140702) ->   [	#gift_rand_data{
		id = 99140702
		,name = ?T("7星玄护项链")
		,bid = 14070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140702
		,name = ?T("7星玄护项链")
		,bid = 14070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140702
		,name = ?T("7星玄护项链")
		,bid = 14070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140602) ->   [	#gift_rand_data{
		id = 99140602
		,name = ?T("6星玄护项链")
		,bid = 14060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140602
		,name = ?T("6星玄护项链")
		,bid = 14060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140602
		,name = ?T("6星玄护项链")
		,bid = 14060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140502) ->   [	#gift_rand_data{
		id = 99140502
		,name = ?T("5星玄护项链")
		,bid = 14050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140502
		,name = ?T("5星玄护项链")
		,bid = 14050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140502
		,name = ?T("5星玄护项链")
		,bid = 14050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140402) ->   [	#gift_rand_data{
		id = 99140402
		,name = ?T("4星玄护项链")
		,bid = 14040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140402
		,name = ?T("4星玄护项链")
		,bid = 14040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140402
		,name = ?T("4星玄护项链")
		,bid = 14040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140302) ->   [	#gift_rand_data{
		id = 99140302
		,name = ?T("3星玄护项链")
		,bid = 14030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140302
		,name = ?T("3星玄护项链")
		,bid = 14030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140302
		,name = ?T("3星玄护项链")
		,bid = 14030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140202) ->   [	#gift_rand_data{
		id = 99140202
		,name = ?T("2星玄护项链")
		,bid = 14020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140202
		,name = ?T("2星玄护项链")
		,bid = 14020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140202
		,name = ?T("2星玄护项链")
		,bid = 14020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140102) ->   [	#gift_rand_data{
		id = 99140102
		,name = ?T("1星玄护项链")
		,bid = 14010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140102
		,name = ?T("1星玄护项链")
		,bid = 14010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140102
		,name = ?T("1星玄护项链")
		,bid = 14010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99141001) ->   [	#gift_rand_data{
		id = 99141001
		,name = ?T("10星玄护耳环")
		,bid = 14100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141001
		,name = ?T("10星玄护耳环")
		,bid = 14100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99141001
		,name = ?T("10星玄护耳环")
		,bid = 14100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140901) ->   [	#gift_rand_data{
		id = 99140901
		,name = ?T("9星玄护耳环")
		,bid = 14090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140901
		,name = ?T("9星玄护耳环")
		,bid = 14090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140901
		,name = ?T("9星玄护耳环")
		,bid = 14090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140801) ->   [	#gift_rand_data{
		id = 99140801
		,name = ?T("8星玄护耳环")
		,bid = 14080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140801
		,name = ?T("8星玄护耳环")
		,bid = 14080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140801
		,name = ?T("8星玄护耳环")
		,bid = 14080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140701) ->   [	#gift_rand_data{
		id = 99140701
		,name = ?T("7星玄护耳环")
		,bid = 14070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140701
		,name = ?T("7星玄护耳环")
		,bid = 14070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140701
		,name = ?T("7星玄护耳环")
		,bid = 14070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140601) ->   [	#gift_rand_data{
		id = 99140601
		,name = ?T("6星玄护耳环")
		,bid = 14060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140601
		,name = ?T("6星玄护耳环")
		,bid = 14060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140601
		,name = ?T("6星玄护耳环")
		,bid = 14060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140501) ->   [	#gift_rand_data{
		id = 99140501
		,name = ?T("5星玄护耳环")
		,bid = 14050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140501
		,name = ?T("5星玄护耳环")
		,bid = 14050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140501
		,name = ?T("5星玄护耳环")
		,bid = 14050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140401) ->   [	#gift_rand_data{
		id = 99140401
		,name = ?T("4星玄护耳环")
		,bid = 14040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140401
		,name = ?T("4星玄护耳环")
		,bid = 14040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140401
		,name = ?T("4星玄护耳环")
		,bid = 14040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140301) ->   [	#gift_rand_data{
		id = 99140301
		,name = ?T("3星玄护耳环")
		,bid = 14030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140301
		,name = ?T("3星玄护耳环")
		,bid = 14030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140301
		,name = ?T("3星玄护耳环")
		,bid = 14030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140201) ->   [	#gift_rand_data{
		id = 99140201
		,name = ?T("2星玄护耳环")
		,bid = 14020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140201
		,name = ?T("2星玄护耳环")
		,bid = 14020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140201
		,name = ?T("2星玄护耳环")
		,bid = 14020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99140101) ->   [	#gift_rand_data{
		id = 99140101
		,name = ?T("1星玄护耳环")
		,bid = 14010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140101
		,name = ?T("1星玄护耳环")
		,bid = 14010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99140101
		,name = ?T("1星玄护耳环")
		,bid = 14010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99131004) ->   [	#gift_rand_data{
		id = 99131004
		,name = ?T("10星极速手镯")
		,bid = 13100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131004
		,name = ?T("10星极速手镯")
		,bid = 13100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131004
		,name = ?T("10星极速手镯")
		,bid = 13100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130904) ->   [	#gift_rand_data{
		id = 99130904
		,name = ?T("9星极速手镯")
		,bid = 13090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130904
		,name = ?T("9星极速手镯")
		,bid = 13090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130904
		,name = ?T("9星极速手镯")
		,bid = 13090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130804) ->   [	#gift_rand_data{
		id = 99130804
		,name = ?T("8星极速手镯")
		,bid = 13080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130804
		,name = ?T("8星极速手镯")
		,bid = 13080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130804
		,name = ?T("8星极速手镯")
		,bid = 13080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130704) ->   [	#gift_rand_data{
		id = 99130704
		,name = ?T("7星极速手镯")
		,bid = 13070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130704
		,name = ?T("7星极速手镯")
		,bid = 13070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130704
		,name = ?T("7星极速手镯")
		,bid = 13070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130604) ->   [	#gift_rand_data{
		id = 99130604
		,name = ?T("6星极速手镯")
		,bid = 13060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130604
		,name = ?T("6星极速手镯")
		,bid = 13060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130604
		,name = ?T("6星极速手镯")
		,bid = 13060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130504) ->   [	#gift_rand_data{
		id = 99130504
		,name = ?T("5星极速手镯")
		,bid = 13050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130504
		,name = ?T("5星极速手镯")
		,bid = 13050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130504
		,name = ?T("5星极速手镯")
		,bid = 13050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130404) ->   [	#gift_rand_data{
		id = 99130404
		,name = ?T("4星极速手镯")
		,bid = 13040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130404
		,name = ?T("4星极速手镯")
		,bid = 13040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130404
		,name = ?T("4星极速手镯")
		,bid = 13040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130304) ->   [	#gift_rand_data{
		id = 99130304
		,name = ?T("3星极速手镯")
		,bid = 13030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130304
		,name = ?T("3星极速手镯")
		,bid = 13030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130304
		,name = ?T("3星极速手镯")
		,bid = 13030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130204) ->   [	#gift_rand_data{
		id = 99130204
		,name = ?T("2星极速手镯")
		,bid = 13020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130204
		,name = ?T("2星极速手镯")
		,bid = 13020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130204
		,name = ?T("2星极速手镯")
		,bid = 13020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130104) ->   [	#gift_rand_data{
		id = 99130104
		,name = ?T("1星极速手镯")
		,bid = 13010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130104
		,name = ?T("1星极速手镯")
		,bid = 13010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130104
		,name = ?T("1星极速手镯")
		,bid = 13010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99131003) ->   [	#gift_rand_data{
		id = 99131003
		,name = ?T("10星极速戒指")
		,bid = 13100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131003
		,name = ?T("10星极速戒指")
		,bid = 13100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131003
		,name = ?T("10星极速戒指")
		,bid = 13100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130903) ->   [	#gift_rand_data{
		id = 99130903
		,name = ?T("9星极速戒指")
		,bid = 13090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130903
		,name = ?T("9星极速戒指")
		,bid = 13090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130903
		,name = ?T("9星极速戒指")
		,bid = 13090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130803) ->   [	#gift_rand_data{
		id = 99130803
		,name = ?T("8星极速戒指")
		,bid = 13080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130803
		,name = ?T("8星极速戒指")
		,bid = 13080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130803
		,name = ?T("8星极速戒指")
		,bid = 13080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130703) ->   [	#gift_rand_data{
		id = 99130703
		,name = ?T("7星极速戒指")
		,bid = 13070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130703
		,name = ?T("7星极速戒指")
		,bid = 13070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130703
		,name = ?T("7星极速戒指")
		,bid = 13070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130603) ->   [	#gift_rand_data{
		id = 99130603
		,name = ?T("6星极速戒指")
		,bid = 13060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130603
		,name = ?T("6星极速戒指")
		,bid = 13060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130603
		,name = ?T("6星极速戒指")
		,bid = 13060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130503) ->   [	#gift_rand_data{
		id = 99130503
		,name = ?T("5星极速戒指")
		,bid = 13050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130503
		,name = ?T("5星极速戒指")
		,bid = 13050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130503
		,name = ?T("5星极速戒指")
		,bid = 13050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130403) ->   [	#gift_rand_data{
		id = 99130403
		,name = ?T("4星极速戒指")
		,bid = 13040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130403
		,name = ?T("4星极速戒指")
		,bid = 13040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130403
		,name = ?T("4星极速戒指")
		,bid = 13040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130303) ->   [	#gift_rand_data{
		id = 99130303
		,name = ?T("3星极速戒指")
		,bid = 13030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130303
		,name = ?T("3星极速戒指")
		,bid = 13030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130303
		,name = ?T("3星极速戒指")
		,bid = 13030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130203) ->   [	#gift_rand_data{
		id = 99130203
		,name = ?T("2星极速戒指")
		,bid = 13020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130203
		,name = ?T("2星极速戒指")
		,bid = 13020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130203
		,name = ?T("2星极速戒指")
		,bid = 13020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130103) ->   [	#gift_rand_data{
		id = 99130103
		,name = ?T("1星极速戒指")
		,bid = 13010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130103
		,name = ?T("1星极速戒指")
		,bid = 13010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130103
		,name = ?T("1星极速戒指")
		,bid = 13010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99131002) ->   [	#gift_rand_data{
		id = 99131002
		,name = ?T("10星极速项链")
		,bid = 13100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131002
		,name = ?T("10星极速项链")
		,bid = 13100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131002
		,name = ?T("10星极速项链")
		,bid = 13100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130902) ->   [	#gift_rand_data{
		id = 99130902
		,name = ?T("9星极速项链")
		,bid = 13090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130902
		,name = ?T("9星极速项链")
		,bid = 13090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130902
		,name = ?T("9星极速项链")
		,bid = 13090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130802) ->   [	#gift_rand_data{
		id = 99130802
		,name = ?T("8星极速项链")
		,bid = 13080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130802
		,name = ?T("8星极速项链")
		,bid = 13080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130802
		,name = ?T("8星极速项链")
		,bid = 13080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130702) ->   [	#gift_rand_data{
		id = 99130702
		,name = ?T("7星极速项链")
		,bid = 13070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130702
		,name = ?T("7星极速项链")
		,bid = 13070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130702
		,name = ?T("7星极速项链")
		,bid = 13070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130602) ->   [	#gift_rand_data{
		id = 99130602
		,name = ?T("6星极速项链")
		,bid = 13060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130602
		,name = ?T("6星极速项链")
		,bid = 13060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130602
		,name = ?T("6星极速项链")
		,bid = 13060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130502) ->   [	#gift_rand_data{
		id = 99130502
		,name = ?T("5星极速项链")
		,bid = 13050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130502
		,name = ?T("5星极速项链")
		,bid = 13050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130502
		,name = ?T("5星极速项链")
		,bid = 13050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130402) ->   [	#gift_rand_data{
		id = 99130402
		,name = ?T("4星极速项链")
		,bid = 13040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130402
		,name = ?T("4星极速项链")
		,bid = 13040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130402
		,name = ?T("4星极速项链")
		,bid = 13040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130302) ->   [	#gift_rand_data{
		id = 99130302
		,name = ?T("3星极速项链")
		,bid = 13030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130302
		,name = ?T("3星极速项链")
		,bid = 13030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130302
		,name = ?T("3星极速项链")
		,bid = 13030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130202) ->   [	#gift_rand_data{
		id = 99130202
		,name = ?T("2星极速项链")
		,bid = 13020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130202
		,name = ?T("2星极速项链")
		,bid = 13020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130202
		,name = ?T("2星极速项链")
		,bid = 13020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130102) ->   [	#gift_rand_data{
		id = 99130102
		,name = ?T("1星极速项链")
		,bid = 13010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130102
		,name = ?T("1星极速项链")
		,bid = 13010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130102
		,name = ?T("1星极速项链")
		,bid = 13010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99131001) ->   [	#gift_rand_data{
		id = 99131001
		,name = ?T("10星极速耳环")
		,bid = 13100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131001
		,name = ?T("10星极速耳环")
		,bid = 13100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99131001
		,name = ?T("10星极速耳环")
		,bid = 13100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130901) ->   [	#gift_rand_data{
		id = 99130901
		,name = ?T("9星极速耳环")
		,bid = 13090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130901
		,name = ?T("9星极速耳环")
		,bid = 13090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130901
		,name = ?T("9星极速耳环")
		,bid = 13090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130801) ->   [	#gift_rand_data{
		id = 99130801
		,name = ?T("8星极速耳环")
		,bid = 13080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130801
		,name = ?T("8星极速耳环")
		,bid = 13080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130801
		,name = ?T("8星极速耳环")
		,bid = 13080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130701) ->   [	#gift_rand_data{
		id = 99130701
		,name = ?T("7星极速耳环")
		,bid = 13070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130701
		,name = ?T("7星极速耳环")
		,bid = 13070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130701
		,name = ?T("7星极速耳环")
		,bid = 13070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130601) ->   [	#gift_rand_data{
		id = 99130601
		,name = ?T("6星极速耳环")
		,bid = 13060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130601
		,name = ?T("6星极速耳环")
		,bid = 13060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130601
		,name = ?T("6星极速耳环")
		,bid = 13060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130501) ->   [	#gift_rand_data{
		id = 99130501
		,name = ?T("5星极速耳环")
		,bid = 13050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130501
		,name = ?T("5星极速耳环")
		,bid = 13050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130501
		,name = ?T("5星极速耳环")
		,bid = 13050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130401) ->   [	#gift_rand_data{
		id = 99130401
		,name = ?T("4星极速耳环")
		,bid = 13040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130401
		,name = ?T("4星极速耳环")
		,bid = 13040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130401
		,name = ?T("4星极速耳环")
		,bid = 13040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130301) ->   [	#gift_rand_data{
		id = 99130301
		,name = ?T("3星极速耳环")
		,bid = 13030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130301
		,name = ?T("3星极速耳环")
		,bid = 13030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130301
		,name = ?T("3星极速耳环")
		,bid = 13030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130201) ->   [	#gift_rand_data{
		id = 99130201
		,name = ?T("2星极速耳环")
		,bid = 13020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130201
		,name = ?T("2星极速耳环")
		,bid = 13020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130201
		,name = ?T("2星极速耳环")
		,bid = 13020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99130101) ->   [	#gift_rand_data{
		id = 99130101
		,name = ?T("1星极速耳环")
		,bid = 13010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130101
		,name = ?T("1星极速耳环")
		,bid = 13010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99130101
		,name = ?T("1星极速耳环")
		,bid = 13010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99121004) ->   [	#gift_rand_data{
		id = 99121004
		,name = ?T("10星神愈手镯")
		,bid = 12100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121004
		,name = ?T("10星神愈手镯")
		,bid = 12100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121004
		,name = ?T("10星神愈手镯")
		,bid = 12100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120904) ->   [	#gift_rand_data{
		id = 99120904
		,name = ?T("9星神愈手镯")
		,bid = 12090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120904
		,name = ?T("9星神愈手镯")
		,bid = 12090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120904
		,name = ?T("9星神愈手镯")
		,bid = 12090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120804) ->   [	#gift_rand_data{
		id = 99120804
		,name = ?T("8星神愈手镯")
		,bid = 12080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120804
		,name = ?T("8星神愈手镯")
		,bid = 12080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120804
		,name = ?T("8星神愈手镯")
		,bid = 12080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120704) ->   [	#gift_rand_data{
		id = 99120704
		,name = ?T("7星神愈手镯")
		,bid = 12070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120704
		,name = ?T("7星神愈手镯")
		,bid = 12070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120704
		,name = ?T("7星神愈手镯")
		,bid = 12070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120604) ->   [	#gift_rand_data{
		id = 99120604
		,name = ?T("6星神愈手镯")
		,bid = 12060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120604
		,name = ?T("6星神愈手镯")
		,bid = 12060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120604
		,name = ?T("6星神愈手镯")
		,bid = 12060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120504) ->   [	#gift_rand_data{
		id = 99120504
		,name = ?T("5星神愈手镯")
		,bid = 12050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120504
		,name = ?T("5星神愈手镯")
		,bid = 12050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120504
		,name = ?T("5星神愈手镯")
		,bid = 12050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120404) ->   [	#gift_rand_data{
		id = 99120404
		,name = ?T("4星神愈手镯")
		,bid = 12040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120404
		,name = ?T("4星神愈手镯")
		,bid = 12040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120404
		,name = ?T("4星神愈手镯")
		,bid = 12040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120304) ->   [	#gift_rand_data{
		id = 99120304
		,name = ?T("3星神愈手镯")
		,bid = 12030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120304
		,name = ?T("3星神愈手镯")
		,bid = 12030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120304
		,name = ?T("3星神愈手镯")
		,bid = 12030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120204) ->   [	#gift_rand_data{
		id = 99120204
		,name = ?T("2星神愈手镯")
		,bid = 12020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120204
		,name = ?T("2星神愈手镯")
		,bid = 12020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120204
		,name = ?T("2星神愈手镯")
		,bid = 12020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120104) ->   [	#gift_rand_data{
		id = 99120104
		,name = ?T("1星神愈手镯")
		,bid = 12010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120104
		,name = ?T("1星神愈手镯")
		,bid = 12010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120104
		,name = ?T("1星神愈手镯")
		,bid = 12010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99121003) ->   [	#gift_rand_data{
		id = 99121003
		,name = ?T("10星神愈戒指")
		,bid = 12100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121003
		,name = ?T("10星神愈戒指")
		,bid = 12100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121003
		,name = ?T("10星神愈戒指")
		,bid = 12100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120903) ->   [	#gift_rand_data{
		id = 99120903
		,name = ?T("9星神愈戒指")
		,bid = 12090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120903
		,name = ?T("9星神愈戒指")
		,bid = 12090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120903
		,name = ?T("9星神愈戒指")
		,bid = 12090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120803) ->   [	#gift_rand_data{
		id = 99120803
		,name = ?T("8星神愈戒指")
		,bid = 12080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120803
		,name = ?T("8星神愈戒指")
		,bid = 12080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120803
		,name = ?T("8星神愈戒指")
		,bid = 12080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120703) ->   [	#gift_rand_data{
		id = 99120703
		,name = ?T("7星神愈戒指")
		,bid = 12070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120703
		,name = ?T("7星神愈戒指")
		,bid = 12070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120703
		,name = ?T("7星神愈戒指")
		,bid = 12070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120603) ->   [	#gift_rand_data{
		id = 99120603
		,name = ?T("6星神愈戒指")
		,bid = 12060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120603
		,name = ?T("6星神愈戒指")
		,bid = 12060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120603
		,name = ?T("6星神愈戒指")
		,bid = 12060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120503) ->   [	#gift_rand_data{
		id = 99120503
		,name = ?T("5星神愈戒指")
		,bid = 12050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120503
		,name = ?T("5星神愈戒指")
		,bid = 12050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120503
		,name = ?T("5星神愈戒指")
		,bid = 12050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120403) ->   [	#gift_rand_data{
		id = 99120403
		,name = ?T("4星神愈戒指")
		,bid = 12040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120403
		,name = ?T("4星神愈戒指")
		,bid = 12040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120403
		,name = ?T("4星神愈戒指")
		,bid = 12040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120303) ->   [	#gift_rand_data{
		id = 99120303
		,name = ?T("3星神愈戒指")
		,bid = 12030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120303
		,name = ?T("3星神愈戒指")
		,bid = 12030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120303
		,name = ?T("3星神愈戒指")
		,bid = 12030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120203) ->   [	#gift_rand_data{
		id = 99120203
		,name = ?T("2星神愈戒指")
		,bid = 12020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120203
		,name = ?T("2星神愈戒指")
		,bid = 12020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120203
		,name = ?T("2星神愈戒指")
		,bid = 12020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120103) ->   [	#gift_rand_data{
		id = 99120103
		,name = ?T("1星神愈戒指")
		,bid = 12010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120103
		,name = ?T("1星神愈戒指")
		,bid = 12010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120103
		,name = ?T("1星神愈戒指")
		,bid = 12010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99121002) ->   [	#gift_rand_data{
		id = 99121002
		,name = ?T("10星神愈项链")
		,bid = 12100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121002
		,name = ?T("10星神愈项链")
		,bid = 12100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121002
		,name = ?T("10星神愈项链")
		,bid = 12100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120902) ->   [	#gift_rand_data{
		id = 99120902
		,name = ?T("9星神愈项链")
		,bid = 12090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120902
		,name = ?T("9星神愈项链")
		,bid = 12090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120902
		,name = ?T("9星神愈项链")
		,bid = 12090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120802) ->   [	#gift_rand_data{
		id = 99120802
		,name = ?T("8星神愈项链")
		,bid = 12080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120802
		,name = ?T("8星神愈项链")
		,bid = 12080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120802
		,name = ?T("8星神愈项链")
		,bid = 12080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120702) ->   [	#gift_rand_data{
		id = 99120702
		,name = ?T("7星神愈项链")
		,bid = 12070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120702
		,name = ?T("7星神愈项链")
		,bid = 12070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120702
		,name = ?T("7星神愈项链")
		,bid = 12070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120602) ->   [	#gift_rand_data{
		id = 99120602
		,name = ?T("6星神愈项链")
		,bid = 12060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120602
		,name = ?T("6星神愈项链")
		,bid = 12060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120602
		,name = ?T("6星神愈项链")
		,bid = 12060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120502) ->   [	#gift_rand_data{
		id = 99120502
		,name = ?T("5星神愈项链")
		,bid = 12050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120502
		,name = ?T("5星神愈项链")
		,bid = 12050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120502
		,name = ?T("5星神愈项链")
		,bid = 12050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120402) ->   [	#gift_rand_data{
		id = 99120402
		,name = ?T("4星神愈项链")
		,bid = 12040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120402
		,name = ?T("4星神愈项链")
		,bid = 12040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120402
		,name = ?T("4星神愈项链")
		,bid = 12040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120302) ->   [	#gift_rand_data{
		id = 99120302
		,name = ?T("3星神愈项链")
		,bid = 12030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120302
		,name = ?T("3星神愈项链")
		,bid = 12030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120302
		,name = ?T("3星神愈项链")
		,bid = 12030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120202) ->   [	#gift_rand_data{
		id = 99120202
		,name = ?T("2星神愈项链")
		,bid = 12020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120202
		,name = ?T("2星神愈项链")
		,bid = 12020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120202
		,name = ?T("2星神愈项链")
		,bid = 12020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120102) ->   [	#gift_rand_data{
		id = 99120102
		,name = ?T("1星神愈项链")
		,bid = 12010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120102
		,name = ?T("1星神愈项链")
		,bid = 12010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120102
		,name = ?T("1星神愈项链")
		,bid = 12010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99121001) ->   [	#gift_rand_data{
		id = 99121001
		,name = ?T("10星神愈耳环")
		,bid = 12100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121001
		,name = ?T("10星神愈耳环")
		,bid = 12100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99121001
		,name = ?T("10星神愈耳环")
		,bid = 12100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120901) ->   [	#gift_rand_data{
		id = 99120901
		,name = ?T("9星神愈耳环")
		,bid = 12090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120901
		,name = ?T("9星神愈耳环")
		,bid = 12090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120901
		,name = ?T("9星神愈耳环")
		,bid = 12090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120801) ->   [	#gift_rand_data{
		id = 99120801
		,name = ?T("8星神愈耳环")
		,bid = 12080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120801
		,name = ?T("8星神愈耳环")
		,bid = 12080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120801
		,name = ?T("8星神愈耳环")
		,bid = 12080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120701) ->   [	#gift_rand_data{
		id = 99120701
		,name = ?T("7星神愈耳环")
		,bid = 12070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120701
		,name = ?T("7星神愈耳环")
		,bid = 12070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120701
		,name = ?T("7星神愈耳环")
		,bid = 12070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120601) ->   [	#gift_rand_data{
		id = 99120601
		,name = ?T("6星神愈耳环")
		,bid = 12060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120601
		,name = ?T("6星神愈耳环")
		,bid = 12060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120601
		,name = ?T("6星神愈耳环")
		,bid = 12060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120501) ->   [	#gift_rand_data{
		id = 99120501
		,name = ?T("5星神愈耳环")
		,bid = 12050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120501
		,name = ?T("5星神愈耳环")
		,bid = 12050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120501
		,name = ?T("5星神愈耳环")
		,bid = 12050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120401) ->   [	#gift_rand_data{
		id = 99120401
		,name = ?T("4星神愈耳环")
		,bid = 12040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120401
		,name = ?T("4星神愈耳环")
		,bid = 12040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120401
		,name = ?T("4星神愈耳环")
		,bid = 12040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120301) ->   [	#gift_rand_data{
		id = 99120301
		,name = ?T("3星神愈耳环")
		,bid = 12030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120301
		,name = ?T("3星神愈耳环")
		,bid = 12030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120301
		,name = ?T("3星神愈耳环")
		,bid = 12030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120201) ->   [	#gift_rand_data{
		id = 99120201
		,name = ?T("2星神愈耳环")
		,bid = 12020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120201
		,name = ?T("2星神愈耳环")
		,bid = 12020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120201
		,name = ?T("2星神愈耳环")
		,bid = 12020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99120101) ->   [	#gift_rand_data{
		id = 99120101
		,name = ?T("1星神愈耳环")
		,bid = 12010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120101
		,name = ?T("1星神愈耳环")
		,bid = 12010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99120101
		,name = ?T("1星神愈耳环")
		,bid = 12010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99111004) ->   [	#gift_rand_data{
		id = 99111004
		,name = ?T("10星龙威手镯")
		,bid = 11100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111004
		,name = ?T("10星龙威手镯")
		,bid = 11100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111004
		,name = ?T("10星龙威手镯")
		,bid = 11100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110904) ->   [	#gift_rand_data{
		id = 99110904
		,name = ?T("9星龙威手镯")
		,bid = 11090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110904
		,name = ?T("9星龙威手镯")
		,bid = 11090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110904
		,name = ?T("9星龙威手镯")
		,bid = 11090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110804) ->   [	#gift_rand_data{
		id = 99110804
		,name = ?T("8星龙威手镯")
		,bid = 11080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110804
		,name = ?T("8星龙威手镯")
		,bid = 11080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110804
		,name = ?T("8星龙威手镯")
		,bid = 11080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110704) ->   [	#gift_rand_data{
		id = 99110704
		,name = ?T("7星龙威手镯")
		,bid = 11070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110704
		,name = ?T("7星龙威手镯")
		,bid = 11070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110704
		,name = ?T("7星龙威手镯")
		,bid = 11070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110604) ->   [	#gift_rand_data{
		id = 99110604
		,name = ?T("6星龙威手镯")
		,bid = 11060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110604
		,name = ?T("6星龙威手镯")
		,bid = 11060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110604
		,name = ?T("6星龙威手镯")
		,bid = 11060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110504) ->   [	#gift_rand_data{
		id = 99110504
		,name = ?T("5星龙威手镯")
		,bid = 11050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110504
		,name = ?T("5星龙威手镯")
		,bid = 11050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110504
		,name = ?T("5星龙威手镯")
		,bid = 11050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110404) ->   [	#gift_rand_data{
		id = 99110404
		,name = ?T("4星龙威手镯")
		,bid = 11040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110404
		,name = ?T("4星龙威手镯")
		,bid = 11040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110404
		,name = ?T("4星龙威手镯")
		,bid = 11040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110304) ->   [	#gift_rand_data{
		id = 99110304
		,name = ?T("3星龙威手镯")
		,bid = 11030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110304
		,name = ?T("3星龙威手镯")
		,bid = 11030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110304
		,name = ?T("3星龙威手镯")
		,bid = 11030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110204) ->   [	#gift_rand_data{
		id = 99110204
		,name = ?T("2星龙威手镯")
		,bid = 11020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110204
		,name = ?T("2星龙威手镯")
		,bid = 11020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110204
		,name = ?T("2星龙威手镯")
		,bid = 11020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110104) ->   [	#gift_rand_data{
		id = 99110104
		,name = ?T("1星龙威手镯")
		,bid = 11010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110104
		,name = ?T("1星龙威手镯")
		,bid = 11010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110104
		,name = ?T("1星龙威手镯")
		,bid = 11010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99111003) ->   [	#gift_rand_data{
		id = 99111003
		,name = ?T("10星龙威戒指")
		,bid = 11100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111003
		,name = ?T("10星龙威戒指")
		,bid = 11100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111003
		,name = ?T("10星龙威戒指")
		,bid = 11100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110903) ->   [	#gift_rand_data{
		id = 99110903
		,name = ?T("9星龙威戒指")
		,bid = 11090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110903
		,name = ?T("9星龙威戒指")
		,bid = 11090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110903
		,name = ?T("9星龙威戒指")
		,bid = 11090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110803) ->   [	#gift_rand_data{
		id = 99110803
		,name = ?T("8星龙威戒指")
		,bid = 11080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110803
		,name = ?T("8星龙威戒指")
		,bid = 11080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110803
		,name = ?T("8星龙威戒指")
		,bid = 11080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110703) ->   [	#gift_rand_data{
		id = 99110703
		,name = ?T("7星龙威戒指")
		,bid = 11070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110703
		,name = ?T("7星龙威戒指")
		,bid = 11070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110703
		,name = ?T("7星龙威戒指")
		,bid = 11070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110603) ->   [	#gift_rand_data{
		id = 99110603
		,name = ?T("6星龙威戒指")
		,bid = 11060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110603
		,name = ?T("6星龙威戒指")
		,bid = 11060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110603
		,name = ?T("6星龙威戒指")
		,bid = 11060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110503) ->   [	#gift_rand_data{
		id = 99110503
		,name = ?T("5星龙威戒指")
		,bid = 11050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110503
		,name = ?T("5星龙威戒指")
		,bid = 11050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110503
		,name = ?T("5星龙威戒指")
		,bid = 11050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110403) ->   [	#gift_rand_data{
		id = 99110403
		,name = ?T("4星龙威戒指")
		,bid = 11040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110403
		,name = ?T("4星龙威戒指")
		,bid = 11040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110403
		,name = ?T("4星龙威戒指")
		,bid = 11040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110303) ->   [	#gift_rand_data{
		id = 99110303
		,name = ?T("3星龙威戒指")
		,bid = 11030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110303
		,name = ?T("3星龙威戒指")
		,bid = 11030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110303
		,name = ?T("3星龙威戒指")
		,bid = 11030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110203) ->   [	#gift_rand_data{
		id = 99110203
		,name = ?T("2星龙威戒指")
		,bid = 11020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110203
		,name = ?T("2星龙威戒指")
		,bid = 11020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110203
		,name = ?T("2星龙威戒指")
		,bid = 11020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110103) ->   [	#gift_rand_data{
		id = 99110103
		,name = ?T("1星龙威戒指")
		,bid = 11010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110103
		,name = ?T("1星龙威戒指")
		,bid = 11010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110103
		,name = ?T("1星龙威戒指")
		,bid = 11010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99111002) ->   [	#gift_rand_data{
		id = 99111002
		,name = ?T("10星龙威项链")
		,bid = 11100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111002
		,name = ?T("10星龙威项链")
		,bid = 11100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111002
		,name = ?T("10星龙威项链")
		,bid = 11100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110902) ->   [	#gift_rand_data{
		id = 99110902
		,name = ?T("9星龙威项链")
		,bid = 11090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110902
		,name = ?T("9星龙威项链")
		,bid = 11090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110902
		,name = ?T("9星龙威项链")
		,bid = 11090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110802) ->   [	#gift_rand_data{
		id = 99110802
		,name = ?T("8星龙威项链")
		,bid = 11080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110802
		,name = ?T("8星龙威项链")
		,bid = 11080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110802
		,name = ?T("8星龙威项链")
		,bid = 11080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110702) ->   [	#gift_rand_data{
		id = 99110702
		,name = ?T("7星龙威项链")
		,bid = 11070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110702
		,name = ?T("7星龙威项链")
		,bid = 11070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110702
		,name = ?T("7星龙威项链")
		,bid = 11070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110602) ->   [	#gift_rand_data{
		id = 99110602
		,name = ?T("6星龙威项链")
		,bid = 11060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110602
		,name = ?T("6星龙威项链")
		,bid = 11060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110602
		,name = ?T("6星龙威项链")
		,bid = 11060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110502) ->   [	#gift_rand_data{
		id = 99110502
		,name = ?T("5星龙威项链")
		,bid = 11050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110502
		,name = ?T("5星龙威项链")
		,bid = 11050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110502
		,name = ?T("5星龙威项链")
		,bid = 11050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110402) ->   [	#gift_rand_data{
		id = 99110402
		,name = ?T("4星龙威项链")
		,bid = 11040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110402
		,name = ?T("4星龙威项链")
		,bid = 11040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110402
		,name = ?T("4星龙威项链")
		,bid = 11040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110302) ->   [	#gift_rand_data{
		id = 99110302
		,name = ?T("3星龙威项链")
		,bid = 11030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110302
		,name = ?T("3星龙威项链")
		,bid = 11030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110302
		,name = ?T("3星龙威项链")
		,bid = 11030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110202) ->   [	#gift_rand_data{
		id = 99110202
		,name = ?T("2星龙威项链")
		,bid = 11020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110202
		,name = ?T("2星龙威项链")
		,bid = 11020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110202
		,name = ?T("2星龙威项链")
		,bid = 11020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110102) ->   [	#gift_rand_data{
		id = 99110102
		,name = ?T("1星龙威项链")
		,bid = 11010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110102
		,name = ?T("1星龙威项链")
		,bid = 11010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110102
		,name = ?T("1星龙威项链")
		,bid = 11010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99111001) ->   [	#gift_rand_data{
		id = 99111001
		,name = ?T("10星龙威耳环")
		,bid = 11100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111001
		,name = ?T("10星龙威耳环")
		,bid = 11100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99111001
		,name = ?T("10星龙威耳环")
		,bid = 11100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110901) ->   [	#gift_rand_data{
		id = 99110901
		,name = ?T("9星龙威耳环")
		,bid = 11090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110901
		,name = ?T("9星龙威耳环")
		,bid = 11090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110901
		,name = ?T("9星龙威耳环")
		,bid = 11090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110801) ->   [	#gift_rand_data{
		id = 99110801
		,name = ?T("8星龙威耳环")
		,bid = 11080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110801
		,name = ?T("8星龙威耳环")
		,bid = 11080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110801
		,name = ?T("8星龙威耳环")
		,bid = 11080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110701) ->   [	#gift_rand_data{
		id = 99110701
		,name = ?T("7星龙威耳环")
		,bid = 11070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110701
		,name = ?T("7星龙威耳环")
		,bid = 11070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110701
		,name = ?T("7星龙威耳环")
		,bid = 11070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110601) ->   [	#gift_rand_data{
		id = 99110601
		,name = ?T("6星龙威耳环")
		,bid = 11060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110601
		,name = ?T("6星龙威耳环")
		,bid = 11060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110601
		,name = ?T("6星龙威耳环")
		,bid = 11060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110501) ->   [	#gift_rand_data{
		id = 99110501
		,name = ?T("5星龙威耳环")
		,bid = 11050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110501
		,name = ?T("5星龙威耳环")
		,bid = 11050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110501
		,name = ?T("5星龙威耳环")
		,bid = 11050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110401) ->   [	#gift_rand_data{
		id = 99110401
		,name = ?T("4星龙威耳环")
		,bid = 11040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110401
		,name = ?T("4星龙威耳环")
		,bid = 11040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110401
		,name = ?T("4星龙威耳环")
		,bid = 11040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110301) ->   [	#gift_rand_data{
		id = 99110301
		,name = ?T("3星龙威耳环")
		,bid = 11030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110301
		,name = ?T("3星龙威耳环")
		,bid = 11030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110301
		,name = ?T("3星龙威耳环")
		,bid = 11030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110201) ->   [	#gift_rand_data{
		id = 99110201
		,name = ?T("2星龙威耳环")
		,bid = 11020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110201
		,name = ?T("2星龙威耳环")
		,bid = 11020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110201
		,name = ?T("2星龙威耳环")
		,bid = 11020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99110101) ->   [	#gift_rand_data{
		id = 99110101
		,name = ?T("1星龙威耳环")
		,bid = 11010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110101
		,name = ?T("1星龙威耳环")
		,bid = 11010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99110101
		,name = ?T("1星龙威耳环")
		,bid = 11010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99101004) ->   [	#gift_rand_data{
		id = 99101004
		,name = ?T("10星神战手镯")
		,bid = 10100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101004
		,name = ?T("10星神战手镯")
		,bid = 10100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101004
		,name = ?T("10星神战手镯")
		,bid = 10100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100904) ->   [	#gift_rand_data{
		id = 99100904
		,name = ?T("9星神战手镯")
		,bid = 10090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100904
		,name = ?T("9星神战手镯")
		,bid = 10090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100904
		,name = ?T("9星神战手镯")
		,bid = 10090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100804) ->   [	#gift_rand_data{
		id = 99100804
		,name = ?T("8星神战手镯")
		,bid = 10080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100804
		,name = ?T("8星神战手镯")
		,bid = 10080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100804
		,name = ?T("8星神战手镯")
		,bid = 10080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100704) ->   [	#gift_rand_data{
		id = 99100704
		,name = ?T("7星神战手镯")
		,bid = 10070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100704
		,name = ?T("7星神战手镯")
		,bid = 10070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100704
		,name = ?T("7星神战手镯")
		,bid = 10070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100604) ->   [	#gift_rand_data{
		id = 99100604
		,name = ?T("6星神战手镯")
		,bid = 10060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100604
		,name = ?T("6星神战手镯")
		,bid = 10060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100604
		,name = ?T("6星神战手镯")
		,bid = 10060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100504) ->   [	#gift_rand_data{
		id = 99100504
		,name = ?T("5星神战手镯")
		,bid = 10050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100504
		,name = ?T("5星神战手镯")
		,bid = 10050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100504
		,name = ?T("5星神战手镯")
		,bid = 10050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100404) ->   [	#gift_rand_data{
		id = 99100404
		,name = ?T("4星神战手镯")
		,bid = 10040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100404
		,name = ?T("4星神战手镯")
		,bid = 10040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100404
		,name = ?T("4星神战手镯")
		,bid = 10040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100304) ->   [	#gift_rand_data{
		id = 99100304
		,name = ?T("3星神战手镯")
		,bid = 10030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100304
		,name = ?T("3星神战手镯")
		,bid = 10030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100304
		,name = ?T("3星神战手镯")
		,bid = 10030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100204) ->   [	#gift_rand_data{
		id = 99100204
		,name = ?T("2星神战手镯")
		,bid = 10020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100204
		,name = ?T("2星神战手镯")
		,bid = 10020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100204
		,name = ?T("2星神战手镯")
		,bid = 10020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100104) ->   [	#gift_rand_data{
		id = 99100104
		,name = ?T("1星神战手镯")
		,bid = 10010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100104
		,name = ?T("1星神战手镯")
		,bid = 10010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100104
		,name = ?T("1星神战手镯")
		,bid = 10010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99101003) ->   [	#gift_rand_data{
		id = 99101003
		,name = ?T("10星神战戒指")
		,bid = 10100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101003
		,name = ?T("10星神战戒指")
		,bid = 10100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101003
		,name = ?T("10星神战戒指")
		,bid = 10100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100903) ->   [	#gift_rand_data{
		id = 99100903
		,name = ?T("9星神战戒指")
		,bid = 10090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100903
		,name = ?T("9星神战戒指")
		,bid = 10090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100903
		,name = ?T("9星神战戒指")
		,bid = 10090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100803) ->   [	#gift_rand_data{
		id = 99100803
		,name = ?T("8星神战戒指")
		,bid = 10080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100803
		,name = ?T("8星神战戒指")
		,bid = 10080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100803
		,name = ?T("8星神战戒指")
		,bid = 10080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100703) ->   [	#gift_rand_data{
		id = 99100703
		,name = ?T("7星神战戒指")
		,bid = 10070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100703
		,name = ?T("7星神战戒指")
		,bid = 10070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100703
		,name = ?T("7星神战戒指")
		,bid = 10070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100603) ->   [	#gift_rand_data{
		id = 99100603
		,name = ?T("6星神战戒指")
		,bid = 10060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100603
		,name = ?T("6星神战戒指")
		,bid = 10060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100603
		,name = ?T("6星神战戒指")
		,bid = 10060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100503) ->   [	#gift_rand_data{
		id = 99100503
		,name = ?T("5星神战戒指")
		,bid = 10050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100503
		,name = ?T("5星神战戒指")
		,bid = 10050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100503
		,name = ?T("5星神战戒指")
		,bid = 10050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100403) ->   [	#gift_rand_data{
		id = 99100403
		,name = ?T("4星神战戒指")
		,bid = 10040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100403
		,name = ?T("4星神战戒指")
		,bid = 10040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100403
		,name = ?T("4星神战戒指")
		,bid = 10040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100303) ->   [	#gift_rand_data{
		id = 99100303
		,name = ?T("3星神战戒指")
		,bid = 10030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100303
		,name = ?T("3星神战戒指")
		,bid = 10030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100303
		,name = ?T("3星神战戒指")
		,bid = 10030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100203) ->   [	#gift_rand_data{
		id = 99100203
		,name = ?T("2星神战戒指")
		,bid = 10020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100203
		,name = ?T("2星神战戒指")
		,bid = 10020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100203
		,name = ?T("2星神战戒指")
		,bid = 10020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100103) ->   [	#gift_rand_data{
		id = 99100103
		,name = ?T("1星神战戒指")
		,bid = 10010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100103
		,name = ?T("1星神战戒指")
		,bid = 10010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100103
		,name = ?T("1星神战戒指")
		,bid = 10010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99101002) ->   [	#gift_rand_data{
		id = 99101002
		,name = ?T("10星神战项链")
		,bid = 10100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101002
		,name = ?T("10星神战项链")
		,bid = 10100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101002
		,name = ?T("10星神战项链")
		,bid = 10100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100902) ->   [	#gift_rand_data{
		id = 99100902
		,name = ?T("9星神战项链")
		,bid = 10090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100902
		,name = ?T("9星神战项链")
		,bid = 10090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100902
		,name = ?T("9星神战项链")
		,bid = 10090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100802) ->   [	#gift_rand_data{
		id = 99100802
		,name = ?T("8星神战项链")
		,bid = 10080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100802
		,name = ?T("8星神战项链")
		,bid = 10080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100802
		,name = ?T("8星神战项链")
		,bid = 10080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100702) ->   [	#gift_rand_data{
		id = 99100702
		,name = ?T("7星神战项链")
		,bid = 10070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100702
		,name = ?T("7星神战项链")
		,bid = 10070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100702
		,name = ?T("7星神战项链")
		,bid = 10070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100602) ->   [	#gift_rand_data{
		id = 99100602
		,name = ?T("6星神战项链")
		,bid = 10060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100602
		,name = ?T("6星神战项链")
		,bid = 10060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100602
		,name = ?T("6星神战项链")
		,bid = 10060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100502) ->   [	#gift_rand_data{
		id = 99100502
		,name = ?T("5星神战项链")
		,bid = 10050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100502
		,name = ?T("5星神战项链")
		,bid = 10050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100502
		,name = ?T("5星神战项链")
		,bid = 10050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100402) ->   [	#gift_rand_data{
		id = 99100402
		,name = ?T("4星神战项链")
		,bid = 10040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100402
		,name = ?T("4星神战项链")
		,bid = 10040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100402
		,name = ?T("4星神战项链")
		,bid = 10040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100302) ->   [	#gift_rand_data{
		id = 99100302
		,name = ?T("3星神战项链")
		,bid = 10030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100302
		,name = ?T("3星神战项链")
		,bid = 10030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100302
		,name = ?T("3星神战项链")
		,bid = 10030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100202) ->   [	#gift_rand_data{
		id = 99100202
		,name = ?T("2星神战项链")
		,bid = 10020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100202
		,name = ?T("2星神战项链")
		,bid = 10020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100202
		,name = ?T("2星神战项链")
		,bid = 10020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100102) ->   [	#gift_rand_data{
		id = 99100102
		,name = ?T("1星神战项链")
		,bid = 10010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100102
		,name = ?T("1星神战项链")
		,bid = 10010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100102
		,name = ?T("1星神战项链")
		,bid = 10010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99101001) ->   [	#gift_rand_data{
		id = 99101001
		,name = ?T("10星神战耳环")
		,bid = 10100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101001
		,name = ?T("10星神战耳环")
		,bid = 10100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99101001
		,name = ?T("10星神战耳环")
		,bid = 10100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100901) ->   [	#gift_rand_data{
		id = 99100901
		,name = ?T("9星神战耳环")
		,bid = 10090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100901
		,name = ?T("9星神战耳环")
		,bid = 10090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100901
		,name = ?T("9星神战耳环")
		,bid = 10090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100801) ->   [	#gift_rand_data{
		id = 99100801
		,name = ?T("8星神战耳环")
		,bid = 10080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100801
		,name = ?T("8星神战耳环")
		,bid = 10080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100801
		,name = ?T("8星神战耳环")
		,bid = 10080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100701) ->   [	#gift_rand_data{
		id = 99100701
		,name = ?T("7星神战耳环")
		,bid = 10070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100701
		,name = ?T("7星神战耳环")
		,bid = 10070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100701
		,name = ?T("7星神战耳环")
		,bid = 10070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100601) ->   [	#gift_rand_data{
		id = 99100601
		,name = ?T("6星神战耳环")
		,bid = 10060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100601
		,name = ?T("6星神战耳环")
		,bid = 10060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100601
		,name = ?T("6星神战耳环")
		,bid = 10060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100501) ->   [	#gift_rand_data{
		id = 99100501
		,name = ?T("5星神战耳环")
		,bid = 10050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100501
		,name = ?T("5星神战耳环")
		,bid = 10050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100501
		,name = ?T("5星神战耳环")
		,bid = 10050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100401) ->   [	#gift_rand_data{
		id = 99100401
		,name = ?T("4星神战耳环")
		,bid = 10040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100401
		,name = ?T("4星神战耳环")
		,bid = 10040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100401
		,name = ?T("4星神战耳环")
		,bid = 10040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100301) ->   [	#gift_rand_data{
		id = 99100301
		,name = ?T("3星神战耳环")
		,bid = 10030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100301
		,name = ?T("3星神战耳环")
		,bid = 10030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100301
		,name = ?T("3星神战耳环")
		,bid = 10030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100201) ->   [	#gift_rand_data{
		id = 99100201
		,name = ?T("2星神战耳环")
		,bid = 10020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100201
		,name = ?T("2星神战耳环")
		,bid = 10020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100201
		,name = ?T("2星神战耳环")
		,bid = 10020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99100101) ->   [	#gift_rand_data{
		id = 99100101
		,name = ?T("1星神战耳环")
		,bid = 10010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100101
		,name = ?T("1星神战耳环")
		,bid = 10010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99100101
		,name = ?T("1星神战耳环")
		,bid = 10010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99091004) ->   [	#gift_rand_data{
		id = 99091004
		,name = ?T("10星魔甲手镯")
		,bid = 9100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091004
		,name = ?T("10星魔甲手镯")
		,bid = 9100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091004
		,name = ?T("10星魔甲手镯")
		,bid = 9100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090904) ->   [	#gift_rand_data{
		id = 99090904
		,name = ?T("9星魔甲手镯")
		,bid = 9090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090904
		,name = ?T("9星魔甲手镯")
		,bid = 9090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090904
		,name = ?T("9星魔甲手镯")
		,bid = 9090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090804) ->   [	#gift_rand_data{
		id = 99090804
		,name = ?T("8星魔甲手镯")
		,bid = 9080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090804
		,name = ?T("8星魔甲手镯")
		,bid = 9080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090804
		,name = ?T("8星魔甲手镯")
		,bid = 9080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090704) ->   [	#gift_rand_data{
		id = 99090704
		,name = ?T("7星魔甲手镯")
		,bid = 9070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090704
		,name = ?T("7星魔甲手镯")
		,bid = 9070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090704
		,name = ?T("7星魔甲手镯")
		,bid = 9070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090604) ->   [	#gift_rand_data{
		id = 99090604
		,name = ?T("6星魔甲手镯")
		,bid = 9060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090604
		,name = ?T("6星魔甲手镯")
		,bid = 9060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090604
		,name = ?T("6星魔甲手镯")
		,bid = 9060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090504) ->   [	#gift_rand_data{
		id = 99090504
		,name = ?T("5星魔甲手镯")
		,bid = 9050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090504
		,name = ?T("5星魔甲手镯")
		,bid = 9050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090504
		,name = ?T("5星魔甲手镯")
		,bid = 9050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090404) ->   [	#gift_rand_data{
		id = 99090404
		,name = ?T("4星魔甲手镯")
		,bid = 9040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090404
		,name = ?T("4星魔甲手镯")
		,bid = 9040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090404
		,name = ?T("4星魔甲手镯")
		,bid = 9040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090304) ->   [	#gift_rand_data{
		id = 99090304
		,name = ?T("3星魔甲手镯")
		,bid = 9030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090304
		,name = ?T("3星魔甲手镯")
		,bid = 9030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090304
		,name = ?T("3星魔甲手镯")
		,bid = 9030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090204) ->   [	#gift_rand_data{
		id = 99090204
		,name = ?T("2星魔甲手镯")
		,bid = 9020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090204
		,name = ?T("2星魔甲手镯")
		,bid = 9020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090204
		,name = ?T("2星魔甲手镯")
		,bid = 9020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090104) ->   [	#gift_rand_data{
		id = 99090104
		,name = ?T("1星魔甲手镯")
		,bid = 9010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090104
		,name = ?T("1星魔甲手镯")
		,bid = 9010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090104
		,name = ?T("1星魔甲手镯")
		,bid = 9010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99091003) ->   [	#gift_rand_data{
		id = 99091003
		,name = ?T("10星魔甲戒指")
		,bid = 9100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091003
		,name = ?T("10星魔甲戒指")
		,bid = 9100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091003
		,name = ?T("10星魔甲戒指")
		,bid = 9100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090903) ->   [	#gift_rand_data{
		id = 99090903
		,name = ?T("9星魔甲戒指")
		,bid = 9090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090903
		,name = ?T("9星魔甲戒指")
		,bid = 9090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090903
		,name = ?T("9星魔甲戒指")
		,bid = 9090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090803) ->   [	#gift_rand_data{
		id = 99090803
		,name = ?T("8星魔甲戒指")
		,bid = 9080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090803
		,name = ?T("8星魔甲戒指")
		,bid = 9080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090803
		,name = ?T("8星魔甲戒指")
		,bid = 9080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090703) ->   [	#gift_rand_data{
		id = 99090703
		,name = ?T("7星魔甲戒指")
		,bid = 9070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090703
		,name = ?T("7星魔甲戒指")
		,bid = 9070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090703
		,name = ?T("7星魔甲戒指")
		,bid = 9070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090603) ->   [	#gift_rand_data{
		id = 99090603
		,name = ?T("6星魔甲戒指")
		,bid = 9060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090603
		,name = ?T("6星魔甲戒指")
		,bid = 9060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090603
		,name = ?T("6星魔甲戒指")
		,bid = 9060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090503) ->   [	#gift_rand_data{
		id = 99090503
		,name = ?T("5星魔甲戒指")
		,bid = 9050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090503
		,name = ?T("5星魔甲戒指")
		,bid = 9050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090503
		,name = ?T("5星魔甲戒指")
		,bid = 9050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090403) ->   [	#gift_rand_data{
		id = 99090403
		,name = ?T("4星魔甲戒指")
		,bid = 9040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090403
		,name = ?T("4星魔甲戒指")
		,bid = 9040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090403
		,name = ?T("4星魔甲戒指")
		,bid = 9040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090303) ->   [	#gift_rand_data{
		id = 99090303
		,name = ?T("3星魔甲戒指")
		,bid = 9030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090303
		,name = ?T("3星魔甲戒指")
		,bid = 9030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090303
		,name = ?T("3星魔甲戒指")
		,bid = 9030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090203) ->   [	#gift_rand_data{
		id = 99090203
		,name = ?T("2星魔甲戒指")
		,bid = 9020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090203
		,name = ?T("2星魔甲戒指")
		,bid = 9020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090203
		,name = ?T("2星魔甲戒指")
		,bid = 9020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090103) ->   [	#gift_rand_data{
		id = 99090103
		,name = ?T("1星魔甲戒指")
		,bid = 9010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090103
		,name = ?T("1星魔甲戒指")
		,bid = 9010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090103
		,name = ?T("1星魔甲戒指")
		,bid = 9010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99091002) ->   [	#gift_rand_data{
		id = 99091002
		,name = ?T("10星魔甲项链")
		,bid = 9100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091002
		,name = ?T("10星魔甲项链")
		,bid = 9100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091002
		,name = ?T("10星魔甲项链")
		,bid = 9100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090902) ->   [	#gift_rand_data{
		id = 99090902
		,name = ?T("9星魔甲项链")
		,bid = 9090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090902
		,name = ?T("9星魔甲项链")
		,bid = 9090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090902
		,name = ?T("9星魔甲项链")
		,bid = 9090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090802) ->   [	#gift_rand_data{
		id = 99090802
		,name = ?T("8星魔甲项链")
		,bid = 9080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090802
		,name = ?T("8星魔甲项链")
		,bid = 9080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090802
		,name = ?T("8星魔甲项链")
		,bid = 9080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090702) ->   [	#gift_rand_data{
		id = 99090702
		,name = ?T("7星魔甲项链")
		,bid = 9070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090702
		,name = ?T("7星魔甲项链")
		,bid = 9070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090702
		,name = ?T("7星魔甲项链")
		,bid = 9070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090602) ->   [	#gift_rand_data{
		id = 99090602
		,name = ?T("6星魔甲项链")
		,bid = 9060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090602
		,name = ?T("6星魔甲项链")
		,bid = 9060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090602
		,name = ?T("6星魔甲项链")
		,bid = 9060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090502) ->   [	#gift_rand_data{
		id = 99090502
		,name = ?T("5星魔甲项链")
		,bid = 9050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090502
		,name = ?T("5星魔甲项链")
		,bid = 9050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090502
		,name = ?T("5星魔甲项链")
		,bid = 9050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090402) ->   [	#gift_rand_data{
		id = 99090402
		,name = ?T("4星魔甲项链")
		,bid = 9040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090402
		,name = ?T("4星魔甲项链")
		,bid = 9040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090402
		,name = ?T("4星魔甲项链")
		,bid = 9040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090302) ->   [	#gift_rand_data{
		id = 99090302
		,name = ?T("3星魔甲项链")
		,bid = 9030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090302
		,name = ?T("3星魔甲项链")
		,bid = 9030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090302
		,name = ?T("3星魔甲项链")
		,bid = 9030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090202) ->   [	#gift_rand_data{
		id = 99090202
		,name = ?T("2星魔甲项链")
		,bid = 9020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090202
		,name = ?T("2星魔甲项链")
		,bid = 9020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090202
		,name = ?T("2星魔甲项链")
		,bid = 9020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090102) ->   [	#gift_rand_data{
		id = 99090102
		,name = ?T("1星魔甲项链")
		,bid = 9010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090102
		,name = ?T("1星魔甲项链")
		,bid = 9010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090102
		,name = ?T("1星魔甲项链")
		,bid = 9010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99091001) ->   [	#gift_rand_data{
		id = 99091001
		,name = ?T("10星魔甲耳环")
		,bid = 9100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091001
		,name = ?T("10星魔甲耳环")
		,bid = 9100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99091001
		,name = ?T("10星魔甲耳环")
		,bid = 9100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090901) ->   [	#gift_rand_data{
		id = 99090901
		,name = ?T("9星魔甲耳环")
		,bid = 9090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090901
		,name = ?T("9星魔甲耳环")
		,bid = 9090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090901
		,name = ?T("9星魔甲耳环")
		,bid = 9090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090801) ->   [	#gift_rand_data{
		id = 99090801
		,name = ?T("8星魔甲耳环")
		,bid = 9080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090801
		,name = ?T("8星魔甲耳环")
		,bid = 9080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090801
		,name = ?T("8星魔甲耳环")
		,bid = 9080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090701) ->   [	#gift_rand_data{
		id = 99090701
		,name = ?T("7星魔甲耳环")
		,bid = 9070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090701
		,name = ?T("7星魔甲耳环")
		,bid = 9070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090701
		,name = ?T("7星魔甲耳环")
		,bid = 9070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090601) ->   [	#gift_rand_data{
		id = 99090601
		,name = ?T("6星魔甲耳环")
		,bid = 9060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090601
		,name = ?T("6星魔甲耳环")
		,bid = 9060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090601
		,name = ?T("6星魔甲耳环")
		,bid = 9060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090501) ->   [	#gift_rand_data{
		id = 99090501
		,name = ?T("5星魔甲耳环")
		,bid = 9050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090501
		,name = ?T("5星魔甲耳环")
		,bid = 9050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090501
		,name = ?T("5星魔甲耳环")
		,bid = 9050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090401) ->   [	#gift_rand_data{
		id = 99090401
		,name = ?T("4星魔甲耳环")
		,bid = 9040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090401
		,name = ?T("4星魔甲耳环")
		,bid = 9040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090401
		,name = ?T("4星魔甲耳环")
		,bid = 9040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090301) ->   [	#gift_rand_data{
		id = 99090301
		,name = ?T("3星魔甲耳环")
		,bid = 9030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090301
		,name = ?T("3星魔甲耳环")
		,bid = 9030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090301
		,name = ?T("3星魔甲耳环")
		,bid = 9030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090201) ->   [	#gift_rand_data{
		id = 99090201
		,name = ?T("2星魔甲耳环")
		,bid = 9020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090201
		,name = ?T("2星魔甲耳环")
		,bid = 9020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090201
		,name = ?T("2星魔甲耳环")
		,bid = 9020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99090101) ->   [	#gift_rand_data{
		id = 99090101
		,name = ?T("1星魔甲耳环")
		,bid = 9010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090101
		,name = ?T("1星魔甲耳环")
		,bid = 9010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99090101
		,name = ?T("1星魔甲耳环")
		,bid = 9010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99081004) ->   [	#gift_rand_data{
		id = 99081004
		,name = ?T("10星镇灵手镯")
		,bid = 8100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081004
		,name = ?T("10星镇灵手镯")
		,bid = 8100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081004
		,name = ?T("10星镇灵手镯")
		,bid = 8100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080904) ->   [	#gift_rand_data{
		id = 99080904
		,name = ?T("9星镇灵手镯")
		,bid = 8090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080904
		,name = ?T("9星镇灵手镯")
		,bid = 8090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080904
		,name = ?T("9星镇灵手镯")
		,bid = 8090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080804) ->   [	#gift_rand_data{
		id = 99080804
		,name = ?T("8星镇灵手镯")
		,bid = 8080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080804
		,name = ?T("8星镇灵手镯")
		,bid = 8080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080804
		,name = ?T("8星镇灵手镯")
		,bid = 8080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080704) ->   [	#gift_rand_data{
		id = 99080704
		,name = ?T("7星镇灵手镯")
		,bid = 8070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080704
		,name = ?T("7星镇灵手镯")
		,bid = 8070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080704
		,name = ?T("7星镇灵手镯")
		,bid = 8070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080604) ->   [	#gift_rand_data{
		id = 99080604
		,name = ?T("6星镇灵手镯")
		,bid = 8060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080604
		,name = ?T("6星镇灵手镯")
		,bid = 8060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080604
		,name = ?T("6星镇灵手镯")
		,bid = 8060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080504) ->   [	#gift_rand_data{
		id = 99080504
		,name = ?T("5星镇灵手镯")
		,bid = 8050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080504
		,name = ?T("5星镇灵手镯")
		,bid = 8050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080504
		,name = ?T("5星镇灵手镯")
		,bid = 8050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080404) ->   [	#gift_rand_data{
		id = 99080404
		,name = ?T("4星镇灵手镯")
		,bid = 8040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080404
		,name = ?T("4星镇灵手镯")
		,bid = 8040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080404
		,name = ?T("4星镇灵手镯")
		,bid = 8040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080304) ->   [	#gift_rand_data{
		id = 99080304
		,name = ?T("3星镇灵手镯")
		,bid = 8030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080304
		,name = ?T("3星镇灵手镯")
		,bid = 8030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080304
		,name = ?T("3星镇灵手镯")
		,bid = 8030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080204) ->   [	#gift_rand_data{
		id = 99080204
		,name = ?T("2星镇灵手镯")
		,bid = 8020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080204
		,name = ?T("2星镇灵手镯")
		,bid = 8020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080204
		,name = ?T("2星镇灵手镯")
		,bid = 8020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080104) ->   [	#gift_rand_data{
		id = 99080104
		,name = ?T("1星镇灵手镯")
		,bid = 8010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080104
		,name = ?T("1星镇灵手镯")
		,bid = 8010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080104
		,name = ?T("1星镇灵手镯")
		,bid = 8010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99081003) ->   [	#gift_rand_data{
		id = 99081003
		,name = ?T("10星镇灵戒指")
		,bid = 8100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081003
		,name = ?T("10星镇灵戒指")
		,bid = 8100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081003
		,name = ?T("10星镇灵戒指")
		,bid = 8100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080903) ->   [	#gift_rand_data{
		id = 99080903
		,name = ?T("9星镇灵戒指")
		,bid = 8090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080903
		,name = ?T("9星镇灵戒指")
		,bid = 8090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080903
		,name = ?T("9星镇灵戒指")
		,bid = 8090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080803) ->   [	#gift_rand_data{
		id = 99080803
		,name = ?T("8星镇灵戒指")
		,bid = 8080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080803
		,name = ?T("8星镇灵戒指")
		,bid = 8080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080803
		,name = ?T("8星镇灵戒指")
		,bid = 8080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080703) ->   [	#gift_rand_data{
		id = 99080703
		,name = ?T("7星镇灵戒指")
		,bid = 8070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080703
		,name = ?T("7星镇灵戒指")
		,bid = 8070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080703
		,name = ?T("7星镇灵戒指")
		,bid = 8070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080603) ->   [	#gift_rand_data{
		id = 99080603
		,name = ?T("6星镇灵戒指")
		,bid = 8060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080603
		,name = ?T("6星镇灵戒指")
		,bid = 8060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080603
		,name = ?T("6星镇灵戒指")
		,bid = 8060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080503) ->   [	#gift_rand_data{
		id = 99080503
		,name = ?T("5星镇灵戒指")
		,bid = 8050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080503
		,name = ?T("5星镇灵戒指")
		,bid = 8050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080503
		,name = ?T("5星镇灵戒指")
		,bid = 8050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080403) ->   [	#gift_rand_data{
		id = 99080403
		,name = ?T("4星镇灵戒指")
		,bid = 8040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080403
		,name = ?T("4星镇灵戒指")
		,bid = 8040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080403
		,name = ?T("4星镇灵戒指")
		,bid = 8040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080303) ->   [	#gift_rand_data{
		id = 99080303
		,name = ?T("3星镇灵戒指")
		,bid = 8030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080303
		,name = ?T("3星镇灵戒指")
		,bid = 8030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080303
		,name = ?T("3星镇灵戒指")
		,bid = 8030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080203) ->   [	#gift_rand_data{
		id = 99080203
		,name = ?T("2星镇灵戒指")
		,bid = 8020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080203
		,name = ?T("2星镇灵戒指")
		,bid = 8020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080203
		,name = ?T("2星镇灵戒指")
		,bid = 8020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080103) ->   [	#gift_rand_data{
		id = 99080103
		,name = ?T("1星镇灵戒指")
		,bid = 8010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080103
		,name = ?T("1星镇灵戒指")
		,bid = 8010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080103
		,name = ?T("1星镇灵戒指")
		,bid = 8010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99081002) ->   [	#gift_rand_data{
		id = 99081002
		,name = ?T("10星镇灵项链")
		,bid = 8100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081002
		,name = ?T("10星镇灵项链")
		,bid = 8100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081002
		,name = ?T("10星镇灵项链")
		,bid = 8100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080902) ->   [	#gift_rand_data{
		id = 99080902
		,name = ?T("9星镇灵项链")
		,bid = 8090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080902
		,name = ?T("9星镇灵项链")
		,bid = 8090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080902
		,name = ?T("9星镇灵项链")
		,bid = 8090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080802) ->   [	#gift_rand_data{
		id = 99080802
		,name = ?T("8星镇灵项链")
		,bid = 8080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080802
		,name = ?T("8星镇灵项链")
		,bid = 8080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080802
		,name = ?T("8星镇灵项链")
		,bid = 8080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080702) ->   [	#gift_rand_data{
		id = 99080702
		,name = ?T("7星镇灵项链")
		,bid = 8070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080702
		,name = ?T("7星镇灵项链")
		,bid = 8070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080702
		,name = ?T("7星镇灵项链")
		,bid = 8070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080602) ->   [	#gift_rand_data{
		id = 99080602
		,name = ?T("6星镇灵项链")
		,bid = 8060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080602
		,name = ?T("6星镇灵项链")
		,bid = 8060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080602
		,name = ?T("6星镇灵项链")
		,bid = 8060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080502) ->   [	#gift_rand_data{
		id = 99080502
		,name = ?T("5星镇灵项链")
		,bid = 8050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080502
		,name = ?T("5星镇灵项链")
		,bid = 8050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080502
		,name = ?T("5星镇灵项链")
		,bid = 8050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080402) ->   [	#gift_rand_data{
		id = 99080402
		,name = ?T("4星镇灵项链")
		,bid = 8040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080402
		,name = ?T("4星镇灵项链")
		,bid = 8040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080402
		,name = ?T("4星镇灵项链")
		,bid = 8040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080302) ->   [	#gift_rand_data{
		id = 99080302
		,name = ?T("3星镇灵项链")
		,bid = 8030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080302
		,name = ?T("3星镇灵项链")
		,bid = 8030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080302
		,name = ?T("3星镇灵项链")
		,bid = 8030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080202) ->   [	#gift_rand_data{
		id = 99080202
		,name = ?T("2星镇灵项链")
		,bid = 8020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080202
		,name = ?T("2星镇灵项链")
		,bid = 8020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080202
		,name = ?T("2星镇灵项链")
		,bid = 8020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080102) ->   [	#gift_rand_data{
		id = 99080102
		,name = ?T("1星镇灵项链")
		,bid = 8010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080102
		,name = ?T("1星镇灵项链")
		,bid = 8010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080102
		,name = ?T("1星镇灵项链")
		,bid = 8010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99081001) ->   [	#gift_rand_data{
		id = 99081001
		,name = ?T("10星镇灵耳环")
		,bid = 8100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081001
		,name = ?T("10星镇灵耳环")
		,bid = 8100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99081001
		,name = ?T("10星镇灵耳环")
		,bid = 8100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080901) ->   [	#gift_rand_data{
		id = 99080901
		,name = ?T("9星镇灵耳环")
		,bid = 8090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080901
		,name = ?T("9星镇灵耳环")
		,bid = 8090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080901
		,name = ?T("9星镇灵耳环")
		,bid = 8090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080801) ->   [	#gift_rand_data{
		id = 99080801
		,name = ?T("8星镇灵耳环")
		,bid = 8080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080801
		,name = ?T("8星镇灵耳环")
		,bid = 8080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080801
		,name = ?T("8星镇灵耳环")
		,bid = 8080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080701) ->   [	#gift_rand_data{
		id = 99080701
		,name = ?T("7星镇灵耳环")
		,bid = 8070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080701
		,name = ?T("7星镇灵耳环")
		,bid = 8070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080701
		,name = ?T("7星镇灵耳环")
		,bid = 8070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080601) ->   [	#gift_rand_data{
		id = 99080601
		,name = ?T("6星镇灵耳环")
		,bid = 8060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080601
		,name = ?T("6星镇灵耳环")
		,bid = 8060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080601
		,name = ?T("6星镇灵耳环")
		,bid = 8060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080501) ->   [	#gift_rand_data{
		id = 99080501
		,name = ?T("5星镇灵耳环")
		,bid = 8050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080501
		,name = ?T("5星镇灵耳环")
		,bid = 8050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080501
		,name = ?T("5星镇灵耳环")
		,bid = 8050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080401) ->   [	#gift_rand_data{
		id = 99080401
		,name = ?T("4星镇灵耳环")
		,bid = 8040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080401
		,name = ?T("4星镇灵耳环")
		,bid = 8040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080401
		,name = ?T("4星镇灵耳环")
		,bid = 8040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080301) ->   [	#gift_rand_data{
		id = 99080301
		,name = ?T("3星镇灵耳环")
		,bid = 8030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080301
		,name = ?T("3星镇灵耳环")
		,bid = 8030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080301
		,name = ?T("3星镇灵耳环")
		,bid = 8030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080201) ->   [	#gift_rand_data{
		id = 99080201
		,name = ?T("2星镇灵耳环")
		,bid = 8020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080201
		,name = ?T("2星镇灵耳环")
		,bid = 8020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080201
		,name = ?T("2星镇灵耳环")
		,bid = 8020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99080101) ->   [	#gift_rand_data{
		id = 99080101
		,name = ?T("1星镇灵耳环")
		,bid = 8010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080101
		,name = ?T("1星镇灵耳环")
		,bid = 8010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99080101
		,name = ?T("1星镇灵耳环")
		,bid = 8010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99071004) ->   [	#gift_rand_data{
		id = 99071004
		,name = ?T("10星斗战手镯")
		,bid = 7100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071004
		,name = ?T("10星斗战手镯")
		,bid = 7100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071004
		,name = ?T("10星斗战手镯")
		,bid = 7100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070904) ->   [	#gift_rand_data{
		id = 99070904
		,name = ?T("9星斗战手镯")
		,bid = 7090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070904
		,name = ?T("9星斗战手镯")
		,bid = 7090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070904
		,name = ?T("9星斗战手镯")
		,bid = 7090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070804) ->   [	#gift_rand_data{
		id = 99070804
		,name = ?T("8星斗战手镯")
		,bid = 7080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070804
		,name = ?T("8星斗战手镯")
		,bid = 7080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070804
		,name = ?T("8星斗战手镯")
		,bid = 7080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070704) ->   [	#gift_rand_data{
		id = 99070704
		,name = ?T("7星斗战手镯")
		,bid = 7070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070704
		,name = ?T("7星斗战手镯")
		,bid = 7070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070704
		,name = ?T("7星斗战手镯")
		,bid = 7070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070604) ->   [	#gift_rand_data{
		id = 99070604
		,name = ?T("6星斗战手镯")
		,bid = 7060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070604
		,name = ?T("6星斗战手镯")
		,bid = 7060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070604
		,name = ?T("6星斗战手镯")
		,bid = 7060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070504) ->   [	#gift_rand_data{
		id = 99070504
		,name = ?T("5星斗战手镯")
		,bid = 7050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070504
		,name = ?T("5星斗战手镯")
		,bid = 7050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070504
		,name = ?T("5星斗战手镯")
		,bid = 7050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070404) ->   [	#gift_rand_data{
		id = 99070404
		,name = ?T("4星斗战手镯")
		,bid = 7040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070404
		,name = ?T("4星斗战手镯")
		,bid = 7040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070404
		,name = ?T("4星斗战手镯")
		,bid = 7040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070304) ->   [	#gift_rand_data{
		id = 99070304
		,name = ?T("3星斗战手镯")
		,bid = 7030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070304
		,name = ?T("3星斗战手镯")
		,bid = 7030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070304
		,name = ?T("3星斗战手镯")
		,bid = 7030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070204) ->   [	#gift_rand_data{
		id = 99070204
		,name = ?T("2星斗战手镯")
		,bid = 7020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070204
		,name = ?T("2星斗战手镯")
		,bid = 7020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070204
		,name = ?T("2星斗战手镯")
		,bid = 7020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070104) ->   [	#gift_rand_data{
		id = 99070104
		,name = ?T("1星斗战手镯")
		,bid = 7010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070104
		,name = ?T("1星斗战手镯")
		,bid = 7010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070104
		,name = ?T("1星斗战手镯")
		,bid = 7010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99071003) ->   [	#gift_rand_data{
		id = 99071003
		,name = ?T("10星斗战戒指")
		,bid = 7100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071003
		,name = ?T("10星斗战戒指")
		,bid = 7100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071003
		,name = ?T("10星斗战戒指")
		,bid = 7100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070903) ->   [	#gift_rand_data{
		id = 99070903
		,name = ?T("9星斗战戒指")
		,bid = 7090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070903
		,name = ?T("9星斗战戒指")
		,bid = 7090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070903
		,name = ?T("9星斗战戒指")
		,bid = 7090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070803) ->   [	#gift_rand_data{
		id = 99070803
		,name = ?T("8星斗战戒指")
		,bid = 7080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070803
		,name = ?T("8星斗战戒指")
		,bid = 7080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070803
		,name = ?T("8星斗战戒指")
		,bid = 7080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070703) ->   [	#gift_rand_data{
		id = 99070703
		,name = ?T("7星斗战戒指")
		,bid = 7070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070703
		,name = ?T("7星斗战戒指")
		,bid = 7070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070703
		,name = ?T("7星斗战戒指")
		,bid = 7070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070603) ->   [	#gift_rand_data{
		id = 99070603
		,name = ?T("6星斗战戒指")
		,bid = 7060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070603
		,name = ?T("6星斗战戒指")
		,bid = 7060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070603
		,name = ?T("6星斗战戒指")
		,bid = 7060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070503) ->   [	#gift_rand_data{
		id = 99070503
		,name = ?T("5星斗战戒指")
		,bid = 7050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070503
		,name = ?T("5星斗战戒指")
		,bid = 7050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070503
		,name = ?T("5星斗战戒指")
		,bid = 7050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070403) ->   [	#gift_rand_data{
		id = 99070403
		,name = ?T("4星斗战戒指")
		,bid = 7040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070403
		,name = ?T("4星斗战戒指")
		,bid = 7040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070403
		,name = ?T("4星斗战戒指")
		,bid = 7040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070303) ->   [	#gift_rand_data{
		id = 99070303
		,name = ?T("3星斗战戒指")
		,bid = 7030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070303
		,name = ?T("3星斗战戒指")
		,bid = 7030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070303
		,name = ?T("3星斗战戒指")
		,bid = 7030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070203) ->   [	#gift_rand_data{
		id = 99070203
		,name = ?T("2星斗战戒指")
		,bid = 7020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070203
		,name = ?T("2星斗战戒指")
		,bid = 7020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070203
		,name = ?T("2星斗战戒指")
		,bid = 7020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070103) ->   [	#gift_rand_data{
		id = 99070103
		,name = ?T("1星斗战戒指")
		,bid = 7010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070103
		,name = ?T("1星斗战戒指")
		,bid = 7010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070103
		,name = ?T("1星斗战戒指")
		,bid = 7010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99071002) ->   [	#gift_rand_data{
		id = 99071002
		,name = ?T("10星斗战项链")
		,bid = 7100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071002
		,name = ?T("10星斗战项链")
		,bid = 7100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071002
		,name = ?T("10星斗战项链")
		,bid = 7100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070902) ->   [	#gift_rand_data{
		id = 99070902
		,name = ?T("9星斗战项链")
		,bid = 7090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070902
		,name = ?T("9星斗战项链")
		,bid = 7090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070902
		,name = ?T("9星斗战项链")
		,bid = 7090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070802) ->   [	#gift_rand_data{
		id = 99070802
		,name = ?T("8星斗战项链")
		,bid = 7080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070802
		,name = ?T("8星斗战项链")
		,bid = 7080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070802
		,name = ?T("8星斗战项链")
		,bid = 7080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070702) ->   [	#gift_rand_data{
		id = 99070702
		,name = ?T("7星斗战项链")
		,bid = 7070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070702
		,name = ?T("7星斗战项链")
		,bid = 7070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070702
		,name = ?T("7星斗战项链")
		,bid = 7070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070602) ->   [	#gift_rand_data{
		id = 99070602
		,name = ?T("6星斗战项链")
		,bid = 7060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070602
		,name = ?T("6星斗战项链")
		,bid = 7060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070602
		,name = ?T("6星斗战项链")
		,bid = 7060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070502) ->   [	#gift_rand_data{
		id = 99070502
		,name = ?T("5星斗战项链")
		,bid = 7050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070502
		,name = ?T("5星斗战项链")
		,bid = 7050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070502
		,name = ?T("5星斗战项链")
		,bid = 7050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070402) ->   [	#gift_rand_data{
		id = 99070402
		,name = ?T("4星斗战项链")
		,bid = 7040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070402
		,name = ?T("4星斗战项链")
		,bid = 7040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070402
		,name = ?T("4星斗战项链")
		,bid = 7040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070302) ->   [	#gift_rand_data{
		id = 99070302
		,name = ?T("3星斗战项链")
		,bid = 7030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070302
		,name = ?T("3星斗战项链")
		,bid = 7030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070302
		,name = ?T("3星斗战项链")
		,bid = 7030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070202) ->   [	#gift_rand_data{
		id = 99070202
		,name = ?T("2星斗战项链")
		,bid = 7020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070202
		,name = ?T("2星斗战项链")
		,bid = 7020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070202
		,name = ?T("2星斗战项链")
		,bid = 7020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070102) ->   [	#gift_rand_data{
		id = 99070102
		,name = ?T("1星斗战项链")
		,bid = 7010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070102
		,name = ?T("1星斗战项链")
		,bid = 7010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070102
		,name = ?T("1星斗战项链")
		,bid = 7010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99071001) ->   [	#gift_rand_data{
		id = 99071001
		,name = ?T("10星斗战耳环")
		,bid = 7100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071001
		,name = ?T("10星斗战耳环")
		,bid = 7100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99071001
		,name = ?T("10星斗战耳环")
		,bid = 7100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070901) ->   [	#gift_rand_data{
		id = 99070901
		,name = ?T("9星斗战耳环")
		,bid = 7090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070901
		,name = ?T("9星斗战耳环")
		,bid = 7090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070901
		,name = ?T("9星斗战耳环")
		,bid = 7090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070801) ->   [	#gift_rand_data{
		id = 99070801
		,name = ?T("8星斗战耳环")
		,bid = 7080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070801
		,name = ?T("8星斗战耳环")
		,bid = 7080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070801
		,name = ?T("8星斗战耳环")
		,bid = 7080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070701) ->   [	#gift_rand_data{
		id = 99070701
		,name = ?T("7星斗战耳环")
		,bid = 7070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070701
		,name = ?T("7星斗战耳环")
		,bid = 7070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070701
		,name = ?T("7星斗战耳环")
		,bid = 7070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070601) ->   [	#gift_rand_data{
		id = 99070601
		,name = ?T("6星斗战耳环")
		,bid = 7060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070601
		,name = ?T("6星斗战耳环")
		,bid = 7060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070601
		,name = ?T("6星斗战耳环")
		,bid = 7060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070501) ->   [	#gift_rand_data{
		id = 99070501
		,name = ?T("5星斗战耳环")
		,bid = 7050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070501
		,name = ?T("5星斗战耳环")
		,bid = 7050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070501
		,name = ?T("5星斗战耳环")
		,bid = 7050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070401) ->   [	#gift_rand_data{
		id = 99070401
		,name = ?T("4星斗战耳环")
		,bid = 7040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070401
		,name = ?T("4星斗战耳环")
		,bid = 7040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070401
		,name = ?T("4星斗战耳环")
		,bid = 7040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070301) ->   [	#gift_rand_data{
		id = 99070301
		,name = ?T("3星斗战耳环")
		,bid = 7030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070301
		,name = ?T("3星斗战耳环")
		,bid = 7030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070301
		,name = ?T("3星斗战耳环")
		,bid = 7030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070201) ->   [	#gift_rand_data{
		id = 99070201
		,name = ?T("2星斗战耳环")
		,bid = 7020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070201
		,name = ?T("2星斗战耳环")
		,bid = 7020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070201
		,name = ?T("2星斗战耳环")
		,bid = 7020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99070101) ->   [	#gift_rand_data{
		id = 99070101
		,name = ?T("1星斗战耳环")
		,bid = 7010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070101
		,name = ?T("1星斗战耳环")
		,bid = 7010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99070101
		,name = ?T("1星斗战耳环")
		,bid = 7010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99061004) ->   [	#gift_rand_data{
		id = 99061004
		,name = ?T("10星破法手镯")
		,bid = 6100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061004
		,name = ?T("10星破法手镯")
		,bid = 6100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061004
		,name = ?T("10星破法手镯")
		,bid = 6100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060904) ->   [	#gift_rand_data{
		id = 99060904
		,name = ?T("9星破法手镯")
		,bid = 6090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060904
		,name = ?T("9星破法手镯")
		,bid = 6090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060904
		,name = ?T("9星破法手镯")
		,bid = 6090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060804) ->   [	#gift_rand_data{
		id = 99060804
		,name = ?T("8星破法手镯")
		,bid = 6080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060804
		,name = ?T("8星破法手镯")
		,bid = 6080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060804
		,name = ?T("8星破法手镯")
		,bid = 6080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060704) ->   [	#gift_rand_data{
		id = 99060704
		,name = ?T("7星破法手镯")
		,bid = 6070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060704
		,name = ?T("7星破法手镯")
		,bid = 6070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060704
		,name = ?T("7星破法手镯")
		,bid = 6070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060604) ->   [	#gift_rand_data{
		id = 99060604
		,name = ?T("6星破法手镯")
		,bid = 6060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060604
		,name = ?T("6星破法手镯")
		,bid = 6060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060604
		,name = ?T("6星破法手镯")
		,bid = 6060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060504) ->   [	#gift_rand_data{
		id = 99060504
		,name = ?T("5星破法手镯")
		,bid = 6050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060504
		,name = ?T("5星破法手镯")
		,bid = 6050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060504
		,name = ?T("5星破法手镯")
		,bid = 6050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060404) ->   [	#gift_rand_data{
		id = 99060404
		,name = ?T("4星破法手镯")
		,bid = 6040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060404
		,name = ?T("4星破法手镯")
		,bid = 6040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060404
		,name = ?T("4星破法手镯")
		,bid = 6040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060304) ->   [	#gift_rand_data{
		id = 99060304
		,name = ?T("3星破法手镯")
		,bid = 6030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060304
		,name = ?T("3星破法手镯")
		,bid = 6030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060304
		,name = ?T("3星破法手镯")
		,bid = 6030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060204) ->   [	#gift_rand_data{
		id = 99060204
		,name = ?T("2星破法手镯")
		,bid = 6020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060204
		,name = ?T("2星破法手镯")
		,bid = 6020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060204
		,name = ?T("2星破法手镯")
		,bid = 6020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060104) ->   [	#gift_rand_data{
		id = 99060104
		,name = ?T("1星破法手镯")
		,bid = 6010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060104
		,name = ?T("1星破法手镯")
		,bid = 6010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060104
		,name = ?T("1星破法手镯")
		,bid = 6010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99061003) ->   [	#gift_rand_data{
		id = 99061003
		,name = ?T("10星破法戒指")
		,bid = 6100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061003
		,name = ?T("10星破法戒指")
		,bid = 6100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061003
		,name = ?T("10星破法戒指")
		,bid = 6100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060903) ->   [	#gift_rand_data{
		id = 99060903
		,name = ?T("9星破法戒指")
		,bid = 6090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060903
		,name = ?T("9星破法戒指")
		,bid = 6090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060903
		,name = ?T("9星破法戒指")
		,bid = 6090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060803) ->   [	#gift_rand_data{
		id = 99060803
		,name = ?T("8星破法戒指")
		,bid = 6080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060803
		,name = ?T("8星破法戒指")
		,bid = 6080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060803
		,name = ?T("8星破法戒指")
		,bid = 6080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060703) ->   [	#gift_rand_data{
		id = 99060703
		,name = ?T("7星破法戒指")
		,bid = 6070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060703
		,name = ?T("7星破法戒指")
		,bid = 6070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060703
		,name = ?T("7星破法戒指")
		,bid = 6070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060603) ->   [	#gift_rand_data{
		id = 99060603
		,name = ?T("6星破法戒指")
		,bid = 6060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060603
		,name = ?T("6星破法戒指")
		,bid = 6060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060603
		,name = ?T("6星破法戒指")
		,bid = 6060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060503) ->   [	#gift_rand_data{
		id = 99060503
		,name = ?T("5星破法戒指")
		,bid = 6050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060503
		,name = ?T("5星破法戒指")
		,bid = 6050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060503
		,name = ?T("5星破法戒指")
		,bid = 6050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060403) ->   [	#gift_rand_data{
		id = 99060403
		,name = ?T("4星破法戒指")
		,bid = 6040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060403
		,name = ?T("4星破法戒指")
		,bid = 6040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060403
		,name = ?T("4星破法戒指")
		,bid = 6040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060303) ->   [	#gift_rand_data{
		id = 99060303
		,name = ?T("3星破法戒指")
		,bid = 6030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060303
		,name = ?T("3星破法戒指")
		,bid = 6030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060303
		,name = ?T("3星破法戒指")
		,bid = 6030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060203) ->   [	#gift_rand_data{
		id = 99060203
		,name = ?T("2星破法戒指")
		,bid = 6020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060203
		,name = ?T("2星破法戒指")
		,bid = 6020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060203
		,name = ?T("2星破法戒指")
		,bid = 6020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060103) ->   [	#gift_rand_data{
		id = 99060103
		,name = ?T("1星破法戒指")
		,bid = 6010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060103
		,name = ?T("1星破法戒指")
		,bid = 6010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060103
		,name = ?T("1星破法戒指")
		,bid = 6010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99061002) ->   [	#gift_rand_data{
		id = 99061002
		,name = ?T("10星破法项链")
		,bid = 6100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061002
		,name = ?T("10星破法项链")
		,bid = 6100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061002
		,name = ?T("10星破法项链")
		,bid = 6100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060902) ->   [	#gift_rand_data{
		id = 99060902
		,name = ?T("9星破法项链")
		,bid = 6090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060902
		,name = ?T("9星破法项链")
		,bid = 6090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060902
		,name = ?T("9星破法项链")
		,bid = 6090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060802) ->   [	#gift_rand_data{
		id = 99060802
		,name = ?T("8星破法项链")
		,bid = 6080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060802
		,name = ?T("8星破法项链")
		,bid = 6080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060802
		,name = ?T("8星破法项链")
		,bid = 6080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060702) ->   [	#gift_rand_data{
		id = 99060702
		,name = ?T("7星破法项链")
		,bid = 6070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060702
		,name = ?T("7星破法项链")
		,bid = 6070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060702
		,name = ?T("7星破法项链")
		,bid = 6070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060602) ->   [	#gift_rand_data{
		id = 99060602
		,name = ?T("6星破法项链")
		,bid = 6060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060602
		,name = ?T("6星破法项链")
		,bid = 6060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060602
		,name = ?T("6星破法项链")
		,bid = 6060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060502) ->   [	#gift_rand_data{
		id = 99060502
		,name = ?T("5星破法项链")
		,bid = 6050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060502
		,name = ?T("5星破法项链")
		,bid = 6050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060502
		,name = ?T("5星破法项链")
		,bid = 6050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060402) ->   [	#gift_rand_data{
		id = 99060402
		,name = ?T("4星破法项链")
		,bid = 6040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060402
		,name = ?T("4星破法项链")
		,bid = 6040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060402
		,name = ?T("4星破法项链")
		,bid = 6040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060302) ->   [	#gift_rand_data{
		id = 99060302
		,name = ?T("3星破法项链")
		,bid = 6030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060302
		,name = ?T("3星破法项链")
		,bid = 6030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060302
		,name = ?T("3星破法项链")
		,bid = 6030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060202) ->   [	#gift_rand_data{
		id = 99060202
		,name = ?T("2星破法项链")
		,bid = 6020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060202
		,name = ?T("2星破法项链")
		,bid = 6020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060202
		,name = ?T("2星破法项链")
		,bid = 6020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060102) ->   [	#gift_rand_data{
		id = 99060102
		,name = ?T("1星破法项链")
		,bid = 6010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060102
		,name = ?T("1星破法项链")
		,bid = 6010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060102
		,name = ?T("1星破法项链")
		,bid = 6010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99061001) ->   [	#gift_rand_data{
		id = 99061001
		,name = ?T("10星破法耳环")
		,bid = 6100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061001
		,name = ?T("10星破法耳环")
		,bid = 6100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99061001
		,name = ?T("10星破法耳环")
		,bid = 6100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060901) ->   [	#gift_rand_data{
		id = 99060901
		,name = ?T("9星破法耳环")
		,bid = 6090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060901
		,name = ?T("9星破法耳环")
		,bid = 6090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060901
		,name = ?T("9星破法耳环")
		,bid = 6090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060801) ->   [	#gift_rand_data{
		id = 99060801
		,name = ?T("8星破法耳环")
		,bid = 6080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060801
		,name = ?T("8星破法耳环")
		,bid = 6080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060801
		,name = ?T("8星破法耳环")
		,bid = 6080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060701) ->   [	#gift_rand_data{
		id = 99060701
		,name = ?T("7星破法耳环")
		,bid = 6070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060701
		,name = ?T("7星破法耳环")
		,bid = 6070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060701
		,name = ?T("7星破法耳环")
		,bid = 6070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060601) ->   [	#gift_rand_data{
		id = 99060601
		,name = ?T("6星破法耳环")
		,bid = 6060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060601
		,name = ?T("6星破法耳环")
		,bid = 6060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060601
		,name = ?T("6星破法耳环")
		,bid = 6060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060501) ->   [	#gift_rand_data{
		id = 99060501
		,name = ?T("5星破法耳环")
		,bid = 6050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060501
		,name = ?T("5星破法耳环")
		,bid = 6050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060501
		,name = ?T("5星破法耳环")
		,bid = 6050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060401) ->   [	#gift_rand_data{
		id = 99060401
		,name = ?T("4星破法耳环")
		,bid = 6040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060401
		,name = ?T("4星破法耳环")
		,bid = 6040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060401
		,name = ?T("4星破法耳环")
		,bid = 6040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060301) ->   [	#gift_rand_data{
		id = 99060301
		,name = ?T("3星破法耳环")
		,bid = 6030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060301
		,name = ?T("3星破法耳环")
		,bid = 6030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060301
		,name = ?T("3星破法耳环")
		,bid = 6030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060201) ->   [	#gift_rand_data{
		id = 99060201
		,name = ?T("2星破法耳环")
		,bid = 6020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060201
		,name = ?T("2星破法耳环")
		,bid = 6020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060201
		,name = ?T("2星破法耳环")
		,bid = 6020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99060101) ->   [	#gift_rand_data{
		id = 99060101
		,name = ?T("1星破法耳环")
		,bid = 6010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060101
		,name = ?T("1星破法耳环")
		,bid = 6010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99060101
		,name = ?T("1星破法耳环")
		,bid = 6010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99051004) ->   [	#gift_rand_data{
		id = 99051004
		,name = ?T("10星穿甲手镯")
		,bid = 5100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051004
		,name = ?T("10星穿甲手镯")
		,bid = 5100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051004
		,name = ?T("10星穿甲手镯")
		,bid = 5100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050904) ->   [	#gift_rand_data{
		id = 99050904
		,name = ?T("9星穿甲手镯")
		,bid = 5090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050904
		,name = ?T("9星穿甲手镯")
		,bid = 5090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050904
		,name = ?T("9星穿甲手镯")
		,bid = 5090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050804) ->   [	#gift_rand_data{
		id = 99050804
		,name = ?T("8星穿甲手镯")
		,bid = 5080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050804
		,name = ?T("8星穿甲手镯")
		,bid = 5080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050804
		,name = ?T("8星穿甲手镯")
		,bid = 5080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050704) ->   [	#gift_rand_data{
		id = 99050704
		,name = ?T("7星穿甲手镯")
		,bid = 5070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050704
		,name = ?T("7星穿甲手镯")
		,bid = 5070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050704
		,name = ?T("7星穿甲手镯")
		,bid = 5070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050604) ->   [	#gift_rand_data{
		id = 99050604
		,name = ?T("6星穿甲手镯")
		,bid = 5060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050604
		,name = ?T("6星穿甲手镯")
		,bid = 5060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050604
		,name = ?T("6星穿甲手镯")
		,bid = 5060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050504) ->   [	#gift_rand_data{
		id = 99050504
		,name = ?T("5星穿甲手镯")
		,bid = 5050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050504
		,name = ?T("5星穿甲手镯")
		,bid = 5050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050504
		,name = ?T("5星穿甲手镯")
		,bid = 5050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050404) ->   [	#gift_rand_data{
		id = 99050404
		,name = ?T("4星穿甲手镯")
		,bid = 5040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050404
		,name = ?T("4星穿甲手镯")
		,bid = 5040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050404
		,name = ?T("4星穿甲手镯")
		,bid = 5040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050304) ->   [	#gift_rand_data{
		id = 99050304
		,name = ?T("3星穿甲手镯")
		,bid = 5030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050304
		,name = ?T("3星穿甲手镯")
		,bid = 5030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050304
		,name = ?T("3星穿甲手镯")
		,bid = 5030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050204) ->   [	#gift_rand_data{
		id = 99050204
		,name = ?T("2星穿甲手镯")
		,bid = 5020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050204
		,name = ?T("2星穿甲手镯")
		,bid = 5020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050204
		,name = ?T("2星穿甲手镯")
		,bid = 5020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050104) ->   [	#gift_rand_data{
		id = 99050104
		,name = ?T("1星穿甲手镯")
		,bid = 5010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050104
		,name = ?T("1星穿甲手镯")
		,bid = 5010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050104
		,name = ?T("1星穿甲手镯")
		,bid = 5010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99051003) ->   [	#gift_rand_data{
		id = 99051003
		,name = ?T("10星穿甲戒指")
		,bid = 5100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051003
		,name = ?T("10星穿甲戒指")
		,bid = 5100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051003
		,name = ?T("10星穿甲戒指")
		,bid = 5100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050903) ->   [	#gift_rand_data{
		id = 99050903
		,name = ?T("9星穿甲戒指")
		,bid = 5090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050903
		,name = ?T("9星穿甲戒指")
		,bid = 5090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050903
		,name = ?T("9星穿甲戒指")
		,bid = 5090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050803) ->   [	#gift_rand_data{
		id = 99050803
		,name = ?T("8星穿甲戒指")
		,bid = 5080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050803
		,name = ?T("8星穿甲戒指")
		,bid = 5080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050803
		,name = ?T("8星穿甲戒指")
		,bid = 5080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050703) ->   [	#gift_rand_data{
		id = 99050703
		,name = ?T("7星穿甲戒指")
		,bid = 5070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050703
		,name = ?T("7星穿甲戒指")
		,bid = 5070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050703
		,name = ?T("7星穿甲戒指")
		,bid = 5070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050603) ->   [	#gift_rand_data{
		id = 99050603
		,name = ?T("6星穿甲戒指")
		,bid = 5060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050603
		,name = ?T("6星穿甲戒指")
		,bid = 5060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050603
		,name = ?T("6星穿甲戒指")
		,bid = 5060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050503) ->   [	#gift_rand_data{
		id = 99050503
		,name = ?T("5星穿甲戒指")
		,bid = 5050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050503
		,name = ?T("5星穿甲戒指")
		,bid = 5050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050503
		,name = ?T("5星穿甲戒指")
		,bid = 5050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050403) ->   [	#gift_rand_data{
		id = 99050403
		,name = ?T("4星穿甲戒指")
		,bid = 5040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050403
		,name = ?T("4星穿甲戒指")
		,bid = 5040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050403
		,name = ?T("4星穿甲戒指")
		,bid = 5040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050303) ->   [	#gift_rand_data{
		id = 99050303
		,name = ?T("3星穿甲戒指")
		,bid = 5030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050303
		,name = ?T("3星穿甲戒指")
		,bid = 5030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050303
		,name = ?T("3星穿甲戒指")
		,bid = 5030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050203) ->   [	#gift_rand_data{
		id = 99050203
		,name = ?T("2星穿甲戒指")
		,bid = 5020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050203
		,name = ?T("2星穿甲戒指")
		,bid = 5020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050203
		,name = ?T("2星穿甲戒指")
		,bid = 5020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050103) ->   [	#gift_rand_data{
		id = 99050103
		,name = ?T("1星穿甲戒指")
		,bid = 5010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050103
		,name = ?T("1星穿甲戒指")
		,bid = 5010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050103
		,name = ?T("1星穿甲戒指")
		,bid = 5010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99051002) ->   [	#gift_rand_data{
		id = 99051002
		,name = ?T("10星穿甲项链")
		,bid = 5100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051002
		,name = ?T("10星穿甲项链")
		,bid = 5100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051002
		,name = ?T("10星穿甲项链")
		,bid = 5100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050902) ->   [	#gift_rand_data{
		id = 99050902
		,name = ?T("9星穿甲项链")
		,bid = 5090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050902
		,name = ?T("9星穿甲项链")
		,bid = 5090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050902
		,name = ?T("9星穿甲项链")
		,bid = 5090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050802) ->   [	#gift_rand_data{
		id = 99050802
		,name = ?T("8星穿甲项链")
		,bid = 5080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050802
		,name = ?T("8星穿甲项链")
		,bid = 5080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050802
		,name = ?T("8星穿甲项链")
		,bid = 5080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050702) ->   [	#gift_rand_data{
		id = 99050702
		,name = ?T("7星穿甲项链")
		,bid = 5070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050702
		,name = ?T("7星穿甲项链")
		,bid = 5070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050702
		,name = ?T("7星穿甲项链")
		,bid = 5070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050602) ->   [	#gift_rand_data{
		id = 99050602
		,name = ?T("6星穿甲项链")
		,bid = 5060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050602
		,name = ?T("6星穿甲项链")
		,bid = 5060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050602
		,name = ?T("6星穿甲项链")
		,bid = 5060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050502) ->   [	#gift_rand_data{
		id = 99050502
		,name = ?T("5星穿甲项链")
		,bid = 5050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050502
		,name = ?T("5星穿甲项链")
		,bid = 5050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050502
		,name = ?T("5星穿甲项链")
		,bid = 5050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050402) ->   [	#gift_rand_data{
		id = 99050402
		,name = ?T("4星穿甲项链")
		,bid = 5040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050402
		,name = ?T("4星穿甲项链")
		,bid = 5040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050402
		,name = ?T("4星穿甲项链")
		,bid = 5040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050302) ->   [	#gift_rand_data{
		id = 99050302
		,name = ?T("3星穿甲项链")
		,bid = 5030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050302
		,name = ?T("3星穿甲项链")
		,bid = 5030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050302
		,name = ?T("3星穿甲项链")
		,bid = 5030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050202) ->   [	#gift_rand_data{
		id = 99050202
		,name = ?T("2星穿甲项链")
		,bid = 5020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050202
		,name = ?T("2星穿甲项链")
		,bid = 5020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050202
		,name = ?T("2星穿甲项链")
		,bid = 5020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050102) ->   [	#gift_rand_data{
		id = 99050102
		,name = ?T("1星穿甲项链")
		,bid = 5010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050102
		,name = ?T("1星穿甲项链")
		,bid = 5010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050102
		,name = ?T("1星穿甲项链")
		,bid = 5010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99051001) ->   [	#gift_rand_data{
		id = 99051001
		,name = ?T("10星穿甲耳环")
		,bid = 5100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051001
		,name = ?T("10星穿甲耳环")
		,bid = 5100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99051001
		,name = ?T("10星穿甲耳环")
		,bid = 5100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050901) ->   [	#gift_rand_data{
		id = 99050901
		,name = ?T("9星穿甲耳环")
		,bid = 5090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050901
		,name = ?T("9星穿甲耳环")
		,bid = 5090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050901
		,name = ?T("9星穿甲耳环")
		,bid = 5090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050801) ->   [	#gift_rand_data{
		id = 99050801
		,name = ?T("8星穿甲耳环")
		,bid = 5080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050801
		,name = ?T("8星穿甲耳环")
		,bid = 5080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050801
		,name = ?T("8星穿甲耳环")
		,bid = 5080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050701) ->   [	#gift_rand_data{
		id = 99050701
		,name = ?T("7星穿甲耳环")
		,bid = 5070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050701
		,name = ?T("7星穿甲耳环")
		,bid = 5070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050701
		,name = ?T("7星穿甲耳环")
		,bid = 5070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050601) ->   [	#gift_rand_data{
		id = 99050601
		,name = ?T("6星穿甲耳环")
		,bid = 5060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050601
		,name = ?T("6星穿甲耳环")
		,bid = 5060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050601
		,name = ?T("6星穿甲耳环")
		,bid = 5060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050501) ->   [	#gift_rand_data{
		id = 99050501
		,name = ?T("5星穿甲耳环")
		,bid = 5050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050501
		,name = ?T("5星穿甲耳环")
		,bid = 5050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050501
		,name = ?T("5星穿甲耳环")
		,bid = 5050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050401) ->   [	#gift_rand_data{
		id = 99050401
		,name = ?T("4星穿甲耳环")
		,bid = 5040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050401
		,name = ?T("4星穿甲耳环")
		,bid = 5040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050401
		,name = ?T("4星穿甲耳环")
		,bid = 5040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050301) ->   [	#gift_rand_data{
		id = 99050301
		,name = ?T("3星穿甲耳环")
		,bid = 5030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050301
		,name = ?T("3星穿甲耳环")
		,bid = 5030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050301
		,name = ?T("3星穿甲耳环")
		,bid = 5030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050201) ->   [	#gift_rand_data{
		id = 99050201
		,name = ?T("2星穿甲耳环")
		,bid = 5020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050201
		,name = ?T("2星穿甲耳环")
		,bid = 5020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050201
		,name = ?T("2星穿甲耳环")
		,bid = 5020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99050101) ->   [	#gift_rand_data{
		id = 99050101
		,name = ?T("1星穿甲耳环")
		,bid = 5010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050101
		,name = ?T("1星穿甲耳环")
		,bid = 5010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99050101
		,name = ?T("1星穿甲耳环")
		,bid = 5010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99041004) ->   [	#gift_rand_data{
		id = 99041004
		,name = ?T("10星灵咏手镯")
		,bid = 4100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041004
		,name = ?T("10星灵咏手镯")
		,bid = 4100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041004
		,name = ?T("10星灵咏手镯")
		,bid = 4100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040904) ->   [	#gift_rand_data{
		id = 99040904
		,name = ?T("9星灵咏手镯")
		,bid = 4090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040904
		,name = ?T("9星灵咏手镯")
		,bid = 4090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040904
		,name = ?T("9星灵咏手镯")
		,bid = 4090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040804) ->   [	#gift_rand_data{
		id = 99040804
		,name = ?T("8星灵咏手镯")
		,bid = 4080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040804
		,name = ?T("8星灵咏手镯")
		,bid = 4080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040804
		,name = ?T("8星灵咏手镯")
		,bid = 4080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040704) ->   [	#gift_rand_data{
		id = 99040704
		,name = ?T("7星灵咏手镯")
		,bid = 4070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040704
		,name = ?T("7星灵咏手镯")
		,bid = 4070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040704
		,name = ?T("7星灵咏手镯")
		,bid = 4070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040604) ->   [	#gift_rand_data{
		id = 99040604
		,name = ?T("6星灵咏手镯")
		,bid = 4060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040604
		,name = ?T("6星灵咏手镯")
		,bid = 4060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040604
		,name = ?T("6星灵咏手镯")
		,bid = 4060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040504) ->   [	#gift_rand_data{
		id = 99040504
		,name = ?T("5星灵咏手镯")
		,bid = 4050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040504
		,name = ?T("5星灵咏手镯")
		,bid = 4050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040504
		,name = ?T("5星灵咏手镯")
		,bid = 4050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040404) ->   [	#gift_rand_data{
		id = 99040404
		,name = ?T("4星灵咏手镯")
		,bid = 4040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040404
		,name = ?T("4星灵咏手镯")
		,bid = 4040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040404
		,name = ?T("4星灵咏手镯")
		,bid = 4040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040304) ->   [	#gift_rand_data{
		id = 99040304
		,name = ?T("3星灵咏手镯")
		,bid = 4030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040304
		,name = ?T("3星灵咏手镯")
		,bid = 4030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040304
		,name = ?T("3星灵咏手镯")
		,bid = 4030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040204) ->   [	#gift_rand_data{
		id = 99040204
		,name = ?T("2星灵咏手镯")
		,bid = 4020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040204
		,name = ?T("2星灵咏手镯")
		,bid = 4020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040204
		,name = ?T("2星灵咏手镯")
		,bid = 4020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040104) ->   [	#gift_rand_data{
		id = 99040104
		,name = ?T("1星灵咏手镯")
		,bid = 4010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040104
		,name = ?T("1星灵咏手镯")
		,bid = 4010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040104
		,name = ?T("1星灵咏手镯")
		,bid = 4010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99041003) ->   [	#gift_rand_data{
		id = 99041003
		,name = ?T("10星灵咏戒指")
		,bid = 4100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041003
		,name = ?T("10星灵咏戒指")
		,bid = 4100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041003
		,name = ?T("10星灵咏戒指")
		,bid = 4100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040903) ->   [	#gift_rand_data{
		id = 99040903
		,name = ?T("9星灵咏戒指")
		,bid = 4090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040903
		,name = ?T("9星灵咏戒指")
		,bid = 4090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040903
		,name = ?T("9星灵咏戒指")
		,bid = 4090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040803) ->   [	#gift_rand_data{
		id = 99040803
		,name = ?T("8星灵咏戒指")
		,bid = 4080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040803
		,name = ?T("8星灵咏戒指")
		,bid = 4080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040803
		,name = ?T("8星灵咏戒指")
		,bid = 4080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040703) ->   [	#gift_rand_data{
		id = 99040703
		,name = ?T("7星灵咏戒指")
		,bid = 4070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040703
		,name = ?T("7星灵咏戒指")
		,bid = 4070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040703
		,name = ?T("7星灵咏戒指")
		,bid = 4070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040603) ->   [	#gift_rand_data{
		id = 99040603
		,name = ?T("6星灵咏戒指")
		,bid = 4060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040603
		,name = ?T("6星灵咏戒指")
		,bid = 4060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040603
		,name = ?T("6星灵咏戒指")
		,bid = 4060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040503) ->   [	#gift_rand_data{
		id = 99040503
		,name = ?T("5星灵咏戒指")
		,bid = 4050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040503
		,name = ?T("5星灵咏戒指")
		,bid = 4050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040503
		,name = ?T("5星灵咏戒指")
		,bid = 4050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040403) ->   [	#gift_rand_data{
		id = 99040403
		,name = ?T("4星灵咏戒指")
		,bid = 4040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040403
		,name = ?T("4星灵咏戒指")
		,bid = 4040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040403
		,name = ?T("4星灵咏戒指")
		,bid = 4040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040303) ->   [	#gift_rand_data{
		id = 99040303
		,name = ?T("3星灵咏戒指")
		,bid = 4030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040303
		,name = ?T("3星灵咏戒指")
		,bid = 4030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040303
		,name = ?T("3星灵咏戒指")
		,bid = 4030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040203) ->   [	#gift_rand_data{
		id = 99040203
		,name = ?T("2星灵咏戒指")
		,bid = 4020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040203
		,name = ?T("2星灵咏戒指")
		,bid = 4020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040203
		,name = ?T("2星灵咏戒指")
		,bid = 4020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040103) ->   [	#gift_rand_data{
		id = 99040103
		,name = ?T("1星灵咏戒指")
		,bid = 4010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040103
		,name = ?T("1星灵咏戒指")
		,bid = 4010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040103
		,name = ?T("1星灵咏戒指")
		,bid = 4010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99041002) ->   [	#gift_rand_data{
		id = 99041002
		,name = ?T("10星灵咏项链")
		,bid = 4100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041002
		,name = ?T("10星灵咏项链")
		,bid = 4100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041002
		,name = ?T("10星灵咏项链")
		,bid = 4100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040902) ->   [	#gift_rand_data{
		id = 99040902
		,name = ?T("9星灵咏项链")
		,bid = 4090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040902
		,name = ?T("9星灵咏项链")
		,bid = 4090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040902
		,name = ?T("9星灵咏项链")
		,bid = 4090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040802) ->   [	#gift_rand_data{
		id = 99040802
		,name = ?T("8星灵咏项链")
		,bid = 4080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040802
		,name = ?T("8星灵咏项链")
		,bid = 4080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040802
		,name = ?T("8星灵咏项链")
		,bid = 4080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040702) ->   [	#gift_rand_data{
		id = 99040702
		,name = ?T("7星灵咏项链")
		,bid = 4070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040702
		,name = ?T("7星灵咏项链")
		,bid = 4070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040702
		,name = ?T("7星灵咏项链")
		,bid = 4070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040602) ->   [	#gift_rand_data{
		id = 99040602
		,name = ?T("6星灵咏项链")
		,bid = 4060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040602
		,name = ?T("6星灵咏项链")
		,bid = 4060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040602
		,name = ?T("6星灵咏项链")
		,bid = 4060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040502) ->   [	#gift_rand_data{
		id = 99040502
		,name = ?T("5星灵咏项链")
		,bid = 4050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040502
		,name = ?T("5星灵咏项链")
		,bid = 4050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040502
		,name = ?T("5星灵咏项链")
		,bid = 4050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040402) ->   [	#gift_rand_data{
		id = 99040402
		,name = ?T("4星灵咏项链")
		,bid = 4040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040402
		,name = ?T("4星灵咏项链")
		,bid = 4040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040402
		,name = ?T("4星灵咏项链")
		,bid = 4040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040302) ->   [	#gift_rand_data{
		id = 99040302
		,name = ?T("3星灵咏项链")
		,bid = 4030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040302
		,name = ?T("3星灵咏项链")
		,bid = 4030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040302
		,name = ?T("3星灵咏项链")
		,bid = 4030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040202) ->   [	#gift_rand_data{
		id = 99040202
		,name = ?T("2星灵咏项链")
		,bid = 4020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040202
		,name = ?T("2星灵咏项链")
		,bid = 4020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040202
		,name = ?T("2星灵咏项链")
		,bid = 4020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040102) ->   [	#gift_rand_data{
		id = 99040102
		,name = ?T("1星灵咏项链")
		,bid = 4010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040102
		,name = ?T("1星灵咏项链")
		,bid = 4010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040102
		,name = ?T("1星灵咏项链")
		,bid = 4010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99041001) ->   [	#gift_rand_data{
		id = 99041001
		,name = ?T("10星灵咏耳环")
		,bid = 4100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041001
		,name = ?T("10星灵咏耳环")
		,bid = 4100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99041001
		,name = ?T("10星灵咏耳环")
		,bid = 4100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040901) ->   [	#gift_rand_data{
		id = 99040901
		,name = ?T("9星灵咏耳环")
		,bid = 4090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040901
		,name = ?T("9星灵咏耳环")
		,bid = 4090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040901
		,name = ?T("9星灵咏耳环")
		,bid = 4090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040801) ->   [	#gift_rand_data{
		id = 99040801
		,name = ?T("8星灵咏耳环")
		,bid = 4080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040801
		,name = ?T("8星灵咏耳环")
		,bid = 4080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040801
		,name = ?T("8星灵咏耳环")
		,bid = 4080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040701) ->   [	#gift_rand_data{
		id = 99040701
		,name = ?T("7星灵咏耳环")
		,bid = 4070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040701
		,name = ?T("7星灵咏耳环")
		,bid = 4070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040701
		,name = ?T("7星灵咏耳环")
		,bid = 4070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040601) ->   [	#gift_rand_data{
		id = 99040601
		,name = ?T("6星灵咏耳环")
		,bid = 4060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040601
		,name = ?T("6星灵咏耳环")
		,bid = 4060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040601
		,name = ?T("6星灵咏耳环")
		,bid = 4060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040501) ->   [	#gift_rand_data{
		id = 99040501
		,name = ?T("5星灵咏耳环")
		,bid = 4050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040501
		,name = ?T("5星灵咏耳环")
		,bid = 4050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040501
		,name = ?T("5星灵咏耳环")
		,bid = 4050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040401) ->   [	#gift_rand_data{
		id = 99040401
		,name = ?T("4星灵咏耳环")
		,bid = 4040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040401
		,name = ?T("4星灵咏耳环")
		,bid = 4040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040401
		,name = ?T("4星灵咏耳环")
		,bid = 4040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040301) ->   [	#gift_rand_data{
		id = 99040301
		,name = ?T("3星灵咏耳环")
		,bid = 4030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040301
		,name = ?T("3星灵咏耳环")
		,bid = 4030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040301
		,name = ?T("3星灵咏耳环")
		,bid = 4030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040201) ->   [	#gift_rand_data{
		id = 99040201
		,name = ?T("2星灵咏耳环")
		,bid = 4020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040201
		,name = ?T("2星灵咏耳环")
		,bid = 4020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040201
		,name = ?T("2星灵咏耳环")
		,bid = 4020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99040101) ->   [	#gift_rand_data{
		id = 99040101
		,name = ?T("1星灵咏耳环")
		,bid = 4010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040101
		,name = ?T("1星灵咏耳环")
		,bid = 4010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99040101
		,name = ?T("1星灵咏耳环")
		,bid = 4010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99031004) ->   [	#gift_rand_data{
		id = 99031004
		,name = ?T("10星斗志手镯")
		,bid = 3100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031004
		,name = ?T("10星斗志手镯")
		,bid = 3100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031004
		,name = ?T("10星斗志手镯")
		,bid = 3100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030904) ->   [	#gift_rand_data{
		id = 99030904
		,name = ?T("9星斗志手镯")
		,bid = 3090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030904
		,name = ?T("9星斗志手镯")
		,bid = 3090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030904
		,name = ?T("9星斗志手镯")
		,bid = 3090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030804) ->   [	#gift_rand_data{
		id = 99030804
		,name = ?T("8星斗志手镯")
		,bid = 3080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030804
		,name = ?T("8星斗志手镯")
		,bid = 3080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030804
		,name = ?T("8星斗志手镯")
		,bid = 3080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030704) ->   [	#gift_rand_data{
		id = 99030704
		,name = ?T("7星斗志手镯")
		,bid = 3070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030704
		,name = ?T("7星斗志手镯")
		,bid = 3070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030704
		,name = ?T("7星斗志手镯")
		,bid = 3070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030604) ->   [	#gift_rand_data{
		id = 99030604
		,name = ?T("6星斗志手镯")
		,bid = 3060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030604
		,name = ?T("6星斗志手镯")
		,bid = 3060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030604
		,name = ?T("6星斗志手镯")
		,bid = 3060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030504) ->   [	#gift_rand_data{
		id = 99030504
		,name = ?T("5星斗志手镯")
		,bid = 3050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030504
		,name = ?T("5星斗志手镯")
		,bid = 3050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030504
		,name = ?T("5星斗志手镯")
		,bid = 3050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030404) ->   [	#gift_rand_data{
		id = 99030404
		,name = ?T("4星斗志手镯")
		,bid = 3040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030404
		,name = ?T("4星斗志手镯")
		,bid = 3040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030404
		,name = ?T("4星斗志手镯")
		,bid = 3040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030304) ->   [	#gift_rand_data{
		id = 99030304
		,name = ?T("3星斗志手镯")
		,bid = 3030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030304
		,name = ?T("3星斗志手镯")
		,bid = 3030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030304
		,name = ?T("3星斗志手镯")
		,bid = 3030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030204) ->   [	#gift_rand_data{
		id = 99030204
		,name = ?T("2星斗志手镯")
		,bid = 3020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030204
		,name = ?T("2星斗志手镯")
		,bid = 3020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030204
		,name = ?T("2星斗志手镯")
		,bid = 3020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030104) ->   [	#gift_rand_data{
		id = 99030104
		,name = ?T("1星斗志手镯")
		,bid = 3010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030104
		,name = ?T("1星斗志手镯")
		,bid = 3010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030104
		,name = ?T("1星斗志手镯")
		,bid = 3010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99031003) ->   [	#gift_rand_data{
		id = 99031003
		,name = ?T("10星斗志戒指")
		,bid = 3100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031003
		,name = ?T("10星斗志戒指")
		,bid = 3100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031003
		,name = ?T("10星斗志戒指")
		,bid = 3100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030903) ->   [	#gift_rand_data{
		id = 99030903
		,name = ?T("9星斗志戒指")
		,bid = 3090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030903
		,name = ?T("9星斗志戒指")
		,bid = 3090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030903
		,name = ?T("9星斗志戒指")
		,bid = 3090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030803) ->   [	#gift_rand_data{
		id = 99030803
		,name = ?T("8星斗志戒指")
		,bid = 3080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030803
		,name = ?T("8星斗志戒指")
		,bid = 3080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030803
		,name = ?T("8星斗志戒指")
		,bid = 3080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030703) ->   [	#gift_rand_data{
		id = 99030703
		,name = ?T("7星斗志戒指")
		,bid = 3070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030703
		,name = ?T("7星斗志戒指")
		,bid = 3070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030703
		,name = ?T("7星斗志戒指")
		,bid = 3070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030603) ->   [	#gift_rand_data{
		id = 99030603
		,name = ?T("6星斗志戒指")
		,bid = 3060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030603
		,name = ?T("6星斗志戒指")
		,bid = 3060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030603
		,name = ?T("6星斗志戒指")
		,bid = 3060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030503) ->   [	#gift_rand_data{
		id = 99030503
		,name = ?T("5星斗志戒指")
		,bid = 3050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030503
		,name = ?T("5星斗志戒指")
		,bid = 3050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030503
		,name = ?T("5星斗志戒指")
		,bid = 3050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030403) ->   [	#gift_rand_data{
		id = 99030403
		,name = ?T("4星斗志戒指")
		,bid = 3040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030403
		,name = ?T("4星斗志戒指")
		,bid = 3040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030403
		,name = ?T("4星斗志戒指")
		,bid = 3040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030303) ->   [	#gift_rand_data{
		id = 99030303
		,name = ?T("3星斗志戒指")
		,bid = 3030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030303
		,name = ?T("3星斗志戒指")
		,bid = 3030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030303
		,name = ?T("3星斗志戒指")
		,bid = 3030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030203) ->   [	#gift_rand_data{
		id = 99030203
		,name = ?T("2星斗志戒指")
		,bid = 3020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030203
		,name = ?T("2星斗志戒指")
		,bid = 3020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030203
		,name = ?T("2星斗志戒指")
		,bid = 3020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030103) ->   [	#gift_rand_data{
		id = 99030103
		,name = ?T("1星斗志戒指")
		,bid = 3010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030103
		,name = ?T("1星斗志戒指")
		,bid = 3010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030103
		,name = ?T("1星斗志戒指")
		,bid = 3010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99031002) ->   [	#gift_rand_data{
		id = 99031002
		,name = ?T("10星斗志项链")
		,bid = 3100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031002
		,name = ?T("10星斗志项链")
		,bid = 3100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031002
		,name = ?T("10星斗志项链")
		,bid = 3100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030902) ->   [	#gift_rand_data{
		id = 99030902
		,name = ?T("9星斗志项链")
		,bid = 3090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030902
		,name = ?T("9星斗志项链")
		,bid = 3090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030902
		,name = ?T("9星斗志项链")
		,bid = 3090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030802) ->   [	#gift_rand_data{
		id = 99030802
		,name = ?T("8星斗志项链")
		,bid = 3080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030802
		,name = ?T("8星斗志项链")
		,bid = 3080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030802
		,name = ?T("8星斗志项链")
		,bid = 3080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030702) ->   [	#gift_rand_data{
		id = 99030702
		,name = ?T("7星斗志项链")
		,bid = 3070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030702
		,name = ?T("7星斗志项链")
		,bid = 3070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030702
		,name = ?T("7星斗志项链")
		,bid = 3070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030602) ->   [	#gift_rand_data{
		id = 99030602
		,name = ?T("6星斗志项链")
		,bid = 3060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030602
		,name = ?T("6星斗志项链")
		,bid = 3060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030602
		,name = ?T("6星斗志项链")
		,bid = 3060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030502) ->   [	#gift_rand_data{
		id = 99030502
		,name = ?T("5星斗志项链")
		,bid = 3050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030502
		,name = ?T("5星斗志项链")
		,bid = 3050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030502
		,name = ?T("5星斗志项链")
		,bid = 3050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030402) ->   [	#gift_rand_data{
		id = 99030402
		,name = ?T("4星斗志项链")
		,bid = 3040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030402
		,name = ?T("4星斗志项链")
		,bid = 3040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030402
		,name = ?T("4星斗志项链")
		,bid = 3040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030302) ->   [	#gift_rand_data{
		id = 99030302
		,name = ?T("3星斗志项链")
		,bid = 3030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030302
		,name = ?T("3星斗志项链")
		,bid = 3030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030302
		,name = ?T("3星斗志项链")
		,bid = 3030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030202) ->   [	#gift_rand_data{
		id = 99030202
		,name = ?T("2星斗志项链")
		,bid = 3020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030202
		,name = ?T("2星斗志项链")
		,bid = 3020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030202
		,name = ?T("2星斗志项链")
		,bid = 3020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030102) ->   [	#gift_rand_data{
		id = 99030102
		,name = ?T("1星斗志项链")
		,bid = 3010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030102
		,name = ?T("1星斗志项链")
		,bid = 3010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030102
		,name = ?T("1星斗志项链")
		,bid = 3010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99031001) ->   [	#gift_rand_data{
		id = 99031001
		,name = ?T("10星斗志耳环")
		,bid = 3100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031001
		,name = ?T("10星斗志耳环")
		,bid = 3100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99031001
		,name = ?T("10星斗志耳环")
		,bid = 3100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030901) ->   [	#gift_rand_data{
		id = 99030901
		,name = ?T("9星斗志耳环")
		,bid = 3090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030901
		,name = ?T("9星斗志耳环")
		,bid = 3090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030901
		,name = ?T("9星斗志耳环")
		,bid = 3090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030801) ->   [	#gift_rand_data{
		id = 99030801
		,name = ?T("8星斗志耳环")
		,bid = 3080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030801
		,name = ?T("8星斗志耳环")
		,bid = 3080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030801
		,name = ?T("8星斗志耳环")
		,bid = 3080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030701) ->   [	#gift_rand_data{
		id = 99030701
		,name = ?T("7星斗志耳环")
		,bid = 3070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030701
		,name = ?T("7星斗志耳环")
		,bid = 3070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030701
		,name = ?T("7星斗志耳环")
		,bid = 3070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030601) ->   [	#gift_rand_data{
		id = 99030601
		,name = ?T("6星斗志耳环")
		,bid = 3060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030601
		,name = ?T("6星斗志耳环")
		,bid = 3060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030601
		,name = ?T("6星斗志耳环")
		,bid = 3060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030501) ->   [	#gift_rand_data{
		id = 99030501
		,name = ?T("5星斗志耳环")
		,bid = 3050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030501
		,name = ?T("5星斗志耳环")
		,bid = 3050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030501
		,name = ?T("5星斗志耳环")
		,bid = 3050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030401) ->   [	#gift_rand_data{
		id = 99030401
		,name = ?T("4星斗志耳环")
		,bid = 3040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030401
		,name = ?T("4星斗志耳环")
		,bid = 3040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030401
		,name = ?T("4星斗志耳环")
		,bid = 3040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030301) ->   [	#gift_rand_data{
		id = 99030301
		,name = ?T("3星斗志耳环")
		,bid = 3030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030301
		,name = ?T("3星斗志耳环")
		,bid = 3030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030301
		,name = ?T("3星斗志耳环")
		,bid = 3030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030201) ->   [	#gift_rand_data{
		id = 99030201
		,name = ?T("2星斗志耳环")
		,bid = 3020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030201
		,name = ?T("2星斗志耳环")
		,bid = 3020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030201
		,name = ?T("2星斗志耳环")
		,bid = 3020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99030101) ->   [	#gift_rand_data{
		id = 99030101
		,name = ?T("1星斗志耳环")
		,bid = 3010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030101
		,name = ?T("1星斗志耳环")
		,bid = 3010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99030101
		,name = ?T("1星斗志耳环")
		,bid = 3010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99021004) ->   [	#gift_rand_data{
		id = 99021004
		,name = ?T("10星狂怒手镯")
		,bid = 2100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021004
		,name = ?T("10星狂怒手镯")
		,bid = 2100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021004
		,name = ?T("10星狂怒手镯")
		,bid = 2100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020904) ->   [	#gift_rand_data{
		id = 99020904
		,name = ?T("9星狂怒手镯")
		,bid = 2090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020904
		,name = ?T("9星狂怒手镯")
		,bid = 2090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020904
		,name = ?T("9星狂怒手镯")
		,bid = 2090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020804) ->   [	#gift_rand_data{
		id = 99020804
		,name = ?T("8星狂怒手镯")
		,bid = 2080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020804
		,name = ?T("8星狂怒手镯")
		,bid = 2080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020804
		,name = ?T("8星狂怒手镯")
		,bid = 2080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020704) ->   [	#gift_rand_data{
		id = 99020704
		,name = ?T("7星狂怒手镯")
		,bid = 2070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020704
		,name = ?T("7星狂怒手镯")
		,bid = 2070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020704
		,name = ?T("7星狂怒手镯")
		,bid = 2070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020604) ->   [	#gift_rand_data{
		id = 99020604
		,name = ?T("6星狂怒手镯")
		,bid = 2060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020604
		,name = ?T("6星狂怒手镯")
		,bid = 2060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020604
		,name = ?T("6星狂怒手镯")
		,bid = 2060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020504) ->   [	#gift_rand_data{
		id = 99020504
		,name = ?T("5星狂怒手镯")
		,bid = 2050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020504
		,name = ?T("5星狂怒手镯")
		,bid = 2050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020504
		,name = ?T("5星狂怒手镯")
		,bid = 2050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020404) ->   [	#gift_rand_data{
		id = 99020404
		,name = ?T("4星狂怒手镯")
		,bid = 2040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020404
		,name = ?T("4星狂怒手镯")
		,bid = 2040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020404
		,name = ?T("4星狂怒手镯")
		,bid = 2040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020304) ->   [	#gift_rand_data{
		id = 99020304
		,name = ?T("3星狂怒手镯")
		,bid = 2030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020304
		,name = ?T("3星狂怒手镯")
		,bid = 2030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020304
		,name = ?T("3星狂怒手镯")
		,bid = 2030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020204) ->   [	#gift_rand_data{
		id = 99020204
		,name = ?T("2星狂怒手镯")
		,bid = 2020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020204
		,name = ?T("2星狂怒手镯")
		,bid = 2020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020204
		,name = ?T("2星狂怒手镯")
		,bid = 2020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020104) ->   [	#gift_rand_data{
		id = 99020104
		,name = ?T("1星狂怒手镯")
		,bid = 2010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020104
		,name = ?T("1星狂怒手镯")
		,bid = 2010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020104
		,name = ?T("1星狂怒手镯")
		,bid = 2010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99021003) ->   [	#gift_rand_data{
		id = 99021003
		,name = ?T("10星狂怒戒指")
		,bid = 2100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021003
		,name = ?T("10星狂怒戒指")
		,bid = 2100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021003
		,name = ?T("10星狂怒戒指")
		,bid = 2100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020903) ->   [	#gift_rand_data{
		id = 99020903
		,name = ?T("9星狂怒戒指")
		,bid = 2090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020903
		,name = ?T("9星狂怒戒指")
		,bid = 2090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020903
		,name = ?T("9星狂怒戒指")
		,bid = 2090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020803) ->   [	#gift_rand_data{
		id = 99020803
		,name = ?T("8星狂怒戒指")
		,bid = 2080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020803
		,name = ?T("8星狂怒戒指")
		,bid = 2080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020803
		,name = ?T("8星狂怒戒指")
		,bid = 2080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020703) ->   [	#gift_rand_data{
		id = 99020703
		,name = ?T("7星狂怒戒指")
		,bid = 2070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020703
		,name = ?T("7星狂怒戒指")
		,bid = 2070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020703
		,name = ?T("7星狂怒戒指")
		,bid = 2070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020603) ->   [	#gift_rand_data{
		id = 99020603
		,name = ?T("6星狂怒戒指")
		,bid = 2060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020603
		,name = ?T("6星狂怒戒指")
		,bid = 2060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020603
		,name = ?T("6星狂怒戒指")
		,bid = 2060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020503) ->   [	#gift_rand_data{
		id = 99020503
		,name = ?T("5星狂怒戒指")
		,bid = 2050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020503
		,name = ?T("5星狂怒戒指")
		,bid = 2050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020503
		,name = ?T("5星狂怒戒指")
		,bid = 2050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020403) ->   [	#gift_rand_data{
		id = 99020403
		,name = ?T("4星狂怒戒指")
		,bid = 2040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020403
		,name = ?T("4星狂怒戒指")
		,bid = 2040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020403
		,name = ?T("4星狂怒戒指")
		,bid = 2040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020303) ->   [	#gift_rand_data{
		id = 99020303
		,name = ?T("3星狂怒戒指")
		,bid = 2030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020303
		,name = ?T("3星狂怒戒指")
		,bid = 2030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020303
		,name = ?T("3星狂怒戒指")
		,bid = 2030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020203) ->   [	#gift_rand_data{
		id = 99020203
		,name = ?T("2星狂怒戒指")
		,bid = 2020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020203
		,name = ?T("2星狂怒戒指")
		,bid = 2020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020203
		,name = ?T("2星狂怒戒指")
		,bid = 2020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020103) ->   [	#gift_rand_data{
		id = 99020103
		,name = ?T("1星狂怒戒指")
		,bid = 2010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020103
		,name = ?T("1星狂怒戒指")
		,bid = 2010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020103
		,name = ?T("1星狂怒戒指")
		,bid = 2010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99021002) ->   [	#gift_rand_data{
		id = 99021002
		,name = ?T("10星狂怒项链")
		,bid = 2100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021002
		,name = ?T("10星狂怒项链")
		,bid = 2100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021002
		,name = ?T("10星狂怒项链")
		,bid = 2100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020902) ->   [	#gift_rand_data{
		id = 99020902
		,name = ?T("9星狂怒项链")
		,bid = 2090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020902
		,name = ?T("9星狂怒项链")
		,bid = 2090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020902
		,name = ?T("9星狂怒项链")
		,bid = 2090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020802) ->   [	#gift_rand_data{
		id = 99020802
		,name = ?T("8星狂怒项链")
		,bid = 2080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020802
		,name = ?T("8星狂怒项链")
		,bid = 2080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020802
		,name = ?T("8星狂怒项链")
		,bid = 2080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020702) ->   [	#gift_rand_data{
		id = 99020702
		,name = ?T("7星狂怒项链")
		,bid = 2070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020702
		,name = ?T("7星狂怒项链")
		,bid = 2070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020702
		,name = ?T("7星狂怒项链")
		,bid = 2070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020602) ->   [	#gift_rand_data{
		id = 99020602
		,name = ?T("6星狂怒项链")
		,bid = 2060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020602
		,name = ?T("6星狂怒项链")
		,bid = 2060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020602
		,name = ?T("6星狂怒项链")
		,bid = 2060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020502) ->   [	#gift_rand_data{
		id = 99020502
		,name = ?T("5星狂怒项链")
		,bid = 2050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020502
		,name = ?T("5星狂怒项链")
		,bid = 2050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020502
		,name = ?T("5星狂怒项链")
		,bid = 2050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020402) ->   [	#gift_rand_data{
		id = 99020402
		,name = ?T("4星狂怒项链")
		,bid = 2040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020402
		,name = ?T("4星狂怒项链")
		,bid = 2040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020402
		,name = ?T("4星狂怒项链")
		,bid = 2040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020302) ->   [	#gift_rand_data{
		id = 99020302
		,name = ?T("3星狂怒项链")
		,bid = 2030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020302
		,name = ?T("3星狂怒项链")
		,bid = 2030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020302
		,name = ?T("3星狂怒项链")
		,bid = 2030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020202) ->   [	#gift_rand_data{
		id = 99020202
		,name = ?T("2星狂怒项链")
		,bid = 2020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020202
		,name = ?T("2星狂怒项链")
		,bid = 2020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020202
		,name = ?T("2星狂怒项链")
		,bid = 2020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020102) ->   [	#gift_rand_data{
		id = 99020102
		,name = ?T("1星狂怒项链")
		,bid = 2010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020102
		,name = ?T("1星狂怒项链")
		,bid = 2010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020102
		,name = ?T("1星狂怒项链")
		,bid = 2010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99021001) ->   [	#gift_rand_data{
		id = 99021001
		,name = ?T("10星狂怒耳环")
		,bid = 2100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021001
		,name = ?T("10星狂怒耳环")
		,bid = 2100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99021001
		,name = ?T("10星狂怒耳环")
		,bid = 2100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020901) ->   [	#gift_rand_data{
		id = 99020901
		,name = ?T("9星狂怒耳环")
		,bid = 2090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020901
		,name = ?T("9星狂怒耳环")
		,bid = 2090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020901
		,name = ?T("9星狂怒耳环")
		,bid = 2090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020801) ->   [	#gift_rand_data{
		id = 99020801
		,name = ?T("8星狂怒耳环")
		,bid = 2080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020801
		,name = ?T("8星狂怒耳环")
		,bid = 2080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020801
		,name = ?T("8星狂怒耳环")
		,bid = 2080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020701) ->   [	#gift_rand_data{
		id = 99020701
		,name = ?T("7星狂怒耳环")
		,bid = 2070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020701
		,name = ?T("7星狂怒耳环")
		,bid = 2070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020701
		,name = ?T("7星狂怒耳环")
		,bid = 2070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020601) ->   [	#gift_rand_data{
		id = 99020601
		,name = ?T("6星狂怒耳环")
		,bid = 2060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020601
		,name = ?T("6星狂怒耳环")
		,bid = 2060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020601
		,name = ?T("6星狂怒耳环")
		,bid = 2060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020501) ->   [	#gift_rand_data{
		id = 99020501
		,name = ?T("5星狂怒耳环")
		,bid = 2050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020501
		,name = ?T("5星狂怒耳环")
		,bid = 2050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020501
		,name = ?T("5星狂怒耳环")
		,bid = 2050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020401) ->   [	#gift_rand_data{
		id = 99020401
		,name = ?T("4星狂怒耳环")
		,bid = 2040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020401
		,name = ?T("4星狂怒耳环")
		,bid = 2040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020401
		,name = ?T("4星狂怒耳环")
		,bid = 2040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020301) ->   [	#gift_rand_data{
		id = 99020301
		,name = ?T("3星狂怒耳环")
		,bid = 2030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020301
		,name = ?T("3星狂怒耳环")
		,bid = 2030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020301
		,name = ?T("3星狂怒耳环")
		,bid = 2030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020201) ->   [	#gift_rand_data{
		id = 99020201
		,name = ?T("2星狂怒耳环")
		,bid = 2020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020201
		,name = ?T("2星狂怒耳环")
		,bid = 2020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020201
		,name = ?T("2星狂怒耳环")
		,bid = 2020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99020101) ->   [	#gift_rand_data{
		id = 99020101
		,name = ?T("1星狂怒耳环")
		,bid = 2010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020101
		,name = ?T("1星狂怒耳环")
		,bid = 2010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99020101
		,name = ?T("1星狂怒耳环")
		,bid = 2010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99011004) ->   [	#gift_rand_data{
		id = 99011004
		,name = ?T("10星勇气手镯")
		,bid = 1100004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011004
		,name = ?T("10星勇气手镯")
		,bid = 1100104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011004
		,name = ?T("10星勇气手镯")
		,bid = 1100204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010904) ->   [	#gift_rand_data{
		id = 99010904
		,name = ?T("9星勇气手镯")
		,bid = 1090004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010904
		,name = ?T("9星勇气手镯")
		,bid = 1090104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010904
		,name = ?T("9星勇气手镯")
		,bid = 1090204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010804) ->   [	#gift_rand_data{
		id = 99010804
		,name = ?T("8星勇气手镯")
		,bid = 1080004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010804
		,name = ?T("8星勇气手镯")
		,bid = 1080104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010804
		,name = ?T("8星勇气手镯")
		,bid = 1080204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010704) ->   [	#gift_rand_data{
		id = 99010704
		,name = ?T("7星勇气手镯")
		,bid = 1070004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010704
		,name = ?T("7星勇气手镯")
		,bid = 1070104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010704
		,name = ?T("7星勇气手镯")
		,bid = 1070204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010604) ->   [	#gift_rand_data{
		id = 99010604
		,name = ?T("6星勇气手镯")
		,bid = 1060004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010604
		,name = ?T("6星勇气手镯")
		,bid = 1060104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010604
		,name = ?T("6星勇气手镯")
		,bid = 1060204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010504) ->   [	#gift_rand_data{
		id = 99010504
		,name = ?T("5星勇气手镯")
		,bid = 1050004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010504
		,name = ?T("5星勇气手镯")
		,bid = 1050104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010504
		,name = ?T("5星勇气手镯")
		,bid = 1050204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010404) ->   [	#gift_rand_data{
		id = 99010404
		,name = ?T("4星勇气手镯")
		,bid = 1040004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010404
		,name = ?T("4星勇气手镯")
		,bid = 1040104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010404
		,name = ?T("4星勇气手镯")
		,bid = 1040204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010304) ->   [	#gift_rand_data{
		id = 99010304
		,name = ?T("3星勇气手镯")
		,bid = 1030004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010304
		,name = ?T("3星勇气手镯")
		,bid = 1030104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010304
		,name = ?T("3星勇气手镯")
		,bid = 1030204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010204) ->   [	#gift_rand_data{
		id = 99010204
		,name = ?T("2星勇气手镯")
		,bid = 1020004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010204
		,name = ?T("2星勇气手镯")
		,bid = 1020104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010204
		,name = ?T("2星勇气手镯")
		,bid = 1020204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010104) ->   [	#gift_rand_data{
		id = 99010104
		,name = ?T("1星勇气手镯")
		,bid = 1010004
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010104
		,name = ?T("1星勇气手镯")
		,bid = 1010104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010104
		,name = ?T("1星勇气手镯")
		,bid = 1010204
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99011003) ->   [	#gift_rand_data{
		id = 99011003
		,name = ?T("10星勇气戒指")
		,bid = 1100003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011003
		,name = ?T("10星勇气戒指")
		,bid = 1100103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011003
		,name = ?T("10星勇气戒指")
		,bid = 1100203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010903) ->   [	#gift_rand_data{
		id = 99010903
		,name = ?T("9星勇气戒指")
		,bid = 1090003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010903
		,name = ?T("9星勇气戒指")
		,bid = 1090103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010903
		,name = ?T("9星勇气戒指")
		,bid = 1090203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010803) ->   [	#gift_rand_data{
		id = 99010803
		,name = ?T("8星勇气戒指")
		,bid = 1080003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010803
		,name = ?T("8星勇气戒指")
		,bid = 1080103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010803
		,name = ?T("8星勇气戒指")
		,bid = 1080203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010703) ->   [	#gift_rand_data{
		id = 99010703
		,name = ?T("7星勇气戒指")
		,bid = 1070003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010703
		,name = ?T("7星勇气戒指")
		,bid = 1070103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010703
		,name = ?T("7星勇气戒指")
		,bid = 1070203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010603) ->   [	#gift_rand_data{
		id = 99010603
		,name = ?T("6星勇气戒指")
		,bid = 1060003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010603
		,name = ?T("6星勇气戒指")
		,bid = 1060103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010603
		,name = ?T("6星勇气戒指")
		,bid = 1060203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010503) ->   [	#gift_rand_data{
		id = 99010503
		,name = ?T("5星勇气戒指")
		,bid = 1050003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010503
		,name = ?T("5星勇气戒指")
		,bid = 1050103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010503
		,name = ?T("5星勇气戒指")
		,bid = 1050203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010403) ->   [	#gift_rand_data{
		id = 99010403
		,name = ?T("4星勇气戒指")
		,bid = 1040003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010403
		,name = ?T("4星勇气戒指")
		,bid = 1040103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010403
		,name = ?T("4星勇气戒指")
		,bid = 1040203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010303) ->   [	#gift_rand_data{
		id = 99010303
		,name = ?T("3星勇气戒指")
		,bid = 1030003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010303
		,name = ?T("3星勇气戒指")
		,bid = 1030103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010303
		,name = ?T("3星勇气戒指")
		,bid = 1030203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010203) ->   [	#gift_rand_data{
		id = 99010203
		,name = ?T("2星勇气戒指")
		,bid = 1020003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010203
		,name = ?T("2星勇气戒指")
		,bid = 1020103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010203
		,name = ?T("2星勇气戒指")
		,bid = 1020203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010103) ->   [	#gift_rand_data{
		id = 99010103
		,name = ?T("1星勇气戒指")
		,bid = 1010003
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010103
		,name = ?T("1星勇气戒指")
		,bid = 1010103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010103
		,name = ?T("1星勇气戒指")
		,bid = 1010203
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99011002) ->   [	#gift_rand_data{
		id = 99011002
		,name = ?T("10星勇气项链")
		,bid = 1100002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011002
		,name = ?T("10星勇气项链")
		,bid = 1100102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011002
		,name = ?T("10星勇气项链")
		,bid = 1100202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010902) ->   [	#gift_rand_data{
		id = 99010902
		,name = ?T("9星勇气项链")
		,bid = 1090002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010902
		,name = ?T("9星勇气项链")
		,bid = 1090102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010902
		,name = ?T("9星勇气项链")
		,bid = 1090202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010802) ->   [	#gift_rand_data{
		id = 99010802
		,name = ?T("8星勇气项链")
		,bid = 1080002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010802
		,name = ?T("8星勇气项链")
		,bid = 1080102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010802
		,name = ?T("8星勇气项链")
		,bid = 1080202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010702) ->   [	#gift_rand_data{
		id = 99010702
		,name = ?T("7星勇气项链")
		,bid = 1070002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010702
		,name = ?T("7星勇气项链")
		,bid = 1070102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010702
		,name = ?T("7星勇气项链")
		,bid = 1070202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010602) ->   [	#gift_rand_data{
		id = 99010602
		,name = ?T("6星勇气项链")
		,bid = 1060002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010602
		,name = ?T("6星勇气项链")
		,bid = 1060102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010602
		,name = ?T("6星勇气项链")
		,bid = 1060202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010502) ->   [	#gift_rand_data{
		id = 99010502
		,name = ?T("5星勇气项链")
		,bid = 1050002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010502
		,name = ?T("5星勇气项链")
		,bid = 1050102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010502
		,name = ?T("5星勇气项链")
		,bid = 1050202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010402) ->   [	#gift_rand_data{
		id = 99010402
		,name = ?T("4星勇气项链")
		,bid = 1040002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010402
		,name = ?T("4星勇气项链")
		,bid = 1040102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010402
		,name = ?T("4星勇气项链")
		,bid = 1040202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010302) ->   [	#gift_rand_data{
		id = 99010302
		,name = ?T("3星勇气项链")
		,bid = 1030002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010302
		,name = ?T("3星勇气项链")
		,bid = 1030102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010302
		,name = ?T("3星勇气项链")
		,bid = 1030202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010202) ->   [	#gift_rand_data{
		id = 99010202
		,name = ?T("2星勇气项链")
		,bid = 1020002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010202
		,name = ?T("2星勇气项链")
		,bid = 1020102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010202
		,name = ?T("2星勇气项链")
		,bid = 1020202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010102) ->   [	#gift_rand_data{
		id = 99010102
		,name = ?T("1星勇气项链")
		,bid = 1010002
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010102
		,name = ?T("1星勇气项链")
		,bid = 1010102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010102
		,name = ?T("1星勇气项链")
		,bid = 1010202
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99011001) ->   [	#gift_rand_data{
		id = 99011001
		,name = ?T("10星勇气耳环")
		,bid = 1100001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011001
		,name = ?T("10星勇气耳环")
		,bid = 1100101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99011001
		,name = ?T("10星勇气耳环")
		,bid = 1100201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010901) ->   [	#gift_rand_data{
		id = 99010901
		,name = ?T("9星勇气耳环")
		,bid = 1090001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010901
		,name = ?T("9星勇气耳环")
		,bid = 1090101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010901
		,name = ?T("9星勇气耳环")
		,bid = 1090201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010801) ->   [	#gift_rand_data{
		id = 99010801
		,name = ?T("8星勇气耳环")
		,bid = 1080001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010801
		,name = ?T("8星勇气耳环")
		,bid = 1080101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010801
		,name = ?T("8星勇气耳环")
		,bid = 1080201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010701) ->   [	#gift_rand_data{
		id = 99010701
		,name = ?T("7星勇气耳环")
		,bid = 1070001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010701
		,name = ?T("7星勇气耳环")
		,bid = 1070101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010701
		,name = ?T("7星勇气耳环")
		,bid = 1070201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010601) ->   [	#gift_rand_data{
		id = 99010601
		,name = ?T("6星勇气耳环")
		,bid = 1060001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010601
		,name = ?T("6星勇气耳环")
		,bid = 1060101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010601
		,name = ?T("6星勇气耳环")
		,bid = 1060201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010501) ->   [	#gift_rand_data{
		id = 99010501
		,name = ?T("5星勇气耳环")
		,bid = 1050001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010501
		,name = ?T("5星勇气耳环")
		,bid = 1050101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010501
		,name = ?T("5星勇气耳环")
		,bid = 1050201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010401) ->   [	#gift_rand_data{
		id = 99010401
		,name = ?T("4星勇气耳环")
		,bid = 1040001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010401
		,name = ?T("4星勇气耳环")
		,bid = 1040101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010401
		,name = ?T("4星勇气耳环")
		,bid = 1040201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010301) ->   [	#gift_rand_data{
		id = 99010301
		,name = ?T("3星勇气耳环")
		,bid = 1030001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010301
		,name = ?T("3星勇气耳环")
		,bid = 1030101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010301
		,name = ?T("3星勇气耳环")
		,bid = 1030201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010201) ->   [	#gift_rand_data{
		id = 99010201
		,name = ?T("2星勇气耳环")
		,bid = 1020001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010201
		,name = ?T("2星勇气耳环")
		,bid = 1020101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010201
		,name = ?T("2星勇气耳环")
		,bid = 1020201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99010101) ->   [	#gift_rand_data{
		id = 99010101
		,name = ?T("1星勇气耳环")
		,bid = 1010001
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010101
		,name = ?T("1星勇气耳环")
		,bid = 1010101
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99010101
		,name = ?T("1星勇气耳环")
		,bid = 1010201
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(17008) ->   [	#gift_rand_data{
		id = 17008
		,name = ?T("混沌结晶")
		,bid = 17004
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 17008
		,name = ?T("混沌结晶")
		,bid = 17005
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(60305) ->   [	#gift_rand_data{
		id = 60305
		,name = ?T("英魂礼包")
		,bid = 10005
		,num = 1
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 60305
		,name = ?T("英魂礼包")
		,bid = 10005
		,num = 2
		,bind = 1
		,rand = 45
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 60305
		,name = ?T("英魂礼包")
		,bid = 10005
		,num = 3
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 60305
		,name = ?T("英魂礼包")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 85
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(80234) ->   [	#gift_rand_data{
		id = 80234
		,name = ?T("最强冒险家认定书")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 80234
		,name = ?T("最强冒险家认定书")
		,bid = 29905
		,num = 3
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 80234
		,name = ?T("最强冒险家认定书")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 3
		,can_out2 = 8
	}];
rand_list(39513) ->   [	#gift_rand_data{
		id = 39513
		,name = ?T("6星极品套装礼盒")
		,bid = 39514
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39513
		,name = ?T("6星极品套装礼盒")
		,bid = 39515
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39513
		,name = ?T("6星极品套装礼盒")
		,bid = 39516
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39509) ->   [	#gift_rand_data{
		id = 39509
		,name = ?T("5星极品套装礼盒")
		,bid = 39510
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39509
		,name = ?T("5星极品套装礼盒")
		,bid = 39511
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39509
		,name = ?T("5星极品套装礼盒")
		,bid = 39512
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39505) ->   [	#gift_rand_data{
		id = 39505
		,name = ?T("4星极品套装礼盒")
		,bid = 39506
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39505
		,name = ?T("4星极品套装礼盒")
		,bid = 39507
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39505
		,name = ?T("4星极品套装礼盒")
		,bid = 39508
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39501) ->   [	#gift_rand_data{
		id = 39501
		,name = ?T("3星极品套装礼盒")
		,bid = 39502
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39501
		,name = ?T("3星极品套装礼盒")
		,bid = 39503
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39501
		,name = ?T("3星极品套装礼盒")
		,bid = 39504
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39047) ->   [	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16001
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16002
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16003
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16004
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16005
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16006
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16007
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16008
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16009
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16010
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16011
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16012
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16013
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16014
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16015
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16016
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16017
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16018
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16019
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16020
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16021
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16022
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16023
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16024
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16025
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16026
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16027
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16028
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16029
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16030
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16031
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16032
		,num = 1
		,bind = 1
		,rand = 40
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16033
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16034
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16035
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16036
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16037
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16038
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16039
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16040
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16041
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16042
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16043
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16044
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16045
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39047
		,name = ?T("随机符石礼包")
		,bid = 16046
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39166) ->   [	#gift_rand_data{
		id = 39166
		,name = ?T("火灵礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39166
		,name = ?T("火灵礼盒")
		,bid = 80268
		,num = 20
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39166
		,name = ?T("火灵礼盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39166
		,name = ?T("火灵礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
		,max_out = 1
	}];
rand_list(39163) ->   [	#gift_rand_data{
		id = 39163
		,name = ?T("欧皇宝箱")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39163
		,name = ?T("欧皇宝箱")
		,bid = 37012
		,num = 100
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39163
		,name = ?T("欧皇宝箱")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39163
		,name = ?T("欧皇宝箱")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
		,max_out = 1
	}];
rand_list(39160) ->   [	#gift_rand_data{
		id = 39160
		,name = ?T("冒险礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39160
		,name = ?T("冒险礼盒")
		,bid = 80267
		,num = 500
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39160
		,name = ?T("冒险礼盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39160
		,name = ?T("冒险礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39092) ->   [	#gift_rand_data{
		id = 39092
		,name = ?T("白色情人节礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39092
		,name = ?T("白色情人节礼盒")
		,bid = 37011
		,num = 200
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39092
		,name = ?T("白色情人节礼盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39092
		,name = ?T("白色情人节礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
		,max_out = 1
	}];
rand_list(39091) ->   [	#gift_rand_data{
		id = 39091
		,name = ?T("森林宝盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39091
		,name = ?T("森林宝盒")
		,bid = 80266
		,num = 20
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39091
		,name = ?T("森林宝盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39091
		,name = ?T("森林宝盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39089) ->   [	#gift_rand_data{
		id = 39089
		,name = ?T("每日首充尊享礼包")
		,bid = 29905
		,num = 2
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39089
		,name = ?T("每日首充尊享礼包")
		,bid = 28
		,num = 25
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39089
		,name = ?T("每日首充尊享礼包")
		,bid = 10034
		,num = 1
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39088) ->   [	#gift_rand_data{
		id = 39088
		,name = ?T("每日首充专属礼包")
		,bid = 29905
		,num = 2
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39088
		,name = ?T("每日首充专属礼包")
		,bid = 28
		,num = 20
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39088
		,name = ?T("每日首充专属礼包")
		,bid = 10034
		,num = 1
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39087) ->   [	#gift_rand_data{
		id = 39087
		,name = ?T("每日首充特级礼包")
		,bid = 29905
		,num = 2
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39087
		,name = ?T("每日首充特级礼包")
		,bid = 28
		,num = 15
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39087
		,name = ?T("每日首充特级礼包")
		,bid = 10034
		,num = 1
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39086) ->   [	#gift_rand_data{
		id = 39086
		,name = ?T("每日首充高级礼包")
		,bid = 29905
		,num = 1
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39086
		,name = ?T("每日首充高级礼包")
		,bid = 17009
		,num = 10
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39086
		,name = ?T("每日首充高级礼包")
		,bid = 10034
		,num = 1
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39085) ->   [	#gift_rand_data{
		id = 39085
		,name = ?T("每日首充精英礼包")
		,bid = 29905
		,num = 1
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39085
		,name = ?T("每日首充精英礼包")
		,bid = 10450
		,num = 150
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39085
		,name = ?T("每日首充精英礼包")
		,bid = 10034
		,num = 1
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39084) ->   [	#gift_rand_data{
		id = 39084
		,name = ?T("每日首充幸运礼包")
		,bid = 29905
		,num = 1
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39084
		,name = ?T("每日首充幸运礼包")
		,bid = 10450
		,num = 100
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39084
		,name = ?T("每日首充幸运礼包")
		,bid = 10034
		,num = 1
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39083) ->   [	#gift_rand_data{
		id = 39083
		,name = ?T("每日首充特惠礼包")
		,bid = 29905
		,num = 1
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39083
		,name = ?T("每日首充特惠礼包")
		,bid = 10001
		,num = 100
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39083
		,name = ?T("每日首充特惠礼包")
		,bid = 10034
		,num = 1
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39080) ->   [	#gift_rand_data{
		id = 39080
		,name = ?T("珍稀宝盒")
		,bid = 24911
		,num = 50
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}, 	#gift_rand_data{
		id = 39080
		,name = ?T("珍稀宝盒")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 5000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39080
		,name = ?T("珍稀宝盒")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 3000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39080
		,name = ?T("珍稀宝盒")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 1950
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39077) ->   [	#gift_rand_data{
		id = 39077
		,name = ?T("甜蜜礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39077
		,name = ?T("甜蜜礼盒")
		,bid = 81004
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39077
		,name = ?T("甜蜜礼盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39077
		,name = ?T("甜蜜礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
		,max_out = 1
	}];
rand_list(39076) ->   [	#gift_rand_data{
		id = 39076
		,name = ?T("精英碎片宝盒")
		,bid = 28908
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}, 	#gift_rand_data{
		id = 39076
		,name = ?T("精英碎片宝盒")
		,bid = 29905
		,num = 2
		,bind = 1
		,rand = 195
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39076
		,name = ?T("精英碎片宝盒")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39076
		,name = ?T("精英碎片宝盒")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39076
		,name = ?T("精英碎片宝盒")
		,bid = 29905
		,num = 25
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39073) ->   [	#gift_rand_data{
		id = 39073
		,name = ?T("幸运碎片礼盒")
		,bid = 29905
		,num = 2
		,bind = 1
		,rand = 900
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39073
		,name = ?T("幸运碎片礼盒")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39073
		,name = ?T("幸运碎片礼盒")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 45
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39073
		,name = ?T("幸运碎片礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39074) ->   [	#gift_rand_data{
		id = 39074
		,name = ?T("精英碎片礼盒")
		,bid = 28909
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}, 	#gift_rand_data{
		id = 39074
		,name = ?T("精英碎片礼盒")
		,bid = 29905
		,num = 2
		,bind = 1
		,rand = 195
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39074
		,name = ?T("精英碎片礼盒")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39074
		,name = ?T("精英碎片礼盒")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39074
		,name = ?T("精英碎片礼盒")
		,bid = 29905
		,num = 25
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39072) ->   [	#gift_rand_data{
		id = 39072
		,name = ?T("新春福袋")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39072
		,name = ?T("新春福袋")
		,bid = 37010
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39072
		,name = ?T("新春福袋")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39072
		,name = ?T("新春福袋")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
		,max_out = 1
	}];
rand_list(39071) ->   [	#gift_rand_data{
		id = 39071
		,name = ?T("新春宝箱")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 494
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39071
		,name = ?T("新春宝箱")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39071
		,name = ?T("新春宝箱")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39071
		,name = ?T("新春宝箱")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
		,max_out = 1
	}];
rand_list(39070) ->   [	#gift_rand_data{
		id = 39070
		,name = ?T("天使礼盒")
		,bid = 27909
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}, 	#gift_rand_data{
		id = 39070
		,name = ?T("天使礼盒")
		,bid = 29905
		,num = 2
		,bind = 1
		,rand = 195
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39070
		,name = ?T("天使礼盒")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39070
		,name = ?T("天使礼盒")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39070
		,name = ?T("天使礼盒")
		,bid = 29905
		,num = 25
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39069) ->   [	#gift_rand_data{
		id = 39069
		,name = ?T("新春利是")
		,bid = 3
		,num = 88
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39069
		,name = ?T("新春利是")
		,bid = 3
		,num = 128
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39069
		,name = ?T("新春利是")
		,bid = 3
		,num = 288
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39069
		,name = ?T("新春利是")
		,bid = 3
		,num = 328
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39069
		,name = ?T("新春利是")
		,bid = 3
		,num = 448
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39069
		,name = ?T("新春利是")
		,bid = 3
		,num = 666
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39066) ->   [	#gift_rand_data{
		id = 39066
		,name = ?T("新年礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39066
		,name = ?T("新年礼盒")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 549
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39066
		,name = ?T("新年礼盒")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39064) ->   [	#gift_rand_data{
		id = 39064
		,name = ?T("圣诞礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 489
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39064
		,name = ?T("圣诞礼盒")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39064
		,name = ?T("圣诞礼盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39064
		,name = ?T("圣诞礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39062) ->   [	#gift_rand_data{
		id = 39062
		,name = ?T("欧皇礼盒")
		,bid = 28909
		,num = 50
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}, 	#gift_rand_data{
		id = 39062
		,name = ?T("欧皇礼盒")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 5000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39062
		,name = ?T("欧皇礼盒")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 3000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39062
		,name = ?T("欧皇礼盒")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 1950
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39063) ->   [	#gift_rand_data{
		id = 39063
		,name = ?T("幸运宝袋")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}, 	#gift_rand_data{
		id = 39063
		,name = ?T("幸运宝袋")
		,bid = 10407
		,num = 1
		,bind = 1
		,rand = 6000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39063
		,name = ?T("幸运宝袋")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 3000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39063
		,name = ?T("幸运宝袋")
		,bid = 10407
		,num = 3
		,bind = 1
		,rand = 950
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39061) ->   [	#gift_rand_data{
		id = 39061
		,name = ?T("时光漂流分享礼包")
		,bid = 3
		,num = 48
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39061
		,name = ?T("时光漂流分享礼包")
		,bid = 3
		,num = 68
		,bind = 1
		,rand = 450
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39061
		,name = ?T("时光漂流分享礼包")
		,bid = 3
		,num = 88
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,must_out = 1
	}, 	#gift_rand_data{
		id = 39061
		,name = ?T("时光漂流分享礼包")
		,bid = 3
		,num = 188
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39059) ->   [	#gift_rand_data{
		id = 39059
		,name = ?T("回归福袋")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 235
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39059
		,name = ?T("回归福袋")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39059
		,name = ?T("回归福袋")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 15
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39059
		,name = ?T("回归福袋")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39057) ->   [	#gift_rand_data{
		id = 39057
		,name = ?T("感恩宴礼")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 489
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39057
		,name = ?T("感恩宴礼")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39057
		,name = ?T("感恩宴礼")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39057
		,name = ?T("感恩宴礼")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39055) ->   [	#gift_rand_data{
		id = 39055
		,name = ?T("守护之礼")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 489
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39055
		,name = ?T("守护之礼")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39055
		,name = ?T("守护之礼")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39055
		,name = ?T("守护之礼")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39054) ->   [	#gift_rand_data{
		id = 39054
		,name = ?T("高级召唤礼包")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 9000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39054
		,name = ?T("高级召唤礼包")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39054
		,name = ?T("高级召唤礼包")
		,bid = 10403
		,num = 5
		,bind = 1
		,rand = 290
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39054
		,name = ?T("高级召唤礼包")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39053) ->   [	#gift_rand_data{
		id = 39053
		,name = ?T("精英召唤礼包")
		,bid = 10408
		,num = 1
		,bind = 1
		,rand = 9000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39053
		,name = ?T("精英召唤礼包")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39053
		,name = ?T("精英召唤礼包")
		,bid = 10408
		,num = 5
		,bind = 1
		,rand = 295
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39053
		,name = ?T("精英召唤礼包")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39051) ->   [	#gift_rand_data{
		id = 39051
		,name = ?T("精灵扭蛋礼包")
		,bid = 10415
		,num = 1
		,bind = 1
		,rand = 9000
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39051
		,name = ?T("精灵扭蛋礼包")
		,bid = 10415
		,num = 2
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39051
		,name = ?T("精灵扭蛋礼包")
		,bid = 10415
		,num = 5
		,bind = 1
		,rand = 295
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39051
		,name = ?T("精灵扭蛋礼包")
		,bid = 113001
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39050) ->   [	#gift_rand_data{
		id = 39050
		,name = ?T("小鬼南瓜礼包")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 489
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39050
		,name = ?T("小鬼南瓜礼包")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39050
		,name = ?T("小鬼南瓜礼包")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39050
		,name = ?T("小鬼南瓜礼包")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39049) ->   [	#gift_rand_data{
		id = 39049
		,name = ?T("幸运钻石福袋")
		,bid = 3
		,num = 188
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39049
		,name = ?T("幸运钻石福袋")
		,bid = 3
		,num = 288
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39049
		,name = ?T("幸运钻石福袋")
		,bid = 3
		,num = 388
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39049
		,name = ?T("幸运钻石福袋")
		,bid = 3
		,num = 688
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(80240) ->   [	#gift_rand_data{
		id = 80240
		,name = ?T("合服宝箱")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 489
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 80240
		,name = ?T("合服宝箱")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 80240
		,name = ?T("合服宝箱")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 80240
		,name = ?T("合服宝箱")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39048) ->   [	#gift_rand_data{
		id = 39048
		,name = ?T("月神礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 489
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39048
		,name = ?T("月神礼盒")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39048
		,name = ?T("月神礼盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39048
		,name = ?T("月神礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39046) ->   [	#gift_rand_data{
		id = 39046
		,name = ?T("绝黯之礼")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 489
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39046
		,name = ?T("绝黯之礼")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39046
		,name = ?T("绝黯之礼")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39046
		,name = ?T("绝黯之礼")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39045) ->   [	#gift_rand_data{
		id = 39045
		,name = ?T("双蛋黄莲蓉月饼")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39045
		,name = ?T("双蛋黄莲蓉月饼")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 549
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39045
		,name = ?T("双蛋黄莲蓉月饼")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39044) ->   [	#gift_rand_data{
		id = 39044
		,name = ?T("玉兔宝盒")
		,bid = 3
		,num = 388
		,bind = 1
		,rand = 410
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39044
		,name = ?T("玉兔宝盒")
		,bid = 3
		,num = 688
		,bind = 1
		,rand = 120
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39044
		,name = ?T("玉兔宝盒")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 440
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39044
		,name = ?T("玉兔宝盒")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39043) ->   [	#gift_rand_data{
		id = 39043
		,name = ?T("三昧真火礼包")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39043
		,name = ?T("三昧真火礼包")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 505
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39043
		,name = ?T("三昧真火礼包")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39043
		,name = ?T("三昧真火礼包")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39041) ->   [	#gift_rand_data{
		id = 39041
		,name = ?T("天籁之音")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39041
		,name = ?T("天籁之音")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 505
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39041
		,name = ?T("天籁之音")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39041
		,name = ?T("天籁之音")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,max_out = 1
	}];
rand_list(39038) ->   [	#gift_rand_data{
		id = 39038
		,name = ?T("庆典礼盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39038
		,name = ?T("庆典礼盒")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 505
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39038
		,name = ?T("庆典礼盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39038
		,name = ?T("庆典礼盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39037) ->   [	#gift_rand_data{
		id = 39037
		,name = ?T("幸运精英宝盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 490
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39037
		,name = ?T("幸运精英宝盒")
		,bid = 10408
		,num = 2
		,bind = 1
		,rand = 509
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39037
		,name = ?T("幸运精英宝盒")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39036) ->   [	#gift_rand_data{
		id = 39036
		,name = ?T("松果宝盒")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39036
		,name = ?T("松果宝盒")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 505
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39036
		,name = ?T("松果宝盒")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39036
		,name = ?T("松果宝盒")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39035) ->   [	#gift_rand_data{
		id = 39035
		,name = ?T("5星碎片礼盒")
		,bid = 29905
		,num = 3
		,bind = 1
		,rand = 750
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39035
		,name = ?T("5星碎片礼盒")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 240
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39035
		,name = ?T("5星碎片礼盒")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39034) ->   [	#gift_rand_data{
		id = 39034
		,name = ?T("粽夏之礼")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39034
		,name = ?T("粽夏之礼")
		,bid = 10403
		,num = 3
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39034
		,name = ?T("粽夏之礼")
		,bid = 10403
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39029) ->   [	#gift_rand_data{
		id = 39029
		,name = ?T("盛夏之约礼包")
		,bid = 37003
		,num = 8
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39029
		,name = ?T("盛夏之约礼包")
		,bid = 37003
		,num = 12
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39029
		,name = ?T("盛夏之约礼包")
		,bid = 37003
		,num = 20
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39028) ->   [	#gift_rand_data{
		id = 39028
		,name = ?T("清凉一夏礼包")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 490
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39028
		,name = ?T("清凉一夏礼包")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 450
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39028
		,name = ?T("清凉一夏礼包")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39028
		,name = ?T("清凉一夏礼包")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39022) ->   [	#gift_rand_data{
		id = 39022
		,name = ?T("2星极品套装礼盒")
		,bid = 39023
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39022
		,name = ?T("2星极品套装礼盒")
		,bid = 39024
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39022
		,name = ?T("2星极品套装礼盒")
		,bid = 39025
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(80205) ->   [	#gift_rand_data{
		id = 80205
		,name = ?T("八宝元宵")
		,bid = 3
		,num = 66
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 80205
		,name = ?T("八宝元宵")
		,bid = 3
		,num = 68
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 80205
		,name = ?T("八宝元宵")
		,bid = 3
		,num = 88
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 80205
		,name = ?T("八宝元宵")
		,bid = 3
		,num = 128
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 80205
		,name = ?T("八宝元宵")
		,bid = 3
		,num = 168
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 5
	}, 	#gift_rand_data{
		id = 80205
		,name = ?T("八宝元宵")
		,bid = 3
		,num = 188
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 10
	}];
rand_list(38092) ->   [	#gift_rand_data{
		id = 38092
		,name = ?T("随机4星橙装礼包")
		,bid = 40111
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38092
		,name = ?T("随机4星橙装礼包")
		,bid = 40211
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38092
		,name = ?T("随机4星橙装礼包")
		,bid = 40311
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38092
		,name = ?T("随机4星橙装礼包")
		,bid = 40411
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38080) ->   [	#gift_rand_data{
		id = 38080
		,name = ?T("随机橙装礼包")
		,bid = 40108
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38080
		,name = ?T("随机橙装礼包")
		,bid = 40208
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38080
		,name = ?T("随机橙装礼包")
		,bid = 40308
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38080
		,name = ?T("随机橙装礼包")
		,bid = 40408
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(99001) ->   [	#gift_rand_data{
		id = 99001
		,name = ?T("新春红包")
		,bid = 3
		,num = 128
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99001
		,name = ?T("新春红包")
		,bid = 3
		,num = 168
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99001
		,name = ?T("新春红包")
		,bid = 3
		,num = 188
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99001
		,name = ?T("新春红包")
		,bid = 3
		,num = 228
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99001
		,name = ?T("新春红包")
		,bid = 3
		,num = 268
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 99001
		,name = ?T("新春红包")
		,bid = 3
		,num = 298
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39032) ->   [	#gift_rand_data{
		id = 39032
		,name = ?T("巨镰之礼")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39032
		,name = ?T("巨镰之礼")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39032
		,name = ?T("巨镰之礼")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39032
		,name = ?T("巨镰之礼")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39031) ->   [	#gift_rand_data{
		id = 39031
		,name = ?T("金蛋好礼")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39031
		,name = ?T("金蛋好礼")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 490
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39031
		,name = ?T("金蛋好礼")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39031
		,name = ?T("金蛋好礼")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39030) ->   [	#gift_rand_data{
		id = 39030
		,name = ?T("魔狼宝藏")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39030
		,name = ?T("魔狼宝藏")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 505
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39030
		,name = ?T("魔狼宝藏")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39030
		,name = ?T("魔狼宝藏")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39021) ->   [	#gift_rand_data{
		id = 39021
		,name = ?T("先知珍宝福袋")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 580
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39021
		,name = ?T("先知珍宝福袋")
		,bid = 14002
		,num = 100
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39021
		,name = ?T("先知珍宝福袋")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39020) ->   [	#gift_rand_data{
		id = 39020
		,name = ?T("圣光之心")
		,bid = 3
		,num = 200
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39020
		,name = ?T("圣光之心")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39020
		,name = ?T("圣光之心")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39020
		,name = ?T("圣光之心")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39019) ->   [	#gift_rand_data{
		id = 39019
		,name = ?T("幸运福蛋")
		,bid = 37004
		,num = 1
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39019
		,name = ?T("幸运福蛋")
		,bid = 37004
		,num = 2
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39019
		,name = ?T("幸运福蛋")
		,bid = 37004
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39018) ->   [	#gift_rand_data{
		id = 39018
		,name = ?T("春日暖心福利")
		,bid = 10002
		,num = 1
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39018
		,name = ?T("春日暖心福利")
		,bid = 37001
		,num = 1
		,bind = 1
		,rand = 360
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39018
		,name = ?T("春日暖心福利")
		,bid = 29905
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39018
		,name = ?T("春日暖心福利")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39017) ->   [	#gift_rand_data{
		id = 39017
		,name = ?T("春日暖阳礼包")
		,bid = 3
		,num = 388
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39017
		,name = ?T("春日暖阳礼包")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39017
		,name = ?T("春日暖阳礼包")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39017
		,name = ?T("春日暖阳礼包")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39016) ->   [	#gift_rand_data{
		id = 39016
		,name = ?T("春日钻石宝藏")
		,bid = 3
		,num = 2188
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39016
		,name = ?T("春日钻石宝藏")
		,bid = 3
		,num = 2888
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39016
		,name = ?T("春日钻石宝藏")
		,bid = 3
		,num = 3888
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39016
		,name = ?T("春日钻石宝藏")
		,bid = 3
		,num = 8888
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39015) ->   [	#gift_rand_data{
		id = 39015
		,name = ?T("春日钻石补给箱")
		,bid = 3
		,num = 1288
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39015
		,name = ?T("春日钻石补给箱")
		,bid = 3
		,num = 1488
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39015
		,name = ?T("春日钻石补给箱")
		,bid = 3
		,num = 1888
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39015
		,name = ?T("春日钻石补给箱")
		,bid = 3
		,num = 2888
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39014) ->   [	#gift_rand_data{
		id = 39014
		,name = ?T("春日钻石礼盒")
		,bid = 3
		,num = 488
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39014
		,name = ?T("春日钻石礼盒")
		,bid = 3
		,num = 588
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39014
		,name = ?T("春日钻石礼盒")
		,bid = 3
		,num = 688
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39014
		,name = ?T("春日钻石礼盒")
		,bid = 3
		,num = 1288
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39013) ->   [	#gift_rand_data{
		id = 39013
		,name = ?T("春日钻石福袋")
		,bid = 3
		,num = 188
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39013
		,name = ?T("春日钻石福袋")
		,bid = 3
		,num = 288
		,bind = 1
		,rand = 400
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39013
		,name = ?T("春日钻石福袋")
		,bid = 3
		,num = 388
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39013
		,name = ?T("春日钻石福袋")
		,bid = 3
		,num = 688
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39012) ->   [	#gift_rand_data{
		id = 39012
		,name = ?T("星辰钥匙福袋")
		,bid = 37003
		,num = 5
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 39012
		,name = ?T("星辰钥匙福袋")
		,bid = 37003
		,num = 10
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39012
		,name = ?T("星辰钥匙福袋")
		,bid = 37003
		,num = 20
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 3
	}];
rand_list(39011) ->   [	#gift_rand_data{
		id = 39011
		,name = ?T("限定召唤福袋")
		,bid = 10407
		,num = 2
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 39011
		,name = ?T("限定召唤福袋")
		,bid = 10407
		,num = 3
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39011
		,name = ?T("限定召唤福袋")
		,bid = 10407
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 3
	}];
rand_list(39010) ->   [	#gift_rand_data{
		id = 39010
		,name = ?T("圣物结晶随机礼包")
		,bid = 17001
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39010
		,name = ?T("圣物结晶随机礼包")
		,bid = 17002
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39010
		,name = ?T("圣物结晶随机礼包")
		,bid = 17003
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39010
		,name = ?T("圣物结晶随机礼包")
		,bid = 17004
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39010
		,name = ?T("圣物结晶随机礼包")
		,bid = 17005
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39007) ->   [	#gift_rand_data{
		id = 39007
		,name = ?T("寻宝达人福袋")
		,bid = 37001
		,num = 3
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39007
		,name = ?T("寻宝达人福袋")
		,bid = 37001
		,num = 5
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39007
		,name = ?T("寻宝达人福袋")
		,bid = 37002
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 3
	}];
rand_list(39006) ->   [	#gift_rand_data{
		id = 39006
		,name = ?T("先知召唤福袋")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 39006
		,name = ?T("先知召唤福袋")
		,bid = 10403
		,num = 5
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39006
		,name = ?T("先知召唤福袋")
		,bid = 14001
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 3
	}];
rand_list(39005) ->   [	#gift_rand_data{
		id = 39005
		,name = ?T("火系英雄碎片福袋")
		,bid = 29205
		,num = 10
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 3
	}, 	#gift_rand_data{
		id = 39005
		,name = ?T("火系英雄碎片福袋")
		,bid = 29205
		,num = 15
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39005
		,name = ?T("火系英雄碎片福袋")
		,bid = 29205
		,num = 20
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39005
		,name = ?T("火系英雄碎片福袋")
		,bid = 29205
		,num = 30
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 4
	}, 	#gift_rand_data{
		id = 39005
		,name = ?T("火系英雄碎片福袋")
		,bid = 29205
		,num = 50
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 7
	}];
rand_list(39004) ->   [	#gift_rand_data{
		id = 39004
		,name = ?T("水系英雄碎片福袋")
		,bid = 29105
		,num = 10
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 3
	}, 	#gift_rand_data{
		id = 39004
		,name = ?T("水系英雄碎片福袋")
		,bid = 29105
		,num = 15
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39004
		,name = ?T("水系英雄碎片福袋")
		,bid = 29105
		,num = 20
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39004
		,name = ?T("水系英雄碎片福袋")
		,bid = 29105
		,num = 30
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 4
	}, 	#gift_rand_data{
		id = 39004
		,name = ?T("水系英雄碎片福袋")
		,bid = 29105
		,num = 50
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 7
	}];
rand_list(39003) ->   [	#gift_rand_data{
		id = 39003
		,name = ?T("自然英雄碎片福袋")
		,bid = 29305
		,num = 10
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 3
	}, 	#gift_rand_data{
		id = 39003
		,name = ?T("自然英雄碎片福袋")
		,bid = 29305
		,num = 15
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39003
		,name = ?T("自然英雄碎片福袋")
		,bid = 29305
		,num = 20
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39003
		,name = ?T("自然英雄碎片福袋")
		,bid = 29305
		,num = 30
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 4
	}, 	#gift_rand_data{
		id = 39003
		,name = ?T("自然英雄碎片福袋")
		,bid = 29305
		,num = 50
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 7
	}];
rand_list(39002) ->   [	#gift_rand_data{
		id = 39002
		,name = ?T("英雄碎片福袋")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 39002
		,name = ?T("英雄碎片福袋")
		,bid = 29905
		,num = 20
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39002
		,name = ?T("英雄碎片福袋")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out2 = 3
	}];
rand_list(39001) ->   [	#gift_rand_data{
		id = 39001
		,name = ?T("幸运召唤福袋")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 39001
		,name = ?T("幸运召唤福袋")
		,bid = 10403
		,num = 3
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39001
		,name = ?T("幸运召唤福袋")
		,bid = 10403
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(39000) ->   [	#gift_rand_data{
		id = 39000
		,name = ?T("幸运宝盒")
		,bid = 10403
		,num = 1
		,bind = 1
		,rand = 600
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,can_out = 1
	}, 	#gift_rand_data{
		id = 39000
		,name = ?T("幸运宝盒")
		,bid = 10403
		,num = 2
		,bind = 1
		,rand = 399
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 39000
		,name = ?T("幸运宝盒")
		,bid = 10403
		,num = 10
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38091) ->   [	#gift_rand_data{
		id = 38091
		,name = ?T("随机3星橙装礼包")
		,bid = 40110
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38091
		,name = ?T("随机3星橙装礼包")
		,bid = 40210
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38091
		,name = ?T("随机3星橙装礼包")
		,bid = 40310
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38091
		,name = ?T("随机3星橙装礼包")
		,bid = 40410
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38081) ->   [	#gift_rand_data{
		id = 38081
		,name = ?T("随机2星橙装礼包")
		,bid = 40109
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38081
		,name = ?T("随机2星橙装礼包")
		,bid = 40209
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38081
		,name = ?T("随机2星橙装礼包")
		,bid = 40309
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38081
		,name = ?T("随机2星橙装礼包")
		,bid = 40409
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38071) ->   [	#gift_rand_data{
		id = 38071
		,name = ?T("随机3星红装礼包")
		,bid = 40114
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38071
		,name = ?T("随机3星红装礼包")
		,bid = 40214
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38071
		,name = ?T("随机3星红装礼包")
		,bid = 40314
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38071
		,name = ?T("随机3星红装礼包")
		,bid = 40414
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38061) ->   [	#gift_rand_data{
		id = 38061
		,name = ?T("随机2星红装礼包")
		,bid = 40113
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38061
		,name = ?T("随机2星红装礼包")
		,bid = 40213
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38061
		,name = ?T("随机2星红装礼包")
		,bid = 40313
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38061
		,name = ?T("随机2星红装礼包")
		,bid = 40413
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38101) ->   [	#gift_rand_data{
		id = 38101
		,name = ?T("3星橙装礼包")
		,bid = 40110
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38101
		,name = ?T("3星橙装礼包")
		,bid = 40210
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38101
		,name = ?T("3星橙装礼包")
		,bid = 40310
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38101
		,name = ?T("3星橙装礼包")
		,bid = 40410
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38051) ->   [	#gift_rand_data{
		id = 38051
		,name = ?T("随机红装礼包")
		,bid = 40112
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38051
		,name = ?T("随机红装礼包")
		,bid = 40212
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38051
		,name = ?T("随机红装礼包")
		,bid = 40312
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38051
		,name = ?T("随机红装礼包")
		,bid = 40412
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38042) ->   [	#gift_rand_data{
		id = 38042
		,name = ?T("高级探宝礼包")
		,bid = 24907
		,num = 25
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38042
		,name = ?T("高级探宝礼包")
		,bid = 24907
		,num = 50
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38042
		,name = ?T("高级探宝礼包")
		,bid = 28905
		,num = 25
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38042
		,name = ?T("高级探宝礼包")
		,bid = 28905
		,num = 50
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(38041) ->   [	#gift_rand_data{
		id = 38041
		,name = ?T("幸运探宝礼包")
		,bid = 1
		,num = 800000
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38041
		,name = ?T("幸运探宝礼包")
		,bid = 1
		,num = 1000000
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38041
		,name = ?T("幸运探宝礼包")
		,bid = 22
		,num = 500000
		,bind = 1
		,rand = 700
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 38041
		,name = ?T("幸运探宝礼包")
		,bid = 22
		,num = 800000
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(36003) ->   [	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 10021
		,num = 1
		,bind = 1
		,rand = 228
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 10022
		,num = 1
		,bind = 1
		,rand = 228
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 10023
		,num = 1
		,bind = 1
		,rand = 228
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 10024
		,num = 1
		,bind = 1
		,rand = 228
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 71020
		,num = 1
		,bind = 1
		,rand = 22
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 71021
		,num = 1
		,bind = 1
		,rand = 22
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 71022
		,num = 1
		,bind = 1
		,rand = 22
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36003
		,name = ?T("帮会战胜利宝箱")
		,bid = 71023
		,num = 1
		,bind = 1
		,rand = 22
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(36002) ->   [	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 10021
		,num = 1
		,bind = 1
		,rand = 212
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 10022
		,num = 1
		,bind = 1
		,rand = 212
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 10023
		,num = 1
		,bind = 1
		,rand = 212
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 10024
		,num = 1
		,bind = 1
		,rand = 212
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71020
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71021
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71022
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71023
		,num = 1
		,bind = 1
		,rand = 25
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71030
		,num = 1
		,bind = 1
		,rand = 12
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71031
		,num = 1
		,bind = 1
		,rand = 12
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71032
		,num = 1
		,bind = 1
		,rand = 12
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36002
		,name = ?T("帮会战胜利宝箱")
		,bid = 71033
		,num = 1
		,bind = 1
		,rand = 12
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(36001) ->   [	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 10021
		,num = 1
		,bind = 1
		,rand = 83
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 10022
		,num = 1
		,bind = 1
		,rand = 83
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 10023
		,num = 1
		,bind = 1
		,rand = 83
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 10024
		,num = 1
		,bind = 1
		,rand = 83
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 10420
		,num = 1
		,bind = 1
		,rand = 80
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 10421
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 72001
		,num = 3
		,bind = 1
		,rand = 220
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 36001
		,name = ?T("帮会战战绩宝箱")
		,bid = 70003
		,num = 2
		,bind = 1
		,rand = 350
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35100) ->   [	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20062
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20048
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20025
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20041
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20032
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20039
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20044
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20033
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20054
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35100
		,name = ?T("神圣碎片礼包")
		,bid = 20028
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35023) ->   [	#gift_rand_data{
		id = 35023
		,name = ?T("圣念之灵神盒")
		,bid = 71023
		,num = 2
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35023
		,name = ?T("圣念之灵神盒")
		,bid = 71033
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35022) ->   [	#gift_rand_data{
		id = 35022
		,name = ?T("圣意之灵神盒")
		,bid = 71022
		,num = 2
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35022
		,name = ?T("圣意之灵神盒")
		,bid = 71032
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35021) ->   [	#gift_rand_data{
		id = 35021
		,name = ?T("圣魄之灵神盒")
		,bid = 71021
		,num = 2
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35021
		,name = ?T("圣魄之灵神盒")
		,bid = 71031
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35020) ->   [	#gift_rand_data{
		id = 35020
		,name = ?T("圣魂之灵神盒")
		,bid = 71020
		,num = 2
		,bind = 1
		,rand = 850
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35020
		,name = ?T("圣魂之灵神盒")
		,bid = 71030
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35013) ->   [	#gift_rand_data{
		id = 35013
		,name = ?T("圣念之灵宝盒")
		,bid = 72001
		,num = 20
		,bind = 1
		,rand = 950
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35013
		,name = ?T("圣念之灵宝盒")
		,bid = 71033
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35012) ->   [	#gift_rand_data{
		id = 35012
		,name = ?T("圣意之灵宝盒")
		,bid = 72001
		,num = 20
		,bind = 1
		,rand = 950
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35012
		,name = ?T("圣意之灵宝盒")
		,bid = 71032
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35011) ->   [	#gift_rand_data{
		id = 35011
		,name = ?T("圣魄之灵宝盒")
		,bid = 72001
		,num = 20
		,bind = 1
		,rand = 950
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35011
		,name = ?T("圣魄之灵宝盒")
		,bid = 71031
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(35010) ->   [	#gift_rand_data{
		id = 35010
		,name = ?T("圣魂之灵宝盒")
		,bid = 72001
		,num = 20
		,bind = 1
		,rand = 950
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 35010
		,name = ?T("圣魂之灵宝盒")
		,bid = 71030
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34014) ->   [	#gift_rand_data{
		id = 34014
		,name = ?T("9阶橙装礼盒")
		,bid = 44109
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34014
		,name = ?T("9阶橙装礼盒")
		,bid = 44209
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34014
		,name = ?T("9阶橙装礼盒")
		,bid = 44309
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34014
		,name = ?T("9阶橙装礼盒")
		,bid = 44409
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34013) ->   [	#gift_rand_data{
		id = 34013
		,name = ?T("7阶橙装礼盒")
		,bid = 44107
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34013
		,name = ?T("7阶橙装礼盒")
		,bid = 44207
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34013
		,name = ?T("7阶橙装礼盒")
		,bid = 44307
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34013
		,name = ?T("7阶橙装礼盒")
		,bid = 44407
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34012) ->   [	#gift_rand_data{
		id = 34012
		,name = ?T("中级突破礼包")
		,bid = 10041
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34012
		,name = ?T("中级突破礼包")
		,bid = 10051
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34012
		,name = ?T("中级突破礼包")
		,bid = 10061
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34012
		,name = ?T("中级突破礼包")
		,bid = 10071
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34011) ->   [	#gift_rand_data{
		id = 34011
		,name = ?T("初级突破礼包")
		,bid = 10040
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34011
		,name = ?T("初级突破礼包")
		,bid = 10050
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34011
		,name = ?T("初级突破礼包")
		,bid = 10060
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34011
		,name = ?T("初级突破礼包")
		,bid = 10070
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34010) ->   [	#gift_rand_data{
		id = 34010
		,name = ?T("8阶橙装礼盒")
		,bid = 44108
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34010
		,name = ?T("8阶橙装礼盒")
		,bid = 44208
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34010
		,name = ?T("8阶橙装礼盒")
		,bid = 44308
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34010
		,name = ?T("8阶橙装礼盒")
		,bid = 44408
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34009) ->   [	#gift_rand_data{
		id = 34009
		,name = ?T("随机神将礼包")
		,bid = 28001
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34009
		,name = ?T("随机神将礼包")
		,bid = 28002
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34008) ->   [	#gift_rand_data{
		id = 34008
		,name = ?T("橙色圣器礼盒")
		,bid = 71030
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34008
		,name = ?T("橙色圣器礼盒")
		,bid = 71031
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34008
		,name = ?T("橙色圣器礼盒")
		,bid = 71032
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34008
		,name = ?T("橙色圣器礼盒")
		,bid = 71033
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34007) ->   [	#gift_rand_data{
		id = 34007
		,name = ?T("紫色圣器礼盒")
		,bid = 71020
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34007
		,name = ?T("紫色圣器礼盒")
		,bid = 71021
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34007
		,name = ?T("紫色圣器礼盒")
		,bid = 71022
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34007
		,name = ?T("紫色圣器礼盒")
		,bid = 71023
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34003) ->   [	#gift_rand_data{
		id = 34003
		,name = ?T("6阶橙装礼盒")
		,bid = 44106
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34003
		,name = ?T("6阶橙装礼盒")
		,bid = 44206
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34003
		,name = ?T("6阶橙装礼盒")
		,bid = 44306
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34003
		,name = ?T("6阶橙装礼盒")
		,bid = 44406
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34002) ->   [	#gift_rand_data{
		id = 34002
		,name = ?T("5阶橙装礼盒")
		,bid = 44105
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34002
		,name = ?T("5阶橙装礼盒")
		,bid = 44205
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34002
		,name = ?T("5阶橙装礼盒")
		,bid = 44305
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34002
		,name = ?T("5阶橙装礼盒")
		,bid = 44405
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(34001) ->   [	#gift_rand_data{
		id = 34001
		,name = ?T("4阶橙装礼盒")
		,bid = 44104
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34001
		,name = ?T("4阶橙装礼盒")
		,bid = 44204
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34001
		,name = ?T("4阶橙装礼盒")
		,bid = 44304
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 34001
		,name = ?T("4阶橙装礼盒")
		,bid = 44404
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(33002) ->   [	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10430
		,num = 1
		,bind = 1
		,rand = 22
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10431
		,num = 1
		,bind = 1
		,rand = 33
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10030
		,num = 1
		,bind = 1
		,rand = 220
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10500
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10501
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10502
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10503
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10504
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10505
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10506
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10507
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10508
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10509
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10510
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10511
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10512
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10513
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10514
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10515
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10516
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10517
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10518
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10519
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10520
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10521
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10522
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10523
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10524
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10525
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10526
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10527
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10528
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10529
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10530
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10531
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10532
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 10102
		,num = 100
		,bind = 1
		,rand = 330
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33002
		,name = ?T("众神战场希望礼包")
		,bid = 2
		,num = 50000
		,bind = 1
		,rand = 330
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(33001) ->   [	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10421
		,num = 1
		,bind = 1
		,rand = 11
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10420
		,num = 1
		,bind = 1
		,rand = 22
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10430
		,num = 1
		,bind = 1
		,rand = 44
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10431
		,num = 1
		,bind = 1
		,rand = 66
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10030
		,num = 1
		,bind = 1
		,rand = 440
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10500
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10501
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10502
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10503
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10504
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10505
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10506
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10507
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10508
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10509
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10510
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10511
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10512
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10513
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10514
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10515
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10516
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10517
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10518
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10519
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10520
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10521
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10522
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10523
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10524
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10525
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10526
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10527
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10528
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10529
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10530
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10531
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10532
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 10102
		,num = 100
		,bind = 1
		,rand = 660
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33001
		,name = ?T("众神战场和平礼包")
		,bid = 2
		,num = 50000
		,bind = 1
		,rand = 627
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(33000) ->   [	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10421
		,num = 1
		,bind = 1
		,rand = 11
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10420
		,num = 1
		,bind = 1
		,rand = 22
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10430
		,num = 1
		,bind = 1
		,rand = 33
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10431
		,num = 1
		,bind = 1
		,rand = 44
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10030
		,num = 1
		,bind = 1
		,rand = 220
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10500
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10501
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10502
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10503
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10504
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10505
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10506
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10507
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10508
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10509
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10510
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10511
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10512
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10513
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10514
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10515
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10516
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10517
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10518
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10519
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10520
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10521
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10522
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10523
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10524
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10525
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10526
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10527
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10528
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10529
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10530
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10531
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10532
		,num = 1
		,bind = 1
		,rand = 5
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 10102
		,num = 100
		,bind = 1
		,rand = 330
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 33000
		,name = ?T("众神战场胜利礼包")
		,bid = 2
		,num = 50000
		,bind = 1
		,rand = 275
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(32050) ->   [	#gift_rand_data{
		id = 32050
		,name = ?T("秘宝碎片礼包")
		,bid = 10153
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 32050
		,name = ?T("秘宝碎片礼包")
		,bid = 10154
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 32050
		,name = ?T("秘宝碎片礼包")
		,bid = 10155
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 32050
		,name = ?T("秘宝碎片礼包")
		,bid = 10156
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(31005) ->   [	#gift_rand_data{
		id = 31005
		,name = ?T("SS神圣英雄碎片礼包")
		,bid = 20025
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31005
		,name = ?T("SS神圣英雄碎片礼包")
		,bid = 20032
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31005
		,name = ?T("SS神圣英雄碎片礼包")
		,bid = 20039
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31005
		,name = ?T("SS神圣英雄碎片礼包")
		,bid = 20033
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31005
		,name = ?T("SS神圣英雄碎片礼包")
		,bid = 20028
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(31004) ->   [	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20062
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20048
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20025
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20041
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20032
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20039
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20044
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20033
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20054
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31004
		,name = ?T("神圣英雄碎片礼包")
		,bid = 20028
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(31003) ->   [	#gift_rand_data{
		id = 31003
		,name = ?T("SS月曜英雄碎片礼包")
		,bid = 20021
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31003
		,name = ?T("SS月曜英雄碎片礼包")
		,bid = 20031
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31003
		,name = ?T("SS月曜英雄碎片礼包")
		,bid = 20038
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31003
		,name = ?T("SS月曜英雄碎片礼包")
		,bid = 20037
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31003
		,name = ?T("SS月曜英雄碎片礼包")
		,bid = 20052
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(31002) ->   [	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20057
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20021
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20031
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20063
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20050
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20056
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20038
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20037
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20059
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31002
		,name = ?T("月曜英雄碎片礼包")
		,bid = 20052
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(31001) ->   [	#gift_rand_data{
		id = 31001
		,name = ?T("SS星灵英雄碎片礼包")
		,bid = 20024
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31001
		,name = ?T("SS星灵英雄碎片礼包")
		,bid = 20036
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31001
		,name = ?T("SS星灵英雄碎片礼包")
		,bid = 20022
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31001
		,name = ?T("SS星灵英雄碎片礼包")
		,bid = 20085
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31001
		,name = ?T("SS星灵英雄碎片礼包")
		,bid = 20035
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(31000) ->   [	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20066
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20024
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20036
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20022
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20034
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20061
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20055
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20085
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20078
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 31000
		,name = ?T("星灵英雄碎片礼包")
		,bid = 20035
		,num = 5
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30351) ->   [	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 10301
		,num = 500
		,bind = 1
		,rand = 200
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 30400
		,num = 1
		,bind = 1
		,rand = 300
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 11
		,num = 200
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 13
		,num = 10
		,bind = 1
		,rand = 160
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 10310
		,num = 1
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 10401
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60020
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60021
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60022
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60023
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60120
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60121
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60122
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60123
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60220
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60221
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60222
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30351
		,name = ?T("试炼王者礼包")
		,bid = 60223
		,num = 1
		,bind = 1
		,rand = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30350) ->   [	#gift_rand_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,bid = 2
		,num = 100000
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,bid = 2
		,num = 188888
		,bind = 1
		,rand = 180
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,bid = 2
		,num = 288888
		,bind = 1
		,rand = 210
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,bid = 2
		,num = 488888
		,bind = 1
		,rand = 280
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,bid = 2
		,num = 688888
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,bid = 2
		,num = 888888
		,bind = 1
		,rand = 80
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30350
		,name = ?T("试炼勇者礼包")
		,bid = 30400
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30156) ->   [	#gift_rand_data{
		id = 30156
		,name = ?T("SS级神圣礼包")
		,bid = 20025
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30156
		,name = ?T("SS级神圣礼包")
		,bid = 20032
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30156
		,name = ?T("SS级神圣礼包")
		,bid = 20039
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30156
		,name = ?T("SS级神圣礼包")
		,bid = 20033
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30156
		,name = ?T("SS级神圣礼包")
		,bid = 20028
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30155) ->   [	#gift_rand_data{
		id = 30155
		,name = ?T("S级神圣礼包")
		,bid = 20062
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30155
		,name = ?T("S级神圣礼包")
		,bid = 20048
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30155
		,name = ?T("S级神圣礼包")
		,bid = 20041
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30155
		,name = ?T("S级神圣礼包")
		,bid = 20044
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30155
		,name = ?T("S级神圣礼包")
		,bid = 20054
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30154) ->   [	#gift_rand_data{
		id = 30154
		,name = ?T("SS级月曜礼包")
		,bid = 20021
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30154
		,name = ?T("SS级月曜礼包")
		,bid = 20031
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30154
		,name = ?T("SS级月曜礼包")
		,bid = 20038
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30154
		,name = ?T("SS级月曜礼包")
		,bid = 20037
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30154
		,name = ?T("SS级月曜礼包")
		,bid = 20052
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30153) ->   [	#gift_rand_data{
		id = 30153
		,name = ?T("S级月曜礼包")
		,bid = 20057
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30153
		,name = ?T("S级月曜礼包")
		,bid = 20063
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30153
		,name = ?T("S级月曜礼包")
		,bid = 20050
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30153
		,name = ?T("S级月曜礼包")
		,bid = 20056
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30153
		,name = ?T("S级月曜礼包")
		,bid = 20059
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30152) ->   [	#gift_rand_data{
		id = 30152
		,name = ?T("A级星灵礼包")
		,bid = 20071
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30152
		,name = ?T("A级星灵礼包")
		,bid = 20072
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30152
		,name = ?T("A级星灵礼包")
		,bid = 20045
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30151) ->   [	#gift_rand_data{
		id = 30151
		,name = ?T("SS级星灵礼包")
		,bid = 20024
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30151
		,name = ?T("SS级星灵礼包")
		,bid = 20035
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30151
		,name = ?T("SS级星灵礼包")
		,bid = 20036
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30151
		,name = ?T("SS级星灵礼包")
		,bid = 20022
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30151
		,name = ?T("SS级星灵礼包")
		,bid = 20085
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30150) ->   [	#gift_rand_data{
		id = 30150
		,name = ?T("S级星灵礼包")
		,bid = 20066
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30150
		,name = ?T("S级星灵礼包")
		,bid = 20034
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30150
		,name = ?T("S级星灵礼包")
		,bid = 20055
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30150
		,name = ?T("S级星灵礼包")
		,bid = 20078
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30150
		,name = ?T("S级星灵礼包")
		,bid = 20061
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30110) ->   [	#gift_rand_data{
		id = 30110
		,name = ?T("帮会技能晶石礼包")
		,bid = 10021
		,num = 1
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30110
		,name = ?T("帮会技能晶石礼包")
		,bid = 10022
		,num = 1
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30110
		,name = ?T("帮会技能晶石礼包")
		,bid = 10023
		,num = 1
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30110
		,name = ?T("帮会技能晶石礼包")
		,bid = 10024
		,num = 1
		,bind = 1
		,rand = 250
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(10996) ->   [	#gift_rand_data{
		id = 10996
		,name = ?T("橙色珍宝礼包")
		,bid = 11000
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10996
		,name = ?T("橙色珍宝礼包")
		,bid = 11001
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(10995) ->   [	#gift_rand_data{
		id = 10995
		,name = ?T("紫色珍宝礼包")
		,bid = 11002
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10995
		,name = ?T("紫色珍宝礼包")
		,bid = 11003
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10995
		,name = ?T("紫色珍宝礼包")
		,bid = 11004
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10995
		,name = ?T("紫色珍宝礼包")
		,bid = 11005
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30031) ->   [	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60040
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60041
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60042
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60043
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60140
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60141
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60142
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60143
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60240
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60241
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60242
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60243
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60340
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60341
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60342
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30031
		,name = ?T("随机红色命格礼包")
		,bid = 60343
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30030) ->   [	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60030
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60031
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60032
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60033
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60130
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60131
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60132
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60133
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60230
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60231
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60232
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60233
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60330
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60331
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60332
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30030
		,name = ?T("随机橙色命格礼包")
		,bid = 60333
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30029) ->   [	#gift_rand_data{
		id = 30029
		,name = ?T("随机命格礼包")
		,bid = 44103
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30029
		,name = ?T("随机命格礼包")
		,bid = 44203
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30029
		,name = ?T("随机命格礼包")
		,bid = 44303
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30029
		,name = ?T("随机命格礼包")
		,bid = 44403
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30028) ->   [	#gift_rand_data{
		id = 30028
		,name = ?T("随机命格礼包")
		,bid = 44102
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30028
		,name = ?T("随机命格礼包")
		,bid = 44202
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30028
		,name = ?T("随机命格礼包")
		,bid = 44302
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30028
		,name = ?T("随机命格礼包")
		,bid = 44402
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30027) ->   [	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60020
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60021
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60022
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60023
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60120
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60121
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60122
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60123
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60220
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60221
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60222
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60223
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60320
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60321
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60322
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60323
		,num = 1
		,bind = 1
		,rand = 425
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60030
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60031
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60032
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60033
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60130
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60131
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60132
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60133
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60230
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60231
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60232
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60233
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60330
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60331
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60332
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30027
		,name = ?T("随机命格礼包")
		,bid = 60333
		,num = 1
		,bind = 1
		,rand = 75
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30026) ->   [	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60020
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60021
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60022
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60023
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60120
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60121
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60122
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60123
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60220
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60221
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60222
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30026
		,name = ?T("三星座紫色随机礼包")
		,bid = 60223
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30025) ->   [	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60020
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60021
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60022
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60023
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60120
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60121
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60122
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60123
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60220
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60221
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60222
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30025
		,name = ?T("三星座紫色随机礼包")
		,bid = 60223
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30024) ->   [	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60020
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60021
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60022
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60023
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60120
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60121
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60122
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60123
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60220
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60221
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60222
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60223
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60320
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60321
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60322
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30024
		,name = ?T("四星座紫色随机礼包")
		,bid = 60323
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30005) ->   [	#gift_rand_data{
		id = 30005
		,name = ?T("随机阵法书礼包")
		,bid = 10110
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30005
		,name = ?T("随机阵法书礼包")
		,bid = 10111
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30005
		,name = ?T("随机阵法书礼包")
		,bid = 10112
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30005
		,name = ?T("随机阵法书礼包")
		,bid = 10113
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30005
		,name = ?T("随机阵法书礼包")
		,bid = 10114
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30005
		,name = ?T("随机阵法书礼包")
		,bid = 10115
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30004) ->   [	#gift_rand_data{
		id = 30004
		,name = ?T("神器超值礼包")
		,bid = 10420
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30004
		,name = ?T("神器超值礼包")
		,bid = 10421
		,num = 1
		,bind = 1
		,rand = 500
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(30002) ->   [	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10500
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10501
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10502
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10503
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10504
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10505
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10506
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10507
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10508
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10509
		,num = 1
		,bind = 1
		,rand = 60
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10510
		,num = 1
		,bind = 1
		,rand = 60
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10511
		,num = 1
		,bind = 1
		,rand = 60
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10512
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10513
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10514
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10515
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10516
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10517
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10518
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10519
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10520
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10521
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10522
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10523
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10524
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10525
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10526
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10527
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10528
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10529
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10530
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 30002
		,name = ?T("随机技能书礼包")
		,bid = 10531
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(16201) ->   [	#gift_rand_data{
		id = 16201
		,name = ?T("破裂符石")
		,bid = 16101
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 16201
		,name = ?T("蓄力符石")
		,bid = 16102
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 16201
		,name = ?T("灵巧符石")
		,bid = 16103
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 16201
		,name = ?T("制裁符石")
		,bid = 16104
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 16201
		,name = ?T("信仰符石")
		,bid = 16105
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 16201
		,name = ?T("庇护符石")
		,bid = 16106
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 16201
		,name = ?T("灵感符石")
		,bid = 16107
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 16201
		,name = ?T("救急符石")
		,bid = 16108
		,num = 1
		,bind = 1
		,rand = 125
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(10499) ->   [	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10500
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10501
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10502
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10503
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10504
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10505
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10506
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10507
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10508
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10509
		,num = 1
		,bind = 1
		,rand = 60
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10510
		,num = 1
		,bind = 1
		,rand = 60
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10511
		,num = 1
		,bind = 1
		,rand = 60
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10512
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10513
		,num = 1
		,bind = 1
		,rand = 55
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10514
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10515
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10516
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10517
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10518
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10519
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10520
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10521
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10522
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10523
		,num = 1
		,bind = 1
		,rand = 20
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10524
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10525
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10526
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10527
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10528
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10529
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10530
		,num = 1
		,bind = 1
		,rand = 10
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10499
		,name = ?T("随机技能书")
		,bid = 10531
		,num = 1
		,bind = 1
		,rand = 50
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(10301) ->   [	#gift_rand_data{
		id = 10301
		,name = ?T("冠军之心")
		,bid = 10452
		,num = 1
		,bind = 1
		,rand = 98
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10301
		,name = ?T("冠军之心")
		,bid = 10453
		,num = 1
		,bind = 1
		,rand = 42
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10301
		,name = ?T("冠军之心")
		,bid = 32
		,num = 20000
		,bind = 1
		,rand = 280
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10301
		,name = ?T("冠军之心")
		,bid = 29905
		,num = 5
		,bind = 1
		,rand = 220
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10301
		,name = ?T("冠军之心")
		,bid = 29905
		,num = 10
		,bind = 1
		,rand = 180
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10301
		,name = ?T("冠军之心")
		,bid = 29905
		,num = 50
		,bind = 1
		,rand = 30
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10301
		,name = ?T("冠军之心")
		,bid = 10603
		,num = 1
		,bind = 1
		,rand = 150
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(10204) ->   [	#gift_rand_data{
		id = 10204
		,name = ?T("高级礼包")
		,bid = 10110
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10204
		,name = ?T("高级礼包")
		,bid = 10111
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10204
		,name = ?T("高级礼包")
		,bid = 10112
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10204
		,name = ?T("高级礼包")
		,bid = 10113
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10204
		,name = ?T("高级礼包")
		,bid = 10114
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(10203) ->   [	#gift_rand_data{
		id = 10203
		,name = ?T("普通礼包")
		,bid = 10110
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10203
		,name = ?T("普通礼包")
		,bid = 10111
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10203
		,name = ?T("普通礼包")
		,bid = 10112
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10203
		,name = ?T("普通礼包")
		,bid = 10113
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}, 	#gift_rand_data{
		id = 10203
		,name = ?T("普通礼包")
		,bid = 10114
		,num = 1
		,bind = 1
		,rand = 100
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
	}];
rand_list(_)->[].

chose_list(39523) ->   [	#gift_chose_data{
		id = 39523
		,bid = 89010501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89020501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89030501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89040501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89050501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89060501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89070501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89080501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89090501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89100501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89110501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 11
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89120501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 12
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89130501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 13
	}, 	#gift_chose_data{
		id = 39523
		,bid = 89140501
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 14
	}];
chose_list(39522) ->   [	#gift_chose_data{
		id = 39522
		,bid = 89010301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89020301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89030301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89040301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89050301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89060301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89070301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89080301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89090301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89100301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89110301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 11
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89120301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 12
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89130301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 13
	}, 	#gift_chose_data{
		id = 39522
		,bid = 89140301
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 14
	}];
chose_list(39082) ->   [	#gift_chose_data{
		id = 39082
		,bid = 16008
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16033
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16035
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16001
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16002
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16005
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16006
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16018
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16021
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16024
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16025
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 11
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16027
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 12
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16028
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 13
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16031
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 14
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16032
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 15
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16034
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 16
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16036
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 17
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16037
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 18
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16038
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 19
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16041
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 20
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16042
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 21
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16043
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 22
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16044
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 23
	}, 	#gift_chose_data{
		id = 39082
		,bid = 16047
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 24
	}];
chose_list(39159) ->   [	#gift_chose_data{
		id = 39159
		,bid = 2050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39159
		,bid = 2050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39159
		,bid = 2050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39159
		,bid = 2050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39159
		,bid = 3050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39159
		,bid = 3050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39159
		,bid = 3050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39159
		,bid = 3050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 39159
		,bid = 13050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 39159
		,bid = 13050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}, 	#gift_chose_data{
		id = 39159
		,bid = 13050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 11
	}, 	#gift_chose_data{
		id = 39159
		,bid = 13050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 12
	}];
chose_list(39158) ->   [	#gift_chose_data{
		id = 39158
		,bid = 17210
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39158
		,bid = 17211
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}];
chose_list(39157) ->   [	#gift_chose_data{
		id = 39157
		,bid = 29105
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39157
		,bid = 29205
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39157
		,bid = 29305
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39157
		,bid = 29405
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39157
		,bid = 29505
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39156) ->   [	#gift_chose_data{
		id = 39156
		,bid = 14050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39156
		,bid = 14050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39156
		,bid = 14050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39156
		,bid = 14050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39155) ->   [	#gift_chose_data{
		id = 39155
		,bid = 13050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39155
		,bid = 13050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39155
		,bid = 13050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39155
		,bid = 13050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39154) ->   [	#gift_chose_data{
		id = 39154
		,bid = 12050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39154
		,bid = 12050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39154
		,bid = 12050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39154
		,bid = 12050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39153) ->   [	#gift_chose_data{
		id = 39153
		,bid = 11050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39153
		,bid = 11050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39153
		,bid = 11050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39153
		,bid = 11050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39152) ->   [	#gift_chose_data{
		id = 39152
		,bid = 10050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39152
		,bid = 10050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39152
		,bid = 10050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39152
		,bid = 10050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39151) ->   [	#gift_chose_data{
		id = 39151
		,bid = 9050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39151
		,bid = 9050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39151
		,bid = 9050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39151
		,bid = 9050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39150) ->   [	#gift_chose_data{
		id = 39150
		,bid = 8050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39150
		,bid = 8050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39150
		,bid = 8050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39150
		,bid = 8050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39149) ->   [	#gift_chose_data{
		id = 39149
		,bid = 7050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39149
		,bid = 7050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39149
		,bid = 7050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39149
		,bid = 7050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39148) ->   [	#gift_chose_data{
		id = 39148
		,bid = 6050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39148
		,bid = 6050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39148
		,bid = 6050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39148
		,bid = 6050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39147) ->   [	#gift_chose_data{
		id = 39147
		,bid = 5050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39147
		,bid = 5050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39147
		,bid = 5050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39147
		,bid = 5050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39146) ->   [	#gift_chose_data{
		id = 39146
		,bid = 4050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39146
		,bid = 4050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39146
		,bid = 4050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39146
		,bid = 4050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39145) ->   [	#gift_chose_data{
		id = 39145
		,bid = 3050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39145
		,bid = 3050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39145
		,bid = 3050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39145
		,bid = 3050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39144) ->   [	#gift_chose_data{
		id = 39144
		,bid = 2050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39144
		,bid = 2050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39144
		,bid = 2050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39144
		,bid = 2050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39143) ->   [	#gift_chose_data{
		id = 39143
		,bid = 1050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39143
		,bid = 1050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39143
		,bid = 1050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39143
		,bid = 1050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39142) ->   [	#gift_chose_data{
		id = 39142
		,bid = 14040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39142
		,bid = 14040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39142
		,bid = 14040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39142
		,bid = 14040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39141) ->   [	#gift_chose_data{
		id = 39141
		,bid = 13040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39141
		,bid = 13040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39141
		,bid = 13040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39141
		,bid = 13040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39140) ->   [	#gift_chose_data{
		id = 39140
		,bid = 12040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39140
		,bid = 12040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39140
		,bid = 12040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39140
		,bid = 12040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39139) ->   [	#gift_chose_data{
		id = 39139
		,bid = 11040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39139
		,bid = 11040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39139
		,bid = 11040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39139
		,bid = 11040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39138) ->   [	#gift_chose_data{
		id = 39138
		,bid = 10040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39138
		,bid = 10040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39138
		,bid = 10040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39138
		,bid = 10040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39137) ->   [	#gift_chose_data{
		id = 39137
		,bid = 9040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39137
		,bid = 9040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39137
		,bid = 9040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39137
		,bid = 9040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39136) ->   [	#gift_chose_data{
		id = 39136
		,bid = 8040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39136
		,bid = 8040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39136
		,bid = 8040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39136
		,bid = 8040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39135) ->   [	#gift_chose_data{
		id = 39135
		,bid = 7040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39135
		,bid = 7040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39135
		,bid = 7040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39135
		,bid = 7040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39134) ->   [	#gift_chose_data{
		id = 39134
		,bid = 6040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39134
		,bid = 6040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39134
		,bid = 6040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39134
		,bid = 6040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39133) ->   [	#gift_chose_data{
		id = 39133
		,bid = 5040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39133
		,bid = 5040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39133
		,bid = 5040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39133
		,bid = 5040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39132) ->   [	#gift_chose_data{
		id = 39132
		,bid = 4040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39132
		,bid = 4040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39132
		,bid = 4040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39132
		,bid = 4040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39131) ->   [	#gift_chose_data{
		id = 39131
		,bid = 3040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39131
		,bid = 3040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39131
		,bid = 3040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39131
		,bid = 3040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39130) ->   [	#gift_chose_data{
		id = 39130
		,bid = 2040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39130
		,bid = 2040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39130
		,bid = 2040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39130
		,bid = 2040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39129) ->   [	#gift_chose_data{
		id = 39129
		,bid = 1040201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39129
		,bid = 1040202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39129
		,bid = 1040203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39129
		,bid = 1040204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39128) ->   [	#gift_chose_data{
		id = 39128
		,bid = 14030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39128
		,bid = 14030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39128
		,bid = 14030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39128
		,bid = 14030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39127) ->   [	#gift_chose_data{
		id = 39127
		,bid = 13030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39127
		,bid = 13030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39127
		,bid = 13030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39127
		,bid = 13030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39126) ->   [	#gift_chose_data{
		id = 39126
		,bid = 12030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39126
		,bid = 12030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39126
		,bid = 12030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39126
		,bid = 12030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39125) ->   [	#gift_chose_data{
		id = 39125
		,bid = 11030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39125
		,bid = 11030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39125
		,bid = 11030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39125
		,bid = 11030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39124) ->   [	#gift_chose_data{
		id = 39124
		,bid = 10030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39124
		,bid = 10030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39124
		,bid = 10030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39124
		,bid = 10030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39123) ->   [	#gift_chose_data{
		id = 39123
		,bid = 9030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39123
		,bid = 9030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39123
		,bid = 9030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39123
		,bid = 9030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39122) ->   [	#gift_chose_data{
		id = 39122
		,bid = 8030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39122
		,bid = 8030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39122
		,bid = 8030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39122
		,bid = 8030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39121) ->   [	#gift_chose_data{
		id = 39121
		,bid = 7030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39121
		,bid = 7030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39121
		,bid = 7030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39121
		,bid = 7030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39120) ->   [	#gift_chose_data{
		id = 39120
		,bid = 6030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39120
		,bid = 6030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39120
		,bid = 6030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39120
		,bid = 6030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39119) ->   [	#gift_chose_data{
		id = 39119
		,bid = 5030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39119
		,bid = 5030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39119
		,bid = 5030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39119
		,bid = 5030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39118) ->   [	#gift_chose_data{
		id = 39118
		,bid = 4030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39118
		,bid = 4030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39118
		,bid = 4030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39118
		,bid = 4030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39117) ->   [	#gift_chose_data{
		id = 39117
		,bid = 3030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39117
		,bid = 3030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39117
		,bid = 3030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39117
		,bid = 3030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39116) ->   [	#gift_chose_data{
		id = 39116
		,bid = 2030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39116
		,bid = 2030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39116
		,bid = 2030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39116
		,bid = 2030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39115) ->   [	#gift_chose_data{
		id = 39115
		,bid = 1030201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39115
		,bid = 1030202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39115
		,bid = 1030203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39115
		,bid = 1030204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39114) ->   [	#gift_chose_data{
		id = 39114
		,bid = 14020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39114
		,bid = 14020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39114
		,bid = 14020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39114
		,bid = 14020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39113) ->   [	#gift_chose_data{
		id = 39113
		,bid = 13020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39113
		,bid = 13020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39113
		,bid = 13020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39113
		,bid = 13020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39112) ->   [	#gift_chose_data{
		id = 39112
		,bid = 12020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39112
		,bid = 12020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39112
		,bid = 12020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39112
		,bid = 12020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39111) ->   [	#gift_chose_data{
		id = 39111
		,bid = 11020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39111
		,bid = 11020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39111
		,bid = 11020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39111
		,bid = 11020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39110) ->   [	#gift_chose_data{
		id = 39110
		,bid = 10020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39110
		,bid = 10020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39110
		,bid = 10020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39110
		,bid = 10020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39109) ->   [	#gift_chose_data{
		id = 39109
		,bid = 9020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39109
		,bid = 9020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39109
		,bid = 9020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39109
		,bid = 9020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39108) ->   [	#gift_chose_data{
		id = 39108
		,bid = 8020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39108
		,bid = 8020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39108
		,bid = 8020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39108
		,bid = 8020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39107) ->   [	#gift_chose_data{
		id = 39107
		,bid = 7020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39107
		,bid = 7020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39107
		,bid = 7020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39107
		,bid = 7020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39106) ->   [	#gift_chose_data{
		id = 39106
		,bid = 6020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39106
		,bid = 6020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39106
		,bid = 6020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39106
		,bid = 6020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39105) ->   [	#gift_chose_data{
		id = 39105
		,bid = 5020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39105
		,bid = 5020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39105
		,bid = 5020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39105
		,bid = 5020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39104) ->   [	#gift_chose_data{
		id = 39104
		,bid = 4020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39104
		,bid = 4020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39104
		,bid = 4020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39104
		,bid = 4020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39103) ->   [	#gift_chose_data{
		id = 39103
		,bid = 3020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39103
		,bid = 3020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39103
		,bid = 3020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39103
		,bid = 3020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39102) ->   [	#gift_chose_data{
		id = 39102
		,bid = 2020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39102
		,bid = 2020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39102
		,bid = 2020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39102
		,bid = 2020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39101) ->   [	#gift_chose_data{
		id = 39101
		,bid = 1020201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39101
		,bid = 1020202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39101
		,bid = 1020203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39101
		,bid = 1020204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39100) ->   [	#gift_chose_data{
		id = 39100
		,bid = 40111
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39100
		,bid = 40211
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39100
		,bid = 40311
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39100
		,bid = 40411
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39099) ->   [	#gift_chose_data{
		id = 39099
		,bid = 40112
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39099
		,bid = 40212
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39099
		,bid = 40312
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39099
		,bid = 40412
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39098) ->   [	#gift_chose_data{
		id = 39098
		,bid = 40113
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39098
		,bid = 40213
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39098
		,bid = 40313
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39098
		,bid = 40413
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39097) ->   [	#gift_chose_data{
		id = 39097
		,bid = 40114
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39097
		,bid = 40214
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39097
		,bid = 40314
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39097
		,bid = 40414
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39096) ->   [	#gift_chose_data{
		id = 39096
		,bid = 40115
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39096
		,bid = 40215
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39096
		,bid = 40315
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39096
		,bid = 40415
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39095) ->   [	#gift_chose_data{
		id = 39095
		,bid = 40116
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39095
		,bid = 40216
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39095
		,bid = 40316
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39095
		,bid = 40416
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39164) ->   [	#gift_chose_data{
		id = 39164
		,bid = 29105
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39164
		,bid = 29205
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39164
		,bid = 29305
		,num = 50
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}];
chose_list(39165) ->   [	#gift_chose_data{
		id = 39165
		,bid = 25411
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39165
		,bid = 28409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39165
		,bid = 27408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39165
		,bid = 26411
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39165
		,bid = 24401
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39162) ->   [	#gift_chose_data{
		id = 39162
		,bid = 28407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39162
		,bid = 24409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39162
		,bid = 25406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39162
		,bid = 26407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39162
		,bid = 27409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39162
		,bid = 28402
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}];
chose_list(39161) ->   [	#gift_chose_data{
		id = 39161
		,bid = 24411
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39161
		,bid = 25407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39161
		,bid = 26406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39161
		,bid = 27407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39161
		,bid = 28403
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39027) ->   [	#gift_chose_data{
		id = 39027
		,bid = 27405
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39027
		,bid = 28408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39027
		,bid = 24410
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39027
		,bid = 25409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39027
		,bid = 26408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39094) ->   [	#gift_chose_data{
		id = 39094
		,bid = 26411
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39094
		,bid = 27406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39094
		,bid = 28409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39094
		,bid = 24404
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39094
		,bid = 25408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39081) ->   [	#gift_chose_data{
		id = 39081
		,bid = 10450
		,num = 3000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39081
		,bid = 39082
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 0
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39081
		,bid = 72001
		,num = 300
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39081
		,bid = 72002
		,num = 15
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39081
		,bid = 17009
		,num = 200
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 0
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39081
		,bid = 17011
		,num = 20
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39081
		,bid = 32
		,num = 300000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39081
		,bid = 10001
		,num = 6000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39079) ->   [	#gift_chose_data{
		id = 39079
		,bid = 10450
		,num = 3000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39079
		,bid = 39082
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39079
		,bid = 72001
		,num = 300
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39079
		,bid = 72002
		,num = 15
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39079
		,bid = 32
		,num = 300000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39079
		,bid = 10001
		,num = 6000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39078) ->   [	#gift_chose_data{
		id = 39078
		,bid = 23001
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23004
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23007
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23010
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23013
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23016
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23019
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23025
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23028
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23031
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23034
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 11
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23037
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 12
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23040
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 13
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23022
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 14
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23043
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 15
	}, 	#gift_chose_data{
		id = 39078
		,bid = 23046
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 16
	}];
chose_list(39067) ->   [	#gift_chose_data{
		id = 39067
		,bid = 113001
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39067
		,bid = 113002
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39067
		,bid = 113003
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39067
		,bid = 113005
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39067
		,bid = 113006
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39056) ->   [	#gift_chose_data{
		id = 39056
		,bid = 113001
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39056
		,bid = 113002
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39056
		,bid = 113003
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39056
		,bid = 113004
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39056
		,bid = 113005
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39056
		,bid = 113006
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39056
		,bid = 113007
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39056
		,bid = 113008
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}];
chose_list(39058) ->   [	#gift_chose_data{
		id = 39058
		,bid = 9050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39058
		,bid = 9050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39058
		,bid = 9050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39058
		,bid = 9050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39058
		,bid = 10050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39058
		,bid = 10050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39058
		,bid = 10050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39058
		,bid = 10050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 39058
		,bid = 11050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 39058
		,bid = 11050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}, 	#gift_chose_data{
		id = 39058
		,bid = 11050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 11
	}, 	#gift_chose_data{
		id = 39058
		,bid = 11050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 12
	}, 	#gift_chose_data{
		id = 39058
		,bid = 12050201
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 13
	}, 	#gift_chose_data{
		id = 39058
		,bid = 12050202
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 14
	}, 	#gift_chose_data{
		id = 39058
		,bid = 12050203
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 15
	}, 	#gift_chose_data{
		id = 39058
		,bid = 12050204
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 16
	}];
chose_list(16202) ->   [	#gift_chose_data{
		id = 16202
		,bid = 16101
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 16202
		,bid = 16102
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 16202
		,bid = 16103
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 16202
		,bid = 16104
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 16202
		,bid = 16105
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 16202
		,bid = 16106
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 16202
		,bid = 16107
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 16202
		,bid = 16108
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}];
chose_list(39090) ->   [	#gift_chose_data{
		id = 39090
		,bid = 28407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39090
		,bid = 27408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39090
		,bid = 26410
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39090
		,bid = 24401
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39090
		,bid = 25410
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39060) ->   [	#gift_chose_data{
		id = 39060
		,bid = 25409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39060
		,bid = 27408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39060
		,bid = 28408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}];
chose_list(39040) ->   [	#gift_chose_data{
		id = 39040
		,bid = 24401
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39040
		,bid = 24404
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39040
		,bid = 24409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39040
		,bid = 25406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39040
		,bid = 25407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 39040
		,bid = 25408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 39040
		,bid = 25409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 39040
		,bid = 26406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 39040
		,bid = 26407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 39040
		,bid = 26408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}];
chose_list(39039) ->   [	#gift_chose_data{
		id = 39039
		,bid = 27407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39039
		,bid = 28407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39039
		,bid = 24409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39039
		,bid = 25407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 39039
		,bid = 26407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39517) ->   [	#gift_chose_data{
		id = 39517
		,bid = 39518
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39517
		,bid = 39519
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}];
chose_list(39513) ->   [	#gift_chose_data{
		id = 39513
		,bid = 39514
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39513
		,bid = 39515
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39513
		,bid = 39516
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}];
chose_list(39509) ->   [	#gift_chose_data{
		id = 39509
		,bid = 39510
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39509
		,bid = 39511
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39509
		,bid = 39512
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}];
chose_list(39505) ->   [	#gift_chose_data{
		id = 39505
		,bid = 39506
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39505
		,bid = 39507
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39505
		,bid = 39508
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}];
chose_list(39501) ->   [	#gift_chose_data{
		id = 39501
		,bid = 39502
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39501
		,bid = 39503
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39501
		,bid = 39504
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}];
chose_list(39497) ->   [	#gift_chose_data{
		id = 39497
		,bid = 39498
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39497
		,bid = 39499
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39497
		,bid = 39500
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}];
chose_list(39493) ->   [	#gift_chose_data{
		id = 39493
		,bid = 39494
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39493
		,bid = 39495
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39493
		,bid = 39496
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}];
chose_list(60204) ->   [	#gift_chose_data{
		id = 60204
		,bid = 24402
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 60204
		,bid = 24405
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 60204
		,bid = 24406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 60204
		,bid = 24407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 60204
		,bid = 24408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 60204
		,bid = 25400
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}, 	#gift_chose_data{
		id = 60204
		,bid = 25401
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 8
	}, 	#gift_chose_data{
		id = 60204
		,bid = 25402
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 9
	}, 	#gift_chose_data{
		id = 60204
		,bid = 25404
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 10
	}, 	#gift_chose_data{
		id = 60204
		,bid = 25405
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 11
	}, 	#gift_chose_data{
		id = 60204
		,bid = 26400
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 12
	}, 	#gift_chose_data{
		id = 60204
		,bid = 26402
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 13
	}, 	#gift_chose_data{
		id = 60204
		,bid = 26403
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 14
	}, 	#gift_chose_data{
		id = 60204
		,bid = 26404
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 15
	}, 	#gift_chose_data{
		id = 60204
		,bid = 26405
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 16
	}];
chose_list(60203) ->   [	#gift_chose_data{
		id = 60203
		,bid = 24401
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 60203
		,bid = 24404
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 60203
		,bid = 24409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}];
chose_list(60202) ->   [	#gift_chose_data{
		id = 60202
		,bid = 24409
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 60202
		,bid = 25408
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 60202
		,bid = 26407
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}];
chose_list(60201) ->   [	#gift_chose_data{
		id = 60201
		,bid = 24400
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 60201
		,bid = 25406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 60201
		,bid = 26406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}];
chose_list(17009) ->   [	#gift_chose_data{
		id = 17009
		,bid = 17001
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 17009
		,bid = 17002
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 17009
		,bid = 17003
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 17009
		,bid = 17004
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 17009
		,bid = 17005
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}];
chose_list(39009) ->   [	#gift_chose_data{
		id = 39009
		,bid = 10450
		,num = 4000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39009
		,bid = 72001
		,num = 265
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39009
		,bid = 10001
		,num = 4000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39009
		,bid = 14002
		,num = 400
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(39008) ->   [	#gift_chose_data{
		id = 39008
		,bid = 10450
		,num = 2000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 39008
		,bid = 72001
		,num = 130
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 39008
		,bid = 10001
		,num = 2000
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 39008
		,bid = 14002
		,num = 200
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(10402) ->   [	#gift_chose_data{
		id = 10402
		,bid = 10403
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 10402
		,bid = 10404
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 10402
		,bid = 10405
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 10402
		,bid = 10406
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(35001) ->   [	#gift_chose_data{
		id = 35001
		,bid = 20027
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 35001
		,bid = 20030
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}];
chose_list(30401) ->   [	#gift_chose_data{
		id = 30401
		,bid = 10110
		,num = 5
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 30401
		,bid = 10111
		,num = 5
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 30401
		,bid = 10112
		,num = 5
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 30401
		,bid = 10113
		,num = 5
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}, 	#gift_chose_data{
		id = 30401
		,bid = 10114
		,num = 5
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 5
	}, 	#gift_chose_data{
		id = 30401
		,bid = 10115
		,num = 5
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 6
	}, 	#gift_chose_data{
		id = 30401
		,bid = 10116
		,num = 5
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 7
	}];
chose_list(30019) ->   [	#gift_chose_data{
		id = 30019
		,bid = 30020
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 30019
		,bid = 30021
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 30019
		,bid = 30022
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 30019
		,bid = 30023
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(30015) ->   [	#gift_chose_data{
		id = 30015
		,bid = 30016
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 30015
		,bid = 30017
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 30015
		,bid = 30018
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}];
chose_list(30010) ->   [	#gift_chose_data{
		id = 30010
		,bid = 30011
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 1
	}, 	#gift_chose_data{
		id = 30010
		,bid = 30012
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 2
	}, 	#gift_chose_data{
		id = 30010
		,bid = 30013
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 3
	}, 	#gift_chose_data{
		id = 30010
		,bid = 30014
		,num = 1
		,bind = 1
		,career = 0
		,sex = 2
		,min_lev = 1
		,max_lev = 999
		,auto_open = 1
		,sort_id = 4
	}];
chose_list(_)->[].

sort_id_list({39523, 14}) ->   [89140501];
sort_id_list({39523, 13}) ->   [89130501];
sort_id_list({39523, 12}) ->   [89120501];
sort_id_list({39523, 11}) ->   [89110501];
sort_id_list({39523, 10}) ->   [89100501];
sort_id_list({39523, 9}) ->   [89090501];
sort_id_list({39523, 8}) ->   [89080501];
sort_id_list({39523, 7}) ->   [89070501];
sort_id_list({39523, 6}) ->   [89060501];
sort_id_list({39523, 5}) ->   [89050501];
sort_id_list({39523, 4}) ->   [89040501];
sort_id_list({39523, 3}) ->   [89030501];
sort_id_list({39523, 2}) ->   [89020501];
sort_id_list({39523, 1}) ->   [89010501];
sort_id_list({39522, 14}) ->   [89140301];
sort_id_list({39522, 13}) ->   [89130301];
sort_id_list({39522, 12}) ->   [89120301];
sort_id_list({39522, 11}) ->   [89110301];
sort_id_list({39522, 10}) ->   [89100301];
sort_id_list({39522, 9}) ->   [89090301];
sort_id_list({39522, 8}) ->   [89080301];
sort_id_list({39522, 7}) ->   [89070301];
sort_id_list({39522, 6}) ->   [89060301];
sort_id_list({39522, 5}) ->   [89050301];
sort_id_list({39522, 4}) ->   [89040301];
sort_id_list({39522, 3}) ->   [89030301];
sort_id_list({39522, 2}) ->   [89020301];
sort_id_list({39522, 1}) ->   [89010301];
sort_id_list({39082, 24}) ->   [16047];
sort_id_list({39082, 23}) ->   [16044];
sort_id_list({39082, 22}) ->   [16043];
sort_id_list({39082, 21}) ->   [16042];
sort_id_list({39082, 20}) ->   [16041];
sort_id_list({39082, 19}) ->   [16038];
sort_id_list({39082, 18}) ->   [16037];
sort_id_list({39082, 17}) ->   [16036];
sort_id_list({39082, 16}) ->   [16034];
sort_id_list({39082, 15}) ->   [16032];
sort_id_list({39082, 14}) ->   [16031];
sort_id_list({39082, 13}) ->   [16028];
sort_id_list({39082, 12}) ->   [16027];
sort_id_list({39082, 11}) ->   [16025];
sort_id_list({39082, 10}) ->   [16024];
sort_id_list({39082, 9}) ->   [16021];
sort_id_list({39082, 8}) ->   [16018];
sort_id_list({39082, 7}) ->   [16006];
sort_id_list({39082, 6}) ->   [16005];
sort_id_list({39082, 5}) ->   [16002];
sort_id_list({39082, 4}) ->   [16001];
sort_id_list({39082, 3}) ->   [16035];
sort_id_list({39082, 2}) ->   [16033];
sort_id_list({39082, 1}) ->   [16008];
sort_id_list({39159, 12}) ->   [13050204];
sort_id_list({39159, 11}) ->   [13050203];
sort_id_list({39159, 10}) ->   [13050202];
sort_id_list({39159, 9}) ->   [13050201];
sort_id_list({39159, 8}) ->   [3050204];
sort_id_list({39159, 7}) ->   [3050203];
sort_id_list({39159, 6}) ->   [3050202];
sort_id_list({39159, 5}) ->   [3050201];
sort_id_list({39159, 4}) ->   [2050204];
sort_id_list({39159, 3}) ->   [2050203];
sort_id_list({39159, 2}) ->   [2050202];
sort_id_list({39159, 1}) ->   [2050201];
sort_id_list({39158, 2}) ->   [17211];
sort_id_list({39158, 1}) ->   [17210];
sort_id_list({39157, 5}) ->   [29505];
sort_id_list({39157, 4}) ->   [29405];
sort_id_list({39157, 3}) ->   [29305];
sort_id_list({39157, 2}) ->   [29205];
sort_id_list({39157, 1}) ->   [29105];
sort_id_list({39156, 4}) ->   [14050204];
sort_id_list({39156, 3}) ->   [14050203];
sort_id_list({39156, 2}) ->   [14050202];
sort_id_list({39156, 1}) ->   [14050201];
sort_id_list({39155, 4}) ->   [13050204];
sort_id_list({39155, 3}) ->   [13050203];
sort_id_list({39155, 2}) ->   [13050202];
sort_id_list({39155, 1}) ->   [13050201];
sort_id_list({39154, 4}) ->   [12050204];
sort_id_list({39154, 3}) ->   [12050203];
sort_id_list({39154, 2}) ->   [12050202];
sort_id_list({39154, 1}) ->   [12050201];
sort_id_list({39153, 4}) ->   [11050204];
sort_id_list({39153, 3}) ->   [11050203];
sort_id_list({39153, 2}) ->   [11050202];
sort_id_list({39153, 1}) ->   [11050201];
sort_id_list({39152, 4}) ->   [10050204];
sort_id_list({39152, 3}) ->   [10050203];
sort_id_list({39152, 2}) ->   [10050202];
sort_id_list({39152, 1}) ->   [10050201];
sort_id_list({39151, 4}) ->   [9050204];
sort_id_list({39151, 3}) ->   [9050203];
sort_id_list({39151, 2}) ->   [9050202];
sort_id_list({39151, 1}) ->   [9050201];
sort_id_list({39150, 4}) ->   [8050204];
sort_id_list({39150, 3}) ->   [8050203];
sort_id_list({39150, 2}) ->   [8050202];
sort_id_list({39150, 1}) ->   [8050201];
sort_id_list({39149, 4}) ->   [7050204];
sort_id_list({39149, 3}) ->   [7050203];
sort_id_list({39149, 2}) ->   [7050202];
sort_id_list({39149, 1}) ->   [7050201];
sort_id_list({39148, 4}) ->   [6050204];
sort_id_list({39148, 3}) ->   [6050203];
sort_id_list({39148, 2}) ->   [6050202];
sort_id_list({39148, 1}) ->   [6050201];
sort_id_list({39147, 4}) ->   [5050204];
sort_id_list({39147, 3}) ->   [5050203];
sort_id_list({39147, 2}) ->   [5050202];
sort_id_list({39147, 1}) ->   [5050201];
sort_id_list({39146, 4}) ->   [4050204];
sort_id_list({39146, 3}) ->   [4050203];
sort_id_list({39146, 2}) ->   [4050202];
sort_id_list({39146, 1}) ->   [4050201];
sort_id_list({39145, 4}) ->   [3050204];
sort_id_list({39145, 3}) ->   [3050203];
sort_id_list({39145, 2}) ->   [3050202];
sort_id_list({39145, 1}) ->   [3050201];
sort_id_list({39144, 4}) ->   [2050204];
sort_id_list({39144, 3}) ->   [2050203];
sort_id_list({39144, 2}) ->   [2050202];
sort_id_list({39144, 1}) ->   [2050201];
sort_id_list({39143, 4}) ->   [1050204];
sort_id_list({39143, 3}) ->   [1050203];
sort_id_list({39143, 2}) ->   [1050202];
sort_id_list({39143, 1}) ->   [1050201];
sort_id_list({39142, 4}) ->   [14040204];
sort_id_list({39142, 3}) ->   [14040203];
sort_id_list({39142, 2}) ->   [14040202];
sort_id_list({39142, 1}) ->   [14040201];
sort_id_list({39141, 4}) ->   [13040204];
sort_id_list({39141, 3}) ->   [13040203];
sort_id_list({39141, 2}) ->   [13040202];
sort_id_list({39141, 1}) ->   [13040201];
sort_id_list({39140, 4}) ->   [12040204];
sort_id_list({39140, 3}) ->   [12040203];
sort_id_list({39140, 2}) ->   [12040202];
sort_id_list({39140, 1}) ->   [12040201];
sort_id_list({39139, 4}) ->   [11040204];
sort_id_list({39139, 3}) ->   [11040203];
sort_id_list({39139, 2}) ->   [11040202];
sort_id_list({39139, 1}) ->   [11040201];
sort_id_list({39138, 4}) ->   [10040204];
sort_id_list({39138, 3}) ->   [10040203];
sort_id_list({39138, 2}) ->   [10040202];
sort_id_list({39138, 1}) ->   [10040201];
sort_id_list({39137, 4}) ->   [9040204];
sort_id_list({39137, 3}) ->   [9040203];
sort_id_list({39137, 2}) ->   [9040202];
sort_id_list({39137, 1}) ->   [9040201];
sort_id_list({39136, 4}) ->   [8040204];
sort_id_list({39136, 3}) ->   [8040203];
sort_id_list({39136, 2}) ->   [8040202];
sort_id_list({39136, 1}) ->   [8040201];
sort_id_list({39135, 4}) ->   [7040204];
sort_id_list({39135, 3}) ->   [7040203];
sort_id_list({39135, 2}) ->   [7040202];
sort_id_list({39135, 1}) ->   [7040201];
sort_id_list({39134, 4}) ->   [6040204];
sort_id_list({39134, 3}) ->   [6040203];
sort_id_list({39134, 2}) ->   [6040202];
sort_id_list({39134, 1}) ->   [6040201];
sort_id_list({39133, 4}) ->   [5040204];
sort_id_list({39133, 3}) ->   [5040203];
sort_id_list({39133, 2}) ->   [5040202];
sort_id_list({39133, 1}) ->   [5040201];
sort_id_list({39132, 4}) ->   [4040204];
sort_id_list({39132, 3}) ->   [4040203];
sort_id_list({39132, 2}) ->   [4040202];
sort_id_list({39132, 1}) ->   [4040201];
sort_id_list({39131, 4}) ->   [3040204];
sort_id_list({39131, 3}) ->   [3040203];
sort_id_list({39131, 2}) ->   [3040202];
sort_id_list({39131, 1}) ->   [3040201];
sort_id_list({39130, 4}) ->   [2040204];
sort_id_list({39130, 3}) ->   [2040203];
sort_id_list({39130, 2}) ->   [2040202];
sort_id_list({39130, 1}) ->   [2040201];
sort_id_list({39129, 4}) ->   [1040204];
sort_id_list({39129, 3}) ->   [1040203];
sort_id_list({39129, 2}) ->   [1040202];
sort_id_list({39129, 1}) ->   [1040201];
sort_id_list({39128, 4}) ->   [14030204];
sort_id_list({39128, 3}) ->   [14030203];
sort_id_list({39128, 2}) ->   [14030202];
sort_id_list({39128, 1}) ->   [14030201];
sort_id_list({39127, 4}) ->   [13030204];
sort_id_list({39127, 3}) ->   [13030203];
sort_id_list({39127, 2}) ->   [13030202];
sort_id_list({39127, 1}) ->   [13030201];
sort_id_list({39126, 4}) ->   [12030204];
sort_id_list({39126, 3}) ->   [12030203];
sort_id_list({39126, 2}) ->   [12030202];
sort_id_list({39126, 1}) ->   [12030201];
sort_id_list({39125, 4}) ->   [11030204];
sort_id_list({39125, 3}) ->   [11030203];
sort_id_list({39125, 2}) ->   [11030202];
sort_id_list({39125, 1}) ->   [11030201];
sort_id_list({39124, 4}) ->   [10030204];
sort_id_list({39124, 3}) ->   [10030203];
sort_id_list({39124, 2}) ->   [10030202];
sort_id_list({39124, 1}) ->   [10030201];
sort_id_list({39123, 4}) ->   [9030204];
sort_id_list({39123, 3}) ->   [9030203];
sort_id_list({39123, 2}) ->   [9030202];
sort_id_list({39123, 1}) ->   [9030201];
sort_id_list({39122, 4}) ->   [8030204];
sort_id_list({39122, 3}) ->   [8030203];
sort_id_list({39122, 2}) ->   [8030202];
sort_id_list({39122, 1}) ->   [8030201];
sort_id_list({39121, 4}) ->   [7030204];
sort_id_list({39121, 3}) ->   [7030203];
sort_id_list({39121, 2}) ->   [7030202];
sort_id_list({39121, 1}) ->   [7030201];
sort_id_list({39120, 4}) ->   [6030204];
sort_id_list({39120, 3}) ->   [6030203];
sort_id_list({39120, 2}) ->   [6030202];
sort_id_list({39120, 1}) ->   [6030201];
sort_id_list({39119, 4}) ->   [5030204];
sort_id_list({39119, 3}) ->   [5030203];
sort_id_list({39119, 2}) ->   [5030202];
sort_id_list({39119, 1}) ->   [5030201];
sort_id_list({39118, 4}) ->   [4030204];
sort_id_list({39118, 3}) ->   [4030203];
sort_id_list({39118, 2}) ->   [4030202];
sort_id_list({39118, 1}) ->   [4030201];
sort_id_list({39117, 4}) ->   [3030204];
sort_id_list({39117, 3}) ->   [3030203];
sort_id_list({39117, 2}) ->   [3030202];
sort_id_list({39117, 1}) ->   [3030201];
sort_id_list({39116, 4}) ->   [2030204];
sort_id_list({39116, 3}) ->   [2030203];
sort_id_list({39116, 2}) ->   [2030202];
sort_id_list({39116, 1}) ->   [2030201];
sort_id_list({39115, 4}) ->   [1030204];
sort_id_list({39115, 3}) ->   [1030203];
sort_id_list({39115, 2}) ->   [1030202];
sort_id_list({39115, 1}) ->   [1030201];
sort_id_list({39114, 4}) ->   [14020204];
sort_id_list({39114, 3}) ->   [14020203];
sort_id_list({39114, 2}) ->   [14020202];
sort_id_list({39114, 1}) ->   [14020201];
sort_id_list({39113, 4}) ->   [13020204];
sort_id_list({39113, 3}) ->   [13020203];
sort_id_list({39113, 2}) ->   [13020202];
sort_id_list({39113, 1}) ->   [13020201];
sort_id_list({39112, 4}) ->   [12020204];
sort_id_list({39112, 3}) ->   [12020203];
sort_id_list({39112, 2}) ->   [12020202];
sort_id_list({39112, 1}) ->   [12020201];
sort_id_list({39111, 4}) ->   [11020204];
sort_id_list({39111, 3}) ->   [11020203];
sort_id_list({39111, 2}) ->   [11020202];
sort_id_list({39111, 1}) ->   [11020201];
sort_id_list({39110, 4}) ->   [10020204];
sort_id_list({39110, 3}) ->   [10020203];
sort_id_list({39110, 2}) ->   [10020202];
sort_id_list({39110, 1}) ->   [10020201];
sort_id_list({39109, 4}) ->   [9020204];
sort_id_list({39109, 3}) ->   [9020203];
sort_id_list({39109, 2}) ->   [9020202];
sort_id_list({39109, 1}) ->   [9020201];
sort_id_list({39108, 4}) ->   [8020204];
sort_id_list({39108, 3}) ->   [8020203];
sort_id_list({39108, 2}) ->   [8020202];
sort_id_list({39108, 1}) ->   [8020201];
sort_id_list({39107, 4}) ->   [7020204];
sort_id_list({39107, 3}) ->   [7020203];
sort_id_list({39107, 2}) ->   [7020202];
sort_id_list({39107, 1}) ->   [7020201];
sort_id_list({39106, 4}) ->   [6020204];
sort_id_list({39106, 3}) ->   [6020203];
sort_id_list({39106, 2}) ->   [6020202];
sort_id_list({39106, 1}) ->   [6020201];
sort_id_list({39105, 4}) ->   [5020204];
sort_id_list({39105, 3}) ->   [5020203];
sort_id_list({39105, 2}) ->   [5020202];
sort_id_list({39105, 1}) ->   [5020201];
sort_id_list({39104, 4}) ->   [4020204];
sort_id_list({39104, 3}) ->   [4020203];
sort_id_list({39104, 2}) ->   [4020202];
sort_id_list({39104, 1}) ->   [4020201];
sort_id_list({39103, 4}) ->   [3020204];
sort_id_list({39103, 3}) ->   [3020203];
sort_id_list({39103, 2}) ->   [3020202];
sort_id_list({39103, 1}) ->   [3020201];
sort_id_list({39102, 4}) ->   [2020204];
sort_id_list({39102, 3}) ->   [2020203];
sort_id_list({39102, 2}) ->   [2020202];
sort_id_list({39102, 1}) ->   [2020201];
sort_id_list({39101, 4}) ->   [1020204];
sort_id_list({39101, 3}) ->   [1020203];
sort_id_list({39101, 2}) ->   [1020202];
sort_id_list({39101, 1}) ->   [1020201];
sort_id_list({39100, 4}) ->   [40411];
sort_id_list({39100, 3}) ->   [40311];
sort_id_list({39100, 2}) ->   [40211];
sort_id_list({39100, 1}) ->   [40111];
sort_id_list({39099, 4}) ->   [40412];
sort_id_list({39099, 3}) ->   [40312];
sort_id_list({39099, 2}) ->   [40212];
sort_id_list({39099, 1}) ->   [40112];
sort_id_list({39098, 4}) ->   [40413];
sort_id_list({39098, 3}) ->   [40313];
sort_id_list({39098, 2}) ->   [40213];
sort_id_list({39098, 1}) ->   [40113];
sort_id_list({39097, 4}) ->   [40414];
sort_id_list({39097, 3}) ->   [40314];
sort_id_list({39097, 2}) ->   [40214];
sort_id_list({39097, 1}) ->   [40114];
sort_id_list({39096, 4}) ->   [40415];
sort_id_list({39096, 3}) ->   [40315];
sort_id_list({39096, 2}) ->   [40215];
sort_id_list({39096, 1}) ->   [40115];
sort_id_list({39095, 4}) ->   [40416];
sort_id_list({39095, 3}) ->   [40316];
sort_id_list({39095, 2}) ->   [40216];
sort_id_list({39095, 1}) ->   [40116];
sort_id_list({39164, 3}) ->   [29305];
sort_id_list({39164, 2}) ->   [29205];
sort_id_list({39164, 1}) ->   [29105];
sort_id_list({39165, 5}) ->   [24401];
sort_id_list({39165, 4}) ->   [26411];
sort_id_list({39165, 3}) ->   [27408];
sort_id_list({39165, 2}) ->   [28409];
sort_id_list({39165, 1}) ->   [25411];
sort_id_list({39162, 3}) ->   [28402];
sort_id_list({39162, 2}) ->   [27409];
sort_id_list({39162, 6}) ->   [26407];
sort_id_list({39162, 5}) ->   [25406];
sort_id_list({39162, 4}) ->   [24409];
sort_id_list({39162, 1}) ->   [28407];
sort_id_list({39161, 5}) ->   [28403];
sort_id_list({39161, 4}) ->   [27407];
sort_id_list({39161, 3}) ->   [26406];
sort_id_list({39161, 2}) ->   [25407];
sort_id_list({39161, 1}) ->   [24411];
sort_id_list({39027, 5}) ->   [26408];
sort_id_list({39027, 4}) ->   [25409];
sort_id_list({39027, 3}) ->   [24410];
sort_id_list({39027, 2}) ->   [28408];
sort_id_list({39027, 1}) ->   [27405];
sort_id_list({39094, 5}) ->   [25408];
sort_id_list({39094, 4}) ->   [24404];
sort_id_list({39094, 3}) ->   [28409];
sort_id_list({39094, 2}) ->   [27406];
sort_id_list({39094, 1}) ->   [26411];
sort_id_list({39081, 5}) ->   [10001];
sort_id_list({39081, 4}) ->   [32];
sort_id_list({39081, 3}) ->   [17009, 17011];
sort_id_list({39081, 2}) ->   [72001, 72002];
sort_id_list({39081, 1}) ->   [10450, 39082];
sort_id_list({39079, 4}) ->   [10001];
sort_id_list({39079, 3}) ->   [32];
sort_id_list({39079, 2}) ->   [72001, 72002];
sort_id_list({39079, 1}) ->   [10450, 39082];
sort_id_list({39078, 16}) ->   [23046];
sort_id_list({39078, 15}) ->   [23043];
sort_id_list({39078, 14}) ->   [23022];
sort_id_list({39078, 13}) ->   [23040];
sort_id_list({39078, 12}) ->   [23037];
sort_id_list({39078, 11}) ->   [23034];
sort_id_list({39078, 10}) ->   [23031];
sort_id_list({39078, 9}) ->   [23028];
sort_id_list({39078, 8}) ->   [23025];
sort_id_list({39078, 7}) ->   [23019];
sort_id_list({39078, 6}) ->   [23016];
sort_id_list({39078, 5}) ->   [23013];
sort_id_list({39078, 4}) ->   [23010];
sort_id_list({39078, 3}) ->   [23007];
sort_id_list({39078, 2}) ->   [23004];
sort_id_list({39078, 1}) ->   [23001];
sort_id_list({39067, 5}) ->   [113006];
sort_id_list({39067, 4}) ->   [113005];
sort_id_list({39067, 3}) ->   [113003];
sort_id_list({39067, 2}) ->   [113002];
sort_id_list({39067, 1}) ->   [113001];
sort_id_list({39056, 8}) ->   [113008];
sort_id_list({39056, 7}) ->   [113007];
sort_id_list({39056, 6}) ->   [113006];
sort_id_list({39056, 5}) ->   [113005];
sort_id_list({39056, 4}) ->   [113004];
sort_id_list({39056, 3}) ->   [113003];
sort_id_list({39056, 2}) ->   [113002];
sort_id_list({39056, 1}) ->   [113001];
sort_id_list({39058, 16}) ->   [12050204];
sort_id_list({39058, 15}) ->   [12050203];
sort_id_list({39058, 14}) ->   [12050202];
sort_id_list({39058, 13}) ->   [12050201];
sort_id_list({39058, 12}) ->   [11050204];
sort_id_list({39058, 11}) ->   [11050203];
sort_id_list({39058, 10}) ->   [11050202];
sort_id_list({39058, 9}) ->   [11050201];
sort_id_list({39058, 8}) ->   [10050204];
sort_id_list({39058, 7}) ->   [10050203];
sort_id_list({39058, 6}) ->   [10050202];
sort_id_list({39058, 5}) ->   [10050201];
sort_id_list({39058, 4}) ->   [9050204];
sort_id_list({39058, 3}) ->   [9050203];
sort_id_list({39058, 2}) ->   [9050202];
sort_id_list({39058, 1}) ->   [9050201];
sort_id_list({16202, 8}) ->   [16108];
sort_id_list({16202, 7}) ->   [16107];
sort_id_list({16202, 6}) ->   [16106];
sort_id_list({16202, 5}) ->   [16105];
sort_id_list({16202, 4}) ->   [16104];
sort_id_list({16202, 3}) ->   [16103];
sort_id_list({16202, 2}) ->   [16102];
sort_id_list({16202, 1}) ->   [16101];
sort_id_list({39090, 5}) ->   [25410];
sort_id_list({39090, 4}) ->   [24401];
sort_id_list({39090, 3}) ->   [26410];
sort_id_list({39090, 2}) ->   [27408];
sort_id_list({39090, 1}) ->   [28407];
sort_id_list({39060, 3}) ->   [28408];
sort_id_list({39060, 2}) ->   [27408];
sort_id_list({39060, 1}) ->   [25409];
sort_id_list({39040, 10}) ->   [26408];
sort_id_list({39040, 9}) ->   [26407];
sort_id_list({39040, 8}) ->   [26406];
sort_id_list({39040, 7}) ->   [25409];
sort_id_list({39040, 6}) ->   [25408];
sort_id_list({39040, 5}) ->   [25407];
sort_id_list({39040, 4}) ->   [25406];
sort_id_list({39040, 3}) ->   [24409];
sort_id_list({39040, 2}) ->   [24404];
sort_id_list({39040, 1}) ->   [24401];
sort_id_list({39039, 5}) ->   [26407];
sort_id_list({39039, 4}) ->   [25407];
sort_id_list({39039, 3}) ->   [24409];
sort_id_list({39039, 2}) ->   [28407];
sort_id_list({39039, 1}) ->   [27407];
sort_id_list({39517, 2}) ->   [39519];
sort_id_list({39517, 1}) ->   [39518];
sort_id_list({39513, 1}) ->   [39516];
sort_id_list({39513, 2}) ->   [39515];
sort_id_list({39513, 3}) ->   [39514];
sort_id_list({39509, 1}) ->   [39512];
sort_id_list({39509, 2}) ->   [39511];
sort_id_list({39509, 3}) ->   [39510];
sort_id_list({39505, 1}) ->   [39508];
sort_id_list({39505, 2}) ->   [39507];
sort_id_list({39505, 3}) ->   [39506];
sort_id_list({39501, 1}) ->   [39504];
sort_id_list({39501, 2}) ->   [39503];
sort_id_list({39501, 3}) ->   [39502];
sort_id_list({39497, 1}) ->   [39500];
sort_id_list({39497, 2}) ->   [39499];
sort_id_list({39497, 3}) ->   [39498];
sort_id_list({39493, 1}) ->   [39496];
sort_id_list({39493, 2}) ->   [39495];
sort_id_list({39493, 3}) ->   [39494];
sort_id_list({60204, 16}) ->   [26405];
sort_id_list({60204, 15}) ->   [26404];
sort_id_list({60204, 14}) ->   [26403];
sort_id_list({60204, 13}) ->   [26402];
sort_id_list({60204, 12}) ->   [26400];
sort_id_list({60204, 11}) ->   [25405];
sort_id_list({60204, 10}) ->   [25404];
sort_id_list({60204, 9}) ->   [25402];
sort_id_list({60204, 8}) ->   [25401];
sort_id_list({60204, 7}) ->   [25400];
sort_id_list({60204, 6}) ->   [24408];
sort_id_list({60204, 5}) ->   [24407];
sort_id_list({60204, 4}) ->   [24406];
sort_id_list({60204, 3}) ->   [24405];
sort_id_list({60204, 2}) ->   [24402];
sort_id_list({60203, 1}) ->   [24409];
sort_id_list({60203, 2}) ->   [24404];
sort_id_list({60203, 3}) ->   [24401];
sort_id_list({60202, 3}) ->   [26407];
sort_id_list({60202, 2}) ->   [25408];
sort_id_list({60202, 1}) ->   [24409];
sort_id_list({60201, 3}) ->   [26406];
sort_id_list({60201, 2}) ->   [25406];
sort_id_list({60201, 1}) ->   [24400];
sort_id_list({17009, 5}) ->   [17005];
sort_id_list({17009, 4}) ->   [17004];
sort_id_list({17009, 3}) ->   [17003];
sort_id_list({17009, 2}) ->   [17002];
sort_id_list({17009, 1}) ->   [17001];
sort_id_list({39009, 4}) ->   [14002];
sort_id_list({39009, 3}) ->   [10001];
sort_id_list({39009, 2}) ->   [72001];
sort_id_list({39009, 1}) ->   [10450];
sort_id_list({39008, 4}) ->   [14002];
sort_id_list({39008, 3}) ->   [10001];
sort_id_list({39008, 2}) ->   [72001];
sort_id_list({39008, 1}) ->   [10450];
sort_id_list({10402, 4}) ->   [10406];
sort_id_list({10402, 3}) ->   [10405];
sort_id_list({10402, 2}) ->   [10404];
sort_id_list({10402, 1}) ->   [10403];
sort_id_list({35001, 2}) ->   [20030];
sort_id_list({35001, 1}) ->   [20027];
sort_id_list({30401, 7}) ->   [10116];
sort_id_list({30401, 6}) ->   [10115];
sort_id_list({30401, 5}) ->   [10114];
sort_id_list({30401, 4}) ->   [10113];
sort_id_list({30401, 3}) ->   [10112];
sort_id_list({30401, 2}) ->   [10111];
sort_id_list({30401, 1}) ->   [10110];
sort_id_list({30019, 4}) ->   [30023];
sort_id_list({30019, 3}) ->   [30022];
sort_id_list({30019, 2}) ->   [30021];
sort_id_list({30019, 1}) ->   [30020];
sort_id_list({30015, 3}) ->   [30018];
sort_id_list({30015, 2}) ->   [30017];
sort_id_list({30015, 1}) ->   [30016];
sort_id_list({30010, 4}) ->   [30014];
sort_id_list({30010, 3}) ->   [30013];
sort_id_list({30010, 2}) ->   [30012];
sort_id_list({30010, 1}) ->   [30011];
sort_id_list(_)->[].

get_week_reward(85001) -> [{3,400}];
get_week_reward(85002) -> [{10450,1500}];
get_week_reward(_)->[].

get_week_mail_reward(85001) -> [{3,300}];
get_week_mail_reward(85002) -> [{10450,500}];
get_week_mail_reward(_)->[].

get_week_mail_day(85001) -> 7;
get_week_mail_day(85002) -> 7;
get_week_mail_day(_)->0.