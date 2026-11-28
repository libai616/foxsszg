%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_new_war_order_data.xml
%% 战令活动配置数据
%%----------------------------------------------------
-module(holiday_new_war_order_data).
-export([
	get_const/1,
	get_reward/1,
	get_quest/1,
	day_quest_list/1,
	week_quest_list/1,
	week_start_day/1,
	get_exp_item/1,
	get_period_day/1,
	get_icon/1,
	period_name/1,
	max_period/0,
	open_cond/1,
	get_lev/1,
	lev_reward_list/1,
	get_lev_reward/1,
	get_rmb_lev_reward/1,
	charge/1,
	get_card_award/1
]).
-include("common.hrl").
-include("new_war_order.hrl").
-include("gain.hrl").
-include("quest.hrl").

get_const(action_rule) -> 1; %% ?T("活动规则：\n1、英灵战令会在玩家创角满7天开启（第8天可见），活动周期持续30天，过期将重新循环\n2、活动周期内，获得的「勇士功勋」越多，可领取的奖励越丰厚，「勇士功勋」可以从完成每日任务、每周挑战的任务奖励中获得\n3、付费解锁英灵殿之剑进阶奖励，更有钻石和珍稀材料直接送\n4、活动周期重置后，累积等级、任务进度及经验将会清除，已激活未领取的奖励将会通过邮件发放，请及时完成任务，领取相应奖励，以免错过奖励哦！")
get_const(war_order_levmax) -> 40; %% val_not_exist
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

