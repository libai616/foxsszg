%%----------------------------------------------------
%% 此文件由数据工具生成 drop_data.xml
%% 掉落数据
%%----------------------------------------------------
-module(drop_data).
-export([
	get/1,
	best_list/1,
	common_list/1,
	drop_group/1
]).
-include("common.hrl").
-include("drop.hrl").

get(20000) -> 
	#drop_total{
		drop_id = 20000
		,name = ?T("剧情符文碎片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(20001) -> 
	#drop_total{
		drop_id = 20001
		,name = ?T("剧情挂机钻石掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(20002) -> 
	#drop_total{
		drop_id = 20002
		,name = ?T("竞技场胜利掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
		,notice_msg = ?T("#name#在竞技场中开启五战宝箱，意外获得战争女神赠送的#item#奖励，美滋滋~")
	};
get(20003) -> 
	#drop_total{
		drop_id = 20003
		,name = ?T("竞技场失败掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
		,notice_msg = ?T("#name#在竞技场中开启十战宝箱，意外获得战争女神赠送的#item#奖励，乐开花~")
	};
get(20004) -> 
	#drop_total{
		drop_id = 20004
		,name = ?T("剧情挂机蓝蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(20005) -> 
	#drop_total{
		drop_id = 20005
		,name = ?T("剧情挂机原力精华掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(20100) -> 
	#drop_total{
		drop_id = 20100
		,name = ?T("剧情副本掉落（1-9级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20110) -> 
	#drop_total{
		drop_id = 20110
		,name = ?T("剧情副本掉落（10-19级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20120) -> 
	#drop_total{
		drop_id = 20120
		,name = ?T("剧情副本掉落（20-29级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20130) -> 
	#drop_total{
		drop_id = 20130
		,name = ?T("剧情副本掉落（30-39级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20140) -> 
	#drop_total{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20150) -> 
	#drop_total{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20160) -> 
	#drop_total{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20170) -> 
	#drop_total{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20180) -> 
	#drop_total{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20190) -> 
	#drop_total{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20200) -> 
	#drop_total{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(20210) -> 
	#drop_total{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,allot = 1
		,super_r = 1000
		,first_r = 0
		,second_r = 1000
		,third_r = 0
	};
get(30100) -> 
	#drop_total{
		drop_id = 30100
		,name = ?T("剧情Boss掉落（1-9级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30110) -> 
	#drop_total{
		drop_id = 30110
		,name = ?T("剧情Boss掉落（10-19级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30120) -> 
	#drop_total{
		drop_id = 30120
		,name = ?T("剧情Boss掉落（20-29级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30130) -> 
	#drop_total{
		drop_id = 30130
		,name = ?T("剧情Boss掉落（30-39级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30140) -> 
	#drop_total{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30150) -> 
	#drop_total{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30160) -> 
	#drop_total{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30170) -> 
	#drop_total{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30180) -> 
	#drop_total{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30190) -> 
	#drop_total{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30200) -> 
	#drop_total{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(30210) -> 
	#drop_total{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(40100) -> 
	#drop_total{
		drop_id = 40100
		,name = ?T("天界副本第1章首通神装掉落")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(40200) -> 
	#drop_total{
		drop_id = 40200
		,name = ?T("天界副本第2章首通神装掉落")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 10000
		,third_r = 0
	};
get(50001) -> 
	#drop_total{
		drop_id = 50001
		,name = ?T("材料副本-宝石副本")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 10000
		,third_r = 10000
		,notice_msg = ?T("#name#在宝石副本中获得#item#")
	};
get(50002) -> 
	#drop_total{
		drop_id = 50002
		,name = ?T("材料副本-圣器副本")
		,allot = 1
		,super_r = 0
		,first_r = 3200
		,second_r = 0
		,third_r = 0
		,notice_msg = ?T("#name#在圣器副本中获得#item#")
	};
get(50003) -> 
	#drop_total{
		drop_id = 50003
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50004) -> 
	#drop_total{
		drop_id = 50004
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50005) -> 
	#drop_total{
		drop_id = 50005
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50006) -> 
	#drop_total{
		drop_id = 50006
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50007) -> 
	#drop_total{
		drop_id = 50007
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50008) -> 
	#drop_total{
		drop_id = 50008
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50009) -> 
	#drop_total{
		drop_id = 50009
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50010) -> 
	#drop_total{
		drop_id = 50010
		,name = ?T("暂未使用")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50000) -> 
	#drop_total{
		drop_id = 50000
		,name = ?T("神界冒险NPC掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50101) -> 
	#drop_total{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(50201) -> 
	#drop_total{
		drop_id = 50201
		,name = ?T("神界秘宝掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60000) -> 
	#drop_total{
		drop_id = 60000
		,name = ?T("星命塔首通随机白羊")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60001) -> 
	#drop_total{
		drop_id = 60001
		,name = ?T("星命塔首通随机金牛")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60002) -> 
	#drop_total{
		drop_id = 60002
		,name = ?T("星命塔首通随机双子")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60003) -> 
	#drop_total{
		drop_id = 60003
		,name = ?T("星命塔首通随机巨蟹")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60004) -> 
	#drop_total{
		drop_id = 60004
		,name = ?T("星命塔首通随机狮子")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60005) -> 
	#drop_total{
		drop_id = 60005
		,name = ?T("星命塔首通随机处女")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60006) -> 
	#drop_total{
		drop_id = 60006
		,name = ?T("星命塔首通随机天秤")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60007) -> 
	#drop_total{
		drop_id = 60007
		,name = ?T("星命塔首通随机天蝎")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60008) -> 
	#drop_total{
		drop_id = 60008
		,name = ?T("星命塔首通随机射手")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60009) -> 
	#drop_total{
		drop_id = 60009
		,name = ?T("星命塔首通随机摩羯")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60010) -> 
	#drop_total{
		drop_id = 60010
		,name = ?T("星命塔首通随机水瓶")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60011) -> 
	#drop_total{
		drop_id = 60011
		,name = ?T("星命塔首通随机双鱼")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60020) -> 
	#drop_total{
		drop_id = 60020
		,name = ?T("星命塔首通随机白羊1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60021) -> 
	#drop_total{
		drop_id = 60021
		,name = ?T("星命塔首通随机白羊2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60022) -> 
	#drop_total{
		drop_id = 60022
		,name = ?T("星命塔首通随机白羊3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60023) -> 
	#drop_total{
		drop_id = 60023
		,name = ?T("星命塔首通随机白羊4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60024) -> 
	#drop_total{
		drop_id = 60024
		,name = ?T("星命塔首通随机金牛1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60025) -> 
	#drop_total{
		drop_id = 60025
		,name = ?T("星命塔首通随机金牛2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60026) -> 
	#drop_total{
		drop_id = 60026
		,name = ?T("星命塔首通随机金牛3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60027) -> 
	#drop_total{
		drop_id = 60027
		,name = ?T("星命塔首通随机金牛4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60028) -> 
	#drop_total{
		drop_id = 60028
		,name = ?T("星命塔首通随机双子1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60029) -> 
	#drop_total{
		drop_id = 60029
		,name = ?T("星命塔首通随机双子2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60030) -> 
	#drop_total{
		drop_id = 60030
		,name = ?T("星命塔首通随机双子3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60031) -> 
	#drop_total{
		drop_id = 60031
		,name = ?T("星命塔首通随机双子4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60032) -> 
	#drop_total{
		drop_id = 60032
		,name = ?T("星命塔首通随机巨蟹1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60033) -> 
	#drop_total{
		drop_id = 60033
		,name = ?T("星命塔首通随机巨蟹2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60034) -> 
	#drop_total{
		drop_id = 60034
		,name = ?T("星命塔首通随机巨蟹3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60035) -> 
	#drop_total{
		drop_id = 60035
		,name = ?T("星命塔首通随机巨蟹4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60036) -> 
	#drop_total{
		drop_id = 60036
		,name = ?T("星命塔首通随机狮子1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60037) -> 
	#drop_total{
		drop_id = 60037
		,name = ?T("星命塔首通随机狮子2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60038) -> 
	#drop_total{
		drop_id = 60038
		,name = ?T("星命塔首通随机狮子3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60039) -> 
	#drop_total{
		drop_id = 60039
		,name = ?T("星命塔首通随机狮子4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60040) -> 
	#drop_total{
		drop_id = 60040
		,name = ?T("星命塔首通随机处女1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60041) -> 
	#drop_total{
		drop_id = 60041
		,name = ?T("星命塔首通随机处女2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60042) -> 
	#drop_total{
		drop_id = 60042
		,name = ?T("星命塔首通随机处女3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60043) -> 
	#drop_total{
		drop_id = 60043
		,name = ?T("星命塔首通随机处女4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60044) -> 
	#drop_total{
		drop_id = 60044
		,name = ?T("星命塔首通随机天秤1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60045) -> 
	#drop_total{
		drop_id = 60045
		,name = ?T("星命塔首通随机天秤2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60046) -> 
	#drop_total{
		drop_id = 60046
		,name = ?T("星命塔首通随机天秤3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60047) -> 
	#drop_total{
		drop_id = 60047
		,name = ?T("星命塔首通随机天秤4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60048) -> 
	#drop_total{
		drop_id = 60048
		,name = ?T("星命塔首通随机天蝎1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60049) -> 
	#drop_total{
		drop_id = 60049
		,name = ?T("星命塔首通随机天蝎2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60050) -> 
	#drop_total{
		drop_id = 60050
		,name = ?T("星命塔首通随机天蝎3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60051) -> 
	#drop_total{
		drop_id = 60051
		,name = ?T("星命塔首通随机天蝎4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60052) -> 
	#drop_total{
		drop_id = 60052
		,name = ?T("星命塔首通随机射手1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60053) -> 
	#drop_total{
		drop_id = 60053
		,name = ?T("星命塔首通随机射手2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60054) -> 
	#drop_total{
		drop_id = 60054
		,name = ?T("星命塔首通随机射手3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60055) -> 
	#drop_total{
		drop_id = 60055
		,name = ?T("星命塔首通随机射手4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60056) -> 
	#drop_total{
		drop_id = 60056
		,name = ?T("星命塔首通随机摩羯1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60057) -> 
	#drop_total{
		drop_id = 60057
		,name = ?T("星命塔首通随机摩羯2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60058) -> 
	#drop_total{
		drop_id = 60058
		,name = ?T("星命塔首通随机摩羯3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60059) -> 
	#drop_total{
		drop_id = 60059
		,name = ?T("星命塔首通随机摩羯4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60060) -> 
	#drop_total{
		drop_id = 60060
		,name = ?T("星命塔首通随机水瓶1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60061) -> 
	#drop_total{
		drop_id = 60061
		,name = ?T("星命塔首通随机水瓶2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60062) -> 
	#drop_total{
		drop_id = 60062
		,name = ?T("星命塔首通随机水瓶3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60063) -> 
	#drop_total{
		drop_id = 60063
		,name = ?T("星命塔首通随机水瓶4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60064) -> 
	#drop_total{
		drop_id = 60064
		,name = ?T("星命塔首通随机双鱼1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60065) -> 
	#drop_total{
		drop_id = 60065
		,name = ?T("星命塔首通随机双鱼2")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60066) -> 
	#drop_total{
		drop_id = 60066
		,name = ?T("星命塔首通随机双鱼3")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(60067) -> 
	#drop_total{
		drop_id = 60067
		,name = ?T("星命塔首通随机双鱼4")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70001) -> 
	#drop_total{
		drop_id = 70001
		,name = ?T("运营活动限时兑换挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70002) -> 
	#drop_total{
		drop_id = 70002
		,name = ?T("运营活动限时兑换通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70003) -> 
	#drop_total{
		drop_id = 70003
		,name = ?T("运营活动白雪献礼挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70004) -> 
	#drop_total{
		drop_id = 70004
		,name = ?T("运营活动白雪献礼通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70005) -> 
	#drop_total{
		drop_id = 70005
		,name = ?T("运营活动纳福迎春挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70006) -> 
	#drop_total{
		drop_id = 70006
		,name = ?T("运营活动纳福迎春通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70007) -> 
	#drop_total{
		drop_id = 70007
		,name = ?T("运营活动游园祭典挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70008) -> 
	#drop_total{
		drop_id = 70008
		,name = ?T("运营活动游园祭典通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70009) -> 
	#drop_total{
		drop_id = 70009
		,name = ?T("运营活动美满元宵挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70010) -> 
	#drop_total{
		drop_id = 70010
		,name = ?T("运营活动美满元宵通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70011) -> 
	#drop_total{
		drop_id = 70011
		,name = ?T("运营活动游园祭典挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70012) -> 
	#drop_total{
		drop_id = 70012
		,name = ?T("运营活动游园祭典通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70013) -> 
	#drop_total{
		drop_id = 70013
		,name = ?T("运营活动春暖花开挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70014) -> 
	#drop_total{
		drop_id = 70014
		,name = ?T("运营活动春暖花开通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70015) -> 
	#drop_total{
		drop_id = 70015
		,name = ?T("运营活动精灵治愈挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70016) -> 
	#drop_total{
		drop_id = 70016
		,name = ?T("运营活动精灵治愈通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70017) -> 
	#drop_total{
		drop_id = 70017
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70018) -> 
	#drop_total{
		drop_id = 70018
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70019) -> 
	#drop_total{
		drop_id = 70019
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70020) -> 
	#drop_total{
		drop_id = 70020
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70021) -> 
	#drop_total{
		drop_id = 70021
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70022) -> 
	#drop_total{
		drop_id = 70022
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70023) -> 
	#drop_total{
		drop_id = 70023
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70024) -> 
	#drop_total{
		drop_id = 70024
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70025) -> 
	#drop_total{
		drop_id = 70025
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70026) -> 
	#drop_total{
		drop_id = 70026
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70027) -> 
	#drop_total{
		drop_id = 70027
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70028) -> 
	#drop_total{
		drop_id = 70028
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70029) -> 
	#drop_total{
		drop_id = 70029
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70030) -> 
	#drop_total{
		drop_id = 70030
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70031) -> 
	#drop_total{
		drop_id = 70031
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70032) -> 
	#drop_total{
		drop_id = 70032
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70033) -> 
	#drop_total{
		drop_id = 70033
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70034) -> 
	#drop_total{
		drop_id = 70034
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70035) -> 
	#drop_total{
		drop_id = 70035
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70036) -> 
	#drop_total{
		drop_id = 70036
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70037) -> 
	#drop_total{
		drop_id = 70037
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70038) -> 
	#drop_total{
		drop_id = 70038
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70039) -> 
	#drop_total{
		drop_id = 70039
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70040) -> 
	#drop_total{
		drop_id = 70040
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70041) -> 
	#drop_total{
		drop_id = 70041
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70042) -> 
	#drop_total{
		drop_id = 70042
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70043) -> 
	#drop_total{
		drop_id = 70043
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70044) -> 
	#drop_total{
		drop_id = 70044
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70045) -> 
	#drop_total{
		drop_id = 70045
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70046) -> 
	#drop_total{
		drop_id = 70046
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70047) -> 
	#drop_total{
		drop_id = 70047
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70048) -> 
	#drop_total{
		drop_id = 70048
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70049) -> 
	#drop_total{
		drop_id = 70049
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70050) -> 
	#drop_total{
		drop_id = 70050
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70051) -> 
	#drop_total{
		drop_id = 70051
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70052) -> 
	#drop_total{
		drop_id = 70052
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70053) -> 
	#drop_total{
		drop_id = 70053
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70054) -> 
	#drop_total{
		drop_id = 70054
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70055) -> 
	#drop_total{
		drop_id = 70055
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70056) -> 
	#drop_total{
		drop_id = 70056
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70057) -> 
	#drop_total{
		drop_id = 70057
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70058) -> 
	#drop_total{
		drop_id = 70058
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70059) -> 
	#drop_total{
		drop_id = 70059
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70060) -> 
	#drop_total{
		drop_id = 70060
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70061) -> 
	#drop_total{
		drop_id = 70061
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70062) -> 
	#drop_total{
		drop_id = 70062
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70063) -> 
	#drop_total{
		drop_id = 70063
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70064) -> 
	#drop_total{
		drop_id = 70064
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70065) -> 
	#drop_total{
		drop_id = 70065
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70066) -> 
	#drop_total{
		drop_id = 70066
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70067) -> 
	#drop_total{
		drop_id = 70067
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70068) -> 
	#drop_total{
		drop_id = 70068
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70069) -> 
	#drop_total{
		drop_id = 70069
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70070) -> 
	#drop_total{
		drop_id = 70070
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70071) -> 
	#drop_total{
		drop_id = 70071
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70072) -> 
	#drop_total{
		drop_id = 70072
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70073) -> 
	#drop_total{
		drop_id = 70073
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70074) -> 
	#drop_total{
		drop_id = 70074
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70075) -> 
	#drop_total{
		drop_id = 70075
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70076) -> 
	#drop_total{
		drop_id = 70076
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70077) -> 
	#drop_total{
		drop_id = 70077
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70078) -> 
	#drop_total{
		drop_id = 70078
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70079) -> 
	#drop_total{
		drop_id = 70079
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70080) -> 
	#drop_total{
		drop_id = 70080
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70081) -> 
	#drop_total{
		drop_id = 70081
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70082) -> 
	#drop_total{
		drop_id = 70082
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70083) -> 
	#drop_total{
		drop_id = 70083
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70084) -> 
	#drop_total{
		drop_id = 70084
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70085) -> 
	#drop_total{
		drop_id = 70085
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70086) -> 
	#drop_total{
		drop_id = 70086
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70087) -> 
	#drop_total{
		drop_id = 70087
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70088) -> 
	#drop_total{
		drop_id = 70088
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70089) -> 
	#drop_total{
		drop_id = 70089
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70090) -> 
	#drop_total{
		drop_id = 70090
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70091) -> 
	#drop_total{
		drop_id = 70091
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70092) -> 
	#drop_total{
		drop_id = 70092
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70093) -> 
	#drop_total{
		drop_id = 70093
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70094) -> 
	#drop_total{
		drop_id = 70094
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70095) -> 
	#drop_total{
		drop_id = 70095
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70096) -> 
	#drop_total{
		drop_id = 70096
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70097) -> 
	#drop_total{
		drop_id = 70097
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70098) -> 
	#drop_total{
		drop_id = 70098
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70099) -> 
	#drop_total{
		drop_id = 70099
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70100) -> 
	#drop_total{
		drop_id = 70100
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70101) -> 
	#drop_total{
		drop_id = 70101
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70102) -> 
	#drop_total{
		drop_id = 70102
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70103) -> 
	#drop_total{
		drop_id = 70103
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70104) -> 
	#drop_total{
		drop_id = 70104
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70105) -> 
	#drop_total{
		drop_id = 70105
		,name = ?T("运营活动深海祝福挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70106) -> 
	#drop_total{
		drop_id = 70106
		,name = ?T("运营活动深海祝福通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70107) -> 
	#drop_total{
		drop_id = 70107
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70108) -> 
	#drop_total{
		drop_id = 70108
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70109) -> 
	#drop_total{
		drop_id = 70109
		,name = ?T("运营活动光明乐章挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(70110) -> 
	#drop_total{
		drop_id = 70110
		,name = ?T("运营活动光明乐章通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(75001) -> 
	#drop_total{
		drop_id = 75001
		,name = ?T("回归活动挂机掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(75002) -> 
	#drop_total{
		drop_id = 75002
		,name = ?T("回归活动通关掉落1")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(79001) -> 
	#drop_total{
		drop_id = 79001
		,name = ?T("试炼之境通关掉落_5关")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(79002) -> 
	#drop_total{
		drop_id = 79002
		,name = ?T("试炼之境通关掉落_10关")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(79003) -> 
	#drop_total{
		drop_id = 79003
		,name = ?T("试炼之境通关掉落_15关")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(80001) -> 
	#drop_total{
		drop_id = 80001
		,name = ?T("精英段位赛随机掉落_常规赛胜利")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(80002) -> 
	#drop_total{
		drop_id = 80002
		,name = ?T("精英段位赛随机掉落_常规赛失败")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(80011) -> 
	#drop_total{
		drop_id = 80011
		,name = ?T("精英段位赛随机掉落_王者赛胜利")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(80012) -> 
	#drop_total{
		drop_id = 80012
		,name = ?T("精英段位赛随机掉落_王者赛失败")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(81001) -> 
	#drop_total{
		drop_id = 81001
		,name = ?T("普通精灵蛋 孵化掉落")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 0
		,third_r = 0
		,notice_msg = ?T("#name#孵化出了极品精灵#item#！！")
	};
get(81002) -> 
	#drop_total{
		drop_id = 81002
		,name = ?T("紫色精灵蛋 孵化掉落")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 0
		,third_r = 0
		,notice_msg = ?T("#name#孵化出了极品精灵#item#！！")
	};
get(81003) -> 
	#drop_total{
		drop_id = 81003
		,name = ?T("橙色精灵蛋 孵化掉落")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 0
		,third_r = 0
		,notice_msg = ?T("#name#孵化出了极品精灵#item#！！")
	};
