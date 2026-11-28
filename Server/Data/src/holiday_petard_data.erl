%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_petard_data.xml
%% 花火大会
%%----------------------------------------------------
-module(holiday_petard_data).
-export([
	get_const/1,
	score_award_list/0,
	get_score_award/1,
	meteor_award/0,
	firework_award/0,
	red_packet_award/0,
	self_add_list/0,
	bless_msg/0,
	meteor_must_not/1,
	firework_must_not/1,
	red_packet_must_not/1,
	score_pro_list/0
]).
-include("common.hrl").

get_const(petard_start_time) -> 19; %% ?T("花火大会开始时间")
get_const(petard_end_time) -> 23; %% ?T("花火大会结束时间")
get_const(meteor_bid) -> 80237; %% ?T("流星弹bid")
get_const(firework_bid) -> 80238; %% ?T("礼花炮Bid")
get_const(meteor_score) -> 1; %% ?T("使用流星弹所获得积分")
get_const(firework_score) -> 12; %% ?T("使用礼花炮所获得积分")
get_const(holiday_time) -> 0; %% ?T("10月1日-10月7日")
get_const(max_get_num) -> 10; %% ?T("红包最大可领人数")
get_const(effect_time) -> 24; %% ?T("红包有效时间（小时）")
get_const(max_day_get_num) -> 8; %% ?T("每日可领红包最大数")
get_const(max_day_send_num) -> 10; %% ?T("每日可发红包最大数")
get_const(broadcast_num) -> 40; %% ?T("传闻显示数量")
get_const(petard_score) -> 80236; %% ?T("花火积分")
get_const(firework_cd) -> 2; %% ?T("礼花炮燃放间隔CD（秒）")
get_const(holiday_rule) -> 1; %% ?T("1、活动期间可通过完成任务获取<div fontcolor=289b14>【流星弹】、【礼花炮】</div>来燃放烟花（【礼花炮】只能在每日<div fontcolor=289b14>19:00-23:00</div>时间段内燃放），燃放可获得道具奖励、花火积分、和增加全服花火热度进度；活动结束后剩余的烟花道具将被清空（通过邮件发放对应补偿）\n2、燃放【礼花炮】同时能向全服玩家发放<div fontcolor=289b14>1次</div>红包，开红包有机会领取大量钻石，手快有手慢无！每人每日最多可发放<div fontcolor=289b14>10次</div>红包（达上限后，可继续燃放礼花炮并获得奖励与积分），每人每日最多可领取<div fontcolor=289b14>8次</div>红包\n3、使用1个流星弹能获得<div fontcolor=289b14>1点</div>花火积分，使用1个礼花炮能获得<div fontcolor=289b14>12点</div>花火积分，花火积分可在活动商店兑换物品，活动结束后积分将清空，同时关闭商店，请及时兑换\n4、花火进度达到一定值能领取进度奖励，活动结束后进度奖励不会补发，请及时领取")
get_const(holiday_open_lev) -> 20; %% ?T("花火大会开启等级")
get_const(holiday_open_day) -> 8; %% ?T("花火大会开启天数要求")
get_const(firework_rule1) -> 1; %% ?T("获得积分与道具奖励")
get_const(firework_rule2) -> 1; %% ?T("获得积分与道具奖励并发放全服红包")
get_const(meteor_item_reward) -> {1,20000}; %% ?T("流星弹返还价值")
get_const(firework_item_reward) -> {3,200}; %% ?T("礼花炮返还价值")
get_const(base_max_score) -> 100000; %% ?T("基础热度")
get_const(_)->undefined.

score_award_list()->[{7, 1000}, {6, 860}, {5, 720}, {4, 580}, {3, 440}, {2, 300}, {1, 160}].

get_score_award(1) -> [{10403,3}];
get_score_award(2) -> [{37002,1}];
get_score_award(3) -> [{10408,3}];
get_score_award(4) -> [{14001,1}];
get_score_award(5) -> [{3,888}];
get_score_award(6) -> [{80238,1}];
get_score_award(7) -> [{29905,50}];
get_score_award(_)->[].

meteor_award()->[{8, [{10450,50},{80236,1}], 40, 0}, {7, [{3,28},{80236,1}], 180, 0}, {6, [{3,18},{80236,1}], 179, 0}, {5, [{22,10000},{80236,1}], 150, 0}, {4, [{1,18880},{80236,1}], 200, 0}, {3, [{1,22888},{80236,1}], 200, 0}, {2, [{10403,1},{80236,1}], 1, 10}, {1, [{37001,1},{80236,1}], 50, 0}].

firework_award()->[{8, [{3,188},{80236,12}], 50, 5}, {7, [{3,88},{80236,12}], 100, 0}, {6, [{3,66},{80236,12}], 150, 0}, {5, [{1,1000000},{80236,12}], 250, 0}, {4, [{1,500000},{80236,12}], 200, 0}, {3, [{10408,1},{80236,12}], 25, 3}, {2, [{10403,1},{80236,12}], 25, 3}, {1, [{37001,1},{80236,12}], 200, 0}].

red_packet_award()->[{7, [{3,88}], 20, 16}, {6, [{3,66}], 50, 8}, {5, [{3,48}], 60, 8}, {4, [{3,38}], 150, 4}, {3, [{3,28}], 290, 0}, {2, [{3,18}], 280, 0}, {1, [{3,12}], 150, 0}].

self_add_list()->[{7, 140, 900, 20}, {6, 140, 900, 24}, {5, 140, 900, 24}, {4, 140, 900, 24}, {3, 140, 900, 24}, {2, 140, 900, 24}, {1, 160, 900, 24}].

bless_msg()->[{10, 100, ?T("小小红包，以表心意")}, {9, 100, ?T("星空灿烂，花火闪耀")}, {8, 100, ?T("送给星空下最亮的崽")}, {7, 100, ?T("花火祭，我与你！")}, {6, 100, ?T("红包运气看颜值！")}, {5, 100, ?T("最美的礼物送给最美的你")}, {4, 100, ?T("致以最诚挚的祝福")}, {3, 100, ?T("愿你开心每一天")}, {2, 100, ?T("以神灵之力，予你红包之礼")}, {1, 100, ?T("大吉大利！")}].

meteor_must_not(1) -> 0;
meteor_must_not(2) -> 10;
meteor_must_not(3) -> 0;
meteor_must_not(4) -> 0;
meteor_must_not(5) -> 0;
meteor_must_not(6) -> 0;
meteor_must_not(7) -> 0;
meteor_must_not(8) -> 0;
meteor_must_not(_)->0.

firework_must_not(1) -> 0;
firework_must_not(2) -> 3;
firework_must_not(3) -> 3;
firework_must_not(4) -> 0;
firework_must_not(5) -> 0;
firework_must_not(6) -> 0;
firework_must_not(7) -> 0;
firework_must_not(8) -> 5;
firework_must_not(_)->0.

red_packet_must_not(1) -> 0;
red_packet_must_not(2) -> 0;
red_packet_must_not(3) -> 0;
red_packet_must_not(4) -> 4;
red_packet_must_not(5) -> 8;
red_packet_must_not(6) -> 8;
red_packet_must_not(7) -> 16;
red_packet_must_not(_)->0.

score_pro_list()->[{1, 1, 999999, 1000}].