get_reward(50001) -> [{80265,20}];
get_reward(50002) -> [{80265,50}];
get_reward(50003) -> [{80265,50}];
get_reward(50004) -> [{80265,50}];
get_reward(50005) -> [{80265,50}];
get_reward(50006) -> [{80265,50}];
get_reward(50007) -> [{80265,50}];
get_reward(50008) -> [{80265,20}];
get_reward(50009) -> [{80265,50}];
get_reward(50010) -> [{80265,50}];
get_reward(50011) -> [{80265,50}];
get_reward(50012) -> [{80265,50}];
get_reward(50013) -> [{80265,50}];
get_reward(50014) -> [{80265,50}];
get_reward(50015) -> [{80265,20}];
get_reward(50016) -> [{80265,50}];
get_reward(50017) -> [{80265,50}];
get_reward(50018) -> [{80265,50}];
get_reward(50019) -> [{80265,50}];
get_reward(50020) -> [{80265,50}];
get_reward(50021) -> [{80265,50}];
get_reward(50022) -> [{80265,20}];
get_reward(50023) -> [{80265,50}];
get_reward(50024) -> [{80265,50}];
get_reward(50025) -> [{80265,50}];
get_reward(50026) -> [{80265,50}];
get_reward(50027) -> [{80265,50}];
get_reward(50028) -> [{80265,50}];
get_reward(50029) -> [{80265,20}];
get_reward(50030) -> [{80265,50}];
get_reward(50031) -> [{80265,50}];
get_reward(50032) -> [{80265,50}];
get_reward(50033) -> [{80265,50}];
get_reward(50034) -> [{80265,50}];
get_reward(50035) -> [{80265,50}];
get_reward(50036) -> [{80265,20}];
get_reward(50037) -> [{80265,50}];
get_reward(50038) -> [{80265,50}];
get_reward(50039) -> [{80265,50}];
get_reward(50040) -> [{80265,50}];
get_reward(50041) -> [{80265,50}];
get_reward(50042) -> [{80265,50}];
get_reward(50043) -> [{80265,20}];
get_reward(50044) -> [{80265,50}];
get_reward(50045) -> [{80265,50}];
get_reward(50046) -> [{80265,50}];
get_reward(50047) -> [{80265,50}];
get_reward(50048) -> [{80265,50}];
get_reward(50049) -> [{80265,50}];
get_reward(50050) -> [{80265,20}];
get_reward(50051) -> [{80265,50}];
get_reward(50052) -> [{80265,50}];
get_reward(50053) -> [{80265,50}];
get_reward(50054) -> [{80265,50}];
get_reward(50055) -> [{80265,50}];
get_reward(50056) -> [{80265,50}];
get_reward(50057) -> [{80265,20}];
get_reward(50058) -> [{80265,50}];
get_reward(50059) -> [{80265,50}];
get_reward(50060) -> [{80265,50}];
get_reward(50061) -> [{80265,50}];
get_reward(50062) -> [{80265,50}];
get_reward(50063) -> [{80265,50}];
get_reward(50064) -> [{80265,20}];
get_reward(50065) -> [{80265,50}];
get_reward(50066) -> [{80265,50}];
get_reward(50067) -> [{80265,50}];
get_reward(50068) -> [{80265,50}];
get_reward(50069) -> [{80265,50}];
get_reward(50070) -> [{80265,50}];
get_reward(50071) -> [{80265,20}];
get_reward(50072) -> [{80265,50}];
get_reward(50073) -> [{80265,50}];
get_reward(50074) -> [{80265,50}];
get_reward(50075) -> [{80265,50}];
get_reward(50076) -> [{80265,50}];
get_reward(50077) -> [{80265,50}];
get_reward(50078) -> [{80265,20}];
get_reward(50079) -> [{80265,50}];
get_reward(50080) -> [{80265,50}];
get_reward(50081) -> [{80265,50}];
get_reward(50082) -> [{80265,50}];
get_reward(50083) -> [{80265,50}];
get_reward(50084) -> [{80265,50}];
get_reward(50085) -> [{80265,20}];
get_reward(50086) -> [{80265,50}];
get_reward(50087) -> [{80265,50}];
get_reward(50088) -> [{80265,50}];
get_reward(50089) -> [{80265,50}];
get_reward(50090) -> [{80265,50}];
get_reward(50091) -> [{80265,50}];
get_reward(50092) -> [{80265,20}];
get_reward(50093) -> [{80265,50}];
get_reward(50094) -> [{80265,50}];
get_reward(50095) -> [{80265,50}];
get_reward(50096) -> [{80265,50}];
get_reward(50097) -> [{80265,50}];
get_reward(50098) -> [{80265,50}];
get_reward(50099) -> [{80265,20}];
get_reward(50100) -> [{80265,50}];
get_reward(50101) -> [{80265,50}];
get_reward(50102) -> [{80265,50}];
get_reward(50103) -> [{80265,50}];
get_reward(50104) -> [{80265,50}];
get_reward(50105) -> [{80265,50}];
get_reward(50106) -> [{80265,20}];
get_reward(50107) -> [{80265,50}];
get_reward(50108) -> [{80265,50}];
get_reward(50109) -> [{80265,50}];
get_reward(50110) -> [{80265,50}];
get_reward(50111) -> [{80265,50}];
get_reward(50112) -> [{80265,50}];
get_reward(50113) -> [{80265,20}];
get_reward(50114) -> [{80265,50}];
get_reward(50115) -> [{80265,50}];
get_reward(50116) -> [{80265,50}];
get_reward(50117) -> [{80265,50}];
get_reward(50118) -> [{80265,50}];
get_reward(50119) -> [{80265,50}];
get_reward(50120) -> [{80265,20}];
get_reward(50121) -> [{80265,50}];
get_reward(50122) -> [{80265,50}];
get_reward(50123) -> [{80265,50}];
get_reward(50124) -> [{80265,50}];
get_reward(50125) -> [{80265,50}];
get_reward(50126) -> [{80265,50}];
get_reward(50127) -> [{80265,20}];
get_reward(50128) -> [{80265,50}];
get_reward(50129) -> [{80265,50}];
get_reward(50130) -> [{80265,50}];
get_reward(50131) -> [{80265,50}];
get_reward(50132) -> [{80265,50}];
get_reward(50133) -> [{80265,50}];
get_reward(50134) -> [{80265,20}];
get_reward(50135) -> [{80265,50}];
get_reward(50136) -> [{80265,50}];
get_reward(50137) -> [{80265,50}];
get_reward(50138) -> [{80265,50}];
get_reward(50139) -> [{80265,50}];
get_reward(50140) -> [{80265,50}];
get_reward(50141) -> [{80265,20}];
get_reward(50142) -> [{80265,50}];
get_reward(50143) -> [{80265,50}];
get_reward(50144) -> [{80265,50}];
get_reward(50145) -> [{80265,50}];
get_reward(50146) -> [{80265,50}];
get_reward(50147) -> [{80265,50}];
get_reward(50148) -> [{80265,20}];
get_reward(50149) -> [{80265,50}];
get_reward(50150) -> [{80265,50}];
get_reward(50151) -> [{80265,50}];
get_reward(50152) -> [{80265,50}];
get_reward(50153) -> [{80265,50}];
get_reward(50154) -> [{80265,50}];
get_reward(50155) -> [{80265,20}];
get_reward(50156) -> [{80265,50}];
get_reward(50157) -> [{80265,50}];
get_reward(50158) -> [{80265,50}];
get_reward(50159) -> [{80265,50}];
get_reward(50160) -> [{80265,50}];
get_reward(50161) -> [{80265,50}];
get_reward(50162) -> [{80265,20}];
get_reward(50163) -> [{80265,50}];
get_reward(50164) -> [{80265,50}];
get_reward(50165) -> [{80265,50}];
get_reward(50166) -> [{80265,50}];
get_reward(50167) -> [{80265,50}];
get_reward(50168) -> [{80265,50}];
get_reward(50169) -> [{80265,20}];
get_reward(50170) -> [{80265,50}];
get_reward(50171) -> [{80265,50}];
get_reward(50172) -> [{80265,50}];
get_reward(50173) -> [{80265,50}];
get_reward(50174) -> [{80265,50}];
get_reward(50175) -> [{80265,50}];
get_reward(50176) -> [{80265,20}];
get_reward(50177) -> [{80265,50}];
get_reward(50178) -> [{80265,50}];
get_reward(50179) -> [{80265,50}];
get_reward(50180) -> [{80265,50}];
get_reward(50181) -> [{80265,50}];
get_reward(50182) -> [{80265,50}];
get_reward(50183) -> [{80265,20}];
get_reward(50184) -> [{80265,50}];
get_reward(50185) -> [{80265,50}];
get_reward(50186) -> [{80265,50}];
get_reward(50187) -> [{80265,50}];
get_reward(50188) -> [{80265,50}];
get_reward(50189) -> [{80265,50}];
get_reward(50190) -> [{80265,20}];
get_reward(50191) -> [{80265,50}];
get_reward(50192) -> [{80265,50}];
get_reward(50193) -> [{80265,50}];
get_reward(50194) -> [{80265,50}];
get_reward(50195) -> [{80265,50}];
get_reward(50196) -> [{80265,50}];
get_reward(50197) -> [{80265,20}];
get_reward(50198) -> [{80265,50}];
get_reward(50199) -> [{80265,50}];
get_reward(50200) -> [{80265,50}];
get_reward(50201) -> [{80265,50}];
get_reward(50202) -> [{80265,50}];
get_reward(50203) -> [{80265,50}];
get_reward(50204) -> [{80265,20}];
get_reward(50205) -> [{80265,50}];
get_reward(50206) -> [{80265,50}];
get_reward(50207) -> [{80265,50}];
get_reward(50208) -> [{80265,50}];
get_reward(50209) -> [{80265,50}];
get_reward(50210) -> [{80265,50}];
get_reward(50211) -> [{80265,20}];
get_reward(50212) -> [{80265,50}];
get_reward(50213) -> [{80265,50}];
get_reward(50214) -> [{80265,50}];
get_reward(50215) -> [{80265,50}];
get_reward(50216) -> [{80265,50}];
get_reward(50217) -> [{80265,50}];
get_reward(50218) -> [{80265,20}];
get_reward(50219) -> [{80265,50}];
get_reward(50220) -> [{80265,50}];
get_reward(50221) -> [{80265,50}];
get_reward(50222) -> [{80265,50}];
get_reward(50223) -> [{80265,50}];
get_reward(50224) -> [{80265,50}];
get_reward(50225) -> [{80265,20}];
get_reward(50226) -> [{80265,50}];
get_reward(50227) -> [{80265,50}];
get_reward(50228) -> [{80265,50}];
get_reward(50229) -> [{80265,50}];
get_reward(50230) -> [{80265,50}];
get_reward(50231) -> [{80265,50}];
get_reward(50232) -> [{80265,20}];
get_reward(50233) -> [{80265,50}];
get_reward(50234) -> [{80265,50}];
get_reward(50235) -> [{80265,50}];
get_reward(50236) -> [{80265,50}];
get_reward(50237) -> [{80265,50}];
get_reward(50238) -> [{80265,50}];
get_reward(50239) -> [{80265,20}];
get_reward(50240) -> [{80265,50}];
get_reward(50241) -> [{80265,50}];
get_reward(50242) -> [{80265,50}];
get_reward(50243) -> [{80265,50}];
get_reward(50244) -> [{80265,50}];
get_reward(50245) -> [{80265,50}];
get_reward(50246) -> [{80265,20}];
get_reward(50247) -> [{80265,50}];
get_reward(50248) -> [{80265,50}];
get_reward(50249) -> [{80265,50}];
get_reward(50250) -> [{80265,50}];
get_reward(50251) -> [{80265,50}];
get_reward(50252) -> [{80265,50}];
get_reward(50253) -> [{80265,20}];
get_reward(50254) -> [{80265,50}];
get_reward(50255) -> [{80265,50}];
get_reward(50256) -> [{80265,50}];
get_reward(50257) -> [{80265,50}];
get_reward(50258) -> [{80265,50}];
get_reward(50259) -> [{80265,50}];
get_reward(50260) -> [{80265,20}];
get_reward(50261) -> [{80265,50}];
get_reward(50262) -> [{80265,50}];
get_reward(50263) -> [{80265,50}];
get_reward(50264) -> [{80265,50}];
get_reward(50265) -> [{80265,50}];
get_reward(50266) -> [{80265,50}];
get_reward(50267) -> [{80265,20}];
get_reward(50268) -> [{80265,50}];
get_reward(50269) -> [{80265,50}];
get_reward(50270) -> [{80265,50}];
get_reward(50271) -> [{80265,50}];
get_reward(50272) -> [{80265,50}];
get_reward(50273) -> [{80265,50}];
get_reward(50274) -> [{80265,20}];
get_reward(50275) -> [{80265,50}];
get_reward(50276) -> [{80265,50}];
get_reward(50277) -> [{80265,50}];
get_reward(50278) -> [{80265,50}];
get_reward(50279) -> [{80265,50}];
get_reward(50280) -> [{80265,50}];
get_reward(50281) -> [{80265,20}];
get_reward(50282) -> [{80265,50}];
get_reward(50283) -> [{80265,50}];
get_reward(50284) -> [{80265,50}];
get_reward(50285) -> [{80265,50}];
get_reward(50286) -> [{80265,50}];
get_reward(50287) -> [{80265,50}];
get_reward(50288) -> [{80265,20}];
get_reward(50289) -> [{80265,50}];
get_reward(50290) -> [{80265,50}];
get_reward(50291) -> [{80265,50}];
get_reward(50292) -> [{80265,50}];
get_reward(50293) -> [{80265,50}];
get_reward(50294) -> [{80265,50}];
get_reward(50295) -> [{80265,20}];
get_reward(50296) -> [{80265,50}];
get_reward(50297) -> [{80265,50}];
get_reward(50298) -> [{80265,50}];
get_reward(50299) -> [{80265,50}];
get_reward(50300) -> [{80265,50}];
get_reward(50301) -> [{80265,50}];
get_reward(50302) -> [{80265,20}];
get_reward(50303) -> [{80265,50}];
get_reward(50304) -> [{80265,50}];
get_reward(50305) -> [{80265,50}];
get_reward(50306) -> [{80265,50}];
get_reward(50307) -> [{80265,50}];
get_reward(50308) -> [{80265,50}];
get_reward(50309) -> [{80265,20}];
get_reward(50310) -> [{80265,50}];
get_reward(50311) -> [{80265,50}];
get_reward(50312) -> [{80265,50}];
get_reward(50313) -> [{80265,50}];
get_reward(50314) -> [{80265,50}];
get_reward(50315) -> [{80265,50}];
get_reward(50316) -> [{80265,20}];
get_reward(50317) -> [{80265,50}];
get_reward(50318) -> [{80265,50}];
get_reward(50319) -> [{80265,50}];
get_reward(50320) -> [{80265,50}];
get_reward(50321) -> [{80265,50}];
get_reward(50322) -> [{80265,50}];
get_reward(50323) -> [{80265,20}];
get_reward(50324) -> [{80265,50}];
get_reward(50325) -> [{80265,50}];
get_reward(50326) -> [{80265,50}];
get_reward(50327) -> [{80265,50}];
get_reward(50328) -> [{80265,50}];
get_reward(50329) -> [{80265,50}];
get_reward(50330) -> [{80265,20}];
get_reward(50331) -> [{80265,50}];
get_reward(50332) -> [{80265,50}];
get_reward(50333) -> [{80265,50}];
get_reward(50334) -> [{80265,50}];
get_reward(50335) -> [{80265,50}];
get_reward(50336) -> [{80265,50}];
get_reward(50337) -> [{80265,20}];
get_reward(50338) -> [{80265,50}];
get_reward(50339) -> [{80265,50}];
get_reward(50340) -> [{80265,50}];
get_reward(50341) -> [{80265,50}];
get_reward(50342) -> [{80265,50}];
get_reward(50343) -> [{80265,50}];
get_reward(50344) -> [{80265,20}];
get_reward(50345) -> [{80265,50}];
get_reward(50346) -> [{80265,50}];
get_reward(50347) -> [{80265,50}];
get_reward(50348) -> [{80265,50}];
get_reward(50349) -> [{80265,50}];
get_reward(50350) -> [{80265,50}];
get_reward(50351) -> [{80265,20}];
get_reward(50352) -> [{80265,50}];
get_reward(50353) -> [{80265,50}];
get_reward(50354) -> [{80265,50}];
get_reward(50355) -> [{80265,50}];
get_reward(50356) -> [{80265,50}];
get_reward(50357) -> [{80265,50}];
get_reward(50358) -> [{80265,20}];
get_reward(50359) -> [{80265,50}];
get_reward(50360) -> [{80265,50}];
get_reward(50361) -> [{80265,50}];
get_reward(50362) -> [{80265,50}];
get_reward(50363) -> [{80265,50}];
get_reward(50364) -> [{80265,50}];
get_reward(50365) -> [{80265,20}];
get_reward(50366) -> [{80265,50}];
get_reward(50367) -> [{80265,50}];
get_reward(50368) -> [{80265,50}];
get_reward(50369) -> [{80265,50}];
get_reward(50370) -> [{80265,50}];
get_reward(50371) -> [{80265,50}];
get_reward(50372) -> [{80265,20}];
get_reward(50373) -> [{80265,50}];
get_reward(50374) -> [{80265,50}];
get_reward(50375) -> [{80265,50}];
get_reward(50376) -> [{80265,50}];
get_reward(50377) -> [{80265,50}];
get_reward(50378) -> [{80265,50}];
get_reward(50379) -> [{80265,20}];
get_reward(50380) -> [{80265,50}];
get_reward(50381) -> [{80265,50}];
get_reward(50382) -> [{80265,50}];
get_reward(50383) -> [{80265,50}];
get_reward(50384) -> [{80265,50}];
get_reward(50385) -> [{80265,50}];
get_reward(50386) -> [{80265,20}];
get_reward(50387) -> [{80265,50}];
get_reward(50388) -> [{80265,50}];
get_reward(50389) -> [{80265,50}];
get_reward(50390) -> [{80265,50}];
get_reward(50391) -> [{80265,50}];
get_reward(50392) -> [{80265,50}];
get_reward(50393) -> [{80265,20}];
get_reward(50394) -> [{80265,50}];
get_reward(50395) -> [{80265,50}];
get_reward(50396) -> [{80265,50}];
get_reward(50397) -> [{80265,50}];
get_reward(50398) -> [{80265,50}];
get_reward(50399) -> [{80265,50}];
get_reward(50400) -> [{80265,20}];
get_reward(50401) -> [{80265,50}];
get_reward(50402) -> [{80265,50}];
get_reward(50403) -> [{80265,50}];
get_reward(50404) -> [{80265,50}];
get_reward(50405) -> [{80265,50}];
get_reward(50406) -> [{80265,50}];
get_reward(50407) -> [{80265,20}];
get_reward(50408) -> [{80265,50}];
get_reward(50409) -> [{80265,50}];
get_reward(50410) -> [{80265,50}];
get_reward(50411) -> [{80265,50}];
get_reward(50412) -> [{80265,50}];
get_reward(50413) -> [{80265,50}];
get_reward(50414) -> [{80265,20}];
get_reward(50415) -> [{80265,50}];
get_reward(50416) -> [{80265,50}];
get_reward(50417) -> [{80265,50}];
get_reward(50418) -> [{80265,50}];
get_reward(50419) -> [{80265,50}];
get_reward(50420) -> [{80265,50}];
get_reward(50421) -> [{80265,20}];
get_reward(50422) -> [{80265,50}];
get_reward(50423) -> [{80265,50}];
get_reward(50424) -> [{80265,50}];
get_reward(50425) -> [{80265,50}];
get_reward(50426) -> [{80265,50}];
get_reward(50427) -> [{80265,50}];
get_reward(50428) -> [{80265,20}];
get_reward(50429) -> [{80265,50}];
get_reward(50430) -> [{80265,50}];
get_reward(50431) -> [{80265,50}];
get_reward(50432) -> [{80265,50}];
get_reward(50433) -> [{80265,50}];
get_reward(50434) -> [{80265,50}];
get_reward(50435) -> [{80265,20}];
get_reward(50436) -> [{80265,50}];
get_reward(50437) -> [{80265,50}];
get_reward(50438) -> [{80265,50}];
get_reward(50439) -> [{80265,50}];
get_reward(50440) -> [{80265,50}];
get_reward(50441) -> [{80265,50}];
get_reward(50442) -> [{80265,20}];
get_reward(50443) -> [{80265,50}];
get_reward(50444) -> [{80265,50}];
get_reward(50445) -> [{80265,50}];
get_reward(50446) -> [{80265,50}];
get_reward(50447) -> [{80265,50}];
get_reward(50448) -> [{80265,50}];
get_reward(50449) -> [{80265,20}];
get_reward(50450) -> [{80265,50}];
get_reward(50451) -> [{80265,50}];
get_reward(50452) -> [{80265,50}];
get_reward(50453) -> [{80265,50}];
get_reward(50454) -> [{80265,50}];
get_reward(50455) -> [{80265,50}];
get_reward(50456) -> [{80265,20}];
get_reward(50457) -> [{80265,50}];
get_reward(50458) -> [{80265,50}];
get_reward(50459) -> [{80265,50}];
get_reward(50460) -> [{80265,50}];
get_reward(50461) -> [{80265,50}];
get_reward(50462) -> [{80265,50}];
get_reward(50463) -> [{80265,20}];
get_reward(50464) -> [{80265,50}];
get_reward(50465) -> [{80265,50}];
get_reward(50466) -> [{80265,50}];
get_reward(50467) -> [{80265,50}];
get_reward(50468) -> [{80265,50}];
get_reward(50469) -> [{80265,50}];
get_reward(50470) -> [{80265,20}];
get_reward(50471) -> [{80265,50}];
get_reward(50472) -> [{80265,50}];
get_reward(50473) -> [{80265,50}];
get_reward(50474) -> [{80265,50}];
get_reward(50475) -> [{80265,50}];
get_reward(50476) -> [{80265,50}];
get_reward(50477) -> [{80265,20}];
get_reward(50478) -> [{80265,50}];
get_reward(50479) -> [{80265,50}];
get_reward(50480) -> [{80265,50}];
get_reward(50481) -> [{80265,50}];
get_reward(50482) -> [{80265,50}];
get_reward(50483) -> [{80265,50}];
get_reward(50484) -> [{80265,20}];
get_reward(50485) -> [{80265,50}];
get_reward(50486) -> [{80265,50}];
get_reward(50487) -> [{80265,50}];
get_reward(50488) -> [{80265,50}];
get_reward(50489) -> [{80265,50}];
get_reward(50490) -> [{80265,50}];
get_reward(50491) -> [{80265,20}];
get_reward(50492) -> [{80265,50}];
get_reward(50493) -> [{80265,50}];
get_reward(50494) -> [{80265,50}];
get_reward(50495) -> [{80265,50}];
get_reward(50496) -> [{80265,50}];
get_reward(50497) -> [{80265,50}];
get_reward(50498) -> [{80265,20}];
get_reward(50499) -> [{80265,50}];
get_reward(50500) -> [{80265,50}];
get_reward(50501) -> [{80265,50}];
get_reward(50502) -> [{80265,50}];
get_reward(50503) -> [{80265,50}];
get_reward(50504) -> [{80265,50}];
get_reward(50505) -> [{80265,20}];
get_reward(50506) -> [{80265,50}];
get_reward(50507) -> [{80265,50}];
get_reward(50508) -> [{80265,50}];
get_reward(50509) -> [{80265,50}];
get_reward(50510) -> [{80265,50}];
get_reward(50511) -> [{80265,50}];
get_reward(50512) -> [{80265,20}];
get_reward(50513) -> [{80265,50}];
get_reward(50514) -> [{80265,50}];
get_reward(50515) -> [{80265,50}];
get_reward(50516) -> [{80265,50}];
get_reward(50517) -> [{80265,50}];
get_reward(50518) -> [{80265,50}];
get_reward(50519) -> [{80265,20}];
get_reward(50520) -> [{80265,50}];
get_reward(50521) -> [{80265,50}];
get_reward(50522) -> [{80265,50}];
get_reward(50523) -> [{80265,50}];
get_reward(50524) -> [{80265,50}];
get_reward(50525) -> [{80265,50}];
get_reward(50526) -> [{80265,20}];
get_reward(50527) -> [{80265,50}];
get_reward(50528) -> [{80265,50}];
get_reward(50529) -> [{80265,50}];
get_reward(50530) -> [{80265,50}];
get_reward(50531) -> [{80265,50}];
get_reward(50532) -> [{80265,50}];
get_reward(50533) -> [{80265,20}];
get_reward(50534) -> [{80265,50}];
get_reward(50535) -> [{80265,50}];
get_reward(50536) -> [{80265,50}];
get_reward(50537) -> [{80265,50}];
get_reward(50538) -> [{80265,50}];
get_reward(50539) -> [{80265,50}];
get_reward(50540) -> [{80265,20}];
get_reward(50541) -> [{80265,50}];
get_reward(50542) -> [{80265,50}];
get_reward(50543) -> [{80265,50}];
get_reward(50544) -> [{80265,50}];
get_reward(50545) -> [{80265,50}];
get_reward(50546) -> [{80265,50}];
get_reward(50547) -> [{80265,20}];
get_reward(50548) -> [{80265,50}];
get_reward(50549) -> [{80265,50}];
get_reward(50550) -> [{80265,50}];
get_reward(50551) -> [{80265,50}];
get_reward(50552) -> [{80265,50}];
get_reward(50553) -> [{80265,50}];
get_reward(50554) -> [{80265,20}];
get_reward(50555) -> [{80265,50}];
get_reward(50556) -> [{80265,50}];
get_reward(50557) -> [{80265,50}];
get_reward(50558) -> [{80265,50}];
get_reward(50559) -> [{80265,50}];
get_reward(50560) -> [{80265,50}];
get_reward(50561) -> [{80265,20}];
get_reward(50562) -> [{80265,50}];
get_reward(50563) -> [{80265,50}];
get_reward(50564) -> [{80265,50}];
get_reward(50565) -> [{80265,50}];
get_reward(50566) -> [{80265,50}];
get_reward(50567) -> [{80265,50}];
get_reward(50568) -> [{80265,20}];
get_reward(50569) -> [{80265,50}];
get_reward(50570) -> [{80265,50}];
get_reward(50571) -> [{80265,50}];
get_reward(50572) -> [{80265,50}];
get_reward(50573) -> [{80265,50}];
get_reward(50574) -> [{80265,50}];
get_reward(50575) -> [{80265,20}];
get_reward(50576) -> [{80265,50}];
get_reward(50577) -> [{80265,50}];
get_reward(50578) -> [{80265,50}];
get_reward(50579) -> [{80265,50}];
get_reward(50580) -> [{80265,50}];
get_reward(50581) -> [{80265,50}];
get_reward(50582) -> [{80265,20}];
get_reward(50583) -> [{80265,50}];
get_reward(50584) -> [{80265,50}];
get_reward(50585) -> [{80265,50}];
get_reward(50586) -> [{80265,50}];
get_reward(50587) -> [{80265,50}];
get_reward(50588) -> [{80265,50}];
get_reward(50589) -> [{80265,20}];
get_reward(50590) -> [{80265,50}];
get_reward(50591) -> [{80265,50}];
get_reward(50592) -> [{80265,50}];
get_reward(50593) -> [{80265,50}];
get_reward(50594) -> [{80265,50}];
get_reward(50595) -> [{80265,50}];
get_reward(50596) -> [{80265,20}];
get_reward(50597) -> [{80265,50}];
get_reward(50598) -> [{80265,50}];
get_reward(50599) -> [{80265,50}];
get_reward(50600) -> [{80265,50}];
get_reward(50601) -> [{80265,50}];
get_reward(50602) -> [{80265,50}];
get_reward(50603) -> [{80265,20}];
get_reward(50604) -> [{80265,50}];
get_reward(50605) -> [{80265,50}];
get_reward(50606) -> [{80265,50}];
get_reward(50607) -> [{80265,50}];
get_reward(50608) -> [{80265,50}];
get_reward(50609) -> [{80265,50}];
get_reward(50610) -> [{80265,20}];
get_reward(50611) -> [{80265,50}];
get_reward(50612) -> [{80265,50}];
get_reward(50613) -> [{80265,50}];
get_reward(50614) -> [{80265,50}];
get_reward(50615) -> [{80265,50}];
get_reward(50616) -> [{80265,50}];
get_reward(50617) -> [{80265,20}];
get_reward(50618) -> [{80265,50}];
get_reward(50619) -> [{80265,50}];
get_reward(50620) -> [{80265,50}];
get_reward(50621) -> [{80265,50}];
get_reward(50622) -> [{80265,50}];
get_reward(50623) -> [{80265,50}];
get_reward(50624) -> [{80265,20}];
get_reward(50625) -> [{80265,50}];
get_reward(50626) -> [{80265,50}];
get_reward(50627) -> [{80265,50}];
get_reward(50628) -> [{80265,50}];
get_reward(50629) -> [{80265,50}];
get_reward(50630) -> [{80265,50}];
get_reward(5001) -> [{80265,200}];
get_reward(5002) -> [{80265,200}];
get_reward(5003) -> [{80265,200}];
get_reward(5004) -> [{80265,200}];
get_reward(5005) -> [{80265,200}];
get_reward(5006) -> [{80265,200}];
get_reward(5007) -> [{80265,200}];
get_reward(5008) -> [{80265,200}];
get_reward(5009) -> [{80265,200}];
get_reward(5010) -> [{80265,200}];
get_reward(5011) -> [{80265,200}];
get_reward(5012) -> [{80265,200}];
get_reward(5013) -> [{80265,200}];
get_reward(5014) -> [{80265,200}];
get_reward(5015) -> [{80265,200}];
get_reward(5016) -> [{80265,200}];
get_reward(5017) -> [{80265,200}];
get_reward(5018) -> [{80265,200}];
get_reward(5019) -> [{80265,200}];
get_reward(5020) -> [{80265,200}];
get_reward(5021) -> [{80265,200}];
get_reward(5022) -> [{80265,200}];
get_reward(5023) -> [{80265,200}];
get_reward(5024) -> [{80265,200}];
get_reward(5025) -> [{80265,200}];
get_reward(5026) -> [{80265,200}];
get_reward(5027) -> [{80265,200}];
get_reward(5028) -> [{80265,200}];
get_reward(5029) -> [{80265,200}];
get_reward(5030) -> [{80265,200}];
get_reward(5031) -> [{80265,200}];
get_reward(5032) -> [{80265,200}];
get_reward(5033) -> [{80265,200}];
get_reward(5034) -> [{80265,200}];
get_reward(5035) -> [{80265,200}];
get_reward(5036) -> [{80265,200}];
get_reward(5037) -> [{80265,200}];
get_reward(5038) -> [{80265,200}];
get_reward(5039) -> [{80265,200}];
get_reward(5040) -> [{80265,200}];
get_reward(5041) -> [{80265,200}];
get_reward(5042) -> [{80265,200}];
get_reward(5043) -> [{80265,200}];
get_reward(5044) -> [{80265,200}];
get_reward(5045) -> [{80265,200}];
get_reward(5046) -> [{80265,200}];
get_reward(5047) -> [{80265,200}];
get_reward(5048) -> [{80265,200}];
get_reward(5049) -> [{80265,200}];
get_reward(5050) -> [{80265,200}];
get_reward(5051) -> [{80265,200}];
get_reward(5052) -> [{80265,200}];
get_reward(5053) -> [{80265,200}];
get_reward(5054) -> [{80265,200}];
get_reward(5055) -> [{80265,200}];
get_reward(5056) -> [{80265,200}];
get_reward(5057) -> [{80265,200}];
get_reward(5058) -> [{80265,200}];
get_reward(5059) -> [{80265,200}];
get_reward(5060) -> [{80265,200}];
get_reward(5061) -> [{80265,200}];
get_reward(5062) -> [{80265,200}];
get_reward(5063) -> [{80265,200}];
get_reward(5064) -> [{80265,200}];
get_reward(5065) -> [{80265,200}];
get_reward(5066) -> [{80265,200}];
get_reward(5067) -> [{80265,200}];
get_reward(5068) -> [{80265,200}];
get_reward(5069) -> [{80265,200}];
get_reward(5070) -> [{80265,200}];
get_reward(5071) -> [{80265,200}];
get_reward(5072) -> [{80265,200}];
get_reward(5073) -> [{80265,200}];
get_reward(5074) -> [{80265,200}];
get_reward(5075) -> [{80265,200}];
get_reward(5076) -> [{80265,200}];
get_reward(5077) -> [{80265,200}];
get_reward(5078) -> [{80265,200}];
get_reward(5079) -> [{80265,200}];
get_reward(5080) -> [{80265,200}];
get_reward(5081) -> [{80265,200}];
get_reward(5082) -> [{80265,200}];
get_reward(5083) -> [{80265,200}];
get_reward(5084) -> [{80265,200}];
get_reward(5085) -> [{80265,200}];
get_reward(5086) -> [{80265,200}];
get_reward(5087) -> [{80265,200}];
get_reward(5088) -> [{80265,200}];
get_reward(5089) -> [{80265,200}];
get_reward(5090) -> [{80265,200}];
get_reward(5091) -> [{80265,200}];
get_reward(5092) -> [{80265,200}];
get_reward(5093) -> [{80265,200}];
get_reward(5094) -> [{80265,200}];
get_reward(5095) -> [{80265,200}];
get_reward(5096) -> [{80265,200}];
get_reward(5097) -> [{80265,200}];
get_reward(5098) -> [{80265,200}];
get_reward(5099) -> [{80265,200}];
get_reward(5100) -> [{80265,200}];
get_reward(5101) -> [{80265,200}];
get_reward(5102) -> [{80265,200}];
get_reward(5103) -> [{80265,200}];
get_reward(5104) -> [{80265,200}];
get_reward(5105) -> [{80265,200}];
get_reward(5106) -> [{80265,200}];
get_reward(5107) -> [{80265,200}];
get_reward(5108) -> [{80265,200}];
get_reward(5109) -> [{80265,200}];
get_reward(5110) -> [{80265,200}];
get_reward(5111) -> [{80265,200}];
get_reward(5112) -> [{80265,200}];
get_reward(5113) -> [{80265,200}];
get_reward(5114) -> [{80265,200}];
get_reward(5115) -> [{80265,200}];
get_reward(5116) -> [{80265,200}];
get_reward(5117) -> [{80265,200}];
get_reward(5118) -> [{80265,200}];
get_reward(5119) -> [{80265,200}];
get_reward(5120) -> [{80265,200}];
get_reward(5121) -> [{80265,200}];
get_reward(5122) -> [{80265,200}];
get_reward(5123) -> [{80265,200}];
get_reward(5124) -> [{80265,200}];
get_reward(5125) -> [{80265,200}];
get_reward(5126) -> [{80265,200}];
get_reward(5127) -> [{80265,200}];
get_reward(5128) -> [{80265,200}];
get_reward(5129) -> [{80265,200}];
get_reward(5130) -> [{80265,200}];
get_reward(5131) -> [{80265,200}];
get_reward(5132) -> [{80265,200}];
get_reward(5133) -> [{80265,200}];
get_reward(5134) -> [{80265,200}];
get_reward(5135) -> [{80265,200}];
get_reward(5136) -> [{80265,200}];
get_reward(5137) -> [{80265,200}];
get_reward(5138) -> [{80265,200}];
get_reward(5139) -> [{80265,200}];
get_reward(5140) -> [{80265,200}];
get_reward(5141) -> [{80265,200}];
get_reward(5142) -> [{80265,200}];
get_reward(5143) -> [{80265,200}];
get_reward(5144) -> [{80265,200}];
get_reward(5145) -> [{80265,200}];
get_reward(5146) -> [{80265,200}];
get_reward(5147) -> [{80265,200}];
get_reward(5148) -> [{80265,200}];
get_reward(5149) -> [{80265,200}];
get_reward(5150) -> [{80265,200}];
get_reward(5151) -> [{80265,200}];
get_reward(5152) -> [{80265,200}];
get_reward(5153) -> [{80265,200}];
get_reward(5154) -> [{80265,200}];
get_reward(5155) -> [{80265,200}];
get_reward(5156) -> [{80265,200}];
get_reward(_Info)-> ?ERR("get_reward_data_not_exist===>~w", [_Info]), undefined.