get(81004) -> 
	#drop_total{
		drop_id = 81004
		,name = ?T("保底橙色精灵蛋 孵化掉落")
		,allot = 1
		,super_r = 10000
		,first_r = 0
		,second_r = 0
		,third_r = 0
		,notice_msg = ?T("#name#孵化出了极品精灵#item#！！")
	};
get(82001) -> 
	#drop_total{
		drop_id = 82001
		,name = ?T("随机奖励")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(82002) -> 
	#drop_total{
		drop_id = 82002
		,name = ?T("红包")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(82003) -> 
	#drop_total{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(82004) -> 
	#drop_total{
		drop_id = 82004
		,name = ?T("限时年兽")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(82005) -> 
	#drop_total{
		drop_id = 82005
		,name = ?T("金色年兽")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(82006) -> 
	#drop_total{
		drop_id = 82006
		,name = ?T("金色年兽必掉")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(85001) -> 
	#drop_total{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(85002) -> 
	#drop_total{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(85003) -> 
	#drop_total{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(85004) -> 
	#drop_total{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1040101) -> 
	#drop_total{
		drop_id = 1040101
		,name = ?T("萌宠首次出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1041101) -> 
	#drop_total{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1042101) -> 
	#drop_total{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1043101) -> 
	#drop_total{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1044101) -> 
	#drop_total{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1045101) -> 
	#drop_total{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1046101) -> 
	#drop_total{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1047101) -> 
	#drop_total{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1048101) -> 
	#drop_total{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1041201) -> 
	#drop_total{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1042201) -> 
	#drop_total{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1043201) -> 
	#drop_total{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1044201) -> 
	#drop_total{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1045201) -> 
	#drop_total{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1046201) -> 
	#drop_total{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1047201) -> 
	#drop_total{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1048201) -> 
	#drop_total{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1041301) -> 
	#drop_total{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1042301) -> 
	#drop_total{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1043301) -> 
	#drop_total{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1044301) -> 
	#drop_total{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1045301) -> 
	#drop_total{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1046301) -> 
	#drop_total{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1047301) -> 
	#drop_total{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1048301) -> 
	#drop_total{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1041401) -> 
	#drop_total{
		drop_id = 1041401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1042401) -> 
	#drop_total{
		drop_id = 1042401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1043401) -> 
	#drop_total{
		drop_id = 1043401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1044401) -> 
	#drop_total{
		drop_id = 1044401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1045401) -> 
	#drop_total{
		drop_id = 1045401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1046401) -> 
	#drop_total{
		drop_id = 1046401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1047401) -> 
	#drop_total{
		drop_id = 1047401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1048401) -> 
	#drop_total{
		drop_id = 1048401
		,name = ?T("萌宠出行七夕家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1043501) -> 
	#drop_total{
		drop_id = 1043501
		,name = ?T("萌宠出行万圣节家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1044501) -> 
	#drop_total{
		drop_id = 1044501
		,name = ?T("萌宠出行万圣节家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1045501) -> 
	#drop_total{
		drop_id = 1045501
		,name = ?T("萌宠出行万圣节家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1046501) -> 
	#drop_total{
		drop_id = 1046501
		,name = ?T("萌宠出行万圣节家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1047501) -> 
	#drop_total{
		drop_id = 1047501
		,name = ?T("萌宠出行万圣节家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1048501) -> 
	#drop_total{
		drop_id = 1048501
		,name = ?T("萌宠出行万圣节家具掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1050101) -> 
	#drop_total{
		drop_id = 1050101
		,name = ?T("萌宠首次出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1051101) -> 
	#drop_total{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1052101) -> 
	#drop_total{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1053101) -> 
	#drop_total{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1054101) -> 
	#drop_total{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1055101) -> 
	#drop_total{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1056101) -> 
	#drop_total{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1057101) -> 
	#drop_total{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1058101) -> 
	#drop_total{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1060101) -> 
	#drop_total{
		drop_id = 1060101
		,name = ?T("萌宠首次出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1061101) -> 
	#drop_total{
		drop_id = 1061101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1062101) -> 
	#drop_total{
		drop_id = 1062101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1063101) -> 
	#drop_total{
		drop_id = 1063101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1064101) -> 
	#drop_total{
		drop_id = 1064101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1065101) -> 
	#drop_total{
		drop_id = 1065101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1066101) -> 
	#drop_total{
		drop_id = 1066101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1067101) -> 
	#drop_total{
		drop_id = 1067101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1068101) -> 
	#drop_total{
		drop_id = 1068101
		,name = ?T("萌宠出行明信片掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1070101) -> 
	#drop_total{
		drop_id = 1070101
		,name = ?T("萌宠首次出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1071101) -> 
	#drop_total{
		drop_id = 1071101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1072101) -> 
	#drop_total{
		drop_id = 1072101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1073101) -> 
	#drop_total{
		drop_id = 1073101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1074101) -> 
	#drop_total{
		drop_id = 1074101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1075101) -> 
	#drop_total{
		drop_id = 1075101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1076101) -> 
	#drop_total{
		drop_id = 1076101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1077101) -> 
	#drop_total{
		drop_id = 1077101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1078101) -> 
	#drop_total{
		drop_id = 1078101
		,name = ?T("萌宠出行日记掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1111101) -> 
	#drop_total{
		drop_id = 1111101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1112101) -> 
	#drop_total{
		drop_id = 1112101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1113101) -> 
	#drop_total{
		drop_id = 1113101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1114101) -> 
	#drop_total{
		drop_id = 1114101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1115101) -> 
	#drop_total{
		drop_id = 1115101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1116101) -> 
	#drop_total{
		drop_id = 1116101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1117101) -> 
	#drop_total{
		drop_id = 1117101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1118101) -> 
	#drop_total{
		drop_id = 1118101
		,name = ?T("萌宠出行精灵蛋掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1121101) -> 
	#drop_total{
		drop_id = 1121101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1122101) -> 
	#drop_total{
		drop_id = 1122101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1123101) -> 
	#drop_total{
		drop_id = 1123101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1124101) -> 
	#drop_total{
		drop_id = 1124101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1125101) -> 
	#drop_total{
		drop_id = 1125101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1126101) -> 
	#drop_total{
		drop_id = 1126101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1127101) -> 
	#drop_total{
		drop_id = 1127101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1128101) -> 
	#drop_total{
		drop_id = 1128101
		,name = ?T("萌宠出行孵化锤子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1201101) -> 
	#drop_total{
		drop_id = 1201101
		,name = ?T("英雄物语魔法学徒掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1202101) -> 
	#drop_total{
		drop_id = 1202101
		,name = ?T("英雄物语战神宣言掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1203101) -> 
	#drop_total{
		drop_id = 1203101
		,name = ?T("英雄物语时空旅人掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1204101) -> 
	#drop_total{
		drop_id = 1204101
		,name = ?T("英雄物语沙漠守望掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1205101) -> 
	#drop_total{
		drop_id = 1205101
		,name = ?T("英雄物语石中剑·亚瑟掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1206101) -> 
	#drop_total{
		drop_id = 1206101
		,name = ?T("英雄物语噬灵秘术掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1207101) -> 
	#drop_total{
		drop_id = 1207101
		,name = ?T("英雄物语神王与天后掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1208101) -> 
	#drop_total{
		drop_id = 1208101
		,name = ?T("英雄物语亡者之瞳掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1209101) -> 
	#drop_total{
		drop_id = 1209101
		,name = ?T("英雄物语恶作剧之王掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1210101) -> 
	#drop_total{
		drop_id = 1210101
		,name = ?T("英雄物语独眼王者掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1211101) -> 
	#drop_total{
		drop_id = 1211101
		,name = ?T("英雄物语炎魔再临掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1212101) -> 
	#drop_total{
		drop_id = 1212101
		,name = ?T("英雄物语傀儡与影子掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1213101) -> 
	#drop_total{
		drop_id = 1213101
		,name = ?T("英雄物语白昼与黑夜掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1214101) -> 
	#drop_total{
		drop_id = 1214101
		,name = ?T("英雄物语诸神黄昏掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1215101) -> 
	#drop_total{
		drop_id = 1215101
		,name = ?T("英雄物语血族的艺术掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1216101) -> 
	#drop_total{
		drop_id = 1216101
		,name = ?T("英雄物语羽族女王掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1217101) -> 
	#drop_total{
		drop_id = 1217101
		,name = ?T("英雄物语神之叹息掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1218101) -> 
	#drop_total{
		drop_id = 1218101
		,name = ?T("英雄物语柔情似水掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1219101) -> 
	#drop_total{
		drop_id = 1219101
		,name = ?T("英雄物语自然亲和掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1220101) -> 
	#drop_total{
		drop_id = 1220101
		,name = ?T("英雄物语剑中豪杰掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1221101) -> 
	#drop_total{
		drop_id = 1221101
		,name = ?T("英雄物语神灵代言掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1222101) -> 
	#drop_total{
		drop_id = 1222101
		,name = ?T("英雄物语月神光辉掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1223101) -> 
	#drop_total{
		drop_id = 1223101
		,name = ?T("英雄物语功夫大师掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1224101) -> 
	#drop_total{
		drop_id = 1224101
		,name = ?T("英雄物语时光的感慨掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1225101) -> 
	#drop_total{
		drop_id = 1225101
		,name = ?T("英雄物语宿怨掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1226101) -> 
	#drop_total{
		drop_id = 1226101
		,name = ?T("英雄物语倾覆掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1227101) -> 
	#drop_total{
		drop_id = 1227101
		,name = ?T("英雄物语等级贺礼掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1228101) -> 
	#drop_total{
		drop_id = 1228101
		,name = ?T("英雄物语等级贺礼掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1229101) -> 
	#drop_total{
		drop_id = 1229101
		,name = ?T("英雄物语战力贺礼掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1230101) -> 
	#drop_total{
		drop_id = 1230101
		,name = ?T("英雄物语战力贺礼掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1231101) -> 
	#drop_total{
		drop_id = 1231101
		,name = ?T("英雄物语冰雪秘史掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1232101) -> 
	#drop_total{
		drop_id = 1232101
		,name = ?T("英雄物语暴虐成性掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1233101) -> 
	#drop_total{
		drop_id = 1233101
		,name = ?T("英雄物语薪火传承掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1234101) -> 
	#drop_total{
		drop_id = 1234101
		,name = ?T("英雄物语智慧女神掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1235101) -> 
	#drop_total{
		drop_id = 1235101
		,name = ?T("英雄物语痛苦之源掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1236101) -> 
	#drop_total{
		drop_id = 1236101
		,name = ?T("英雄物语独角天使掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1237101) -> 
	#drop_total{
		drop_id = 1237101
		,name = ?T("英雄物语冥王秘典掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1238101) -> 
	#drop_total{
		drop_id = 1238101
		,name = ?T("英雄物语生命与死亡掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1239101) -> 
	#drop_total{
		drop_id = 1239101
		,name = ?T("英雄物语刺客奥义掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1240101) -> 
	#drop_total{
		drop_id = 1240101
		,name = ?T("英雄物语冰雪意志掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1241101) -> 
	#drop_total{
		drop_id = 1241101
		,name = ?T("英雄物语毁灭天性掉落")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501101) -> 
	#drop_total{
		drop_id = 1501101
		,name = ?T("位面探险随机奖励水")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501102) -> 
	#drop_total{
		drop_id = 1501102
		,name = ?T("位面探险随机奖励火")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501103) -> 
	#drop_total{
		drop_id = 1501103
		,name = ?T("位面探险随机奖励风")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501104) -> 
	#drop_total{
		drop_id = 1501104
		,name = ?T("位面探险随机奖励光")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501105) -> 
	#drop_total{
		drop_id = 1501105
		,name = ?T("位面探险随机奖励暗")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501201) -> 
	#drop_total{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501202) -> 
	#drop_total{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501203) -> 
	#drop_total{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501204) -> 
	#drop_total{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1501205) -> 
	#drop_total{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(1502001) -> 
	#drop_total{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,allot = 1
		,super_r = 0
		,first_r = 10000
		,second_r = 0
		,third_r = 0
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

best_list(1228101) ->   [	#drop_son{
		drop_id = 1228101
		,name = ?T("英雄物语战力贺礼掉落")
		,item_bid = 1
		,item_num = 200000
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
best_list(1227101) ->   [	#drop_son{
		drop_id = 1227101
		,name = ?T("英雄物语等级贺礼掉落")
		,item_bid = 1
		,item_num = 200000
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
best_list(81004) ->   [	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 182
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 182
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 182
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 1
	}];
best_list(81003) ->   [	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 240
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 240
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 238
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 240
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 1
		,self_count = {320,2}
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 1
		,self_count = {320,2}
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 1
		,self_count = {320,2}
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
		,self_count = {320,2}
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
		,self_count = {320,2}
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
		,self_count = {320,2}
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
		,self_count = {320,2}
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 2
		,is_notice = 1
		,self_count = {320,2}
	}];
best_list(81002) ->   [	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 55
		,is_notice = 1
		,self_count = {400,2}
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 55
		,is_notice = 1
		,self_count = {400,2}
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 55
		,is_notice = 1
		,self_count = {400,2}
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
		,self_count = {400,2}
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
		,self_count = {400,2}
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
		,self_count = {400,2}
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
		,self_count = {400,2}
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 1
		,self_count = {400,2}
	}];
best_list(81001) ->   [	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 19
		,is_notice = 1
		,self_count = {1000,2}
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 18
		,is_notice = 1
		,self_count = {1000,2}
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 18
		,is_notice = 1
		,self_count = {1000,2}
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
		,self_count = {1000,1}
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
		,self_count = {1000,1}
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
		,self_count = {1000,1}
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
		,self_count = {1000,1}
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 1
		,self_count = {1000,1}
	}];
best_list(30210) ->   [	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 10001
		,item_num = 10
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30200) ->   [	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 10001
		,item_num = 10
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30190) ->   [	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 10001
		,item_num = 10
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30180) ->   [	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 10001
		,item_num = 8
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30170) ->   [	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 10001
		,item_num = 8
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30160) ->   [	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 10001
		,item_num = 6
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30150) ->   [	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 10001
		,item_num = 6
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30140) ->   [	#drop_son{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,item_bid = 10001
		,item_num = 4
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30130) ->   [	#drop_son{
		drop_id = 30130
		,name = ?T("剧情Boss掉落（30-39级）")
		,item_bid = 10001
		,item_num = 4
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 30130
		,name = ?T("剧情Boss掉落（30-39级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(30120) ->   [	#drop_son{
		drop_id = 30120
		,name = ?T("剧情Boss掉落（20-29级）")
		,item_bid = 10001
		,item_num = 2
		,bind = 1
		,rand = 835
	}, 	#drop_son{
		drop_id = 30120
		,name = ?T("剧情Boss掉落（20-29级）")
		,item_bid = 29904
		,item_num = 1
		,bind = 1
		,rand = 165
	}];
best_list(30110) ->   [	#drop_son{
		drop_id = 30110
		,name = ?T("剧情Boss掉落（10-19级）")
		,item_bid = 10001
		,item_num = 2
		,bind = 1
		,rand = 835
	}, 	#drop_son{
		drop_id = 30110
		,name = ?T("剧情Boss掉落（10-19级）")
		,item_bid = 29904
		,item_num = 1
		,bind = 1
		,rand = 165
	}];
best_list(30100) ->   [	#drop_son{
		drop_id = 30100
		,name = ?T("剧情Boss掉落（1-9级）")
		,item_bid = 10001
		,item_num = 2
		,bind = 1
		,rand = 500
	}, 	#drop_son{
		drop_id = 30100
		,name = ?T("剧情Boss掉落（1-9级）")
		,item_bid = 29903
		,item_num = 1
		,bind = 1
		,rand = 500
	}];
best_list(20210) ->   [	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 10001
		,item_num = 5
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20200) ->   [	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 10001
		,item_num = 5
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20190) ->   [	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 10001
		,item_num = 5
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20180) ->   [	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 10001
		,item_num = 4
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20170) ->   [	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 10001
		,item_num = 4
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20160) ->   [	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 10001
		,item_num = 3
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20150) ->   [	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 10001
		,item_num = 3
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20140) ->   [	#drop_son{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,item_bid = 10001
		,item_num = 2
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20130) ->   [	#drop_son{
		drop_id = 20130
		,name = ?T("剧情副本掉落（30-39级）")
		,item_bid = 10001
		,item_num = 2
		,bind = 1
		,rand = 945
	}, 	#drop_son{
		drop_id = 20130
		,name = ?T("剧情副本掉落（30-39级）")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 55
	}];
best_list(20120) ->   [	#drop_son{
		drop_id = 20120
		,name = ?T("剧情副本掉落（20-29级）")
		,item_bid = 10001
		,item_num = 1
		,bind = 1
		,rand = 835
	}, 	#drop_son{
		drop_id = 20120
		,name = ?T("剧情副本掉落（20-29级）")
		,item_bid = 29904
		,item_num = 1
		,bind = 1
		,rand = 165
	}];
best_list(20110) ->   [	#drop_son{
		drop_id = 20110
		,name = ?T("剧情副本掉落（10-19级）")
		,item_bid = 10001
		,item_num = 1
		,bind = 1
		,rand = 835
	}, 	#drop_son{
		drop_id = 20110
		,name = ?T("剧情副本掉落（10-19级）")
		,item_bid = 29904
		,item_num = 1
		,bind = 1
		,rand = 165
	}];
best_list(20100) ->   [	#drop_son{
		drop_id = 20100
		,name = ?T("剧情副本掉落（1-9级）")
		,item_bid = 10001
		,item_num = 1
		,bind = 1
		,rand = 500
	}, 	#drop_son{
		drop_id = 20100
		,name = ?T("剧情副本掉落（1-9级）")
		,item_bid = 29903
		,item_num = 1
		,bind = 1
		,rand = 500
	}];
best_list(_)->[].

common_list(85004) ->   [	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 25
		,item_num = 15
		,bind = 1
		,rand = 354
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 10
		,item_num = 25
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 10103
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 72001
		,item_num = 1
		,bind = 1
		,rand = 119
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 10450
		,item_num = 10
		,bind = 1
		,rand = 175
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 10001
		,item_num = 10
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 1
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85004
		,name = ?T("女神试炼活动第四期掉落")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 1
		,is_notice = 0
	}];
common_list(85003) ->   [	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 25
		,item_num = 15
		,bind = 1
		,rand = 354
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 10
		,item_num = 25
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 10103
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 72001
		,item_num = 1
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 10450
		,item_num = 10
		,bind = 1
		,rand = 175
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 10001
		,item_num = 10
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 1
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85003
		,name = ?T("女神试炼活动第三期掉落")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 1
		,is_notice = 0
	}];
common_list(85002) ->   [	#drop_son{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,item_bid = 25
		,item_num = 15
		,bind = 1
		,rand = 354
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,item_bid = 10
		,item_num = 25
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,item_bid = 10103
		,item_num = 1
		,bind = 1
		,rand = 140
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,item_bid = 72001
		,item_num = 1
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,item_bid = 10450
		,item_num = 10
		,bind = 1
		,rand = 180
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 1
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85002
		,name = ?T("女神试炼活动第二期掉落")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 0
	}];
common_list(85001) ->   [	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 25
		,item_num = 15
		,bind = 1
		,rand = 354
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 10
		,item_num = 25
		,bind = 1
		,rand = 170
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 10103
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 10002
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 72001
		,item_num = 1
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 10450
		,item_num = 10
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 1
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 85001
		,name = ?T("女神试炼活动第一期掉落")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 0
	}];
common_list(82006) ->   [	#drop_son{
		drop_id = 82006
		,name = ?T("金色年兽必定掉落")
		,item_bid = 37010
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(82005) ->   [	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 3
		,item_num = 50
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 3
		,item_num = 100
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 37010
		,item_num = 1
		,bind = 1
		,rand = 2
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 29905
		,item_num = 5
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 80301
		,item_num = 1
		,bind = 1
		,rand = 350
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 80302
		,item_num = 1
		,bind = 1
		,rand = 350
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 80303
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 0
		,self_count = {30,1}
	}, 	#drop_son{
		drop_id = 82005
		,name = ?T("金色年兽")
		,item_bid = 80304
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
		,self_count = {50,1}
	}];
common_list(82004) ->   [	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 80303
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
		,self_count = {30,1}
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 80304
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
		,self_count = {50,1}
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 3
		,item_num = 50
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 3
		,item_num = 100
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 72001
		,item_num = 5
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 72001
		,item_num = 10
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 10450
		,item_num = 50
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 10450
		,item_num = 200
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 29905
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 80301
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 80302
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 80303
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82004
		,name = ?T("限时年兽")
		,item_bid = 80304
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}];
common_list(82003) ->   [	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 1
		,item_num = 10000
		,bind = 1
		,rand = 2000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 1
		,item_num = 15000
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 1
		,item_num = 25000
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 10450
		,item_num = 16
		,bind = 1
		,rand = 2000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 10450
		,item_num = 20
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 10450
		,item_num = 24
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 22
		,item_num = 4000
		,bind = 1
		,rand = 2000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 22
		,item_num = 6000
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 22
		,item_num = 10000
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("限时年兽")
		,item_bid = 80301
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("限时年兽")
		,item_bid = 80302
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82003
		,name = ?T("烟花掉落")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}];
common_list(82002) ->   [	#drop_son{
		drop_id = 82002
		,name = ?T("红包")
		,item_bid = 3
		,item_num = 18
		,bind = 1
		,rand = 48
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82002
		,name = ?T("红包")
		,item_bid = 3
		,item_num = 28
		,bind = 1
		,rand = 35
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82002
		,name = ?T("红包")
		,item_bid = 3
		,item_num = 66
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82002
		,name = ?T("红包")
		,item_bid = 3
		,item_num = 88
		,bind = 1
		,rand = 7
		,is_notice = 0
	}];
common_list(82001) ->   [	#drop_son{
		drop_id = 82001
		,name = ?T("随机奖励")
		,item_bid = 29904
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82001
		,name = ?T("随机奖励")
		,item_bid = 29904
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82001
		,name = ?T("随机奖励")
		,item_bid = 29904
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82001
		,name = ?T("随机奖励")
		,item_bid = 29904
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 82001
		,name = ?T("随机奖励")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 210
		,is_notice = 0
	}];
common_list(1502001) ->   [	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 1
		,item_num = 40000
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 1
		,item_num = 50000
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 1
		,item_num = 60000
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 10450
		,item_num = 16
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 10450
		,item_num = 18
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 10450
		,item_num = 20
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 10450
		,item_num = 22
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 10450
		,item_num = 24
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 22
		,item_num = 8000
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 22
		,item_num = 10000
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1502001
		,name = ?T("位面探险木桶掉落奖励")
		,item_bid = 22
		,item_num = 12000
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(1501205) ->   [	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29904
		,item_num = 3
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29904
		,item_num = 5
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29504
		,item_num = 5
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29904
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29904
		,item_num = 10
		,bind = 1
		,rand = 188
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29904
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29905
		,item_num = 5
		,bind = 1
		,rand = 18
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 29505
		,item_num = 5
		,bind = 1
		,rand = 9
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501205
		,name = ?T("位面探险NPC奖励暗")
		,item_bid = 72001
		,item_num = 10
		,bind = 1
		,rand = 180
		,is_notice = 0
	}];
common_list(1501204) ->   [	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29904
		,item_num = 3
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29904
		,item_num = 5
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29404
		,item_num = 5
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29904
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29904
		,item_num = 10
		,bind = 1
		,rand = 188
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29904
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29905
		,item_num = 5
		,bind = 1
		,rand = 18
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 29405
		,item_num = 5
		,bind = 1
		,rand = 9
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501204
		,name = ?T("位面探险NPC奖励光")
		,item_bid = 72001
		,item_num = 10
		,bind = 1
		,rand = 180
		,is_notice = 0
	}];
common_list(1501203) ->   [	#drop_son{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,item_bid = 29304
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,item_bid = 29304
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,item_bid = 29304
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,item_bid = 29304
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,item_bid = 29304
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,item_bid = 29305
		,item_num = 5
		,bind = 1
		,rand = 30
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501203
		,name = ?T("位面探险NPC奖励风")
		,item_bid = 72001
		,item_num = 10
		,bind = 1
		,rand = 180
		,is_notice = 0
	}];
common_list(1501202) ->   [	#drop_son{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,item_bid = 29204
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,item_bid = 29204
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,item_bid = 29204
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,item_bid = 29204
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,item_bid = 29204
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,item_bid = 29205
		,item_num = 5
		,bind = 1
		,rand = 30
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501202
		,name = ?T("位面探险NPC奖励火")
		,item_bid = 72001
		,item_num = 10
		,bind = 1
		,rand = 180
		,is_notice = 0
	}];
common_list(1501201) ->   [	#drop_son{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,item_bid = 29104
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,item_bid = 29104
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,item_bid = 29104
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,item_bid = 29104
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,item_bid = 29104
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,item_bid = 29105
		,item_num = 5
		,bind = 1
		,rand = 30
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501201
		,name = ?T("位面探险NPC奖励水")
		,item_bid = 72001
		,item_num = 10
		,bind = 1
		,rand = 180
		,is_notice = 0
	}];
common_list(1501105) ->   [	#drop_son{
		drop_id = 1501105
		,name = ?T("位面探险随机奖励暗")
		,item_bid = 29904
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501105
		,name = ?T("位面探险随机奖励暗")
		,item_bid = 29904
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501105
		,name = ?T("位面探险随机奖励暗")
		,item_bid = 29904
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501105
		,name = ?T("位面探险随机奖励暗")
		,item_bid = 29904
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501105
		,name = ?T("位面探险随机奖励暗")
		,item_bid = 29904
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501105
		,name = ?T("位面探险随机奖励暗")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 210
		,is_notice = 0
	}];
common_list(1501104) ->   [	#drop_son{
		drop_id = 1501104
		,name = ?T("位面探险随机奖励光")
		,item_bid = 29904
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501104
		,name = ?T("位面探险随机奖励光")
		,item_bid = 29904
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501104
		,name = ?T("位面探险随机奖励光")
		,item_bid = 29904
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501104
		,name = ?T("位面探险随机奖励光")
		,item_bid = 29904
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501104
		,name = ?T("位面探险随机奖励光")
		,item_bid = 29904
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501104
		,name = ?T("位面探险随机奖励光")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 210
		,is_notice = 0
	}];
common_list(1501103) ->   [	#drop_son{
		drop_id = 1501103
		,name = ?T("位面探险随机奖励风")
		,item_bid = 29304
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501103
		,name = ?T("位面探险随机奖励风")
		,item_bid = 29304
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501103
		,name = ?T("位面探险随机奖励风")
		,item_bid = 29304
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501103
		,name = ?T("位面探险随机奖励风")
		,item_bid = 29304
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501103
		,name = ?T("位面探险随机奖励风")
		,item_bid = 29304
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501103
		,name = ?T("位面探险随机奖励风")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 210
		,is_notice = 0
	}];
common_list(1501102) ->   [	#drop_son{
		drop_id = 1501102
		,name = ?T("位面探险随机奖励火")
		,item_bid = 29204
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501102
		,name = ?T("位面探险随机奖励火")
		,item_bid = 29204
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501102
		,name = ?T("位面探险随机奖励火")
		,item_bid = 29204
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501102
		,name = ?T("位面探险随机奖励火")
		,item_bid = 29204
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501102
		,name = ?T("位面探险随机奖励火")
		,item_bid = 29204
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501102
		,name = ?T("位面探险随机奖励火")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 210
		,is_notice = 0
	}];
common_list(1501101) ->   [	#drop_son{
		drop_id = 1501101
		,name = ?T("位面探险随机奖励水")
		,item_bid = 29104
		,item_num = 3
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501101
		,name = ?T("位面探险随机奖励水")
		,item_bid = 29104
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501101
		,name = ?T("位面探险随机奖励水")
		,item_bid = 29104
		,item_num = 8
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501101
		,name = ?T("位面探险随机奖励水")
		,item_bid = 29104
		,item_num = 10
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501101
		,name = ?T("位面探险随机奖励水")
		,item_bid = 29104
		,item_num = 30
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1501101
		,name = ?T("位面探险随机奖励水")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 210
		,is_notice = 0
	}];
common_list(1241101) ->   [	#drop_son{
		drop_id = 1241101
		,name = ?T("英雄物语毁灭天性掉落")
		,item_bid = 28908
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1241101
		,name = ?T("英雄物语毁灭天性掉落")
		,item_bid = 28908
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1241101
		,name = ?T("英雄物语毁灭天性掉落")
		,item_bid = 28908
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1241101
		,name = ?T("英雄物语毁灭天性掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1241101
		,name = ?T("英雄物语毁灭天性掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1241101
		,name = ?T("英雄物语毁灭天性掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1240101) ->   [	#drop_son{
		drop_id = 1240101
		,name = ?T("英雄物语冰雪意志掉落")
		,item_bid = 24901
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1240101
		,name = ?T("英雄物语冰雪意志掉落")
		,item_bid = 24901
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1240101
		,name = ?T("英雄物语冰雪意志掉落")
		,item_bid = 24901
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1240101
		,name = ?T("英雄物语冰雪意志掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1240101
		,name = ?T("英雄物语冰雪意志掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1240101
		,name = ?T("英雄物语冰雪意志掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1239101) ->   [	#drop_son{
		drop_id = 1239101
		,name = ?T("英雄物语刺客奥义掉落")
		,item_bid = 26903
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1239101
		,name = ?T("英雄物语刺客奥义掉落")
		,item_bid = 26903
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1239101
		,name = ?T("英雄物语刺客奥义掉落")
		,item_bid = 26903
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1239101
		,name = ?T("英雄物语刺客奥义掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1239101
		,name = ?T("英雄物语刺客奥义掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1239101
		,name = ?T("英雄物语刺客奥义掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1238101) ->   [	#drop_son{
		drop_id = 1238101
		,name = ?T("英雄物语生命与死亡掉落")
		,item_bid = 26906
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1238101
		,name = ?T("英雄物语生命与死亡掉落")
		,item_bid = 26906
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1238101
		,name = ?T("英雄物语生命与死亡掉落")
		,item_bid = 26906
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1238101
		,name = ?T("英雄物语生命与死亡掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1238101
		,name = ?T("英雄物语生命与死亡掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1238101
		,name = ?T("英雄物语生命与死亡掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1237101) ->   [	#drop_son{
		drop_id = 1237101
		,name = ?T("英雄物语冥王秘典掉落")
		,item_bid = 28901
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1237101
		,name = ?T("英雄物语冥王秘典掉落")
		,item_bid = 28901
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1237101
		,name = ?T("英雄物语冥王秘典掉落")
		,item_bid = 28901
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1237101
		,name = ?T("英雄物语冥王秘典掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1237101
		,name = ?T("英雄物语冥王秘典掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1237101
		,name = ?T("英雄物语冥王秘典掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1236101) ->   [	#drop_son{
		drop_id = 1236101
		,name = ?T("英雄物语独角天使掉落")
		,item_bid = 27905
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1236101
		,name = ?T("英雄物语独角天使掉落")
		,item_bid = 27905
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1236101
		,name = ?T("英雄物语独角天使掉落")
		,item_bid = 27905
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1236101
		,name = ?T("英雄物语独角天使掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1236101
		,name = ?T("英雄物语独角天使掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1236101
		,name = ?T("英雄物语独角天使掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1235101) ->   [	#drop_son{
		drop_id = 1235101
		,name = ?T("英雄物语痛苦之源掉落")
		,item_bid = 28904
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1235101
		,name = ?T("英雄物语痛苦之源掉落")
		,item_bid = 28904
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1235101
		,name = ?T("英雄物语痛苦之源掉落")
		,item_bid = 28904
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1235101
		,name = ?T("英雄物语痛苦之源掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1235101
		,name = ?T("英雄物语痛苦之源掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1235101
		,name = ?T("英雄物语痛苦之源掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1234101) ->   [	#drop_son{
		drop_id = 1234101
		,name = ?T("英雄物语智慧女神掉落")
		,item_bid = 26905
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1234101
		,name = ?T("英雄物语智慧女神掉落")
		,item_bid = 26905
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1234101
		,name = ?T("英雄物语智慧女神掉落")
		,item_bid = 26905
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1234101
		,name = ?T("英雄物语智慧女神掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1234101
		,name = ?T("英雄物语智慧女神掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1234101
		,name = ?T("英雄物语智慧女神掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1233101) ->   [	#drop_son{
		drop_id = 1233101
		,name = ?T("英雄物语薪火传承掉落")
		,item_bid = 25906
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1233101
		,name = ?T("英雄物语薪火传承掉落")
		,item_bid = 25906
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1233101
		,name = ?T("英雄物语薪火传承掉落")
		,item_bid = 25906
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1233101
		,name = ?T("英雄物语薪火传承掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1233101
		,name = ?T("英雄物语薪火传承掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1233101
		,name = ?T("英雄物语薪火传承掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1232101) ->   [	#drop_son{
		drop_id = 1232101
		,name = ?T("英雄物语暴虐成性掉落")
		,item_bid = 28908
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1232101
		,name = ?T("英雄物语暴虐成性掉落")
		,item_bid = 28908
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1232101
		,name = ?T("英雄物语暴虐成性掉落")
		,item_bid = 28908
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1232101
		,name = ?T("英雄物语暴虐成性掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1232101
		,name = ?T("英雄物语暴虐成性掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1232101
		,name = ?T("英雄物语暴虐成性掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1231101) ->   [	#drop_son{
		drop_id = 1231101
		,name = ?T("英雄物语冰雪秘史掉落")
		,item_bid = 24902
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1231101
		,name = ?T("英雄物语冰雪秘史掉落")
		,item_bid = 24902
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1231101
		,name = ?T("英雄物语冰雪秘史掉落")
		,item_bid = 24902
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1231101
		,name = ?T("英雄物语冰雪秘史掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1231101
		,name = ?T("英雄物语冰雪秘史掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1231101
		,name = ?T("英雄物语冰雪秘史掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1230101) ->   [	#drop_son{
		drop_id = 1230101
		,name = ?T("英雄物语战力贺礼掉落")
		,item_bid = 1
		,item_num = 200000
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(1229101) ->   [	#drop_son{
		drop_id = 1229101
		,name = ?T("英雄物语战力贺礼掉落")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(1228101) ->   [	#drop_son{
		drop_id = 1228101
		,name = ?T("英雄物语等级贺礼掉落")
		,item_bid = 1
		,item_num = 200000
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(1227101) ->   [	#drop_son{
		drop_id = 1227101
		,name = ?T("英雄物语等级贺礼掉落")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(1226101) ->   [	#drop_son{
		drop_id = 1226101
		,name = ?T("英雄物语倾覆掉落")
		,item_bid = 27902
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1226101
		,name = ?T("英雄物语倾覆掉落")
		,item_bid = 27902
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1226101
		,name = ?T("英雄物语倾覆掉落")
		,item_bid = 27902
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1226101
		,name = ?T("英雄物语倾覆掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1226101
		,name = ?T("英雄物语倾覆掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1226101
		,name = ?T("英雄物语倾覆掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1225101) ->   [	#drop_son{
		drop_id = 1225101
		,name = ?T("英雄物语宿怨掉落")
		,item_bid = 25909
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1225101
		,name = ?T("英雄物语宿怨掉落")
		,item_bid = 25909
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1225101
		,name = ?T("英雄物语宿怨掉落")
		,item_bid = 25909
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1225101
		,name = ?T("英雄物语宿怨掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1225101
		,name = ?T("英雄物语宿怨掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1225101
		,name = ?T("英雄物语宿怨掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1224101) ->   [	#drop_son{
		drop_id = 1224101
		,name = ?T("英雄物语时光的感慨掉落")
		,item_bid = 26803
		,item_num = 30
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1224101
		,name = ?T("英雄物语时光的感慨掉落")
		,item_bid = 26803
		,item_num = 3
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1224101
		,name = ?T("英雄物语时光的感慨掉落")
		,item_bid = 26803
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1224101
		,name = ?T("英雄物语时光的感慨掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1224101
		,name = ?T("英雄物语时光的感慨掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 165
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1224101
		,name = ?T("英雄物语时光的感慨掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 125
		,is_notice = 0
	}];
common_list(1223101) ->   [	#drop_son{
		drop_id = 1223101
		,name = ?T("英雄物语功夫大师掉落")
		,item_bid = 26901
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1223101
		,name = ?T("英雄物语功夫大师掉落")
		,item_bid = 26901
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1223101
		,name = ?T("英雄物语功夫大师掉落")
		,item_bid = 26901
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1223101
		,name = ?T("英雄物语功夫大师掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1223101
		,name = ?T("英雄物语功夫大师掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1223101
		,name = ?T("英雄物语功夫大师掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1222101) ->   [	#drop_son{
		drop_id = 1222101
		,name = ?T("英雄物语月神光辉掉落")
		,item_bid = 27801
		,item_num = 30
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1222101
		,name = ?T("英雄物语月神光辉掉落")
		,item_bid = 27801
		,item_num = 3
		,bind = 1
		,rand = 160
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1222101
		,name = ?T("英雄物语月神光辉掉落")
		,item_bid = 27801
		,item_num = 5
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1222101
		,name = ?T("英雄物语月神光辉掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1222101
		,name = ?T("英雄物语月神光辉掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1222101
		,name = ?T("英雄物语月神光辉掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 256
		,is_notice = 0
	}];
common_list(1221101) ->   [	#drop_son{
		drop_id = 1221101
		,name = ?T("英雄物语神灵代言掉落")
		,item_bid = 27906
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1221101
		,name = ?T("英雄物语神灵代言掉落")
		,item_bid = 27906
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1221101
		,name = ?T("英雄物语神灵代言掉落")
		,item_bid = 27906
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1221101
		,name = ?T("英雄物语神灵代言掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1221101
		,name = ?T("英雄物语神灵代言掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1221101
		,name = ?T("英雄物语神灵代言掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1220101) ->   [	#drop_son{
		drop_id = 1220101
		,name = ?T("英雄物语剑中豪杰掉落")
		,item_bid = 25902
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1220101
		,name = ?T("英雄物语剑中豪杰掉落")
		,item_bid = 25902
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1220101
		,name = ?T("英雄物语剑中豪杰掉落")
		,item_bid = 25902
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1220101
		,name = ?T("英雄物语剑中豪杰掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1220101
		,name = ?T("英雄物语剑中豪杰掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1220101
		,name = ?T("英雄物语剑中豪杰掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1219101) ->   [	#drop_son{
		drop_id = 1219101
		,name = ?T("英雄物语自然亲和掉落")
		,item_bid = 26804
		,item_num = 30
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1219101
		,name = ?T("英雄物语自然亲和掉落")
		,item_bid = 26804
		,item_num = 3
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1219101
		,name = ?T("英雄物语自然亲和掉落")
		,item_bid = 26804
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1219101
		,name = ?T("英雄物语自然亲和掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1219101
		,name = ?T("英雄物语自然亲和掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 165
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1219101
		,name = ?T("英雄物语自然亲和掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 125
		,is_notice = 0
	}];
common_list(1218101) ->   [	#drop_son{
		drop_id = 1218101
		,name = ?T("英雄物语柔情似水掉落")
		,item_bid = 24802
		,item_num = 30
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1218101
		,name = ?T("英雄物语柔情似水掉落")
		,item_bid = 24802
		,item_num = 3
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1218101
		,name = ?T("英雄物语柔情似水掉落")
		,item_bid = 24802
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1218101
		,name = ?T("英雄物语柔情似水掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1218101
		,name = ?T("英雄物语柔情似水掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 165
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1218101
		,name = ?T("英雄物语柔情似水掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 125
		,is_notice = 0
	}];
common_list(1217101) ->   [	#drop_son{
		drop_id = 1217101
		,name = ?T("英雄物语神之叹息掉落")
		,item_bid = 26900
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1217101
		,name = ?T("英雄物语神之叹息掉落")
		,item_bid = 26900
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1217101
		,name = ?T("英雄物语神之叹息掉落")
		,item_bid = 26900
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1217101
		,name = ?T("英雄物语神之叹息掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1217101
		,name = ?T("英雄物语神之叹息掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1217101
		,name = ?T("英雄物语神之叹息掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1216101) ->   [	#drop_son{
		drop_id = 1216101
		,name = ?T("英雄物语羽族女王掉落")
		,item_bid = 25804
		,item_num = 30
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1216101
		,name = ?T("英雄物语羽族女王掉落")
		,item_bid = 25804
		,item_num = 3
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1216101
		,name = ?T("英雄物语羽族女王掉落")
		,item_bid = 25804
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1216101
		,name = ?T("英雄物语羽族女王掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1216101
		,name = ?T("英雄物语羽族女王掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 165
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1216101
		,name = ?T("英雄物语羽族女王掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 125
		,is_notice = 0
	}];
common_list(1215101) ->   [	#drop_son{
		drop_id = 1215101
		,name = ?T("英雄物语血族的艺术掉落")
		,item_bid = 25905
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1215101
		,name = ?T("英雄物语血族的艺术掉落")
		,item_bid = 25905
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1215101
		,name = ?T("英雄物语血族的艺术掉落")
		,item_bid = 25905
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1215101
		,name = ?T("英雄物语血族的艺术掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1215101
		,name = ?T("英雄物语血族的艺术掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1215101
		,name = ?T("英雄物语血族的艺术掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1214101) ->   [	#drop_son{
		drop_id = 1214101
		,name = ?T("英雄物语诸神黄昏掉落")
		,item_bid = 26900
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1214101
		,name = ?T("英雄物语诸神黄昏掉落")
		,item_bid = 26900
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1214101
		,name = ?T("英雄物语诸神黄昏掉落")
		,item_bid = 26900
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1214101
		,name = ?T("英雄物语诸神黄昏掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1214101
		,name = ?T("英雄物语诸神黄昏掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1214101
		,name = ?T("英雄物语诸神黄昏掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1213101) ->   [	#drop_son{
		drop_id = 1213101
		,name = ?T("英雄物语白昼与黑夜掉落")
		,item_bid = 25904
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1213101
		,name = ?T("英雄物语白昼与黑夜掉落")
		,item_bid = 25904
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1213101
		,name = ?T("英雄物语白昼与黑夜掉落")
		,item_bid = 25904
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1213101
		,name = ?T("英雄物语白昼与黑夜掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1213101
		,name = ?T("英雄物语白昼与黑夜掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1213101
		,name = ?T("英雄物语白昼与黑夜掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1212101) ->   [	#drop_son{
		drop_id = 1212101
		,name = ?T("英雄物语傀儡与影子掉落")
		,item_bid = 28801
		,item_num = 30
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1212101
		,name = ?T("英雄物语傀儡与影子掉落")
		,item_bid = 28801
		,item_num = 3
		,bind = 1
		,rand = 160
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1212101
		,name = ?T("英雄物语傀儡与影子掉落")
		,item_bid = 28801
		,item_num = 5
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1212101
		,name = ?T("英雄物语傀儡与影子掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1212101
		,name = ?T("英雄物语傀儡与影子掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1212101
		,name = ?T("英雄物语傀儡与影子掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 256
		,is_notice = 0
	}];
common_list(1211101) ->   [	#drop_son{
		drop_id = 1211101
		,name = ?T("英雄物语炎魔再临掉落")
		,item_bid = 25901
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1211101
		,name = ?T("英雄物语炎魔再临掉落")
		,item_bid = 25901
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1211101
		,name = ?T("英雄物语炎魔再临掉落")
		,item_bid = 25901
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1211101
		,name = ?T("英雄物语炎魔再临掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1211101
		,name = ?T("英雄物语炎魔再临掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1211101
		,name = ?T("英雄物语炎魔再临掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1210101) ->   [	#drop_son{
		drop_id = 1210101
		,name = ?T("英雄物语独眼王者掉落")
		,item_bid = 26900
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1210101
		,name = ?T("英雄物语独眼王者掉落")
		,item_bid = 26900
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1210101
		,name = ?T("英雄物语独眼王者掉落")
		,item_bid = 26900
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1210101
		,name = ?T("英雄物语独眼王者掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1210101
		,name = ?T("英雄物语独眼王者掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1210101
		,name = ?T("英雄物语独眼王者掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1209101) ->   [	#drop_son{
		drop_id = 1209101
		,name = ?T("英雄物语恶作剧之王掉落")
		,item_bid = 25908
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1209101
		,name = ?T("英雄物语恶作剧之王掉落")
		,item_bid = 25908
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1209101
		,name = ?T("英雄物语恶作剧之王掉落")
		,item_bid = 25908
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1209101
		,name = ?T("英雄物语恶作剧之王掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1209101
		,name = ?T("英雄物语恶作剧之王掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1209101
		,name = ?T("英雄物语恶作剧之王掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1208101) ->   [	#drop_son{
		drop_id = 1208101
		,name = ?T("英雄物语亡者之瞳掉落")
		,item_bid = 28907
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1208101
		,name = ?T("英雄物语亡者之瞳掉落")
		,item_bid = 28907
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1208101
		,name = ?T("英雄物语亡者之瞳掉落")
		,item_bid = 28907
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1208101
		,name = ?T("英雄物语亡者之瞳掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1208101
		,name = ?T("英雄物语亡者之瞳掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1208101
		,name = ?T("英雄物语亡者之瞳掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1207101) ->   [	#drop_son{
		drop_id = 1207101
		,name = ?T("英雄物语神王与天后掉落")
		,item_bid = 27901
		,item_num = 50
		,bind = 1
		,rand = 3
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1207101
		,name = ?T("英雄物语神王与天后掉落")
		,item_bid = 27901
		,item_num = 1
		,bind = 1
		,rand = 195
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1207101
		,name = ?T("英雄物语神王与天后掉落")
		,item_bid = 27901
		,item_num = 2
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1207101
		,name = ?T("英雄物语神王与天后掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1207101
		,name = ?T("英雄物语神王与天后掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1207101
		,name = ?T("英雄物语神王与天后掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 262
		,is_notice = 0
	}];
common_list(1206101) ->   [	#drop_son{
		drop_id = 1206101
		,name = ?T("英雄物语噬灵秘术掉落")
		,item_bid = 28803
		,item_num = 30
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1206101
		,name = ?T("英雄物语噬灵秘术掉落")
		,item_bid = 28803
		,item_num = 3
		,bind = 1
		,rand = 160
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1206101
		,name = ?T("英雄物语噬灵秘术掉落")
		,item_bid = 28803
		,item_num = 5
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1206101
		,name = ?T("英雄物语噬灵秘术掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1206101
		,name = ?T("英雄物语噬灵秘术掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1206101
		,name = ?T("英雄物语噬灵秘术掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 256
		,is_notice = 0
	}];
common_list(1205101) ->   [	#drop_son{
		drop_id = 1205101
		,name = ?T("英雄物语石中剑·亚瑟掉落")
		,item_bid = 24800
		,item_num = 30
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1205101
		,name = ?T("英雄物语石中剑·亚瑟掉落")
		,item_bid = 24800
		,item_num = 3
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1205101
		,name = ?T("英雄物语石中剑·亚瑟掉落")
		,item_bid = 24800
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1205101
		,name = ?T("英雄物语石中剑·亚瑟掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1205101
		,name = ?T("英雄物语石中剑·亚瑟掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 165
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1205101
		,name = ?T("英雄物语石中剑·亚瑟掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 125
		,is_notice = 0
	}];
common_list(1204101) ->   [	#drop_son{
		drop_id = 1204101
		,name = ?T("英雄物语沙漠守望掉落")
		,item_bid = 26907
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1204101
		,name = ?T("英雄物语沙漠守望掉落")
		,item_bid = 26907
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1204101
		,name = ?T("英雄物语沙漠守望掉落")
		,item_bid = 26907
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1204101
		,name = ?T("英雄物语沙漠守望掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1204101
		,name = ?T("英雄物语沙漠守望掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1204101
		,name = ?T("英雄物语沙漠守望掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1203101) ->   [	#drop_son{
		drop_id = 1203101
		,name = ?T("英雄物语时空旅人掉落")
		,item_bid = 24906
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1203101
		,name = ?T("英雄物语时空旅人掉落")
		,item_bid = 24906
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1203101
		,name = ?T("英雄物语时空旅人掉落")
		,item_bid = 24906
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1203101
		,name = ?T("英雄物语时空旅人掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1203101
		,name = ?T("英雄物语时空旅人掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1203101
		,name = ?T("英雄物语时空旅人掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1202101) ->   [	#drop_son{
		drop_id = 1202101
		,name = ?T("英雄物语战神宣言掉落")
		,item_bid = 24908
		,item_num = 50
		,bind = 1
		,rand = 4
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1202101
		,name = ?T("英雄物语战神宣言掉落")
		,item_bid = 24908
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1202101
		,name = ?T("英雄物语战神宣言掉落")
		,item_bid = 24908
		,item_num = 2
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1202101
		,name = ?T("英雄物语战神宣言掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1202101
		,name = ?T("英雄物语战神宣言掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1202101
		,name = ?T("英雄物语战神宣言掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 236
		,is_notice = 0
	}];
common_list(1201101) ->   [	#drop_son{
		drop_id = 1201101
		,name = ?T("英雄物语魔法学徒掉落")
		,item_bid = 25801
		,item_num = 30
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1201101
		,name = ?T("英雄物语魔法学徒掉落")
		,item_bid = 25801
		,item_num = 3
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1201101
		,name = ?T("英雄物语魔法学徒掉落")
		,item_bid = 25801
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1201101
		,name = ?T("英雄物语魔法学徒掉落")
		,item_bid = 10001
		,item_num = 50
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1201101
		,name = ?T("英雄物语魔法学徒掉落")
		,item_bid = 10450
		,item_num = 60
		,bind = 1
		,rand = 165
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1201101
		,name = ?T("英雄物语魔法学徒掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 125
		,is_notice = 0
	}];
common_list(1128101) ->   [	#drop_son{
		drop_id = 1128101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1128101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1128101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1127101) ->   [	#drop_son{
		drop_id = 1127101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1127101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1127101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1126101) ->   [	#drop_son{
		drop_id = 1126101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1126101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1126101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1125101) ->   [	#drop_son{
		drop_id = 1125101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1125101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1125101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1124101) ->   [	#drop_son{
		drop_id = 1124101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1124101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1124101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1123101) ->   [	#drop_son{
		drop_id = 1123101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1123101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1123101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1122101) ->   [	#drop_son{
		drop_id = 1122101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1122101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1122101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1121101) ->   [	#drop_son{
		drop_id = 1121101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1121101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10702
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1121101
		,name = ?T("萌宠出行孵化锤子掉落")
		,item_bid = 10703
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1118101) ->   [	#drop_son{
		drop_id = 1118101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1118101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1118101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1117101) ->   [	#drop_son{
		drop_id = 1117101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1117101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1117101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1116101) ->   [	#drop_son{
		drop_id = 1116101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1116101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1116101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1115101) ->   [	#drop_son{
		drop_id = 1115101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1115101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1115101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1114101) ->   [	#drop_son{
		drop_id = 1114101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1114101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1114101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1113101) ->   [	#drop_son{
		drop_id = 1113101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1113101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1113101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1112101) ->   [	#drop_son{
		drop_id = 1112101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1112101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1112101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1111101) ->   [	#drop_son{
		drop_id = 1111101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1111101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10602
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1111101
		,name = ?T("萌宠出行精灵蛋掉落")
		,item_bid = 10603
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1078101) ->   [	#drop_son{
		drop_id = 1078101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100536
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1078101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100537
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1078101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100538
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1078101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100539
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1078101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100540
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1077101) ->   [	#drop_son{
		drop_id = 1077101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100531
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1077101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100532
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1077101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100533
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1077101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100534
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1077101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100535
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1076101) ->   [	#drop_son{
		drop_id = 1076101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100526
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1076101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100527
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1076101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100528
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1076101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100529
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1076101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100530
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1075101) ->   [	#drop_son{
		drop_id = 1075101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100521
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1075101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100522
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1075101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100523
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1075101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100524
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1075101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100525
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1074101) ->   [	#drop_son{
		drop_id = 1074101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100516
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1074101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100517
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1074101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100518
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1074101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100519
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1074101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100520
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1073101) ->   [	#drop_son{
		drop_id = 1073101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100511
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1073101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100512
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1073101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100513
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1073101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100514
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1073101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100515
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1072101) ->   [	#drop_son{
		drop_id = 1072101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100506
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1072101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100507
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1072101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100508
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1072101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100509
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1072101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100510
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1071101) ->   [	#drop_son{
		drop_id = 1071101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100501
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1071101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100502
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1071101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100503
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1071101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100504
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1071101
		,name = ?T("萌宠出行日记掉落")
		,item_bid = 100505
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1070101) ->   [	#drop_son{
		drop_id = 1070101
		,name = ?T("萌宠首次出行日记掉落")
		,item_bid = 100501
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1068101) ->   [	#drop_son{
		drop_id = 1068101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1068101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1068101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1068101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1068101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(1067101) ->   [	#drop_son{
		drop_id = 1067101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1067101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1067101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1067101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1067101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(1066101) ->   [	#drop_son{
		drop_id = 1066101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1066101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1066101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1066101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1066101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1065101) ->   [	#drop_son{
		drop_id = 1065101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1065101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1065101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1065101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1065101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1064101) ->   [	#drop_son{
		drop_id = 1064101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1064101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1064101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1064101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1064101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1063101) ->   [	#drop_son{
		drop_id = 1063101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1063101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1063101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1063101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1063101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1062101) ->   [	#drop_son{
		drop_id = 1062101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1062101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1062101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1062101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1062101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1061101) ->   [	#drop_son{
		drop_id = 1061101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1061101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100402
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1061101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1061101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1061101
		,name = ?T("萌宠出行明信片掉落")
		,item_bid = 100405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1060101) ->   [	#drop_son{
		drop_id = 1060101
		,name = ?T("萌宠首次出行明信片掉落")
		,item_bid = 100401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}];
common_list(1058101) ->   [	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1058101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1057101) ->   [	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1057101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1056101) ->   [	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1056101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1055101) ->   [	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1055101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(1054101) ->   [	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1054101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1053101) ->   [	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1053101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1052101) ->   [	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1052101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1051101) ->   [	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100311
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1051101
		,name = ?T("萌宠出行珍品掉落")
		,item_bid = 100312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1050101) ->   [	#drop_son{
		drop_id = 1050101
		,name = ?T("萌宠首次出行珍品掉落")
		,item_bid = 100301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1048501) ->   [	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200501
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200502
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200503
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200504
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200505
		,item_num = 1
		,bind = 1
		,rand = 16
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200506
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200507
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200508
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200509
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200510
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200511
		,item_num = 1
		,bind = 1
		,rand = 16
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200512
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200513
		,item_num = 1
		,bind = 1
		,rand = 16
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200514
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(1047501) ->   [	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200501
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200502
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200503
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200504
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200505
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200506
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200507
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200508
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200509
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200510
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200511
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200512
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200513
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200514
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}];
common_list(1046501) ->   [	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200501
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200502
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200503
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200504
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200505
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200506
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200507
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200508
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200509
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200510
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200511
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200512
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200513
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200514
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}];
common_list(1045501) ->   [	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200501
		,item_num = 1
		,bind = 1
		,rand = 74
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200502
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200503
		,item_num = 1
		,bind = 1
		,rand = 74
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200504
		,item_num = 1
		,bind = 1
		,rand = 74
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200505
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200506
		,item_num = 1
		,bind = 1
		,rand = 74
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200507
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200508
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200509
		,item_num = 1
		,bind = 1
		,rand = 74
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200510
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200511
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200512
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200513
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200514
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1044501) ->   [	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200501
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200502
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200503
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200504
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200505
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200506
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200507
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200508
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200509
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200510
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200511
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200512
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200513
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200514
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1043501) ->   [	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200501
		,item_num = 1
		,bind = 1
		,rand = 370
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200502
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200503
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200504
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200505
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200506
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200507
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200508
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200509
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200510
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200511
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200512
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200513
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043501
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200514
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1048401) ->   [	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 16
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 16
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 16
		,is_notice = 0
	}];
common_list(1048301) ->   [	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 370
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
	}];
common_list(1048201) ->   [	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 25
		,is_notice = 0
	}];
common_list(1048101) ->   [	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 370
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1048101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(1047401) ->   [	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 26
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1047301) ->   [	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1047201) ->   [	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1047101) ->   [	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1047101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(1046401) ->   [	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 370
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1046301) ->   [	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1046201) ->   [	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 61
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 61
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 61
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 61
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 61
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 61
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1046101) ->   [	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1046101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}];
common_list(1045401) ->   [	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 33
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1045301) ->   [	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 133
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 133
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 133
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1045201) ->   [	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1045101) ->   [	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1045101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1044401) ->   [	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1044301) ->   [	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 370
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1044201) ->   [	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1044101) ->   [	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 123
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1044101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1043401) ->   [	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 370
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1043301) ->   [	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1043201) ->   [	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1043101) ->   [	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 133
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 133
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 133
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1043101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1042401) ->   [	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1042301) ->   [	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1042201) ->   [	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1042101) ->   [	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 370
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1042101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1041401) ->   [	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200401
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200402
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200403
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200404
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200405
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200406
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200407
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200408
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200409
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200410
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200411
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200412
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200413
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041401
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200414
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1041301) ->   [	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200301
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200302
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200303
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200304
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200305
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200306
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200307
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200308
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200309
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200310
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200311
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200312
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200313
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041301
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200314
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1041201) ->   [	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200201
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200202
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200203
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200204
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200205
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200206
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200207
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200208
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200209
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200210
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200211
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200212
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200213
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041201
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200214
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1041101) ->   [	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200101
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200102
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200103
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200104
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200105
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200106
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200107
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200108
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200109
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200110
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200111
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200112
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 1041101
		,name = ?T("萌宠出行家具掉落")
		,item_bid = 200114
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(1040101) ->   [	#drop_son{
		drop_id = 1040101
		,name = ?T("萌宠首次出行家具掉落")
		,item_bid = 200113
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(81004) ->   [	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 182
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 182
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 182
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 101
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81004
		,name = ?T("保底橙精灵孵化掉落4")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 1
	}];
common_list(81003) ->   [	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 240
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 240
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 238
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 240
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81003
		,name = ?T("精灵蛋 孵化掉落3")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 2
		,is_notice = 1
	}];
common_list(81002) ->   [	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 1500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 550
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 55
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 55
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 55
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81002
		,name = ?T("精灵蛋 孵化掉落2")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 1
	}];
common_list(81001) ->   [	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111001
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111002
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111003
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111004
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 111005
		,item_num = 1
		,bind = 1
		,rand = 1900
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112001
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112002
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112003
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 112004
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113001
		,item_num = 1
		,bind = 1
		,rand = 19
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113002
		,item_num = 1
		,bind = 1
		,rand = 18
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113003
		,item_num = 1
		,bind = 1
		,rand = 18
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113004
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113005
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113006
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113007
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 1
	}, 	#drop_son{
		drop_id = 81001
		,name = ?T("精灵蛋 孵化掉落1")
		,item_bid = 113008
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 1
	}];
common_list(80012) ->   [	#drop_son{
		drop_id = 80012
		,name = ?T("精英段位赛_王者赛失败")
		,item_bid = 10450
		,item_num = 30
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80012
		,name = ?T("精英段位赛_王者赛失败")
		,item_bid = 37001
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80012
		,name = ?T("精英段位赛_王者赛失败")
		,item_bid = 10001
		,item_num = 20
		,bind = 1
		,rand = 350
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80012
		,name = ?T("精英段位赛_王者赛失败")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 235
		,is_notice = 0
	}];
common_list(80011) ->   [	#drop_son{
		drop_id = 80011
		,name = ?T("精英段位赛_王者赛胜利")
		,item_bid = 10450
		,item_num = 50
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80011
		,name = ?T("精英段位赛_王者赛胜利")
		,item_bid = 37001
		,item_num = 2
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80011
		,name = ?T("精英段位赛_王者赛胜利")
		,item_bid = 10001
		,item_num = 30
		,bind = 1
		,rand = 350
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80011
		,name = ?T("精英段位赛_王者赛胜利")
		,item_bid = 72001
		,item_num = 5
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(80002) ->   [	#drop_son{
		drop_id = 80002
		,name = ?T("精英段位赛_常规赛失败")
		,item_bid = 10450
		,item_num = 20
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80002
		,name = ?T("精英段位赛_常规赛失败")
		,item_bid = 37001
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80002
		,name = ?T("精英段位赛_常规赛失败")
		,item_bid = 10001
		,item_num = 14
		,bind = 1
		,rand = 400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80002
		,name = ?T("精英段位赛_常规赛失败")
		,item_bid = 72001
		,item_num = 2
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(80001) ->   [	#drop_son{
		drop_id = 80001
		,name = ?T("精英段位赛_常规赛胜利")
		,item_bid = 10450
		,item_num = 30
		,bind = 1
		,rand = 215
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80001
		,name = ?T("精英段位赛_常规赛胜利")
		,item_bid = 37001
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80001
		,name = ?T("精英段位赛_常规赛胜利")
		,item_bid = 10001
		,item_num = 20
		,bind = 1
		,rand = 350
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 80001
		,name = ?T("精英段位赛_常规赛胜利")
		,item_bid = 72001
		,item_num = 3
		,bind = 1
		,rand = 235
		,is_notice = 0
	}];
common_list(79003) ->   [	#drop_son{
		drop_id = 79003
		,name = ?T("试炼之境通关掉落_15关")
		,item_bid = 10403
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 79003
		,name = ?T("试炼之境通关掉落_15关")
		,item_bid = 37001
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 79003
		,name = ?T("试炼之境通关掉落_15关")
		,item_bid = 29
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 79003
		,name = ?T("试炼之境通关掉落_15关")
		,item_bid = 25
		,item_num = 100
		,bind = 1
		,rand = 400
		,is_notice = 0
	}];
common_list(79002) ->   [	#drop_son{
		drop_id = 79002
		,name = ?T("试炼之境通关掉落_10关")
		,item_bid = 37001
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 79002
		,name = ?T("试炼之境通关掉落_10关")
		,item_bid = 29
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 79002
		,name = ?T("试炼之境通关掉落_10关")
		,item_bid = 25
		,item_num = 100
		,bind = 1
		,rand = 500
		,is_notice = 0
	}];
common_list(79001) ->   [	#drop_son{
		drop_id = 79001
		,name = ?T("试炼之境通关掉落_5关")
		,item_bid = 29
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 79001
		,name = ?T("试炼之境通关掉落_5关")
		,item_bid = 25
		,item_num = 100
		,bind = 1
		,rand = 700
		,is_notice = 0
	}];
common_list(60067) ->   [	#drop_son{
		drop_id = 60067
		,name = ?T("星命塔首通随机水瓶4")
		,item_bid = 61103
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60067
		,name = ?T("星命塔首通随机水瓶4")
		,item_bid = 61113
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60067
		,name = ?T("星命塔首通随机水瓶4")
		,item_bid = 61123
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60066) ->   [	#drop_son{
		drop_id = 60066
		,name = ?T("星命塔首通随机水瓶3")
		,item_bid = 61102
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60066
		,name = ?T("星命塔首通随机水瓶3")
		,item_bid = 61112
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60066
		,name = ?T("星命塔首通随机水瓶3")
		,item_bid = 61122
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60065) ->   [	#drop_son{
		drop_id = 60065
		,name = ?T("星命塔首通随机水瓶2")
		,item_bid = 61101
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60065
		,name = ?T("星命塔首通随机水瓶2")
		,item_bid = 61111
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60065
		,name = ?T("星命塔首通随机水瓶2")
		,item_bid = 61121
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60064) ->   [	#drop_son{
		drop_id = 60064
		,name = ?T("星命塔首通随机水瓶1")
		,item_bid = 61100
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60064
		,name = ?T("星命塔首通随机水瓶1")
		,item_bid = 61110
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60064
		,name = ?T("星命塔首通随机水瓶1")
		,item_bid = 61120
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60063) ->   [	#drop_son{
		drop_id = 60063
		,name = ?T("星命塔首通随机水瓶4")
		,item_bid = 61003
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60063
		,name = ?T("星命塔首通随机水瓶4")
		,item_bid = 61013
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60063
		,name = ?T("星命塔首通随机水瓶4")
		,item_bid = 61023
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60062) ->   [	#drop_son{
		drop_id = 60062
		,name = ?T("星命塔首通随机水瓶3")
		,item_bid = 61002
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60062
		,name = ?T("星命塔首通随机水瓶3")
		,item_bid = 61012
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60062
		,name = ?T("星命塔首通随机水瓶3")
		,item_bid = 61022
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60061) ->   [	#drop_son{
		drop_id = 60061
		,name = ?T("星命塔首通随机水瓶2")
		,item_bid = 61001
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60061
		,name = ?T("星命塔首通随机水瓶2")
		,item_bid = 61011
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60061
		,name = ?T("星命塔首通随机水瓶2")
		,item_bid = 61021
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60060) ->   [	#drop_son{
		drop_id = 60060
		,name = ?T("星命塔首通随机水瓶1")
		,item_bid = 61000
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60060
		,name = ?T("星命塔首通随机水瓶1")
		,item_bid = 61010
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60060
		,name = ?T("星命塔首通随机水瓶1")
		,item_bid = 61020
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60059) ->   [	#drop_son{
		drop_id = 60059
		,name = ?T("星命塔首通随机摩羯4")
		,item_bid = 60903
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60059
		,name = ?T("星命塔首通随机摩羯4")
		,item_bid = 60913
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60059
		,name = ?T("星命塔首通随机摩羯4")
		,item_bid = 60923
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60058) ->   [	#drop_son{
		drop_id = 60058
		,name = ?T("星命塔首通随机摩羯3")
		,item_bid = 60902
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60058
		,name = ?T("星命塔首通随机摩羯3")
		,item_bid = 60912
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60058
		,name = ?T("星命塔首通随机摩羯3")
		,item_bid = 60922
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60057) ->   [	#drop_son{
		drop_id = 60057
		,name = ?T("星命塔首通随机摩羯2")
		,item_bid = 60901
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60057
		,name = ?T("星命塔首通随机摩羯2")
		,item_bid = 60911
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60057
		,name = ?T("星命塔首通随机摩羯2")
		,item_bid = 60921
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60056) ->   [	#drop_son{
		drop_id = 60056
		,name = ?T("星命塔首通随机摩羯1")
		,item_bid = 60900
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60056
		,name = ?T("星命塔首通随机摩羯1")
		,item_bid = 60910
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60056
		,name = ?T("星命塔首通随机摩羯1")
		,item_bid = 60920
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60055) ->   [	#drop_son{
		drop_id = 60055
		,name = ?T("星命塔首通随机射手4")
		,item_bid = 60803
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60055
		,name = ?T("星命塔首通随机射手4")
		,item_bid = 60813
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60055
		,name = ?T("星命塔首通随机射手4")
		,item_bid = 60823
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60054) ->   [	#drop_son{
		drop_id = 60054
		,name = ?T("星命塔首通随机射手3")
		,item_bid = 60802
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60054
		,name = ?T("星命塔首通随机射手3")
		,item_bid = 60812
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60054
		,name = ?T("星命塔首通随机射手3")
		,item_bid = 60822
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60053) ->   [	#drop_son{
		drop_id = 60053
		,name = ?T("星命塔首通随机射手2")
		,item_bid = 60801
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60053
		,name = ?T("星命塔首通随机射手2")
		,item_bid = 60811
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60053
		,name = ?T("星命塔首通随机射手2")
		,item_bid = 60821
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60052) ->   [	#drop_son{
		drop_id = 60052
		,name = ?T("星命塔首通随机射手1")
		,item_bid = 60800
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60052
		,name = ?T("星命塔首通随机射手1")
		,item_bid = 60810
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60052
		,name = ?T("星命塔首通随机射手1")
		,item_bid = 60820
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60051) ->   [	#drop_son{
		drop_id = 60051
		,name = ?T("星命塔首通随机天蝎4")
		,item_bid = 60703
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60051
		,name = ?T("星命塔首通随机天蝎4")
		,item_bid = 60713
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60051
		,name = ?T("星命塔首通随机天蝎4")
		,item_bid = 60723
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60050) ->   [	#drop_son{
		drop_id = 60050
		,name = ?T("星命塔首通随机天蝎3")
		,item_bid = 60702
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60050
		,name = ?T("星命塔首通随机天蝎3")
		,item_bid = 60712
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60050
		,name = ?T("星命塔首通随机天蝎3")
		,item_bid = 60722
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60049) ->   [	#drop_son{
		drop_id = 60049
		,name = ?T("星命塔首通随机天蝎2")
		,item_bid = 60701
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60049
		,name = ?T("星命塔首通随机天蝎2")
		,item_bid = 60711
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60049
		,name = ?T("星命塔首通随机天蝎2")
		,item_bid = 60721
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60048) ->   [	#drop_son{
		drop_id = 60048
		,name = ?T("星命塔首通随机天蝎1")
		,item_bid = 60700
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60048
		,name = ?T("星命塔首通随机天蝎1")
		,item_bid = 60710
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60048
		,name = ?T("星命塔首通随机天蝎1")
		,item_bid = 60720
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60047) ->   [	#drop_son{
		drop_id = 60047
		,name = ?T("星命塔首通随机天秤4")
		,item_bid = 60603
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60047
		,name = ?T("星命塔首通随机天秤4")
		,item_bid = 60613
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60047
		,name = ?T("星命塔首通随机天秤4")
		,item_bid = 60623
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60046) ->   [	#drop_son{
		drop_id = 60046
		,name = ?T("星命塔首通随机天秤3")
		,item_bid = 60602
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60046
		,name = ?T("星命塔首通随机天秤3")
		,item_bid = 60612
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60046
		,name = ?T("星命塔首通随机天秤3")
		,item_bid = 60622
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60045) ->   [	#drop_son{
		drop_id = 60045
		,name = ?T("星命塔首通随机天秤2")
		,item_bid = 60601
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60045
		,name = ?T("星命塔首通随机天秤2")
		,item_bid = 60611
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60045
		,name = ?T("星命塔首通随机天秤2")
		,item_bid = 60621
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60044) ->   [	#drop_son{
		drop_id = 60044
		,name = ?T("星命塔首通随机天秤1")
		,item_bid = 60600
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60044
		,name = ?T("星命塔首通随机天秤1")
		,item_bid = 60610
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60044
		,name = ?T("星命塔首通随机天秤1")
		,item_bid = 60620
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60043) ->   [	#drop_son{
		drop_id = 60043
		,name = ?T("星命塔首通随机处女4")
		,item_bid = 60503
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60043
		,name = ?T("星命塔首通随机处女4")
		,item_bid = 60513
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60043
		,name = ?T("星命塔首通随机处女4")
		,item_bid = 60523
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60042) ->   [	#drop_son{
		drop_id = 60042
		,name = ?T("星命塔首通随机处女3")
		,item_bid = 60502
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60042
		,name = ?T("星命塔首通随机处女3")
		,item_bid = 60512
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60042
		,name = ?T("星命塔首通随机处女3")
		,item_bid = 60522
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60041) ->   [	#drop_son{
		drop_id = 60041
		,name = ?T("星命塔首通随机处女2")
		,item_bid = 60501
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60041
		,name = ?T("星命塔首通随机处女2")
		,item_bid = 60511
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60041
		,name = ?T("星命塔首通随机处女2")
		,item_bid = 60521
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60040) ->   [	#drop_son{
		drop_id = 60040
		,name = ?T("星命塔首通随机处女1")
		,item_bid = 60500
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60040
		,name = ?T("星命塔首通随机处女1")
		,item_bid = 60510
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60040
		,name = ?T("星命塔首通随机处女1")
		,item_bid = 60520
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60039) ->   [	#drop_son{
		drop_id = 60039
		,name = ?T("星命塔首通随机狮子4")
		,item_bid = 60403
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60039
		,name = ?T("星命塔首通随机狮子4")
		,item_bid = 60413
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60039
		,name = ?T("星命塔首通随机狮子4")
		,item_bid = 60423
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60038) ->   [	#drop_son{
		drop_id = 60038
		,name = ?T("星命塔首通随机狮子3")
		,item_bid = 60402
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60038
		,name = ?T("星命塔首通随机狮子3")
		,item_bid = 60412
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60038
		,name = ?T("星命塔首通随机狮子3")
		,item_bid = 60422
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60037) ->   [	#drop_son{
		drop_id = 60037
		,name = ?T("星命塔首通随机狮子2")
		,item_bid = 60401
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60037
		,name = ?T("星命塔首通随机狮子2")
		,item_bid = 60411
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60037
		,name = ?T("星命塔首通随机狮子2")
		,item_bid = 60421
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60036) ->   [	#drop_son{
		drop_id = 60036
		,name = ?T("星命塔首通随机狮子1")
		,item_bid = 60400
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60036
		,name = ?T("星命塔首通随机狮子1")
		,item_bid = 60410
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60036
		,name = ?T("星命塔首通随机狮子1")
		,item_bid = 60420
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60035) ->   [	#drop_son{
		drop_id = 60035
		,name = ?T("星命塔首通随机巨蟹4")
		,item_bid = 60303
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60035
		,name = ?T("星命塔首通随机巨蟹4")
		,item_bid = 60313
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60035
		,name = ?T("星命塔首通随机巨蟹4")
		,item_bid = 60323
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60034) ->   [	#drop_son{
		drop_id = 60034
		,name = ?T("星命塔首通随机巨蟹3")
		,item_bid = 60302
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60034
		,name = ?T("星命塔首通随机巨蟹3")
		,item_bid = 60312
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60034
		,name = ?T("星命塔首通随机巨蟹3")
		,item_bid = 60322
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60033) ->   [	#drop_son{
		drop_id = 60033
		,name = ?T("星命塔首通随机巨蟹2")
		,item_bid = 60301
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60033
		,name = ?T("星命塔首通随机巨蟹2")
		,item_bid = 60311
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60033
		,name = ?T("星命塔首通随机巨蟹2")
		,item_bid = 60321
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60032) ->   [	#drop_son{
		drop_id = 60032
		,name = ?T("星命塔首通随机巨蟹1")
		,item_bid = 60300
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60032
		,name = ?T("星命塔首通随机巨蟹1")
		,item_bid = 60310
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60032
		,name = ?T("星命塔首通随机巨蟹1")
		,item_bid = 60320
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60031) ->   [	#drop_son{
		drop_id = 60031
		,name = ?T("星命塔首通随机双子4")
		,item_bid = 60203
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60031
		,name = ?T("星命塔首通随机双子4")
		,item_bid = 60213
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60031
		,name = ?T("星命塔首通随机双子4")
		,item_bid = 60223
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60030) ->   [	#drop_son{
		drop_id = 60030
		,name = ?T("星命塔首通随机双子3")
		,item_bid = 60202
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60030
		,name = ?T("星命塔首通随机双子3")
		,item_bid = 60212
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60030
		,name = ?T("星命塔首通随机双子3")
		,item_bid = 60222
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60029) ->   [	#drop_son{
		drop_id = 60029
		,name = ?T("星命塔首通随机双子2")
		,item_bid = 60201
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60029
		,name = ?T("星命塔首通随机双子2")
		,item_bid = 60211
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60029
		,name = ?T("星命塔首通随机双子2")
		,item_bid = 60221
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60028) ->   [	#drop_son{
		drop_id = 60028
		,name = ?T("星命塔首通随机双子1")
		,item_bid = 60200
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60028
		,name = ?T("星命塔首通随机双子1")
		,item_bid = 60210
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60028
		,name = ?T("星命塔首通随机双子1")
		,item_bid = 60220
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60027) ->   [	#drop_son{
		drop_id = 60027
		,name = ?T("星命塔首通随机金牛4")
		,item_bid = 60103
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60027
		,name = ?T("星命塔首通随机金牛4")
		,item_bid = 60113
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60027
		,name = ?T("星命塔首通随机金牛4")
		,item_bid = 60123
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60026) ->   [	#drop_son{
		drop_id = 60026
		,name = ?T("星命塔首通随机金牛3")
		,item_bid = 60102
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60026
		,name = ?T("星命塔首通随机金牛3")
		,item_bid = 60112
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60026
		,name = ?T("星命塔首通随机金牛3")
		,item_bid = 60122
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60025) ->   [	#drop_son{
		drop_id = 60025
		,name = ?T("星命塔首通随机金牛2")
		,item_bid = 60101
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60025
		,name = ?T("星命塔首通随机金牛2")
		,item_bid = 60111
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60025
		,name = ?T("星命塔首通随机金牛2")
		,item_bid = 60121
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60024) ->   [	#drop_son{
		drop_id = 60024
		,name = ?T("星命塔首通随机金牛1")
		,item_bid = 60100
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60024
		,name = ?T("星命塔首通随机金牛1")
		,item_bid = 60110
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60024
		,name = ?T("星命塔首通随机金牛1")
		,item_bid = 60120
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60023) ->   [	#drop_son{
		drop_id = 60023
		,name = ?T("星命塔首通随机白羊4")
		,item_bid = 60003
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60023
		,name = ?T("星命塔首通随机白羊4")
		,item_bid = 60013
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60023
		,name = ?T("星命塔首通随机白羊4")
		,item_bid = 60023
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60022) ->   [	#drop_son{
		drop_id = 60022
		,name = ?T("星命塔首通随机白羊3")
		,item_bid = 60002
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60022
		,name = ?T("星命塔首通随机白羊3")
		,item_bid = 60012
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60022
		,name = ?T("星命塔首通随机白羊3")
		,item_bid = 60022
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60021) ->   [	#drop_son{
		drop_id = 60021
		,name = ?T("星命塔首通随机白羊2")
		,item_bid = 60001
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60021
		,name = ?T("星命塔首通随机白羊2")
		,item_bid = 60011
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60021
		,name = ?T("星命塔首通随机白羊2")
		,item_bid = 60021
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60020) ->   [	#drop_son{
		drop_id = 60020
		,name = ?T("星命塔首通随机白羊1")
		,item_bid = 60000
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60020
		,name = ?T("星命塔首通随机白羊1")
		,item_bid = 60010
		,item_num = 1
		,bind = 1
		,rand = 450
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60020
		,name = ?T("星命塔首通随机白羊1")
		,item_bid = 60020
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(60011) ->   [	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61100
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61101
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61102
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61103
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61110
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61111
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61112
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60011
		,name = ?T("星命塔掉落")
		,item_bid = 61113
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60010) ->   [	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61000
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61001
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61002
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61003
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61010
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61011
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61012
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60010
		,name = ?T("星命塔掉落")
		,item_bid = 61013
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60009) ->   [	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60900
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60901
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60902
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60903
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60910
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60911
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60912
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60009
		,name = ?T("星命塔掉落")
		,item_bid = 60913
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60008) ->   [	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60800
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60801
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60802
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60803
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60810
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60811
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60812
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60008
		,name = ?T("星命塔掉落")
		,item_bid = 60813
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60007) ->   [	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60700
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60701
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60702
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60703
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60710
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60711
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60712
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60007
		,name = ?T("星命塔掉落")
		,item_bid = 60713
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60006) ->   [	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60600
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60601
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60602
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60603
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60610
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60611
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60612
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60006
		,name = ?T("星命塔掉落")
		,item_bid = 60613
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60005) ->   [	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60500
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60501
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60502
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60503
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60510
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60511
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60512
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60005
		,name = ?T("星命塔掉落")
		,item_bid = 60513
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60004) ->   [	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60400
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60401
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60402
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60403
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60410
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60411
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60412
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60004
		,name = ?T("星命塔掉落")
		,item_bid = 60413
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60003) ->   [	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60300
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60301
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60302
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60303
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60310
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60311
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60312
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60003
		,name = ?T("星命塔掉落")
		,item_bid = 60313
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60002) ->   [	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60200
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60201
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60202
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60203
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60210
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60211
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60212
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60002
		,name = ?T("星命塔掉落")
		,item_bid = 60213
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60001) ->   [	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60100
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60101
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60102
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60103
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60110
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60111
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60112
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60001
		,name = ?T("星命塔掉落")
		,item_bid = 60113
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(60000) ->   [	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60000
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60001
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60002
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60003
		,item_num = 1
		,bind = 1
		,rand = 138
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60010
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60011
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60012
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 60000
		,name = ?T("星命塔掉落")
		,item_bid = 60013
		,item_num = 1
		,bind = 1
		,rand = 112
		,is_notice = 0
	}];
common_list(55024) ->   [	#drop_son{
		drop_id = 55024
		,name = ?T("随机110紫装掉落")
		,item_bid = 3214
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(55023) ->   [	#drop_son{
		drop_id = 55023
		,name = ?T("随机100紫装掉落")
		,item_bid = 3114
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(55022) ->   [	#drop_son{
		drop_id = 55022
		,name = ?T("随机90紫装掉落")
		,item_bid = 3104
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(55021) ->   [	#drop_son{
		drop_id = 55021
		,name = ?T("随机80紫装掉落")
		,item_bid = 3094
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(50201) ->   [	#drop_son{
		drop_id = 50201
		,name = ?T("神界秘宝掉落")
		,item_bid = 29905
		,item_num = 2
		,bind = 1
		,rand = 175
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50201
		,name = ?T("神界秘宝掉落")
		,item_bid = 29105
		,item_num = 2
		,bind = 1
		,rand = 275
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50201
		,name = ?T("神界秘宝掉落")
		,item_bid = 29205
		,item_num = 2
		,bind = 1
		,rand = 275
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50201
		,name = ?T("神界秘宝掉落")
		,item_bid = 29305
		,item_num = 2
		,bind = 1
		,rand = 275
		,is_notice = 0
	}];
common_list(50101) ->   [	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 50
		,bind = 1
		,rand = 125
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 80
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 100
		,bind = 1
		,rand = 305
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 120
		,bind = 1
		,rand = 185
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 150
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 180
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 200
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50101
		,name = ?T("神界特效宝箱掉落")
		,item_bid = 10450
		,item_num = 250
		,bind = 1
		,rand = 5
		,is_notice = 0
	}];
common_list(50000) ->   [	#drop_son{
		drop_id = 50000
		,name = ?T("神界冒险NPC掉落")
		,item_bid = 37001
		,item_num = 1
		,bind = 1
		,rand = 445
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50000
		,name = ?T("神界冒险NPC掉落")
		,item_bid = 37001
		,item_num = 2
		,bind = 1
		,rand = 255
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50000
		,name = ?T("神界冒险NPC掉落")
		,item_bid = 1
		,item_num = 66666
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50000
		,name = ?T("神界冒险NPC掉落")
		,item_bid = 1
		,item_num = 100000
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(50010) ->   [	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 140
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 140
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 139
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 92
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70304
		,item_num = 1
		,bind = 1
		,rand = 18
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70204
		,item_num = 1
		,bind = 1
		,rand = 18
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70404
		,item_num = 1
		,bind = 1
		,rand = 18
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50010
		,name = ?T("宝石副本90")
		,item_bid = 70104
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}];
common_list(50009) ->   [	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 157
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 85
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 85
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 85
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70304
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70204
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70404
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50009
		,name = ?T("宝石副本85")
		,item_bid = 70104
		,item_num = 1
		,bind = 1
		,rand = 13
		,is_notice = 0
	}];
common_list(50008) ->   [	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 170
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 170
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 175
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 170
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 70
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 70
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 70
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 65
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70304
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70204
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70404
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50008
		,name = ?T("宝石副本80")
		,item_bid = 70104
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}];
common_list(50007) ->   [	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 188
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 180
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70304
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70204
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70404
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50007
		,name = ?T("宝石副本75")
		,item_bid = 70104
		,item_num = 1
		,bind = 1
		,rand = 8
		,is_notice = 0
	}];
common_list(50006) ->   [	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 205
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 205
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 211
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 205
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 35
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70304
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70204
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70404
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50006
		,name = ?T("宝石副本70")
		,item_bid = 70104
		,item_num = 1
		,bind = 1
		,rand = 4
		,is_notice = 0
	}];
common_list(50005) ->   [	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70301
		,item_num = 1
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70201
		,item_num = 1
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70401
		,item_num = 1
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70101
		,item_num = 1
		,bind = 1
		,rand = 75
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 125
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 135
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 115
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 55
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50005
		,name = ?T("宝石副本65")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(50004) ->   [	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70301
		,item_num = 1
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70201
		,item_num = 1
		,bind = 1
		,rand = 90
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70401
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70101
		,item_num = 1
		,bind = 1
		,rand = 88
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 125
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 125
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 132
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 120
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 35
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 35
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50004
		,name = ?T("宝石副本60")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 30
		,is_notice = 0
	}];
common_list(50003) ->   [	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70301
		,item_num = 1
		,bind = 1
		,rand = 125
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70201
		,item_num = 1
		,bind = 1
		,rand = 130
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70401
		,item_num = 1
		,bind = 1
		,rand = 130
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70101
		,item_num = 1
		,bind = 1
		,rand = 125
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70302
		,item_num = 1
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70202
		,item_num = 1
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70402
		,item_num = 1
		,bind = 1
		,rand = 110
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70102
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70303
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70203
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70403
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50003
		,name = ?T("宝石副本55")
		,item_bid = 70103
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}];
common_list(50002) ->   [	#drop_son{
		drop_id = 50002
		,name = ?T("圣器副本")
		,item_bid = 4700
		,item_num = 1
		,bind = 1
		,rand = 720
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50002
		,name = ?T("圣器副本")
		,item_bid = 4710
		,item_num = 1
		,bind = 1
		,rand = 230
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50002
		,name = ?T("圣器副本")
		,item_bid = 4720
		,item_num = 1
		,bind = 1
		,rand = 50
		,is_notice = 0
	}];
common_list(50001) ->   [	#drop_son{
		drop_id = 50001
		,name = ?T("宝石副本")
		,item_bid = 70301
		,item_num = 1
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50001
		,name = ?T("宝石副本")
		,item_bid = 70201
		,item_num = 1
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50001
		,name = ?T("宝石副本")
		,item_bid = 70401
		,item_num = 1
		,bind = 1
		,rand = 250
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 50001
		,name = ?T("宝石副本")
		,item_bid = 70101
		,item_num = 1
		,bind = 1
		,rand = 250
		,is_notice = 0
	}];
common_list(75002) ->   [	#drop_son{
		drop_id = 75002
		,name = ?T("回归活动通关掉落1")
		,item_bid = 2020
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(75001) ->   [	#drop_son{
		drop_id = 75001
		,name = ?T("回归活动挂机掉落1")
		,item_bid = 2020
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70110) ->   [	#drop_son{
		drop_id = 70110
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2056
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70109) ->   [	#drop_son{
		drop_id = 70109
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2056
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70108) ->   [	#drop_son{
		drop_id = 70108
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2055
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70107) ->   [	#drop_son{
		drop_id = 70107
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2055
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70106) ->   [	#drop_son{
		drop_id = 70106
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2054
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70105) ->   [	#drop_son{
		drop_id = 70105
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2054
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70104) ->   [	#drop_son{
		drop_id = 70104
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2053
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70103) ->   [	#drop_son{
		drop_id = 70103
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2053
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70102) ->   [	#drop_son{
		drop_id = 70102
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2052
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70101) ->   [	#drop_son{
		drop_id = 70101
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2052
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70100) ->   [	#drop_son{
		drop_id = 70100
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2051
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70099) ->   [	#drop_son{
		drop_id = 70099
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2051
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70098) ->   [	#drop_son{
		drop_id = 70098
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2050
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70097) ->   [	#drop_son{
		drop_id = 70097
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2050
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70096) ->   [	#drop_son{
		drop_id = 70096
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2049
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70095) ->   [	#drop_son{
		drop_id = 70095
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2049
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70094) ->   [	#drop_son{
		drop_id = 70094
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2048
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70093) ->   [	#drop_son{
		drop_id = 70093
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2048
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70092) ->   [	#drop_son{
		drop_id = 70092
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2047
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70091) ->   [	#drop_son{
		drop_id = 70091
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2047
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70090) ->   [	#drop_son{
		drop_id = 70090
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2046
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70089) ->   [	#drop_son{
		drop_id = 70089
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2046
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70088) ->   [	#drop_son{
		drop_id = 70088
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2045
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70087) ->   [	#drop_son{
		drop_id = 70087
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2045
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70086) ->   [	#drop_son{
		drop_id = 70086
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2044
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70085) ->   [	#drop_son{
		drop_id = 70085
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2044
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70084) ->   [	#drop_son{
		drop_id = 70084
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2043
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70083) ->   [	#drop_son{
		drop_id = 70083
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2043
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70082) ->   [	#drop_son{
		drop_id = 70082
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2042
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70081) ->   [	#drop_son{
		drop_id = 70081
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2042
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70080) ->   [	#drop_son{
		drop_id = 70080
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2041
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70079) ->   [	#drop_son{
		drop_id = 70079
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2041
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70078) ->   [	#drop_son{
		drop_id = 70078
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2040
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70077) ->   [	#drop_son{
		drop_id = 70077
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2040
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70076) ->   [	#drop_son{
		drop_id = 70076
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2039
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70075) ->   [	#drop_son{
		drop_id = 70075
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2039
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70074) ->   [	#drop_son{
		drop_id = 70074
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2038
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70073) ->   [	#drop_son{
		drop_id = 70073
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2038
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70072) ->   [	#drop_son{
		drop_id = 70072
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2037
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70071) ->   [	#drop_son{
		drop_id = 70071
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2037
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70070) ->   [	#drop_son{
		drop_id = 70070
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2036
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70069) ->   [	#drop_son{
		drop_id = 70069
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2036
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70068) ->   [	#drop_son{
		drop_id = 70068
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2035
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70067) ->   [	#drop_son{
		drop_id = 70067
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2035
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70066) ->   [	#drop_son{
		drop_id = 70066
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2034
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70065) ->   [	#drop_son{
		drop_id = 70065
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2034
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70064) ->   [	#drop_son{
		drop_id = 70064
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2033
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70063) ->   [	#drop_son{
		drop_id = 70063
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2033
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70062) ->   [	#drop_son{
		drop_id = 70062
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2032
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70061) ->   [	#drop_son{
		drop_id = 70061
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2032
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70060) ->   [	#drop_son{
		drop_id = 70060
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2031
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70059) ->   [	#drop_son{
		drop_id = 70059
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2031
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70058) ->   [	#drop_son{
		drop_id = 70058
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2030
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70057) ->   [	#drop_son{
		drop_id = 70057
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2030
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70056) ->   [	#drop_son{
		drop_id = 70056
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2029
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70055) ->   [	#drop_son{
		drop_id = 70055
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2029
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70054) ->   [	#drop_son{
		drop_id = 70054
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2028
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70053) ->   [	#drop_son{
		drop_id = 70053
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2028
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70052) ->   [	#drop_son{
		drop_id = 70052
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2027
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70051) ->   [	#drop_son{
		drop_id = 70051
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2027
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70050) ->   [	#drop_son{
		drop_id = 70050
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2026
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70049) ->   [	#drop_son{
		drop_id = 70049
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2026
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70048) ->   [	#drop_son{
		drop_id = 70048
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2025
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70047) ->   [	#drop_son{
		drop_id = 70047
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2025
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70046) ->   [	#drop_son{
		drop_id = 70046
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2024
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70045) ->   [	#drop_son{
		drop_id = 70045
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2024
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70044) ->   [	#drop_son{
		drop_id = 70044
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2023
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70043) ->   [	#drop_son{
		drop_id = 70043
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2023
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70042) ->   [	#drop_son{
		drop_id = 70042
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2022
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70041) ->   [	#drop_son{
		drop_id = 70041
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2022
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70040) ->   [	#drop_son{
		drop_id = 70040
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2021
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70039) ->   [	#drop_son{
		drop_id = 70039
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2021
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70038) ->   [	#drop_son{
		drop_id = 70038
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2019
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70037) ->   [	#drop_son{
		drop_id = 70037
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2019
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70036) ->   [	#drop_son{
		drop_id = 70036
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2018
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70035) ->   [	#drop_son{
		drop_id = 70035
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2018
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70034) ->   [	#drop_son{
		drop_id = 70034
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2017
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70033) ->   [	#drop_son{
		drop_id = 70033
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2017
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70032) ->   [	#drop_son{
		drop_id = 70032
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2016
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70031) ->   [	#drop_son{
		drop_id = 70031
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2016
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70030) ->   [	#drop_son{
		drop_id = 70030
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2015
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70029) ->   [	#drop_son{
		drop_id = 70029
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2015
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70028) ->   [	#drop_son{
		drop_id = 70028
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2014
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70027) ->   [	#drop_son{
		drop_id = 70027
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2014
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70026) ->   [	#drop_son{
		drop_id = 70026
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2013
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70025) ->   [	#drop_son{
		drop_id = 70025
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2013
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70024) ->   [	#drop_son{
		drop_id = 70024
		,name = ?T("运营活动魔幻秘境通关掉落1")
		,item_bid = 2012
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70023) ->   [	#drop_son{
		drop_id = 70023
		,name = ?T("运营活动魔幻秘境挂机掉落1")
		,item_bid = 2012
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70022) ->   [	#drop_son{
		drop_id = 70022
		,name = ?T("运营活动光明乐章通关掉落1")
		,item_bid = 2011
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70021) ->   [	#drop_son{
		drop_id = 70021
		,name = ?T("运营活动光明乐章挂机掉落1")
		,item_bid = 2011
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70020) ->   [	#drop_son{
		drop_id = 70020
		,name = ?T("运营活动烈焰庇护通关掉落1")
		,item_bid = 2010
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70019) ->   [	#drop_son{
		drop_id = 70019
		,name = ?T("运营活动烈焰庇护挂机掉落1")
		,item_bid = 2010
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70018) ->   [	#drop_son{
		drop_id = 70018
		,name = ?T("运营活动深海祝福通关掉落1")
		,item_bid = 2009
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70017) ->   [	#drop_son{
		drop_id = 70017
		,name = ?T("运营活动深海祝福挂机掉落1")
		,item_bid = 2009
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70016) ->   [	#drop_son{
		drop_id = 70016
		,name = ?T("运营活动精灵治愈通关掉落1")
		,item_bid = 2008
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70015) ->   [	#drop_son{
		drop_id = 70015
		,name = ?T("运营活动精灵治愈挂机掉落1")
		,item_bid = 2008
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70014) ->   [	#drop_son{
		drop_id = 70014
		,name = ?T("运营活动春暖花开通关掉落1")
		,item_bid = 2007
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70013) ->   [	#drop_son{
		drop_id = 70013
		,name = ?T("运营活动春暖花开挂机掉落1")
		,item_bid = 2007
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70012) ->   [	#drop_son{
		drop_id = 70012
		,name = ?T("运营活动游园祭典通关掉落1")
		,item_bid = 2006
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70011) ->   [	#drop_son{
		drop_id = 70011
		,name = ?T("运营活动游园祭典挂机掉落1")
		,item_bid = 2006
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70010) ->   [	#drop_son{
		drop_id = 70010
		,name = ?T("运营活动美满元宵通关掉落1")
		,item_bid = 2005
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70009) ->   [	#drop_son{
		drop_id = 70009
		,name = ?T("运营活动美满元宵挂机掉落1")
		,item_bid = 2005
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70008) ->   [	#drop_son{
		drop_id = 70008
		,name = ?T("运营活动游园祭典通关掉落1")
		,item_bid = 2004
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70007) ->   [	#drop_son{
		drop_id = 70007
		,name = ?T("运营活动游园祭典挂机掉落1")
		,item_bid = 2004
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70006) ->   [	#drop_son{
		drop_id = 70006
		,name = ?T("运营活动纳福迎春通关掉落1")
		,item_bid = 2003
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70005) ->   [	#drop_son{
		drop_id = 70005
		,name = ?T("运营活动纳福迎春挂机掉落1")
		,item_bid = 2003
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70004) ->   [	#drop_son{
		drop_id = 70004
		,name = ?T("运营活动白雪献礼通关掉落1")
		,item_bid = 2002
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70003) ->   [	#drop_son{
		drop_id = 70003
		,name = ?T("运营活动白雪献礼挂机掉落1")
		,item_bid = 2002
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(70002) ->   [	#drop_son{
		drop_id = 70002
		,name = ?T("运营活动限时兑换通关掉落1")
		,item_bid = 2001
		,item_num = 1
		,bind = 1
		,rand = 0
		,is_notice = 0
	}];
common_list(70001) ->   [	#drop_son{
		drop_id = 70001
		,name = ?T("运营活动限时兑换挂机掉落1")
		,item_bid = 2001
		,item_num = 1
		,bind = 1
		,rand = 10000
		,is_notice = 0
		,self_count = {20,1}
	}];
common_list(40200) ->   [	#drop_son{
		drop_id = 40200
		,name = ?T("天界副本第2章首通神装掉落")
		,item_bid = 4002
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(40100) ->   [	#drop_son{
		drop_id = 40100
		,name = ?T("天界副本第1章首通神装掉落")
		,item_bid = 4001
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(30210) ->   [	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2380
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1009
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1010
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30210
		,name = ?T("剧情Boss掉落（110级以上）")
		,item_bid = 1011
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 0
	}];
common_list(30200) ->   [	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2385
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1009
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30200
		,name = ?T("剧情Boss掉落（100~110级）")
		,item_bid = 1010
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}];
common_list(30190) ->   [	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2395
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30190
		,name = ?T("剧情Boss掉落（90~109级）")
		,item_bid = 1009
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}];
common_list(30180) ->   [	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1010
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30180
		,name = ?T("剧情Boss掉落（80~99级）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}];
common_list(30170) ->   [	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1010
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2420
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30170
		,name = ?T("剧情Boss掉落（70~79级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}];
common_list(30160) ->   [	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1010
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2460
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30160
		,name = ?T("剧情Boss掉落（60~69级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}];
common_list(30150) ->   [	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1090
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2460
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30150
		,name = ?T("剧情Boss掉落（50~59级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(30140) ->   [	#drop_son{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1190
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2460
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30140
		,name = ?T("剧情Boss掉落（40~49级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}];
common_list(30130) ->   [	#drop_son{
		drop_id = 30130
		,name = ?T("剧情Boss掉落（30-39级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30130
		,name = ?T("剧情Boss掉落（30-39级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30130
		,name = ?T("剧情Boss掉落（30-39级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30130
		,name = ?T("剧情Boss掉落（30-39级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}];
common_list(30120) ->   [	#drop_son{
		drop_id = 30120
		,name = ?T("剧情Boss掉落（20-29级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30120
		,name = ?T("剧情Boss掉落（20-29级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30120
		,name = ?T("剧情Boss掉落（20-29级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(30110) ->   [	#drop_son{
		drop_id = 30110
		,name = ?T("剧情Boss掉落（10-19级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 30110
		,name = ?T("剧情Boss掉落（10-19级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}];
common_list(30100) ->   [	#drop_son{
		drop_id = 30100
		,name = ?T("剧情Boss掉落（1-9级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(20210) ->   [	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2380
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1009
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1010
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20210
		,name = ?T("剧情副本掉落（110级以上）")
		,item_bid = 1011
		,item_num = 1
		,bind = 1
		,rand = 5
		,is_notice = 0
	}];
common_list(20200) ->   [	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2385
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1009
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20200
		,name = ?T("剧情副本掉落（100~110级）")
		,item_bid = 1010
		,item_num = 1
		,bind = 1
		,rand = 10
		,is_notice = 0
	}];
common_list(20190) ->   [	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2395
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20190
		,name = ?T("剧情副本掉落（90~109级）")
		,item_bid = 1009
		,item_num = 1
		,bind = 1
		,rand = 15
		,is_notice = 0
	}];
common_list(20180) ->   [	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1010
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2400
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20180
		,name = ?T("剧情副本掉落（80~99级）")
		,item_bid = 1008
		,item_num = 1
		,bind = 1
		,rand = 20
		,is_notice = 0
	}];
common_list(20170) ->   [	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1010
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2420
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20170
		,name = ?T("剧情副本掉落（70~79级）")
		,item_bid = 1007
		,item_num = 1
		,bind = 1
		,rand = 40
		,is_notice = 0
	}];
common_list(20160) ->   [	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1010
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2460
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20160
		,name = ?T("剧情副本掉落（60~69级）")
		,item_bid = 1006
		,item_num = 1
		,bind = 1
		,rand = 80
		,is_notice = 0
	}];
common_list(20150) ->   [	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1090
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2460
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20150
		,name = ?T("剧情副本掉落（50~59级）")
		,item_bid = 1005
		,item_num = 1
		,bind = 1
		,rand = 100
		,is_notice = 0
	}];
common_list(20140) ->   [	#drop_son{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1190
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2460
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20140
		,name = ?T("剧情副本掉落（40~49级）")
		,item_bid = 1004
		,item_num = 1
		,bind = 1
		,rand = 150
		,is_notice = 0
	}];
common_list(20130) ->   [	#drop_son{
		drop_id = 20130
		,name = ?T("剧情副本掉落（30-39级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20130
		,name = ?T("剧情副本掉落（30-39级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 2500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20130
		,name = ?T("剧情副本掉落（30-39级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 3500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20130
		,name = ?T("剧情副本掉落（30-39级）")
		,item_bid = 1003
		,item_num = 1
		,bind = 1
		,rand = 2700
		,is_notice = 0
	}];
common_list(20120) ->   [	#drop_son{
		drop_id = 20120
		,name = ?T("剧情副本掉落（20-29级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20120
		,name = ?T("剧情副本掉落（20-29级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20120
		,name = ?T("剧情副本掉落（20-29级）")
		,item_bid = 1002
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(20110) ->   [	#drop_son{
		drop_id = 20110
		,name = ?T("剧情副本掉落（10-19级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 600
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20110
		,name = ?T("剧情副本掉落（10-19级）")
		,item_bid = 1001
		,item_num = 1
		,bind = 1
		,rand = 400
		,is_notice = 0
	}];
common_list(20100) ->   [	#drop_son{
		drop_id = 20100
		,name = ?T("剧情副本掉落（1-9级）")
		,item_bid = 1000
		,item_num = 1
		,bind = 1
		,rand = 1000
		,is_notice = 0
	}];
common_list(20005) ->   [	#drop_son{
		drop_id = 20005
		,name = ?T("剧情挂机掉落-原力精华")
		,item_bid = 10480
		,item_num = 1
		,bind = 1
		,rand = 500
		,is_notice = 0
		,self_count = {15,1}
	}, 	#drop_son{
		drop_id = 20005
		,name = ?T("剧情挂机掉落-原力精华")
		,item_bid = 10480
		,item_num = 0
		,bind = 1
		,rand = 500
		,is_notice = 0
	}];
common_list(20004) ->   [	#drop_son{
		drop_id = 20004
		,name = ?T("剧情挂机掉落-蛋")
		,item_bid = 10601
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
		,self_count = {480,1}
	}, 	#drop_son{
		drop_id = 20004
		,name = ?T("剧情挂机掉落-蛋")
		,item_bid = 10601
		,item_num = 0
		,bind = 1
		,rand = 800
		,is_notice = 0
	}];
common_list(20003) ->   [	#drop_son{
		drop_id = 20003
		,name = ?T("竞技场宝箱")
		,item_bid = 8
		,item_num = 9
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20003
		,name = ?T("竞技场宝箱")
		,item_bid = 10001
		,item_num = 6
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20003
		,name = ?T("竞技场宝箱")
		,item_bid = 1
		,item_num = 12000
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20003
		,name = ?T("竞技场宝箱")
		,item_bid = 22
		,item_num = 4800
		,bind = 1
		,rand = 300
		,is_notice = 0
	}];
common_list(20002) ->   [	#drop_son{
		drop_id = 20002
		,name = ?T("竞技场宝箱")
		,item_bid = 8
		,item_num = 15
		,bind = 1
		,rand = 100
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20002
		,name = ?T("竞技场宝箱")
		,item_bid = 10001
		,item_num = 10
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20002
		,name = ?T("竞技场宝箱")
		,item_bid = 1
		,item_num = 20000
		,bind = 1
		,rand = 300
		,is_notice = 0
	}, 	#drop_son{
		drop_id = 20002
		,name = ?T("竞技场宝箱")
		,item_bid = 22
		,item_num = 8000
		,bind = 1
		,rand = 300
		,is_notice = 0
	}];
common_list(20001) ->   [	#drop_son{
		drop_id = 20001
		,name = ?T("剧情挂机掉落")
		,item_bid = 3
		,item_num = 1
		,bind = 1
		,rand = 200
		,is_notice = 0
		,self_count = {60,10}
	}, 	#drop_son{
		drop_id = 20001
		,name = ?T("剧情挂机掉落")
		,item_bid = 3
		,item_num = 0
		,bind = 1
		,rand = 800
		,is_notice = 0
	}];
common_list(20000) ->   [	#drop_son{
		drop_id = 20000
		,name = ?T("剧情通关掉落")
		,item_bid = 10451
		,item_num = 1
		,bind = 1
		,rand = 800
		,is_notice = 0
		,self_count = {300,1}
	}, 	#drop_son{
		drop_id = 20000
		,name = ?T("剧情通关掉落")
		,item_bid = 10451
		,item_num = 0
		,bind = 1
		,rand = 200
		,is_notice = 0
	}];
common_list(_)->[].

drop_group(4002) ->   [	#drop_group{
		group = 4002
		,item_bid = 2010001
		,item_name = ?T("1星0阶狂怒耳环")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}, 	#drop_group{
		group = 4002
		,item_bid = 2010002
		,item_name = ?T("1星0阶狂怒项链")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}, 	#drop_group{
		group = 4002
		,item_bid = 2010003
		,item_name = ?T("1星0阶狂怒戒指")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}, 	#drop_group{
		group = 4002
		,item_bid = 2010004
		,item_name = ?T("1星0阶狂怒手镯")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(4001) ->   [	#drop_group{
		group = 4001
		,item_bid = 1010001
		,item_name = ?T("1星0阶勇气耳环")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}, 	#drop_group{
		group = 4001
		,item_bid = 1010002
		,item_name = ?T("1星0阶勇气项链")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}, 	#drop_group{
		group = 4001
		,item_bid = 1010003
		,item_name = ?T("1星0阶勇气戒指")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}, 	#drop_group{
		group = 4001
		,item_bid = 1010004
		,item_name = ?T("1星0阶勇气手镯")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2056) ->   [	#drop_group{
		group = 2056
		,item_bid = 80156
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2055) ->   [	#drop_group{
		group = 2055
		,item_bid = 80155
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2054) ->   [	#drop_group{
		group = 2054
		,item_bid = 80154
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2053) ->   [	#drop_group{
		group = 2053
		,item_bid = 80153
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2052) ->   [	#drop_group{
		group = 2052
		,item_bid = 80152
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2051) ->   [	#drop_group{
		group = 2051
		,item_bid = 80151
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2050) ->   [	#drop_group{
		group = 2050
		,item_bid = 80150
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2049) ->   [	#drop_group{
		group = 2049
		,item_bid = 80149
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2048) ->   [	#drop_group{
		group = 2048
		,item_bid = 80148
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2047) ->   [	#drop_group{
		group = 2047
		,item_bid = 80147
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2046) ->   [	#drop_group{
		group = 2046
		,item_bid = 80146
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2045) ->   [	#drop_group{
		group = 2045
		,item_bid = 80145
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2044) ->   [	#drop_group{
		group = 2044
		,item_bid = 80144
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2043) ->   [	#drop_group{
		group = 2043
		,item_bid = 80143
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2042) ->   [	#drop_group{
		group = 2042
		,item_bid = 80142
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2041) ->   [	#drop_group{
		group = 2041
		,item_bid = 80141
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2040) ->   [	#drop_group{
		group = 2040
		,item_bid = 80140
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2039) ->   [	#drop_group{
		group = 2039
		,item_bid = 80139
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2038) ->   [	#drop_group{
		group = 2038
		,item_bid = 80138
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2037) ->   [	#drop_group{
		group = 2037
		,item_bid = 80137
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2036) ->   [	#drop_group{
		group = 2036
		,item_bid = 80136
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2035) ->   [	#drop_group{
		group = 2035
		,item_bid = 80135
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2034) ->   [	#drop_group{
		group = 2034
		,item_bid = 80134
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2033) ->   [	#drop_group{
		group = 2033
		,item_bid = 80133
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2032) ->   [	#drop_group{
		group = 2032
		,item_bid = 80132
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2031) ->   [	#drop_group{
		group = 2031
		,item_bid = 80131
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2030) ->   [	#drop_group{
		group = 2030
		,item_bid = 80130
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2029) ->   [	#drop_group{
		group = 2029
		,item_bid = 80129
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2028) ->   [	#drop_group{
		group = 2028
		,item_bid = 80128
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2027) ->   [	#drop_group{
		group = 2027
		,item_bid = 80127
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2026) ->   [	#drop_group{
		group = 2026
		,item_bid = 80126
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2025) ->   [	#drop_group{
		group = 2025
		,item_bid = 80125
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2024) ->   [	#drop_group{
		group = 2024
		,item_bid = 80124
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2023) ->   [	#drop_group{
		group = 2023
		,item_bid = 80123
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2022) ->   [	#drop_group{
		group = 2022
		,item_bid = 80122
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2021) ->   [	#drop_group{
		group = 2021
		,item_bid = 80121
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2020) ->   [	#drop_group{
		group = 2020
		,item_bid = 80120
		,item_name = ?T("荣耀币章")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2019) ->   [	#drop_group{
		group = 2019
		,item_bid = 80119
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2018) ->   [	#drop_group{
		group = 2018
		,item_bid = 80118
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2017) ->   [	#drop_group{
		group = 2017
		,item_bid = 80117
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2016) ->   [	#drop_group{
		group = 2016
		,item_bid = 80116
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2015) ->   [	#drop_group{
		group = 2015
		,item_bid = 80115
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2014) ->   [	#drop_group{
		group = 2014
		,item_bid = 80114
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2013) ->   [	#drop_group{
		group = 2013
		,item_bid = 80113
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2012) ->   [	#drop_group{
		group = 2012
		,item_bid = 80112
		,item_name = ?T("暗黑玛瑙")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2011) ->   [	#drop_group{
		group = 2011
		,item_bid = 80111
		,item_name = ?T("曙光之盾")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2010) ->   [	#drop_group{
		group = 2010
		,item_bid = 80110
		,item_name = ?T("烈焰之羽")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2009) ->   [	#drop_group{
		group = 2009
		,item_bid = 80109
		,item_name = ?T("莹蓝冰晶")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2008) ->   [	#drop_group{
		group = 2008
		,item_bid = 80108
		,item_name = ?T("破蕾桃枝")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2007) ->   [	#drop_group{
		group = 2007
		,item_bid = 80107
		,item_name = ?T("生命之苗")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2006) ->   [	#drop_group{
		group = 2006
		,item_bid = 80106
		,item_name = ?T("游园奖券")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2005) ->   [	#drop_group{
		group = 2005
		,item_bid = 80105
		,item_name = ?T("元宵汤圆")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2004) ->   [	#drop_group{
		group = 2004
		,item_bid = 80104
		,item_name = ?T("祭典奖券")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2003) ->   [	#drop_group{
		group = 2003
		,item_bid = 80103
		,item_name = ?T("新春福印")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2002) ->   [	#drop_group{
		group = 2002
		,item_bid = 80102
		,item_name = ?T("冬日雪花")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(2001) ->   [	#drop_group{
		group = 2001
		,item_bid = 80101
		,item_name = ?T("星命纹章")
		,item_num = 1
		,bind = 1
		,rand = 1000
		,career = 0
	}];
drop_group(1011) ->   [	#drop_group{
		group = 1011
		,item_bid = 40112
		,item_name = ?T("祝福长剑")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1011
		,item_bid = 40212
		,item_name = ?T("祝福护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1011
		,item_bid = 40312
		,item_name = ?T("祝福头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1011
		,item_bid = 40412
		,item_name = ?T("祝福战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1010) ->   [	#drop_group{
		group = 1010
		,item_bid = 40111
		,item_name = ?T("希望长剑")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1010
		,item_bid = 40211
		,item_name = ?T("希望护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1010
		,item_bid = 40311
		,item_name = ?T("希望头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1010
		,item_bid = 40411
		,item_name = ?T("希望战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1009) ->   [	#drop_group{
		group = 1009
		,item_bid = 40110
		,item_name = ?T("光辉巨剑")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1009
		,item_bid = 40210
		,item_name = ?T("光辉护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1009
		,item_bid = 40310
		,item_name = ?T("光辉头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1009
		,item_bid = 40410
		,item_name = ?T("光辉战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1008) ->   [	#drop_group{
		group = 1008
		,item_bid = 40109
		,item_name = ?T("魔灵战刃")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1008
		,item_bid = 40209
		,item_name = ?T("魔灵护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1008
		,item_bid = 40309
		,item_name = ?T("魔灵头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1008
		,item_bid = 40409
		,item_name = ?T("魔灵战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1007) ->   [	#drop_group{
		group = 1007
		,item_bid = 40108
		,item_name = ?T("雷霆战刃")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1007
		,item_bid = 40208
		,item_name = ?T("雷霆护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1007
		,item_bid = 40308
		,item_name = ?T("雷霆头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1007
		,item_bid = 40408
		,item_name = ?T("雷霆战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1006) ->   [	#drop_group{
		group = 1006
		,item_bid = 40107
		,item_name = ?T("荣耀之刃")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1006
		,item_bid = 40207
		,item_name = ?T("荣耀护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1006
		,item_bid = 40307
		,item_name = ?T("荣耀头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1006
		,item_bid = 40407
		,item_name = ?T("荣耀战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1005) ->   [	#drop_group{
		group = 1005
		,item_bid = 40106
		,item_name = ?T("胜利战刃")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1005
		,item_bid = 40206
		,item_name = ?T("胜利护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1005
		,item_bid = 40306
		,item_name = ?T("胜利头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1005
		,item_bid = 40406
		,item_name = ?T("胜利战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1004) ->   [	#drop_group{
		group = 1004
		,item_bid = 40105
		,item_name = ?T("冒险之刃")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1004
		,item_bid = 40205
		,item_name = ?T("冒险护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1004
		,item_bid = 40305
		,item_name = ?T("冒险头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1004
		,item_bid = 40405
		,item_name = ?T("冒险战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1003) ->   [	#drop_group{
		group = 1003
		,item_bid = 40104
		,item_name = ?T("秘银长剑")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1003
		,item_bid = 40204
		,item_name = ?T("秘银护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1003
		,item_bid = 40304
		,item_name = ?T("秘银头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1003
		,item_bid = 40404
		,item_name = ?T("秘银战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1002) ->   [	#drop_group{
		group = 1002
		,item_bid = 40103
		,item_name = ?T("精钢巨剑")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1002
		,item_bid = 40203
		,item_name = ?T("精钢护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1002
		,item_bid = 40303
		,item_name = ?T("精钢头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1002
		,item_bid = 40403
		,item_name = ?T("精钢战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1001) ->   [	#drop_group{
		group = 1001
		,item_bid = 40102
		,item_name = ?T("黑铁巨剑")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1001
		,item_bid = 40202
		,item_name = ?T("黑铁护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1001
		,item_bid = 40302
		,item_name = ?T("黑铁头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1001
		,item_bid = 40402
		,item_name = ?T("黑铁战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(1000) ->   [	#drop_group{
		group = 1000
		,item_bid = 40101
		,item_name = ?T("粗制铁剑")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1000
		,item_bid = 40201
		,item_name = ?T("粗制护甲")
		,item_num = 1
		,bind = 1
		,rand = 200
		,career = 0
	}, 	#drop_group{
		group = 1000
		,item_bid = 40301
		,item_name = ?T("粗制头盔")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}, 	#drop_group{
		group = 1000
		,item_bid = 40401
		,item_name = ?T("粗制战靴")
		,item_num = 1
		,bind = 1
		,rand = 300
		,career = 0
	}];
drop_group(_)->[].