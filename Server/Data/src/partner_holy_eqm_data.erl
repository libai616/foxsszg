%%----------------------------------------------------
%% 此文件由数据工具生成 partner_holy_eqm_data.xml
%% 神装
%%----------------------------------------------------
-module(partner_holy_eqm_data).
-export([
	get_const/1,
	get_rand_attr_group/1,
	attr_rand_list/1,
	get_group_max/1,
	get_ref_loss/1,
	get_pos_limit/1,
	get_eqm_set_skill/1,
	group_list/0,
	buy_holy_set_loss/1,
	get_holy_set_name/1,
	get_holy_attr_score/1,
	get_holy_eqm_base_score/1
]).
-include("common.hrl").
-include("holy_eqm.hrl").

get_const(show_star_condition) -> 8; %% ?T("英雄达到9星开启神装")
get_const(open_star_condition) -> 9; %% ?T("神装开启所需英雄星级")
get_const(open_worldlev_condition) -> 110; %% ?T("神装开启所需世界等级")
get_const(open_lev_condition) -> 105; %% ?T("神装开启所需个人等级")
get_const(open_lev_second_condition) -> 120; %% ?T("神装开启所需第二个人等级")
get_const(clear_return) -> [{10030,600}]; %% ?T("洗练返还的资源千分比，不填则默认为不返还")
get_const(lock_pay_diamon) -> [{1,50},{2,200}]; %% ?T("锁属性消耗（替换，并非累加")
get_const(game_rule_1) -> 1; %% ?T("1.神装在个人等级达到<div fontcolor=65df74>105级</div>、世界等级达到<div fontcolor=65df74>110级</div>时开放；当英雄达到<div fontcolor=65df74>9星</div>时，开启该英雄的神装穿戴\n2.每个神装的分为<div fontcolor=65df74>凡品、良品、极品</div>，各自对应有0-2条随机属性，神装的星级和品阶均不可被改变\n3.同时穿戴同名且同星级的神装部件才能激活套装效果，2件套和4件套分别可激活一个套装效果\n4.良品和极品神装可洗练，洗练后可改变随机属性类型和数值，每个装备洗练达到一定次数时，属性会达到最大值\n5.可通过<div fontcolor=65df74>天界副本、神装商店、天界祈祷</div>获取神装 \n6.神装出售后可获得<div fontcolor=65df74>天界神石</div>，天界神石可用于洗练神装\n7.当同时穿戴同系列的不同星级神装时，触发最低星级套装的效果，且<div fontcolor=65df74>2件套与4件套效果分别触发</div>，互不影响")
get_const(game_rule_2) -> 2; %% ?T("1.良品和极品神装可洗练，洗练后可改变随机属性类型和数值\n2.每个装备洗练达到一定次数时，属性会达到最大值\n3.锁定属性后，在洗练时不会改变该属性的类型")
get_const(text_show_1) -> 1; %% ?T("[非良品或以上神装无第1随机属性]")
get_const(text_show_2) -> 2; %% ?T("[非极品神装无第2随机属性]")
get_const(handbook_unlock_condition) -> [{1,0},{2,0},{3,0},{4,15000},{5,24000},{6,9999999},{7,9999999},{8,9999999},{9,9999999},{10,9999999}]; %% ?T("图鉴标签解锁 {星级, 评分}")
get_const(shop_unlock_condition) -> [{1,0},{2,0},{3,0},{4,0},{5,15000},{6,15000},{7,15000},{8,15000},{9,20000},{10,20000},{11,20000},{12,20000},{13,20000},{14,20000}]; %% ?T("商店标签解锁 {套装ID, 评分}")
get_const(_)->undefined.

get_rand_attr_group(1010001) -> {0, 101};
get_rand_attr_group(1020001) -> {0, 102};
get_rand_attr_group(1030001) -> {0, 103};
get_rand_attr_group(1040001) -> {0, 104};
get_rand_attr_group(1050001) -> {0, 105};
get_rand_attr_group(1060001) -> {0, 106};
get_rand_attr_group(1070001) -> {0, 107};
get_rand_attr_group(1080001) -> {0, 108};
get_rand_attr_group(1090001) -> {0, 109};
get_rand_attr_group(1100001) -> {0, 110};
get_rand_attr_group(1010002) -> {0, 301};
get_rand_attr_group(1020002) -> {0, 302};
get_rand_attr_group(1030002) -> {0, 303};
get_rand_attr_group(1040002) -> {0, 304};
get_rand_attr_group(1050002) -> {0, 305};
get_rand_attr_group(1060002) -> {0, 306};
get_rand_attr_group(1070002) -> {0, 307};
get_rand_attr_group(1080002) -> {0, 308};
get_rand_attr_group(1090002) -> {0, 309};
get_rand_attr_group(1100002) -> {0, 310};
get_rand_attr_group(1010003) -> {0, 201};
get_rand_attr_group(1020003) -> {0, 202};
get_rand_attr_group(1030003) -> {0, 203};
get_rand_attr_group(1040003) -> {0, 204};
get_rand_attr_group(1050003) -> {0, 205};
get_rand_attr_group(1060003) -> {0, 206};
get_rand_attr_group(1070003) -> {0, 207};
get_rand_attr_group(1080003) -> {0, 208};
get_rand_attr_group(1090003) -> {0, 209};
get_rand_attr_group(1100003) -> {0, 210};
get_rand_attr_group(1010004) -> {0, 301};
get_rand_attr_group(1020004) -> {0, 302};
get_rand_attr_group(1030004) -> {0, 303};
get_rand_attr_group(1040004) -> {0, 304};
get_rand_attr_group(1050004) -> {0, 305};
get_rand_attr_group(1060004) -> {0, 306};
get_rand_attr_group(1070004) -> {0, 307};
get_rand_attr_group(1080004) -> {0, 308};
get_rand_attr_group(1090004) -> {0, 309};
get_rand_attr_group(1100004) -> {0, 310};
get_rand_attr_group(1010101) -> {1, 101};
get_rand_attr_group(1020101) -> {1, 102};
get_rand_attr_group(1030101) -> {1, 103};
get_rand_attr_group(1040101) -> {1, 104};
get_rand_attr_group(1050101) -> {1, 105};
get_rand_attr_group(1060101) -> {1, 106};
get_rand_attr_group(1070101) -> {1, 107};
get_rand_attr_group(1080101) -> {1, 108};
get_rand_attr_group(1090101) -> {1, 109};
get_rand_attr_group(1100101) -> {1, 110};
get_rand_attr_group(1010102) -> {1, 301};
get_rand_attr_group(1020102) -> {1, 302};
get_rand_attr_group(1030102) -> {1, 303};
get_rand_attr_group(1040102) -> {1, 304};
get_rand_attr_group(1050102) -> {1, 305};
get_rand_attr_group(1060102) -> {1, 306};
get_rand_attr_group(1070102) -> {1, 307};
get_rand_attr_group(1080102) -> {1, 308};
get_rand_attr_group(1090102) -> {1, 309};
get_rand_attr_group(1100102) -> {1, 310};
get_rand_attr_group(1010103) -> {1, 201};
get_rand_attr_group(1020103) -> {1, 202};
get_rand_attr_group(1030103) -> {1, 203};
get_rand_attr_group(1040103) -> {1, 204};
get_rand_attr_group(1050103) -> {1, 205};
get_rand_attr_group(1060103) -> {1, 206};
get_rand_attr_group(1070103) -> {1, 207};
get_rand_attr_group(1080103) -> {1, 208};
get_rand_attr_group(1090103) -> {1, 209};
get_rand_attr_group(1100103) -> {1, 210};
get_rand_attr_group(1010104) -> {1, 301};
get_rand_attr_group(1020104) -> {1, 302};
get_rand_attr_group(1030104) -> {1, 303};
get_rand_attr_group(1040104) -> {1, 304};
get_rand_attr_group(1050104) -> {1, 305};
get_rand_attr_group(1060104) -> {1, 306};
get_rand_attr_group(1070104) -> {1, 307};
get_rand_attr_group(1080104) -> {1, 308};
get_rand_attr_group(1090104) -> {1, 309};
get_rand_attr_group(1100104) -> {1, 310};
get_rand_attr_group(1010201) -> {2, 101};
get_rand_attr_group(1020201) -> {2, 102};
get_rand_attr_group(1030201) -> {2, 103};
get_rand_attr_group(1040201) -> {2, 104};
get_rand_attr_group(1050201) -> {2, 105};
get_rand_attr_group(1060201) -> {2, 106};
get_rand_attr_group(1070201) -> {2, 107};
get_rand_attr_group(1080201) -> {2, 108};
get_rand_attr_group(1090201) -> {2, 109};
get_rand_attr_group(1100201) -> {2, 110};
get_rand_attr_group(1010202) -> {2, 301};
get_rand_attr_group(1020202) -> {2, 302};
get_rand_attr_group(1030202) -> {2, 303};
get_rand_attr_group(1040202) -> {2, 304};
get_rand_attr_group(1050202) -> {2, 305};
get_rand_attr_group(1060202) -> {2, 306};
get_rand_attr_group(1070202) -> {2, 307};
get_rand_attr_group(1080202) -> {2, 308};
get_rand_attr_group(1090202) -> {2, 309};
get_rand_attr_group(1100202) -> {2, 310};
get_rand_attr_group(1010203) -> {2, 201};
get_rand_attr_group(1020203) -> {2, 202};
get_rand_attr_group(1030203) -> {2, 203};
get_rand_attr_group(1040203) -> {2, 204};
get_rand_attr_group(1050203) -> {2, 205};
get_rand_attr_group(1060203) -> {2, 206};
get_rand_attr_group(1070203) -> {2, 207};
get_rand_attr_group(1080203) -> {2, 208};
get_rand_attr_group(1090203) -> {2, 209};
get_rand_attr_group(1100203) -> {2, 210};
get_rand_attr_group(1010204) -> {2, 301};
get_rand_attr_group(1020204) -> {2, 302};
get_rand_attr_group(1030204) -> {2, 303};
get_rand_attr_group(1040204) -> {2, 304};
get_rand_attr_group(1050204) -> {2, 305};
get_rand_attr_group(1060204) -> {2, 306};
get_rand_attr_group(1070204) -> {2, 307};
get_rand_attr_group(1080204) -> {2, 308};
get_rand_attr_group(1090204) -> {2, 309};
get_rand_attr_group(1100204) -> {2, 310};
get_rand_attr_group(2010001) -> {0, 101};
get_rand_attr_group(2020001) -> {0, 102};
get_rand_attr_group(2030001) -> {0, 103};
get_rand_attr_group(2040001) -> {0, 104};
get_rand_attr_group(2050001) -> {0, 105};
get_rand_attr_group(2060001) -> {0, 106};
get_rand_attr_group(2070001) -> {0, 107};
get_rand_attr_group(2080001) -> {0, 108};
get_rand_attr_group(2090001) -> {0, 109};
get_rand_attr_group(2100001) -> {0, 110};
get_rand_attr_group(2010002) -> {0, 301};
get_rand_attr_group(2020002) -> {0, 302};
get_rand_attr_group(2030002) -> {0, 303};
get_rand_attr_group(2040002) -> {0, 304};
get_rand_attr_group(2050002) -> {0, 305};
get_rand_attr_group(2060002) -> {0, 306};
get_rand_attr_group(2070002) -> {0, 307};
get_rand_attr_group(2080002) -> {0, 308};
get_rand_attr_group(2090002) -> {0, 309};
get_rand_attr_group(2100002) -> {0, 310};
get_rand_attr_group(2010003) -> {0, 201};
get_rand_attr_group(2020003) -> {0, 202};
get_rand_attr_group(2030003) -> {0, 203};
get_rand_attr_group(2040003) -> {0, 204};
get_rand_attr_group(2050003) -> {0, 205};
get_rand_attr_group(2060003) -> {0, 206};
get_rand_attr_group(2070003) -> {0, 207};
get_rand_attr_group(2080003) -> {0, 208};
get_rand_attr_group(2090003) -> {0, 209};
get_rand_attr_group(2100003) -> {0, 210};
get_rand_attr_group(2010004) -> {0, 301};
get_rand_attr_group(2020004) -> {0, 302};
get_rand_attr_group(2030004) -> {0, 303};
get_rand_attr_group(2040004) -> {0, 304};
get_rand_attr_group(2050004) -> {0, 305};
get_rand_attr_group(2060004) -> {0, 306};
get_rand_attr_group(2070004) -> {0, 307};
get_rand_attr_group(2080004) -> {0, 308};
get_rand_attr_group(2090004) -> {0, 309};
get_rand_attr_group(2100004) -> {0, 310};
get_rand_attr_group(2010101) -> {1, 101};
get_rand_attr_group(2020101) -> {1, 102};
get_rand_attr_group(2030101) -> {1, 103};
get_rand_attr_group(2040101) -> {1, 104};
get_rand_attr_group(2050101) -> {1, 105};
get_rand_attr_group(2060101) -> {1, 106};
get_rand_attr_group(2070101) -> {1, 107};
get_rand_attr_group(2080101) -> {1, 108};
get_rand_attr_group(2090101) -> {1, 109};
get_rand_attr_group(2100101) -> {1, 110};
get_rand_attr_group(2010102) -> {1, 301};
get_rand_attr_group(2020102) -> {1, 302};
get_rand_attr_group(2030102) -> {1, 303};
get_rand_attr_group(2040102) -> {1, 304};
get_rand_attr_group(2050102) -> {1, 305};
get_rand_attr_group(2060102) -> {1, 306};
get_rand_attr_group(2070102) -> {1, 307};
get_rand_attr_group(2080102) -> {1, 308};
get_rand_attr_group(2090102) -> {1, 309};
get_rand_attr_group(2100102) -> {1, 310};
get_rand_attr_group(2010103) -> {1, 201};
get_rand_attr_group(2020103) -> {1, 202};
get_rand_attr_group(2030103) -> {1, 203};
get_rand_attr_group(2040103) -> {1, 204};
get_rand_attr_group(2050103) -> {1, 205};
get_rand_attr_group(2060103) -> {1, 206};
get_rand_attr_group(2070103) -> {1, 207};
get_rand_attr_group(2080103) -> {1, 208};
get_rand_attr_group(2090103) -> {1, 209};
get_rand_attr_group(2100103) -> {1, 210};
get_rand_attr_group(2010104) -> {1, 301};
get_rand_attr_group(2020104) -> {1, 302};
get_rand_attr_group(2030104) -> {1, 303};
get_rand_attr_group(2040104) -> {1, 304};
get_rand_attr_group(2050104) -> {1, 305};
get_rand_attr_group(2060104) -> {1, 306};
get_rand_attr_group(2070104) -> {1, 307};
get_rand_attr_group(2080104) -> {1, 308};
get_rand_attr_group(2090104) -> {1, 309};
get_rand_attr_group(2100104) -> {1, 310};
get_rand_attr_group(2010201) -> {2, 101};
get_rand_attr_group(2020201) -> {2, 102};
get_rand_attr_group(2030201) -> {2, 103};
get_rand_attr_group(2040201) -> {2, 104};
get_rand_attr_group(2050201) -> {2, 105};
get_rand_attr_group(2060201) -> {2, 106};
get_rand_attr_group(2070201) -> {2, 107};
get_rand_attr_group(2080201) -> {2, 108};
get_rand_attr_group(2090201) -> {2, 109};
get_rand_attr_group(2100201) -> {2, 110};
get_rand_attr_group(2010202) -> {2, 301};
get_rand_attr_group(2020202) -> {2, 302};
get_rand_attr_group(2030202) -> {2, 303};
get_rand_attr_group(2040202) -> {2, 304};
get_rand_attr_group(2050202) -> {2, 305};
get_rand_attr_group(2060202) -> {2, 306};
get_rand_attr_group(2070202) -> {2, 307};
get_rand_attr_group(2080202) -> {2, 308};
get_rand_attr_group(2090202) -> {2, 309};
get_rand_attr_group(2100202) -> {2, 310};
get_rand_attr_group(2010203) -> {2, 201};
get_rand_attr_group(2020203) -> {2, 202};
get_rand_attr_group(2030203) -> {2, 203};
get_rand_attr_group(2040203) -> {2, 204};
get_rand_attr_group(2050203) -> {2, 205};
get_rand_attr_group(2060203) -> {2, 206};
get_rand_attr_group(2070203) -> {2, 207};
get_rand_attr_group(2080203) -> {2, 208};
get_rand_attr_group(2090203) -> {2, 209};
get_rand_attr_group(2100203) -> {2, 210};
get_rand_attr_group(2010204) -> {2, 301};
get_rand_attr_group(2020204) -> {2, 302};
get_rand_attr_group(2030204) -> {2, 303};
get_rand_attr_group(2040204) -> {2, 304};
get_rand_attr_group(2050204) -> {2, 305};
get_rand_attr_group(2060204) -> {2, 306};
get_rand_attr_group(2070204) -> {2, 307};
get_rand_attr_group(2080204) -> {2, 308};
get_rand_attr_group(2090204) -> {2, 309};
get_rand_attr_group(2100204) -> {2, 310};
get_rand_attr_group(3010001) -> {0, 101};
get_rand_attr_group(3020001) -> {0, 102};
get_rand_attr_group(3030001) -> {0, 103};
get_rand_attr_group(3040001) -> {0, 104};
get_rand_attr_group(3050001) -> {0, 105};
get_rand_attr_group(3060001) -> {0, 106};
get_rand_attr_group(3070001) -> {0, 107};
get_rand_attr_group(3080001) -> {0, 108};
get_rand_attr_group(3090001) -> {0, 109};
get_rand_attr_group(3100001) -> {0, 110};
get_rand_attr_group(3010002) -> {0, 301};
get_rand_attr_group(3020002) -> {0, 302};
get_rand_attr_group(3030002) -> {0, 303};
get_rand_attr_group(3040002) -> {0, 304};
get_rand_attr_group(3050002) -> {0, 305};
get_rand_attr_group(3060002) -> {0, 306};
get_rand_attr_group(3070002) -> {0, 307};
get_rand_attr_group(3080002) -> {0, 308};
get_rand_attr_group(3090002) -> {0, 309};
get_rand_attr_group(3100002) -> {0, 310};
get_rand_attr_group(3010003) -> {0, 201};
get_rand_attr_group(3020003) -> {0, 202};
get_rand_attr_group(3030003) -> {0, 203};
get_rand_attr_group(3040003) -> {0, 204};
get_rand_attr_group(3050003) -> {0, 205};
get_rand_attr_group(3060003) -> {0, 206};
get_rand_attr_group(3070003) -> {0, 207};
get_rand_attr_group(3080003) -> {0, 208};
get_rand_attr_group(3090003) -> {0, 209};
get_rand_attr_group(3100003) -> {0, 210};
get_rand_attr_group(3010004) -> {0, 301};
get_rand_attr_group(3020004) -> {0, 302};
get_rand_attr_group(3030004) -> {0, 303};
get_rand_attr_group(3040004) -> {0, 304};
get_rand_attr_group(3050004) -> {0, 305};
get_rand_attr_group(3060004) -> {0, 306};
get_rand_attr_group(3070004) -> {0, 307};
get_rand_attr_group(3080004) -> {0, 308};
get_rand_attr_group(3090004) -> {0, 309};
get_rand_attr_group(3100004) -> {0, 310};
get_rand_attr_group(3010101) -> {1, 101};
get_rand_attr_group(3020101) -> {1, 102};
get_rand_attr_group(3030101) -> {1, 103};
get_rand_attr_group(3040101) -> {1, 104};
get_rand_attr_group(3050101) -> {1, 105};
get_rand_attr_group(3060101) -> {1, 106};
get_rand_attr_group(3070101) -> {1, 107};
get_rand_attr_group(3080101) -> {1, 108};
get_rand_attr_group(3090101) -> {1, 109};
get_rand_attr_group(3100101) -> {1, 110};
get_rand_attr_group(3010102) -> {1, 301};
get_rand_attr_group(3020102) -> {1, 302};
get_rand_attr_group(3030102) -> {1, 303};
get_rand_attr_group(3040102) -> {1, 304};
get_rand_attr_group(3050102) -> {1, 305};
get_rand_attr_group(3060102) -> {1, 306};
get_rand_attr_group(3070102) -> {1, 307};
get_rand_attr_group(3080102) -> {1, 308};
get_rand_attr_group(3090102) -> {1, 309};
get_rand_attr_group(3100102) -> {1, 310};
get_rand_attr_group(3010103) -> {1, 201};
get_rand_attr_group(3020103) -> {1, 202};
get_rand_attr_group(3030103) -> {1, 203};
get_rand_attr_group(3040103) -> {1, 204};
get_rand_attr_group(3050103) -> {1, 205};
get_rand_attr_group(3060103) -> {1, 206};
get_rand_attr_group(3070103) -> {1, 207};
get_rand_attr_group(3080103) -> {1, 208};
get_rand_attr_group(3090103) -> {1, 209};
get_rand_attr_group(3100103) -> {1, 210};
get_rand_attr_group(3010104) -> {1, 301};
get_rand_attr_group(3020104) -> {1, 302};
get_rand_attr_group(3030104) -> {1, 303};
get_rand_attr_group(3040104) -> {1, 304};
get_rand_attr_group(3050104) -> {1, 305};
get_rand_attr_group(3060104) -> {1, 306};
get_rand_attr_group(3070104) -> {1, 307};
get_rand_attr_group(3080104) -> {1, 308};
get_rand_attr_group(3090104) -> {1, 309};
get_rand_attr_group(3100104) -> {1, 310};
get_rand_attr_group(3010201) -> {2, 101};
get_rand_attr_group(3020201) -> {2, 102};
get_rand_attr_group(3030201) -> {2, 103};
get_rand_attr_group(3040201) -> {2, 104};
get_rand_attr_group(3050201) -> {2, 105};
get_rand_attr_group(3060201) -> {2, 106};
get_rand_attr_group(3070201) -> {2, 107};
get_rand_attr_group(3080201) -> {2, 108};
get_rand_attr_group(3090201) -> {2, 109};
get_rand_attr_group(3100201) -> {2, 110};
get_rand_attr_group(3010202) -> {2, 301};
get_rand_attr_group(3020202) -> {2, 302};
get_rand_attr_group(3030202) -> {2, 303};
get_rand_attr_group(3040202) -> {2, 304};
get_rand_attr_group(3050202) -> {2, 305};
get_rand_attr_group(3060202) -> {2, 306};
get_rand_attr_group(3070202) -> {2, 307};
get_rand_attr_group(3080202) -> {2, 308};
get_rand_attr_group(3090202) -> {2, 309};
get_rand_attr_group(3100202) -> {2, 310};
get_rand_attr_group(3010203) -> {2, 201};
get_rand_attr_group(3020203) -> {2, 202};
get_rand_attr_group(3030203) -> {2, 203};
get_rand_attr_group(3040203) -> {2, 204};
get_rand_attr_group(3050203) -> {2, 205};
get_rand_attr_group(3060203) -> {2, 206};
get_rand_attr_group(3070203) -> {2, 207};
get_rand_attr_group(3080203) -> {2, 208};
get_rand_attr_group(3090203) -> {2, 209};
get_rand_attr_group(3100203) -> {2, 210};
get_rand_attr_group(3010204) -> {2, 301};
get_rand_attr_group(3020204) -> {2, 302};
get_rand_attr_group(3030204) -> {2, 303};
get_rand_attr_group(3040204) -> {2, 304};
get_rand_attr_group(3050204) -> {2, 305};
get_rand_attr_group(3060204) -> {2, 306};
get_rand_attr_group(3070204) -> {2, 307};
get_rand_attr_group(3080204) -> {2, 308};
get_rand_attr_group(3090204) -> {2, 309};
get_rand_attr_group(3100204) -> {2, 310};
get_rand_attr_group(4010001) -> {0, 101};
get_rand_attr_group(4020001) -> {0, 102};
get_rand_attr_group(4030001) -> {0, 103};
get_rand_attr_group(4040001) -> {0, 104};
get_rand_attr_group(4050001) -> {0, 105};
get_rand_attr_group(4060001) -> {0, 106};
get_rand_attr_group(4070001) -> {0, 107};
get_rand_attr_group(4080001) -> {0, 108};
get_rand_attr_group(4090001) -> {0, 109};
get_rand_attr_group(4100001) -> {0, 110};
get_rand_attr_group(4010002) -> {0, 301};
get_rand_attr_group(4020002) -> {0, 302};
get_rand_attr_group(4030002) -> {0, 303};
get_rand_attr_group(4040002) -> {0, 304};
get_rand_attr_group(4050002) -> {0, 305};
get_rand_attr_group(4060002) -> {0, 306};
get_rand_attr_group(4070002) -> {0, 307};
get_rand_attr_group(4080002) -> {0, 308};
get_rand_attr_group(4090002) -> {0, 309};
get_rand_attr_group(4100002) -> {0, 310};
get_rand_attr_group(4010003) -> {0, 201};
get_rand_attr_group(4020003) -> {0, 202};
get_rand_attr_group(4030003) -> {0, 203};
get_rand_attr_group(4040003) -> {0, 204};
get_rand_attr_group(4050003) -> {0, 205};
get_rand_attr_group(4060003) -> {0, 206};
get_rand_attr_group(4070003) -> {0, 207};
get_rand_attr_group(4080003) -> {0, 208};
get_rand_attr_group(4090003) -> {0, 209};
get_rand_attr_group(4100003) -> {0, 210};
get_rand_attr_group(4010004) -> {0, 301};
get_rand_attr_group(4020004) -> {0, 302};
get_rand_attr_group(4030004) -> {0, 303};
get_rand_attr_group(4040004) -> {0, 304};
get_rand_attr_group(4050004) -> {0, 305};
get_rand_attr_group(4060004) -> {0, 306};
get_rand_attr_group(4070004) -> {0, 307};
get_rand_attr_group(4080004) -> {0, 308};
get_rand_attr_group(4090004) -> {0, 309};
get_rand_attr_group(4100004) -> {0, 310};
get_rand_attr_group(4010101) -> {1, 101};
get_rand_attr_group(4020101) -> {1, 102};
get_rand_attr_group(4030101) -> {1, 103};
get_rand_attr_group(4040101) -> {1, 104};
get_rand_attr_group(4050101) -> {1, 105};
get_rand_attr_group(4060101) -> {1, 106};
get_rand_attr_group(4070101) -> {1, 107};
get_rand_attr_group(4080101) -> {1, 108};
get_rand_attr_group(4090101) -> {1, 109};
get_rand_attr_group(4100101) -> {1, 110};
get_rand_attr_group(4010102) -> {1, 301};
get_rand_attr_group(4020102) -> {1, 302};
get_rand_attr_group(4030102) -> {1, 303};
get_rand_attr_group(4040102) -> {1, 304};
get_rand_attr_group(4050102) -> {1, 305};
get_rand_attr_group(4060102) -> {1, 306};
get_rand_attr_group(4070102) -> {1, 307};
get_rand_attr_group(4080102) -> {1, 308};
get_rand_attr_group(4090102) -> {1, 309};
get_rand_attr_group(4100102) -> {1, 310};
get_rand_attr_group(4010103) -> {1, 201};
get_rand_attr_group(4020103) -> {1, 202};
get_rand_attr_group(4030103) -> {1, 203};
get_rand_attr_group(4040103) -> {1, 204};
get_rand_attr_group(4050103) -> {1, 205};
get_rand_attr_group(4060103) -> {1, 206};
get_rand_attr_group(4070103) -> {1, 207};
get_rand_attr_group(4080103) -> {1, 208};
get_rand_attr_group(4090103) -> {1, 209};
get_rand_attr_group(4100103) -> {1, 210};
get_rand_attr_group(4010104) -> {1, 301};
get_rand_attr_group(4020104) -> {1, 302};
get_rand_attr_group(4030104) -> {1, 303};
get_rand_attr_group(4040104) -> {1, 304};
get_rand_attr_group(4050104) -> {1, 305};
get_rand_attr_group(4060104) -> {1, 306};
get_rand_attr_group(4070104) -> {1, 307};
get_rand_attr_group(4080104) -> {1, 308};
get_rand_attr_group(4090104) -> {1, 309};
get_rand_attr_group(4100104) -> {1, 310};
get_rand_attr_group(4010201) -> {2, 101};
get_rand_attr_group(4020201) -> {2, 102};
get_rand_attr_group(4030201) -> {2, 103};
get_rand_attr_group(4040201) -> {2, 104};
get_rand_attr_group(4050201) -> {2, 105};
get_rand_attr_group(4060201) -> {2, 106};
get_rand_attr_group(4070201) -> {2, 107};
get_rand_attr_group(4080201) -> {2, 108};
get_rand_attr_group(4090201) -> {2, 109};
get_rand_attr_group(4100201) -> {2, 110};
get_rand_attr_group(4010202) -> {2, 301};
get_rand_attr_group(4020202) -> {2, 302};
get_rand_attr_group(4030202) -> {2, 303};
get_rand_attr_group(4040202) -> {2, 304};
get_rand_attr_group(4050202) -> {2, 305};
get_rand_attr_group(4060202) -> {2, 306};
get_rand_attr_group(4070202) -> {2, 307};
get_rand_attr_group(4080202) -> {2, 308};
get_rand_attr_group(4090202) -> {2, 309};
get_rand_attr_group(4100202) -> {2, 310};
get_rand_attr_group(4010203) -> {2, 201};
get_rand_attr_group(4020203) -> {2, 202};
get_rand_attr_group(4030203) -> {2, 203};
get_rand_attr_group(4040203) -> {2, 204};
get_rand_attr_group(4050203) -> {2, 205};
get_rand_attr_group(4060203) -> {2, 206};
get_rand_attr_group(4070203) -> {2, 207};
get_rand_attr_group(4080203) -> {2, 208};
get_rand_attr_group(4090203) -> {2, 209};
get_rand_attr_group(4100203) -> {2, 210};
get_rand_attr_group(4010204) -> {2, 301};
get_rand_attr_group(4020204) -> {2, 302};
get_rand_attr_group(4030204) -> {2, 303};
get_rand_attr_group(4040204) -> {2, 304};
get_rand_attr_group(4050204) -> {2, 305};
get_rand_attr_group(4060204) -> {2, 306};
get_rand_attr_group(4070204) -> {2, 307};
get_rand_attr_group(4080204) -> {2, 308};
get_rand_attr_group(4090204) -> {2, 309};
get_rand_attr_group(4100204) -> {2, 310};
get_rand_attr_group(5010001) -> {0, 101};
get_rand_attr_group(5020001) -> {0, 102};
get_rand_attr_group(5030001) -> {0, 103};
get_rand_attr_group(5040001) -> {0, 104};
get_rand_attr_group(5050001) -> {0, 105};
get_rand_attr_group(5060001) -> {0, 106};
get_rand_attr_group(5070001) -> {0, 107};
get_rand_attr_group(5080001) -> {0, 108};
get_rand_attr_group(5090001) -> {0, 109};
get_rand_attr_group(5100001) -> {0, 110};
get_rand_attr_group(5010002) -> {0, 301};
get_rand_attr_group(5020002) -> {0, 302};
get_rand_attr_group(5030002) -> {0, 303};
get_rand_attr_group(5040002) -> {0, 304};
get_rand_attr_group(5050002) -> {0, 305};
get_rand_attr_group(5060002) -> {0, 306};
get_rand_attr_group(5070002) -> {0, 307};
get_rand_attr_group(5080002) -> {0, 308};
get_rand_attr_group(5090002) -> {0, 309};
get_rand_attr_group(5100002) -> {0, 310};
get_rand_attr_group(5010003) -> {0, 201};
get_rand_attr_group(5020003) -> {0, 202};
get_rand_attr_group(5030003) -> {0, 203};
get_rand_attr_group(5040003) -> {0, 204};
get_rand_attr_group(5050003) -> {0, 205};
get_rand_attr_group(5060003) -> {0, 206};
get_rand_attr_group(5070003) -> {0, 207};
get_rand_attr_group(5080003) -> {0, 208};
get_rand_attr_group(5090003) -> {0, 209};
get_rand_attr_group(5100003) -> {0, 210};
get_rand_attr_group(5010004) -> {0, 301};
get_rand_attr_group(5020004) -> {0, 302};
get_rand_attr_group(5030004) -> {0, 303};
get_rand_attr_group(5040004) -> {0, 304};
get_rand_attr_group(5050004) -> {0, 305};
get_rand_attr_group(5060004) -> {0, 306};
get_rand_attr_group(5070004) -> {0, 307};
get_rand_attr_group(5080004) -> {0, 308};
get_rand_attr_group(5090004) -> {0, 309};
get_rand_attr_group(5100004) -> {0, 310};
get_rand_attr_group(5010101) -> {1, 101};
get_rand_attr_group(5020101) -> {1, 102};
get_rand_attr_group(5030101) -> {1, 103};
get_rand_attr_group(5040101) -> {1, 104};
get_rand_attr_group(5050101) -> {1, 105};
get_rand_attr_group(5060101) -> {1, 106};
get_rand_attr_group(5070101) -> {1, 107};
get_rand_attr_group(5080101) -> {1, 108};
get_rand_attr_group(5090101) -> {1, 109};
get_rand_attr_group(5100101) -> {1, 110};
get_rand_attr_group(5010102) -> {1, 301};
get_rand_attr_group(5020102) -> {1, 302};
get_rand_attr_group(5030102) -> {1, 303};
get_rand_attr_group(5040102) -> {1, 304};
get_rand_attr_group(5050102) -> {1, 305};
get_rand_attr_group(5060102) -> {1, 306};
get_rand_attr_group(5070102) -> {1, 307};
get_rand_attr_group(5080102) -> {1, 308};
get_rand_attr_group(5090102) -> {1, 309};
get_rand_attr_group(5100102) -> {1, 310};
get_rand_attr_group(5010103) -> {1, 201};
get_rand_attr_group(5020103) -> {1, 202};
get_rand_attr_group(5030103) -> {1, 203};
get_rand_attr_group(5040103) -> {1, 204};
get_rand_attr_group(5050103) -> {1, 205};
get_rand_attr_group(5060103) -> {1, 206};
get_rand_attr_group(5070103) -> {1, 207};
get_rand_attr_group(5080103) -> {1, 208};
get_rand_attr_group(5090103) -> {1, 209};
get_rand_attr_group(5100103) -> {1, 210};
get_rand_attr_group(5010104) -> {1, 301};
get_rand_attr_group(5020104) -> {1, 302};
get_rand_attr_group(5030104) -> {1, 303};
get_rand_attr_group(5040104) -> {1, 304};
get_rand_attr_group(5050104) -> {1, 305};
get_rand_attr_group(5060104) -> {1, 306};
get_rand_attr_group(5070104) -> {1, 307};
get_rand_attr_group(5080104) -> {1, 308};
get_rand_attr_group(5090104) -> {1, 309};
get_rand_attr_group(5100104) -> {1, 310};
get_rand_attr_group(5010201) -> {2, 101};
get_rand_attr_group(5020201) -> {2, 102};
get_rand_attr_group(5030201) -> {2, 103};
get_rand_attr_group(5040201) -> {2, 104};
get_rand_attr_group(5050201) -> {2, 105};
get_rand_attr_group(5060201) -> {2, 106};
get_rand_attr_group(5070201) -> {2, 107};
get_rand_attr_group(5080201) -> {2, 108};
get_rand_attr_group(5090201) -> {2, 109};
get_rand_attr_group(5100201) -> {2, 110};
get_rand_attr_group(5010202) -> {2, 301};
get_rand_attr_group(5020202) -> {2, 302};
get_rand_attr_group(5030202) -> {2, 303};
get_rand_attr_group(5040202) -> {2, 304};
get_rand_attr_group(5050202) -> {2, 305};
get_rand_attr_group(5060202) -> {2, 306};
get_rand_attr_group(5070202) -> {2, 307};
get_rand_attr_group(5080202) -> {2, 308};
get_rand_attr_group(5090202) -> {2, 309};
get_rand_attr_group(5100202) -> {2, 310};
get_rand_attr_group(5010203) -> {2, 201};
get_rand_attr_group(5020203) -> {2, 202};
get_rand_attr_group(5030203) -> {2, 203};
get_rand_attr_group(5040203) -> {2, 204};
get_rand_attr_group(5050203) -> {2, 205};
get_rand_attr_group(5060203) -> {2, 206};
get_rand_attr_group(5070203) -> {2, 207};
get_rand_attr_group(5080203) -> {2, 208};
get_rand_attr_group(5090203) -> {2, 209};
get_rand_attr_group(5100203) -> {2, 210};
get_rand_attr_group(5010204) -> {2, 301};
get_rand_attr_group(5020204) -> {2, 302};
get_rand_attr_group(5030204) -> {2, 303};
get_rand_attr_group(5040204) -> {2, 304};
get_rand_attr_group(5050204) -> {2, 305};
get_rand_attr_group(5060204) -> {2, 306};
get_rand_attr_group(5070204) -> {2, 307};
get_rand_attr_group(5080204) -> {2, 308};
get_rand_attr_group(5090204) -> {2, 309};
get_rand_attr_group(5100204) -> {2, 310};
get_rand_attr_group(6010001) -> {0, 101};
get_rand_attr_group(6020001) -> {0, 102};
get_rand_attr_group(6030001) -> {0, 103};
get_rand_attr_group(6040001) -> {0, 104};
get_rand_attr_group(6050001) -> {0, 105};
get_rand_attr_group(6060001) -> {0, 106};
get_rand_attr_group(6070001) -> {0, 107};
get_rand_attr_group(6080001) -> {0, 108};
get_rand_attr_group(6090001) -> {0, 109};
get_rand_attr_group(6100001) -> {0, 110};
get_rand_attr_group(6010002) -> {0, 301};
get_rand_attr_group(6020002) -> {0, 302};
get_rand_attr_group(6030002) -> {0, 303};
get_rand_attr_group(6040002) -> {0, 304};
get_rand_attr_group(6050002) -> {0, 305};
get_rand_attr_group(6060002) -> {0, 306};
get_rand_attr_group(6070002) -> {0, 307};
get_rand_attr_group(6080002) -> {0, 308};
get_rand_attr_group(6090002) -> {0, 309};
get_rand_attr_group(6100002) -> {0, 310};
get_rand_attr_group(6010003) -> {0, 201};
get_rand_attr_group(6020003) -> {0, 202};
get_rand_attr_group(6030003) -> {0, 203};
get_rand_attr_group(6040003) -> {0, 204};
get_rand_attr_group(6050003) -> {0, 205};
get_rand_attr_group(6060003) -> {0, 206};
get_rand_attr_group(6070003) -> {0, 207};
get_rand_attr_group(6080003) -> {0, 208};
get_rand_attr_group(6090003) -> {0, 209};
get_rand_attr_group(6100003) -> {0, 210};
get_rand_attr_group(6010004) -> {0, 301};
get_rand_attr_group(6020004) -> {0, 302};
get_rand_attr_group(6030004) -> {0, 303};
get_rand_attr_group(6040004) -> {0, 304};
get_rand_attr_group(6050004) -> {0, 305};
get_rand_attr_group(6060004) -> {0, 306};
get_rand_attr_group(6070004) -> {0, 307};
get_rand_attr_group(6080004) -> {0, 308};
get_rand_attr_group(6090004) -> {0, 309};
get_rand_attr_group(6100004) -> {0, 310};
get_rand_attr_group(6010101) -> {1, 101};
get_rand_attr_group(6020101) -> {1, 102};
get_rand_attr_group(6030101) -> {1, 103};
get_rand_attr_group(6040101) -> {1, 104};
get_rand_attr_group(6050101) -> {1, 105};
get_rand_attr_group(6060101) -> {1, 106};
get_rand_attr_group(6070101) -> {1, 107};
get_rand_attr_group(6080101) -> {1, 108};
get_rand_attr_group(6090101) -> {1, 109};
get_rand_attr_group(6100101) -> {1, 110};
get_rand_attr_group(6010102) -> {1, 301};
get_rand_attr_group(6020102) -> {1, 302};
get_rand_attr_group(6030102) -> {1, 303};
get_rand_attr_group(6040102) -> {1, 304};
get_rand_attr_group(6050102) -> {1, 305};
get_rand_attr_group(6060102) -> {1, 306};
get_rand_attr_group(6070102) -> {1, 307};
get_rand_attr_group(6080102) -> {1, 308};
get_rand_attr_group(6090102) -> {1, 309};
get_rand_attr_group(6100102) -> {1, 310};
get_rand_attr_group(6010103) -> {1, 201};
get_rand_attr_group(6020103) -> {1, 202};
get_rand_attr_group(6030103) -> {1, 203};
get_rand_attr_group(6040103) -> {1, 204};
get_rand_attr_group(6050103) -> {1, 205};
get_rand_attr_group(6060103) -> {1, 206};
get_rand_attr_group(6070103) -> {1, 207};
get_rand_attr_group(6080103) -> {1, 208};
get_rand_attr_group(6090103) -> {1, 209};
get_rand_attr_group(6100103) -> {1, 210};
get_rand_attr_group(6010104) -> {1, 301};
get_rand_attr_group(6020104) -> {1, 302};
get_rand_attr_group(6030104) -> {1, 303};
get_rand_attr_group(6040104) -> {1, 304};
get_rand_attr_group(6050104) -> {1, 305};
get_rand_attr_group(6060104) -> {1, 306};
get_rand_attr_group(6070104) -> {1, 307};
get_rand_attr_group(6080104) -> {1, 308};
get_rand_attr_group(6090104) -> {1, 309};
get_rand_attr_group(6100104) -> {1, 310};
get_rand_attr_group(6010201) -> {2, 101};
get_rand_attr_group(6020201) -> {2, 102};
get_rand_attr_group(6030201) -> {2, 103};
get_rand_attr_group(6040201) -> {2, 104};
get_rand_attr_group(6050201) -> {2, 105};
get_rand_attr_group(6060201) -> {2, 106};
get_rand_attr_group(6070201) -> {2, 107};
get_rand_attr_group(6080201) -> {2, 108};
get_rand_attr_group(6090201) -> {2, 109};
get_rand_attr_group(6100201) -> {2, 110};
get_rand_attr_group(6010202) -> {2, 301};
get_rand_attr_group(6020202) -> {2, 302};
get_rand_attr_group(6030202) -> {2, 303};
get_rand_attr_group(6040202) -> {2, 304};
get_rand_attr_group(6050202) -> {2, 305};
get_rand_attr_group(6060202) -> {2, 306};
get_rand_attr_group(6070202) -> {2, 307};
get_rand_attr_group(6080202) -> {2, 308};
get_rand_attr_group(6090202) -> {2, 309};
get_rand_attr_group(6100202) -> {2, 310};
get_rand_attr_group(6010203) -> {2, 201};
get_rand_attr_group(6020203) -> {2, 202};
get_rand_attr_group(6030203) -> {2, 203};
get_rand_attr_group(6040203) -> {2, 204};
get_rand_attr_group(6050203) -> {2, 205};
get_rand_attr_group(6060203) -> {2, 206};
get_rand_attr_group(6070203) -> {2, 207};
get_rand_attr_group(6080203) -> {2, 208};
get_rand_attr_group(6090203) -> {2, 209};
get_rand_attr_group(6100203) -> {2, 210};
get_rand_attr_group(6010204) -> {2, 301};
get_rand_attr_group(6020204) -> {2, 302};
get_rand_attr_group(6030204) -> {2, 303};
get_rand_attr_group(6040204) -> {2, 304};
get_rand_attr_group(6050204) -> {2, 305};
get_rand_attr_group(6060204) -> {2, 306};
get_rand_attr_group(6070204) -> {2, 307};
get_rand_attr_group(6080204) -> {2, 308};
get_rand_attr_group(6090204) -> {2, 309};
get_rand_attr_group(6100204) -> {2, 310};
get_rand_attr_group(7010001) -> {0, 101};
get_rand_attr_group(7020001) -> {0, 102};
get_rand_attr_group(7030001) -> {0, 103};
get_rand_attr_group(7040001) -> {0, 104};
get_rand_attr_group(7050001) -> {0, 105};
get_rand_attr_group(7060001) -> {0, 106};
get_rand_attr_group(7070001) -> {0, 107};
get_rand_attr_group(7080001) -> {0, 108};
get_rand_attr_group(7090001) -> {0, 109};
get_rand_attr_group(7100001) -> {0, 110};
get_rand_attr_group(7010002) -> {0, 301};
get_rand_attr_group(7020002) -> {0, 302};
get_rand_attr_group(7030002) -> {0, 303};
get_rand_attr_group(7040002) -> {0, 304};
get_rand_attr_group(7050002) -> {0, 305};
get_rand_attr_group(7060002) -> {0, 306};
get_rand_attr_group(7070002) -> {0, 307};
get_rand_attr_group(7080002) -> {0, 308};
get_rand_attr_group(7090002) -> {0, 309};
get_rand_attr_group(7100002) -> {0, 310};
get_rand_attr_group(7010003) -> {0, 201};
get_rand_attr_group(7020003) -> {0, 202};
get_rand_attr_group(7030003) -> {0, 203};
get_rand_attr_group(7040003) -> {0, 204};
get_rand_attr_group(7050003) -> {0, 205};
get_rand_attr_group(7060003) -> {0, 206};
get_rand_attr_group(7070003) -> {0, 207};
get_rand_attr_group(7080003) -> {0, 208};
get_rand_attr_group(7090003) -> {0, 209};
get_rand_attr_group(7100003) -> {0, 210};
get_rand_attr_group(7010004) -> {0, 301};
get_rand_attr_group(7020004) -> {0, 302};
get_rand_attr_group(7030004) -> {0, 303};
get_rand_attr_group(7040004) -> {0, 304};
get_rand_attr_group(7050004) -> {0, 305};
get_rand_attr_group(7060004) -> {0, 306};
get_rand_attr_group(7070004) -> {0, 307};
get_rand_attr_group(7080004) -> {0, 308};
get_rand_attr_group(7090004) -> {0, 309};
get_rand_attr_group(7100004) -> {0, 310};
get_rand_attr_group(7010101) -> {1, 101};
get_rand_attr_group(7020101) -> {1, 102};
get_rand_attr_group(7030101) -> {1, 103};
get_rand_attr_group(7040101) -> {1, 104};
get_rand_attr_group(7050101) -> {1, 105};
get_rand_attr_group(7060101) -> {1, 106};
get_rand_attr_group(7070101) -> {1, 107};
get_rand_attr_group(7080101) -> {1, 108};
get_rand_attr_group(7090101) -> {1, 109};
get_rand_attr_group(7100101) -> {1, 110};
get_rand_attr_group(7010102) -> {1, 301};
get_rand_attr_group(7020102) -> {1, 302};
get_rand_attr_group(7030102) -> {1, 303};
get_rand_attr_group(7040102) -> {1, 304};
get_rand_attr_group(7050102) -> {1, 305};
get_rand_attr_group(7060102) -> {1, 306};
get_rand_attr_group(7070102) -> {1, 307};
get_rand_attr_group(7080102) -> {1, 308};
get_rand_attr_group(7090102) -> {1, 309};
get_rand_attr_group(7100102) -> {1, 310};
get_rand_attr_group(7010103) -> {1, 201};
get_rand_attr_group(7020103) -> {1, 202};
get_rand_attr_group(7030103) -> {1, 203};
get_rand_attr_group(7040103) -> {1, 204};
get_rand_attr_group(7050103) -> {1, 205};
get_rand_attr_group(7060103) -> {1, 206};
get_rand_attr_group(7070103) -> {1, 207};
get_rand_attr_group(7080103) -> {1, 208};
get_rand_attr_group(7090103) -> {1, 209};
get_rand_attr_group(7100103) -> {1, 210};
get_rand_attr_group(7010104) -> {1, 301};
get_rand_attr_group(7020104) -> {1, 302};
get_rand_attr_group(7030104) -> {1, 303};
get_rand_attr_group(7040104) -> {1, 304};
get_rand_attr_group(7050104) -> {1, 305};
get_rand_attr_group(7060104) -> {1, 306};
get_rand_attr_group(7070104) -> {1, 307};
get_rand_attr_group(7080104) -> {1, 308};
get_rand_attr_group(7090104) -> {1, 309};
get_rand_attr_group(7100104) -> {1, 310};
get_rand_attr_group(7010201) -> {2, 101};
get_rand_attr_group(7020201) -> {2, 102};
get_rand_attr_group(7030201) -> {2, 103};
get_rand_attr_group(7040201) -> {2, 104};
get_rand_attr_group(7050201) -> {2, 105};
get_rand_attr_group(7060201) -> {2, 106};
get_rand_attr_group(7070201) -> {2, 107};
get_rand_attr_group(7080201) -> {2, 108};
get_rand_attr_group(7090201) -> {2, 109};
get_rand_attr_group(7100201) -> {2, 110};
get_rand_attr_group(7010202) -> {2, 301};
get_rand_attr_group(7020202) -> {2, 302};
get_rand_attr_group(7030202) -> {2, 303};
get_rand_attr_group(7040202) -> {2, 304};
get_rand_attr_group(7050202) -> {2, 305};
get_rand_attr_group(7060202) -> {2, 306};
get_rand_attr_group(7070202) -> {2, 307};
get_rand_attr_group(7080202) -> {2, 308};
get_rand_attr_group(7090202) -> {2, 309};
get_rand_attr_group(7100202) -> {2, 310};
get_rand_attr_group(7010203) -> {2, 201};
get_rand_attr_group(7020203) -> {2, 202};
get_rand_attr_group(7030203) -> {2, 203};
get_rand_attr_group(7040203) -> {2, 204};
get_rand_attr_group(7050203) -> {2, 205};
get_rand_attr_group(7060203) -> {2, 206};
get_rand_attr_group(7070203) -> {2, 207};
get_rand_attr_group(7080203) -> {2, 208};
get_rand_attr_group(7090203) -> {2, 209};
get_rand_attr_group(7100203) -> {2, 210};
get_rand_attr_group(7010204) -> {2, 301};
get_rand_attr_group(7020204) -> {2, 302};
get_rand_attr_group(7030204) -> {2, 303};
get_rand_attr_group(7040204) -> {2, 304};
get_rand_attr_group(7050204) -> {2, 305};
get_rand_attr_group(7060204) -> {2, 306};
get_rand_attr_group(7070204) -> {2, 307};
get_rand_attr_group(7080204) -> {2, 308};
get_rand_attr_group(7090204) -> {2, 309};
get_rand_attr_group(7100204) -> {2, 310};
get_rand_attr_group(8010001) -> {0, 101};
get_rand_attr_group(8020001) -> {0, 102};
get_rand_attr_group(8030001) -> {0, 103};
get_rand_attr_group(8040001) -> {0, 104};
get_rand_attr_group(8050001) -> {0, 105};
get_rand_attr_group(8060001) -> {0, 106};
get_rand_attr_group(8070001) -> {0, 107};
get_rand_attr_group(8080001) -> {0, 108};
get_rand_attr_group(8090001) -> {0, 109};
get_rand_attr_group(8100001) -> {0, 110};
get_rand_attr_group(8010002) -> {0, 301};
get_rand_attr_group(8020002) -> {0, 302};
get_rand_attr_group(8030002) -> {0, 303};
get_rand_attr_group(8040002) -> {0, 304};
get_rand_attr_group(8050002) -> {0, 305};
get_rand_attr_group(8060002) -> {0, 306};
get_rand_attr_group(8070002) -> {0, 307};
get_rand_attr_group(8080002) -> {0, 308};
get_rand_attr_group(8090002) -> {0, 309};
get_rand_attr_group(8100002) -> {0, 310};
get_rand_attr_group(8010003) -> {0, 201};
get_rand_attr_group(8020003) -> {0, 202};
get_rand_attr_group(8030003) -> {0, 203};
get_rand_attr_group(8040003) -> {0, 204};
get_rand_attr_group(8050003) -> {0, 205};
get_rand_attr_group(8060003) -> {0, 206};
get_rand_attr_group(8070003) -> {0, 207};
get_rand_attr_group(8080003) -> {0, 208};
get_rand_attr_group(8090003) -> {0, 209};
get_rand_attr_group(8100003) -> {0, 210};
get_rand_attr_group(8010004) -> {0, 301};
get_rand_attr_group(8020004) -> {0, 302};
get_rand_attr_group(8030004) -> {0, 303};
get_rand_attr_group(8040004) -> {0, 304};
get_rand_attr_group(8050004) -> {0, 305};
get_rand_attr_group(8060004) -> {0, 306};
get_rand_attr_group(8070004) -> {0, 307};
get_rand_attr_group(8080004) -> {0, 308};
get_rand_attr_group(8090004) -> {0, 309};
get_rand_attr_group(8100004) -> {0, 310};
get_rand_attr_group(8010101) -> {1, 101};
get_rand_attr_group(8020101) -> {1, 102};
get_rand_attr_group(8030101) -> {1, 103};
get_rand_attr_group(8040101) -> {1, 104};
get_rand_attr_group(8050101) -> {1, 105};
get_rand_attr_group(8060101) -> {1, 106};
get_rand_attr_group(8070101) -> {1, 107};
get_rand_attr_group(8080101) -> {1, 108};
get_rand_attr_group(8090101) -> {1, 109};
get_rand_attr_group(8100101) -> {1, 110};
get_rand_attr_group(8010102) -> {1, 301};
get_rand_attr_group(8020102) -> {1, 302};
get_rand_attr_group(8030102) -> {1, 303};
get_rand_attr_group(8040102) -> {1, 304};
get_rand_attr_group(8050102) -> {1, 305};
get_rand_attr_group(8060102) -> {1, 306};
get_rand_attr_group(8070102) -> {1, 307};
get_rand_attr_group(8080102) -> {1, 308};
get_rand_attr_group(8090102) -> {1, 309};
get_rand_attr_group(8100102) -> {1, 310};
get_rand_attr_group(8010103) -> {1, 201};
get_rand_attr_group(8020103) -> {1, 202};
get_rand_attr_group(8030103) -> {1, 203};
get_rand_attr_group(8040103) -> {1, 204};
get_rand_attr_group(8050103) -> {1, 205};
get_rand_attr_group(8060103) -> {1, 206};
get_rand_attr_group(8070103) -> {1, 207};
get_rand_attr_group(8080103) -> {1, 208};
get_rand_attr_group(8090103) -> {1, 209};
get_rand_attr_group(8100103) -> {1, 210};
get_rand_attr_group(8010104) -> {1, 301};
get_rand_attr_group(8020104) -> {1, 302};
get_rand_attr_group(8030104) -> {1, 303};
get_rand_attr_group(8040104) -> {1, 304};
get_rand_attr_group(8050104) -> {1, 305};
get_rand_attr_group(8060104) -> {1, 306};
get_rand_attr_group(8070104) -> {1, 307};
get_rand_attr_group(8080104) -> {1, 308};
get_rand_attr_group(8090104) -> {1, 309};
get_rand_attr_group(8100104) -> {1, 310};
get_rand_attr_group(8010201) -> {2, 101};
get_rand_attr_group(8020201) -> {2, 102};
get_rand_attr_group(8030201) -> {2, 103};
get_rand_attr_group(8040201) -> {2, 104};
get_rand_attr_group(8050201) -> {2, 105};
get_rand_attr_group(8060201) -> {2, 106};
get_rand_attr_group(8070201) -> {2, 107};
get_rand_attr_group(8080201) -> {2, 108};
get_rand_attr_group(8090201) -> {2, 109};
get_rand_attr_group(8100201) -> {2, 110};
get_rand_attr_group(8010202) -> {2, 301};
get_rand_attr_group(8020202) -> {2, 302};
get_rand_attr_group(8030202) -> {2, 303};
get_rand_attr_group(8040202) -> {2, 304};
get_rand_attr_group(8050202) -> {2, 305};
get_rand_attr_group(8060202) -> {2, 306};
get_rand_attr_group(8070202) -> {2, 307};
get_rand_attr_group(8080202) -> {2, 308};
get_rand_attr_group(8090202) -> {2, 309};
get_rand_attr_group(8100202) -> {2, 310};
get_rand_attr_group(8010203) -> {2, 201};
get_rand_attr_group(8020203) -> {2, 202};
get_rand_attr_group(8030203) -> {2, 203};
get_rand_attr_group(8040203) -> {2, 204};
get_rand_attr_group(8050203) -> {2, 205};
get_rand_attr_group(8060203) -> {2, 206};
get_rand_attr_group(8070203) -> {2, 207};
get_rand_attr_group(8080203) -> {2, 208};
get_rand_attr_group(8090203) -> {2, 209};
get_rand_attr_group(8100203) -> {2, 210};
get_rand_attr_group(8010204) -> {2, 301};
get_rand_attr_group(8020204) -> {2, 302};
get_rand_attr_group(8030204) -> {2, 303};
get_rand_attr_group(8040204) -> {2, 304};
get_rand_attr_group(8050204) -> {2, 305};
get_rand_attr_group(8060204) -> {2, 306};
get_rand_attr_group(8070204) -> {2, 307};
get_rand_attr_group(8080204) -> {2, 308};
get_rand_attr_group(8090204) -> {2, 309};
get_rand_attr_group(8100204) -> {2, 310};
get_rand_attr_group(9010001) -> {0, 101};
get_rand_attr_group(9020001) -> {0, 102};
get_rand_attr_group(9030001) -> {0, 103};
get_rand_attr_group(9040001) -> {0, 104};
get_rand_attr_group(9050001) -> {0, 105};
get_rand_attr_group(9060001) -> {0, 106};
get_rand_attr_group(9070001) -> {0, 107};
get_rand_attr_group(9080001) -> {0, 108};
get_rand_attr_group(9090001) -> {0, 109};
get_rand_attr_group(9100001) -> {0, 110};
get_rand_attr_group(9010002) -> {0, 301};
get_rand_attr_group(9020002) -> {0, 302};
get_rand_attr_group(9030002) -> {0, 303};
get_rand_attr_group(9040002) -> {0, 304};
get_rand_attr_group(9050002) -> {0, 305};
get_rand_attr_group(9060002) -> {0, 306};
get_rand_attr_group(9070002) -> {0, 307};
get_rand_attr_group(9080002) -> {0, 308};
get_rand_attr_group(9090002) -> {0, 309};
get_rand_attr_group(9100002) -> {0, 310};
get_rand_attr_group(9010003) -> {0, 201};
get_rand_attr_group(9020003) -> {0, 202};
get_rand_attr_group(9030003) -> {0, 203};
get_rand_attr_group(9040003) -> {0, 204};
get_rand_attr_group(9050003) -> {0, 205};
get_rand_attr_group(9060003) -> {0, 206};
get_rand_attr_group(9070003) -> {0, 207};
get_rand_attr_group(9080003) -> {0, 208};
get_rand_attr_group(9090003) -> {0, 209};
get_rand_attr_group(9100003) -> {0, 210};
get_rand_attr_group(9010004) -> {0, 301};
get_rand_attr_group(9020004) -> {0, 302};
get_rand_attr_group(9030004) -> {0, 303};
get_rand_attr_group(9040004) -> {0, 304};
get_rand_attr_group(9050004) -> {0, 305};
get_rand_attr_group(9060004) -> {0, 306};
get_rand_attr_group(9070004) -> {0, 307};
get_rand_attr_group(9080004) -> {0, 308};
get_rand_attr_group(9090004) -> {0, 309};
get_rand_attr_group(9100004) -> {0, 310};
get_rand_attr_group(9010101) -> {1, 101};
get_rand_attr_group(9020101) -> {1, 102};
get_rand_attr_group(9030101) -> {1, 103};
get_rand_attr_group(9040101) -> {1, 104};
get_rand_attr_group(9050101) -> {1, 105};
get_rand_attr_group(9060101) -> {1, 106};
get_rand_attr_group(9070101) -> {1, 107};
get_rand_attr_group(9080101) -> {1, 108};
get_rand_attr_group(9090101) -> {1, 109};
get_rand_attr_group(9100101) -> {1, 110};
get_rand_attr_group(9010102) -> {1, 301};
get_rand_attr_group(9020102) -> {1, 302};
get_rand_attr_group(9030102) -> {1, 303};
get_rand_attr_group(9040102) -> {1, 304};
get_rand_attr_group(9050102) -> {1, 305};
get_rand_attr_group(9060102) -> {1, 306};
get_rand_attr_group(9070102) -> {1, 307};
get_rand_attr_group(9080102) -> {1, 308};
get_rand_attr_group(9090102) -> {1, 309};
get_rand_attr_group(9100102) -> {1, 310};
get_rand_attr_group(9010103) -> {1, 201};
get_rand_attr_group(9020103) -> {1, 202};
get_rand_attr_group(9030103) -> {1, 203};
get_rand_attr_group(9040103) -> {1, 204};
get_rand_attr_group(9050103) -> {1, 205};
get_rand_attr_group(9060103) -> {1, 206};
get_rand_attr_group(9070103) -> {1, 207};
get_rand_attr_group(9080103) -> {1, 208};
get_rand_attr_group(9090103) -> {1, 209};
get_rand_attr_group(9100103) -> {1, 210};
get_rand_attr_group(9010104) -> {1, 301};
get_rand_attr_group(9020104) -> {1, 302};
get_rand_attr_group(9030104) -> {1, 303};
get_rand_attr_group(9040104) -> {1, 304};
get_rand_attr_group(9050104) -> {1, 305};
get_rand_attr_group(9060104) -> {1, 306};
get_rand_attr_group(9070104) -> {1, 307};
get_rand_attr_group(9080104) -> {1, 308};
get_rand_attr_group(9090104) -> {1, 309};
get_rand_attr_group(9100104) -> {1, 310};
get_rand_attr_group(9010201) -> {2, 101};
get_rand_attr_group(9020201) -> {2, 102};
get_rand_attr_group(9030201) -> {2, 103};
get_rand_attr_group(9040201) -> {2, 104};
get_rand_attr_group(9050201) -> {2, 105};
get_rand_attr_group(9060201) -> {2, 106};
get_rand_attr_group(9070201) -> {2, 107};
get_rand_attr_group(9080201) -> {2, 108};
get_rand_attr_group(9090201) -> {2, 109};
get_rand_attr_group(9100201) -> {2, 110};
get_rand_attr_group(9010202) -> {2, 301};
get_rand_attr_group(9020202) -> {2, 302};
get_rand_attr_group(9030202) -> {2, 303};
get_rand_attr_group(9040202) -> {2, 304};
get_rand_attr_group(9050202) -> {2, 305};
get_rand_attr_group(9060202) -> {2, 306};
get_rand_attr_group(9070202) -> {2, 307};
get_rand_attr_group(9080202) -> {2, 308};
get_rand_attr_group(9090202) -> {2, 309};
get_rand_attr_group(9100202) -> {2, 310};
get_rand_attr_group(9010203) -> {2, 201};
get_rand_attr_group(9020203) -> {2, 202};
get_rand_attr_group(9030203) -> {2, 203};
get_rand_attr_group(9040203) -> {2, 204};
get_rand_attr_group(9050203) -> {2, 205};
get_rand_attr_group(9060203) -> {2, 206};
get_rand_attr_group(9070203) -> {2, 207};
get_rand_attr_group(9080203) -> {2, 208};
get_rand_attr_group(9090203) -> {2, 209};
get_rand_attr_group(9100203) -> {2, 210};
get_rand_attr_group(9010204) -> {2, 301};
get_rand_attr_group(9020204) -> {2, 302};
get_rand_attr_group(9030204) -> {2, 303};
get_rand_attr_group(9040204) -> {2, 304};
get_rand_attr_group(9050204) -> {2, 305};
get_rand_attr_group(9060204) -> {2, 306};
get_rand_attr_group(9070204) -> {2, 307};
get_rand_attr_group(9080204) -> {2, 308};
get_rand_attr_group(9090204) -> {2, 309};
get_rand_attr_group(9100204) -> {2, 310};
get_rand_attr_group(10010001) -> {0, 101};
get_rand_attr_group(10020001) -> {0, 102};
get_rand_attr_group(10030001) -> {0, 103};
get_rand_attr_group(10040001) -> {0, 104};
get_rand_attr_group(10050001) -> {0, 105};
get_rand_attr_group(10060001) -> {0, 106};
get_rand_attr_group(10070001) -> {0, 107};
get_rand_attr_group(10080001) -> {0, 108};
get_rand_attr_group(10090001) -> {0, 109};
get_rand_attr_group(10100001) -> {0, 110};
get_rand_attr_group(10010002) -> {0, 301};
get_rand_attr_group(10020002) -> {0, 302};
get_rand_attr_group(10030002) -> {0, 303};
get_rand_attr_group(10040002) -> {0, 304};
get_rand_attr_group(10050002) -> {0, 305};
get_rand_attr_group(10060002) -> {0, 306};
get_rand_attr_group(10070002) -> {0, 307};
get_rand_attr_group(10080002) -> {0, 308};
get_rand_attr_group(10090002) -> {0, 309};
get_rand_attr_group(10100002) -> {0, 310};
get_rand_attr_group(10010003) -> {0, 201};
get_rand_attr_group(10020003) -> {0, 202};
get_rand_attr_group(10030003) -> {0, 203};
get_rand_attr_group(10040003) -> {0, 204};
get_rand_attr_group(10050003) -> {0, 205};
get_rand_attr_group(10060003) -> {0, 206};
get_rand_attr_group(10070003) -> {0, 207};
get_rand_attr_group(10080003) -> {0, 208};
get_rand_attr_group(10090003) -> {0, 209};
get_rand_attr_group(10100003) -> {0, 210};
get_rand_attr_group(10010004) -> {0, 301};
get_rand_attr_group(10020004) -> {0, 302};
get_rand_attr_group(10030004) -> {0, 303};
get_rand_attr_group(10040004) -> {0, 304};
get_rand_attr_group(10050004) -> {0, 305};
get_rand_attr_group(10060004) -> {0, 306};
get_rand_attr_group(10070004) -> {0, 307};
get_rand_attr_group(10080004) -> {0, 308};
get_rand_attr_group(10090004) -> {0, 309};
get_rand_attr_group(10100004) -> {0, 310};
get_rand_attr_group(10010101) -> {1, 101};
get_rand_attr_group(10020101) -> {1, 102};
get_rand_attr_group(10030101) -> {1, 103};
get_rand_attr_group(10040101) -> {1, 104};
get_rand_attr_group(10050101) -> {1, 105};
get_rand_attr_group(10060101) -> {1, 106};
get_rand_attr_group(10070101) -> {1, 107};
get_rand_attr_group(10080101) -> {1, 108};
get_rand_attr_group(10090101) -> {1, 109};
get_rand_attr_group(10100101) -> {1, 110};
get_rand_attr_group(10010102) -> {1, 301};
get_rand_attr_group(10020102) -> {1, 302};
get_rand_attr_group(10030102) -> {1, 303};
get_rand_attr_group(10040102) -> {1, 304};
get_rand_attr_group(10050102) -> {1, 305};
get_rand_attr_group(10060102) -> {1, 306};
get_rand_attr_group(10070102) -> {1, 307};
get_rand_attr_group(10080102) -> {1, 308};
get_rand_attr_group(10090102) -> {1, 309};
get_rand_attr_group(10100102) -> {1, 310};
get_rand_attr_group(10010103) -> {1, 201};
get_rand_attr_group(10020103) -> {1, 202};
get_rand_attr_group(10030103) -> {1, 203};
get_rand_attr_group(10040103) -> {1, 204};
get_rand_attr_group(10050103) -> {1, 205};
get_rand_attr_group(10060103) -> {1, 206};
get_rand_attr_group(10070103) -> {1, 207};
get_rand_attr_group(10080103) -> {1, 208};
get_rand_attr_group(10090103) -> {1, 209};
get_rand_attr_group(10100103) -> {1, 210};
get_rand_attr_group(10010104) -> {1, 301};
get_rand_attr_group(10020104) -> {1, 302};
get_rand_attr_group(10030104) -> {1, 303};
get_rand_attr_group(10040104) -> {1, 304};
get_rand_attr_group(10050104) -> {1, 305};
get_rand_attr_group(10060104) -> {1, 306};
get_rand_attr_group(10070104) -> {1, 307};
get_rand_attr_group(10080104) -> {1, 308};
get_rand_attr_group(10090104) -> {1, 309};
get_rand_attr_group(10100104) -> {1, 310};
get_rand_attr_group(10010201) -> {2, 101};
get_rand_attr_group(10020201) -> {2, 102};
get_rand_attr_group(10030201) -> {2, 103};
get_rand_attr_group(10040201) -> {2, 104};
get_rand_attr_group(10050201) -> {2, 105};
get_rand_attr_group(10060201) -> {2, 106};
get_rand_attr_group(10070201) -> {2, 107};
get_rand_attr_group(10080201) -> {2, 108};
get_rand_attr_group(10090201) -> {2, 109};
get_rand_attr_group(10100201) -> {2, 110};
get_rand_attr_group(10010202) -> {2, 301};
get_rand_attr_group(10020202) -> {2, 302};
get_rand_attr_group(10030202) -> {2, 303};
get_rand_attr_group(10040202) -> {2, 304};
get_rand_attr_group(10050202) -> {2, 305};
get_rand_attr_group(10060202) -> {2, 306};
get_rand_attr_group(10070202) -> {2, 307};
get_rand_attr_group(10080202) -> {2, 308};
get_rand_attr_group(10090202) -> {2, 309};
get_rand_attr_group(10100202) -> {2, 310};
get_rand_attr_group(10010203) -> {2, 201};
get_rand_attr_group(10020203) -> {2, 202};
get_rand_attr_group(10030203) -> {2, 203};
get_rand_attr_group(10040203) -> {2, 204};
get_rand_attr_group(10050203) -> {2, 205};
get_rand_attr_group(10060203) -> {2, 206};
get_rand_attr_group(10070203) -> {2, 207};
get_rand_attr_group(10080203) -> {2, 208};
get_rand_attr_group(10090203) -> {2, 209};
get_rand_attr_group(10100203) -> {2, 210};
get_rand_attr_group(10010204) -> {2, 301};
get_rand_attr_group(10020204) -> {2, 302};
get_rand_attr_group(10030204) -> {2, 303};
get_rand_attr_group(10040204) -> {2, 304};
get_rand_attr_group(10050204) -> {2, 305};
get_rand_attr_group(10060204) -> {2, 306};
get_rand_attr_group(10070204) -> {2, 307};
get_rand_attr_group(10080204) -> {2, 308};
get_rand_attr_group(10090204) -> {2, 309};
get_rand_attr_group(10100204) -> {2, 310};
get_rand_attr_group(11010001) -> {0, 101};
get_rand_attr_group(11020001) -> {0, 102};
get_rand_attr_group(11030001) -> {0, 103};
get_rand_attr_group(11040001) -> {0, 104};
get_rand_attr_group(11050001) -> {0, 105};
get_rand_attr_group(11060001) -> {0, 106};
get_rand_attr_group(11070001) -> {0, 107};
get_rand_attr_group(11080001) -> {0, 108};
get_rand_attr_group(11090001) -> {0, 109};
get_rand_attr_group(11100001) -> {0, 110};
get_rand_attr_group(11010002) -> {0, 301};
get_rand_attr_group(11020002) -> {0, 302};
get_rand_attr_group(11030002) -> {0, 303};
get_rand_attr_group(11040002) -> {0, 304};
get_rand_attr_group(11050002) -> {0, 305};
get_rand_attr_group(11060002) -> {0, 306};
get_rand_attr_group(11070002) -> {0, 307};
get_rand_attr_group(11080002) -> {0, 308};
get_rand_attr_group(11090002) -> {0, 309};
get_rand_attr_group(11100002) -> {0, 310};
get_rand_attr_group(11010003) -> {0, 201};
get_rand_attr_group(11020003) -> {0, 202};
get_rand_attr_group(11030003) -> {0, 203};
get_rand_attr_group(11040003) -> {0, 204};
get_rand_attr_group(11050003) -> {0, 205};
get_rand_attr_group(11060003) -> {0, 206};
get_rand_attr_group(11070003) -> {0, 207};
get_rand_attr_group(11080003) -> {0, 208};
get_rand_attr_group(11090003) -> {0, 209};
get_rand_attr_group(11100003) -> {0, 210};
get_rand_attr_group(11010004) -> {0, 301};
get_rand_attr_group(11020004) -> {0, 302};
get_rand_attr_group(11030004) -> {0, 303};
get_rand_attr_group(11040004) -> {0, 304};
get_rand_attr_group(11050004) -> {0, 305};
get_rand_attr_group(11060004) -> {0, 306};
get_rand_attr_group(11070004) -> {0, 307};
get_rand_attr_group(11080004) -> {0, 308};
get_rand_attr_group(11090004) -> {0, 309};
get_rand_attr_group(11100004) -> {0, 310};
get_rand_attr_group(11010101) -> {1, 101};
get_rand_attr_group(11020101) -> {1, 102};
get_rand_attr_group(11030101) -> {1, 103};
get_rand_attr_group(11040101) -> {1, 104};
get_rand_attr_group(11050101) -> {1, 105};
get_rand_attr_group(11060101) -> {1, 106};
get_rand_attr_group(11070101) -> {1, 107};
get_rand_attr_group(11080101) -> {1, 108};
get_rand_attr_group(11090101) -> {1, 109};
get_rand_attr_group(11100101) -> {1, 110};
get_rand_attr_group(11010102) -> {1, 301};
get_rand_attr_group(11020102) -> {1, 302};
get_rand_attr_group(11030102) -> {1, 303};
get_rand_attr_group(11040102) -> {1, 304};
get_rand_attr_group(11050102) -> {1, 305};
get_rand_attr_group(11060102) -> {1, 306};
get_rand_attr_group(11070102) -> {1, 307};
get_rand_attr_group(11080102) -> {1, 308};
get_rand_attr_group(11090102) -> {1, 309};
get_rand_attr_group(11100102) -> {1, 310};
get_rand_attr_group(11010103) -> {1, 201};
get_rand_attr_group(11020103) -> {1, 202};
get_rand_attr_group(11030103) -> {1, 203};
get_rand_attr_group(11040103) -> {1, 204};
get_rand_attr_group(11050103) -> {1, 205};
get_rand_attr_group(11060103) -> {1, 206};
get_rand_attr_group(11070103) -> {1, 207};
get_rand_attr_group(11080103) -> {1, 208};
get_rand_attr_group(11090103) -> {1, 209};
get_rand_attr_group(11100103) -> {1, 210};
get_rand_attr_group(11010104) -> {1, 301};
get_rand_attr_group(11020104) -> {1, 302};
get_rand_attr_group(11030104) -> {1, 303};
get_rand_attr_group(11040104) -> {1, 304};
get_rand_attr_group(11050104) -> {1, 305};
get_rand_attr_group(11060104) -> {1, 306};
get_rand_attr_group(11070104) -> {1, 307};
get_rand_attr_group(11080104) -> {1, 308};
get_rand_attr_group(11090104) -> {1, 309};
get_rand_attr_group(11100104) -> {1, 310};
get_rand_attr_group(11010201) -> {2, 101};
get_rand_attr_group(11020201) -> {2, 102};
get_rand_attr_group(11030201) -> {2, 103};
get_rand_attr_group(11040201) -> {2, 104};
get_rand_attr_group(11050201) -> {2, 105};
get_rand_attr_group(11060201) -> {2, 106};
get_rand_attr_group(11070201) -> {2, 107};
get_rand_attr_group(11080201) -> {2, 108};
get_rand_attr_group(11090201) -> {2, 109};
get_rand_attr_group(11100201) -> {2, 110};
get_rand_attr_group(11010202) -> {2, 301};
get_rand_attr_group(11020202) -> {2, 302};
get_rand_attr_group(11030202) -> {2, 303};
get_rand_attr_group(11040202) -> {2, 304};
get_rand_attr_group(11050202) -> {2, 305};
get_rand_attr_group(11060202) -> {2, 306};
get_rand_attr_group(11070202) -> {2, 307};
get_rand_attr_group(11080202) -> {2, 308};
get_rand_attr_group(11090202) -> {2, 309};
get_rand_attr_group(11100202) -> {2, 310};
get_rand_attr_group(11010203) -> {2, 201};
get_rand_attr_group(11020203) -> {2, 202};
get_rand_attr_group(11030203) -> {2, 203};
get_rand_attr_group(11040203) -> {2, 204};
get_rand_attr_group(11050203) -> {2, 205};
get_rand_attr_group(11060203) -> {2, 206};
get_rand_attr_group(11070203) -> {2, 207};
get_rand_attr_group(11080203) -> {2, 208};
get_rand_attr_group(11090203) -> {2, 209};
get_rand_attr_group(11100203) -> {2, 210};
get_rand_attr_group(11010204) -> {2, 301};
get_rand_attr_group(11020204) -> {2, 302};
get_rand_attr_group(11030204) -> {2, 303};
get_rand_attr_group(11040204) -> {2, 304};
get_rand_attr_group(11050204) -> {2, 305};
get_rand_attr_group(11060204) -> {2, 306};
get_rand_attr_group(11070204) -> {2, 307};
get_rand_attr_group(11080204) -> {2, 308};
get_rand_attr_group(11090204) -> {2, 309};
get_rand_attr_group(11100204) -> {2, 310};
get_rand_attr_group(12010001) -> {0, 101};
get_rand_attr_group(12020001) -> {0, 102};
get_rand_attr_group(12030001) -> {0, 103};
get_rand_attr_group(12040001) -> {0, 104};
get_rand_attr_group(12050001) -> {0, 105};
get_rand_attr_group(12060001) -> {0, 106};
get_rand_attr_group(12070001) -> {0, 107};
get_rand_attr_group(12080001) -> {0, 108};
get_rand_attr_group(12090001) -> {0, 109};
get_rand_attr_group(12100001) -> {0, 110};
get_rand_attr_group(12010002) -> {0, 301};
get_rand_attr_group(12020002) -> {0, 302};
get_rand_attr_group(12030002) -> {0, 303};
get_rand_attr_group(12040002) -> {0, 304};
get_rand_attr_group(12050002) -> {0, 305};
get_rand_attr_group(12060002) -> {0, 306};
get_rand_attr_group(12070002) -> {0, 307};
get_rand_attr_group(12080002) -> {0, 308};
get_rand_attr_group(12090002) -> {0, 309};
get_rand_attr_group(12100002) -> {0, 310};
get_rand_attr_group(12010003) -> {0, 201};
get_rand_attr_group(12020003) -> {0, 202};
get_rand_attr_group(12030003) -> {0, 203};
get_rand_attr_group(12040003) -> {0, 204};
get_rand_attr_group(12050003) -> {0, 205};
get_rand_attr_group(12060003) -> {0, 206};
get_rand_attr_group(12070003) -> {0, 207};
get_rand_attr_group(12080003) -> {0, 208};
get_rand_attr_group(12090003) -> {0, 209};
get_rand_attr_group(12100003) -> {0, 210};
get_rand_attr_group(12010004) -> {0, 301};
get_rand_attr_group(12020004) -> {0, 302};
get_rand_attr_group(12030004) -> {0, 303};
get_rand_attr_group(12040004) -> {0, 304};
get_rand_attr_group(12050004) -> {0, 305};
get_rand_attr_group(12060004) -> {0, 306};
get_rand_attr_group(12070004) -> {0, 307};
get_rand_attr_group(12080004) -> {0, 308};
get_rand_attr_group(12090004) -> {0, 309};
get_rand_attr_group(12100004) -> {0, 310};
get_rand_attr_group(12010101) -> {1, 101};
get_rand_attr_group(12020101) -> {1, 102};
get_rand_attr_group(12030101) -> {1, 103};
get_rand_attr_group(12040101) -> {1, 104};
get_rand_attr_group(12050101) -> {1, 105};
get_rand_attr_group(12060101) -> {1, 106};
get_rand_attr_group(12070101) -> {1, 107};
get_rand_attr_group(12080101) -> {1, 108};
get_rand_attr_group(12090101) -> {1, 109};
get_rand_attr_group(12100101) -> {1, 110};
get_rand_attr_group(12010102) -> {1, 301};
get_rand_attr_group(12020102) -> {1, 302};
get_rand_attr_group(12030102) -> {1, 303};
get_rand_attr_group(12040102) -> {1, 304};
get_rand_attr_group(12050102) -> {1, 305};
get_rand_attr_group(12060102) -> {1, 306};
get_rand_attr_group(12070102) -> {1, 307};
get_rand_attr_group(12080102) -> {1, 308};
get_rand_attr_group(12090102) -> {1, 309};
get_rand_attr_group(12100102) -> {1, 310};
get_rand_attr_group(12010103) -> {1, 201};
get_rand_attr_group(12020103) -> {1, 202};
get_rand_attr_group(12030103) -> {1, 203};
get_rand_attr_group(12040103) -> {1, 204};
get_rand_attr_group(12050103) -> {1, 205};
get_rand_attr_group(12060103) -> {1, 206};
get_rand_attr_group(12070103) -> {1, 207};
get_rand_attr_group(12080103) -> {1, 208};
get_rand_attr_group(12090103) -> {1, 209};
get_rand_attr_group(12100103) -> {1, 210};
get_rand_attr_group(12010104) -> {1, 301};
get_rand_attr_group(12020104) -> {1, 302};
get_rand_attr_group(12030104) -> {1, 303};
get_rand_attr_group(12040104) -> {1, 304};
get_rand_attr_group(12050104) -> {1, 305};
get_rand_attr_group(12060104) -> {1, 306};
get_rand_attr_group(12070104) -> {1, 307};
get_rand_attr_group(12080104) -> {1, 308};
get_rand_attr_group(12090104) -> {1, 309};
get_rand_attr_group(12100104) -> {1, 310};
get_rand_attr_group(12010201) -> {2, 101};
get_rand_attr_group(12020201) -> {2, 102};
get_rand_attr_group(12030201) -> {2, 103};
get_rand_attr_group(12040201) -> {2, 104};
get_rand_attr_group(12050201) -> {2, 105};
get_rand_attr_group(12060201) -> {2, 106};
get_rand_attr_group(12070201) -> {2, 107};
get_rand_attr_group(12080201) -> {2, 108};
get_rand_attr_group(12090201) -> {2, 109};
get_rand_attr_group(12100201) -> {2, 110};
get_rand_attr_group(12010202) -> {2, 301};
get_rand_attr_group(12020202) -> {2, 302};
get_rand_attr_group(12030202) -> {2, 303};
get_rand_attr_group(12040202) -> {2, 304};
get_rand_attr_group(12050202) -> {2, 305};
get_rand_attr_group(12060202) -> {2, 306};
get_rand_attr_group(12070202) -> {2, 307};
get_rand_attr_group(12080202) -> {2, 308};
get_rand_attr_group(12090202) -> {2, 309};
get_rand_attr_group(12100202) -> {2, 310};
get_rand_attr_group(12010203) -> {2, 201};
get_rand_attr_group(12020203) -> {2, 202};
get_rand_attr_group(12030203) -> {2, 203};
get_rand_attr_group(12040203) -> {2, 204};
get_rand_attr_group(12050203) -> {2, 205};
get_rand_attr_group(12060203) -> {2, 206};
get_rand_attr_group(12070203) -> {2, 207};
get_rand_attr_group(12080203) -> {2, 208};
get_rand_attr_group(12090203) -> {2, 209};
get_rand_attr_group(12100203) -> {2, 210};
get_rand_attr_group(12010204) -> {2, 301};
get_rand_attr_group(12020204) -> {2, 302};
get_rand_attr_group(12030204) -> {2, 303};
get_rand_attr_group(12040204) -> {2, 304};
get_rand_attr_group(12050204) -> {2, 305};
get_rand_attr_group(12060204) -> {2, 306};
get_rand_attr_group(12070204) -> {2, 307};
get_rand_attr_group(12080204) -> {2, 308};
get_rand_attr_group(12090204) -> {2, 309};
get_rand_attr_group(12100204) -> {2, 310};
get_rand_attr_group(13010001) -> {0, 101};
get_rand_attr_group(13020001) -> {0, 102};
get_rand_attr_group(13030001) -> {0, 103};
get_rand_attr_group(13040001) -> {0, 104};
get_rand_attr_group(13050001) -> {0, 105};
get_rand_attr_group(13060001) -> {0, 106};
get_rand_attr_group(13070001) -> {0, 107};
get_rand_attr_group(13080001) -> {0, 108};
get_rand_attr_group(13090001) -> {0, 109};
get_rand_attr_group(13100001) -> {0, 110};
get_rand_attr_group(13010002) -> {0, 301};
get_rand_attr_group(13020002) -> {0, 302};
get_rand_attr_group(13030002) -> {0, 303};
get_rand_attr_group(13040002) -> {0, 304};
get_rand_attr_group(13050002) -> {0, 305};
get_rand_attr_group(13060002) -> {0, 306};
get_rand_attr_group(13070002) -> {0, 307};
get_rand_attr_group(13080002) -> {0, 308};
get_rand_attr_group(13090002) -> {0, 309};
get_rand_attr_group(13100002) -> {0, 310};
get_rand_attr_group(13010003) -> {0, 201};
get_rand_attr_group(13020003) -> {0, 202};
get_rand_attr_group(13030003) -> {0, 203};
get_rand_attr_group(13040003) -> {0, 204};
get_rand_attr_group(13050003) -> {0, 205};
get_rand_attr_group(13060003) -> {0, 206};
get_rand_attr_group(13070003) -> {0, 207};
get_rand_attr_group(13080003) -> {0, 208};
get_rand_attr_group(13090003) -> {0, 209};
get_rand_attr_group(13100003) -> {0, 210};
get_rand_attr_group(13010004) -> {0, 301};
get_rand_attr_group(13020004) -> {0, 302};
get_rand_attr_group(13030004) -> {0, 303};
get_rand_attr_group(13040004) -> {0, 304};
get_rand_attr_group(13050004) -> {0, 305};
get_rand_attr_group(13060004) -> {0, 306};
get_rand_attr_group(13070004) -> {0, 307};
get_rand_attr_group(13080004) -> {0, 308};
get_rand_attr_group(13090004) -> {0, 309};
get_rand_attr_group(13100004) -> {0, 310};
get_rand_attr_group(13010101) -> {1, 101};
get_rand_attr_group(13020101) -> {1, 102};
get_rand_attr_group(13030101) -> {1, 103};
get_rand_attr_group(13040101) -> {1, 104};
get_rand_attr_group(13050101) -> {1, 105};
get_rand_attr_group(13060101) -> {1, 106};
get_rand_attr_group(13070101) -> {1, 107};
get_rand_attr_group(13080101) -> {1, 108};
get_rand_attr_group(13090101) -> {1, 109};
get_rand_attr_group(13100101) -> {1, 110};
get_rand_attr_group(13010102) -> {1, 301};
get_rand_attr_group(13020102) -> {1, 302};
get_rand_attr_group(13030102) -> {1, 303};
get_rand_attr_group(13040102) -> {1, 304};
get_rand_attr_group(13050102) -> {1, 305};
get_rand_attr_group(13060102) -> {1, 306};
get_rand_attr_group(13070102) -> {1, 307};
get_rand_attr_group(13080102) -> {1, 308};
get_rand_attr_group(13090102) -> {1, 309};
get_rand_attr_group(13100102) -> {1, 310};
get_rand_attr_group(13010103) -> {1, 201};
get_rand_attr_group(13020103) -> {1, 202};
get_rand_attr_group(13030103) -> {1, 203};
get_rand_attr_group(13040103) -> {1, 204};
get_rand_attr_group(13050103) -> {1, 205};
get_rand_attr_group(13060103) -> {1, 206};
get_rand_attr_group(13070103) -> {1, 207};
get_rand_attr_group(13080103) -> {1, 208};
get_rand_attr_group(13090103) -> {1, 209};
get_rand_attr_group(13100103) -> {1, 210};
get_rand_attr_group(13010104) -> {1, 301};
get_rand_attr_group(13020104) -> {1, 302};
get_rand_attr_group(13030104) -> {1, 303};
get_rand_attr_group(13040104) -> {1, 304};
get_rand_attr_group(13050104) -> {1, 305};
get_rand_attr_group(13060104) -> {1, 306};
get_rand_attr_group(13070104) -> {1, 307};
get_rand_attr_group(13080104) -> {1, 308};
get_rand_attr_group(13090104) -> {1, 309};
get_rand_attr_group(13100104) -> {1, 310};
get_rand_attr_group(13010201) -> {2, 101};
get_rand_attr_group(13020201) -> {2, 102};
get_rand_attr_group(13030201) -> {2, 103};
get_rand_attr_group(13040201) -> {2, 104};
get_rand_attr_group(13050201) -> {2, 105};
get_rand_attr_group(13060201) -> {2, 106};
get_rand_attr_group(13070201) -> {2, 107};
get_rand_attr_group(13080201) -> {2, 108};
get_rand_attr_group(13090201) -> {2, 109};
get_rand_attr_group(13100201) -> {2, 110};
get_rand_attr_group(13010202) -> {2, 301};
get_rand_attr_group(13020202) -> {2, 302};
get_rand_attr_group(13030202) -> {2, 303};
get_rand_attr_group(13040202) -> {2, 304};
get_rand_attr_group(13050202) -> {2, 305};
get_rand_attr_group(13060202) -> {2, 306};
get_rand_attr_group(13070202) -> {2, 307};
get_rand_attr_group(13080202) -> {2, 308};
get_rand_attr_group(13090202) -> {2, 309};
get_rand_attr_group(13100202) -> {2, 310};
get_rand_attr_group(13010203) -> {2, 201};
get_rand_attr_group(13020203) -> {2, 202};
get_rand_attr_group(13030203) -> {2, 203};
get_rand_attr_group(13040203) -> {2, 204};
get_rand_attr_group(13050203) -> {2, 205};
get_rand_attr_group(13060203) -> {2, 206};
get_rand_attr_group(13070203) -> {2, 207};
get_rand_attr_group(13080203) -> {2, 208};
get_rand_attr_group(13090203) -> {2, 209};
get_rand_attr_group(13100203) -> {2, 210};
get_rand_attr_group(13010204) -> {2, 301};
get_rand_attr_group(13020204) -> {2, 302};
get_rand_attr_group(13030204) -> {2, 303};
get_rand_attr_group(13040204) -> {2, 304};
get_rand_attr_group(13050204) -> {2, 305};
get_rand_attr_group(13060204) -> {2, 306};
get_rand_attr_group(13070204) -> {2, 307};
get_rand_attr_group(13080204) -> {2, 308};
get_rand_attr_group(13090204) -> {2, 309};
get_rand_attr_group(13100204) -> {2, 310};
get_rand_attr_group(14010001) -> {0, 101};
get_rand_attr_group(14020001) -> {0, 102};
get_rand_attr_group(14030001) -> {0, 103};
get_rand_attr_group(14040001) -> {0, 104};
get_rand_attr_group(14050001) -> {0, 105};
get_rand_attr_group(14060001) -> {0, 106};
get_rand_attr_group(14070001) -> {0, 107};
get_rand_attr_group(14080001) -> {0, 108};
get_rand_attr_group(14090001) -> {0, 109};
get_rand_attr_group(14100001) -> {0, 110};
get_rand_attr_group(14010002) -> {0, 301};
get_rand_attr_group(14020002) -> {0, 302};
get_rand_attr_group(14030002) -> {0, 303};
get_rand_attr_group(14040002) -> {0, 304};
get_rand_attr_group(14050002) -> {0, 305};
get_rand_attr_group(14060002) -> {0, 306};
get_rand_attr_group(14070002) -> {0, 307};
get_rand_attr_group(14080002) -> {0, 308};
get_rand_attr_group(14090002) -> {0, 309};
get_rand_attr_group(14100002) -> {0, 310};
get_rand_attr_group(14010003) -> {0, 201};
get_rand_attr_group(14020003) -> {0, 202};
get_rand_attr_group(14030003) -> {0, 203};
get_rand_attr_group(14040003) -> {0, 204};
get_rand_attr_group(14050003) -> {0, 205};
get_rand_attr_group(14060003) -> {0, 206};
get_rand_attr_group(14070003) -> {0, 207};
get_rand_attr_group(14080003) -> {0, 208};
get_rand_attr_group(14090003) -> {0, 209};
get_rand_attr_group(14100003) -> {0, 210};
get_rand_attr_group(14010004) -> {0, 301};
get_rand_attr_group(14020004) -> {0, 302};
get_rand_attr_group(14030004) -> {0, 303};
get_rand_attr_group(14040004) -> {0, 304};
get_rand_attr_group(14050004) -> {0, 305};
get_rand_attr_group(14060004) -> {0, 306};
get_rand_attr_group(14070004) -> {0, 307};
get_rand_attr_group(14080004) -> {0, 308};
get_rand_attr_group(14090004) -> {0, 309};
get_rand_attr_group(14100004) -> {0, 310};
get_rand_attr_group(14010101) -> {1, 101};
get_rand_attr_group(14020101) -> {1, 102};
get_rand_attr_group(14030101) -> {1, 103};
get_rand_attr_group(14040101) -> {1, 104};
get_rand_attr_group(14050101) -> {1, 105};
get_rand_attr_group(14060101) -> {1, 106};
get_rand_attr_group(14070101) -> {1, 107};
get_rand_attr_group(14080101) -> {1, 108};
get_rand_attr_group(14090101) -> {1, 109};
get_rand_attr_group(14100101) -> {1, 110};
get_rand_attr_group(14010102) -> {1, 301};
get_rand_attr_group(14020102) -> {1, 302};
get_rand_attr_group(14030102) -> {1, 303};
get_rand_attr_group(14040102) -> {1, 304};
get_rand_attr_group(14050102) -> {1, 305};
get_rand_attr_group(14060102) -> {1, 306};
get_rand_attr_group(14070102) -> {1, 307};
get_rand_attr_group(14080102) -> {1, 308};
get_rand_attr_group(14090102) -> {1, 309};
get_rand_attr_group(14100102) -> {1, 310};
get_rand_attr_group(14010103) -> {1, 201};
get_rand_attr_group(14020103) -> {1, 202};
get_rand_attr_group(14030103) -> {1, 203};
get_rand_attr_group(14040103) -> {1, 204};
get_rand_attr_group(14050103) -> {1, 205};
get_rand_attr_group(14060103) -> {1, 206};
get_rand_attr_group(14070103) -> {1, 207};
get_rand_attr_group(14080103) -> {1, 208};
get_rand_attr_group(14090103) -> {1, 209};
get_rand_attr_group(14100103) -> {1, 210};
get_rand_attr_group(14010104) -> {1, 301};
get_rand_attr_group(14020104) -> {1, 302};
get_rand_attr_group(14030104) -> {1, 303};
get_rand_attr_group(14040104) -> {1, 304};
get_rand_attr_group(14050104) -> {1, 305};
get_rand_attr_group(14060104) -> {1, 306};
get_rand_attr_group(14070104) -> {1, 307};
get_rand_attr_group(14080104) -> {1, 308};
get_rand_attr_group(14090104) -> {1, 309};
get_rand_attr_group(14100104) -> {1, 310};
get_rand_attr_group(14010201) -> {2, 101};
get_rand_attr_group(14020201) -> {2, 102};
get_rand_attr_group(14030201) -> {2, 103};
get_rand_attr_group(14040201) -> {2, 104};
get_rand_attr_group(14050201) -> {2, 105};
get_rand_attr_group(14060201) -> {2, 106};
get_rand_attr_group(14070201) -> {2, 107};
get_rand_attr_group(14080201) -> {2, 108};
get_rand_attr_group(14090201) -> {2, 109};
get_rand_attr_group(14100201) -> {2, 110};
get_rand_attr_group(14010202) -> {2, 301};
get_rand_attr_group(14020202) -> {2, 302};
get_rand_attr_group(14030202) -> {2, 303};
get_rand_attr_group(14040202) -> {2, 304};
get_rand_attr_group(14050202) -> {2, 305};
get_rand_attr_group(14060202) -> {2, 306};
get_rand_attr_group(14070202) -> {2, 307};
get_rand_attr_group(14080202) -> {2, 308};
get_rand_attr_group(14090202) -> {2, 309};
get_rand_attr_group(14100202) -> {2, 310};
get_rand_attr_group(14010203) -> {2, 201};
get_rand_attr_group(14020203) -> {2, 202};
get_rand_attr_group(14030203) -> {2, 203};
get_rand_attr_group(14040203) -> {2, 204};
get_rand_attr_group(14050203) -> {2, 205};
get_rand_attr_group(14060203) -> {2, 206};
get_rand_attr_group(14070203) -> {2, 207};
get_rand_attr_group(14080203) -> {2, 208};
get_rand_attr_group(14090203) -> {2, 209};
get_rand_attr_group(14100203) -> {2, 210};
get_rand_attr_group(14010204) -> {2, 301};
get_rand_attr_group(14020204) -> {2, 302};
get_rand_attr_group(14030204) -> {2, 303};
get_rand_attr_group(14040204) -> {2, 304};
get_rand_attr_group(14050204) -> {2, 305};
get_rand_attr_group(14060204) -> {2, 306};
get_rand_attr_group(14070204) -> {2, 307};
get_rand_attr_group(14080204) -> {2, 308};
get_rand_attr_group(14090204) -> {2, 309};
get_rand_attr_group(14100204) -> {2, 310};
get_rand_attr_group(_)->{0, 0}.

attr_rand_list(310) ->   [	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 0
		,time_max = 4
		,val_range = {749,868}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 5
		,time_max = 8
		,val_range = {808,928}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 9
		,time_max = 12
		,val_range = {868,988}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 13
		,time_max = 16
		,val_range = {928,1048}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 17
		,time_max = 20
		,val_range = {988,1108}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 21
		,time_max = 24
		,val_range = {1033,1153}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 25
		,time_max = 28
		,val_range = {1078,1198}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 29
		,time_max = 32
		,val_range = {1123,1243}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 33
		,time_max = 36
		,val_range = {1168,1288}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {1228,1348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 41
		,time_max = 44
		,val_range = {1288,1408}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 45
		,time_max = 48
		,val_range = {1348,1468}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 49
		,time_max = 52
		,val_range = {1408,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 53
		,time_max = 59
		,val_range = {1453,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = atk
		,time_min = 60
		,time_max = 9999
		,val_range = {1498,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 0
		,time_max = 4
		,val_range = {9108,10565}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 5
		,time_max = 8
		,val_range = {9837,11294}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 9
		,time_max = 12
		,val_range = {10565,12023}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 13
		,time_max = 16
		,val_range = {11294,12751}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 17
		,time_max = 20
		,val_range = {12023,13480}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 21
		,time_max = 24
		,val_range = {12569,14027}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 25
		,time_max = 28
		,val_range = {13116,14573}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 29
		,time_max = 32
		,val_range = {13662,15120}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 33
		,time_max = 36
		,val_range = {14209,15666}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {14937,16395}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 41
		,time_max = 44
		,val_range = {15666,17123}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 45
		,time_max = 48
		,val_range = {16395,17852}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 49
		,time_max = 52
		,val_range = {17123,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 53
		,time_max = 59
		,val_range = {17670,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max
		,time_min = 60
		,time_max = 9999
		,val_range = {18217,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 0
		,time_max = 4
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 5
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 9
		,time_max = 12
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 13
		,time_max = 16
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 17
		,time_max = 20
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 21
		,time_max = 24
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 25
		,time_max = 28
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 29
		,time_max = 32
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 33
		,time_max = 36
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 41
		,time_max = 44
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 45
		,time_max = 48
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 49
		,time_max = 52
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 53
		,time_max = 59
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = speed
		,time_min = 60
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 0
		,time_max = 4
		,val_range = {60,69}
		,first_pro = 1000
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 5
		,time_max = 8
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 9
		,time_max = 12
		,val_range = {69,79}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 13
		,time_max = 16
		,val_range = {74,84}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 17
		,time_max = 20
		,val_range = {79,88}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 21
		,time_max = 24
		,val_range = {82,92}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 25
		,time_max = 28
		,val_range = {86,96}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 29
		,time_max = 32
		,val_range = {90,99}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 33
		,time_max = 36
		,val_range = {93,103}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 37
		,time_max = 40
		,val_range = {98,108}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 41
		,time_max = 44
		,val_range = {103,112}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 45
		,time_max = 48
		,val_range = {108,117}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 49
		,time_max = 52
		,val_range = {112,120}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 53
		,time_max = 59
		,val_range = {116,120}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = def_per
		,time_min = 60
		,time_max = 9999
		,val_range = {120,120}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 0
		,time_max = 4
		,val_range = {60,69}
		,first_pro = 1000
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 5
		,time_max = 8
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 9
		,time_max = 12
		,val_range = {69,79}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 13
		,time_max = 16
		,val_range = {74,84}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 17
		,time_max = 20
		,val_range = {79,88}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 21
		,time_max = 24
		,val_range = {82,92}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 25
		,time_max = 28
		,val_range = {86,96}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 29
		,time_max = 32
		,val_range = {90,99}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 33
		,time_max = 36
		,val_range = {93,103}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 37
		,time_max = 40
		,val_range = {98,108}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 41
		,time_max = 44
		,val_range = {103,112}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 45
		,time_max = 48
		,val_range = {108,117}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 49
		,time_max = 52
		,val_range = {112,120}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 53
		,time_max = 59
		,val_range = {116,120}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = hp_max_per
		,time_min = 60
		,time_max = 9999
		,val_range = {120,120}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 0
		,time_max = 4
		,val_range = {60,69}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 5
		,time_max = 8
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 9
		,time_max = 12
		,val_range = {69,79}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 13
		,time_max = 16
		,val_range = {74,84}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 17
		,time_max = 20
		,val_range = {79,88}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 21
		,time_max = 24
		,val_range = {82,92}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 25
		,time_max = 28
		,val_range = {86,96}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 29
		,time_max = 32
		,val_range = {90,99}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 33
		,time_max = 36
		,val_range = {93,103}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 37
		,time_max = 40
		,val_range = {98,108}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 41
		,time_max = 44
		,val_range = {103,112}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 45
		,time_max = 48
		,val_range = {108,117}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 49
		,time_max = 52
		,val_range = {112,120}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 53
		,time_max = 59
		,val_range = {116,120}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = tenacity
		,time_min = 60
		,time_max = 9999
		,val_range = {120,120}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_rate
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = dodge_magic
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_p
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 310
		,attr = res_s
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(309) ->   [	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {624,723}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 4
		,time_max = 7
		,val_range = {673,773}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 8
		,time_max = 11
		,val_range = {723,823}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 12
		,time_max = 14
		,val_range = {773,873}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 15
		,time_max = 18
		,val_range = {823,923}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 19
		,time_max = 22
		,val_range = {861,960}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 23
		,time_max = 25
		,val_range = {898,998}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 26
		,time_max = 29
		,val_range = {936,1035}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 30
		,time_max = 33
		,val_range = {973,1073}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {1023,1123}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {1073,1173}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 41
		,time_max = 44
		,val_range = {1123,1223}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 45
		,time_max = 47
		,val_range = {1173,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 48
		,time_max = 54
		,val_range = {1210,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = atk
		,time_min = 55
		,time_max = 9999
		,val_range = {1248,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {7590,8804}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 4
		,time_max = 7
		,val_range = {8197,9411}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 8
		,time_max = 11
		,val_range = {8804,10018}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 12
		,time_max = 14
		,val_range = {9411,10626}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 15
		,time_max = 18
		,val_range = {10018,11233}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 19
		,time_max = 22
		,val_range = {10474,11688}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 23
		,time_max = 25
		,val_range = {10929,12144}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 26
		,time_max = 29
		,val_range = {11385,12599}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 30
		,time_max = 33
		,val_range = {11840,13054}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {12447,13662}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {13054,14269}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 41
		,time_max = 44
		,val_range = {13662,14876}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 45
		,time_max = 47
		,val_range = {14269,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 48
		,time_max = 54
		,val_range = {14724,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max
		,time_min = 55
		,time_max = 9999
		,val_range = {15180,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 4
		,time_max = 7
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 8
		,time_max = 11
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 12
		,time_max = 14
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 15
		,time_max = 18
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 19
		,time_max = 22
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 23
		,time_max = 25
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 26
		,time_max = 29
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 30
		,time_max = 33
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 41
		,time_max = 44
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 45
		,time_max = 47
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 48
		,time_max = 54
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = speed
		,time_min = 55
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 0
		,time_max = 3
		,val_range = {50,58}
		,first_pro = 1000
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 4
		,time_max = 7
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 8
		,time_max = 11
		,val_range = {58,66}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 12
		,time_max = 14
		,val_range = {62,70}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 15
		,time_max = 18
		,val_range = {66,74}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 19
		,time_max = 22
		,val_range = {69,77}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 23
		,time_max = 25
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 26
		,time_max = 29
		,val_range = {75,83}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 30
		,time_max = 33
		,val_range = {78,86}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 34
		,time_max = 36
		,val_range = {82,90}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 37
		,time_max = 40
		,val_range = {86,94}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 41
		,time_max = 44
		,val_range = {90,98}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 45
		,time_max = 47
		,val_range = {94,100}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 48
		,time_max = 54
		,val_range = {97,100}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = def_per
		,time_min = 55
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 0
		,time_max = 3
		,val_range = {50,58}
		,first_pro = 1000
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 4
		,time_max = 7
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 8
		,time_max = 11
		,val_range = {58,66}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 12
		,time_max = 14
		,val_range = {62,70}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 15
		,time_max = 18
		,val_range = {66,74}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 19
		,time_max = 22
		,val_range = {69,77}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 23
		,time_max = 25
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 26
		,time_max = 29
		,val_range = {75,83}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 30
		,time_max = 33
		,val_range = {78,86}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 34
		,time_max = 36
		,val_range = {82,90}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 37
		,time_max = 40
		,val_range = {86,94}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 41
		,time_max = 44
		,val_range = {90,98}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 45
		,time_max = 47
		,val_range = {94,100}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 48
		,time_max = 54
		,val_range = {97,100}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = hp_max_per
		,time_min = 55
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 0
		,time_max = 3
		,val_range = {50,58}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 4
		,time_max = 7
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 8
		,time_max = 11
		,val_range = {58,66}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 12
		,time_max = 14
		,val_range = {62,70}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 15
		,time_max = 18
		,val_range = {66,74}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 19
		,time_max = 22
		,val_range = {69,77}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 23
		,time_max = 25
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 26
		,time_max = 29
		,val_range = {75,83}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 30
		,time_max = 33
		,val_range = {78,86}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 34
		,time_max = 36
		,val_range = {82,90}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 37
		,time_max = 40
		,val_range = {86,94}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 41
		,time_max = 44
		,val_range = {90,98}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 45
		,time_max = 47
		,val_range = {94,100}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 48
		,time_max = 54
		,val_range = {97,100}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = tenacity
		,time_min = 55
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_rate
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = dodge_magic
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_p
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 309
		,attr = res_s
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(308) ->   [	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {520,603}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 4
		,time_max = 6
		,val_range = {561,644}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 7
		,time_max = 10
		,val_range = {603,686}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 11
		,time_max = 13
		,val_range = {644,728}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 14
		,time_max = 16
		,val_range = {686,769}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 17
		,time_max = 20
		,val_range = {717,800}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 21
		,time_max = 23
		,val_range = {748,832}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 24
		,time_max = 26
		,val_range = {780,863}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 27
		,time_max = 30
		,val_range = {811,894}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 31
		,time_max = 33
		,val_range = {852,936}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {894,977}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {936,1019}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 41
		,time_max = 43
		,val_range = {977,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 44
		,time_max = 49
		,val_range = {1008,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = atk
		,time_min = 50
		,time_max = 9999
		,val_range = {1040,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {6325,7337}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 4
		,time_max = 6
		,val_range = {6831,7843}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 7
		,time_max = 10
		,val_range = {7337,8349}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 11
		,time_max = 13
		,val_range = {7843,8855}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 14
		,time_max = 16
		,val_range = {8349,9361}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 17
		,time_max = 20
		,val_range = {8728,9740}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 21
		,time_max = 23
		,val_range = {9108,10120}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 24
		,time_max = 26
		,val_range = {9487,10499}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 27
		,time_max = 30
		,val_range = {9867,10879}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 31
		,time_max = 33
		,val_range = {10373,11385}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {10879,11891}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {11385,12397}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 41
		,time_max = 43
		,val_range = {11891,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 44
		,time_max = 49
		,val_range = {12270,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max
		,time_min = 50
		,time_max = 9999
		,val_range = {12650,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 4
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 7
		,time_max = 10
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 11
		,time_max = 13
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 14
		,time_max = 16
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 17
		,time_max = 20
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 21
		,time_max = 23
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 24
		,time_max = 26
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 27
		,time_max = 30
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 31
		,time_max = 33
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 41
		,time_max = 43
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 44
		,time_max = 49
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = speed
		,time_min = 50
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 0
		,time_max = 3
		,val_range = {45,52}
		,first_pro = 1000
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 4
		,time_max = 6
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 7
		,time_max = 10
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 11
		,time_max = 13
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 14
		,time_max = 16
		,val_range = {59,66}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 17
		,time_max = 20
		,val_range = {62,69}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 21
		,time_max = 23
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 24
		,time_max = 26
		,val_range = {67,74}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 27
		,time_max = 30
		,val_range = {70,77}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 31
		,time_max = 33
		,val_range = {73,81}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 34
		,time_max = 36
		,val_range = {77,84}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 37
		,time_max = 40
		,val_range = {81,88}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 41
		,time_max = 43
		,val_range = {84,90}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 44
		,time_max = 49
		,val_range = {87,90}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = def_per
		,time_min = 50
		,time_max = 9999
		,val_range = {90,90}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 0
		,time_max = 3
		,val_range = {45,52}
		,first_pro = 1000
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 4
		,time_max = 6
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 7
		,time_max = 10
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 11
		,time_max = 13
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 14
		,time_max = 16
		,val_range = {59,66}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 17
		,time_max = 20
		,val_range = {62,69}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 21
		,time_max = 23
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 24
		,time_max = 26
		,val_range = {67,74}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 27
		,time_max = 30
		,val_range = {70,77}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 31
		,time_max = 33
		,val_range = {73,81}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 34
		,time_max = 36
		,val_range = {77,84}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 37
		,time_max = 40
		,val_range = {81,88}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 41
		,time_max = 43
		,val_range = {84,90}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 44
		,time_max = 49
		,val_range = {87,90}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = hp_max_per
		,time_min = 50
		,time_max = 9999
		,val_range = {90,90}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 0
		,time_max = 3
		,val_range = {45,52}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 4
		,time_max = 6
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 7
		,time_max = 10
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 11
		,time_max = 13
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 14
		,time_max = 16
		,val_range = {59,66}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 17
		,time_max = 20
		,val_range = {62,69}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 21
		,time_max = 23
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 24
		,time_max = 26
		,val_range = {67,74}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 27
		,time_max = 30
		,val_range = {70,77}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 31
		,time_max = 33
		,val_range = {73,81}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 34
		,time_max = 36
		,val_range = {77,84}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 37
		,time_max = 40
		,val_range = {81,88}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 41
		,time_max = 43
		,val_range = {84,90}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 44
		,time_max = 49
		,val_range = {87,90}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = tenacity
		,time_min = 50
		,time_max = 9999
		,val_range = {90,90}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_rate
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = dodge_magic
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_p
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 308
		,attr = res_s
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(307) ->   [	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {433,502}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 4
		,time_max = 6
		,val_range = {467,536}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 7
		,time_max = 9
		,val_range = {502,571}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 10
		,time_max = 12
		,val_range = {536,606}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 13
		,time_max = 15
		,val_range = {571,640}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 16
		,time_max = 18
		,val_range = {597,666}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {623,692}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {649,718}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 25
		,time_max = 27
		,val_range = {675,744}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 28
		,time_max = 30
		,val_range = {710,779}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 31
		,time_max = 33
		,val_range = {744,814}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {779,848}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 37
		,time_max = 39
		,val_range = {814,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 40
		,time_max = 44
		,val_range = {840,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = atk
		,time_min = 45
		,time_max = 9999
		,val_range = {866,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {5271,6114}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 4
		,time_max = 6
		,val_range = {5692,6536}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 7
		,time_max = 9
		,val_range = {6114,6957}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 10
		,time_max = 12
		,val_range = {6536,7379}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 13
		,time_max = 15
		,val_range = {6957,7801}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 16
		,time_max = 18
		,val_range = {7273,8117}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {7590,8433}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {7906,8749}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 25
		,time_max = 27
		,val_range = {8222,9066}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 28
		,time_max = 30
		,val_range = {8644,9487}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 31
		,time_max = 33
		,val_range = {9066,9909}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {9487,10331}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 37
		,time_max = 39
		,val_range = {9909,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 40
		,time_max = 44
		,val_range = {10225,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max
		,time_min = 45
		,time_max = 9999
		,val_range = {10542,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 4
		,time_max = 6
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 7
		,time_max = 9
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 10
		,time_max = 12
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 13
		,time_max = 15
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 16
		,time_max = 18
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 25
		,time_max = 27
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 28
		,time_max = 30
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 31
		,time_max = 33
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 37
		,time_max = 39
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 40
		,time_max = 44
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = speed
		,time_min = 45
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 0
		,time_max = 3
		,val_range = {40,46}
		,first_pro = 1000
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 4
		,time_max = 6
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 7
		,time_max = 9
		,val_range = {46,52}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 10
		,time_max = 12
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 13
		,time_max = 15
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 16
		,time_max = 18
		,val_range = {55,61}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 19
		,time_max = 21
		,val_range = {57,64}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 22
		,time_max = 24
		,val_range = {60,66}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 25
		,time_max = 27
		,val_range = {62,68}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 28
		,time_max = 30
		,val_range = {65,72}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 31
		,time_max = 33
		,val_range = {68,75}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 34
		,time_max = 36
		,val_range = {72,78}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 37
		,time_max = 39
		,val_range = {75,80}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 40
		,time_max = 44
		,val_range = {77,80}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = def_per
		,time_min = 45
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 0
		,time_max = 3
		,val_range = {40,46}
		,first_pro = 1000
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 4
		,time_max = 6
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 7
		,time_max = 9
		,val_range = {46,52}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 10
		,time_max = 12
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 13
		,time_max = 15
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 16
		,time_max = 18
		,val_range = {55,61}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 19
		,time_max = 21
		,val_range = {57,64}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 22
		,time_max = 24
		,val_range = {60,66}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 25
		,time_max = 27
		,val_range = {62,68}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 28
		,time_max = 30
		,val_range = {65,72}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 31
		,time_max = 33
		,val_range = {68,75}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 34
		,time_max = 36
		,val_range = {72,78}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 37
		,time_max = 39
		,val_range = {75,80}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 40
		,time_max = 44
		,val_range = {77,80}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = hp_max_per
		,time_min = 45
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 0
		,time_max = 3
		,val_range = {40,46}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 4
		,time_max = 6
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 7
		,time_max = 9
		,val_range = {46,52}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 10
		,time_max = 12
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 13
		,time_max = 15
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 16
		,time_max = 18
		,val_range = {55,61}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 19
		,time_max = 21
		,val_range = {57,64}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 22
		,time_max = 24
		,val_range = {60,66}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 25
		,time_max = 27
		,val_range = {62,68}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 28
		,time_max = 30
		,val_range = {65,72}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 31
		,time_max = 33
		,val_range = {68,75}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 34
		,time_max = 36
		,val_range = {72,78}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 37
		,time_max = 39
		,val_range = {75,80}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 40
		,time_max = 44
		,val_range = {77,80}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = tenacity
		,time_min = 45
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_rate
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = dodge_magic
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_p
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 307
		,attr = res_s
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(306) ->   [	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {361,418}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 3
		,time_max = 5
		,val_range = {389,447}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 6
		,time_max = 8
		,val_range = {418,476}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {447,505}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 11
		,time_max = 13
		,val_range = {476,534}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 14
		,time_max = 16
		,val_range = {498,555}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {519,577}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {541,599}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {563,620}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 25
		,time_max = 26
		,val_range = {592,649}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 27
		,time_max = 29
		,val_range = {620,678}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 30
		,time_max = 32
		,val_range = {649,707}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 33
		,time_max = 34
		,val_range = {678,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 35
		,time_max = 39
		,val_range = {700,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = atk
		,time_min = 40
		,time_max = 9999
		,val_range = {722,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {4392,5095}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 3
		,time_max = 5
		,val_range = {4743,5446}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 6
		,time_max = 8
		,val_range = {5095,5798}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {5446,6149}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 11
		,time_max = 13
		,val_range = {5798,6500}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 14
		,time_max = 16
		,val_range = {6061,6764}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {6325,7028}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {6588,7291}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {6852,7555}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 25
		,time_max = 26
		,val_range = {7203,7906}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 27
		,time_max = 29
		,val_range = {7555,8257}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 30
		,time_max = 32
		,val_range = {7906,8609}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 33
		,time_max = 34
		,val_range = {8257,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 35
		,time_max = 39
		,val_range = {8521,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max
		,time_min = 40
		,time_max = 9999
		,val_range = {8785,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 3
		,time_max = 5
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 6
		,time_max = 8
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 11
		,time_max = 13
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 14
		,time_max = 16
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 25
		,time_max = 26
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 27
		,time_max = 29
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 30
		,time_max = 32
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 33
		,time_max = 34
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 35
		,time_max = 39
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = speed
		,time_min = 40
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 0
		,time_max = 2
		,val_range = {35,40}
		,first_pro = 1000
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 3
		,time_max = 5
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 6
		,time_max = 8
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 9
		,time_max = 10
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 11
		,time_max = 13
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 14
		,time_max = 16
		,val_range = {48,53}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 17
		,time_max = 18
		,val_range = {50,56}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 19
		,time_max = 21
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 22
		,time_max = 24
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 25
		,time_max = 26
		,val_range = {57,63}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 27
		,time_max = 29
		,val_range = {60,65}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 30
		,time_max = 32
		,val_range = {63,68}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 33
		,time_max = 34
		,val_range = {65,70}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 35
		,time_max = 39
		,val_range = {67,70}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = def_per
		,time_min = 40
		,time_max = 9999
		,val_range = {70,70}
		,first_pro = 0
		,reset_pro = 110
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 0
		,time_max = 2
		,val_range = {35,40}
		,first_pro = 1000
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 3
		,time_max = 5
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 6
		,time_max = 8
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 9
		,time_max = 10
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 11
		,time_max = 13
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 14
		,time_max = 16
		,val_range = {48,53}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 17
		,time_max = 18
		,val_range = {50,56}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 19
		,time_max = 21
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 22
		,time_max = 24
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 25
		,time_max = 26
		,val_range = {57,63}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 27
		,time_max = 29
		,val_range = {60,65}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 30
		,time_max = 32
		,val_range = {63,68}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 33
		,time_max = 34
		,val_range = {65,70}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 35
		,time_max = 39
		,val_range = {67,70}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = hp_max_per
		,time_min = 40
		,time_max = 9999
		,val_range = {70,70}
		,first_pro = 0
		,reset_pro = 105
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 0
		,time_max = 2
		,val_range = {35,40}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 3
		,time_max = 5
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 6
		,time_max = 8
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 9
		,time_max = 10
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 11
		,time_max = 13
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 14
		,time_max = 16
		,val_range = {48,53}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 17
		,time_max = 18
		,val_range = {50,56}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 19
		,time_max = 21
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 22
		,time_max = 24
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 25
		,time_max = 26
		,val_range = {57,63}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 27
		,time_max = 29
		,val_range = {60,65}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 30
		,time_max = 32
		,val_range = {63,68}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 33
		,time_max = 34
		,val_range = {65,70}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 35
		,time_max = 39
		,val_range = {67,70}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = tenacity
		,time_min = 40
		,time_max = 9999
		,val_range = {70,70}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_rate
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 80
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = dodge_magic
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 100
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_p
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 306
		,attr = res_s
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(305) ->   [	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {301,349}
		,first_pro = 1000
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {325,373}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 5
		,time_max = 7
		,val_range = {349,397}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 8
		,time_max = 9
		,val_range = {373,421}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 10
		,time_max = 11
		,val_range = {397,445}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 12
		,time_max = 14
		,val_range = {415,463}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {433,481}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {451,499}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {469,517}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 22
		,time_max = 23
		,val_range = {493,541}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 24
		,time_max = 25
		,val_range = {517,565}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 26
		,time_max = 28
		,val_range = {541,589}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 29
		,time_max = 30
		,val_range = {565,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 31
		,time_max = 34
		,val_range = {583,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = atk
		,time_min = 35
		,time_max = 9999
		,val_range = {602,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {3660,4246}
		,first_pro = 1000
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {3953,4539}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 5
		,time_max = 7
		,val_range = {4246,4831}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 8
		,time_max = 9
		,val_range = {4539,5124}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 10
		,time_max = 11
		,val_range = {4831,5417}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 12
		,time_max = 14
		,val_range = {5051,5637}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {5271,5856}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {5490,6076}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {5710,6296}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 22
		,time_max = 23
		,val_range = {6003,6588}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 24
		,time_max = 25
		,val_range = {6296,6881}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 26
		,time_max = 28
		,val_range = {6588,7174}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 29
		,time_max = 30
		,val_range = {6881,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 31
		,time_max = 34
		,val_range = {7101,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max
		,time_min = 35
		,time_max = 9999
		,val_range = {7321,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 5
		,time_max = 7
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 8
		,time_max = 9
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 10
		,time_max = 11
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 12
		,time_max = 14
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 22
		,time_max = 23
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 24
		,time_max = 25
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 26
		,time_max = 28
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 29
		,time_max = 30
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 31
		,time_max = 34
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = speed
		,time_min = 35
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 0
		,time_max = 2
		,val_range = {30,34}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 3
		,time_max = 4
		,val_range = {32,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 5
		,time_max = 7
		,val_range = {34,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 8
		,time_max = 9
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 10
		,time_max = 11
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 12
		,time_max = 14
		,val_range = {41,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 15
		,time_max = 16
		,val_range = {43,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 17
		,time_max = 18
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 19
		,time_max = 21
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 22
		,time_max = 23
		,val_range = {49,54}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 24
		,time_max = 25
		,val_range = {51,56}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 26
		,time_max = 28
		,val_range = {54,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 29
		,time_max = 30
		,val_range = {56,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 31
		,time_max = 34
		,val_range = {58,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = def_per
		,time_min = 35
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 0
		,time_max = 2
		,val_range = {30,34}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 3
		,time_max = 4
		,val_range = {32,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 5
		,time_max = 7
		,val_range = {34,39}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 8
		,time_max = 9
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 10
		,time_max = 11
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 12
		,time_max = 14
		,val_range = {41,46}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 15
		,time_max = 16
		,val_range = {43,48}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 17
		,time_max = 18
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 19
		,time_max = 21
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 22
		,time_max = 23
		,val_range = {49,54}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 24
		,time_max = 25
		,val_range = {51,56}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 26
		,time_max = 28
		,val_range = {54,58}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 29
		,time_max = 30
		,val_range = {56,60}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 31
		,time_max = 34
		,val_range = {58,60}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = hp_max_per
		,time_min = 35
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 0
		,time_max = 2
		,val_range = {30,34}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 3
		,time_max = 4
		,val_range = {32,37}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 5
		,time_max = 7
		,val_range = {34,39}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 8
		,time_max = 9
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 10
		,time_max = 11
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 12
		,time_max = 14
		,val_range = {41,46}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 15
		,time_max = 16
		,val_range = {43,48}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 17
		,time_max = 18
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 19
		,time_max = 21
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 22
		,time_max = 23
		,val_range = {49,54}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 24
		,time_max = 25
		,val_range = {51,56}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 26
		,time_max = 28
		,val_range = {54,58}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 29
		,time_max = 30
		,val_range = {56,60}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 31
		,time_max = 34
		,val_range = {58,60}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = tenacity
		,time_min = 35
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_rate
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = dodge_magic
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_p
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 305
		,attr = res_s
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(304) ->   [	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {250,290}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {270,310}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 5
		,time_max = 6
		,val_range = {290,330}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {310,350}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {330,370}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 11
		,time_max = 12
		,val_range = {345,385}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 13
		,time_max = 14
		,val_range = {360,400}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {375,415}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {390,430}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 19
		,time_max = 20
		,val_range = {410,450}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 21
		,time_max = 22
		,val_range = {430,470}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 23
		,time_max = 24
		,val_range = {450,490}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 25
		,time_max = 26
		,val_range = {470,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 27
		,time_max = 29
		,val_range = {485,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = atk
		,time_min = 30
		,time_max = 9999
		,val_range = {501,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {3050,3538}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {3294,3782}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 5
		,time_max = 6
		,val_range = {3538,4026}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {3782,4270}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {4026,4514}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 11
		,time_max = 12
		,val_range = {4209,4697}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 13
		,time_max = 14
		,val_range = {4392,4880}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {4575,5063}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {4758,5246}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 19
		,time_max = 20
		,val_range = {5002,5490}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 21
		,time_max = 22
		,val_range = {5246,5734}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 23
		,time_max = 24
		,val_range = {5490,5978}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 25
		,time_max = 26
		,val_range = {5734,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 27
		,time_max = 29
		,val_range = {5917,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max
		,time_min = 30
		,time_max = 9999
		,val_range = {6100,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 5
		,time_max = 6
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 11
		,time_max = 12
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 13
		,time_max = 14
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 19
		,time_max = 20
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 21
		,time_max = 22
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 23
		,time_max = 24
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 25
		,time_max = 26
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 27
		,time_max = 29
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = speed
		,time_min = 30
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 0
		,time_max = 2
		,val_range = {25,29}
		,first_pro = 1000
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 3
		,time_max = 4
		,val_range = {27,31}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 5
		,time_max = 6
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 7
		,time_max = 8
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 9
		,time_max = 10
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 11
		,time_max = 12
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 13
		,time_max = 14
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 15
		,time_max = 16
		,val_range = {37,41}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 17
		,time_max = 18
		,val_range = {39,43}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 19
		,time_max = 20
		,val_range = {41,45}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 21
		,time_max = 22
		,val_range = {43,47}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 23
		,time_max = 24
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 25
		,time_max = 26
		,val_range = {47,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 27
		,time_max = 29
		,val_range = {48,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = def_per
		,time_min = 30
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 0
		,time_max = 2
		,val_range = {25,29}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 3
		,time_max = 4
		,val_range = {27,31}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 5
		,time_max = 6
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 7
		,time_max = 8
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 9
		,time_max = 10
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 11
		,time_max = 12
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 13
		,time_max = 14
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 15
		,time_max = 16
		,val_range = {37,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 17
		,time_max = 18
		,val_range = {39,43}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 19
		,time_max = 20
		,val_range = {41,45}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 21
		,time_max = 22
		,val_range = {43,47}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 23
		,time_max = 24
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 25
		,time_max = 26
		,val_range = {47,50}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 27
		,time_max = 29
		,val_range = {48,50}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = hp_max_per
		,time_min = 30
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 0
		,time_max = 2
		,val_range = {25,29}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 3
		,time_max = 4
		,val_range = {27,31}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 5
		,time_max = 6
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 7
		,time_max = 8
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 9
		,time_max = 10
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 11
		,time_max = 12
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 13
		,time_max = 14
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 15
		,time_max = 16
		,val_range = {37,41}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 17
		,time_max = 18
		,val_range = {39,43}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 19
		,time_max = 20
		,val_range = {41,45}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 21
		,time_max = 22
		,val_range = {43,47}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 23
		,time_max = 24
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 25
		,time_max = 26
		,val_range = {47,50}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 27
		,time_max = 29
		,val_range = {48,50}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = tenacity
		,time_min = 30
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_rate
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = dodge_magic
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_p
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 304
		,attr = res_s
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(303) ->   [	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {209,242}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 2
		,time_max = 3
		,val_range = {225,259}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 4
		,time_max = 5
		,val_range = {242,275}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {259,292}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {275,309}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {288,321}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 11
		,time_max = 11
		,val_range = {300,334}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 12
		,time_max = 13
		,val_range = {313,346}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 14
		,time_max = 15
		,val_range = {326,359}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 16
		,time_max = 16
		,val_range = {342,376}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {359,392}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 19
		,time_max = 20
		,val_range = {376,409}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 21
		,time_max = 21
		,val_range = {392,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {405,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = atk
		,time_min = 25
		,time_max = 9999
		,val_range = {418,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {2542,2948}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 2
		,time_max = 3
		,val_range = {2745,3152}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 4
		,time_max = 5
		,val_range = {2948,3355}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {3152,3558}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {3355,3762}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {3507,3914}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 11
		,time_max = 11
		,val_range = {3660,4067}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 12
		,time_max = 13
		,val_range = {3813,4219}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 14
		,time_max = 15
		,val_range = {3965,4372}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 16
		,time_max = 16
		,val_range = {4168,4575}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {4372,4778}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 19
		,time_max = 20
		,val_range = {4575,4982}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 21
		,time_max = 21
		,val_range = {4778,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {4931,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max
		,time_min = 25
		,time_max = 9999
		,val_range = {5084,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {3,4}
		,first_pro = 1000
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 2
		,time_max = 3
		,val_range = {4,6}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 4
		,time_max = 5
		,val_range = {5,7}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 11
		,time_max = 11
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 12
		,time_max = 13
		,val_range = {9,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 14
		,time_max = 15
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 16
		,time_max = 16
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 19
		,time_max = 20
		,val_range = {12,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 21
		,time_max = 21
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = speed
		,time_min = 25
		,time_max = 9999
		,val_range = {15,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 0
		,time_max = 1
		,val_range = {20,23}
		,first_pro = 1000
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 2
		,time_max = 3
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 4
		,time_max = 5
		,val_range = {23,26}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 6
		,time_max = 6
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 7
		,time_max = 8
		,val_range = {26,29}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 9
		,time_max = 10
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 11
		,time_max = 11
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 12
		,time_max = 13
		,val_range = {30,33}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 14
		,time_max = 15
		,val_range = {31,34}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 16
		,time_max = 16
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 17
		,time_max = 18
		,val_range = {34,37}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 19
		,time_max = 20
		,val_range = {36,39}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 21
		,time_max = 21
		,val_range = {37,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 22
		,time_max = 24
		,val_range = {38,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = def_per
		,time_min = 25
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 0
		,time_max = 1
		,val_range = {20,23}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 2
		,time_max = 3
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 4
		,time_max = 5
		,val_range = {23,26}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 6
		,time_max = 6
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 7
		,time_max = 8
		,val_range = {26,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 9
		,time_max = 10
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 11
		,time_max = 11
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 12
		,time_max = 13
		,val_range = {30,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 14
		,time_max = 15
		,val_range = {31,34}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 16
		,time_max = 16
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 17
		,time_max = 18
		,val_range = {34,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 19
		,time_max = 20
		,val_range = {36,39}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 21
		,time_max = 21
		,val_range = {37,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 22
		,time_max = 24
		,val_range = {38,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = hp_max_per
		,time_min = 25
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 0
		,time_max = 1
		,val_range = {20,23}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 2
		,time_max = 3
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 4
		,time_max = 5
		,val_range = {23,26}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 6
		,time_max = 6
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 7
		,time_max = 8
		,val_range = {26,29}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 9
		,time_max = 10
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 11
		,time_max = 11
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 12
		,time_max = 13
		,val_range = {30,33}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 14
		,time_max = 15
		,val_range = {31,34}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 16
		,time_max = 16
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 17
		,time_max = 18
		,val_range = {34,37}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 19
		,time_max = 20
		,val_range = {36,39}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 21
		,time_max = 21
		,val_range = {37,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 22
		,time_max = 24
		,val_range = {38,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = tenacity
		,time_min = 25
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_rate
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = dodge_magic
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_p
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 303
		,attr = res_s
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(302) ->   [	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {174,201}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 2
		,time_max = 2
		,val_range = {187,215}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {201,229}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 5
		,time_max = 5
		,val_range = {215,243}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {229,257}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {240,267}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 9
		,time_max = 9
		,val_range = {250,278}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 10
		,time_max = 10
		,val_range = {261,288}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 11
		,time_max = 12
		,val_range = {271,299}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 13
		,time_max = 13
		,val_range = {285,313}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 14
		,time_max = 14
		,val_range = {299,327}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {313,341}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 17
		,time_max = 17
		,val_range = {327,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 18
		,time_max = 19
		,val_range = {337,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = atk
		,time_min = 20
		,time_max = 9999
		,val_range = {348,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {2118,2456}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 2
		,time_max = 2
		,val_range = {2287,2626}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {2456,2795}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 5
		,time_max = 5
		,val_range = {2626,2965}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {2795,3134}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {2922,3261}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 9
		,time_max = 9
		,val_range = {3049,3388}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 10
		,time_max = 10
		,val_range = {3177,3515}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 11
		,time_max = 12
		,val_range = {3304,3642}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 13
		,time_max = 13
		,val_range = {3473,3812}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 14
		,time_max = 14
		,val_range = {3642,3981}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {3812,4151}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 17
		,time_max = 17
		,val_range = {3981,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 18
		,time_max = 19
		,val_range = {4108,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max
		,time_min = 20
		,time_max = 9999
		,val_range = {4236,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {2,3}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 2
		,time_max = 2
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 5
		,time_max = 5
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {5,6}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 9
		,time_max = 9
		,val_range = {5,6}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 10
		,time_max = 10
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 11
		,time_max = 12
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 13
		,time_max = 13
		,val_range = {7,8}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 14
		,time_max = 14
		,val_range = {7,8}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {8,9}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 17
		,time_max = 17
		,val_range = {8,9}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 18
		,time_max = 19
		,val_range = {9,10}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = speed
		,time_min = 20
		,time_max = 9999
		,val_range = {10,10}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 0
		,time_max = 1
		,val_range = {15,17}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 2
		,time_max = 2
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 3
		,time_max = 4
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 5
		,time_max = 5
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 6
		,time_max = 6
		,val_range = {19,22}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 7
		,time_max = 8
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 9
		,time_max = 9
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 10
		,time_max = 10
		,val_range = {22,24}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 11
		,time_max = 12
		,val_range = {23,25}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 13
		,time_max = 13
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 14
		,time_max = 14
		,val_range = {25,28}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 15
		,time_max = 16
		,val_range = {27,29}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 17
		,time_max = 17
		,val_range = {28,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 18
		,time_max = 19
		,val_range = {29,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = def_per
		,time_min = 20
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 0
		,time_max = 1
		,val_range = {15,17}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 2
		,time_max = 2
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 3
		,time_max = 4
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 5
		,time_max = 5
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 6
		,time_max = 6
		,val_range = {19,22}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 7
		,time_max = 8
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 9
		,time_max = 9
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 10
		,time_max = 10
		,val_range = {22,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 11
		,time_max = 12
		,val_range = {23,25}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 13
		,time_max = 13
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 14
		,time_max = 14
		,val_range = {25,28}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 15
		,time_max = 16
		,val_range = {27,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 17
		,time_max = 17
		,val_range = {28,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 18
		,time_max = 19
		,val_range = {29,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = hp_max_per
		,time_min = 20
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 0
		,time_max = 1
		,val_range = {15,17}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 2
		,time_max = 2
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 3
		,time_max = 4
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 5
		,time_max = 5
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 6
		,time_max = 6
		,val_range = {19,22}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 7
		,time_max = 8
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 9
		,time_max = 9
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 10
		,time_max = 10
		,val_range = {22,24}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 11
		,time_max = 12
		,val_range = {23,25}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 13
		,time_max = 13
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 14
		,time_max = 14
		,val_range = {25,28}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 15
		,time_max = 16
		,val_range = {27,29}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 17
		,time_max = 17
		,val_range = {28,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 18
		,time_max = 19
		,val_range = {29,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = tenacity
		,time_min = 20
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_rate
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = dodge_magic
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_p
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 302
		,attr = res_s
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(301) ->   [	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {145,168}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 2
		,time_max = 2
		,val_range = {156,179}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 3
		,time_max = 3
		,val_range = {168,191}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 4
		,time_max = 4
		,val_range = {179,203}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 5
		,time_max = 5
		,val_range = {191,214}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {200,223}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 7
		,time_max = 7
		,val_range = {208,232}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 8
		,time_max = 8
		,val_range = {217,240}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 9
		,time_max = 9
		,val_range = {226,249}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 10
		,time_max = 10
		,val_range = {237,261}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 11
		,time_max = 11
		,val_range = {249,272}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 12
		,time_max = 12
		,val_range = {261,284}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 13
		,time_max = 13
		,val_range = {272,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 14
		,time_max = 14
		,val_range = {281,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = atk
		,time_min = 15
		,time_max = 9999
		,val_range = {290,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {1765,2047}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 2
		,time_max = 2
		,val_range = {1906,2188}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 3
		,time_max = 3
		,val_range = {2047,2329}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 4
		,time_max = 4
		,val_range = {2188,2471}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 5
		,time_max = 5
		,val_range = {2329,2612}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {2435,2718}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 7
		,time_max = 7
		,val_range = {2541,2824}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 8
		,time_max = 8
		,val_range = {2647,2929}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 9
		,time_max = 9
		,val_range = {2753,3035}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 10
		,time_max = 10
		,val_range = {2894,3177}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 11
		,time_max = 11
		,val_range = {3035,3318}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 12
		,time_max = 12
		,val_range = {3177,3459}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 13
		,time_max = 13
		,val_range = {3318,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 14
		,time_max = 14
		,val_range = {3424,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max
		,time_min = 15
		,time_max = 9999
		,val_range = {3530,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {1,1}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 2
		,time_max = 2
		,val_range = {1,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 3
		,time_max = 3
		,val_range = {1,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 4
		,time_max = 4
		,val_range = {2,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 5
		,time_max = 5
		,val_range = {2,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {2,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 7
		,time_max = 7
		,val_range = {2,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 8
		,time_max = 8
		,val_range = {3,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 9
		,time_max = 9
		,val_range = {3,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 10
		,time_max = 10
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 11
		,time_max = 11
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 12
		,time_max = 12
		,val_range = {4,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 13
		,time_max = 13
		,val_range = {4,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 14
		,time_max = 14
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = speed
		,time_min = 15
		,time_max = 9999
		,val_range = {5,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 0
		,time_max = 1
		,val_range = {10,11}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 2
		,time_max = 2
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 3
		,time_max = 3
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 4
		,time_max = 4
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 5
		,time_max = 5
		,val_range = {13,14}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 6
		,time_max = 6
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 7
		,time_max = 7
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 8
		,time_max = 8
		,val_range = {15,16}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 9
		,time_max = 9
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 10
		,time_max = 10
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 11
		,time_max = 11
		,val_range = {17,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 12
		,time_max = 12
		,val_range = {18,19}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 13
		,time_max = 13
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 14
		,time_max = 14
		,val_range = {19,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = def_per
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 0
		,time_max = 1
		,val_range = {10,11}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 2
		,time_max = 2
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 3
		,time_max = 3
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 4
		,time_max = 4
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 5
		,time_max = 5
		,val_range = {13,14}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 6
		,time_max = 6
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 7
		,time_max = 7
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 8
		,time_max = 8
		,val_range = {15,16}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 9
		,time_max = 9
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 10
		,time_max = 10
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 11
		,time_max = 11
		,val_range = {17,18}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 12
		,time_max = 12
		,val_range = {18,19}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 13
		,time_max = 13
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 14
		,time_max = 14
		,val_range = {19,20}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = hp_max_per
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 0
		,time_max = 1
		,val_range = {10,11}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 2
		,time_max = 2
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 3
		,time_max = 3
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 4
		,time_max = 4
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 5
		,time_max = 5
		,val_range = {13,14}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 6
		,time_max = 6
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 7
		,time_max = 7
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 8
		,time_max = 8
		,val_range = {15,16}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 9
		,time_max = 9
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 10
		,time_max = 10
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 11
		,time_max = 11
		,val_range = {17,18}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 12
		,time_max = 12
		,val_range = {18,19}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 13
		,time_max = 13
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 14
		,time_max = 14
		,val_range = {19,20}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = tenacity
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_rate
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = dodge_magic
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_p
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 301
		,attr = res_s
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(210) ->   [	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 0
		,time_max = 4
		,val_range = {749,868}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 5
		,time_max = 8
		,val_range = {808,928}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 9
		,time_max = 12
		,val_range = {868,988}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 13
		,time_max = 16
		,val_range = {928,1048}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 17
		,time_max = 20
		,val_range = {988,1108}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 21
		,time_max = 24
		,val_range = {1033,1153}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 25
		,time_max = 28
		,val_range = {1078,1198}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 29
		,time_max = 32
		,val_range = {1123,1243}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 33
		,time_max = 36
		,val_range = {1168,1288}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {1228,1348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 41
		,time_max = 44
		,val_range = {1288,1408}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 45
		,time_max = 48
		,val_range = {1348,1468}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 49
		,time_max = 52
		,val_range = {1408,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 53
		,time_max = 59
		,val_range = {1453,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk
		,time_min = 60
		,time_max = 9999
		,val_range = {1498,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 0
		,time_max = 4
		,val_range = {9108,10565}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 5
		,time_max = 8
		,val_range = {9837,11294}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 9
		,time_max = 12
		,val_range = {10565,12023}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 13
		,time_max = 16
		,val_range = {11294,12751}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 17
		,time_max = 20
		,val_range = {12023,13480}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 21
		,time_max = 24
		,val_range = {12569,14027}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 25
		,time_max = 28
		,val_range = {13116,14573}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 29
		,time_max = 32
		,val_range = {13662,15120}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 33
		,time_max = 36
		,val_range = {14209,15666}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {14937,16395}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 41
		,time_max = 44
		,val_range = {15666,17123}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 45
		,time_max = 48
		,val_range = {16395,17852}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 49
		,time_max = 52
		,val_range = {17123,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 53
		,time_max = 59
		,val_range = {17670,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hp_max
		,time_min = 60
		,time_max = 9999
		,val_range = {18217,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 0
		,time_max = 4
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 5
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 9
		,time_max = 12
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 13
		,time_max = 16
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 17
		,time_max = 20
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 21
		,time_max = 24
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 25
		,time_max = 28
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 29
		,time_max = 32
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 33
		,time_max = 36
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 41
		,time_max = 44
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 45
		,time_max = 48
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 49
		,time_max = 52
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 53
		,time_max = 59
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = speed
		,time_min = 60
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 0
		,time_max = 4
		,val_range = {60,69}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 5
		,time_max = 8
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 9
		,time_max = 12
		,val_range = {69,79}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 13
		,time_max = 16
		,val_range = {74,84}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 17
		,time_max = 20
		,val_range = {79,88}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 21
		,time_max = 24
		,val_range = {82,92}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 25
		,time_max = 28
		,val_range = {86,96}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 29
		,time_max = 32
		,val_range = {90,99}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 33
		,time_max = 36
		,val_range = {93,103}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 37
		,time_max = 40
		,val_range = {98,108}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 41
		,time_max = 44
		,val_range = {103,112}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 45
		,time_max = 48
		,val_range = {108,117}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 49
		,time_max = 52
		,val_range = {112,120}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 53
		,time_max = 59
		,val_range = {116,120}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = atk_per
		,time_min = 60
		,time_max = 9999
		,val_range = {120,120}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 0
		,time_max = 4
		,val_range = {20,32}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 5
		,time_max = 8
		,val_range = {30,42}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 9
		,time_max = 12
		,val_range = {35,47}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 13
		,time_max = 16
		,val_range = {40,52}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 17
		,time_max = 20
		,val_range = {45,57}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 21
		,time_max = 24
		,val_range = {50,62}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 25
		,time_max = 28
		,val_range = {55,67}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 29
		,time_max = 32
		,val_range = {60,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 33
		,time_max = 36
		,val_range = {65,77}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 37
		,time_max = 40
		,val_range = {70,82}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 41
		,time_max = 44
		,val_range = {75,87}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 45
		,time_max = 48
		,val_range = {80,92}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 49
		,time_max = 52
		,val_range = {85,97}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 53
		,time_max = 59
		,val_range = {90,100}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = cure
		,time_min = 60
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 0
		,time_max = 4
		,val_range = {60,69}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 5
		,time_max = 8
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 9
		,time_max = 12
		,val_range = {69,79}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 13
		,time_max = 16
		,val_range = {74,84}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 17
		,time_max = 20
		,val_range = {79,88}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 21
		,time_max = 24
		,val_range = {82,92}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 25
		,time_max = 28
		,val_range = {86,96}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 29
		,time_max = 32
		,val_range = {90,99}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 33
		,time_max = 36
		,val_range = {93,103}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {98,108}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 41
		,time_max = 44
		,val_range = {103,112}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 45
		,time_max = 48
		,val_range = {108,117}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 49
		,time_max = 52
		,val_range = {112,120}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 53
		,time_max = 59
		,val_range = {116,120}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = crit_rate
		,time_min = 60
		,time_max = 9999
		,val_range = {120,120}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_rate
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = hit_magic
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_p
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 210
		,attr = dam_s
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(209) ->   [	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {624,723}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 4
		,time_max = 7
		,val_range = {673,773}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 8
		,time_max = 11
		,val_range = {723,823}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 12
		,time_max = 14
		,val_range = {773,873}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 15
		,time_max = 18
		,val_range = {823,923}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 19
		,time_max = 22
		,val_range = {861,960}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 23
		,time_max = 25
		,val_range = {898,998}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 26
		,time_max = 29
		,val_range = {936,1035}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 30
		,time_max = 33
		,val_range = {973,1073}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {1023,1123}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {1073,1173}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 41
		,time_max = 44
		,val_range = {1123,1223}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 45
		,time_max = 47
		,val_range = {1173,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 48
		,time_max = 54
		,val_range = {1210,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk
		,time_min = 55
		,time_max = 9999
		,val_range = {1248,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {7590,8804}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 4
		,time_max = 7
		,val_range = {8197,9411}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 8
		,time_max = 11
		,val_range = {8804,10018}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 12
		,time_max = 14
		,val_range = {9411,10626}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 15
		,time_max = 18
		,val_range = {10018,11233}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 19
		,time_max = 22
		,val_range = {10474,11688}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 23
		,time_max = 25
		,val_range = {10929,12144}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 26
		,time_max = 29
		,val_range = {11385,12599}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 30
		,time_max = 33
		,val_range = {11840,13054}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {12447,13662}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {13054,14269}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 41
		,time_max = 44
		,val_range = {13662,14876}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 45
		,time_max = 47
		,val_range = {14269,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 48
		,time_max = 54
		,val_range = {14724,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hp_max
		,time_min = 55
		,time_max = 9999
		,val_range = {15180,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 4
		,time_max = 7
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 8
		,time_max = 11
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 12
		,time_max = 14
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 15
		,time_max = 18
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 19
		,time_max = 22
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 23
		,time_max = 25
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 26
		,time_max = 29
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 30
		,time_max = 33
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 41
		,time_max = 44
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 45
		,time_max = 47
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 48
		,time_max = 54
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = speed
		,time_min = 55
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 0
		,time_max = 3
		,val_range = {50,58}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 4
		,time_max = 7
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 8
		,time_max = 11
		,val_range = {58,66}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 12
		,time_max = 14
		,val_range = {62,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 15
		,time_max = 18
		,val_range = {66,74}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 19
		,time_max = 22
		,val_range = {69,77}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 23
		,time_max = 25
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 26
		,time_max = 29
		,val_range = {75,83}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 30
		,time_max = 33
		,val_range = {78,86}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 34
		,time_max = 36
		,val_range = {82,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 37
		,time_max = 40
		,val_range = {86,94}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 41
		,time_max = 44
		,val_range = {90,98}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 45
		,time_max = 47
		,val_range = {94,100}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 48
		,time_max = 54
		,val_range = {97,100}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = atk_per
		,time_min = 55
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 0
		,time_max = 3
		,val_range = {17,27}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 4
		,time_max = 7
		,val_range = {25,36}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 8
		,time_max = 11
		,val_range = {30,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 12
		,time_max = 14
		,val_range = {34,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 15
		,time_max = 18
		,val_range = {38,49}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 19
		,time_max = 22
		,val_range = {43,53}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 23
		,time_max = 25
		,val_range = {47,57}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 26
		,time_max = 29
		,val_range = {51,61}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 30
		,time_max = 33
		,val_range = {55,66}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 34
		,time_max = 36
		,val_range = {60,70}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 37
		,time_max = 40
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 41
		,time_max = 44
		,val_range = {68,79}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 45
		,time_max = 47
		,val_range = {73,83}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 48
		,time_max = 54
		,val_range = {77,86}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = cure
		,time_min = 55
		,time_max = 9999
		,val_range = {86,86}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {50,58}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 4
		,time_max = 7
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 8
		,time_max = 11
		,val_range = {58,66}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 12
		,time_max = 14
		,val_range = {62,70}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 15
		,time_max = 18
		,val_range = {66,74}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 19
		,time_max = 22
		,val_range = {69,77}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 23
		,time_max = 25
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 26
		,time_max = 29
		,val_range = {75,83}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 30
		,time_max = 33
		,val_range = {78,86}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {82,90}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {86,94}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 41
		,time_max = 44
		,val_range = {90,98}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 45
		,time_max = 47
		,val_range = {94,100}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 48
		,time_max = 54
		,val_range = {97,100}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = crit_rate
		,time_min = 55
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_rate
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = hit_magic
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_p
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 209
		,attr = dam_s
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(208) ->   [	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {520,603}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 4
		,time_max = 6
		,val_range = {561,644}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 7
		,time_max = 10
		,val_range = {603,686}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 11
		,time_max = 13
		,val_range = {644,728}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 14
		,time_max = 16
		,val_range = {686,769}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 17
		,time_max = 20
		,val_range = {717,800}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 21
		,time_max = 23
		,val_range = {748,832}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 24
		,time_max = 26
		,val_range = {780,863}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 27
		,time_max = 30
		,val_range = {811,894}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 31
		,time_max = 33
		,val_range = {852,936}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {894,977}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {936,1019}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 41
		,time_max = 43
		,val_range = {977,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 44
		,time_max = 49
		,val_range = {1008,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk
		,time_min = 50
		,time_max = 9999
		,val_range = {1040,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {6325,7337}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 4
		,time_max = 6
		,val_range = {6831,7843}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 7
		,time_max = 10
		,val_range = {7337,8349}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 11
		,time_max = 13
		,val_range = {7843,8855}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 14
		,time_max = 16
		,val_range = {8349,9361}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 17
		,time_max = 20
		,val_range = {8728,9740}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 21
		,time_max = 23
		,val_range = {9108,10120}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 24
		,time_max = 26
		,val_range = {9487,10499}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 27
		,time_max = 30
		,val_range = {9867,10879}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 31
		,time_max = 33
		,val_range = {10373,11385}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {10879,11891}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {11385,12397}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 41
		,time_max = 43
		,val_range = {11891,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 44
		,time_max = 49
		,val_range = {12270,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hp_max
		,time_min = 50
		,time_max = 9999
		,val_range = {12650,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 4
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 7
		,time_max = 10
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 11
		,time_max = 13
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 14
		,time_max = 16
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 17
		,time_max = 20
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 21
		,time_max = 23
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 24
		,time_max = 26
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 27
		,time_max = 30
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 31
		,time_max = 33
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 41
		,time_max = 43
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 44
		,time_max = 49
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = speed
		,time_min = 50
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 0
		,time_max = 3
		,val_range = {45,52}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 4
		,time_max = 6
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 7
		,time_max = 10
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 11
		,time_max = 13
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 14
		,time_max = 16
		,val_range = {59,66}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 17
		,time_max = 20
		,val_range = {62,69}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 21
		,time_max = 23
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 24
		,time_max = 26
		,val_range = {67,74}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 27
		,time_max = 30
		,val_range = {70,77}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 31
		,time_max = 33
		,val_range = {73,81}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 34
		,time_max = 36
		,val_range = {77,84}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 37
		,time_max = 40
		,val_range = {81,88}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 41
		,time_max = 43
		,val_range = {84,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 44
		,time_max = 49
		,val_range = {87,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = atk_per
		,time_min = 50
		,time_max = 9999
		,val_range = {90,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 0
		,time_max = 3
		,val_range = {15,25}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 4
		,time_max = 6
		,val_range = {23,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 7
		,time_max = 10
		,val_range = {27,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 11
		,time_max = 13
		,val_range = {31,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 14
		,time_max = 16
		,val_range = {35,45}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 17
		,time_max = 20
		,val_range = {39,48}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 21
		,time_max = 23
		,val_range = {43,52}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 24
		,time_max = 26
		,val_range = {47,56}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 27
		,time_max = 30
		,val_range = {51,60}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 31
		,time_max = 33
		,val_range = {55,64}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 34
		,time_max = 36
		,val_range = {59,68}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 37
		,time_max = 40
		,val_range = {63,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 41
		,time_max = 43
		,val_range = {67,76}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 44
		,time_max = 49
		,val_range = {71,79}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = cure
		,time_min = 50
		,time_max = 9999
		,val_range = {79,79}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {45,52}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 4
		,time_max = 6
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 7
		,time_max = 10
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 11
		,time_max = 13
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 14
		,time_max = 16
		,val_range = {59,66}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 17
		,time_max = 20
		,val_range = {62,69}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 21
		,time_max = 23
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 24
		,time_max = 26
		,val_range = {67,74}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 27
		,time_max = 30
		,val_range = {70,77}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 31
		,time_max = 33
		,val_range = {73,81}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {77,84}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {81,88}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 41
		,time_max = 43
		,val_range = {84,90}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 44
		,time_max = 49
		,val_range = {87,90}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = crit_rate
		,time_min = 50
		,time_max = 9999
		,val_range = {90,90}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_rate
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = hit_magic
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_p
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 208
		,attr = dam_s
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(207) ->   [	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {433,502}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 4
		,time_max = 6
		,val_range = {467,536}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 7
		,time_max = 9
		,val_range = {502,571}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 10
		,time_max = 12
		,val_range = {536,606}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 13
		,time_max = 15
		,val_range = {571,640}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 16
		,time_max = 18
		,val_range = {597,666}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {623,692}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {649,718}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 25
		,time_max = 27
		,val_range = {675,744}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 28
		,time_max = 30
		,val_range = {710,779}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 31
		,time_max = 33
		,val_range = {744,814}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {779,848}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 37
		,time_max = 39
		,val_range = {814,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 40
		,time_max = 44
		,val_range = {840,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk
		,time_min = 45
		,time_max = 9999
		,val_range = {866,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {5271,6114}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 4
		,time_max = 6
		,val_range = {5692,6536}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 7
		,time_max = 9
		,val_range = {6114,6957}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 10
		,time_max = 12
		,val_range = {6536,7379}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 13
		,time_max = 15
		,val_range = {6957,7801}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 16
		,time_max = 18
		,val_range = {7273,8117}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {7590,8433}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {7906,8749}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 25
		,time_max = 27
		,val_range = {8222,9066}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 28
		,time_max = 30
		,val_range = {8644,9487}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 31
		,time_max = 33
		,val_range = {9066,9909}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {9487,10331}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 37
		,time_max = 39
		,val_range = {9909,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 40
		,time_max = 44
		,val_range = {10225,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hp_max
		,time_min = 45
		,time_max = 9999
		,val_range = {10542,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 4
		,time_max = 6
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 7
		,time_max = 9
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 10
		,time_max = 12
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 13
		,time_max = 15
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 16
		,time_max = 18
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 25
		,time_max = 27
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 28
		,time_max = 30
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 31
		,time_max = 33
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 37
		,time_max = 39
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 40
		,time_max = 44
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = speed
		,time_min = 45
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 0
		,time_max = 3
		,val_range = {40,46}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 4
		,time_max = 6
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 7
		,time_max = 9
		,val_range = {46,52}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 10
		,time_max = 12
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 13
		,time_max = 15
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 16
		,time_max = 18
		,val_range = {55,61}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 19
		,time_max = 21
		,val_range = {57,64}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 22
		,time_max = 24
		,val_range = {60,66}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 25
		,time_max = 27
		,val_range = {62,68}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 28
		,time_max = 30
		,val_range = {65,72}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 31
		,time_max = 33
		,val_range = {68,75}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 34
		,time_max = 36
		,val_range = {72,78}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 37
		,time_max = 39
		,val_range = {75,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 40
		,time_max = 44
		,val_range = {77,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = atk_per
		,time_min = 45
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 0
		,time_max = 3
		,val_range = {14,23}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 4
		,time_max = 6
		,val_range = {21,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 7
		,time_max = 9
		,val_range = {25,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 10
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 13
		,time_max = 15
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 16
		,time_max = 18
		,val_range = {36,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 19
		,time_max = 21
		,val_range = {39,48}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 22
		,time_max = 24
		,val_range = {43,51}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 25
		,time_max = 27
		,val_range = {46,55}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 28
		,time_max = 30
		,val_range = {50,59}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 31
		,time_max = 33
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 34
		,time_max = 36
		,val_range = {57,66}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 37
		,time_max = 39
		,val_range = {61,69}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 40
		,time_max = 44
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = cure
		,time_min = 45
		,time_max = 9999
		,val_range = {72,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {40,46}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 4
		,time_max = 6
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 7
		,time_max = 9
		,val_range = {46,52}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 10
		,time_max = 12
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 13
		,time_max = 15
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 16
		,time_max = 18
		,val_range = {55,61}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {57,64}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {60,66}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 25
		,time_max = 27
		,val_range = {62,68}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 28
		,time_max = 30
		,val_range = {65,72}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 31
		,time_max = 33
		,val_range = {68,75}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {72,78}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 37
		,time_max = 39
		,val_range = {75,80}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 40
		,time_max = 44
		,val_range = {77,80}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = crit_rate
		,time_min = 45
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_rate
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = hit_magic
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_p
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 207
		,attr = dam_s
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(206) ->   [	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {361,418}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 3
		,time_max = 5
		,val_range = {389,447}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 6
		,time_max = 8
		,val_range = {418,476}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {447,505}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 11
		,time_max = 13
		,val_range = {476,534}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 14
		,time_max = 16
		,val_range = {498,555}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {519,577}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {541,599}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {563,620}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 25
		,time_max = 26
		,val_range = {592,649}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 27
		,time_max = 29
		,val_range = {620,678}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 30
		,time_max = 32
		,val_range = {649,707}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 33
		,time_max = 34
		,val_range = {678,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 35
		,time_max = 39
		,val_range = {700,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk
		,time_min = 40
		,time_max = 9999
		,val_range = {722,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {4392,5095}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 3
		,time_max = 5
		,val_range = {4743,5446}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 6
		,time_max = 8
		,val_range = {5095,5798}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {5446,6149}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 11
		,time_max = 13
		,val_range = {5798,6500}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 14
		,time_max = 16
		,val_range = {6061,6764}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {6325,7028}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {6588,7291}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {6852,7555}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 25
		,time_max = 26
		,val_range = {7203,7906}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 27
		,time_max = 29
		,val_range = {7555,8257}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 30
		,time_max = 32
		,val_range = {7906,8609}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 33
		,time_max = 34
		,val_range = {8257,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 35
		,time_max = 39
		,val_range = {8521,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hp_max
		,time_min = 40
		,time_max = 9999
		,val_range = {8785,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 3
		,time_max = 5
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 6
		,time_max = 8
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 11
		,time_max = 13
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 14
		,time_max = 16
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 25
		,time_max = 26
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 27
		,time_max = 29
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 30
		,time_max = 32
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 33
		,time_max = 34
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 35
		,time_max = 39
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = speed
		,time_min = 40
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 0
		,time_max = 2
		,val_range = {35,40}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 3
		,time_max = 5
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 6
		,time_max = 8
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 9
		,time_max = 10
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 11
		,time_max = 13
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 14
		,time_max = 16
		,val_range = {48,53}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {50,56}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 19
		,time_max = 21
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 22
		,time_max = 24
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 25
		,time_max = 26
		,val_range = {57,63}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 27
		,time_max = 29
		,val_range = {60,65}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 30
		,time_max = 32
		,val_range = {63,68}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 33
		,time_max = 34
		,val_range = {65,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 35
		,time_max = 39
		,val_range = {67,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = atk_per
		,time_min = 40
		,time_max = 9999
		,val_range = {70,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 0
		,time_max = 2
		,val_range = {13,20}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 3
		,time_max = 5
		,val_range = {19,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 6
		,time_max = 8
		,val_range = {22,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 9
		,time_max = 10
		,val_range = {26,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 11
		,time_max = 13
		,val_range = {29,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 14
		,time_max = 16
		,val_range = {32,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {35,43}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 19
		,time_max = 21
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 22
		,time_max = 24
		,val_range = {42,50}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 25
		,time_max = 26
		,val_range = {45,53}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 27
		,time_max = 29
		,val_range = {48,56}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 30
		,time_max = 32
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 33
		,time_max = 34
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 35
		,time_max = 39
		,val_range = {58,65}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = cure
		,time_min = 40
		,time_max = 9999
		,val_range = {65,65}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {35,40}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 3
		,time_max = 5
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 6
		,time_max = 8
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 11
		,time_max = 13
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 14
		,time_max = 16
		,val_range = {48,53}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {50,56}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 25
		,time_max = 26
		,val_range = {57,63}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 27
		,time_max = 29
		,val_range = {60,65}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 30
		,time_max = 32
		,val_range = {63,68}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 33
		,time_max = 34
		,val_range = {65,70}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 35
		,time_max = 39
		,val_range = {67,70}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = crit_rate
		,time_min = 40
		,time_max = 9999
		,val_range = {70,70}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_rate
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = hit_magic
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_p
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 206
		,attr = dam_s
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(205) ->   [	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {301,349}
		,first_pro = 1000
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {325,373}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 5
		,time_max = 7
		,val_range = {349,397}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 8
		,time_max = 9
		,val_range = {373,421}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 10
		,time_max = 11
		,val_range = {397,445}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 12
		,time_max = 14
		,val_range = {415,463}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {433,481}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {451,499}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {469,517}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 22
		,time_max = 23
		,val_range = {493,541}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 24
		,time_max = 25
		,val_range = {517,565}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 26
		,time_max = 28
		,val_range = {541,589}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 29
		,time_max = 30
		,val_range = {565,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 31
		,time_max = 34
		,val_range = {583,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk
		,time_min = 35
		,time_max = 9999
		,val_range = {602,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {3660,4246}
		,first_pro = 1000
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {3953,4539}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 5
		,time_max = 7
		,val_range = {4246,4831}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 8
		,time_max = 9
		,val_range = {4539,5124}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 10
		,time_max = 11
		,val_range = {4831,5417}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 12
		,time_max = 14
		,val_range = {5051,5637}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {5271,5856}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {5490,6076}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {5710,6296}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 22
		,time_max = 23
		,val_range = {6003,6588}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 24
		,time_max = 25
		,val_range = {6296,6881}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 26
		,time_max = 28
		,val_range = {6588,7174}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 29
		,time_max = 30
		,val_range = {6881,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 31
		,time_max = 34
		,val_range = {7101,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hp_max
		,time_min = 35
		,time_max = 9999
		,val_range = {7321,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 5
		,time_max = 7
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 8
		,time_max = 9
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 10
		,time_max = 11
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 12
		,time_max = 14
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 22
		,time_max = 23
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 24
		,time_max = 25
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 26
		,time_max = 28
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 29
		,time_max = 30
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 31
		,time_max = 34
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = speed
		,time_min = 35
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 0
		,time_max = 2
		,val_range = {30,34}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 3
		,time_max = 4
		,val_range = {32,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 5
		,time_max = 7
		,val_range = {34,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 8
		,time_max = 9
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 10
		,time_max = 11
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 12
		,time_max = 14
		,val_range = {41,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 15
		,time_max = 16
		,val_range = {43,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 19
		,time_max = 21
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 22
		,time_max = 23
		,val_range = {49,54}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 24
		,time_max = 25
		,val_range = {51,56}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 26
		,time_max = 28
		,val_range = {54,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 29
		,time_max = 30
		,val_range = {56,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 31
		,time_max = 34
		,val_range = {58,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = atk_per
		,time_min = 35
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 0
		,time_max = 2
		,val_range = {11,18}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 3
		,time_max = 4
		,val_range = {17,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 5
		,time_max = 7
		,val_range = {20,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 8
		,time_max = 9
		,val_range = {23,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 10
		,time_max = 11
		,val_range = {26,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 12
		,time_max = 14
		,val_range = {29,35}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 15
		,time_max = 16
		,val_range = {31,38}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {34,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 19
		,time_max = 21
		,val_range = {37,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 22
		,time_max = 23
		,val_range = {40,47}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 24
		,time_max = 25
		,val_range = {43,50}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 26
		,time_max = 28
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 29
		,time_max = 30
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 31
		,time_max = 34
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = cure
		,time_min = 35
		,time_max = 9999
		,val_range = {58,58}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {30,34}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {32,37}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 5
		,time_max = 7
		,val_range = {34,39}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 8
		,time_max = 9
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 10
		,time_max = 11
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 12
		,time_max = 14
		,val_range = {41,46}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {43,48}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 22
		,time_max = 23
		,val_range = {49,54}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 24
		,time_max = 25
		,val_range = {51,56}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 26
		,time_max = 28
		,val_range = {54,58}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 29
		,time_max = 30
		,val_range = {56,60}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 31
		,time_max = 34
		,val_range = {58,60}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = crit_rate
		,time_min = 35
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_rate
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = hit_magic
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_p
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 205
		,attr = dam_s
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(204) ->   [	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {250,290}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {270,310}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 5
		,time_max = 6
		,val_range = {290,330}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {310,350}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {330,370}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 11
		,time_max = 12
		,val_range = {345,385}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 13
		,time_max = 14
		,val_range = {360,400}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {375,415}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {390,430}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 19
		,time_max = 20
		,val_range = {410,450}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 21
		,time_max = 22
		,val_range = {430,470}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 23
		,time_max = 24
		,val_range = {450,490}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 25
		,time_max = 26
		,val_range = {470,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 27
		,time_max = 29
		,val_range = {485,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk
		,time_min = 30
		,time_max = 9999
		,val_range = {501,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {3050,3538}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {3294,3782}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 5
		,time_max = 6
		,val_range = {3538,4026}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {3782,4270}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {4026,4514}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 11
		,time_max = 12
		,val_range = {4209,4697}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 13
		,time_max = 14
		,val_range = {4392,4880}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {4575,5063}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {4758,5246}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 19
		,time_max = 20
		,val_range = {5002,5490}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 21
		,time_max = 22
		,val_range = {5246,5734}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 23
		,time_max = 24
		,val_range = {5490,5978}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 25
		,time_max = 26
		,val_range = {5734,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 27
		,time_max = 29
		,val_range = {5917,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hp_max
		,time_min = 30
		,time_max = 9999
		,val_range = {6100,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 5
		,time_max = 6
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 11
		,time_max = 12
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 13
		,time_max = 14
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 19
		,time_max = 20
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 21
		,time_max = 22
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 23
		,time_max = 24
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 25
		,time_max = 26
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 27
		,time_max = 29
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = speed
		,time_min = 30
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 0
		,time_max = 2
		,val_range = {25,29}
		,first_pro = 1000
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 3
		,time_max = 4
		,val_range = {27,31}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 5
		,time_max = 6
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 7
		,time_max = 8
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 9
		,time_max = 10
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 11
		,time_max = 12
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 13
		,time_max = 14
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 15
		,time_max = 16
		,val_range = {37,41}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {39,43}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 19
		,time_max = 20
		,val_range = {41,45}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 21
		,time_max = 22
		,val_range = {43,47}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 23
		,time_max = 24
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 25
		,time_max = 26
		,val_range = {47,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 27
		,time_max = 29
		,val_range = {48,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = atk_per
		,time_min = 30
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 0
		,time_max = 2
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 3
		,time_max = 4
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 5
		,time_max = 6
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 7
		,time_max = 8
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 9
		,time_max = 10
		,val_range = {22,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 11
		,time_max = 12
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 13
		,time_max = 14
		,val_range = {28,34}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 15
		,time_max = 16
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 19
		,time_max = 20
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 21
		,time_max = 22
		,val_range = {38,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 23
		,time_max = 24
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 25
		,time_max = 26
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 27
		,time_max = 29
		,val_range = {45,51}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = cure
		,time_min = 30
		,time_max = 9999
		,val_range = {51,51}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {25,29}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {27,31}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 5
		,time_max = 6
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 11
		,time_max = 12
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 13
		,time_max = 14
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {37,41}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {39,43}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 19
		,time_max = 20
		,val_range = {41,45}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 21
		,time_max = 22
		,val_range = {43,47}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 23
		,time_max = 24
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 25
		,time_max = 26
		,val_range = {47,50}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 27
		,time_max = 29
		,val_range = {48,50}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = crit_rate
		,time_min = 30
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_rate
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = hit_magic
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_p
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 204
		,attr = dam_s
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(203) ->   [	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {209,242}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 2
		,time_max = 3
		,val_range = {225,259}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 4
		,time_max = 5
		,val_range = {242,275}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {259,292}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {275,309}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {288,321}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 11
		,time_max = 11
		,val_range = {300,334}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 12
		,time_max = 13
		,val_range = {313,346}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 14
		,time_max = 15
		,val_range = {326,359}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 16
		,time_max = 16
		,val_range = {342,376}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {359,392}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 19
		,time_max = 20
		,val_range = {376,409}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 21
		,time_max = 21
		,val_range = {392,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {405,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk
		,time_min = 25
		,time_max = 9999
		,val_range = {418,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {2542,2948}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 2
		,time_max = 3
		,val_range = {2745,3152}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 4
		,time_max = 5
		,val_range = {2948,3355}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {3152,3558}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {3355,3762}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {3507,3914}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 11
		,time_max = 11
		,val_range = {3660,4067}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 12
		,time_max = 13
		,val_range = {3813,4219}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 14
		,time_max = 15
		,val_range = {3965,4372}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 16
		,time_max = 16
		,val_range = {4168,4575}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {4372,4778}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 19
		,time_max = 20
		,val_range = {4575,4982}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 21
		,time_max = 21
		,val_range = {4778,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {4931,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hp_max
		,time_min = 25
		,time_max = 9999
		,val_range = {5084,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {3,4}
		,first_pro = 1000
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 2
		,time_max = 3
		,val_range = {4,6}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 4
		,time_max = 5
		,val_range = {5,7}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 11
		,time_max = 11
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 12
		,time_max = 13
		,val_range = {9,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 14
		,time_max = 15
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 16
		,time_max = 16
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 19
		,time_max = 20
		,val_range = {12,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 21
		,time_max = 21
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = speed
		,time_min = 25
		,time_max = 9999
		,val_range = {15,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 0
		,time_max = 1
		,val_range = {20,23}
		,first_pro = 1000
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 2
		,time_max = 3
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 4
		,time_max = 5
		,val_range = {23,26}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 6
		,time_max = 6
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 7
		,time_max = 8
		,val_range = {26,29}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 9
		,time_max = 10
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 11
		,time_max = 11
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 12
		,time_max = 13
		,val_range = {30,33}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 14
		,time_max = 15
		,val_range = {31,34}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 16
		,time_max = 16
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {34,37}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 19
		,time_max = 20
		,val_range = {36,39}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 21
		,time_max = 21
		,val_range = {37,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 22
		,time_max = 24
		,val_range = {38,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = atk_per
		,time_min = 25
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 0
		,time_max = 1
		,val_range = {8,14}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 2
		,time_max = 3
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 4
		,time_max = 5
		,val_range = {15,20}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 6
		,time_max = 6
		,val_range = {17,22}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 7
		,time_max = 8
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 9
		,time_max = 10
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 11
		,time_max = 11
		,val_range = {24,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 12
		,time_max = 13
		,val_range = {26,31}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 14
		,time_max = 15
		,val_range = {28,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 16
		,time_max = 16
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {33,38}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 19
		,time_max = 20
		,val_range = {35,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 21
		,time_max = 21
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 22
		,time_max = 24
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = cure
		,time_min = 25
		,time_max = 9999
		,val_range = {44,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {20,23}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 2
		,time_max = 3
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 4
		,time_max = 5
		,val_range = {23,26}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {26,29}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 11
		,time_max = 11
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 12
		,time_max = 13
		,val_range = {30,33}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 14
		,time_max = 15
		,val_range = {31,34}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 16
		,time_max = 16
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {34,37}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 19
		,time_max = 20
		,val_range = {36,39}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 21
		,time_max = 21
		,val_range = {37,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {38,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = crit_rate
		,time_min = 25
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_rate
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = hit_magic
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_p
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 203
		,attr = dam_s
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(202) ->   [	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {174,201}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 2
		,time_max = 2
		,val_range = {187,215}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {201,229}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 5
		,time_max = 5
		,val_range = {215,243}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {229,257}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {240,267}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 9
		,time_max = 9
		,val_range = {250,278}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 10
		,time_max = 10
		,val_range = {261,288}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 11
		,time_max = 12
		,val_range = {271,299}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 13
		,time_max = 13
		,val_range = {285,313}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 14
		,time_max = 14
		,val_range = {299,327}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {313,341}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 17
		,time_max = 17
		,val_range = {327,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 18
		,time_max = 19
		,val_range = {337,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk
		,time_min = 20
		,time_max = 9999
		,val_range = {348,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {2118,2456}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 2
		,time_max = 2
		,val_range = {2287,2626}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {2456,2795}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 5
		,time_max = 5
		,val_range = {2626,2965}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {2795,3134}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {2922,3261}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 9
		,time_max = 9
		,val_range = {3049,3388}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 10
		,time_max = 10
		,val_range = {3177,3515}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 11
		,time_max = 12
		,val_range = {3304,3642}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 13
		,time_max = 13
		,val_range = {3473,3812}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 14
		,time_max = 14
		,val_range = {3642,3981}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {3812,4151}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 17
		,time_max = 17
		,val_range = {3981,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 18
		,time_max = 19
		,val_range = {4108,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hp_max
		,time_min = 20
		,time_max = 9999
		,val_range = {4236,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {2,3}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 2
		,time_max = 2
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 5
		,time_max = 5
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {5,6}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 9
		,time_max = 9
		,val_range = {5,6}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 10
		,time_max = 10
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 11
		,time_max = 12
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 13
		,time_max = 13
		,val_range = {7,8}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 14
		,time_max = 14
		,val_range = {7,8}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {8,9}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 17
		,time_max = 17
		,val_range = {8,9}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 18
		,time_max = 19
		,val_range = {9,10}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = speed
		,time_min = 20
		,time_max = 9999
		,val_range = {10,10}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 0
		,time_max = 1
		,val_range = {15,17}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 2
		,time_max = 2
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 3
		,time_max = 4
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 5
		,time_max = 5
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 6
		,time_max = 6
		,val_range = {19,22}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 7
		,time_max = 8
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 9
		,time_max = 9
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 10
		,time_max = 10
		,val_range = {22,24}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 11
		,time_max = 12
		,val_range = {23,25}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 13
		,time_max = 13
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 14
		,time_max = 14
		,val_range = {25,28}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 15
		,time_max = 16
		,val_range = {27,29}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 17
		,time_max = 17
		,val_range = {28,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 18
		,time_max = 19
		,val_range = {29,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = atk_per
		,time_min = 20
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 0
		,time_max = 1
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 2
		,time_max = 2
		,val_range = {11,15}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 3
		,time_max = 4
		,val_range = {12,17}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 5
		,time_max = 5
		,val_range = {14,19}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 6
		,time_max = 6
		,val_range = {16,21}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 7
		,time_max = 8
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 9
		,time_max = 9
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 10
		,time_max = 10
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 11
		,time_max = 12
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 13
		,time_max = 13
		,val_range = {25,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 14
		,time_max = 14
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 15
		,time_max = 16
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 17
		,time_max = 17
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 18
		,time_max = 19
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = cure
		,time_min = 20
		,time_max = 9999
		,val_range = {37,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {15,17}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 2
		,time_max = 2
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 5
		,time_max = 5
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {19,22}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 9
		,time_max = 9
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 10
		,time_max = 10
		,val_range = {22,24}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 11
		,time_max = 12
		,val_range = {23,25}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 13
		,time_max = 13
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 14
		,time_max = 14
		,val_range = {25,28}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {27,29}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 17
		,time_max = 17
		,val_range = {28,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 18
		,time_max = 19
		,val_range = {29,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = crit_rate
		,time_min = 20
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_rate
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = hit_magic
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_p
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 202
		,attr = dam_s
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(201) ->   [	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {145,168}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 2
		,time_max = 2
		,val_range = {156,179}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 3
		,time_max = 3
		,val_range = {168,191}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 4
		,time_max = 4
		,val_range = {179,203}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 5
		,time_max = 5
		,val_range = {191,214}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {200,223}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 7
		,time_max = 7
		,val_range = {208,232}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 8
		,time_max = 8
		,val_range = {217,240}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 9
		,time_max = 9
		,val_range = {226,249}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 10
		,time_max = 10
		,val_range = {237,261}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 11
		,time_max = 11
		,val_range = {249,272}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 12
		,time_max = 12
		,val_range = {261,284}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 13
		,time_max = 13
		,val_range = {272,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 14
		,time_max = 14
		,val_range = {281,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk
		,time_min = 15
		,time_max = 9999
		,val_range = {290,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {1765,2047}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 2
		,time_max = 2
		,val_range = {1906,2188}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 3
		,time_max = 3
		,val_range = {2047,2329}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 4
		,time_max = 4
		,val_range = {2188,2471}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 5
		,time_max = 5
		,val_range = {2329,2612}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {2435,2718}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 7
		,time_max = 7
		,val_range = {2541,2824}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 8
		,time_max = 8
		,val_range = {2647,2929}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 9
		,time_max = 9
		,val_range = {2753,3035}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 10
		,time_max = 10
		,val_range = {2894,3177}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 11
		,time_max = 11
		,val_range = {3035,3318}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 12
		,time_max = 12
		,val_range = {3177,3459}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 13
		,time_max = 13
		,val_range = {3318,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 14
		,time_max = 14
		,val_range = {3424,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hp_max
		,time_min = 15
		,time_max = 9999
		,val_range = {3530,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {1,1}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 2
		,time_max = 2
		,val_range = {1,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 3
		,time_max = 3
		,val_range = {1,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 4
		,time_max = 4
		,val_range = {2,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 5
		,time_max = 5
		,val_range = {2,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {2,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 7
		,time_max = 7
		,val_range = {2,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 8
		,time_max = 8
		,val_range = {3,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 9
		,time_max = 9
		,val_range = {3,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 10
		,time_max = 10
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 11
		,time_max = 11
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 12
		,time_max = 12
		,val_range = {4,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 13
		,time_max = 13
		,val_range = {4,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 14
		,time_max = 14
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = speed
		,time_min = 15
		,time_max = 9999
		,val_range = {5,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 0
		,time_max = 1
		,val_range = {10,11}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 2
		,time_max = 2
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 3
		,time_max = 3
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 4
		,time_max = 4
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 5
		,time_max = 5
		,val_range = {13,14}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 6
		,time_max = 6
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 7
		,time_max = 7
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 8
		,time_max = 8
		,val_range = {15,16}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 9
		,time_max = 9
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 10
		,time_max = 10
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 11
		,time_max = 11
		,val_range = {17,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 12
		,time_max = 12
		,val_range = {18,19}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 13
		,time_max = 13
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 14
		,time_max = 14
		,val_range = {19,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = atk_per
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 2
		,time_max = 2
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 3
		,time_max = 3
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 4
		,time_max = 4
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 5
		,time_max = 5
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 6
		,time_max = 6
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 7
		,time_max = 7
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 8
		,time_max = 8
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 9
		,time_max = 9
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 10
		,time_max = 10
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 11
		,time_max = 11
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 12
		,time_max = 12
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 13
		,time_max = 13
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 14
		,time_max = 14
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = cure
		,time_min = 15
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {10,11}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 2
		,time_max = 2
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 3
		,time_max = 3
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 4
		,time_max = 4
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 5
		,time_max = 5
		,val_range = {13,14}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 7
		,time_max = 7
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 8
		,time_max = 8
		,val_range = {15,16}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 9
		,time_max = 9
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 10
		,time_max = 10
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 11
		,time_max = 11
		,val_range = {17,18}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 12
		,time_max = 12
		,val_range = {18,19}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 13
		,time_max = 13
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 14
		,time_max = 14
		,val_range = {19,20}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = crit_rate
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_rate
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = hit_magic
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_p
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 201
		,attr = dam_s
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(110) ->   [	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 0
		,time_max = 4
		,val_range = {749,868}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 5
		,time_max = 8
		,val_range = {808,928}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 9
		,time_max = 12
		,val_range = {868,988}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 13
		,time_max = 16
		,val_range = {928,1048}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 17
		,time_max = 20
		,val_range = {988,1108}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 21
		,time_max = 24
		,val_range = {1033,1153}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 25
		,time_max = 28
		,val_range = {1078,1198}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 29
		,time_max = 32
		,val_range = {1123,1243}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 33
		,time_max = 36
		,val_range = {1168,1288}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {1228,1348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 41
		,time_max = 44
		,val_range = {1288,1408}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 45
		,time_max = 48
		,val_range = {1348,1468}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 49
		,time_max = 52
		,val_range = {1408,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 53
		,time_max = 59
		,val_range = {1453,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk
		,time_min = 60
		,time_max = 9999
		,val_range = {1498,1498}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 0
		,time_max = 4
		,val_range = {9108,10565}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 5
		,time_max = 8
		,val_range = {9837,11294}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 9
		,time_max = 12
		,val_range = {10565,12023}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 13
		,time_max = 16
		,val_range = {11294,12751}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 17
		,time_max = 20
		,val_range = {12023,13480}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 21
		,time_max = 24
		,val_range = {12569,14027}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 25
		,time_max = 28
		,val_range = {13116,14573}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 29
		,time_max = 32
		,val_range = {13662,15120}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 33
		,time_max = 36
		,val_range = {14209,15666}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {14937,16395}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 41
		,time_max = 44
		,val_range = {15666,17123}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 45
		,time_max = 48
		,val_range = {16395,17852}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 49
		,time_max = 52
		,val_range = {17123,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 53
		,time_max = 59
		,val_range = {17670,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hp_max
		,time_min = 60
		,time_max = 9999
		,val_range = {18217,18217}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 0
		,time_max = 4
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 5
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 9
		,time_max = 12
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 13
		,time_max = 16
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 17
		,time_max = 20
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 21
		,time_max = 24
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 25
		,time_max = 28
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 29
		,time_max = 32
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 33
		,time_max = 36
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 41
		,time_max = 44
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 45
		,time_max = 48
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 49
		,time_max = 52
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 53
		,time_max = 59
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = speed
		,time_min = 60
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 0
		,time_max = 4
		,val_range = {60,69}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 5
		,time_max = 8
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 9
		,time_max = 12
		,val_range = {69,79}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 13
		,time_max = 16
		,val_range = {74,84}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 17
		,time_max = 20
		,val_range = {79,88}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 21
		,time_max = 24
		,val_range = {82,92}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 25
		,time_max = 28
		,val_range = {86,96}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 29
		,time_max = 32
		,val_range = {90,99}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 33
		,time_max = 36
		,val_range = {93,103}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 37
		,time_max = 40
		,val_range = {98,108}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 41
		,time_max = 44
		,val_range = {103,112}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 45
		,time_max = 48
		,val_range = {108,117}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 49
		,time_max = 52
		,val_range = {112,120}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 53
		,time_max = 59
		,val_range = {116,120}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = atk_per
		,time_min = 60
		,time_max = 9999
		,val_range = {120,120}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 0
		,time_max = 4
		,val_range = {20,32}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 5
		,time_max = 8
		,val_range = {30,42}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 9
		,time_max = 12
		,val_range = {35,47}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 13
		,time_max = 16
		,val_range = {40,52}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 17
		,time_max = 20
		,val_range = {45,57}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 21
		,time_max = 24
		,val_range = {50,62}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 25
		,time_max = 28
		,val_range = {55,67}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 29
		,time_max = 32
		,val_range = {60,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 33
		,time_max = 36
		,val_range = {65,77}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 37
		,time_max = 40
		,val_range = {70,82}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 41
		,time_max = 44
		,val_range = {75,87}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 45
		,time_max = 48
		,val_range = {80,92}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 49
		,time_max = 52
		,val_range = {85,97}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 53
		,time_max = 59
		,val_range = {90,100}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = cure
		,time_min = 60
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 0
		,time_max = 4
		,val_range = {110,127}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 5
		,time_max = 8
		,val_range = {118,136}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 9
		,time_max = 12
		,val_range = {127,145}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 13
		,time_max = 16
		,val_range = {136,154}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 17
		,time_max = 20
		,val_range = {145,162}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 21
		,time_max = 24
		,val_range = {151,169}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 25
		,time_max = 28
		,val_range = {158,176}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 29
		,time_max = 32
		,val_range = {165,182}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 33
		,time_max = 36
		,val_range = {171,189}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 37
		,time_max = 40
		,val_range = {180,198}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 41
		,time_max = 44
		,val_range = {189,206}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 45
		,time_max = 48
		,val_range = {198,215}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 49
		,time_max = 52
		,val_range = {206,220}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 53
		,time_max = 59
		,val_range = {213,220}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = crit_ratio
		,time_min = 60
		,time_max = 9999
		,val_range = {220,220}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_rate
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = hit_magic
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_p
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 0
		,time_max = 4
		,val_range = {16,25}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 5
		,time_max = 8
		,val_range = {24,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 9
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 13
		,time_max = 16
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 17
		,time_max = 20
		,val_range = {36,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 21
		,time_max = 24
		,val_range = {40,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 25
		,time_max = 28
		,val_range = {44,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 29
		,time_max = 32
		,val_range = {48,57}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 33
		,time_max = 36
		,val_range = {52,61}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 37
		,time_max = 40
		,val_range = {56,65}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 41
		,time_max = 44
		,val_range = {60,69}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 45
		,time_max = 48
		,val_range = {64,73}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 49
		,time_max = 52
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 53
		,time_max = 59
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 110
		,attr = dam_s
		,time_min = 60
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(109) ->   [	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {624,723}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 4
		,time_max = 7
		,val_range = {673,773}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 8
		,time_max = 11
		,val_range = {723,823}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 12
		,time_max = 14
		,val_range = {773,873}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 15
		,time_max = 18
		,val_range = {823,923}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 19
		,time_max = 22
		,val_range = {861,960}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 23
		,time_max = 25
		,val_range = {898,998}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 26
		,time_max = 29
		,val_range = {936,1035}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 30
		,time_max = 33
		,val_range = {973,1073}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {1023,1123}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {1073,1173}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 41
		,time_max = 44
		,val_range = {1123,1223}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 45
		,time_max = 47
		,val_range = {1173,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 48
		,time_max = 54
		,val_range = {1210,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk
		,time_min = 55
		,time_max = 9999
		,val_range = {1248,1248}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {7590,8804}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 4
		,time_max = 7
		,val_range = {8197,9411}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 8
		,time_max = 11
		,val_range = {8804,10018}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 12
		,time_max = 14
		,val_range = {9411,10626}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 15
		,time_max = 18
		,val_range = {10018,11233}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 19
		,time_max = 22
		,val_range = {10474,11688}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 23
		,time_max = 25
		,val_range = {10929,12144}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 26
		,time_max = 29
		,val_range = {11385,12599}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 30
		,time_max = 33
		,val_range = {11840,13054}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {12447,13662}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {13054,14269}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 41
		,time_max = 44
		,val_range = {13662,14876}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 45
		,time_max = 47
		,val_range = {14269,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 48
		,time_max = 54
		,val_range = {14724,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hp_max
		,time_min = 55
		,time_max = 9999
		,val_range = {15180,15180}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 4
		,time_max = 7
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 8
		,time_max = 11
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 12
		,time_max = 14
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 15
		,time_max = 18
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 19
		,time_max = 22
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 23
		,time_max = 25
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 26
		,time_max = 29
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 30
		,time_max = 33
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 41
		,time_max = 44
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 45
		,time_max = 47
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 48
		,time_max = 54
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = speed
		,time_min = 55
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 0
		,time_max = 3
		,val_range = {50,58}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 4
		,time_max = 7
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 8
		,time_max = 11
		,val_range = {58,66}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 12
		,time_max = 14
		,val_range = {62,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 15
		,time_max = 18
		,val_range = {66,74}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 19
		,time_max = 22
		,val_range = {69,77}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 23
		,time_max = 25
		,val_range = {72,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 26
		,time_max = 29
		,val_range = {75,83}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 30
		,time_max = 33
		,val_range = {78,86}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 34
		,time_max = 36
		,val_range = {82,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 37
		,time_max = 40
		,val_range = {86,94}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 41
		,time_max = 44
		,val_range = {90,98}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 45
		,time_max = 47
		,val_range = {94,100}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 48
		,time_max = 54
		,val_range = {97,100}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = atk_per
		,time_min = 55
		,time_max = 9999
		,val_range = {100,100}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 0
		,time_max = 3
		,val_range = {17,27}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 4
		,time_max = 7
		,val_range = {25,36}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 8
		,time_max = 11
		,val_range = {30,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 12
		,time_max = 14
		,val_range = {34,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 15
		,time_max = 18
		,val_range = {38,49}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 19
		,time_max = 22
		,val_range = {43,53}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 23
		,time_max = 25
		,val_range = {47,57}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 26
		,time_max = 29
		,val_range = {51,61}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 30
		,time_max = 33
		,val_range = {55,66}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 34
		,time_max = 36
		,val_range = {60,70}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 37
		,time_max = 40
		,val_range = {64,74}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 41
		,time_max = 44
		,val_range = {68,79}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 45
		,time_max = 47
		,val_range = {73,83}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 48
		,time_max = 54
		,val_range = {77,86}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = cure
		,time_min = 55
		,time_max = 9999
		,val_range = {86,86}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 0
		,time_max = 3
		,val_range = {95,110}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 4
		,time_max = 7
		,val_range = {102,117}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 8
		,time_max = 11
		,val_range = {110,125}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 12
		,time_max = 14
		,val_range = {117,133}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 15
		,time_max = 18
		,val_range = {125,140}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 19
		,time_max = 22
		,val_range = {131,146}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 23
		,time_max = 25
		,val_range = {136,152}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 26
		,time_max = 29
		,val_range = {142,157}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 30
		,time_max = 33
		,val_range = {148,163}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 34
		,time_max = 36
		,val_range = {155,171}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 37
		,time_max = 40
		,val_range = {163,178}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 41
		,time_max = 44
		,val_range = {171,186}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 45
		,time_max = 47
		,val_range = {178,190}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 48
		,time_max = 54
		,val_range = {184,190}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = crit_ratio
		,time_min = 55
		,time_max = 9999
		,val_range = {190,190}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_rate
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = hit_magic
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_p
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 0
		,time_max = 3
		,val_range = {12,19}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 4
		,time_max = 7
		,val_range = {18,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 8
		,time_max = 11
		,val_range = {21,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 12
		,time_max = 14
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 15
		,time_max = 18
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 19
		,time_max = 22
		,val_range = {30,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 23
		,time_max = 25
		,val_range = {33,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 26
		,time_max = 29
		,val_range = {36,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 30
		,time_max = 33
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 34
		,time_max = 36
		,val_range = {42,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 37
		,time_max = 40
		,val_range = {45,52}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 41
		,time_max = 44
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 45
		,time_max = 47
		,val_range = {51,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 48
		,time_max = 54
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 109
		,attr = dam_s
		,time_min = 55
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(108) ->   [	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {520,603}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 4
		,time_max = 6
		,val_range = {561,644}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 7
		,time_max = 10
		,val_range = {603,686}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 11
		,time_max = 13
		,val_range = {644,728}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 14
		,time_max = 16
		,val_range = {686,769}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 17
		,time_max = 20
		,val_range = {717,800}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 21
		,time_max = 23
		,val_range = {748,832}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 24
		,time_max = 26
		,val_range = {780,863}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 27
		,time_max = 30
		,val_range = {811,894}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 31
		,time_max = 33
		,val_range = {852,936}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {894,977}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 37
		,time_max = 40
		,val_range = {936,1019}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 41
		,time_max = 43
		,val_range = {977,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 44
		,time_max = 49
		,val_range = {1008,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk
		,time_min = 50
		,time_max = 9999
		,val_range = {1040,1040}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {6325,7337}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 4
		,time_max = 6
		,val_range = {6831,7843}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 7
		,time_max = 10
		,val_range = {7337,8349}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 11
		,time_max = 13
		,val_range = {7843,8855}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 14
		,time_max = 16
		,val_range = {8349,9361}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 17
		,time_max = 20
		,val_range = {8728,9740}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 21
		,time_max = 23
		,val_range = {9108,10120}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 24
		,time_max = 26
		,val_range = {9487,10499}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 27
		,time_max = 30
		,val_range = {9867,10879}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 31
		,time_max = 33
		,val_range = {10373,11385}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {10879,11891}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 37
		,time_max = 40
		,val_range = {11385,12397}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 41
		,time_max = 43
		,val_range = {11891,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 44
		,time_max = 49
		,val_range = {12270,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hp_max
		,time_min = 50
		,time_max = 9999
		,val_range = {12650,12650}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 4
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 7
		,time_max = 10
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 11
		,time_max = 13
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 14
		,time_max = 16
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 17
		,time_max = 20
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 21
		,time_max = 23
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 24
		,time_max = 26
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 27
		,time_max = 30
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 31
		,time_max = 33
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 37
		,time_max = 40
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 41
		,time_max = 43
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 44
		,time_max = 49
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = speed
		,time_min = 50
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 0
		,time_max = 3
		,val_range = {45,52}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 4
		,time_max = 6
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 7
		,time_max = 10
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 11
		,time_max = 13
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 14
		,time_max = 16
		,val_range = {59,66}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 17
		,time_max = 20
		,val_range = {62,69}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 21
		,time_max = 23
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 24
		,time_max = 26
		,val_range = {67,74}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 27
		,time_max = 30
		,val_range = {70,77}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 31
		,time_max = 33
		,val_range = {73,81}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 34
		,time_max = 36
		,val_range = {77,84}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 37
		,time_max = 40
		,val_range = {81,88}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 41
		,time_max = 43
		,val_range = {84,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 44
		,time_max = 49
		,val_range = {87,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = atk_per
		,time_min = 50
		,time_max = 9999
		,val_range = {90,90}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 0
		,time_max = 3
		,val_range = {15,25}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 4
		,time_max = 6
		,val_range = {23,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 7
		,time_max = 10
		,val_range = {27,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 11
		,time_max = 13
		,val_range = {31,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 14
		,time_max = 16
		,val_range = {35,45}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 17
		,time_max = 20
		,val_range = {39,48}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 21
		,time_max = 23
		,val_range = {43,52}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 24
		,time_max = 26
		,val_range = {47,56}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 27
		,time_max = 30
		,val_range = {51,60}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 31
		,time_max = 33
		,val_range = {55,64}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 34
		,time_max = 36
		,val_range = {59,68}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 37
		,time_max = 40
		,val_range = {63,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 41
		,time_max = 43
		,val_range = {67,76}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 44
		,time_max = 49
		,val_range = {71,79}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = cure
		,time_min = 50
		,time_max = 9999
		,val_range = {79,79}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 0
		,time_max = 3
		,val_range = {85,98}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 4
		,time_max = 6
		,val_range = {91,105}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 7
		,time_max = 10
		,val_range = {98,112}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 11
		,time_max = 13
		,val_range = {105,119}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 14
		,time_max = 16
		,val_range = {112,125}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 17
		,time_max = 20
		,val_range = {117,130}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 21
		,time_max = 23
		,val_range = {122,136}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 24
		,time_max = 26
		,val_range = {127,141}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 27
		,time_max = 30
		,val_range = {132,146}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 31
		,time_max = 33
		,val_range = {139,153}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 34
		,time_max = 36
		,val_range = {146,159}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 37
		,time_max = 40
		,val_range = {153,166}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 41
		,time_max = 43
		,val_range = {159,170}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 44
		,time_max = 49
		,val_range = {164,170}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = crit_ratio
		,time_min = 50
		,time_max = 9999
		,val_range = {170,170}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_rate
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = hit_magic
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_p
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 0
		,time_max = 3
		,val_range = {11,17}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 4
		,time_max = 6
		,val_range = {16,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 7
		,time_max = 10
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 11
		,time_max = 13
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 14
		,time_max = 16
		,val_range = {24,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 17
		,time_max = 20
		,val_range = {27,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 21
		,time_max = 23
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 24
		,time_max = 26
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 27
		,time_max = 30
		,val_range = {35,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 31
		,time_max = 33
		,val_range = {38,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 34
		,time_max = 36
		,val_range = {41,47}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 37
		,time_max = 40
		,val_range = {44,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 41
		,time_max = 43
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 44
		,time_max = 49
		,val_range = {49,55}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 108
		,attr = dam_s
		,time_min = 50
		,time_max = 9999
		,val_range = {55,55}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(107) ->   [	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 0
		,time_max = 3
		,val_range = {433,502}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 4
		,time_max = 6
		,val_range = {467,536}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 7
		,time_max = 9
		,val_range = {502,571}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 10
		,time_max = 12
		,val_range = {536,606}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 13
		,time_max = 15
		,val_range = {571,640}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 16
		,time_max = 18
		,val_range = {597,666}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {623,692}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {649,718}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 25
		,time_max = 27
		,val_range = {675,744}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 28
		,time_max = 30
		,val_range = {710,779}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 31
		,time_max = 33
		,val_range = {744,814}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 34
		,time_max = 36
		,val_range = {779,848}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 37
		,time_max = 39
		,val_range = {814,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 40
		,time_max = 44
		,val_range = {840,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk
		,time_min = 45
		,time_max = 9999
		,val_range = {866,866}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 0
		,time_max = 3
		,val_range = {5271,6114}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 4
		,time_max = 6
		,val_range = {5692,6536}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 7
		,time_max = 9
		,val_range = {6114,6957}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 10
		,time_max = 12
		,val_range = {6536,7379}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 13
		,time_max = 15
		,val_range = {6957,7801}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 16
		,time_max = 18
		,val_range = {7273,8117}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {7590,8433}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {7906,8749}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 25
		,time_max = 27
		,val_range = {8222,9066}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 28
		,time_max = 30
		,val_range = {8644,9487}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 31
		,time_max = 33
		,val_range = {9066,9909}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 34
		,time_max = 36
		,val_range = {9487,10331}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 37
		,time_max = 39
		,val_range = {9909,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 40
		,time_max = 44
		,val_range = {10225,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hp_max
		,time_min = 45
		,time_max = 9999
		,val_range = {10542,10542}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 0
		,time_max = 3
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 4
		,time_max = 6
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 7
		,time_max = 9
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 10
		,time_max = 12
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 13
		,time_max = 15
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 16
		,time_max = 18
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 25
		,time_max = 27
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 28
		,time_max = 30
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 31
		,time_max = 33
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 34
		,time_max = 36
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 37
		,time_max = 39
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 40
		,time_max = 44
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = speed
		,time_min = 45
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 0
		,time_max = 3
		,val_range = {40,46}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 4
		,time_max = 6
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 7
		,time_max = 9
		,val_range = {46,52}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 10
		,time_max = 12
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 13
		,time_max = 15
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 16
		,time_max = 18
		,val_range = {55,61}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 19
		,time_max = 21
		,val_range = {57,64}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 22
		,time_max = 24
		,val_range = {60,66}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 25
		,time_max = 27
		,val_range = {62,68}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 28
		,time_max = 30
		,val_range = {65,72}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 31
		,time_max = 33
		,val_range = {68,75}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 34
		,time_max = 36
		,val_range = {72,78}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 37
		,time_max = 39
		,val_range = {75,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 40
		,time_max = 44
		,val_range = {77,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = atk_per
		,time_min = 45
		,time_max = 9999
		,val_range = {80,80}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 0
		,time_max = 3
		,val_range = {14,23}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 4
		,time_max = 6
		,val_range = {21,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 7
		,time_max = 9
		,val_range = {25,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 10
		,time_max = 12
		,val_range = {28,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 13
		,time_max = 15
		,val_range = {32,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 16
		,time_max = 18
		,val_range = {36,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 19
		,time_max = 21
		,val_range = {39,48}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 22
		,time_max = 24
		,val_range = {43,51}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 25
		,time_max = 27
		,val_range = {46,55}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 28
		,time_max = 30
		,val_range = {50,59}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 31
		,time_max = 33
		,val_range = {54,62}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 34
		,time_max = 36
		,val_range = {57,66}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 37
		,time_max = 39
		,val_range = {61,69}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 40
		,time_max = 44
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = cure
		,time_min = 45
		,time_max = 9999
		,val_range = {72,72}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 0
		,time_max = 3
		,val_range = {75,87}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 4
		,time_max = 6
		,val_range = {81,93}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 7
		,time_max = 9
		,val_range = {87,99}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 10
		,time_max = 12
		,val_range = {93,105}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 13
		,time_max = 15
		,val_range = {99,111}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 16
		,time_max = 18
		,val_range = {103,115}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 19
		,time_max = 21
		,val_range = {108,120}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 22
		,time_max = 24
		,val_range = {112,124}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 25
		,time_max = 27
		,val_range = {117,129}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 28
		,time_max = 30
		,val_range = {123,135}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 31
		,time_max = 33
		,val_range = {129,141}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 34
		,time_max = 36
		,val_range = {135,147}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 37
		,time_max = 39
		,val_range = {141,150}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 40
		,time_max = 44
		,val_range = {145,150}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = crit_ratio
		,time_min = 45
		,time_max = 9999
		,val_range = {150,150}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_rate
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = hit_magic
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_p
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 0
		,time_max = 3
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 4
		,time_max = 6
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 7
		,time_max = 9
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 10
		,time_max = 12
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 13
		,time_max = 15
		,val_range = {22,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 16
		,time_max = 18
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 19
		,time_max = 21
		,val_range = {27,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 22
		,time_max = 24
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 25
		,time_max = 27
		,val_range = {32,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 28
		,time_max = 30
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 31
		,time_max = 33
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 34
		,time_max = 36
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 37
		,time_max = 39
		,val_range = {42,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 40
		,time_max = 44
		,val_range = {45,50}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 107
		,attr = dam_s
		,time_min = 45
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(106) ->   [	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {361,418}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 3
		,time_max = 5
		,val_range = {389,447}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 6
		,time_max = 8
		,val_range = {418,476}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {447,505}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 11
		,time_max = 13
		,val_range = {476,534}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 14
		,time_max = 16
		,val_range = {498,555}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {519,577}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {541,599}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {563,620}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 25
		,time_max = 26
		,val_range = {592,649}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 27
		,time_max = 29
		,val_range = {620,678}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 30
		,time_max = 32
		,val_range = {649,707}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 33
		,time_max = 34
		,val_range = {678,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 35
		,time_max = 39
		,val_range = {700,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk
		,time_min = 40
		,time_max = 9999
		,val_range = {722,722}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {4392,5095}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 3
		,time_max = 5
		,val_range = {4743,5446}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 6
		,time_max = 8
		,val_range = {5095,5798}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {5446,6149}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 11
		,time_max = 13
		,val_range = {5798,6500}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 14
		,time_max = 16
		,val_range = {6061,6764}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {6325,7028}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {6588,7291}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {6852,7555}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 25
		,time_max = 26
		,val_range = {7203,7906}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 27
		,time_max = 29
		,val_range = {7555,8257}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 30
		,time_max = 32
		,val_range = {7906,8609}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 33
		,time_max = 34
		,val_range = {8257,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 35
		,time_max = 39
		,val_range = {8521,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hp_max
		,time_min = 40
		,time_max = 9999
		,val_range = {8785,8785}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 3
		,time_max = 5
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 6
		,time_max = 8
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 11
		,time_max = 13
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 14
		,time_max = 16
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 25
		,time_max = 26
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 27
		,time_max = 29
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 30
		,time_max = 32
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 33
		,time_max = 34
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 35
		,time_max = 39
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = speed
		,time_min = 40
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 0
		,time_max = 2
		,val_range = {35,40}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 3
		,time_max = 5
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 6
		,time_max = 8
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 9
		,time_max = 10
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 11
		,time_max = 13
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 14
		,time_max = 16
		,val_range = {48,53}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {50,56}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 19
		,time_max = 21
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 22
		,time_max = 24
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 25
		,time_max = 26
		,val_range = {57,63}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 27
		,time_max = 29
		,val_range = {60,65}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 30
		,time_max = 32
		,val_range = {63,68}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 33
		,time_max = 34
		,val_range = {65,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 35
		,time_max = 39
		,val_range = {67,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = atk_per
		,time_min = 40
		,time_max = 9999
		,val_range = {70,70}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 0
		,time_max = 2
		,val_range = {13,20}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 3
		,time_max = 5
		,val_range = {19,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 6
		,time_max = 8
		,val_range = {22,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 9
		,time_max = 10
		,val_range = {26,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 11
		,time_max = 13
		,val_range = {29,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 14
		,time_max = 16
		,val_range = {32,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {35,43}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 19
		,time_max = 21
		,val_range = {39,46}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 22
		,time_max = 24
		,val_range = {42,50}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 25
		,time_max = 26
		,val_range = {45,53}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 27
		,time_max = 29
		,val_range = {48,56}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 30
		,time_max = 32
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 33
		,time_max = 34
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 35
		,time_max = 39
		,val_range = {58,65}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = cure
		,time_min = 40
		,time_max = 9999
		,val_range = {65,65}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 0
		,time_max = 2
		,val_range = {65,75}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 3
		,time_max = 5
		,val_range = {70,80}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 6
		,time_max = 8
		,val_range = {75,85}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 9
		,time_max = 10
		,val_range = {80,91}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 11
		,time_max = 13
		,val_range = {85,96}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 14
		,time_max = 16
		,val_range = {89,100}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 17
		,time_max = 18
		,val_range = {93,104}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 19
		,time_max = 21
		,val_range = {97,107}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 22
		,time_max = 24
		,val_range = {101,111}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 25
		,time_max = 26
		,val_range = {106,117}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 27
		,time_max = 29
		,val_range = {111,122}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 30
		,time_max = 32
		,val_range = {117,127}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 33
		,time_max = 34
		,val_range = {122,130}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 35
		,time_max = 39
		,val_range = {126,130}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = crit_ratio
		,time_min = 40
		,time_max = 9999
		,val_range = {130,130}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_rate
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = hit_magic
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_p
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 0
		,time_max = 2
		,val_range = {9,14}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 3
		,time_max = 5
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 6
		,time_max = 8
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 9
		,time_max = 10
		,val_range = {18,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 11
		,time_max = 13
		,val_range = {20,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 14
		,time_max = 16
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {24,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 19
		,time_max = 21
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 22
		,time_max = 24
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 25
		,time_max = 26
		,val_range = {31,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 27
		,time_max = 29
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 30
		,time_max = 32
		,val_range = {36,41}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 33
		,time_max = 34
		,val_range = {38,43}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 35
		,time_max = 39
		,val_range = {40,45}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 106
		,attr = dam_s
		,time_min = 40
		,time_max = 9999
		,val_range = {45,45}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(105) ->   [	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {301,349}
		,first_pro = 1000
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {325,373}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 5
		,time_max = 7
		,val_range = {349,397}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 8
		,time_max = 9
		,val_range = {373,421}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 10
		,time_max = 11
		,val_range = {397,445}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 12
		,time_max = 14
		,val_range = {415,463}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {433,481}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {451,499}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 19
		,time_max = 21
		,val_range = {469,517}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 22
		,time_max = 23
		,val_range = {493,541}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 24
		,time_max = 25
		,val_range = {517,565}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 26
		,time_max = 28
		,val_range = {541,589}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 29
		,time_max = 30
		,val_range = {565,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 31
		,time_max = 34
		,val_range = {583,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk
		,time_min = 35
		,time_max = 9999
		,val_range = {602,602}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {3660,4246}
		,first_pro = 1000
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {3953,4539}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 5
		,time_max = 7
		,val_range = {4246,4831}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 8
		,time_max = 9
		,val_range = {4539,5124}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 10
		,time_max = 11
		,val_range = {4831,5417}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 12
		,time_max = 14
		,val_range = {5051,5637}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {5271,5856}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {5490,6076}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 19
		,time_max = 21
		,val_range = {5710,6296}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 22
		,time_max = 23
		,val_range = {6003,6588}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 24
		,time_max = 25
		,val_range = {6296,6881}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 26
		,time_max = 28
		,val_range = {6588,7174}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 29
		,time_max = 30
		,val_range = {6881,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 31
		,time_max = 34
		,val_range = {7101,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hp_max
		,time_min = 35
		,time_max = 9999
		,val_range = {7321,7321}
		,first_pro = 0
		,reset_pro = 210
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 5
		,time_max = 7
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 8
		,time_max = 9
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 10
		,time_max = 11
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 12
		,time_max = 14
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 19
		,time_max = 21
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 22
		,time_max = 23
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 24
		,time_max = 25
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 26
		,time_max = 28
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 29
		,time_max = 30
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 31
		,time_max = 34
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = speed
		,time_min = 35
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 20
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 0
		,time_max = 2
		,val_range = {30,34}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 3
		,time_max = 4
		,val_range = {32,37}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 5
		,time_max = 7
		,val_range = {34,39}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 8
		,time_max = 9
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 10
		,time_max = 11
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 12
		,time_max = 14
		,val_range = {41,46}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 15
		,time_max = 16
		,val_range = {43,48}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 19
		,time_max = 21
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 22
		,time_max = 23
		,val_range = {49,54}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 24
		,time_max = 25
		,val_range = {51,56}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 26
		,time_max = 28
		,val_range = {54,58}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 29
		,time_max = 30
		,val_range = {56,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 31
		,time_max = 34
		,val_range = {58,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = atk_per
		,time_min = 35
		,time_max = 9999
		,val_range = {60,60}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 0
		,time_max = 2
		,val_range = {11,18}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 3
		,time_max = 4
		,val_range = {17,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 5
		,time_max = 7
		,val_range = {20,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 8
		,time_max = 9
		,val_range = {23,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 10
		,time_max = 11
		,val_range = {26,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 12
		,time_max = 14
		,val_range = {29,35}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 15
		,time_max = 16
		,val_range = {31,38}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {34,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 19
		,time_max = 21
		,val_range = {37,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 22
		,time_max = 23
		,val_range = {40,47}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 24
		,time_max = 25
		,val_range = {43,50}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 26
		,time_max = 28
		,val_range = {46,53}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 29
		,time_max = 30
		,val_range = {49,56}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 31
		,time_max = 34
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = cure
		,time_min = 35
		,time_max = 9999
		,val_range = {58,58}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 0
		,time_max = 2
		,val_range = {55,63}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 3
		,time_max = 4
		,val_range = {59,68}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 5
		,time_max = 7
		,val_range = {63,72}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 8
		,time_max = 9
		,val_range = {68,77}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 10
		,time_max = 11
		,val_range = {72,81}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 12
		,time_max = 14
		,val_range = {75,84}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 15
		,time_max = 16
		,val_range = {79,88}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 17
		,time_max = 18
		,val_range = {82,91}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 19
		,time_max = 21
		,val_range = {85,94}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 22
		,time_max = 23
		,val_range = {90,99}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 24
		,time_max = 25
		,val_range = {94,103}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 26
		,time_max = 28
		,val_range = {99,107}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 29
		,time_max = 30
		,val_range = {103,110}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 31
		,time_max = 34
		,val_range = {106,110}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = crit_ratio
		,time_min = 35
		,time_max = 9999
		,val_range = {110,110}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_rate
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = hit_magic
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_p
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 0
		,time_max = 2
		,val_range = {8,12}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 3
		,time_max = 4
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 5
		,time_max = 7
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 8
		,time_max = 9
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 10
		,time_max = 11
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 12
		,time_max = 14
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 15
		,time_max = 16
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 19
		,time_max = 21
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 22
		,time_max = 23
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 24
		,time_max = 25
		,val_range = {30,34}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 26
		,time_max = 28
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 29
		,time_max = 30
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 31
		,time_max = 34
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 105
		,attr = dam_s
		,time_min = 35
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(104) ->   [	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 0
		,time_max = 2
		,val_range = {250,290}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {270,310}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 5
		,time_max = 6
		,val_range = {290,330}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {310,350}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {330,370}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 11
		,time_max = 12
		,val_range = {345,385}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 13
		,time_max = 14
		,val_range = {360,400}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {375,415}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {390,430}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 19
		,time_max = 20
		,val_range = {410,450}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 21
		,time_max = 22
		,val_range = {430,470}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 23
		,time_max = 24
		,val_range = {450,490}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 25
		,time_max = 26
		,val_range = {470,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 27
		,time_max = 29
		,val_range = {485,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk
		,time_min = 30
		,time_max = 9999
		,val_range = {501,501}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 0
		,time_max = 2
		,val_range = {3050,3538}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {3294,3782}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 5
		,time_max = 6
		,val_range = {3538,4026}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {3782,4270}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {4026,4514}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 11
		,time_max = 12
		,val_range = {4209,4697}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 13
		,time_max = 14
		,val_range = {4392,4880}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {4575,5063}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {4758,5246}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 19
		,time_max = 20
		,val_range = {5002,5490}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 21
		,time_max = 22
		,val_range = {5246,5734}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 23
		,time_max = 24
		,val_range = {5490,5978}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 25
		,time_max = 26
		,val_range = {5734,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 27
		,time_max = 29
		,val_range = {5917,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hp_max
		,time_min = 30
		,time_max = 9999
		,val_range = {6100,6100}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 0
		,time_max = 2
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 5
		,time_max = 6
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 11
		,time_max = 12
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 13
		,time_max = 14
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 19
		,time_max = 20
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 21
		,time_max = 22
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 23
		,time_max = 24
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 25
		,time_max = 26
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 27
		,time_max = 29
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = speed
		,time_min = 30
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 0
		,time_max = 2
		,val_range = {25,29}
		,first_pro = 1000
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 3
		,time_max = 4
		,val_range = {27,31}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 5
		,time_max = 6
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 7
		,time_max = 8
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 9
		,time_max = 10
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 11
		,time_max = 12
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 13
		,time_max = 14
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 15
		,time_max = 16
		,val_range = {37,41}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {39,43}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 19
		,time_max = 20
		,val_range = {41,45}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 21
		,time_max = 22
		,val_range = {43,47}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 23
		,time_max = 24
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 25
		,time_max = 26
		,val_range = {47,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 27
		,time_max = 29
		,val_range = {48,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = atk_per
		,time_min = 30
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 0
		,time_max = 2
		,val_range = {10,16}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 3
		,time_max = 4
		,val_range = {15,21}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 5
		,time_max = 6
		,val_range = {17,23}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 7
		,time_max = 8
		,val_range = {20,26}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 9
		,time_max = 10
		,val_range = {22,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 11
		,time_max = 12
		,val_range = {25,31}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 13
		,time_max = 14
		,val_range = {28,34}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 15
		,time_max = 16
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {33,39}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 19
		,time_max = 20
		,val_range = {35,41}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 21
		,time_max = 22
		,val_range = {38,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 23
		,time_max = 24
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 25
		,time_max = 26
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 27
		,time_max = 29
		,val_range = {45,51}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = cure
		,time_min = 30
		,time_max = 9999
		,val_range = {51,51}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 0
		,time_max = 2
		,val_range = {45,52}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 3
		,time_max = 4
		,val_range = {48,55}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 5
		,time_max = 6
		,val_range = {52,59}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 7
		,time_max = 8
		,val_range = {55,63}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 9
		,time_max = 10
		,val_range = {59,66}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 11
		,time_max = 12
		,val_range = {62,69}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 13
		,time_max = 14
		,val_range = {64,72}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 15
		,time_max = 16
		,val_range = {67,74}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 17
		,time_max = 18
		,val_range = {70,77}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 19
		,time_max = 20
		,val_range = {73,81}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 21
		,time_max = 22
		,val_range = {77,84}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 23
		,time_max = 24
		,val_range = {81,88}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 25
		,time_max = 26
		,val_range = {84,90}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 27
		,time_max = 29
		,val_range = {87,90}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = crit_ratio
		,time_min = 30
		,time_max = 9999
		,val_range = {90,90}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_rate
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = hit_magic
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_p
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 0
		,time_max = 2
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 3
		,time_max = 4
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 5
		,time_max = 6
		,val_range = {12,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 7
		,time_max = 8
		,val_range = {14,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 9
		,time_max = 10
		,val_range = {15,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 11
		,time_max = 12
		,val_range = {17,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 13
		,time_max = 14
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 15
		,time_max = 16
		,val_range = {21,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 19
		,time_max = 20
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 21
		,time_max = 22
		,val_range = {26,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 23
		,time_max = 24
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 25
		,time_max = 26
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 27
		,time_max = 29
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 104
		,attr = dam_s
		,time_min = 30
		,time_max = 9999
		,val_range = {35,35}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(103) ->   [	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {209,242}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 2
		,time_max = 3
		,val_range = {225,259}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 4
		,time_max = 5
		,val_range = {242,275}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {259,292}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {275,309}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 9
		,time_max = 10
		,val_range = {288,321}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 11
		,time_max = 11
		,val_range = {300,334}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 12
		,time_max = 13
		,val_range = {313,346}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 14
		,time_max = 15
		,val_range = {326,359}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 16
		,time_max = 16
		,val_range = {342,376}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 17
		,time_max = 18
		,val_range = {359,392}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 19
		,time_max = 20
		,val_range = {376,409}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 21
		,time_max = 21
		,val_range = {392,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 22
		,time_max = 24
		,val_range = {405,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk
		,time_min = 25
		,time_max = 9999
		,val_range = {418,418}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {2542,2948}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 2
		,time_max = 3
		,val_range = {2745,3152}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 4
		,time_max = 5
		,val_range = {2948,3355}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {3152,3558}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {3355,3762}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 9
		,time_max = 10
		,val_range = {3507,3914}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 11
		,time_max = 11
		,val_range = {3660,4067}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 12
		,time_max = 13
		,val_range = {3813,4219}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 14
		,time_max = 15
		,val_range = {3965,4372}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 16
		,time_max = 16
		,val_range = {4168,4575}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 17
		,time_max = 18
		,val_range = {4372,4778}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 19
		,time_max = 20
		,val_range = {4575,4982}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 21
		,time_max = 21
		,val_range = {4778,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 22
		,time_max = 24
		,val_range = {4931,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hp_max
		,time_min = 25
		,time_max = 9999
		,val_range = {5084,5084}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {3,4}
		,first_pro = 1000
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 2
		,time_max = 3
		,val_range = {4,6}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 4
		,time_max = 5
		,val_range = {5,7}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 9
		,time_max = 10
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 11
		,time_max = 11
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 12
		,time_max = 13
		,val_range = {9,10}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 14
		,time_max = 15
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 16
		,time_max = 16
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 17
		,time_max = 18
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 19
		,time_max = 20
		,val_range = {12,13}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 21
		,time_max = 21
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 22
		,time_max = 24
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = speed
		,time_min = 25
		,time_max = 9999
		,val_range = {15,15}
		,first_pro = 0
		,reset_pro = 23
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 0
		,time_max = 1
		,val_range = {20,23}
		,first_pro = 1000
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 2
		,time_max = 3
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 4
		,time_max = 5
		,val_range = {23,26}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 6
		,time_max = 6
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 7
		,time_max = 8
		,val_range = {26,29}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 9
		,time_max = 10
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 11
		,time_max = 11
		,val_range = {28,32}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 12
		,time_max = 13
		,val_range = {30,33}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 14
		,time_max = 15
		,val_range = {31,34}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 16
		,time_max = 16
		,val_range = {32,36}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 17
		,time_max = 18
		,val_range = {34,37}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 19
		,time_max = 20
		,val_range = {36,39}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 21
		,time_max = 21
		,val_range = {37,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 22
		,time_max = 24
		,val_range = {38,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = atk_per
		,time_min = 25
		,time_max = 9999
		,val_range = {40,40}
		,first_pro = 0
		,reset_pro = 45
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 0
		,time_max = 1
		,val_range = {8,14}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 2
		,time_max = 3
		,val_range = {13,18}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 4
		,time_max = 5
		,val_range = {15,20}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 6
		,time_max = 6
		,val_range = {17,22}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 7
		,time_max = 8
		,val_range = {19,25}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 9
		,time_max = 10
		,val_range = {22,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 11
		,time_max = 11
		,val_range = {24,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 12
		,time_max = 13
		,val_range = {26,31}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 14
		,time_max = 15
		,val_range = {28,33}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 16
		,time_max = 16
		,val_range = {30,36}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 17
		,time_max = 18
		,val_range = {33,38}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 19
		,time_max = 20
		,val_range = {35,40}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 21
		,time_max = 21
		,val_range = {37,42}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 22
		,time_max = 24
		,val_range = {39,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = cure
		,time_min = 25
		,time_max = 9999
		,val_range = {44,44}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 0
		,time_max = 1
		,val_range = {35,40}
		,first_pro = 1000
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 2
		,time_max = 3
		,val_range = {37,43}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 4
		,time_max = 5
		,val_range = {40,46}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 6
		,time_max = 6
		,val_range = {43,49}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 7
		,time_max = 8
		,val_range = {46,51}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 9
		,time_max = 10
		,val_range = {48,53}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 11
		,time_max = 11
		,val_range = {50,56}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 12
		,time_max = 13
		,val_range = {52,58}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 14
		,time_max = 15
		,val_range = {54,60}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 16
		,time_max = 16
		,val_range = {57,63}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 17
		,time_max = 18
		,val_range = {60,65}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 19
		,time_max = 20
		,val_range = {63,68}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 21
		,time_max = 21
		,val_range = {65,70}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 22
		,time_max = 24
		,val_range = {67,70}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = crit_ratio
		,time_min = 25
		,time_max = 9999
		,val_range = {70,70}
		,first_pro = 0
		,reset_pro = 30
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_rate
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 135
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = hit_magic
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 127
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_p
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 2
		,time_max = 3
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 4
		,time_max = 5
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 6
		,time_max = 6
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 7
		,time_max = 8
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 9
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 11
		,time_max = 11
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 12
		,time_max = 13
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 14
		,time_max = 15
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 16
		,time_max = 16
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 17
		,time_max = 18
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 19
		,time_max = 20
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 21
		,time_max = 21
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 22
		,time_max = 24
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 103
		,attr = dam_s
		,time_min = 25
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(102) ->   [	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {174,201}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 2
		,time_max = 2
		,val_range = {187,215}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 3
		,time_max = 4
		,val_range = {201,229}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 5
		,time_max = 5
		,val_range = {215,243}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {229,257}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 7
		,time_max = 8
		,val_range = {240,267}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 9
		,time_max = 9
		,val_range = {250,278}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 10
		,time_max = 10
		,val_range = {261,288}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 11
		,time_max = 12
		,val_range = {271,299}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 13
		,time_max = 13
		,val_range = {285,313}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 14
		,time_max = 14
		,val_range = {299,327}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 15
		,time_max = 16
		,val_range = {313,341}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 17
		,time_max = 17
		,val_range = {327,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 18
		,time_max = 19
		,val_range = {337,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk
		,time_min = 20
		,time_max = 9999
		,val_range = {348,348}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {2118,2456}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 2
		,time_max = 2
		,val_range = {2287,2626}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 3
		,time_max = 4
		,val_range = {2456,2795}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 5
		,time_max = 5
		,val_range = {2626,2965}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {2795,3134}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 7
		,time_max = 8
		,val_range = {2922,3261}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 9
		,time_max = 9
		,val_range = {3049,3388}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 10
		,time_max = 10
		,val_range = {3177,3515}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 11
		,time_max = 12
		,val_range = {3304,3642}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 13
		,time_max = 13
		,val_range = {3473,3812}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 14
		,time_max = 14
		,val_range = {3642,3981}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 15
		,time_max = 16
		,val_range = {3812,4151}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 17
		,time_max = 17
		,val_range = {3981,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 18
		,time_max = 19
		,val_range = {4108,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hp_max
		,time_min = 20
		,time_max = 9999
		,val_range = {4236,4236}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {2,3}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 2
		,time_max = 2
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 3
		,time_max = 4
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 5
		,time_max = 5
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 7
		,time_max = 8
		,val_range = {5,6}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 9
		,time_max = 9
		,val_range = {5,6}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 10
		,time_max = 10
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 11
		,time_max = 12
		,val_range = {6,7}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 13
		,time_max = 13
		,val_range = {7,8}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 14
		,time_max = 14
		,val_range = {7,8}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 15
		,time_max = 16
		,val_range = {8,9}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 17
		,time_max = 17
		,val_range = {8,9}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 18
		,time_max = 19
		,val_range = {9,10}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = speed
		,time_min = 20
		,time_max = 9999
		,val_range = {10,10}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 0
		,time_max = 1
		,val_range = {15,17}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 2
		,time_max = 2
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 3
		,time_max = 4
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 5
		,time_max = 5
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 6
		,time_max = 6
		,val_range = {19,22}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 7
		,time_max = 8
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 9
		,time_max = 9
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 10
		,time_max = 10
		,val_range = {22,24}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 11
		,time_max = 12
		,val_range = {23,25}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 13
		,time_max = 13
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 14
		,time_max = 14
		,val_range = {25,28}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 15
		,time_max = 16
		,val_range = {27,29}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 17
		,time_max = 17
		,val_range = {28,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 18
		,time_max = 19
		,val_range = {29,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = atk_per
		,time_min = 20
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 0
		,time_max = 1
		,val_range = {7,11}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 2
		,time_max = 2
		,val_range = {11,15}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 3
		,time_max = 4
		,val_range = {12,17}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 5
		,time_max = 5
		,val_range = {14,19}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 6
		,time_max = 6
		,val_range = {16,21}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 7
		,time_max = 8
		,val_range = {18,22}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 9
		,time_max = 9
		,val_range = {20,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 10
		,time_max = 10
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 11
		,time_max = 12
		,val_range = {24,28}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 13
		,time_max = 13
		,val_range = {25,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 14
		,time_max = 14
		,val_range = {27,32}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 15
		,time_max = 16
		,val_range = {29,34}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 17
		,time_max = 17
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 18
		,time_max = 19
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = cure
		,time_min = 20
		,time_max = 9999
		,val_range = {37,37}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 0
		,time_max = 1
		,val_range = {25,29}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 2
		,time_max = 2
		,val_range = {27,31}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 3
		,time_max = 4
		,val_range = {29,33}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 5
		,time_max = 5
		,val_range = {31,35}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 6
		,time_max = 6
		,val_range = {33,37}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 7
		,time_max = 8
		,val_range = {34,38}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 9
		,time_max = 9
		,val_range = {36,40}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 10
		,time_max = 10
		,val_range = {37,41}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 11
		,time_max = 12
		,val_range = {39,43}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 13
		,time_max = 13
		,val_range = {41,45}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 14
		,time_max = 14
		,val_range = {43,47}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 15
		,time_max = 16
		,val_range = {45,49}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 17
		,time_max = 17
		,val_range = {47,50}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 18
		,time_max = 19
		,val_range = {48,50}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = crit_ratio
		,time_min = 20
		,time_max = 9999
		,val_range = {50,50}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_rate
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = hit_magic
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_p
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 0
		,time_max = 1
		,val_range = {5,8}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 2
		,time_max = 2
		,val_range = {7,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 3
		,time_max = 4
		,val_range = {8,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 5
		,time_max = 5
		,val_range = {10,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 6
		,time_max = 6
		,val_range = {11,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 7
		,time_max = 8
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 9
		,time_max = 9
		,val_range = {13,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 10
		,time_max = 10
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 11
		,time_max = 12
		,val_range = {16,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 13
		,time_max = 13
		,val_range = {17,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 14
		,time_max = 14
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 15
		,time_max = 16
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 17
		,time_max = 17
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 18
		,time_max = 19
		,val_range = {22,25}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 102
		,attr = dam_s
		,time_min = 20
		,time_max = 9999
		,val_range = {25,25}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(101) ->   [	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 0
		,time_max = 1
		,val_range = {145,168}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 2
		,time_max = 2
		,val_range = {156,179}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 3
		,time_max = 3
		,val_range = {168,191}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 4
		,time_max = 4
		,val_range = {179,203}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 5
		,time_max = 5
		,val_range = {191,214}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 6
		,time_max = 6
		,val_range = {200,223}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 7
		,time_max = 7
		,val_range = {208,232}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 8
		,time_max = 8
		,val_range = {217,240}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 9
		,time_max = 9
		,val_range = {226,249}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 10
		,time_max = 10
		,val_range = {237,261}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 11
		,time_max = 11
		,val_range = {249,272}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 12
		,time_max = 12
		,val_range = {261,284}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 13
		,time_max = 13
		,val_range = {272,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 14
		,time_max = 14
		,val_range = {281,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk
		,time_min = 15
		,time_max = 9999
		,val_range = {290,290}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 0
		,time_max = 1
		,val_range = {1765,2047}
		,first_pro = 1000
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 2
		,time_max = 2
		,val_range = {1906,2188}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 3
		,time_max = 3
		,val_range = {2047,2329}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 4
		,time_max = 4
		,val_range = {2188,2471}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 5
		,time_max = 5
		,val_range = {2329,2612}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 6
		,time_max = 6
		,val_range = {2435,2718}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 7
		,time_max = 7
		,val_range = {2541,2824}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 8
		,time_max = 8
		,val_range = {2647,2929}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 9
		,time_max = 9
		,val_range = {2753,3035}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 10
		,time_max = 10
		,val_range = {2894,3177}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 11
		,time_max = 11
		,val_range = {3035,3318}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 12
		,time_max = 12
		,val_range = {3177,3459}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 13
		,time_max = 13
		,val_range = {3318,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 14
		,time_max = 14
		,val_range = {3424,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hp_max
		,time_min = 15
		,time_max = 9999
		,val_range = {3530,3530}
		,first_pro = 0
		,reset_pro = 200
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 0
		,time_max = 1
		,val_range = {1,1}
		,first_pro = 1000
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 2
		,time_max = 2
		,val_range = {1,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 3
		,time_max = 3
		,val_range = {1,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 4
		,time_max = 4
		,val_range = {2,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 5
		,time_max = 5
		,val_range = {2,2}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 6
		,time_max = 6
		,val_range = {2,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 7
		,time_max = 7
		,val_range = {2,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 8
		,time_max = 8
		,val_range = {3,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 9
		,time_max = 9
		,val_range = {3,3}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 10
		,time_max = 10
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 11
		,time_max = 11
		,val_range = {3,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 12
		,time_max = 12
		,val_range = {4,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 13
		,time_max = 13
		,val_range = {4,4}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 14
		,time_max = 14
		,val_range = {4,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = speed
		,time_min = 15
		,time_max = 9999
		,val_range = {5,5}
		,first_pro = 0
		,reset_pro = 25
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 0
		,time_max = 1
		,val_range = {10,11}
		,first_pro = 1000
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 2
		,time_max = 2
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 3
		,time_max = 3
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 4
		,time_max = 4
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 5
		,time_max = 5
		,val_range = {13,14}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 6
		,time_max = 6
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 7
		,time_max = 7
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 8
		,time_max = 8
		,val_range = {15,16}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 9
		,time_max = 9
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 10
		,time_max = 10
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 11
		,time_max = 11
		,val_range = {17,18}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 12
		,time_max = 12
		,val_range = {18,19}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 13
		,time_max = 13
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 14
		,time_max = 14
		,val_range = {19,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = atk_per
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 50
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 0
		,time_max = 1
		,val_range = {6,9}
		,first_pro = 1000
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 2
		,time_max = 2
		,val_range = {9,12}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 3
		,time_max = 3
		,val_range = {10,14}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 4
		,time_max = 4
		,val_range = {12,15}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 5
		,time_max = 5
		,val_range = {13,17}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 6
		,time_max = 6
		,val_range = {15,18}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 7
		,time_max = 7
		,val_range = {16,20}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 8
		,time_max = 8
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 9
		,time_max = 9
		,val_range = {19,23}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 10
		,time_max = 10
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 11
		,time_max = 11
		,val_range = {22,26}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 12
		,time_max = 12
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 13
		,time_max = 13
		,val_range = {25,29}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 14
		,time_max = 14
		,val_range = {27,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = cure
		,time_min = 15
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 160
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 0
		,time_max = 1
		,val_range = {15,17}
		,first_pro = 1000
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 2
		,time_max = 2
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 3
		,time_max = 3
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 4
		,time_max = 4
		,val_range = {18,21}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 5
		,time_max = 5
		,val_range = {19,22}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 6
		,time_max = 6
		,val_range = {20,23}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 7
		,time_max = 7
		,val_range = {21,24}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 8
		,time_max = 8
		,val_range = {22,24}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 9
		,time_max = 9
		,val_range = {23,25}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 10
		,time_max = 10
		,val_range = {24,27}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 11
		,time_max = 11
		,val_range = {25,28}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 12
		,time_max = 12
		,val_range = {27,29}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 13
		,time_max = 13
		,val_range = {28,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 14
		,time_max = 14
		,val_range = {29,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = crit_ratio
		,time_min = 15
		,time_max = 9999
		,val_range = {30,30}
		,first_pro = 0
		,reset_pro = 35
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_rate
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 130
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = hit_magic
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 120
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_p
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 0
		,time_max = 1
		,val_range = {4,6}
		,first_pro = 1000
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 2
		,time_max = 2
		,val_range = {6,8}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 3
		,time_max = 3
		,val_range = {7,9}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 4
		,time_max = 4
		,val_range = {8,10}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 5
		,time_max = 5
		,val_range = {9,11}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 6
		,time_max = 6
		,val_range = {10,12}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 7
		,time_max = 7
		,val_range = {11,13}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 8
		,time_max = 8
		,val_range = {12,14}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 9
		,time_max = 9
		,val_range = {13,15}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 10
		,time_max = 10
		,val_range = {14,16}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 11
		,time_max = 11
		,val_range = {15,17}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 12
		,time_max = 12
		,val_range = {16,18}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 13
		,time_max = 13
		,val_range = {17,19}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 14
		,time_max = 14
		,val_range = {18,20}
		,first_pro = 0
		,reset_pro = 40
	}, 	#holy_eqm_attr_data{
		group_id = 101
		,attr = dam_s
		,time_min = 15
		,time_max = 9999
		,val_range = {20,20}
		,first_pro = 0
		,reset_pro = 40
	}];
attr_rand_list(_)->[].

get_group_max(101) -> [{atk,290,0},{hp_max,3530,0},{speed,5,0},{atk_per,20,0},{def_per,20,0},{hp_max_per,20,0},{crit_rate,20,0},{tenacity,20,0},{crit_ratio,30,0},{hit_rate,20,0},{dodge_rate,20,0},{hit_magic,20,0},{dodge_magic,20,0},{dam_p,20,0},{res_p,20,0},{dam_s,20,0},{res_s,20,0},{cure,30,0}];
get_group_max(102) -> [{atk,348,0},{hp_max,4236,0},{speed,10,0},{atk_per,30,0},{def_per,30,0},{hp_max_per,30,0},{crit_rate,30,0},{tenacity,30,0},{crit_ratio,50,0},{hit_rate,25,0},{dodge_rate,25,0},{hit_magic,25,0},{dodge_magic,25,0},{dam_p,25,0},{res_p,25,0},{dam_s,25,0},{res_s,25,0},{cure,37,0}];
get_group_max(103) -> [{atk,418,0},{hp_max,5084,0},{speed,15,0},{atk_per,40,0},{def_per,40,0},{hp_max_per,40,0},{crit_rate,40,0},{tenacity,40,0},{crit_ratio,70,0},{hit_rate,30,0},{dodge_rate,30,0},{hit_magic,30,0},{dodge_magic,30,0},{dam_p,30,0},{res_p,30,0},{dam_s,30,0},{res_s,30,0},{cure,44,0}];
get_group_max(104) -> [{atk,501,0},{hp_max,6100,0},{speed,20,0},{atk_per,50,0},{def_per,50,0},{hp_max_per,50,0},{crit_rate,50,0},{tenacity,50,0},{crit_ratio,90,0},{hit_rate,35,0},{dodge_rate,35,0},{hit_magic,35,0},{dodge_magic,35,0},{dam_p,35,0},{res_p,35,0},{dam_s,35,0},{res_s,35,0},{cure,51,0}];
get_group_max(105) -> [{atk,602,0},{hp_max,7321,0},{speed,25,0},{atk_per,60,0},{def_per,60,0},{hp_max_per,60,0},{crit_rate,60,0},{tenacity,60,0},{crit_ratio,110,0},{hit_rate,40,0},{dodge_rate,40,0},{hit_magic,40,0},{dodge_magic,40,0},{dam_p,40,0},{res_p,40,0},{dam_s,40,0},{res_s,40,0},{cure,58,0}];
get_group_max(106) -> [{atk,722,0},{hp_max,8785,0},{speed,30,0},{atk_per,70,0},{def_per,70,0},{hp_max_per,70,0},{crit_rate,70,0},{tenacity,70,0},{crit_ratio,130,0},{hit_rate,45,0},{dodge_rate,45,0},{hit_magic,45,0},{dodge_magic,45,0},{dam_p,45,0},{res_p,45,0},{dam_s,45,0},{res_s,45,0},{cure,65,0}];
get_group_max(107) -> [{atk,866,0},{hp_max,10542,0},{speed,35,0},{atk_per,80,0},{def_per,80,0},{hp_max_per,80,0},{crit_rate,80,0},{tenacity,80,0},{crit_ratio,150,0},{hit_rate,50,0},{dodge_rate,50,0},{hit_magic,50,0},{dodge_magic,50,0},{dam_p,50,0},{res_p,50,0},{dam_s,50,0},{res_s,50,0},{cure,72,0}];
get_group_max(108) -> [{atk,1040,0},{hp_max,12650,0},{speed,40,0},{atk_per,90,0},{def_per,90,0},{hp_max_per,90,0},{crit_rate,90,0},{tenacity,90,0},{crit_ratio,170,0},{hit_rate,55,0},{dodge_rate,55,0},{hit_magic,55,0},{dodge_magic,55,0},{dam_p,55,0},{res_p,55,0},{dam_s,55,0},{res_s,55,0},{cure,79,0}];
get_group_max(109) -> [{atk,1248,0},{hp_max,15180,0},{speed,45,0},{atk_per,100,0},{def_per,100,0},{hp_max_per,100,0},{crit_rate,100,0},{tenacity,100,0},{crit_ratio,190,0},{hit_rate,60,0},{dodge_rate,60,0},{hit_magic,60,0},{dodge_magic,60,0},{dam_p,60,0},{res_p,60,0},{dam_s,60,0},{res_s,60,0},{cure,86,0}];
get_group_max(110) -> [{atk,1498,0},{hp_max,18217,0},{speed,50,0},{atk_per,120,0},{def_per,120,0},{hp_max_per,120,0},{crit_rate,120,0},{tenacity,120,0},{crit_ratio,220,0},{hit_rate,80,0},{dodge_rate,80,0},{hit_magic,80,0},{dodge_magic,80,0},{dam_p,80,0},{res_p,80,0},{dam_s,80,0},{res_s,80,0},{cure,100,0}];
get_group_max(201) -> [{atk,290,0},{hp_max,3530,0},{speed,5,0},{atk_per,20,0},{def_per,20,0},{hp_max_per,20,0},{crit_rate,20,0},{tenacity,20,0},{crit_ratio,30,0},{hit_rate,20,0},{dodge_rate,20,0},{hit_magic,20,0},{dodge_magic,20,0},{dam_p,20,0},{res_p,20,0},{dam_s,20,0},{res_s,20,0},{cure,30,0}];
get_group_max(202) -> [{atk,348,0},{hp_max,4236,0},{speed,10,0},{atk_per,30,0},{def_per,30,0},{hp_max_per,30,0},{crit_rate,30,0},{tenacity,30,0},{crit_ratio,50,0},{hit_rate,25,0},{dodge_rate,25,0},{hit_magic,25,0},{dodge_magic,25,0},{dam_p,25,0},{res_p,25,0},{dam_s,25,0},{res_s,25,0},{cure,37,0}];
get_group_max(203) -> [{atk,418,0},{hp_max,5084,0},{speed,15,0},{atk_per,40,0},{def_per,40,0},{hp_max_per,40,0},{crit_rate,40,0},{tenacity,40,0},{crit_ratio,70,0},{hit_rate,30,0},{dodge_rate,30,0},{hit_magic,30,0},{dodge_magic,30,0},{dam_p,30,0},{res_p,30,0},{dam_s,30,0},{res_s,30,0},{cure,44,0}];
get_group_max(204) -> [{atk,501,0},{hp_max,6100,0},{speed,20,0},{atk_per,50,0},{def_per,50,0},{hp_max_per,50,0},{crit_rate,50,0},{tenacity,50,0},{crit_ratio,90,0},{hit_rate,35,0},{dodge_rate,35,0},{hit_magic,35,0},{dodge_magic,35,0},{dam_p,35,0},{res_p,35,0},{dam_s,35,0},{res_s,35,0},{cure,51,0}];
get_group_max(205) -> [{atk,602,0},{hp_max,7321,0},{speed,25,0},{atk_per,60,0},{def_per,60,0},{hp_max_per,60,0},{crit_rate,60,0},{tenacity,60,0},{crit_ratio,110,0},{hit_rate,40,0},{dodge_rate,40,0},{hit_magic,40,0},{dodge_magic,40,0},{dam_p,40,0},{res_p,40,0},{dam_s,40,0},{res_s,40,0},{cure,58,0}];
get_group_max(206) -> [{atk,722,0},{hp_max,8785,0},{speed,30,0},{atk_per,70,0},{def_per,70,0},{hp_max_per,70,0},{crit_rate,70,0},{tenacity,70,0},{crit_ratio,130,0},{hit_rate,45,0},{dodge_rate,45,0},{hit_magic,45,0},{dodge_magic,45,0},{dam_p,45,0},{res_p,45,0},{dam_s,45,0},{res_s,45,0},{cure,65,0}];
get_group_max(207) -> [{atk,866,0},{hp_max,10542,0},{speed,35,0},{atk_per,80,0},{def_per,80,0},{hp_max_per,80,0},{crit_rate,80,0},{tenacity,80,0},{crit_ratio,150,0},{hit_rate,50,0},{dodge_rate,50,0},{hit_magic,50,0},{dodge_magic,50,0},{dam_p,50,0},{res_p,50,0},{dam_s,50,0},{res_s,50,0},{cure,72,0}];
get_group_max(208) -> [{atk,1040,0},{hp_max,12650,0},{speed,40,0},{atk_per,90,0},{def_per,90,0},{hp_max_per,90,0},{crit_rate,90,0},{tenacity,90,0},{crit_ratio,170,0},{hit_rate,55,0},{dodge_rate,55,0},{hit_magic,55,0},{dodge_magic,55,0},{dam_p,55,0},{res_p,55,0},{dam_s,55,0},{res_s,55,0},{cure,79,0}];
get_group_max(209) -> [{atk,1248,0},{hp_max,15180,0},{speed,45,0},{atk_per,100,0},{def_per,100,0},{hp_max_per,100,0},{crit_rate,100,0},{tenacity,100,0},{crit_ratio,190,0},{hit_rate,60,0},{dodge_rate,60,0},{hit_magic,60,0},{dodge_magic,60,0},{dam_p,60,0},{res_p,60,0},{dam_s,60,0},{res_s,60,0},{cure,86,0}];
get_group_max(210) -> [{atk,1498,0},{hp_max,18217,0},{speed,50,0},{atk_per,120,0},{def_per,120,0},{hp_max_per,120,0},{crit_rate,120,0},{tenacity,120,0},{crit_ratio,220,0},{hit_rate,80,0},{dodge_rate,80,0},{hit_magic,80,0},{dodge_magic,80,0},{dam_p,80,0},{res_p,80,0},{dam_s,80,0},{res_s,80,0},{cure,100,0}];
get_group_max(301) -> [{atk,290,0},{hp_max,3530,0},{speed,5,0},{atk_per,20,0},{def_per,20,0},{hp_max_per,20,0},{crit_rate,20,0},{tenacity,20,0},{crit_ratio,30,0},{hit_rate,20,0},{dodge_rate,20,0},{hit_magic,20,0},{dodge_magic,20,0},{dam_p,20,0},{res_p,20,0},{dam_s,20,0},{res_s,20,0},{cure,30,0}];
get_group_max(302) -> [{atk,348,0},{hp_max,4236,0},{speed,10,0},{atk_per,30,0},{def_per,30,0},{hp_max_per,30,0},{crit_rate,30,0},{tenacity,30,0},{crit_ratio,50,0},{hit_rate,25,0},{dodge_rate,25,0},{hit_magic,25,0},{dodge_magic,25,0},{dam_p,25,0},{res_p,25,0},{dam_s,25,0},{res_s,25,0},{cure,37,0}];
get_group_max(303) -> [{atk,418,0},{hp_max,5084,0},{speed,15,0},{atk_per,40,0},{def_per,40,0},{hp_max_per,40,0},{crit_rate,40,0},{tenacity,40,0},{crit_ratio,70,0},{hit_rate,30,0},{dodge_rate,30,0},{hit_magic,30,0},{dodge_magic,30,0},{dam_p,30,0},{res_p,30,0},{dam_s,30,0},{res_s,30,0},{cure,44,0}];
get_group_max(304) -> [{atk,501,0},{hp_max,6100,0},{speed,20,0},{atk_per,50,0},{def_per,50,0},{hp_max_per,50,0},{crit_rate,50,0},{tenacity,50,0},{crit_ratio,90,0},{hit_rate,35,0},{dodge_rate,35,0},{hit_magic,35,0},{dodge_magic,35,0},{dam_p,35,0},{res_p,35,0},{dam_s,35,0},{res_s,35,0},{cure,51,0}];
get_group_max(305) -> [{atk,602,0},{hp_max,7321,0},{speed,25,0},{atk_per,60,0},{def_per,60,0},{hp_max_per,60,0},{crit_rate,60,0},{tenacity,60,0},{crit_ratio,110,0},{hit_rate,40,0},{dodge_rate,40,0},{hit_magic,40,0},{dodge_magic,40,0},{dam_p,40,0},{res_p,40,0},{dam_s,40,0},{res_s,40,0},{cure,58,0}];
get_group_max(306) -> [{atk,722,0},{hp_max,8785,0},{speed,30,0},{atk_per,70,0},{def_per,70,0},{hp_max_per,70,0},{crit_rate,70,0},{tenacity,70,0},{crit_ratio,130,0},{hit_rate,45,0},{dodge_rate,45,0},{hit_magic,45,0},{dodge_magic,45,0},{dam_p,45,0},{res_p,45,0},{dam_s,45,0},{res_s,45,0},{cure,65,0}];
get_group_max(307) -> [{atk,866,0},{hp_max,10542,0},{speed,35,0},{atk_per,80,0},{def_per,80,0},{hp_max_per,80,0},{crit_rate,80,0},{tenacity,80,0},{crit_ratio,150,0},{hit_rate,50,0},{dodge_rate,50,0},{hit_magic,50,0},{dodge_magic,50,0},{dam_p,50,0},{res_p,50,0},{dam_s,50,0},{res_s,50,0},{cure,72,0}];
get_group_max(308) -> [{atk,1040,0},{hp_max,12650,0},{speed,40,0},{atk_per,90,0},{def_per,90,0},{hp_max_per,90,0},{crit_rate,90,0},{tenacity,90,0},{crit_ratio,170,0},{hit_rate,55,0},{dodge_rate,55,0},{hit_magic,55,0},{dodge_magic,55,0},{dam_p,55,0},{res_p,55,0},{dam_s,55,0},{res_s,55,0},{cure,79,0}];
get_group_max(309) -> [{atk,1248,0},{hp_max,15180,0},{speed,45,0},{atk_per,100,0},{def_per,100,0},{hp_max_per,100,0},{crit_rate,100,0},{tenacity,100,0},{crit_ratio,190,0},{hit_rate,60,0},{dodge_rate,60,0},{hit_magic,60,0},{dodge_magic,60,0},{dam_p,60,0},{res_p,60,0},{dam_s,60,0},{res_s,60,0},{cure,86,0}];
get_group_max(310) -> [{atk,1498,0},{hp_max,18217,0},{speed,50,0},{atk_per,120,0},{def_per,120,0},{hp_max_per,120,0},{crit_rate,120,0},{tenacity,120,0},{crit_ratio,220,0},{hit_rate,80,0},{dodge_rate,80,0},{hit_magic,80,0},{dodge_magic,80,0},{dam_p,80,0},{res_p,80,0},{dam_s,80,0},{res_s,80,0},{cure,100,0}];
get_group_max(_)->[].

get_ref_loss(1010001) -> [{1,50000},{10030,2}];
get_ref_loss(1020001) -> [{1,100000},{10030,4}];
get_ref_loss(1030001) -> [{1,200000},{10030,8}];
get_ref_loss(1040001) -> [{1,300000},{10030,12}];
get_ref_loss(1050001) -> [{1,400000},{10030,16}];
get_ref_loss(1060001) -> [{1,500000},{10030,20}];
get_ref_loss(1070001) -> [{1,650000},{10030,26}];
get_ref_loss(1080001) -> [{1,800000},{10030,32}];
get_ref_loss(1090001) -> [{1,1000000},{10030,40}];
get_ref_loss(1100001) -> [{1,1250000},{10030,50}];
get_ref_loss(1010002) -> [{1,50000},{10030,2}];
get_ref_loss(1020002) -> [{1,100000},{10030,4}];
get_ref_loss(1030002) -> [{1,200000},{10030,8}];
get_ref_loss(1040002) -> [{1,300000},{10030,12}];
get_ref_loss(1050002) -> [{1,400000},{10030,16}];
get_ref_loss(1060002) -> [{1,500000},{10030,20}];
get_ref_loss(1070002) -> [{1,650000},{10030,26}];
get_ref_loss(1080002) -> [{1,800000},{10030,32}];
get_ref_loss(1090002) -> [{1,1000000},{10030,40}];
get_ref_loss(1100002) -> [{1,1250000},{10030,50}];
get_ref_loss(1010003) -> [{1,50000},{10030,2}];
get_ref_loss(1020003) -> [{1,100000},{10030,4}];
get_ref_loss(1030003) -> [{1,200000},{10030,8}];
get_ref_loss(1040003) -> [{1,300000},{10030,12}];
get_ref_loss(1050003) -> [{1,400000},{10030,16}];
get_ref_loss(1060003) -> [{1,500000},{10030,20}];
get_ref_loss(1070003) -> [{1,650000},{10030,26}];
get_ref_loss(1080003) -> [{1,800000},{10030,32}];
get_ref_loss(1090003) -> [{1,1000000},{10030,40}];
get_ref_loss(1100003) -> [{1,1250000},{10030,50}];
get_ref_loss(1010004) -> [{1,50000},{10030,2}];
get_ref_loss(1020004) -> [{1,100000},{10030,4}];
get_ref_loss(1030004) -> [{1,200000},{10030,8}];
get_ref_loss(1040004) -> [{1,300000},{10030,12}];
get_ref_loss(1050004) -> [{1,400000},{10030,16}];
get_ref_loss(1060004) -> [{1,500000},{10030,20}];
get_ref_loss(1070004) -> [{1,650000},{10030,26}];
get_ref_loss(1080004) -> [{1,800000},{10030,32}];
get_ref_loss(1090004) -> [{1,1000000},{10030,40}];
get_ref_loss(1100004) -> [{1,1250000},{10030,50}];
get_ref_loss(1010101) -> [{1,50000},{10030,2}];
get_ref_loss(1020101) -> [{1,100000},{10030,4}];
get_ref_loss(1030101) -> [{1,200000},{10030,8}];
get_ref_loss(1040101) -> [{1,300000},{10030,12}];
get_ref_loss(1050101) -> [{1,400000},{10030,16}];
get_ref_loss(1060101) -> [{1,500000},{10030,20}];
get_ref_loss(1070101) -> [{1,650000},{10030,26}];
get_ref_loss(1080101) -> [{1,800000},{10030,32}];
get_ref_loss(1090101) -> [{1,1000000},{10030,40}];
get_ref_loss(1100101) -> [{1,1250000},{10030,50}];
get_ref_loss(1010102) -> [{1,50000},{10030,2}];
get_ref_loss(1020102) -> [{1,100000},{10030,4}];
get_ref_loss(1030102) -> [{1,200000},{10030,8}];
get_ref_loss(1040102) -> [{1,300000},{10030,12}];
get_ref_loss(1050102) -> [{1,400000},{10030,16}];
get_ref_loss(1060102) -> [{1,500000},{10030,20}];
get_ref_loss(1070102) -> [{1,650000},{10030,26}];
get_ref_loss(1080102) -> [{1,800000},{10030,32}];
get_ref_loss(1090102) -> [{1,1000000},{10030,40}];
get_ref_loss(1100102) -> [{1,1250000},{10030,50}];
get_ref_loss(1010103) -> [{1,50000},{10030,2}];
get_ref_loss(1020103) -> [{1,100000},{10030,4}];
get_ref_loss(1030103) -> [{1,200000},{10030,8}];
get_ref_loss(1040103) -> [{1,300000},{10030,12}];
get_ref_loss(1050103) -> [{1,400000},{10030,16}];
get_ref_loss(1060103) -> [{1,500000},{10030,20}];
get_ref_loss(1070103) -> [{1,650000},{10030,26}];
get_ref_loss(1080103) -> [{1,800000},{10030,32}];
get_ref_loss(1090103) -> [{1,1000000},{10030,40}];
get_ref_loss(1100103) -> [{1,1250000},{10030,50}];
get_ref_loss(1010104) -> [{1,50000},{10030,2}];
get_ref_loss(1020104) -> [{1,100000},{10030,4}];
get_ref_loss(1030104) -> [{1,200000},{10030,8}];
get_ref_loss(1040104) -> [{1,300000},{10030,12}];
get_ref_loss(1050104) -> [{1,400000},{10030,16}];
get_ref_loss(1060104) -> [{1,500000},{10030,20}];
get_ref_loss(1070104) -> [{1,650000},{10030,26}];
get_ref_loss(1080104) -> [{1,800000},{10030,32}];
get_ref_loss(1090104) -> [{1,1000000},{10030,40}];
get_ref_loss(1100104) -> [{1,1250000},{10030,50}];
get_ref_loss(1010201) -> [{1,50000},{10030,2}];
get_ref_loss(1020201) -> [{1,100000},{10030,4}];
get_ref_loss(1030201) -> [{1,200000},{10030,8}];
get_ref_loss(1040201) -> [{1,300000},{10030,12}];
get_ref_loss(1050201) -> [{1,400000},{10030,16}];
get_ref_loss(1060201) -> [{1,500000},{10030,20}];
get_ref_loss(1070201) -> [{1,650000},{10030,26}];
get_ref_loss(1080201) -> [{1,800000},{10030,32}];
get_ref_loss(1090201) -> [{1,1000000},{10030,40}];
get_ref_loss(1100201) -> [{1,1250000},{10030,50}];
get_ref_loss(1010202) -> [{1,50000},{10030,2}];
get_ref_loss(1020202) -> [{1,100000},{10030,4}];
get_ref_loss(1030202) -> [{1,200000},{10030,8}];
get_ref_loss(1040202) -> [{1,300000},{10030,12}];
get_ref_loss(1050202) -> [{1,400000},{10030,16}];
get_ref_loss(1060202) -> [{1,500000},{10030,20}];
get_ref_loss(1070202) -> [{1,650000},{10030,26}];
get_ref_loss(1080202) -> [{1,800000},{10030,32}];
get_ref_loss(1090202) -> [{1,1000000},{10030,40}];
get_ref_loss(1100202) -> [{1,1250000},{10030,50}];
get_ref_loss(1010203) -> [{1,50000},{10030,2}];
get_ref_loss(1020203) -> [{1,100000},{10030,4}];
get_ref_loss(1030203) -> [{1,200000},{10030,8}];
get_ref_loss(1040203) -> [{1,300000},{10030,12}];
get_ref_loss(1050203) -> [{1,400000},{10030,16}];
get_ref_loss(1060203) -> [{1,500000},{10030,20}];
get_ref_loss(1070203) -> [{1,650000},{10030,26}];
get_ref_loss(1080203) -> [{1,800000},{10030,32}];
get_ref_loss(1090203) -> [{1,1000000},{10030,40}];
get_ref_loss(1100203) -> [{1,1250000},{10030,50}];
get_ref_loss(1010204) -> [{1,50000},{10030,2}];
get_ref_loss(1020204) -> [{1,100000},{10030,4}];
get_ref_loss(1030204) -> [{1,200000},{10030,8}];
get_ref_loss(1040204) -> [{1,300000},{10030,12}];
get_ref_loss(1050204) -> [{1,400000},{10030,16}];
get_ref_loss(1060204) -> [{1,500000},{10030,20}];
get_ref_loss(1070204) -> [{1,650000},{10030,26}];
get_ref_loss(1080204) -> [{1,800000},{10030,32}];
get_ref_loss(1090204) -> [{1,1000000},{10030,40}];
get_ref_loss(1100204) -> [{1,1250000},{10030,50}];
get_ref_loss(2010001) -> [{1,50000},{10030,2}];
get_ref_loss(2020001) -> [{1,100000},{10030,4}];
get_ref_loss(2030001) -> [{1,200000},{10030,8}];
get_ref_loss(2040001) -> [{1,300000},{10030,12}];
get_ref_loss(2050001) -> [{1,400000},{10030,16}];
get_ref_loss(2060001) -> [{1,500000},{10030,20}];
get_ref_loss(2070001) -> [{1,650000},{10030,26}];
get_ref_loss(2080001) -> [{1,800000},{10030,32}];
get_ref_loss(2090001) -> [{1,1000000},{10030,40}];
get_ref_loss(2100001) -> [{1,1250000},{10030,50}];
get_ref_loss(2010002) -> [{1,50000},{10030,2}];
get_ref_loss(2020002) -> [{1,100000},{10030,4}];
get_ref_loss(2030002) -> [{1,200000},{10030,8}];
get_ref_loss(2040002) -> [{1,300000},{10030,12}];
get_ref_loss(2050002) -> [{1,400000},{10030,16}];
get_ref_loss(2060002) -> [{1,500000},{10030,20}];
get_ref_loss(2070002) -> [{1,650000},{10030,26}];
get_ref_loss(2080002) -> [{1,800000},{10030,32}];
get_ref_loss(2090002) -> [{1,1000000},{10030,40}];
get_ref_loss(2100002) -> [{1,1250000},{10030,50}];
get_ref_loss(2010003) -> [{1,50000},{10030,2}];
get_ref_loss(2020003) -> [{1,100000},{10030,4}];
get_ref_loss(2030003) -> [{1,200000},{10030,8}];
get_ref_loss(2040003) -> [{1,300000},{10030,12}];
get_ref_loss(2050003) -> [{1,400000},{10030,16}];
get_ref_loss(2060003) -> [{1,500000},{10030,20}];
get_ref_loss(2070003) -> [{1,650000},{10030,26}];
get_ref_loss(2080003) -> [{1,800000},{10030,32}];
get_ref_loss(2090003) -> [{1,1000000},{10030,40}];
get_ref_loss(2100003) -> [{1,1250000},{10030,50}];
get_ref_loss(2010004) -> [{1,50000},{10030,2}];
get_ref_loss(2020004) -> [{1,100000},{10030,4}];
get_ref_loss(2030004) -> [{1,200000},{10030,8}];
get_ref_loss(2040004) -> [{1,300000},{10030,12}];
get_ref_loss(2050004) -> [{1,400000},{10030,16}];
get_ref_loss(2060004) -> [{1,500000},{10030,20}];
get_ref_loss(2070004) -> [{1,650000},{10030,26}];
get_ref_loss(2080004) -> [{1,800000},{10030,32}];
get_ref_loss(2090004) -> [{1,1000000},{10030,40}];
get_ref_loss(2100004) -> [{1,1250000},{10030,50}];
get_ref_loss(2010101) -> [{1,50000},{10030,2}];
get_ref_loss(2020101) -> [{1,100000},{10030,4}];
get_ref_loss(2030101) -> [{1,200000},{10030,8}];
get_ref_loss(2040101) -> [{1,300000},{10030,12}];
get_ref_loss(2050101) -> [{1,400000},{10030,16}];
get_ref_loss(2060101) -> [{1,500000},{10030,20}];
get_ref_loss(2070101) -> [{1,650000},{10030,26}];
get_ref_loss(2080101) -> [{1,800000},{10030,32}];
get_ref_loss(2090101) -> [{1,1000000},{10030,40}];
get_ref_loss(2100101) -> [{1,1250000},{10030,50}];
get_ref_loss(2010102) -> [{1,50000},{10030,2}];
get_ref_loss(2020102) -> [{1,100000},{10030,4}];
get_ref_loss(2030102) -> [{1,200000},{10030,8}];
get_ref_loss(2040102) -> [{1,300000},{10030,12}];
get_ref_loss(2050102) -> [{1,400000},{10030,16}];
get_ref_loss(2060102) -> [{1,500000},{10030,20}];
get_ref_loss(2070102) -> [{1,650000},{10030,26}];
get_ref_loss(2080102) -> [{1,800000},{10030,32}];
get_ref_loss(2090102) -> [{1,1000000},{10030,40}];
get_ref_loss(2100102) -> [{1,1250000},{10030,50}];
get_ref_loss(2010103) -> [{1,50000},{10030,2}];
get_ref_loss(2020103) -> [{1,100000},{10030,4}];
get_ref_loss(2030103) -> [{1,200000},{10030,8}];
get_ref_loss(2040103) -> [{1,300000},{10030,12}];
get_ref_loss(2050103) -> [{1,400000},{10030,16}];
get_ref_loss(2060103) -> [{1,500000},{10030,20}];
get_ref_loss(2070103) -> [{1,650000},{10030,26}];
get_ref_loss(2080103) -> [{1,800000},{10030,32}];
get_ref_loss(2090103) -> [{1,1000000},{10030,40}];
get_ref_loss(2100103) -> [{1,1250000},{10030,50}];
get_ref_loss(2010104) -> [{1,50000},{10030,2}];
get_ref_loss(2020104) -> [{1,100000},{10030,4}];
get_ref_loss(2030104) -> [{1,200000},{10030,8}];
get_ref_loss(2040104) -> [{1,300000},{10030,12}];
get_ref_loss(2050104) -> [{1,400000},{10030,16}];
get_ref_loss(2060104) -> [{1,500000},{10030,20}];
get_ref_loss(2070104) -> [{1,650000},{10030,26}];
get_ref_loss(2080104) -> [{1,800000},{10030,32}];
get_ref_loss(2090104) -> [{1,1000000},{10030,40}];
get_ref_loss(2100104) -> [{1,1250000},{10030,50}];
get_ref_loss(2010201) -> [{1,50000},{10030,2}];
get_ref_loss(2020201) -> [{1,100000},{10030,4}];
get_ref_loss(2030201) -> [{1,200000},{10030,8}];
get_ref_loss(2040201) -> [{1,300000},{10030,12}];
get_ref_loss(2050201) -> [{1,400000},{10030,16}];
get_ref_loss(2060201) -> [{1,500000},{10030,20}];
get_ref_loss(2070201) -> [{1,650000},{10030,26}];
get_ref_loss(2080201) -> [{1,800000},{10030,32}];
get_ref_loss(2090201) -> [{1,1000000},{10030,40}];
get_ref_loss(2100201) -> [{1,1250000},{10030,50}];
get_ref_loss(2010202) -> [{1,50000},{10030,2}];
get_ref_loss(2020202) -> [{1,100000},{10030,4}];
get_ref_loss(2030202) -> [{1,200000},{10030,8}];
get_ref_loss(2040202) -> [{1,300000},{10030,12}];
get_ref_loss(2050202) -> [{1,400000},{10030,16}];
get_ref_loss(2060202) -> [{1,500000},{10030,20}];
get_ref_loss(2070202) -> [{1,650000},{10030,26}];
get_ref_loss(2080202) -> [{1,800000},{10030,32}];
get_ref_loss(2090202) -> [{1,1000000},{10030,40}];
get_ref_loss(2100202) -> [{1,1250000},{10030,50}];
get_ref_loss(2010203) -> [{1,50000},{10030,2}];
get_ref_loss(2020203) -> [{1,100000},{10030,4}];
get_ref_loss(2030203) -> [{1,200000},{10030,8}];
get_ref_loss(2040203) -> [{1,300000},{10030,12}];
get_ref_loss(2050203) -> [{1,400000},{10030,16}];
get_ref_loss(2060203) -> [{1,500000},{10030,20}];
get_ref_loss(2070203) -> [{1,650000},{10030,26}];
get_ref_loss(2080203) -> [{1,800000},{10030,32}];
get_ref_loss(2090203) -> [{1,1000000},{10030,40}];
get_ref_loss(2100203) -> [{1,1250000},{10030,50}];
get_ref_loss(2010204) -> [{1,50000},{10030,2}];
get_ref_loss(2020204) -> [{1,100000},{10030,4}];
get_ref_loss(2030204) -> [{1,200000},{10030,8}];
get_ref_loss(2040204) -> [{1,300000},{10030,12}];
get_ref_loss(2050204) -> [{1,400000},{10030,16}];
get_ref_loss(2060204) -> [{1,500000},{10030,20}];
get_ref_loss(2070204) -> [{1,650000},{10030,26}];
get_ref_loss(2080204) -> [{1,800000},{10030,32}];
get_ref_loss(2090204) -> [{1,1000000},{10030,40}];
get_ref_loss(2100204) -> [{1,1250000},{10030,50}];
get_ref_loss(3010001) -> [{1,50000},{10030,2}];
get_ref_loss(3020001) -> [{1,100000},{10030,4}];
get_ref_loss(3030001) -> [{1,200000},{10030,8}];
get_ref_loss(3040001) -> [{1,300000},{10030,12}];
get_ref_loss(3050001) -> [{1,400000},{10030,16}];
get_ref_loss(3060001) -> [{1,500000},{10030,20}];
get_ref_loss(3070001) -> [{1,650000},{10030,26}];
get_ref_loss(3080001) -> [{1,800000},{10030,32}];
get_ref_loss(3090001) -> [{1,1000000},{10030,40}];
get_ref_loss(3100001) -> [{1,1250000},{10030,50}];
get_ref_loss(3010002) -> [{1,50000},{10030,2}];
get_ref_loss(3020002) -> [{1,100000},{10030,4}];
get_ref_loss(3030002) -> [{1,200000},{10030,8}];
get_ref_loss(3040002) -> [{1,300000},{10030,12}];
get_ref_loss(3050002) -> [{1,400000},{10030,16}];
get_ref_loss(3060002) -> [{1,500000},{10030,20}];
get_ref_loss(3070002) -> [{1,650000},{10030,26}];
get_ref_loss(3080002) -> [{1,800000},{10030,32}];
get_ref_loss(3090002) -> [{1,1000000},{10030,40}];
get_ref_loss(3100002) -> [{1,1250000},{10030,50}];
get_ref_loss(3010003) -> [{1,50000},{10030,2}];
get_ref_loss(3020003) -> [{1,100000},{10030,4}];
get_ref_loss(3030003) -> [{1,200000},{10030,8}];
get_ref_loss(3040003) -> [{1,300000},{10030,12}];
get_ref_loss(3050003) -> [{1,400000},{10030,16}];
get_ref_loss(3060003) -> [{1,500000},{10030,20}];
get_ref_loss(3070003) -> [{1,650000},{10030,26}];
get_ref_loss(3080003) -> [{1,800000},{10030,32}];
get_ref_loss(3090003) -> [{1,1000000},{10030,40}];
get_ref_loss(3100003) -> [{1,1250000},{10030,50}];
get_ref_loss(3010004) -> [{1,50000},{10030,2}];
get_ref_loss(3020004) -> [{1,100000},{10030,4}];
get_ref_loss(3030004) -> [{1,200000},{10030,8}];
get_ref_loss(3040004) -> [{1,300000},{10030,12}];
get_ref_loss(3050004) -> [{1,400000},{10030,16}];
get_ref_loss(3060004) -> [{1,500000},{10030,20}];
get_ref_loss(3070004) -> [{1,650000},{10030,26}];
get_ref_loss(3080004) -> [{1,800000},{10030,32}];
get_ref_loss(3090004) -> [{1,1000000},{10030,40}];
get_ref_loss(3100004) -> [{1,1250000},{10030,50}];
get_ref_loss(3010101) -> [{1,50000},{10030,2}];
get_ref_loss(3020101) -> [{1,100000},{10030,4}];
get_ref_loss(3030101) -> [{1,200000},{10030,8}];
get_ref_loss(3040101) -> [{1,300000},{10030,12}];
get_ref_loss(3050101) -> [{1,400000},{10030,16}];
get_ref_loss(3060101) -> [{1,500000},{10030,20}];
get_ref_loss(3070101) -> [{1,650000},{10030,26}];
get_ref_loss(3080101) -> [{1,800000},{10030,32}];
get_ref_loss(3090101) -> [{1,1000000},{10030,40}];
get_ref_loss(3100101) -> [{1,1250000},{10030,50}];
get_ref_loss(3010102) -> [{1,50000},{10030,2}];
get_ref_loss(3020102) -> [{1,100000},{10030,4}];
get_ref_loss(3030102) -> [{1,200000},{10030,8}];
get_ref_loss(3040102) -> [{1,300000},{10030,12}];
get_ref_loss(3050102) -> [{1,400000},{10030,16}];
get_ref_loss(3060102) -> [{1,500000},{10030,20}];
get_ref_loss(3070102) -> [{1,650000},{10030,26}];
get_ref_loss(3080102) -> [{1,800000},{10030,32}];
get_ref_loss(3090102) -> [{1,1000000},{10030,40}];
get_ref_loss(3100102) -> [{1,1250000},{10030,50}];
get_ref_loss(3010103) -> [{1,50000},{10030,2}];
get_ref_loss(3020103) -> [{1,100000},{10030,4}];
get_ref_loss(3030103) -> [{1,200000},{10030,8}];
get_ref_loss(3040103) -> [{1,300000},{10030,12}];
get_ref_loss(3050103) -> [{1,400000},{10030,16}];
get_ref_loss(3060103) -> [{1,500000},{10030,20}];
get_ref_loss(3070103) -> [{1,650000},{10030,26}];
get_ref_loss(3080103) -> [{1,800000},{10030,32}];
get_ref_loss(3090103) -> [{1,1000000},{10030,40}];
get_ref_loss(3100103) -> [{1,1250000},{10030,50}];
get_ref_loss(3010104) -> [{1,50000},{10030,2}];
get_ref_loss(3020104) -> [{1,100000},{10030,4}];
get_ref_loss(3030104) -> [{1,200000},{10030,8}];
get_ref_loss(3040104) -> [{1,300000},{10030,12}];
get_ref_loss(3050104) -> [{1,400000},{10030,16}];
get_ref_loss(3060104) -> [{1,500000},{10030,20}];
get_ref_loss(3070104) -> [{1,650000},{10030,26}];
get_ref_loss(3080104) -> [{1,800000},{10030,32}];
get_ref_loss(3090104) -> [{1,1000000},{10030,40}];
get_ref_loss(3100104) -> [{1,1250000},{10030,50}];
get_ref_loss(3010201) -> [{1,50000},{10030,2}];
get_ref_loss(3020201) -> [{1,100000},{10030,4}];
get_ref_loss(3030201) -> [{1,200000},{10030,8}];
get_ref_loss(3040201) -> [{1,300000},{10030,12}];
get_ref_loss(3050201) -> [{1,400000},{10030,16}];
get_ref_loss(3060201) -> [{1,500000},{10030,20}];
get_ref_loss(3070201) -> [{1,650000},{10030,26}];
get_ref_loss(3080201) -> [{1,800000},{10030,32}];
get_ref_loss(3090201) -> [{1,1000000},{10030,40}];
get_ref_loss(3100201) -> [{1,1250000},{10030,50}];
get_ref_loss(3010202) -> [{1,50000},{10030,2}];
get_ref_loss(3020202) -> [{1,100000},{10030,4}];
get_ref_loss(3030202) -> [{1,200000},{10030,8}];
get_ref_loss(3040202) -> [{1,300000},{10030,12}];
get_ref_loss(3050202) -> [{1,400000},{10030,16}];
get_ref_loss(3060202) -> [{1,500000},{10030,20}];
get_ref_loss(3070202) -> [{1,650000},{10030,26}];
get_ref_loss(3080202) -> [{1,800000},{10030,32}];
get_ref_loss(3090202) -> [{1,1000000},{10030,40}];
get_ref_loss(3100202) -> [{1,1250000},{10030,50}];
get_ref_loss(3010203) -> [{1,50000},{10030,2}];
get_ref_loss(3020203) -> [{1,100000},{10030,4}];
get_ref_loss(3030203) -> [{1,200000},{10030,8}];
get_ref_loss(3040203) -> [{1,300000},{10030,12}];
get_ref_loss(3050203) -> [{1,400000},{10030,16}];
get_ref_loss(3060203) -> [{1,500000},{10030,20}];
get_ref_loss(3070203) -> [{1,650000},{10030,26}];
get_ref_loss(3080203) -> [{1,800000},{10030,32}];
get_ref_loss(3090203) -> [{1,1000000},{10030,40}];
get_ref_loss(3100203) -> [{1,1250000},{10030,50}];
get_ref_loss(3010204) -> [{1,50000},{10030,2}];
get_ref_loss(3020204) -> [{1,100000},{10030,4}];
get_ref_loss(3030204) -> [{1,200000},{10030,8}];
get_ref_loss(3040204) -> [{1,300000},{10030,12}];
get_ref_loss(3050204) -> [{1,400000},{10030,16}];
get_ref_loss(3060204) -> [{1,500000},{10030,20}];
get_ref_loss(3070204) -> [{1,650000},{10030,26}];
get_ref_loss(3080204) -> [{1,800000},{10030,32}];
get_ref_loss(3090204) -> [{1,1000000},{10030,40}];
get_ref_loss(3100204) -> [{1,1250000},{10030,50}];
get_ref_loss(4010001) -> [{1,50000},{10030,2}];
get_ref_loss(4020001) -> [{1,100000},{10030,4}];
get_ref_loss(4030001) -> [{1,200000},{10030,8}];
get_ref_loss(4040001) -> [{1,300000},{10030,12}];
get_ref_loss(4050001) -> [{1,400000},{10030,16}];
get_ref_loss(4060001) -> [{1,500000},{10030,20}];
get_ref_loss(4070001) -> [{1,650000},{10030,26}];
get_ref_loss(4080001) -> [{1,800000},{10030,32}];
get_ref_loss(4090001) -> [{1,1000000},{10030,40}];
get_ref_loss(4100001) -> [{1,1250000},{10030,50}];
get_ref_loss(4010002) -> [{1,50000},{10030,2}];
get_ref_loss(4020002) -> [{1,100000},{10030,4}];
get_ref_loss(4030002) -> [{1,200000},{10030,8}];
get_ref_loss(4040002) -> [{1,300000},{10030,12}];
get_ref_loss(4050002) -> [{1,400000},{10030,16}];
get_ref_loss(4060002) -> [{1,500000},{10030,20}];
get_ref_loss(4070002) -> [{1,650000},{10030,26}];
get_ref_loss(4080002) -> [{1,800000},{10030,32}];
get_ref_loss(4090002) -> [{1,1000000},{10030,40}];
get_ref_loss(4100002) -> [{1,1250000},{10030,50}];
get_ref_loss(4010003) -> [{1,50000},{10030,2}];
get_ref_loss(4020003) -> [{1,100000},{10030,4}];
get_ref_loss(4030003) -> [{1,200000},{10030,8}];
get_ref_loss(4040003) -> [{1,300000},{10030,12}];
get_ref_loss(4050003) -> [{1,400000},{10030,16}];
get_ref_loss(4060003) -> [{1,500000},{10030,20}];
get_ref_loss(4070003) -> [{1,650000},{10030,26}];
get_ref_loss(4080003) -> [{1,800000},{10030,32}];
get_ref_loss(4090003) -> [{1,1000000},{10030,40}];
get_ref_loss(4100003) -> [{1,1250000},{10030,50}];
get_ref_loss(4010004) -> [{1,50000},{10030,2}];
get_ref_loss(4020004) -> [{1,100000},{10030,4}];
get_ref_loss(4030004) -> [{1,200000},{10030,8}];
get_ref_loss(4040004) -> [{1,300000},{10030,12}];
get_ref_loss(4050004) -> [{1,400000},{10030,16}];
get_ref_loss(4060004) -> [{1,500000},{10030,20}];
get_ref_loss(4070004) -> [{1,650000},{10030,26}];
get_ref_loss(4080004) -> [{1,800000},{10030,32}];
get_ref_loss(4090004) -> [{1,1000000},{10030,40}];
get_ref_loss(4100004) -> [{1,1250000},{10030,50}];
get_ref_loss(4010101) -> [{1,50000},{10030,2}];
get_ref_loss(4020101) -> [{1,100000},{10030,4}];
get_ref_loss(4030101) -> [{1,200000},{10030,8}];
get_ref_loss(4040101) -> [{1,300000},{10030,12}];
get_ref_loss(4050101) -> [{1,400000},{10030,16}];
get_ref_loss(4060101) -> [{1,500000},{10030,20}];
get_ref_loss(4070101) -> [{1,650000},{10030,26}];
get_ref_loss(4080101) -> [{1,800000},{10030,32}];
get_ref_loss(4090101) -> [{1,1000000},{10030,40}];
get_ref_loss(4100101) -> [{1,1250000},{10030,50}];
get_ref_loss(4010102) -> [{1,50000},{10030,2}];
get_ref_loss(4020102) -> [{1,100000},{10030,4}];
get_ref_loss(4030102) -> [{1,200000},{10030,8}];
get_ref_loss(4040102) -> [{1,300000},{10030,12}];
get_ref_loss(4050102) -> [{1,400000},{10030,16}];
get_ref_loss(4060102) -> [{1,500000},{10030,20}];
get_ref_loss(4070102) -> [{1,650000},{10030,26}];
get_ref_loss(4080102) -> [{1,800000},{10030,32}];
get_ref_loss(4090102) -> [{1,1000000},{10030,40}];
get_ref_loss(4100102) -> [{1,1250000},{10030,50}];
get_ref_loss(4010103) -> [{1,50000},{10030,2}];
get_ref_loss(4020103) -> [{1,100000},{10030,4}];
get_ref_loss(4030103) -> [{1,200000},{10030,8}];
get_ref_loss(4040103) -> [{1,300000},{10030,12}];
get_ref_loss(4050103) -> [{1,400000},{10030,16}];
get_ref_loss(4060103) -> [{1,500000},{10030,20}];
get_ref_loss(4070103) -> [{1,650000},{10030,26}];
get_ref_loss(4080103) -> [{1,800000},{10030,32}];
get_ref_loss(4090103) -> [{1,1000000},{10030,40}];
get_ref_loss(4100103) -> [{1,1250000},{10030,50}];
get_ref_loss(4010104) -> [{1,50000},{10030,2}];
get_ref_loss(4020104) -> [{1,100000},{10030,4}];
get_ref_loss(4030104) -> [{1,200000},{10030,8}];
get_ref_loss(4040104) -> [{1,300000},{10030,12}];
get_ref_loss(4050104) -> [{1,400000},{10030,16}];
get_ref_loss(4060104) -> [{1,500000},{10030,20}];
get_ref_loss(4070104) -> [{1,650000},{10030,26}];
get_ref_loss(4080104) -> [{1,800000},{10030,32}];
get_ref_loss(4090104) -> [{1,1000000},{10030,40}];
get_ref_loss(4100104) -> [{1,1250000},{10030,50}];
get_ref_loss(4010201) -> [{1,50000},{10030,2}];
get_ref_loss(4020201) -> [{1,100000},{10030,4}];
get_ref_loss(4030201) -> [{1,200000},{10030,8}];
get_ref_loss(4040201) -> [{1,300000},{10030,12}];
get_ref_loss(4050201) -> [{1,400000},{10030,16}];
get_ref_loss(4060201) -> [{1,500000},{10030,20}];
get_ref_loss(4070201) -> [{1,650000},{10030,26}];
get_ref_loss(4080201) -> [{1,800000},{10030,32}];
get_ref_loss(4090201) -> [{1,1000000},{10030,40}];
get_ref_loss(4100201) -> [{1,1250000},{10030,50}];
get_ref_loss(4010202) -> [{1,50000},{10030,2}];
get_ref_loss(4020202) -> [{1,100000},{10030,4}];
get_ref_loss(4030202) -> [{1,200000},{10030,8}];
get_ref_loss(4040202) -> [{1,300000},{10030,12}];
get_ref_loss(4050202) -> [{1,400000},{10030,16}];
get_ref_loss(4060202) -> [{1,500000},{10030,20}];
get_ref_loss(4070202) -> [{1,650000},{10030,26}];
get_ref_loss(4080202) -> [{1,800000},{10030,32}];
get_ref_loss(4090202) -> [{1,1000000},{10030,40}];
get_ref_loss(4100202) -> [{1,1250000},{10030,50}];
get_ref_loss(4010203) -> [{1,50000},{10030,2}];
get_ref_loss(4020203) -> [{1,100000},{10030,4}];
get_ref_loss(4030203) -> [{1,200000},{10030,8}];
get_ref_loss(4040203) -> [{1,300000},{10030,12}];
get_ref_loss(4050203) -> [{1,400000},{10030,16}];
get_ref_loss(4060203) -> [{1,500000},{10030,20}];
get_ref_loss(4070203) -> [{1,650000},{10030,26}];
get_ref_loss(4080203) -> [{1,800000},{10030,32}];
get_ref_loss(4090203) -> [{1,1000000},{10030,40}];
get_ref_loss(4100203) -> [{1,1250000},{10030,50}];
get_ref_loss(4010204) -> [{1,50000},{10030,2}];
get_ref_loss(4020204) -> [{1,100000},{10030,4}];
get_ref_loss(4030204) -> [{1,200000},{10030,8}];
get_ref_loss(4040204) -> [{1,300000},{10030,12}];
get_ref_loss(4050204) -> [{1,400000},{10030,16}];
get_ref_loss(4060204) -> [{1,500000},{10030,20}];
get_ref_loss(4070204) -> [{1,650000},{10030,26}];
get_ref_loss(4080204) -> [{1,800000},{10030,32}];
get_ref_loss(4090204) -> [{1,1000000},{10030,40}];
get_ref_loss(4100204) -> [{1,1250000},{10030,50}];
get_ref_loss(5010001) -> [{1,50000},{10030,2}];
get_ref_loss(5020001) -> [{1,100000},{10030,4}];
get_ref_loss(5030001) -> [{1,200000},{10030,8}];
get_ref_loss(5040001) -> [{1,300000},{10030,12}];
get_ref_loss(5050001) -> [{1,400000},{10030,16}];
get_ref_loss(5060001) -> [{1,500000},{10030,20}];
get_ref_loss(5070001) -> [{1,650000},{10030,26}];
get_ref_loss(5080001) -> [{1,800000},{10030,32}];
get_ref_loss(5090001) -> [{1,1000000},{10030,40}];
get_ref_loss(5100001) -> [{1,1250000},{10030,50}];
get_ref_loss(5010002) -> [{1,50000},{10030,2}];
get_ref_loss(5020002) -> [{1,100000},{10030,4}];
get_ref_loss(5030002) -> [{1,200000},{10030,8}];
get_ref_loss(5040002) -> [{1,300000},{10030,12}];
get_ref_loss(5050002) -> [{1,400000},{10030,16}];
get_ref_loss(5060002) -> [{1,500000},{10030,20}];
get_ref_loss(5070002) -> [{1,650000},{10030,26}];
get_ref_loss(5080002) -> [{1,800000},{10030,32}];
get_ref_loss(5090002) -> [{1,1000000},{10030,40}];
get_ref_loss(5100002) -> [{1,1250000},{10030,50}];
get_ref_loss(5010003) -> [{1,50000},{10030,2}];
get_ref_loss(5020003) -> [{1,100000},{10030,4}];
get_ref_loss(5030003) -> [{1,200000},{10030,8}];
get_ref_loss(5040003) -> [{1,300000},{10030,12}];
get_ref_loss(5050003) -> [{1,400000},{10030,16}];
get_ref_loss(5060003) -> [{1,500000},{10030,20}];
get_ref_loss(5070003) -> [{1,650000},{10030,26}];
get_ref_loss(5080003) -> [{1,800000},{10030,32}];
get_ref_loss(5090003) -> [{1,1000000},{10030,40}];
get_ref_loss(5100003) -> [{1,1250000},{10030,50}];
get_ref_loss(5010004) -> [{1,50000},{10030,2}];
get_ref_loss(5020004) -> [{1,100000},{10030,4}];
get_ref_loss(5030004) -> [{1,200000},{10030,8}];
get_ref_loss(5040004) -> [{1,300000},{10030,12}];
get_ref_loss(5050004) -> [{1,400000},{10030,16}];
get_ref_loss(5060004) -> [{1,500000},{10030,20}];
get_ref_loss(5070004) -> [{1,650000},{10030,26}];
get_ref_loss(5080004) -> [{1,800000},{10030,32}];
get_ref_loss(5090004) -> [{1,1000000},{10030,40}];
get_ref_loss(5100004) -> [{1,1250000},{10030,50}];
get_ref_loss(5010101) -> [{1,50000},{10030,2}];
get_ref_loss(5020101) -> [{1,100000},{10030,4}];
get_ref_loss(5030101) -> [{1,200000},{10030,8}];
get_ref_loss(5040101) -> [{1,300000},{10030,12}];
get_ref_loss(5050101) -> [{1,400000},{10030,16}];
get_ref_loss(5060101) -> [{1,500000},{10030,20}];
get_ref_loss(5070101) -> [{1,650000},{10030,26}];
get_ref_loss(5080101) -> [{1,800000},{10030,32}];
get_ref_loss(5090101) -> [{1,1000000},{10030,40}];
get_ref_loss(5100101) -> [{1,1250000},{10030,50}];
get_ref_loss(5010102) -> [{1,50000},{10030,2}];
get_ref_loss(5020102) -> [{1,100000},{10030,4}];
get_ref_loss(5030102) -> [{1,200000},{10030,8}];
get_ref_loss(5040102) -> [{1,300000},{10030,12}];
get_ref_loss(5050102) -> [{1,400000},{10030,16}];
get_ref_loss(5060102) -> [{1,500000},{10030,20}];
get_ref_loss(5070102) -> [{1,650000},{10030,26}];
get_ref_loss(5080102) -> [{1,800000},{10030,32}];
get_ref_loss(5090102) -> [{1,1000000},{10030,40}];
get_ref_loss(5100102) -> [{1,1250000},{10030,50}];
get_ref_loss(5010103) -> [{1,50000},{10030,2}];
get_ref_loss(5020103) -> [{1,100000},{10030,4}];
get_ref_loss(5030103) -> [{1,200000},{10030,8}];
get_ref_loss(5040103) -> [{1,300000},{10030,12}];
get_ref_loss(5050103) -> [{1,400000},{10030,16}];
get_ref_loss(5060103) -> [{1,500000},{10030,20}];
get_ref_loss(5070103) -> [{1,650000},{10030,26}];
get_ref_loss(5080103) -> [{1,800000},{10030,32}];
get_ref_loss(5090103) -> [{1,1000000},{10030,40}];
get_ref_loss(5100103) -> [{1,1250000},{10030,50}];
get_ref_loss(5010104) -> [{1,50000},{10030,2}];
get_ref_loss(5020104) -> [{1,100000},{10030,4}];
get_ref_loss(5030104) -> [{1,200000},{10030,8}];
get_ref_loss(5040104) -> [{1,300000},{10030,12}];
get_ref_loss(5050104) -> [{1,400000},{10030,16}];
get_ref_loss(5060104) -> [{1,500000},{10030,20}];
get_ref_loss(5070104) -> [{1,650000},{10030,26}];
get_ref_loss(5080104) -> [{1,800000},{10030,32}];
get_ref_loss(5090104) -> [{1,1000000},{10030,40}];
get_ref_loss(5100104) -> [{1,1250000},{10030,50}];
get_ref_loss(5010201) -> [{1,50000},{10030,2}];
get_ref_loss(5020201) -> [{1,100000},{10030,4}];
get_ref_loss(5030201) -> [{1,200000},{10030,8}];
get_ref_loss(5040201) -> [{1,300000},{10030,12}];
get_ref_loss(5050201) -> [{1,400000},{10030,16}];
get_ref_loss(5060201) -> [{1,500000},{10030,20}];
get_ref_loss(5070201) -> [{1,650000},{10030,26}];
get_ref_loss(5080201) -> [{1,800000},{10030,32}];
get_ref_loss(5090201) -> [{1,1000000},{10030,40}];
get_ref_loss(5100201) -> [{1,1250000},{10030,50}];
get_ref_loss(5010202) -> [{1,50000},{10030,2}];
get_ref_loss(5020202) -> [{1,100000},{10030,4}];
get_ref_loss(5030202) -> [{1,200000},{10030,8}];
get_ref_loss(5040202) -> [{1,300000},{10030,12}];
get_ref_loss(5050202) -> [{1,400000},{10030,16}];
get_ref_loss(5060202) -> [{1,500000},{10030,20}];
get_ref_loss(5070202) -> [{1,650000},{10030,26}];
get_ref_loss(5080202) -> [{1,800000},{10030,32}];
get_ref_loss(5090202) -> [{1,1000000},{10030,40}];
get_ref_loss(5100202) -> [{1,1250000},{10030,50}];
get_ref_loss(5010203) -> [{1,50000},{10030,2}];
get_ref_loss(5020203) -> [{1,100000},{10030,4}];
get_ref_loss(5030203) -> [{1,200000},{10030,8}];
get_ref_loss(5040203) -> [{1,300000},{10030,12}];
get_ref_loss(5050203) -> [{1,400000},{10030,16}];
get_ref_loss(5060203) -> [{1,500000},{10030,20}];
get_ref_loss(5070203) -> [{1,650000},{10030,26}];
get_ref_loss(5080203) -> [{1,800000},{10030,32}];
get_ref_loss(5090203) -> [{1,1000000},{10030,40}];
get_ref_loss(5100203) -> [{1,1250000},{10030,50}];
get_ref_loss(5010204) -> [{1,50000},{10030,2}];
get_ref_loss(5020204) -> [{1,100000},{10030,4}];
get_ref_loss(5030204) -> [{1,200000},{10030,8}];
get_ref_loss(5040204) -> [{1,300000},{10030,12}];
get_ref_loss(5050204) -> [{1,400000},{10030,16}];
get_ref_loss(5060204) -> [{1,500000},{10030,20}];
get_ref_loss(5070204) -> [{1,650000},{10030,26}];
get_ref_loss(5080204) -> [{1,800000},{10030,32}];
get_ref_loss(5090204) -> [{1,1000000},{10030,40}];
get_ref_loss(5100204) -> [{1,1250000},{10030,50}];
get_ref_loss(6010001) -> [{1,50000},{10030,2}];
get_ref_loss(6020001) -> [{1,100000},{10030,4}];
get_ref_loss(6030001) -> [{1,200000},{10030,8}];
get_ref_loss(6040001) -> [{1,300000},{10030,12}];
get_ref_loss(6050001) -> [{1,400000},{10030,16}];
get_ref_loss(6060001) -> [{1,500000},{10030,20}];
get_ref_loss(6070001) -> [{1,650000},{10030,26}];
get_ref_loss(6080001) -> [{1,800000},{10030,32}];
get_ref_loss(6090001) -> [{1,1000000},{10030,40}];
get_ref_loss(6100001) -> [{1,1250000},{10030,50}];
get_ref_loss(6010002) -> [{1,50000},{10030,2}];
get_ref_loss(6020002) -> [{1,100000},{10030,4}];
get_ref_loss(6030002) -> [{1,200000},{10030,8}];
get_ref_loss(6040002) -> [{1,300000},{10030,12}];
get_ref_loss(6050002) -> [{1,400000},{10030,16}];
get_ref_loss(6060002) -> [{1,500000},{10030,20}];
get_ref_loss(6070002) -> [{1,650000},{10030,26}];
get_ref_loss(6080002) -> [{1,800000},{10030,32}];
get_ref_loss(6090002) -> [{1,1000000},{10030,40}];
get_ref_loss(6100002) -> [{1,1250000},{10030,50}];
get_ref_loss(6010003) -> [{1,50000},{10030,2}];
get_ref_loss(6020003) -> [{1,100000},{10030,4}];
get_ref_loss(6030003) -> [{1,200000},{10030,8}];
get_ref_loss(6040003) -> [{1,300000},{10030,12}];
get_ref_loss(6050003) -> [{1,400000},{10030,16}];
get_ref_loss(6060003) -> [{1,500000},{10030,20}];
get_ref_loss(6070003) -> [{1,650000},{10030,26}];
get_ref_loss(6080003) -> [{1,800000},{10030,32}];
get_ref_loss(6090003) -> [{1,1000000},{10030,40}];
get_ref_loss(6100003) -> [{1,1250000},{10030,50}];
get_ref_loss(6010004) -> [{1,50000},{10030,2}];
get_ref_loss(6020004) -> [{1,100000},{10030,4}];
get_ref_loss(6030004) -> [{1,200000},{10030,8}];
get_ref_loss(6040004) -> [{1,300000},{10030,12}];
get_ref_loss(6050004) -> [{1,400000},{10030,16}];
get_ref_loss(6060004) -> [{1,500000},{10030,20}];
get_ref_loss(6070004) -> [{1,650000},{10030,26}];
get_ref_loss(6080004) -> [{1,800000},{10030,32}];
get_ref_loss(6090004) -> [{1,1000000},{10030,40}];
get_ref_loss(6100004) -> [{1,1250000},{10030,50}];
get_ref_loss(6010101) -> [{1,50000},{10030,2}];
get_ref_loss(6020101) -> [{1,100000},{10030,4}];
get_ref_loss(6030101) -> [{1,200000},{10030,8}];
get_ref_loss(6040101) -> [{1,300000},{10030,12}];
get_ref_loss(6050101) -> [{1,400000},{10030,16}];
get_ref_loss(6060101) -> [{1,500000},{10030,20}];
get_ref_loss(6070101) -> [{1,650000},{10030,26}];
get_ref_loss(6080101) -> [{1,800000},{10030,32}];
get_ref_loss(6090101) -> [{1,1000000},{10030,40}];
get_ref_loss(6100101) -> [{1,1250000},{10030,50}];
get_ref_loss(6010102) -> [{1,50000},{10030,2}];
get_ref_loss(6020102) -> [{1,100000},{10030,4}];
get_ref_loss(6030102) -> [{1,200000},{10030,8}];
get_ref_loss(6040102) -> [{1,300000},{10030,12}];
get_ref_loss(6050102) -> [{1,400000},{10030,16}];
get_ref_loss(6060102) -> [{1,500000},{10030,20}];
get_ref_loss(6070102) -> [{1,650000},{10030,26}];
get_ref_loss(6080102) -> [{1,800000},{10030,32}];
get_ref_loss(6090102) -> [{1,1000000},{10030,40}];
get_ref_loss(6100102) -> [{1,1250000},{10030,50}];
get_ref_loss(6010103) -> [{1,50000},{10030,2}];
get_ref_loss(6020103) -> [{1,100000},{10030,4}];
get_ref_loss(6030103) -> [{1,200000},{10030,8}];
get_ref_loss(6040103) -> [{1,300000},{10030,12}];
get_ref_loss(6050103) -> [{1,400000},{10030,16}];
get_ref_loss(6060103) -> [{1,500000},{10030,20}];
get_ref_loss(6070103) -> [{1,650000},{10030,26}];
get_ref_loss(6080103) -> [{1,800000},{10030,32}];
get_ref_loss(6090103) -> [{1,1000000},{10030,40}];
get_ref_loss(6100103) -> [{1,1250000},{10030,50}];
get_ref_loss(6010104) -> [{1,50000},{10030,2}];
get_ref_loss(6020104) -> [{1,100000},{10030,4}];
get_ref_loss(6030104) -> [{1,200000},{10030,8}];
get_ref_loss(6040104) -> [{1,300000},{10030,12}];
get_ref_loss(6050104) -> [{1,400000},{10030,16}];
get_ref_loss(6060104) -> [{1,500000},{10030,20}];
get_ref_loss(6070104) -> [{1,650000},{10030,26}];
get_ref_loss(6080104) -> [{1,800000},{10030,32}];
get_ref_loss(6090104) -> [{1,1000000},{10030,40}];
get_ref_loss(6100104) -> [{1,1250000},{10030,50}];
get_ref_loss(6010201) -> [{1,50000},{10030,2}];
get_ref_loss(6020201) -> [{1,100000},{10030,4}];
get_ref_loss(6030201) -> [{1,200000},{10030,8}];
get_ref_loss(6040201) -> [{1,300000},{10030,12}];
get_ref_loss(6050201) -> [{1,400000},{10030,16}];
get_ref_loss(6060201) -> [{1,500000},{10030,20}];
get_ref_loss(6070201) -> [{1,650000},{10030,26}];
get_ref_loss(6080201) -> [{1,800000},{10030,32}];
get_ref_loss(6090201) -> [{1,1000000},{10030,40}];
get_ref_loss(6100201) -> [{1,1250000},{10030,50}];
get_ref_loss(6010202) -> [{1,50000},{10030,2}];
get_ref_loss(6020202) -> [{1,100000},{10030,4}];
get_ref_loss(6030202) -> [{1,200000},{10030,8}];
get_ref_loss(6040202) -> [{1,300000},{10030,12}];
get_ref_loss(6050202) -> [{1,400000},{10030,16}];
get_ref_loss(6060202) -> [{1,500000},{10030,20}];
get_ref_loss(6070202) -> [{1,650000},{10030,26}];
get_ref_loss(6080202) -> [{1,800000},{10030,32}];
get_ref_loss(6090202) -> [{1,1000000},{10030,40}];
get_ref_loss(6100202) -> [{1,1250000},{10030,50}];
get_ref_loss(6010203) -> [{1,50000},{10030,2}];
get_ref_loss(6020203) -> [{1,100000},{10030,4}];
get_ref_loss(6030203) -> [{1,200000},{10030,8}];
get_ref_loss(6040203) -> [{1,300000},{10030,12}];
get_ref_loss(6050203) -> [{1,400000},{10030,16}];
get_ref_loss(6060203) -> [{1,500000},{10030,20}];
get_ref_loss(6070203) -> [{1,650000},{10030,26}];
get_ref_loss(6080203) -> [{1,800000},{10030,32}];
get_ref_loss(6090203) -> [{1,1000000},{10030,40}];
get_ref_loss(6100203) -> [{1,1250000},{10030,50}];
get_ref_loss(6010204) -> [{1,50000},{10030,2}];
get_ref_loss(6020204) -> [{1,100000},{10030,4}];
get_ref_loss(6030204) -> [{1,200000},{10030,8}];
get_ref_loss(6040204) -> [{1,300000},{10030,12}];
get_ref_loss(6050204) -> [{1,400000},{10030,16}];
get_ref_loss(6060204) -> [{1,500000},{10030,20}];
get_ref_loss(6070204) -> [{1,650000},{10030,26}];
get_ref_loss(6080204) -> [{1,800000},{10030,32}];
get_ref_loss(6090204) -> [{1,1000000},{10030,40}];
get_ref_loss(6100204) -> [{1,1250000},{10030,50}];
get_ref_loss(7010001) -> [{1,50000},{10030,2}];
get_ref_loss(7020001) -> [{1,100000},{10030,4}];
get_ref_loss(7030001) -> [{1,200000},{10030,8}];
get_ref_loss(7040001) -> [{1,300000},{10030,12}];
get_ref_loss(7050001) -> [{1,400000},{10030,16}];
get_ref_loss(7060001) -> [{1,500000},{10030,20}];
get_ref_loss(7070001) -> [{1,650000},{10030,26}];
get_ref_loss(7080001) -> [{1,800000},{10030,32}];
get_ref_loss(7090001) -> [{1,1000000},{10030,40}];
get_ref_loss(7100001) -> [{1,1250000},{10030,50}];
get_ref_loss(7010002) -> [{1,50000},{10030,2}];
get_ref_loss(7020002) -> [{1,100000},{10030,4}];
get_ref_loss(7030002) -> [{1,200000},{10030,8}];
get_ref_loss(7040002) -> [{1,300000},{10030,12}];
get_ref_loss(7050002) -> [{1,400000},{10030,16}];
get_ref_loss(7060002) -> [{1,500000},{10030,20}];
get_ref_loss(7070002) -> [{1,650000},{10030,26}];
get_ref_loss(7080002) -> [{1,800000},{10030,32}];
get_ref_loss(7090002) -> [{1,1000000},{10030,40}];
get_ref_loss(7100002) -> [{1,1250000},{10030,50}];
get_ref_loss(7010003) -> [{1,50000},{10030,2}];
get_ref_loss(7020003) -> [{1,100000},{10030,4}];
get_ref_loss(7030003) -> [{1,200000},{10030,8}];
get_ref_loss(7040003) -> [{1,300000},{10030,12}];
get_ref_loss(7050003) -> [{1,400000},{10030,16}];
get_ref_loss(7060003) -> [{1,500000},{10030,20}];
get_ref_loss(7070003) -> [{1,650000},{10030,26}];
get_ref_loss(7080003) -> [{1,800000},{10030,32}];
get_ref_loss(7090003) -> [{1,1000000},{10030,40}];
get_ref_loss(7100003) -> [{1,1250000},{10030,50}];
get_ref_loss(7010004) -> [{1,50000},{10030,2}];
get_ref_loss(7020004) -> [{1,100000},{10030,4}];
get_ref_loss(7030004) -> [{1,200000},{10030,8}];
get_ref_loss(7040004) -> [{1,300000},{10030,12}];
get_ref_loss(7050004) -> [{1,400000},{10030,16}];
get_ref_loss(7060004) -> [{1,500000},{10030,20}];
get_ref_loss(7070004) -> [{1,650000},{10030,26}];
get_ref_loss(7080004) -> [{1,800000},{10030,32}];
get_ref_loss(7090004) -> [{1,1000000},{10030,40}];
get_ref_loss(7100004) -> [{1,1250000},{10030,50}];
get_ref_loss(7010101) -> [{1,50000},{10030,2}];
get_ref_loss(7020101) -> [{1,100000},{10030,4}];
get_ref_loss(7030101) -> [{1,200000},{10030,8}];
get_ref_loss(7040101) -> [{1,300000},{10030,12}];
get_ref_loss(7050101) -> [{1,400000},{10030,16}];
get_ref_loss(7060101) -> [{1,500000},{10030,20}];
get_ref_loss(7070101) -> [{1,650000},{10030,26}];
get_ref_loss(7080101) -> [{1,800000},{10030,32}];
get_ref_loss(7090101) -> [{1,1000000},{10030,40}];
get_ref_loss(7100101) -> [{1,1250000},{10030,50}];
get_ref_loss(7010102) -> [{1,50000},{10030,2}];
get_ref_loss(7020102) -> [{1,100000},{10030,4}];
get_ref_loss(7030102) -> [{1,200000},{10030,8}];
get_ref_loss(7040102) -> [{1,300000},{10030,12}];
get_ref_loss(7050102) -> [{1,400000},{10030,16}];
get_ref_loss(7060102) -> [{1,500000},{10030,20}];
get_ref_loss(7070102) -> [{1,650000},{10030,26}];
get_ref_loss(7080102) -> [{1,800000},{10030,32}];
get_ref_loss(7090102) -> [{1,1000000},{10030,40}];
get_ref_loss(7100102) -> [{1,1250000},{10030,50}];
get_ref_loss(7010103) -> [{1,50000},{10030,2}];
get_ref_loss(7020103) -> [{1,100000},{10030,4}];
get_ref_loss(7030103) -> [{1,200000},{10030,8}];
get_ref_loss(7040103) -> [{1,300000},{10030,12}];
get_ref_loss(7050103) -> [{1,400000},{10030,16}];
get_ref_loss(7060103) -> [{1,500000},{10030,20}];
get_ref_loss(7070103) -> [{1,650000},{10030,26}];
get_ref_loss(7080103) -> [{1,800000},{10030,32}];
get_ref_loss(7090103) -> [{1,1000000},{10030,40}];
get_ref_loss(7100103) -> [{1,1250000},{10030,50}];
get_ref_loss(7010104) -> [{1,50000},{10030,2}];
get_ref_loss(7020104) -> [{1,100000},{10030,4}];
get_ref_loss(7030104) -> [{1,200000},{10030,8}];
get_ref_loss(7040104) -> [{1,300000},{10030,12}];
get_ref_loss(7050104) -> [{1,400000},{10030,16}];
get_ref_loss(7060104) -> [{1,500000},{10030,20}];
get_ref_loss(7070104) -> [{1,650000},{10030,26}];
get_ref_loss(7080104) -> [{1,800000},{10030,32}];
get_ref_loss(7090104) -> [{1,1000000},{10030,40}];
get_ref_loss(7100104) -> [{1,1250000},{10030,50}];
get_ref_loss(7010201) -> [{1,50000},{10030,2}];
get_ref_loss(7020201) -> [{1,100000},{10030,4}];
get_ref_loss(7030201) -> [{1,200000},{10030,8}];
get_ref_loss(7040201) -> [{1,300000},{10030,12}];
get_ref_loss(7050201) -> [{1,400000},{10030,16}];
get_ref_loss(7060201) -> [{1,500000},{10030,20}];
get_ref_loss(7070201) -> [{1,650000},{10030,26}];
get_ref_loss(7080201) -> [{1,800000},{10030,32}];
get_ref_loss(7090201) -> [{1,1000000},{10030,40}];
get_ref_loss(7100201) -> [{1,1250000},{10030,50}];
get_ref_loss(7010202) -> [{1,50000},{10030,2}];
get_ref_loss(7020202) -> [{1,100000},{10030,4}];
get_ref_loss(7030202) -> [{1,200000},{10030,8}];
get_ref_loss(7040202) -> [{1,300000},{10030,12}];
get_ref_loss(7050202) -> [{1,400000},{10030,16}];
get_ref_loss(7060202) -> [{1,500000},{10030,20}];
get_ref_loss(7070202) -> [{1,650000},{10030,26}];
get_ref_loss(7080202) -> [{1,800000},{10030,32}];
get_ref_loss(7090202) -> [{1,1000000},{10030,40}];
get_ref_loss(7100202) -> [{1,1250000},{10030,50}];
get_ref_loss(7010203) -> [{1,50000},{10030,2}];
get_ref_loss(7020203) -> [{1,100000},{10030,4}];
get_ref_loss(7030203) -> [{1,200000},{10030,8}];
get_ref_loss(7040203) -> [{1,300000},{10030,12}];
get_ref_loss(7050203) -> [{1,400000},{10030,16}];
get_ref_loss(7060203) -> [{1,500000},{10030,20}];
get_ref_loss(7070203) -> [{1,650000},{10030,26}];
get_ref_loss(7080203) -> [{1,800000},{10030,32}];
get_ref_loss(7090203) -> [{1,1000000},{10030,40}];
get_ref_loss(7100203) -> [{1,1250000},{10030,50}];
get_ref_loss(7010204) -> [{1,50000},{10030,2}];
get_ref_loss(7020204) -> [{1,100000},{10030,4}];
get_ref_loss(7030204) -> [{1,200000},{10030,8}];
get_ref_loss(7040204) -> [{1,300000},{10030,12}];
get_ref_loss(7050204) -> [{1,400000},{10030,16}];
get_ref_loss(7060204) -> [{1,500000},{10030,20}];
get_ref_loss(7070204) -> [{1,650000},{10030,26}];
get_ref_loss(7080204) -> [{1,800000},{10030,32}];
get_ref_loss(7090204) -> [{1,1000000},{10030,40}];
get_ref_loss(7100204) -> [{1,1250000},{10030,50}];
get_ref_loss(8010001) -> [{1,50000},{10030,2}];
get_ref_loss(8020001) -> [{1,100000},{10030,4}];
get_ref_loss(8030001) -> [{1,200000},{10030,8}];
get_ref_loss(8040001) -> [{1,300000},{10030,12}];
get_ref_loss(8050001) -> [{1,400000},{10030,16}];
get_ref_loss(8060001) -> [{1,500000},{10030,20}];
get_ref_loss(8070001) -> [{1,650000},{10030,26}];
get_ref_loss(8080001) -> [{1,800000},{10030,32}];
get_ref_loss(8090001) -> [{1,1000000},{10030,40}];
get_ref_loss(8100001) -> [{1,1250000},{10030,50}];
get_ref_loss(8010002) -> [{1,50000},{10030,2}];
get_ref_loss(8020002) -> [{1,100000},{10030,4}];
get_ref_loss(8030002) -> [{1,200000},{10030,8}];
get_ref_loss(8040002) -> [{1,300000},{10030,12}];
get_ref_loss(8050002) -> [{1,400000},{10030,16}];
get_ref_loss(8060002) -> [{1,500000},{10030,20}];
get_ref_loss(8070002) -> [{1,650000},{10030,26}];
get_ref_loss(8080002) -> [{1,800000},{10030,32}];
get_ref_loss(8090002) -> [{1,1000000},{10030,40}];
get_ref_loss(8100002) -> [{1,1250000},{10030,50}];
get_ref_loss(8010003) -> [{1,50000},{10030,2}];
get_ref_loss(8020003) -> [{1,100000},{10030,4}];
get_ref_loss(8030003) -> [{1,200000},{10030,8}];
get_ref_loss(8040003) -> [{1,300000},{10030,12}];
get_ref_loss(8050003) -> [{1,400000},{10030,16}];
get_ref_loss(8060003) -> [{1,500000},{10030,20}];
get_ref_loss(8070003) -> [{1,650000},{10030,26}];
get_ref_loss(8080003) -> [{1,800000},{10030,32}];
get_ref_loss(8090003) -> [{1,1000000},{10030,40}];
get_ref_loss(8100003) -> [{1,1250000},{10030,50}];
get_ref_loss(8010004) -> [{1,50000},{10030,2}];
get_ref_loss(8020004) -> [{1,100000},{10030,4}];
get_ref_loss(8030004) -> [{1,200000},{10030,8}];
get_ref_loss(8040004) -> [{1,300000},{10030,12}];
get_ref_loss(8050004) -> [{1,400000},{10030,16}];
get_ref_loss(8060004) -> [{1,500000},{10030,20}];
get_ref_loss(8070004) -> [{1,650000},{10030,26}];
get_ref_loss(8080004) -> [{1,800000},{10030,32}];
get_ref_loss(8090004) -> [{1,1000000},{10030,40}];
get_ref_loss(8100004) -> [{1,1250000},{10030,50}];
get_ref_loss(8010101) -> [{1,50000},{10030,2}];
get_ref_loss(8020101) -> [{1,100000},{10030,4}];
get_ref_loss(8030101) -> [{1,200000},{10030,8}];
get_ref_loss(8040101) -> [{1,300000},{10030,12}];
get_ref_loss(8050101) -> [{1,400000},{10030,16}];
get_ref_loss(8060101) -> [{1,500000},{10030,20}];
get_ref_loss(8070101) -> [{1,650000},{10030,26}];
get_ref_loss(8080101) -> [{1,800000},{10030,32}];
get_ref_loss(8090101) -> [{1,1000000},{10030,40}];
get_ref_loss(8100101) -> [{1,1250000},{10030,50}];
get_ref_loss(8010102) -> [{1,50000},{10030,2}];
get_ref_loss(8020102) -> [{1,100000},{10030,4}];
get_ref_loss(8030102) -> [{1,200000},{10030,8}];
get_ref_loss(8040102) -> [{1,300000},{10030,12}];
get_ref_loss(8050102) -> [{1,400000},{10030,16}];
get_ref_loss(8060102) -> [{1,500000},{10030,20}];
get_ref_loss(8070102) -> [{1,650000},{10030,26}];
get_ref_loss(8080102) -> [{1,800000},{10030,32}];
get_ref_loss(8090102) -> [{1,1000000},{10030,40}];
get_ref_loss(8100102) -> [{1,1250000},{10030,50}];
get_ref_loss(8010103) -> [{1,50000},{10030,2}];
get_ref_loss(8020103) -> [{1,100000},{10030,4}];
get_ref_loss(8030103) -> [{1,200000},{10030,8}];
get_ref_loss(8040103) -> [{1,300000},{10030,12}];
get_ref_loss(8050103) -> [{1,400000},{10030,16}];
get_ref_loss(8060103) -> [{1,500000},{10030,20}];
get_ref_loss(8070103) -> [{1,650000},{10030,26}];
get_ref_loss(8080103) -> [{1,800000},{10030,32}];
get_ref_loss(8090103) -> [{1,1000000},{10030,40}];
get_ref_loss(8100103) -> [{1,1250000},{10030,50}];
get_ref_loss(8010104) -> [{1,50000},{10030,2}];
get_ref_loss(8020104) -> [{1,100000},{10030,4}];
get_ref_loss(8030104) -> [{1,200000},{10030,8}];
get_ref_loss(8040104) -> [{1,300000},{10030,12}];
get_ref_loss(8050104) -> [{1,400000},{10030,16}];
get_ref_loss(8060104) -> [{1,500000},{10030,20}];
get_ref_loss(8070104) -> [{1,650000},{10030,26}];
get_ref_loss(8080104) -> [{1,800000},{10030,32}];
get_ref_loss(8090104) -> [{1,1000000},{10030,40}];
get_ref_loss(8100104) -> [{1,1250000},{10030,50}];
get_ref_loss(8010201) -> [{1,50000},{10030,2}];
get_ref_loss(8020201) -> [{1,100000},{10030,4}];
get_ref_loss(8030201) -> [{1,200000},{10030,8}];
get_ref_loss(8040201) -> [{1,300000},{10030,12}];
get_ref_loss(8050201) -> [{1,400000},{10030,16}];
get_ref_loss(8060201) -> [{1,500000},{10030,20}];
get_ref_loss(8070201) -> [{1,650000},{10030,26}];
get_ref_loss(8080201) -> [{1,800000},{10030,32}];
get_ref_loss(8090201) -> [{1,1000000},{10030,40}];
get_ref_loss(8100201) -> [{1,1250000},{10030,50}];
get_ref_loss(8010202) -> [{1,50000},{10030,2}];
get_ref_loss(8020202) -> [{1,100000},{10030,4}];
get_ref_loss(8030202) -> [{1,200000},{10030,8}];
get_ref_loss(8040202) -> [{1,300000},{10030,12}];
get_ref_loss(8050202) -> [{1,400000},{10030,16}];
get_ref_loss(8060202) -> [{1,500000},{10030,20}];
get_ref_loss(8070202) -> [{1,650000},{10030,26}];
get_ref_loss(8080202) -> [{1,800000},{10030,32}];
get_ref_loss(8090202) -> [{1,1000000},{10030,40}];
get_ref_loss(8100202) -> [{1,1250000},{10030,50}];
get_ref_loss(8010203) -> [{1,50000},{10030,2}];
get_ref_loss(8020203) -> [{1,100000},{10030,4}];
get_ref_loss(8030203) -> [{1,200000},{10030,8}];
get_ref_loss(8040203) -> [{1,300000},{10030,12}];
get_ref_loss(8050203) -> [{1,400000},{10030,16}];
get_ref_loss(8060203) -> [{1,500000},{10030,20}];
get_ref_loss(8070203) -> [{1,650000},{10030,26}];
get_ref_loss(8080203) -> [{1,800000},{10030,32}];
get_ref_loss(8090203) -> [{1,1000000},{10030,40}];
get_ref_loss(8100203) -> [{1,1250000},{10030,50}];
get_ref_loss(8010204) -> [{1,50000},{10030,2}];
get_ref_loss(8020204) -> [{1,100000},{10030,4}];
get_ref_loss(8030204) -> [{1,200000},{10030,8}];
get_ref_loss(8040204) -> [{1,300000},{10030,12}];
get_ref_loss(8050204) -> [{1,400000},{10030,16}];
get_ref_loss(8060204) -> [{1,500000},{10030,20}];
get_ref_loss(8070204) -> [{1,650000},{10030,26}];
get_ref_loss(8080204) -> [{1,800000},{10030,32}];
get_ref_loss(8090204) -> [{1,1000000},{10030,40}];
get_ref_loss(8100204) -> [{1,1250000},{10030,50}];
get_ref_loss(9010001) -> [{1,50000},{10030,2}];
get_ref_loss(9020001) -> [{1,100000},{10030,4}];
get_ref_loss(9030001) -> [{1,200000},{10030,8}];
get_ref_loss(9040001) -> [{1,300000},{10030,12}];
get_ref_loss(9050001) -> [{1,400000},{10030,16}];
get_ref_loss(9060001) -> [{1,500000},{10030,20}];
get_ref_loss(9070001) -> [{1,650000},{10030,26}];
get_ref_loss(9080001) -> [{1,800000},{10030,32}];
get_ref_loss(9090001) -> [{1,1000000},{10030,40}];
get_ref_loss(9100001) -> [{1,1250000},{10030,50}];
get_ref_loss(9010002) -> [{1,50000},{10030,2}];
get_ref_loss(9020002) -> [{1,100000},{10030,4}];
get_ref_loss(9030002) -> [{1,200000},{10030,8}];
get_ref_loss(9040002) -> [{1,300000},{10030,12}];
get_ref_loss(9050002) -> [{1,400000},{10030,16}];
get_ref_loss(9060002) -> [{1,500000},{10030,20}];
get_ref_loss(9070002) -> [{1,650000},{10030,26}];
get_ref_loss(9080002) -> [{1,800000},{10030,32}];
get_ref_loss(9090002) -> [{1,1000000},{10030,40}];
get_ref_loss(9100002) -> [{1,1250000},{10030,50}];
get_ref_loss(9010003) -> [{1,50000},{10030,2}];
get_ref_loss(9020003) -> [{1,100000},{10030,4}];
get_ref_loss(9030003) -> [{1,200000},{10030,8}];
get_ref_loss(9040003) -> [{1,300000},{10030,12}];
get_ref_loss(9050003) -> [{1,400000},{10030,16}];
get_ref_loss(9060003) -> [{1,500000},{10030,20}];
get_ref_loss(9070003) -> [{1,650000},{10030,26}];
get_ref_loss(9080003) -> [{1,800000},{10030,32}];
get_ref_loss(9090003) -> [{1,1000000},{10030,40}];
get_ref_loss(9100003) -> [{1,1250000},{10030,50}];
get_ref_loss(9010004) -> [{1,50000},{10030,2}];
get_ref_loss(9020004) -> [{1,100000},{10030,4}];
get_ref_loss(9030004) -> [{1,200000},{10030,8}];
get_ref_loss(9040004) -> [{1,300000},{10030,12}];
get_ref_loss(9050004) -> [{1,400000},{10030,16}];
get_ref_loss(9060004) -> [{1,500000},{10030,20}];
get_ref_loss(9070004) -> [{1,650000},{10030,26}];
get_ref_loss(9080004) -> [{1,800000},{10030,32}];
get_ref_loss(9090004) -> [{1,1000000},{10030,40}];
get_ref_loss(9100004) -> [{1,1250000},{10030,50}];
get_ref_loss(9010101) -> [{1,50000},{10030,2}];
get_ref_loss(9020101) -> [{1,100000},{10030,4}];
get_ref_loss(9030101) -> [{1,200000},{10030,8}];
get_ref_loss(9040101) -> [{1,300000},{10030,12}];
get_ref_loss(9050101) -> [{1,400000},{10030,16}];
get_ref_loss(9060101) -> [{1,500000},{10030,20}];
get_ref_loss(9070101) -> [{1,650000},{10030,26}];
get_ref_loss(9080101) -> [{1,800000},{10030,32}];
get_ref_loss(9090101) -> [{1,1000000},{10030,40}];
get_ref_loss(9100101) -> [{1,1250000},{10030,50}];
get_ref_loss(9010102) -> [{1,50000},{10030,2}];
get_ref_loss(9020102) -> [{1,100000},{10030,4}];
get_ref_loss(9030102) -> [{1,200000},{10030,8}];
get_ref_loss(9040102) -> [{1,300000},{10030,12}];
get_ref_loss(9050102) -> [{1,400000},{10030,16}];
get_ref_loss(9060102) -> [{1,500000},{10030,20}];
get_ref_loss(9070102) -> [{1,650000},{10030,26}];
get_ref_loss(9080102) -> [{1,800000},{10030,32}];
get_ref_loss(9090102) -> [{1,1000000},{10030,40}];
get_ref_loss(9100102) -> [{1,1250000},{10030,50}];
get_ref_loss(9010103) -> [{1,50000},{10030,2}];
get_ref_loss(9020103) -> [{1,100000},{10030,4}];
get_ref_loss(9030103) -> [{1,200000},{10030,8}];
get_ref_loss(9040103) -> [{1,300000},{10030,12}];
get_ref_loss(9050103) -> [{1,400000},{10030,16}];
get_ref_loss(9060103) -> [{1,500000},{10030,20}];
get_ref_loss(9070103) -> [{1,650000},{10030,26}];
get_ref_loss(9080103) -> [{1,800000},{10030,32}];
get_ref_loss(9090103) -> [{1,1000000},{10030,40}];
get_ref_loss(9100103) -> [{1,1250000},{10030,50}];
get_ref_loss(9010104) -> [{1,50000},{10030,2}];
get_ref_loss(9020104) -> [{1,100000},{10030,4}];
get_ref_loss(9030104) -> [{1,200000},{10030,8}];
get_ref_loss(9040104) -> [{1,300000},{10030,12}];
get_ref_loss(9050104) -> [{1,400000},{10030,16}];
get_ref_loss(9060104) -> [{1,500000},{10030,20}];
get_ref_loss(9070104) -> [{1,650000},{10030,26}];
get_ref_loss(9080104) -> [{1,800000},{10030,32}];
get_ref_loss(9090104) -> [{1,1000000},{10030,40}];
get_ref_loss(9100104) -> [{1,1250000},{10030,50}];
get_ref_loss(9010201) -> [{1,50000},{10030,2}];
get_ref_loss(9020201) -> [{1,100000},{10030,4}];
get_ref_loss(9030201) -> [{1,200000},{10030,8}];
get_ref_loss(9040201) -> [{1,300000},{10030,12}];
get_ref_loss(9050201) -> [{1,400000},{10030,16}];
get_ref_loss(9060201) -> [{1,500000},{10030,20}];
get_ref_loss(9070201) -> [{1,650000},{10030,26}];
get_ref_loss(9080201) -> [{1,800000},{10030,32}];
get_ref_loss(9090201) -> [{1,1000000},{10030,40}];
get_ref_loss(9100201) -> [{1,1250000},{10030,50}];
get_ref_loss(9010202) -> [{1,50000},{10030,2}];
get_ref_loss(9020202) -> [{1,100000},{10030,4}];
get_ref_loss(9030202) -> [{1,200000},{10030,8}];
get_ref_loss(9040202) -> [{1,300000},{10030,12}];
get_ref_loss(9050202) -> [{1,400000},{10030,16}];
get_ref_loss(9060202) -> [{1,500000},{10030,20}];
get_ref_loss(9070202) -> [{1,650000},{10030,26}];
get_ref_loss(9080202) -> [{1,800000},{10030,32}];
get_ref_loss(9090202) -> [{1,1000000},{10030,40}];
get_ref_loss(9100202) -> [{1,1250000},{10030,50}];
get_ref_loss(9010203) -> [{1,50000},{10030,2}];
get_ref_loss(9020203) -> [{1,100000},{10030,4}];
get_ref_loss(9030203) -> [{1,200000},{10030,8}];
get_ref_loss(9040203) -> [{1,300000},{10030,12}];
get_ref_loss(9050203) -> [{1,400000},{10030,16}];
get_ref_loss(9060203) -> [{1,500000},{10030,20}];
get_ref_loss(9070203) -> [{1,650000},{10030,26}];
get_ref_loss(9080203) -> [{1,800000},{10030,32}];
get_ref_loss(9090203) -> [{1,1000000},{10030,40}];
get_ref_loss(9100203) -> [{1,1250000},{10030,50}];
get_ref_loss(9010204) -> [{1,50000},{10030,2}];
get_ref_loss(9020204) -> [{1,100000},{10030,4}];
get_ref_loss(9030204) -> [{1,200000},{10030,8}];
get_ref_loss(9040204) -> [{1,300000},{10030,12}];
get_ref_loss(9050204) -> [{1,400000},{10030,16}];
get_ref_loss(9060204) -> [{1,500000},{10030,20}];
get_ref_loss(9070204) -> [{1,650000},{10030,26}];
get_ref_loss(9080204) -> [{1,800000},{10030,32}];
get_ref_loss(9090204) -> [{1,1000000},{10030,40}];
get_ref_loss(9100204) -> [{1,1250000},{10030,50}];
get_ref_loss(10010001) -> [{1,50000},{10030,2}];
get_ref_loss(10020001) -> [{1,100000},{10030,4}];
get_ref_loss(10030001) -> [{1,200000},{10030,8}];
get_ref_loss(10040001) -> [{1,300000},{10030,12}];
get_ref_loss(10050001) -> [{1,400000},{10030,16}];
get_ref_loss(10060001) -> [{1,500000},{10030,20}];
get_ref_loss(10070001) -> [{1,650000},{10030,26}];
get_ref_loss(10080001) -> [{1,800000},{10030,32}];
get_ref_loss(10090001) -> [{1,1000000},{10030,40}];
get_ref_loss(10100001) -> [{1,1250000},{10030,50}];
get_ref_loss(10010002) -> [{1,50000},{10030,2}];
get_ref_loss(10020002) -> [{1,100000},{10030,4}];
get_ref_loss(10030002) -> [{1,200000},{10030,8}];
get_ref_loss(10040002) -> [{1,300000},{10030,12}];
get_ref_loss(10050002) -> [{1,400000},{10030,16}];
get_ref_loss(10060002) -> [{1,500000},{10030,20}];
get_ref_loss(10070002) -> [{1,650000},{10030,26}];
get_ref_loss(10080002) -> [{1,800000},{10030,32}];
get_ref_loss(10090002) -> [{1,1000000},{10030,40}];
get_ref_loss(10100002) -> [{1,1250000},{10030,50}];
get_ref_loss(10010003) -> [{1,50000},{10030,2}];
get_ref_loss(10020003) -> [{1,100000},{10030,4}];
get_ref_loss(10030003) -> [{1,200000},{10030,8}];
get_ref_loss(10040003) -> [{1,300000},{10030,12}];
get_ref_loss(10050003) -> [{1,400000},{10030,16}];
get_ref_loss(10060003) -> [{1,500000},{10030,20}];
get_ref_loss(10070003) -> [{1,650000},{10030,26}];
get_ref_loss(10080003) -> [{1,800000},{10030,32}];
get_ref_loss(10090003) -> [{1,1000000},{10030,40}];
get_ref_loss(10100003) -> [{1,1250000},{10030,50}];
get_ref_loss(10010004) -> [{1,50000},{10030,2}];
get_ref_loss(10020004) -> [{1,100000},{10030,4}];
get_ref_loss(10030004) -> [{1,200000},{10030,8}];
get_ref_loss(10040004) -> [{1,300000},{10030,12}];
get_ref_loss(10050004) -> [{1,400000},{10030,16}];
get_ref_loss(10060004) -> [{1,500000},{10030,20}];
get_ref_loss(10070004) -> [{1,650000},{10030,26}];
get_ref_loss(10080004) -> [{1,800000},{10030,32}];
get_ref_loss(10090004) -> [{1,1000000},{10030,40}];
get_ref_loss(10100004) -> [{1,1250000},{10030,50}];
get_ref_loss(10010101) -> [{1,50000},{10030,2}];
get_ref_loss(10020101) -> [{1,100000},{10030,4}];
get_ref_loss(10030101) -> [{1,200000},{10030,8}];
get_ref_loss(10040101) -> [{1,300000},{10030,12}];
get_ref_loss(10050101) -> [{1,400000},{10030,16}];
get_ref_loss(10060101) -> [{1,500000},{10030,20}];
get_ref_loss(10070101) -> [{1,650000},{10030,26}];
get_ref_loss(10080101) -> [{1,800000},{10030,32}];
get_ref_loss(10090101) -> [{1,1000000},{10030,40}];
get_ref_loss(10100101) -> [{1,1250000},{10030,50}];
get_ref_loss(10010102) -> [{1,50000},{10030,2}];
get_ref_loss(10020102) -> [{1,100000},{10030,4}];
get_ref_loss(10030102) -> [{1,200000},{10030,8}];
get_ref_loss(10040102) -> [{1,300000},{10030,12}];
get_ref_loss(10050102) -> [{1,400000},{10030,16}];
get_ref_loss(10060102) -> [{1,500000},{10030,20}];
get_ref_loss(10070102) -> [{1,650000},{10030,26}];
get_ref_loss(10080102) -> [{1,800000},{10030,32}];
get_ref_loss(10090102) -> [{1,1000000},{10030,40}];
get_ref_loss(10100102) -> [{1,1250000},{10030,50}];
get_ref_loss(10010103) -> [{1,50000},{10030,2}];
get_ref_loss(10020103) -> [{1,100000},{10030,4}];
get_ref_loss(10030103) -> [{1,200000},{10030,8}];
get_ref_loss(10040103) -> [{1,300000},{10030,12}];
get_ref_loss(10050103) -> [{1,400000},{10030,16}];
get_ref_loss(10060103) -> [{1,500000},{10030,20}];
get_ref_loss(10070103) -> [{1,650000},{10030,26}];
get_ref_loss(10080103) -> [{1,800000},{10030,32}];
get_ref_loss(10090103) -> [{1,1000000},{10030,40}];
get_ref_loss(10100103) -> [{1,1250000},{10030,50}];
get_ref_loss(10010104) -> [{1,50000},{10030,2}];
get_ref_loss(10020104) -> [{1,100000},{10030,4}];
get_ref_loss(10030104) -> [{1,200000},{10030,8}];
get_ref_loss(10040104) -> [{1,300000},{10030,12}];
get_ref_loss(10050104) -> [{1,400000},{10030,16}];
get_ref_loss(10060104) -> [{1,500000},{10030,20}];
get_ref_loss(10070104) -> [{1,650000},{10030,26}];
get_ref_loss(10080104) -> [{1,800000},{10030,32}];
get_ref_loss(10090104) -> [{1,1000000},{10030,40}];
get_ref_loss(10100104) -> [{1,1250000},{10030,50}];
get_ref_loss(10010201) -> [{1,50000},{10030,2}];
get_ref_loss(10020201) -> [{1,100000},{10030,4}];
get_ref_loss(10030201) -> [{1,200000},{10030,8}];
get_ref_loss(10040201) -> [{1,300000},{10030,12}];
get_ref_loss(10050201) -> [{1,400000},{10030,16}];
get_ref_loss(10060201) -> [{1,500000},{10030,20}];
get_ref_loss(10070201) -> [{1,650000},{10030,26}];
get_ref_loss(10080201) -> [{1,800000},{10030,32}];
get_ref_loss(10090201) -> [{1,1000000},{10030,40}];
get_ref_loss(10100201) -> [{1,1250000},{10030,50}];
get_ref_loss(10010202) -> [{1,50000},{10030,2}];
get_ref_loss(10020202) -> [{1,100000},{10030,4}];
get_ref_loss(10030202) -> [{1,200000},{10030,8}];
get_ref_loss(10040202) -> [{1,300000},{10030,12}];
get_ref_loss(10050202) -> [{1,400000},{10030,16}];
get_ref_loss(10060202) -> [{1,500000},{10030,20}];
get_ref_loss(10070202) -> [{1,650000},{10030,26}];
get_ref_loss(10080202) -> [{1,800000},{10030,32}];
get_ref_loss(10090202) -> [{1,1000000},{10030,40}];
get_ref_loss(10100202) -> [{1,1250000},{10030,50}];
get_ref_loss(10010203) -> [{1,50000},{10030,2}];
get_ref_loss(10020203) -> [{1,100000},{10030,4}];
get_ref_loss(10030203) -> [{1,200000},{10030,8}];
get_ref_loss(10040203) -> [{1,300000},{10030,12}];
get_ref_loss(10050203) -> [{1,400000},{10030,16}];
get_ref_loss(10060203) -> [{1,500000},{10030,20}];
get_ref_loss(10070203) -> [{1,650000},{10030,26}];
get_ref_loss(10080203) -> [{1,800000},{10030,32}];
get_ref_loss(10090203) -> [{1,1000000},{10030,40}];
get_ref_loss(10100203) -> [{1,1250000},{10030,50}];
get_ref_loss(10010204) -> [{1,50000},{10030,2}];
get_ref_loss(10020204) -> [{1,100000},{10030,4}];
get_ref_loss(10030204) -> [{1,200000},{10030,8}];
get_ref_loss(10040204) -> [{1,300000},{10030,12}];
get_ref_loss(10050204) -> [{1,400000},{10030,16}];
get_ref_loss(10060204) -> [{1,500000},{10030,20}];
get_ref_loss(10070204) -> [{1,650000},{10030,26}];
get_ref_loss(10080204) -> [{1,800000},{10030,32}];
get_ref_loss(10090204) -> [{1,1000000},{10030,40}];
get_ref_loss(10100204) -> [{1,1250000},{10030,50}];
get_ref_loss(11010001) -> [{1,50000},{10030,2}];
get_ref_loss(11020001) -> [{1,100000},{10030,4}];
get_ref_loss(11030001) -> [{1,200000},{10030,8}];
get_ref_loss(11040001) -> [{1,300000},{10030,12}];
get_ref_loss(11050001) -> [{1,400000},{10030,16}];
get_ref_loss(11060001) -> [{1,500000},{10030,20}];
get_ref_loss(11070001) -> [{1,650000},{10030,26}];
get_ref_loss(11080001) -> [{1,800000},{10030,32}];
get_ref_loss(11090001) -> [{1,1000000},{10030,40}];
get_ref_loss(11100001) -> [{1,1250000},{10030,50}];
get_ref_loss(11010002) -> [{1,50000},{10030,2}];
get_ref_loss(11020002) -> [{1,100000},{10030,4}];
get_ref_loss(11030002) -> [{1,200000},{10030,8}];
get_ref_loss(11040002) -> [{1,300000},{10030,12}];
get_ref_loss(11050002) -> [{1,400000},{10030,16}];
get_ref_loss(11060002) -> [{1,500000},{10030,20}];
get_ref_loss(11070002) -> [{1,650000},{10030,26}];
get_ref_loss(11080002) -> [{1,800000},{10030,32}];
get_ref_loss(11090002) -> [{1,1000000},{10030,40}];
get_ref_loss(11100002) -> [{1,1250000},{10030,50}];
get_ref_loss(11010003) -> [{1,50000},{10030,2}];
get_ref_loss(11020003) -> [{1,100000},{10030,4}];
get_ref_loss(11030003) -> [{1,200000},{10030,8}];
get_ref_loss(11040003) -> [{1,300000},{10030,12}];
get_ref_loss(11050003) -> [{1,400000},{10030,16}];
get_ref_loss(11060003) -> [{1,500000},{10030,20}];
get_ref_loss(11070003) -> [{1,650000},{10030,26}];
get_ref_loss(11080003) -> [{1,800000},{10030,32}];
get_ref_loss(11090003) -> [{1,1000000},{10030,40}];
get_ref_loss(11100003) -> [{1,1250000},{10030,50}];
get_ref_loss(11010004) -> [{1,50000},{10030,2}];
get_ref_loss(11020004) -> [{1,100000},{10030,4}];
get_ref_loss(11030004) -> [{1,200000},{10030,8}];
get_ref_loss(11040004) -> [{1,300000},{10030,12}];
get_ref_loss(11050004) -> [{1,400000},{10030,16}];
get_ref_loss(11060004) -> [{1,500000},{10030,20}];
get_ref_loss(11070004) -> [{1,650000},{10030,26}];
get_ref_loss(11080004) -> [{1,800000},{10030,32}];
get_ref_loss(11090004) -> [{1,1000000},{10030,40}];
get_ref_loss(11100004) -> [{1,1250000},{10030,50}];
get_ref_loss(11010101) -> [{1,50000},{10030,2}];
get_ref_loss(11020101) -> [{1,100000},{10030,4}];
get_ref_loss(11030101) -> [{1,200000},{10030,8}];
get_ref_loss(11040101) -> [{1,300000},{10030,12}];
get_ref_loss(11050101) -> [{1,400000},{10030,16}];
get_ref_loss(11060101) -> [{1,500000},{10030,20}];
get_ref_loss(11070101) -> [{1,650000},{10030,26}];
get_ref_loss(11080101) -> [{1,800000},{10030,32}];
get_ref_loss(11090101) -> [{1,1000000},{10030,40}];
get_ref_loss(11100101) -> [{1,1250000},{10030,50}];
get_ref_loss(11010102) -> [{1,50000},{10030,2}];
get_ref_loss(11020102) -> [{1,100000},{10030,4}];
get_ref_loss(11030102) -> [{1,200000},{10030,8}];
get_ref_loss(11040102) -> [{1,300000},{10030,12}];
get_ref_loss(11050102) -> [{1,400000},{10030,16}];
get_ref_loss(11060102) -> [{1,500000},{10030,20}];
get_ref_loss(11070102) -> [{1,650000},{10030,26}];
get_ref_loss(11080102) -> [{1,800000},{10030,32}];
get_ref_loss(11090102) -> [{1,1000000},{10030,40}];
get_ref_loss(11100102) -> [{1,1250000},{10030,50}];
get_ref_loss(11010103) -> [{1,50000},{10030,2}];
get_ref_loss(11020103) -> [{1,100000},{10030,4}];
get_ref_loss(11030103) -> [{1,200000},{10030,8}];
get_ref_loss(11040103) -> [{1,300000},{10030,12}];
get_ref_loss(11050103) -> [{1,400000},{10030,16}];
get_ref_loss(11060103) -> [{1,500000},{10030,20}];
get_ref_loss(11070103) -> [{1,650000},{10030,26}];
get_ref_loss(11080103) -> [{1,800000},{10030,32}];
get_ref_loss(11090103) -> [{1,1000000},{10030,40}];
get_ref_loss(11100103) -> [{1,1250000},{10030,50}];
get_ref_loss(11010104) -> [{1,50000},{10030,2}];
get_ref_loss(11020104) -> [{1,100000},{10030,4}];
get_ref_loss(11030104) -> [{1,200000},{10030,8}];
get_ref_loss(11040104) -> [{1,300000},{10030,12}];
get_ref_loss(11050104) -> [{1,400000},{10030,16}];
get_ref_loss(11060104) -> [{1,500000},{10030,20}];
get_ref_loss(11070104) -> [{1,650000},{10030,26}];
get_ref_loss(11080104) -> [{1,800000},{10030,32}];
get_ref_loss(11090104) -> [{1,1000000},{10030,40}];
get_ref_loss(11100104) -> [{1,1250000},{10030,50}];
get_ref_loss(11010201) -> [{1,50000},{10030,2}];
get_ref_loss(11020201) -> [{1,100000},{10030,4}];
get_ref_loss(11030201) -> [{1,200000},{10030,8}];
get_ref_loss(11040201) -> [{1,300000},{10030,12}];
get_ref_loss(11050201) -> [{1,400000},{10030,16}];
get_ref_loss(11060201) -> [{1,500000},{10030,20}];
get_ref_loss(11070201) -> [{1,650000},{10030,26}];
get_ref_loss(11080201) -> [{1,800000},{10030,32}];
get_ref_loss(11090201) -> [{1,1000000},{10030,40}];
get_ref_loss(11100201) -> [{1,1250000},{10030,50}];
get_ref_loss(11010202) -> [{1,50000},{10030,2}];
get_ref_loss(11020202) -> [{1,100000},{10030,4}];
get_ref_loss(11030202) -> [{1,200000},{10030,8}];
get_ref_loss(11040202) -> [{1,300000},{10030,12}];
get_ref_loss(11050202) -> [{1,400000},{10030,16}];
get_ref_loss(11060202) -> [{1,500000},{10030,20}];
get_ref_loss(11070202) -> [{1,650000},{10030,26}];
get_ref_loss(11080202) -> [{1,800000},{10030,32}];
get_ref_loss(11090202) -> [{1,1000000},{10030,40}];
get_ref_loss(11100202) -> [{1,1250000},{10030,50}];
get_ref_loss(11010203) -> [{1,50000},{10030,2}];
get_ref_loss(11020203) -> [{1,100000},{10030,4}];
get_ref_loss(11030203) -> [{1,200000},{10030,8}];
get_ref_loss(11040203) -> [{1,300000},{10030,12}];
get_ref_loss(11050203) -> [{1,400000},{10030,16}];
get_ref_loss(11060203) -> [{1,500000},{10030,20}];
get_ref_loss(11070203) -> [{1,650000},{10030,26}];
get_ref_loss(11080203) -> [{1,800000},{10030,32}];
get_ref_loss(11090203) -> [{1,1000000},{10030,40}];
get_ref_loss(11100203) -> [{1,1250000},{10030,50}];
get_ref_loss(11010204) -> [{1,50000},{10030,2}];
get_ref_loss(11020204) -> [{1,100000},{10030,4}];
get_ref_loss(11030204) -> [{1,200000},{10030,8}];
get_ref_loss(11040204) -> [{1,300000},{10030,12}];
get_ref_loss(11050204) -> [{1,400000},{10030,16}];
get_ref_loss(11060204) -> [{1,500000},{10030,20}];
get_ref_loss(11070204) -> [{1,650000},{10030,26}];
get_ref_loss(11080204) -> [{1,800000},{10030,32}];
get_ref_loss(11090204) -> [{1,1000000},{10030,40}];
get_ref_loss(11100204) -> [{1,1250000},{10030,50}];
get_ref_loss(12010001) -> [{1,50000},{10030,2}];
get_ref_loss(12020001) -> [{1,100000},{10030,4}];
get_ref_loss(12030001) -> [{1,200000},{10030,8}];
get_ref_loss(12040001) -> [{1,300000},{10030,12}];
get_ref_loss(12050001) -> [{1,400000},{10030,16}];
get_ref_loss(12060001) -> [{1,500000},{10030,20}];
get_ref_loss(12070001) -> [{1,650000},{10030,26}];
get_ref_loss(12080001) -> [{1,800000},{10030,32}];
get_ref_loss(12090001) -> [{1,1000000},{10030,40}];
get_ref_loss(12100001) -> [{1,1250000},{10030,50}];
get_ref_loss(12010002) -> [{1,50000},{10030,2}];
get_ref_loss(12020002) -> [{1,100000},{10030,4}];
get_ref_loss(12030002) -> [{1,200000},{10030,8}];
get_ref_loss(12040002) -> [{1,300000},{10030,12}];
get_ref_loss(12050002) -> [{1,400000},{10030,16}];
get_ref_loss(12060002) -> [{1,500000},{10030,20}];
get_ref_loss(12070002) -> [{1,650000},{10030,26}];
get_ref_loss(12080002) -> [{1,800000},{10030,32}];
get_ref_loss(12090002) -> [{1,1000000},{10030,40}];
get_ref_loss(12100002) -> [{1,1250000},{10030,50}];
get_ref_loss(12010003) -> [{1,50000},{10030,2}];
get_ref_loss(12020003) -> [{1,100000},{10030,4}];
get_ref_loss(12030003) -> [{1,200000},{10030,8}];
get_ref_loss(12040003) -> [{1,300000},{10030,12}];
get_ref_loss(12050003) -> [{1,400000},{10030,16}];
get_ref_loss(12060003) -> [{1,500000},{10030,20}];
get_ref_loss(12070003) -> [{1,650000},{10030,26}];
get_ref_loss(12080003) -> [{1,800000},{10030,32}];
get_ref_loss(12090003) -> [{1,1000000},{10030,40}];
get_ref_loss(12100003) -> [{1,1250000},{10030,50}];
get_ref_loss(12010004) -> [{1,50000},{10030,2}];
get_ref_loss(12020004) -> [{1,100000},{10030,4}];
get_ref_loss(12030004) -> [{1,200000},{10030,8}];
get_ref_loss(12040004) -> [{1,300000},{10030,12}];
get_ref_loss(12050004) -> [{1,400000},{10030,16}];
get_ref_loss(12060004) -> [{1,500000},{10030,20}];
get_ref_loss(12070004) -> [{1,650000},{10030,26}];
get_ref_loss(12080004) -> [{1,800000},{10030,32}];
get_ref_loss(12090004) -> [{1,1000000},{10030,40}];
get_ref_loss(12100004) -> [{1,1250000},{10030,50}];
get_ref_loss(12010101) -> [{1,50000},{10030,2}];
get_ref_loss(12020101) -> [{1,100000},{10030,4}];
get_ref_loss(12030101) -> [{1,200000},{10030,8}];
get_ref_loss(12040101) -> [{1,300000},{10030,12}];
get_ref_loss(12050101) -> [{1,400000},{10030,16}];
get_ref_loss(12060101) -> [{1,500000},{10030,20}];
get_ref_loss(12070101) -> [{1,650000},{10030,26}];
get_ref_loss(12080101) -> [{1,800000},{10030,32}];
get_ref_loss(12090101) -> [{1,1000000},{10030,40}];
get_ref_loss(12100101) -> [{1,1250000},{10030,50}];
get_ref_loss(12010102) -> [{1,50000},{10030,2}];
get_ref_loss(12020102) -> [{1,100000},{10030,4}];
get_ref_loss(12030102) -> [{1,200000},{10030,8}];
get_ref_loss(12040102) -> [{1,300000},{10030,12}];
get_ref_loss(12050102) -> [{1,400000},{10030,16}];
get_ref_loss(12060102) -> [{1,500000},{10030,20}];
get_ref_loss(12070102) -> [{1,650000},{10030,26}];
get_ref_loss(12080102) -> [{1,800000},{10030,32}];
get_ref_loss(12090102) -> [{1,1000000},{10030,40}];
get_ref_loss(12100102) -> [{1,1250000},{10030,50}];
get_ref_loss(12010103) -> [{1,50000},{10030,2}];
get_ref_loss(12020103) -> [{1,100000},{10030,4}];
get_ref_loss(12030103) -> [{1,200000},{10030,8}];
get_ref_loss(12040103) -> [{1,300000},{10030,12}];
get_ref_loss(12050103) -> [{1,400000},{10030,16}];
get_ref_loss(12060103) -> [{1,500000},{10030,20}];
get_ref_loss(12070103) -> [{1,650000},{10030,26}];
get_ref_loss(12080103) -> [{1,800000},{10030,32}];
get_ref_loss(12090103) -> [{1,1000000},{10030,40}];
get_ref_loss(12100103) -> [{1,1250000},{10030,50}];
get_ref_loss(12010104) -> [{1,50000},{10030,2}];
get_ref_loss(12020104) -> [{1,100000},{10030,4}];
get_ref_loss(12030104) -> [{1,200000},{10030,8}];
get_ref_loss(12040104) -> [{1,300000},{10030,12}];
get_ref_loss(12050104) -> [{1,400000},{10030,16}];
get_ref_loss(12060104) -> [{1,500000},{10030,20}];
get_ref_loss(12070104) -> [{1,650000},{10030,26}];
get_ref_loss(12080104) -> [{1,800000},{10030,32}];
get_ref_loss(12090104) -> [{1,1000000},{10030,40}];
get_ref_loss(12100104) -> [{1,1250000},{10030,50}];
get_ref_loss(12010201) -> [{1,50000},{10030,2}];
get_ref_loss(12020201) -> [{1,100000},{10030,4}];
get_ref_loss(12030201) -> [{1,200000},{10030,8}];
get_ref_loss(12040201) -> [{1,300000},{10030,12}];
get_ref_loss(12050201) -> [{1,400000},{10030,16}];
get_ref_loss(12060201) -> [{1,500000},{10030,20}];
get_ref_loss(12070201) -> [{1,650000},{10030,26}];
get_ref_loss(12080201) -> [{1,800000},{10030,32}];
get_ref_loss(12090201) -> [{1,1000000},{10030,40}];
get_ref_loss(12100201) -> [{1,1250000},{10030,50}];
get_ref_loss(12010202) -> [{1,50000},{10030,2}];
get_ref_loss(12020202) -> [{1,100000},{10030,4}];
get_ref_loss(12030202) -> [{1,200000},{10030,8}];
get_ref_loss(12040202) -> [{1,300000},{10030,12}];
get_ref_loss(12050202) -> [{1,400000},{10030,16}];
get_ref_loss(12060202) -> [{1,500000},{10030,20}];
get_ref_loss(12070202) -> [{1,650000},{10030,26}];
get_ref_loss(12080202) -> [{1,800000},{10030,32}];
get_ref_loss(12090202) -> [{1,1000000},{10030,40}];
get_ref_loss(12100202) -> [{1,1250000},{10030,50}];
get_ref_loss(12010203) -> [{1,50000},{10030,2}];
get_ref_loss(12020203) -> [{1,100000},{10030,4}];
get_ref_loss(12030203) -> [{1,200000},{10030,8}];
get_ref_loss(12040203) -> [{1,300000},{10030,12}];
get_ref_loss(12050203) -> [{1,400000},{10030,16}];
get_ref_loss(12060203) -> [{1,500000},{10030,20}];
get_ref_loss(12070203) -> [{1,650000},{10030,26}];
get_ref_loss(12080203) -> [{1,800000},{10030,32}];
get_ref_loss(12090203) -> [{1,1000000},{10030,40}];
get_ref_loss(12100203) -> [{1,1250000},{10030,50}];
get_ref_loss(12010204) -> [{1,50000},{10030,2}];
get_ref_loss(12020204) -> [{1,100000},{10030,4}];
get_ref_loss(12030204) -> [{1,200000},{10030,8}];
get_ref_loss(12040204) -> [{1,300000},{10030,12}];
get_ref_loss(12050204) -> [{1,400000},{10030,16}];
get_ref_loss(12060204) -> [{1,500000},{10030,20}];
get_ref_loss(12070204) -> [{1,650000},{10030,26}];
get_ref_loss(12080204) -> [{1,800000},{10030,32}];
get_ref_loss(12090204) -> [{1,1000000},{10030,40}];
get_ref_loss(12100204) -> [{1,1250000},{10030,50}];
get_ref_loss(13010001) -> [{1,50000},{10030,2}];
get_ref_loss(13020001) -> [{1,100000},{10030,4}];
get_ref_loss(13030001) -> [{1,200000},{10030,8}];
get_ref_loss(13040001) -> [{1,300000},{10030,12}];
get_ref_loss(13050001) -> [{1,400000},{10030,16}];
get_ref_loss(13060001) -> [{1,500000},{10030,20}];
get_ref_loss(13070001) -> [{1,650000},{10030,26}];
get_ref_loss(13080001) -> [{1,800000},{10030,32}];
get_ref_loss(13090001) -> [{1,1000000},{10030,40}];
get_ref_loss(13100001) -> [{1,1250000},{10030,50}];
get_ref_loss(13010002) -> [{1,50000},{10030,2}];
get_ref_loss(13020002) -> [{1,100000},{10030,4}];
get_ref_loss(13030002) -> [{1,200000},{10030,8}];
get_ref_loss(13040002) -> [{1,300000},{10030,12}];
get_ref_loss(13050002) -> [{1,400000},{10030,16}];
get_ref_loss(13060002) -> [{1,500000},{10030,20}];
get_ref_loss(13070002) -> [{1,650000},{10030,26}];
get_ref_loss(13080002) -> [{1,800000},{10030,32}];
get_ref_loss(13090002) -> [{1,1000000},{10030,40}];
get_ref_loss(13100002) -> [{1,1250000},{10030,50}];
get_ref_loss(13010003) -> [{1,50000},{10030,2}];
get_ref_loss(13020003) -> [{1,100000},{10030,4}];
get_ref_loss(13030003) -> [{1,200000},{10030,8}];
get_ref_loss(13040003) -> [{1,300000},{10030,12}];
get_ref_loss(13050003) -> [{1,400000},{10030,16}];
get_ref_loss(13060003) -> [{1,500000},{10030,20}];
get_ref_loss(13070003) -> [{1,650000},{10030,26}];
get_ref_loss(13080003) -> [{1,800000},{10030,32}];
get_ref_loss(13090003) -> [{1,1000000},{10030,40}];
get_ref_loss(13100003) -> [{1,1250000},{10030,50}];
get_ref_loss(13010004) -> [{1,50000},{10030,2}];
get_ref_loss(13020004) -> [{1,100000},{10030,4}];
get_ref_loss(13030004) -> [{1,200000},{10030,8}];
get_ref_loss(13040004) -> [{1,300000},{10030,12}];
get_ref_loss(13050004) -> [{1,400000},{10030,16}];
get_ref_loss(13060004) -> [{1,500000},{10030,20}];
get_ref_loss(13070004) -> [{1,650000},{10030,26}];
get_ref_loss(13080004) -> [{1,800000},{10030,32}];
get_ref_loss(13090004) -> [{1,1000000},{10030,40}];
get_ref_loss(13100004) -> [{1,1250000},{10030,50}];
get_ref_loss(13010101) -> [{1,50000},{10030,2}];
get_ref_loss(13020101) -> [{1,100000},{10030,4}];
get_ref_loss(13030101) -> [{1,200000},{10030,8}];
get_ref_loss(13040101) -> [{1,300000},{10030,12}];
get_ref_loss(13050101) -> [{1,400000},{10030,16}];
get_ref_loss(13060101) -> [{1,500000},{10030,20}];
get_ref_loss(13070101) -> [{1,650000},{10030,26}];
get_ref_loss(13080101) -> [{1,800000},{10030,32}];
get_ref_loss(13090101) -> [{1,1000000},{10030,40}];
get_ref_loss(13100101) -> [{1,1250000},{10030,50}];
get_ref_loss(13010102) -> [{1,50000},{10030,2}];
get_ref_loss(13020102) -> [{1,100000},{10030,4}];
get_ref_loss(13030102) -> [{1,200000},{10030,8}];
get_ref_loss(13040102) -> [{1,300000},{10030,12}];
get_ref_loss(13050102) -> [{1,400000},{10030,16}];
get_ref_loss(13060102) -> [{1,500000},{10030,20}];
get_ref_loss(13070102) -> [{1,650000},{10030,26}];
get_ref_loss(13080102) -> [{1,800000},{10030,32}];
get_ref_loss(13090102) -> [{1,1000000},{10030,40}];
get_ref_loss(13100102) -> [{1,1250000},{10030,50}];
get_ref_loss(13010103) -> [{1,50000},{10030,2}];
get_ref_loss(13020103) -> [{1,100000},{10030,4}];
get_ref_loss(13030103) -> [{1,200000},{10030,8}];
get_ref_loss(13040103) -> [{1,300000},{10030,12}];
get_ref_loss(13050103) -> [{1,400000},{10030,16}];
get_ref_loss(13060103) -> [{1,500000},{10030,20}];
get_ref_loss(13070103) -> [{1,650000},{10030,26}];
get_ref_loss(13080103) -> [{1,800000},{10030,32}];
get_ref_loss(13090103) -> [{1,1000000},{10030,40}];
get_ref_loss(13100103) -> [{1,1250000},{10030,50}];
get_ref_loss(13010104) -> [{1,50000},{10030,2}];
get_ref_loss(13020104) -> [{1,100000},{10030,4}];
get_ref_loss(13030104) -> [{1,200000},{10030,8}];
get_ref_loss(13040104) -> [{1,300000},{10030,12}];
get_ref_loss(13050104) -> [{1,400000},{10030,16}];
get_ref_loss(13060104) -> [{1,500000},{10030,20}];
get_ref_loss(13070104) -> [{1,650000},{10030,26}];
get_ref_loss(13080104) -> [{1,800000},{10030,32}];
get_ref_loss(13090104) -> [{1,1000000},{10030,40}];
get_ref_loss(13100104) -> [{1,1250000},{10030,50}];
get_ref_loss(13010201) -> [{1,50000},{10030,2}];
get_ref_loss(13020201) -> [{1,100000},{10030,4}];
get_ref_loss(13030201) -> [{1,200000},{10030,8}];
get_ref_loss(13040201) -> [{1,300000},{10030,12}];
get_ref_loss(13050201) -> [{1,400000},{10030,16}];
get_ref_loss(13060201) -> [{1,500000},{10030,20}];
get_ref_loss(13070201) -> [{1,650000},{10030,26}];
get_ref_loss(13080201) -> [{1,800000},{10030,32}];
get_ref_loss(13090201) -> [{1,1000000},{10030,40}];
get_ref_loss(13100201) -> [{1,1250000},{10030,50}];
get_ref_loss(13010202) -> [{1,50000},{10030,2}];
get_ref_loss(13020202) -> [{1,100000},{10030,4}];
get_ref_loss(13030202) -> [{1,200000},{10030,8}];
get_ref_loss(13040202) -> [{1,300000},{10030,12}];
get_ref_loss(13050202) -> [{1,400000},{10030,16}];
get_ref_loss(13060202) -> [{1,500000},{10030,20}];
get_ref_loss(13070202) -> [{1,650000},{10030,26}];
get_ref_loss(13080202) -> [{1,800000},{10030,32}];
get_ref_loss(13090202) -> [{1,1000000},{10030,40}];
get_ref_loss(13100202) -> [{1,1250000},{10030,50}];
get_ref_loss(13010203) -> [{1,50000},{10030,2}];
get_ref_loss(13020203) -> [{1,100000},{10030,4}];
get_ref_loss(13030203) -> [{1,200000},{10030,8}];
get_ref_loss(13040203) -> [{1,300000},{10030,12}];
get_ref_loss(13050203) -> [{1,400000},{10030,16}];
get_ref_loss(13060203) -> [{1,500000},{10030,20}];
get_ref_loss(13070203) -> [{1,650000},{10030,26}];
get_ref_loss(13080203) -> [{1,800000},{10030,32}];
get_ref_loss(13090203) -> [{1,1000000},{10030,40}];
get_ref_loss(13100203) -> [{1,1250000},{10030,50}];
get_ref_loss(13010204) -> [{1,50000},{10030,2}];
get_ref_loss(13020204) -> [{1,100000},{10030,4}];
get_ref_loss(13030204) -> [{1,200000},{10030,8}];
get_ref_loss(13040204) -> [{1,300000},{10030,12}];
get_ref_loss(13050204) -> [{1,400000},{10030,16}];
get_ref_loss(13060204) -> [{1,500000},{10030,20}];
get_ref_loss(13070204) -> [{1,650000},{10030,26}];
get_ref_loss(13080204) -> [{1,800000},{10030,32}];
get_ref_loss(13090204) -> [{1,1000000},{10030,40}];
get_ref_loss(13100204) -> [{1,1250000},{10030,50}];
get_ref_loss(14010001) -> [{1,50000},{10030,2}];
get_ref_loss(14020001) -> [{1,100000},{10030,4}];
get_ref_loss(14030001) -> [{1,200000},{10030,8}];
get_ref_loss(14040001) -> [{1,300000},{10030,12}];
get_ref_loss(14050001) -> [{1,400000},{10030,16}];
get_ref_loss(14060001) -> [{1,500000},{10030,20}];
get_ref_loss(14070001) -> [{1,650000},{10030,26}];
get_ref_loss(14080001) -> [{1,800000},{10030,32}];
get_ref_loss(14090001) -> [{1,1000000},{10030,40}];
get_ref_loss(14100001) -> [{1,1250000},{10030,50}];
get_ref_loss(14010002) -> [{1,50000},{10030,2}];
get_ref_loss(14020002) -> [{1,100000},{10030,4}];
get_ref_loss(14030002) -> [{1,200000},{10030,8}];
get_ref_loss(14040002) -> [{1,300000},{10030,12}];
get_ref_loss(14050002) -> [{1,400000},{10030,16}];
get_ref_loss(14060002) -> [{1,500000},{10030,20}];
get_ref_loss(14070002) -> [{1,650000},{10030,26}];
get_ref_loss(14080002) -> [{1,800000},{10030,32}];
get_ref_loss(14090002) -> [{1,1000000},{10030,40}];
get_ref_loss(14100002) -> [{1,1250000},{10030,50}];
get_ref_loss(14010003) -> [{1,50000},{10030,2}];
get_ref_loss(14020003) -> [{1,100000},{10030,4}];
get_ref_loss(14030003) -> [{1,200000},{10030,8}];
get_ref_loss(14040003) -> [{1,300000},{10030,12}];
get_ref_loss(14050003) -> [{1,400000},{10030,16}];
get_ref_loss(14060003) -> [{1,500000},{10030,20}];
get_ref_loss(14070003) -> [{1,650000},{10030,26}];
get_ref_loss(14080003) -> [{1,800000},{10030,32}];
get_ref_loss(14090003) -> [{1,1000000},{10030,40}];
get_ref_loss(14100003) -> [{1,1250000},{10030,50}];
get_ref_loss(14010004) -> [{1,50000},{10030,2}];
get_ref_loss(14020004) -> [{1,100000},{10030,4}];
get_ref_loss(14030004) -> [{1,200000},{10030,8}];
get_ref_loss(14040004) -> [{1,300000},{10030,12}];
get_ref_loss(14050004) -> [{1,400000},{10030,16}];
get_ref_loss(14060004) -> [{1,500000},{10030,20}];
get_ref_loss(14070004) -> [{1,650000},{10030,26}];
get_ref_loss(14080004) -> [{1,800000},{10030,32}];
get_ref_loss(14090004) -> [{1,1000000},{10030,40}];
get_ref_loss(14100004) -> [{1,1250000},{10030,50}];
get_ref_loss(14010101) -> [{1,50000},{10030,2}];
get_ref_loss(14020101) -> [{1,100000},{10030,4}];
get_ref_loss(14030101) -> [{1,200000},{10030,8}];
get_ref_loss(14040101) -> [{1,300000},{10030,12}];
get_ref_loss(14050101) -> [{1,400000},{10030,16}];
get_ref_loss(14060101) -> [{1,500000},{10030,20}];
get_ref_loss(14070101) -> [{1,650000},{10030,26}];
get_ref_loss(14080101) -> [{1,800000},{10030,32}];
get_ref_loss(14090101) -> [{1,1000000},{10030,40}];
get_ref_loss(14100101) -> [{1,1250000},{10030,50}];
get_ref_loss(14010102) -> [{1,50000},{10030,2}];
get_ref_loss(14020102) -> [{1,100000},{10030,4}];
get_ref_loss(14030102) -> [{1,200000},{10030,8}];
get_ref_loss(14040102) -> [{1,300000},{10030,12}];
get_ref_loss(14050102) -> [{1,400000},{10030,16}];
get_ref_loss(14060102) -> [{1,500000},{10030,20}];
get_ref_loss(14070102) -> [{1,650000},{10030,26}];
get_ref_loss(14080102) -> [{1,800000},{10030,32}];
get_ref_loss(14090102) -> [{1,1000000},{10030,40}];
get_ref_loss(14100102) -> [{1,1250000},{10030,50}];
get_ref_loss(14010103) -> [{1,50000},{10030,2}];
get_ref_loss(14020103) -> [{1,100000},{10030,4}];
get_ref_loss(14030103) -> [{1,200000},{10030,8}];
get_ref_loss(14040103) -> [{1,300000},{10030,12}];
get_ref_loss(14050103) -> [{1,400000},{10030,16}];
get_ref_loss(14060103) -> [{1,500000},{10030,20}];
get_ref_loss(14070103) -> [{1,650000},{10030,26}];
get_ref_loss(14080103) -> [{1,800000},{10030,32}];
get_ref_loss(14090103) -> [{1,1000000},{10030,40}];
get_ref_loss(14100103) -> [{1,1250000},{10030,50}];
get_ref_loss(14010104) -> [{1,50000},{10030,2}];
get_ref_loss(14020104) -> [{1,100000},{10030,4}];
get_ref_loss(14030104) -> [{1,200000},{10030,8}];
get_ref_loss(14040104) -> [{1,300000},{10030,12}];
get_ref_loss(14050104) -> [{1,400000},{10030,16}];
get_ref_loss(14060104) -> [{1,500000},{10030,20}];
get_ref_loss(14070104) -> [{1,650000},{10030,26}];
get_ref_loss(14080104) -> [{1,800000},{10030,32}];
get_ref_loss(14090104) -> [{1,1000000},{10030,40}];
get_ref_loss(14100104) -> [{1,1250000},{10030,50}];
get_ref_loss(14010201) -> [{1,50000},{10030,2}];
get_ref_loss(14020201) -> [{1,100000},{10030,4}];
get_ref_loss(14030201) -> [{1,200000},{10030,8}];
get_ref_loss(14040201) -> [{1,300000},{10030,12}];
get_ref_loss(14050201) -> [{1,400000},{10030,16}];
get_ref_loss(14060201) -> [{1,500000},{10030,20}];
get_ref_loss(14070201) -> [{1,650000},{10030,26}];
get_ref_loss(14080201) -> [{1,800000},{10030,32}];
get_ref_loss(14090201) -> [{1,1000000},{10030,40}];
get_ref_loss(14100201) -> [{1,1250000},{10030,50}];
get_ref_loss(14010202) -> [{1,50000},{10030,2}];
get_ref_loss(14020202) -> [{1,100000},{10030,4}];
get_ref_loss(14030202) -> [{1,200000},{10030,8}];
get_ref_loss(14040202) -> [{1,300000},{10030,12}];
get_ref_loss(14050202) -> [{1,400000},{10030,16}];
get_ref_loss(14060202) -> [{1,500000},{10030,20}];
get_ref_loss(14070202) -> [{1,650000},{10030,26}];
get_ref_loss(14080202) -> [{1,800000},{10030,32}];
get_ref_loss(14090202) -> [{1,1000000},{10030,40}];
get_ref_loss(14100202) -> [{1,1250000},{10030,50}];
get_ref_loss(14010203) -> [{1,50000},{10030,2}];
get_ref_loss(14020203) -> [{1,100000},{10030,4}];
get_ref_loss(14030203) -> [{1,200000},{10030,8}];
get_ref_loss(14040203) -> [{1,300000},{10030,12}];
get_ref_loss(14050203) -> [{1,400000},{10030,16}];
get_ref_loss(14060203) -> [{1,500000},{10030,20}];
get_ref_loss(14070203) -> [{1,650000},{10030,26}];
get_ref_loss(14080203) -> [{1,800000},{10030,32}];
get_ref_loss(14090203) -> [{1,1000000},{10030,40}];
get_ref_loss(14100203) -> [{1,1250000},{10030,50}];
get_ref_loss(14010204) -> [{1,50000},{10030,2}];
get_ref_loss(14020204) -> [{1,100000},{10030,4}];
get_ref_loss(14030204) -> [{1,200000},{10030,8}];
get_ref_loss(14040204) -> [{1,300000},{10030,12}];
get_ref_loss(14050204) -> [{1,400000},{10030,16}];
get_ref_loss(14060204) -> [{1,500000},{10030,20}];
get_ref_loss(14070204) -> [{1,650000},{10030,26}];
get_ref_loss(14080204) -> [{1,800000},{10030,32}];
get_ref_loss(14090204) -> [{1,1000000},{10030,40}];
get_ref_loss(14100204) -> [{1,1250000},{10030,50}];
get_ref_loss(_Info)-> ?ERR("get_ref_loss_data_not_exist===>~w", [_Info]), undefined.


get_pos_limit(_)->[].

get_eqm_set_skill({1410, Num}) when Num >= 4 -> [{dodge_magic, 50},775010];
get_eqm_set_skill({1409, Num}) when Num >= 4 -> [{dodge_magic, 50},775009];
get_eqm_set_skill({1408, Num}) when Num >= 4 -> [{dodge_magic, 50},775008];
get_eqm_set_skill({1407, Num}) when Num >= 4 -> [{dodge_magic, 50},775007];
get_eqm_set_skill({1406, Num}) when Num >= 4 -> [{dodge_magic, 50},775006];
get_eqm_set_skill({1405, Num}) when Num >= 4 -> [{dodge_magic, 50},775005];
get_eqm_set_skill({1404, Num}) when Num >= 4 -> [{dodge_magic, 50},775004];
get_eqm_set_skill({1403, Num}) when Num >= 4 -> [{dodge_magic, 50},775003];
get_eqm_set_skill({1402, Num}) when Num >= 4 -> [{dodge_magic, 50},775002];
get_eqm_set_skill({1401, Num}) when Num >= 4 -> [{dodge_magic, 50},775001];
get_eqm_set_skill({1410, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1409, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1408, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1407, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1406, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1405, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1404, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1403, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1402, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1401, Num}) when Num >= 2 -> [{dodge_magic, 50}];
get_eqm_set_skill({1310, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 120}];
get_eqm_set_skill({1309, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 110}];
get_eqm_set_skill({1308, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 100}];
get_eqm_set_skill({1307, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 90}];
get_eqm_set_skill({1306, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 80}];
get_eqm_set_skill({1305, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 70}];
get_eqm_set_skill({1304, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 60}];
get_eqm_set_skill({1303, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 50}];
get_eqm_set_skill({1302, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 40}];
get_eqm_set_skill({1301, Num}) when Num >= 4 -> [{speed_per, 30},{speed_per, 30}];
get_eqm_set_skill({1310, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1309, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1308, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1307, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1306, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1305, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1304, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1303, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1302, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1301, Num}) when Num >= 2 -> [{speed_per, 30}];
get_eqm_set_skill({1210, Num}) when Num >= 4 -> [{cure,70},774010];
get_eqm_set_skill({1209, Num}) when Num >= 4 -> [{cure,70},774009];
get_eqm_set_skill({1208, Num}) when Num >= 4 -> [{cure,70},774008];
get_eqm_set_skill({1207, Num}) when Num >= 4 -> [{cure,70},774007];
get_eqm_set_skill({1206, Num}) when Num >= 4 -> [{cure,70},774006];
get_eqm_set_skill({1205, Num}) when Num >= 4 -> [{cure,70},774005];
get_eqm_set_skill({1204, Num}) when Num >= 4 -> [{cure,70},774004];
get_eqm_set_skill({1203, Num}) when Num >= 4 -> [{cure,70},774003];
get_eqm_set_skill({1202, Num}) when Num >= 4 -> [{cure,70},774002];
get_eqm_set_skill({1201, Num}) when Num >= 4 -> [{cure,70},774001];
get_eqm_set_skill({1210, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1209, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1208, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1207, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1206, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1205, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1204, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1203, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1202, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1201, Num}) when Num >= 2 -> [{cure,70}];
get_eqm_set_skill({1110, Num}) when Num >= 4 -> [{crit_rate,50},773010];
get_eqm_set_skill({1109, Num}) when Num >= 4 -> [{crit_rate,50},773009];
get_eqm_set_skill({1108, Num}) when Num >= 4 -> [{crit_rate,50},773008];
get_eqm_set_skill({1107, Num}) when Num >= 4 -> [{crit_rate,50},773007];
get_eqm_set_skill({1106, Num}) when Num >= 4 -> [{crit_rate,50},773006];
get_eqm_set_skill({1105, Num}) when Num >= 4 -> [{crit_rate,50},773005];
get_eqm_set_skill({1104, Num}) when Num >= 4 -> [{crit_rate,50},773004];
get_eqm_set_skill({1103, Num}) when Num >= 4 -> [{crit_rate,50},773003];
get_eqm_set_skill({1102, Num}) when Num >= 4 -> [{crit_rate,50},773002];
get_eqm_set_skill({1101, Num}) when Num >= 4 -> [{crit_rate,50},773001];
get_eqm_set_skill({1110, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1109, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1108, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1107, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1106, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1105, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1104, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1103, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1102, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1101, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({1010, Num}) when Num >= 4 -> [{atk_per,50},772010];
get_eqm_set_skill({1009, Num}) when Num >= 4 -> [{atk_per,50},772009];
get_eqm_set_skill({1008, Num}) when Num >= 4 -> [{atk_per,50},772008];
get_eqm_set_skill({1007, Num}) when Num >= 4 -> [{atk_per,50},772007];
get_eqm_set_skill({1006, Num}) when Num >= 4 -> [{atk_per,50},772006];
get_eqm_set_skill({1005, Num}) when Num >= 4 -> [{atk_per,50},772005];
get_eqm_set_skill({1004, Num}) when Num >= 4 -> [{atk_per,50},772004];
get_eqm_set_skill({1003, Num}) when Num >= 4 -> [{atk_per,50},772003];
get_eqm_set_skill({1002, Num}) when Num >= 4 -> [{atk_per,50},772002];
get_eqm_set_skill({1001, Num}) when Num >= 4 -> [{atk_per,50},772001];
get_eqm_set_skill({1010, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1009, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1008, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1007, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1006, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1005, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1004, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1003, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1002, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({1001, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({910, Num}) when Num >= 4 -> [{def_per,50},771010];
get_eqm_set_skill({909, Num}) when Num >= 4 -> [{def_per,50},771009];
get_eqm_set_skill({908, Num}) when Num >= 4 -> [{def_per,50},771008];
get_eqm_set_skill({907, Num}) when Num >= 4 -> [{def_per,50},771007];
get_eqm_set_skill({906, Num}) when Num >= 4 -> [{def_per,50},771006];
get_eqm_set_skill({905, Num}) when Num >= 4 -> [{def_per,50},771005];
get_eqm_set_skill({904, Num}) when Num >= 4 -> [{def_per,50},771004];
get_eqm_set_skill({903, Num}) when Num >= 4 -> [{def_per,50},771003];
get_eqm_set_skill({902, Num}) when Num >= 4 -> [{def_per,50},771002];
get_eqm_set_skill({901, Num}) when Num >= 4 -> [{def_per,50},771001];
get_eqm_set_skill({910, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({909, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({908, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({907, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({906, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({905, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({904, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({903, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({902, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({901, Num}) when Num >= 2 -> [{def_per,50}];
get_eqm_set_skill({810, Num}) when Num >= 4 -> [{crit_rate,50},764010];
get_eqm_set_skill({809, Num}) when Num >= 4 -> [{crit_rate,50},764009];
get_eqm_set_skill({808, Num}) when Num >= 4 -> [{crit_rate,50},764008];
get_eqm_set_skill({807, Num}) when Num >= 4 -> [{crit_rate,50},764007];
get_eqm_set_skill({806, Num}) when Num >= 4 -> [{crit_rate,50},764006];
get_eqm_set_skill({805, Num}) when Num >= 4 -> [{crit_rate,50},764005];
get_eqm_set_skill({804, Num}) when Num >= 4 -> [{crit_rate,50},764004];
get_eqm_set_skill({803, Num}) when Num >= 4 -> [{crit_rate,50},764003];
get_eqm_set_skill({802, Num}) when Num >= 4 -> [{crit_rate,50},764002];
get_eqm_set_skill({801, Num}) when Num >= 4 -> [{crit_rate,50},764001];
get_eqm_set_skill({810, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({809, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({808, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({807, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({806, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({805, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({804, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({803, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({802, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({801, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({710, Num}) when Num >= 4 -> [{atk_per,50},762010];
get_eqm_set_skill({709, Num}) when Num >= 4 -> [{atk_per,50},762009];
get_eqm_set_skill({708, Num}) when Num >= 4 -> [{atk_per,50},762008];
get_eqm_set_skill({707, Num}) when Num >= 4 -> [{atk_per,50},762007];
get_eqm_set_skill({706, Num}) when Num >= 4 -> [{atk_per,50},762006];
get_eqm_set_skill({705, Num}) when Num >= 4 -> [{atk_per,50},762005];
get_eqm_set_skill({704, Num}) when Num >= 4 -> [{atk_per,50},762004];
get_eqm_set_skill({703, Num}) when Num >= 4 -> [{atk_per,50},762003];
get_eqm_set_skill({702, Num}) when Num >= 4 -> [{atk_per,50},762002];
get_eqm_set_skill({701, Num}) when Num >= 4 -> [{atk_per,50},762001];
get_eqm_set_skill({710, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({709, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({708, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({707, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({706, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({705, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({704, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({703, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({702, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({701, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({610, Num}) when Num >= 4 -> [{atk_per,50},761010];
get_eqm_set_skill({609, Num}) when Num >= 4 -> [{atk_per,50},761009];
get_eqm_set_skill({608, Num}) when Num >= 4 -> [{atk_per,50},761008];
get_eqm_set_skill({607, Num}) when Num >= 4 -> [{atk_per,50},761007];
get_eqm_set_skill({606, Num}) when Num >= 4 -> [{atk_per,50},761006];
get_eqm_set_skill({605, Num}) when Num >= 4 -> [{atk_per,50},761005];
get_eqm_set_skill({604, Num}) when Num >= 4 -> [{atk_per,50},761004];
get_eqm_set_skill({603, Num}) when Num >= 4 -> [{atk_per,50},761003];
get_eqm_set_skill({602, Num}) when Num >= 4 -> [{atk_per,50},761002];
get_eqm_set_skill({601, Num}) when Num >= 4 -> [{atk_per,50},761001];
get_eqm_set_skill({610, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({609, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({608, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({607, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({606, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({605, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({604, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({603, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({602, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({601, Num}) when Num >= 2 -> [{atk_per,50}];
get_eqm_set_skill({510, Num}) when Num >= 4 -> [{crit_rate,50},763010];
get_eqm_set_skill({509, Num}) when Num >= 4 -> [{crit_rate,50},763009];
get_eqm_set_skill({508, Num}) when Num >= 4 -> [{crit_rate,50},763008];
get_eqm_set_skill({507, Num}) when Num >= 4 -> [{crit_rate,50},763007];
get_eqm_set_skill({506, Num}) when Num >= 4 -> [{crit_rate,50},763006];
get_eqm_set_skill({505, Num}) when Num >= 4 -> [{crit_rate,50},763005];
get_eqm_set_skill({504, Num}) when Num >= 4 -> [{crit_rate,50},763004];
get_eqm_set_skill({503, Num}) when Num >= 4 -> [{crit_rate,50},763003];
get_eqm_set_skill({502, Num}) when Num >= 4 -> [{crit_rate,50},763002];
get_eqm_set_skill({501, Num}) when Num >= 4 -> [{crit_rate,50},763001];
get_eqm_set_skill({510, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({509, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({508, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({507, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({506, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({505, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({504, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({503, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({502, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({501, Num}) when Num >= 2 -> [{crit_rate,50}];
get_eqm_set_skill({410, Num}) when Num >= 4 -> [{cure,50},{cure,140}];
get_eqm_set_skill({409, Num}) when Num >= 4 -> [{cure,50},{cure,130}];
get_eqm_set_skill({408, Num}) when Num >= 4 -> [{cure,50},{cure,120}];
get_eqm_set_skill({407, Num}) when Num >= 4 -> [{cure,50},{cure,110}];
get_eqm_set_skill({406, Num}) when Num >= 4 -> [{cure,50},{cure,100}];
get_eqm_set_skill({405, Num}) when Num >= 4 -> [{cure,50},{cure,90}];
get_eqm_set_skill({404, Num}) when Num >= 4 -> [{cure,50},{cure,80}];
get_eqm_set_skill({403, Num}) when Num >= 4 -> [{cure,50},{cure,70}];
get_eqm_set_skill({402, Num}) when Num >= 4 -> [{cure,50},{cure,60}];
get_eqm_set_skill({401, Num}) when Num >= 4 -> [{cure,50},{cure,50}];
get_eqm_set_skill({410, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({409, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({408, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({407, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({406, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({405, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({404, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({403, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({402, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({401, Num}) when Num >= 2 -> [{cure,50}];
get_eqm_set_skill({310, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,120}];
get_eqm_set_skill({309, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,110}];
get_eqm_set_skill({308, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,100}];
get_eqm_set_skill({307, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,90}];
get_eqm_set_skill({306, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,80}];
get_eqm_set_skill({305, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,70}];
get_eqm_set_skill({304, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,60}];
get_eqm_set_skill({303, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,50}];
get_eqm_set_skill({302, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,40}];
get_eqm_set_skill({301, Num}) when Num >= 4 -> [{atk_per,30},{atk_per,30}];
get_eqm_set_skill({310, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({309, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({308, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({307, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({306, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({305, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({304, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({303, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({302, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({301, Num}) when Num >= 2 -> [{atk_per,30}];
get_eqm_set_skill({210, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,120}];
get_eqm_set_skill({209, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,110}];
get_eqm_set_skill({208, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,100}];
get_eqm_set_skill({207, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,90}];
get_eqm_set_skill({206, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,80}];
get_eqm_set_skill({205, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,70}];
get_eqm_set_skill({204, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,60}];
get_eqm_set_skill({203, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,50}];
get_eqm_set_skill({202, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,40}];
get_eqm_set_skill({201, Num}) when Num >= 4 -> [{crit_rate,30},{crit_rate,30}];
get_eqm_set_skill({210, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({209, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({208, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({207, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({206, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({205, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({204, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({203, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({202, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({201, Num}) when Num >= 2 -> [{crit_rate,30}];
get_eqm_set_skill({110, Num}) when Num >= 4 -> [{def_per,30},{def_per,120}];
get_eqm_set_skill({109, Num}) when Num >= 4 -> [{def_per,30},{def_per,110}];
get_eqm_set_skill({108, Num}) when Num >= 4 -> [{def_per,30},{def_per,100}];
get_eqm_set_skill({107, Num}) when Num >= 4 -> [{def_per,30},{def_per,90}];
get_eqm_set_skill({106, Num}) when Num >= 4 -> [{def_per,30},{def_per,80}];
get_eqm_set_skill({105, Num}) when Num >= 4 -> [{def_per,30},{def_per,70}];
get_eqm_set_skill({104, Num}) when Num >= 4 -> [{def_per,30},{def_per,60}];
get_eqm_set_skill({103, Num}) when Num >= 4 -> [{def_per,30},{def_per,50}];
get_eqm_set_skill({102, Num}) when Num >= 4 -> [{def_per,30},{def_per,40}];
get_eqm_set_skill({101, Num}) when Num >= 4 -> [{def_per,30},{def_per,30}];
get_eqm_set_skill({110, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({109, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({108, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({107, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({106, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({105, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({104, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({103, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({102, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill({101, Num}) when Num >= 2 -> [{def_per,30}];
get_eqm_set_skill(_)->[].

group_list()->[101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310].

buy_holy_set_loss(4) -> [{3,300}];
buy_holy_set_loss(5) -> [{3,400}];
buy_holy_set_loss(6) -> [{3,500}];
buy_holy_set_loss(7) -> [{3,500}];
buy_holy_set_loss(8) -> [{3,500}];
buy_holy_set_loss(_Info)-> ?ERR("buy_holy_set_loss_data_not_exist===>~w", [_Info]), undefined.

get_holy_set_name(101) -> ?T("勇气1星套装");
get_holy_set_name(102) -> ?T("勇气2星套装");
get_holy_set_name(103) -> ?T("勇气3星套装");
get_holy_set_name(104) -> ?T("勇气4星套装");
get_holy_set_name(105) -> ?T("勇气5星套装");
get_holy_set_name(106) -> ?T("勇气6星套装");
get_holy_set_name(107) -> ?T("勇气7星套装");
get_holy_set_name(108) -> ?T("勇气8星套装");
get_holy_set_name(109) -> ?T("勇气9星套装");
get_holy_set_name(110) -> ?T("勇气10星套装");
get_holy_set_name(101) -> ?T("勇气1星套装");
get_holy_set_name(102) -> ?T("勇气2星套装");
get_holy_set_name(103) -> ?T("勇气3星套装");
get_holy_set_name(104) -> ?T("勇气4星套装");
get_holy_set_name(105) -> ?T("勇气5星套装");
get_holy_set_name(106) -> ?T("勇气6星套装");
get_holy_set_name(107) -> ?T("勇气7星套装");
get_holy_set_name(108) -> ?T("勇气8星套装");
get_holy_set_name(109) -> ?T("勇气9星套装");
get_holy_set_name(110) -> ?T("勇气10星套装");
get_holy_set_name(201) -> ?T("狂怒1星套装");
get_holy_set_name(202) -> ?T("狂怒2星套装");
get_holy_set_name(203) -> ?T("狂怒3星套装");
get_holy_set_name(204) -> ?T("狂怒4星套装");
get_holy_set_name(205) -> ?T("狂怒5星套装");
get_holy_set_name(206) -> ?T("狂怒6星套装");
get_holy_set_name(207) -> ?T("狂怒7星套装");
get_holy_set_name(208) -> ?T("狂怒8星套装");
get_holy_set_name(209) -> ?T("狂怒9星套装");
get_holy_set_name(210) -> ?T("狂怒10星套装");
get_holy_set_name(201) -> ?T("狂怒1星套装");
get_holy_set_name(202) -> ?T("狂怒2星套装");
get_holy_set_name(203) -> ?T("狂怒3星套装");
get_holy_set_name(204) -> ?T("狂怒4星套装");
get_holy_set_name(205) -> ?T("狂怒5星套装");
get_holy_set_name(206) -> ?T("狂怒6星套装");
get_holy_set_name(207) -> ?T("狂怒7星套装");
get_holy_set_name(208) -> ?T("狂怒8星套装");
get_holy_set_name(209) -> ?T("狂怒9星套装");
get_holy_set_name(210) -> ?T("狂怒10星套装");
get_holy_set_name(301) -> ?T("斗志1星套装");
get_holy_set_name(302) -> ?T("斗志2星套装");
get_holy_set_name(303) -> ?T("斗志3星套装");
get_holy_set_name(304) -> ?T("斗志4星套装");
get_holy_set_name(305) -> ?T("斗志5星套装");
get_holy_set_name(306) -> ?T("斗志6星套装");
get_holy_set_name(307) -> ?T("斗志7星套装");
get_holy_set_name(308) -> ?T("斗志8星套装");
get_holy_set_name(309) -> ?T("斗志9星套装");
get_holy_set_name(310) -> ?T("斗志10星套装");
get_holy_set_name(301) -> ?T("斗志1星套装");
get_holy_set_name(302) -> ?T("斗志2星套装");
get_holy_set_name(303) -> ?T("斗志3星套装");
get_holy_set_name(304) -> ?T("斗志4星套装");
get_holy_set_name(305) -> ?T("斗志5星套装");
get_holy_set_name(306) -> ?T("斗志6星套装");
get_holy_set_name(307) -> ?T("斗志7星套装");
get_holy_set_name(308) -> ?T("斗志8星套装");
get_holy_set_name(309) -> ?T("斗志9星套装");
get_holy_set_name(310) -> ?T("斗志10星套装");
get_holy_set_name(401) -> ?T("灵咏1星套装");
get_holy_set_name(402) -> ?T("灵咏2星套装");
get_holy_set_name(403) -> ?T("灵咏3星套装");
get_holy_set_name(404) -> ?T("灵咏4星套装");
get_holy_set_name(405) -> ?T("灵咏5星套装");
get_holy_set_name(406) -> ?T("灵咏6星套装");
get_holy_set_name(407) -> ?T("灵咏7星套装");
get_holy_set_name(408) -> ?T("灵咏8星套装");
get_holy_set_name(409) -> ?T("灵咏9星套装");
get_holy_set_name(410) -> ?T("灵咏10星套装");
get_holy_set_name(401) -> ?T("灵咏1星套装");
get_holy_set_name(402) -> ?T("灵咏2星套装");
get_holy_set_name(403) -> ?T("灵咏3星套装");
get_holy_set_name(404) -> ?T("灵咏4星套装");
get_holy_set_name(405) -> ?T("灵咏5星套装");
get_holy_set_name(406) -> ?T("灵咏6星套装");
get_holy_set_name(407) -> ?T("灵咏7星套装");
get_holy_set_name(408) -> ?T("灵咏8星套装");
get_holy_set_name(409) -> ?T("灵咏9星套装");
get_holy_set_name(410) -> ?T("灵咏10星套装");
get_holy_set_name(501) -> ?T("穿甲1星套装");
get_holy_set_name(502) -> ?T("穿甲2星套装");
get_holy_set_name(503) -> ?T("穿甲3星套装");
get_holy_set_name(504) -> ?T("穿甲4星套装");
get_holy_set_name(505) -> ?T("穿甲5星套装");
get_holy_set_name(506) -> ?T("穿甲6星套装");
get_holy_set_name(507) -> ?T("穿甲7星套装");
get_holy_set_name(508) -> ?T("穿甲8星套装");
get_holy_set_name(509) -> ?T("穿甲9星套装");
get_holy_set_name(510) -> ?T("穿甲10星套装");
get_holy_set_name(501) -> ?T("穿甲1星套装");
get_holy_set_name(502) -> ?T("穿甲2星套装");
get_holy_set_name(503) -> ?T("穿甲3星套装");
get_holy_set_name(504) -> ?T("穿甲4星套装");
get_holy_set_name(505) -> ?T("穿甲5星套装");
get_holy_set_name(506) -> ?T("穿甲6星套装");
get_holy_set_name(507) -> ?T("穿甲7星套装");
get_holy_set_name(508) -> ?T("穿甲8星套装");
get_holy_set_name(509) -> ?T("穿甲9星套装");
get_holy_set_name(510) -> ?T("穿甲10星套装");
get_holy_set_name(601) -> ?T("破法1星套装");
get_holy_set_name(602) -> ?T("破法2星套装");
get_holy_set_name(603) -> ?T("破法3星套装");
get_holy_set_name(604) -> ?T("破法4星套装");
get_holy_set_name(605) -> ?T("破法5星套装");
get_holy_set_name(606) -> ?T("破法6星套装");
get_holy_set_name(607) -> ?T("破法7星套装");
get_holy_set_name(608) -> ?T("破法8星套装");
get_holy_set_name(609) -> ?T("破法9星套装");
get_holy_set_name(610) -> ?T("破法10星套装");
get_holy_set_name(601) -> ?T("破法1星套装");
get_holy_set_name(602) -> ?T("破法2星套装");
get_holy_set_name(603) -> ?T("破法3星套装");
get_holy_set_name(604) -> ?T("破法4星套装");
get_holy_set_name(605) -> ?T("破法5星套装");
get_holy_set_name(606) -> ?T("破法6星套装");
get_holy_set_name(607) -> ?T("破法7星套装");
get_holy_set_name(608) -> ?T("破法8星套装");
get_holy_set_name(609) -> ?T("破法9星套装");
get_holy_set_name(610) -> ?T("破法10星套装");
get_holy_set_name(701) -> ?T("斗战1星套装");
get_holy_set_name(702) -> ?T("斗战2星套装");
get_holy_set_name(703) -> ?T("斗战3星套装");
get_holy_set_name(704) -> ?T("斗战4星套装");
get_holy_set_name(705) -> ?T("斗战5星套装");
get_holy_set_name(706) -> ?T("斗战6星套装");
get_holy_set_name(707) -> ?T("斗战7星套装");
get_holy_set_name(708) -> ?T("斗战8星套装");
get_holy_set_name(709) -> ?T("斗战9星套装");
get_holy_set_name(710) -> ?T("斗战10星套装");
get_holy_set_name(701) -> ?T("斗战1星套装");
get_holy_set_name(702) -> ?T("斗战2星套装");
get_holy_set_name(703) -> ?T("斗战3星套装");
get_holy_set_name(704) -> ?T("斗战4星套装");
get_holy_set_name(705) -> ?T("斗战5星套装");
get_holy_set_name(706) -> ?T("斗战6星套装");
get_holy_set_name(707) -> ?T("斗战7星套装");
get_holy_set_name(708) -> ?T("斗战8星套装");
get_holy_set_name(709) -> ?T("斗战9星套装");
get_holy_set_name(710) -> ?T("斗战10星套装");
get_holy_set_name(801) -> ?T("镇灵1星套装");
get_holy_set_name(802) -> ?T("镇灵2星套装");
get_holy_set_name(803) -> ?T("镇灵3星套装");
get_holy_set_name(804) -> ?T("镇灵4星套装");
get_holy_set_name(805) -> ?T("镇灵5星套装");
get_holy_set_name(806) -> ?T("镇灵6星套装");
get_holy_set_name(807) -> ?T("镇灵7星套装");
get_holy_set_name(808) -> ?T("镇灵8星套装");
get_holy_set_name(809) -> ?T("镇灵9星套装");
get_holy_set_name(810) -> ?T("镇灵10星套装");
get_holy_set_name(801) -> ?T("镇灵1星套装");
get_holy_set_name(802) -> ?T("镇灵2星套装");
get_holy_set_name(803) -> ?T("镇灵3星套装");
get_holy_set_name(804) -> ?T("镇灵4星套装");
get_holy_set_name(805) -> ?T("镇灵5星套装");
get_holy_set_name(806) -> ?T("镇灵6星套装");
get_holy_set_name(807) -> ?T("镇灵7星套装");
get_holy_set_name(808) -> ?T("镇灵8星套装");
get_holy_set_name(809) -> ?T("镇灵9星套装");
get_holy_set_name(810) -> ?T("镇灵10星套装");
get_holy_set_name(901) -> ?T("魔甲1星套装");
get_holy_set_name(902) -> ?T("魔甲2星套装");
get_holy_set_name(903) -> ?T("魔甲3星套装");
get_holy_set_name(904) -> ?T("魔甲4星套装");
get_holy_set_name(905) -> ?T("魔甲5星套装");
get_holy_set_name(906) -> ?T("魔甲6星套装");
get_holy_set_name(907) -> ?T("魔甲7星套装");
get_holy_set_name(908) -> ?T("魔甲8星套装");
get_holy_set_name(909) -> ?T("魔甲9星套装");
get_holy_set_name(910) -> ?T("魔甲10星套装");
get_holy_set_name(901) -> ?T("魔甲1星套装");
get_holy_set_name(902) -> ?T("魔甲2星套装");
get_holy_set_name(903) -> ?T("魔甲3星套装");
get_holy_set_name(904) -> ?T("魔甲4星套装");
get_holy_set_name(905) -> ?T("魔甲5星套装");
get_holy_set_name(906) -> ?T("魔甲6星套装");
get_holy_set_name(907) -> ?T("魔甲7星套装");
get_holy_set_name(908) -> ?T("魔甲8星套装");
get_holy_set_name(909) -> ?T("魔甲9星套装");
get_holy_set_name(910) -> ?T("魔甲10星套装");
get_holy_set_name(1001) -> ?T("神战1星套装");
get_holy_set_name(1002) -> ?T("神战2星套装");
get_holy_set_name(1003) -> ?T("神战3星套装");
get_holy_set_name(1004) -> ?T("神战4星套装");
get_holy_set_name(1005) -> ?T("神战5星套装");
get_holy_set_name(1006) -> ?T("神战6星套装");
get_holy_set_name(1007) -> ?T("神战7星套装");
get_holy_set_name(1008) -> ?T("神战8星套装");
get_holy_set_name(1009) -> ?T("神战9星套装");
get_holy_set_name(1010) -> ?T("神战10星套装");
get_holy_set_name(1001) -> ?T("神战1星套装");
get_holy_set_name(1002) -> ?T("神战2星套装");
get_holy_set_name(1003) -> ?T("神战3星套装");
get_holy_set_name(1004) -> ?T("神战4星套装");
get_holy_set_name(1005) -> ?T("神战5星套装");
get_holy_set_name(1006) -> ?T("神战6星套装");
get_holy_set_name(1007) -> ?T("神战7星套装");
get_holy_set_name(1008) -> ?T("神战8星套装");
get_holy_set_name(1009) -> ?T("神战9星套装");
get_holy_set_name(1010) -> ?T("神战10星套装");
get_holy_set_name(1101) -> ?T("龙威1星套装");
get_holy_set_name(1102) -> ?T("龙威2星套装");
get_holy_set_name(1103) -> ?T("龙威3星套装");
get_holy_set_name(1104) -> ?T("龙威4星套装");
get_holy_set_name(1105) -> ?T("龙威5星套装");
get_holy_set_name(1106) -> ?T("龙威6星套装");
get_holy_set_name(1107) -> ?T("龙威7星套装");
get_holy_set_name(1108) -> ?T("龙威8星套装");
get_holy_set_name(1109) -> ?T("龙威9星套装");
get_holy_set_name(1110) -> ?T("龙威10星套装");
get_holy_set_name(1101) -> ?T("龙威1星套装");
get_holy_set_name(1102) -> ?T("龙威2星套装");
get_holy_set_name(1103) -> ?T("龙威3星套装");
get_holy_set_name(1104) -> ?T("龙威4星套装");
get_holy_set_name(1105) -> ?T("龙威5星套装");
get_holy_set_name(1106) -> ?T("龙威6星套装");
get_holy_set_name(1107) -> ?T("龙威7星套装");
get_holy_set_name(1108) -> ?T("龙威8星套装");
get_holy_set_name(1109) -> ?T("龙威9星套装");
get_holy_set_name(1110) -> ?T("龙威10星套装");
get_holy_set_name(1201) -> ?T("神愈1星套装");
get_holy_set_name(1202) -> ?T("神愈2星套装");
get_holy_set_name(1203) -> ?T("神愈3星套装");
get_holy_set_name(1204) -> ?T("神愈4星套装");
get_holy_set_name(1205) -> ?T("神愈5星套装");
get_holy_set_name(1206) -> ?T("神愈6星套装");
get_holy_set_name(1207) -> ?T("神愈7星套装");
get_holy_set_name(1208) -> ?T("神愈8星套装");
get_holy_set_name(1209) -> ?T("神愈9星套装");
get_holy_set_name(1210) -> ?T("神愈10星套装");
get_holy_set_name(1201) -> ?T("神愈1星套装");
get_holy_set_name(1202) -> ?T("神愈2星套装");
get_holy_set_name(1203) -> ?T("神愈3星套装");
get_holy_set_name(1204) -> ?T("神愈4星套装");
get_holy_set_name(1205) -> ?T("神愈5星套装");
get_holy_set_name(1206) -> ?T("神愈6星套装");
get_holy_set_name(1207) -> ?T("神愈7星套装");
get_holy_set_name(1208) -> ?T("神愈8星套装");
get_holy_set_name(1209) -> ?T("神愈9星套装");
get_holy_set_name(1210) -> ?T("神愈10星套装");
get_holy_set_name(1301) -> ?T("极速1星套装");
get_holy_set_name(1302) -> ?T("极速2星套装");
get_holy_set_name(1303) -> ?T("极速3星套装");
get_holy_set_name(1304) -> ?T("极速4星套装");
get_holy_set_name(1305) -> ?T("极速5星套装");
get_holy_set_name(1306) -> ?T("极速6星套装");
get_holy_set_name(1307) -> ?T("极速7星套装");
get_holy_set_name(1308) -> ?T("极速8星套装");
get_holy_set_name(1309) -> ?T("极速9星套装");
get_holy_set_name(1310) -> ?T("极速10星套装");
get_holy_set_name(1301) -> ?T("极速1星套装");
get_holy_set_name(1302) -> ?T("极速2星套装");
get_holy_set_name(1303) -> ?T("极速3星套装");
get_holy_set_name(1304) -> ?T("极速4星套装");
get_holy_set_name(1305) -> ?T("极速5星套装");
get_holy_set_name(1306) -> ?T("极速6星套装");
get_holy_set_name(1307) -> ?T("极速7星套装");
get_holy_set_name(1308) -> ?T("极速8星套装");
get_holy_set_name(1309) -> ?T("极速9星套装");
get_holy_set_name(1310) -> ?T("极速10星套装");
get_holy_set_name(1401) -> ?T("玄护1星套装");
get_holy_set_name(1402) -> ?T("玄护2星套装");
get_holy_set_name(1403) -> ?T("玄护3星套装");
get_holy_set_name(1404) -> ?T("玄护4星套装");
get_holy_set_name(1405) -> ?T("玄护5星套装");
get_holy_set_name(1406) -> ?T("玄护6星套装");
get_holy_set_name(1407) -> ?T("玄护7星套装");
get_holy_set_name(1408) -> ?T("玄护8星套装");
get_holy_set_name(1409) -> ?T("玄护9星套装");
get_holy_set_name(1410) -> ?T("玄护10星套装");
get_holy_set_name(1401) -> ?T("玄护1星套装");
get_holy_set_name(1402) -> ?T("玄护2星套装");
get_holy_set_name(1403) -> ?T("玄护3星套装");
get_holy_set_name(1404) -> ?T("玄护4星套装");
get_holy_set_name(1405) -> ?T("玄护5星套装");
get_holy_set_name(1406) -> ?T("玄护6星套装");
get_holy_set_name(1407) -> ?T("玄护7星套装");
get_holy_set_name(1408) -> ?T("玄护8星套装");
get_holy_set_name(1409) -> ?T("玄护9星套装");
get_holy_set_name(1410) -> ?T("玄护10星套装");
get_holy_set_name(_Info)-> ?ERR("get_holy_set_name_data_not_exist===>~w", [_Info]), undefined.

get_holy_attr_score(atk) -> 200;
get_holy_attr_score(hp_max) -> 40;
get_holy_attr_score(def) -> 2619;
get_holy_attr_score(speed) -> 6400;
get_holy_attr_score(crit_rate) -> 16000;
get_holy_attr_score(crit_ratio) -> 7000;
get_holy_attr_score(atk_per) -> 20000;
get_holy_attr_score(hp_max_per) -> 22000;
get_holy_attr_score(def_per) -> 7200;
get_holy_attr_score(res) -> 20000;
get_holy_attr_score(res_p) -> 20000;
get_holy_attr_score(res_s) -> 20000;
get_holy_attr_score(tenacity) -> 16000;
get_holy_attr_score(dam) -> 20000;
get_holy_attr_score(dam_p) -> 20000;
get_holy_attr_score(dam_s) -> 20000;
get_holy_attr_score(cure) -> 16000;
get_holy_attr_score(hit_rate) -> 20000;
get_holy_attr_score(dodge_rate) -> 20000;
get_holy_attr_score(hit_magic) -> 20000;
get_holy_attr_score(dodge_magic) -> 20000;
get_holy_attr_score(_)->0.

get_holy_eqm_base_score(1010001) -> 144;
get_holy_eqm_base_score(1020001) -> 173;
get_holy_eqm_base_score(1030001) -> 208;
get_holy_eqm_base_score(1040001) -> 250;
get_holy_eqm_base_score(1050001) -> 300;
get_holy_eqm_base_score(1060001) -> 350;
get_holy_eqm_base_score(1070001) -> 400;
get_holy_eqm_base_score(1080001) -> 450;
get_holy_eqm_base_score(1090001) -> 500;
get_holy_eqm_base_score(1100001) -> 550;
get_holy_eqm_base_score(1010002) -> 144;
get_holy_eqm_base_score(1020002) -> 173;
get_holy_eqm_base_score(1030002) -> 208;
get_holy_eqm_base_score(1040002) -> 250;
get_holy_eqm_base_score(1050002) -> 300;
get_holy_eqm_base_score(1060002) -> 350;
get_holy_eqm_base_score(1070002) -> 400;
get_holy_eqm_base_score(1080002) -> 450;
get_holy_eqm_base_score(1090002) -> 500;
get_holy_eqm_base_score(1100002) -> 550;
get_holy_eqm_base_score(1010003) -> 144;
get_holy_eqm_base_score(1020003) -> 173;
get_holy_eqm_base_score(1030003) -> 208;
get_holy_eqm_base_score(1040003) -> 250;
get_holy_eqm_base_score(1050003) -> 300;
get_holy_eqm_base_score(1060003) -> 350;
get_holy_eqm_base_score(1070003) -> 400;
get_holy_eqm_base_score(1080003) -> 450;
get_holy_eqm_base_score(1090003) -> 500;
get_holy_eqm_base_score(1100003) -> 550;
get_holy_eqm_base_score(1010004) -> 144;
get_holy_eqm_base_score(1020004) -> 173;
get_holy_eqm_base_score(1030004) -> 208;
get_holy_eqm_base_score(1040004) -> 250;
get_holy_eqm_base_score(1050004) -> 300;
get_holy_eqm_base_score(1060004) -> 350;
get_holy_eqm_base_score(1070004) -> 400;
get_holy_eqm_base_score(1080004) -> 450;
get_holy_eqm_base_score(1090004) -> 500;
get_holy_eqm_base_score(1100004) -> 550;
get_holy_eqm_base_score(1010101) -> 144;
get_holy_eqm_base_score(1020101) -> 173;
get_holy_eqm_base_score(1030101) -> 208;
get_holy_eqm_base_score(1040101) -> 250;
get_holy_eqm_base_score(1050101) -> 300;
get_holy_eqm_base_score(1060101) -> 350;
get_holy_eqm_base_score(1070101) -> 400;
get_holy_eqm_base_score(1080101) -> 450;
get_holy_eqm_base_score(1090101) -> 500;
get_holy_eqm_base_score(1100101) -> 550;
get_holy_eqm_base_score(1010102) -> 144;
get_holy_eqm_base_score(1020102) -> 173;
get_holy_eqm_base_score(1030102) -> 208;
get_holy_eqm_base_score(1040102) -> 250;
get_holy_eqm_base_score(1050102) -> 300;
get_holy_eqm_base_score(1060102) -> 350;
get_holy_eqm_base_score(1070102) -> 400;
get_holy_eqm_base_score(1080102) -> 450;
get_holy_eqm_base_score(1090102) -> 500;
get_holy_eqm_base_score(1100102) -> 550;
get_holy_eqm_base_score(1010103) -> 144;
get_holy_eqm_base_score(1020103) -> 173;
get_holy_eqm_base_score(1030103) -> 208;
get_holy_eqm_base_score(1040103) -> 250;
get_holy_eqm_base_score(1050103) -> 300;
get_holy_eqm_base_score(1060103) -> 350;
get_holy_eqm_base_score(1070103) -> 400;
get_holy_eqm_base_score(1080103) -> 450;
get_holy_eqm_base_score(1090103) -> 500;
get_holy_eqm_base_score(1100103) -> 550;
get_holy_eqm_base_score(1010104) -> 144;
get_holy_eqm_base_score(1020104) -> 173;
get_holy_eqm_base_score(1030104) -> 208;
get_holy_eqm_base_score(1040104) -> 250;
get_holy_eqm_base_score(1050104) -> 300;
get_holy_eqm_base_score(1060104) -> 350;
get_holy_eqm_base_score(1070104) -> 400;
get_holy_eqm_base_score(1080104) -> 450;
get_holy_eqm_base_score(1090104) -> 500;
get_holy_eqm_base_score(1100104) -> 550;
get_holy_eqm_base_score(1010201) -> 144;
get_holy_eqm_base_score(1020201) -> 173;
get_holy_eqm_base_score(1030201) -> 208;
get_holy_eqm_base_score(1040201) -> 250;
get_holy_eqm_base_score(1050201) -> 300;
get_holy_eqm_base_score(1060201) -> 350;
get_holy_eqm_base_score(1070201) -> 400;
get_holy_eqm_base_score(1080201) -> 450;
get_holy_eqm_base_score(1090201) -> 500;
get_holy_eqm_base_score(1100201) -> 550;
get_holy_eqm_base_score(1010202) -> 144;
get_holy_eqm_base_score(1020202) -> 173;
get_holy_eqm_base_score(1030202) -> 208;
get_holy_eqm_base_score(1040202) -> 250;
get_holy_eqm_base_score(1050202) -> 300;
get_holy_eqm_base_score(1060202) -> 350;
get_holy_eqm_base_score(1070202) -> 400;
get_holy_eqm_base_score(1080202) -> 450;
get_holy_eqm_base_score(1090202) -> 500;
get_holy_eqm_base_score(1100202) -> 550;
get_holy_eqm_base_score(1010203) -> 144;
get_holy_eqm_base_score(1020203) -> 173;
get_holy_eqm_base_score(1030203) -> 208;
get_holy_eqm_base_score(1040203) -> 250;
get_holy_eqm_base_score(1050203) -> 300;
get_holy_eqm_base_score(1060203) -> 350;
get_holy_eqm_base_score(1070203) -> 400;
get_holy_eqm_base_score(1080203) -> 450;
get_holy_eqm_base_score(1090203) -> 500;
get_holy_eqm_base_score(1100203) -> 550;
get_holy_eqm_base_score(1010204) -> 144;
get_holy_eqm_base_score(1020204) -> 173;
get_holy_eqm_base_score(1030204) -> 208;
get_holy_eqm_base_score(1040204) -> 250;
get_holy_eqm_base_score(1050204) -> 300;
get_holy_eqm_base_score(1060204) -> 350;
get_holy_eqm_base_score(1070204) -> 400;
get_holy_eqm_base_score(1080204) -> 450;
get_holy_eqm_base_score(1090204) -> 500;
get_holy_eqm_base_score(1100204) -> 550;
get_holy_eqm_base_score(2010001) -> 241;
get_holy_eqm_base_score(2020001) -> 289;
get_holy_eqm_base_score(2030001) -> 347;
get_holy_eqm_base_score(2040001) -> 416;
get_holy_eqm_base_score(2050001) -> 500;
get_holy_eqm_base_score(2060001) -> 584;
get_holy_eqm_base_score(2070001) -> 668;
get_holy_eqm_base_score(2080001) -> 752;
get_holy_eqm_base_score(2090001) -> 836;
get_holy_eqm_base_score(2100001) -> 920;
get_holy_eqm_base_score(2010002) -> 241;
get_holy_eqm_base_score(2020002) -> 289;
get_holy_eqm_base_score(2030002) -> 347;
get_holy_eqm_base_score(2040002) -> 416;
get_holy_eqm_base_score(2050002) -> 500;
get_holy_eqm_base_score(2060002) -> 584;
get_holy_eqm_base_score(2070002) -> 668;
get_holy_eqm_base_score(2080002) -> 752;
get_holy_eqm_base_score(2090002) -> 836;
get_holy_eqm_base_score(2100002) -> 920;
get_holy_eqm_base_score(2010003) -> 241;
get_holy_eqm_base_score(2020003) -> 289;
get_holy_eqm_base_score(2030003) -> 347;
get_holy_eqm_base_score(2040003) -> 416;
get_holy_eqm_base_score(2050003) -> 500;
get_holy_eqm_base_score(2060003) -> 584;
get_holy_eqm_base_score(2070003) -> 668;
get_holy_eqm_base_score(2080003) -> 752;
get_holy_eqm_base_score(2090003) -> 836;
get_holy_eqm_base_score(2100003) -> 920;
get_holy_eqm_base_score(2010004) -> 241;
get_holy_eqm_base_score(2020004) -> 289;
get_holy_eqm_base_score(2030004) -> 347;
get_holy_eqm_base_score(2040004) -> 416;
get_holy_eqm_base_score(2050004) -> 500;
get_holy_eqm_base_score(2060004) -> 584;
get_holy_eqm_base_score(2070004) -> 668;
get_holy_eqm_base_score(2080004) -> 752;
get_holy_eqm_base_score(2090004) -> 836;
get_holy_eqm_base_score(2100004) -> 920;
get_holy_eqm_base_score(2010101) -> 241;
get_holy_eqm_base_score(2020101) -> 289;
get_holy_eqm_base_score(2030101) -> 347;
get_holy_eqm_base_score(2040101) -> 416;
get_holy_eqm_base_score(2050101) -> 500;
get_holy_eqm_base_score(2060101) -> 584;
get_holy_eqm_base_score(2070101) -> 668;
get_holy_eqm_base_score(2080101) -> 752;
get_holy_eqm_base_score(2090101) -> 836;
get_holy_eqm_base_score(2100101) -> 920;
get_holy_eqm_base_score(2010102) -> 241;
get_holy_eqm_base_score(2020102) -> 289;
get_holy_eqm_base_score(2030102) -> 347;
get_holy_eqm_base_score(2040102) -> 416;
get_holy_eqm_base_score(2050102) -> 500;
get_holy_eqm_base_score(2060102) -> 584;
get_holy_eqm_base_score(2070102) -> 668;
get_holy_eqm_base_score(2080102) -> 752;
get_holy_eqm_base_score(2090102) -> 836;
get_holy_eqm_base_score(2100102) -> 920;
get_holy_eqm_base_score(2010103) -> 241;
get_holy_eqm_base_score(2020103) -> 289;
get_holy_eqm_base_score(2030103) -> 347;
get_holy_eqm_base_score(2040103) -> 416;
get_holy_eqm_base_score(2050103) -> 500;
get_holy_eqm_base_score(2060103) -> 584;
get_holy_eqm_base_score(2070103) -> 668;
get_holy_eqm_base_score(2080103) -> 752;
get_holy_eqm_base_score(2090103) -> 836;
get_holy_eqm_base_score(2100103) -> 920;
get_holy_eqm_base_score(2010104) -> 241;
get_holy_eqm_base_score(2020104) -> 289;
get_holy_eqm_base_score(2030104) -> 347;
get_holy_eqm_base_score(2040104) -> 416;
get_holy_eqm_base_score(2050104) -> 500;
get_holy_eqm_base_score(2060104) -> 584;
get_holy_eqm_base_score(2070104) -> 668;
get_holy_eqm_base_score(2080104) -> 752;
get_holy_eqm_base_score(2090104) -> 836;
get_holy_eqm_base_score(2100104) -> 920;
get_holy_eqm_base_score(2010201) -> 241;
get_holy_eqm_base_score(2020201) -> 289;
get_holy_eqm_base_score(2030201) -> 347;
get_holy_eqm_base_score(2040201) -> 416;
get_holy_eqm_base_score(2050201) -> 500;
get_holy_eqm_base_score(2060201) -> 584;
get_holy_eqm_base_score(2070201) -> 668;
get_holy_eqm_base_score(2080201) -> 752;
get_holy_eqm_base_score(2090201) -> 836;
get_holy_eqm_base_score(2100201) -> 920;
get_holy_eqm_base_score(2010202) -> 241;
get_holy_eqm_base_score(2020202) -> 289;
get_holy_eqm_base_score(2030202) -> 347;
get_holy_eqm_base_score(2040202) -> 416;
get_holy_eqm_base_score(2050202) -> 500;
get_holy_eqm_base_score(2060202) -> 584;
get_holy_eqm_base_score(2070202) -> 668;
get_holy_eqm_base_score(2080202) -> 752;
get_holy_eqm_base_score(2090202) -> 836;
get_holy_eqm_base_score(2100202) -> 920;
get_holy_eqm_base_score(2010203) -> 241;
get_holy_eqm_base_score(2020203) -> 289;
get_holy_eqm_base_score(2030203) -> 347;
get_holy_eqm_base_score(2040203) -> 416;
get_holy_eqm_base_score(2050203) -> 500;
get_holy_eqm_base_score(2060203) -> 584;
get_holy_eqm_base_score(2070203) -> 668;
get_holy_eqm_base_score(2080203) -> 752;
get_holy_eqm_base_score(2090203) -> 836;
get_holy_eqm_base_score(2100203) -> 920;
get_holy_eqm_base_score(2010204) -> 241;
get_holy_eqm_base_score(2020204) -> 289;
get_holy_eqm_base_score(2030204) -> 347;
get_holy_eqm_base_score(2040204) -> 416;
get_holy_eqm_base_score(2050204) -> 500;
get_holy_eqm_base_score(2060204) -> 584;
get_holy_eqm_base_score(2070204) -> 668;
get_holy_eqm_base_score(2080204) -> 752;
get_holy_eqm_base_score(2090204) -> 836;
get_holy_eqm_base_score(2100204) -> 920;
get_holy_eqm_base_score(3010001) -> 241;
get_holy_eqm_base_score(3020001) -> 289;
get_holy_eqm_base_score(3030001) -> 347;
get_holy_eqm_base_score(3040001) -> 416;
get_holy_eqm_base_score(3050001) -> 500;
get_holy_eqm_base_score(3060001) -> 584;
get_holy_eqm_base_score(3070001) -> 668;
get_holy_eqm_base_score(3080001) -> 752;
get_holy_eqm_base_score(3090001) -> 836;
get_holy_eqm_base_score(3100001) -> 920;
get_holy_eqm_base_score(3010002) -> 241;
get_holy_eqm_base_score(3020002) -> 289;
get_holy_eqm_base_score(3030002) -> 347;
get_holy_eqm_base_score(3040002) -> 416;
get_holy_eqm_base_score(3050002) -> 500;
get_holy_eqm_base_score(3060002) -> 584;
get_holy_eqm_base_score(3070002) -> 668;
get_holy_eqm_base_score(3080002) -> 752;
get_holy_eqm_base_score(3090002) -> 836;
get_holy_eqm_base_score(3100002) -> 920;
get_holy_eqm_base_score(3010003) -> 241;
get_holy_eqm_base_score(3020003) -> 289;
get_holy_eqm_base_score(3030003) -> 347;
get_holy_eqm_base_score(3040003) -> 416;
get_holy_eqm_base_score(3050003) -> 500;
get_holy_eqm_base_score(3060003) -> 584;
get_holy_eqm_base_score(3070003) -> 668;
get_holy_eqm_base_score(3080003) -> 752;
get_holy_eqm_base_score(3090003) -> 836;
get_holy_eqm_base_score(3100003) -> 920;
get_holy_eqm_base_score(3010004) -> 241;
get_holy_eqm_base_score(3020004) -> 289;
get_holy_eqm_base_score(3030004) -> 347;
get_holy_eqm_base_score(3040004) -> 416;
get_holy_eqm_base_score(3050004) -> 500;
get_holy_eqm_base_score(3060004) -> 584;
get_holy_eqm_base_score(3070004) -> 668;
get_holy_eqm_base_score(3080004) -> 752;
get_holy_eqm_base_score(3090004) -> 836;
get_holy_eqm_base_score(3100004) -> 920;
get_holy_eqm_base_score(3010101) -> 241;
get_holy_eqm_base_score(3020101) -> 289;
get_holy_eqm_base_score(3030101) -> 347;
get_holy_eqm_base_score(3040101) -> 416;
get_holy_eqm_base_score(3050101) -> 500;
get_holy_eqm_base_score(3060101) -> 584;
get_holy_eqm_base_score(3070101) -> 668;
get_holy_eqm_base_score(3080101) -> 752;
get_holy_eqm_base_score(3090101) -> 836;
get_holy_eqm_base_score(3100101) -> 920;
get_holy_eqm_base_score(3010102) -> 241;
get_holy_eqm_base_score(3020102) -> 289;
get_holy_eqm_base_score(3030102) -> 347;
get_holy_eqm_base_score(3040102) -> 416;
get_holy_eqm_base_score(3050102) -> 500;
get_holy_eqm_base_score(3060102) -> 584;
get_holy_eqm_base_score(3070102) -> 668;
get_holy_eqm_base_score(3080102) -> 752;
get_holy_eqm_base_score(3090102) -> 836;
get_holy_eqm_base_score(3100102) -> 920;
get_holy_eqm_base_score(3010103) -> 241;
get_holy_eqm_base_score(3020103) -> 289;
get_holy_eqm_base_score(3030103) -> 347;
get_holy_eqm_base_score(3040103) -> 416;
get_holy_eqm_base_score(3050103) -> 500;
get_holy_eqm_base_score(3060103) -> 584;
get_holy_eqm_base_score(3070103) -> 668;
get_holy_eqm_base_score(3080103) -> 752;
get_holy_eqm_base_score(3090103) -> 836;
get_holy_eqm_base_score(3100103) -> 920;
get_holy_eqm_base_score(3010104) -> 241;
get_holy_eqm_base_score(3020104) -> 289;
get_holy_eqm_base_score(3030104) -> 347;
get_holy_eqm_base_score(3040104) -> 416;
get_holy_eqm_base_score(3050104) -> 500;
get_holy_eqm_base_score(3060104) -> 584;
get_holy_eqm_base_score(3070104) -> 668;
get_holy_eqm_base_score(3080104) -> 752;
get_holy_eqm_base_score(3090104) -> 836;
get_holy_eqm_base_score(3100104) -> 920;
get_holy_eqm_base_score(3010201) -> 241;
get_holy_eqm_base_score(3020201) -> 289;
get_holy_eqm_base_score(3030201) -> 347;
get_holy_eqm_base_score(3040201) -> 416;
get_holy_eqm_base_score(3050201) -> 500;
get_holy_eqm_base_score(3060201) -> 584;
get_holy_eqm_base_score(3070201) -> 668;
get_holy_eqm_base_score(3080201) -> 752;
get_holy_eqm_base_score(3090201) -> 836;
get_holy_eqm_base_score(3100201) -> 920;
get_holy_eqm_base_score(3010202) -> 241;
get_holy_eqm_base_score(3020202) -> 289;
get_holy_eqm_base_score(3030202) -> 347;
get_holy_eqm_base_score(3040202) -> 416;
get_holy_eqm_base_score(3050202) -> 500;
get_holy_eqm_base_score(3060202) -> 584;
get_holy_eqm_base_score(3070202) -> 668;
get_holy_eqm_base_score(3080202) -> 752;
get_holy_eqm_base_score(3090202) -> 836;
get_holy_eqm_base_score(3100202) -> 920;
get_holy_eqm_base_score(3010203) -> 241;
get_holy_eqm_base_score(3020203) -> 289;
get_holy_eqm_base_score(3030203) -> 347;
get_holy_eqm_base_score(3040203) -> 416;
get_holy_eqm_base_score(3050203) -> 500;
get_holy_eqm_base_score(3060203) -> 584;
get_holy_eqm_base_score(3070203) -> 668;
get_holy_eqm_base_score(3080203) -> 752;
get_holy_eqm_base_score(3090203) -> 836;
get_holy_eqm_base_score(3100203) -> 920;
get_holy_eqm_base_score(3010204) -> 241;
get_holy_eqm_base_score(3020204) -> 289;
get_holy_eqm_base_score(3030204) -> 347;
get_holy_eqm_base_score(3040204) -> 416;
get_holy_eqm_base_score(3050204) -> 500;
get_holy_eqm_base_score(3060204) -> 584;
get_holy_eqm_base_score(3070204) -> 668;
get_holy_eqm_base_score(3080204) -> 752;
get_holy_eqm_base_score(3090204) -> 836;
get_holy_eqm_base_score(3100204) -> 920;
get_holy_eqm_base_score(4010001) -> 241;
get_holy_eqm_base_score(4020001) -> 289;
get_holy_eqm_base_score(4030001) -> 347;
get_holy_eqm_base_score(4040001) -> 416;
get_holy_eqm_base_score(4050001) -> 500;
get_holy_eqm_base_score(4060001) -> 584;
get_holy_eqm_base_score(4070001) -> 668;
get_holy_eqm_base_score(4080001) -> 752;
get_holy_eqm_base_score(4090001) -> 836;
get_holy_eqm_base_score(4100001) -> 920;
get_holy_eqm_base_score(4010002) -> 241;
get_holy_eqm_base_score(4020002) -> 289;
get_holy_eqm_base_score(4030002) -> 347;
get_holy_eqm_base_score(4040002) -> 416;
get_holy_eqm_base_score(4050002) -> 500;
get_holy_eqm_base_score(4060002) -> 584;
get_holy_eqm_base_score(4070002) -> 668;
get_holy_eqm_base_score(4080002) -> 752;
get_holy_eqm_base_score(4090002) -> 836;
get_holy_eqm_base_score(4100002) -> 920;
get_holy_eqm_base_score(4010003) -> 241;
get_holy_eqm_base_score(4020003) -> 289;
get_holy_eqm_base_score(4030003) -> 347;
get_holy_eqm_base_score(4040003) -> 416;
get_holy_eqm_base_score(4050003) -> 500;
get_holy_eqm_base_score(4060003) -> 584;
get_holy_eqm_base_score(4070003) -> 668;
get_holy_eqm_base_score(4080003) -> 752;
get_holy_eqm_base_score(4090003) -> 836;
get_holy_eqm_base_score(4100003) -> 920;
get_holy_eqm_base_score(4010004) -> 241;
get_holy_eqm_base_score(4020004) -> 289;
get_holy_eqm_base_score(4030004) -> 347;
get_holy_eqm_base_score(4040004) -> 416;
get_holy_eqm_base_score(4050004) -> 500;
get_holy_eqm_base_score(4060004) -> 584;
get_holy_eqm_base_score(4070004) -> 668;
get_holy_eqm_base_score(4080004) -> 752;
get_holy_eqm_base_score(4090004) -> 836;
get_holy_eqm_base_score(4100004) -> 920;
get_holy_eqm_base_score(4010101) -> 241;
get_holy_eqm_base_score(4020101) -> 289;
get_holy_eqm_base_score(4030101) -> 347;
get_holy_eqm_base_score(4040101) -> 416;
get_holy_eqm_base_score(4050101) -> 500;
get_holy_eqm_base_score(4060101) -> 584;
get_holy_eqm_base_score(4070101) -> 668;
get_holy_eqm_base_score(4080101) -> 752;
get_holy_eqm_base_score(4090101) -> 836;
get_holy_eqm_base_score(4100101) -> 920;
get_holy_eqm_base_score(4010102) -> 241;
get_holy_eqm_base_score(4020102) -> 289;
get_holy_eqm_base_score(4030102) -> 347;
get_holy_eqm_base_score(4040102) -> 416;
get_holy_eqm_base_score(4050102) -> 500;
get_holy_eqm_base_score(4060102) -> 584;
get_holy_eqm_base_score(4070102) -> 668;
get_holy_eqm_base_score(4080102) -> 752;
get_holy_eqm_base_score(4090102) -> 836;
get_holy_eqm_base_score(4100102) -> 920;
get_holy_eqm_base_score(4010103) -> 241;
get_holy_eqm_base_score(4020103) -> 289;
get_holy_eqm_base_score(4030103) -> 347;
get_holy_eqm_base_score(4040103) -> 416;
get_holy_eqm_base_score(4050103) -> 500;
get_holy_eqm_base_score(4060103) -> 584;
get_holy_eqm_base_score(4070103) -> 668;
get_holy_eqm_base_score(4080103) -> 752;
get_holy_eqm_base_score(4090103) -> 836;
get_holy_eqm_base_score(4100103) -> 920;
get_holy_eqm_base_score(4010104) -> 241;
get_holy_eqm_base_score(4020104) -> 289;
get_holy_eqm_base_score(4030104) -> 347;
get_holy_eqm_base_score(4040104) -> 416;
get_holy_eqm_base_score(4050104) -> 500;
get_holy_eqm_base_score(4060104) -> 584;
get_holy_eqm_base_score(4070104) -> 668;
get_holy_eqm_base_score(4080104) -> 752;
get_holy_eqm_base_score(4090104) -> 836;
get_holy_eqm_base_score(4100104) -> 920;
get_holy_eqm_base_score(4010201) -> 241;
get_holy_eqm_base_score(4020201) -> 289;
get_holy_eqm_base_score(4030201) -> 347;
get_holy_eqm_base_score(4040201) -> 416;
get_holy_eqm_base_score(4050201) -> 500;
get_holy_eqm_base_score(4060201) -> 584;
get_holy_eqm_base_score(4070201) -> 668;
get_holy_eqm_base_score(4080201) -> 752;
get_holy_eqm_base_score(4090201) -> 836;
get_holy_eqm_base_score(4100201) -> 920;
get_holy_eqm_base_score(4010202) -> 241;
get_holy_eqm_base_score(4020202) -> 289;
get_holy_eqm_base_score(4030202) -> 347;
get_holy_eqm_base_score(4040202) -> 416;
get_holy_eqm_base_score(4050202) -> 500;
get_holy_eqm_base_score(4060202) -> 584;
get_holy_eqm_base_score(4070202) -> 668;
get_holy_eqm_base_score(4080202) -> 752;
get_holy_eqm_base_score(4090202) -> 836;
get_holy_eqm_base_score(4100202) -> 920;
get_holy_eqm_base_score(4010203) -> 241;
get_holy_eqm_base_score(4020203) -> 289;
get_holy_eqm_base_score(4030203) -> 347;
get_holy_eqm_base_score(4040203) -> 416;
get_holy_eqm_base_score(4050203) -> 500;
get_holy_eqm_base_score(4060203) -> 584;
get_holy_eqm_base_score(4070203) -> 668;
get_holy_eqm_base_score(4080203) -> 752;
get_holy_eqm_base_score(4090203) -> 836;
get_holy_eqm_base_score(4100203) -> 920;
get_holy_eqm_base_score(4010204) -> 241;
get_holy_eqm_base_score(4020204) -> 289;
get_holy_eqm_base_score(4030204) -> 347;
get_holy_eqm_base_score(4040204) -> 416;
get_holy_eqm_base_score(4050204) -> 500;
get_holy_eqm_base_score(4060204) -> 584;
get_holy_eqm_base_score(4070204) -> 668;
get_holy_eqm_base_score(4080204) -> 752;
get_holy_eqm_base_score(4090204) -> 836;
get_holy_eqm_base_score(4100204) -> 920;
get_holy_eqm_base_score(5010001) -> 385;
get_holy_eqm_base_score(5020001) -> 462;
get_holy_eqm_base_score(5030001) -> 555;
get_holy_eqm_base_score(5040001) -> 666;
get_holy_eqm_base_score(5050001) -> 800;
get_holy_eqm_base_score(5060001) -> 934;
get_holy_eqm_base_score(5070001) -> 1068;
get_holy_eqm_base_score(5080001) -> 1202;
get_holy_eqm_base_score(5090001) -> 1336;
get_holy_eqm_base_score(5100001) -> 1470;
get_holy_eqm_base_score(5010002) -> 385;
get_holy_eqm_base_score(5020002) -> 462;
get_holy_eqm_base_score(5030002) -> 555;
get_holy_eqm_base_score(5040002) -> 666;
get_holy_eqm_base_score(5050002) -> 800;
get_holy_eqm_base_score(5060002) -> 934;
get_holy_eqm_base_score(5070002) -> 1068;
get_holy_eqm_base_score(5080002) -> 1202;
get_holy_eqm_base_score(5090002) -> 1336;
get_holy_eqm_base_score(5100002) -> 1470;
get_holy_eqm_base_score(5010003) -> 385;
get_holy_eqm_base_score(5020003) -> 462;
get_holy_eqm_base_score(5030003) -> 555;
get_holy_eqm_base_score(5040003) -> 666;
get_holy_eqm_base_score(5050003) -> 800;
get_holy_eqm_base_score(5060003) -> 934;
get_holy_eqm_base_score(5070003) -> 1068;
get_holy_eqm_base_score(5080003) -> 1202;
get_holy_eqm_base_score(5090003) -> 1336;
get_holy_eqm_base_score(5100003) -> 1470;
get_holy_eqm_base_score(5010004) -> 385;
get_holy_eqm_base_score(5020004) -> 462;
get_holy_eqm_base_score(5030004) -> 555;
get_holy_eqm_base_score(5040004) -> 666;
get_holy_eqm_base_score(5050004) -> 800;
get_holy_eqm_base_score(5060004) -> 934;
get_holy_eqm_base_score(5070004) -> 1068;
get_holy_eqm_base_score(5080004) -> 1202;
get_holy_eqm_base_score(5090004) -> 1336;
get_holy_eqm_base_score(5100004) -> 1470;
get_holy_eqm_base_score(5010101) -> 385;
get_holy_eqm_base_score(5020101) -> 462;
get_holy_eqm_base_score(5030101) -> 555;
get_holy_eqm_base_score(5040101) -> 666;
get_holy_eqm_base_score(5050101) -> 800;
get_holy_eqm_base_score(5060101) -> 934;
get_holy_eqm_base_score(5070101) -> 1068;
get_holy_eqm_base_score(5080101) -> 1202;
get_holy_eqm_base_score(5090101) -> 1336;
get_holy_eqm_base_score(5100101) -> 1470;
get_holy_eqm_base_score(5010102) -> 385;
get_holy_eqm_base_score(5020102) -> 462;
get_holy_eqm_base_score(5030102) -> 555;
get_holy_eqm_base_score(5040102) -> 666;
get_holy_eqm_base_score(5050102) -> 800;
get_holy_eqm_base_score(5060102) -> 934;
get_holy_eqm_base_score(5070102) -> 1068;
get_holy_eqm_base_score(5080102) -> 1202;
get_holy_eqm_base_score(5090102) -> 1336;
get_holy_eqm_base_score(5100102) -> 1470;
get_holy_eqm_base_score(5010103) -> 385;
get_holy_eqm_base_score(5020103) -> 462;
get_holy_eqm_base_score(5030103) -> 555;
get_holy_eqm_base_score(5040103) -> 666;
get_holy_eqm_base_score(5050103) -> 800;
get_holy_eqm_base_score(5060103) -> 934;
get_holy_eqm_base_score(5070103) -> 1068;
get_holy_eqm_base_score(5080103) -> 1202;
get_holy_eqm_base_score(5090103) -> 1336;
get_holy_eqm_base_score(5100103) -> 1470;
get_holy_eqm_base_score(5010104) -> 385;
get_holy_eqm_base_score(5020104) -> 462;
get_holy_eqm_base_score(5030104) -> 555;
get_holy_eqm_base_score(5040104) -> 666;
get_holy_eqm_base_score(5050104) -> 800;
get_holy_eqm_base_score(5060104) -> 934;
get_holy_eqm_base_score(5070104) -> 1068;
get_holy_eqm_base_score(5080104) -> 1202;
get_holy_eqm_base_score(5090104) -> 1336;
get_holy_eqm_base_score(5100104) -> 1470;
get_holy_eqm_base_score(5010201) -> 385;
get_holy_eqm_base_score(5020201) -> 462;
get_holy_eqm_base_score(5030201) -> 555;
get_holy_eqm_base_score(5040201) -> 666;
get_holy_eqm_base_score(5050201) -> 800;
get_holy_eqm_base_score(5060201) -> 934;
get_holy_eqm_base_score(5070201) -> 1068;
get_holy_eqm_base_score(5080201) -> 1202;
get_holy_eqm_base_score(5090201) -> 1336;
get_holy_eqm_base_score(5100201) -> 1470;
get_holy_eqm_base_score(5010202) -> 385;
get_holy_eqm_base_score(5020202) -> 462;
get_holy_eqm_base_score(5030202) -> 555;
get_holy_eqm_base_score(5040202) -> 666;
get_holy_eqm_base_score(5050202) -> 800;
get_holy_eqm_base_score(5060202) -> 934;
get_holy_eqm_base_score(5070202) -> 1068;
get_holy_eqm_base_score(5080202) -> 1202;
get_holy_eqm_base_score(5090202) -> 1336;
get_holy_eqm_base_score(5100202) -> 1470;
get_holy_eqm_base_score(5010203) -> 385;
get_holy_eqm_base_score(5020203) -> 462;
get_holy_eqm_base_score(5030203) -> 555;
get_holy_eqm_base_score(5040203) -> 666;
get_holy_eqm_base_score(5050203) -> 800;
get_holy_eqm_base_score(5060203) -> 934;
get_holy_eqm_base_score(5070203) -> 1068;
get_holy_eqm_base_score(5080203) -> 1202;
get_holy_eqm_base_score(5090203) -> 1336;
get_holy_eqm_base_score(5100203) -> 1470;
get_holy_eqm_base_score(5010204) -> 385;
get_holy_eqm_base_score(5020204) -> 462;
get_holy_eqm_base_score(5030204) -> 555;
get_holy_eqm_base_score(5040204) -> 666;
get_holy_eqm_base_score(5050204) -> 800;
get_holy_eqm_base_score(5060204) -> 934;
get_holy_eqm_base_score(5070204) -> 1068;
get_holy_eqm_base_score(5080204) -> 1202;
get_holy_eqm_base_score(5090204) -> 1336;
get_holy_eqm_base_score(5100204) -> 1470;
get_holy_eqm_base_score(6010001) -> 385;
get_holy_eqm_base_score(6020001) -> 462;
get_holy_eqm_base_score(6030001) -> 555;
get_holy_eqm_base_score(6040001) -> 666;
get_holy_eqm_base_score(6050001) -> 800;
get_holy_eqm_base_score(6060001) -> 934;
get_holy_eqm_base_score(6070001) -> 1068;
get_holy_eqm_base_score(6080001) -> 1202;
get_holy_eqm_base_score(6090001) -> 1336;
get_holy_eqm_base_score(6100001) -> 1470;
get_holy_eqm_base_score(6010002) -> 385;
get_holy_eqm_base_score(6020002) -> 462;
get_holy_eqm_base_score(6030002) -> 555;
get_holy_eqm_base_score(6040002) -> 666;
get_holy_eqm_base_score(6050002) -> 800;
get_holy_eqm_base_score(6060002) -> 934;
get_holy_eqm_base_score(6070002) -> 1068;
get_holy_eqm_base_score(6080002) -> 1202;
get_holy_eqm_base_score(6090002) -> 1336;
get_holy_eqm_base_score(6100002) -> 1470;
get_holy_eqm_base_score(6010003) -> 385;
get_holy_eqm_base_score(6020003) -> 462;
get_holy_eqm_base_score(6030003) -> 555;
get_holy_eqm_base_score(6040003) -> 666;
get_holy_eqm_base_score(6050003) -> 800;
get_holy_eqm_base_score(6060003) -> 934;
get_holy_eqm_base_score(6070003) -> 1068;
get_holy_eqm_base_score(6080003) -> 1202;
get_holy_eqm_base_score(6090003) -> 1336;
get_holy_eqm_base_score(6100003) -> 1470;
get_holy_eqm_base_score(6010004) -> 385;
get_holy_eqm_base_score(6020004) -> 462;
get_holy_eqm_base_score(6030004) -> 555;
get_holy_eqm_base_score(6040004) -> 666;
get_holy_eqm_base_score(6050004) -> 800;
get_holy_eqm_base_score(6060004) -> 934;
get_holy_eqm_base_score(6070004) -> 1068;
get_holy_eqm_base_score(6080004) -> 1202;
get_holy_eqm_base_score(6090004) -> 1336;
get_holy_eqm_base_score(6100004) -> 1470;
get_holy_eqm_base_score(6010101) -> 385;
get_holy_eqm_base_score(6020101) -> 462;
get_holy_eqm_base_score(6030101) -> 555;
get_holy_eqm_base_score(6040101) -> 666;
get_holy_eqm_base_score(6050101) -> 800;
get_holy_eqm_base_score(6060101) -> 934;
get_holy_eqm_base_score(6070101) -> 1068;
get_holy_eqm_base_score(6080101) -> 1202;
get_holy_eqm_base_score(6090101) -> 1336;
get_holy_eqm_base_score(6100101) -> 1470;
get_holy_eqm_base_score(6010102) -> 385;
get_holy_eqm_base_score(6020102) -> 462;
get_holy_eqm_base_score(6030102) -> 555;
get_holy_eqm_base_score(6040102) -> 666;
get_holy_eqm_base_score(6050102) -> 800;
get_holy_eqm_base_score(6060102) -> 934;
get_holy_eqm_base_score(6070102) -> 1068;
get_holy_eqm_base_score(6080102) -> 1202;
get_holy_eqm_base_score(6090102) -> 1336;
get_holy_eqm_base_score(6100102) -> 1470;
get_holy_eqm_base_score(6010103) -> 385;
get_holy_eqm_base_score(6020103) -> 462;
get_holy_eqm_base_score(6030103) -> 555;
get_holy_eqm_base_score(6040103) -> 666;
get_holy_eqm_base_score(6050103) -> 800;
get_holy_eqm_base_score(6060103) -> 934;
get_holy_eqm_base_score(6070103) -> 1068;
get_holy_eqm_base_score(6080103) -> 1202;
get_holy_eqm_base_score(6090103) -> 1336;
get_holy_eqm_base_score(6100103) -> 1470;
get_holy_eqm_base_score(6010104) -> 385;
get_holy_eqm_base_score(6020104) -> 462;
get_holy_eqm_base_score(6030104) -> 555;
get_holy_eqm_base_score(6040104) -> 666;
get_holy_eqm_base_score(6050104) -> 800;
get_holy_eqm_base_score(6060104) -> 934;
get_holy_eqm_base_score(6070104) -> 1068;
get_holy_eqm_base_score(6080104) -> 1202;
get_holy_eqm_base_score(6090104) -> 1336;
get_holy_eqm_base_score(6100104) -> 1470;
get_holy_eqm_base_score(6010201) -> 385;
get_holy_eqm_base_score(6020201) -> 462;
get_holy_eqm_base_score(6030201) -> 555;
get_holy_eqm_base_score(6040201) -> 666;
get_holy_eqm_base_score(6050201) -> 800;
get_holy_eqm_base_score(6060201) -> 934;
get_holy_eqm_base_score(6070201) -> 1068;
get_holy_eqm_base_score(6080201) -> 1202;
get_holy_eqm_base_score(6090201) -> 1336;
get_holy_eqm_base_score(6100201) -> 1470;
get_holy_eqm_base_score(6010202) -> 385;
get_holy_eqm_base_score(6020202) -> 462;
get_holy_eqm_base_score(6030202) -> 555;
get_holy_eqm_base_score(6040202) -> 666;
get_holy_eqm_base_score(6050202) -> 800;
get_holy_eqm_base_score(6060202) -> 934;
get_holy_eqm_base_score(6070202) -> 1068;
get_holy_eqm_base_score(6080202) -> 1202;
get_holy_eqm_base_score(6090202) -> 1336;
get_holy_eqm_base_score(6100202) -> 1470;
get_holy_eqm_base_score(6010203) -> 385;
get_holy_eqm_base_score(6020203) -> 462;
get_holy_eqm_base_score(6030203) -> 555;
get_holy_eqm_base_score(6040203) -> 666;
get_holy_eqm_base_score(6050203) -> 800;
get_holy_eqm_base_score(6060203) -> 934;
get_holy_eqm_base_score(6070203) -> 1068;
get_holy_eqm_base_score(6080203) -> 1202;
get_holy_eqm_base_score(6090203) -> 1336;
get_holy_eqm_base_score(6100203) -> 1470;
get_holy_eqm_base_score(6010204) -> 385;
get_holy_eqm_base_score(6020204) -> 462;
get_holy_eqm_base_score(6030204) -> 555;
get_holy_eqm_base_score(6040204) -> 666;
get_holy_eqm_base_score(6050204) -> 800;
get_holy_eqm_base_score(6060204) -> 934;
get_holy_eqm_base_score(6070204) -> 1068;
get_holy_eqm_base_score(6080204) -> 1202;
get_holy_eqm_base_score(6090204) -> 1336;
get_holy_eqm_base_score(6100204) -> 1470;
get_holy_eqm_base_score(7010001) -> 385;
get_holy_eqm_base_score(7020001) -> 462;
get_holy_eqm_base_score(7030001) -> 555;
get_holy_eqm_base_score(7040001) -> 666;
get_holy_eqm_base_score(7050001) -> 800;
get_holy_eqm_base_score(7060001) -> 934;
get_holy_eqm_base_score(7070001) -> 1068;
get_holy_eqm_base_score(7080001) -> 1202;
get_holy_eqm_base_score(7090001) -> 1336;
get_holy_eqm_base_score(7100001) -> 1470;
get_holy_eqm_base_score(7010002) -> 385;
get_holy_eqm_base_score(7020002) -> 462;
get_holy_eqm_base_score(7030002) -> 555;
get_holy_eqm_base_score(7040002) -> 666;
get_holy_eqm_base_score(7050002) -> 800;
get_holy_eqm_base_score(7060002) -> 934;
get_holy_eqm_base_score(7070002) -> 1068;
get_holy_eqm_base_score(7080002) -> 1202;
get_holy_eqm_base_score(7090002) -> 1336;
get_holy_eqm_base_score(7100002) -> 1470;
get_holy_eqm_base_score(7010003) -> 385;
get_holy_eqm_base_score(7020003) -> 462;
get_holy_eqm_base_score(7030003) -> 555;
get_holy_eqm_base_score(7040003) -> 666;
get_holy_eqm_base_score(7050003) -> 800;
get_holy_eqm_base_score(7060003) -> 934;
get_holy_eqm_base_score(7070003) -> 1068;
get_holy_eqm_base_score(7080003) -> 1202;
get_holy_eqm_base_score(7090003) -> 1336;
get_holy_eqm_base_score(7100003) -> 1470;
get_holy_eqm_base_score(7010004) -> 385;
get_holy_eqm_base_score(7020004) -> 462;
get_holy_eqm_base_score(7030004) -> 555;
get_holy_eqm_base_score(7040004) -> 666;
get_holy_eqm_base_score(7050004) -> 800;
get_holy_eqm_base_score(7060004) -> 934;
get_holy_eqm_base_score(7070004) -> 1068;
get_holy_eqm_base_score(7080004) -> 1202;
get_holy_eqm_base_score(7090004) -> 1336;
get_holy_eqm_base_score(7100004) -> 1470;
get_holy_eqm_base_score(7010101) -> 385;
get_holy_eqm_base_score(7020101) -> 462;
get_holy_eqm_base_score(7030101) -> 555;
get_holy_eqm_base_score(7040101) -> 666;
get_holy_eqm_base_score(7050101) -> 800;
get_holy_eqm_base_score(7060101) -> 934;
get_holy_eqm_base_score(7070101) -> 1068;
get_holy_eqm_base_score(7080101) -> 1202;
get_holy_eqm_base_score(7090101) -> 1336;
get_holy_eqm_base_score(7100101) -> 1470;
get_holy_eqm_base_score(7010102) -> 385;
get_holy_eqm_base_score(7020102) -> 462;
get_holy_eqm_base_score(7030102) -> 555;
get_holy_eqm_base_score(7040102) -> 666;
get_holy_eqm_base_score(7050102) -> 800;
get_holy_eqm_base_score(7060102) -> 934;
get_holy_eqm_base_score(7070102) -> 1068;
get_holy_eqm_base_score(7080102) -> 1202;
get_holy_eqm_base_score(7090102) -> 1336;
get_holy_eqm_base_score(7100102) -> 1470;
get_holy_eqm_base_score(7010103) -> 385;
get_holy_eqm_base_score(7020103) -> 462;
get_holy_eqm_base_score(7030103) -> 555;
get_holy_eqm_base_score(7040103) -> 666;
get_holy_eqm_base_score(7050103) -> 800;
get_holy_eqm_base_score(7060103) -> 934;
get_holy_eqm_base_score(7070103) -> 1068;
get_holy_eqm_base_score(7080103) -> 1202;
get_holy_eqm_base_score(7090103) -> 1336;
get_holy_eqm_base_score(7100103) -> 1470;
get_holy_eqm_base_score(7010104) -> 385;
get_holy_eqm_base_score(7020104) -> 462;
get_holy_eqm_base_score(7030104) -> 555;
get_holy_eqm_base_score(7040104) -> 666;
get_holy_eqm_base_score(7050104) -> 800;
get_holy_eqm_base_score(7060104) -> 934;
get_holy_eqm_base_score(7070104) -> 1068;
get_holy_eqm_base_score(7080104) -> 1202;
get_holy_eqm_base_score(7090104) -> 1336;
get_holy_eqm_base_score(7100104) -> 1470;
get_holy_eqm_base_score(7010201) -> 385;
get_holy_eqm_base_score(7020201) -> 462;
get_holy_eqm_base_score(7030201) -> 555;
get_holy_eqm_base_score(7040201) -> 666;
get_holy_eqm_base_score(7050201) -> 800;
get_holy_eqm_base_score(7060201) -> 934;
get_holy_eqm_base_score(7070201) -> 1068;
get_holy_eqm_base_score(7080201) -> 1202;
get_holy_eqm_base_score(7090201) -> 1336;
get_holy_eqm_base_score(7100201) -> 1470;
get_holy_eqm_base_score(7010202) -> 385;
get_holy_eqm_base_score(7020202) -> 462;
get_holy_eqm_base_score(7030202) -> 555;
get_holy_eqm_base_score(7040202) -> 666;
get_holy_eqm_base_score(7050202) -> 800;
get_holy_eqm_base_score(7060202) -> 934;
get_holy_eqm_base_score(7070202) -> 1068;
get_holy_eqm_base_score(7080202) -> 1202;
get_holy_eqm_base_score(7090202) -> 1336;
get_holy_eqm_base_score(7100202) -> 1470;
get_holy_eqm_base_score(7010203) -> 385;
get_holy_eqm_base_score(7020203) -> 462;
get_holy_eqm_base_score(7030203) -> 555;
get_holy_eqm_base_score(7040203) -> 666;
get_holy_eqm_base_score(7050203) -> 800;
get_holy_eqm_base_score(7060203) -> 934;
get_holy_eqm_base_score(7070203) -> 1068;
get_holy_eqm_base_score(7080203) -> 1202;
get_holy_eqm_base_score(7090203) -> 1336;
get_holy_eqm_base_score(7100203) -> 1470;
get_holy_eqm_base_score(7010204) -> 385;
get_holy_eqm_base_score(7020204) -> 462;
get_holy_eqm_base_score(7030204) -> 555;
get_holy_eqm_base_score(7040204) -> 666;
get_holy_eqm_base_score(7050204) -> 800;
get_holy_eqm_base_score(7060204) -> 934;
get_holy_eqm_base_score(7070204) -> 1068;
get_holy_eqm_base_score(7080204) -> 1202;
get_holy_eqm_base_score(7090204) -> 1336;
get_holy_eqm_base_score(7100204) -> 1470;
get_holy_eqm_base_score(8010001) -> 385;
get_holy_eqm_base_score(8020001) -> 462;
get_holy_eqm_base_score(8030001) -> 555;
get_holy_eqm_base_score(8040001) -> 666;
get_holy_eqm_base_score(8050001) -> 800;
get_holy_eqm_base_score(8060001) -> 934;
get_holy_eqm_base_score(8070001) -> 1068;
get_holy_eqm_base_score(8080001) -> 1202;
get_holy_eqm_base_score(8090001) -> 1336;
get_holy_eqm_base_score(8100001) -> 1470;
get_holy_eqm_base_score(8010002) -> 385;
get_holy_eqm_base_score(8020002) -> 462;
get_holy_eqm_base_score(8030002) -> 555;
get_holy_eqm_base_score(8040002) -> 666;
get_holy_eqm_base_score(8050002) -> 800;
get_holy_eqm_base_score(8060002) -> 934;
get_holy_eqm_base_score(8070002) -> 1068;
get_holy_eqm_base_score(8080002) -> 1202;
get_holy_eqm_base_score(8090002) -> 1336;
get_holy_eqm_base_score(8100002) -> 1470;
get_holy_eqm_base_score(8010003) -> 385;
get_holy_eqm_base_score(8020003) -> 462;
get_holy_eqm_base_score(8030003) -> 555;
get_holy_eqm_base_score(8040003) -> 666;
get_holy_eqm_base_score(8050003) -> 800;
get_holy_eqm_base_score(8060003) -> 934;
get_holy_eqm_base_score(8070003) -> 1068;
get_holy_eqm_base_score(8080003) -> 1202;
get_holy_eqm_base_score(8090003) -> 1336;
get_holy_eqm_base_score(8100003) -> 1470;
get_holy_eqm_base_score(8010004) -> 385;
get_holy_eqm_base_score(8020004) -> 462;
get_holy_eqm_base_score(8030004) -> 555;
get_holy_eqm_base_score(8040004) -> 666;
get_holy_eqm_base_score(8050004) -> 800;
get_holy_eqm_base_score(8060004) -> 934;
get_holy_eqm_base_score(8070004) -> 1068;
get_holy_eqm_base_score(8080004) -> 1202;
get_holy_eqm_base_score(8090004) -> 1336;
get_holy_eqm_base_score(8100004) -> 1470;
get_holy_eqm_base_score(8010101) -> 385;
get_holy_eqm_base_score(8020101) -> 462;
get_holy_eqm_base_score(8030101) -> 555;
get_holy_eqm_base_score(8040101) -> 666;
get_holy_eqm_base_score(8050101) -> 800;
get_holy_eqm_base_score(8060101) -> 934;
get_holy_eqm_base_score(8070101) -> 1068;
get_holy_eqm_base_score(8080101) -> 1202;
get_holy_eqm_base_score(8090101) -> 1336;
get_holy_eqm_base_score(8100101) -> 1470;
get_holy_eqm_base_score(8010102) -> 385;
get_holy_eqm_base_score(8020102) -> 462;
get_holy_eqm_base_score(8030102) -> 555;
get_holy_eqm_base_score(8040102) -> 666;
get_holy_eqm_base_score(8050102) -> 800;
get_holy_eqm_base_score(8060102) -> 934;
get_holy_eqm_base_score(8070102) -> 1068;
get_holy_eqm_base_score(8080102) -> 1202;
get_holy_eqm_base_score(8090102) -> 1336;
get_holy_eqm_base_score(8100102) -> 1470;
get_holy_eqm_base_score(8010103) -> 385;
get_holy_eqm_base_score(8020103) -> 462;
get_holy_eqm_base_score(8030103) -> 555;
get_holy_eqm_base_score(8040103) -> 666;
get_holy_eqm_base_score(8050103) -> 800;
get_holy_eqm_base_score(8060103) -> 934;
get_holy_eqm_base_score(8070103) -> 1068;
get_holy_eqm_base_score(8080103) -> 1202;
get_holy_eqm_base_score(8090103) -> 1336;
get_holy_eqm_base_score(8100103) -> 1470;
get_holy_eqm_base_score(8010104) -> 385;
get_holy_eqm_base_score(8020104) -> 462;
get_holy_eqm_base_score(8030104) -> 555;
get_holy_eqm_base_score(8040104) -> 666;
get_holy_eqm_base_score(8050104) -> 800;
get_holy_eqm_base_score(8060104) -> 934;
get_holy_eqm_base_score(8070104) -> 1068;
get_holy_eqm_base_score(8080104) -> 1202;
get_holy_eqm_base_score(8090104) -> 1336;
get_holy_eqm_base_score(8100104) -> 1470;
get_holy_eqm_base_score(8010201) -> 385;
get_holy_eqm_base_score(8020201) -> 462;
get_holy_eqm_base_score(8030201) -> 555;
get_holy_eqm_base_score(8040201) -> 666;
get_holy_eqm_base_score(8050201) -> 800;
get_holy_eqm_base_score(8060201) -> 934;
get_holy_eqm_base_score(8070201) -> 1068;
get_holy_eqm_base_score(8080201) -> 1202;
get_holy_eqm_base_score(8090201) -> 1336;
get_holy_eqm_base_score(8100201) -> 1470;
get_holy_eqm_base_score(8010202) -> 385;
get_holy_eqm_base_score(8020202) -> 462;
get_holy_eqm_base_score(8030202) -> 555;
get_holy_eqm_base_score(8040202) -> 666;
get_holy_eqm_base_score(8050202) -> 800;
get_holy_eqm_base_score(8060202) -> 934;
get_holy_eqm_base_score(8070202) -> 1068;
get_holy_eqm_base_score(8080202) -> 1202;
get_holy_eqm_base_score(8090202) -> 1336;
get_holy_eqm_base_score(8100202) -> 1470;
get_holy_eqm_base_score(8010203) -> 385;
get_holy_eqm_base_score(8020203) -> 462;
get_holy_eqm_base_score(8030203) -> 555;
get_holy_eqm_base_score(8040203) -> 666;
get_holy_eqm_base_score(8050203) -> 800;
get_holy_eqm_base_score(8060203) -> 934;
get_holy_eqm_base_score(8070203) -> 1068;
get_holy_eqm_base_score(8080203) -> 1202;
get_holy_eqm_base_score(8090203) -> 1336;
get_holy_eqm_base_score(8100203) -> 1470;
get_holy_eqm_base_score(8010204) -> 385;
get_holy_eqm_base_score(8020204) -> 462;
get_holy_eqm_base_score(8030204) -> 555;
get_holy_eqm_base_score(8040204) -> 666;
get_holy_eqm_base_score(8050204) -> 800;
get_holy_eqm_base_score(8060204) -> 934;
get_holy_eqm_base_score(8070204) -> 1068;
get_holy_eqm_base_score(8080204) -> 1202;
get_holy_eqm_base_score(8090204) -> 1336;
get_holy_eqm_base_score(8100204) -> 1470;
get_holy_eqm_base_score(9010001) -> 578;
get_holy_eqm_base_score(9020001) -> 694;
get_holy_eqm_base_score(9030001) -> 833;
get_holy_eqm_base_score(9040001) -> 1000;
get_holy_eqm_base_score(9050001) -> 1200;
get_holy_eqm_base_score(9060001) -> 1400;
get_holy_eqm_base_score(9070001) -> 1600;
get_holy_eqm_base_score(9080001) -> 1800;
get_holy_eqm_base_score(9090001) -> 2000;
get_holy_eqm_base_score(9100001) -> 2200;
get_holy_eqm_base_score(9010002) -> 578;
get_holy_eqm_base_score(9020002) -> 694;
get_holy_eqm_base_score(9030002) -> 833;
get_holy_eqm_base_score(9040002) -> 1000;
get_holy_eqm_base_score(9050002) -> 1200;
get_holy_eqm_base_score(9060002) -> 1400;
get_holy_eqm_base_score(9070002) -> 1600;
get_holy_eqm_base_score(9080002) -> 1800;
get_holy_eqm_base_score(9090002) -> 2000;
get_holy_eqm_base_score(9100002) -> 2200;
get_holy_eqm_base_score(9010003) -> 578;
get_holy_eqm_base_score(9020003) -> 694;
get_holy_eqm_base_score(9030003) -> 833;
get_holy_eqm_base_score(9040003) -> 1000;
get_holy_eqm_base_score(9050003) -> 1200;
get_holy_eqm_base_score(9060003) -> 1400;
get_holy_eqm_base_score(9070003) -> 1600;
get_holy_eqm_base_score(9080003) -> 1800;
get_holy_eqm_base_score(9090003) -> 2000;
get_holy_eqm_base_score(9100003) -> 2200;
get_holy_eqm_base_score(9010004) -> 578;
get_holy_eqm_base_score(9020004) -> 694;
get_holy_eqm_base_score(9030004) -> 833;
get_holy_eqm_base_score(9040004) -> 1000;
get_holy_eqm_base_score(9050004) -> 1200;
get_holy_eqm_base_score(9060004) -> 1400;
get_holy_eqm_base_score(9070004) -> 1600;
get_holy_eqm_base_score(9080004) -> 1800;
get_holy_eqm_base_score(9090004) -> 2000;
get_holy_eqm_base_score(9100004) -> 2200;
get_holy_eqm_base_score(9010101) -> 578;
get_holy_eqm_base_score(9020101) -> 694;
get_holy_eqm_base_score(9030101) -> 833;
get_holy_eqm_base_score(9040101) -> 1000;
get_holy_eqm_base_score(9050101) -> 1200;
get_holy_eqm_base_score(9060101) -> 1400;
get_holy_eqm_base_score(9070101) -> 1600;
get_holy_eqm_base_score(9080101) -> 1800;
get_holy_eqm_base_score(9090101) -> 2000;
get_holy_eqm_base_score(9100101) -> 2200;
get_holy_eqm_base_score(9010102) -> 578;
get_holy_eqm_base_score(9020102) -> 694;
get_holy_eqm_base_score(9030102) -> 833;
get_holy_eqm_base_score(9040102) -> 1000;
get_holy_eqm_base_score(9050102) -> 1200;
get_holy_eqm_base_score(9060102) -> 1400;
get_holy_eqm_base_score(9070102) -> 1600;
get_holy_eqm_base_score(9080102) -> 1800;
get_holy_eqm_base_score(9090102) -> 2000;
get_holy_eqm_base_score(9100102) -> 2200;
get_holy_eqm_base_score(9010103) -> 578;
get_holy_eqm_base_score(9020103) -> 694;
get_holy_eqm_base_score(9030103) -> 833;
get_holy_eqm_base_score(9040103) -> 1000;
get_holy_eqm_base_score(9050103) -> 1200;
get_holy_eqm_base_score(9060103) -> 1400;
get_holy_eqm_base_score(9070103) -> 1600;
get_holy_eqm_base_score(9080103) -> 1800;
get_holy_eqm_base_score(9090103) -> 2000;
get_holy_eqm_base_score(9100103) -> 2200;
get_holy_eqm_base_score(9010104) -> 578;
get_holy_eqm_base_score(9020104) -> 694;
get_holy_eqm_base_score(9030104) -> 833;
get_holy_eqm_base_score(9040104) -> 1000;
get_holy_eqm_base_score(9050104) -> 1200;
get_holy_eqm_base_score(9060104) -> 1400;
get_holy_eqm_base_score(9070104) -> 1600;
get_holy_eqm_base_score(9080104) -> 1800;
get_holy_eqm_base_score(9090104) -> 2000;
get_holy_eqm_base_score(9100104) -> 2200;
get_holy_eqm_base_score(9010201) -> 578;
get_holy_eqm_base_score(9020201) -> 694;
get_holy_eqm_base_score(9030201) -> 833;
get_holy_eqm_base_score(9040201) -> 1000;
get_holy_eqm_base_score(9050201) -> 1200;
get_holy_eqm_base_score(9060201) -> 1400;
get_holy_eqm_base_score(9070201) -> 1600;
get_holy_eqm_base_score(9080201) -> 1800;
get_holy_eqm_base_score(9090201) -> 2000;
get_holy_eqm_base_score(9100201) -> 2200;
get_holy_eqm_base_score(9010202) -> 578;
get_holy_eqm_base_score(9020202) -> 694;
get_holy_eqm_base_score(9030202) -> 833;
get_holy_eqm_base_score(9040202) -> 1000;
get_holy_eqm_base_score(9050202) -> 1200;
get_holy_eqm_base_score(9060202) -> 1400;
get_holy_eqm_base_score(9070202) -> 1600;
get_holy_eqm_base_score(9080202) -> 1800;
get_holy_eqm_base_score(9090202) -> 2000;
get_holy_eqm_base_score(9100202) -> 2200;
get_holy_eqm_base_score(9010203) -> 578;
get_holy_eqm_base_score(9020203) -> 694;
get_holy_eqm_base_score(9030203) -> 833;
get_holy_eqm_base_score(9040203) -> 1000;
get_holy_eqm_base_score(9050203) -> 1200;
get_holy_eqm_base_score(9060203) -> 1400;
get_holy_eqm_base_score(9070203) -> 1600;
get_holy_eqm_base_score(9080203) -> 1800;
get_holy_eqm_base_score(9090203) -> 2000;
get_holy_eqm_base_score(9100203) -> 2200;
get_holy_eqm_base_score(9010204) -> 578;
get_holy_eqm_base_score(9020204) -> 694;
get_holy_eqm_base_score(9030204) -> 833;
get_holy_eqm_base_score(9040204) -> 1000;
get_holy_eqm_base_score(9050204) -> 1200;
get_holy_eqm_base_score(9060204) -> 1400;
get_holy_eqm_base_score(9070204) -> 1600;
get_holy_eqm_base_score(9080204) -> 1800;
get_holy_eqm_base_score(9090204) -> 2000;
get_holy_eqm_base_score(9100204) -> 2200;
get_holy_eqm_base_score(10010001) -> 578;
get_holy_eqm_base_score(10020001) -> 694;
get_holy_eqm_base_score(10030001) -> 833;
get_holy_eqm_base_score(10040001) -> 1000;
get_holy_eqm_base_score(10050001) -> 1200;
get_holy_eqm_base_score(10060001) -> 1400;
get_holy_eqm_base_score(10070001) -> 1600;
get_holy_eqm_base_score(10080001) -> 1800;
get_holy_eqm_base_score(10090001) -> 2000;
get_holy_eqm_base_score(10100001) -> 2200;
get_holy_eqm_base_score(10010002) -> 578;
get_holy_eqm_base_score(10020002) -> 694;
get_holy_eqm_base_score(10030002) -> 833;
get_holy_eqm_base_score(10040002) -> 1000;
get_holy_eqm_base_score(10050002) -> 1200;
get_holy_eqm_base_score(10060002) -> 1400;
get_holy_eqm_base_score(10070002) -> 1600;
get_holy_eqm_base_score(10080002) -> 1800;
get_holy_eqm_base_score(10090002) -> 2000;
get_holy_eqm_base_score(10100002) -> 2200;
get_holy_eqm_base_score(10010003) -> 578;
get_holy_eqm_base_score(10020003) -> 694;
get_holy_eqm_base_score(10030003) -> 833;
get_holy_eqm_base_score(10040003) -> 1000;
get_holy_eqm_base_score(10050003) -> 1200;
get_holy_eqm_base_score(10060003) -> 1400;
get_holy_eqm_base_score(10070003) -> 1600;
get_holy_eqm_base_score(10080003) -> 1800;
get_holy_eqm_base_score(10090003) -> 2000;
get_holy_eqm_base_score(10100003) -> 2200;
get_holy_eqm_base_score(10010004) -> 578;
get_holy_eqm_base_score(10020004) -> 694;
get_holy_eqm_base_score(10030004) -> 833;
get_holy_eqm_base_score(10040004) -> 1000;
get_holy_eqm_base_score(10050004) -> 1200;
get_holy_eqm_base_score(10060004) -> 1400;
get_holy_eqm_base_score(10070004) -> 1600;
get_holy_eqm_base_score(10080004) -> 1800;
get_holy_eqm_base_score(10090004) -> 2000;
get_holy_eqm_base_score(10100004) -> 2200;
get_holy_eqm_base_score(10010101) -> 578;
get_holy_eqm_base_score(10020101) -> 694;
get_holy_eqm_base_score(10030101) -> 833;
get_holy_eqm_base_score(10040101) -> 1000;
get_holy_eqm_base_score(10050101) -> 1200;
get_holy_eqm_base_score(10060101) -> 1400;
get_holy_eqm_base_score(10070101) -> 1600;
get_holy_eqm_base_score(10080101) -> 1800;
get_holy_eqm_base_score(10090101) -> 2000;
get_holy_eqm_base_score(10100101) -> 2200;
get_holy_eqm_base_score(10010102) -> 578;
get_holy_eqm_base_score(10020102) -> 694;
get_holy_eqm_base_score(10030102) -> 833;
get_holy_eqm_base_score(10040102) -> 1000;
get_holy_eqm_base_score(10050102) -> 1200;
get_holy_eqm_base_score(10060102) -> 1400;
get_holy_eqm_base_score(10070102) -> 1600;
get_holy_eqm_base_score(10080102) -> 1800;
get_holy_eqm_base_score(10090102) -> 2000;
get_holy_eqm_base_score(10100102) -> 2200;
get_holy_eqm_base_score(10010103) -> 578;
get_holy_eqm_base_score(10020103) -> 694;
get_holy_eqm_base_score(10030103) -> 833;
get_holy_eqm_base_score(10040103) -> 1000;
get_holy_eqm_base_score(10050103) -> 1200;
get_holy_eqm_base_score(10060103) -> 1400;
get_holy_eqm_base_score(10070103) -> 1600;
get_holy_eqm_base_score(10080103) -> 1800;
get_holy_eqm_base_score(10090103) -> 2000;
get_holy_eqm_base_score(10100103) -> 2200;
get_holy_eqm_base_score(10010104) -> 578;
get_holy_eqm_base_score(10020104) -> 694;
get_holy_eqm_base_score(10030104) -> 833;
get_holy_eqm_base_score(10040104) -> 1000;
get_holy_eqm_base_score(10050104) -> 1200;
get_holy_eqm_base_score(10060104) -> 1400;
get_holy_eqm_base_score(10070104) -> 1600;
get_holy_eqm_base_score(10080104) -> 1800;
get_holy_eqm_base_score(10090104) -> 2000;
get_holy_eqm_base_score(10100104) -> 2200;
get_holy_eqm_base_score(10010201) -> 578;
get_holy_eqm_base_score(10020201) -> 694;
get_holy_eqm_base_score(10030201) -> 833;
get_holy_eqm_base_score(10040201) -> 1000;
get_holy_eqm_base_score(10050201) -> 1200;
get_holy_eqm_base_score(10060201) -> 1400;
get_holy_eqm_base_score(10070201) -> 1600;
get_holy_eqm_base_score(10080201) -> 1800;
get_holy_eqm_base_score(10090201) -> 2000;
get_holy_eqm_base_score(10100201) -> 2200;
get_holy_eqm_base_score(10010202) -> 578;
get_holy_eqm_base_score(10020202) -> 694;
get_holy_eqm_base_score(10030202) -> 833;
get_holy_eqm_base_score(10040202) -> 1000;
get_holy_eqm_base_score(10050202) -> 1200;
get_holy_eqm_base_score(10060202) -> 1400;
get_holy_eqm_base_score(10070202) -> 1600;
get_holy_eqm_base_score(10080202) -> 1800;
get_holy_eqm_base_score(10090202) -> 2000;
get_holy_eqm_base_score(10100202) -> 2200;
get_holy_eqm_base_score(10010203) -> 578;
get_holy_eqm_base_score(10020203) -> 694;
get_holy_eqm_base_score(10030203) -> 833;
get_holy_eqm_base_score(10040203) -> 1000;
get_holy_eqm_base_score(10050203) -> 1200;
get_holy_eqm_base_score(10060203) -> 1400;
get_holy_eqm_base_score(10070203) -> 1600;
get_holy_eqm_base_score(10080203) -> 1800;
get_holy_eqm_base_score(10090203) -> 2000;
get_holy_eqm_base_score(10100203) -> 2200;
get_holy_eqm_base_score(10010204) -> 578;
get_holy_eqm_base_score(10020204) -> 694;
get_holy_eqm_base_score(10030204) -> 833;
get_holy_eqm_base_score(10040204) -> 1000;
get_holy_eqm_base_score(10050204) -> 1200;
get_holy_eqm_base_score(10060204) -> 1400;
get_holy_eqm_base_score(10070204) -> 1600;
get_holy_eqm_base_score(10080204) -> 1800;
get_holy_eqm_base_score(10090204) -> 2000;
get_holy_eqm_base_score(10100204) -> 2200;
get_holy_eqm_base_score(11010001) -> 578;
get_holy_eqm_base_score(11020001) -> 694;
get_holy_eqm_base_score(11030001) -> 833;
get_holy_eqm_base_score(11040001) -> 1000;
get_holy_eqm_base_score(11050001) -> 1200;
get_holy_eqm_base_score(11060001) -> 1400;
get_holy_eqm_base_score(11070001) -> 1600;
get_holy_eqm_base_score(11080001) -> 1800;
get_holy_eqm_base_score(11090001) -> 2000;
get_holy_eqm_base_score(11100001) -> 2200;
get_holy_eqm_base_score(11010002) -> 578;
get_holy_eqm_base_score(11020002) -> 694;
get_holy_eqm_base_score(11030002) -> 833;
get_holy_eqm_base_score(11040002) -> 1000;
get_holy_eqm_base_score(11050002) -> 1200;
get_holy_eqm_base_score(11060002) -> 1400;
get_holy_eqm_base_score(11070002) -> 1600;
get_holy_eqm_base_score(11080002) -> 1800;
get_holy_eqm_base_score(11090002) -> 2000;
get_holy_eqm_base_score(11100002) -> 2200;
get_holy_eqm_base_score(11010003) -> 578;
get_holy_eqm_base_score(11020003) -> 694;
get_holy_eqm_base_score(11030003) -> 833;
get_holy_eqm_base_score(11040003) -> 1000;
get_holy_eqm_base_score(11050003) -> 1200;
get_holy_eqm_base_score(11060003) -> 1400;
get_holy_eqm_base_score(11070003) -> 1600;
get_holy_eqm_base_score(11080003) -> 1800;
get_holy_eqm_base_score(11090003) -> 2000;
get_holy_eqm_base_score(11100003) -> 2200;
get_holy_eqm_base_score(11010004) -> 578;
get_holy_eqm_base_score(11020004) -> 694;
get_holy_eqm_base_score(11030004) -> 833;
get_holy_eqm_base_score(11040004) -> 1000;
get_holy_eqm_base_score(11050004) -> 1200;
get_holy_eqm_base_score(11060004) -> 1400;
get_holy_eqm_base_score(11070004) -> 1600;
get_holy_eqm_base_score(11080004) -> 1800;
get_holy_eqm_base_score(11090004) -> 2000;
get_holy_eqm_base_score(11100004) -> 2200;
get_holy_eqm_base_score(11010101) -> 578;
get_holy_eqm_base_score(11020101) -> 694;
get_holy_eqm_base_score(11030101) -> 833;
get_holy_eqm_base_score(11040101) -> 1000;
get_holy_eqm_base_score(11050101) -> 1200;
get_holy_eqm_base_score(11060101) -> 1400;
get_holy_eqm_base_score(11070101) -> 1600;
get_holy_eqm_base_score(11080101) -> 1800;
get_holy_eqm_base_score(11090101) -> 2000;
get_holy_eqm_base_score(11100101) -> 2200;
get_holy_eqm_base_score(11010102) -> 578;
get_holy_eqm_base_score(11020102) -> 694;
get_holy_eqm_base_score(11030102) -> 833;
get_holy_eqm_base_score(11040102) -> 1000;
get_holy_eqm_base_score(11050102) -> 1200;
get_holy_eqm_base_score(11060102) -> 1400;
get_holy_eqm_base_score(11070102) -> 1600;
get_holy_eqm_base_score(11080102) -> 1800;
get_holy_eqm_base_score(11090102) -> 2000;
get_holy_eqm_base_score(11100102) -> 2200;
get_holy_eqm_base_score(11010103) -> 578;
get_holy_eqm_base_score(11020103) -> 694;
get_holy_eqm_base_score(11030103) -> 833;
get_holy_eqm_base_score(11040103) -> 1000;
get_holy_eqm_base_score(11050103) -> 1200;
get_holy_eqm_base_score(11060103) -> 1400;
get_holy_eqm_base_score(11070103) -> 1600;
get_holy_eqm_base_score(11080103) -> 1800;
get_holy_eqm_base_score(11090103) -> 2000;
get_holy_eqm_base_score(11100103) -> 2200;
get_holy_eqm_base_score(11010104) -> 578;
get_holy_eqm_base_score(11020104) -> 694;
get_holy_eqm_base_score(11030104) -> 833;
get_holy_eqm_base_score(11040104) -> 1000;
get_holy_eqm_base_score(11050104) -> 1200;
get_holy_eqm_base_score(11060104) -> 1400;
get_holy_eqm_base_score(11070104) -> 1600;
get_holy_eqm_base_score(11080104) -> 1800;
get_holy_eqm_base_score(11090104) -> 2000;
get_holy_eqm_base_score(11100104) -> 2200;
get_holy_eqm_base_score(11010201) -> 578;
get_holy_eqm_base_score(11020201) -> 694;
get_holy_eqm_base_score(11030201) -> 833;
get_holy_eqm_base_score(11040201) -> 1000;
get_holy_eqm_base_score(11050201) -> 1200;
get_holy_eqm_base_score(11060201) -> 1400;
get_holy_eqm_base_score(11070201) -> 1600;
get_holy_eqm_base_score(11080201) -> 1800;
get_holy_eqm_base_score(11090201) -> 2000;
get_holy_eqm_base_score(11100201) -> 2200;
get_holy_eqm_base_score(11010202) -> 578;
get_holy_eqm_base_score(11020202) -> 694;
get_holy_eqm_base_score(11030202) -> 833;
get_holy_eqm_base_score(11040202) -> 1000;
get_holy_eqm_base_score(11050202) -> 1200;
get_holy_eqm_base_score(11060202) -> 1400;
get_holy_eqm_base_score(11070202) -> 1600;
get_holy_eqm_base_score(11080202) -> 1800;
get_holy_eqm_base_score(11090202) -> 2000;
get_holy_eqm_base_score(11100202) -> 2200;
get_holy_eqm_base_score(11010203) -> 578;
get_holy_eqm_base_score(11020203) -> 694;
get_holy_eqm_base_score(11030203) -> 833;
get_holy_eqm_base_score(11040203) -> 1000;
get_holy_eqm_base_score(11050203) -> 1200;
get_holy_eqm_base_score(11060203) -> 1400;
get_holy_eqm_base_score(11070203) -> 1600;
get_holy_eqm_base_score(11080203) -> 1800;
get_holy_eqm_base_score(11090203) -> 2000;
get_holy_eqm_base_score(11100203) -> 2200;
get_holy_eqm_base_score(11010204) -> 578;
get_holy_eqm_base_score(11020204) -> 694;
get_holy_eqm_base_score(11030204) -> 833;
get_holy_eqm_base_score(11040204) -> 1000;
get_holy_eqm_base_score(11050204) -> 1200;
get_holy_eqm_base_score(11060204) -> 1400;
get_holy_eqm_base_score(11070204) -> 1600;
get_holy_eqm_base_score(11080204) -> 1800;
get_holy_eqm_base_score(11090204) -> 2000;
get_holy_eqm_base_score(11100204) -> 2200;
get_holy_eqm_base_score(12010001) -> 578;
get_holy_eqm_base_score(12020001) -> 694;
get_holy_eqm_base_score(12030001) -> 833;
get_holy_eqm_base_score(12040001) -> 1000;
get_holy_eqm_base_score(12050001) -> 1200;
get_holy_eqm_base_score(12060001) -> 1400;
get_holy_eqm_base_score(12070001) -> 1600;
get_holy_eqm_base_score(12080001) -> 1800;
get_holy_eqm_base_score(12090001) -> 2000;
get_holy_eqm_base_score(12100001) -> 2200;
get_holy_eqm_base_score(12010002) -> 578;
get_holy_eqm_base_score(12020002) -> 694;
get_holy_eqm_base_score(12030002) -> 833;
get_holy_eqm_base_score(12040002) -> 1000;
get_holy_eqm_base_score(12050002) -> 1200;
get_holy_eqm_base_score(12060002) -> 1400;
get_holy_eqm_base_score(12070002) -> 1600;
get_holy_eqm_base_score(12080002) -> 1800;
get_holy_eqm_base_score(12090002) -> 2000;
get_holy_eqm_base_score(12100002) -> 2200;
get_holy_eqm_base_score(12010003) -> 578;
get_holy_eqm_base_score(12020003) -> 694;
get_holy_eqm_base_score(12030003) -> 833;
get_holy_eqm_base_score(12040003) -> 1000;
get_holy_eqm_base_score(12050003) -> 1200;
get_holy_eqm_base_score(12060003) -> 1400;
get_holy_eqm_base_score(12070003) -> 1600;
get_holy_eqm_base_score(12080003) -> 1800;
get_holy_eqm_base_score(12090003) -> 2000;
get_holy_eqm_base_score(12100003) -> 2200;
get_holy_eqm_base_score(12010004) -> 578;
get_holy_eqm_base_score(12020004) -> 694;
get_holy_eqm_base_score(12030004) -> 833;
get_holy_eqm_base_score(12040004) -> 1000;
get_holy_eqm_base_score(12050004) -> 1200;
get_holy_eqm_base_score(12060004) -> 1400;
get_holy_eqm_base_score(12070004) -> 1600;
get_holy_eqm_base_score(12080004) -> 1800;
get_holy_eqm_base_score(12090004) -> 2000;
get_holy_eqm_base_score(12100004) -> 2200;
get_holy_eqm_base_score(12010101) -> 578;
get_holy_eqm_base_score(12020101) -> 694;
get_holy_eqm_base_score(12030101) -> 833;
get_holy_eqm_base_score(12040101) -> 1000;
get_holy_eqm_base_score(12050101) -> 1200;
get_holy_eqm_base_score(12060101) -> 1400;
get_holy_eqm_base_score(12070101) -> 1600;
get_holy_eqm_base_score(12080101) -> 1800;
get_holy_eqm_base_score(12090101) -> 2000;
get_holy_eqm_base_score(12100101) -> 2200;
get_holy_eqm_base_score(12010102) -> 578;
get_holy_eqm_base_score(12020102) -> 694;
get_holy_eqm_base_score(12030102) -> 833;
get_holy_eqm_base_score(12040102) -> 1000;
get_holy_eqm_base_score(12050102) -> 1200;
get_holy_eqm_base_score(12060102) -> 1400;
get_holy_eqm_base_score(12070102) -> 1600;
get_holy_eqm_base_score(12080102) -> 1800;
get_holy_eqm_base_score(12090102) -> 2000;
get_holy_eqm_base_score(12100102) -> 2200;
get_holy_eqm_base_score(12010103) -> 578;
get_holy_eqm_base_score(12020103) -> 694;
get_holy_eqm_base_score(12030103) -> 833;
get_holy_eqm_base_score(12040103) -> 1000;
get_holy_eqm_base_score(12050103) -> 1200;
get_holy_eqm_base_score(12060103) -> 1400;
get_holy_eqm_base_score(12070103) -> 1600;
get_holy_eqm_base_score(12080103) -> 1800;
get_holy_eqm_base_score(12090103) -> 2000;
get_holy_eqm_base_score(12100103) -> 2200;
get_holy_eqm_base_score(12010104) -> 578;
get_holy_eqm_base_score(12020104) -> 694;
get_holy_eqm_base_score(12030104) -> 833;
get_holy_eqm_base_score(12040104) -> 1000;
get_holy_eqm_base_score(12050104) -> 1200;
get_holy_eqm_base_score(12060104) -> 1400;
get_holy_eqm_base_score(12070104) -> 1600;
get_holy_eqm_base_score(12080104) -> 1800;
get_holy_eqm_base_score(12090104) -> 2000;
get_holy_eqm_base_score(12100104) -> 2200;
get_holy_eqm_base_score(12010201) -> 578;
get_holy_eqm_base_score(12020201) -> 694;
get_holy_eqm_base_score(12030201) -> 833;
get_holy_eqm_base_score(12040201) -> 1000;
get_holy_eqm_base_score(12050201) -> 1200;
get_holy_eqm_base_score(12060201) -> 1400;
get_holy_eqm_base_score(12070201) -> 1600;
get_holy_eqm_base_score(12080201) -> 1800;
get_holy_eqm_base_score(12090201) -> 2000;
get_holy_eqm_base_score(12100201) -> 2200;
get_holy_eqm_base_score(12010202) -> 578;
get_holy_eqm_base_score(12020202) -> 694;
get_holy_eqm_base_score(12030202) -> 833;
get_holy_eqm_base_score(12040202) -> 1000;
get_holy_eqm_base_score(12050202) -> 1200;
get_holy_eqm_base_score(12060202) -> 1400;
get_holy_eqm_base_score(12070202) -> 1600;
get_holy_eqm_base_score(12080202) -> 1800;
get_holy_eqm_base_score(12090202) -> 2000;
get_holy_eqm_base_score(12100202) -> 2200;
get_holy_eqm_base_score(12010203) -> 578;
get_holy_eqm_base_score(12020203) -> 694;
get_holy_eqm_base_score(12030203) -> 833;
get_holy_eqm_base_score(12040203) -> 1000;
get_holy_eqm_base_score(12050203) -> 1200;
get_holy_eqm_base_score(12060203) -> 1400;
get_holy_eqm_base_score(12070203) -> 1600;
get_holy_eqm_base_score(12080203) -> 1800;
get_holy_eqm_base_score(12090203) -> 2000;
get_holy_eqm_base_score(12100203) -> 2200;
get_holy_eqm_base_score(12010204) -> 578;
get_holy_eqm_base_score(12020204) -> 694;
get_holy_eqm_base_score(12030204) -> 833;
get_holy_eqm_base_score(12040204) -> 1000;
get_holy_eqm_base_score(12050204) -> 1200;
get_holy_eqm_base_score(12060204) -> 1400;
get_holy_eqm_base_score(12070204) -> 1600;
get_holy_eqm_base_score(12080204) -> 1800;
get_holy_eqm_base_score(12090204) -> 2000;
get_holy_eqm_base_score(12100204) -> 2200;
get_holy_eqm_base_score(13010001) -> 578;
get_holy_eqm_base_score(13020001) -> 694;
get_holy_eqm_base_score(13030001) -> 833;
get_holy_eqm_base_score(13040001) -> 1000;
get_holy_eqm_base_score(13050001) -> 1200;
get_holy_eqm_base_score(13060001) -> 1400;
get_holy_eqm_base_score(13070001) -> 1600;
get_holy_eqm_base_score(13080001) -> 1800;
get_holy_eqm_base_score(13090001) -> 2000;
get_holy_eqm_base_score(13100001) -> 2200;
get_holy_eqm_base_score(13010002) -> 578;
get_holy_eqm_base_score(13020002) -> 694;
get_holy_eqm_base_score(13030002) -> 833;
get_holy_eqm_base_score(13040002) -> 1000;
get_holy_eqm_base_score(13050002) -> 1200;
get_holy_eqm_base_score(13060002) -> 1400;
get_holy_eqm_base_score(13070002) -> 1600;
get_holy_eqm_base_score(13080002) -> 1800;
get_holy_eqm_base_score(13090002) -> 2000;
get_holy_eqm_base_score(13100002) -> 2200;
get_holy_eqm_base_score(13010003) -> 578;
get_holy_eqm_base_score(13020003) -> 694;
get_holy_eqm_base_score(13030003) -> 833;
get_holy_eqm_base_score(13040003) -> 1000;
get_holy_eqm_base_score(13050003) -> 1200;
get_holy_eqm_base_score(13060003) -> 1400;
get_holy_eqm_base_score(13070003) -> 1600;
get_holy_eqm_base_score(13080003) -> 1800;
get_holy_eqm_base_score(13090003) -> 2000;
get_holy_eqm_base_score(13100003) -> 2200;
get_holy_eqm_base_score(13010004) -> 578;
get_holy_eqm_base_score(13020004) -> 694;
get_holy_eqm_base_score(13030004) -> 833;
get_holy_eqm_base_score(13040004) -> 1000;
get_holy_eqm_base_score(13050004) -> 1200;
get_holy_eqm_base_score(13060004) -> 1400;
get_holy_eqm_base_score(13070004) -> 1600;
get_holy_eqm_base_score(13080004) -> 1800;
get_holy_eqm_base_score(13090004) -> 2000;
get_holy_eqm_base_score(13100004) -> 2200;
get_holy_eqm_base_score(13010101) -> 578;
get_holy_eqm_base_score(13020101) -> 694;
get_holy_eqm_base_score(13030101) -> 833;
get_holy_eqm_base_score(13040101) -> 1000;
get_holy_eqm_base_score(13050101) -> 1200;
get_holy_eqm_base_score(13060101) -> 1400;
get_holy_eqm_base_score(13070101) -> 1600;
get_holy_eqm_base_score(13080101) -> 1800;
get_holy_eqm_base_score(13090101) -> 2000;
get_holy_eqm_base_score(13100101) -> 2200;
get_holy_eqm_base_score(13010102) -> 578;
get_holy_eqm_base_score(13020102) -> 694;
get_holy_eqm_base_score(13030102) -> 833;
get_holy_eqm_base_score(13040102) -> 1000;
get_holy_eqm_base_score(13050102) -> 1200;
get_holy_eqm_base_score(13060102) -> 1400;
get_holy_eqm_base_score(13070102) -> 1600;
get_holy_eqm_base_score(13080102) -> 1800;
get_holy_eqm_base_score(13090102) -> 2000;
get_holy_eqm_base_score(13100102) -> 2200;
get_holy_eqm_base_score(13010103) -> 578;
get_holy_eqm_base_score(13020103) -> 694;
get_holy_eqm_base_score(13030103) -> 833;
get_holy_eqm_base_score(13040103) -> 1000;
get_holy_eqm_base_score(13050103) -> 1200;
get_holy_eqm_base_score(13060103) -> 1400;
get_holy_eqm_base_score(13070103) -> 1600;
get_holy_eqm_base_score(13080103) -> 1800;
get_holy_eqm_base_score(13090103) -> 2000;
get_holy_eqm_base_score(13100103) -> 2200;
get_holy_eqm_base_score(13010104) -> 578;
get_holy_eqm_base_score(13020104) -> 694;
get_holy_eqm_base_score(13030104) -> 833;
get_holy_eqm_base_score(13040104) -> 1000;
get_holy_eqm_base_score(13050104) -> 1200;
get_holy_eqm_base_score(13060104) -> 1400;
get_holy_eqm_base_score(13070104) -> 1600;
get_holy_eqm_base_score(13080104) -> 1800;
get_holy_eqm_base_score(13090104) -> 2000;
get_holy_eqm_base_score(13100104) -> 2200;
get_holy_eqm_base_score(13010201) -> 578;
get_holy_eqm_base_score(13020201) -> 694;
get_holy_eqm_base_score(13030201) -> 833;
get_holy_eqm_base_score(13040201) -> 1000;
get_holy_eqm_base_score(13050201) -> 1200;
get_holy_eqm_base_score(13060201) -> 1400;
get_holy_eqm_base_score(13070201) -> 1600;
get_holy_eqm_base_score(13080201) -> 1800;
get_holy_eqm_base_score(13090201) -> 2000;
get_holy_eqm_base_score(13100201) -> 2200;
get_holy_eqm_base_score(13010202) -> 578;
get_holy_eqm_base_score(13020202) -> 694;
get_holy_eqm_base_score(13030202) -> 833;
get_holy_eqm_base_score(13040202) -> 1000;
get_holy_eqm_base_score(13050202) -> 1200;
get_holy_eqm_base_score(13060202) -> 1400;
get_holy_eqm_base_score(13070202) -> 1600;
get_holy_eqm_base_score(13080202) -> 1800;
get_holy_eqm_base_score(13090202) -> 2000;
get_holy_eqm_base_score(13100202) -> 2200;
get_holy_eqm_base_score(13010203) -> 578;
get_holy_eqm_base_score(13020203) -> 694;
get_holy_eqm_base_score(13030203) -> 833;
get_holy_eqm_base_score(13040203) -> 1000;
get_holy_eqm_base_score(13050203) -> 1200;
get_holy_eqm_base_score(13060203) -> 1400;
get_holy_eqm_base_score(13070203) -> 1600;
get_holy_eqm_base_score(13080203) -> 1800;
get_holy_eqm_base_score(13090203) -> 2000;
get_holy_eqm_base_score(13100203) -> 2200;
get_holy_eqm_base_score(13010204) -> 578;
get_holy_eqm_base_score(13020204) -> 694;
get_holy_eqm_base_score(13030204) -> 833;
get_holy_eqm_base_score(13040204) -> 1000;
get_holy_eqm_base_score(13050204) -> 1200;
get_holy_eqm_base_score(13060204) -> 1400;
get_holy_eqm_base_score(13070204) -> 1600;
get_holy_eqm_base_score(13080204) -> 1800;
get_holy_eqm_base_score(13090204) -> 2000;
get_holy_eqm_base_score(13100204) -> 2200;
get_holy_eqm_base_score(14010001) -> 578;
get_holy_eqm_base_score(14020001) -> 694;
get_holy_eqm_base_score(14030001) -> 833;
get_holy_eqm_base_score(14040001) -> 1000;
get_holy_eqm_base_score(14050001) -> 1200;
get_holy_eqm_base_score(14060001) -> 1400;
get_holy_eqm_base_score(14070001) -> 1600;
get_holy_eqm_base_score(14080001) -> 1800;
get_holy_eqm_base_score(14090001) -> 2000;
get_holy_eqm_base_score(14100001) -> 2200;
get_holy_eqm_base_score(14010002) -> 578;
get_holy_eqm_base_score(14020002) -> 694;
get_holy_eqm_base_score(14030002) -> 833;
get_holy_eqm_base_score(14040002) -> 1000;
get_holy_eqm_base_score(14050002) -> 1200;
get_holy_eqm_base_score(14060002) -> 1400;
get_holy_eqm_base_score(14070002) -> 1600;
get_holy_eqm_base_score(14080002) -> 1800;
get_holy_eqm_base_score(14090002) -> 2000;
get_holy_eqm_base_score(14100002) -> 2200;
get_holy_eqm_base_score(14010003) -> 578;
get_holy_eqm_base_score(14020003) -> 694;
get_holy_eqm_base_score(14030003) -> 833;
get_holy_eqm_base_score(14040003) -> 1000;
get_holy_eqm_base_score(14050003) -> 1200;
get_holy_eqm_base_score(14060003) -> 1400;
get_holy_eqm_base_score(14070003) -> 1600;
get_holy_eqm_base_score(14080003) -> 1800;
get_holy_eqm_base_score(14090003) -> 2000;
get_holy_eqm_base_score(14100003) -> 2200;
get_holy_eqm_base_score(14010004) -> 578;
get_holy_eqm_base_score(14020004) -> 694;
get_holy_eqm_base_score(14030004) -> 833;
get_holy_eqm_base_score(14040004) -> 1000;
get_holy_eqm_base_score(14050004) -> 1200;
get_holy_eqm_base_score(14060004) -> 1400;
get_holy_eqm_base_score(14070004) -> 1600;
get_holy_eqm_base_score(14080004) -> 1800;
get_holy_eqm_base_score(14090004) -> 2000;
get_holy_eqm_base_score(14100004) -> 2200;
get_holy_eqm_base_score(14010101) -> 578;
get_holy_eqm_base_score(14020101) -> 694;
get_holy_eqm_base_score(14030101) -> 833;
get_holy_eqm_base_score(14040101) -> 1000;
get_holy_eqm_base_score(14050101) -> 1200;
get_holy_eqm_base_score(14060101) -> 1400;
get_holy_eqm_base_score(14070101) -> 1600;
get_holy_eqm_base_score(14080101) -> 1800;
get_holy_eqm_base_score(14090101) -> 2000;
get_holy_eqm_base_score(14100101) -> 2200;
get_holy_eqm_base_score(14010102) -> 578;
get_holy_eqm_base_score(14020102) -> 694;
get_holy_eqm_base_score(14030102) -> 833;
get_holy_eqm_base_score(14040102) -> 1000;
get_holy_eqm_base_score(14050102) -> 1200;
get_holy_eqm_base_score(14060102) -> 1400;
get_holy_eqm_base_score(14070102) -> 1600;
get_holy_eqm_base_score(14080102) -> 1800;
get_holy_eqm_base_score(14090102) -> 2000;
get_holy_eqm_base_score(14100102) -> 2200;
get_holy_eqm_base_score(14010103) -> 578;
get_holy_eqm_base_score(14020103) -> 694;
get_holy_eqm_base_score(14030103) -> 833;
get_holy_eqm_base_score(14040103) -> 1000;
get_holy_eqm_base_score(14050103) -> 1200;
get_holy_eqm_base_score(14060103) -> 1400;
get_holy_eqm_base_score(14070103) -> 1600;
get_holy_eqm_base_score(14080103) -> 1800;
get_holy_eqm_base_score(14090103) -> 2000;
get_holy_eqm_base_score(14100103) -> 2200;
get_holy_eqm_base_score(14010104) -> 578;
get_holy_eqm_base_score(14020104) -> 694;
get_holy_eqm_base_score(14030104) -> 833;
get_holy_eqm_base_score(14040104) -> 1000;
get_holy_eqm_base_score(14050104) -> 1200;
get_holy_eqm_base_score(14060104) -> 1400;
get_holy_eqm_base_score(14070104) -> 1600;
get_holy_eqm_base_score(14080104) -> 1800;
get_holy_eqm_base_score(14090104) -> 2000;
get_holy_eqm_base_score(14100104) -> 2200;
get_holy_eqm_base_score(14010201) -> 578;
get_holy_eqm_base_score(14020201) -> 694;
get_holy_eqm_base_score(14030201) -> 833;
get_holy_eqm_base_score(14040201) -> 1000;
get_holy_eqm_base_score(14050201) -> 1200;
get_holy_eqm_base_score(14060201) -> 1400;
get_holy_eqm_base_score(14070201) -> 1600;
get_holy_eqm_base_score(14080201) -> 1800;
get_holy_eqm_base_score(14090201) -> 2000;
get_holy_eqm_base_score(14100201) -> 2200;
get_holy_eqm_base_score(14010202) -> 578;
get_holy_eqm_base_score(14020202) -> 694;
get_holy_eqm_base_score(14030202) -> 833;
get_holy_eqm_base_score(14040202) -> 1000;
get_holy_eqm_base_score(14050202) -> 1200;
get_holy_eqm_base_score(14060202) -> 1400;
get_holy_eqm_base_score(14070202) -> 1600;
get_holy_eqm_base_score(14080202) -> 1800;
get_holy_eqm_base_score(14090202) -> 2000;
get_holy_eqm_base_score(14100202) -> 2200;
get_holy_eqm_base_score(14010203) -> 578;
get_holy_eqm_base_score(14020203) -> 694;
get_holy_eqm_base_score(14030203) -> 833;
get_holy_eqm_base_score(14040203) -> 1000;
get_holy_eqm_base_score(14050203) -> 1200;
get_holy_eqm_base_score(14060203) -> 1400;
get_holy_eqm_base_score(14070203) -> 1600;
get_holy_eqm_base_score(14080203) -> 1800;
get_holy_eqm_base_score(14090203) -> 2000;
get_holy_eqm_base_score(14100203) -> 2200;
get_holy_eqm_base_score(14010204) -> 578;
get_holy_eqm_base_score(14020204) -> 694;
get_holy_eqm_base_score(14030204) -> 833;
get_holy_eqm_base_score(14040204) -> 1000;
get_holy_eqm_base_score(14050204) -> 1200;
get_holy_eqm_base_score(14060204) -> 1400;
get_holy_eqm_base_score(14070204) -> 1600;
get_holy_eqm_base_score(14080204) -> 1800;
get_holy_eqm_base_score(14090204) -> 2000;
get_holy_eqm_base_score(14100204) -> 2200;
get_holy_eqm_base_score(_)->0.