get_quest(50001) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50001
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50002) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50002
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50003) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50003
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50004) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50004
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50005) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50005
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50006) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50006
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50007) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50007
		,quest_type = 7
		,day = 1
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50008) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50008
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50009) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50009
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50010) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50010
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50011) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50011
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50012) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50012
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50013) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50013
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50014) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50014
		,quest_type = 7
		,day = 2
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50015) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50015
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50016) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50016
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50017) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50017
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50018) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50018
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50019) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50019
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50020) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50020
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50021) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50021
		,quest_type = 7
		,day = 3
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50022) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50022
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50023) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50023
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50024) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50024
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50025) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50025
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50026) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50026
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50027) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50027
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50028) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50028
		,quest_type = 7
		,day = 4
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50029) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50029
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50030) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50030
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50031) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50031
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50032) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50032
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50033) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50033
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50034) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50034
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50035) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50035
		,quest_type = 7
		,day = 5
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50036) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50036
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50037) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50037
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50038) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50038
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50039) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50039
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50040) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50040
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50041) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50041
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50042) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50042
		,quest_type = 7
		,day = 6
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50043) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50043
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50044) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50044
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50045) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50045
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50046) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50046
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50047) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50047
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_replay_hall_like, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50048) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50048
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50049) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50049
		,quest_type = 7
		,day = 7
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50050) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50050
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50051) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50051
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50052) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50052
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50053) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50053
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50054) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50054
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50055) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50055
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50056) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50056
		,quest_type = 7
		,day = 8
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50057) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50057
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50058) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50058
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50059) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50059
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50060) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50060
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50061) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50061
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50062) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50062
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50063) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50063
		,quest_type = 7
		,day = 9
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50064) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50064
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50065) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50065
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50066) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50066
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50067) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50067
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50068) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50068
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50069) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50069
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50070) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50070
		,quest_type = 7
		,day = 10
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50071) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50071
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50072) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50072
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50073) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50073
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50074) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50074
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50075) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50075
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50076) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50076
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50077) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50077
		,quest_type = 7
		,day = 11
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50078) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50078
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50079) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50079
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50080) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50080
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50081) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50081
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50082) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50082
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50083) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50083
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50084) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50084
		,quest_type = 7
		,day = 12
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50085) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50085
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50086) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50086
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50087) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50087
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50088) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50088
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50089) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50089
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50090) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50090
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50091) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50091
		,quest_type = 7
		,day = 13
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50092) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50092
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50093) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50093
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50094) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50094
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50095) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50095
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50096) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50096
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50097) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50097
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50098) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50098
		,quest_type = 7
		,day = 14
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50099) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50099
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50100) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50100
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50101) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50101
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50102) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50102
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50103) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50103
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50104) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50104
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50105) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50105
		,quest_type = 7
		,day = 15
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50106) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50106
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50107) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50107
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50108) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50108
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50109) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50109
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50110) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50110
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50111) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50111
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50112) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50112
		,quest_type = 7
		,day = 16
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50113) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50113
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50114) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50114
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50115) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50115
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50116) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50116
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50117) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50117
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50118) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50118
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50119) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50119
		,quest_type = 7
		,day = 17
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50120) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50120
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50121) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50121
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50122) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50122
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50123) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50123
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50124) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50124
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50125) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50125
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50126) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50126
		,quest_type = 7
		,day = 18
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50127) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50127
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50128) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50128
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50129) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50129
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50130) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50130
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50131) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50131
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50132) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50132
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50133) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50133
		,quest_type = 7
		,day = 19
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50134) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50134
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50135) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50135
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50136) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50136
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50137) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50137
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50138) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50138
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50139) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50139
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50140) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50140
		,quest_type = 7
		,day = 20
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50141) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50141
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50142) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50142
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50143) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50143
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50144) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50144
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50145) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50145
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50146) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50146
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50147) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50147
		,quest_type = 7
		,day = 21
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50148) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50148
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50149) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50149
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50150) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50150
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50151) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50151
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50152) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50152
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50153) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50153
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50154) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50154
		,quest_type = 7
		,day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50155) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50155
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50156) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50156
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50157) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50157
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50158) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50158
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50159) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50159
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50160) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50160
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50161) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50161
		,quest_type = 7
		,day = 23
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50162) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50162
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50163) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50163
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50164) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50164
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50165) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50165
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50166) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50166
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50167) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50167
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50168) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50168
		,quest_type = 7
		,day = 24
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50169) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50169
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50170) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50170
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50171) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50171
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50172) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50172
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50173) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50173
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50174) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50174
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50175) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50175
		,quest_type = 7
		,day = 25
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50176) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50176
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50177) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50177
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50178) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50178
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50179) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50179
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50180) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50180
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50181) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50181
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50182) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50182
		,quest_type = 7
		,day = 26
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50183) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50183
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50184) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50184
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50185) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50185
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50186) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50186
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50187) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50187
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50188) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50188
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50189) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50189
		,quest_type = 7
		,day = 27
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50190) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50190
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50191) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50191
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50192) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50192
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50193) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50193
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50194) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50194
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50195) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50195
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50196) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50196
		,quest_type = 7
		,day = 28
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50197) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50197
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50198) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50198
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50199) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50199
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50200) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50200
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50201) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50201
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50202) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50202
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50203) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50203
		,quest_type = 7
		,day = 29
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50204) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50204
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50205) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50205
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50206) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50206
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50207) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50207
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50208) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50208
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50209) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50209
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50210) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 50210
		,quest_type = 7
		,day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50211) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50211
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50212) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50212
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50213) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50213
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50214) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50214
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50215) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50215
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50216) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50216
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50217) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50217
		,quest_type = 7
		,day = 1
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50218) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50218
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50219) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50219
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50220) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50220
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50221) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50221
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50222) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50222
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50223) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50223
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50224) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50224
		,quest_type = 7
		,day = 2
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50225) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50225
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50226) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50226
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50227) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50227
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50228) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50228
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50229) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50229
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50230) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50230
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50231) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50231
		,quest_type = 7
		,day = 3
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50232) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50232
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50233) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50233
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50234) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50234
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50235) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50235
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50236) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50236
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50237) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50237
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50238) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50238
		,quest_type = 7
		,day = 4
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50239) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50239
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50240) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50240
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50241) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50241
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50242) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50242
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50243) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50243
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50244) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50244
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50245) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50245
		,quest_type = 7
		,day = 5
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50246) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50246
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50247) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50247
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50248) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50248
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50249) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50249
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50250) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50250
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50251) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50251
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50252) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50252
		,quest_type = 7
		,day = 6
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50253) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50253
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50254) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50254
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50255) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50255
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50256) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50256
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50257) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50257
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_replay_hall_like, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50258) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50258
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50259) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50259
		,quest_type = 7
		,day = 7
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50260) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50260
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50261) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50261
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50262) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50262
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50263) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50263
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50264) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50264
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50265) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50265
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50266) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50266
		,quest_type = 7
		,day = 8
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50267) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50267
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50268) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50268
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50269) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50269
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50270) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50270
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50271) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50271
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50272) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50272
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50273) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50273
		,quest_type = 7
		,day = 9
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50274) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50274
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50275) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50275
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50276) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50276
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50277) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50277
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50278) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50278
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50279) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50279
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50280) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50280
		,quest_type = 7
		,day = 10
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50281) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50281
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50282) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50282
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50283) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50283
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50284) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50284
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50285) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50285
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50286) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50286
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50287) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50287
		,quest_type = 7
		,day = 11
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50288) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50288
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50289) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50289
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50290) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50290
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50291) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50291
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50292) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50292
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50293) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50293
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50294) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50294
		,quest_type = 7
		,day = 12
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50295) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50295
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50296) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50296
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50297) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50297
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50298) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50298
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50299) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50299
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50300) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50300
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50301) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50301
		,quest_type = 7
		,day = 13
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50302) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50302
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50303) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50303
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50304) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50304
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50305) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50305
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50306) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50306
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50307) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50307
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50308) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50308
		,quest_type = 7
		,day = 14
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50309) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50309
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50310) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50310
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50311) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50311
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50312) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50312
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50313) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50313
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50314) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50314
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50315) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50315
		,quest_type = 7
		,day = 15
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50316) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50316
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50317) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50317
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50318) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50318
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50319) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50319
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50320) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50320
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50321) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50321
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50322) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50322
		,quest_type = 7
		,day = 16
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50323) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50323
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50324) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50324
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50325) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50325
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50326) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50326
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50327) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50327
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50328) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50328
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50329) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50329
		,quest_type = 7
		,day = 17
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50330) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50330
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50331) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50331
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50332) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50332
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50333) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50333
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50334) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50334
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50335) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50335
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50336) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50336
		,quest_type = 7
		,day = 18
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50337) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50337
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50338) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50338
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50339) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50339
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50340) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50340
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50341) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50341
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50342) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50342
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50343) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50343
		,quest_type = 7
		,day = 19
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50344) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50344
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50345) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50345
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50346) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50346
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50347) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50347
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50348) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50348
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50349) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50349
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50350) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50350
		,quest_type = 7
		,day = 20
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50351) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50351
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50352) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50352
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50353) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50353
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50354) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50354
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50355) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50355
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50356) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50356
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50357) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50357
		,quest_type = 7
		,day = 21
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50358) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50358
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50359) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50359
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50360) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50360
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50361) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50361
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50362) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50362
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50363) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50363
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50364) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50364
		,quest_type = 7
		,day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50365) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50365
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50366) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50366
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50367) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50367
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50368) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50368
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50369) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50369
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50370) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50370
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50371) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50371
		,quest_type = 7
		,day = 23
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50372) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50372
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50373) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50373
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50374) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50374
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50375) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50375
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50376) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50376
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50377) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50377
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50378) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50378
		,quest_type = 7
		,day = 24
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50379) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50379
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50380) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50380
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50381) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50381
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50382) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50382
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50383) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50383
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50384) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50384
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50385) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50385
		,quest_type = 7
		,day = 25
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50386) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50386
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50387) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50387
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50388) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50388
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50389) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50389
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50390) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50390
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50391) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50391
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50392) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50392
		,quest_type = 7
		,day = 26
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50393) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50393
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50394) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50394
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50395) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50395
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50396) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50396
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50397) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50397
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50398) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50398
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50399) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50399
		,quest_type = 7
		,day = 27
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50400) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50400
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50401) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50401
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50402) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50402
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50403) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50403
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50404) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50404
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50405) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50405
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50406) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50406
		,quest_type = 7
		,day = 28
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50407) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50407
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50408) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50408
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50409) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50409
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50410) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50410
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50411) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50411
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50412) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50412
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50413) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50413
		,quest_type = 7
		,day = 29
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50414) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50414
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50415) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50415
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50416) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50416
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50417) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50417
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50418) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50418
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50419) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50419
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50420) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 50420
		,quest_type = 7
		,day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50421) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50421
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50422) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50422
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50423) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50423
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50424) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50424
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50425) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50425
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50426) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50426
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50427) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50427
		,quest_type = 7
		,day = 1
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50428) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50428
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50429) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50429
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50430) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50430
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50431) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50431
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50432) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50432
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50433) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50433
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50434) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50434
		,quest_type = 7
		,day = 2
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50435) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50435
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50436) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50436
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50437) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50437
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50438) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50438
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50439) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50439
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50440) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50440
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50441) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50441
		,quest_type = 7
		,day = 3
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50442) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50442
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50443) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50443
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50444) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50444
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50445) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50445
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50446) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50446
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50447) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50447
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50448) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50448
		,quest_type = 7
		,day = 4
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50449) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50449
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50450) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50450
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50451) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50451
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50452) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50452
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50453) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50453
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50454) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50454
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50455) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50455
		,quest_type = 7
		,day = 5
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50456) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50456
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50457) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50457
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50458) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50458
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50459) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50459
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50460) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50460
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50461) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50461
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50462) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50462
		,quest_type = 7
		,day = 6
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50463) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50463
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50464) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50464
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50465) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50465
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50466) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50466
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50467) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50467
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_replay_hall_like, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50468) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50468
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50469) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50469
		,quest_type = 7
		,day = 7
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50470) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50470
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50471) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50471
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50472) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50472
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50473) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50473
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50474) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50474
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50475) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50475
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50476) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50476
		,quest_type = 7
		,day = 8
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50477) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50477
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50478) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50478
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50479) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50479
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50480) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50480
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50481) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50481
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50482) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50482
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50483) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50483
		,quest_type = 7
		,day = 9
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50484) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50484
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50485) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50485
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50486) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50486
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50487) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50487
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50488) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50488
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50489) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50489
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50490) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50490
		,quest_type = 7
		,day = 10
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50491) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50491
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50492) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50492
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50493) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50493
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50494) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50494
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50495) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50495
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50496) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50496
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50497) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50497
		,quest_type = 7
		,day = 11
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50498) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50498
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50499) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50499
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50500) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50500
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50501) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50501
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50502) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50502
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50503) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50503
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50504) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50504
		,quest_type = 7
		,day = 12
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50505) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50505
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50506) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50506
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50507) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50507
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50508) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50508
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50509) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50509
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50510) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50510
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50511) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50511
		,quest_type = 7
		,day = 13
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50512) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50512
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50513) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50513
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50514) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50514
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50515) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50515
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50516) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50516
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50517) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50517
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50518) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50518
		,quest_type = 7
		,day = 14
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50519) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50519
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50520) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50520
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50521) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50521
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50522) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50522
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50523) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50523
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50524) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50524
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50525) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50525
		,quest_type = 7
		,day = 15
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50526) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50526
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50527) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50527
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50528) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50528
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50529) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50529
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50530) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50530
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50531) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50531
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50532) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50532
		,quest_type = 7
		,day = 16
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50533) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50533
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50534) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50534
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50535) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50535
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50536) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50536
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50537) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50537
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50538) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50538
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50539) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50539
		,quest_type = 7
		,day = 17
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50540) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50540
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50541) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50541
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50542) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50542
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50543) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50543
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50544) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50544
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50545) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50545
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50546) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50546
		,quest_type = 7
		,day = 18
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50547) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50547
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50548) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50548
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50549) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50549
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50550) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50550
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50551) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50551
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50552) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50552
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50553) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50553
		,quest_type = 7
		,day = 19
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50554) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50554
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50555) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50555
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50556) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50556
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50557) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50557
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50558) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50558
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50559) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50559
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50560) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50560
		,quest_type = 7
		,day = 20
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50561) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50561
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50562) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50562
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50563) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50563
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50564) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50564
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50565) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50565
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50566) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50566
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50567) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50567
		,quest_type = 7
		,day = 21
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50568) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50568
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50569) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50569
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50570) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50570
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50571) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50571
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50572) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50572
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50573) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50573
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50574) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50574
		,quest_type = 7
		,day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50575) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50575
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50576) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50576
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50577) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50577
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50578) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50578
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50579) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50579
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50580) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50580
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50581) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50581
		,quest_type = 7
		,day = 23
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50582) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50582
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50583) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50583
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50584) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50584
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50585) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50585
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50586) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50586
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50587) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50587
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50588) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50588
		,quest_type = 7
		,day = 24
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50589) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50589
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50590) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50590
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50591) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50591
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50592) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50592
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50593) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50593
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50594) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50594
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50595) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50595
		,quest_type = 7
		,day = 25
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50596) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50596
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50597) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50597
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50598) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50598
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50599) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50599
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50600) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50600
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50601) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50601
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50602) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50602
		,quest_type = 7
		,day = 26
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50603) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50603
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50604) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50604
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50605) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50605
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50606) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50606
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50607) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50607
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50608) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50608
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50609) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50609
		,quest_type = 7
		,day = 27
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50610) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50610
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50611) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50611
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50612) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50612
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50613) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50613
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50614) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50614
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50615) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50615
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50616) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50616
		,quest_type = 7
		,day = 28
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(50617) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50617
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50618) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50618
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
		,award = [{80265,50}]
	};
