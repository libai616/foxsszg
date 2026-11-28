%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_charge_rebate_data.xml
%% 元旦充值返利配置数据
%%----------------------------------------------------
-module(holiday_charge_rebate_data).
-export([
	get_const/1
]).
-include("common.hrl").

get_const(rebate_gold_sum) -> 10000; %% ?T("返利钻石总数")
get_const(rebate_pro) -> 400; %% ?T("返利比例（扩大1000倍）")
get_const(rebate_pro_res) -> txt_cn_welfare_10; %% ?T("面板百分比资源（百分之30：txt_cn_welfare_9；百分之40：txt_cn_welfare_10；百分之50：txt_cn_welfare_11）")
get_const(rebate_effect) -> {528,360,325}; %% ?T("活动面板招财猫特效（参数1:对应EffectData表；参数2：招财猫坐标X；参数3:招财猫坐标Y）")
get_const(_)->undefined.