get_quest(50619) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50619
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
		,award = [{80265,50}]
	};
get_quest(50620) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50620
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50621) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50621
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50622) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50622
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50623) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50623
		,quest_type = 7
		,day = 29
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
		,award = [{80265,50}]
	};
get_quest(50624) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50624
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
		,award = [{80265,20}]
	};
get_quest(50625) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50625
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50626) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50626
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
		,award = [{80265,50}]
	};
get_quest(50627) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50627
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
		,award = [{80265,50}]
	};
get_quest(50628) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50628
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
		,award = [{80265,50}]
	};
get_quest(50629) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50629
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
		,award = [{80265,50}]
	};
get_quest(50630) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 50630
		,quest_type = 7
		,day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
		,award = [{80265,50}]
	};
get_quest(5001) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5001
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5002) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5002
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
		,award = [{80265,200}]
	};
get_quest(5003) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5003
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5004) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5004
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
		,award = [{80265,200}]
	};
get_quest(5005) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5005
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5006) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5006
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5007) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5007
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5008) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5008
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5009) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5009
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5010) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5010
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5011) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5011
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5012) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5012
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5013) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5013
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5014) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5014
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
		,award = [{80265,200}]
	};
get_quest(5015) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5015
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 7, param = [{bind_star,5}]}]
		,award = [{80265,200}]
	};
get_quest(5016) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5016
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
		,award = [{80265,200}]
	};
get_quest(5017) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5017
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5018) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5018
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5019) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5019
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5020) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5020
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5021) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5021
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5022) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5022
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5023) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5023
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5024) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5024
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5025) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5025
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5026) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5026
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5027) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5027
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5028) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5028
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
		,award = [{80265,200}]
	};
get_quest(5029) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5029
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5030) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5030
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
		,award = [{80265,200}]
	};
get_quest(5031) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5031
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5032) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5032
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5033) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5033
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5034) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5034
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5035) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5035
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5036) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5036
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5037) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5037
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5038) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5038
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5039) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5039
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5040) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5040
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
		,award = [{80265,200}]
	};
get_quest(5041) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5041
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 2, param = [{bind_star,6}]}]
		,award = [{80265,200}]
	};
get_quest(5042) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5042
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
		,award = [{80265,200}]
	};
get_quest(5043) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5043
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5044) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5044
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5045) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5045
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5046) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5046
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5047) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5047
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5048) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5048
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5049) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5049
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5050) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5050
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5051) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5051
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5052) -> 
	#new_war_order_data{
		period = 1
		,goal_id = 5052
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5053) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5053
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5054) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5054
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
		,award = [{80265,200}]
	};
get_quest(5055) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5055
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5056) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5056
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
		,award = [{80265,200}]
	};
get_quest(5057) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5057
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5058) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5058
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5059) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5059
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5060) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5060
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5061) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5061
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5062) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5062
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5063) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5063
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5064) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5064
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5065) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5065
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5066) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5066
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
		,award = [{80265,200}]
	};
get_quest(5067) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5067
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 7, param = [{bind_star,5}]}]
		,award = [{80265,200}]
	};
get_quest(5068) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5068
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
		,award = [{80265,200}]
	};
get_quest(5069) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5069
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5070) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5070
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5071) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5071
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5072) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5072
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5073) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5073
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5074) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5074
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5075) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5075
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5076) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5076
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5077) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5077
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5078) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5078
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5079) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5079
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5080) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5080
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
		,award = [{80265,200}]
	};
get_quest(5081) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5081
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5082) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5082
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
		,award = [{80265,200}]
	};
get_quest(5083) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5083
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5084) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5084
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5085) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5085
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5086) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5086
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5087) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5087
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5088) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5088
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5089) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5089
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5090) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5090
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5091) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5091
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5092) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5092
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
		,award = [{80265,200}]
	};
get_quest(5093) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5093
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 2, param = [{bind_star,6}]}]
		,award = [{80265,200}]
	};
get_quest(5094) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5094
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
		,award = [{80265,200}]
	};
get_quest(5095) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5095
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5096) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5096
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5097) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5097
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5098) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5098
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5099) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5099
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5100) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5100
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5101) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5101
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5102) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5102
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5103) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5103
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5104) -> 
	#new_war_order_data{
		period = 2
		,goal_id = 5104
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5105) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5105
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5106) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5106
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
		,award = [{80265,200}]
	};
get_quest(5107) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5107
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5108) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5108
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
		,award = [{80265,200}]
	};
get_quest(5109) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5109
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5110) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5110
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5111) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5111
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5112) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5112
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5113) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5113
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5114) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5114
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5115) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5115
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5116) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5116
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5117) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5117
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5118) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5118
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
		,award = [{80265,200}]
	};
get_quest(5119) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5119
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 7, param = [{bind_star,5}]}]
		,award = [{80265,200}]
	};
get_quest(5120) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5120
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
		,award = [{80265,200}]
	};
get_quest(5121) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5121
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5122) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5122
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5123) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5123
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5124) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5124
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5125) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5125
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5126) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5126
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5127) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5127
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5128) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5128
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5129) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5129
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5130) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5130
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5131) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5131
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5132) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5132
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
		,award = [{80265,200}]
	};
get_quest(5133) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5133
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5134) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5134
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
		,award = [{80265,200}]
	};
get_quest(5135) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5135
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5136) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5136
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5137) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5137
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5138) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5138
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5139) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5139
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5140) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5140
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5141) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5141
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5142) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5142
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5143) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5143
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5144) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5144
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
		,award = [{80265,200}]
	};
get_quest(5145) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5145
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 2, param = [{bind_star,6}]}]
		,award = [{80265,200}]
	};
get_quest(5146) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5146
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
		,award = [{80265,200}]
	};
get_quest(5147) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5147
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5148) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5148
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(5149) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5149
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5150) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5150
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
		,award = [{80265,200}]
	};
get_quest(5151) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5151
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
		,award = [{80265,200}]
	};
get_quest(5152) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5152
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
		,award = [{80265,200}]
	};
get_quest(5153) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5153
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5154) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5154
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
		,award = [{80265,200}]
	};
get_quest(5155) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5155
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
		,award = [{80265,200}]
	};
get_quest(5156) -> 
	#new_war_order_data{
		period = 3
		,goal_id = 5156
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
		,award = [{80265,200}]
	};
get_quest(_)->undefined.

day_quest_list({3, 30}) ->   [	#new_war_order_data{
		goal_id = 50624
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50625
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50626
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50627
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50628
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50629
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50630
		,quest_type = 7
		,day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 29}) ->   [	#new_war_order_data{
		goal_id = 50617
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50618
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50619
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50620
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50621
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50622
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50623
		,quest_type = 7
		,day = 29
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 28}) ->   [	#new_war_order_data{
		goal_id = 50610
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50611
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50612
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50613
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50614
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50615
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50616
		,quest_type = 7
		,day = 28
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 27}) ->   [	#new_war_order_data{
		goal_id = 50603
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50604
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50605
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50606
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50607
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50608
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50609
		,quest_type = 7
		,day = 27
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 26}) ->   [	#new_war_order_data{
		goal_id = 50596
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50597
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50598
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50599
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50600
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50601
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50602
		,quest_type = 7
		,day = 26
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 25}) ->   [	#new_war_order_data{
		goal_id = 50589
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50590
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50591
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50592
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50593
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50594
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50595
		,quest_type = 7
		,day = 25
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 24}) ->   [	#new_war_order_data{
		goal_id = 50582
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50583
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50584
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50585
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50586
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50587
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50588
		,quest_type = 7
		,day = 24
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 23}) ->   [	#new_war_order_data{
		goal_id = 50575
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50576
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50577
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50578
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50579
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50580
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50581
		,quest_type = 7
		,day = 23
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 22}) ->   [	#new_war_order_data{
		goal_id = 50568
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50569
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50570
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50571
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50572
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50573
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50574
		,quest_type = 7
		,day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 21}) ->   [	#new_war_order_data{
		goal_id = 50561
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50562
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50563
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50564
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50565
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50566
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50567
		,quest_type = 7
		,day = 21
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 20}) ->   [	#new_war_order_data{
		goal_id = 50554
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50555
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50556
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50557
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50558
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50559
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50560
		,quest_type = 7
		,day = 20
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 19}) ->   [	#new_war_order_data{
		goal_id = 50547
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50548
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50549
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50550
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50551
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50552
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50553
		,quest_type = 7
		,day = 19
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 18}) ->   [	#new_war_order_data{
		goal_id = 50540
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50541
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50542
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50543
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50544
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50545
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50546
		,quest_type = 7
		,day = 18
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 17}) ->   [	#new_war_order_data{
		goal_id = 50533
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50534
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50535
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50536
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50537
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50538
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50539
		,quest_type = 7
		,day = 17
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 16}) ->   [	#new_war_order_data{
		goal_id = 50526
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50527
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50528
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50529
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50530
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50531
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50532
		,quest_type = 7
		,day = 16
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 15}) ->   [	#new_war_order_data{
		goal_id = 50519
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50520
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50521
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50522
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50523
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50524
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50525
		,quest_type = 7
		,day = 15
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 14}) ->   [	#new_war_order_data{
		goal_id = 50512
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50513
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50514
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50515
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50516
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50517
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50518
		,quest_type = 7
		,day = 14
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 13}) ->   [	#new_war_order_data{
		goal_id = 50505
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50506
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50507
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50508
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50509
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50510
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50511
		,quest_type = 7
		,day = 13
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 12}) ->   [	#new_war_order_data{
		goal_id = 50498
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50499
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50500
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50501
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50502
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50503
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50504
		,quest_type = 7
		,day = 12
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 11}) ->   [	#new_war_order_data{
		goal_id = 50491
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50492
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50493
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50494
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50495
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50496
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50497
		,quest_type = 7
		,day = 11
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 10}) ->   [	#new_war_order_data{
		goal_id = 50484
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50485
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50486
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50487
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50488
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50489
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50490
		,quest_type = 7
		,day = 10
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 9}) ->   [	#new_war_order_data{
		goal_id = 50477
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50478
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50479
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50480
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50481
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50482
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50483
		,quest_type = 7
		,day = 9
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 8}) ->   [	#new_war_order_data{
		goal_id = 50470
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50471
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50472
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50473
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50474
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50475
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50476
		,quest_type = 7
		,day = 8
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 7}) ->   [	#new_war_order_data{
		goal_id = 50463
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50464
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50465
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50466
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50467
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_replay_hall_like, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50468
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50469
		,quest_type = 7
		,day = 7
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 6}) ->   [	#new_war_order_data{
		goal_id = 50456
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50457
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50458
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50459
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50460
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50461
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50462
		,quest_type = 7
		,day = 6
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 5}) ->   [	#new_war_order_data{
		goal_id = 50449
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50450
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50451
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50452
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50453
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50454
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50455
		,quest_type = 7
		,day = 5
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 4}) ->   [	#new_war_order_data{
		goal_id = 50442
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50443
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50444
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50445
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50446
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50447
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50448
		,quest_type = 7
		,day = 4
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 3}) ->   [	#new_war_order_data{
		goal_id = 50435
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50436
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50437
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50438
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50439
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50440
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50441
		,quest_type = 7
		,day = 3
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({3, 2}) ->   [	#new_war_order_data{
		goal_id = 50428
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50429
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50430
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50431
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50432
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50433
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50434
		,quest_type = 7
		,day = 2
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({3, 1}) ->   [	#new_war_order_data{
		goal_id = 50421
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50422
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50423
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50424
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50425
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50426
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50427
		,quest_type = 7
		,day = 1
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 30}) ->   [	#new_war_order_data{
		goal_id = 50414
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50415
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50416
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50417
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50418
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50419
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50420
		,quest_type = 7
		,day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 29}) ->   [	#new_war_order_data{
		goal_id = 50407
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50408
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50409
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50410
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50411
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50412
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50413
		,quest_type = 7
		,day = 29
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 28}) ->   [	#new_war_order_data{
		goal_id = 50400
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50401
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50402
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50403
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50404
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50405
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50406
		,quest_type = 7
		,day = 28
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 27}) ->   [	#new_war_order_data{
		goal_id = 50393
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50394
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50395
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50396
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50397
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50398
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50399
		,quest_type = 7
		,day = 27
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 26}) ->   [	#new_war_order_data{
		goal_id = 50386
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50387
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50388
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50389
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50390
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50391
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50392
		,quest_type = 7
		,day = 26
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 25}) ->   [	#new_war_order_data{
		goal_id = 50379
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50380
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50381
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50382
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50383
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50384
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50385
		,quest_type = 7
		,day = 25
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 24}) ->   [	#new_war_order_data{
		goal_id = 50372
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50373
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50374
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50375
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50376
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50377
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50378
		,quest_type = 7
		,day = 24
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 23}) ->   [	#new_war_order_data{
		goal_id = 50365
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50366
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50367
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50368
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50369
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50370
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50371
		,quest_type = 7
		,day = 23
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 22}) ->   [	#new_war_order_data{
		goal_id = 50358
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50359
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50360
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50361
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50362
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50363
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50364
		,quest_type = 7
		,day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 21}) ->   [	#new_war_order_data{
		goal_id = 50351
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50352
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50353
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50354
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50355
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50356
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50357
		,quest_type = 7
		,day = 21
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 20}) ->   [	#new_war_order_data{
		goal_id = 50344
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50345
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50346
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50347
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50348
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50349
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50350
		,quest_type = 7
		,day = 20
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 19}) ->   [	#new_war_order_data{
		goal_id = 50337
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50338
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50339
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50340
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50341
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50342
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50343
		,quest_type = 7
		,day = 19
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 18}) ->   [	#new_war_order_data{
		goal_id = 50330
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50331
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50332
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50333
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50334
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50335
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50336
		,quest_type = 7
		,day = 18
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 17}) ->   [	#new_war_order_data{
		goal_id = 50323
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50324
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50325
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50326
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50327
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50328
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50329
		,quest_type = 7
		,day = 17
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 16}) ->   [	#new_war_order_data{
		goal_id = 50316
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50317
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50318
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50319
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50320
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50321
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50322
		,quest_type = 7
		,day = 16
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 15}) ->   [	#new_war_order_data{
		goal_id = 50309
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50310
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50311
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50312
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50313
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50314
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50315
		,quest_type = 7
		,day = 15
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 14}) ->   [	#new_war_order_data{
		goal_id = 50302
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50303
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50304
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50305
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50306
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50307
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50308
		,quest_type = 7
		,day = 14
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 13}) ->   [	#new_war_order_data{
		goal_id = 50295
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50296
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50297
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50298
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50299
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50300
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50301
		,quest_type = 7
		,day = 13
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 12}) ->   [	#new_war_order_data{
		goal_id = 50288
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50289
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50290
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50291
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50292
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50293
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50294
		,quest_type = 7
		,day = 12
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 11}) ->   [	#new_war_order_data{
		goal_id = 50281
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50282
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50283
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50284
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50285
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50286
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50287
		,quest_type = 7
		,day = 11
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 10}) ->   [	#new_war_order_data{
		goal_id = 50274
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50275
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50276
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50277
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50278
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50279
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50280
		,quest_type = 7
		,day = 10
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 9}) ->   [	#new_war_order_data{
		goal_id = 50267
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50268
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50269
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50270
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50271
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50272
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50273
		,quest_type = 7
		,day = 9
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 8}) ->   [	#new_war_order_data{
		goal_id = 50260
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50261
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50262
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50263
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50264
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50265
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50266
		,quest_type = 7
		,day = 8
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 7}) ->   [	#new_war_order_data{
		goal_id = 50253
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50254
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50255
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50256
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50257
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_replay_hall_like, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50258
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50259
		,quest_type = 7
		,day = 7
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 6}) ->   [	#new_war_order_data{
		goal_id = 50246
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50247
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50248
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50249
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50250
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50251
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50252
		,quest_type = 7
		,day = 6
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 5}) ->   [	#new_war_order_data{
		goal_id = 50239
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50240
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50241
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50242
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50243
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50244
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50245
		,quest_type = 7
		,day = 5
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 4}) ->   [	#new_war_order_data{
		goal_id = 50232
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50233
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50234
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50235
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50236
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50237
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50238
		,quest_type = 7
		,day = 4
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 3}) ->   [	#new_war_order_data{
		goal_id = 50225
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50226
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50227
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50228
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50229
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50230
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50231
		,quest_type = 7
		,day = 3
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({2, 2}) ->   [	#new_war_order_data{
		goal_id = 50218
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50219
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50220
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50221
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50222
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50223
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50224
		,quest_type = 7
		,day = 2
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({2, 1}) ->   [	#new_war_order_data{
		goal_id = 50211
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50212
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50213
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50214
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50215
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50216
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50217
		,quest_type = 7
		,day = 1
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 30}) ->   [	#new_war_order_data{
		goal_id = 50204
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50205
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50206
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50207
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50208
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50209
		,quest_type = 7
		,day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50210
		,quest_type = 7
		,day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 29}) ->   [	#new_war_order_data{
		goal_id = 50197
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50198
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50199
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50200
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50201
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50202
		,quest_type = 7
		,day = 29
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50203
		,quest_type = 7
		,day = 29
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 28}) ->   [	#new_war_order_data{
		goal_id = 50190
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50191
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50192
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50193
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50194
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50195
		,quest_type = 7
		,day = 28
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50196
		,quest_type = 7
		,day = 28
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 27}) ->   [	#new_war_order_data{
		goal_id = 50183
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50184
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50185
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50186
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50187
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50188
		,quest_type = 7
		,day = 27
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50189
		,quest_type = 7
		,day = 27
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 26}) ->   [	#new_war_order_data{
		goal_id = 50176
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50177
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50178
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50179
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50180
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50181
		,quest_type = 7
		,day = 26
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50182
		,quest_type = 7
		,day = 26
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 25}) ->   [	#new_war_order_data{
		goal_id = 50169
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50170
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50171
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50172
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50173
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50174
		,quest_type = 7
		,day = 25
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50175
		,quest_type = 7
		,day = 25
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 24}) ->   [	#new_war_order_data{
		goal_id = 50162
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50163
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50164
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50165
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50166
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50167
		,quest_type = 7
		,day = 24
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50168
		,quest_type = 7
		,day = 24
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 23}) ->   [	#new_war_order_data{
		goal_id = 50155
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50156
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50157
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50158
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50159
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_hallows_step_intensify, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50160
		,quest_type = 7
		,day = 23
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50161
		,quest_type = 7
		,day = 23
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 22}) ->   [	#new_war_order_data{
		goal_id = 50148
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50149
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50150
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50151
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50152
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50153
		,quest_type = 7
		,day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50154
		,quest_type = 7
		,day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 21}) ->   [	#new_war_order_data{
		goal_id = 50141
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50142
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50143
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50144
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50145
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50146
		,quest_type = 7
		,day = 21
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50147
		,quest_type = 7
		,day = 21
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 20}) ->   [	#new_war_order_data{
		goal_id = 50134
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50135
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50136
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50137
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50138
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50139
		,quest_type = 7
		,day = 20
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50140
		,quest_type = 7
		,day = 20
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 19}) ->   [	#new_war_order_data{
		goal_id = 50127
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50128
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50129
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50130
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50131
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50132
		,quest_type = 7
		,day = 19
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50133
		,quest_type = 7
		,day = 19
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 18}) ->   [	#new_war_order_data{
		goal_id = 50120
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50121
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50122
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50123
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50124
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50125
		,quest_type = 7
		,day = 18
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50126
		,quest_type = 7
		,day = 18
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 17}) ->   [	#new_war_order_data{
		goal_id = 50113
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50114
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50115
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50116
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50117
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50118
		,quest_type = 7
		,day = 17
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50119
		,quest_type = 7
		,day = 17
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 16}) ->   [	#new_war_order_data{
		goal_id = 50106
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50107
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50108
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50109
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50110
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50111
		,quest_type = 7
		,day = 16
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50112
		,quest_type = 7
		,day = 16
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 15}) ->   [	#new_war_order_data{
		goal_id = 50099
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50100
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50101
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50102
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50103
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50104
		,quest_type = 7
		,day = 15
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50105
		,quest_type = 7
		,day = 15
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 14}) ->   [	#new_war_order_data{
		goal_id = 50092
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50093
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50094
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50095
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50096
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50097
		,quest_type = 7
		,day = 14
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50098
		,quest_type = 7
		,day = 14
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 13}) ->   [	#new_war_order_data{
		goal_id = 50085
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50086
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50087
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50088
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50089
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50090
		,quest_type = 7
		,day = 13
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50091
		,quest_type = 7
		,day = 13
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 12}) ->   [	#new_war_order_data{
		goal_id = 50078
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50079
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50080
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50081
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50082
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50083
		,quest_type = 7
		,day = 12
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50084
		,quest_type = 7
		,day = 12
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 11}) ->   [	#new_war_order_data{
		goal_id = 50071
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50072
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50073
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50074
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50075
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50076
		,quest_type = 7
		,day = 11
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50077
		,quest_type = 7
		,day = 11
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 10}) ->   [	#new_war_order_data{
		goal_id = 50064
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50065
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50066
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 100, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50067
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50068
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50069
		,quest_type = 7
		,day = 10
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50070
		,quest_type = 7
		,day = 10
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 9}) ->   [	#new_war_order_data{
		goal_id = 50057
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50058
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50059
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50060
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50061
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50062
		,quest_type = 7
		,day = 9
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50063
		,quest_type = 7
		,day = 9
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 8}) ->   [	#new_war_order_data{
		goal_id = 50050
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50051
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50052
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50053
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50054
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50055
		,quest_type = 7
		,day = 8
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50056
		,quest_type = 7
		,day = 8
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 7}) ->   [	#new_war_order_data{
		goal_id = 50043
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50044
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50045
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50046
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50047
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_replay_hall_like, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50048
		,quest_type = 7
		,day = 7
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50049
		,quest_type = 7
		,day = 7
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 6}) ->   [	#new_war_order_data{
		goal_id = 50036
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50037
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50038
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50039
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50040
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_artifact_recast, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50041
		,quest_type = 7
		,day = 6
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50042
		,quest_type = 7
		,day = 6
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 5}) ->   [	#new_war_order_data{
		goal_id = 50029
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50030
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50031
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50032
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50033
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50034
		,quest_type = 7
		,day = 5
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50035
		,quest_type = 7
		,day = 5
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 4}) ->   [	#new_war_order_data{
		goal_id = 50022
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50023
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50024
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_loss_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50025
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit_convert, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50026
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50027
		,quest_type = 7
		,day = 4
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50028
		,quest_type = 7
		,day = 4
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 3}) ->   [	#new_war_order_data{
		goal_id = 50015
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50016
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50017
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50018
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50019
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_star_tower_pass, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50020
		,quest_type = 7
		,day = 3
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50021
		,quest_type = 7
		,day = 3
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list({1, 2}) ->   [	#new_war_order_data{
		goal_id = 50008
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50009
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_hook_count, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50010
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_mystery_mall_buy, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50011
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50012
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_equipment_compound, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50013
		,quest_type = 7
		,day = 2
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50014
		,quest_type = 7
		,day = 2
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dun_heaven_win, target = 0, target_val = 2, param = []}]
	}];
day_quest_list({1, 1}) ->   [	#new_war_order_data{
		goal_id = 50001
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_cli_loaded, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50002
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_endless_fight, target = 0, target_val = 1, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50003
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_get_gold, target = 0, target_val = 500, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50004
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 10, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50005
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50006
		,quest_type = 7
		,day = 1
		,min_lev = 1
		,max_lev = 89
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 50007
		,quest_type = 7
		,day = 1
		,min_lev = 90
		,max_lev = 200
		,progress = [#quest_progress{label = evt_element_temple_win, target = 0, target_val = 8, param = []}]
	}];
day_quest_list(_)->[].

week_quest_list(3) ->   [	#new_war_order_data{
		goal_id = 5105
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5106
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5107
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5108
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
	}, 	#new_war_order_data{
		goal_id = 5109
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5110
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5111
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5112
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5113
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5114
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5115
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5116
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5117
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5118
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5119
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 7, param = [{bind_star,5}]}]
	}, 	#new_war_order_data{
		goal_id = 5120
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5121
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5122
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5123
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5124
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5125
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5126
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5127
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5128
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5129
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5130
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5131
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5132
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5133
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5134
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
	}, 	#new_war_order_data{
		goal_id = 5135
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5136
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5137
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5138
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5139
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5140
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5141
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5142
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5143
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5144
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5145
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 2, param = [{bind_star,6}]}]
	}, 	#new_war_order_data{
		goal_id = 5146
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5147
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5148
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5149
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5150
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5151
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5152
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5153
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5154
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5155
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5156
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}];
week_quest_list(2) ->   [	#new_war_order_data{
		goal_id = 5053
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5054
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5055
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5056
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
	}, 	#new_war_order_data{
		goal_id = 5057
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5058
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5059
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5060
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5061
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5062
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5063
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5064
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5065
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5066
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5067
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 7, param = [{bind_star,5}]}]
	}, 	#new_war_order_data{
		goal_id = 5068
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5069
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5070
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5071
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5072
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5073
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5074
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5075
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5076
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5077
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5078
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5079
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5080
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5081
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5082
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
	}, 	#new_war_order_data{
		goal_id = 5083
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5084
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5085
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5086
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5087
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5088
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5089
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5090
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5091
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5092
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5093
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 2, param = [{bind_star,6}]}]
	}, 	#new_war_order_data{
		goal_id = 5094
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5095
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5096
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5097
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5098
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5099
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5100
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5101
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5102
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5103
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5104
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}];
week_quest_list(1) ->   [	#new_war_order_data{
		goal_id = 5001
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5002
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5003
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5004
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
	}, 	#new_war_order_data{
		goal_id = 5005
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5006
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5007
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5008
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5009
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5010
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5011
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5012
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5013
		,quest_type = 8
		,min_day = 1
		,max_day = 7
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5014
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5015
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 7, param = [{bind_star,5}]}]
	}, 	#new_war_order_data{
		goal_id = 5016
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5017
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5018
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5019
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5020
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5021
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5022
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5023
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5024
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5025
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5026
		,quest_type = 8
		,min_day = 8
		,max_day = 15
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5027
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_dial, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5028
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_planes_pass, target = 0, target_val = 2, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5029
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_recruit, target = 300, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5030
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 79
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 5, param = [4]}]
	}, 	#new_war_order_data{
		goal_id = 5031
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 80
		,max_lev = 200
		,progress = [#quest_progress{label = evt_sprite_hatch, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5032
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5033
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5034
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5035
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5036
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5037
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5038
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5039
		,quest_type = 8
		,min_day = 16
		,max_day = 22
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5040
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_gain_activity, target = 0, target_val = 600, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5041
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_partner_add_new, target = 0, target_val = 2, param = [{bind_star,6}]}]
	}, 	#new_war_order_data{
		goal_id = 5042
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 200
		,progress = [#quest_progress{label = evt_guild_secret_area_combat, target = 0, target_val = 4, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5043
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_partner_dungeon_stone_win, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5044
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_ref, target = 0, target_val = 5, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5045
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 119
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5046
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 120
		,max_lev = 200
		,progress = [#quest_progress{label = evt_holy_eqm_lottery, target = 0, target_val = 7, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5047
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 54
		,progress = [#quest_progress{label = evt_championships_bet_win, target = 0, target_val = 3, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5048
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 55
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_cluster_champion_bet, target = 0, target_val = 6, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5049
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 99
		,progress = [#quest_progress{label = evt_adventure_boss_fight_count, target = 0, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5050
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 100
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_elite_combat_count, target = 0, target_val = 30, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5051
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 1
		,max_lev = 69
		,progress = [#quest_progress{label = evt_arena_fight_result, target = 1, target_val = 50, param = []}]
	}, 	#new_war_order_data{
		goal_id = 5052
		,quest_type = 8
		,min_day = 23
		,max_day = 30
		,min_lev = 70
		,max_lev = 200
		,progress = [#quest_progress{label = evt_arena_team_join, target = 0, target_val = 5, param = []}]
	}];
week_quest_list(_)->[].

week_start_day(3) ->   [1, 8, 16, 23];
week_start_day(2) ->   [1, 8, 16, 23];
week_start_day(1) ->   [1, 8, 16, 23];
week_start_day(_)->[].

get_exp_item(1) -> 80265;
get_exp_item(2) -> 80265;
get_exp_item(3) -> 80265;
get_exp_item(_)->undefined.

get_period_day(1) -> 30;
get_period_day(2) -> 30;
get_period_day(3) -> 30;
get_period_day(_Info)-> ?ERR("get_period_day_data_not_exist===>~w", [_Info]), undefined.

get_icon(1) -> 617;
get_icon(2) -> 617;
get_icon(3) -> 617;
get_icon(_Info)-> ?ERR("get_icon_data_not_exist===>~w", [_Info]), undefined.

period_name(1) -> ?T("英灵战令");
period_name(2) -> ?T("英灵战令");
period_name(3) -> ?T("英灵战令");
period_name(_Info)-> ?ERR("period_name_data_not_exist===>~w", [_Info]), undefined.

max_period()->3.

open_cond(1) -> [{reg_day,8},{lev,10}];
open_cond(2) -> [{reg_day,8},{lev,10}];
open_cond(3) -> [{reg_day,8},{lev,10}];
open_cond(_)->[].

get_lev({3, Exp, Lev}) when Exp >= 12000 andalso Lev >= 1 andalso Lev =< 200 -> 31;
get_lev({3, Exp, Lev}) when Exp >= 11600 andalso Lev >= 1 andalso Lev =< 200 -> 30;
get_lev({3, Exp, Lev}) when Exp >= 11200 andalso Lev >= 1 andalso Lev =< 200 -> 29;
get_lev({3, Exp, Lev}) when Exp >= 10800 andalso Lev >= 1 andalso Lev =< 200 -> 28;
get_lev({3, Exp, Lev}) when Exp >= 10400 andalso Lev >= 1 andalso Lev =< 200 -> 27;
get_lev({3, Exp, Lev}) when Exp >= 10000 andalso Lev >= 1 andalso Lev =< 200 -> 26;
get_lev({3, Exp, Lev}) when Exp >= 9600 andalso Lev >= 1 andalso Lev =< 200 -> 25;
get_lev({3, Exp, Lev}) when Exp >= 9200 andalso Lev >= 1 andalso Lev =< 200 -> 24;
get_lev({3, Exp, Lev}) when Exp >= 8800 andalso Lev >= 1 andalso Lev =< 200 -> 23;
get_lev({3, Exp, Lev}) when Exp >= 8400 andalso Lev >= 1 andalso Lev =< 200 -> 22;
get_lev({3, Exp, Lev}) when Exp >= 8000 andalso Lev >= 1 andalso Lev =< 200 -> 21;
get_lev({3, Exp, Lev}) when Exp >= 7600 andalso Lev >= 1 andalso Lev =< 200 -> 20;
get_lev({3, Exp, Lev}) when Exp >= 7200 andalso Lev >= 1 andalso Lev =< 200 -> 19;
get_lev({3, Exp, Lev}) when Exp >= 6800 andalso Lev >= 1 andalso Lev =< 200 -> 18;
get_lev({3, Exp, Lev}) when Exp >= 6400 andalso Lev >= 1 andalso Lev =< 200 -> 17;
get_lev({3, Exp, Lev}) when Exp >= 6000 andalso Lev >= 1 andalso Lev =< 200 -> 16;
get_lev({3, Exp, Lev}) when Exp >= 5600 andalso Lev >= 1 andalso Lev =< 200 -> 15;
get_lev({3, Exp, Lev}) when Exp >= 5200 andalso Lev >= 1 andalso Lev =< 200 -> 14;
get_lev({3, Exp, Lev}) when Exp >= 4800 andalso Lev >= 1 andalso Lev =< 200 -> 13;
get_lev({3, Exp, Lev}) when Exp >= 4400 andalso Lev >= 1 andalso Lev =< 200 -> 12;
get_lev({3, Exp, Lev}) when Exp >= 4000 andalso Lev >= 1 andalso Lev =< 200 -> 11;
get_lev({3, Exp, Lev}) when Exp >= 3600 andalso Lev >= 1 andalso Lev =< 200 -> 10;
get_lev({3, Exp, Lev}) when Exp >= 3200 andalso Lev >= 1 andalso Lev =< 200 -> 9;
get_lev({3, Exp, Lev}) when Exp >= 2800 andalso Lev >= 1 andalso Lev =< 200 -> 8;
get_lev({3, Exp, Lev}) when Exp >= 2400 andalso Lev >= 1 andalso Lev =< 200 -> 7;
get_lev({3, Exp, Lev}) when Exp >= 2000 andalso Lev >= 1 andalso Lev =< 200 -> 6;
get_lev({3, Exp, Lev}) when Exp >= 1600 andalso Lev >= 1 andalso Lev =< 200 -> 5;
get_lev({3, Exp, Lev}) when Exp >= 1200 andalso Lev >= 1 andalso Lev =< 200 -> 4;
get_lev({3, Exp, Lev}) when Exp >= 800 andalso Lev >= 1 andalso Lev =< 200 -> 3;
get_lev({3, Exp, Lev}) when Exp >= 400 andalso Lev >= 1 andalso Lev =< 200 -> 2;
get_lev({3, Exp, Lev}) when Exp >= 0 andalso Lev >= 1 andalso Lev =< 200 -> 1;
get_lev({2, Exp, Lev}) when Exp >= 12000 andalso Lev >= 1 andalso Lev =< 200 -> 31;
get_lev({2, Exp, Lev}) when Exp >= 11600 andalso Lev >= 1 andalso Lev =< 200 -> 30;
get_lev({2, Exp, Lev}) when Exp >= 11200 andalso Lev >= 1 andalso Lev =< 200 -> 29;
get_lev({2, Exp, Lev}) when Exp >= 10800 andalso Lev >= 1 andalso Lev =< 200 -> 28;
get_lev({2, Exp, Lev}) when Exp >= 10400 andalso Lev >= 1 andalso Lev =< 200 -> 27;
get_lev({2, Exp, Lev}) when Exp >= 10000 andalso Lev >= 1 andalso Lev =< 200 -> 26;
get_lev({2, Exp, Lev}) when Exp >= 9600 andalso Lev >= 1 andalso Lev =< 200 -> 25;
get_lev({2, Exp, Lev}) when Exp >= 9200 andalso Lev >= 1 andalso Lev =< 200 -> 24;
get_lev({2, Exp, Lev}) when Exp >= 8800 andalso Lev >= 1 andalso Lev =< 200 -> 23;
get_lev({2, Exp, Lev}) when Exp >= 8400 andalso Lev >= 1 andalso Lev =< 200 -> 22;
get_lev({2, Exp, Lev}) when Exp >= 8000 andalso Lev >= 1 andalso Lev =< 200 -> 21;
get_lev({2, Exp, Lev}) when Exp >= 7600 andalso Lev >= 1 andalso Lev =< 200 -> 20;
get_lev({2, Exp, Lev}) when Exp >= 7200 andalso Lev >= 1 andalso Lev =< 200 -> 19;
get_lev({2, Exp, Lev}) when Exp >= 6800 andalso Lev >= 1 andalso Lev =< 200 -> 18;
get_lev({2, Exp, Lev}) when Exp >= 6400 andalso Lev >= 1 andalso Lev =< 200 -> 17;
get_lev({2, Exp, Lev}) when Exp >= 6000 andalso Lev >= 1 andalso Lev =< 200 -> 16;
get_lev({2, Exp, Lev}) when Exp >= 5600 andalso Lev >= 1 andalso Lev =< 200 -> 15;
get_lev({2, Exp, Lev}) when Exp >= 5200 andalso Lev >= 1 andalso Lev =< 200 -> 14;
get_lev({2, Exp, Lev}) when Exp >= 4800 andalso Lev >= 1 andalso Lev =< 200 -> 13;
get_lev({2, Exp, Lev}) when Exp >= 4400 andalso Lev >= 1 andalso Lev =< 200 -> 12;
get_lev({2, Exp, Lev}) when Exp >= 4000 andalso Lev >= 1 andalso Lev =< 200 -> 11;
get_lev({2, Exp, Lev}) when Exp >= 3600 andalso Lev >= 1 andalso Lev =< 200 -> 10;
get_lev({2, Exp, Lev}) when Exp >= 3200 andalso Lev >= 1 andalso Lev =< 200 -> 9;
get_lev({2, Exp, Lev}) when Exp >= 2800 andalso Lev >= 1 andalso Lev =< 200 -> 8;
get_lev({2, Exp, Lev}) when Exp >= 2400 andalso Lev >= 1 andalso Lev =< 200 -> 7;
get_lev({2, Exp, Lev}) when Exp >= 2000 andalso Lev >= 1 andalso Lev =< 200 -> 6;
get_lev({2, Exp, Lev}) when Exp >= 1600 andalso Lev >= 1 andalso Lev =< 200 -> 5;
get_lev({2, Exp, Lev}) when Exp >= 1200 andalso Lev >= 1 andalso Lev =< 200 -> 4;
get_lev({2, Exp, Lev}) when Exp >= 800 andalso Lev >= 1 andalso Lev =< 200 -> 3;
get_lev({2, Exp, Lev}) when Exp >= 400 andalso Lev >= 1 andalso Lev =< 200 -> 2;
get_lev({2, Exp, Lev}) when Exp >= 0 andalso Lev >= 1 andalso Lev =< 200 -> 1;
get_lev({1, Exp, Lev}) when Exp >= 12000 andalso Lev >= 1 andalso Lev =< 200 -> 31;
get_lev({1, Exp, Lev}) when Exp >= 11600 andalso Lev >= 1 andalso Lev =< 200 -> 30;
get_lev({1, Exp, Lev}) when Exp >= 11200 andalso Lev >= 1 andalso Lev =< 200 -> 29;
get_lev({1, Exp, Lev}) when Exp >= 10800 andalso Lev >= 1 andalso Lev =< 200 -> 28;
get_lev({1, Exp, Lev}) when Exp >= 10400 andalso Lev >= 1 andalso Lev =< 200 -> 27;
get_lev({1, Exp, Lev}) when Exp >= 10000 andalso Lev >= 1 andalso Lev =< 200 -> 26;
get_lev({1, Exp, Lev}) when Exp >= 9600 andalso Lev >= 1 andalso Lev =< 200 -> 25;
get_lev({1, Exp, Lev}) when Exp >= 9200 andalso Lev >= 1 andalso Lev =< 200 -> 24;
get_lev({1, Exp, Lev}) when Exp >= 8800 andalso Lev >= 1 andalso Lev =< 200 -> 23;
get_lev({1, Exp, Lev}) when Exp >= 8400 andalso Lev >= 1 andalso Lev =< 200 -> 22;
get_lev({1, Exp, Lev}) when Exp >= 8000 andalso Lev >= 1 andalso Lev =< 200 -> 21;
get_lev({1, Exp, Lev}) when Exp >= 7600 andalso Lev >= 1 andalso Lev =< 200 -> 20;
get_lev({1, Exp, Lev}) when Exp >= 7200 andalso Lev >= 1 andalso Lev =< 200 -> 19;
get_lev({1, Exp, Lev}) when Exp >= 6800 andalso Lev >= 1 andalso Lev =< 200 -> 18;
get_lev({1, Exp, Lev}) when Exp >= 6400 andalso Lev >= 1 andalso Lev =< 200 -> 17;
get_lev({1, Exp, Lev}) when Exp >= 6000 andalso Lev >= 1 andalso Lev =< 200 -> 16;
get_lev({1, Exp, Lev}) when Exp >= 5600 andalso Lev >= 1 andalso Lev =< 200 -> 15;
get_lev({1, Exp, Lev}) when Exp >= 5200 andalso Lev >= 1 andalso Lev =< 200 -> 14;
get_lev({1, Exp, Lev}) when Exp >= 4800 andalso Lev >= 1 andalso Lev =< 200 -> 13;
get_lev({1, Exp, Lev}) when Exp >= 4400 andalso Lev >= 1 andalso Lev =< 200 -> 12;
get_lev({1, Exp, Lev}) when Exp >= 4000 andalso Lev >= 1 andalso Lev =< 200 -> 11;
get_lev({1, Exp, Lev}) when Exp >= 3600 andalso Lev >= 1 andalso Lev =< 200 -> 10;
get_lev({1, Exp, Lev}) when Exp >= 3200 andalso Lev >= 1 andalso Lev =< 200 -> 9;
get_lev({1, Exp, Lev}) when Exp >= 2800 andalso Lev >= 1 andalso Lev =< 200 -> 8;
get_lev({1, Exp, Lev}) when Exp >= 2400 andalso Lev >= 1 andalso Lev =< 200 -> 7;
get_lev({1, Exp, Lev}) when Exp >= 2000 andalso Lev >= 1 andalso Lev =< 200 -> 6;
get_lev({1, Exp, Lev}) when Exp >= 1600 andalso Lev >= 1 andalso Lev =< 200 -> 5;
get_lev({1, Exp, Lev}) when Exp >= 1200 andalso Lev >= 1 andalso Lev =< 200 -> 4;
get_lev({1, Exp, Lev}) when Exp >= 800 andalso Lev >= 1 andalso Lev =< 200 -> 3;
get_lev({1, Exp, Lev}) when Exp >= 400 andalso Lev >= 1 andalso Lev =< 200 -> 2;
get_lev({1, Exp, Lev}) when Exp >= 0 andalso Lev >= 1 andalso Lev =< 200 -> 1;
get_lev(_)->undefined.

lev_reward_list(3) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31];
lev_reward_list(2) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31];
lev_reward_list(1) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31];
lev_reward_list(_)->[].

get_lev_reward({1, Lev, RLev}) when Lev =:= 1 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,3}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 2 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 3 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 4 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 5 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 6 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 7 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 8 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 9 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 10 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 11 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 12 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 13 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 14 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 15 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 16 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 17 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 18 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 19 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 20 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 21 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 22 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 23 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 24 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 25 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 26 andalso RLev >= 1 andalso RLev =< 200 -> [{14001,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 27 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 28 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 29 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 30 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({1, Lev, RLev}) when Lev =:= 31 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 1 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,3}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 2 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 3 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 4 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 5 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 6 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 7 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 8 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 9 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 10 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 11 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 12 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 13 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 14 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 15 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 16 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 17 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 18 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 19 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 20 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 21 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,5}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 22 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 23 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 24 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 25 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 26 andalso RLev >= 1 andalso RLev =< 200 -> [{14001,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 27 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 28 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 29 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 30 andalso RLev >= 1 andalso RLev =< 200 -> [{10403,1}];
get_lev_reward({2, Lev, RLev}) when Lev =:= 31 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 1 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,3}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 2 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 3 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 4 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 5 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 6 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,5}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 7 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 8 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 9 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 10 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 11 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,5}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 12 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 13 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 14 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 15 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 16 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,5}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 17 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 18 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 19 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 20 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 21 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,5}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 22 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 23 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 24 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 25 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 26 andalso RLev >= 1 andalso RLev =< 200 -> [{14001,1}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 27 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 28 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 29 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 30 andalso RLev >= 1 andalso RLev =< 200 -> [{28,20}];
get_lev_reward({3, Lev, RLev}) when Lev =:= 31 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50}];
get_lev_reward(_)->[].

get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 1 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{3,1000}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 2 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 3 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 4 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 5 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 6 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 7 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 8 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 9 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 10 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 11 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 12 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 13 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 14 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 15 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 16 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 17 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 18 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 19 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 20 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 21 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 22 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 23 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 24 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 25 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 26 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 27 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 28 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 29 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 30 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({1, Lev, RLev}) when Lev =:= 31 andalso RLev >= 1 andalso RLev =< 200 -> [{39040,1},{10403,10}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 1 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{3,1000}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 2 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 3 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 4 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 5 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 6 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 7 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 8 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 9 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 10 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 11 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 12 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 13 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 14 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 15 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 16 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 17 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 18 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 19 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 20 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 21 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 22 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 23 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 24 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 25 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 26 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{10403,10}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 27 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 28 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 29 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 30 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,10},{3,200}];
get_rmb_lev_reward({2, Lev, RLev}) when Lev =:= 31 andalso RLev >= 1 andalso RLev =< 200 -> [{39040,1},{10403,10}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 1 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{3,1000}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 2 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 3 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 4 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 5 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 6 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{39158,10}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 7 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 8 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 9 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 10 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 11 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{39158,10}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 12 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 13 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 14 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 15 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 16 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{39158,10}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 17 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 18 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 19 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 20 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 21 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{39158,10}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 22 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 23 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 24 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 25 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 26 andalso RLev >= 1 andalso RLev =< 200 -> [{29905,50},{39158,10}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 27 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 28 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 29 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 30 andalso RLev >= 1 andalso RLev =< 200 -> [{39158,2},{3,200}];
get_rmb_lev_reward({3, Lev, RLev}) when Lev =:= 31 andalso RLev >= 1 andalso RLev =< 200 -> [{39159,1},{39158,10}];
get_rmb_lev_reward(_)->[].

charge({1, 911}) -> 501;
charge({2, 911}) -> 502;
charge({3, 911}) -> 503;
charge(_)->undefined.

get_card_award({1, 501}) -> [{50904,1},{80265,2000}];
get_card_award({2, 502}) -> [{50904,1},{80265,2000}];
get_card_award({3, 503}) -> [{50904,1},{80265,2000}];
get_card_award(_)->[].