%%----------------------------------------------------
%% 此文件由数据工具生成 guild_skill_data.xml
%% 配置数据
%%----------------------------------------------------
-module(guild_skill_data).
-export([
	get_const/1,
	careers/0,
	group_id/1,
	get_group/1,
	group_seq_list/1,
	get/1,
	skill_id/1,
	skill_ids/1,
	skill_seq_list/1,
	group_id_loss/1,
	skill_id_loss/1,
	get_break_attr_list/0,
	get_break_attr_limit_lev/1,
	get_break_attr_loss/1,
	get_break_skill_id_lev/1,
	get_break_skill_loss/1,
	get_break_attr_return/1,
	get_break_skill_return/1,
	get_break_attr_list_combat/1,
	get_break_attr_power/1,
	get_break_skill_power/1,
	get_attr_num/1
]).
-include("common.hrl").

get_const(attr_show_1) -> {hp_max_per,atk_per,crit_rate,crit_ratio,speed,dam}; %% ?T("物理职业需要显示的面板属性")
get_const(attr_show_2) -> {hp_max_per,atk_per,crit_rate,crit_ratio,speed,dam}; %% ?T("法系职业需要显示的面板属性")
get_const(attr_show_3) -> {hp_max_per,atk_per,hit_magic,tenacity,speed,res_p}; %% ?T("肉盾职业需要显示的面板属性")
get_const(attr_show_4) -> {hp_max_per,atk_per,dodge_magic,tenacity,speed,res_s}; %% ?T("辅助职业需要显示的面板属性")
get_const(max_lv) -> 40; %% ?T("公会技能最大等级（客户端用）")
get_const(pvp_max_lv) -> 160; %% ?T("pvp属性最大等级和（客户端用）")
get_const(game_rule) -> 1; %% ?T("1.<div fontcolor=289b14>战士、法师、坦克、辅助</div>4个职业对应各自的公会技能，每一类只对对应职业加成\n2.玩家将职业中每个轮次的技能激活，开启下一阶段的技能轮次\n3.玩家退出或被移除出公会后，公会技能将失效；下次再加入其他公会时，技能继续生效且已升级的技能会被保留下来\n4.常规技能重置后，该系常规技能等级清空，同时返还所消耗的<div fontcolor=289b14>50%金币</div>和<div fontcolor=289b14>100%公会贡献</div>。常规技能总等级越高，重置消耗的钻石越高，常规技能首次重置只需消耗300钻石\n5.PVP技能重置后，本系PVP属性和技能等级清空，同时返还所消耗的<div fontcolor=289b14>100%养成材料</div>。PVP属性总等级越高，重置消耗的钻石越高，PVP技能首次重置只需消耗300钻石")
get_const(pvp_game_rule) -> 1; %% ?T("1.公会PVP部分属性和技能仅在PVP战斗中生效\n2.PVP战斗包含但不限于：<div fontcolor=289b14>竞技场、切磋、冠军赛、公会战、跨服天梯、段位赛、跨服竞技场、周冠军赛、组队竞技场、巅峰冠军赛、协力段位赛</div>等")
get_const(reset_consume_var1) -> 500; %% ?T("重置消耗计算公式参数1")
get_const(reset_consume_var2) -> 15; %% ?T("重置消耗计算公式参数2")
get_const(return_resource_ratio) -> [{10,1000},{1,500}]; %% ?T("资源返还比率")
get_const(first_reset_consume) -> 300; %% ?T("首次重置固定消耗钻石数")
get_const(pvp_reset_consume_var1) -> 500; %% ?T("pvp重置消耗计算公式参数1")
get_const(pvp_reset_consume_var2) -> 15; %% ?T("pvp重置消耗计算公式参数2")
get_const(pvp_first_reset_consume) -> 300; %% ?T("pvp首次重置固定消耗钻石数")
get_const(_)->undefined.

careers()->[3, 2, 4, 5].

group_id({3, 1}) -> 1001;
group_id({3, 2}) -> 1002;
group_id({3, 3}) -> 1003;
group_id({3, 4}) -> 1004;
group_id({3, 5}) -> 1005;
group_id({3, 6}) -> 1006;
group_id({3, 7}) -> 1007;
group_id({3, 8}) -> 1008;
group_id({3, 9}) -> 1009;
group_id({3, 10}) -> 1010;
group_id({3, 11}) -> 1011;
group_id({3, 12}) -> 1012;
group_id({3, 13}) -> 1013;
group_id({3, 14}) -> 1014;
group_id({3, 15}) -> 1015;
group_id({3, 16}) -> 1016;
group_id({3, 17}) -> 1017;
group_id({3, 18}) -> 1018;
group_id({3, 19}) -> 1019;
group_id({3, 20}) -> 1020;
group_id({3, 21}) -> 1021;
group_id({3, 22}) -> 1022;
group_id({3, 23}) -> 1023;
group_id({3, 24}) -> 1024;
group_id({3, 25}) -> 1025;
group_id({3, 26}) -> 1026;
group_id({3, 27}) -> 1027;
group_id({3, 28}) -> 1028;
group_id({3, 29}) -> 1029;
group_id({3, 30}) -> 1030;
group_id({3, 31}) -> 1031;
group_id({3, 32}) -> 1032;
group_id({3, 33}) -> 1033;
group_id({3, 34}) -> 1034;
group_id({3, 35}) -> 1035;
group_id({3, 36}) -> 1036;
group_id({3, 37}) -> 1037;
group_id({3, 38}) -> 1038;
group_id({3, 39}) -> 1039;
group_id({3, 40}) -> 1040;
group_id({2, 1}) -> 2001;
group_id({2, 2}) -> 2002;
group_id({2, 3}) -> 2003;
group_id({2, 4}) -> 2004;
group_id({2, 5}) -> 2005;
group_id({2, 6}) -> 2006;
group_id({2, 7}) -> 2007;
group_id({2, 8}) -> 2008;
group_id({2, 9}) -> 2009;
group_id({2, 10}) -> 2010;
group_id({2, 11}) -> 2011;
group_id({2, 12}) -> 2012;
group_id({2, 13}) -> 2013;
group_id({2, 14}) -> 2014;
group_id({2, 15}) -> 2015;
group_id({2, 16}) -> 2016;
group_id({2, 17}) -> 2017;
group_id({2, 18}) -> 2018;
group_id({2, 19}) -> 2019;
group_id({2, 20}) -> 2020;
group_id({2, 21}) -> 2021;
group_id({2, 22}) -> 2022;
group_id({2, 23}) -> 2023;
group_id({2, 24}) -> 2024;
group_id({2, 25}) -> 2025;
group_id({2, 26}) -> 2026;
group_id({2, 27}) -> 2027;
group_id({2, 28}) -> 2028;
group_id({2, 29}) -> 2029;
group_id({2, 30}) -> 2030;
group_id({2, 31}) -> 2031;
group_id({2, 32}) -> 2032;
group_id({2, 33}) -> 2033;
group_id({2, 34}) -> 2034;
group_id({2, 35}) -> 2035;
group_id({2, 36}) -> 2036;
group_id({2, 37}) -> 2037;
group_id({2, 38}) -> 2038;
group_id({2, 39}) -> 2039;
group_id({2, 40}) -> 2040;
group_id({4, 1}) -> 3001;
group_id({4, 2}) -> 3002;
group_id({4, 3}) -> 3003;
group_id({4, 4}) -> 3004;
group_id({4, 5}) -> 3005;
group_id({4, 6}) -> 3006;
group_id({4, 7}) -> 3007;
group_id({4, 8}) -> 3008;
group_id({4, 9}) -> 3009;
group_id({4, 10}) -> 3010;
group_id({4, 11}) -> 3011;
group_id({4, 12}) -> 3012;
group_id({4, 13}) -> 3013;
group_id({4, 14}) -> 3014;
group_id({4, 15}) -> 3015;
group_id({4, 16}) -> 3016;
group_id({4, 17}) -> 3017;
group_id({4, 18}) -> 3018;
group_id({4, 19}) -> 3019;
group_id({4, 20}) -> 3020;
group_id({4, 21}) -> 3021;
group_id({4, 22}) -> 3022;
group_id({4, 23}) -> 3023;
group_id({4, 24}) -> 3024;
group_id({4, 25}) -> 3025;
group_id({4, 26}) -> 3026;
group_id({4, 27}) -> 3027;
group_id({4, 28}) -> 3028;
group_id({4, 29}) -> 3029;
group_id({4, 30}) -> 3030;
group_id({4, 31}) -> 3031;
group_id({4, 32}) -> 3032;
group_id({4, 33}) -> 3033;
group_id({4, 34}) -> 3034;
group_id({4, 35}) -> 3035;
group_id({4, 36}) -> 3036;
group_id({4, 37}) -> 3037;
group_id({4, 38}) -> 3038;
group_id({4, 39}) -> 3039;
group_id({4, 40}) -> 3040;
group_id({5, 1}) -> 4001;
group_id({5, 2}) -> 4002;
group_id({5, 3}) -> 4003;
group_id({5, 4}) -> 4004;
group_id({5, 5}) -> 4005;
group_id({5, 6}) -> 4006;
group_id({5, 7}) -> 4007;
group_id({5, 8}) -> 4008;
group_id({5, 9}) -> 4009;
group_id({5, 10}) -> 4010;
group_id({5, 11}) -> 4011;
group_id({5, 12}) -> 4012;
group_id({5, 13}) -> 4013;
group_id({5, 14}) -> 4014;
group_id({5, 15}) -> 4015;
group_id({5, 16}) -> 4016;
group_id({5, 17}) -> 4017;
group_id({5, 18}) -> 4018;
group_id({5, 19}) -> 4019;
group_id({5, 20}) -> 4020;
group_id({5, 21}) -> 4021;
group_id({5, 22}) -> 4022;
group_id({5, 23}) -> 4023;
group_id({5, 24}) -> 4024;
group_id({5, 25}) -> 4025;
group_id({5, 26}) -> 4026;
group_id({5, 27}) -> 4027;
group_id({5, 28}) -> 4028;
group_id({5, 29}) -> 4029;
group_id({5, 30}) -> 4030;
group_id({5, 31}) -> 4031;
group_id({5, 32}) -> 4032;
group_id({5, 33}) -> 4033;
group_id({5, 34}) -> 4034;
group_id({5, 35}) -> 4035;
group_id({5, 36}) -> 4036;
group_id({5, 37}) -> 4037;
group_id({5, 38}) -> 4038;
group_id({5, 39}) -> 4039;
group_id({5, 40}) -> 4040;
group_id(_)->0.

get_group(1001) -> 
	#{
		group_seq => 1
		,group_id => 1001
		,group_name => ?T("力量1重天")
		,career => 3
	};
get_group(1002) -> 
	#{
		group_seq => 2
		,group_id => 1002
		,group_name => ?T("力量2重天")
		,career => 3
	};
get_group(1003) -> 
	#{
		group_seq => 3
		,group_id => 1003
		,group_name => ?T("力量3重天")
		,career => 3
	};
get_group(1004) -> 
	#{
		group_seq => 4
		,group_id => 1004
		,group_name => ?T("力量4重天")
		,career => 3
	};
get_group(1005) -> 
	#{
		group_seq => 5
		,group_id => 1005
		,group_name => ?T("力量5重天")
		,career => 3
	};
get_group(1006) -> 
	#{
		group_seq => 6
		,group_id => 1006
		,group_name => ?T("力量6重天")
		,career => 3
	};
get_group(1007) -> 
	#{
		group_seq => 7
		,group_id => 1007
		,group_name => ?T("力量7重天")
		,career => 3
	};
get_group(1008) -> 
	#{
		group_seq => 8
		,group_id => 1008
		,group_name => ?T("力量8重天")
		,career => 3
	};
get_group(1009) -> 
	#{
		group_seq => 9
		,group_id => 1009
		,group_name => ?T("力量9重天")
		,career => 3
	};
get_group(1010) -> 
	#{
		group_seq => 10
		,group_id => 1010
		,group_name => ?T("力量10重天")
		,career => 3
	};
get_group(1011) -> 
	#{
		group_seq => 11
		,group_id => 1011
		,group_name => ?T("力量11重天")
		,career => 3
	};
get_group(1012) -> 
	#{
		group_seq => 12
		,group_id => 1012
		,group_name => ?T("力量12重天")
		,career => 3
	};
get_group(1013) -> 
	#{
		group_seq => 13
		,group_id => 1013
		,group_name => ?T("力量13重天")
		,career => 3
	};
get_group(1014) -> 
	#{
		group_seq => 14
		,group_id => 1014
		,group_name => ?T("力量14重天")
		,career => 3
	};
get_group(1015) -> 
	#{
		group_seq => 15
		,group_id => 1015
		,group_name => ?T("力量15重天")
		,career => 3
	};
get_group(1016) -> 
	#{
		group_seq => 16
		,group_id => 1016
		,group_name => ?T("力量16重天")
		,career => 3
	};
get_group(1017) -> 
	#{
		group_seq => 17
		,group_id => 1017
		,group_name => ?T("力量17重天")
		,career => 3
	};
get_group(1018) -> 
	#{
		group_seq => 18
		,group_id => 1018
		,group_name => ?T("力量18重天")
		,career => 3
	};
get_group(1019) -> 
	#{
		group_seq => 19
		,group_id => 1019
		,group_name => ?T("力量19重天")
		,career => 3
	};
get_group(1020) -> 
	#{
		group_seq => 20
		,group_id => 1020
		,group_name => ?T("力量20重天")
		,career => 3
	};
get_group(1021) -> 
	#{
		group_seq => 21
		,group_id => 1021
		,group_name => ?T("力量21重天")
		,career => 3
	};
get_group(1022) -> 
	#{
		group_seq => 22
		,group_id => 1022
		,group_name => ?T("力量22重天")
		,career => 3
	};
get_group(1023) -> 
	#{
		group_seq => 23
		,group_id => 1023
		,group_name => ?T("力量23重天")
		,career => 3
	};
get_group(1024) -> 
	#{
		group_seq => 24
		,group_id => 1024
		,group_name => ?T("力量24重天")
		,career => 3
	};
get_group(1025) -> 
	#{
		group_seq => 25
		,group_id => 1025
		,group_name => ?T("力量25重天")
		,career => 3
	};
get_group(1026) -> 
	#{
		group_seq => 26
		,group_id => 1026
		,group_name => ?T("力量26重天")
		,career => 3
	};
get_group(1027) -> 
	#{
		group_seq => 27
		,group_id => 1027
		,group_name => ?T("力量27重天")
		,career => 3
	};
get_group(1028) -> 
	#{
		group_seq => 28
		,group_id => 1028
		,group_name => ?T("力量28重天")
		,career => 3
	};
get_group(1029) -> 
	#{
		group_seq => 29
		,group_id => 1029
		,group_name => ?T("力量29重天")
		,career => 3
	};
get_group(1030) -> 
	#{
		group_seq => 30
		,group_id => 1030
		,group_name => ?T("力量30重天")
		,career => 3
	};
get_group(1031) -> 
	#{
		group_seq => 31
		,group_id => 1031
		,group_name => ?T("力量31重天")
		,career => 3
	};
get_group(1032) -> 
	#{
		group_seq => 32
		,group_id => 1032
		,group_name => ?T("力量32重天")
		,career => 3
	};
get_group(1033) -> 
	#{
		group_seq => 33
		,group_id => 1033
		,group_name => ?T("力量33重天")
		,career => 3
	};
get_group(1034) -> 
	#{
		group_seq => 34
		,group_id => 1034
		,group_name => ?T("力量34重天")
		,career => 3
	};
get_group(1035) -> 
	#{
		group_seq => 35
		,group_id => 1035
		,group_name => ?T("力量35重天")
		,career => 3
	};
get_group(1036) -> 
	#{
		group_seq => 36
		,group_id => 1036
		,group_name => ?T("力量36重天")
		,career => 3
	};
get_group(1037) -> 
	#{
		group_seq => 37
		,group_id => 1037
		,group_name => ?T("力量37重天")
		,career => 3
	};
get_group(1038) -> 
	#{
		group_seq => 38
		,group_id => 1038
		,group_name => ?T("力量38重天")
		,career => 3
	};
get_group(1039) -> 
	#{
		group_seq => 39
		,group_id => 1039
		,group_name => ?T("力量39重天")
		,career => 3
	};
get_group(1040) -> 
	#{
		group_seq => 40
		,group_id => 1040
		,group_name => ?T("力量40重天")
		,career => 3
	};
get_group(2001) -> 
	#{
		group_seq => 1
		,group_id => 2001
		,group_name => ?T("智慧1重天")
		,career => 2
	};
get_group(2002) -> 
	#{
		group_seq => 2
		,group_id => 2002
		,group_name => ?T("智慧2重天")
		,career => 2
	};
get_group(2003) -> 
	#{
		group_seq => 3
		,group_id => 2003
		,group_name => ?T("智慧3重天")
		,career => 2
	};
get_group(2004) -> 
	#{
		group_seq => 4
		,group_id => 2004
		,group_name => ?T("智慧4重天")
		,career => 2
	};
get_group(2005) -> 
	#{
		group_seq => 5
		,group_id => 2005
		,group_name => ?T("智慧5重天")
		,career => 2
	};
get_group(2006) -> 
	#{
		group_seq => 6
		,group_id => 2006
		,group_name => ?T("智慧6重天")
		,career => 2
	};
get_group(2007) -> 
	#{
		group_seq => 7
		,group_id => 2007
		,group_name => ?T("智慧7重天")
		,career => 2
	};
get_group(2008) -> 
	#{
		group_seq => 8
		,group_id => 2008
		,group_name => ?T("智慧8重天")
		,career => 2
	};
get_group(2009) -> 
	#{
		group_seq => 9
		,group_id => 2009
		,group_name => ?T("智慧9重天")
		,career => 2
	};
get_group(2010) -> 
	#{
		group_seq => 10
		,group_id => 2010
		,group_name => ?T("智慧10重天")
		,career => 2
	};
get_group(2011) -> 
	#{
		group_seq => 11
		,group_id => 2011
		,group_name => ?T("智慧11重天")
		,career => 2
	};
get_group(2012) -> 
	#{
		group_seq => 12
		,group_id => 2012
		,group_name => ?T("智慧12重天")
		,career => 2
	};
get_group(2013) -> 
	#{
		group_seq => 13
		,group_id => 2013
		,group_name => ?T("智慧13重天")
		,career => 2
	};
get_group(2014) -> 
	#{
		group_seq => 14
		,group_id => 2014
		,group_name => ?T("智慧14重天")
		,career => 2
	};
get_group(2015) -> 
	#{
		group_seq => 15
		,group_id => 2015
		,group_name => ?T("智慧15重天")
		,career => 2
	};
get_group(2016) -> 
	#{
		group_seq => 16
		,group_id => 2016
		,group_name => ?T("智慧16重天")
		,career => 2
	};
get_group(2017) -> 
	#{
		group_seq => 17
		,group_id => 2017
		,group_name => ?T("智慧17重天")
		,career => 2
	};
get_group(2018) -> 
	#{
		group_seq => 18
		,group_id => 2018
		,group_name => ?T("智慧18重天")
		,career => 2
	};
get_group(2019) -> 
	#{
		group_seq => 19
		,group_id => 2019
		,group_name => ?T("智慧19重天")
		,career => 2
	};
get_group(2020) -> 
	#{
		group_seq => 20
		,group_id => 2020
		,group_name => ?T("智慧20重天")
		,career => 2
	};
get_group(2021) -> 
	#{
		group_seq => 21
		,group_id => 2021
		,group_name => ?T("智慧21重天")
		,career => 2
	};
get_group(2022) -> 
	#{
		group_seq => 22
		,group_id => 2022
		,group_name => ?T("智慧22重天")
		,career => 2
	};
get_group(2023) -> 
	#{
		group_seq => 23
		,group_id => 2023
		,group_name => ?T("智慧23重天")
		,career => 2
	};
get_group(2024) -> 
	#{
		group_seq => 24
		,group_id => 2024
		,group_name => ?T("智慧24重天")
		,career => 2
	};
get_group(2025) -> 
	#{
		group_seq => 25
		,group_id => 2025
		,group_name => ?T("智慧25重天")
		,career => 2
	};
get_group(2026) -> 
	#{
		group_seq => 26
		,group_id => 2026
		,group_name => ?T("智慧26重天")
		,career => 2
	};
get_group(2027) -> 
	#{
		group_seq => 27
		,group_id => 2027
		,group_name => ?T("智慧27重天")
		,career => 2
	};
get_group(2028) -> 
	#{
		group_seq => 28
		,group_id => 2028
		,group_name => ?T("智慧28重天")
		,career => 2
	};
get_group(2029) -> 
	#{
		group_seq => 29
		,group_id => 2029
		,group_name => ?T("智慧29重天")
		,career => 2
	};
get_group(2030) -> 
	#{
		group_seq => 30
		,group_id => 2030
		,group_name => ?T("智慧30重天")
		,career => 2
	};
get_group(2031) -> 
	#{
		group_seq => 31
		,group_id => 2031
		,group_name => ?T("智慧31重天")
		,career => 2
	};
get_group(2032) -> 
	#{
		group_seq => 32
		,group_id => 2032
		,group_name => ?T("智慧32重天")
		,career => 2
	};
get_group(2033) -> 
	#{
		group_seq => 33
		,group_id => 2033
		,group_name => ?T("智慧33重天")
		,career => 2
	};
get_group(2034) -> 
	#{
		group_seq => 34
		,group_id => 2034
		,group_name => ?T("智慧34重天")
		,career => 2
	};
get_group(2035) -> 
	#{
		group_seq => 35
		,group_id => 2035
		,group_name => ?T("智慧35重天")
		,career => 2
	};
get_group(2036) -> 
	#{
		group_seq => 36
		,group_id => 2036
		,group_name => ?T("智慧36重天")
		,career => 2
	};
get_group(2037) -> 
	#{
		group_seq => 37
		,group_id => 2037
		,group_name => ?T("智慧37重天")
		,career => 2
	};
get_group(2038) -> 
	#{
		group_seq => 38
		,group_id => 2038
		,group_name => ?T("智慧38重天")
		,career => 2
	};
get_group(2039) -> 
	#{
		group_seq => 39
		,group_id => 2039
		,group_name => ?T("智慧39重天")
		,career => 2
	};
get_group(2040) -> 
	#{
		group_seq => 40
		,group_id => 2040
		,group_name => ?T("智慧40重天")
		,career => 2
	};
get_group(3001) -> 
	#{
		group_seq => 1
		,group_id => 3001
		,group_name => ?T("勇气1重天")
		,career => 4
	};
get_group(3002) -> 
	#{
		group_seq => 2
		,group_id => 3002
		,group_name => ?T("勇气2重天")
		,career => 4
	};
get_group(3003) -> 
	#{
		group_seq => 3
		,group_id => 3003
		,group_name => ?T("勇气3重天")
		,career => 4
	};
get_group(3004) -> 
	#{
		group_seq => 4
		,group_id => 3004
		,group_name => ?T("勇气4重天")
		,career => 4
	};
get_group(3005) -> 
	#{
		group_seq => 5
		,group_id => 3005
		,group_name => ?T("勇气5重天")
		,career => 4
	};
get_group(3006) -> 
	#{
		group_seq => 6
		,group_id => 3006
		,group_name => ?T("勇气6重天")
		,career => 4
	};
get_group(3007) -> 
	#{
		group_seq => 7
		,group_id => 3007
		,group_name => ?T("勇气7重天")
		,career => 4
	};
get_group(3008) -> 
	#{
		group_seq => 8
		,group_id => 3008
		,group_name => ?T("勇气8重天")
		,career => 4
	};
get_group(3009) -> 
	#{
		group_seq => 9
		,group_id => 3009
		,group_name => ?T("勇气9重天")
		,career => 4
	};
get_group(3010) -> 
	#{
		group_seq => 10
		,group_id => 3010
		,group_name => ?T("勇气10重天")
		,career => 4
	};
get_group(3011) -> 
	#{
		group_seq => 11
		,group_id => 3011
		,group_name => ?T("勇气11重天")
		,career => 4
	};
get_group(3012) -> 
	#{
		group_seq => 12
		,group_id => 3012
		,group_name => ?T("勇气12重天")
		,career => 4
	};
get_group(3013) -> 
	#{
		group_seq => 13
		,group_id => 3013
		,group_name => ?T("勇气13重天")
		,career => 4
	};
get_group(3014) -> 
	#{
		group_seq => 14
		,group_id => 3014
		,group_name => ?T("勇气14重天")
		,career => 4
	};
get_group(3015) -> 
	#{
		group_seq => 15
		,group_id => 3015
		,group_name => ?T("勇气15重天")
		,career => 4
	};
get_group(3016) -> 
	#{
		group_seq => 16
		,group_id => 3016
		,group_name => ?T("勇气16重天")
		,career => 4
	};
get_group(3017) -> 
	#{
		group_seq => 17
		,group_id => 3017
		,group_name => ?T("勇气17重天")
		,career => 4
	};
get_group(3018) -> 
	#{
		group_seq => 18
		,group_id => 3018
		,group_name => ?T("勇气18重天")
		,career => 4
	};
get_group(3019) -> 
	#{
		group_seq => 19
		,group_id => 3019
		,group_name => ?T("勇气19重天")
		,career => 4
	};
get_group(3020) -> 
	#{
		group_seq => 20
		,group_id => 3020
		,group_name => ?T("勇气20重天")
		,career => 4
	};
get_group(3021) -> 
	#{
		group_seq => 21
		,group_id => 3021
		,group_name => ?T("勇气21重天")
		,career => 4
	};
get_group(3022) -> 
	#{
		group_seq => 22
		,group_id => 3022
		,group_name => ?T("勇气22重天")
		,career => 4
	};
get_group(3023) -> 
	#{
		group_seq => 23
		,group_id => 3023
		,group_name => ?T("勇气23重天")
		,career => 4
	};
get_group(3024) -> 
	#{
		group_seq => 24
		,group_id => 3024
		,group_name => ?T("勇气24重天")
		,career => 4
	};
get_group(3025) -> 
	#{
		group_seq => 25
		,group_id => 3025
		,group_name => ?T("勇气25重天")
		,career => 4
	};
get_group(3026) -> 
	#{
		group_seq => 26
		,group_id => 3026
		,group_name => ?T("勇气26重天")
		,career => 4
	};
get_group(3027) -> 
	#{
		group_seq => 27
		,group_id => 3027
		,group_name => ?T("勇气27重天")
		,career => 4
	};
get_group(3028) -> 
	#{
		group_seq => 28
		,group_id => 3028
		,group_name => ?T("勇气28重天")
		,career => 4
	};
get_group(3029) -> 
	#{
		group_seq => 29
		,group_id => 3029
		,group_name => ?T("勇气29重天")
		,career => 4
	};
get_group(3030) -> 
	#{
		group_seq => 30
		,group_id => 3030
		,group_name => ?T("勇气30重天")
		,career => 4
	};
get_group(3031) -> 
	#{
		group_seq => 31
		,group_id => 3031
		,group_name => ?T("勇气31重天")
		,career => 4
	};
get_group(3032) -> 
	#{
		group_seq => 32
		,group_id => 3032
		,group_name => ?T("勇气32重天")
		,career => 4
	};
get_group(3033) -> 
	#{
		group_seq => 33
		,group_id => 3033
		,group_name => ?T("勇气33重天")
		,career => 4
	};
get_group(3034) -> 
	#{
		group_seq => 34
		,group_id => 3034
		,group_name => ?T("勇气34重天")
		,career => 4
	};
get_group(3035) -> 
	#{
		group_seq => 35
		,group_id => 3035
		,group_name => ?T("勇气35重天")
		,career => 4
	};
get_group(3036) -> 
	#{
		group_seq => 36
		,group_id => 3036
		,group_name => ?T("勇气36重天")
		,career => 4
	};
get_group(3037) -> 
	#{
		group_seq => 37
		,group_id => 3037
		,group_name => ?T("勇气37重天")
		,career => 4
	};
get_group(3038) -> 
	#{
		group_seq => 38
		,group_id => 3038
		,group_name => ?T("勇气38重天")
		,career => 4
	};
get_group(3039) -> 
	#{
		group_seq => 39
		,group_id => 3039
		,group_name => ?T("勇气39重天")
		,career => 4
	};
get_group(3040) -> 
	#{
		group_seq => 40
		,group_id => 3040
		,group_name => ?T("勇气40重天")
		,career => 4
	};
get_group(4001) -> 
	#{
		group_seq => 1
		,group_id => 4001
		,group_name => ?T("圣光1重天")
		,career => 5
	};
get_group(4002) -> 
	#{
		group_seq => 2
		,group_id => 4002
		,group_name => ?T("圣光2重天")
		,career => 5
	};
get_group(4003) -> 
	#{
		group_seq => 3
		,group_id => 4003
		,group_name => ?T("圣光3重天")
		,career => 5
	};
get_group(4004) -> 
	#{
		group_seq => 4
		,group_id => 4004
		,group_name => ?T("圣光4重天")
		,career => 5
	};
get_group(4005) -> 
	#{
		group_seq => 5
		,group_id => 4005
		,group_name => ?T("圣光5重天")
		,career => 5
	};
get_group(4006) -> 
	#{
		group_seq => 6
		,group_id => 4006
		,group_name => ?T("圣光6重天")
		,career => 5
	};
get_group(4007) -> 
	#{
		group_seq => 7
		,group_id => 4007
		,group_name => ?T("圣光7重天")
		,career => 5
	};
get_group(4008) -> 
	#{
		group_seq => 8
		,group_id => 4008
		,group_name => ?T("圣光8重天")
		,career => 5
	};
get_group(4009) -> 
	#{
		group_seq => 9
		,group_id => 4009
		,group_name => ?T("圣光9重天")
		,career => 5
	};
get_group(4010) -> 
	#{
		group_seq => 10
		,group_id => 4010
		,group_name => ?T("圣光10重天")
		,career => 5
	};
get_group(4011) -> 
	#{
		group_seq => 11
		,group_id => 4011
		,group_name => ?T("圣光11重天")
		,career => 5
	};
get_group(4012) -> 
	#{
		group_seq => 12
		,group_id => 4012
		,group_name => ?T("圣光12重天")
		,career => 5
	};
get_group(4013) -> 
	#{
		group_seq => 13
		,group_id => 4013
		,group_name => ?T("圣光13重天")
		,career => 5
	};
get_group(4014) -> 
	#{
		group_seq => 14
		,group_id => 4014
		,group_name => ?T("圣光14重天")
		,career => 5
	};
get_group(4015) -> 
	#{
		group_seq => 15
		,group_id => 4015
		,group_name => ?T("圣光15重天")
		,career => 5
	};
get_group(4016) -> 
	#{
		group_seq => 16
		,group_id => 4016
		,group_name => ?T("圣光16重天")
		,career => 5
	};
get_group(4017) -> 
	#{
		group_seq => 17
		,group_id => 4017
		,group_name => ?T("圣光17重天")
		,career => 5
	};
get_group(4018) -> 
	#{
		group_seq => 18
		,group_id => 4018
		,group_name => ?T("圣光18重天")
		,career => 5
	};
get_group(4019) -> 
	#{
		group_seq => 19
		,group_id => 4019
		,group_name => ?T("圣光19重天")
		,career => 5
	};
get_group(4020) -> 
	#{
		group_seq => 20
		,group_id => 4020
		,group_name => ?T("圣光20重天")
		,career => 5
	};
get_group(4021) -> 
	#{
		group_seq => 21
		,group_id => 4021
		,group_name => ?T("圣光21重天")
		,career => 5
	};
get_group(4022) -> 
	#{
		group_seq => 22
		,group_id => 4022
		,group_name => ?T("圣光22重天")
		,career => 5
	};
get_group(4023) -> 
	#{
		group_seq => 23
		,group_id => 4023
		,group_name => ?T("圣光23重天")
		,career => 5
	};
get_group(4024) -> 
	#{
		group_seq => 24
		,group_id => 4024
		,group_name => ?T("圣光24重天")
		,career => 5
	};
get_group(4025) -> 
	#{
		group_seq => 25
		,group_id => 4025
		,group_name => ?T("圣光25重天")
		,career => 5
	};
get_group(4026) -> 
	#{
		group_seq => 26
		,group_id => 4026
		,group_name => ?T("圣光26重天")
		,career => 5
	};
get_group(4027) -> 
	#{
		group_seq => 27
		,group_id => 4027
		,group_name => ?T("圣光27重天")
		,career => 5
	};
get_group(4028) -> 
	#{
		group_seq => 28
		,group_id => 4028
		,group_name => ?T("圣光28重天")
		,career => 5
	};
get_group(4029) -> 
	#{
		group_seq => 29
		,group_id => 4029
		,group_name => ?T("圣光29重天")
		,career => 5
	};
get_group(4030) -> 
	#{
		group_seq => 30
		,group_id => 4030
		,group_name => ?T("圣光30重天")
		,career => 5
	};
get_group(4031) -> 
	#{
		group_seq => 31
		,group_id => 4031
		,group_name => ?T("圣光31重天")
		,career => 5
	};
get_group(4032) -> 
	#{
		group_seq => 32
		,group_id => 4032
		,group_name => ?T("圣光32重天")
		,career => 5
	};
get_group(4033) -> 
	#{
		group_seq => 33
		,group_id => 4033
		,group_name => ?T("圣光33重天")
		,career => 5
	};
get_group(4034) -> 
	#{
		group_seq => 34
		,group_id => 4034
		,group_name => ?T("圣光34重天")
		,career => 5
	};
get_group(4035) -> 
	#{
		group_seq => 35
		,group_id => 4035
		,group_name => ?T("圣光35重天")
		,career => 5
	};
get_group(4036) -> 
	#{
		group_seq => 36
		,group_id => 4036
		,group_name => ?T("圣光36重天")
		,career => 5
	};
get_group(4037) -> 
	#{
		group_seq => 37
		,group_id => 4037
		,group_name => ?T("圣光37重天")
		,career => 5
	};
get_group(4038) -> 
	#{
		group_seq => 38
		,group_id => 4038
		,group_name => ?T("圣光38重天")
		,career => 5
	};
get_group(4039) -> 
	#{
		group_seq => 39
		,group_id => 4039
		,group_name => ?T("圣光39重天")
		,career => 5
	};
get_group(4040) -> 
	#{
		group_seq => 40
		,group_id => 4040
		,group_name => ?T("圣光40重天")
		,career => 5
	};
get_group(_)->#{}.

group_seq_list(5) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40];
group_seq_list(4) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40];
group_seq_list(2) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40];
group_seq_list(3) ->   [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40];
group_seq_list(_)->[].

get(10011) -> 
	#{
		id => 10011
		,name => ?T("气血比")
		,group_id => 1001
		,loss => [{10,10},{1,6000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(10021) -> 
	#{
		id => 10021
		,name => ?T("气血比")
		,group_id => 1002
		,loss => [{10,30},{1,18000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(10031) -> 
	#{
		id => 10031
		,name => ?T("气血比")
		,group_id => 1003
		,loss => [{10,50},{1,30000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(10041) -> 
	#{
		id => 10041
		,name => ?T("气血比")
		,group_id => 1004
		,loss => [{10,70},{1,42000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(10051) -> 
	#{
		id => 10051
		,name => ?T("气血比")
		,group_id => 1005
		,loss => [{10,90},{1,54000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(10061) -> 
	#{
		id => 10061
		,name => ?T("气血比")
		,group_id => 1006
		,loss => [{10,110},{1,66000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(10071) -> 
	#{
		id => 10071
		,name => ?T("气血比")
		,group_id => 1007
		,loss => [{10,130},{1,78000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(10081) -> 
	#{
		id => 10081
		,name => ?T("气血比")
		,group_id => 1008
		,loss => [{10,150},{1,90000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(10091) -> 
	#{
		id => 10091
		,name => ?T("气血比")
		,group_id => 1009
		,loss => [{10,170},{1,102000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(10101) -> 
	#{
		id => 10101
		,name => ?T("气血比")
		,group_id => 1010
		,loss => [{10,210},{1,126000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(10111) -> 
	#{
		id => 10111
		,name => ?T("气血比")
		,group_id => 1011
		,loss => [{10,250},{1,150000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(10121) -> 
	#{
		id => 10121
		,name => ?T("气血比")
		,group_id => 1012
		,loss => [{10,290},{1,174000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(10131) -> 
	#{
		id => 10131
		,name => ?T("气血比")
		,group_id => 1013
		,loss => [{10,330},{1,198000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(10141) -> 
	#{
		id => 10141
		,name => ?T("气血比")
		,group_id => 1014
		,loss => [{10,370},{1,222000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(10151) -> 
	#{
		id => 10151
		,name => ?T("气血比")
		,group_id => 1015
		,loss => [{10,410},{1,246000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(10161) -> 
	#{
		id => 10161
		,name => ?T("气血比")
		,group_id => 1016
		,loss => [{10,450},{1,270000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(10171) -> 
	#{
		id => 10171
		,name => ?T("气血比")
		,group_id => 1017
		,loss => [{10,490},{1,294000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(10181) -> 
	#{
		id => 10181
		,name => ?T("气血比")
		,group_id => 1018
		,loss => [{10,530},{1,318000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(10191) -> 
	#{
		id => 10191
		,name => ?T("气血比")
		,group_id => 1019
		,loss => [{10,570},{1,342000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(10201) -> 
	#{
		id => 10201
		,name => ?T("气血比")
		,group_id => 1020
		,loss => [{10,630},{1,378000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(10211) -> 
	#{
		id => 10211
		,name => ?T("气血比")
		,group_id => 1021
		,loss => [{10,690},{1,414000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(10221) -> 
	#{
		id => 10221
		,name => ?T("气血比")
		,group_id => 1022
		,loss => [{10,750},{1,450000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(10231) -> 
	#{
		id => 10231
		,name => ?T("气血比")
		,group_id => 1023
		,loss => [{10,810},{1,486000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(10241) -> 
	#{
		id => 10241
		,name => ?T("气血比")
		,group_id => 1024
		,loss => [{10,870},{1,522000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(10251) -> 
	#{
		id => 10251
		,name => ?T("气血比")
		,group_id => 1025
		,loss => [{10,930},{1,558000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(10261) -> 
	#{
		id => 10261
		,name => ?T("气血比")
		,group_id => 1026
		,loss => [{10,990},{1,594000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(10271) -> 
	#{
		id => 10271
		,name => ?T("气血比")
		,group_id => 1027
		,loss => [{10,1050},{1,630000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(10281) -> 
	#{
		id => 10281
		,name => ?T("气血比")
		,group_id => 1028
		,loss => [{10,1110},{1,666000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(10291) -> 
	#{
		id => 10291
		,name => ?T("气血比")
		,group_id => 1029
		,loss => [{10,1170},{1,702000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(10301) -> 
	#{
		id => 10301
		,name => ?T("气血比")
		,group_id => 1030
		,loss => [{10,1250},{1,750000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(10311) -> 
	#{
		id => 10311
		,name => ?T("气血比")
		,group_id => 1031
		,loss => [{10,1330},{1,798000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(10321) -> 
	#{
		id => 10321
		,name => ?T("气血比")
		,group_id => 1032
		,loss => [{10,1410},{1,846000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(10331) -> 
	#{
		id => 10331
		,name => ?T("气血比")
		,group_id => 1033
		,loss => [{10,1490},{1,894000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(10341) -> 
	#{
		id => 10341
		,name => ?T("气血比")
		,group_id => 1034
		,loss => [{10,1570},{1,942000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(10351) -> 
	#{
		id => 10351
		,name => ?T("气血比")
		,group_id => 1035
		,loss => [{10,1650},{1,990000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(10361) -> 
	#{
		id => 10361
		,name => ?T("气血比")
		,group_id => 1036
		,loss => [{10,1730},{1,1038000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(10371) -> 
	#{
		id => 10371
		,name => ?T("气血比")
		,group_id => 1037
		,loss => [{10,1810},{1,1086000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(10381) -> 
	#{
		id => 10381
		,name => ?T("气血比")
		,group_id => 1038
		,loss => [{10,1890},{1,1134000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(10391) -> 
	#{
		id => 10391
		,name => ?T("气血比")
		,group_id => 1039
		,loss => [{10,1970},{1,1182000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(10401) -> 
	#{
		id => 10401
		,name => ?T("气血比")
		,group_id => 1040
		,loss => [{10,2070},{1,1242000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(10012) -> 
	#{
		id => 10012
		,name => ?T("攻击比")
		,group_id => 1001
		,loss => [{10,12},{1,8400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(10022) -> 
	#{
		id => 10022
		,name => ?T("攻击比")
		,group_id => 1002
		,loss => [{10,36},{1,25200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(10032) -> 
	#{
		id => 10032
		,name => ?T("攻击比")
		,group_id => 1003
		,loss => [{10,60},{1,42000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(10042) -> 
	#{
		id => 10042
		,name => ?T("攻击比")
		,group_id => 1004
		,loss => [{10,84},{1,58800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(10052) -> 
	#{
		id => 10052
		,name => ?T("攻击比")
		,group_id => 1005
		,loss => [{10,108},{1,75600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(10062) -> 
	#{
		id => 10062
		,name => ?T("攻击比")
		,group_id => 1006
		,loss => [{10,132},{1,92400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(10072) -> 
	#{
		id => 10072
		,name => ?T("攻击比")
		,group_id => 1007
		,loss => [{10,156},{1,109200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(10082) -> 
	#{
		id => 10082
		,name => ?T("攻击比")
		,group_id => 1008
		,loss => [{10,180},{1,126000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(10092) -> 
	#{
		id => 10092
		,name => ?T("攻击比")
		,group_id => 1009
		,loss => [{10,204},{1,142800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(10102) -> 
	#{
		id => 10102
		,name => ?T("攻击比")
		,group_id => 1010
		,loss => [{10,252},{1,176400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(10112) -> 
	#{
		id => 10112
		,name => ?T("攻击比")
		,group_id => 1011
		,loss => [{10,300},{1,210000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(10122) -> 
	#{
		id => 10122
		,name => ?T("攻击比")
		,group_id => 1012
		,loss => [{10,348},{1,243600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(10132) -> 
	#{
		id => 10132
		,name => ?T("攻击比")
		,group_id => 1013
		,loss => [{10,396},{1,277200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(10142) -> 
	#{
		id => 10142
		,name => ?T("攻击比")
		,group_id => 1014
		,loss => [{10,444},{1,310800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(10152) -> 
	#{
		id => 10152
		,name => ?T("攻击比")
		,group_id => 1015
		,loss => [{10,492},{1,344400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(10162) -> 
	#{
		id => 10162
		,name => ?T("攻击比")
		,group_id => 1016
		,loss => [{10,540},{1,378000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(10172) -> 
	#{
		id => 10172
		,name => ?T("攻击比")
		,group_id => 1017
		,loss => [{10,588},{1,411600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(10182) -> 
	#{
		id => 10182
		,name => ?T("攻击比")
		,group_id => 1018
		,loss => [{10,636},{1,445200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(10192) -> 
	#{
		id => 10192
		,name => ?T("攻击比")
		,group_id => 1019
		,loss => [{10,684},{1,478800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(10202) -> 
	#{
		id => 10202
		,name => ?T("攻击比")
		,group_id => 1020
		,loss => [{10,756},{1,529200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(10212) -> 
	#{
		id => 10212
		,name => ?T("攻击比")
		,group_id => 1021
		,loss => [{10,828},{1,579600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(10222) -> 
	#{
		id => 10222
		,name => ?T("攻击比")
		,group_id => 1022
		,loss => [{10,900},{1,630000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(10232) -> 
	#{
		id => 10232
		,name => ?T("攻击比")
		,group_id => 1023
		,loss => [{10,972},{1,680400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(10242) -> 
	#{
		id => 10242
		,name => ?T("攻击比")
		,group_id => 1024
		,loss => [{10,1044},{1,730800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(10252) -> 
	#{
		id => 10252
		,name => ?T("攻击比")
		,group_id => 1025
		,loss => [{10,1116},{1,781200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(10262) -> 
	#{
		id => 10262
		,name => ?T("攻击比")
		,group_id => 1026
		,loss => [{10,1188},{1,831600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(10272) -> 
	#{
		id => 10272
		,name => ?T("攻击比")
		,group_id => 1027
		,loss => [{10,1260},{1,882000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(10282) -> 
	#{
		id => 10282
		,name => ?T("攻击比")
		,group_id => 1028
		,loss => [{10,1332},{1,932400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(10292) -> 
	#{
		id => 10292
		,name => ?T("攻击比")
		,group_id => 1029
		,loss => [{10,1404},{1,982800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(10302) -> 
	#{
		id => 10302
		,name => ?T("攻击比")
		,group_id => 1030
		,loss => [{10,1500},{1,1050000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(10312) -> 
	#{
		id => 10312
		,name => ?T("攻击比")
		,group_id => 1031
		,loss => [{10,1596},{1,1117200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(10322) -> 
	#{
		id => 10322
		,name => ?T("攻击比")
		,group_id => 1032
		,loss => [{10,1692},{1,1184400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(10332) -> 
	#{
		id => 10332
		,name => ?T("攻击比")
		,group_id => 1033
		,loss => [{10,1788},{1,1251600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(10342) -> 
	#{
		id => 10342
		,name => ?T("攻击比")
		,group_id => 1034
		,loss => [{10,1884},{1,1318800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(10352) -> 
	#{
		id => 10352
		,name => ?T("攻击比")
		,group_id => 1035
		,loss => [{10,1980},{1,1386000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(10362) -> 
	#{
		id => 10362
		,name => ?T("攻击比")
		,group_id => 1036
		,loss => [{10,2076},{1,1453200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(10372) -> 
	#{
		id => 10372
		,name => ?T("攻击比")
		,group_id => 1037
		,loss => [{10,2172},{1,1520400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(10382) -> 
	#{
		id => 10382
		,name => ?T("攻击比")
		,group_id => 1038
		,loss => [{10,2268},{1,1587600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(10392) -> 
	#{
		id => 10392
		,name => ?T("攻击比")
		,group_id => 1039
		,loss => [{10,2364},{1,1654800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(10402) -> 
	#{
		id => 10402
		,name => ?T("攻击比")
		,group_id => 1040
		,loss => [{10,2484},{1,1738800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(10013) -> 
	#{
		id => 10013
		,name => ?T("暴击")
		,group_id => 1001
		,loss => [{10,14},{1,8400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(10023) -> 
	#{
		id => 10023
		,name => ?T("暴击")
		,group_id => 1002
		,loss => [{10,42},{1,25200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(10033) -> 
	#{
		id => 10033
		,name => ?T("暴击")
		,group_id => 1003
		,loss => [{10,70},{1,42000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(10043) -> 
	#{
		id => 10043
		,name => ?T("暴击")
		,group_id => 1004
		,loss => [{10,98},{1,58800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(10053) -> 
	#{
		id => 10053
		,name => ?T("暴击")
		,group_id => 1005
		,loss => [{10,126},{1,75600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(10063) -> 
	#{
		id => 10063
		,name => ?T("暴击")
		,group_id => 1006
		,loss => [{10,154},{1,92400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(10073) -> 
	#{
		id => 10073
		,name => ?T("暴击")
		,group_id => 1007
		,loss => [{10,182},{1,109200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(10083) -> 
	#{
		id => 10083
		,name => ?T("暴击")
		,group_id => 1008
		,loss => [{10,210},{1,126000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(10093) -> 
	#{
		id => 10093
		,name => ?T("暴击")
		,group_id => 1009
		,loss => [{10,238},{1,142800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(10103) -> 
	#{
		id => 10103
		,name => ?T("暴击")
		,group_id => 1010
		,loss => [{10,294},{1,176400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(10113) -> 
	#{
		id => 10113
		,name => ?T("暴击")
		,group_id => 1011
		,loss => [{10,350},{1,210000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(10123) -> 
	#{
		id => 10123
		,name => ?T("暴击")
		,group_id => 1012
		,loss => [{10,406},{1,243600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(10133) -> 
	#{
		id => 10133
		,name => ?T("暴击")
		,group_id => 1013
		,loss => [{10,462},{1,277200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(10143) -> 
	#{
		id => 10143
		,name => ?T("暴击")
		,group_id => 1014
		,loss => [{10,518},{1,310800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(10153) -> 
	#{
		id => 10153
		,name => ?T("暴击")
		,group_id => 1015
		,loss => [{10,574},{1,344400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(10163) -> 
	#{
		id => 10163
		,name => ?T("暴击")
		,group_id => 1016
		,loss => [{10,630},{1,378000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(10173) -> 
	#{
		id => 10173
		,name => ?T("暴击")
		,group_id => 1017
		,loss => [{10,686},{1,411600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(10183) -> 
	#{
		id => 10183
		,name => ?T("暴击")
		,group_id => 1018
		,loss => [{10,742},{1,445200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(10193) -> 
	#{
		id => 10193
		,name => ?T("暴击")
		,group_id => 1019
		,loss => [{10,798},{1,478800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(10203) -> 
	#{
		id => 10203
		,name => ?T("暴击")
		,group_id => 1020
		,loss => [{10,882},{1,529200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(10213) -> 
	#{
		id => 10213
		,name => ?T("暴击")
		,group_id => 1021
		,loss => [{10,966},{1,579600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(10223) -> 
	#{
		id => 10223
		,name => ?T("暴击")
		,group_id => 1022
		,loss => [{10,1050},{1,630000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(10233) -> 
	#{
		id => 10233
		,name => ?T("暴击")
		,group_id => 1023
		,loss => [{10,1134},{1,680400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(10243) -> 
	#{
		id => 10243
		,name => ?T("暴击")
		,group_id => 1024
		,loss => [{10,1218},{1,730800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(10253) -> 
	#{
		id => 10253
		,name => ?T("暴击")
		,group_id => 1025
		,loss => [{10,1302},{1,781200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(10263) -> 
	#{
		id => 10263
		,name => ?T("暴击")
		,group_id => 1026
		,loss => [{10,1386},{1,831600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(10273) -> 
	#{
		id => 10273
		,name => ?T("暴击")
		,group_id => 1027
		,loss => [{10,1470},{1,882000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(10283) -> 
	#{
		id => 10283
		,name => ?T("暴击")
		,group_id => 1028
		,loss => [{10,1554},{1,932400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(10293) -> 
	#{
		id => 10293
		,name => ?T("暴击")
		,group_id => 1029
		,loss => [{10,1638},{1,982800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(10303) -> 
	#{
		id => 10303
		,name => ?T("暴击")
		,group_id => 1030
		,loss => [{10,1750},{1,1050000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(10313) -> 
	#{
		id => 10313
		,name => ?T("暴击")
		,group_id => 1031
		,loss => [{10,1862},{1,1117200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(10323) -> 
	#{
		id => 10323
		,name => ?T("暴击")
		,group_id => 1032
		,loss => [{10,1974},{1,1184400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(10333) -> 
	#{
		id => 10333
		,name => ?T("暴击")
		,group_id => 1033
		,loss => [{10,2086},{1,1251600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(10343) -> 
	#{
		id => 10343
		,name => ?T("暴击")
		,group_id => 1034
		,loss => [{10,2198},{1,1318800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(10353) -> 
	#{
		id => 10353
		,name => ?T("暴击")
		,group_id => 1035
		,loss => [{10,2310},{1,1386000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(10363) -> 
	#{
		id => 10363
		,name => ?T("暴击")
		,group_id => 1036
		,loss => [{10,2422},{1,1453200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(10373) -> 
	#{
		id => 10373
		,name => ?T("暴击")
		,group_id => 1037
		,loss => [{10,2534},{1,1520400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(10383) -> 
	#{
		id => 10383
		,name => ?T("暴击")
		,group_id => 1038
		,loss => [{10,2646},{1,1587600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(10393) -> 
	#{
		id => 10393
		,name => ?T("暴击")
		,group_id => 1039
		,loss => [{10,2758},{1,1654800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(10403) -> 
	#{
		id => 10403
		,name => ?T("暴击")
		,group_id => 1040
		,loss => [{10,2898},{1,1738800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(10014) -> 
	#{
		id => 10014
		,name => ?T("暴伤")
		,group_id => 1001
		,loss => [{10,16},{1,9600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 1
		,cond_all_lev => 0
	};
get(10024) -> 
	#{
		id => 10024
		,name => ?T("暴伤")
		,group_id => 1002
		,loss => [{10,48},{1,28800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 2
		,cond_all_lev => 0
	};
get(10034) -> 
	#{
		id => 10034
		,name => ?T("暴伤")
		,group_id => 1003
		,loss => [{10,80},{1,48000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 3
		,cond_all_lev => 0
	};
get(10044) -> 
	#{
		id => 10044
		,name => ?T("暴伤")
		,group_id => 1004
		,loss => [{10,112},{1,67200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 4
		,cond_all_lev => 0
	};
get(10054) -> 
	#{
		id => 10054
		,name => ?T("暴伤")
		,group_id => 1005
		,loss => [{10,144},{1,86400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 5
		,cond_all_lev => 0
	};
get(10064) -> 
	#{
		id => 10064
		,name => ?T("暴伤")
		,group_id => 1006
		,loss => [{10,176},{1,105600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 6
		,cond_all_lev => 0
	};
get(10074) -> 
	#{
		id => 10074
		,name => ?T("暴伤")
		,group_id => 1007
		,loss => [{10,208},{1,124800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 7
		,cond_all_lev => 0
	};
get(10084) -> 
	#{
		id => 10084
		,name => ?T("暴伤")
		,group_id => 1008
		,loss => [{10,240},{1,144000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 8
		,cond_all_lev => 0
	};
get(10094) -> 
	#{
		id => 10094
		,name => ?T("暴伤")
		,group_id => 1009
		,loss => [{10,272},{1,163200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 9
		,cond_all_lev => 0
	};
get(10104) -> 
	#{
		id => 10104
		,name => ?T("暴伤")
		,group_id => 1010
		,loss => [{10,336},{1,201600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 10
		,cond_all_lev => 0
	};
get(10114) -> 
	#{
		id => 10114
		,name => ?T("暴伤")
		,group_id => 1011
		,loss => [{10,400},{1,240000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 11
		,cond_all_lev => 1
	};
get(10124) -> 
	#{
		id => 10124
		,name => ?T("暴伤")
		,group_id => 1012
		,loss => [{10,464},{1,278400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 12
		,cond_all_lev => 2
	};
get(10134) -> 
	#{
		id => 10134
		,name => ?T("暴伤")
		,group_id => 1013
		,loss => [{10,528},{1,316800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 13
		,cond_all_lev => 3
	};
get(10144) -> 
	#{
		id => 10144
		,name => ?T("暴伤")
		,group_id => 1014
		,loss => [{10,592},{1,355200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 14
		,cond_all_lev => 4
	};
get(10154) -> 
	#{
		id => 10154
		,name => ?T("暴伤")
		,group_id => 1015
		,loss => [{10,656},{1,393600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 15
		,cond_all_lev => 5
	};
get(10164) -> 
	#{
		id => 10164
		,name => ?T("暴伤")
		,group_id => 1016
		,loss => [{10,720},{1,432000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 16
		,cond_all_lev => 6
	};
get(10174) -> 
	#{
		id => 10174
		,name => ?T("暴伤")
		,group_id => 1017
		,loss => [{10,784},{1,470400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 17
		,cond_all_lev => 7
	};
get(10184) -> 
	#{
		id => 10184
		,name => ?T("暴伤")
		,group_id => 1018
		,loss => [{10,848},{1,508800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 18
		,cond_all_lev => 8
	};
get(10194) -> 
	#{
		id => 10194
		,name => ?T("暴伤")
		,group_id => 1019
		,loss => [{10,912},{1,547200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 19
		,cond_all_lev => 9
	};
get(10204) -> 
	#{
		id => 10204
		,name => ?T("暴伤")
		,group_id => 1020
		,loss => [{10,1008},{1,604800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 20
		,cond_all_lev => 10
	};
get(10214) -> 
	#{
		id => 10214
		,name => ?T("暴伤")
		,group_id => 1021
		,loss => [{10,1104},{1,662400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 21
		,cond_all_lev => 11
	};
get(10224) -> 
	#{
		id => 10224
		,name => ?T("暴伤")
		,group_id => 1022
		,loss => [{10,1200},{1,720000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 22
		,cond_all_lev => 12
	};
get(10234) -> 
	#{
		id => 10234
		,name => ?T("暴伤")
		,group_id => 1023
		,loss => [{10,1296},{1,777600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 23
		,cond_all_lev => 13
	};
get(10244) -> 
	#{
		id => 10244
		,name => ?T("暴伤")
		,group_id => 1024
		,loss => [{10,1392},{1,835200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 24
		,cond_all_lev => 14
	};
get(10254) -> 
	#{
		id => 10254
		,name => ?T("暴伤")
		,group_id => 1025
		,loss => [{10,1488},{1,892800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 25
		,cond_all_lev => 15
	};
get(10264) -> 
	#{
		id => 10264
		,name => ?T("暴伤")
		,group_id => 1026
		,loss => [{10,1584},{1,950400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 26
		,cond_all_lev => 16
	};
get(10274) -> 
	#{
		id => 10274
		,name => ?T("暴伤")
		,group_id => 1027
		,loss => [{10,1680},{1,1008000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 27
		,cond_all_lev => 17
	};
get(10284) -> 
	#{
		id => 10284
		,name => ?T("暴伤")
		,group_id => 1028
		,loss => [{10,1776},{1,1065600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 28
		,cond_all_lev => 18
	};
get(10294) -> 
	#{
		id => 10294
		,name => ?T("暴伤")
		,group_id => 1029
		,loss => [{10,1872},{1,1123200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 29
		,cond_all_lev => 19
	};
get(10304) -> 
	#{
		id => 10304
		,name => ?T("暴伤")
		,group_id => 1030
		,loss => [{10,2000},{1,1200000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 30
		,cond_all_lev => 20
	};
get(10314) -> 
	#{
		id => 10314
		,name => ?T("暴伤")
		,group_id => 1031
		,loss => [{10,2128},{1,1276800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 31
		,cond_all_lev => 21
	};
get(10324) -> 
	#{
		id => 10324
		,name => ?T("暴伤")
		,group_id => 1032
		,loss => [{10,2256},{1,1353600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 32
		,cond_all_lev => 22
	};
get(10334) -> 
	#{
		id => 10334
		,name => ?T("暴伤")
		,group_id => 1033
		,loss => [{10,2384},{1,1430400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 33
		,cond_all_lev => 23
	};
get(10344) -> 
	#{
		id => 10344
		,name => ?T("暴伤")
		,group_id => 1034
		,loss => [{10,2512},{1,1507200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 34
		,cond_all_lev => 24
	};
get(10354) -> 
	#{
		id => 10354
		,name => ?T("暴伤")
		,group_id => 1035
		,loss => [{10,2640},{1,1584000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 35
		,cond_all_lev => 25
	};
get(10364) -> 
	#{
		id => 10364
		,name => ?T("暴伤")
		,group_id => 1036
		,loss => [{10,2768},{1,1660800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 36
		,cond_all_lev => 26
	};
get(10374) -> 
	#{
		id => 10374
		,name => ?T("暴伤")
		,group_id => 1037
		,loss => [{10,2896},{1,1737600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 37
		,cond_all_lev => 27
	};
get(10384) -> 
	#{
		id => 10384
		,name => ?T("暴伤")
		,group_id => 1038
		,loss => [{10,3024},{1,1814400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 38
		,cond_all_lev => 28
	};
get(10394) -> 
	#{
		id => 10394
		,name => ?T("暴伤")
		,group_id => 1039
		,loss => [{10,3152},{1,1891200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 39
		,cond_all_lev => 29
	};
get(10404) -> 
	#{
		id => 10404
		,name => ?T("暴伤")
		,group_id => 1040
		,loss => [{10,3312},{1,1987200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 40
		,cond_all_lev => 30
	};
get(10015) -> 
	#{
		id => 10015
		,name => ?T("速度")
		,group_id => 1001
		,loss => [{10,18},{1,10800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 1
		,cond_all_lev => 0
	};
get(10025) -> 
	#{
		id => 10025
		,name => ?T("速度")
		,group_id => 1002
		,loss => [{10,54},{1,32400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 2
		,cond_all_lev => 0
	};
get(10035) -> 
	#{
		id => 10035
		,name => ?T("速度")
		,group_id => 1003
		,loss => [{10,90},{1,54000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 3
		,cond_all_lev => 0
	};
get(10045) -> 
	#{
		id => 10045
		,name => ?T("速度")
		,group_id => 1004
		,loss => [{10,126},{1,75600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 4
		,cond_all_lev => 0
	};
get(10055) -> 
	#{
		id => 10055
		,name => ?T("速度")
		,group_id => 1005
		,loss => [{10,162},{1,97200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 5
		,cond_all_lev => 0
	};
get(10065) -> 
	#{
		id => 10065
		,name => ?T("速度")
		,group_id => 1006
		,loss => [{10,198},{1,118800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 6
		,cond_all_lev => 0
	};
get(10075) -> 
	#{
		id => 10075
		,name => ?T("速度")
		,group_id => 1007
		,loss => [{10,234},{1,140400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 7
		,cond_all_lev => 0
	};
get(10085) -> 
	#{
		id => 10085
		,name => ?T("速度")
		,group_id => 1008
		,loss => [{10,270},{1,162000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 8
		,cond_all_lev => 0
	};
get(10095) -> 
	#{
		id => 10095
		,name => ?T("速度")
		,group_id => 1009
		,loss => [{10,306},{1,183600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 9
		,cond_all_lev => 0
	};
get(10105) -> 
	#{
		id => 10105
		,name => ?T("速度")
		,group_id => 1010
		,loss => [{10,378},{1,226800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 10
		,cond_all_lev => 0
	};
get(10115) -> 
	#{
		id => 10115
		,name => ?T("速度")
		,group_id => 1011
		,loss => [{10,450},{1,270000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 11
		,cond_all_lev => 1
	};
get(10125) -> 
	#{
		id => 10125
		,name => ?T("速度")
		,group_id => 1012
		,loss => [{10,522},{1,313200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 12
		,cond_all_lev => 2
	};
get(10135) -> 
	#{
		id => 10135
		,name => ?T("速度")
		,group_id => 1013
		,loss => [{10,594},{1,356400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 13
		,cond_all_lev => 3
	};
get(10145) -> 
	#{
		id => 10145
		,name => ?T("速度")
		,group_id => 1014
		,loss => [{10,666},{1,399600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 14
		,cond_all_lev => 4
	};
get(10155) -> 
	#{
		id => 10155
		,name => ?T("速度")
		,group_id => 1015
		,loss => [{10,738},{1,442800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 15
		,cond_all_lev => 5
	};
get(10165) -> 
	#{
		id => 10165
		,name => ?T("速度")
		,group_id => 1016
		,loss => [{10,810},{1,486000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 16
		,cond_all_lev => 6
	};
get(10175) -> 
	#{
		id => 10175
		,name => ?T("速度")
		,group_id => 1017
		,loss => [{10,882},{1,529200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 17
		,cond_all_lev => 7
	};
get(10185) -> 
	#{
		id => 10185
		,name => ?T("速度")
		,group_id => 1018
		,loss => [{10,954},{1,572400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 18
		,cond_all_lev => 8
	};
get(10195) -> 
	#{
		id => 10195
		,name => ?T("速度")
		,group_id => 1019
		,loss => [{10,1026},{1,615600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 19
		,cond_all_lev => 9
	};
get(10205) -> 
	#{
		id => 10205
		,name => ?T("速度")
		,group_id => 1020
		,loss => [{10,1134},{1,680400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 20
		,cond_all_lev => 10
	};
get(10215) -> 
	#{
		id => 10215
		,name => ?T("速度")
		,group_id => 1021
		,loss => [{10,1242},{1,745200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 21
		,cond_all_lev => 11
	};
get(10225) -> 
	#{
		id => 10225
		,name => ?T("速度")
		,group_id => 1022
		,loss => [{10,1350},{1,810000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 22
		,cond_all_lev => 12
	};
get(10235) -> 
	#{
		id => 10235
		,name => ?T("速度")
		,group_id => 1023
		,loss => [{10,1458},{1,874800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 23
		,cond_all_lev => 13
	};
get(10245) -> 
	#{
		id => 10245
		,name => ?T("速度")
		,group_id => 1024
		,loss => [{10,1566},{1,939600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 24
		,cond_all_lev => 14
	};
get(10255) -> 
	#{
		id => 10255
		,name => ?T("速度")
		,group_id => 1025
		,loss => [{10,1674},{1,1004400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 25
		,cond_all_lev => 15
	};
get(10265) -> 
	#{
		id => 10265
		,name => ?T("速度")
		,group_id => 1026
		,loss => [{10,1782},{1,1069200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 26
		,cond_all_lev => 16
	};
get(10275) -> 
	#{
		id => 10275
		,name => ?T("速度")
		,group_id => 1027
		,loss => [{10,1890},{1,1134000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 27
		,cond_all_lev => 17
	};
get(10285) -> 
	#{
		id => 10285
		,name => ?T("速度")
		,group_id => 1028
		,loss => [{10,1998},{1,1198800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 28
		,cond_all_lev => 18
	};
get(10295) -> 
	#{
		id => 10295
		,name => ?T("速度")
		,group_id => 1029
		,loss => [{10,2106},{1,1263600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 29
		,cond_all_lev => 19
	};
get(10305) -> 
	#{
		id => 10305
		,name => ?T("速度")
		,group_id => 1030
		,loss => [{10,2250},{1,1350000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 30
		,cond_all_lev => 20
	};
get(10315) -> 
	#{
		id => 10315
		,name => ?T("速度")
		,group_id => 1031
		,loss => [{10,2394},{1,1436400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 31
		,cond_all_lev => 21
	};
get(10325) -> 
	#{
		id => 10325
		,name => ?T("速度")
		,group_id => 1032
		,loss => [{10,2538},{1,1522800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 32
		,cond_all_lev => 22
	};
get(10335) -> 
	#{
		id => 10335
		,name => ?T("速度")
		,group_id => 1033
		,loss => [{10,2682},{1,1609200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 33
		,cond_all_lev => 23
	};
get(10345) -> 
	#{
		id => 10345
		,name => ?T("速度")
		,group_id => 1034
		,loss => [{10,2826},{1,1695600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 34
		,cond_all_lev => 24
	};
get(10355) -> 
	#{
		id => 10355
		,name => ?T("速度")
		,group_id => 1035
		,loss => [{10,2970},{1,1782000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 35
		,cond_all_lev => 25
	};
get(10365) -> 
	#{
		id => 10365
		,name => ?T("速度")
		,group_id => 1036
		,loss => [{10,3114},{1,1868400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 36
		,cond_all_lev => 26
	};
get(10375) -> 
	#{
		id => 10375
		,name => ?T("速度")
		,group_id => 1037
		,loss => [{10,3258},{1,1954800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 37
		,cond_all_lev => 27
	};
get(10385) -> 
	#{
		id => 10385
		,name => ?T("速度")
		,group_id => 1038
		,loss => [{10,3402},{1,2041200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 38
		,cond_all_lev => 28
	};
get(10395) -> 
	#{
		id => 10395
		,name => ?T("速度")
		,group_id => 1039
		,loss => [{10,3546},{1,2127600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 39
		,cond_all_lev => 29
	};
get(10405) -> 
	#{
		id => 10405
		,name => ?T("速度")
		,group_id => 1040
		,loss => [{10,3726},{1,2235600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 40
		,cond_all_lev => 30
	};
get(10016) -> 
	#{
		id => 10016
		,name => ?T("伤害加成")
		,group_id => 1001
		,loss => [{10,20},{1,12000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(10026) -> 
	#{
		id => 10026
		,name => ?T("伤害加成")
		,group_id => 1002
		,loss => [{10,60},{1,36000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(10036) -> 
	#{
		id => 10036
		,name => ?T("伤害加成")
		,group_id => 1003
		,loss => [{10,100},{1,60000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(10046) -> 
	#{
		id => 10046
		,name => ?T("伤害加成")
		,group_id => 1004
		,loss => [{10,140},{1,84000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(10056) -> 
	#{
		id => 10056
		,name => ?T("伤害加成")
		,group_id => 1005
		,loss => [{10,180},{1,108000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(10066) -> 
	#{
		id => 10066
		,name => ?T("伤害加成")
		,group_id => 1006
		,loss => [{10,220},{1,132000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(10076) -> 
	#{
		id => 10076
		,name => ?T("伤害加成")
		,group_id => 1007
		,loss => [{10,260},{1,156000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(10086) -> 
	#{
		id => 10086
		,name => ?T("伤害加成")
		,group_id => 1008
		,loss => [{10,300},{1,180000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(10096) -> 
	#{
		id => 10096
		,name => ?T("伤害加成")
		,group_id => 1009
		,loss => [{10,340},{1,204000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(10106) -> 
	#{
		id => 10106
		,name => ?T("伤害加成")
		,group_id => 1010
		,loss => [{10,420},{1,252000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(10116) -> 
	#{
		id => 10116
		,name => ?T("伤害加成")
		,group_id => 1011
		,loss => [{10,500},{1,300000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(10126) -> 
	#{
		id => 10126
		,name => ?T("伤害加成")
		,group_id => 1012
		,loss => [{10,580},{1,348000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(10136) -> 
	#{
		id => 10136
		,name => ?T("伤害加成")
		,group_id => 1013
		,loss => [{10,660},{1,396000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(10146) -> 
	#{
		id => 10146
		,name => ?T("伤害加成")
		,group_id => 1014
		,loss => [{10,740},{1,444000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(10156) -> 
	#{
		id => 10156
		,name => ?T("伤害加成")
		,group_id => 1015
		,loss => [{10,820},{1,492000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(10166) -> 
	#{
		id => 10166
		,name => ?T("伤害加成")
		,group_id => 1016
		,loss => [{10,900},{1,540000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(10176) -> 
	#{
		id => 10176
		,name => ?T("伤害加成")
		,group_id => 1017
		,loss => [{10,980},{1,588000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(10186) -> 
	#{
		id => 10186
		,name => ?T("伤害加成")
		,group_id => 1018
		,loss => [{10,1060},{1,636000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(10196) -> 
	#{
		id => 10196
		,name => ?T("伤害加成")
		,group_id => 1019
		,loss => [{10,1140},{1,684000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(10206) -> 
	#{
		id => 10206
		,name => ?T("伤害加成")
		,group_id => 1020
		,loss => [{10,1260},{1,756000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(10216) -> 
	#{
		id => 10216
		,name => ?T("伤害加成")
		,group_id => 1021
		,loss => [{10,1380},{1,828000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(10226) -> 
	#{
		id => 10226
		,name => ?T("伤害加成")
		,group_id => 1022
		,loss => [{10,1500},{1,900000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(10236) -> 
	#{
		id => 10236
		,name => ?T("伤害加成")
		,group_id => 1023
		,loss => [{10,1620},{1,972000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(10246) -> 
	#{
		id => 10246
		,name => ?T("伤害加成")
		,group_id => 1024
		,loss => [{10,1740},{1,1044000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(10256) -> 
	#{
		id => 10256
		,name => ?T("伤害加成")
		,group_id => 1025
		,loss => [{10,1860},{1,1116000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(10266) -> 
	#{
		id => 10266
		,name => ?T("伤害加成")
		,group_id => 1026
		,loss => [{10,1980},{1,1188000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(10276) -> 
	#{
		id => 10276
		,name => ?T("伤害加成")
		,group_id => 1027
		,loss => [{10,2100},{1,1260000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(10286) -> 
	#{
		id => 10286
		,name => ?T("伤害加成")
		,group_id => 1028
		,loss => [{10,2220},{1,1332000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(10296) -> 
	#{
		id => 10296
		,name => ?T("伤害加成")
		,group_id => 1029
		,loss => [{10,2340},{1,1404000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(10306) -> 
	#{
		id => 10306
		,name => ?T("伤害加成")
		,group_id => 1030
		,loss => [{10,2500},{1,1500000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(10316) -> 
	#{
		id => 10316
		,name => ?T("伤害加成")
		,group_id => 1031
		,loss => [{10,2660},{1,1596000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(10326) -> 
	#{
		id => 10326
		,name => ?T("伤害加成")
		,group_id => 1032
		,loss => [{10,2820},{1,1692000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(10336) -> 
	#{
		id => 10336
		,name => ?T("伤害加成")
		,group_id => 1033
		,loss => [{10,2980},{1,1788000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(10346) -> 
	#{
		id => 10346
		,name => ?T("伤害加成")
		,group_id => 1034
		,loss => [{10,3140},{1,1884000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(10356) -> 
	#{
		id => 10356
		,name => ?T("伤害加成")
		,group_id => 1035
		,loss => [{10,3300},{1,1980000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(10366) -> 
	#{
		id => 10366
		,name => ?T("伤害加成")
		,group_id => 1036
		,loss => [{10,3460},{1,2076000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(10376) -> 
	#{
		id => 10376
		,name => ?T("伤害加成")
		,group_id => 1037
		,loss => [{10,3620},{1,2172000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(10386) -> 
	#{
		id => 10386
		,name => ?T("伤害加成")
		,group_id => 1038
		,loss => [{10,3780},{1,2268000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(10396) -> 
	#{
		id => 10396
		,name => ?T("伤害加成")
		,group_id => 1039
		,loss => [{10,3940},{1,2364000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(10406) -> 
	#{
		id => 10406
		,name => ?T("伤害加成")
		,group_id => 1040
		,loss => [{10,4140},{1,2484000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(20011) -> 
	#{
		id => 20011
		,name => ?T("气血比")
		,group_id => 2001
		,loss => [{10,10},{1,6000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(20021) -> 
	#{
		id => 20021
		,name => ?T("气血比")
		,group_id => 2002
		,loss => [{10,30},{1,18000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(20031) -> 
	#{
		id => 20031
		,name => ?T("气血比")
		,group_id => 2003
		,loss => [{10,50},{1,30000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(20041) -> 
	#{
		id => 20041
		,name => ?T("气血比")
		,group_id => 2004
		,loss => [{10,70},{1,42000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(20051) -> 
	#{
		id => 20051
		,name => ?T("气血比")
		,group_id => 2005
		,loss => [{10,90},{1,54000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(20061) -> 
	#{
		id => 20061
		,name => ?T("气血比")
		,group_id => 2006
		,loss => [{10,110},{1,66000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(20071) -> 
	#{
		id => 20071
		,name => ?T("气血比")
		,group_id => 2007
		,loss => [{10,130},{1,78000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(20081) -> 
	#{
		id => 20081
		,name => ?T("气血比")
		,group_id => 2008
		,loss => [{10,150},{1,90000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(20091) -> 
	#{
		id => 20091
		,name => ?T("气血比")
		,group_id => 2009
		,loss => [{10,170},{1,102000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(20101) -> 
	#{
		id => 20101
		,name => ?T("气血比")
		,group_id => 2010
		,loss => [{10,210},{1,126000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(20111) -> 
	#{
		id => 20111
		,name => ?T("气血比")
		,group_id => 2011
		,loss => [{10,250},{1,150000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(20121) -> 
	#{
		id => 20121
		,name => ?T("气血比")
		,group_id => 2012
		,loss => [{10,290},{1,174000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(20131) -> 
	#{
		id => 20131
		,name => ?T("气血比")
		,group_id => 2013
		,loss => [{10,330},{1,198000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(20141) -> 
	#{
		id => 20141
		,name => ?T("气血比")
		,group_id => 2014
		,loss => [{10,370},{1,222000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(20151) -> 
	#{
		id => 20151
		,name => ?T("气血比")
		,group_id => 2015
		,loss => [{10,410},{1,246000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(20161) -> 
	#{
		id => 20161
		,name => ?T("气血比")
		,group_id => 2016
		,loss => [{10,450},{1,270000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(20171) -> 
	#{
		id => 20171
		,name => ?T("气血比")
		,group_id => 2017
		,loss => [{10,490},{1,294000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(20181) -> 
	#{
		id => 20181
		,name => ?T("气血比")
		,group_id => 2018
		,loss => [{10,530},{1,318000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(20191) -> 
	#{
		id => 20191
		,name => ?T("气血比")
		,group_id => 2019
		,loss => [{10,570},{1,342000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(20201) -> 
	#{
		id => 20201
		,name => ?T("气血比")
		,group_id => 2020
		,loss => [{10,630},{1,378000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(20211) -> 
	#{
		id => 20211
		,name => ?T("气血比")
		,group_id => 2021
		,loss => [{10,690},{1,414000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(20221) -> 
	#{
		id => 20221
		,name => ?T("气血比")
		,group_id => 2022
		,loss => [{10,750},{1,450000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(20231) -> 
	#{
		id => 20231
		,name => ?T("气血比")
		,group_id => 2023
		,loss => [{10,810},{1,486000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(20241) -> 
	#{
		id => 20241
		,name => ?T("气血比")
		,group_id => 2024
		,loss => [{10,870},{1,522000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(20251) -> 
	#{
		id => 20251
		,name => ?T("气血比")
		,group_id => 2025
		,loss => [{10,930},{1,558000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(20261) -> 
	#{
		id => 20261
		,name => ?T("气血比")
		,group_id => 2026
		,loss => [{10,990},{1,594000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(20271) -> 
	#{
		id => 20271
		,name => ?T("气血比")
		,group_id => 2027
		,loss => [{10,1050},{1,630000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(20281) -> 
	#{
		id => 20281
		,name => ?T("气血比")
		,group_id => 2028
		,loss => [{10,1110},{1,666000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(20291) -> 
	#{
		id => 20291
		,name => ?T("气血比")
		,group_id => 2029
		,loss => [{10,1170},{1,702000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(20301) -> 
	#{
		id => 20301
		,name => ?T("气血比")
		,group_id => 2030
		,loss => [{10,1250},{1,750000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(20311) -> 
	#{
		id => 20311
		,name => ?T("气血比")
		,group_id => 2031
		,loss => [{10,1330},{1,798000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(20321) -> 
	#{
		id => 20321
		,name => ?T("气血比")
		,group_id => 2032
		,loss => [{10,1410},{1,846000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(20331) -> 
	#{
		id => 20331
		,name => ?T("气血比")
		,group_id => 2033
		,loss => [{10,1490},{1,894000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(20341) -> 
	#{
		id => 20341
		,name => ?T("气血比")
		,group_id => 2034
		,loss => [{10,1570},{1,942000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(20351) -> 
	#{
		id => 20351
		,name => ?T("气血比")
		,group_id => 2035
		,loss => [{10,1650},{1,990000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(20361) -> 
	#{
		id => 20361
		,name => ?T("气血比")
		,group_id => 2036
		,loss => [{10,1730},{1,1038000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(20371) -> 
	#{
		id => 20371
		,name => ?T("气血比")
		,group_id => 2037
		,loss => [{10,1810},{1,1086000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(20381) -> 
	#{
		id => 20381
		,name => ?T("气血比")
		,group_id => 2038
		,loss => [{10,1890},{1,1134000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(20391) -> 
	#{
		id => 20391
		,name => ?T("气血比")
		,group_id => 2039
		,loss => [{10,1970},{1,1182000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(20401) -> 
	#{
		id => 20401
		,name => ?T("气血比")
		,group_id => 2040
		,loss => [{10,2070},{1,1242000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(20012) -> 
	#{
		id => 20012
		,name => ?T("攻击比")
		,group_id => 2001
		,loss => [{10,12},{1,8400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(20022) -> 
	#{
		id => 20022
		,name => ?T("攻击比")
		,group_id => 2002
		,loss => [{10,36},{1,25200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(20032) -> 
	#{
		id => 20032
		,name => ?T("攻击比")
		,group_id => 2003
		,loss => [{10,60},{1,42000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(20042) -> 
	#{
		id => 20042
		,name => ?T("攻击比")
		,group_id => 2004
		,loss => [{10,84},{1,58800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(20052) -> 
	#{
		id => 20052
		,name => ?T("攻击比")
		,group_id => 2005
		,loss => [{10,108},{1,75600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(20062) -> 
	#{
		id => 20062
		,name => ?T("攻击比")
		,group_id => 2006
		,loss => [{10,132},{1,92400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(20072) -> 
	#{
		id => 20072
		,name => ?T("攻击比")
		,group_id => 2007
		,loss => [{10,156},{1,109200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(20082) -> 
	#{
		id => 20082
		,name => ?T("攻击比")
		,group_id => 2008
		,loss => [{10,180},{1,126000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(20092) -> 
	#{
		id => 20092
		,name => ?T("攻击比")
		,group_id => 2009
		,loss => [{10,204},{1,142800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(20102) -> 
	#{
		id => 20102
		,name => ?T("攻击比")
		,group_id => 2010
		,loss => [{10,252},{1,176400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(20112) -> 
	#{
		id => 20112
		,name => ?T("攻击比")
		,group_id => 2011
		,loss => [{10,300},{1,210000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(20122) -> 
	#{
		id => 20122
		,name => ?T("攻击比")
		,group_id => 2012
		,loss => [{10,348},{1,243600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(20132) -> 
	#{
		id => 20132
		,name => ?T("攻击比")
		,group_id => 2013
		,loss => [{10,396},{1,277200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(20142) -> 
	#{
		id => 20142
		,name => ?T("攻击比")
		,group_id => 2014
		,loss => [{10,444},{1,310800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(20152) -> 
	#{
		id => 20152
		,name => ?T("攻击比")
		,group_id => 2015
		,loss => [{10,492},{1,344400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(20162) -> 
	#{
		id => 20162
		,name => ?T("攻击比")
		,group_id => 2016
		,loss => [{10,540},{1,378000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(20172) -> 
	#{
		id => 20172
		,name => ?T("攻击比")
		,group_id => 2017
		,loss => [{10,588},{1,411600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(20182) -> 
	#{
		id => 20182
		,name => ?T("攻击比")
		,group_id => 2018
		,loss => [{10,636},{1,445200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(20192) -> 
	#{
		id => 20192
		,name => ?T("攻击比")
		,group_id => 2019
		,loss => [{10,684},{1,478800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(20202) -> 
	#{
		id => 20202
		,name => ?T("攻击比")
		,group_id => 2020
		,loss => [{10,756},{1,529200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(20212) -> 
	#{
		id => 20212
		,name => ?T("攻击比")
		,group_id => 2021
		,loss => [{10,828},{1,579600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(20222) -> 
	#{
		id => 20222
		,name => ?T("攻击比")
		,group_id => 2022
		,loss => [{10,900},{1,630000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(20232) -> 
	#{
		id => 20232
		,name => ?T("攻击比")
		,group_id => 2023
		,loss => [{10,972},{1,680400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(20242) -> 
	#{
		id => 20242
		,name => ?T("攻击比")
		,group_id => 2024
		,loss => [{10,1044},{1,730800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(20252) -> 
	#{
		id => 20252
		,name => ?T("攻击比")
		,group_id => 2025
		,loss => [{10,1116},{1,781200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(20262) -> 
	#{
		id => 20262
		,name => ?T("攻击比")
		,group_id => 2026
		,loss => [{10,1188},{1,831600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(20272) -> 
	#{
		id => 20272
		,name => ?T("攻击比")
		,group_id => 2027
		,loss => [{10,1260},{1,882000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(20282) -> 
	#{
		id => 20282
		,name => ?T("攻击比")
		,group_id => 2028
		,loss => [{10,1332},{1,932400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(20292) -> 
	#{
		id => 20292
		,name => ?T("攻击比")
		,group_id => 2029
		,loss => [{10,1404},{1,982800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(20302) -> 
	#{
		id => 20302
		,name => ?T("攻击比")
		,group_id => 2030
		,loss => [{10,1500},{1,1050000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(20312) -> 
	#{
		id => 20312
		,name => ?T("攻击比")
		,group_id => 2031
		,loss => [{10,1596},{1,1117200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(20322) -> 
	#{
		id => 20322
		,name => ?T("攻击比")
		,group_id => 2032
		,loss => [{10,1692},{1,1184400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(20332) -> 
	#{
		id => 20332
		,name => ?T("攻击比")
		,group_id => 2033
		,loss => [{10,1788},{1,1251600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(20342) -> 
	#{
		id => 20342
		,name => ?T("攻击比")
		,group_id => 2034
		,loss => [{10,1884},{1,1318800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(20352) -> 
	#{
		id => 20352
		,name => ?T("攻击比")
		,group_id => 2035
		,loss => [{10,1980},{1,1386000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(20362) -> 
	#{
		id => 20362
		,name => ?T("攻击比")
		,group_id => 2036
		,loss => [{10,2076},{1,1453200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(20372) -> 
	#{
		id => 20372
		,name => ?T("攻击比")
		,group_id => 2037
		,loss => [{10,2172},{1,1520400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(20382) -> 
	#{
		id => 20382
		,name => ?T("攻击比")
		,group_id => 2038
		,loss => [{10,2268},{1,1587600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(20392) -> 
	#{
		id => 20392
		,name => ?T("攻击比")
		,group_id => 2039
		,loss => [{10,2364},{1,1654800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(20402) -> 
	#{
		id => 20402
		,name => ?T("攻击比")
		,group_id => 2040
		,loss => [{10,2484},{1,1738800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(20013) -> 
	#{
		id => 20013
		,name => ?T("暴击")
		,group_id => 2001
		,loss => [{10,14},{1,8400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(20023) -> 
	#{
		id => 20023
		,name => ?T("暴击")
		,group_id => 2002
		,loss => [{10,42},{1,25200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(20033) -> 
	#{
		id => 20033
		,name => ?T("暴击")
		,group_id => 2003
		,loss => [{10,70},{1,42000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(20043) -> 
	#{
		id => 20043
		,name => ?T("暴击")
		,group_id => 2004
		,loss => [{10,98},{1,58800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(20053) -> 
	#{
		id => 20053
		,name => ?T("暴击")
		,group_id => 2005
		,loss => [{10,126},{1,75600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(20063) -> 
	#{
		id => 20063
		,name => ?T("暴击")
		,group_id => 2006
		,loss => [{10,154},{1,92400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(20073) -> 
	#{
		id => 20073
		,name => ?T("暴击")
		,group_id => 2007
		,loss => [{10,182},{1,109200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(20083) -> 
	#{
		id => 20083
		,name => ?T("暴击")
		,group_id => 2008
		,loss => [{10,210},{1,126000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(20093) -> 
	#{
		id => 20093
		,name => ?T("暴击")
		,group_id => 2009
		,loss => [{10,238},{1,142800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(20103) -> 
	#{
		id => 20103
		,name => ?T("暴击")
		,group_id => 2010
		,loss => [{10,294},{1,176400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(20113) -> 
	#{
		id => 20113
		,name => ?T("暴击")
		,group_id => 2011
		,loss => [{10,350},{1,210000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(20123) -> 
	#{
		id => 20123
		,name => ?T("暴击")
		,group_id => 2012
		,loss => [{10,406},{1,243600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(20133) -> 
	#{
		id => 20133
		,name => ?T("暴击")
		,group_id => 2013
		,loss => [{10,462},{1,277200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(20143) -> 
	#{
		id => 20143
		,name => ?T("暴击")
		,group_id => 2014
		,loss => [{10,518},{1,310800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(20153) -> 
	#{
		id => 20153
		,name => ?T("暴击")
		,group_id => 2015
		,loss => [{10,574},{1,344400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(20163) -> 
	#{
		id => 20163
		,name => ?T("暴击")
		,group_id => 2016
		,loss => [{10,630},{1,378000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(20173) -> 
	#{
		id => 20173
		,name => ?T("暴击")
		,group_id => 2017
		,loss => [{10,686},{1,411600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(20183) -> 
	#{
		id => 20183
		,name => ?T("暴击")
		,group_id => 2018
		,loss => [{10,742},{1,445200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(20193) -> 
	#{
		id => 20193
		,name => ?T("暴击")
		,group_id => 2019
		,loss => [{10,798},{1,478800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(20203) -> 
	#{
		id => 20203
		,name => ?T("暴击")
		,group_id => 2020
		,loss => [{10,882},{1,529200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(20213) -> 
	#{
		id => 20213
		,name => ?T("暴击")
		,group_id => 2021
		,loss => [{10,966},{1,579600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(20223) -> 
	#{
		id => 20223
		,name => ?T("暴击")
		,group_id => 2022
		,loss => [{10,1050},{1,630000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(20233) -> 
	#{
		id => 20233
		,name => ?T("暴击")
		,group_id => 2023
		,loss => [{10,1134},{1,680400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(20243) -> 
	#{
		id => 20243
		,name => ?T("暴击")
		,group_id => 2024
		,loss => [{10,1218},{1,730800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(20253) -> 
	#{
		id => 20253
		,name => ?T("暴击")
		,group_id => 2025
		,loss => [{10,1302},{1,781200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(20263) -> 
	#{
		id => 20263
		,name => ?T("暴击")
		,group_id => 2026
		,loss => [{10,1386},{1,831600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(20273) -> 
	#{
		id => 20273
		,name => ?T("暴击")
		,group_id => 2027
		,loss => [{10,1470},{1,882000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(20283) -> 
	#{
		id => 20283
		,name => ?T("暴击")
		,group_id => 2028
		,loss => [{10,1554},{1,932400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(20293) -> 
	#{
		id => 20293
		,name => ?T("暴击")
		,group_id => 2029
		,loss => [{10,1638},{1,982800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(20303) -> 
	#{
		id => 20303
		,name => ?T("暴击")
		,group_id => 2030
		,loss => [{10,1750},{1,1050000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(20313) -> 
	#{
		id => 20313
		,name => ?T("暴击")
		,group_id => 2031
		,loss => [{10,1862},{1,1117200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(20323) -> 
	#{
		id => 20323
		,name => ?T("暴击")
		,group_id => 2032
		,loss => [{10,1974},{1,1184400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(20333) -> 
	#{
		id => 20333
		,name => ?T("暴击")
		,group_id => 2033
		,loss => [{10,2086},{1,1251600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(20343) -> 
	#{
		id => 20343
		,name => ?T("暴击")
		,group_id => 2034
		,loss => [{10,2198},{1,1318800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(20353) -> 
	#{
		id => 20353
		,name => ?T("暴击")
		,group_id => 2035
		,loss => [{10,2310},{1,1386000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(20363) -> 
	#{
		id => 20363
		,name => ?T("暴击")
		,group_id => 2036
		,loss => [{10,2422},{1,1453200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(20373) -> 
	#{
		id => 20373
		,name => ?T("暴击")
		,group_id => 2037
		,loss => [{10,2534},{1,1520400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(20383) -> 
	#{
		id => 20383
		,name => ?T("暴击")
		,group_id => 2038
		,loss => [{10,2646},{1,1587600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(20393) -> 
	#{
		id => 20393
		,name => ?T("暴击")
		,group_id => 2039
		,loss => [{10,2758},{1,1654800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(20403) -> 
	#{
		id => 20403
		,name => ?T("暴击")
		,group_id => 2040
		,loss => [{10,2898},{1,1738800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{crit_rate,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(20014) -> 
	#{
		id => 20014
		,name => ?T("暴伤")
		,group_id => 2001
		,loss => [{10,16},{1,9600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 1
		,cond_all_lev => 0
	};
get(20024) -> 
	#{
		id => 20024
		,name => ?T("暴伤")
		,group_id => 2002
		,loss => [{10,48},{1,28800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 2
		,cond_all_lev => 0
	};
get(20034) -> 
	#{
		id => 20034
		,name => ?T("暴伤")
		,group_id => 2003
		,loss => [{10,80},{1,48000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 3
		,cond_all_lev => 0
	};
get(20044) -> 
	#{
		id => 20044
		,name => ?T("暴伤")
		,group_id => 2004
		,loss => [{10,112},{1,67200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 4
		,cond_all_lev => 0
	};
get(20054) -> 
	#{
		id => 20054
		,name => ?T("暴伤")
		,group_id => 2005
		,loss => [{10,144},{1,86400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 5
		,cond_all_lev => 0
	};
get(20064) -> 
	#{
		id => 20064
		,name => ?T("暴伤")
		,group_id => 2006
		,loss => [{10,176},{1,105600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 6
		,cond_all_lev => 0
	};
get(20074) -> 
	#{
		id => 20074
		,name => ?T("暴伤")
		,group_id => 2007
		,loss => [{10,208},{1,124800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 7
		,cond_all_lev => 0
	};
get(20084) -> 
	#{
		id => 20084
		,name => ?T("暴伤")
		,group_id => 2008
		,loss => [{10,240},{1,144000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 8
		,cond_all_lev => 0
	};
get(20094) -> 
	#{
		id => 20094
		,name => ?T("暴伤")
		,group_id => 2009
		,loss => [{10,272},{1,163200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 9
		,cond_all_lev => 0
	};
get(20104) -> 
	#{
		id => 20104
		,name => ?T("暴伤")
		,group_id => 2010
		,loss => [{10,336},{1,201600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 10
		,cond_all_lev => 0
	};
get(20114) -> 
	#{
		id => 20114
		,name => ?T("暴伤")
		,group_id => 2011
		,loss => [{10,400},{1,240000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 11
		,cond_all_lev => 1
	};
get(20124) -> 
	#{
		id => 20124
		,name => ?T("暴伤")
		,group_id => 2012
		,loss => [{10,464},{1,278400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 12
		,cond_all_lev => 2
	};
get(20134) -> 
	#{
		id => 20134
		,name => ?T("暴伤")
		,group_id => 2013
		,loss => [{10,528},{1,316800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 13
		,cond_all_lev => 3
	};
get(20144) -> 
	#{
		id => 20144
		,name => ?T("暴伤")
		,group_id => 2014
		,loss => [{10,592},{1,355200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 14
		,cond_all_lev => 4
	};
get(20154) -> 
	#{
		id => 20154
		,name => ?T("暴伤")
		,group_id => 2015
		,loss => [{10,656},{1,393600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 15
		,cond_all_lev => 5
	};
get(20164) -> 
	#{
		id => 20164
		,name => ?T("暴伤")
		,group_id => 2016
		,loss => [{10,720},{1,432000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 16
		,cond_all_lev => 6
	};
get(20174) -> 
	#{
		id => 20174
		,name => ?T("暴伤")
		,group_id => 2017
		,loss => [{10,784},{1,470400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 17
		,cond_all_lev => 7
	};
get(20184) -> 
	#{
		id => 20184
		,name => ?T("暴伤")
		,group_id => 2018
		,loss => [{10,848},{1,508800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 18
		,cond_all_lev => 8
	};
get(20194) -> 
	#{
		id => 20194
		,name => ?T("暴伤")
		,group_id => 2019
		,loss => [{10,912},{1,547200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 19
		,cond_all_lev => 9
	};
get(20204) -> 
	#{
		id => 20204
		,name => ?T("暴伤")
		,group_id => 2020
		,loss => [{10,1008},{1,604800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 20
		,cond_all_lev => 10
	};
get(20214) -> 
	#{
		id => 20214
		,name => ?T("暴伤")
		,group_id => 2021
		,loss => [{10,1104},{1,662400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 21
		,cond_all_lev => 11
	};
get(20224) -> 
	#{
		id => 20224
		,name => ?T("暴伤")
		,group_id => 2022
		,loss => [{10,1200},{1,720000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 22
		,cond_all_lev => 12
	};
get(20234) -> 
	#{
		id => 20234
		,name => ?T("暴伤")
		,group_id => 2023
		,loss => [{10,1296},{1,777600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 23
		,cond_all_lev => 13
	};
get(20244) -> 
	#{
		id => 20244
		,name => ?T("暴伤")
		,group_id => 2024
		,loss => [{10,1392},{1,835200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 24
		,cond_all_lev => 14
	};
get(20254) -> 
	#{
		id => 20254
		,name => ?T("暴伤")
		,group_id => 2025
		,loss => [{10,1488},{1,892800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 25
		,cond_all_lev => 15
	};
get(20264) -> 
	#{
		id => 20264
		,name => ?T("暴伤")
		,group_id => 2026
		,loss => [{10,1584},{1,950400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 26
		,cond_all_lev => 16
	};
get(20274) -> 
	#{
		id => 20274
		,name => ?T("暴伤")
		,group_id => 2027
		,loss => [{10,1680},{1,1008000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 27
		,cond_all_lev => 17
	};
get(20284) -> 
	#{
		id => 20284
		,name => ?T("暴伤")
		,group_id => 2028
		,loss => [{10,1776},{1,1065600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 28
		,cond_all_lev => 18
	};
get(20294) -> 
	#{
		id => 20294
		,name => ?T("暴伤")
		,group_id => 2029
		,loss => [{10,1872},{1,1123200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 29
		,cond_all_lev => 19
	};
get(20304) -> 
	#{
		id => 20304
		,name => ?T("暴伤")
		,group_id => 2030
		,loss => [{10,2000},{1,1200000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 30
		,cond_all_lev => 20
	};
get(20314) -> 
	#{
		id => 20314
		,name => ?T("暴伤")
		,group_id => 2031
		,loss => [{10,2128},{1,1276800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 31
		,cond_all_lev => 21
	};
get(20324) -> 
	#{
		id => 20324
		,name => ?T("暴伤")
		,group_id => 2032
		,loss => [{10,2256},{1,1353600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 32
		,cond_all_lev => 22
	};
get(20334) -> 
	#{
		id => 20334
		,name => ?T("暴伤")
		,group_id => 2033
		,loss => [{10,2384},{1,1430400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 33
		,cond_all_lev => 23
	};
get(20344) -> 
	#{
		id => 20344
		,name => ?T("暴伤")
		,group_id => 2034
		,loss => [{10,2512},{1,1507200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 34
		,cond_all_lev => 24
	};
get(20354) -> 
	#{
		id => 20354
		,name => ?T("暴伤")
		,group_id => 2035
		,loss => [{10,2640},{1,1584000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 35
		,cond_all_lev => 25
	};
get(20364) -> 
	#{
		id => 20364
		,name => ?T("暴伤")
		,group_id => 2036
		,loss => [{10,2768},{1,1660800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 36
		,cond_all_lev => 26
	};
get(20374) -> 
	#{
		id => 20374
		,name => ?T("暴伤")
		,group_id => 2037
		,loss => [{10,2896},{1,1737600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 37
		,cond_all_lev => 27
	};
get(20384) -> 
	#{
		id => 20384
		,name => ?T("暴伤")
		,group_id => 2038
		,loss => [{10,3024},{1,1814400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 38
		,cond_all_lev => 28
	};
get(20394) -> 
	#{
		id => 20394
		,name => ?T("暴伤")
		,group_id => 2039
		,loss => [{10,3152},{1,1891200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 39
		,cond_all_lev => 29
	};
get(20404) -> 
	#{
		id => 20404
		,name => ?T("暴伤")
		,group_id => 2040
		,loss => [{10,3312},{1,1987200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{crit_ratio,10}]
		,lev => 40
		,cond_all_lev => 30
	};
get(20015) -> 
	#{
		id => 20015
		,name => ?T("速度")
		,group_id => 2001
		,loss => [{10,18},{1,10800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 1
		,cond_all_lev => 0
	};
get(20025) -> 
	#{
		id => 20025
		,name => ?T("速度")
		,group_id => 2002
		,loss => [{10,54},{1,32400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 2
		,cond_all_lev => 0
	};
get(20035) -> 
	#{
		id => 20035
		,name => ?T("速度")
		,group_id => 2003
		,loss => [{10,90},{1,54000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 3
		,cond_all_lev => 0
	};
get(20045) -> 
	#{
		id => 20045
		,name => ?T("速度")
		,group_id => 2004
		,loss => [{10,126},{1,75600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 4
		,cond_all_lev => 0
	};
get(20055) -> 
	#{
		id => 20055
		,name => ?T("速度")
		,group_id => 2005
		,loss => [{10,162},{1,97200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 5
		,cond_all_lev => 0
	};
get(20065) -> 
	#{
		id => 20065
		,name => ?T("速度")
		,group_id => 2006
		,loss => [{10,198},{1,118800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 6
		,cond_all_lev => 0
	};
get(20075) -> 
	#{
		id => 20075
		,name => ?T("速度")
		,group_id => 2007
		,loss => [{10,234},{1,140400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 7
		,cond_all_lev => 0
	};
get(20085) -> 
	#{
		id => 20085
		,name => ?T("速度")
		,group_id => 2008
		,loss => [{10,270},{1,162000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 8
		,cond_all_lev => 0
	};
get(20095) -> 
	#{
		id => 20095
		,name => ?T("速度")
		,group_id => 2009
		,loss => [{10,306},{1,183600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 9
		,cond_all_lev => 0
	};
get(20105) -> 
	#{
		id => 20105
		,name => ?T("速度")
		,group_id => 2010
		,loss => [{10,378},{1,226800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 10
		,cond_all_lev => 0
	};
get(20115) -> 
	#{
		id => 20115
		,name => ?T("速度")
		,group_id => 2011
		,loss => [{10,450},{1,270000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 11
		,cond_all_lev => 1
	};
get(20125) -> 
	#{
		id => 20125
		,name => ?T("速度")
		,group_id => 2012
		,loss => [{10,522},{1,313200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 12
		,cond_all_lev => 2
	};
get(20135) -> 
	#{
		id => 20135
		,name => ?T("速度")
		,group_id => 2013
		,loss => [{10,594},{1,356400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 13
		,cond_all_lev => 3
	};
get(20145) -> 
	#{
		id => 20145
		,name => ?T("速度")
		,group_id => 2014
		,loss => [{10,666},{1,399600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 14
		,cond_all_lev => 4
	};
get(20155) -> 
	#{
		id => 20155
		,name => ?T("速度")
		,group_id => 2015
		,loss => [{10,738},{1,442800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 15
		,cond_all_lev => 5
	};
get(20165) -> 
	#{
		id => 20165
		,name => ?T("速度")
		,group_id => 2016
		,loss => [{10,810},{1,486000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 16
		,cond_all_lev => 6
	};
get(20175) -> 
	#{
		id => 20175
		,name => ?T("速度")
		,group_id => 2017
		,loss => [{10,882},{1,529200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 17
		,cond_all_lev => 7
	};
get(20185) -> 
	#{
		id => 20185
		,name => ?T("速度")
		,group_id => 2018
		,loss => [{10,954},{1,572400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 18
		,cond_all_lev => 8
	};
get(20195) -> 
	#{
		id => 20195
		,name => ?T("速度")
		,group_id => 2019
		,loss => [{10,1026},{1,615600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 19
		,cond_all_lev => 9
	};
get(20205) -> 
	#{
		id => 20205
		,name => ?T("速度")
		,group_id => 2020
		,loss => [{10,1134},{1,680400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 20
		,cond_all_lev => 10
	};
get(20215) -> 
	#{
		id => 20215
		,name => ?T("速度")
		,group_id => 2021
		,loss => [{10,1242},{1,745200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 21
		,cond_all_lev => 11
	};
get(20225) -> 
	#{
		id => 20225
		,name => ?T("速度")
		,group_id => 2022
		,loss => [{10,1350},{1,810000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 22
		,cond_all_lev => 12
	};
get(20235) -> 
	#{
		id => 20235
		,name => ?T("速度")
		,group_id => 2023
		,loss => [{10,1458},{1,874800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 23
		,cond_all_lev => 13
	};
get(20245) -> 
	#{
		id => 20245
		,name => ?T("速度")
		,group_id => 2024
		,loss => [{10,1566},{1,939600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 24
		,cond_all_lev => 14
	};
get(20255) -> 
	#{
		id => 20255
		,name => ?T("速度")
		,group_id => 2025
		,loss => [{10,1674},{1,1004400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 25
		,cond_all_lev => 15
	};
get(20265) -> 
	#{
		id => 20265
		,name => ?T("速度")
		,group_id => 2026
		,loss => [{10,1782},{1,1069200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 26
		,cond_all_lev => 16
	};
get(20275) -> 
	#{
		id => 20275
		,name => ?T("速度")
		,group_id => 2027
		,loss => [{10,1890},{1,1134000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 27
		,cond_all_lev => 17
	};
get(20285) -> 
	#{
		id => 20285
		,name => ?T("速度")
		,group_id => 2028
		,loss => [{10,1998},{1,1198800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 28
		,cond_all_lev => 18
	};
get(20295) -> 
	#{
		id => 20295
		,name => ?T("速度")
		,group_id => 2029
		,loss => [{10,2106},{1,1263600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 29
		,cond_all_lev => 19
	};
get(20305) -> 
	#{
		id => 20305
		,name => ?T("速度")
		,group_id => 2030
		,loss => [{10,2250},{1,1350000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 30
		,cond_all_lev => 20
	};
get(20315) -> 
	#{
		id => 20315
		,name => ?T("速度")
		,group_id => 2031
		,loss => [{10,2394},{1,1436400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 31
		,cond_all_lev => 21
	};
get(20325) -> 
	#{
		id => 20325
		,name => ?T("速度")
		,group_id => 2032
		,loss => [{10,2538},{1,1522800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 32
		,cond_all_lev => 22
	};
get(20335) -> 
	#{
		id => 20335
		,name => ?T("速度")
		,group_id => 2033
		,loss => [{10,2682},{1,1609200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 33
		,cond_all_lev => 23
	};
get(20345) -> 
	#{
		id => 20345
		,name => ?T("速度")
		,group_id => 2034
		,loss => [{10,2826},{1,1695600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 34
		,cond_all_lev => 24
	};
get(20355) -> 
	#{
		id => 20355
		,name => ?T("速度")
		,group_id => 2035
		,loss => [{10,2970},{1,1782000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 35
		,cond_all_lev => 25
	};
get(20365) -> 
	#{
		id => 20365
		,name => ?T("速度")
		,group_id => 2036
		,loss => [{10,3114},{1,1868400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 36
		,cond_all_lev => 26
	};
get(20375) -> 
	#{
		id => 20375
		,name => ?T("速度")
		,group_id => 2037
		,loss => [{10,3258},{1,1954800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 37
		,cond_all_lev => 27
	};
get(20385) -> 
	#{
		id => 20385
		,name => ?T("速度")
		,group_id => 2038
		,loss => [{10,3402},{1,2041200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 38
		,cond_all_lev => 28
	};
get(20395) -> 
	#{
		id => 20395
		,name => ?T("速度")
		,group_id => 2039
		,loss => [{10,3546},{1,2127600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 39
		,cond_all_lev => 29
	};
get(20405) -> 
	#{
		id => 20405
		,name => ?T("速度")
		,group_id => 2040
		,loss => [{10,3726},{1,2235600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 40
		,cond_all_lev => 30
	};
get(20016) -> 
	#{
		id => 20016
		,name => ?T("伤害加成")
		,group_id => 2001
		,loss => [{10,20},{1,12000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(20026) -> 
	#{
		id => 20026
		,name => ?T("伤害加成")
		,group_id => 2002
		,loss => [{10,60},{1,36000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(20036) -> 
	#{
		id => 20036
		,name => ?T("伤害加成")
		,group_id => 2003
		,loss => [{10,100},{1,60000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(20046) -> 
	#{
		id => 20046
		,name => ?T("伤害加成")
		,group_id => 2004
		,loss => [{10,140},{1,84000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(20056) -> 
	#{
		id => 20056
		,name => ?T("伤害加成")
		,group_id => 2005
		,loss => [{10,180},{1,108000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(20066) -> 
	#{
		id => 20066
		,name => ?T("伤害加成")
		,group_id => 2006
		,loss => [{10,220},{1,132000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(20076) -> 
	#{
		id => 20076
		,name => ?T("伤害加成")
		,group_id => 2007
		,loss => [{10,260},{1,156000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(20086) -> 
	#{
		id => 20086
		,name => ?T("伤害加成")
		,group_id => 2008
		,loss => [{10,300},{1,180000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(20096) -> 
	#{
		id => 20096
		,name => ?T("伤害加成")
		,group_id => 2009
		,loss => [{10,340},{1,204000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(20106) -> 
	#{
		id => 20106
		,name => ?T("伤害加成")
		,group_id => 2010
		,loss => [{10,420},{1,252000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(20116) -> 
	#{
		id => 20116
		,name => ?T("伤害加成")
		,group_id => 2011
		,loss => [{10,500},{1,300000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(20126) -> 
	#{
		id => 20126
		,name => ?T("伤害加成")
		,group_id => 2012
		,loss => [{10,580},{1,348000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(20136) -> 
	#{
		id => 20136
		,name => ?T("伤害加成")
		,group_id => 2013
		,loss => [{10,660},{1,396000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(20146) -> 
	#{
		id => 20146
		,name => ?T("伤害加成")
		,group_id => 2014
		,loss => [{10,740},{1,444000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(20156) -> 
	#{
		id => 20156
		,name => ?T("伤害加成")
		,group_id => 2015
		,loss => [{10,820},{1,492000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(20166) -> 
	#{
		id => 20166
		,name => ?T("伤害加成")
		,group_id => 2016
		,loss => [{10,900},{1,540000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(20176) -> 
	#{
		id => 20176
		,name => ?T("伤害加成")
		,group_id => 2017
		,loss => [{10,980},{1,588000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(20186) -> 
	#{
		id => 20186
		,name => ?T("伤害加成")
		,group_id => 2018
		,loss => [{10,1060},{1,636000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(20196) -> 
	#{
		id => 20196
		,name => ?T("伤害加成")
		,group_id => 2019
		,loss => [{10,1140},{1,684000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(20206) -> 
	#{
		id => 20206
		,name => ?T("伤害加成")
		,group_id => 2020
		,loss => [{10,1260},{1,756000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(20216) -> 
	#{
		id => 20216
		,name => ?T("伤害加成")
		,group_id => 2021
		,loss => [{10,1380},{1,828000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(20226) -> 
	#{
		id => 20226
		,name => ?T("伤害加成")
		,group_id => 2022
		,loss => [{10,1500},{1,900000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(20236) -> 
	#{
		id => 20236
		,name => ?T("伤害加成")
		,group_id => 2023
		,loss => [{10,1620},{1,972000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(20246) -> 
	#{
		id => 20246
		,name => ?T("伤害加成")
		,group_id => 2024
		,loss => [{10,1740},{1,1044000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(20256) -> 
	#{
		id => 20256
		,name => ?T("伤害加成")
		,group_id => 2025
		,loss => [{10,1860},{1,1116000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(20266) -> 
	#{
		id => 20266
		,name => ?T("伤害加成")
		,group_id => 2026
		,loss => [{10,1980},{1,1188000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(20276) -> 
	#{
		id => 20276
		,name => ?T("伤害加成")
		,group_id => 2027
		,loss => [{10,2100},{1,1260000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(20286) -> 
	#{
		id => 20286
		,name => ?T("伤害加成")
		,group_id => 2028
		,loss => [{10,2220},{1,1332000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(20296) -> 
	#{
		id => 20296
		,name => ?T("伤害加成")
		,group_id => 2029
		,loss => [{10,2340},{1,1404000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(20306) -> 
	#{
		id => 20306
		,name => ?T("伤害加成")
		,group_id => 2030
		,loss => [{10,2500},{1,1500000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(20316) -> 
	#{
		id => 20316
		,name => ?T("伤害加成")
		,group_id => 2031
		,loss => [{10,2660},{1,1596000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(20326) -> 
	#{
		id => 20326
		,name => ?T("伤害加成")
		,group_id => 2032
		,loss => [{10,2820},{1,1692000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(20336) -> 
	#{
		id => 20336
		,name => ?T("伤害加成")
		,group_id => 2033
		,loss => [{10,2980},{1,1788000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(20346) -> 
	#{
		id => 20346
		,name => ?T("伤害加成")
		,group_id => 2034
		,loss => [{10,3140},{1,1884000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(20356) -> 
	#{
		id => 20356
		,name => ?T("伤害加成")
		,group_id => 2035
		,loss => [{10,3300},{1,1980000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(20366) -> 
	#{
		id => 20366
		,name => ?T("伤害加成")
		,group_id => 2036
		,loss => [{10,3460},{1,2076000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(20376) -> 
	#{
		id => 20376
		,name => ?T("伤害加成")
		,group_id => 2037
		,loss => [{10,3620},{1,2172000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(20386) -> 
	#{
		id => 20386
		,name => ?T("伤害加成")
		,group_id => 2038
		,loss => [{10,3780},{1,2268000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(20396) -> 
	#{
		id => 20396
		,name => ?T("伤害加成")
		,group_id => 2039
		,loss => [{10,3940},{1,2364000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(20406) -> 
	#{
		id => 20406
		,name => ?T("伤害加成")
		,group_id => 2040
		,loss => [{10,4140},{1,2484000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{dam,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(30011) -> 
	#{
		id => 30011
		,name => ?T("气血比")
		,group_id => 3001
		,loss => [{10,10},{1,6000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(30021) -> 
	#{
		id => 30021
		,name => ?T("气血比")
		,group_id => 3002
		,loss => [{10,30},{1,18000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(30031) -> 
	#{
		id => 30031
		,name => ?T("气血比")
		,group_id => 3003
		,loss => [{10,50},{1,30000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(30041) -> 
	#{
		id => 30041
		,name => ?T("气血比")
		,group_id => 3004
		,loss => [{10,70},{1,42000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(30051) -> 
	#{
		id => 30051
		,name => ?T("气血比")
		,group_id => 3005
		,loss => [{10,90},{1,54000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(30061) -> 
	#{
		id => 30061
		,name => ?T("气血比")
		,group_id => 3006
		,loss => [{10,110},{1,66000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(30071) -> 
	#{
		id => 30071
		,name => ?T("气血比")
		,group_id => 3007
		,loss => [{10,130},{1,78000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(30081) -> 
	#{
		id => 30081
		,name => ?T("气血比")
		,group_id => 3008
		,loss => [{10,150},{1,90000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(30091) -> 
	#{
		id => 30091
		,name => ?T("气血比")
		,group_id => 3009
		,loss => [{10,170},{1,102000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(30101) -> 
	#{
		id => 30101
		,name => ?T("气血比")
		,group_id => 3010
		,loss => [{10,210},{1,126000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(30111) -> 
	#{
		id => 30111
		,name => ?T("气血比")
		,group_id => 3011
		,loss => [{10,250},{1,150000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(30121) -> 
	#{
		id => 30121
		,name => ?T("气血比")
		,group_id => 3012
		,loss => [{10,290},{1,174000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(30131) -> 
	#{
		id => 30131
		,name => ?T("气血比")
		,group_id => 3013
		,loss => [{10,330},{1,198000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(30141) -> 
	#{
		id => 30141
		,name => ?T("气血比")
		,group_id => 3014
		,loss => [{10,370},{1,222000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(30151) -> 
	#{
		id => 30151
		,name => ?T("气血比")
		,group_id => 3015
		,loss => [{10,410},{1,246000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(30161) -> 
	#{
		id => 30161
		,name => ?T("气血比")
		,group_id => 3016
		,loss => [{10,450},{1,270000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(30171) -> 
	#{
		id => 30171
		,name => ?T("气血比")
		,group_id => 3017
		,loss => [{10,490},{1,294000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(30181) -> 
	#{
		id => 30181
		,name => ?T("气血比")
		,group_id => 3018
		,loss => [{10,530},{1,318000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(30191) -> 
	#{
		id => 30191
		,name => ?T("气血比")
		,group_id => 3019
		,loss => [{10,570},{1,342000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(30201) -> 
	#{
		id => 30201
		,name => ?T("气血比")
		,group_id => 3020
		,loss => [{10,630},{1,378000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(30211) -> 
	#{
		id => 30211
		,name => ?T("气血比")
		,group_id => 3021
		,loss => [{10,690},{1,414000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(30221) -> 
	#{
		id => 30221
		,name => ?T("气血比")
		,group_id => 3022
		,loss => [{10,750},{1,450000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(30231) -> 
	#{
		id => 30231
		,name => ?T("气血比")
		,group_id => 3023
		,loss => [{10,810},{1,486000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(30241) -> 
	#{
		id => 30241
		,name => ?T("气血比")
		,group_id => 3024
		,loss => [{10,870},{1,522000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(30251) -> 
	#{
		id => 30251
		,name => ?T("气血比")
		,group_id => 3025
		,loss => [{10,930},{1,558000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(30261) -> 
	#{
		id => 30261
		,name => ?T("气血比")
		,group_id => 3026
		,loss => [{10,990},{1,594000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(30271) -> 
	#{
		id => 30271
		,name => ?T("气血比")
		,group_id => 3027
		,loss => [{10,1050},{1,630000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(30281) -> 
	#{
		id => 30281
		,name => ?T("气血比")
		,group_id => 3028
		,loss => [{10,1110},{1,666000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(30291) -> 
	#{
		id => 30291
		,name => ?T("气血比")
		,group_id => 3029
		,loss => [{10,1170},{1,702000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(30301) -> 
	#{
		id => 30301
		,name => ?T("气血比")
		,group_id => 3030
		,loss => [{10,1250},{1,750000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(30311) -> 
	#{
		id => 30311
		,name => ?T("气血比")
		,group_id => 3031
		,loss => [{10,1330},{1,798000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(30321) -> 
	#{
		id => 30321
		,name => ?T("气血比")
		,group_id => 3032
		,loss => [{10,1410},{1,846000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(30331) -> 
	#{
		id => 30331
		,name => ?T("气血比")
		,group_id => 3033
		,loss => [{10,1490},{1,894000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(30341) -> 
	#{
		id => 30341
		,name => ?T("气血比")
		,group_id => 3034
		,loss => [{10,1570},{1,942000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(30351) -> 
	#{
		id => 30351
		,name => ?T("气血比")
		,group_id => 3035
		,loss => [{10,1650},{1,990000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(30361) -> 
	#{
		id => 30361
		,name => ?T("气血比")
		,group_id => 3036
		,loss => [{10,1730},{1,1038000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(30371) -> 
	#{
		id => 30371
		,name => ?T("气血比")
		,group_id => 3037
		,loss => [{10,1810},{1,1086000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(30381) -> 
	#{
		id => 30381
		,name => ?T("气血比")
		,group_id => 3038
		,loss => [{10,1890},{1,1134000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(30391) -> 
	#{
		id => 30391
		,name => ?T("气血比")
		,group_id => 3039
		,loss => [{10,1970},{1,1182000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(30401) -> 
	#{
		id => 30401
		,name => ?T("气血比")
		,group_id => 3040
		,loss => [{10,2070},{1,1242000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(30012) -> 
	#{
		id => 30012
		,name => ?T("攻击比")
		,group_id => 3001
		,loss => [{10,12},{1,8400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(30022) -> 
	#{
		id => 30022
		,name => ?T("攻击比")
		,group_id => 3002
		,loss => [{10,36},{1,25200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(30032) -> 
	#{
		id => 30032
		,name => ?T("攻击比")
		,group_id => 3003
		,loss => [{10,60},{1,42000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(30042) -> 
	#{
		id => 30042
		,name => ?T("攻击比")
		,group_id => 3004
		,loss => [{10,84},{1,58800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(30052) -> 
	#{
		id => 30052
		,name => ?T("攻击比")
		,group_id => 3005
		,loss => [{10,108},{1,75600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(30062) -> 
	#{
		id => 30062
		,name => ?T("攻击比")
		,group_id => 3006
		,loss => [{10,132},{1,92400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(30072) -> 
	#{
		id => 30072
		,name => ?T("攻击比")
		,group_id => 3007
		,loss => [{10,156},{1,109200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(30082) -> 
	#{
		id => 30082
		,name => ?T("攻击比")
		,group_id => 3008
		,loss => [{10,180},{1,126000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(30092) -> 
	#{
		id => 30092
		,name => ?T("攻击比")
		,group_id => 3009
		,loss => [{10,204},{1,142800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(30102) -> 
	#{
		id => 30102
		,name => ?T("攻击比")
		,group_id => 3010
		,loss => [{10,252},{1,176400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(30112) -> 
	#{
		id => 30112
		,name => ?T("攻击比")
		,group_id => 3011
		,loss => [{10,300},{1,210000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(30122) -> 
	#{
		id => 30122
		,name => ?T("攻击比")
		,group_id => 3012
		,loss => [{10,348},{1,243600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(30132) -> 
	#{
		id => 30132
		,name => ?T("攻击比")
		,group_id => 3013
		,loss => [{10,396},{1,277200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(30142) -> 
	#{
		id => 30142
		,name => ?T("攻击比")
		,group_id => 3014
		,loss => [{10,444},{1,310800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(30152) -> 
	#{
		id => 30152
		,name => ?T("攻击比")
		,group_id => 3015
		,loss => [{10,492},{1,344400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(30162) -> 
	#{
		id => 30162
		,name => ?T("攻击比")
		,group_id => 3016
		,loss => [{10,540},{1,378000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(30172) -> 
	#{
		id => 30172
		,name => ?T("攻击比")
		,group_id => 3017
		,loss => [{10,588},{1,411600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(30182) -> 
	#{
		id => 30182
		,name => ?T("攻击比")
		,group_id => 3018
		,loss => [{10,636},{1,445200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(30192) -> 
	#{
		id => 30192
		,name => ?T("攻击比")
		,group_id => 3019
		,loss => [{10,684},{1,478800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(30202) -> 
	#{
		id => 30202
		,name => ?T("攻击比")
		,group_id => 3020
		,loss => [{10,756},{1,529200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(30212) -> 
	#{
		id => 30212
		,name => ?T("攻击比")
		,group_id => 3021
		,loss => [{10,828},{1,579600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(30222) -> 
	#{
		id => 30222
		,name => ?T("攻击比")
		,group_id => 3022
		,loss => [{10,900},{1,630000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(30232) -> 
	#{
		id => 30232
		,name => ?T("攻击比")
		,group_id => 3023
		,loss => [{10,972},{1,680400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(30242) -> 
	#{
		id => 30242
		,name => ?T("攻击比")
		,group_id => 3024
		,loss => [{10,1044},{1,730800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(30252) -> 
	#{
		id => 30252
		,name => ?T("攻击比")
		,group_id => 3025
		,loss => [{10,1116},{1,781200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(30262) -> 
	#{
		id => 30262
		,name => ?T("攻击比")
		,group_id => 3026
		,loss => [{10,1188},{1,831600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(30272) -> 
	#{
		id => 30272
		,name => ?T("攻击比")
		,group_id => 3027
		,loss => [{10,1260},{1,882000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(30282) -> 
	#{
		id => 30282
		,name => ?T("攻击比")
		,group_id => 3028
		,loss => [{10,1332},{1,932400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(30292) -> 
	#{
		id => 30292
		,name => ?T("攻击比")
		,group_id => 3029
		,loss => [{10,1404},{1,982800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(30302) -> 
	#{
		id => 30302
		,name => ?T("攻击比")
		,group_id => 3030
		,loss => [{10,1500},{1,1050000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(30312) -> 
	#{
		id => 30312
		,name => ?T("攻击比")
		,group_id => 3031
		,loss => [{10,1596},{1,1117200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(30322) -> 
	#{
		id => 30322
		,name => ?T("攻击比")
		,group_id => 3032
		,loss => [{10,1692},{1,1184400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(30332) -> 
	#{
		id => 30332
		,name => ?T("攻击比")
		,group_id => 3033
		,loss => [{10,1788},{1,1251600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(30342) -> 
	#{
		id => 30342
		,name => ?T("攻击比")
		,group_id => 3034
		,loss => [{10,1884},{1,1318800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(30352) -> 
	#{
		id => 30352
		,name => ?T("攻击比")
		,group_id => 3035
		,loss => [{10,1980},{1,1386000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(30362) -> 
	#{
		id => 30362
		,name => ?T("攻击比")
		,group_id => 3036
		,loss => [{10,2076},{1,1453200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(30372) -> 
	#{
		id => 30372
		,name => ?T("攻击比")
		,group_id => 3037
		,loss => [{10,2172},{1,1520400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(30382) -> 
	#{
		id => 30382
		,name => ?T("攻击比")
		,group_id => 3038
		,loss => [{10,2268},{1,1587600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(30392) -> 
	#{
		id => 30392
		,name => ?T("攻击比")
		,group_id => 3039
		,loss => [{10,2364},{1,1654800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(30402) -> 
	#{
		id => 30402
		,name => ?T("攻击比")
		,group_id => 3040
		,loss => [{10,2484},{1,1738800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(30013) -> 
	#{
		id => 30013
		,name => ?T("控制")
		,group_id => 3001
		,loss => [{10,14},{1,8400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(30023) -> 
	#{
		id => 30023
		,name => ?T("控制")
		,group_id => 3002
		,loss => [{10,42},{1,25200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(30033) -> 
	#{
		id => 30033
		,name => ?T("控制")
		,group_id => 3003
		,loss => [{10,70},{1,42000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(30043) -> 
	#{
		id => 30043
		,name => ?T("控制")
		,group_id => 3004
		,loss => [{10,98},{1,58800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(30053) -> 
	#{
		id => 30053
		,name => ?T("控制")
		,group_id => 3005
		,loss => [{10,126},{1,75600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(30063) -> 
	#{
		id => 30063
		,name => ?T("控制")
		,group_id => 3006
		,loss => [{10,154},{1,92400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(30073) -> 
	#{
		id => 30073
		,name => ?T("控制")
		,group_id => 3007
		,loss => [{10,182},{1,109200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(30083) -> 
	#{
		id => 30083
		,name => ?T("控制")
		,group_id => 3008
		,loss => [{10,210},{1,126000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(30093) -> 
	#{
		id => 30093
		,name => ?T("控制")
		,group_id => 3009
		,loss => [{10,238},{1,142800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(30103) -> 
	#{
		id => 30103
		,name => ?T("控制")
		,group_id => 3010
		,loss => [{10,294},{1,176400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(30113) -> 
	#{
		id => 30113
		,name => ?T("控制")
		,group_id => 3011
		,loss => [{10,350},{1,210000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(30123) -> 
	#{
		id => 30123
		,name => ?T("控制")
		,group_id => 3012
		,loss => [{10,406},{1,243600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(30133) -> 
	#{
		id => 30133
		,name => ?T("控制")
		,group_id => 3013
		,loss => [{10,462},{1,277200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(30143) -> 
	#{
		id => 30143
		,name => ?T("控制")
		,group_id => 3014
		,loss => [{10,518},{1,310800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(30153) -> 
	#{
		id => 30153
		,name => ?T("控制")
		,group_id => 3015
		,loss => [{10,574},{1,344400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(30163) -> 
	#{
		id => 30163
		,name => ?T("控制")
		,group_id => 3016
		,loss => [{10,630},{1,378000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(30173) -> 
	#{
		id => 30173
		,name => ?T("控制")
		,group_id => 3017
		,loss => [{10,686},{1,411600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(30183) -> 
	#{
		id => 30183
		,name => ?T("控制")
		,group_id => 3018
		,loss => [{10,742},{1,445200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(30193) -> 
	#{
		id => 30193
		,name => ?T("控制")
		,group_id => 3019
		,loss => [{10,798},{1,478800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(30203) -> 
	#{
		id => 30203
		,name => ?T("控制")
		,group_id => 3020
		,loss => [{10,882},{1,529200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(30213) -> 
	#{
		id => 30213
		,name => ?T("控制")
		,group_id => 3021
		,loss => [{10,966},{1,579600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(30223) -> 
	#{
		id => 30223
		,name => ?T("控制")
		,group_id => 3022
		,loss => [{10,1050},{1,630000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(30233) -> 
	#{
		id => 30233
		,name => ?T("控制")
		,group_id => 3023
		,loss => [{10,1134},{1,680400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(30243) -> 
	#{
		id => 30243
		,name => ?T("控制")
		,group_id => 3024
		,loss => [{10,1218},{1,730800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(30253) -> 
	#{
		id => 30253
		,name => ?T("控制")
		,group_id => 3025
		,loss => [{10,1302},{1,781200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(30263) -> 
	#{
		id => 30263
		,name => ?T("控制")
		,group_id => 3026
		,loss => [{10,1386},{1,831600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(30273) -> 
	#{
		id => 30273
		,name => ?T("控制")
		,group_id => 3027
		,loss => [{10,1470},{1,882000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(30283) -> 
	#{
		id => 30283
		,name => ?T("控制")
		,group_id => 3028
		,loss => [{10,1554},{1,932400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(30293) -> 
	#{
		id => 30293
		,name => ?T("控制")
		,group_id => 3029
		,loss => [{10,1638},{1,982800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(30303) -> 
	#{
		id => 30303
		,name => ?T("控制")
		,group_id => 3030
		,loss => [{10,1750},{1,1050000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(30313) -> 
	#{
		id => 30313
		,name => ?T("控制")
		,group_id => 3031
		,loss => [{10,1862},{1,1117200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(30323) -> 
	#{
		id => 30323
		,name => ?T("控制")
		,group_id => 3032
		,loss => [{10,1974},{1,1184400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(30333) -> 
	#{
		id => 30333
		,name => ?T("控制")
		,group_id => 3033
		,loss => [{10,2086},{1,1251600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(30343) -> 
	#{
		id => 30343
		,name => ?T("控制")
		,group_id => 3034
		,loss => [{10,2198},{1,1318800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(30353) -> 
	#{
		id => 30353
		,name => ?T("控制")
		,group_id => 3035
		,loss => [{10,2310},{1,1386000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(30363) -> 
	#{
		id => 30363
		,name => ?T("控制")
		,group_id => 3036
		,loss => [{10,2422},{1,1453200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(30373) -> 
	#{
		id => 30373
		,name => ?T("控制")
		,group_id => 3037
		,loss => [{10,2534},{1,1520400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(30383) -> 
	#{
		id => 30383
		,name => ?T("控制")
		,group_id => 3038
		,loss => [{10,2646},{1,1587600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(30393) -> 
	#{
		id => 30393
		,name => ?T("控制")
		,group_id => 3039
		,loss => [{10,2758},{1,1654800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(30403) -> 
	#{
		id => 30403
		,name => ?T("控制")
		,group_id => 3040
		,loss => [{10,2898},{1,1738800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{hit_magic,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(30014) -> 
	#{
		id => 30014
		,name => ?T("抗暴")
		,group_id => 3001
		,loss => [{10,16},{1,9600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(30024) -> 
	#{
		id => 30024
		,name => ?T("抗暴")
		,group_id => 3002
		,loss => [{10,48},{1,28800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(30034) -> 
	#{
		id => 30034
		,name => ?T("抗暴")
		,group_id => 3003
		,loss => [{10,80},{1,48000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(30044) -> 
	#{
		id => 30044
		,name => ?T("抗暴")
		,group_id => 3004
		,loss => [{10,112},{1,67200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(30054) -> 
	#{
		id => 30054
		,name => ?T("抗暴")
		,group_id => 3005
		,loss => [{10,144},{1,86400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(30064) -> 
	#{
		id => 30064
		,name => ?T("抗暴")
		,group_id => 3006
		,loss => [{10,176},{1,105600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(30074) -> 
	#{
		id => 30074
		,name => ?T("抗暴")
		,group_id => 3007
		,loss => [{10,208},{1,124800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(30084) -> 
	#{
		id => 30084
		,name => ?T("抗暴")
		,group_id => 3008
		,loss => [{10,240},{1,144000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(30094) -> 
	#{
		id => 30094
		,name => ?T("抗暴")
		,group_id => 3009
		,loss => [{10,272},{1,163200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(30104) -> 
	#{
		id => 30104
		,name => ?T("抗暴")
		,group_id => 3010
		,loss => [{10,336},{1,201600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(30114) -> 
	#{
		id => 30114
		,name => ?T("抗暴")
		,group_id => 3011
		,loss => [{10,400},{1,240000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(30124) -> 
	#{
		id => 30124
		,name => ?T("抗暴")
		,group_id => 3012
		,loss => [{10,464},{1,278400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(30134) -> 
	#{
		id => 30134
		,name => ?T("抗暴")
		,group_id => 3013
		,loss => [{10,528},{1,316800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(30144) -> 
	#{
		id => 30144
		,name => ?T("抗暴")
		,group_id => 3014
		,loss => [{10,592},{1,355200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(30154) -> 
	#{
		id => 30154
		,name => ?T("抗暴")
		,group_id => 3015
		,loss => [{10,656},{1,393600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(30164) -> 
	#{
		id => 30164
		,name => ?T("抗暴")
		,group_id => 3016
		,loss => [{10,720},{1,432000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(30174) -> 
	#{
		id => 30174
		,name => ?T("抗暴")
		,group_id => 3017
		,loss => [{10,784},{1,470400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(30184) -> 
	#{
		id => 30184
		,name => ?T("抗暴")
		,group_id => 3018
		,loss => [{10,848},{1,508800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(30194) -> 
	#{
		id => 30194
		,name => ?T("抗暴")
		,group_id => 3019
		,loss => [{10,912},{1,547200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(30204) -> 
	#{
		id => 30204
		,name => ?T("抗暴")
		,group_id => 3020
		,loss => [{10,1008},{1,604800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(30214) -> 
	#{
		id => 30214
		,name => ?T("抗暴")
		,group_id => 3021
		,loss => [{10,1104},{1,662400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(30224) -> 
	#{
		id => 30224
		,name => ?T("抗暴")
		,group_id => 3022
		,loss => [{10,1200},{1,720000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(30234) -> 
	#{
		id => 30234
		,name => ?T("抗暴")
		,group_id => 3023
		,loss => [{10,1296},{1,777600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(30244) -> 
	#{
		id => 30244
		,name => ?T("抗暴")
		,group_id => 3024
		,loss => [{10,1392},{1,835200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(30254) -> 
	#{
		id => 30254
		,name => ?T("抗暴")
		,group_id => 3025
		,loss => [{10,1488},{1,892800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(30264) -> 
	#{
		id => 30264
		,name => ?T("抗暴")
		,group_id => 3026
		,loss => [{10,1584},{1,950400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(30274) -> 
	#{
		id => 30274
		,name => ?T("抗暴")
		,group_id => 3027
		,loss => [{10,1680},{1,1008000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(30284) -> 
	#{
		id => 30284
		,name => ?T("抗暴")
		,group_id => 3028
		,loss => [{10,1776},{1,1065600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(30294) -> 
	#{
		id => 30294
		,name => ?T("抗暴")
		,group_id => 3029
		,loss => [{10,1872},{1,1123200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(30304) -> 
	#{
		id => 30304
		,name => ?T("抗暴")
		,group_id => 3030
		,loss => [{10,2000},{1,1200000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(30314) -> 
	#{
		id => 30314
		,name => ?T("抗暴")
		,group_id => 3031
		,loss => [{10,2128},{1,1276800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(30324) -> 
	#{
		id => 30324
		,name => ?T("抗暴")
		,group_id => 3032
		,loss => [{10,2256},{1,1353600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(30334) -> 
	#{
		id => 30334
		,name => ?T("抗暴")
		,group_id => 3033
		,loss => [{10,2384},{1,1430400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(30344) -> 
	#{
		id => 30344
		,name => ?T("抗暴")
		,group_id => 3034
		,loss => [{10,2512},{1,1507200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(30354) -> 
	#{
		id => 30354
		,name => ?T("抗暴")
		,group_id => 3035
		,loss => [{10,2640},{1,1584000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(30364) -> 
	#{
		id => 30364
		,name => ?T("抗暴")
		,group_id => 3036
		,loss => [{10,2768},{1,1660800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(30374) -> 
	#{
		id => 30374
		,name => ?T("抗暴")
		,group_id => 3037
		,loss => [{10,2896},{1,1737600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(30384) -> 
	#{
		id => 30384
		,name => ?T("抗暴")
		,group_id => 3038
		,loss => [{10,3024},{1,1814400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(30394) -> 
	#{
		id => 30394
		,name => ?T("抗暴")
		,group_id => 3039
		,loss => [{10,3152},{1,1891200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(30404) -> 
	#{
		id => 30404
		,name => ?T("抗暴")
		,group_id => 3040
		,loss => [{10,3312},{1,1987200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(30015) -> 
	#{
		id => 30015
		,name => ?T("速度")
		,group_id => 3001
		,loss => [{10,18},{1,10800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 1
		,cond_all_lev => 0
	};
get(30025) -> 
	#{
		id => 30025
		,name => ?T("速度")
		,group_id => 3002
		,loss => [{10,54},{1,32400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 2
		,cond_all_lev => 0
	};
get(30035) -> 
	#{
		id => 30035
		,name => ?T("速度")
		,group_id => 3003
		,loss => [{10,90},{1,54000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 3
		,cond_all_lev => 0
	};
get(30045) -> 
	#{
		id => 30045
		,name => ?T("速度")
		,group_id => 3004
		,loss => [{10,126},{1,75600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 4
		,cond_all_lev => 0
	};
get(30055) -> 
	#{
		id => 30055
		,name => ?T("速度")
		,group_id => 3005
		,loss => [{10,162},{1,97200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 5
		,cond_all_lev => 0
	};
get(30065) -> 
	#{
		id => 30065
		,name => ?T("速度")
		,group_id => 3006
		,loss => [{10,198},{1,118800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 6
		,cond_all_lev => 0
	};
get(30075) -> 
	#{
		id => 30075
		,name => ?T("速度")
		,group_id => 3007
		,loss => [{10,234},{1,140400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 7
		,cond_all_lev => 0
	};
get(30085) -> 
	#{
		id => 30085
		,name => ?T("速度")
		,group_id => 3008
		,loss => [{10,270},{1,162000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 8
		,cond_all_lev => 0
	};
get(30095) -> 
	#{
		id => 30095
		,name => ?T("速度")
		,group_id => 3009
		,loss => [{10,306},{1,183600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 9
		,cond_all_lev => 0
	};
get(30105) -> 
	#{
		id => 30105
		,name => ?T("速度")
		,group_id => 3010
		,loss => [{10,378},{1,226800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 10
		,cond_all_lev => 0
	};
get(30115) -> 
	#{
		id => 30115
		,name => ?T("速度")
		,group_id => 3011
		,loss => [{10,450},{1,270000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 11
		,cond_all_lev => 1
	};
get(30125) -> 
	#{
		id => 30125
		,name => ?T("速度")
		,group_id => 3012
		,loss => [{10,522},{1,313200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 12
		,cond_all_lev => 2
	};
get(30135) -> 
	#{
		id => 30135
		,name => ?T("速度")
		,group_id => 3013
		,loss => [{10,594},{1,356400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 13
		,cond_all_lev => 3
	};
get(30145) -> 
	#{
		id => 30145
		,name => ?T("速度")
		,group_id => 3014
		,loss => [{10,666},{1,399600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 14
		,cond_all_lev => 4
	};
get(30155) -> 
	#{
		id => 30155
		,name => ?T("速度")
		,group_id => 3015
		,loss => [{10,738},{1,442800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 15
		,cond_all_lev => 5
	};
get(30165) -> 
	#{
		id => 30165
		,name => ?T("速度")
		,group_id => 3016
		,loss => [{10,810},{1,486000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 16
		,cond_all_lev => 6
	};
get(30175) -> 
	#{
		id => 30175
		,name => ?T("速度")
		,group_id => 3017
		,loss => [{10,882},{1,529200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 17
		,cond_all_lev => 7
	};
get(30185) -> 
	#{
		id => 30185
		,name => ?T("速度")
		,group_id => 3018
		,loss => [{10,954},{1,572400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 18
		,cond_all_lev => 8
	};
get(30195) -> 
	#{
		id => 30195
		,name => ?T("速度")
		,group_id => 3019
		,loss => [{10,1026},{1,615600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 19
		,cond_all_lev => 9
	};
get(30205) -> 
	#{
		id => 30205
		,name => ?T("速度")
		,group_id => 3020
		,loss => [{10,1134},{1,680400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 20
		,cond_all_lev => 10
	};
get(30215) -> 
	#{
		id => 30215
		,name => ?T("速度")
		,group_id => 3021
		,loss => [{10,1242},{1,745200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 21
		,cond_all_lev => 11
	};
get(30225) -> 
	#{
		id => 30225
		,name => ?T("速度")
		,group_id => 3022
		,loss => [{10,1350},{1,810000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 22
		,cond_all_lev => 12
	};
get(30235) -> 
	#{
		id => 30235
		,name => ?T("速度")
		,group_id => 3023
		,loss => [{10,1458},{1,874800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 23
		,cond_all_lev => 13
	};
get(30245) -> 
	#{
		id => 30245
		,name => ?T("速度")
		,group_id => 3024
		,loss => [{10,1566},{1,939600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 24
		,cond_all_lev => 14
	};
get(30255) -> 
	#{
		id => 30255
		,name => ?T("速度")
		,group_id => 3025
		,loss => [{10,1674},{1,1004400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 25
		,cond_all_lev => 15
	};
get(30265) -> 
	#{
		id => 30265
		,name => ?T("速度")
		,group_id => 3026
		,loss => [{10,1782},{1,1069200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 26
		,cond_all_lev => 16
	};
get(30275) -> 
	#{
		id => 30275
		,name => ?T("速度")
		,group_id => 3027
		,loss => [{10,1890},{1,1134000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 27
		,cond_all_lev => 17
	};
get(30285) -> 
	#{
		id => 30285
		,name => ?T("速度")
		,group_id => 3028
		,loss => [{10,1998},{1,1198800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 28
		,cond_all_lev => 18
	};
get(30295) -> 
	#{
		id => 30295
		,name => ?T("速度")
		,group_id => 3029
		,loss => [{10,2106},{1,1263600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 29
		,cond_all_lev => 19
	};
get(30305) -> 
	#{
		id => 30305
		,name => ?T("速度")
		,group_id => 3030
		,loss => [{10,2250},{1,1350000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 30
		,cond_all_lev => 20
	};
get(30315) -> 
	#{
		id => 30315
		,name => ?T("速度")
		,group_id => 3031
		,loss => [{10,2394},{1,1436400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 31
		,cond_all_lev => 21
	};
get(30325) -> 
	#{
		id => 30325
		,name => ?T("速度")
		,group_id => 3032
		,loss => [{10,2538},{1,1522800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 32
		,cond_all_lev => 22
	};
get(30335) -> 
	#{
		id => 30335
		,name => ?T("速度")
		,group_id => 3033
		,loss => [{10,2682},{1,1609200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 33
		,cond_all_lev => 23
	};
get(30345) -> 
	#{
		id => 30345
		,name => ?T("速度")
		,group_id => 3034
		,loss => [{10,2826},{1,1695600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 34
		,cond_all_lev => 24
	};
get(30355) -> 
	#{
		id => 30355
		,name => ?T("速度")
		,group_id => 3035
		,loss => [{10,2970},{1,1782000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 35
		,cond_all_lev => 25
	};
get(30365) -> 
	#{
		id => 30365
		,name => ?T("速度")
		,group_id => 3036
		,loss => [{10,3114},{1,1868400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 36
		,cond_all_lev => 26
	};
get(30375) -> 
	#{
		id => 30375
		,name => ?T("速度")
		,group_id => 3037
		,loss => [{10,3258},{1,1954800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 37
		,cond_all_lev => 27
	};
get(30385) -> 
	#{
		id => 30385
		,name => ?T("速度")
		,group_id => 3038
		,loss => [{10,3402},{1,2041200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 38
		,cond_all_lev => 28
	};
get(30395) -> 
	#{
		id => 30395
		,name => ?T("速度")
		,group_id => 3039
		,loss => [{10,3546},{1,2127600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 39
		,cond_all_lev => 29
	};
get(30405) -> 
	#{
		id => 30405
		,name => ?T("速度")
		,group_id => 3040
		,loss => [{10,3726},{1,2235600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 40
		,cond_all_lev => 30
	};
get(30016) -> 
	#{
		id => 30016
		,name => ?T("物理免伤")
		,group_id => 3001
		,loss => [{10,20},{1,12000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(30026) -> 
	#{
		id => 30026
		,name => ?T("物理免伤")
		,group_id => 3002
		,loss => [{10,60},{1,36000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(30036) -> 
	#{
		id => 30036
		,name => ?T("物理免伤")
		,group_id => 3003
		,loss => [{10,100},{1,60000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(30046) -> 
	#{
		id => 30046
		,name => ?T("物理免伤")
		,group_id => 3004
		,loss => [{10,140},{1,84000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(30056) -> 
	#{
		id => 30056
		,name => ?T("物理免伤")
		,group_id => 3005
		,loss => [{10,180},{1,108000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(30066) -> 
	#{
		id => 30066
		,name => ?T("物理免伤")
		,group_id => 3006
		,loss => [{10,220},{1,132000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(30076) -> 
	#{
		id => 30076
		,name => ?T("物理免伤")
		,group_id => 3007
		,loss => [{10,260},{1,156000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(30086) -> 
	#{
		id => 30086
		,name => ?T("物理免伤")
		,group_id => 3008
		,loss => [{10,300},{1,180000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(30096) -> 
	#{
		id => 30096
		,name => ?T("物理免伤")
		,group_id => 3009
		,loss => [{10,340},{1,204000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(30106) -> 
	#{
		id => 30106
		,name => ?T("物理免伤")
		,group_id => 3010
		,loss => [{10,420},{1,252000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(30116) -> 
	#{
		id => 30116
		,name => ?T("物理免伤")
		,group_id => 3011
		,loss => [{10,500},{1,300000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(30126) -> 
	#{
		id => 30126
		,name => ?T("物理免伤")
		,group_id => 3012
		,loss => [{10,580},{1,348000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(30136) -> 
	#{
		id => 30136
		,name => ?T("物理免伤")
		,group_id => 3013
		,loss => [{10,660},{1,396000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(30146) -> 
	#{
		id => 30146
		,name => ?T("物理免伤")
		,group_id => 3014
		,loss => [{10,740},{1,444000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(30156) -> 
	#{
		id => 30156
		,name => ?T("物理免伤")
		,group_id => 3015
		,loss => [{10,820},{1,492000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(30166) -> 
	#{
		id => 30166
		,name => ?T("物理免伤")
		,group_id => 3016
		,loss => [{10,900},{1,540000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(30176) -> 
	#{
		id => 30176
		,name => ?T("物理免伤")
		,group_id => 3017
		,loss => [{10,980},{1,588000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(30186) -> 
	#{
		id => 30186
		,name => ?T("物理免伤")
		,group_id => 3018
		,loss => [{10,1060},{1,636000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(30196) -> 
	#{
		id => 30196
		,name => ?T("物理免伤")
		,group_id => 3019
		,loss => [{10,1140},{1,684000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(30206) -> 
	#{
		id => 30206
		,name => ?T("物理免伤")
		,group_id => 3020
		,loss => [{10,1260},{1,756000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(30216) -> 
	#{
		id => 30216
		,name => ?T("物理免伤")
		,group_id => 3021
		,loss => [{10,1380},{1,828000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(30226) -> 
	#{
		id => 30226
		,name => ?T("物理免伤")
		,group_id => 3022
		,loss => [{10,1500},{1,900000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(30236) -> 
	#{
		id => 30236
		,name => ?T("物理免伤")
		,group_id => 3023
		,loss => [{10,1620},{1,972000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(30246) -> 
	#{
		id => 30246
		,name => ?T("物理免伤")
		,group_id => 3024
		,loss => [{10,1740},{1,1044000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(30256) -> 
	#{
		id => 30256
		,name => ?T("物理免伤")
		,group_id => 3025
		,loss => [{10,1860},{1,1116000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(30266) -> 
	#{
		id => 30266
		,name => ?T("物理免伤")
		,group_id => 3026
		,loss => [{10,1980},{1,1188000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(30276) -> 
	#{
		id => 30276
		,name => ?T("物理免伤")
		,group_id => 3027
		,loss => [{10,2100},{1,1260000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(30286) -> 
	#{
		id => 30286
		,name => ?T("物理免伤")
		,group_id => 3028
		,loss => [{10,2220},{1,1332000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(30296) -> 
	#{
		id => 30296
		,name => ?T("物理免伤")
		,group_id => 3029
		,loss => [{10,2340},{1,1404000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(30306) -> 
	#{
		id => 30306
		,name => ?T("物理免伤")
		,group_id => 3030
		,loss => [{10,2500},{1,1500000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(30316) -> 
	#{
		id => 30316
		,name => ?T("物理免伤")
		,group_id => 3031
		,loss => [{10,2660},{1,1596000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(30326) -> 
	#{
		id => 30326
		,name => ?T("物理免伤")
		,group_id => 3032
		,loss => [{10,2820},{1,1692000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(30336) -> 
	#{
		id => 30336
		,name => ?T("物理免伤")
		,group_id => 3033
		,loss => [{10,2980},{1,1788000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(30346) -> 
	#{
		id => 30346
		,name => ?T("物理免伤")
		,group_id => 3034
		,loss => [{10,3140},{1,1884000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(30356) -> 
	#{
		id => 30356
		,name => ?T("物理免伤")
		,group_id => 3035
		,loss => [{10,3300},{1,1980000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(30366) -> 
	#{
		id => 30366
		,name => ?T("物理免伤")
		,group_id => 3036
		,loss => [{10,3460},{1,2076000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(30376) -> 
	#{
		id => 30376
		,name => ?T("物理免伤")
		,group_id => 3037
		,loss => [{10,3620},{1,2172000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(30386) -> 
	#{
		id => 30386
		,name => ?T("物理免伤")
		,group_id => 3038
		,loss => [{10,3780},{1,2268000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(30396) -> 
	#{
		id => 30396
		,name => ?T("物理免伤")
		,group_id => 3039
		,loss => [{10,3940},{1,2364000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(30406) -> 
	#{
		id => 30406
		,name => ?T("物理免伤")
		,group_id => 3040
		,loss => [{10,4140},{1,2484000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_p,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(40011) -> 
	#{
		id => 40011
		,name => ?T("气血比")
		,group_id => 4001
		,loss => [{10,10},{1,6000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(40021) -> 
	#{
		id => 40021
		,name => ?T("气血比")
		,group_id => 4002
		,loss => [{10,30},{1,18000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(40031) -> 
	#{
		id => 40031
		,name => ?T("气血比")
		,group_id => 4003
		,loss => [{10,50},{1,30000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(40041) -> 
	#{
		id => 40041
		,name => ?T("气血比")
		,group_id => 4004
		,loss => [{10,70},{1,42000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(40051) -> 
	#{
		id => 40051
		,name => ?T("气血比")
		,group_id => 4005
		,loss => [{10,90},{1,54000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(40061) -> 
	#{
		id => 40061
		,name => ?T("气血比")
		,group_id => 4006
		,loss => [{10,110},{1,66000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(40071) -> 
	#{
		id => 40071
		,name => ?T("气血比")
		,group_id => 4007
		,loss => [{10,130},{1,78000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(40081) -> 
	#{
		id => 40081
		,name => ?T("气血比")
		,group_id => 4008
		,loss => [{10,150},{1,90000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(40091) -> 
	#{
		id => 40091
		,name => ?T("气血比")
		,group_id => 4009
		,loss => [{10,170},{1,102000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(40101) -> 
	#{
		id => 40101
		,name => ?T("气血比")
		,group_id => 4010
		,loss => [{10,210},{1,126000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(40111) -> 
	#{
		id => 40111
		,name => ?T("气血比")
		,group_id => 4011
		,loss => [{10,250},{1,150000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(40121) -> 
	#{
		id => 40121
		,name => ?T("气血比")
		,group_id => 4012
		,loss => [{10,290},{1,174000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(40131) -> 
	#{
		id => 40131
		,name => ?T("气血比")
		,group_id => 4013
		,loss => [{10,330},{1,198000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(40141) -> 
	#{
		id => 40141
		,name => ?T("气血比")
		,group_id => 4014
		,loss => [{10,370},{1,222000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(40151) -> 
	#{
		id => 40151
		,name => ?T("气血比")
		,group_id => 4015
		,loss => [{10,410},{1,246000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(40161) -> 
	#{
		id => 40161
		,name => ?T("气血比")
		,group_id => 4016
		,loss => [{10,450},{1,270000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(40171) -> 
	#{
		id => 40171
		,name => ?T("气血比")
		,group_id => 4017
		,loss => [{10,490},{1,294000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(40181) -> 
	#{
		id => 40181
		,name => ?T("气血比")
		,group_id => 4018
		,loss => [{10,530},{1,318000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(40191) -> 
	#{
		id => 40191
		,name => ?T("气血比")
		,group_id => 4019
		,loss => [{10,570},{1,342000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(40201) -> 
	#{
		id => 40201
		,name => ?T("气血比")
		,group_id => 4020
		,loss => [{10,630},{1,378000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(40211) -> 
	#{
		id => 40211
		,name => ?T("气血比")
		,group_id => 4021
		,loss => [{10,690},{1,414000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(40221) -> 
	#{
		id => 40221
		,name => ?T("气血比")
		,group_id => 4022
		,loss => [{10,750},{1,450000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(40231) -> 
	#{
		id => 40231
		,name => ?T("气血比")
		,group_id => 4023
		,loss => [{10,810},{1,486000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(40241) -> 
	#{
		id => 40241
		,name => ?T("气血比")
		,group_id => 4024
		,loss => [{10,870},{1,522000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(40251) -> 
	#{
		id => 40251
		,name => ?T("气血比")
		,group_id => 4025
		,loss => [{10,930},{1,558000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(40261) -> 
	#{
		id => 40261
		,name => ?T("气血比")
		,group_id => 4026
		,loss => [{10,990},{1,594000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(40271) -> 
	#{
		id => 40271
		,name => ?T("气血比")
		,group_id => 4027
		,loss => [{10,1050},{1,630000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(40281) -> 
	#{
		id => 40281
		,name => ?T("气血比")
		,group_id => 4028
		,loss => [{10,1110},{1,666000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(40291) -> 
	#{
		id => 40291
		,name => ?T("气血比")
		,group_id => 4029
		,loss => [{10,1170},{1,702000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(40301) -> 
	#{
		id => 40301
		,name => ?T("气血比")
		,group_id => 4030
		,loss => [{10,1250},{1,750000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(40311) -> 
	#{
		id => 40311
		,name => ?T("气血比")
		,group_id => 4031
		,loss => [{10,1330},{1,798000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(40321) -> 
	#{
		id => 40321
		,name => ?T("气血比")
		,group_id => 4032
		,loss => [{10,1410},{1,846000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(40331) -> 
	#{
		id => 40331
		,name => ?T("气血比")
		,group_id => 4033
		,loss => [{10,1490},{1,894000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(40341) -> 
	#{
		id => 40341
		,name => ?T("气血比")
		,group_id => 4034
		,loss => [{10,1570},{1,942000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(40351) -> 
	#{
		id => 40351
		,name => ?T("气血比")
		,group_id => 4035
		,loss => [{10,1650},{1,990000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(40361) -> 
	#{
		id => 40361
		,name => ?T("气血比")
		,group_id => 4036
		,loss => [{10,1730},{1,1038000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(40371) -> 
	#{
		id => 40371
		,name => ?T("气血比")
		,group_id => 4037
		,loss => [{10,1810},{1,1086000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(40381) -> 
	#{
		id => 40381
		,name => ?T("气血比")
		,group_id => 4038
		,loss => [{10,1890},{1,1134000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(40391) -> 
	#{
		id => 40391
		,name => ?T("气血比")
		,group_id => 4039
		,loss => [{10,1970},{1,1182000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(40401) -> 
	#{
		id => 40401
		,name => ?T("气血比")
		,group_id => 4040
		,loss => [{10,2070},{1,1242000}]
		,seq => 1
		,guild_lev => 1
		,attr_list => [{hp_max_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(40012) -> 
	#{
		id => 40012
		,name => ?T("攻击比")
		,group_id => 4001
		,loss => [{10,12},{1,8400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(40022) -> 
	#{
		id => 40022
		,name => ?T("攻击比")
		,group_id => 4002
		,loss => [{10,36},{1,25200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(40032) -> 
	#{
		id => 40032
		,name => ?T("攻击比")
		,group_id => 4003
		,loss => [{10,60},{1,42000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(40042) -> 
	#{
		id => 40042
		,name => ?T("攻击比")
		,group_id => 4004
		,loss => [{10,84},{1,58800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(40052) -> 
	#{
		id => 40052
		,name => ?T("攻击比")
		,group_id => 4005
		,loss => [{10,108},{1,75600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(40062) -> 
	#{
		id => 40062
		,name => ?T("攻击比")
		,group_id => 4006
		,loss => [{10,132},{1,92400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(40072) -> 
	#{
		id => 40072
		,name => ?T("攻击比")
		,group_id => 4007
		,loss => [{10,156},{1,109200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(40082) -> 
	#{
		id => 40082
		,name => ?T("攻击比")
		,group_id => 4008
		,loss => [{10,180},{1,126000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(40092) -> 
	#{
		id => 40092
		,name => ?T("攻击比")
		,group_id => 4009
		,loss => [{10,204},{1,142800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(40102) -> 
	#{
		id => 40102
		,name => ?T("攻击比")
		,group_id => 4010
		,loss => [{10,252},{1,176400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(40112) -> 
	#{
		id => 40112
		,name => ?T("攻击比")
		,group_id => 4011
		,loss => [{10,300},{1,210000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(40122) -> 
	#{
		id => 40122
		,name => ?T("攻击比")
		,group_id => 4012
		,loss => [{10,348},{1,243600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(40132) -> 
	#{
		id => 40132
		,name => ?T("攻击比")
		,group_id => 4013
		,loss => [{10,396},{1,277200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(40142) -> 
	#{
		id => 40142
		,name => ?T("攻击比")
		,group_id => 4014
		,loss => [{10,444},{1,310800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(40152) -> 
	#{
		id => 40152
		,name => ?T("攻击比")
		,group_id => 4015
		,loss => [{10,492},{1,344400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(40162) -> 
	#{
		id => 40162
		,name => ?T("攻击比")
		,group_id => 4016
		,loss => [{10,540},{1,378000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(40172) -> 
	#{
		id => 40172
		,name => ?T("攻击比")
		,group_id => 4017
		,loss => [{10,588},{1,411600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(40182) -> 
	#{
		id => 40182
		,name => ?T("攻击比")
		,group_id => 4018
		,loss => [{10,636},{1,445200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(40192) -> 
	#{
		id => 40192
		,name => ?T("攻击比")
		,group_id => 4019
		,loss => [{10,684},{1,478800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(40202) -> 
	#{
		id => 40202
		,name => ?T("攻击比")
		,group_id => 4020
		,loss => [{10,756},{1,529200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(40212) -> 
	#{
		id => 40212
		,name => ?T("攻击比")
		,group_id => 4021
		,loss => [{10,828},{1,579600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(40222) -> 
	#{
		id => 40222
		,name => ?T("攻击比")
		,group_id => 4022
		,loss => [{10,900},{1,630000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(40232) -> 
	#{
		id => 40232
		,name => ?T("攻击比")
		,group_id => 4023
		,loss => [{10,972},{1,680400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(40242) -> 
	#{
		id => 40242
		,name => ?T("攻击比")
		,group_id => 4024
		,loss => [{10,1044},{1,730800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(40252) -> 
	#{
		id => 40252
		,name => ?T("攻击比")
		,group_id => 4025
		,loss => [{10,1116},{1,781200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(40262) -> 
	#{
		id => 40262
		,name => ?T("攻击比")
		,group_id => 4026
		,loss => [{10,1188},{1,831600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(40272) -> 
	#{
		id => 40272
		,name => ?T("攻击比")
		,group_id => 4027
		,loss => [{10,1260},{1,882000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(40282) -> 
	#{
		id => 40282
		,name => ?T("攻击比")
		,group_id => 4028
		,loss => [{10,1332},{1,932400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(40292) -> 
	#{
		id => 40292
		,name => ?T("攻击比")
		,group_id => 4029
		,loss => [{10,1404},{1,982800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(40302) -> 
	#{
		id => 40302
		,name => ?T("攻击比")
		,group_id => 4030
		,loss => [{10,1500},{1,1050000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(40312) -> 
	#{
		id => 40312
		,name => ?T("攻击比")
		,group_id => 4031
		,loss => [{10,1596},{1,1117200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(40322) -> 
	#{
		id => 40322
		,name => ?T("攻击比")
		,group_id => 4032
		,loss => [{10,1692},{1,1184400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(40332) -> 
	#{
		id => 40332
		,name => ?T("攻击比")
		,group_id => 4033
		,loss => [{10,1788},{1,1251600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(40342) -> 
	#{
		id => 40342
		,name => ?T("攻击比")
		,group_id => 4034
		,loss => [{10,1884},{1,1318800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(40352) -> 
	#{
		id => 40352
		,name => ?T("攻击比")
		,group_id => 4035
		,loss => [{10,1980},{1,1386000}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(40362) -> 
	#{
		id => 40362
		,name => ?T("攻击比")
		,group_id => 4036
		,loss => [{10,2076},{1,1453200}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(40372) -> 
	#{
		id => 40372
		,name => ?T("攻击比")
		,group_id => 4037
		,loss => [{10,2172},{1,1520400}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(40382) -> 
	#{
		id => 40382
		,name => ?T("攻击比")
		,group_id => 4038
		,loss => [{10,2268},{1,1587600}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(40392) -> 
	#{
		id => 40392
		,name => ?T("攻击比")
		,group_id => 4039
		,loss => [{10,2364},{1,1654800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(40402) -> 
	#{
		id => 40402
		,name => ?T("攻击比")
		,group_id => 4040
		,loss => [{10,2484},{1,1738800}]
		,seq => 2
		,guild_lev => 1
		,attr_list => [{atk_per,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(40013) -> 
	#{
		id => 40013
		,name => ?T("抗控")
		,group_id => 4001
		,loss => [{10,14},{1,8400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(40023) -> 
	#{
		id => 40023
		,name => ?T("抗控")
		,group_id => 4002
		,loss => [{10,42},{1,25200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(40033) -> 
	#{
		id => 40033
		,name => ?T("抗控")
		,group_id => 4003
		,loss => [{10,70},{1,42000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(40043) -> 
	#{
		id => 40043
		,name => ?T("抗控")
		,group_id => 4004
		,loss => [{10,98},{1,58800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(40053) -> 
	#{
		id => 40053
		,name => ?T("抗控")
		,group_id => 4005
		,loss => [{10,126},{1,75600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(40063) -> 
	#{
		id => 40063
		,name => ?T("抗控")
		,group_id => 4006
		,loss => [{10,154},{1,92400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(40073) -> 
	#{
		id => 40073
		,name => ?T("抗控")
		,group_id => 4007
		,loss => [{10,182},{1,109200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(40083) -> 
	#{
		id => 40083
		,name => ?T("抗控")
		,group_id => 4008
		,loss => [{10,210},{1,126000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(40093) -> 
	#{
		id => 40093
		,name => ?T("抗控")
		,group_id => 4009
		,loss => [{10,238},{1,142800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(40103) -> 
	#{
		id => 40103
		,name => ?T("抗控")
		,group_id => 4010
		,loss => [{10,294},{1,176400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(40113) -> 
	#{
		id => 40113
		,name => ?T("抗控")
		,group_id => 4011
		,loss => [{10,350},{1,210000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(40123) -> 
	#{
		id => 40123
		,name => ?T("抗控")
		,group_id => 4012
		,loss => [{10,406},{1,243600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(40133) -> 
	#{
		id => 40133
		,name => ?T("抗控")
		,group_id => 4013
		,loss => [{10,462},{1,277200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(40143) -> 
	#{
		id => 40143
		,name => ?T("抗控")
		,group_id => 4014
		,loss => [{10,518},{1,310800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(40153) -> 
	#{
		id => 40153
		,name => ?T("抗控")
		,group_id => 4015
		,loss => [{10,574},{1,344400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(40163) -> 
	#{
		id => 40163
		,name => ?T("抗控")
		,group_id => 4016
		,loss => [{10,630},{1,378000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(40173) -> 
	#{
		id => 40173
		,name => ?T("抗控")
		,group_id => 4017
		,loss => [{10,686},{1,411600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(40183) -> 
	#{
		id => 40183
		,name => ?T("抗控")
		,group_id => 4018
		,loss => [{10,742},{1,445200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(40193) -> 
	#{
		id => 40193
		,name => ?T("抗控")
		,group_id => 4019
		,loss => [{10,798},{1,478800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(40203) -> 
	#{
		id => 40203
		,name => ?T("抗控")
		,group_id => 4020
		,loss => [{10,882},{1,529200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(40213) -> 
	#{
		id => 40213
		,name => ?T("抗控")
		,group_id => 4021
		,loss => [{10,966},{1,579600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(40223) -> 
	#{
		id => 40223
		,name => ?T("抗控")
		,group_id => 4022
		,loss => [{10,1050},{1,630000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(40233) -> 
	#{
		id => 40233
		,name => ?T("抗控")
		,group_id => 4023
		,loss => [{10,1134},{1,680400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(40243) -> 
	#{
		id => 40243
		,name => ?T("抗控")
		,group_id => 4024
		,loss => [{10,1218},{1,730800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(40253) -> 
	#{
		id => 40253
		,name => ?T("抗控")
		,group_id => 4025
		,loss => [{10,1302},{1,781200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(40263) -> 
	#{
		id => 40263
		,name => ?T("抗控")
		,group_id => 4026
		,loss => [{10,1386},{1,831600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(40273) -> 
	#{
		id => 40273
		,name => ?T("抗控")
		,group_id => 4027
		,loss => [{10,1470},{1,882000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(40283) -> 
	#{
		id => 40283
		,name => ?T("抗控")
		,group_id => 4028
		,loss => [{10,1554},{1,932400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(40293) -> 
	#{
		id => 40293
		,name => ?T("抗控")
		,group_id => 4029
		,loss => [{10,1638},{1,982800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(40303) -> 
	#{
		id => 40303
		,name => ?T("抗控")
		,group_id => 4030
		,loss => [{10,1750},{1,1050000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(40313) -> 
	#{
		id => 40313
		,name => ?T("抗控")
		,group_id => 4031
		,loss => [{10,1862},{1,1117200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(40323) -> 
	#{
		id => 40323
		,name => ?T("抗控")
		,group_id => 4032
		,loss => [{10,1974},{1,1184400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(40333) -> 
	#{
		id => 40333
		,name => ?T("抗控")
		,group_id => 4033
		,loss => [{10,2086},{1,1251600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(40343) -> 
	#{
		id => 40343
		,name => ?T("抗控")
		,group_id => 4034
		,loss => [{10,2198},{1,1318800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(40353) -> 
	#{
		id => 40353
		,name => ?T("抗控")
		,group_id => 4035
		,loss => [{10,2310},{1,1386000}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(40363) -> 
	#{
		id => 40363
		,name => ?T("抗控")
		,group_id => 4036
		,loss => [{10,2422},{1,1453200}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(40373) -> 
	#{
		id => 40373
		,name => ?T("抗控")
		,group_id => 4037
		,loss => [{10,2534},{1,1520400}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(40383) -> 
	#{
		id => 40383
		,name => ?T("抗控")
		,group_id => 4038
		,loss => [{10,2646},{1,1587600}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(40393) -> 
	#{
		id => 40393
		,name => ?T("抗控")
		,group_id => 4039
		,loss => [{10,2758},{1,1654800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(40403) -> 
	#{
		id => 40403
		,name => ?T("抗控")
		,group_id => 4040
		,loss => [{10,2898},{1,1738800}]
		,seq => 3
		,guild_lev => 1
		,attr_list => [{dodge_magic,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(40014) -> 
	#{
		id => 40014
		,name => ?T("抗暴")
		,group_id => 4001
		,loss => [{10,16},{1,9600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(40024) -> 
	#{
		id => 40024
		,name => ?T("抗暴")
		,group_id => 4002
		,loss => [{10,48},{1,28800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(40034) -> 
	#{
		id => 40034
		,name => ?T("抗暴")
		,group_id => 4003
		,loss => [{10,80},{1,48000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(40044) -> 
	#{
		id => 40044
		,name => ?T("抗暴")
		,group_id => 4004
		,loss => [{10,112},{1,67200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(40054) -> 
	#{
		id => 40054
		,name => ?T("抗暴")
		,group_id => 4005
		,loss => [{10,144},{1,86400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(40064) -> 
	#{
		id => 40064
		,name => ?T("抗暴")
		,group_id => 4006
		,loss => [{10,176},{1,105600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(40074) -> 
	#{
		id => 40074
		,name => ?T("抗暴")
		,group_id => 4007
		,loss => [{10,208},{1,124800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(40084) -> 
	#{
		id => 40084
		,name => ?T("抗暴")
		,group_id => 4008
		,loss => [{10,240},{1,144000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(40094) -> 
	#{
		id => 40094
		,name => ?T("抗暴")
		,group_id => 4009
		,loss => [{10,272},{1,163200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(40104) -> 
	#{
		id => 40104
		,name => ?T("抗暴")
		,group_id => 4010
		,loss => [{10,336},{1,201600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(40114) -> 
	#{
		id => 40114
		,name => ?T("抗暴")
		,group_id => 4011
		,loss => [{10,400},{1,240000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(40124) -> 
	#{
		id => 40124
		,name => ?T("抗暴")
		,group_id => 4012
		,loss => [{10,464},{1,278400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(40134) -> 
	#{
		id => 40134
		,name => ?T("抗暴")
		,group_id => 4013
		,loss => [{10,528},{1,316800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(40144) -> 
	#{
		id => 40144
		,name => ?T("抗暴")
		,group_id => 4014
		,loss => [{10,592},{1,355200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(40154) -> 
	#{
		id => 40154
		,name => ?T("抗暴")
		,group_id => 4015
		,loss => [{10,656},{1,393600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(40164) -> 
	#{
		id => 40164
		,name => ?T("抗暴")
		,group_id => 4016
		,loss => [{10,720},{1,432000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(40174) -> 
	#{
		id => 40174
		,name => ?T("抗暴")
		,group_id => 4017
		,loss => [{10,784},{1,470400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(40184) -> 
	#{
		id => 40184
		,name => ?T("抗暴")
		,group_id => 4018
		,loss => [{10,848},{1,508800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(40194) -> 
	#{
		id => 40194
		,name => ?T("抗暴")
		,group_id => 4019
		,loss => [{10,912},{1,547200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(40204) -> 
	#{
		id => 40204
		,name => ?T("抗暴")
		,group_id => 4020
		,loss => [{10,1008},{1,604800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(40214) -> 
	#{
		id => 40214
		,name => ?T("抗暴")
		,group_id => 4021
		,loss => [{10,1104},{1,662400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(40224) -> 
	#{
		id => 40224
		,name => ?T("抗暴")
		,group_id => 4022
		,loss => [{10,1200},{1,720000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(40234) -> 
	#{
		id => 40234
		,name => ?T("抗暴")
		,group_id => 4023
		,loss => [{10,1296},{1,777600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(40244) -> 
	#{
		id => 40244
		,name => ?T("抗暴")
		,group_id => 4024
		,loss => [{10,1392},{1,835200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(40254) -> 
	#{
		id => 40254
		,name => ?T("抗暴")
		,group_id => 4025
		,loss => [{10,1488},{1,892800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(40264) -> 
	#{
		id => 40264
		,name => ?T("抗暴")
		,group_id => 4026
		,loss => [{10,1584},{1,950400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(40274) -> 
	#{
		id => 40274
		,name => ?T("抗暴")
		,group_id => 4027
		,loss => [{10,1680},{1,1008000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(40284) -> 
	#{
		id => 40284
		,name => ?T("抗暴")
		,group_id => 4028
		,loss => [{10,1776},{1,1065600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(40294) -> 
	#{
		id => 40294
		,name => ?T("抗暴")
		,group_id => 4029
		,loss => [{10,1872},{1,1123200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(40304) -> 
	#{
		id => 40304
		,name => ?T("抗暴")
		,group_id => 4030
		,loss => [{10,2000},{1,1200000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(40314) -> 
	#{
		id => 40314
		,name => ?T("抗暴")
		,group_id => 4031
		,loss => [{10,2128},{1,1276800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(40324) -> 
	#{
		id => 40324
		,name => ?T("抗暴")
		,group_id => 4032
		,loss => [{10,2256},{1,1353600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(40334) -> 
	#{
		id => 40334
		,name => ?T("抗暴")
		,group_id => 4033
		,loss => [{10,2384},{1,1430400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(40344) -> 
	#{
		id => 40344
		,name => ?T("抗暴")
		,group_id => 4034
		,loss => [{10,2512},{1,1507200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(40354) -> 
	#{
		id => 40354
		,name => ?T("抗暴")
		,group_id => 4035
		,loss => [{10,2640},{1,1584000}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(40364) -> 
	#{
		id => 40364
		,name => ?T("抗暴")
		,group_id => 4036
		,loss => [{10,2768},{1,1660800}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(40374) -> 
	#{
		id => 40374
		,name => ?T("抗暴")
		,group_id => 4037
		,loss => [{10,2896},{1,1737600}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(40384) -> 
	#{
		id => 40384
		,name => ?T("抗暴")
		,group_id => 4038
		,loss => [{10,3024},{1,1814400}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(40394) -> 
	#{
		id => 40394
		,name => ?T("抗暴")
		,group_id => 4039
		,loss => [{10,3152},{1,1891200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(40404) -> 
	#{
		id => 40404
		,name => ?T("抗暴")
		,group_id => 4040
		,loss => [{10,3312},{1,1987200}]
		,seq => 4
		,guild_lev => 1
		,attr_list => [{tenacity,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(40015) -> 
	#{
		id => 40015
		,name => ?T("速度")
		,group_id => 4001
		,loss => [{10,18},{1,10800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 1
		,cond_all_lev => 0
	};
get(40025) -> 
	#{
		id => 40025
		,name => ?T("速度")
		,group_id => 4002
		,loss => [{10,54},{1,32400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 2
		,cond_all_lev => 0
	};
get(40035) -> 
	#{
		id => 40035
		,name => ?T("速度")
		,group_id => 4003
		,loss => [{10,90},{1,54000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 3
		,cond_all_lev => 0
	};
get(40045) -> 
	#{
		id => 40045
		,name => ?T("速度")
		,group_id => 4004
		,loss => [{10,126},{1,75600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 4
		,cond_all_lev => 0
	};
get(40055) -> 
	#{
		id => 40055
		,name => ?T("速度")
		,group_id => 4005
		,loss => [{10,162},{1,97200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 5
		,cond_all_lev => 0
	};
get(40065) -> 
	#{
		id => 40065
		,name => ?T("速度")
		,group_id => 4006
		,loss => [{10,198},{1,118800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 6
		,cond_all_lev => 0
	};
get(40075) -> 
	#{
		id => 40075
		,name => ?T("速度")
		,group_id => 4007
		,loss => [{10,234},{1,140400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 7
		,cond_all_lev => 0
	};
get(40085) -> 
	#{
		id => 40085
		,name => ?T("速度")
		,group_id => 4008
		,loss => [{10,270},{1,162000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 8
		,cond_all_lev => 0
	};
get(40095) -> 
	#{
		id => 40095
		,name => ?T("速度")
		,group_id => 4009
		,loss => [{10,306},{1,183600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 9
		,cond_all_lev => 0
	};
get(40105) -> 
	#{
		id => 40105
		,name => ?T("速度")
		,group_id => 4010
		,loss => [{10,378},{1,226800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 10
		,cond_all_lev => 0
	};
get(40115) -> 
	#{
		id => 40115
		,name => ?T("速度")
		,group_id => 4011
		,loss => [{10,450},{1,270000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 11
		,cond_all_lev => 1
	};
get(40125) -> 
	#{
		id => 40125
		,name => ?T("速度")
		,group_id => 4012
		,loss => [{10,522},{1,313200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 12
		,cond_all_lev => 2
	};
get(40135) -> 
	#{
		id => 40135
		,name => ?T("速度")
		,group_id => 4013
		,loss => [{10,594},{1,356400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 13
		,cond_all_lev => 3
	};
get(40145) -> 
	#{
		id => 40145
		,name => ?T("速度")
		,group_id => 4014
		,loss => [{10,666},{1,399600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 14
		,cond_all_lev => 4
	};
get(40155) -> 
	#{
		id => 40155
		,name => ?T("速度")
		,group_id => 4015
		,loss => [{10,738},{1,442800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 15
		,cond_all_lev => 5
	};
get(40165) -> 
	#{
		id => 40165
		,name => ?T("速度")
		,group_id => 4016
		,loss => [{10,810},{1,486000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 16
		,cond_all_lev => 6
	};
get(40175) -> 
	#{
		id => 40175
		,name => ?T("速度")
		,group_id => 4017
		,loss => [{10,882},{1,529200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 17
		,cond_all_lev => 7
	};
get(40185) -> 
	#{
		id => 40185
		,name => ?T("速度")
		,group_id => 4018
		,loss => [{10,954},{1,572400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 18
		,cond_all_lev => 8
	};
get(40195) -> 
	#{
		id => 40195
		,name => ?T("速度")
		,group_id => 4019
		,loss => [{10,1026},{1,615600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 19
		,cond_all_lev => 9
	};
get(40205) -> 
	#{
		id => 40205
		,name => ?T("速度")
		,group_id => 4020
		,loss => [{10,1134},{1,680400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 20
		,cond_all_lev => 10
	};
get(40215) -> 
	#{
		id => 40215
		,name => ?T("速度")
		,group_id => 4021
		,loss => [{10,1242},{1,745200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 21
		,cond_all_lev => 11
	};
get(40225) -> 
	#{
		id => 40225
		,name => ?T("速度")
		,group_id => 4022
		,loss => [{10,1350},{1,810000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 22
		,cond_all_lev => 12
	};
get(40235) -> 
	#{
		id => 40235
		,name => ?T("速度")
		,group_id => 4023
		,loss => [{10,1458},{1,874800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 23
		,cond_all_lev => 13
	};
get(40245) -> 
	#{
		id => 40245
		,name => ?T("速度")
		,group_id => 4024
		,loss => [{10,1566},{1,939600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 24
		,cond_all_lev => 14
	};
get(40255) -> 
	#{
		id => 40255
		,name => ?T("速度")
		,group_id => 4025
		,loss => [{10,1674},{1,1004400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 25
		,cond_all_lev => 15
	};
get(40265) -> 
	#{
		id => 40265
		,name => ?T("速度")
		,group_id => 4026
		,loss => [{10,1782},{1,1069200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 26
		,cond_all_lev => 16
	};
get(40275) -> 
	#{
		id => 40275
		,name => ?T("速度")
		,group_id => 4027
		,loss => [{10,1890},{1,1134000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 27
		,cond_all_lev => 17
	};
get(40285) -> 
	#{
		id => 40285
		,name => ?T("速度")
		,group_id => 4028
		,loss => [{10,1998},{1,1198800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 28
		,cond_all_lev => 18
	};
get(40295) -> 
	#{
		id => 40295
		,name => ?T("速度")
		,group_id => 4029
		,loss => [{10,2106},{1,1263600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 29
		,cond_all_lev => 19
	};
get(40305) -> 
	#{
		id => 40305
		,name => ?T("速度")
		,group_id => 4030
		,loss => [{10,2250},{1,1350000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 30
		,cond_all_lev => 20
	};
get(40315) -> 
	#{
		id => 40315
		,name => ?T("速度")
		,group_id => 4031
		,loss => [{10,2394},{1,1436400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 31
		,cond_all_lev => 21
	};
get(40325) -> 
	#{
		id => 40325
		,name => ?T("速度")
		,group_id => 4032
		,loss => [{10,2538},{1,1522800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 32
		,cond_all_lev => 22
	};
get(40335) -> 
	#{
		id => 40335
		,name => ?T("速度")
		,group_id => 4033
		,loss => [{10,2682},{1,1609200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 33
		,cond_all_lev => 23
	};
get(40345) -> 
	#{
		id => 40345
		,name => ?T("速度")
		,group_id => 4034
		,loss => [{10,2826},{1,1695600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 34
		,cond_all_lev => 24
	};
get(40355) -> 
	#{
		id => 40355
		,name => ?T("速度")
		,group_id => 4035
		,loss => [{10,2970},{1,1782000}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 35
		,cond_all_lev => 25
	};
get(40365) -> 
	#{
		id => 40365
		,name => ?T("速度")
		,group_id => 4036
		,loss => [{10,3114},{1,1868400}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 36
		,cond_all_lev => 26
	};
get(40375) -> 
	#{
		id => 40375
		,name => ?T("速度")
		,group_id => 4037
		,loss => [{10,3258},{1,1954800}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 37
		,cond_all_lev => 27
	};
get(40385) -> 
	#{
		id => 40385
		,name => ?T("速度")
		,group_id => 4038
		,loss => [{10,3402},{1,2041200}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 38
		,cond_all_lev => 28
	};
get(40395) -> 
	#{
		id => 40395
		,name => ?T("速度")
		,group_id => 4039
		,loss => [{10,3546},{1,2127600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 39
		,cond_all_lev => 29
	};
get(40405) -> 
	#{
		id => 40405
		,name => ?T("速度")
		,group_id => 4040
		,loss => [{10,3726},{1,2235600}]
		,seq => 5
		,guild_lev => 1
		,attr_list => [{speed,4}]
		,lev => 40
		,cond_all_lev => 30
	};
get(40016) -> 
	#{
		id => 40016
		,name => ?T("魔法免伤")
		,group_id => 4001
		,loss => [{10,20},{1,12000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 1
		,cond_all_lev => 0
	};
get(40026) -> 
	#{
		id => 40026
		,name => ?T("魔法免伤")
		,group_id => 4002
		,loss => [{10,60},{1,36000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 2
		,cond_all_lev => 0
	};
get(40036) -> 
	#{
		id => 40036
		,name => ?T("魔法免伤")
		,group_id => 4003
		,loss => [{10,100},{1,60000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 3
		,cond_all_lev => 0
	};
get(40046) -> 
	#{
		id => 40046
		,name => ?T("魔法免伤")
		,group_id => 4004
		,loss => [{10,140},{1,84000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 4
		,cond_all_lev => 0
	};
get(40056) -> 
	#{
		id => 40056
		,name => ?T("魔法免伤")
		,group_id => 4005
		,loss => [{10,180},{1,108000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 5
		,cond_all_lev => 0
	};
get(40066) -> 
	#{
		id => 40066
		,name => ?T("魔法免伤")
		,group_id => 4006
		,loss => [{10,220},{1,132000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 6
		,cond_all_lev => 0
	};
get(40076) -> 
	#{
		id => 40076
		,name => ?T("魔法免伤")
		,group_id => 4007
		,loss => [{10,260},{1,156000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 7
		,cond_all_lev => 0
	};
get(40086) -> 
	#{
		id => 40086
		,name => ?T("魔法免伤")
		,group_id => 4008
		,loss => [{10,300},{1,180000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 8
		,cond_all_lev => 0
	};
get(40096) -> 
	#{
		id => 40096
		,name => ?T("魔法免伤")
		,group_id => 4009
		,loss => [{10,340},{1,204000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 9
		,cond_all_lev => 0
	};
get(40106) -> 
	#{
		id => 40106
		,name => ?T("魔法免伤")
		,group_id => 4010
		,loss => [{10,420},{1,252000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 10
		,cond_all_lev => 0
	};
get(40116) -> 
	#{
		id => 40116
		,name => ?T("魔法免伤")
		,group_id => 4011
		,loss => [{10,500},{1,300000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 11
		,cond_all_lev => 1
	};
get(40126) -> 
	#{
		id => 40126
		,name => ?T("魔法免伤")
		,group_id => 4012
		,loss => [{10,580},{1,348000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 12
		,cond_all_lev => 2
	};
get(40136) -> 
	#{
		id => 40136
		,name => ?T("魔法免伤")
		,group_id => 4013
		,loss => [{10,660},{1,396000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 13
		,cond_all_lev => 3
	};
get(40146) -> 
	#{
		id => 40146
		,name => ?T("魔法免伤")
		,group_id => 4014
		,loss => [{10,740},{1,444000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 14
		,cond_all_lev => 4
	};
get(40156) -> 
	#{
		id => 40156
		,name => ?T("魔法免伤")
		,group_id => 4015
		,loss => [{10,820},{1,492000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 15
		,cond_all_lev => 5
	};
get(40166) -> 
	#{
		id => 40166
		,name => ?T("魔法免伤")
		,group_id => 4016
		,loss => [{10,900},{1,540000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 16
		,cond_all_lev => 6
	};
get(40176) -> 
	#{
		id => 40176
		,name => ?T("魔法免伤")
		,group_id => 4017
		,loss => [{10,980},{1,588000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 17
		,cond_all_lev => 7
	};
get(40186) -> 
	#{
		id => 40186
		,name => ?T("魔法免伤")
		,group_id => 4018
		,loss => [{10,1060},{1,636000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 18
		,cond_all_lev => 8
	};
get(40196) -> 
	#{
		id => 40196
		,name => ?T("魔法免伤")
		,group_id => 4019
		,loss => [{10,1140},{1,684000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 19
		,cond_all_lev => 9
	};
get(40206) -> 
	#{
		id => 40206
		,name => ?T("魔法免伤")
		,group_id => 4020
		,loss => [{10,1260},{1,756000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 20
		,cond_all_lev => 10
	};
get(40216) -> 
	#{
		id => 40216
		,name => ?T("魔法免伤")
		,group_id => 4021
		,loss => [{10,1380},{1,828000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 21
		,cond_all_lev => 11
	};
get(40226) -> 
	#{
		id => 40226
		,name => ?T("魔法免伤")
		,group_id => 4022
		,loss => [{10,1500},{1,900000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 22
		,cond_all_lev => 12
	};
get(40236) -> 
	#{
		id => 40236
		,name => ?T("魔法免伤")
		,group_id => 4023
		,loss => [{10,1620},{1,972000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 23
		,cond_all_lev => 13
	};
get(40246) -> 
	#{
		id => 40246
		,name => ?T("魔法免伤")
		,group_id => 4024
		,loss => [{10,1740},{1,1044000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 24
		,cond_all_lev => 14
	};
get(40256) -> 
	#{
		id => 40256
		,name => ?T("魔法免伤")
		,group_id => 4025
		,loss => [{10,1860},{1,1116000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 25
		,cond_all_lev => 15
	};
get(40266) -> 
	#{
		id => 40266
		,name => ?T("魔法免伤")
		,group_id => 4026
		,loss => [{10,1980},{1,1188000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 26
		,cond_all_lev => 16
	};
get(40276) -> 
	#{
		id => 40276
		,name => ?T("魔法免伤")
		,group_id => 4027
		,loss => [{10,2100},{1,1260000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 27
		,cond_all_lev => 17
	};
get(40286) -> 
	#{
		id => 40286
		,name => ?T("魔法免伤")
		,group_id => 4028
		,loss => [{10,2220},{1,1332000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 28
		,cond_all_lev => 18
	};
get(40296) -> 
	#{
		id => 40296
		,name => ?T("魔法免伤")
		,group_id => 4029
		,loss => [{10,2340},{1,1404000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 29
		,cond_all_lev => 19
	};
get(40306) -> 
	#{
		id => 40306
		,name => ?T("魔法免伤")
		,group_id => 4030
		,loss => [{10,2500},{1,1500000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 30
		,cond_all_lev => 20
	};
get(40316) -> 
	#{
		id => 40316
		,name => ?T("魔法免伤")
		,group_id => 4031
		,loss => [{10,2660},{1,1596000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 31
		,cond_all_lev => 21
	};
get(40326) -> 
	#{
		id => 40326
		,name => ?T("魔法免伤")
		,group_id => 4032
		,loss => [{10,2820},{1,1692000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 32
		,cond_all_lev => 22
	};
get(40336) -> 
	#{
		id => 40336
		,name => ?T("魔法免伤")
		,group_id => 4033
		,loss => [{10,2980},{1,1788000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 33
		,cond_all_lev => 23
	};
get(40346) -> 
	#{
		id => 40346
		,name => ?T("魔法免伤")
		,group_id => 4034
		,loss => [{10,3140},{1,1884000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 34
		,cond_all_lev => 24
	};
get(40356) -> 
	#{
		id => 40356
		,name => ?T("魔法免伤")
		,group_id => 4035
		,loss => [{10,3300},{1,1980000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 35
		,cond_all_lev => 25
	};
get(40366) -> 
	#{
		id => 40366
		,name => ?T("魔法免伤")
		,group_id => 4036
		,loss => [{10,3460},{1,2076000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 36
		,cond_all_lev => 26
	};
get(40376) -> 
	#{
		id => 40376
		,name => ?T("魔法免伤")
		,group_id => 4037
		,loss => [{10,3620},{1,2172000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 37
		,cond_all_lev => 27
	};
get(40386) -> 
	#{
		id => 40386
		,name => ?T("魔法免伤")
		,group_id => 4038
		,loss => [{10,3780},{1,2268000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 38
		,cond_all_lev => 28
	};
get(40396) -> 
	#{
		id => 40396
		,name => ?T("魔法免伤")
		,group_id => 4039
		,loss => [{10,3940},{1,2364000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 39
		,cond_all_lev => 29
	};
get(40406) -> 
	#{
		id => 40406
		,name => ?T("魔法免伤")
		,group_id => 4040
		,loss => [{10,4140},{1,2484000}]
		,seq => 6
		,guild_lev => 1
		,attr_list => [{res_s,5}]
		,lev => 40
		,cond_all_lev => 30
	};
get(_)->#{}.

skill_id({1001, 1}) -> 10011;
skill_id({1002, 1}) -> 10021;
skill_id({1003, 1}) -> 10031;
skill_id({1004, 1}) -> 10041;
skill_id({1005, 1}) -> 10051;
skill_id({1006, 1}) -> 10061;
skill_id({1007, 1}) -> 10071;
skill_id({1008, 1}) -> 10081;
skill_id({1009, 1}) -> 10091;
skill_id({1010, 1}) -> 10101;
skill_id({1011, 1}) -> 10111;
skill_id({1012, 1}) -> 10121;
skill_id({1013, 1}) -> 10131;
skill_id({1014, 1}) -> 10141;
skill_id({1015, 1}) -> 10151;
skill_id({1016, 1}) -> 10161;
skill_id({1017, 1}) -> 10171;
skill_id({1018, 1}) -> 10181;
skill_id({1019, 1}) -> 10191;
skill_id({1020, 1}) -> 10201;
skill_id({1021, 1}) -> 10211;
skill_id({1022, 1}) -> 10221;
skill_id({1023, 1}) -> 10231;
skill_id({1024, 1}) -> 10241;
skill_id({1025, 1}) -> 10251;
skill_id({1026, 1}) -> 10261;
skill_id({1027, 1}) -> 10271;
skill_id({1028, 1}) -> 10281;
skill_id({1029, 1}) -> 10291;
skill_id({1030, 1}) -> 10301;
skill_id({1031, 1}) -> 10311;
skill_id({1032, 1}) -> 10321;
skill_id({1033, 1}) -> 10331;
skill_id({1034, 1}) -> 10341;
skill_id({1035, 1}) -> 10351;
skill_id({1036, 1}) -> 10361;
skill_id({1037, 1}) -> 10371;
skill_id({1038, 1}) -> 10381;
skill_id({1039, 1}) -> 10391;
skill_id({1040, 1}) -> 10401;
skill_id({1001, 2}) -> 10012;
skill_id({1002, 2}) -> 10022;
skill_id({1003, 2}) -> 10032;
skill_id({1004, 2}) -> 10042;
skill_id({1005, 2}) -> 10052;
skill_id({1006, 2}) -> 10062;
skill_id({1007, 2}) -> 10072;
skill_id({1008, 2}) -> 10082;
skill_id({1009, 2}) -> 10092;
skill_id({1010, 2}) -> 10102;
skill_id({1011, 2}) -> 10112;
skill_id({1012, 2}) -> 10122;
skill_id({1013, 2}) -> 10132;
skill_id({1014, 2}) -> 10142;
skill_id({1015, 2}) -> 10152;
skill_id({1016, 2}) -> 10162;
skill_id({1017, 2}) -> 10172;
skill_id({1018, 2}) -> 10182;
skill_id({1019, 2}) -> 10192;
skill_id({1020, 2}) -> 10202;
skill_id({1021, 2}) -> 10212;
skill_id({1022, 2}) -> 10222;
skill_id({1023, 2}) -> 10232;
skill_id({1024, 2}) -> 10242;
skill_id({1025, 2}) -> 10252;
skill_id({1026, 2}) -> 10262;
skill_id({1027, 2}) -> 10272;
skill_id({1028, 2}) -> 10282;
skill_id({1029, 2}) -> 10292;
skill_id({1030, 2}) -> 10302;
skill_id({1031, 2}) -> 10312;
skill_id({1032, 2}) -> 10322;
skill_id({1033, 2}) -> 10332;
skill_id({1034, 2}) -> 10342;
skill_id({1035, 2}) -> 10352;
skill_id({1036, 2}) -> 10362;
skill_id({1037, 2}) -> 10372;
skill_id({1038, 2}) -> 10382;
skill_id({1039, 2}) -> 10392;
skill_id({1040, 2}) -> 10402;
skill_id({1001, 3}) -> 10013;
skill_id({1002, 3}) -> 10023;
skill_id({1003, 3}) -> 10033;
skill_id({1004, 3}) -> 10043;
skill_id({1005, 3}) -> 10053;
skill_id({1006, 3}) -> 10063;
skill_id({1007, 3}) -> 10073;
skill_id({1008, 3}) -> 10083;
skill_id({1009, 3}) -> 10093;
skill_id({1010, 3}) -> 10103;
skill_id({1011, 3}) -> 10113;
skill_id({1012, 3}) -> 10123;
skill_id({1013, 3}) -> 10133;
skill_id({1014, 3}) -> 10143;
skill_id({1015, 3}) -> 10153;
skill_id({1016, 3}) -> 10163;
skill_id({1017, 3}) -> 10173;
skill_id({1018, 3}) -> 10183;
skill_id({1019, 3}) -> 10193;
skill_id({1020, 3}) -> 10203;
skill_id({1021, 3}) -> 10213;
skill_id({1022, 3}) -> 10223;
skill_id({1023, 3}) -> 10233;
skill_id({1024, 3}) -> 10243;
skill_id({1025, 3}) -> 10253;
skill_id({1026, 3}) -> 10263;
skill_id({1027, 3}) -> 10273;
skill_id({1028, 3}) -> 10283;
skill_id({1029, 3}) -> 10293;
skill_id({1030, 3}) -> 10303;
skill_id({1031, 3}) -> 10313;
skill_id({1032, 3}) -> 10323;
skill_id({1033, 3}) -> 10333;
skill_id({1034, 3}) -> 10343;
skill_id({1035, 3}) -> 10353;
skill_id({1036, 3}) -> 10363;
skill_id({1037, 3}) -> 10373;
skill_id({1038, 3}) -> 10383;
skill_id({1039, 3}) -> 10393;
skill_id({1040, 3}) -> 10403;
skill_id({1001, 4}) -> 10014;
skill_id({1002, 4}) -> 10024;
skill_id({1003, 4}) -> 10034;
skill_id({1004, 4}) -> 10044;
skill_id({1005, 4}) -> 10054;
skill_id({1006, 4}) -> 10064;
skill_id({1007, 4}) -> 10074;
skill_id({1008, 4}) -> 10084;
skill_id({1009, 4}) -> 10094;
skill_id({1010, 4}) -> 10104;
skill_id({1011, 4}) -> 10114;
skill_id({1012, 4}) -> 10124;
skill_id({1013, 4}) -> 10134;
skill_id({1014, 4}) -> 10144;
skill_id({1015, 4}) -> 10154;
skill_id({1016, 4}) -> 10164;
skill_id({1017, 4}) -> 10174;
skill_id({1018, 4}) -> 10184;
skill_id({1019, 4}) -> 10194;
skill_id({1020, 4}) -> 10204;
skill_id({1021, 4}) -> 10214;
skill_id({1022, 4}) -> 10224;
skill_id({1023, 4}) -> 10234;
skill_id({1024, 4}) -> 10244;
skill_id({1025, 4}) -> 10254;
skill_id({1026, 4}) -> 10264;
skill_id({1027, 4}) -> 10274;
skill_id({1028, 4}) -> 10284;
skill_id({1029, 4}) -> 10294;
skill_id({1030, 4}) -> 10304;
skill_id({1031, 4}) -> 10314;
skill_id({1032, 4}) -> 10324;
skill_id({1033, 4}) -> 10334;
skill_id({1034, 4}) -> 10344;
skill_id({1035, 4}) -> 10354;
skill_id({1036, 4}) -> 10364;
skill_id({1037, 4}) -> 10374;
skill_id({1038, 4}) -> 10384;
skill_id({1039, 4}) -> 10394;
skill_id({1040, 4}) -> 10404;
skill_id({1001, 5}) -> 10015;
skill_id({1002, 5}) -> 10025;
skill_id({1003, 5}) -> 10035;
skill_id({1004, 5}) -> 10045;
skill_id({1005, 5}) -> 10055;
skill_id({1006, 5}) -> 10065;
skill_id({1007, 5}) -> 10075;
skill_id({1008, 5}) -> 10085;
skill_id({1009, 5}) -> 10095;
skill_id({1010, 5}) -> 10105;
skill_id({1011, 5}) -> 10115;
skill_id({1012, 5}) -> 10125;
skill_id({1013, 5}) -> 10135;
skill_id({1014, 5}) -> 10145;
skill_id({1015, 5}) -> 10155;
skill_id({1016, 5}) -> 10165;
skill_id({1017, 5}) -> 10175;
skill_id({1018, 5}) -> 10185;
skill_id({1019, 5}) -> 10195;
skill_id({1020, 5}) -> 10205;
skill_id({1021, 5}) -> 10215;
skill_id({1022, 5}) -> 10225;
skill_id({1023, 5}) -> 10235;
skill_id({1024, 5}) -> 10245;
skill_id({1025, 5}) -> 10255;
skill_id({1026, 5}) -> 10265;
skill_id({1027, 5}) -> 10275;
skill_id({1028, 5}) -> 10285;
skill_id({1029, 5}) -> 10295;
skill_id({1030, 5}) -> 10305;
skill_id({1031, 5}) -> 10315;
skill_id({1032, 5}) -> 10325;
skill_id({1033, 5}) -> 10335;
skill_id({1034, 5}) -> 10345;
skill_id({1035, 5}) -> 10355;
skill_id({1036, 5}) -> 10365;
skill_id({1037, 5}) -> 10375;
skill_id({1038, 5}) -> 10385;
skill_id({1039, 5}) -> 10395;
skill_id({1040, 5}) -> 10405;
skill_id({1001, 6}) -> 10016;
skill_id({1002, 6}) -> 10026;
skill_id({1003, 6}) -> 10036;
skill_id({1004, 6}) -> 10046;
skill_id({1005, 6}) -> 10056;
skill_id({1006, 6}) -> 10066;
skill_id({1007, 6}) -> 10076;
skill_id({1008, 6}) -> 10086;
skill_id({1009, 6}) -> 10096;
skill_id({1010, 6}) -> 10106;
skill_id({1011, 6}) -> 10116;
skill_id({1012, 6}) -> 10126;
skill_id({1013, 6}) -> 10136;
skill_id({1014, 6}) -> 10146;
skill_id({1015, 6}) -> 10156;
skill_id({1016, 6}) -> 10166;
skill_id({1017, 6}) -> 10176;
skill_id({1018, 6}) -> 10186;
skill_id({1019, 6}) -> 10196;
skill_id({1020, 6}) -> 10206;
skill_id({1021, 6}) -> 10216;
skill_id({1022, 6}) -> 10226;
skill_id({1023, 6}) -> 10236;
skill_id({1024, 6}) -> 10246;
skill_id({1025, 6}) -> 10256;
skill_id({1026, 6}) -> 10266;
skill_id({1027, 6}) -> 10276;
skill_id({1028, 6}) -> 10286;
skill_id({1029, 6}) -> 10296;
skill_id({1030, 6}) -> 10306;
skill_id({1031, 6}) -> 10316;
skill_id({1032, 6}) -> 10326;
skill_id({1033, 6}) -> 10336;
skill_id({1034, 6}) -> 10346;
skill_id({1035, 6}) -> 10356;
skill_id({1036, 6}) -> 10366;
skill_id({1037, 6}) -> 10376;
skill_id({1038, 6}) -> 10386;
skill_id({1039, 6}) -> 10396;
skill_id({1040, 6}) -> 10406;
skill_id({2001, 1}) -> 20011;
skill_id({2002, 1}) -> 20021;
skill_id({2003, 1}) -> 20031;
skill_id({2004, 1}) -> 20041;
skill_id({2005, 1}) -> 20051;
skill_id({2006, 1}) -> 20061;
skill_id({2007, 1}) -> 20071;
skill_id({2008, 1}) -> 20081;
skill_id({2009, 1}) -> 20091;
skill_id({2010, 1}) -> 20101;
skill_id({2011, 1}) -> 20111;
skill_id({2012, 1}) -> 20121;
skill_id({2013, 1}) -> 20131;
skill_id({2014, 1}) -> 20141;
skill_id({2015, 1}) -> 20151;
skill_id({2016, 1}) -> 20161;
skill_id({2017, 1}) -> 20171;
skill_id({2018, 1}) -> 20181;
skill_id({2019, 1}) -> 20191;
skill_id({2020, 1}) -> 20201;
skill_id({2021, 1}) -> 20211;
skill_id({2022, 1}) -> 20221;
skill_id({2023, 1}) -> 20231;
skill_id({2024, 1}) -> 20241;
skill_id({2025, 1}) -> 20251;
skill_id({2026, 1}) -> 20261;
skill_id({2027, 1}) -> 20271;
skill_id({2028, 1}) -> 20281;
skill_id({2029, 1}) -> 20291;
skill_id({2030, 1}) -> 20301;
skill_id({2031, 1}) -> 20311;
skill_id({2032, 1}) -> 20321;
skill_id({2033, 1}) -> 20331;
skill_id({2034, 1}) -> 20341;
skill_id({2035, 1}) -> 20351;
skill_id({2036, 1}) -> 20361;
skill_id({2037, 1}) -> 20371;
skill_id({2038, 1}) -> 20381;
skill_id({2039, 1}) -> 20391;
skill_id({2040, 1}) -> 20401;
skill_id({2001, 2}) -> 20012;
skill_id({2002, 2}) -> 20022;
skill_id({2003, 2}) -> 20032;
skill_id({2004, 2}) -> 20042;
skill_id({2005, 2}) -> 20052;
skill_id({2006, 2}) -> 20062;
skill_id({2007, 2}) -> 20072;
skill_id({2008, 2}) -> 20082;
skill_id({2009, 2}) -> 20092;
skill_id({2010, 2}) -> 20102;
skill_id({2011, 2}) -> 20112;
skill_id({2012, 2}) -> 20122;
skill_id({2013, 2}) -> 20132;
skill_id({2014, 2}) -> 20142;
skill_id({2015, 2}) -> 20152;
skill_id({2016, 2}) -> 20162;
skill_id({2017, 2}) -> 20172;
skill_id({2018, 2}) -> 20182;
skill_id({2019, 2}) -> 20192;
skill_id({2020, 2}) -> 20202;
skill_id({2021, 2}) -> 20212;
skill_id({2022, 2}) -> 20222;
skill_id({2023, 2}) -> 20232;
skill_id({2024, 2}) -> 20242;
skill_id({2025, 2}) -> 20252;
skill_id({2026, 2}) -> 20262;
skill_id({2027, 2}) -> 20272;
skill_id({2028, 2}) -> 20282;
skill_id({2029, 2}) -> 20292;
skill_id({2030, 2}) -> 20302;
skill_id({2031, 2}) -> 20312;
skill_id({2032, 2}) -> 20322;
skill_id({2033, 2}) -> 20332;
skill_id({2034, 2}) -> 20342;
skill_id({2035, 2}) -> 20352;
skill_id({2036, 2}) -> 20362;
skill_id({2037, 2}) -> 20372;
skill_id({2038, 2}) -> 20382;
skill_id({2039, 2}) -> 20392;
skill_id({2040, 2}) -> 20402;
skill_id({2001, 3}) -> 20013;
skill_id({2002, 3}) -> 20023;
skill_id({2003, 3}) -> 20033;
skill_id({2004, 3}) -> 20043;
skill_id({2005, 3}) -> 20053;
skill_id({2006, 3}) -> 20063;
skill_id({2007, 3}) -> 20073;
skill_id({2008, 3}) -> 20083;
skill_id({2009, 3}) -> 20093;
skill_id({2010, 3}) -> 20103;
skill_id({2011, 3}) -> 20113;
skill_id({2012, 3}) -> 20123;
skill_id({2013, 3}) -> 20133;
skill_id({2014, 3}) -> 20143;
skill_id({2015, 3}) -> 20153;
skill_id({2016, 3}) -> 20163;
skill_id({2017, 3}) -> 20173;
skill_id({2018, 3}) -> 20183;
skill_id({2019, 3}) -> 20193;
skill_id({2020, 3}) -> 20203;
skill_id({2021, 3}) -> 20213;
skill_id({2022, 3}) -> 20223;
skill_id({2023, 3}) -> 20233;
skill_id({2024, 3}) -> 20243;
skill_id({2025, 3}) -> 20253;
skill_id({2026, 3}) -> 20263;
skill_id({2027, 3}) -> 20273;
skill_id({2028, 3}) -> 20283;
skill_id({2029, 3}) -> 20293;
skill_id({2030, 3}) -> 20303;
skill_id({2031, 3}) -> 20313;
skill_id({2032, 3}) -> 20323;
skill_id({2033, 3}) -> 20333;
skill_id({2034, 3}) -> 20343;
skill_id({2035, 3}) -> 20353;
skill_id({2036, 3}) -> 20363;
skill_id({2037, 3}) -> 20373;
skill_id({2038, 3}) -> 20383;
skill_id({2039, 3}) -> 20393;
skill_id({2040, 3}) -> 20403;
skill_id({2001, 4}) -> 20014;
skill_id({2002, 4}) -> 20024;
skill_id({2003, 4}) -> 20034;
skill_id({2004, 4}) -> 20044;
skill_id({2005, 4}) -> 20054;
skill_id({2006, 4}) -> 20064;
skill_id({2007, 4}) -> 20074;
skill_id({2008, 4}) -> 20084;
skill_id({2009, 4}) -> 20094;
skill_id({2010, 4}) -> 20104;
skill_id({2011, 4}) -> 20114;
skill_id({2012, 4}) -> 20124;
skill_id({2013, 4}) -> 20134;
skill_id({2014, 4}) -> 20144;
skill_id({2015, 4}) -> 20154;
skill_id({2016, 4}) -> 20164;
skill_id({2017, 4}) -> 20174;
skill_id({2018, 4}) -> 20184;
skill_id({2019, 4}) -> 20194;
skill_id({2020, 4}) -> 20204;
skill_id({2021, 4}) -> 20214;
skill_id({2022, 4}) -> 20224;
skill_id({2023, 4}) -> 20234;
skill_id({2024, 4}) -> 20244;
skill_id({2025, 4}) -> 20254;
skill_id({2026, 4}) -> 20264;
skill_id({2027, 4}) -> 20274;
skill_id({2028, 4}) -> 20284;
skill_id({2029, 4}) -> 20294;
skill_id({2030, 4}) -> 20304;
skill_id({2031, 4}) -> 20314;
skill_id({2032, 4}) -> 20324;
skill_id({2033, 4}) -> 20334;
skill_id({2034, 4}) -> 20344;
skill_id({2035, 4}) -> 20354;
skill_id({2036, 4}) -> 20364;
skill_id({2037, 4}) -> 20374;
skill_id({2038, 4}) -> 20384;
skill_id({2039, 4}) -> 20394;
skill_id({2040, 4}) -> 20404;
skill_id({2001, 5}) -> 20015;
skill_id({2002, 5}) -> 20025;
skill_id({2003, 5}) -> 20035;
skill_id({2004, 5}) -> 20045;
skill_id({2005, 5}) -> 20055;
skill_id({2006, 5}) -> 20065;
skill_id({2007, 5}) -> 20075;
skill_id({2008, 5}) -> 20085;
skill_id({2009, 5}) -> 20095;
skill_id({2010, 5}) -> 20105;
skill_id({2011, 5}) -> 20115;
skill_id({2012, 5}) -> 20125;
skill_id({2013, 5}) -> 20135;
skill_id({2014, 5}) -> 20145;
skill_id({2015, 5}) -> 20155;
skill_id({2016, 5}) -> 20165;
skill_id({2017, 5}) -> 20175;
skill_id({2018, 5}) -> 20185;
skill_id({2019, 5}) -> 20195;
skill_id({2020, 5}) -> 20205;
skill_id({2021, 5}) -> 20215;
skill_id({2022, 5}) -> 20225;
skill_id({2023, 5}) -> 20235;
skill_id({2024, 5}) -> 20245;
skill_id({2025, 5}) -> 20255;
skill_id({2026, 5}) -> 20265;
skill_id({2027, 5}) -> 20275;
skill_id({2028, 5}) -> 20285;
skill_id({2029, 5}) -> 20295;
skill_id({2030, 5}) -> 20305;
skill_id({2031, 5}) -> 20315;
skill_id({2032, 5}) -> 20325;
skill_id({2033, 5}) -> 20335;
skill_id({2034, 5}) -> 20345;
skill_id({2035, 5}) -> 20355;
skill_id({2036, 5}) -> 20365;
skill_id({2037, 5}) -> 20375;
skill_id({2038, 5}) -> 20385;
skill_id({2039, 5}) -> 20395;
skill_id({2040, 5}) -> 20405;
skill_id({2001, 6}) -> 20016;
skill_id({2002, 6}) -> 20026;
skill_id({2003, 6}) -> 20036;
skill_id({2004, 6}) -> 20046;
skill_id({2005, 6}) -> 20056;
skill_id({2006, 6}) -> 20066;
skill_id({2007, 6}) -> 20076;
skill_id({2008, 6}) -> 20086;
skill_id({2009, 6}) -> 20096;
skill_id({2010, 6}) -> 20106;
skill_id({2011, 6}) -> 20116;
skill_id({2012, 6}) -> 20126;
skill_id({2013, 6}) -> 20136;
skill_id({2014, 6}) -> 20146;
skill_id({2015, 6}) -> 20156;
skill_id({2016, 6}) -> 20166;
skill_id({2017, 6}) -> 20176;
skill_id({2018, 6}) -> 20186;
skill_id({2019, 6}) -> 20196;
skill_id({2020, 6}) -> 20206;
skill_id({2021, 6}) -> 20216;
skill_id({2022, 6}) -> 20226;
skill_id({2023, 6}) -> 20236;
skill_id({2024, 6}) -> 20246;
skill_id({2025, 6}) -> 20256;
skill_id({2026, 6}) -> 20266;
skill_id({2027, 6}) -> 20276;
skill_id({2028, 6}) -> 20286;
skill_id({2029, 6}) -> 20296;
skill_id({2030, 6}) -> 20306;
skill_id({2031, 6}) -> 20316;
skill_id({2032, 6}) -> 20326;
skill_id({2033, 6}) -> 20336;
skill_id({2034, 6}) -> 20346;
skill_id({2035, 6}) -> 20356;
skill_id({2036, 6}) -> 20366;
skill_id({2037, 6}) -> 20376;
skill_id({2038, 6}) -> 20386;
skill_id({2039, 6}) -> 20396;
skill_id({2040, 6}) -> 20406;
skill_id({3001, 1}) -> 30011;
skill_id({3002, 1}) -> 30021;
skill_id({3003, 1}) -> 30031;
skill_id({3004, 1}) -> 30041;
skill_id({3005, 1}) -> 30051;
skill_id({3006, 1}) -> 30061;
skill_id({3007, 1}) -> 30071;
skill_id({3008, 1}) -> 30081;
skill_id({3009, 1}) -> 30091;
skill_id({3010, 1}) -> 30101;
skill_id({3011, 1}) -> 30111;
skill_id({3012, 1}) -> 30121;
skill_id({3013, 1}) -> 30131;
skill_id({3014, 1}) -> 30141;
skill_id({3015, 1}) -> 30151;
skill_id({3016, 1}) -> 30161;
skill_id({3017, 1}) -> 30171;
skill_id({3018, 1}) -> 30181;
skill_id({3019, 1}) -> 30191;
skill_id({3020, 1}) -> 30201;
skill_id({3021, 1}) -> 30211;
skill_id({3022, 1}) -> 30221;
skill_id({3023, 1}) -> 30231;
skill_id({3024, 1}) -> 30241;
skill_id({3025, 1}) -> 30251;
skill_id({3026, 1}) -> 30261;
skill_id({3027, 1}) -> 30271;
skill_id({3028, 1}) -> 30281;
skill_id({3029, 1}) -> 30291;
skill_id({3030, 1}) -> 30301;
skill_id({3031, 1}) -> 30311;
skill_id({3032, 1}) -> 30321;
skill_id({3033, 1}) -> 30331;
skill_id({3034, 1}) -> 30341;
skill_id({3035, 1}) -> 30351;
skill_id({3036, 1}) -> 30361;
skill_id({3037, 1}) -> 30371;
skill_id({3038, 1}) -> 30381;
skill_id({3039, 1}) -> 30391;
skill_id({3040, 1}) -> 30401;
skill_id({3001, 2}) -> 30012;
skill_id({3002, 2}) -> 30022;
skill_id({3003, 2}) -> 30032;
skill_id({3004, 2}) -> 30042;
skill_id({3005, 2}) -> 30052;
skill_id({3006, 2}) -> 30062;
skill_id({3007, 2}) -> 30072;
skill_id({3008, 2}) -> 30082;
skill_id({3009, 2}) -> 30092;
skill_id({3010, 2}) -> 30102;
skill_id({3011, 2}) -> 30112;
skill_id({3012, 2}) -> 30122;
skill_id({3013, 2}) -> 30132;
skill_id({3014, 2}) -> 30142;
skill_id({3015, 2}) -> 30152;
skill_id({3016, 2}) -> 30162;
skill_id({3017, 2}) -> 30172;
skill_id({3018, 2}) -> 30182;
skill_id({3019, 2}) -> 30192;
skill_id({3020, 2}) -> 30202;
skill_id({3021, 2}) -> 30212;
skill_id({3022, 2}) -> 30222;
skill_id({3023, 2}) -> 30232;
skill_id({3024, 2}) -> 30242;
skill_id({3025, 2}) -> 30252;
skill_id({3026, 2}) -> 30262;
skill_id({3027, 2}) -> 30272;
skill_id({3028, 2}) -> 30282;
skill_id({3029, 2}) -> 30292;
skill_id({3030, 2}) -> 30302;
skill_id({3031, 2}) -> 30312;
skill_id({3032, 2}) -> 30322;
skill_id({3033, 2}) -> 30332;
skill_id({3034, 2}) -> 30342;
skill_id({3035, 2}) -> 30352;
skill_id({3036, 2}) -> 30362;
skill_id({3037, 2}) -> 30372;
skill_id({3038, 2}) -> 30382;
skill_id({3039, 2}) -> 30392;
skill_id({3040, 2}) -> 30402;
skill_id({3001, 3}) -> 30013;
skill_id({3002, 3}) -> 30023;
skill_id({3003, 3}) -> 30033;
skill_id({3004, 3}) -> 30043;
skill_id({3005, 3}) -> 30053;
skill_id({3006, 3}) -> 30063;
skill_id({3007, 3}) -> 30073;
skill_id({3008, 3}) -> 30083;
skill_id({3009, 3}) -> 30093;
skill_id({3010, 3}) -> 30103;
skill_id({3011, 3}) -> 30113;
skill_id({3012, 3}) -> 30123;
skill_id({3013, 3}) -> 30133;
skill_id({3014, 3}) -> 30143;
skill_id({3015, 3}) -> 30153;
skill_id({3016, 3}) -> 30163;
skill_id({3017, 3}) -> 30173;
skill_id({3018, 3}) -> 30183;
skill_id({3019, 3}) -> 30193;
skill_id({3020, 3}) -> 30203;
skill_id({3021, 3}) -> 30213;
skill_id({3022, 3}) -> 30223;
skill_id({3023, 3}) -> 30233;
skill_id({3024, 3}) -> 30243;
skill_id({3025, 3}) -> 30253;
skill_id({3026, 3}) -> 30263;
skill_id({3027, 3}) -> 30273;
skill_id({3028, 3}) -> 30283;
skill_id({3029, 3}) -> 30293;
skill_id({3030, 3}) -> 30303;
skill_id({3031, 3}) -> 30313;
skill_id({3032, 3}) -> 30323;
skill_id({3033, 3}) -> 30333;
skill_id({3034, 3}) -> 30343;
skill_id({3035, 3}) -> 30353;
skill_id({3036, 3}) -> 30363;
skill_id({3037, 3}) -> 30373;
skill_id({3038, 3}) -> 30383;
skill_id({3039, 3}) -> 30393;
skill_id({3040, 3}) -> 30403;
skill_id({3001, 4}) -> 30014;
skill_id({3002, 4}) -> 30024;
skill_id({3003, 4}) -> 30034;
skill_id({3004, 4}) -> 30044;
skill_id({3005, 4}) -> 30054;
skill_id({3006, 4}) -> 30064;
skill_id({3007, 4}) -> 30074;
skill_id({3008, 4}) -> 30084;
skill_id({3009, 4}) -> 30094;
skill_id({3010, 4}) -> 30104;
skill_id({3011, 4}) -> 30114;
skill_id({3012, 4}) -> 30124;
skill_id({3013, 4}) -> 30134;
skill_id({3014, 4}) -> 30144;
skill_id({3015, 4}) -> 30154;
skill_id({3016, 4}) -> 30164;
skill_id({3017, 4}) -> 30174;
skill_id({3018, 4}) -> 30184;
skill_id({3019, 4}) -> 30194;
skill_id({3020, 4}) -> 30204;
skill_id({3021, 4}) -> 30214;
skill_id({3022, 4}) -> 30224;
skill_id({3023, 4}) -> 30234;
skill_id({3024, 4}) -> 30244;
skill_id({3025, 4}) -> 30254;
skill_id({3026, 4}) -> 30264;
skill_id({3027, 4}) -> 30274;
skill_id({3028, 4}) -> 30284;
skill_id({3029, 4}) -> 30294;
skill_id({3030, 4}) -> 30304;
skill_id({3031, 4}) -> 30314;
skill_id({3032, 4}) -> 30324;
skill_id({3033, 4}) -> 30334;
skill_id({3034, 4}) -> 30344;
skill_id({3035, 4}) -> 30354;
skill_id({3036, 4}) -> 30364;
skill_id({3037, 4}) -> 30374;
skill_id({3038, 4}) -> 30384;
skill_id({3039, 4}) -> 30394;
skill_id({3040, 4}) -> 30404;
skill_id({3001, 5}) -> 30015;
skill_id({3002, 5}) -> 30025;
skill_id({3003, 5}) -> 30035;
skill_id({3004, 5}) -> 30045;
skill_id({3005, 5}) -> 30055;
skill_id({3006, 5}) -> 30065;
skill_id({3007, 5}) -> 30075;
skill_id({3008, 5}) -> 30085;
skill_id({3009, 5}) -> 30095;
skill_id({3010, 5}) -> 30105;
skill_id({3011, 5}) -> 30115;
skill_id({3012, 5}) -> 30125;
skill_id({3013, 5}) -> 30135;
skill_id({3014, 5}) -> 30145;
skill_id({3015, 5}) -> 30155;
skill_id({3016, 5}) -> 30165;
skill_id({3017, 5}) -> 30175;
skill_id({3018, 5}) -> 30185;
skill_id({3019, 5}) -> 30195;
skill_id({3020, 5}) -> 30205;
skill_id({3021, 5}) -> 30215;
skill_id({3022, 5}) -> 30225;
skill_id({3023, 5}) -> 30235;
skill_id({3024, 5}) -> 30245;
skill_id({3025, 5}) -> 30255;
skill_id({3026, 5}) -> 30265;
skill_id({3027, 5}) -> 30275;
skill_id({3028, 5}) -> 30285;
skill_id({3029, 5}) -> 30295;
skill_id({3030, 5}) -> 30305;
skill_id({3031, 5}) -> 30315;
skill_id({3032, 5}) -> 30325;
skill_id({3033, 5}) -> 30335;
skill_id({3034, 5}) -> 30345;
skill_id({3035, 5}) -> 30355;
skill_id({3036, 5}) -> 30365;
skill_id({3037, 5}) -> 30375;
skill_id({3038, 5}) -> 30385;
skill_id({3039, 5}) -> 30395;
skill_id({3040, 5}) -> 30405;
skill_id({3001, 6}) -> 30016;
skill_id({3002, 6}) -> 30026;
skill_id({3003, 6}) -> 30036;
skill_id({3004, 6}) -> 30046;
skill_id({3005, 6}) -> 30056;
skill_id({3006, 6}) -> 30066;
skill_id({3007, 6}) -> 30076;
skill_id({3008, 6}) -> 30086;
skill_id({3009, 6}) -> 30096;
skill_id({3010, 6}) -> 30106;
skill_id({3011, 6}) -> 30116;
skill_id({3012, 6}) -> 30126;
skill_id({3013, 6}) -> 30136;
skill_id({3014, 6}) -> 30146;
skill_id({3015, 6}) -> 30156;
skill_id({3016, 6}) -> 30166;
skill_id({3017, 6}) -> 30176;
skill_id({3018, 6}) -> 30186;
skill_id({3019, 6}) -> 30196;
skill_id({3020, 6}) -> 30206;
skill_id({3021, 6}) -> 30216;
skill_id({3022, 6}) -> 30226;
skill_id({3023, 6}) -> 30236;
skill_id({3024, 6}) -> 30246;
skill_id({3025, 6}) -> 30256;
skill_id({3026, 6}) -> 30266;
skill_id({3027, 6}) -> 30276;
skill_id({3028, 6}) -> 30286;
skill_id({3029, 6}) -> 30296;
skill_id({3030, 6}) -> 30306;
skill_id({3031, 6}) -> 30316;
skill_id({3032, 6}) -> 30326;
skill_id({3033, 6}) -> 30336;
skill_id({3034, 6}) -> 30346;
skill_id({3035, 6}) -> 30356;
skill_id({3036, 6}) -> 30366;
skill_id({3037, 6}) -> 30376;
skill_id({3038, 6}) -> 30386;
skill_id({3039, 6}) -> 30396;
skill_id({3040, 6}) -> 30406;
skill_id({4001, 1}) -> 40011;
skill_id({4002, 1}) -> 40021;
skill_id({4003, 1}) -> 40031;
skill_id({4004, 1}) -> 40041;
skill_id({4005, 1}) -> 40051;
skill_id({4006, 1}) -> 40061;
skill_id({4007, 1}) -> 40071;
skill_id({4008, 1}) -> 40081;
skill_id({4009, 1}) -> 40091;
skill_id({4010, 1}) -> 40101;
skill_id({4011, 1}) -> 40111;
skill_id({4012, 1}) -> 40121;
skill_id({4013, 1}) -> 40131;
skill_id({4014, 1}) -> 40141;
skill_id({4015, 1}) -> 40151;
skill_id({4016, 1}) -> 40161;
skill_id({4017, 1}) -> 40171;
skill_id({4018, 1}) -> 40181;
skill_id({4019, 1}) -> 40191;
skill_id({4020, 1}) -> 40201;
skill_id({4021, 1}) -> 40211;
skill_id({4022, 1}) -> 40221;
skill_id({4023, 1}) -> 40231;
skill_id({4024, 1}) -> 40241;
skill_id({4025, 1}) -> 40251;
skill_id({4026, 1}) -> 40261;
skill_id({4027, 1}) -> 40271;
skill_id({4028, 1}) -> 40281;
skill_id({4029, 1}) -> 40291;
skill_id({4030, 1}) -> 40301;
skill_id({4031, 1}) -> 40311;
skill_id({4032, 1}) -> 40321;
skill_id({4033, 1}) -> 40331;
skill_id({4034, 1}) -> 40341;
skill_id({4035, 1}) -> 40351;
skill_id({4036, 1}) -> 40361;
skill_id({4037, 1}) -> 40371;
skill_id({4038, 1}) -> 40381;
skill_id({4039, 1}) -> 40391;
skill_id({4040, 1}) -> 40401;
skill_id({4001, 2}) -> 40012;
skill_id({4002, 2}) -> 40022;
skill_id({4003, 2}) -> 40032;
skill_id({4004, 2}) -> 40042;
skill_id({4005, 2}) -> 40052;
skill_id({4006, 2}) -> 40062;
skill_id({4007, 2}) -> 40072;
skill_id({4008, 2}) -> 40082;
skill_id({4009, 2}) -> 40092;
skill_id({4010, 2}) -> 40102;
skill_id({4011, 2}) -> 40112;
skill_id({4012, 2}) -> 40122;
skill_id({4013, 2}) -> 40132;
skill_id({4014, 2}) -> 40142;
skill_id({4015, 2}) -> 40152;
skill_id({4016, 2}) -> 40162;
skill_id({4017, 2}) -> 40172;
skill_id({4018, 2}) -> 40182;
skill_id({4019, 2}) -> 40192;
skill_id({4020, 2}) -> 40202;
skill_id({4021, 2}) -> 40212;
skill_id({4022, 2}) -> 40222;
skill_id({4023, 2}) -> 40232;
skill_id({4024, 2}) -> 40242;
skill_id({4025, 2}) -> 40252;
skill_id({4026, 2}) -> 40262;
skill_id({4027, 2}) -> 40272;
skill_id({4028, 2}) -> 40282;
skill_id({4029, 2}) -> 40292;
skill_id({4030, 2}) -> 40302;
skill_id({4031, 2}) -> 40312;
skill_id({4032, 2}) -> 40322;
skill_id({4033, 2}) -> 40332;
skill_id({4034, 2}) -> 40342;
skill_id({4035, 2}) -> 40352;
skill_id({4036, 2}) -> 40362;
skill_id({4037, 2}) -> 40372;
skill_id({4038, 2}) -> 40382;
skill_id({4039, 2}) -> 40392;
skill_id({4040, 2}) -> 40402;
skill_id({4001, 3}) -> 40013;
skill_id({4002, 3}) -> 40023;
skill_id({4003, 3}) -> 40033;
skill_id({4004, 3}) -> 40043;
skill_id({4005, 3}) -> 40053;
skill_id({4006, 3}) -> 40063;
skill_id({4007, 3}) -> 40073;
skill_id({4008, 3}) -> 40083;
skill_id({4009, 3}) -> 40093;
skill_id({4010, 3}) -> 40103;
skill_id({4011, 3}) -> 40113;
skill_id({4012, 3}) -> 40123;
skill_id({4013, 3}) -> 40133;
skill_id({4014, 3}) -> 40143;
skill_id({4015, 3}) -> 40153;
skill_id({4016, 3}) -> 40163;
skill_id({4017, 3}) -> 40173;
skill_id({4018, 3}) -> 40183;
skill_id({4019, 3}) -> 40193;
skill_id({4020, 3}) -> 40203;
skill_id({4021, 3}) -> 40213;
skill_id({4022, 3}) -> 40223;
skill_id({4023, 3}) -> 40233;
skill_id({4024, 3}) -> 40243;
skill_id({4025, 3}) -> 40253;
skill_id({4026, 3}) -> 40263;
skill_id({4027, 3}) -> 40273;
skill_id({4028, 3}) -> 40283;
skill_id({4029, 3}) -> 40293;
skill_id({4030, 3}) -> 40303;
skill_id({4031, 3}) -> 40313;
skill_id({4032, 3}) -> 40323;
skill_id({4033, 3}) -> 40333;
skill_id({4034, 3}) -> 40343;
skill_id({4035, 3}) -> 40353;
skill_id({4036, 3}) -> 40363;
skill_id({4037, 3}) -> 40373;
skill_id({4038, 3}) -> 40383;
skill_id({4039, 3}) -> 40393;
skill_id({4040, 3}) -> 40403;
skill_id({4001, 4}) -> 40014;
skill_id({4002, 4}) -> 40024;
skill_id({4003, 4}) -> 40034;
skill_id({4004, 4}) -> 40044;
skill_id({4005, 4}) -> 40054;
skill_id({4006, 4}) -> 40064;
skill_id({4007, 4}) -> 40074;
skill_id({4008, 4}) -> 40084;
skill_id({4009, 4}) -> 40094;
skill_id({4010, 4}) -> 40104;
skill_id({4011, 4}) -> 40114;
skill_id({4012, 4}) -> 40124;
skill_id({4013, 4}) -> 40134;
skill_id({4014, 4}) -> 40144;
skill_id({4015, 4}) -> 40154;
skill_id({4016, 4}) -> 40164;
skill_id({4017, 4}) -> 40174;
skill_id({4018, 4}) -> 40184;
skill_id({4019, 4}) -> 40194;
skill_id({4020, 4}) -> 40204;
skill_id({4021, 4}) -> 40214;
skill_id({4022, 4}) -> 40224;
skill_id({4023, 4}) -> 40234;
skill_id({4024, 4}) -> 40244;
skill_id({4025, 4}) -> 40254;
skill_id({4026, 4}) -> 40264;
skill_id({4027, 4}) -> 40274;
skill_id({4028, 4}) -> 40284;
skill_id({4029, 4}) -> 40294;
skill_id({4030, 4}) -> 40304;
skill_id({4031, 4}) -> 40314;
skill_id({4032, 4}) -> 40324;
skill_id({4033, 4}) -> 40334;
skill_id({4034, 4}) -> 40344;
skill_id({4035, 4}) -> 40354;
skill_id({4036, 4}) -> 40364;
skill_id({4037, 4}) -> 40374;
skill_id({4038, 4}) -> 40384;
skill_id({4039, 4}) -> 40394;
skill_id({4040, 4}) -> 40404;
skill_id({4001, 5}) -> 40015;
skill_id({4002, 5}) -> 40025;
skill_id({4003, 5}) -> 40035;
skill_id({4004, 5}) -> 40045;
skill_id({4005, 5}) -> 40055;
skill_id({4006, 5}) -> 40065;
skill_id({4007, 5}) -> 40075;
skill_id({4008, 5}) -> 40085;
skill_id({4009, 5}) -> 40095;
skill_id({4010, 5}) -> 40105;
skill_id({4011, 5}) -> 40115;
skill_id({4012, 5}) -> 40125;
skill_id({4013, 5}) -> 40135;
skill_id({4014, 5}) -> 40145;
skill_id({4015, 5}) -> 40155;
skill_id({4016, 5}) -> 40165;
skill_id({4017, 5}) -> 40175;
skill_id({4018, 5}) -> 40185;
skill_id({4019, 5}) -> 40195;
skill_id({4020, 5}) -> 40205;
skill_id({4021, 5}) -> 40215;
skill_id({4022, 5}) -> 40225;
skill_id({4023, 5}) -> 40235;
skill_id({4024, 5}) -> 40245;
skill_id({4025, 5}) -> 40255;
skill_id({4026, 5}) -> 40265;
skill_id({4027, 5}) -> 40275;
skill_id({4028, 5}) -> 40285;
skill_id({4029, 5}) -> 40295;
skill_id({4030, 5}) -> 40305;
skill_id({4031, 5}) -> 40315;
skill_id({4032, 5}) -> 40325;
skill_id({4033, 5}) -> 40335;
skill_id({4034, 5}) -> 40345;
skill_id({4035, 5}) -> 40355;
skill_id({4036, 5}) -> 40365;
skill_id({4037, 5}) -> 40375;
skill_id({4038, 5}) -> 40385;
skill_id({4039, 5}) -> 40395;
skill_id({4040, 5}) -> 40405;
skill_id({4001, 6}) -> 40016;
skill_id({4002, 6}) -> 40026;
skill_id({4003, 6}) -> 40036;
skill_id({4004, 6}) -> 40046;
skill_id({4005, 6}) -> 40056;
skill_id({4006, 6}) -> 40066;
skill_id({4007, 6}) -> 40076;
skill_id({4008, 6}) -> 40086;
skill_id({4009, 6}) -> 40096;
skill_id({4010, 6}) -> 40106;
skill_id({4011, 6}) -> 40116;
skill_id({4012, 6}) -> 40126;
skill_id({4013, 6}) -> 40136;
skill_id({4014, 6}) -> 40146;
skill_id({4015, 6}) -> 40156;
skill_id({4016, 6}) -> 40166;
skill_id({4017, 6}) -> 40176;
skill_id({4018, 6}) -> 40186;
skill_id({4019, 6}) -> 40196;
skill_id({4020, 6}) -> 40206;
skill_id({4021, 6}) -> 40216;
skill_id({4022, 6}) -> 40226;
skill_id({4023, 6}) -> 40236;
skill_id({4024, 6}) -> 40246;
skill_id({4025, 6}) -> 40256;
skill_id({4026, 6}) -> 40266;
skill_id({4027, 6}) -> 40276;
skill_id({4028, 6}) -> 40286;
skill_id({4029, 6}) -> 40296;
skill_id({4030, 6}) -> 40306;
skill_id({4031, 6}) -> 40316;
skill_id({4032, 6}) -> 40326;
skill_id({4033, 6}) -> 40336;
skill_id({4034, 6}) -> 40346;
skill_id({4035, 6}) -> 40356;
skill_id({4036, 6}) -> 40366;
skill_id({4037, 6}) -> 40376;
skill_id({4038, 6}) -> 40386;
skill_id({4039, 6}) -> 40396;
skill_id({4040, 6}) -> 40406;
skill_id(_)->0.

skill_ids(4040) ->   [40401, 40402, 40403, 40404, 40405, 40406];
skill_ids(4039) ->   [40391, 40392, 40393, 40394, 40395, 40396];
skill_ids(4038) ->   [40381, 40382, 40383, 40384, 40385, 40386];
skill_ids(4037) ->   [40371, 40372, 40373, 40374, 40375, 40376];
skill_ids(4036) ->   [40361, 40362, 40363, 40364, 40365, 40366];
skill_ids(4035) ->   [40351, 40352, 40353, 40354, 40355, 40356];
skill_ids(4034) ->   [40341, 40342, 40343, 40344, 40345, 40346];
skill_ids(4033) ->   [40331, 40332, 40333, 40334, 40335, 40336];
skill_ids(4032) ->   [40321, 40322, 40323, 40324, 40325, 40326];
skill_ids(4031) ->   [40311, 40312, 40313, 40314, 40315, 40316];
skill_ids(4030) ->   [40301, 40302, 40303, 40304, 40305, 40306];
skill_ids(4029) ->   [40291, 40292, 40293, 40294, 40295, 40296];
skill_ids(4028) ->   [40281, 40282, 40283, 40284, 40285, 40286];
skill_ids(4027) ->   [40271, 40272, 40273, 40274, 40275, 40276];
skill_ids(4026) ->   [40261, 40262, 40263, 40264, 40265, 40266];
skill_ids(4025) ->   [40251, 40252, 40253, 40254, 40255, 40256];
skill_ids(4024) ->   [40241, 40242, 40243, 40244, 40245, 40246];
skill_ids(4023) ->   [40231, 40232, 40233, 40234, 40235, 40236];
skill_ids(4022) ->   [40221, 40222, 40223, 40224, 40225, 40226];
skill_ids(4021) ->   [40211, 40212, 40213, 40214, 40215, 40216];
skill_ids(4020) ->   [40201, 40202, 40203, 40204, 40205, 40206];
skill_ids(4019) ->   [40191, 40192, 40193, 40194, 40195, 40196];
skill_ids(4018) ->   [40181, 40182, 40183, 40184, 40185, 40186];
skill_ids(4017) ->   [40171, 40172, 40173, 40174, 40175, 40176];
skill_ids(4016) ->   [40161, 40162, 40163, 40164, 40165, 40166];
skill_ids(4015) ->   [40151, 40152, 40153, 40154, 40155, 40156];
skill_ids(4014) ->   [40141, 40142, 40143, 40144, 40145, 40146];
skill_ids(4013) ->   [40131, 40132, 40133, 40134, 40135, 40136];
skill_ids(4012) ->   [40121, 40122, 40123, 40124, 40125, 40126];
skill_ids(4011) ->   [40111, 40112, 40113, 40114, 40115, 40116];
skill_ids(4010) ->   [40101, 40102, 40103, 40104, 40105, 40106];
skill_ids(4009) ->   [40091, 40092, 40093, 40094, 40095, 40096];
skill_ids(4008) ->   [40081, 40082, 40083, 40084, 40085, 40086];
skill_ids(4007) ->   [40071, 40072, 40073, 40074, 40075, 40076];
skill_ids(4006) ->   [40061, 40062, 40063, 40064, 40065, 40066];
skill_ids(4005) ->   [40051, 40052, 40053, 40054, 40055, 40056];
skill_ids(4004) ->   [40041, 40042, 40043, 40044, 40045, 40046];
skill_ids(4003) ->   [40031, 40032, 40033, 40034, 40035, 40036];
skill_ids(4002) ->   [40021, 40022, 40023, 40024, 40025, 40026];
skill_ids(4001) ->   [40011, 40012, 40013, 40014, 40015, 40016];
skill_ids(3040) ->   [30401, 30402, 30403, 30404, 30405, 30406];
skill_ids(3039) ->   [30391, 30392, 30393, 30394, 30395, 30396];
skill_ids(3038) ->   [30381, 30382, 30383, 30384, 30385, 30386];
skill_ids(3037) ->   [30371, 30372, 30373, 30374, 30375, 30376];
skill_ids(3036) ->   [30361, 30362, 30363, 30364, 30365, 30366];
skill_ids(3035) ->   [30351, 30352, 30353, 30354, 30355, 30356];
skill_ids(3034) ->   [30341, 30342, 30343, 30344, 30345, 30346];
skill_ids(3033) ->   [30331, 30332, 30333, 30334, 30335, 30336];
skill_ids(3032) ->   [30321, 30322, 30323, 30324, 30325, 30326];
skill_ids(3031) ->   [30311, 30312, 30313, 30314, 30315, 30316];
skill_ids(3030) ->   [30301, 30302, 30303, 30304, 30305, 30306];
skill_ids(3029) ->   [30291, 30292, 30293, 30294, 30295, 30296];
skill_ids(3028) ->   [30281, 30282, 30283, 30284, 30285, 30286];
skill_ids(3027) ->   [30271, 30272, 30273, 30274, 30275, 30276];
skill_ids(3026) ->   [30261, 30262, 30263, 30264, 30265, 30266];
skill_ids(3025) ->   [30251, 30252, 30253, 30254, 30255, 30256];
skill_ids(3024) ->   [30241, 30242, 30243, 30244, 30245, 30246];
skill_ids(3023) ->   [30231, 30232, 30233, 30234, 30235, 30236];
skill_ids(3022) ->   [30221, 30222, 30223, 30224, 30225, 30226];
skill_ids(3021) ->   [30211, 30212, 30213, 30214, 30215, 30216];
skill_ids(3020) ->   [30201, 30202, 30203, 30204, 30205, 30206];
skill_ids(3019) ->   [30191, 30192, 30193, 30194, 30195, 30196];
skill_ids(3018) ->   [30181, 30182, 30183, 30184, 30185, 30186];
skill_ids(3017) ->   [30171, 30172, 30173, 30174, 30175, 30176];
skill_ids(3016) ->   [30161, 30162, 30163, 30164, 30165, 30166];
skill_ids(3015) ->   [30151, 30152, 30153, 30154, 30155, 30156];
skill_ids(3014) ->   [30141, 30142, 30143, 30144, 30145, 30146];
skill_ids(3013) ->   [30131, 30132, 30133, 30134, 30135, 30136];
skill_ids(3012) ->   [30121, 30122, 30123, 30124, 30125, 30126];
skill_ids(3011) ->   [30111, 30112, 30113, 30114, 30115, 30116];
skill_ids(3010) ->   [30101, 30102, 30103, 30104, 30105, 30106];
skill_ids(3009) ->   [30091, 30092, 30093, 30094, 30095, 30096];
skill_ids(3008) ->   [30081, 30082, 30083, 30084, 30085, 30086];
skill_ids(3007) ->   [30071, 30072, 30073, 30074, 30075, 30076];
skill_ids(3006) ->   [30061, 30062, 30063, 30064, 30065, 30066];
skill_ids(3005) ->   [30051, 30052, 30053, 30054, 30055, 30056];
skill_ids(3004) ->   [30041, 30042, 30043, 30044, 30045, 30046];
skill_ids(3003) ->   [30031, 30032, 30033, 30034, 30035, 30036];
skill_ids(3002) ->   [30021, 30022, 30023, 30024, 30025, 30026];
skill_ids(3001) ->   [30011, 30012, 30013, 30014, 30015, 30016];
skill_ids(2040) ->   [20401, 20402, 20403, 20404, 20405, 20406];
skill_ids(2039) ->   [20391, 20392, 20393, 20394, 20395, 20396];
skill_ids(2038) ->   [20381, 20382, 20383, 20384, 20385, 20386];
skill_ids(2037) ->   [20371, 20372, 20373, 20374, 20375, 20376];
skill_ids(2036) ->   [20361, 20362, 20363, 20364, 20365, 20366];
skill_ids(2035) ->   [20351, 20352, 20353, 20354, 20355, 20356];
skill_ids(2034) ->   [20341, 20342, 20343, 20344, 20345, 20346];
skill_ids(2033) ->   [20331, 20332, 20333, 20334, 20335, 20336];
skill_ids(2032) ->   [20321, 20322, 20323, 20324, 20325, 20326];
skill_ids(2031) ->   [20311, 20312, 20313, 20314, 20315, 20316];
skill_ids(2030) ->   [20301, 20302, 20303, 20304, 20305, 20306];
skill_ids(2029) ->   [20291, 20292, 20293, 20294, 20295, 20296];
skill_ids(2028) ->   [20281, 20282, 20283, 20284, 20285, 20286];
skill_ids(2027) ->   [20271, 20272, 20273, 20274, 20275, 20276];
skill_ids(2026) ->   [20261, 20262, 20263, 20264, 20265, 20266];
skill_ids(2025) ->   [20251, 20252, 20253, 20254, 20255, 20256];
skill_ids(2024) ->   [20241, 20242, 20243, 20244, 20245, 20246];
skill_ids(2023) ->   [20231, 20232, 20233, 20234, 20235, 20236];
skill_ids(2022) ->   [20221, 20222, 20223, 20224, 20225, 20226];
skill_ids(2021) ->   [20211, 20212, 20213, 20214, 20215, 20216];
skill_ids(2020) ->   [20201, 20202, 20203, 20204, 20205, 20206];
skill_ids(2019) ->   [20191, 20192, 20193, 20194, 20195, 20196];
skill_ids(2018) ->   [20181, 20182, 20183, 20184, 20185, 20186];
skill_ids(2017) ->   [20171, 20172, 20173, 20174, 20175, 20176];
skill_ids(2016) ->   [20161, 20162, 20163, 20164, 20165, 20166];
skill_ids(2015) ->   [20151, 20152, 20153, 20154, 20155, 20156];
skill_ids(2014) ->   [20141, 20142, 20143, 20144, 20145, 20146];
skill_ids(2013) ->   [20131, 20132, 20133, 20134, 20135, 20136];
skill_ids(2012) ->   [20121, 20122, 20123, 20124, 20125, 20126];
skill_ids(2011) ->   [20111, 20112, 20113, 20114, 20115, 20116];
skill_ids(2010) ->   [20101, 20102, 20103, 20104, 20105, 20106];
skill_ids(2009) ->   [20091, 20092, 20093, 20094, 20095, 20096];
skill_ids(2008) ->   [20081, 20082, 20083, 20084, 20085, 20086];
skill_ids(2007) ->   [20071, 20072, 20073, 20074, 20075, 20076];
skill_ids(2006) ->   [20061, 20062, 20063, 20064, 20065, 20066];
skill_ids(2005) ->   [20051, 20052, 20053, 20054, 20055, 20056];
skill_ids(2004) ->   [20041, 20042, 20043, 20044, 20045, 20046];
skill_ids(2003) ->   [20031, 20032, 20033, 20034, 20035, 20036];
skill_ids(2002) ->   [20021, 20022, 20023, 20024, 20025, 20026];
skill_ids(2001) ->   [20011, 20012, 20013, 20014, 20015, 20016];
skill_ids(1040) ->   [10401, 10402, 10403, 10404, 10405, 10406];
skill_ids(1039) ->   [10391, 10392, 10393, 10394, 10395, 10396];
skill_ids(1038) ->   [10381, 10382, 10383, 10384, 10385, 10386];
skill_ids(1037) ->   [10371, 10372, 10373, 10374, 10375, 10376];
skill_ids(1036) ->   [10361, 10362, 10363, 10364, 10365, 10366];
skill_ids(1035) ->   [10351, 10352, 10353, 10354, 10355, 10356];
skill_ids(1034) ->   [10341, 10342, 10343, 10344, 10345, 10346];
skill_ids(1033) ->   [10331, 10332, 10333, 10334, 10335, 10336];
skill_ids(1032) ->   [10321, 10322, 10323, 10324, 10325, 10326];
skill_ids(1031) ->   [10311, 10312, 10313, 10314, 10315, 10316];
skill_ids(1030) ->   [10301, 10302, 10303, 10304, 10305, 10306];
skill_ids(1029) ->   [10291, 10292, 10293, 10294, 10295, 10296];
skill_ids(1028) ->   [10281, 10282, 10283, 10284, 10285, 10286];
skill_ids(1027) ->   [10271, 10272, 10273, 10274, 10275, 10276];
skill_ids(1026) ->   [10261, 10262, 10263, 10264, 10265, 10266];
skill_ids(1025) ->   [10251, 10252, 10253, 10254, 10255, 10256];
skill_ids(1024) ->   [10241, 10242, 10243, 10244, 10245, 10246];
skill_ids(1023) ->   [10231, 10232, 10233, 10234, 10235, 10236];
skill_ids(1022) ->   [10221, 10222, 10223, 10224, 10225, 10226];
skill_ids(1021) ->   [10211, 10212, 10213, 10214, 10215, 10216];
skill_ids(1020) ->   [10201, 10202, 10203, 10204, 10205, 10206];
skill_ids(1019) ->   [10191, 10192, 10193, 10194, 10195, 10196];
skill_ids(1018) ->   [10181, 10182, 10183, 10184, 10185, 10186];
skill_ids(1017) ->   [10171, 10172, 10173, 10174, 10175, 10176];
skill_ids(1016) ->   [10161, 10162, 10163, 10164, 10165, 10166];
skill_ids(1015) ->   [10151, 10152, 10153, 10154, 10155, 10156];
skill_ids(1014) ->   [10141, 10142, 10143, 10144, 10145, 10146];
skill_ids(1013) ->   [10131, 10132, 10133, 10134, 10135, 10136];
skill_ids(1012) ->   [10121, 10122, 10123, 10124, 10125, 10126];
skill_ids(1011) ->   [10111, 10112, 10113, 10114, 10115, 10116];
skill_ids(1010) ->   [10101, 10102, 10103, 10104, 10105, 10106];
skill_ids(1009) ->   [10091, 10092, 10093, 10094, 10095, 10096];
skill_ids(1008) ->   [10081, 10082, 10083, 10084, 10085, 10086];
skill_ids(1007) ->   [10071, 10072, 10073, 10074, 10075, 10076];
skill_ids(1006) ->   [10061, 10062, 10063, 10064, 10065, 10066];
skill_ids(1005) ->   [10051, 10052, 10053, 10054, 10055, 10056];
skill_ids(1004) ->   [10041, 10042, 10043, 10044, 10045, 10046];
skill_ids(1003) ->   [10031, 10032, 10033, 10034, 10035, 10036];
skill_ids(1002) ->   [10021, 10022, 10023, 10024, 10025, 10026];
skill_ids(1001) ->   [10011, 10012, 10013, 10014, 10015, 10016];
skill_ids(_)->[].

skill_seq_list(4040) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4039) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4038) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4037) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4036) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4035) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4034) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4033) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4032) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4031) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4030) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4029) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4028) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4027) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4026) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4025) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4024) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4023) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4022) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4021) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4020) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4019) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4018) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4017) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4016) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4015) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4014) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4013) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4012) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4011) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4010) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4009) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4008) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4007) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4006) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4005) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4004) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4003) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4002) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(4001) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3040) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3039) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3038) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3037) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3036) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3035) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3034) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3033) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3032) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3031) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3030) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3029) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3028) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3027) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3026) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3025) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3024) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3023) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3022) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3021) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3020) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3019) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3018) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3017) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3016) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3015) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3014) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3013) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3012) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3011) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3010) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3009) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3008) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3007) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3006) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3005) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3004) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3003) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3002) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(3001) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2040) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2039) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2038) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2037) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2036) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2035) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2034) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2033) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2032) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2031) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2030) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2029) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2028) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2027) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2026) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2025) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2024) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2023) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2022) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2021) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2020) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2019) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2018) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2017) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2016) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2015) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2014) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2013) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2012) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2011) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2010) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2009) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2008) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2007) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2006) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2005) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2004) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2003) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2002) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(2001) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1040) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1039) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1038) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1037) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1036) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1035) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1034) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1033) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1032) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1031) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1030) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1029) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1028) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1027) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1026) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1025) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1024) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1023) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1022) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1021) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1020) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1019) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1018) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1017) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1016) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1015) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1014) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1013) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1012) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1011) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1010) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1009) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1008) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1007) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1006) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1005) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1004) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1003) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1002) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(1001) ->   [1, 2, 3, 4, 5, 6];
skill_seq_list(_)->[].

group_id_loss(4040) ->   [[{10,2070},{1,1242000}], [{10,2484},{1,1738800}], [{10,2898},{1,1738800}], [{10,3312},{1,1987200}], [{10,3726},{1,2235600}], [{10,4140},{1,2484000}]];
group_id_loss(4039) ->   [[{10,1970},{1,1182000}], [{10,2364},{1,1654800}], [{10,2758},{1,1654800}], [{10,3152},{1,1891200}], [{10,3546},{1,2127600}], [{10,3940},{1,2364000}]];
group_id_loss(4038) ->   [[{10,1890},{1,1134000}], [{10,2268},{1,1587600}], [{10,2646},{1,1587600}], [{10,3024},{1,1814400}], [{10,3402},{1,2041200}], [{10,3780},{1,2268000}]];
group_id_loss(4037) ->   [[{10,1810},{1,1086000}], [{10,2172},{1,1520400}], [{10,2534},{1,1520400}], [{10,2896},{1,1737600}], [{10,3258},{1,1954800}], [{10,3620},{1,2172000}]];
group_id_loss(4036) ->   [[{10,1730},{1,1038000}], [{10,2076},{1,1453200}], [{10,2422},{1,1453200}], [{10,2768},{1,1660800}], [{10,3114},{1,1868400}], [{10,3460},{1,2076000}]];
group_id_loss(4035) ->   [[{10,1650},{1,990000}], [{10,1980},{1,1386000}], [{10,2310},{1,1386000}], [{10,2640},{1,1584000}], [{10,2970},{1,1782000}], [{10,3300},{1,1980000}]];
group_id_loss(4034) ->   [[{10,1570},{1,942000}], [{10,1884},{1,1318800}], [{10,2198},{1,1318800}], [{10,2512},{1,1507200}], [{10,2826},{1,1695600}], [{10,3140},{1,1884000}]];
group_id_loss(4033) ->   [[{10,1490},{1,894000}], [{10,1788},{1,1251600}], [{10,2086},{1,1251600}], [{10,2384},{1,1430400}], [{10,2682},{1,1609200}], [{10,2980},{1,1788000}]];
group_id_loss(4032) ->   [[{10,1410},{1,846000}], [{10,1692},{1,1184400}], [{10,1974},{1,1184400}], [{10,2256},{1,1353600}], [{10,2538},{1,1522800}], [{10,2820},{1,1692000}]];
group_id_loss(4031) ->   [[{10,1330},{1,798000}], [{10,1596},{1,1117200}], [{10,1862},{1,1117200}], [{10,2128},{1,1276800}], [{10,2394},{1,1436400}], [{10,2660},{1,1596000}]];
group_id_loss(4030) ->   [[{10,1250},{1,750000}], [{10,1500},{1,1050000}], [{10,1750},{1,1050000}], [{10,2000},{1,1200000}], [{10,2250},{1,1350000}], [{10,2500},{1,1500000}]];
group_id_loss(4029) ->   [[{10,1170},{1,702000}], [{10,1404},{1,982800}], [{10,1638},{1,982800}], [{10,1872},{1,1123200}], [{10,2106},{1,1263600}], [{10,2340},{1,1404000}]];
group_id_loss(4028) ->   [[{10,1110},{1,666000}], [{10,1332},{1,932400}], [{10,1554},{1,932400}], [{10,1776},{1,1065600}], [{10,1998},{1,1198800}], [{10,2220},{1,1332000}]];
group_id_loss(4027) ->   [[{10,1050},{1,630000}], [{10,1260},{1,882000}], [{10,1470},{1,882000}], [{10,1680},{1,1008000}], [{10,1890},{1,1134000}], [{10,2100},{1,1260000}]];
group_id_loss(4026) ->   [[{10,990},{1,594000}], [{10,1188},{1,831600}], [{10,1386},{1,831600}], [{10,1584},{1,950400}], [{10,1782},{1,1069200}], [{10,1980},{1,1188000}]];
group_id_loss(4025) ->   [[{10,930},{1,558000}], [{10,1116},{1,781200}], [{10,1302},{1,781200}], [{10,1488},{1,892800}], [{10,1674},{1,1004400}], [{10,1860},{1,1116000}]];
group_id_loss(4024) ->   [[{10,870},{1,522000}], [{10,1044},{1,730800}], [{10,1218},{1,730800}], [{10,1392},{1,835200}], [{10,1566},{1,939600}], [{10,1740},{1,1044000}]];
group_id_loss(4023) ->   [[{10,810},{1,486000}], [{10,972},{1,680400}], [{10,1134},{1,680400}], [{10,1296},{1,777600}], [{10,1458},{1,874800}], [{10,1620},{1,972000}]];
group_id_loss(4022) ->   [[{10,750},{1,450000}], [{10,900},{1,630000}], [{10,1050},{1,630000}], [{10,1200},{1,720000}], [{10,1350},{1,810000}], [{10,1500},{1,900000}]];
group_id_loss(4021) ->   [[{10,690},{1,414000}], [{10,828},{1,579600}], [{10,966},{1,579600}], [{10,1104},{1,662400}], [{10,1242},{1,745200}], [{10,1380},{1,828000}]];
group_id_loss(4020) ->   [[{10,630},{1,378000}], [{10,756},{1,529200}], [{10,882},{1,529200}], [{10,1008},{1,604800}], [{10,1134},{1,680400}], [{10,1260},{1,756000}]];
group_id_loss(4019) ->   [[{10,570},{1,342000}], [{10,684},{1,478800}], [{10,798},{1,478800}], [{10,912},{1,547200}], [{10,1026},{1,615600}], [{10,1140},{1,684000}]];
group_id_loss(4018) ->   [[{10,530},{1,318000}], [{10,636},{1,445200}], [{10,742},{1,445200}], [{10,848},{1,508800}], [{10,954},{1,572400}], [{10,1060},{1,636000}]];
group_id_loss(4017) ->   [[{10,490},{1,294000}], [{10,588},{1,411600}], [{10,686},{1,411600}], [{10,784},{1,470400}], [{10,882},{1,529200}], [{10,980},{1,588000}]];
group_id_loss(4016) ->   [[{10,450},{1,270000}], [{10,540},{1,378000}], [{10,630},{1,378000}], [{10,720},{1,432000}], [{10,810},{1,486000}], [{10,900},{1,540000}]];
group_id_loss(4015) ->   [[{10,410},{1,246000}], [{10,492},{1,344400}], [{10,574},{1,344400}], [{10,656},{1,393600}], [{10,738},{1,442800}], [{10,820},{1,492000}]];
group_id_loss(4014) ->   [[{10,370},{1,222000}], [{10,444},{1,310800}], [{10,518},{1,310800}], [{10,592},{1,355200}], [{10,666},{1,399600}], [{10,740},{1,444000}]];
group_id_loss(4013) ->   [[{10,330},{1,198000}], [{10,396},{1,277200}], [{10,462},{1,277200}], [{10,528},{1,316800}], [{10,594},{1,356400}], [{10,660},{1,396000}]];
group_id_loss(4012) ->   [[{10,290},{1,174000}], [{10,348},{1,243600}], [{10,406},{1,243600}], [{10,464},{1,278400}], [{10,522},{1,313200}], [{10,580},{1,348000}]];
group_id_loss(4011) ->   [[{10,250},{1,150000}], [{10,300},{1,210000}], [{10,350},{1,210000}], [{10,400},{1,240000}], [{10,450},{1,270000}], [{10,500},{1,300000}]];
group_id_loss(4010) ->   [[{10,210},{1,126000}], [{10,252},{1,176400}], [{10,294},{1,176400}], [{10,336},{1,201600}], [{10,378},{1,226800}], [{10,420},{1,252000}]];
group_id_loss(4009) ->   [[{10,170},{1,102000}], [{10,204},{1,142800}], [{10,238},{1,142800}], [{10,272},{1,163200}], [{10,306},{1,183600}], [{10,340},{1,204000}]];
group_id_loss(4008) ->   [[{10,150},{1,90000}], [{10,180},{1,126000}], [{10,210},{1,126000}], [{10,240},{1,144000}], [{10,270},{1,162000}], [{10,300},{1,180000}]];
group_id_loss(4007) ->   [[{10,130},{1,78000}], [{10,156},{1,109200}], [{10,182},{1,109200}], [{10,208},{1,124800}], [{10,234},{1,140400}], [{10,260},{1,156000}]];
group_id_loss(4006) ->   [[{10,110},{1,66000}], [{10,132},{1,92400}], [{10,154},{1,92400}], [{10,176},{1,105600}], [{10,198},{1,118800}], [{10,220},{1,132000}]];
group_id_loss(4005) ->   [[{10,90},{1,54000}], [{10,108},{1,75600}], [{10,126},{1,75600}], [{10,144},{1,86400}], [{10,162},{1,97200}], [{10,180},{1,108000}]];
group_id_loss(4004) ->   [[{10,70},{1,42000}], [{10,84},{1,58800}], [{10,98},{1,58800}], [{10,112},{1,67200}], [{10,126},{1,75600}], [{10,140},{1,84000}]];
group_id_loss(4003) ->   [[{10,50},{1,30000}], [{10,60},{1,42000}], [{10,70},{1,42000}], [{10,80},{1,48000}], [{10,90},{1,54000}], [{10,100},{1,60000}]];
group_id_loss(4002) ->   [[{10,30},{1,18000}], [{10,36},{1,25200}], [{10,42},{1,25200}], [{10,48},{1,28800}], [{10,54},{1,32400}], [{10,60},{1,36000}]];
group_id_loss(4001) ->   [[{10,10},{1,6000}], [{10,12},{1,8400}], [{10,14},{1,8400}], [{10,16},{1,9600}], [{10,18},{1,10800}], [{10,20},{1,12000}]];
group_id_loss(3040) ->   [[{10,2070},{1,1242000}], [{10,2484},{1,1738800}], [{10,2898},{1,1738800}], [{10,3312},{1,1987200}], [{10,3726},{1,2235600}], [{10,4140},{1,2484000}]];
group_id_loss(3039) ->   [[{10,1970},{1,1182000}], [{10,2364},{1,1654800}], [{10,2758},{1,1654800}], [{10,3152},{1,1891200}], [{10,3546},{1,2127600}], [{10,3940},{1,2364000}]];
group_id_loss(3038) ->   [[{10,1890},{1,1134000}], [{10,2268},{1,1587600}], [{10,2646},{1,1587600}], [{10,3024},{1,1814400}], [{10,3402},{1,2041200}], [{10,3780},{1,2268000}]];
group_id_loss(3037) ->   [[{10,1810},{1,1086000}], [{10,2172},{1,1520400}], [{10,2534},{1,1520400}], [{10,2896},{1,1737600}], [{10,3258},{1,1954800}], [{10,3620},{1,2172000}]];
group_id_loss(3036) ->   [[{10,1730},{1,1038000}], [{10,2076},{1,1453200}], [{10,2422},{1,1453200}], [{10,2768},{1,1660800}], [{10,3114},{1,1868400}], [{10,3460},{1,2076000}]];
group_id_loss(3035) ->   [[{10,1650},{1,990000}], [{10,1980},{1,1386000}], [{10,2310},{1,1386000}], [{10,2640},{1,1584000}], [{10,2970},{1,1782000}], [{10,3300},{1,1980000}]];
group_id_loss(3034) ->   [[{10,1570},{1,942000}], [{10,1884},{1,1318800}], [{10,2198},{1,1318800}], [{10,2512},{1,1507200}], [{10,2826},{1,1695600}], [{10,3140},{1,1884000}]];
group_id_loss(3033) ->   [[{10,1490},{1,894000}], [{10,1788},{1,1251600}], [{10,2086},{1,1251600}], [{10,2384},{1,1430400}], [{10,2682},{1,1609200}], [{10,2980},{1,1788000}]];
group_id_loss(3032) ->   [[{10,1410},{1,846000}], [{10,1692},{1,1184400}], [{10,1974},{1,1184400}], [{10,2256},{1,1353600}], [{10,2538},{1,1522800}], [{10,2820},{1,1692000}]];
group_id_loss(3031) ->   [[{10,1330},{1,798000}], [{10,1596},{1,1117200}], [{10,1862},{1,1117200}], [{10,2128},{1,1276800}], [{10,2394},{1,1436400}], [{10,2660},{1,1596000}]];
group_id_loss(3030) ->   [[{10,1250},{1,750000}], [{10,1500},{1,1050000}], [{10,1750},{1,1050000}], [{10,2000},{1,1200000}], [{10,2250},{1,1350000}], [{10,2500},{1,1500000}]];
group_id_loss(3029) ->   [[{10,1170},{1,702000}], [{10,1404},{1,982800}], [{10,1638},{1,982800}], [{10,1872},{1,1123200}], [{10,2106},{1,1263600}], [{10,2340},{1,1404000}]];
group_id_loss(3028) ->   [[{10,1110},{1,666000}], [{10,1332},{1,932400}], [{10,1554},{1,932400}], [{10,1776},{1,1065600}], [{10,1998},{1,1198800}], [{10,2220},{1,1332000}]];
group_id_loss(3027) ->   [[{10,1050},{1,630000}], [{10,1260},{1,882000}], [{10,1470},{1,882000}], [{10,1680},{1,1008000}], [{10,1890},{1,1134000}], [{10,2100},{1,1260000}]];
group_id_loss(3026) ->   [[{10,990},{1,594000}], [{10,1188},{1,831600}], [{10,1386},{1,831600}], [{10,1584},{1,950400}], [{10,1782},{1,1069200}], [{10,1980},{1,1188000}]];
group_id_loss(3025) ->   [[{10,930},{1,558000}], [{10,1116},{1,781200}], [{10,1302},{1,781200}], [{10,1488},{1,892800}], [{10,1674},{1,1004400}], [{10,1860},{1,1116000}]];
group_id_loss(3024) ->   [[{10,870},{1,522000}], [{10,1044},{1,730800}], [{10,1218},{1,730800}], [{10,1392},{1,835200}], [{10,1566},{1,939600}], [{10,1740},{1,1044000}]];
group_id_loss(3023) ->   [[{10,810},{1,486000}], [{10,972},{1,680400}], [{10,1134},{1,680400}], [{10,1296},{1,777600}], [{10,1458},{1,874800}], [{10,1620},{1,972000}]];
group_id_loss(3022) ->   [[{10,750},{1,450000}], [{10,900},{1,630000}], [{10,1050},{1,630000}], [{10,1200},{1,720000}], [{10,1350},{1,810000}], [{10,1500},{1,900000}]];
group_id_loss(3021) ->   [[{10,690},{1,414000}], [{10,828},{1,579600}], [{10,966},{1,579600}], [{10,1104},{1,662400}], [{10,1242},{1,745200}], [{10,1380},{1,828000}]];
group_id_loss(3020) ->   [[{10,630},{1,378000}], [{10,756},{1,529200}], [{10,882},{1,529200}], [{10,1008},{1,604800}], [{10,1134},{1,680400}], [{10,1260},{1,756000}]];
group_id_loss(3019) ->   [[{10,570},{1,342000}], [{10,684},{1,478800}], [{10,798},{1,478800}], [{10,912},{1,547200}], [{10,1026},{1,615600}], [{10,1140},{1,684000}]];
group_id_loss(3018) ->   [[{10,530},{1,318000}], [{10,636},{1,445200}], [{10,742},{1,445200}], [{10,848},{1,508800}], [{10,954},{1,572400}], [{10,1060},{1,636000}]];
group_id_loss(3017) ->   [[{10,490},{1,294000}], [{10,588},{1,411600}], [{10,686},{1,411600}], [{10,784},{1,470400}], [{10,882},{1,529200}], [{10,980},{1,588000}]];
group_id_loss(3016) ->   [[{10,450},{1,270000}], [{10,540},{1,378000}], [{10,630},{1,378000}], [{10,720},{1,432000}], [{10,810},{1,486000}], [{10,900},{1,540000}]];
group_id_loss(3015) ->   [[{10,410},{1,246000}], [{10,492},{1,344400}], [{10,574},{1,344400}], [{10,656},{1,393600}], [{10,738},{1,442800}], [{10,820},{1,492000}]];
group_id_loss(3014) ->   [[{10,370},{1,222000}], [{10,444},{1,310800}], [{10,518},{1,310800}], [{10,592},{1,355200}], [{10,666},{1,399600}], [{10,740},{1,444000}]];
group_id_loss(3013) ->   [[{10,330},{1,198000}], [{10,396},{1,277200}], [{10,462},{1,277200}], [{10,528},{1,316800}], [{10,594},{1,356400}], [{10,660},{1,396000}]];
group_id_loss(3012) ->   [[{10,290},{1,174000}], [{10,348},{1,243600}], [{10,406},{1,243600}], [{10,464},{1,278400}], [{10,522},{1,313200}], [{10,580},{1,348000}]];
group_id_loss(3011) ->   [[{10,250},{1,150000}], [{10,300},{1,210000}], [{10,350},{1,210000}], [{10,400},{1,240000}], [{10,450},{1,270000}], [{10,500},{1,300000}]];
group_id_loss(3010) ->   [[{10,210},{1,126000}], [{10,252},{1,176400}], [{10,294},{1,176400}], [{10,336},{1,201600}], [{10,378},{1,226800}], [{10,420},{1,252000}]];
group_id_loss(3009) ->   [[{10,170},{1,102000}], [{10,204},{1,142800}], [{10,238},{1,142800}], [{10,272},{1,163200}], [{10,306},{1,183600}], [{10,340},{1,204000}]];
group_id_loss(3008) ->   [[{10,150},{1,90000}], [{10,180},{1,126000}], [{10,210},{1,126000}], [{10,240},{1,144000}], [{10,270},{1,162000}], [{10,300},{1,180000}]];
group_id_loss(3007) ->   [[{10,130},{1,78000}], [{10,156},{1,109200}], [{10,182},{1,109200}], [{10,208},{1,124800}], [{10,234},{1,140400}], [{10,260},{1,156000}]];
group_id_loss(3006) ->   [[{10,110},{1,66000}], [{10,132},{1,92400}], [{10,154},{1,92400}], [{10,176},{1,105600}], [{10,198},{1,118800}], [{10,220},{1,132000}]];
group_id_loss(3005) ->   [[{10,90},{1,54000}], [{10,108},{1,75600}], [{10,126},{1,75600}], [{10,144},{1,86400}], [{10,162},{1,97200}], [{10,180},{1,108000}]];
group_id_loss(3004) ->   [[{10,70},{1,42000}], [{10,84},{1,58800}], [{10,98},{1,58800}], [{10,112},{1,67200}], [{10,126},{1,75600}], [{10,140},{1,84000}]];
group_id_loss(3003) ->   [[{10,50},{1,30000}], [{10,60},{1,42000}], [{10,70},{1,42000}], [{10,80},{1,48000}], [{10,90},{1,54000}], [{10,100},{1,60000}]];
group_id_loss(3002) ->   [[{10,30},{1,18000}], [{10,36},{1,25200}], [{10,42},{1,25200}], [{10,48},{1,28800}], [{10,54},{1,32400}], [{10,60},{1,36000}]];
group_id_loss(3001) ->   [[{10,10},{1,6000}], [{10,12},{1,8400}], [{10,14},{1,8400}], [{10,16},{1,9600}], [{10,18},{1,10800}], [{10,20},{1,12000}]];
group_id_loss(2040) ->   [[{10,2070},{1,1242000}], [{10,2484},{1,1738800}], [{10,2898},{1,1738800}], [{10,3312},{1,1987200}], [{10,3726},{1,2235600}], [{10,4140},{1,2484000}]];
group_id_loss(2039) ->   [[{10,1970},{1,1182000}], [{10,2364},{1,1654800}], [{10,2758},{1,1654800}], [{10,3152},{1,1891200}], [{10,3546},{1,2127600}], [{10,3940},{1,2364000}]];
group_id_loss(2038) ->   [[{10,1890},{1,1134000}], [{10,2268},{1,1587600}], [{10,2646},{1,1587600}], [{10,3024},{1,1814400}], [{10,3402},{1,2041200}], [{10,3780},{1,2268000}]];
group_id_loss(2037) ->   [[{10,1810},{1,1086000}], [{10,2172},{1,1520400}], [{10,2534},{1,1520400}], [{10,2896},{1,1737600}], [{10,3258},{1,1954800}], [{10,3620},{1,2172000}]];
group_id_loss(2036) ->   [[{10,1730},{1,1038000}], [{10,2076},{1,1453200}], [{10,2422},{1,1453200}], [{10,2768},{1,1660800}], [{10,3114},{1,1868400}], [{10,3460},{1,2076000}]];
group_id_loss(2035) ->   [[{10,1650},{1,990000}], [{10,1980},{1,1386000}], [{10,2310},{1,1386000}], [{10,2640},{1,1584000}], [{10,2970},{1,1782000}], [{10,3300},{1,1980000}]];
group_id_loss(2034) ->   [[{10,1570},{1,942000}], [{10,1884},{1,1318800}], [{10,2198},{1,1318800}], [{10,2512},{1,1507200}], [{10,2826},{1,1695600}], [{10,3140},{1,1884000}]];
group_id_loss(2033) ->   [[{10,1490},{1,894000}], [{10,1788},{1,1251600}], [{10,2086},{1,1251600}], [{10,2384},{1,1430400}], [{10,2682},{1,1609200}], [{10,2980},{1,1788000}]];
group_id_loss(2032) ->   [[{10,1410},{1,846000}], [{10,1692},{1,1184400}], [{10,1974},{1,1184400}], [{10,2256},{1,1353600}], [{10,2538},{1,1522800}], [{10,2820},{1,1692000}]];
group_id_loss(2031) ->   [[{10,1330},{1,798000}], [{10,1596},{1,1117200}], [{10,1862},{1,1117200}], [{10,2128},{1,1276800}], [{10,2394},{1,1436400}], [{10,2660},{1,1596000}]];
group_id_loss(2030) ->   [[{10,1250},{1,750000}], [{10,1500},{1,1050000}], [{10,1750},{1,1050000}], [{10,2000},{1,1200000}], [{10,2250},{1,1350000}], [{10,2500},{1,1500000}]];
group_id_loss(2029) ->   [[{10,1170},{1,702000}], [{10,1404},{1,982800}], [{10,1638},{1,982800}], [{10,1872},{1,1123200}], [{10,2106},{1,1263600}], [{10,2340},{1,1404000}]];
group_id_loss(2028) ->   [[{10,1110},{1,666000}], [{10,1332},{1,932400}], [{10,1554},{1,932400}], [{10,1776},{1,1065600}], [{10,1998},{1,1198800}], [{10,2220},{1,1332000}]];
group_id_loss(2027) ->   [[{10,1050},{1,630000}], [{10,1260},{1,882000}], [{10,1470},{1,882000}], [{10,1680},{1,1008000}], [{10,1890},{1,1134000}], [{10,2100},{1,1260000}]];
group_id_loss(2026) ->   [[{10,990},{1,594000}], [{10,1188},{1,831600}], [{10,1386},{1,831600}], [{10,1584},{1,950400}], [{10,1782},{1,1069200}], [{10,1980},{1,1188000}]];
group_id_loss(2025) ->   [[{10,930},{1,558000}], [{10,1116},{1,781200}], [{10,1302},{1,781200}], [{10,1488},{1,892800}], [{10,1674},{1,1004400}], [{10,1860},{1,1116000}]];
group_id_loss(2024) ->   [[{10,870},{1,522000}], [{10,1044},{1,730800}], [{10,1218},{1,730800}], [{10,1392},{1,835200}], [{10,1566},{1,939600}], [{10,1740},{1,1044000}]];
group_id_loss(2023) ->   [[{10,810},{1,486000}], [{10,972},{1,680400}], [{10,1134},{1,680400}], [{10,1296},{1,777600}], [{10,1458},{1,874800}], [{10,1620},{1,972000}]];
group_id_loss(2022) ->   [[{10,750},{1,450000}], [{10,900},{1,630000}], [{10,1050},{1,630000}], [{10,1200},{1,720000}], [{10,1350},{1,810000}], [{10,1500},{1,900000}]];
group_id_loss(2021) ->   [[{10,690},{1,414000}], [{10,828},{1,579600}], [{10,966},{1,579600}], [{10,1104},{1,662400}], [{10,1242},{1,745200}], [{10,1380},{1,828000}]];
group_id_loss(2020) ->   [[{10,630},{1,378000}], [{10,756},{1,529200}], [{10,882},{1,529200}], [{10,1008},{1,604800}], [{10,1134},{1,680400}], [{10,1260},{1,756000}]];
group_id_loss(2019) ->   [[{10,570},{1,342000}], [{10,684},{1,478800}], [{10,798},{1,478800}], [{10,912},{1,547200}], [{10,1026},{1,615600}], [{10,1140},{1,684000}]];
group_id_loss(2018) ->   [[{10,530},{1,318000}], [{10,636},{1,445200}], [{10,742},{1,445200}], [{10,848},{1,508800}], [{10,954},{1,572400}], [{10,1060},{1,636000}]];
group_id_loss(2017) ->   [[{10,490},{1,294000}], [{10,588},{1,411600}], [{10,686},{1,411600}], [{10,784},{1,470400}], [{10,882},{1,529200}], [{10,980},{1,588000}]];
group_id_loss(2016) ->   [[{10,450},{1,270000}], [{10,540},{1,378000}], [{10,630},{1,378000}], [{10,720},{1,432000}], [{10,810},{1,486000}], [{10,900},{1,540000}]];
group_id_loss(2015) ->   [[{10,410},{1,246000}], [{10,492},{1,344400}], [{10,574},{1,344400}], [{10,656},{1,393600}], [{10,738},{1,442800}], [{10,820},{1,492000}]];
group_id_loss(2014) ->   [[{10,370},{1,222000}], [{10,444},{1,310800}], [{10,518},{1,310800}], [{10,592},{1,355200}], [{10,666},{1,399600}], [{10,740},{1,444000}]];
group_id_loss(2013) ->   [[{10,330},{1,198000}], [{10,396},{1,277200}], [{10,462},{1,277200}], [{10,528},{1,316800}], [{10,594},{1,356400}], [{10,660},{1,396000}]];
group_id_loss(2012) ->   [[{10,290},{1,174000}], [{10,348},{1,243600}], [{10,406},{1,243600}], [{10,464},{1,278400}], [{10,522},{1,313200}], [{10,580},{1,348000}]];
group_id_loss(2011) ->   [[{10,250},{1,150000}], [{10,300},{1,210000}], [{10,350},{1,210000}], [{10,400},{1,240000}], [{10,450},{1,270000}], [{10,500},{1,300000}]];
group_id_loss(2010) ->   [[{10,210},{1,126000}], [{10,252},{1,176400}], [{10,294},{1,176400}], [{10,336},{1,201600}], [{10,378},{1,226800}], [{10,420},{1,252000}]];
group_id_loss(2009) ->   [[{10,170},{1,102000}], [{10,204},{1,142800}], [{10,238},{1,142800}], [{10,272},{1,163200}], [{10,306},{1,183600}], [{10,340},{1,204000}]];
group_id_loss(2008) ->   [[{10,150},{1,90000}], [{10,180},{1,126000}], [{10,210},{1,126000}], [{10,240},{1,144000}], [{10,270},{1,162000}], [{10,300},{1,180000}]];
group_id_loss(2007) ->   [[{10,130},{1,78000}], [{10,156},{1,109200}], [{10,182},{1,109200}], [{10,208},{1,124800}], [{10,234},{1,140400}], [{10,260},{1,156000}]];
group_id_loss(2006) ->   [[{10,110},{1,66000}], [{10,132},{1,92400}], [{10,154},{1,92400}], [{10,176},{1,105600}], [{10,198},{1,118800}], [{10,220},{1,132000}]];
group_id_loss(2005) ->   [[{10,90},{1,54000}], [{10,108},{1,75600}], [{10,126},{1,75600}], [{10,144},{1,86400}], [{10,162},{1,97200}], [{10,180},{1,108000}]];
group_id_loss(2004) ->   [[{10,70},{1,42000}], [{10,84},{1,58800}], [{10,98},{1,58800}], [{10,112},{1,67200}], [{10,126},{1,75600}], [{10,140},{1,84000}]];
group_id_loss(2003) ->   [[{10,50},{1,30000}], [{10,60},{1,42000}], [{10,70},{1,42000}], [{10,80},{1,48000}], [{10,90},{1,54000}], [{10,100},{1,60000}]];
group_id_loss(2002) ->   [[{10,30},{1,18000}], [{10,36},{1,25200}], [{10,42},{1,25200}], [{10,48},{1,28800}], [{10,54},{1,32400}], [{10,60},{1,36000}]];
group_id_loss(2001) ->   [[{10,10},{1,6000}], [{10,12},{1,8400}], [{10,14},{1,8400}], [{10,16},{1,9600}], [{10,18},{1,10800}], [{10,20},{1,12000}]];
group_id_loss(1040) ->   [[{10,2070},{1,1242000}], [{10,2484},{1,1738800}], [{10,2898},{1,1738800}], [{10,3312},{1,1987200}], [{10,3726},{1,2235600}], [{10,4140},{1,2484000}]];
group_id_loss(1039) ->   [[{10,1970},{1,1182000}], [{10,2364},{1,1654800}], [{10,2758},{1,1654800}], [{10,3152},{1,1891200}], [{10,3546},{1,2127600}], [{10,3940},{1,2364000}]];
group_id_loss(1038) ->   [[{10,1890},{1,1134000}], [{10,2268},{1,1587600}], [{10,2646},{1,1587600}], [{10,3024},{1,1814400}], [{10,3402},{1,2041200}], [{10,3780},{1,2268000}]];
group_id_loss(1037) ->   [[{10,1810},{1,1086000}], [{10,2172},{1,1520400}], [{10,2534},{1,1520400}], [{10,2896},{1,1737600}], [{10,3258},{1,1954800}], [{10,3620},{1,2172000}]];
group_id_loss(1036) ->   [[{10,1730},{1,1038000}], [{10,2076},{1,1453200}], [{10,2422},{1,1453200}], [{10,2768},{1,1660800}], [{10,3114},{1,1868400}], [{10,3460},{1,2076000}]];
group_id_loss(1035) ->   [[{10,1650},{1,990000}], [{10,1980},{1,1386000}], [{10,2310},{1,1386000}], [{10,2640},{1,1584000}], [{10,2970},{1,1782000}], [{10,3300},{1,1980000}]];
group_id_loss(1034) ->   [[{10,1570},{1,942000}], [{10,1884},{1,1318800}], [{10,2198},{1,1318800}], [{10,2512},{1,1507200}], [{10,2826},{1,1695600}], [{10,3140},{1,1884000}]];
group_id_loss(1033) ->   [[{10,1490},{1,894000}], [{10,1788},{1,1251600}], [{10,2086},{1,1251600}], [{10,2384},{1,1430400}], [{10,2682},{1,1609200}], [{10,2980},{1,1788000}]];
group_id_loss(1032) ->   [[{10,1410},{1,846000}], [{10,1692},{1,1184400}], [{10,1974},{1,1184400}], [{10,2256},{1,1353600}], [{10,2538},{1,1522800}], [{10,2820},{1,1692000}]];
group_id_loss(1031) ->   [[{10,1330},{1,798000}], [{10,1596},{1,1117200}], [{10,1862},{1,1117200}], [{10,2128},{1,1276800}], [{10,2394},{1,1436400}], [{10,2660},{1,1596000}]];
group_id_loss(1030) ->   [[{10,1250},{1,750000}], [{10,1500},{1,1050000}], [{10,1750},{1,1050000}], [{10,2000},{1,1200000}], [{10,2250},{1,1350000}], [{10,2500},{1,1500000}]];
group_id_loss(1029) ->   [[{10,1170},{1,702000}], [{10,1404},{1,982800}], [{10,1638},{1,982800}], [{10,1872},{1,1123200}], [{10,2106},{1,1263600}], [{10,2340},{1,1404000}]];
group_id_loss(1028) ->   [[{10,1110},{1,666000}], [{10,1332},{1,932400}], [{10,1554},{1,932400}], [{10,1776},{1,1065600}], [{10,1998},{1,1198800}], [{10,2220},{1,1332000}]];
group_id_loss(1027) ->   [[{10,1050},{1,630000}], [{10,1260},{1,882000}], [{10,1470},{1,882000}], [{10,1680},{1,1008000}], [{10,1890},{1,1134000}], [{10,2100},{1,1260000}]];
group_id_loss(1026) ->   [[{10,990},{1,594000}], [{10,1188},{1,831600}], [{10,1386},{1,831600}], [{10,1584},{1,950400}], [{10,1782},{1,1069200}], [{10,1980},{1,1188000}]];
group_id_loss(1025) ->   [[{10,930},{1,558000}], [{10,1116},{1,781200}], [{10,1302},{1,781200}], [{10,1488},{1,892800}], [{10,1674},{1,1004400}], [{10,1860},{1,1116000}]];
group_id_loss(1024) ->   [[{10,870},{1,522000}], [{10,1044},{1,730800}], [{10,1218},{1,730800}], [{10,1392},{1,835200}], [{10,1566},{1,939600}], [{10,1740},{1,1044000}]];
group_id_loss(1023) ->   [[{10,810},{1,486000}], [{10,972},{1,680400}], [{10,1134},{1,680400}], [{10,1296},{1,777600}], [{10,1458},{1,874800}], [{10,1620},{1,972000}]];
group_id_loss(1022) ->   [[{10,750},{1,450000}], [{10,900},{1,630000}], [{10,1050},{1,630000}], [{10,1200},{1,720000}], [{10,1350},{1,810000}], [{10,1500},{1,900000}]];
group_id_loss(1021) ->   [[{10,690},{1,414000}], [{10,828},{1,579600}], [{10,966},{1,579600}], [{10,1104},{1,662400}], [{10,1242},{1,745200}], [{10,1380},{1,828000}]];
group_id_loss(1020) ->   [[{10,630},{1,378000}], [{10,756},{1,529200}], [{10,882},{1,529200}], [{10,1008},{1,604800}], [{10,1134},{1,680400}], [{10,1260},{1,756000}]];
group_id_loss(1019) ->   [[{10,570},{1,342000}], [{10,684},{1,478800}], [{10,798},{1,478800}], [{10,912},{1,547200}], [{10,1026},{1,615600}], [{10,1140},{1,684000}]];
group_id_loss(1018) ->   [[{10,530},{1,318000}], [{10,636},{1,445200}], [{10,742},{1,445200}], [{10,848},{1,508800}], [{10,954},{1,572400}], [{10,1060},{1,636000}]];
group_id_loss(1017) ->   [[{10,490},{1,294000}], [{10,588},{1,411600}], [{10,686},{1,411600}], [{10,784},{1,470400}], [{10,882},{1,529200}], [{10,980},{1,588000}]];
group_id_loss(1016) ->   [[{10,450},{1,270000}], [{10,540},{1,378000}], [{10,630},{1,378000}], [{10,720},{1,432000}], [{10,810},{1,486000}], [{10,900},{1,540000}]];
group_id_loss(1015) ->   [[{10,410},{1,246000}], [{10,492},{1,344400}], [{10,574},{1,344400}], [{10,656},{1,393600}], [{10,738},{1,442800}], [{10,820},{1,492000}]];
group_id_loss(1014) ->   [[{10,370},{1,222000}], [{10,444},{1,310800}], [{10,518},{1,310800}], [{10,592},{1,355200}], [{10,666},{1,399600}], [{10,740},{1,444000}]];
group_id_loss(1013) ->   [[{10,330},{1,198000}], [{10,396},{1,277200}], [{10,462},{1,277200}], [{10,528},{1,316800}], [{10,594},{1,356400}], [{10,660},{1,396000}]];
group_id_loss(1012) ->   [[{10,290},{1,174000}], [{10,348},{1,243600}], [{10,406},{1,243600}], [{10,464},{1,278400}], [{10,522},{1,313200}], [{10,580},{1,348000}]];
group_id_loss(1011) ->   [[{10,250},{1,150000}], [{10,300},{1,210000}], [{10,350},{1,210000}], [{10,400},{1,240000}], [{10,450},{1,270000}], [{10,500},{1,300000}]];
group_id_loss(1010) ->   [[{10,210},{1,126000}], [{10,252},{1,176400}], [{10,294},{1,176400}], [{10,336},{1,201600}], [{10,378},{1,226800}], [{10,420},{1,252000}]];
group_id_loss(1009) ->   [[{10,170},{1,102000}], [{10,204},{1,142800}], [{10,238},{1,142800}], [{10,272},{1,163200}], [{10,306},{1,183600}], [{10,340},{1,204000}]];
group_id_loss(1008) ->   [[{10,150},{1,90000}], [{10,180},{1,126000}], [{10,210},{1,126000}], [{10,240},{1,144000}], [{10,270},{1,162000}], [{10,300},{1,180000}]];
group_id_loss(1007) ->   [[{10,130},{1,78000}], [{10,156},{1,109200}], [{10,182},{1,109200}], [{10,208},{1,124800}], [{10,234},{1,140400}], [{10,260},{1,156000}]];
group_id_loss(1006) ->   [[{10,110},{1,66000}], [{10,132},{1,92400}], [{10,154},{1,92400}], [{10,176},{1,105600}], [{10,198},{1,118800}], [{10,220},{1,132000}]];
group_id_loss(1005) ->   [[{10,90},{1,54000}], [{10,108},{1,75600}], [{10,126},{1,75600}], [{10,144},{1,86400}], [{10,162},{1,97200}], [{10,180},{1,108000}]];
group_id_loss(1004) ->   [[{10,70},{1,42000}], [{10,84},{1,58800}], [{10,98},{1,58800}], [{10,112},{1,67200}], [{10,126},{1,75600}], [{10,140},{1,84000}]];
group_id_loss(1003) ->   [[{10,50},{1,30000}], [{10,60},{1,42000}], [{10,70},{1,42000}], [{10,80},{1,48000}], [{10,90},{1,54000}], [{10,100},{1,60000}]];
group_id_loss(1002) ->   [[{10,30},{1,18000}], [{10,36},{1,25200}], [{10,42},{1,25200}], [{10,48},{1,28800}], [{10,54},{1,32400}], [{10,60},{1,36000}]];
group_id_loss(1001) ->   [[{10,10},{1,6000}], [{10,12},{1,8400}], [{10,14},{1,8400}], [{10,16},{1,9600}], [{10,18},{1,10800}], [{10,20},{1,12000}]];
group_id_loss(_)->[].

skill_id_loss(10011) -> [{10,10},{1,6000}];
skill_id_loss(10021) -> [{10,30},{1,18000}];
skill_id_loss(10031) -> [{10,50},{1,30000}];
skill_id_loss(10041) -> [{10,70},{1,42000}];
skill_id_loss(10051) -> [{10,90},{1,54000}];
skill_id_loss(10061) -> [{10,110},{1,66000}];
skill_id_loss(10071) -> [{10,130},{1,78000}];
skill_id_loss(10081) -> [{10,150},{1,90000}];
skill_id_loss(10091) -> [{10,170},{1,102000}];
skill_id_loss(10101) -> [{10,210},{1,126000}];
skill_id_loss(10111) -> [{10,250},{1,150000}];
skill_id_loss(10121) -> [{10,290},{1,174000}];
skill_id_loss(10131) -> [{10,330},{1,198000}];
skill_id_loss(10141) -> [{10,370},{1,222000}];
skill_id_loss(10151) -> [{10,410},{1,246000}];
skill_id_loss(10161) -> [{10,450},{1,270000}];
skill_id_loss(10171) -> [{10,490},{1,294000}];
skill_id_loss(10181) -> [{10,530},{1,318000}];
skill_id_loss(10191) -> [{10,570},{1,342000}];
skill_id_loss(10201) -> [{10,630},{1,378000}];
skill_id_loss(10211) -> [{10,690},{1,414000}];
skill_id_loss(10221) -> [{10,750},{1,450000}];
skill_id_loss(10231) -> [{10,810},{1,486000}];
skill_id_loss(10241) -> [{10,870},{1,522000}];
skill_id_loss(10251) -> [{10,930},{1,558000}];
skill_id_loss(10261) -> [{10,990},{1,594000}];
skill_id_loss(10271) -> [{10,1050},{1,630000}];
skill_id_loss(10281) -> [{10,1110},{1,666000}];
skill_id_loss(10291) -> [{10,1170},{1,702000}];
skill_id_loss(10301) -> [{10,1250},{1,750000}];
skill_id_loss(10311) -> [{10,1330},{1,798000}];
skill_id_loss(10321) -> [{10,1410},{1,846000}];
skill_id_loss(10331) -> [{10,1490},{1,894000}];
skill_id_loss(10341) -> [{10,1570},{1,942000}];
skill_id_loss(10351) -> [{10,1650},{1,990000}];
skill_id_loss(10361) -> [{10,1730},{1,1038000}];
skill_id_loss(10371) -> [{10,1810},{1,1086000}];
skill_id_loss(10381) -> [{10,1890},{1,1134000}];
skill_id_loss(10391) -> [{10,1970},{1,1182000}];
skill_id_loss(10401) -> [{10,2070},{1,1242000}];
skill_id_loss(10012) -> [{10,12},{1,8400}];
skill_id_loss(10022) -> [{10,36},{1,25200}];
skill_id_loss(10032) -> [{10,60},{1,42000}];
skill_id_loss(10042) -> [{10,84},{1,58800}];
skill_id_loss(10052) -> [{10,108},{1,75600}];
skill_id_loss(10062) -> [{10,132},{1,92400}];
skill_id_loss(10072) -> [{10,156},{1,109200}];
skill_id_loss(10082) -> [{10,180},{1,126000}];
skill_id_loss(10092) -> [{10,204},{1,142800}];
skill_id_loss(10102) -> [{10,252},{1,176400}];
skill_id_loss(10112) -> [{10,300},{1,210000}];
skill_id_loss(10122) -> [{10,348},{1,243600}];
skill_id_loss(10132) -> [{10,396},{1,277200}];
skill_id_loss(10142) -> [{10,444},{1,310800}];
skill_id_loss(10152) -> [{10,492},{1,344400}];
skill_id_loss(10162) -> [{10,540},{1,378000}];
skill_id_loss(10172) -> [{10,588},{1,411600}];
skill_id_loss(10182) -> [{10,636},{1,445200}];
skill_id_loss(10192) -> [{10,684},{1,478800}];
skill_id_loss(10202) -> [{10,756},{1,529200}];
skill_id_loss(10212) -> [{10,828},{1,579600}];
skill_id_loss(10222) -> [{10,900},{1,630000}];
skill_id_loss(10232) -> [{10,972},{1,680400}];
skill_id_loss(10242) -> [{10,1044},{1,730800}];
skill_id_loss(10252) -> [{10,1116},{1,781200}];
skill_id_loss(10262) -> [{10,1188},{1,831600}];
skill_id_loss(10272) -> [{10,1260},{1,882000}];
skill_id_loss(10282) -> [{10,1332},{1,932400}];
skill_id_loss(10292) -> [{10,1404},{1,982800}];
skill_id_loss(10302) -> [{10,1500},{1,1050000}];
skill_id_loss(10312) -> [{10,1596},{1,1117200}];
skill_id_loss(10322) -> [{10,1692},{1,1184400}];
skill_id_loss(10332) -> [{10,1788},{1,1251600}];
skill_id_loss(10342) -> [{10,1884},{1,1318800}];
skill_id_loss(10352) -> [{10,1980},{1,1386000}];
skill_id_loss(10362) -> [{10,2076},{1,1453200}];
skill_id_loss(10372) -> [{10,2172},{1,1520400}];
skill_id_loss(10382) -> [{10,2268},{1,1587600}];
skill_id_loss(10392) -> [{10,2364},{1,1654800}];
skill_id_loss(10402) -> [{10,2484},{1,1738800}];
skill_id_loss(10013) -> [{10,14},{1,8400}];
skill_id_loss(10023) -> [{10,42},{1,25200}];
skill_id_loss(10033) -> [{10,70},{1,42000}];
skill_id_loss(10043) -> [{10,98},{1,58800}];
skill_id_loss(10053) -> [{10,126},{1,75600}];
skill_id_loss(10063) -> [{10,154},{1,92400}];
skill_id_loss(10073) -> [{10,182},{1,109200}];
skill_id_loss(10083) -> [{10,210},{1,126000}];
skill_id_loss(10093) -> [{10,238},{1,142800}];
skill_id_loss(10103) -> [{10,294},{1,176400}];
skill_id_loss(10113) -> [{10,350},{1,210000}];
skill_id_loss(10123) -> [{10,406},{1,243600}];
skill_id_loss(10133) -> [{10,462},{1,277200}];
skill_id_loss(10143) -> [{10,518},{1,310800}];
skill_id_loss(10153) -> [{10,574},{1,344400}];
skill_id_loss(10163) -> [{10,630},{1,378000}];
skill_id_loss(10173) -> [{10,686},{1,411600}];
skill_id_loss(10183) -> [{10,742},{1,445200}];
skill_id_loss(10193) -> [{10,798},{1,478800}];
skill_id_loss(10203) -> [{10,882},{1,529200}];
skill_id_loss(10213) -> [{10,966},{1,579600}];
skill_id_loss(10223) -> [{10,1050},{1,630000}];
skill_id_loss(10233) -> [{10,1134},{1,680400}];
skill_id_loss(10243) -> [{10,1218},{1,730800}];
skill_id_loss(10253) -> [{10,1302},{1,781200}];
skill_id_loss(10263) -> [{10,1386},{1,831600}];
skill_id_loss(10273) -> [{10,1470},{1,882000}];
skill_id_loss(10283) -> [{10,1554},{1,932400}];
skill_id_loss(10293) -> [{10,1638},{1,982800}];
skill_id_loss(10303) -> [{10,1750},{1,1050000}];
skill_id_loss(10313) -> [{10,1862},{1,1117200}];
skill_id_loss(10323) -> [{10,1974},{1,1184400}];
skill_id_loss(10333) -> [{10,2086},{1,1251600}];
skill_id_loss(10343) -> [{10,2198},{1,1318800}];
skill_id_loss(10353) -> [{10,2310},{1,1386000}];
skill_id_loss(10363) -> [{10,2422},{1,1453200}];
skill_id_loss(10373) -> [{10,2534},{1,1520400}];
skill_id_loss(10383) -> [{10,2646},{1,1587600}];
skill_id_loss(10393) -> [{10,2758},{1,1654800}];
skill_id_loss(10403) -> [{10,2898},{1,1738800}];
skill_id_loss(10014) -> [{10,16},{1,9600}];
skill_id_loss(10024) -> [{10,48},{1,28800}];
skill_id_loss(10034) -> [{10,80},{1,48000}];
skill_id_loss(10044) -> [{10,112},{1,67200}];
skill_id_loss(10054) -> [{10,144},{1,86400}];
skill_id_loss(10064) -> [{10,176},{1,105600}];
skill_id_loss(10074) -> [{10,208},{1,124800}];
skill_id_loss(10084) -> [{10,240},{1,144000}];
skill_id_loss(10094) -> [{10,272},{1,163200}];
skill_id_loss(10104) -> [{10,336},{1,201600}];
skill_id_loss(10114) -> [{10,400},{1,240000}];
skill_id_loss(10124) -> [{10,464},{1,278400}];
skill_id_loss(10134) -> [{10,528},{1,316800}];
skill_id_loss(10144) -> [{10,592},{1,355200}];
skill_id_loss(10154) -> [{10,656},{1,393600}];
skill_id_loss(10164) -> [{10,720},{1,432000}];
skill_id_loss(10174) -> [{10,784},{1,470400}];
skill_id_loss(10184) -> [{10,848},{1,508800}];
skill_id_loss(10194) -> [{10,912},{1,547200}];
skill_id_loss(10204) -> [{10,1008},{1,604800}];
skill_id_loss(10214) -> [{10,1104},{1,662400}];
skill_id_loss(10224) -> [{10,1200},{1,720000}];
skill_id_loss(10234) -> [{10,1296},{1,777600}];
skill_id_loss(10244) -> [{10,1392},{1,835200}];
skill_id_loss(10254) -> [{10,1488},{1,892800}];
skill_id_loss(10264) -> [{10,1584},{1,950400}];
skill_id_loss(10274) -> [{10,1680},{1,1008000}];
skill_id_loss(10284) -> [{10,1776},{1,1065600}];
skill_id_loss(10294) -> [{10,1872},{1,1123200}];
skill_id_loss(10304) -> [{10,2000},{1,1200000}];
skill_id_loss(10314) -> [{10,2128},{1,1276800}];
skill_id_loss(10324) -> [{10,2256},{1,1353600}];
skill_id_loss(10334) -> [{10,2384},{1,1430400}];
skill_id_loss(10344) -> [{10,2512},{1,1507200}];
skill_id_loss(10354) -> [{10,2640},{1,1584000}];
skill_id_loss(10364) -> [{10,2768},{1,1660800}];
skill_id_loss(10374) -> [{10,2896},{1,1737600}];
skill_id_loss(10384) -> [{10,3024},{1,1814400}];
skill_id_loss(10394) -> [{10,3152},{1,1891200}];
skill_id_loss(10404) -> [{10,3312},{1,1987200}];
skill_id_loss(10015) -> [{10,18},{1,10800}];
skill_id_loss(10025) -> [{10,54},{1,32400}];
skill_id_loss(10035) -> [{10,90},{1,54000}];
skill_id_loss(10045) -> [{10,126},{1,75600}];
skill_id_loss(10055) -> [{10,162},{1,97200}];
skill_id_loss(10065) -> [{10,198},{1,118800}];
skill_id_loss(10075) -> [{10,234},{1,140400}];
skill_id_loss(10085) -> [{10,270},{1,162000}];
skill_id_loss(10095) -> [{10,306},{1,183600}];
skill_id_loss(10105) -> [{10,378},{1,226800}];
skill_id_loss(10115) -> [{10,450},{1,270000}];
skill_id_loss(10125) -> [{10,522},{1,313200}];
skill_id_loss(10135) -> [{10,594},{1,356400}];
skill_id_loss(10145) -> [{10,666},{1,399600}];
skill_id_loss(10155) -> [{10,738},{1,442800}];
skill_id_loss(10165) -> [{10,810},{1,486000}];
skill_id_loss(10175) -> [{10,882},{1,529200}];
skill_id_loss(10185) -> [{10,954},{1,572400}];
skill_id_loss(10195) -> [{10,1026},{1,615600}];
skill_id_loss(10205) -> [{10,1134},{1,680400}];
skill_id_loss(10215) -> [{10,1242},{1,745200}];
skill_id_loss(10225) -> [{10,1350},{1,810000}];
skill_id_loss(10235) -> [{10,1458},{1,874800}];
skill_id_loss(10245) -> [{10,1566},{1,939600}];
skill_id_loss(10255) -> [{10,1674},{1,1004400}];
skill_id_loss(10265) -> [{10,1782},{1,1069200}];
skill_id_loss(10275) -> [{10,1890},{1,1134000}];
skill_id_loss(10285) -> [{10,1998},{1,1198800}];
skill_id_loss(10295) -> [{10,2106},{1,1263600}];
skill_id_loss(10305) -> [{10,2250},{1,1350000}];
skill_id_loss(10315) -> [{10,2394},{1,1436400}];
skill_id_loss(10325) -> [{10,2538},{1,1522800}];
skill_id_loss(10335) -> [{10,2682},{1,1609200}];
skill_id_loss(10345) -> [{10,2826},{1,1695600}];
skill_id_loss(10355) -> [{10,2970},{1,1782000}];
skill_id_loss(10365) -> [{10,3114},{1,1868400}];
skill_id_loss(10375) -> [{10,3258},{1,1954800}];
skill_id_loss(10385) -> [{10,3402},{1,2041200}];
skill_id_loss(10395) -> [{10,3546},{1,2127600}];
skill_id_loss(10405) -> [{10,3726},{1,2235600}];
skill_id_loss(10016) -> [{10,20},{1,12000}];
skill_id_loss(10026) -> [{10,60},{1,36000}];
skill_id_loss(10036) -> [{10,100},{1,60000}];
skill_id_loss(10046) -> [{10,140},{1,84000}];
skill_id_loss(10056) -> [{10,180},{1,108000}];
skill_id_loss(10066) -> [{10,220},{1,132000}];
skill_id_loss(10076) -> [{10,260},{1,156000}];
skill_id_loss(10086) -> [{10,300},{1,180000}];
skill_id_loss(10096) -> [{10,340},{1,204000}];
skill_id_loss(10106) -> [{10,420},{1,252000}];
skill_id_loss(10116) -> [{10,500},{1,300000}];
skill_id_loss(10126) -> [{10,580},{1,348000}];
skill_id_loss(10136) -> [{10,660},{1,396000}];
skill_id_loss(10146) -> [{10,740},{1,444000}];
skill_id_loss(10156) -> [{10,820},{1,492000}];
skill_id_loss(10166) -> [{10,900},{1,540000}];
skill_id_loss(10176) -> [{10,980},{1,588000}];
skill_id_loss(10186) -> [{10,1060},{1,636000}];
skill_id_loss(10196) -> [{10,1140},{1,684000}];
skill_id_loss(10206) -> [{10,1260},{1,756000}];
skill_id_loss(10216) -> [{10,1380},{1,828000}];
skill_id_loss(10226) -> [{10,1500},{1,900000}];
skill_id_loss(10236) -> [{10,1620},{1,972000}];
skill_id_loss(10246) -> [{10,1740},{1,1044000}];
skill_id_loss(10256) -> [{10,1860},{1,1116000}];
skill_id_loss(10266) -> [{10,1980},{1,1188000}];
skill_id_loss(10276) -> [{10,2100},{1,1260000}];
skill_id_loss(10286) -> [{10,2220},{1,1332000}];
skill_id_loss(10296) -> [{10,2340},{1,1404000}];
skill_id_loss(10306) -> [{10,2500},{1,1500000}];
skill_id_loss(10316) -> [{10,2660},{1,1596000}];
skill_id_loss(10326) -> [{10,2820},{1,1692000}];
skill_id_loss(10336) -> [{10,2980},{1,1788000}];
skill_id_loss(10346) -> [{10,3140},{1,1884000}];
skill_id_loss(10356) -> [{10,3300},{1,1980000}];
skill_id_loss(10366) -> [{10,3460},{1,2076000}];
skill_id_loss(10376) -> [{10,3620},{1,2172000}];
skill_id_loss(10386) -> [{10,3780},{1,2268000}];
skill_id_loss(10396) -> [{10,3940},{1,2364000}];
skill_id_loss(10406) -> [{10,4140},{1,2484000}];
skill_id_loss(20011) -> [{10,10},{1,6000}];
skill_id_loss(20021) -> [{10,30},{1,18000}];
skill_id_loss(20031) -> [{10,50},{1,30000}];
skill_id_loss(20041) -> [{10,70},{1,42000}];
skill_id_loss(20051) -> [{10,90},{1,54000}];
skill_id_loss(20061) -> [{10,110},{1,66000}];
skill_id_loss(20071) -> [{10,130},{1,78000}];
skill_id_loss(20081) -> [{10,150},{1,90000}];
skill_id_loss(20091) -> [{10,170},{1,102000}];
skill_id_loss(20101) -> [{10,210},{1,126000}];
skill_id_loss(20111) -> [{10,250},{1,150000}];
skill_id_loss(20121) -> [{10,290},{1,174000}];
skill_id_loss(20131) -> [{10,330},{1,198000}];
skill_id_loss(20141) -> [{10,370},{1,222000}];
skill_id_loss(20151) -> [{10,410},{1,246000}];
skill_id_loss(20161) -> [{10,450},{1,270000}];
skill_id_loss(20171) -> [{10,490},{1,294000}];
skill_id_loss(20181) -> [{10,530},{1,318000}];
skill_id_loss(20191) -> [{10,570},{1,342000}];
skill_id_loss(20201) -> [{10,630},{1,378000}];
skill_id_loss(20211) -> [{10,690},{1,414000}];
skill_id_loss(20221) -> [{10,750},{1,450000}];
skill_id_loss(20231) -> [{10,810},{1,486000}];
skill_id_loss(20241) -> [{10,870},{1,522000}];
skill_id_loss(20251) -> [{10,930},{1,558000}];
skill_id_loss(20261) -> [{10,990},{1,594000}];
skill_id_loss(20271) -> [{10,1050},{1,630000}];
skill_id_loss(20281) -> [{10,1110},{1,666000}];
skill_id_loss(20291) -> [{10,1170},{1,702000}];
skill_id_loss(20301) -> [{10,1250},{1,750000}];
skill_id_loss(20311) -> [{10,1330},{1,798000}];
skill_id_loss(20321) -> [{10,1410},{1,846000}];
skill_id_loss(20331) -> [{10,1490},{1,894000}];
skill_id_loss(20341) -> [{10,1570},{1,942000}];
skill_id_loss(20351) -> [{10,1650},{1,990000}];
skill_id_loss(20361) -> [{10,1730},{1,1038000}];
skill_id_loss(20371) -> [{10,1810},{1,1086000}];
skill_id_loss(20381) -> [{10,1890},{1,1134000}];
skill_id_loss(20391) -> [{10,1970},{1,1182000}];
skill_id_loss(20401) -> [{10,2070},{1,1242000}];
skill_id_loss(20012) -> [{10,12},{1,8400}];
skill_id_loss(20022) -> [{10,36},{1,25200}];
skill_id_loss(20032) -> [{10,60},{1,42000}];
skill_id_loss(20042) -> [{10,84},{1,58800}];
skill_id_loss(20052) -> [{10,108},{1,75600}];
skill_id_loss(20062) -> [{10,132},{1,92400}];
skill_id_loss(20072) -> [{10,156},{1,109200}];
skill_id_loss(20082) -> [{10,180},{1,126000}];
skill_id_loss(20092) -> [{10,204},{1,142800}];
skill_id_loss(20102) -> [{10,252},{1,176400}];
skill_id_loss(20112) -> [{10,300},{1,210000}];
skill_id_loss(20122) -> [{10,348},{1,243600}];
skill_id_loss(20132) -> [{10,396},{1,277200}];
skill_id_loss(20142) -> [{10,444},{1,310800}];
skill_id_loss(20152) -> [{10,492},{1,344400}];
skill_id_loss(20162) -> [{10,540},{1,378000}];
skill_id_loss(20172) -> [{10,588},{1,411600}];
skill_id_loss(20182) -> [{10,636},{1,445200}];
skill_id_loss(20192) -> [{10,684},{1,478800}];
skill_id_loss(20202) -> [{10,756},{1,529200}];
skill_id_loss(20212) -> [{10,828},{1,579600}];
skill_id_loss(20222) -> [{10,900},{1,630000}];
skill_id_loss(20232) -> [{10,972},{1,680400}];
skill_id_loss(20242) -> [{10,1044},{1,730800}];
skill_id_loss(20252) -> [{10,1116},{1,781200}];
skill_id_loss(20262) -> [{10,1188},{1,831600}];
skill_id_loss(20272) -> [{10,1260},{1,882000}];
skill_id_loss(20282) -> [{10,1332},{1,932400}];
skill_id_loss(20292) -> [{10,1404},{1,982800}];
skill_id_loss(20302) -> [{10,1500},{1,1050000}];
skill_id_loss(20312) -> [{10,1596},{1,1117200}];
skill_id_loss(20322) -> [{10,1692},{1,1184400}];
skill_id_loss(20332) -> [{10,1788},{1,1251600}];
skill_id_loss(20342) -> [{10,1884},{1,1318800}];
skill_id_loss(20352) -> [{10,1980},{1,1386000}];
skill_id_loss(20362) -> [{10,2076},{1,1453200}];
skill_id_loss(20372) -> [{10,2172},{1,1520400}];
skill_id_loss(20382) -> [{10,2268},{1,1587600}];
skill_id_loss(20392) -> [{10,2364},{1,1654800}];
skill_id_loss(20402) -> [{10,2484},{1,1738800}];
skill_id_loss(20013) -> [{10,14},{1,8400}];
skill_id_loss(20023) -> [{10,42},{1,25200}];
skill_id_loss(20033) -> [{10,70},{1,42000}];
skill_id_loss(20043) -> [{10,98},{1,58800}];
skill_id_loss(20053) -> [{10,126},{1,75600}];
skill_id_loss(20063) -> [{10,154},{1,92400}];
skill_id_loss(20073) -> [{10,182},{1,109200}];
skill_id_loss(20083) -> [{10,210},{1,126000}];
skill_id_loss(20093) -> [{10,238},{1,142800}];
skill_id_loss(20103) -> [{10,294},{1,176400}];
skill_id_loss(20113) -> [{10,350},{1,210000}];
skill_id_loss(20123) -> [{10,406},{1,243600}];
skill_id_loss(20133) -> [{10,462},{1,277200}];
skill_id_loss(20143) -> [{10,518},{1,310800}];
skill_id_loss(20153) -> [{10,574},{1,344400}];
skill_id_loss(20163) -> [{10,630},{1,378000}];
skill_id_loss(20173) -> [{10,686},{1,411600}];
skill_id_loss(20183) -> [{10,742},{1,445200}];
skill_id_loss(20193) -> [{10,798},{1,478800}];
skill_id_loss(20203) -> [{10,882},{1,529200}];
skill_id_loss(20213) -> [{10,966},{1,579600}];
skill_id_loss(20223) -> [{10,1050},{1,630000}];
skill_id_loss(20233) -> [{10,1134},{1,680400}];
skill_id_loss(20243) -> [{10,1218},{1,730800}];
skill_id_loss(20253) -> [{10,1302},{1,781200}];
skill_id_loss(20263) -> [{10,1386},{1,831600}];
skill_id_loss(20273) -> [{10,1470},{1,882000}];
skill_id_loss(20283) -> [{10,1554},{1,932400}];
skill_id_loss(20293) -> [{10,1638},{1,982800}];
skill_id_loss(20303) -> [{10,1750},{1,1050000}];
skill_id_loss(20313) -> [{10,1862},{1,1117200}];
skill_id_loss(20323) -> [{10,1974},{1,1184400}];
skill_id_loss(20333) -> [{10,2086},{1,1251600}];
skill_id_loss(20343) -> [{10,2198},{1,1318800}];
skill_id_loss(20353) -> [{10,2310},{1,1386000}];
skill_id_loss(20363) -> [{10,2422},{1,1453200}];
skill_id_loss(20373) -> [{10,2534},{1,1520400}];
skill_id_loss(20383) -> [{10,2646},{1,1587600}];
skill_id_loss(20393) -> [{10,2758},{1,1654800}];
skill_id_loss(20403) -> [{10,2898},{1,1738800}];
skill_id_loss(20014) -> [{10,16},{1,9600}];
skill_id_loss(20024) -> [{10,48},{1,28800}];
skill_id_loss(20034) -> [{10,80},{1,48000}];
skill_id_loss(20044) -> [{10,112},{1,67200}];
skill_id_loss(20054) -> [{10,144},{1,86400}];
skill_id_loss(20064) -> [{10,176},{1,105600}];
skill_id_loss(20074) -> [{10,208},{1,124800}];
skill_id_loss(20084) -> [{10,240},{1,144000}];
skill_id_loss(20094) -> [{10,272},{1,163200}];
skill_id_loss(20104) -> [{10,336},{1,201600}];
skill_id_loss(20114) -> [{10,400},{1,240000}];
skill_id_loss(20124) -> [{10,464},{1,278400}];
skill_id_loss(20134) -> [{10,528},{1,316800}];
skill_id_loss(20144) -> [{10,592},{1,355200}];
skill_id_loss(20154) -> [{10,656},{1,393600}];
skill_id_loss(20164) -> [{10,720},{1,432000}];
skill_id_loss(20174) -> [{10,784},{1,470400}];
skill_id_loss(20184) -> [{10,848},{1,508800}];
skill_id_loss(20194) -> [{10,912},{1,547200}];
skill_id_loss(20204) -> [{10,1008},{1,604800}];
skill_id_loss(20214) -> [{10,1104},{1,662400}];
skill_id_loss(20224) -> [{10,1200},{1,720000}];
skill_id_loss(20234) -> [{10,1296},{1,777600}];
skill_id_loss(20244) -> [{10,1392},{1,835200}];
skill_id_loss(20254) -> [{10,1488},{1,892800}];
skill_id_loss(20264) -> [{10,1584},{1,950400}];
skill_id_loss(20274) -> [{10,1680},{1,1008000}];
skill_id_loss(20284) -> [{10,1776},{1,1065600}];
skill_id_loss(20294) -> [{10,1872},{1,1123200}];
skill_id_loss(20304) -> [{10,2000},{1,1200000}];
skill_id_loss(20314) -> [{10,2128},{1,1276800}];
skill_id_loss(20324) -> [{10,2256},{1,1353600}];
skill_id_loss(20334) -> [{10,2384},{1,1430400}];
skill_id_loss(20344) -> [{10,2512},{1,1507200}];
skill_id_loss(20354) -> [{10,2640},{1,1584000}];
skill_id_loss(20364) -> [{10,2768},{1,1660800}];
skill_id_loss(20374) -> [{10,2896},{1,1737600}];
skill_id_loss(20384) -> [{10,3024},{1,1814400}];
skill_id_loss(20394) -> [{10,3152},{1,1891200}];
skill_id_loss(20404) -> [{10,3312},{1,1987200}];
skill_id_loss(20015) -> [{10,18},{1,10800}];
skill_id_loss(20025) -> [{10,54},{1,32400}];
skill_id_loss(20035) -> [{10,90},{1,54000}];
skill_id_loss(20045) -> [{10,126},{1,75600}];
skill_id_loss(20055) -> [{10,162},{1,97200}];
skill_id_loss(20065) -> [{10,198},{1,118800}];
skill_id_loss(20075) -> [{10,234},{1,140400}];
skill_id_loss(20085) -> [{10,270},{1,162000}];
skill_id_loss(20095) -> [{10,306},{1,183600}];
skill_id_loss(20105) -> [{10,378},{1,226800}];
skill_id_loss(20115) -> [{10,450},{1,270000}];
skill_id_loss(20125) -> [{10,522},{1,313200}];
skill_id_loss(20135) -> [{10,594},{1,356400}];
skill_id_loss(20145) -> [{10,666},{1,399600}];
skill_id_loss(20155) -> [{10,738},{1,442800}];
skill_id_loss(20165) -> [{10,810},{1,486000}];
skill_id_loss(20175) -> [{10,882},{1,529200}];
skill_id_loss(20185) -> [{10,954},{1,572400}];
skill_id_loss(20195) -> [{10,1026},{1,615600}];
skill_id_loss(20205) -> [{10,1134},{1,680400}];
skill_id_loss(20215) -> [{10,1242},{1,745200}];
skill_id_loss(20225) -> [{10,1350},{1,810000}];
skill_id_loss(20235) -> [{10,1458},{1,874800}];
skill_id_loss(20245) -> [{10,1566},{1,939600}];
skill_id_loss(20255) -> [{10,1674},{1,1004400}];
skill_id_loss(20265) -> [{10,1782},{1,1069200}];
skill_id_loss(20275) -> [{10,1890},{1,1134000}];
skill_id_loss(20285) -> [{10,1998},{1,1198800}];
skill_id_loss(20295) -> [{10,2106},{1,1263600}];
skill_id_loss(20305) -> [{10,2250},{1,1350000}];
skill_id_loss(20315) -> [{10,2394},{1,1436400}];
skill_id_loss(20325) -> [{10,2538},{1,1522800}];
skill_id_loss(20335) -> [{10,2682},{1,1609200}];
skill_id_loss(20345) -> [{10,2826},{1,1695600}];
skill_id_loss(20355) -> [{10,2970},{1,1782000}];
skill_id_loss(20365) -> [{10,3114},{1,1868400}];
skill_id_loss(20375) -> [{10,3258},{1,1954800}];
skill_id_loss(20385) -> [{10,3402},{1,2041200}];
skill_id_loss(20395) -> [{10,3546},{1,2127600}];
skill_id_loss(20405) -> [{10,3726},{1,2235600}];
skill_id_loss(20016) -> [{10,20},{1,12000}];
skill_id_loss(20026) -> [{10,60},{1,36000}];
skill_id_loss(20036) -> [{10,100},{1,60000}];
skill_id_loss(20046) -> [{10,140},{1,84000}];
skill_id_loss(20056) -> [{10,180},{1,108000}];
skill_id_loss(20066) -> [{10,220},{1,132000}];
skill_id_loss(20076) -> [{10,260},{1,156000}];
skill_id_loss(20086) -> [{10,300},{1,180000}];
skill_id_loss(20096) -> [{10,340},{1,204000}];
skill_id_loss(20106) -> [{10,420},{1,252000}];
skill_id_loss(20116) -> [{10,500},{1,300000}];
skill_id_loss(20126) -> [{10,580},{1,348000}];
skill_id_loss(20136) -> [{10,660},{1,396000}];
skill_id_loss(20146) -> [{10,740},{1,444000}];
skill_id_loss(20156) -> [{10,820},{1,492000}];
skill_id_loss(20166) -> [{10,900},{1,540000}];
skill_id_loss(20176) -> [{10,980},{1,588000}];
skill_id_loss(20186) -> [{10,1060},{1,636000}];
skill_id_loss(20196) -> [{10,1140},{1,684000}];
skill_id_loss(20206) -> [{10,1260},{1,756000}];
skill_id_loss(20216) -> [{10,1380},{1,828000}];
skill_id_loss(20226) -> [{10,1500},{1,900000}];
skill_id_loss(20236) -> [{10,1620},{1,972000}];
skill_id_loss(20246) -> [{10,1740},{1,1044000}];
skill_id_loss(20256) -> [{10,1860},{1,1116000}];
skill_id_loss(20266) -> [{10,1980},{1,1188000}];
skill_id_loss(20276) -> [{10,2100},{1,1260000}];
skill_id_loss(20286) -> [{10,2220},{1,1332000}];
skill_id_loss(20296) -> [{10,2340},{1,1404000}];
skill_id_loss(20306) -> [{10,2500},{1,1500000}];
skill_id_loss(20316) -> [{10,2660},{1,1596000}];
skill_id_loss(20326) -> [{10,2820},{1,1692000}];
skill_id_loss(20336) -> [{10,2980},{1,1788000}];
skill_id_loss(20346) -> [{10,3140},{1,1884000}];
skill_id_loss(20356) -> [{10,3300},{1,1980000}];
skill_id_loss(20366) -> [{10,3460},{1,2076000}];
skill_id_loss(20376) -> [{10,3620},{1,2172000}];
skill_id_loss(20386) -> [{10,3780},{1,2268000}];
skill_id_loss(20396) -> [{10,3940},{1,2364000}];
skill_id_loss(20406) -> [{10,4140},{1,2484000}];
skill_id_loss(30011) -> [{10,10},{1,6000}];
skill_id_loss(30021) -> [{10,30},{1,18000}];
skill_id_loss(30031) -> [{10,50},{1,30000}];
skill_id_loss(30041) -> [{10,70},{1,42000}];
skill_id_loss(30051) -> [{10,90},{1,54000}];
skill_id_loss(30061) -> [{10,110},{1,66000}];
skill_id_loss(30071) -> [{10,130},{1,78000}];
skill_id_loss(30081) -> [{10,150},{1,90000}];
skill_id_loss(30091) -> [{10,170},{1,102000}];
skill_id_loss(30101) -> [{10,210},{1,126000}];
skill_id_loss(30111) -> [{10,250},{1,150000}];
skill_id_loss(30121) -> [{10,290},{1,174000}];
skill_id_loss(30131) -> [{10,330},{1,198000}];
skill_id_loss(30141) -> [{10,370},{1,222000}];
skill_id_loss(30151) -> [{10,410},{1,246000}];
skill_id_loss(30161) -> [{10,450},{1,270000}];
skill_id_loss(30171) -> [{10,490},{1,294000}];
skill_id_loss(30181) -> [{10,530},{1,318000}];
skill_id_loss(30191) -> [{10,570},{1,342000}];
skill_id_loss(30201) -> [{10,630},{1,378000}];
skill_id_loss(30211) -> [{10,690},{1,414000}];
skill_id_loss(30221) -> [{10,750},{1,450000}];
skill_id_loss(30231) -> [{10,810},{1,486000}];
skill_id_loss(30241) -> [{10,870},{1,522000}];
skill_id_loss(30251) -> [{10,930},{1,558000}];
skill_id_loss(30261) -> [{10,990},{1,594000}];
skill_id_loss(30271) -> [{10,1050},{1,630000}];
skill_id_loss(30281) -> [{10,1110},{1,666000}];
skill_id_loss(30291) -> [{10,1170},{1,702000}];
skill_id_loss(30301) -> [{10,1250},{1,750000}];
skill_id_loss(30311) -> [{10,1330},{1,798000}];
skill_id_loss(30321) -> [{10,1410},{1,846000}];
skill_id_loss(30331) -> [{10,1490},{1,894000}];
skill_id_loss(30341) -> [{10,1570},{1,942000}];
skill_id_loss(30351) -> [{10,1650},{1,990000}];
skill_id_loss(30361) -> [{10,1730},{1,1038000}];
skill_id_loss(30371) -> [{10,1810},{1,1086000}];
skill_id_loss(30381) -> [{10,1890},{1,1134000}];
skill_id_loss(30391) -> [{10,1970},{1,1182000}];
skill_id_loss(30401) -> [{10,2070},{1,1242000}];
skill_id_loss(30012) -> [{10,12},{1,8400}];
skill_id_loss(30022) -> [{10,36},{1,25200}];
skill_id_loss(30032) -> [{10,60},{1,42000}];
skill_id_loss(30042) -> [{10,84},{1,58800}];
skill_id_loss(30052) -> [{10,108},{1,75600}];
skill_id_loss(30062) -> [{10,132},{1,92400}];
skill_id_loss(30072) -> [{10,156},{1,109200}];
skill_id_loss(30082) -> [{10,180},{1,126000}];
skill_id_loss(30092) -> [{10,204},{1,142800}];
skill_id_loss(30102) -> [{10,252},{1,176400}];
skill_id_loss(30112) -> [{10,300},{1,210000}];
skill_id_loss(30122) -> [{10,348},{1,243600}];
skill_id_loss(30132) -> [{10,396},{1,277200}];
skill_id_loss(30142) -> [{10,444},{1,310800}];
skill_id_loss(30152) -> [{10,492},{1,344400}];
skill_id_loss(30162) -> [{10,540},{1,378000}];
skill_id_loss(30172) -> [{10,588},{1,411600}];
skill_id_loss(30182) -> [{10,636},{1,445200}];
skill_id_loss(30192) -> [{10,684},{1,478800}];
skill_id_loss(30202) -> [{10,756},{1,529200}];
skill_id_loss(30212) -> [{10,828},{1,579600}];
skill_id_loss(30222) -> [{10,900},{1,630000}];
skill_id_loss(30232) -> [{10,972},{1,680400}];
skill_id_loss(30242) -> [{10,1044},{1,730800}];
skill_id_loss(30252) -> [{10,1116},{1,781200}];
skill_id_loss(30262) -> [{10,1188},{1,831600}];
skill_id_loss(30272) -> [{10,1260},{1,882000}];
skill_id_loss(30282) -> [{10,1332},{1,932400}];
skill_id_loss(30292) -> [{10,1404},{1,982800}];
skill_id_loss(30302) -> [{10,1500},{1,1050000}];
skill_id_loss(30312) -> [{10,1596},{1,1117200}];
skill_id_loss(30322) -> [{10,1692},{1,1184400}];
skill_id_loss(30332) -> [{10,1788},{1,1251600}];
skill_id_loss(30342) -> [{10,1884},{1,1318800}];
skill_id_loss(30352) -> [{10,1980},{1,1386000}];
skill_id_loss(30362) -> [{10,2076},{1,1453200}];
skill_id_loss(30372) -> [{10,2172},{1,1520400}];
skill_id_loss(30382) -> [{10,2268},{1,1587600}];
skill_id_loss(30392) -> [{10,2364},{1,1654800}];
skill_id_loss(30402) -> [{10,2484},{1,1738800}];
skill_id_loss(30013) -> [{10,14},{1,8400}];
skill_id_loss(30023) -> [{10,42},{1,25200}];
skill_id_loss(30033) -> [{10,70},{1,42000}];
skill_id_loss(30043) -> [{10,98},{1,58800}];
skill_id_loss(30053) -> [{10,126},{1,75600}];
skill_id_loss(30063) -> [{10,154},{1,92400}];
skill_id_loss(30073) -> [{10,182},{1,109200}];
skill_id_loss(30083) -> [{10,210},{1,126000}];
skill_id_loss(30093) -> [{10,238},{1,142800}];
skill_id_loss(30103) -> [{10,294},{1,176400}];
skill_id_loss(30113) -> [{10,350},{1,210000}];
skill_id_loss(30123) -> [{10,406},{1,243600}];
skill_id_loss(30133) -> [{10,462},{1,277200}];
skill_id_loss(30143) -> [{10,518},{1,310800}];
skill_id_loss(30153) -> [{10,574},{1,344400}];
skill_id_loss(30163) -> [{10,630},{1,378000}];
skill_id_loss(30173) -> [{10,686},{1,411600}];
skill_id_loss(30183) -> [{10,742},{1,445200}];
skill_id_loss(30193) -> [{10,798},{1,478800}];
skill_id_loss(30203) -> [{10,882},{1,529200}];
skill_id_loss(30213) -> [{10,966},{1,579600}];
skill_id_loss(30223) -> [{10,1050},{1,630000}];
skill_id_loss(30233) -> [{10,1134},{1,680400}];
skill_id_loss(30243) -> [{10,1218},{1,730800}];
skill_id_loss(30253) -> [{10,1302},{1,781200}];
skill_id_loss(30263) -> [{10,1386},{1,831600}];
skill_id_loss(30273) -> [{10,1470},{1,882000}];
skill_id_loss(30283) -> [{10,1554},{1,932400}];
skill_id_loss(30293) -> [{10,1638},{1,982800}];
skill_id_loss(30303) -> [{10,1750},{1,1050000}];
skill_id_loss(30313) -> [{10,1862},{1,1117200}];
skill_id_loss(30323) -> [{10,1974},{1,1184400}];
skill_id_loss(30333) -> [{10,2086},{1,1251600}];
skill_id_loss(30343) -> [{10,2198},{1,1318800}];
skill_id_loss(30353) -> [{10,2310},{1,1386000}];
skill_id_loss(30363) -> [{10,2422},{1,1453200}];
skill_id_loss(30373) -> [{10,2534},{1,1520400}];
skill_id_loss(30383) -> [{10,2646},{1,1587600}];
skill_id_loss(30393) -> [{10,2758},{1,1654800}];
skill_id_loss(30403) -> [{10,2898},{1,1738800}];
skill_id_loss(30014) -> [{10,16},{1,9600}];
skill_id_loss(30024) -> [{10,48},{1,28800}];
skill_id_loss(30034) -> [{10,80},{1,48000}];
skill_id_loss(30044) -> [{10,112},{1,67200}];
skill_id_loss(30054) -> [{10,144},{1,86400}];
skill_id_loss(30064) -> [{10,176},{1,105600}];
skill_id_loss(30074) -> [{10,208},{1,124800}];
skill_id_loss(30084) -> [{10,240},{1,144000}];
skill_id_loss(30094) -> [{10,272},{1,163200}];
skill_id_loss(30104) -> [{10,336},{1,201600}];
skill_id_loss(30114) -> [{10,400},{1,240000}];
skill_id_loss(30124) -> [{10,464},{1,278400}];
skill_id_loss(30134) -> [{10,528},{1,316800}];
skill_id_loss(30144) -> [{10,592},{1,355200}];
skill_id_loss(30154) -> [{10,656},{1,393600}];
skill_id_loss(30164) -> [{10,720},{1,432000}];
skill_id_loss(30174) -> [{10,784},{1,470400}];
skill_id_loss(30184) -> [{10,848},{1,508800}];
skill_id_loss(30194) -> [{10,912},{1,547200}];
skill_id_loss(30204) -> [{10,1008},{1,604800}];
skill_id_loss(30214) -> [{10,1104},{1,662400}];
skill_id_loss(30224) -> [{10,1200},{1,720000}];
skill_id_loss(30234) -> [{10,1296},{1,777600}];
skill_id_loss(30244) -> [{10,1392},{1,835200}];
skill_id_loss(30254) -> [{10,1488},{1,892800}];
skill_id_loss(30264) -> [{10,1584},{1,950400}];
skill_id_loss(30274) -> [{10,1680},{1,1008000}];
skill_id_loss(30284) -> [{10,1776},{1,1065600}];
skill_id_loss(30294) -> [{10,1872},{1,1123200}];
skill_id_loss(30304) -> [{10,2000},{1,1200000}];
skill_id_loss(30314) -> [{10,2128},{1,1276800}];
skill_id_loss(30324) -> [{10,2256},{1,1353600}];
skill_id_loss(30334) -> [{10,2384},{1,1430400}];
skill_id_loss(30344) -> [{10,2512},{1,1507200}];
skill_id_loss(30354) -> [{10,2640},{1,1584000}];
skill_id_loss(30364) -> [{10,2768},{1,1660800}];
skill_id_loss(30374) -> [{10,2896},{1,1737600}];
skill_id_loss(30384) -> [{10,3024},{1,1814400}];
skill_id_loss(30394) -> [{10,3152},{1,1891200}];
skill_id_loss(30404) -> [{10,3312},{1,1987200}];
skill_id_loss(30015) -> [{10,18},{1,10800}];
skill_id_loss(30025) -> [{10,54},{1,32400}];
skill_id_loss(30035) -> [{10,90},{1,54000}];
skill_id_loss(30045) -> [{10,126},{1,75600}];
skill_id_loss(30055) -> [{10,162},{1,97200}];
skill_id_loss(30065) -> [{10,198},{1,118800}];
skill_id_loss(30075) -> [{10,234},{1,140400}];
skill_id_loss(30085) -> [{10,270},{1,162000}];
skill_id_loss(30095) -> [{10,306},{1,183600}];
skill_id_loss(30105) -> [{10,378},{1,226800}];
skill_id_loss(30115) -> [{10,450},{1,270000}];
skill_id_loss(30125) -> [{10,522},{1,313200}];
skill_id_loss(30135) -> [{10,594},{1,356400}];
skill_id_loss(30145) -> [{10,666},{1,399600}];
skill_id_loss(30155) -> [{10,738},{1,442800}];
skill_id_loss(30165) -> [{10,810},{1,486000}];
skill_id_loss(30175) -> [{10,882},{1,529200}];
skill_id_loss(30185) -> [{10,954},{1,572400}];
skill_id_loss(30195) -> [{10,1026},{1,615600}];
skill_id_loss(30205) -> [{10,1134},{1,680400}];
skill_id_loss(30215) -> [{10,1242},{1,745200}];
skill_id_loss(30225) -> [{10,1350},{1,810000}];
skill_id_loss(30235) -> [{10,1458},{1,874800}];
skill_id_loss(30245) -> [{10,1566},{1,939600}];
skill_id_loss(30255) -> [{10,1674},{1,1004400}];
skill_id_loss(30265) -> [{10,1782},{1,1069200}];
skill_id_loss(30275) -> [{10,1890},{1,1134000}];
skill_id_loss(30285) -> [{10,1998},{1,1198800}];
skill_id_loss(30295) -> [{10,2106},{1,1263600}];
skill_id_loss(30305) -> [{10,2250},{1,1350000}];
skill_id_loss(30315) -> [{10,2394},{1,1436400}];
skill_id_loss(30325) -> [{10,2538},{1,1522800}];
skill_id_loss(30335) -> [{10,2682},{1,1609200}];
skill_id_loss(30345) -> [{10,2826},{1,1695600}];
skill_id_loss(30355) -> [{10,2970},{1,1782000}];
skill_id_loss(30365) -> [{10,3114},{1,1868400}];
skill_id_loss(30375) -> [{10,3258},{1,1954800}];
skill_id_loss(30385) -> [{10,3402},{1,2041200}];
skill_id_loss(30395) -> [{10,3546},{1,2127600}];
skill_id_loss(30405) -> [{10,3726},{1,2235600}];
skill_id_loss(30016) -> [{10,20},{1,12000}];
skill_id_loss(30026) -> [{10,60},{1,36000}];
skill_id_loss(30036) -> [{10,100},{1,60000}];
skill_id_loss(30046) -> [{10,140},{1,84000}];
skill_id_loss(30056) -> [{10,180},{1,108000}];
skill_id_loss(30066) -> [{10,220},{1,132000}];
skill_id_loss(30076) -> [{10,260},{1,156000}];
skill_id_loss(30086) -> [{10,300},{1,180000}];
skill_id_loss(30096) -> [{10,340},{1,204000}];
skill_id_loss(30106) -> [{10,420},{1,252000}];
skill_id_loss(30116) -> [{10,500},{1,300000}];
skill_id_loss(30126) -> [{10,580},{1,348000}];
skill_id_loss(30136) -> [{10,660},{1,396000}];
skill_id_loss(30146) -> [{10,740},{1,444000}];
skill_id_loss(30156) -> [{10,820},{1,492000}];
skill_id_loss(30166) -> [{10,900},{1,540000}];
skill_id_loss(30176) -> [{10,980},{1,588000}];
skill_id_loss(30186) -> [{10,1060},{1,636000}];
skill_id_loss(30196) -> [{10,1140},{1,684000}];
skill_id_loss(30206) -> [{10,1260},{1,756000}];
skill_id_loss(30216) -> [{10,1380},{1,828000}];
skill_id_loss(30226) -> [{10,1500},{1,900000}];
skill_id_loss(30236) -> [{10,1620},{1,972000}];
skill_id_loss(30246) -> [{10,1740},{1,1044000}];
skill_id_loss(30256) -> [{10,1860},{1,1116000}];
skill_id_loss(30266) -> [{10,1980},{1,1188000}];
skill_id_loss(30276) -> [{10,2100},{1,1260000}];
skill_id_loss(30286) -> [{10,2220},{1,1332000}];
skill_id_loss(30296) -> [{10,2340},{1,1404000}];
skill_id_loss(30306) -> [{10,2500},{1,1500000}];
skill_id_loss(30316) -> [{10,2660},{1,1596000}];
skill_id_loss(30326) -> [{10,2820},{1,1692000}];
skill_id_loss(30336) -> [{10,2980},{1,1788000}];
skill_id_loss(30346) -> [{10,3140},{1,1884000}];
skill_id_loss(30356) -> [{10,3300},{1,1980000}];
skill_id_loss(30366) -> [{10,3460},{1,2076000}];
skill_id_loss(30376) -> [{10,3620},{1,2172000}];
skill_id_loss(30386) -> [{10,3780},{1,2268000}];
skill_id_loss(30396) -> [{10,3940},{1,2364000}];
skill_id_loss(30406) -> [{10,4140},{1,2484000}];
skill_id_loss(40011) -> [{10,10},{1,6000}];
skill_id_loss(40021) -> [{10,30},{1,18000}];
skill_id_loss(40031) -> [{10,50},{1,30000}];
skill_id_loss(40041) -> [{10,70},{1,42000}];
skill_id_loss(40051) -> [{10,90},{1,54000}];
skill_id_loss(40061) -> [{10,110},{1,66000}];
skill_id_loss(40071) -> [{10,130},{1,78000}];
skill_id_loss(40081) -> [{10,150},{1,90000}];
skill_id_loss(40091) -> [{10,170},{1,102000}];
skill_id_loss(40101) -> [{10,210},{1,126000}];
skill_id_loss(40111) -> [{10,250},{1,150000}];
skill_id_loss(40121) -> [{10,290},{1,174000}];
skill_id_loss(40131) -> [{10,330},{1,198000}];
skill_id_loss(40141) -> [{10,370},{1,222000}];
skill_id_loss(40151) -> [{10,410},{1,246000}];
skill_id_loss(40161) -> [{10,450},{1,270000}];
skill_id_loss(40171) -> [{10,490},{1,294000}];
skill_id_loss(40181) -> [{10,530},{1,318000}];
skill_id_loss(40191) -> [{10,570},{1,342000}];
skill_id_loss(40201) -> [{10,630},{1,378000}];
skill_id_loss(40211) -> [{10,690},{1,414000}];
skill_id_loss(40221) -> [{10,750},{1,450000}];
skill_id_loss(40231) -> [{10,810},{1,486000}];
skill_id_loss(40241) -> [{10,870},{1,522000}];
skill_id_loss(40251) -> [{10,930},{1,558000}];
skill_id_loss(40261) -> [{10,990},{1,594000}];
skill_id_loss(40271) -> [{10,1050},{1,630000}];
skill_id_loss(40281) -> [{10,1110},{1,666000}];
skill_id_loss(40291) -> [{10,1170},{1,702000}];
skill_id_loss(40301) -> [{10,1250},{1,750000}];
skill_id_loss(40311) -> [{10,1330},{1,798000}];
skill_id_loss(40321) -> [{10,1410},{1,846000}];
skill_id_loss(40331) -> [{10,1490},{1,894000}];
skill_id_loss(40341) -> [{10,1570},{1,942000}];
skill_id_loss(40351) -> [{10,1650},{1,990000}];
skill_id_loss(40361) -> [{10,1730},{1,1038000}];
skill_id_loss(40371) -> [{10,1810},{1,1086000}];
skill_id_loss(40381) -> [{10,1890},{1,1134000}];
skill_id_loss(40391) -> [{10,1970},{1,1182000}];
skill_id_loss(40401) -> [{10,2070},{1,1242000}];
skill_id_loss(40012) -> [{10,12},{1,8400}];
skill_id_loss(40022) -> [{10,36},{1,25200}];
skill_id_loss(40032) -> [{10,60},{1,42000}];
skill_id_loss(40042) -> [{10,84},{1,58800}];
skill_id_loss(40052) -> [{10,108},{1,75600}];
skill_id_loss(40062) -> [{10,132},{1,92400}];
skill_id_loss(40072) -> [{10,156},{1,109200}];
skill_id_loss(40082) -> [{10,180},{1,126000}];
skill_id_loss(40092) -> [{10,204},{1,142800}];
skill_id_loss(40102) -> [{10,252},{1,176400}];
skill_id_loss(40112) -> [{10,300},{1,210000}];
skill_id_loss(40122) -> [{10,348},{1,243600}];
skill_id_loss(40132) -> [{10,396},{1,277200}];
skill_id_loss(40142) -> [{10,444},{1,310800}];
skill_id_loss(40152) -> [{10,492},{1,344400}];
skill_id_loss(40162) -> [{10,540},{1,378000}];
skill_id_loss(40172) -> [{10,588},{1,411600}];
skill_id_loss(40182) -> [{10,636},{1,445200}];
skill_id_loss(40192) -> [{10,684},{1,478800}];
skill_id_loss(40202) -> [{10,756},{1,529200}];
skill_id_loss(40212) -> [{10,828},{1,579600}];
skill_id_loss(40222) -> [{10,900},{1,630000}];
skill_id_loss(40232) -> [{10,972},{1,680400}];
skill_id_loss(40242) -> [{10,1044},{1,730800}];
skill_id_loss(40252) -> [{10,1116},{1,781200}];
skill_id_loss(40262) -> [{10,1188},{1,831600}];
skill_id_loss(40272) -> [{10,1260},{1,882000}];
skill_id_loss(40282) -> [{10,1332},{1,932400}];
skill_id_loss(40292) -> [{10,1404},{1,982800}];
skill_id_loss(40302) -> [{10,1500},{1,1050000}];
skill_id_loss(40312) -> [{10,1596},{1,1117200}];
skill_id_loss(40322) -> [{10,1692},{1,1184400}];
skill_id_loss(40332) -> [{10,1788},{1,1251600}];
skill_id_loss(40342) -> [{10,1884},{1,1318800}];
skill_id_loss(40352) -> [{10,1980},{1,1386000}];
skill_id_loss(40362) -> [{10,2076},{1,1453200}];
skill_id_loss(40372) -> [{10,2172},{1,1520400}];
skill_id_loss(40382) -> [{10,2268},{1,1587600}];
skill_id_loss(40392) -> [{10,2364},{1,1654800}];
skill_id_loss(40402) -> [{10,2484},{1,1738800}];
skill_id_loss(40013) -> [{10,14},{1,8400}];
skill_id_loss(40023) -> [{10,42},{1,25200}];
skill_id_loss(40033) -> [{10,70},{1,42000}];
skill_id_loss(40043) -> [{10,98},{1,58800}];
skill_id_loss(40053) -> [{10,126},{1,75600}];
skill_id_loss(40063) -> [{10,154},{1,92400}];
skill_id_loss(40073) -> [{10,182},{1,109200}];
skill_id_loss(40083) -> [{10,210},{1,126000}];
skill_id_loss(40093) -> [{10,238},{1,142800}];
skill_id_loss(40103) -> [{10,294},{1,176400}];
skill_id_loss(40113) -> [{10,350},{1,210000}];
skill_id_loss(40123) -> [{10,406},{1,243600}];
skill_id_loss(40133) -> [{10,462},{1,277200}];
skill_id_loss(40143) -> [{10,518},{1,310800}];
skill_id_loss(40153) -> [{10,574},{1,344400}];
skill_id_loss(40163) -> [{10,630},{1,378000}];
skill_id_loss(40173) -> [{10,686},{1,411600}];
skill_id_loss(40183) -> [{10,742},{1,445200}];
skill_id_loss(40193) -> [{10,798},{1,478800}];
skill_id_loss(40203) -> [{10,882},{1,529200}];
skill_id_loss(40213) -> [{10,966},{1,579600}];
skill_id_loss(40223) -> [{10,1050},{1,630000}];
skill_id_loss(40233) -> [{10,1134},{1,680400}];
skill_id_loss(40243) -> [{10,1218},{1,730800}];
skill_id_loss(40253) -> [{10,1302},{1,781200}];
skill_id_loss(40263) -> [{10,1386},{1,831600}];
skill_id_loss(40273) -> [{10,1470},{1,882000}];
skill_id_loss(40283) -> [{10,1554},{1,932400}];
skill_id_loss(40293) -> [{10,1638},{1,982800}];
skill_id_loss(40303) -> [{10,1750},{1,1050000}];
skill_id_loss(40313) -> [{10,1862},{1,1117200}];
skill_id_loss(40323) -> [{10,1974},{1,1184400}];
skill_id_loss(40333) -> [{10,2086},{1,1251600}];
skill_id_loss(40343) -> [{10,2198},{1,1318800}];
skill_id_loss(40353) -> [{10,2310},{1,1386000}];
skill_id_loss(40363) -> [{10,2422},{1,1453200}];
skill_id_loss(40373) -> [{10,2534},{1,1520400}];
skill_id_loss(40383) -> [{10,2646},{1,1587600}];
skill_id_loss(40393) -> [{10,2758},{1,1654800}];
skill_id_loss(40403) -> [{10,2898},{1,1738800}];
skill_id_loss(40014) -> [{10,16},{1,9600}];
skill_id_loss(40024) -> [{10,48},{1,28800}];
skill_id_loss(40034) -> [{10,80},{1,48000}];
skill_id_loss(40044) -> [{10,112},{1,67200}];
skill_id_loss(40054) -> [{10,144},{1,86400}];
skill_id_loss(40064) -> [{10,176},{1,105600}];
skill_id_loss(40074) -> [{10,208},{1,124800}];
skill_id_loss(40084) -> [{10,240},{1,144000}];
skill_id_loss(40094) -> [{10,272},{1,163200}];
skill_id_loss(40104) -> [{10,336},{1,201600}];
skill_id_loss(40114) -> [{10,400},{1,240000}];
skill_id_loss(40124) -> [{10,464},{1,278400}];
skill_id_loss(40134) -> [{10,528},{1,316800}];
skill_id_loss(40144) -> [{10,592},{1,355200}];
skill_id_loss(40154) -> [{10,656},{1,393600}];
skill_id_loss(40164) -> [{10,720},{1,432000}];
skill_id_loss(40174) -> [{10,784},{1,470400}];
skill_id_loss(40184) -> [{10,848},{1,508800}];
skill_id_loss(40194) -> [{10,912},{1,547200}];
skill_id_loss(40204) -> [{10,1008},{1,604800}];
skill_id_loss(40214) -> [{10,1104},{1,662400}];
skill_id_loss(40224) -> [{10,1200},{1,720000}];
skill_id_loss(40234) -> [{10,1296},{1,777600}];
skill_id_loss(40244) -> [{10,1392},{1,835200}];
skill_id_loss(40254) -> [{10,1488},{1,892800}];
skill_id_loss(40264) -> [{10,1584},{1,950400}];
skill_id_loss(40274) -> [{10,1680},{1,1008000}];
skill_id_loss(40284) -> [{10,1776},{1,1065600}];
skill_id_loss(40294) -> [{10,1872},{1,1123200}];
skill_id_loss(40304) -> [{10,2000},{1,1200000}];
skill_id_loss(40314) -> [{10,2128},{1,1276800}];
skill_id_loss(40324) -> [{10,2256},{1,1353600}];
skill_id_loss(40334) -> [{10,2384},{1,1430400}];
skill_id_loss(40344) -> [{10,2512},{1,1507200}];
skill_id_loss(40354) -> [{10,2640},{1,1584000}];
skill_id_loss(40364) -> [{10,2768},{1,1660800}];
skill_id_loss(40374) -> [{10,2896},{1,1737600}];
skill_id_loss(40384) -> [{10,3024},{1,1814400}];
skill_id_loss(40394) -> [{10,3152},{1,1891200}];
skill_id_loss(40404) -> [{10,3312},{1,1987200}];
skill_id_loss(40015) -> [{10,18},{1,10800}];
skill_id_loss(40025) -> [{10,54},{1,32400}];
skill_id_loss(40035) -> [{10,90},{1,54000}];
skill_id_loss(40045) -> [{10,126},{1,75600}];
skill_id_loss(40055) -> [{10,162},{1,97200}];
skill_id_loss(40065) -> [{10,198},{1,118800}];
skill_id_loss(40075) -> [{10,234},{1,140400}];
skill_id_loss(40085) -> [{10,270},{1,162000}];
skill_id_loss(40095) -> [{10,306},{1,183600}];
skill_id_loss(40105) -> [{10,378},{1,226800}];
skill_id_loss(40115) -> [{10,450},{1,270000}];
skill_id_loss(40125) -> [{10,522},{1,313200}];
skill_id_loss(40135) -> [{10,594},{1,356400}];
skill_id_loss(40145) -> [{10,666},{1,399600}];
skill_id_loss(40155) -> [{10,738},{1,442800}];
skill_id_loss(40165) -> [{10,810},{1,486000}];
skill_id_loss(40175) -> [{10,882},{1,529200}];
skill_id_loss(40185) -> [{10,954},{1,572400}];
skill_id_loss(40195) -> [{10,1026},{1,615600}];
skill_id_loss(40205) -> [{10,1134},{1,680400}];
skill_id_loss(40215) -> [{10,1242},{1,745200}];
skill_id_loss(40225) -> [{10,1350},{1,810000}];
skill_id_loss(40235) -> [{10,1458},{1,874800}];
skill_id_loss(40245) -> [{10,1566},{1,939600}];
skill_id_loss(40255) -> [{10,1674},{1,1004400}];
skill_id_loss(40265) -> [{10,1782},{1,1069200}];
skill_id_loss(40275) -> [{10,1890},{1,1134000}];
skill_id_loss(40285) -> [{10,1998},{1,1198800}];
skill_id_loss(40295) -> [{10,2106},{1,1263600}];
skill_id_loss(40305) -> [{10,2250},{1,1350000}];
skill_id_loss(40315) -> [{10,2394},{1,1436400}];
skill_id_loss(40325) -> [{10,2538},{1,1522800}];
skill_id_loss(40335) -> [{10,2682},{1,1609200}];
skill_id_loss(40345) -> [{10,2826},{1,1695600}];
skill_id_loss(40355) -> [{10,2970},{1,1782000}];
skill_id_loss(40365) -> [{10,3114},{1,1868400}];
skill_id_loss(40375) -> [{10,3258},{1,1954800}];
skill_id_loss(40385) -> [{10,3402},{1,2041200}];
skill_id_loss(40395) -> [{10,3546},{1,2127600}];
skill_id_loss(40405) -> [{10,3726},{1,2235600}];
skill_id_loss(40016) -> [{10,20},{1,12000}];
skill_id_loss(40026) -> [{10,60},{1,36000}];
skill_id_loss(40036) -> [{10,100},{1,60000}];
skill_id_loss(40046) -> [{10,140},{1,84000}];
skill_id_loss(40056) -> [{10,180},{1,108000}];
skill_id_loss(40066) -> [{10,220},{1,132000}];
skill_id_loss(40076) -> [{10,260},{1,156000}];
skill_id_loss(40086) -> [{10,300},{1,180000}];
skill_id_loss(40096) -> [{10,340},{1,204000}];
skill_id_loss(40106) -> [{10,420},{1,252000}];
skill_id_loss(40116) -> [{10,500},{1,300000}];
skill_id_loss(40126) -> [{10,580},{1,348000}];
skill_id_loss(40136) -> [{10,660},{1,396000}];
skill_id_loss(40146) -> [{10,740},{1,444000}];
skill_id_loss(40156) -> [{10,820},{1,492000}];
skill_id_loss(40166) -> [{10,900},{1,540000}];
skill_id_loss(40176) -> [{10,980},{1,588000}];
skill_id_loss(40186) -> [{10,1060},{1,636000}];
skill_id_loss(40196) -> [{10,1140},{1,684000}];
skill_id_loss(40206) -> [{10,1260},{1,756000}];
skill_id_loss(40216) -> [{10,1380},{1,828000}];
skill_id_loss(40226) -> [{10,1500},{1,900000}];
skill_id_loss(40236) -> [{10,1620},{1,972000}];
skill_id_loss(40246) -> [{10,1740},{1,1044000}];
skill_id_loss(40256) -> [{10,1860},{1,1116000}];
skill_id_loss(40266) -> [{10,1980},{1,1188000}];
skill_id_loss(40276) -> [{10,2100},{1,1260000}];
skill_id_loss(40286) -> [{10,2220},{1,1332000}];
skill_id_loss(40296) -> [{10,2340},{1,1404000}];
skill_id_loss(40306) -> [{10,2500},{1,1500000}];
skill_id_loss(40316) -> [{10,2660},{1,1596000}];
skill_id_loss(40326) -> [{10,2820},{1,1692000}];
skill_id_loss(40336) -> [{10,2980},{1,1788000}];
skill_id_loss(40346) -> [{10,3140},{1,1884000}];
skill_id_loss(40356) -> [{10,3300},{1,1980000}];
skill_id_loss(40366) -> [{10,3460},{1,2076000}];
skill_id_loss(40376) -> [{10,3620},{1,2172000}];
skill_id_loss(40386) -> [{10,3780},{1,2268000}];
skill_id_loss(40396) -> [{10,3940},{1,2364000}];
skill_id_loss(40406) -> [{10,4140},{1,2484000}];
skill_id_loss(_Info)-> ?ERR("skill_id_loss_data_not_exist===>~w", [_Info]), undefined.

get_break_attr_list()->[{40004, 5}, {40003, 5}, {40002, 5}, {40001, 5}, {30004, 4}, {30003, 4}, {30002, 4}, {30001, 4}, {20004, 2}, {20003, 2}, {20002, 2}, {20001, 2}, {10004, 3}, {10003, 3}, {10002, 3}, {10001, 3}].

get_break_attr_limit_lev({10001, 0}) -> 0;
get_break_attr_limit_lev({10001, 1}) -> 0;
get_break_attr_limit_lev({10001, 2}) -> 0;
get_break_attr_limit_lev({10001, 3}) -> 0;
get_break_attr_limit_lev({10001, 4}) -> 0;
get_break_attr_limit_lev({10001, 5}) -> 0;
get_break_attr_limit_lev({10001, 6}) -> 0;
get_break_attr_limit_lev({10001, 7}) -> 0;
get_break_attr_limit_lev({10001, 8}) -> 0;
get_break_attr_limit_lev({10001, 9}) -> 0;
get_break_attr_limit_lev({10001, 10}) -> 1;
get_break_attr_limit_lev({10001, 11}) -> 2;
get_break_attr_limit_lev({10001, 12}) -> 3;
get_break_attr_limit_lev({10001, 13}) -> 4;
get_break_attr_limit_lev({10001, 14}) -> 5;
get_break_attr_limit_lev({10001, 15}) -> 6;
get_break_attr_limit_lev({10001, 16}) -> 7;
get_break_attr_limit_lev({10001, 17}) -> 8;
get_break_attr_limit_lev({10001, 18}) -> 9;
get_break_attr_limit_lev({10001, 19}) -> 10;
get_break_attr_limit_lev({10001, 20}) -> 11;
get_break_attr_limit_lev({10001, 21}) -> 12;
get_break_attr_limit_lev({10001, 22}) -> 13;
get_break_attr_limit_lev({10001, 23}) -> 14;
get_break_attr_limit_lev({10001, 24}) -> 15;
get_break_attr_limit_lev({10001, 25}) -> 16;
get_break_attr_limit_lev({10001, 26}) -> 17;
get_break_attr_limit_lev({10001, 27}) -> 18;
get_break_attr_limit_lev({10001, 28}) -> 19;
get_break_attr_limit_lev({10001, 29}) -> 20;
get_break_attr_limit_lev({10001, 30}) -> 21;
get_break_attr_limit_lev({10001, 31}) -> 22;
get_break_attr_limit_lev({10001, 32}) -> 23;
get_break_attr_limit_lev({10001, 33}) -> 24;
get_break_attr_limit_lev({10001, 34}) -> 25;
get_break_attr_limit_lev({10001, 35}) -> 26;
get_break_attr_limit_lev({10001, 36}) -> 27;
get_break_attr_limit_lev({10001, 37}) -> 28;
get_break_attr_limit_lev({10001, 38}) -> 29;
get_break_attr_limit_lev({10001, 39}) -> 30;
get_break_attr_limit_lev({10002, 0}) -> 0;
get_break_attr_limit_lev({10002, 1}) -> 0;
get_break_attr_limit_lev({10002, 2}) -> 0;
get_break_attr_limit_lev({10002, 3}) -> 0;
get_break_attr_limit_lev({10002, 4}) -> 0;
get_break_attr_limit_lev({10002, 5}) -> 0;
get_break_attr_limit_lev({10002, 6}) -> 0;
get_break_attr_limit_lev({10002, 7}) -> 0;
get_break_attr_limit_lev({10002, 8}) -> 0;
get_break_attr_limit_lev({10002, 9}) -> 0;
get_break_attr_limit_lev({10002, 10}) -> 1;
get_break_attr_limit_lev({10002, 11}) -> 2;
get_break_attr_limit_lev({10002, 12}) -> 3;
get_break_attr_limit_lev({10002, 13}) -> 4;
get_break_attr_limit_lev({10002, 14}) -> 5;
get_break_attr_limit_lev({10002, 15}) -> 6;
get_break_attr_limit_lev({10002, 16}) -> 7;
get_break_attr_limit_lev({10002, 17}) -> 8;
get_break_attr_limit_lev({10002, 18}) -> 9;
get_break_attr_limit_lev({10002, 19}) -> 10;
get_break_attr_limit_lev({10002, 20}) -> 11;
get_break_attr_limit_lev({10002, 21}) -> 12;
get_break_attr_limit_lev({10002, 22}) -> 13;
get_break_attr_limit_lev({10002, 23}) -> 14;
get_break_attr_limit_lev({10002, 24}) -> 15;
get_break_attr_limit_lev({10002, 25}) -> 16;
get_break_attr_limit_lev({10002, 26}) -> 17;
get_break_attr_limit_lev({10002, 27}) -> 18;
get_break_attr_limit_lev({10002, 28}) -> 19;
get_break_attr_limit_lev({10002, 29}) -> 20;
get_break_attr_limit_lev({10002, 30}) -> 21;
get_break_attr_limit_lev({10002, 31}) -> 22;
get_break_attr_limit_lev({10002, 32}) -> 23;
get_break_attr_limit_lev({10002, 33}) -> 24;
get_break_attr_limit_lev({10002, 34}) -> 25;
get_break_attr_limit_lev({10002, 35}) -> 26;
get_break_attr_limit_lev({10002, 36}) -> 27;
get_break_attr_limit_lev({10002, 37}) -> 28;
get_break_attr_limit_lev({10002, 38}) -> 29;
get_break_attr_limit_lev({10002, 39}) -> 30;
get_break_attr_limit_lev({10003, 0}) -> 0;
get_break_attr_limit_lev({10003, 1}) -> 0;
get_break_attr_limit_lev({10003, 2}) -> 0;
get_break_attr_limit_lev({10003, 3}) -> 0;
get_break_attr_limit_lev({10003, 4}) -> 0;
get_break_attr_limit_lev({10003, 5}) -> 0;
get_break_attr_limit_lev({10003, 6}) -> 0;
get_break_attr_limit_lev({10003, 7}) -> 0;
get_break_attr_limit_lev({10003, 8}) -> 0;
get_break_attr_limit_lev({10003, 9}) -> 0;
get_break_attr_limit_lev({10003, 10}) -> 1;
get_break_attr_limit_lev({10003, 11}) -> 2;
get_break_attr_limit_lev({10003, 12}) -> 3;
get_break_attr_limit_lev({10003, 13}) -> 4;
get_break_attr_limit_lev({10003, 14}) -> 5;
get_break_attr_limit_lev({10003, 15}) -> 6;
get_break_attr_limit_lev({10003, 16}) -> 7;
get_break_attr_limit_lev({10003, 17}) -> 8;
get_break_attr_limit_lev({10003, 18}) -> 9;
get_break_attr_limit_lev({10003, 19}) -> 10;
get_break_attr_limit_lev({10003, 20}) -> 11;
get_break_attr_limit_lev({10003, 21}) -> 12;
get_break_attr_limit_lev({10003, 22}) -> 13;
get_break_attr_limit_lev({10003, 23}) -> 14;
get_break_attr_limit_lev({10003, 24}) -> 15;
get_break_attr_limit_lev({10003, 25}) -> 16;
get_break_attr_limit_lev({10003, 26}) -> 17;
get_break_attr_limit_lev({10003, 27}) -> 18;
get_break_attr_limit_lev({10003, 28}) -> 19;
get_break_attr_limit_lev({10003, 29}) -> 20;
get_break_attr_limit_lev({10003, 30}) -> 21;
get_break_attr_limit_lev({10003, 31}) -> 22;
get_break_attr_limit_lev({10003, 32}) -> 23;
get_break_attr_limit_lev({10003, 33}) -> 24;
get_break_attr_limit_lev({10003, 34}) -> 25;
get_break_attr_limit_lev({10003, 35}) -> 26;
get_break_attr_limit_lev({10003, 36}) -> 27;
get_break_attr_limit_lev({10003, 37}) -> 28;
get_break_attr_limit_lev({10003, 38}) -> 29;
get_break_attr_limit_lev({10003, 39}) -> 30;
get_break_attr_limit_lev({10004, 0}) -> 0;
get_break_attr_limit_lev({10004, 1}) -> 0;
get_break_attr_limit_lev({10004, 2}) -> 0;
get_break_attr_limit_lev({10004, 3}) -> 0;
get_break_attr_limit_lev({10004, 4}) -> 0;
get_break_attr_limit_lev({10004, 5}) -> 0;
get_break_attr_limit_lev({10004, 6}) -> 0;
get_break_attr_limit_lev({10004, 7}) -> 0;
get_break_attr_limit_lev({10004, 8}) -> 0;
get_break_attr_limit_lev({10004, 9}) -> 0;
get_break_attr_limit_lev({10004, 10}) -> 1;
get_break_attr_limit_lev({10004, 11}) -> 2;
get_break_attr_limit_lev({10004, 12}) -> 3;
get_break_attr_limit_lev({10004, 13}) -> 4;
get_break_attr_limit_lev({10004, 14}) -> 5;
get_break_attr_limit_lev({10004, 15}) -> 6;
get_break_attr_limit_lev({10004, 16}) -> 7;
get_break_attr_limit_lev({10004, 17}) -> 8;
get_break_attr_limit_lev({10004, 18}) -> 9;
get_break_attr_limit_lev({10004, 19}) -> 10;
get_break_attr_limit_lev({10004, 20}) -> 11;
get_break_attr_limit_lev({10004, 21}) -> 12;
get_break_attr_limit_lev({10004, 22}) -> 13;
get_break_attr_limit_lev({10004, 23}) -> 14;
get_break_attr_limit_lev({10004, 24}) -> 15;
get_break_attr_limit_lev({10004, 25}) -> 16;
get_break_attr_limit_lev({10004, 26}) -> 17;
get_break_attr_limit_lev({10004, 27}) -> 18;
get_break_attr_limit_lev({10004, 28}) -> 19;
get_break_attr_limit_lev({10004, 29}) -> 20;
get_break_attr_limit_lev({10004, 30}) -> 21;
get_break_attr_limit_lev({10004, 31}) -> 22;
get_break_attr_limit_lev({10004, 32}) -> 23;
get_break_attr_limit_lev({10004, 33}) -> 24;
get_break_attr_limit_lev({10004, 34}) -> 25;
get_break_attr_limit_lev({10004, 35}) -> 26;
get_break_attr_limit_lev({10004, 36}) -> 27;
get_break_attr_limit_lev({10004, 37}) -> 28;
get_break_attr_limit_lev({10004, 38}) -> 29;
get_break_attr_limit_lev({10004, 39}) -> 30;
get_break_attr_limit_lev({20001, 0}) -> 0;
get_break_attr_limit_lev({20001, 1}) -> 0;
get_break_attr_limit_lev({20001, 2}) -> 0;
get_break_attr_limit_lev({20001, 3}) -> 0;
get_break_attr_limit_lev({20001, 4}) -> 0;
get_break_attr_limit_lev({20001, 5}) -> 0;
get_break_attr_limit_lev({20001, 6}) -> 0;
get_break_attr_limit_lev({20001, 7}) -> 0;
get_break_attr_limit_lev({20001, 8}) -> 0;
get_break_attr_limit_lev({20001, 9}) -> 0;
get_break_attr_limit_lev({20001, 10}) -> 1;
get_break_attr_limit_lev({20001, 11}) -> 2;
get_break_attr_limit_lev({20001, 12}) -> 3;
get_break_attr_limit_lev({20001, 13}) -> 4;
get_break_attr_limit_lev({20001, 14}) -> 5;
get_break_attr_limit_lev({20001, 15}) -> 6;
get_break_attr_limit_lev({20001, 16}) -> 7;
get_break_attr_limit_lev({20001, 17}) -> 8;
get_break_attr_limit_lev({20001, 18}) -> 9;
get_break_attr_limit_lev({20001, 19}) -> 10;
get_break_attr_limit_lev({20001, 20}) -> 11;
get_break_attr_limit_lev({20001, 21}) -> 12;
get_break_attr_limit_lev({20001, 22}) -> 13;
get_break_attr_limit_lev({20001, 23}) -> 14;
get_break_attr_limit_lev({20001, 24}) -> 15;
get_break_attr_limit_lev({20001, 25}) -> 16;
get_break_attr_limit_lev({20001, 26}) -> 17;
get_break_attr_limit_lev({20001, 27}) -> 18;
get_break_attr_limit_lev({20001, 28}) -> 19;
get_break_attr_limit_lev({20001, 29}) -> 20;
get_break_attr_limit_lev({20001, 30}) -> 21;
get_break_attr_limit_lev({20001, 31}) -> 22;
get_break_attr_limit_lev({20001, 32}) -> 23;
get_break_attr_limit_lev({20001, 33}) -> 24;
get_break_attr_limit_lev({20001, 34}) -> 25;
get_break_attr_limit_lev({20001, 35}) -> 26;
get_break_attr_limit_lev({20001, 36}) -> 27;
get_break_attr_limit_lev({20001, 37}) -> 28;
get_break_attr_limit_lev({20001, 38}) -> 29;
get_break_attr_limit_lev({20001, 39}) -> 30;
get_break_attr_limit_lev({20002, 0}) -> 0;
get_break_attr_limit_lev({20002, 1}) -> 0;
get_break_attr_limit_lev({20002, 2}) -> 0;
get_break_attr_limit_lev({20002, 3}) -> 0;
get_break_attr_limit_lev({20002, 4}) -> 0;
get_break_attr_limit_lev({20002, 5}) -> 0;
get_break_attr_limit_lev({20002, 6}) -> 0;
get_break_attr_limit_lev({20002, 7}) -> 0;
get_break_attr_limit_lev({20002, 8}) -> 0;
get_break_attr_limit_lev({20002, 9}) -> 0;
get_break_attr_limit_lev({20002, 10}) -> 1;
get_break_attr_limit_lev({20002, 11}) -> 2;
get_break_attr_limit_lev({20002, 12}) -> 3;
get_break_attr_limit_lev({20002, 13}) -> 4;
get_break_attr_limit_lev({20002, 14}) -> 5;
get_break_attr_limit_lev({20002, 15}) -> 6;
get_break_attr_limit_lev({20002, 16}) -> 7;
get_break_attr_limit_lev({20002, 17}) -> 8;
get_break_attr_limit_lev({20002, 18}) -> 9;
get_break_attr_limit_lev({20002, 19}) -> 10;
get_break_attr_limit_lev({20002, 20}) -> 11;
get_break_attr_limit_lev({20002, 21}) -> 12;
get_break_attr_limit_lev({20002, 22}) -> 13;
get_break_attr_limit_lev({20002, 23}) -> 14;
get_break_attr_limit_lev({20002, 24}) -> 15;
get_break_attr_limit_lev({20002, 25}) -> 16;
get_break_attr_limit_lev({20002, 26}) -> 17;
get_break_attr_limit_lev({20002, 27}) -> 18;
get_break_attr_limit_lev({20002, 28}) -> 19;
get_break_attr_limit_lev({20002, 29}) -> 20;
get_break_attr_limit_lev({20002, 30}) -> 21;
get_break_attr_limit_lev({20002, 31}) -> 22;
get_break_attr_limit_lev({20002, 32}) -> 23;
get_break_attr_limit_lev({20002, 33}) -> 24;
get_break_attr_limit_lev({20002, 34}) -> 25;
get_break_attr_limit_lev({20002, 35}) -> 26;
get_break_attr_limit_lev({20002, 36}) -> 27;
get_break_attr_limit_lev({20002, 37}) -> 28;
get_break_attr_limit_lev({20002, 38}) -> 29;
get_break_attr_limit_lev({20002, 39}) -> 30;
get_break_attr_limit_lev({20003, 0}) -> 0;
get_break_attr_limit_lev({20003, 1}) -> 0;
get_break_attr_limit_lev({20003, 2}) -> 0;
get_break_attr_limit_lev({20003, 3}) -> 0;
get_break_attr_limit_lev({20003, 4}) -> 0;
get_break_attr_limit_lev({20003, 5}) -> 0;
get_break_attr_limit_lev({20003, 6}) -> 0;
get_break_attr_limit_lev({20003, 7}) -> 0;
get_break_attr_limit_lev({20003, 8}) -> 0;
get_break_attr_limit_lev({20003, 9}) -> 0;
get_break_attr_limit_lev({20003, 10}) -> 1;
get_break_attr_limit_lev({20003, 11}) -> 2;
get_break_attr_limit_lev({20003, 12}) -> 3;
get_break_attr_limit_lev({20003, 13}) -> 4;
get_break_attr_limit_lev({20003, 14}) -> 5;
get_break_attr_limit_lev({20003, 15}) -> 6;
get_break_attr_limit_lev({20003, 16}) -> 7;
get_break_attr_limit_lev({20003, 17}) -> 8;
get_break_attr_limit_lev({20003, 18}) -> 9;
get_break_attr_limit_lev({20003, 19}) -> 10;
get_break_attr_limit_lev({20003, 20}) -> 11;
get_break_attr_limit_lev({20003, 21}) -> 12;
get_break_attr_limit_lev({20003, 22}) -> 13;
get_break_attr_limit_lev({20003, 23}) -> 14;
get_break_attr_limit_lev({20003, 24}) -> 15;
get_break_attr_limit_lev({20003, 25}) -> 16;
get_break_attr_limit_lev({20003, 26}) -> 17;
get_break_attr_limit_lev({20003, 27}) -> 18;
get_break_attr_limit_lev({20003, 28}) -> 19;
get_break_attr_limit_lev({20003, 29}) -> 20;
get_break_attr_limit_lev({20003, 30}) -> 21;
get_break_attr_limit_lev({20003, 31}) -> 22;
get_break_attr_limit_lev({20003, 32}) -> 23;
get_break_attr_limit_lev({20003, 33}) -> 24;
get_break_attr_limit_lev({20003, 34}) -> 25;
get_break_attr_limit_lev({20003, 35}) -> 26;
get_break_attr_limit_lev({20003, 36}) -> 27;
get_break_attr_limit_lev({20003, 37}) -> 28;
get_break_attr_limit_lev({20003, 38}) -> 29;
get_break_attr_limit_lev({20003, 39}) -> 30;
get_break_attr_limit_lev({20004, 0}) -> 0;
get_break_attr_limit_lev({20004, 1}) -> 0;
get_break_attr_limit_lev({20004, 2}) -> 0;
get_break_attr_limit_lev({20004, 3}) -> 0;
get_break_attr_limit_lev({20004, 4}) -> 0;
get_break_attr_limit_lev({20004, 5}) -> 0;
get_break_attr_limit_lev({20004, 6}) -> 0;
get_break_attr_limit_lev({20004, 7}) -> 0;
get_break_attr_limit_lev({20004, 8}) -> 0;
get_break_attr_limit_lev({20004, 9}) -> 0;
get_break_attr_limit_lev({20004, 10}) -> 1;
get_break_attr_limit_lev({20004, 11}) -> 2;
get_break_attr_limit_lev({20004, 12}) -> 3;
get_break_attr_limit_lev({20004, 13}) -> 4;
get_break_attr_limit_lev({20004, 14}) -> 5;
get_break_attr_limit_lev({20004, 15}) -> 6;
get_break_attr_limit_lev({20004, 16}) -> 7;
get_break_attr_limit_lev({20004, 17}) -> 8;
get_break_attr_limit_lev({20004, 18}) -> 9;
get_break_attr_limit_lev({20004, 19}) -> 10;
get_break_attr_limit_lev({20004, 20}) -> 11;
get_break_attr_limit_lev({20004, 21}) -> 12;
get_break_attr_limit_lev({20004, 22}) -> 13;
get_break_attr_limit_lev({20004, 23}) -> 14;
get_break_attr_limit_lev({20004, 24}) -> 15;
get_break_attr_limit_lev({20004, 25}) -> 16;
get_break_attr_limit_lev({20004, 26}) -> 17;
get_break_attr_limit_lev({20004, 27}) -> 18;
get_break_attr_limit_lev({20004, 28}) -> 19;
get_break_attr_limit_lev({20004, 29}) -> 20;
get_break_attr_limit_lev({20004, 30}) -> 21;
get_break_attr_limit_lev({20004, 31}) -> 22;
get_break_attr_limit_lev({20004, 32}) -> 23;
get_break_attr_limit_lev({20004, 33}) -> 24;
get_break_attr_limit_lev({20004, 34}) -> 25;
get_break_attr_limit_lev({20004, 35}) -> 26;
get_break_attr_limit_lev({20004, 36}) -> 27;
get_break_attr_limit_lev({20004, 37}) -> 28;
get_break_attr_limit_lev({20004, 38}) -> 29;
get_break_attr_limit_lev({20004, 39}) -> 30;
get_break_attr_limit_lev({30001, 0}) -> 0;
get_break_attr_limit_lev({30001, 1}) -> 0;
get_break_attr_limit_lev({30001, 2}) -> 0;
get_break_attr_limit_lev({30001, 3}) -> 0;
get_break_attr_limit_lev({30001, 4}) -> 0;
get_break_attr_limit_lev({30001, 5}) -> 0;
get_break_attr_limit_lev({30001, 6}) -> 0;
get_break_attr_limit_lev({30001, 7}) -> 0;
get_break_attr_limit_lev({30001, 8}) -> 0;
get_break_attr_limit_lev({30001, 9}) -> 0;
get_break_attr_limit_lev({30001, 10}) -> 1;
get_break_attr_limit_lev({30001, 11}) -> 2;
get_break_attr_limit_lev({30001, 12}) -> 3;
get_break_attr_limit_lev({30001, 13}) -> 4;
get_break_attr_limit_lev({30001, 14}) -> 5;
get_break_attr_limit_lev({30001, 15}) -> 6;
get_break_attr_limit_lev({30001, 16}) -> 7;
get_break_attr_limit_lev({30001, 17}) -> 8;
get_break_attr_limit_lev({30001, 18}) -> 9;
get_break_attr_limit_lev({30001, 19}) -> 10;
get_break_attr_limit_lev({30001, 20}) -> 11;
get_break_attr_limit_lev({30001, 21}) -> 12;
get_break_attr_limit_lev({30001, 22}) -> 13;
get_break_attr_limit_lev({30001, 23}) -> 14;
get_break_attr_limit_lev({30001, 24}) -> 15;
get_break_attr_limit_lev({30001, 25}) -> 16;
get_break_attr_limit_lev({30001, 26}) -> 17;
get_break_attr_limit_lev({30001, 27}) -> 18;
get_break_attr_limit_lev({30001, 28}) -> 19;
get_break_attr_limit_lev({30001, 29}) -> 20;
get_break_attr_limit_lev({30001, 30}) -> 21;
get_break_attr_limit_lev({30001, 31}) -> 22;
get_break_attr_limit_lev({30001, 32}) -> 23;
get_break_attr_limit_lev({30001, 33}) -> 24;
get_break_attr_limit_lev({30001, 34}) -> 25;
get_break_attr_limit_lev({30001, 35}) -> 26;
get_break_attr_limit_lev({30001, 36}) -> 27;
get_break_attr_limit_lev({30001, 37}) -> 28;
get_break_attr_limit_lev({30001, 38}) -> 29;
get_break_attr_limit_lev({30001, 39}) -> 30;
get_break_attr_limit_lev({30002, 0}) -> 0;
get_break_attr_limit_lev({30002, 1}) -> 0;
get_break_attr_limit_lev({30002, 2}) -> 0;
get_break_attr_limit_lev({30002, 3}) -> 0;
get_break_attr_limit_lev({30002, 4}) -> 0;
get_break_attr_limit_lev({30002, 5}) -> 0;
get_break_attr_limit_lev({30002, 6}) -> 0;
get_break_attr_limit_lev({30002, 7}) -> 0;
get_break_attr_limit_lev({30002, 8}) -> 0;
get_break_attr_limit_lev({30002, 9}) -> 0;
get_break_attr_limit_lev({30002, 10}) -> 1;
get_break_attr_limit_lev({30002, 11}) -> 2;
get_break_attr_limit_lev({30002, 12}) -> 3;
get_break_attr_limit_lev({30002, 13}) -> 4;
get_break_attr_limit_lev({30002, 14}) -> 5;
get_break_attr_limit_lev({30002, 15}) -> 6;
get_break_attr_limit_lev({30002, 16}) -> 7;
get_break_attr_limit_lev({30002, 17}) -> 8;
get_break_attr_limit_lev({30002, 18}) -> 9;
get_break_attr_limit_lev({30002, 19}) -> 10;
get_break_attr_limit_lev({30002, 20}) -> 11;
get_break_attr_limit_lev({30002, 21}) -> 12;
get_break_attr_limit_lev({30002, 22}) -> 13;
get_break_attr_limit_lev({30002, 23}) -> 14;
get_break_attr_limit_lev({30002, 24}) -> 15;
get_break_attr_limit_lev({30002, 25}) -> 16;
get_break_attr_limit_lev({30002, 26}) -> 17;
get_break_attr_limit_lev({30002, 27}) -> 18;
get_break_attr_limit_lev({30002, 28}) -> 19;
get_break_attr_limit_lev({30002, 29}) -> 20;
get_break_attr_limit_lev({30002, 30}) -> 21;
get_break_attr_limit_lev({30002, 31}) -> 22;
get_break_attr_limit_lev({30002, 32}) -> 23;
get_break_attr_limit_lev({30002, 33}) -> 24;
get_break_attr_limit_lev({30002, 34}) -> 25;
get_break_attr_limit_lev({30002, 35}) -> 26;
get_break_attr_limit_lev({30002, 36}) -> 27;
get_break_attr_limit_lev({30002, 37}) -> 28;
get_break_attr_limit_lev({30002, 38}) -> 29;
get_break_attr_limit_lev({30002, 39}) -> 30;
get_break_attr_limit_lev({30003, 0}) -> 0;
get_break_attr_limit_lev({30003, 1}) -> 0;
get_break_attr_limit_lev({30003, 2}) -> 0;
get_break_attr_limit_lev({30003, 3}) -> 0;
get_break_attr_limit_lev({30003, 4}) -> 0;
get_break_attr_limit_lev({30003, 5}) -> 0;
get_break_attr_limit_lev({30003, 6}) -> 0;
get_break_attr_limit_lev({30003, 7}) -> 0;
get_break_attr_limit_lev({30003, 8}) -> 0;
get_break_attr_limit_lev({30003, 9}) -> 0;
get_break_attr_limit_lev({30003, 10}) -> 1;
get_break_attr_limit_lev({30003, 11}) -> 2;
get_break_attr_limit_lev({30003, 12}) -> 3;
get_break_attr_limit_lev({30003, 13}) -> 4;
get_break_attr_limit_lev({30003, 14}) -> 5;
get_break_attr_limit_lev({30003, 15}) -> 6;
get_break_attr_limit_lev({30003, 16}) -> 7;
get_break_attr_limit_lev({30003, 17}) -> 8;
get_break_attr_limit_lev({30003, 18}) -> 9;
get_break_attr_limit_lev({30003, 19}) -> 10;
get_break_attr_limit_lev({30003, 20}) -> 11;
get_break_attr_limit_lev({30003, 21}) -> 12;
get_break_attr_limit_lev({30003, 22}) -> 13;
get_break_attr_limit_lev({30003, 23}) -> 14;
get_break_attr_limit_lev({30003, 24}) -> 15;
get_break_attr_limit_lev({30003, 25}) -> 16;
get_break_attr_limit_lev({30003, 26}) -> 17;
get_break_attr_limit_lev({30003, 27}) -> 18;
get_break_attr_limit_lev({30003, 28}) -> 19;
get_break_attr_limit_lev({30003, 29}) -> 20;
get_break_attr_limit_lev({30003, 30}) -> 21;
get_break_attr_limit_lev({30003, 31}) -> 22;
get_break_attr_limit_lev({30003, 32}) -> 23;
get_break_attr_limit_lev({30003, 33}) -> 24;
get_break_attr_limit_lev({30003, 34}) -> 25;
get_break_attr_limit_lev({30003, 35}) -> 26;
get_break_attr_limit_lev({30003, 36}) -> 27;
get_break_attr_limit_lev({30003, 37}) -> 28;
get_break_attr_limit_lev({30003, 38}) -> 29;
get_break_attr_limit_lev({30003, 39}) -> 30;
get_break_attr_limit_lev({30004, 0}) -> 0;
get_break_attr_limit_lev({30004, 1}) -> 0;
get_break_attr_limit_lev({30004, 2}) -> 0;
get_break_attr_limit_lev({30004, 3}) -> 0;
get_break_attr_limit_lev({30004, 4}) -> 0;
get_break_attr_limit_lev({30004, 5}) -> 0;
get_break_attr_limit_lev({30004, 6}) -> 0;
get_break_attr_limit_lev({30004, 7}) -> 0;
get_break_attr_limit_lev({30004, 8}) -> 0;
get_break_attr_limit_lev({30004, 9}) -> 0;
get_break_attr_limit_lev({30004, 10}) -> 1;
get_break_attr_limit_lev({30004, 11}) -> 2;
get_break_attr_limit_lev({30004, 12}) -> 3;
get_break_attr_limit_lev({30004, 13}) -> 4;
get_break_attr_limit_lev({30004, 14}) -> 5;
get_break_attr_limit_lev({30004, 15}) -> 6;
get_break_attr_limit_lev({30004, 16}) -> 7;
get_break_attr_limit_lev({30004, 17}) -> 8;
get_break_attr_limit_lev({30004, 18}) -> 9;
get_break_attr_limit_lev({30004, 19}) -> 10;
get_break_attr_limit_lev({30004, 20}) -> 11;
get_break_attr_limit_lev({30004, 21}) -> 12;
get_break_attr_limit_lev({30004, 22}) -> 13;
get_break_attr_limit_lev({30004, 23}) -> 14;
get_break_attr_limit_lev({30004, 24}) -> 15;
get_break_attr_limit_lev({30004, 25}) -> 16;
get_break_attr_limit_lev({30004, 26}) -> 17;
get_break_attr_limit_lev({30004, 27}) -> 18;
get_break_attr_limit_lev({30004, 28}) -> 19;
get_break_attr_limit_lev({30004, 29}) -> 20;
get_break_attr_limit_lev({30004, 30}) -> 21;
get_break_attr_limit_lev({30004, 31}) -> 22;
get_break_attr_limit_lev({30004, 32}) -> 23;
get_break_attr_limit_lev({30004, 33}) -> 24;
get_break_attr_limit_lev({30004, 34}) -> 25;
get_break_attr_limit_lev({30004, 35}) -> 26;
get_break_attr_limit_lev({30004, 36}) -> 27;
get_break_attr_limit_lev({30004, 37}) -> 28;
get_break_attr_limit_lev({30004, 38}) -> 29;
get_break_attr_limit_lev({30004, 39}) -> 30;
get_break_attr_limit_lev({40001, 0}) -> 0;
get_break_attr_limit_lev({40001, 1}) -> 0;
get_break_attr_limit_lev({40001, 2}) -> 0;
get_break_attr_limit_lev({40001, 3}) -> 0;
get_break_attr_limit_lev({40001, 4}) -> 0;
get_break_attr_limit_lev({40001, 5}) -> 0;
get_break_attr_limit_lev({40001, 6}) -> 0;
get_break_attr_limit_lev({40001, 7}) -> 0;
get_break_attr_limit_lev({40001, 8}) -> 0;
get_break_attr_limit_lev({40001, 9}) -> 0;
get_break_attr_limit_lev({40001, 10}) -> 1;
get_break_attr_limit_lev({40001, 11}) -> 2;
get_break_attr_limit_lev({40001, 12}) -> 3;
get_break_attr_limit_lev({40001, 13}) -> 4;
get_break_attr_limit_lev({40001, 14}) -> 5;
get_break_attr_limit_lev({40001, 15}) -> 6;
get_break_attr_limit_lev({40001, 16}) -> 7;
get_break_attr_limit_lev({40001, 17}) -> 8;
get_break_attr_limit_lev({40001, 18}) -> 9;
get_break_attr_limit_lev({40001, 19}) -> 10;
get_break_attr_limit_lev({40001, 20}) -> 11;
get_break_attr_limit_lev({40001, 21}) -> 12;
get_break_attr_limit_lev({40001, 22}) -> 13;
get_break_attr_limit_lev({40001, 23}) -> 14;
get_break_attr_limit_lev({40001, 24}) -> 15;
get_break_attr_limit_lev({40001, 25}) -> 16;
get_break_attr_limit_lev({40001, 26}) -> 17;
get_break_attr_limit_lev({40001, 27}) -> 18;
get_break_attr_limit_lev({40001, 28}) -> 19;
get_break_attr_limit_lev({40001, 29}) -> 20;
get_break_attr_limit_lev({40001, 30}) -> 21;
get_break_attr_limit_lev({40001, 31}) -> 22;
get_break_attr_limit_lev({40001, 32}) -> 23;
get_break_attr_limit_lev({40001, 33}) -> 24;
get_break_attr_limit_lev({40001, 34}) -> 25;
get_break_attr_limit_lev({40001, 35}) -> 26;
get_break_attr_limit_lev({40001, 36}) -> 27;
get_break_attr_limit_lev({40001, 37}) -> 28;
get_break_attr_limit_lev({40001, 38}) -> 29;
get_break_attr_limit_lev({40001, 39}) -> 30;
get_break_attr_limit_lev({40002, 0}) -> 0;
get_break_attr_limit_lev({40002, 1}) -> 0;
get_break_attr_limit_lev({40002, 2}) -> 0;
get_break_attr_limit_lev({40002, 3}) -> 0;
get_break_attr_limit_lev({40002, 4}) -> 0;
get_break_attr_limit_lev({40002, 5}) -> 0;
get_break_attr_limit_lev({40002, 6}) -> 0;
get_break_attr_limit_lev({40002, 7}) -> 0;
get_break_attr_limit_lev({40002, 8}) -> 0;
get_break_attr_limit_lev({40002, 9}) -> 0;
get_break_attr_limit_lev({40002, 10}) -> 1;
get_break_attr_limit_lev({40002, 11}) -> 2;
get_break_attr_limit_lev({40002, 12}) -> 3;
get_break_attr_limit_lev({40002, 13}) -> 4;
get_break_attr_limit_lev({40002, 14}) -> 5;
get_break_attr_limit_lev({40002, 15}) -> 6;
get_break_attr_limit_lev({40002, 16}) -> 7;
get_break_attr_limit_lev({40002, 17}) -> 8;
get_break_attr_limit_lev({40002, 18}) -> 9;
get_break_attr_limit_lev({40002, 19}) -> 10;
get_break_attr_limit_lev({40002, 20}) -> 11;
get_break_attr_limit_lev({40002, 21}) -> 12;
get_break_attr_limit_lev({40002, 22}) -> 13;
get_break_attr_limit_lev({40002, 23}) -> 14;
get_break_attr_limit_lev({40002, 24}) -> 15;
get_break_attr_limit_lev({40002, 25}) -> 16;
get_break_attr_limit_lev({40002, 26}) -> 17;
get_break_attr_limit_lev({40002, 27}) -> 18;
get_break_attr_limit_lev({40002, 28}) -> 19;
get_break_attr_limit_lev({40002, 29}) -> 20;
get_break_attr_limit_lev({40002, 30}) -> 21;
get_break_attr_limit_lev({40002, 31}) -> 22;
get_break_attr_limit_lev({40002, 32}) -> 23;
get_break_attr_limit_lev({40002, 33}) -> 24;
get_break_attr_limit_lev({40002, 34}) -> 25;
get_break_attr_limit_lev({40002, 35}) -> 26;
get_break_attr_limit_lev({40002, 36}) -> 27;
get_break_attr_limit_lev({40002, 37}) -> 28;
get_break_attr_limit_lev({40002, 38}) -> 29;
get_break_attr_limit_lev({40002, 39}) -> 30;
get_break_attr_limit_lev({40003, 0}) -> 0;
get_break_attr_limit_lev({40003, 1}) -> 0;
get_break_attr_limit_lev({40003, 2}) -> 0;
get_break_attr_limit_lev({40003, 3}) -> 0;
get_break_attr_limit_lev({40003, 4}) -> 0;
get_break_attr_limit_lev({40003, 5}) -> 0;
get_break_attr_limit_lev({40003, 6}) -> 0;
get_break_attr_limit_lev({40003, 7}) -> 0;
get_break_attr_limit_lev({40003, 8}) -> 0;
get_break_attr_limit_lev({40003, 9}) -> 0;
get_break_attr_limit_lev({40003, 10}) -> 1;
get_break_attr_limit_lev({40003, 11}) -> 2;
get_break_attr_limit_lev({40003, 12}) -> 3;
get_break_attr_limit_lev({40003, 13}) -> 4;
get_break_attr_limit_lev({40003, 14}) -> 5;
get_break_attr_limit_lev({40003, 15}) -> 6;
get_break_attr_limit_lev({40003, 16}) -> 7;
get_break_attr_limit_lev({40003, 17}) -> 8;
get_break_attr_limit_lev({40003, 18}) -> 9;
get_break_attr_limit_lev({40003, 19}) -> 10;
get_break_attr_limit_lev({40003, 20}) -> 11;
get_break_attr_limit_lev({40003, 21}) -> 12;
get_break_attr_limit_lev({40003, 22}) -> 13;
get_break_attr_limit_lev({40003, 23}) -> 14;
get_break_attr_limit_lev({40003, 24}) -> 15;
get_break_attr_limit_lev({40003, 25}) -> 16;
get_break_attr_limit_lev({40003, 26}) -> 17;
get_break_attr_limit_lev({40003, 27}) -> 18;
get_break_attr_limit_lev({40003, 28}) -> 19;
get_break_attr_limit_lev({40003, 29}) -> 20;
get_break_attr_limit_lev({40003, 30}) -> 21;
get_break_attr_limit_lev({40003, 31}) -> 22;
get_break_attr_limit_lev({40003, 32}) -> 23;
get_break_attr_limit_lev({40003, 33}) -> 24;
get_break_attr_limit_lev({40003, 34}) -> 25;
get_break_attr_limit_lev({40003, 35}) -> 26;
get_break_attr_limit_lev({40003, 36}) -> 27;
get_break_attr_limit_lev({40003, 37}) -> 28;
get_break_attr_limit_lev({40003, 38}) -> 29;
get_break_attr_limit_lev({40003, 39}) -> 30;
get_break_attr_limit_lev({40004, 0}) -> 0;
get_break_attr_limit_lev({40004, 1}) -> 0;
get_break_attr_limit_lev({40004, 2}) -> 0;
get_break_attr_limit_lev({40004, 3}) -> 0;
get_break_attr_limit_lev({40004, 4}) -> 0;
get_break_attr_limit_lev({40004, 5}) -> 0;
get_break_attr_limit_lev({40004, 6}) -> 0;
get_break_attr_limit_lev({40004, 7}) -> 0;
get_break_attr_limit_lev({40004, 8}) -> 0;
get_break_attr_limit_lev({40004, 9}) -> 0;
get_break_attr_limit_lev({40004, 10}) -> 1;
get_break_attr_limit_lev({40004, 11}) -> 2;
get_break_attr_limit_lev({40004, 12}) -> 3;
get_break_attr_limit_lev({40004, 13}) -> 4;
get_break_attr_limit_lev({40004, 14}) -> 5;
get_break_attr_limit_lev({40004, 15}) -> 6;
get_break_attr_limit_lev({40004, 16}) -> 7;
get_break_attr_limit_lev({40004, 17}) -> 8;
get_break_attr_limit_lev({40004, 18}) -> 9;
get_break_attr_limit_lev({40004, 19}) -> 10;
get_break_attr_limit_lev({40004, 20}) -> 11;
get_break_attr_limit_lev({40004, 21}) -> 12;
get_break_attr_limit_lev({40004, 22}) -> 13;
get_break_attr_limit_lev({40004, 23}) -> 14;
get_break_attr_limit_lev({40004, 24}) -> 15;
get_break_attr_limit_lev({40004, 25}) -> 16;
get_break_attr_limit_lev({40004, 26}) -> 17;
get_break_attr_limit_lev({40004, 27}) -> 18;
get_break_attr_limit_lev({40004, 28}) -> 19;
get_break_attr_limit_lev({40004, 29}) -> 20;
get_break_attr_limit_lev({40004, 30}) -> 21;
get_break_attr_limit_lev({40004, 31}) -> 22;
get_break_attr_limit_lev({40004, 32}) -> 23;
get_break_attr_limit_lev({40004, 33}) -> 24;
get_break_attr_limit_lev({40004, 34}) -> 25;
get_break_attr_limit_lev({40004, 35}) -> 26;
get_break_attr_limit_lev({40004, 36}) -> 27;
get_break_attr_limit_lev({40004, 37}) -> 28;
get_break_attr_limit_lev({40004, 38}) -> 29;
get_break_attr_limit_lev({40004, 39}) -> 30;
get_break_attr_limit_lev(_Info)-> ?ERR("get_break_attr_limit_lev_data_not_exist===>~w", [_Info]), undefined.

get_break_attr_loss({10001, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({10001, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({10001, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({10001, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({10001, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({10001, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({10001, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({10001, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({10001, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({10001, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({10001, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({10001, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({10001, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({10001, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({10001, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({10001, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({10001, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({10001, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({10001, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({10001, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({10001, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({10001, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({10001, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({10001, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({10001, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({10001, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({10001, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({10001, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({10001, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({10001, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({10001, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({10001, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({10001, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({10001, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({10001, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({10001, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({10001, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({10001, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({10001, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({10001, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({10002, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({10002, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({10002, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({10002, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({10002, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({10002, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({10002, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({10002, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({10002, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({10002, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({10002, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({10002, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({10002, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({10002, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({10002, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({10002, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({10002, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({10002, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({10002, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({10002, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({10002, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({10002, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({10002, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({10002, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({10002, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({10002, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({10002, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({10002, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({10002, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({10002, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({10002, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({10002, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({10002, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({10002, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({10002, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({10002, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({10002, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({10002, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({10002, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({10002, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({10003, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({10003, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({10003, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({10003, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({10003, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({10003, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({10003, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({10003, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({10003, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({10003, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({10003, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({10003, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({10003, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({10003, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({10003, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({10003, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({10003, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({10003, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({10003, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({10003, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({10003, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({10003, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({10003, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({10003, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({10003, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({10003, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({10003, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({10003, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({10003, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({10003, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({10003, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({10003, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({10003, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({10003, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({10003, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({10003, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({10003, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({10003, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({10003, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({10003, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss({10004, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({10004, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({10004, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({10004, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({10004, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({10004, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({10004, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({10004, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({10004, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({10004, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({10004, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({10004, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({10004, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({10004, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({10004, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({10004, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({10004, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({10004, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({10004, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({10004, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({10004, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({10004, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({10004, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({10004, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({10004, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({10004, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({10004, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({10004, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({10004, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({10004, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({10004, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({10004, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({10004, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({10004, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({10004, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({10004, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({10004, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({10004, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({10004, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({10004, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss({20001, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({20001, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({20001, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({20001, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({20001, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({20001, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({20001, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({20001, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({20001, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({20001, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({20001, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({20001, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({20001, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({20001, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({20001, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({20001, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({20001, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({20001, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({20001, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({20001, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({20001, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({20001, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({20001, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({20001, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({20001, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({20001, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({20001, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({20001, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({20001, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({20001, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({20001, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({20001, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({20001, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({20001, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({20001, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({20001, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({20001, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({20001, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({20001, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({20001, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({20002, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({20002, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({20002, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({20002, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({20002, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({20002, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({20002, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({20002, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({20002, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({20002, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({20002, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({20002, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({20002, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({20002, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({20002, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({20002, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({20002, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({20002, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({20002, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({20002, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({20002, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({20002, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({20002, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({20002, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({20002, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({20002, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({20002, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({20002, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({20002, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({20002, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({20002, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({20002, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({20002, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({20002, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({20002, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({20002, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({20002, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({20002, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({20002, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({20002, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({20003, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({20003, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({20003, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({20003, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({20003, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({20003, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({20003, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({20003, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({20003, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({20003, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({20003, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({20003, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({20003, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({20003, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({20003, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({20003, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({20003, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({20003, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({20003, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({20003, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({20003, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({20003, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({20003, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({20003, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({20003, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({20003, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({20003, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({20003, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({20003, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({20003, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({20003, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({20003, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({20003, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({20003, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({20003, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({20003, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({20003, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({20003, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({20003, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({20003, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss({20004, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({20004, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({20004, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({20004, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({20004, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({20004, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({20004, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({20004, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({20004, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({20004, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({20004, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({20004, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({20004, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({20004, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({20004, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({20004, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({20004, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({20004, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({20004, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({20004, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({20004, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({20004, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({20004, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({20004, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({20004, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({20004, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({20004, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({20004, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({20004, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({20004, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({20004, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({20004, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({20004, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({20004, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({20004, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({20004, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({20004, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({20004, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({20004, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({20004, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss({30001, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({30001, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({30001, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({30001, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({30001, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({30001, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({30001, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({30001, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({30001, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({30001, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({30001, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({30001, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({30001, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({30001, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({30001, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({30001, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({30001, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({30001, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({30001, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({30001, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({30001, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({30001, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({30001, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({30001, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({30001, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({30001, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({30001, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({30001, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({30001, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({30001, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({30001, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({30001, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({30001, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({30001, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({30001, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({30001, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({30001, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({30001, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({30001, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({30001, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({30002, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({30002, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({30002, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({30002, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({30002, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({30002, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({30002, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({30002, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({30002, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({30002, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({30002, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({30002, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({30002, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({30002, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({30002, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({30002, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({30002, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({30002, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({30002, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({30002, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({30002, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({30002, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({30002, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({30002, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({30002, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({30002, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({30002, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({30002, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({30002, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({30002, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({30002, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({30002, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({30002, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({30002, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({30002, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({30002, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({30002, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({30002, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({30002, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({30002, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({30003, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({30003, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({30003, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({30003, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({30003, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({30003, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({30003, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({30003, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({30003, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({30003, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({30003, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({30003, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({30003, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({30003, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({30003, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({30003, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({30003, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({30003, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({30003, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({30003, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({30003, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({30003, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({30003, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({30003, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({30003, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({30003, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({30003, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({30003, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({30003, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({30003, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({30003, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({30003, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({30003, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({30003, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({30003, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({30003, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({30003, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({30003, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({30003, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({30003, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss({30004, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({30004, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({30004, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({30004, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({30004, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({30004, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({30004, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({30004, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({30004, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({30004, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({30004, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({30004, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({30004, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({30004, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({30004, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({30004, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({30004, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({30004, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({30004, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({30004, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({30004, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({30004, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({30004, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({30004, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({30004, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({30004, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({30004, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({30004, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({30004, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({30004, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({30004, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({30004, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({30004, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({30004, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({30004, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({30004, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({30004, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({30004, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({30004, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({30004, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss({40001, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({40001, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({40001, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({40001, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({40001, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({40001, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({40001, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({40001, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({40001, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({40001, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({40001, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({40001, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({40001, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({40001, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({40001, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({40001, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({40001, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({40001, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({40001, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({40001, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({40001, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({40001, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({40001, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({40001, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({40001, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({40001, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({40001, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({40001, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({40001, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({40001, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({40001, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({40001, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({40001, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({40001, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({40001, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({40001, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({40001, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({40001, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({40001, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({40001, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({40002, 0}) -> [{10,1500},{10006,1}];
get_break_attr_loss({40002, 1}) -> [{10,1520},{10006,1}];
get_break_attr_loss({40002, 2}) -> [{10,1540},{10006,1}];
get_break_attr_loss({40002, 3}) -> [{10,1560},{10006,1}];
get_break_attr_loss({40002, 4}) -> [{10,1580},{10006,1}];
get_break_attr_loss({40002, 5}) -> [{10,1600},{10006,2}];
get_break_attr_loss({40002, 6}) -> [{10,1620},{10006,2}];
get_break_attr_loss({40002, 7}) -> [{10,1640},{10006,2}];
get_break_attr_loss({40002, 8}) -> [{10,1660},{10006,2}];
get_break_attr_loss({40002, 9}) -> [{10,1700},{10006,2}];
get_break_attr_loss({40002, 10}) -> [{10,1740},{10006,4}];
get_break_attr_loss({40002, 11}) -> [{10,1780},{10006,4}];
get_break_attr_loss({40002, 12}) -> [{10,1820},{10006,4}];
get_break_attr_loss({40002, 13}) -> [{10,1860},{10006,4}];
get_break_attr_loss({40002, 14}) -> [{10,1900},{10006,4}];
get_break_attr_loss({40002, 15}) -> [{10,1940},{10006,5}];
get_break_attr_loss({40002, 16}) -> [{10,1980},{10006,5}];
get_break_attr_loss({40002, 17}) -> [{10,2020},{10006,5}];
get_break_attr_loss({40002, 18}) -> [{10,2060},{10006,5}];
get_break_attr_loss({40002, 19}) -> [{10,2120},{10006,5}];
get_break_attr_loss({40002, 20}) -> [{10,2180},{10006,6}];
get_break_attr_loss({40002, 21}) -> [{10,2240},{10006,6}];
get_break_attr_loss({40002, 22}) -> [{10,2300},{10006,6}];
get_break_attr_loss({40002, 23}) -> [{10,2360},{10006,6}];
get_break_attr_loss({40002, 24}) -> [{10,2420},{10006,6}];
get_break_attr_loss({40002, 25}) -> [{10,2480},{10006,7}];
get_break_attr_loss({40002, 26}) -> [{10,2540},{10006,7}];
get_break_attr_loss({40002, 27}) -> [{10,2600},{10006,7}];
get_break_attr_loss({40002, 28}) -> [{10,2660},{10006,7}];
get_break_attr_loss({40002, 29}) -> [{10,2740},{10006,7}];
get_break_attr_loss({40002, 30}) -> [{10,2820},{10006,9}];
get_break_attr_loss({40002, 31}) -> [{10,2900},{10006,9}];
get_break_attr_loss({40002, 32}) -> [{10,2980},{10006,9}];
get_break_attr_loss({40002, 33}) -> [{10,3060},{10006,9}];
get_break_attr_loss({40002, 34}) -> [{10,3140},{10006,9}];
get_break_attr_loss({40002, 35}) -> [{10,3220},{10006,10}];
get_break_attr_loss({40002, 36}) -> [{10,3300},{10006,10}];
get_break_attr_loss({40002, 37}) -> [{10,3380},{10006,10}];
get_break_attr_loss({40002, 38}) -> [{10,3460},{10006,10}];
get_break_attr_loss({40002, 39}) -> [{10,3560},{10006,10}];
get_break_attr_loss({40003, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({40003, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({40003, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({40003, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({40003, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({40003, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({40003, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({40003, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({40003, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({40003, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({40003, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({40003, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({40003, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({40003, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({40003, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({40003, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({40003, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({40003, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({40003, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({40003, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({40003, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({40003, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({40003, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({40003, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({40003, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({40003, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({40003, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({40003, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({40003, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({40003, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({40003, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({40003, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({40003, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({40003, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({40003, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({40003, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({40003, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({40003, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({40003, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({40003, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss({40004, 0}) -> [{10,1800},{10006,1}];
get_break_attr_loss({40004, 1}) -> [{10,1824},{10006,1}];
get_break_attr_loss({40004, 2}) -> [{10,1848},{10006,1}];
get_break_attr_loss({40004, 3}) -> [{10,1872},{10006,1}];
get_break_attr_loss({40004, 4}) -> [{10,1896},{10006,1}];
get_break_attr_loss({40004, 5}) -> [{10,1920},{10006,2}];
get_break_attr_loss({40004, 6}) -> [{10,1944},{10006,2}];
get_break_attr_loss({40004, 7}) -> [{10,1968},{10006,2}];
get_break_attr_loss({40004, 8}) -> [{10,1992},{10006,2}];
get_break_attr_loss({40004, 9}) -> [{10,2040},{10006,2}];
get_break_attr_loss({40004, 10}) -> [{10,2088},{10006,4}];
get_break_attr_loss({40004, 11}) -> [{10,2136},{10006,4}];
get_break_attr_loss({40004, 12}) -> [{10,2184},{10006,4}];
get_break_attr_loss({40004, 13}) -> [{10,2232},{10006,4}];
get_break_attr_loss({40004, 14}) -> [{10,2280},{10006,4}];
get_break_attr_loss({40004, 15}) -> [{10,2328},{10006,5}];
get_break_attr_loss({40004, 16}) -> [{10,2376},{10006,5}];
get_break_attr_loss({40004, 17}) -> [{10,2424},{10006,5}];
get_break_attr_loss({40004, 18}) -> [{10,2472},{10006,5}];
get_break_attr_loss({40004, 19}) -> [{10,2544},{10006,5}];
get_break_attr_loss({40004, 20}) -> [{10,2616},{10006,6}];
get_break_attr_loss({40004, 21}) -> [{10,2688},{10006,6}];
get_break_attr_loss({40004, 22}) -> [{10,2760},{10006,6}];
get_break_attr_loss({40004, 23}) -> [{10,2832},{10006,6}];
get_break_attr_loss({40004, 24}) -> [{10,2904},{10006,6}];
get_break_attr_loss({40004, 25}) -> [{10,2976},{10006,7}];
get_break_attr_loss({40004, 26}) -> [{10,3048},{10006,7}];
get_break_attr_loss({40004, 27}) -> [{10,3120},{10006,7}];
get_break_attr_loss({40004, 28}) -> [{10,3192},{10006,7}];
get_break_attr_loss({40004, 29}) -> [{10,3288},{10006,7}];
get_break_attr_loss({40004, 30}) -> [{10,3384},{10006,9}];
get_break_attr_loss({40004, 31}) -> [{10,3480},{10006,9}];
get_break_attr_loss({40004, 32}) -> [{10,3576},{10006,9}];
get_break_attr_loss({40004, 33}) -> [{10,3672},{10006,9}];
get_break_attr_loss({40004, 34}) -> [{10,3768},{10006,9}];
get_break_attr_loss({40004, 35}) -> [{10,3864},{10006,10}];
get_break_attr_loss({40004, 36}) -> [{10,3960},{10006,10}];
get_break_attr_loss({40004, 37}) -> [{10,4056},{10006,10}];
get_break_attr_loss({40004, 38}) -> [{10,4152},{10006,10}];
get_break_attr_loss({40004, 39}) -> [{10,4272},{10006,10}];
get_break_attr_loss(_Info)-> ?ERR("get_break_attr_loss_data_not_exist===>~w", [_Info]), undefined.

get_break_skill_id_lev({3, 0}) -> {0, 5};
get_break_skill_id_lev({3, 1}) -> {1001101, 10};
get_break_skill_id_lev({3, 2}) -> {1001102, 15};
get_break_skill_id_lev({3, 3}) -> {1001103, 20};
get_break_skill_id_lev({3, 4}) -> {1001104, 25};
get_break_skill_id_lev({3, 5}) -> {1001105, 30};
get_break_skill_id_lev({3, 6}) -> {1001106, 35};
get_break_skill_id_lev({3, 7}) -> {1001107, 40};
get_break_skill_id_lev({3, 8}) -> {1001108, val_not_exist};
get_break_skill_id_lev({2, 0}) -> {0, 5};
get_break_skill_id_lev({2, 1}) -> {1001201, 10};
get_break_skill_id_lev({2, 2}) -> {1001202, 15};
get_break_skill_id_lev({2, 3}) -> {1001203, 20};
get_break_skill_id_lev({2, 4}) -> {1001204, 25};
get_break_skill_id_lev({2, 5}) -> {1001205, 30};
get_break_skill_id_lev({2, 6}) -> {1001206, 35};
get_break_skill_id_lev({2, 7}) -> {1001207, 40};
get_break_skill_id_lev({2, 8}) -> {1001208, val_not_exist};
get_break_skill_id_lev({4, 0}) -> {0, 5};
get_break_skill_id_lev({4, 1}) -> {1001301, 10};
get_break_skill_id_lev({4, 2}) -> {1001302, 15};
get_break_skill_id_lev({4, 3}) -> {1001303, 20};
get_break_skill_id_lev({4, 4}) -> {1001304, 25};
get_break_skill_id_lev({4, 5}) -> {1001305, 30};
get_break_skill_id_lev({4, 6}) -> {1001306, 35};
get_break_skill_id_lev({4, 7}) -> {1001307, 40};
get_break_skill_id_lev({4, 8}) -> {1001308, val_not_exist};
get_break_skill_id_lev({5, 0}) -> {0, 5};
get_break_skill_id_lev({5, 1}) -> {1001401, 10};
get_break_skill_id_lev({5, 2}) -> {1001402, 15};
get_break_skill_id_lev({5, 3}) -> {1001403, 20};
get_break_skill_id_lev({5, 4}) -> {1001404, 25};
get_break_skill_id_lev({5, 5}) -> {1001405, 30};
get_break_skill_id_lev({5, 6}) -> {1001406, 35};
get_break_skill_id_lev({5, 7}) -> {1001407, 40};
get_break_skill_id_lev({5, 8}) -> {1001408, val_not_exist};
get_break_skill_id_lev(_Info)-> ?ERR("get_break_skill_id_lev_data_not_exist===>~w", [_Info]), undefined.

get_break_skill_loss({3, 0}) -> [{10,3000},{10006,10}];
get_break_skill_loss({3, 1}) -> [{10,4000},{10006,10}];
get_break_skill_loss({3, 2}) -> [{10,5000},{10006,15}];
get_break_skill_loss({3, 3}) -> [{10,6000},{10006,20}];
get_break_skill_loss({3, 4}) -> [{10,7000},{10006,25}];
get_break_skill_loss({3, 5}) -> [{10,8000},{10006,30}];
get_break_skill_loss({3, 6}) -> [{10,9000},{10006,35}];
get_break_skill_loss({3, 7}) -> [{10,10000},{10006,40}];
get_break_skill_loss({2, 0}) -> [{10,3000},{10006,10}];
get_break_skill_loss({2, 1}) -> [{10,4000},{10006,10}];
get_break_skill_loss({2, 2}) -> [{10,5000},{10006,15}];
get_break_skill_loss({2, 3}) -> [{10,6000},{10006,20}];
get_break_skill_loss({2, 4}) -> [{10,7000},{10006,25}];
get_break_skill_loss({2, 5}) -> [{10,8000},{10006,30}];
get_break_skill_loss({2, 6}) -> [{10,9000},{10006,35}];
get_break_skill_loss({2, 7}) -> [{10,10000},{10006,40}];
get_break_skill_loss({4, 0}) -> [{10,3000},{10006,10}];
get_break_skill_loss({4, 1}) -> [{10,4000},{10006,10}];
get_break_skill_loss({4, 2}) -> [{10,5000},{10006,15}];
get_break_skill_loss({4, 3}) -> [{10,6000},{10006,20}];
get_break_skill_loss({4, 4}) -> [{10,7000},{10006,25}];
get_break_skill_loss({4, 5}) -> [{10,8000},{10006,30}];
get_break_skill_loss({4, 6}) -> [{10,9000},{10006,35}];
get_break_skill_loss({4, 7}) -> [{10,10000},{10006,40}];
get_break_skill_loss({5, 0}) -> [{10,3000},{10006,10}];
get_break_skill_loss({5, 1}) -> [{10,4000},{10006,10}];
get_break_skill_loss({5, 2}) -> [{10,5000},{10006,15}];
get_break_skill_loss({5, 3}) -> [{10,6000},{10006,20}];
get_break_skill_loss({5, 4}) -> [{10,7000},{10006,25}];
get_break_skill_loss({5, 5}) -> [{10,8000},{10006,30}];
get_break_skill_loss({5, 6}) -> [{10,9000},{10006,35}];
get_break_skill_loss({5, 7}) -> [{10,10000},{10006,40}];
get_break_skill_loss(_Info)-> ?ERR("get_break_skill_loss_data_not_exist===>~w", [_Info]), undefined.

get_break_attr_return({10001, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({10001, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({10001, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({10001, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({10001, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({10001, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({10001, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({10001, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({10001, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({10001, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({10001, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({10001, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({10001, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({10001, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({10001, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({10001, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({10001, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({10001, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({10001, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({10001, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({10001, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({10001, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({10001, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({10001, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({10001, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({10001, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({10001, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({10001, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({10001, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({10001, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({10001, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({10001, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({10001, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({10001, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({10001, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({10001, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({10001, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({10001, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({10001, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({10001, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({10002, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({10002, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({10002, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({10002, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({10002, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({10002, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({10002, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({10002, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({10002, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({10002, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({10002, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({10002, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({10002, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({10002, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({10002, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({10002, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({10002, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({10002, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({10002, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({10002, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({10002, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({10002, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({10002, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({10002, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({10002, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({10002, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({10002, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({10002, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({10002, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({10002, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({10002, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({10002, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({10002, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({10002, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({10002, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({10002, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({10002, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({10002, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({10002, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({10002, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({10003, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({10003, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({10003, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({10003, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({10003, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({10003, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({10003, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({10003, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({10003, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({10003, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({10003, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({10003, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({10003, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({10003, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({10003, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({10003, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({10003, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({10003, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({10003, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({10003, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({10003, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({10003, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({10003, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({10003, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({10003, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({10003, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({10003, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({10003, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({10003, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({10003, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({10003, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({10003, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({10003, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({10003, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({10003, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({10003, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({10003, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({10003, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({10003, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({10003, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return({10004, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({10004, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({10004, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({10004, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({10004, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({10004, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({10004, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({10004, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({10004, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({10004, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({10004, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({10004, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({10004, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({10004, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({10004, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({10004, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({10004, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({10004, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({10004, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({10004, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({10004, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({10004, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({10004, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({10004, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({10004, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({10004, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({10004, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({10004, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({10004, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({10004, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({10004, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({10004, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({10004, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({10004, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({10004, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({10004, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({10004, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({10004, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({10004, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({10004, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return({20001, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({20001, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({20001, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({20001, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({20001, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({20001, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({20001, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({20001, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({20001, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({20001, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({20001, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({20001, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({20001, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({20001, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({20001, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({20001, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({20001, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({20001, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({20001, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({20001, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({20001, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({20001, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({20001, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({20001, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({20001, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({20001, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({20001, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({20001, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({20001, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({20001, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({20001, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({20001, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({20001, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({20001, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({20001, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({20001, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({20001, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({20001, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({20001, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({20001, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({20002, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({20002, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({20002, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({20002, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({20002, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({20002, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({20002, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({20002, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({20002, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({20002, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({20002, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({20002, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({20002, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({20002, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({20002, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({20002, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({20002, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({20002, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({20002, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({20002, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({20002, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({20002, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({20002, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({20002, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({20002, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({20002, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({20002, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({20002, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({20002, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({20002, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({20002, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({20002, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({20002, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({20002, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({20002, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({20002, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({20002, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({20002, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({20002, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({20002, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({20003, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({20003, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({20003, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({20003, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({20003, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({20003, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({20003, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({20003, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({20003, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({20003, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({20003, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({20003, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({20003, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({20003, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({20003, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({20003, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({20003, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({20003, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({20003, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({20003, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({20003, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({20003, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({20003, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({20003, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({20003, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({20003, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({20003, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({20003, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({20003, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({20003, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({20003, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({20003, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({20003, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({20003, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({20003, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({20003, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({20003, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({20003, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({20003, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({20003, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return({20004, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({20004, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({20004, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({20004, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({20004, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({20004, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({20004, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({20004, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({20004, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({20004, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({20004, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({20004, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({20004, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({20004, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({20004, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({20004, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({20004, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({20004, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({20004, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({20004, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({20004, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({20004, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({20004, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({20004, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({20004, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({20004, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({20004, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({20004, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({20004, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({20004, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({20004, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({20004, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({20004, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({20004, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({20004, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({20004, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({20004, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({20004, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({20004, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({20004, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return({30001, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({30001, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({30001, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({30001, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({30001, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({30001, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({30001, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({30001, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({30001, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({30001, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({30001, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({30001, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({30001, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({30001, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({30001, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({30001, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({30001, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({30001, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({30001, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({30001, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({30001, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({30001, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({30001, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({30001, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({30001, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({30001, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({30001, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({30001, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({30001, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({30001, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({30001, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({30001, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({30001, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({30001, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({30001, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({30001, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({30001, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({30001, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({30001, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({30001, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({30002, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({30002, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({30002, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({30002, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({30002, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({30002, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({30002, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({30002, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({30002, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({30002, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({30002, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({30002, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({30002, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({30002, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({30002, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({30002, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({30002, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({30002, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({30002, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({30002, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({30002, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({30002, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({30002, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({30002, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({30002, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({30002, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({30002, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({30002, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({30002, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({30002, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({30002, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({30002, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({30002, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({30002, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({30002, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({30002, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({30002, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({30002, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({30002, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({30002, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({30003, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({30003, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({30003, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({30003, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({30003, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({30003, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({30003, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({30003, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({30003, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({30003, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({30003, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({30003, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({30003, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({30003, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({30003, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({30003, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({30003, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({30003, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({30003, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({30003, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({30003, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({30003, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({30003, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({30003, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({30003, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({30003, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({30003, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({30003, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({30003, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({30003, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({30003, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({30003, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({30003, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({30003, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({30003, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({30003, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({30003, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({30003, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({30003, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({30003, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return({30004, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({30004, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({30004, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({30004, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({30004, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({30004, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({30004, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({30004, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({30004, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({30004, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({30004, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({30004, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({30004, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({30004, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({30004, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({30004, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({30004, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({30004, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({30004, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({30004, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({30004, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({30004, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({30004, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({30004, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({30004, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({30004, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({30004, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({30004, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({30004, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({30004, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({30004, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({30004, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({30004, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({30004, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({30004, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({30004, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({30004, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({30004, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({30004, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({30004, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return({40001, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({40001, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({40001, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({40001, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({40001, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({40001, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({40001, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({40001, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({40001, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({40001, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({40001, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({40001, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({40001, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({40001, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({40001, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({40001, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({40001, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({40001, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({40001, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({40001, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({40001, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({40001, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({40001, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({40001, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({40001, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({40001, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({40001, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({40001, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({40001, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({40001, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({40001, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({40001, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({40001, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({40001, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({40001, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({40001, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({40001, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({40001, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({40001, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({40001, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({40002, 1}) -> [{10,1500},{10006,1}];
get_break_attr_return({40002, 2}) -> [{10,3020},{10006,2}];
get_break_attr_return({40002, 3}) -> [{10,4560},{10006,3}];
get_break_attr_return({40002, 4}) -> [{10,6120},{10006,4}];
get_break_attr_return({40002, 5}) -> [{10,7700},{10006,5}];
get_break_attr_return({40002, 6}) -> [{10,9300},{10006,7}];
get_break_attr_return({40002, 7}) -> [{10,10920},{10006,9}];
get_break_attr_return({40002, 8}) -> [{10,12560},{10006,11}];
get_break_attr_return({40002, 9}) -> [{10,14220},{10006,13}];
get_break_attr_return({40002, 10}) -> [{10,15920},{10006,15}];
get_break_attr_return({40002, 11}) -> [{10,17660},{10006,19}];
get_break_attr_return({40002, 12}) -> [{10,19440},{10006,23}];
get_break_attr_return({40002, 13}) -> [{10,21260},{10006,27}];
get_break_attr_return({40002, 14}) -> [{10,23120},{10006,31}];
get_break_attr_return({40002, 15}) -> [{10,25020},{10006,35}];
get_break_attr_return({40002, 16}) -> [{10,26960},{10006,40}];
get_break_attr_return({40002, 17}) -> [{10,28940},{10006,45}];
get_break_attr_return({40002, 18}) -> [{10,30960},{10006,50}];
get_break_attr_return({40002, 19}) -> [{10,33020},{10006,55}];
get_break_attr_return({40002, 20}) -> [{10,35140},{10006,60}];
get_break_attr_return({40002, 21}) -> [{10,37320},{10006,66}];
get_break_attr_return({40002, 22}) -> [{10,39560},{10006,72}];
get_break_attr_return({40002, 23}) -> [{10,41860},{10006,78}];
get_break_attr_return({40002, 24}) -> [{10,44220},{10006,84}];
get_break_attr_return({40002, 25}) -> [{10,46640},{10006,90}];
get_break_attr_return({40002, 26}) -> [{10,49120},{10006,97}];
get_break_attr_return({40002, 27}) -> [{10,51660},{10006,104}];
get_break_attr_return({40002, 28}) -> [{10,54260},{10006,111}];
get_break_attr_return({40002, 29}) -> [{10,56920},{10006,118}];
get_break_attr_return({40002, 30}) -> [{10,59660},{10006,125}];
get_break_attr_return({40002, 31}) -> [{10,62480},{10006,134}];
get_break_attr_return({40002, 32}) -> [{10,65380},{10006,143}];
get_break_attr_return({40002, 33}) -> [{10,68360},{10006,152}];
get_break_attr_return({40002, 34}) -> [{10,71420},{10006,161}];
get_break_attr_return({40002, 35}) -> [{10,74560},{10006,170}];
get_break_attr_return({40002, 36}) -> [{10,77780},{10006,180}];
get_break_attr_return({40002, 37}) -> [{10,81080},{10006,190}];
get_break_attr_return({40002, 38}) -> [{10,84460},{10006,200}];
get_break_attr_return({40002, 39}) -> [{10,87920},{10006,210}];
get_break_attr_return({40002, 40}) -> [{10,91480},{10006,220}];
get_break_attr_return({40003, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({40003, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({40003, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({40003, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({40003, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({40003, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({40003, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({40003, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({40003, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({40003, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({40003, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({40003, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({40003, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({40003, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({40003, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({40003, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({40003, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({40003, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({40003, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({40003, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({40003, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({40003, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({40003, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({40003, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({40003, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({40003, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({40003, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({40003, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({40003, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({40003, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({40003, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({40003, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({40003, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({40003, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({40003, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({40003, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({40003, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({40003, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({40003, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({40003, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return({40004, 1}) -> [{10,1800},{10006,1}];
get_break_attr_return({40004, 2}) -> [{10,3624},{10006,2}];
get_break_attr_return({40004, 3}) -> [{10,5472},{10006,3}];
get_break_attr_return({40004, 4}) -> [{10,7344},{10006,4}];
get_break_attr_return({40004, 5}) -> [{10,9240},{10006,5}];
get_break_attr_return({40004, 6}) -> [{10,11160},{10006,7}];
get_break_attr_return({40004, 7}) -> [{10,13104},{10006,9}];
get_break_attr_return({40004, 8}) -> [{10,15072},{10006,11}];
get_break_attr_return({40004, 9}) -> [{10,17064},{10006,13}];
get_break_attr_return({40004, 10}) -> [{10,19104},{10006,15}];
get_break_attr_return({40004, 11}) -> [{10,21192},{10006,19}];
get_break_attr_return({40004, 12}) -> [{10,23328},{10006,23}];
get_break_attr_return({40004, 13}) -> [{10,25512},{10006,27}];
get_break_attr_return({40004, 14}) -> [{10,27744},{10006,31}];
get_break_attr_return({40004, 15}) -> [{10,30024},{10006,35}];
get_break_attr_return({40004, 16}) -> [{10,32352},{10006,40}];
get_break_attr_return({40004, 17}) -> [{10,34728},{10006,45}];
get_break_attr_return({40004, 18}) -> [{10,37152},{10006,50}];
get_break_attr_return({40004, 19}) -> [{10,39624},{10006,55}];
get_break_attr_return({40004, 20}) -> [{10,42168},{10006,60}];
get_break_attr_return({40004, 21}) -> [{10,44784},{10006,66}];
get_break_attr_return({40004, 22}) -> [{10,47472},{10006,72}];
get_break_attr_return({40004, 23}) -> [{10,50232},{10006,78}];
get_break_attr_return({40004, 24}) -> [{10,53064},{10006,84}];
get_break_attr_return({40004, 25}) -> [{10,55968},{10006,90}];
get_break_attr_return({40004, 26}) -> [{10,58944},{10006,97}];
get_break_attr_return({40004, 27}) -> [{10,61992},{10006,104}];
get_break_attr_return({40004, 28}) -> [{10,65112},{10006,111}];
get_break_attr_return({40004, 29}) -> [{10,68304},{10006,118}];
get_break_attr_return({40004, 30}) -> [{10,71592},{10006,125}];
get_break_attr_return({40004, 31}) -> [{10,74976},{10006,134}];
get_break_attr_return({40004, 32}) -> [{10,78456},{10006,143}];
get_break_attr_return({40004, 33}) -> [{10,82032},{10006,152}];
get_break_attr_return({40004, 34}) -> [{10,85704},{10006,161}];
get_break_attr_return({40004, 35}) -> [{10,89472},{10006,170}];
get_break_attr_return({40004, 36}) -> [{10,93336},{10006,180}];
get_break_attr_return({40004, 37}) -> [{10,97296},{10006,190}];
get_break_attr_return({40004, 38}) -> [{10,101352},{10006,200}];
get_break_attr_return({40004, 39}) -> [{10,105504},{10006,210}];
get_break_attr_return({40004, 40}) -> [{10,109776},{10006,220}];
get_break_attr_return(_)->[].

get_break_skill_return({3, 1}) -> [{10,3000},{10006,10}];
get_break_skill_return({3, 2}) -> [{10,7000},{10006,20}];
get_break_skill_return({3, 3}) -> [{10,12000},{10006,35}];
get_break_skill_return({3, 4}) -> [{10,18000},{10006,55}];
get_break_skill_return({3, 5}) -> [{10,25000},{10006,80}];
get_break_skill_return({3, 6}) -> [{10,33000},{10006,110}];
get_break_skill_return({3, 7}) -> [{10,42000},{10006,145}];
get_break_skill_return({3, 8}) -> [{10,52000},{10006,185}];
get_break_skill_return({2, 1}) -> [{10,3000},{10006,10}];
get_break_skill_return({2, 2}) -> [{10,7000},{10006,20}];
get_break_skill_return({2, 3}) -> [{10,12000},{10006,35}];
get_break_skill_return({2, 4}) -> [{10,18000},{10006,55}];
get_break_skill_return({2, 5}) -> [{10,25000},{10006,80}];
get_break_skill_return({2, 6}) -> [{10,33000},{10006,110}];
get_break_skill_return({2, 7}) -> [{10,42000},{10006,145}];
get_break_skill_return({2, 8}) -> [{10,52000},{10006,185}];
get_break_skill_return({4, 1}) -> [{10,3000},{10006,10}];
get_break_skill_return({4, 2}) -> [{10,7000},{10006,20}];
get_break_skill_return({4, 3}) -> [{10,12000},{10006,35}];
get_break_skill_return({4, 4}) -> [{10,18000},{10006,55}];
get_break_skill_return({4, 5}) -> [{10,25000},{10006,80}];
get_break_skill_return({4, 6}) -> [{10,33000},{10006,110}];
get_break_skill_return({4, 7}) -> [{10,42000},{10006,145}];
get_break_skill_return({4, 8}) -> [{10,52000},{10006,185}];
get_break_skill_return({5, 1}) -> [{10,3000},{10006,10}];
get_break_skill_return({5, 2}) -> [{10,7000},{10006,20}];
get_break_skill_return({5, 3}) -> [{10,12000},{10006,35}];
get_break_skill_return({5, 4}) -> [{10,18000},{10006,55}];
get_break_skill_return({5, 5}) -> [{10,25000},{10006,80}];
get_break_skill_return({5, 6}) -> [{10,33000},{10006,110}];
get_break_skill_return({5, 7}) -> [{10,42000},{10006,145}];
get_break_skill_return({5, 8}) -> [{10,52000},{10006,185}];
get_break_skill_return(_)->[].

get_break_attr_list_combat({10001, 1}) -> [1000101];
get_break_attr_list_combat({10001, 2}) -> [1000102];
get_break_attr_list_combat({10001, 3}) -> [1000103];
get_break_attr_list_combat({10001, 4}) -> [1000104];
get_break_attr_list_combat({10001, 5}) -> [1000105];
get_break_attr_list_combat({10001, 6}) -> [1000106];
get_break_attr_list_combat({10001, 7}) -> [1000107];
get_break_attr_list_combat({10001, 8}) -> [1000108];
get_break_attr_list_combat({10001, 9}) -> [1000109];
get_break_attr_list_combat({10001, 10}) -> [1000110];
get_break_attr_list_combat({10001, 11}) -> [1000111];
get_break_attr_list_combat({10001, 12}) -> [1000112];
get_break_attr_list_combat({10001, 13}) -> [1000113];
get_break_attr_list_combat({10001, 14}) -> [1000114];
get_break_attr_list_combat({10001, 15}) -> [1000115];
get_break_attr_list_combat({10001, 16}) -> [1000116];
get_break_attr_list_combat({10001, 17}) -> [1000117];
get_break_attr_list_combat({10001, 18}) -> [1000118];
get_break_attr_list_combat({10001, 19}) -> [1000119];
get_break_attr_list_combat({10001, 20}) -> [1000120];
get_break_attr_list_combat({10001, 21}) -> [1000121];
get_break_attr_list_combat({10001, 22}) -> [1000122];
get_break_attr_list_combat({10001, 23}) -> [1000123];
get_break_attr_list_combat({10001, 24}) -> [1000124];
get_break_attr_list_combat({10001, 25}) -> [1000125];
get_break_attr_list_combat({10001, 26}) -> [1000126];
get_break_attr_list_combat({10001, 27}) -> [1000127];
get_break_attr_list_combat({10001, 28}) -> [1000128];
get_break_attr_list_combat({10001, 29}) -> [1000129];
get_break_attr_list_combat({10001, 30}) -> [1000130];
get_break_attr_list_combat({10001, 31}) -> [1000131];
get_break_attr_list_combat({10001, 32}) -> [1000132];
get_break_attr_list_combat({10001, 33}) -> [1000133];
get_break_attr_list_combat({10001, 34}) -> [1000134];
get_break_attr_list_combat({10001, 35}) -> [1000135];
get_break_attr_list_combat({10001, 36}) -> [1000136];
get_break_attr_list_combat({10001, 37}) -> [1000137];
get_break_attr_list_combat({10001, 38}) -> [1000138];
get_break_attr_list_combat({10001, 39}) -> [1000139];
get_break_attr_list_combat({10001, 40}) -> [1000140];
get_break_attr_list_combat({10002, 1}) -> [1000201];
get_break_attr_list_combat({10002, 2}) -> [1000202];
get_break_attr_list_combat({10002, 3}) -> [1000203];
get_break_attr_list_combat({10002, 4}) -> [1000204];
get_break_attr_list_combat({10002, 5}) -> [1000205];
get_break_attr_list_combat({10002, 6}) -> [1000206];
get_break_attr_list_combat({10002, 7}) -> [1000207];
get_break_attr_list_combat({10002, 8}) -> [1000208];
get_break_attr_list_combat({10002, 9}) -> [1000209];
get_break_attr_list_combat({10002, 10}) -> [1000210];
get_break_attr_list_combat({10002, 11}) -> [1000211];
get_break_attr_list_combat({10002, 12}) -> [1000212];
get_break_attr_list_combat({10002, 13}) -> [1000213];
get_break_attr_list_combat({10002, 14}) -> [1000214];
get_break_attr_list_combat({10002, 15}) -> [1000215];
get_break_attr_list_combat({10002, 16}) -> [1000216];
get_break_attr_list_combat({10002, 17}) -> [1000217];
get_break_attr_list_combat({10002, 18}) -> [1000218];
get_break_attr_list_combat({10002, 19}) -> [1000219];
get_break_attr_list_combat({10002, 20}) -> [1000220];
get_break_attr_list_combat({10002, 21}) -> [1000221];
get_break_attr_list_combat({10002, 22}) -> [1000222];
get_break_attr_list_combat({10002, 23}) -> [1000223];
get_break_attr_list_combat({10002, 24}) -> [1000224];
get_break_attr_list_combat({10002, 25}) -> [1000225];
get_break_attr_list_combat({10002, 26}) -> [1000226];
get_break_attr_list_combat({10002, 27}) -> [1000227];
get_break_attr_list_combat({10002, 28}) -> [1000228];
get_break_attr_list_combat({10002, 29}) -> [1000229];
get_break_attr_list_combat({10002, 30}) -> [1000230];
get_break_attr_list_combat({10002, 31}) -> [1000231];
get_break_attr_list_combat({10002, 32}) -> [1000232];
get_break_attr_list_combat({10002, 33}) -> [1000233];
get_break_attr_list_combat({10002, 34}) -> [1000234];
get_break_attr_list_combat({10002, 35}) -> [1000235];
get_break_attr_list_combat({10002, 36}) -> [1000236];
get_break_attr_list_combat({10002, 37}) -> [1000237];
get_break_attr_list_combat({10002, 38}) -> [1000238];
get_break_attr_list_combat({10002, 39}) -> [1000239];
get_break_attr_list_combat({10002, 40}) -> [1000240];
get_break_attr_list_combat({10003, 1}) -> [{atk_per,5}];
get_break_attr_list_combat({10003, 2}) -> [{atk_per,10}];
get_break_attr_list_combat({10003, 3}) -> [{atk_per,15}];
get_break_attr_list_combat({10003, 4}) -> [{atk_per,20}];
get_break_attr_list_combat({10003, 5}) -> [{atk_per,25}];
get_break_attr_list_combat({10003, 6}) -> [{atk_per,30}];
get_break_attr_list_combat({10003, 7}) -> [{atk_per,35}];
get_break_attr_list_combat({10003, 8}) -> [{atk_per,40}];
get_break_attr_list_combat({10003, 9}) -> [{atk_per,45}];
get_break_attr_list_combat({10003, 10}) -> [{atk_per,50}];
get_break_attr_list_combat({10003, 11}) -> [{atk_per,55}];
get_break_attr_list_combat({10003, 12}) -> [{atk_per,60}];
get_break_attr_list_combat({10003, 13}) -> [{atk_per,65}];
get_break_attr_list_combat({10003, 14}) -> [{atk_per,70}];
get_break_attr_list_combat({10003, 15}) -> [{atk_per,75}];
get_break_attr_list_combat({10003, 16}) -> [{atk_per,80}];
get_break_attr_list_combat({10003, 17}) -> [{atk_per,85}];
get_break_attr_list_combat({10003, 18}) -> [{atk_per,90}];
get_break_attr_list_combat({10003, 19}) -> [{atk_per,95}];
get_break_attr_list_combat({10003, 20}) -> [{atk_per,100}];
get_break_attr_list_combat({10003, 21}) -> [{atk_per,105}];
get_break_attr_list_combat({10003, 22}) -> [{atk_per,110}];
get_break_attr_list_combat({10003, 23}) -> [{atk_per,115}];
get_break_attr_list_combat({10003, 24}) -> [{atk_per,120}];
get_break_attr_list_combat({10003, 25}) -> [{atk_per,125}];
get_break_attr_list_combat({10003, 26}) -> [{atk_per,130}];
get_break_attr_list_combat({10003, 27}) -> [{atk_per,135}];
get_break_attr_list_combat({10003, 28}) -> [{atk_per,140}];
get_break_attr_list_combat({10003, 29}) -> [{atk_per,145}];
get_break_attr_list_combat({10003, 30}) -> [{atk_per,150}];
get_break_attr_list_combat({10003, 31}) -> [{atk_per,155}];
get_break_attr_list_combat({10003, 32}) -> [{atk_per,160}];
get_break_attr_list_combat({10003, 33}) -> [{atk_per,165}];
get_break_attr_list_combat({10003, 34}) -> [{atk_per,170}];
get_break_attr_list_combat({10003, 35}) -> [{atk_per,175}];
get_break_attr_list_combat({10003, 36}) -> [{atk_per,180}];
get_break_attr_list_combat({10003, 37}) -> [{atk_per,185}];
get_break_attr_list_combat({10003, 38}) -> [{atk_per,190}];
get_break_attr_list_combat({10003, 39}) -> [{atk_per,195}];
get_break_attr_list_combat({10003, 40}) -> [{atk_per,200}];
get_break_attr_list_combat({10004, 1}) -> [{crit_ratio,5}];
get_break_attr_list_combat({10004, 2}) -> [{crit_ratio,10}];
get_break_attr_list_combat({10004, 3}) -> [{crit_ratio,15}];
get_break_attr_list_combat({10004, 4}) -> [{crit_ratio,20}];
get_break_attr_list_combat({10004, 5}) -> [{crit_ratio,25}];
get_break_attr_list_combat({10004, 6}) -> [{crit_ratio,30}];
get_break_attr_list_combat({10004, 7}) -> [{crit_ratio,35}];
get_break_attr_list_combat({10004, 8}) -> [{crit_ratio,40}];
get_break_attr_list_combat({10004, 9}) -> [{crit_ratio,45}];
get_break_attr_list_combat({10004, 10}) -> [{crit_ratio,50}];
get_break_attr_list_combat({10004, 11}) -> [{crit_ratio,55}];
get_break_attr_list_combat({10004, 12}) -> [{crit_ratio,60}];
get_break_attr_list_combat({10004, 13}) -> [{crit_ratio,65}];
get_break_attr_list_combat({10004, 14}) -> [{crit_ratio,70}];
get_break_attr_list_combat({10004, 15}) -> [{crit_ratio,75}];
get_break_attr_list_combat({10004, 16}) -> [{crit_ratio,80}];
get_break_attr_list_combat({10004, 17}) -> [{crit_ratio,85}];
get_break_attr_list_combat({10004, 18}) -> [{crit_ratio,90}];
get_break_attr_list_combat({10004, 19}) -> [{crit_ratio,95}];
get_break_attr_list_combat({10004, 20}) -> [{crit_ratio,100}];
get_break_attr_list_combat({10004, 21}) -> [{crit_ratio,105}];
get_break_attr_list_combat({10004, 22}) -> [{crit_ratio,110}];
get_break_attr_list_combat({10004, 23}) -> [{crit_ratio,115}];
get_break_attr_list_combat({10004, 24}) -> [{crit_ratio,120}];
get_break_attr_list_combat({10004, 25}) -> [{crit_ratio,125}];
get_break_attr_list_combat({10004, 26}) -> [{crit_ratio,130}];
get_break_attr_list_combat({10004, 27}) -> [{crit_ratio,135}];
get_break_attr_list_combat({10004, 28}) -> [{crit_ratio,140}];
get_break_attr_list_combat({10004, 29}) -> [{crit_ratio,145}];
get_break_attr_list_combat({10004, 30}) -> [{crit_ratio,150}];
get_break_attr_list_combat({10004, 31}) -> [{crit_ratio,155}];
get_break_attr_list_combat({10004, 32}) -> [{crit_ratio,160}];
get_break_attr_list_combat({10004, 33}) -> [{crit_ratio,165}];
get_break_attr_list_combat({10004, 34}) -> [{crit_ratio,170}];
get_break_attr_list_combat({10004, 35}) -> [{crit_ratio,175}];
get_break_attr_list_combat({10004, 36}) -> [{crit_ratio,180}];
get_break_attr_list_combat({10004, 37}) -> [{crit_ratio,185}];
get_break_attr_list_combat({10004, 38}) -> [{crit_ratio,190}];
get_break_attr_list_combat({10004, 39}) -> [{crit_ratio,195}];
get_break_attr_list_combat({10004, 40}) -> [{crit_ratio,200}];
get_break_attr_list_combat({20001, 1}) -> [1000101];
get_break_attr_list_combat({20001, 2}) -> [1000102];
get_break_attr_list_combat({20001, 3}) -> [1000103];
get_break_attr_list_combat({20001, 4}) -> [1000104];
get_break_attr_list_combat({20001, 5}) -> [1000105];
get_break_attr_list_combat({20001, 6}) -> [1000106];
get_break_attr_list_combat({20001, 7}) -> [1000107];
get_break_attr_list_combat({20001, 8}) -> [1000108];
get_break_attr_list_combat({20001, 9}) -> [1000109];
get_break_attr_list_combat({20001, 10}) -> [1000110];
get_break_attr_list_combat({20001, 11}) -> [1000111];
get_break_attr_list_combat({20001, 12}) -> [1000112];
get_break_attr_list_combat({20001, 13}) -> [1000113];
get_break_attr_list_combat({20001, 14}) -> [1000114];
get_break_attr_list_combat({20001, 15}) -> [1000115];
get_break_attr_list_combat({20001, 16}) -> [1000116];
get_break_attr_list_combat({20001, 17}) -> [1000117];
get_break_attr_list_combat({20001, 18}) -> [1000118];
get_break_attr_list_combat({20001, 19}) -> [1000119];
get_break_attr_list_combat({20001, 20}) -> [1000120];
get_break_attr_list_combat({20001, 21}) -> [1000121];
get_break_attr_list_combat({20001, 22}) -> [1000122];
get_break_attr_list_combat({20001, 23}) -> [1000123];
get_break_attr_list_combat({20001, 24}) -> [1000124];
get_break_attr_list_combat({20001, 25}) -> [1000125];
get_break_attr_list_combat({20001, 26}) -> [1000126];
get_break_attr_list_combat({20001, 27}) -> [1000127];
get_break_attr_list_combat({20001, 28}) -> [1000128];
get_break_attr_list_combat({20001, 29}) -> [1000129];
get_break_attr_list_combat({20001, 30}) -> [1000130];
get_break_attr_list_combat({20001, 31}) -> [1000131];
get_break_attr_list_combat({20001, 32}) -> [1000132];
get_break_attr_list_combat({20001, 33}) -> [1000133];
get_break_attr_list_combat({20001, 34}) -> [1000134];
get_break_attr_list_combat({20001, 35}) -> [1000135];
get_break_attr_list_combat({20001, 36}) -> [1000136];
get_break_attr_list_combat({20001, 37}) -> [1000137];
get_break_attr_list_combat({20001, 38}) -> [1000138];
get_break_attr_list_combat({20001, 39}) -> [1000139];
get_break_attr_list_combat({20001, 40}) -> [1000140];
get_break_attr_list_combat({20002, 1}) -> [1000201];
get_break_attr_list_combat({20002, 2}) -> [1000202];
get_break_attr_list_combat({20002, 3}) -> [1000203];
get_break_attr_list_combat({20002, 4}) -> [1000204];
get_break_attr_list_combat({20002, 5}) -> [1000205];
get_break_attr_list_combat({20002, 6}) -> [1000206];
get_break_attr_list_combat({20002, 7}) -> [1000207];
get_break_attr_list_combat({20002, 8}) -> [1000208];
get_break_attr_list_combat({20002, 9}) -> [1000209];
get_break_attr_list_combat({20002, 10}) -> [1000210];
get_break_attr_list_combat({20002, 11}) -> [1000211];
get_break_attr_list_combat({20002, 12}) -> [1000212];
get_break_attr_list_combat({20002, 13}) -> [1000213];
get_break_attr_list_combat({20002, 14}) -> [1000214];
get_break_attr_list_combat({20002, 15}) -> [1000215];
get_break_attr_list_combat({20002, 16}) -> [1000216];
get_break_attr_list_combat({20002, 17}) -> [1000217];
get_break_attr_list_combat({20002, 18}) -> [1000218];
get_break_attr_list_combat({20002, 19}) -> [1000219];
get_break_attr_list_combat({20002, 20}) -> [1000220];
get_break_attr_list_combat({20002, 21}) -> [1000221];
get_break_attr_list_combat({20002, 22}) -> [1000222];
get_break_attr_list_combat({20002, 23}) -> [1000223];
get_break_attr_list_combat({20002, 24}) -> [1000224];
get_break_attr_list_combat({20002, 25}) -> [1000225];
get_break_attr_list_combat({20002, 26}) -> [1000226];
get_break_attr_list_combat({20002, 27}) -> [1000227];
get_break_attr_list_combat({20002, 28}) -> [1000228];
get_break_attr_list_combat({20002, 29}) -> [1000229];
get_break_attr_list_combat({20002, 30}) -> [1000230];
get_break_attr_list_combat({20002, 31}) -> [1000231];
get_break_attr_list_combat({20002, 32}) -> [1000232];
get_break_attr_list_combat({20002, 33}) -> [1000233];
get_break_attr_list_combat({20002, 34}) -> [1000234];
get_break_attr_list_combat({20002, 35}) -> [1000235];
get_break_attr_list_combat({20002, 36}) -> [1000236];
get_break_attr_list_combat({20002, 37}) -> [1000237];
get_break_attr_list_combat({20002, 38}) -> [1000238];
get_break_attr_list_combat({20002, 39}) -> [1000239];
get_break_attr_list_combat({20002, 40}) -> [1000240];
get_break_attr_list_combat({20003, 1}) -> [{atk_per,5}];
get_break_attr_list_combat({20003, 2}) -> [{atk_per,10}];
get_break_attr_list_combat({20003, 3}) -> [{atk_per,15}];
get_break_attr_list_combat({20003, 4}) -> [{atk_per,20}];
get_break_attr_list_combat({20003, 5}) -> [{atk_per,25}];
get_break_attr_list_combat({20003, 6}) -> [{atk_per,30}];
get_break_attr_list_combat({20003, 7}) -> [{atk_per,35}];
get_break_attr_list_combat({20003, 8}) -> [{atk_per,40}];
get_break_attr_list_combat({20003, 9}) -> [{atk_per,45}];
get_break_attr_list_combat({20003, 10}) -> [{atk_per,50}];
get_break_attr_list_combat({20003, 11}) -> [{atk_per,55}];
get_break_attr_list_combat({20003, 12}) -> [{atk_per,60}];
get_break_attr_list_combat({20003, 13}) -> [{atk_per,65}];
get_break_attr_list_combat({20003, 14}) -> [{atk_per,70}];
get_break_attr_list_combat({20003, 15}) -> [{atk_per,75}];
get_break_attr_list_combat({20003, 16}) -> [{atk_per,80}];
get_break_attr_list_combat({20003, 17}) -> [{atk_per,85}];
get_break_attr_list_combat({20003, 18}) -> [{atk_per,90}];
get_break_attr_list_combat({20003, 19}) -> [{atk_per,95}];
get_break_attr_list_combat({20003, 20}) -> [{atk_per,100}];
get_break_attr_list_combat({20003, 21}) -> [{atk_per,105}];
get_break_attr_list_combat({20003, 22}) -> [{atk_per,110}];
get_break_attr_list_combat({20003, 23}) -> [{atk_per,115}];
get_break_attr_list_combat({20003, 24}) -> [{atk_per,120}];
get_break_attr_list_combat({20003, 25}) -> [{atk_per,125}];
get_break_attr_list_combat({20003, 26}) -> [{atk_per,130}];
get_break_attr_list_combat({20003, 27}) -> [{atk_per,135}];
get_break_attr_list_combat({20003, 28}) -> [{atk_per,140}];
get_break_attr_list_combat({20003, 29}) -> [{atk_per,145}];
get_break_attr_list_combat({20003, 30}) -> [{atk_per,150}];
get_break_attr_list_combat({20003, 31}) -> [{atk_per,155}];
get_break_attr_list_combat({20003, 32}) -> [{atk_per,160}];
get_break_attr_list_combat({20003, 33}) -> [{atk_per,165}];
get_break_attr_list_combat({20003, 34}) -> [{atk_per,170}];
get_break_attr_list_combat({20003, 35}) -> [{atk_per,175}];
get_break_attr_list_combat({20003, 36}) -> [{atk_per,180}];
get_break_attr_list_combat({20003, 37}) -> [{atk_per,185}];
get_break_attr_list_combat({20003, 38}) -> [{atk_per,190}];
get_break_attr_list_combat({20003, 39}) -> [{atk_per,195}];
get_break_attr_list_combat({20003, 40}) -> [{atk_per,200}];
get_break_attr_list_combat({20004, 1}) -> [{crit_rate,3}];
get_break_attr_list_combat({20004, 2}) -> [{crit_rate,6}];
get_break_attr_list_combat({20004, 3}) -> [{crit_rate,9}];
get_break_attr_list_combat({20004, 4}) -> [{crit_rate,12}];
get_break_attr_list_combat({20004, 5}) -> [{crit_rate,15}];
get_break_attr_list_combat({20004, 6}) -> [{crit_rate,18}];
get_break_attr_list_combat({20004, 7}) -> [{crit_rate,21}];
get_break_attr_list_combat({20004, 8}) -> [{crit_rate,24}];
get_break_attr_list_combat({20004, 9}) -> [{crit_rate,27}];
get_break_attr_list_combat({20004, 10}) -> [{crit_rate,30}];
get_break_attr_list_combat({20004, 11}) -> [{crit_rate,33}];
get_break_attr_list_combat({20004, 12}) -> [{crit_rate,36}];
get_break_attr_list_combat({20004, 13}) -> [{crit_rate,39}];
get_break_attr_list_combat({20004, 14}) -> [{crit_rate,42}];
get_break_attr_list_combat({20004, 15}) -> [{crit_rate,45}];
get_break_attr_list_combat({20004, 16}) -> [{crit_rate,48}];
get_break_attr_list_combat({20004, 17}) -> [{crit_rate,51}];
get_break_attr_list_combat({20004, 18}) -> [{crit_rate,54}];
get_break_attr_list_combat({20004, 19}) -> [{crit_rate,57}];
get_break_attr_list_combat({20004, 20}) -> [{crit_rate,60}];
get_break_attr_list_combat({20004, 21}) -> [{crit_rate,63}];
get_break_attr_list_combat({20004, 22}) -> [{crit_rate,66}];
get_break_attr_list_combat({20004, 23}) -> [{crit_rate,69}];
get_break_attr_list_combat({20004, 24}) -> [{crit_rate,72}];
get_break_attr_list_combat({20004, 25}) -> [{crit_rate,75}];
get_break_attr_list_combat({20004, 26}) -> [{crit_rate,78}];
get_break_attr_list_combat({20004, 27}) -> [{crit_rate,81}];
get_break_attr_list_combat({20004, 28}) -> [{crit_rate,84}];
get_break_attr_list_combat({20004, 29}) -> [{crit_rate,87}];
get_break_attr_list_combat({20004, 30}) -> [{crit_rate,90}];
get_break_attr_list_combat({20004, 31}) -> [{crit_rate,93}];
get_break_attr_list_combat({20004, 32}) -> [{crit_rate,96}];
get_break_attr_list_combat({20004, 33}) -> [{crit_rate,99}];
get_break_attr_list_combat({20004, 34}) -> [{crit_rate,102}];
get_break_attr_list_combat({20004, 35}) -> [{crit_rate,105}];
get_break_attr_list_combat({20004, 36}) -> [{crit_rate,108}];
get_break_attr_list_combat({20004, 37}) -> [{crit_rate,111}];
get_break_attr_list_combat({20004, 38}) -> [{crit_rate,114}];
get_break_attr_list_combat({20004, 39}) -> [{crit_rate,117}];
get_break_attr_list_combat({20004, 40}) -> [{crit_rate,120}];
get_break_attr_list_combat({30001, 1}) -> [1000301];
get_break_attr_list_combat({30001, 2}) -> [1000302];
get_break_attr_list_combat({30001, 3}) -> [1000303];
get_break_attr_list_combat({30001, 4}) -> [1000304];
get_break_attr_list_combat({30001, 5}) -> [1000305];
get_break_attr_list_combat({30001, 6}) -> [1000306];
get_break_attr_list_combat({30001, 7}) -> [1000307];
get_break_attr_list_combat({30001, 8}) -> [1000308];
get_break_attr_list_combat({30001, 9}) -> [1000309];
get_break_attr_list_combat({30001, 10}) -> [1000310];
get_break_attr_list_combat({30001, 11}) -> [1000311];
get_break_attr_list_combat({30001, 12}) -> [1000312];
get_break_attr_list_combat({30001, 13}) -> [1000313];
get_break_attr_list_combat({30001, 14}) -> [1000314];
get_break_attr_list_combat({30001, 15}) -> [1000315];
get_break_attr_list_combat({30001, 16}) -> [1000316];
get_break_attr_list_combat({30001, 17}) -> [1000317];
get_break_attr_list_combat({30001, 18}) -> [1000318];
get_break_attr_list_combat({30001, 19}) -> [1000319];
get_break_attr_list_combat({30001, 20}) -> [1000320];
get_break_attr_list_combat({30001, 21}) -> [1000321];
get_break_attr_list_combat({30001, 22}) -> [1000322];
get_break_attr_list_combat({30001, 23}) -> [1000323];
get_break_attr_list_combat({30001, 24}) -> [1000324];
get_break_attr_list_combat({30001, 25}) -> [1000325];
get_break_attr_list_combat({30001, 26}) -> [1000326];
get_break_attr_list_combat({30001, 27}) -> [1000327];
get_break_attr_list_combat({30001, 28}) -> [1000328];
get_break_attr_list_combat({30001, 29}) -> [1000329];
get_break_attr_list_combat({30001, 30}) -> [1000330];
get_break_attr_list_combat({30001, 31}) -> [1000331];
get_break_attr_list_combat({30001, 32}) -> [1000332];
get_break_attr_list_combat({30001, 33}) -> [1000333];
get_break_attr_list_combat({30001, 34}) -> [1000334];
get_break_attr_list_combat({30001, 35}) -> [1000335];
get_break_attr_list_combat({30001, 36}) -> [1000336];
get_break_attr_list_combat({30001, 37}) -> [1000337];
get_break_attr_list_combat({30001, 38}) -> [1000338];
get_break_attr_list_combat({30001, 39}) -> [1000339];
get_break_attr_list_combat({30001, 40}) -> [1000340];
get_break_attr_list_combat({30002, 1}) -> [1000401];
get_break_attr_list_combat({30002, 2}) -> [1000402];
get_break_attr_list_combat({30002, 3}) -> [1000403];
get_break_attr_list_combat({30002, 4}) -> [1000404];
get_break_attr_list_combat({30002, 5}) -> [1000405];
get_break_attr_list_combat({30002, 6}) -> [1000406];
get_break_attr_list_combat({30002, 7}) -> [1000407];
get_break_attr_list_combat({30002, 8}) -> [1000408];
get_break_attr_list_combat({30002, 9}) -> [1000409];
get_break_attr_list_combat({30002, 10}) -> [1000410];
get_break_attr_list_combat({30002, 11}) -> [1000411];
get_break_attr_list_combat({30002, 12}) -> [1000412];
get_break_attr_list_combat({30002, 13}) -> [1000413];
get_break_attr_list_combat({30002, 14}) -> [1000414];
get_break_attr_list_combat({30002, 15}) -> [1000415];
get_break_attr_list_combat({30002, 16}) -> [1000416];
get_break_attr_list_combat({30002, 17}) -> [1000417];
get_break_attr_list_combat({30002, 18}) -> [1000418];
get_break_attr_list_combat({30002, 19}) -> [1000419];
get_break_attr_list_combat({30002, 20}) -> [1000420];
get_break_attr_list_combat({30002, 21}) -> [1000421];
get_break_attr_list_combat({30002, 22}) -> [1000422];
get_break_attr_list_combat({30002, 23}) -> [1000423];
get_break_attr_list_combat({30002, 24}) -> [1000424];
get_break_attr_list_combat({30002, 25}) -> [1000425];
get_break_attr_list_combat({30002, 26}) -> [1000426];
get_break_attr_list_combat({30002, 27}) -> [1000427];
get_break_attr_list_combat({30002, 28}) -> [1000428];
get_break_attr_list_combat({30002, 29}) -> [1000429];
get_break_attr_list_combat({30002, 30}) -> [1000430];
get_break_attr_list_combat({30002, 31}) -> [1000431];
get_break_attr_list_combat({30002, 32}) -> [1000432];
get_break_attr_list_combat({30002, 33}) -> [1000433];
get_break_attr_list_combat({30002, 34}) -> [1000434];
get_break_attr_list_combat({30002, 35}) -> [1000435];
get_break_attr_list_combat({30002, 36}) -> [1000436];
get_break_attr_list_combat({30002, 37}) -> [1000437];
get_break_attr_list_combat({30002, 38}) -> [1000438];
get_break_attr_list_combat({30002, 39}) -> [1000439];
get_break_attr_list_combat({30002, 40}) -> [1000440];
get_break_attr_list_combat({30003, 1}) -> [{hp_max_per,5}];
get_break_attr_list_combat({30003, 2}) -> [{hp_max_per,10}];
get_break_attr_list_combat({30003, 3}) -> [{hp_max_per,15}];
get_break_attr_list_combat({30003, 4}) -> [{hp_max_per,20}];
get_break_attr_list_combat({30003, 5}) -> [{hp_max_per,25}];
get_break_attr_list_combat({30003, 6}) -> [{hp_max_per,30}];
get_break_attr_list_combat({30003, 7}) -> [{hp_max_per,35}];
get_break_attr_list_combat({30003, 8}) -> [{hp_max_per,40}];
get_break_attr_list_combat({30003, 9}) -> [{hp_max_per,45}];
get_break_attr_list_combat({30003, 10}) -> [{hp_max_per,50}];
get_break_attr_list_combat({30003, 11}) -> [{hp_max_per,55}];
get_break_attr_list_combat({30003, 12}) -> [{hp_max_per,60}];
get_break_attr_list_combat({30003, 13}) -> [{hp_max_per,65}];
get_break_attr_list_combat({30003, 14}) -> [{hp_max_per,70}];
get_break_attr_list_combat({30003, 15}) -> [{hp_max_per,75}];
get_break_attr_list_combat({30003, 16}) -> [{hp_max_per,80}];
get_break_attr_list_combat({30003, 17}) -> [{hp_max_per,85}];
get_break_attr_list_combat({30003, 18}) -> [{hp_max_per,90}];
get_break_attr_list_combat({30003, 19}) -> [{hp_max_per,95}];
get_break_attr_list_combat({30003, 20}) -> [{hp_max_per,100}];
get_break_attr_list_combat({30003, 21}) -> [{hp_max_per,105}];
get_break_attr_list_combat({30003, 22}) -> [{hp_max_per,110}];
get_break_attr_list_combat({30003, 23}) -> [{hp_max_per,115}];
get_break_attr_list_combat({30003, 24}) -> [{hp_max_per,120}];
get_break_attr_list_combat({30003, 25}) -> [{hp_max_per,125}];
get_break_attr_list_combat({30003, 26}) -> [{hp_max_per,130}];
get_break_attr_list_combat({30003, 27}) -> [{hp_max_per,135}];
get_break_attr_list_combat({30003, 28}) -> [{hp_max_per,140}];
get_break_attr_list_combat({30003, 29}) -> [{hp_max_per,145}];
get_break_attr_list_combat({30003, 30}) -> [{hp_max_per,150}];
get_break_attr_list_combat({30003, 31}) -> [{hp_max_per,155}];
get_break_attr_list_combat({30003, 32}) -> [{hp_max_per,160}];
get_break_attr_list_combat({30003, 33}) -> [{hp_max_per,165}];
get_break_attr_list_combat({30003, 34}) -> [{hp_max_per,170}];
get_break_attr_list_combat({30003, 35}) -> [{hp_max_per,175}];
get_break_attr_list_combat({30003, 36}) -> [{hp_max_per,180}];
get_break_attr_list_combat({30003, 37}) -> [{hp_max_per,185}];
get_break_attr_list_combat({30003, 38}) -> [{hp_max_per,190}];
get_break_attr_list_combat({30003, 39}) -> [{hp_max_per,195}];
get_break_attr_list_combat({30003, 40}) -> [{hp_max_per,200}];
get_break_attr_list_combat({30004, 1}) -> [{tenacity,3}];
get_break_attr_list_combat({30004, 2}) -> [{tenacity,6}];
get_break_attr_list_combat({30004, 3}) -> [{tenacity,9}];
get_break_attr_list_combat({30004, 4}) -> [{tenacity,12}];
get_break_attr_list_combat({30004, 5}) -> [{tenacity,15}];
get_break_attr_list_combat({30004, 6}) -> [{tenacity,18}];
get_break_attr_list_combat({30004, 7}) -> [{tenacity,21}];
get_break_attr_list_combat({30004, 8}) -> [{tenacity,24}];
get_break_attr_list_combat({30004, 9}) -> [{tenacity,27}];
get_break_attr_list_combat({30004, 10}) -> [{tenacity,30}];
get_break_attr_list_combat({30004, 11}) -> [{tenacity,33}];
get_break_attr_list_combat({30004, 12}) -> [{tenacity,36}];
get_break_attr_list_combat({30004, 13}) -> [{tenacity,39}];
get_break_attr_list_combat({30004, 14}) -> [{tenacity,42}];
get_break_attr_list_combat({30004, 15}) -> [{tenacity,45}];
get_break_attr_list_combat({30004, 16}) -> [{tenacity,48}];
get_break_attr_list_combat({30004, 17}) -> [{tenacity,51}];
get_break_attr_list_combat({30004, 18}) -> [{tenacity,54}];
get_break_attr_list_combat({30004, 19}) -> [{tenacity,57}];
get_break_attr_list_combat({30004, 20}) -> [{tenacity,60}];
get_break_attr_list_combat({30004, 21}) -> [{tenacity,63}];
get_break_attr_list_combat({30004, 22}) -> [{tenacity,66}];
get_break_attr_list_combat({30004, 23}) -> [{tenacity,69}];
get_break_attr_list_combat({30004, 24}) -> [{tenacity,72}];
get_break_attr_list_combat({30004, 25}) -> [{tenacity,75}];
get_break_attr_list_combat({30004, 26}) -> [{tenacity,78}];
get_break_attr_list_combat({30004, 27}) -> [{tenacity,81}];
get_break_attr_list_combat({30004, 28}) -> [{tenacity,84}];
get_break_attr_list_combat({30004, 29}) -> [{tenacity,87}];
get_break_attr_list_combat({30004, 30}) -> [{tenacity,90}];
get_break_attr_list_combat({30004, 31}) -> [{tenacity,93}];
get_break_attr_list_combat({30004, 32}) -> [{tenacity,96}];
get_break_attr_list_combat({30004, 33}) -> [{tenacity,99}];
get_break_attr_list_combat({30004, 34}) -> [{tenacity,102}];
get_break_attr_list_combat({30004, 35}) -> [{tenacity,105}];
get_break_attr_list_combat({30004, 36}) -> [{tenacity,108}];
get_break_attr_list_combat({30004, 37}) -> [{tenacity,111}];
get_break_attr_list_combat({30004, 38}) -> [{tenacity,114}];
get_break_attr_list_combat({30004, 39}) -> [{tenacity,117}];
get_break_attr_list_combat({30004, 40}) -> [{tenacity,120}];
get_break_attr_list_combat({40001, 1}) -> [1000301];
get_break_attr_list_combat({40001, 2}) -> [1000302];
get_break_attr_list_combat({40001, 3}) -> [1000303];
get_break_attr_list_combat({40001, 4}) -> [1000304];
get_break_attr_list_combat({40001, 5}) -> [1000305];
get_break_attr_list_combat({40001, 6}) -> [1000306];
get_break_attr_list_combat({40001, 7}) -> [1000307];
get_break_attr_list_combat({40001, 8}) -> [1000308];
get_break_attr_list_combat({40001, 9}) -> [1000309];
get_break_attr_list_combat({40001, 10}) -> [1000310];
get_break_attr_list_combat({40001, 11}) -> [1000311];
get_break_attr_list_combat({40001, 12}) -> [1000312];
get_break_attr_list_combat({40001, 13}) -> [1000313];
get_break_attr_list_combat({40001, 14}) -> [1000314];
get_break_attr_list_combat({40001, 15}) -> [1000315];
get_break_attr_list_combat({40001, 16}) -> [1000316];
get_break_attr_list_combat({40001, 17}) -> [1000317];
get_break_attr_list_combat({40001, 18}) -> [1000318];
get_break_attr_list_combat({40001, 19}) -> [1000319];
get_break_attr_list_combat({40001, 20}) -> [1000320];
get_break_attr_list_combat({40001, 21}) -> [1000321];
get_break_attr_list_combat({40001, 22}) -> [1000322];
get_break_attr_list_combat({40001, 23}) -> [1000323];
get_break_attr_list_combat({40001, 24}) -> [1000324];
get_break_attr_list_combat({40001, 25}) -> [1000325];
get_break_attr_list_combat({40001, 26}) -> [1000326];
get_break_attr_list_combat({40001, 27}) -> [1000327];
get_break_attr_list_combat({40001, 28}) -> [1000328];
get_break_attr_list_combat({40001, 29}) -> [1000329];
get_break_attr_list_combat({40001, 30}) -> [1000330];
get_break_attr_list_combat({40001, 31}) -> [1000331];
get_break_attr_list_combat({40001, 32}) -> [1000332];
get_break_attr_list_combat({40001, 33}) -> [1000333];
get_break_attr_list_combat({40001, 34}) -> [1000334];
get_break_attr_list_combat({40001, 35}) -> [1000335];
get_break_attr_list_combat({40001, 36}) -> [1000336];
get_break_attr_list_combat({40001, 37}) -> [1000337];
get_break_attr_list_combat({40001, 38}) -> [1000338];
get_break_attr_list_combat({40001, 39}) -> [1000339];
get_break_attr_list_combat({40001, 40}) -> [1000340];
get_break_attr_list_combat({40002, 1}) -> [1000401];
get_break_attr_list_combat({40002, 2}) -> [1000402];
get_break_attr_list_combat({40002, 3}) -> [1000403];
get_break_attr_list_combat({40002, 4}) -> [1000404];
get_break_attr_list_combat({40002, 5}) -> [1000405];
get_break_attr_list_combat({40002, 6}) -> [1000406];
get_break_attr_list_combat({40002, 7}) -> [1000407];
get_break_attr_list_combat({40002, 8}) -> [1000408];
get_break_attr_list_combat({40002, 9}) -> [1000409];
get_break_attr_list_combat({40002, 10}) -> [1000410];
get_break_attr_list_combat({40002, 11}) -> [1000411];
get_break_attr_list_combat({40002, 12}) -> [1000412];
get_break_attr_list_combat({40002, 13}) -> [1000413];
get_break_attr_list_combat({40002, 14}) -> [1000414];
get_break_attr_list_combat({40002, 15}) -> [1000415];
get_break_attr_list_combat({40002, 16}) -> [1000416];
get_break_attr_list_combat({40002, 17}) -> [1000417];
get_break_attr_list_combat({40002, 18}) -> [1000418];
get_break_attr_list_combat({40002, 19}) -> [1000419];
get_break_attr_list_combat({40002, 20}) -> [1000420];
get_break_attr_list_combat({40002, 21}) -> [1000421];
get_break_attr_list_combat({40002, 22}) -> [1000422];
get_break_attr_list_combat({40002, 23}) -> [1000423];
get_break_attr_list_combat({40002, 24}) -> [1000424];
get_break_attr_list_combat({40002, 25}) -> [1000425];
get_break_attr_list_combat({40002, 26}) -> [1000426];
get_break_attr_list_combat({40002, 27}) -> [1000427];
get_break_attr_list_combat({40002, 28}) -> [1000428];
get_break_attr_list_combat({40002, 29}) -> [1000429];
get_break_attr_list_combat({40002, 30}) -> [1000430];
get_break_attr_list_combat({40002, 31}) -> [1000431];
get_break_attr_list_combat({40002, 32}) -> [1000432];
get_break_attr_list_combat({40002, 33}) -> [1000433];
get_break_attr_list_combat({40002, 34}) -> [1000434];
get_break_attr_list_combat({40002, 35}) -> [1000435];
get_break_attr_list_combat({40002, 36}) -> [1000436];
get_break_attr_list_combat({40002, 37}) -> [1000437];
get_break_attr_list_combat({40002, 38}) -> [1000438];
get_break_attr_list_combat({40002, 39}) -> [1000439];
get_break_attr_list_combat({40002, 40}) -> [1000440];
get_break_attr_list_combat({40003, 1}) -> [{hp_max_per,5}];
get_break_attr_list_combat({40003, 2}) -> [{hp_max_per,10}];
get_break_attr_list_combat({40003, 3}) -> [{hp_max_per,15}];
get_break_attr_list_combat({40003, 4}) -> [{hp_max_per,20}];
get_break_attr_list_combat({40003, 5}) -> [{hp_max_per,25}];
get_break_attr_list_combat({40003, 6}) -> [{hp_max_per,30}];
get_break_attr_list_combat({40003, 7}) -> [{hp_max_per,35}];
get_break_attr_list_combat({40003, 8}) -> [{hp_max_per,40}];
get_break_attr_list_combat({40003, 9}) -> [{hp_max_per,45}];
get_break_attr_list_combat({40003, 10}) -> [{hp_max_per,50}];
get_break_attr_list_combat({40003, 11}) -> [{hp_max_per,55}];
get_break_attr_list_combat({40003, 12}) -> [{hp_max_per,60}];
get_break_attr_list_combat({40003, 13}) -> [{hp_max_per,65}];
get_break_attr_list_combat({40003, 14}) -> [{hp_max_per,70}];
get_break_attr_list_combat({40003, 15}) -> [{hp_max_per,75}];
get_break_attr_list_combat({40003, 16}) -> [{hp_max_per,80}];
get_break_attr_list_combat({40003, 17}) -> [{hp_max_per,85}];
get_break_attr_list_combat({40003, 18}) -> [{hp_max_per,90}];
get_break_attr_list_combat({40003, 19}) -> [{hp_max_per,95}];
get_break_attr_list_combat({40003, 20}) -> [{hp_max_per,100}];
get_break_attr_list_combat({40003, 21}) -> [{hp_max_per,105}];
get_break_attr_list_combat({40003, 22}) -> [{hp_max_per,110}];
get_break_attr_list_combat({40003, 23}) -> [{hp_max_per,115}];
get_break_attr_list_combat({40003, 24}) -> [{hp_max_per,120}];
get_break_attr_list_combat({40003, 25}) -> [{hp_max_per,125}];
get_break_attr_list_combat({40003, 26}) -> [{hp_max_per,130}];
get_break_attr_list_combat({40003, 27}) -> [{hp_max_per,135}];
get_break_attr_list_combat({40003, 28}) -> [{hp_max_per,140}];
get_break_attr_list_combat({40003, 29}) -> [{hp_max_per,145}];
get_break_attr_list_combat({40003, 30}) -> [{hp_max_per,150}];
get_break_attr_list_combat({40003, 31}) -> [{hp_max_per,155}];
get_break_attr_list_combat({40003, 32}) -> [{hp_max_per,160}];
get_break_attr_list_combat({40003, 33}) -> [{hp_max_per,165}];
get_break_attr_list_combat({40003, 34}) -> [{hp_max_per,170}];
get_break_attr_list_combat({40003, 35}) -> [{hp_max_per,175}];
get_break_attr_list_combat({40003, 36}) -> [{hp_max_per,180}];
get_break_attr_list_combat({40003, 37}) -> [{hp_max_per,185}];
get_break_attr_list_combat({40003, 38}) -> [{hp_max_per,190}];
get_break_attr_list_combat({40003, 39}) -> [{hp_max_per,195}];
get_break_attr_list_combat({40003, 40}) -> [{hp_max_per,200}];
get_break_attr_list_combat({40004, 1}) -> [{cure,5}];
get_break_attr_list_combat({40004, 2}) -> [{cure,10}];
get_break_attr_list_combat({40004, 3}) -> [{cure,15}];
get_break_attr_list_combat({40004, 4}) -> [{cure,20}];
get_break_attr_list_combat({40004, 5}) -> [{cure,25}];
get_break_attr_list_combat({40004, 6}) -> [{cure,30}];
get_break_attr_list_combat({40004, 7}) -> [{cure,35}];
get_break_attr_list_combat({40004, 8}) -> [{cure,40}];
get_break_attr_list_combat({40004, 9}) -> [{cure,45}];
get_break_attr_list_combat({40004, 10}) -> [{cure,50}];
get_break_attr_list_combat({40004, 11}) -> [{cure,55}];
get_break_attr_list_combat({40004, 12}) -> [{cure,60}];
get_break_attr_list_combat({40004, 13}) -> [{cure,65}];
get_break_attr_list_combat({40004, 14}) -> [{cure,70}];
get_break_attr_list_combat({40004, 15}) -> [{cure,75}];
get_break_attr_list_combat({40004, 16}) -> [{cure,80}];
get_break_attr_list_combat({40004, 17}) -> [{cure,85}];
get_break_attr_list_combat({40004, 18}) -> [{cure,90}];
get_break_attr_list_combat({40004, 19}) -> [{cure,95}];
get_break_attr_list_combat({40004, 20}) -> [{cure,100}];
get_break_attr_list_combat({40004, 21}) -> [{cure,105}];
get_break_attr_list_combat({40004, 22}) -> [{cure,110}];
get_break_attr_list_combat({40004, 23}) -> [{cure,115}];
get_break_attr_list_combat({40004, 24}) -> [{cure,120}];
get_break_attr_list_combat({40004, 25}) -> [{cure,125}];
get_break_attr_list_combat({40004, 26}) -> [{cure,130}];
get_break_attr_list_combat({40004, 27}) -> [{cure,135}];
get_break_attr_list_combat({40004, 28}) -> [{cure,140}];
get_break_attr_list_combat({40004, 29}) -> [{cure,145}];
get_break_attr_list_combat({40004, 30}) -> [{cure,150}];
get_break_attr_list_combat({40004, 31}) -> [{cure,155}];
get_break_attr_list_combat({40004, 32}) -> [{cure,160}];
get_break_attr_list_combat({40004, 33}) -> [{cure,165}];
get_break_attr_list_combat({40004, 34}) -> [{cure,170}];
get_break_attr_list_combat({40004, 35}) -> [{cure,175}];
get_break_attr_list_combat({40004, 36}) -> [{cure,180}];
get_break_attr_list_combat({40004, 37}) -> [{cure,185}];
get_break_attr_list_combat({40004, 38}) -> [{cure,190}];
get_break_attr_list_combat({40004, 39}) -> [{cure,195}];
get_break_attr_list_combat({40004, 40}) -> [{cure,200}];
get_break_attr_list_combat(_)->[].

get_break_attr_power({10001, 0}) -> 0;
get_break_attr_power({10001, 1}) -> 2700;
get_break_attr_power({10001, 2}) -> 5436;
get_break_attr_power({10001, 3}) -> 8208;
get_break_attr_power({10001, 4}) -> 11016;
get_break_attr_power({10001, 5}) -> 13860;
get_break_attr_power({10001, 6}) -> 16740;
get_break_attr_power({10001, 7}) -> 19656;
get_break_attr_power({10001, 8}) -> 22608;
get_break_attr_power({10001, 9}) -> 25596;
get_break_attr_power({10001, 10}) -> 28656;
get_break_attr_power({10001, 11}) -> 31788;
get_break_attr_power({10001, 12}) -> 34992;
get_break_attr_power({10001, 13}) -> 38268;
get_break_attr_power({10001, 14}) -> 41616;
get_break_attr_power({10001, 15}) -> 45036;
get_break_attr_power({10001, 16}) -> 48528;
get_break_attr_power({10001, 17}) -> 52092;
get_break_attr_power({10001, 18}) -> 55728;
get_break_attr_power({10001, 19}) -> 59436;
get_break_attr_power({10001, 20}) -> 63252;
get_break_attr_power({10001, 21}) -> 67176;
get_break_attr_power({10001, 22}) -> 71208;
get_break_attr_power({10001, 23}) -> 75348;
get_break_attr_power({10001, 24}) -> 79596;
get_break_attr_power({10001, 25}) -> 83952;
get_break_attr_power({10001, 26}) -> 88416;
get_break_attr_power({10001, 27}) -> 92988;
get_break_attr_power({10001, 28}) -> 97668;
get_break_attr_power({10001, 29}) -> 102456;
get_break_attr_power({10001, 30}) -> 107388;
get_break_attr_power({10001, 31}) -> 112464;
get_break_attr_power({10001, 32}) -> 117684;
get_break_attr_power({10001, 33}) -> 123048;
get_break_attr_power({10001, 34}) -> 128556;
get_break_attr_power({10001, 35}) -> 134208;
get_break_attr_power({10001, 36}) -> 140004;
get_break_attr_power({10001, 37}) -> 145944;
get_break_attr_power({10001, 38}) -> 152028;
get_break_attr_power({10001, 39}) -> 158256;
get_break_attr_power({10001, 40}) -> 164664;
get_break_attr_power({10002, 0}) -> 0;
get_break_attr_power({10002, 1}) -> 2700;
get_break_attr_power({10002, 2}) -> 5436;
get_break_attr_power({10002, 3}) -> 8208;
get_break_attr_power({10002, 4}) -> 11016;
get_break_attr_power({10002, 5}) -> 13860;
get_break_attr_power({10002, 6}) -> 16740;
get_break_attr_power({10002, 7}) -> 19656;
get_break_attr_power({10002, 8}) -> 22608;
get_break_attr_power({10002, 9}) -> 25596;
get_break_attr_power({10002, 10}) -> 28656;
get_break_attr_power({10002, 11}) -> 31788;
get_break_attr_power({10002, 12}) -> 34992;
get_break_attr_power({10002, 13}) -> 38268;
get_break_attr_power({10002, 14}) -> 41616;
get_break_attr_power({10002, 15}) -> 45036;
get_break_attr_power({10002, 16}) -> 48528;
get_break_attr_power({10002, 17}) -> 52092;
get_break_attr_power({10002, 18}) -> 55728;
get_break_attr_power({10002, 19}) -> 59436;
get_break_attr_power({10002, 20}) -> 63252;
get_break_attr_power({10002, 21}) -> 67176;
get_break_attr_power({10002, 22}) -> 71208;
get_break_attr_power({10002, 23}) -> 75348;
get_break_attr_power({10002, 24}) -> 79596;
get_break_attr_power({10002, 25}) -> 83952;
get_break_attr_power({10002, 26}) -> 88416;
get_break_attr_power({10002, 27}) -> 92988;
get_break_attr_power({10002, 28}) -> 97668;
get_break_attr_power({10002, 29}) -> 102456;
get_break_attr_power({10002, 30}) -> 107388;
get_break_attr_power({10002, 31}) -> 112464;
get_break_attr_power({10002, 32}) -> 117684;
get_break_attr_power({10002, 33}) -> 123048;
get_break_attr_power({10002, 34}) -> 128556;
get_break_attr_power({10002, 35}) -> 134208;
get_break_attr_power({10002, 36}) -> 140004;
get_break_attr_power({10002, 37}) -> 145944;
get_break_attr_power({10002, 38}) -> 152028;
get_break_attr_power({10002, 39}) -> 158256;
get_break_attr_power({10002, 40}) -> 164664;
get_break_attr_power({10003, 0}) -> 0;
get_break_attr_power({10003, 1}) -> 3000;
get_break_attr_power({10003, 2}) -> 6040;
get_break_attr_power({10003, 3}) -> 9120;
get_break_attr_power({10003, 4}) -> 12240;
get_break_attr_power({10003, 5}) -> 15400;
get_break_attr_power({10003, 6}) -> 18600;
get_break_attr_power({10003, 7}) -> 21840;
get_break_attr_power({10003, 8}) -> 25120;
get_break_attr_power({10003, 9}) -> 28440;
get_break_attr_power({10003, 10}) -> 31840;
get_break_attr_power({10003, 11}) -> 35320;
get_break_attr_power({10003, 12}) -> 38880;
get_break_attr_power({10003, 13}) -> 42520;
get_break_attr_power({10003, 14}) -> 46240;
get_break_attr_power({10003, 15}) -> 50040;
get_break_attr_power({10003, 16}) -> 53920;
get_break_attr_power({10003, 17}) -> 57880;
get_break_attr_power({10003, 18}) -> 61920;
get_break_attr_power({10003, 19}) -> 66040;
get_break_attr_power({10003, 20}) -> 70280;
get_break_attr_power({10003, 21}) -> 74640;
get_break_attr_power({10003, 22}) -> 79120;
get_break_attr_power({10003, 23}) -> 83720;
get_break_attr_power({10003, 24}) -> 88440;
get_break_attr_power({10003, 25}) -> 93280;
get_break_attr_power({10003, 26}) -> 98240;
get_break_attr_power({10003, 27}) -> 103320;
get_break_attr_power({10003, 28}) -> 108520;
get_break_attr_power({10003, 29}) -> 113840;
get_break_attr_power({10003, 30}) -> 119320;
get_break_attr_power({10003, 31}) -> 124960;
get_break_attr_power({10003, 32}) -> 130760;
get_break_attr_power({10003, 33}) -> 136720;
get_break_attr_power({10003, 34}) -> 142840;
get_break_attr_power({10003, 35}) -> 149120;
get_break_attr_power({10003, 36}) -> 155560;
get_break_attr_power({10003, 37}) -> 162160;
get_break_attr_power({10003, 38}) -> 168920;
get_break_attr_power({10003, 39}) -> 175840;
get_break_attr_power({10003, 40}) -> 182960;
get_break_attr_power({10004, 0}) -> 0;
get_break_attr_power({10004, 1}) -> 3000;
get_break_attr_power({10004, 2}) -> 6040;
get_break_attr_power({10004, 3}) -> 9120;
get_break_attr_power({10004, 4}) -> 12240;
get_break_attr_power({10004, 5}) -> 15400;
get_break_attr_power({10004, 6}) -> 18600;
get_break_attr_power({10004, 7}) -> 21840;
get_break_attr_power({10004, 8}) -> 25120;
get_break_attr_power({10004, 9}) -> 28440;
get_break_attr_power({10004, 10}) -> 31840;
get_break_attr_power({10004, 11}) -> 35320;
get_break_attr_power({10004, 12}) -> 38880;
get_break_attr_power({10004, 13}) -> 42520;
get_break_attr_power({10004, 14}) -> 46240;
get_break_attr_power({10004, 15}) -> 50040;
get_break_attr_power({10004, 16}) -> 53920;
get_break_attr_power({10004, 17}) -> 57880;
get_break_attr_power({10004, 18}) -> 61920;
get_break_attr_power({10004, 19}) -> 66040;
get_break_attr_power({10004, 20}) -> 70280;
get_break_attr_power({10004, 21}) -> 74640;
get_break_attr_power({10004, 22}) -> 79120;
get_break_attr_power({10004, 23}) -> 83720;
get_break_attr_power({10004, 24}) -> 88440;
get_break_attr_power({10004, 25}) -> 93280;
get_break_attr_power({10004, 26}) -> 98240;
get_break_attr_power({10004, 27}) -> 103320;
get_break_attr_power({10004, 28}) -> 108520;
get_break_attr_power({10004, 29}) -> 113840;
get_break_attr_power({10004, 30}) -> 119320;
get_break_attr_power({10004, 31}) -> 124960;
get_break_attr_power({10004, 32}) -> 130760;
get_break_attr_power({10004, 33}) -> 136720;
get_break_attr_power({10004, 34}) -> 142840;
get_break_attr_power({10004, 35}) -> 149120;
get_break_attr_power({10004, 36}) -> 155560;
get_break_attr_power({10004, 37}) -> 162160;
get_break_attr_power({10004, 38}) -> 168920;
get_break_attr_power({10004, 39}) -> 175840;
get_break_attr_power({10004, 40}) -> 182960;
get_break_attr_power({20001, 0}) -> 0;
get_break_attr_power({20001, 1}) -> 2700;
get_break_attr_power({20001, 2}) -> 5436;
get_break_attr_power({20001, 3}) -> 8208;
get_break_attr_power({20001, 4}) -> 11016;
get_break_attr_power({20001, 5}) -> 13860;
get_break_attr_power({20001, 6}) -> 16740;
get_break_attr_power({20001, 7}) -> 19656;
get_break_attr_power({20001, 8}) -> 22608;
get_break_attr_power({20001, 9}) -> 25596;
get_break_attr_power({20001, 10}) -> 28656;
get_break_attr_power({20001, 11}) -> 31788;
get_break_attr_power({20001, 12}) -> 34992;
get_break_attr_power({20001, 13}) -> 38268;
get_break_attr_power({20001, 14}) -> 41616;
get_break_attr_power({20001, 15}) -> 45036;
get_break_attr_power({20001, 16}) -> 48528;
get_break_attr_power({20001, 17}) -> 52092;
get_break_attr_power({20001, 18}) -> 55728;
get_break_attr_power({20001, 19}) -> 59436;
get_break_attr_power({20001, 20}) -> 63252;
get_break_attr_power({20001, 21}) -> 67176;
get_break_attr_power({20001, 22}) -> 71208;
get_break_attr_power({20001, 23}) -> 75348;
get_break_attr_power({20001, 24}) -> 79596;
get_break_attr_power({20001, 25}) -> 83952;
get_break_attr_power({20001, 26}) -> 88416;
get_break_attr_power({20001, 27}) -> 92988;
get_break_attr_power({20001, 28}) -> 97668;
get_break_attr_power({20001, 29}) -> 102456;
get_break_attr_power({20001, 30}) -> 107388;
get_break_attr_power({20001, 31}) -> 112464;
get_break_attr_power({20001, 32}) -> 117684;
get_break_attr_power({20001, 33}) -> 123048;
get_break_attr_power({20001, 34}) -> 128556;
get_break_attr_power({20001, 35}) -> 134208;
get_break_attr_power({20001, 36}) -> 140004;
get_break_attr_power({20001, 37}) -> 145944;
get_break_attr_power({20001, 38}) -> 152028;
get_break_attr_power({20001, 39}) -> 158256;
get_break_attr_power({20001, 40}) -> 164664;
get_break_attr_power({20002, 0}) -> 0;
get_break_attr_power({20002, 1}) -> 2700;
get_break_attr_power({20002, 2}) -> 5436;
get_break_attr_power({20002, 3}) -> 8208;
get_break_attr_power({20002, 4}) -> 11016;
get_break_attr_power({20002, 5}) -> 13860;
get_break_attr_power({20002, 6}) -> 16740;
get_break_attr_power({20002, 7}) -> 19656;
get_break_attr_power({20002, 8}) -> 22608;
get_break_attr_power({20002, 9}) -> 25596;
get_break_attr_power({20002, 10}) -> 28656;
get_break_attr_power({20002, 11}) -> 31788;
get_break_attr_power({20002, 12}) -> 34992;
get_break_attr_power({20002, 13}) -> 38268;
get_break_attr_power({20002, 14}) -> 41616;
get_break_attr_power({20002, 15}) -> 45036;
get_break_attr_power({20002, 16}) -> 48528;
get_break_attr_power({20002, 17}) -> 52092;
get_break_attr_power({20002, 18}) -> 55728;
get_break_attr_power({20002, 19}) -> 59436;
get_break_attr_power({20002, 20}) -> 63252;
get_break_attr_power({20002, 21}) -> 67176;
get_break_attr_power({20002, 22}) -> 71208;
get_break_attr_power({20002, 23}) -> 75348;
get_break_attr_power({20002, 24}) -> 79596;
get_break_attr_power({20002, 25}) -> 83952;
get_break_attr_power({20002, 26}) -> 88416;
get_break_attr_power({20002, 27}) -> 92988;
get_break_attr_power({20002, 28}) -> 97668;
get_break_attr_power({20002, 29}) -> 102456;
get_break_attr_power({20002, 30}) -> 107388;
get_break_attr_power({20002, 31}) -> 112464;
get_break_attr_power({20002, 32}) -> 117684;
get_break_attr_power({20002, 33}) -> 123048;
get_break_attr_power({20002, 34}) -> 128556;
get_break_attr_power({20002, 35}) -> 134208;
get_break_attr_power({20002, 36}) -> 140004;
get_break_attr_power({20002, 37}) -> 145944;
get_break_attr_power({20002, 38}) -> 152028;
get_break_attr_power({20002, 39}) -> 158256;
get_break_attr_power({20002, 40}) -> 164664;
get_break_attr_power({20003, 0}) -> 0;
get_break_attr_power({20003, 1}) -> 3000;
get_break_attr_power({20003, 2}) -> 6040;
get_break_attr_power({20003, 3}) -> 9120;
get_break_attr_power({20003, 4}) -> 12240;
get_break_attr_power({20003, 5}) -> 15400;
get_break_attr_power({20003, 6}) -> 18600;
get_break_attr_power({20003, 7}) -> 21840;
get_break_attr_power({20003, 8}) -> 25120;
get_break_attr_power({20003, 9}) -> 28440;
get_break_attr_power({20003, 10}) -> 31840;
get_break_attr_power({20003, 11}) -> 35320;
get_break_attr_power({20003, 12}) -> 38880;
get_break_attr_power({20003, 13}) -> 42520;
get_break_attr_power({20003, 14}) -> 46240;
get_break_attr_power({20003, 15}) -> 50040;
get_break_attr_power({20003, 16}) -> 53920;
get_break_attr_power({20003, 17}) -> 57880;
get_break_attr_power({20003, 18}) -> 61920;
get_break_attr_power({20003, 19}) -> 66040;
get_break_attr_power({20003, 20}) -> 70280;
get_break_attr_power({20003, 21}) -> 74640;
get_break_attr_power({20003, 22}) -> 79120;
get_break_attr_power({20003, 23}) -> 83720;
get_break_attr_power({20003, 24}) -> 88440;
get_break_attr_power({20003, 25}) -> 93280;
get_break_attr_power({20003, 26}) -> 98240;
get_break_attr_power({20003, 27}) -> 103320;
get_break_attr_power({20003, 28}) -> 108520;
get_break_attr_power({20003, 29}) -> 113840;
get_break_attr_power({20003, 30}) -> 119320;
get_break_attr_power({20003, 31}) -> 124960;
get_break_attr_power({20003, 32}) -> 130760;
get_break_attr_power({20003, 33}) -> 136720;
get_break_attr_power({20003, 34}) -> 142840;
get_break_attr_power({20003, 35}) -> 149120;
get_break_attr_power({20003, 36}) -> 155560;
get_break_attr_power({20003, 37}) -> 162160;
get_break_attr_power({20003, 38}) -> 168920;
get_break_attr_power({20003, 39}) -> 175840;
get_break_attr_power({20003, 40}) -> 182960;
get_break_attr_power({20004, 0}) -> 0;
get_break_attr_power({20004, 1}) -> 3000;
get_break_attr_power({20004, 2}) -> 6040;
get_break_attr_power({20004, 3}) -> 9120;
get_break_attr_power({20004, 4}) -> 12240;
get_break_attr_power({20004, 5}) -> 15400;
get_break_attr_power({20004, 6}) -> 18600;
get_break_attr_power({20004, 7}) -> 21840;
get_break_attr_power({20004, 8}) -> 25120;
get_break_attr_power({20004, 9}) -> 28440;
get_break_attr_power({20004, 10}) -> 31840;
get_break_attr_power({20004, 11}) -> 35320;
get_break_attr_power({20004, 12}) -> 38880;
get_break_attr_power({20004, 13}) -> 42520;
get_break_attr_power({20004, 14}) -> 46240;
get_break_attr_power({20004, 15}) -> 50040;
get_break_attr_power({20004, 16}) -> 53920;
get_break_attr_power({20004, 17}) -> 57880;
get_break_attr_power({20004, 18}) -> 61920;
get_break_attr_power({20004, 19}) -> 66040;
get_break_attr_power({20004, 20}) -> 70280;
get_break_attr_power({20004, 21}) -> 74640;
get_break_attr_power({20004, 22}) -> 79120;
get_break_attr_power({20004, 23}) -> 83720;
get_break_attr_power({20004, 24}) -> 88440;
get_break_attr_power({20004, 25}) -> 93280;
get_break_attr_power({20004, 26}) -> 98240;
get_break_attr_power({20004, 27}) -> 103320;
get_break_attr_power({20004, 28}) -> 108520;
get_break_attr_power({20004, 29}) -> 113840;
get_break_attr_power({20004, 30}) -> 119320;
get_break_attr_power({20004, 31}) -> 124960;
get_break_attr_power({20004, 32}) -> 130760;
get_break_attr_power({20004, 33}) -> 136720;
get_break_attr_power({20004, 34}) -> 142840;
get_break_attr_power({20004, 35}) -> 149120;
get_break_attr_power({20004, 36}) -> 155560;
get_break_attr_power({20004, 37}) -> 162160;
get_break_attr_power({20004, 38}) -> 168920;
get_break_attr_power({20004, 39}) -> 175840;
get_break_attr_power({20004, 40}) -> 182960;
get_break_attr_power({30001, 0}) -> 0;
get_break_attr_power({30001, 1}) -> 2700;
get_break_attr_power({30001, 2}) -> 5436;
get_break_attr_power({30001, 3}) -> 8208;
get_break_attr_power({30001, 4}) -> 11016;
get_break_attr_power({30001, 5}) -> 13860;
get_break_attr_power({30001, 6}) -> 16740;
get_break_attr_power({30001, 7}) -> 19656;
get_break_attr_power({30001, 8}) -> 22608;
get_break_attr_power({30001, 9}) -> 25596;
get_break_attr_power({30001, 10}) -> 28656;
get_break_attr_power({30001, 11}) -> 31788;
get_break_attr_power({30001, 12}) -> 34992;
get_break_attr_power({30001, 13}) -> 38268;
get_break_attr_power({30001, 14}) -> 41616;
get_break_attr_power({30001, 15}) -> 45036;
get_break_attr_power({30001, 16}) -> 48528;
get_break_attr_power({30001, 17}) -> 52092;
get_break_attr_power({30001, 18}) -> 55728;
get_break_attr_power({30001, 19}) -> 59436;
get_break_attr_power({30001, 20}) -> 63252;
get_break_attr_power({30001, 21}) -> 67176;
get_break_attr_power({30001, 22}) -> 71208;
get_break_attr_power({30001, 23}) -> 75348;
get_break_attr_power({30001, 24}) -> 79596;
get_break_attr_power({30001, 25}) -> 83952;
get_break_attr_power({30001, 26}) -> 88416;
get_break_attr_power({30001, 27}) -> 92988;
get_break_attr_power({30001, 28}) -> 97668;
get_break_attr_power({30001, 29}) -> 102456;
get_break_attr_power({30001, 30}) -> 107388;
get_break_attr_power({30001, 31}) -> 112464;
get_break_attr_power({30001, 32}) -> 117684;
get_break_attr_power({30001, 33}) -> 123048;
get_break_attr_power({30001, 34}) -> 128556;
get_break_attr_power({30001, 35}) -> 134208;
get_break_attr_power({30001, 36}) -> 140004;
get_break_attr_power({30001, 37}) -> 145944;
get_break_attr_power({30001, 38}) -> 152028;
get_break_attr_power({30001, 39}) -> 158256;
get_break_attr_power({30001, 40}) -> 164664;
get_break_attr_power({30002, 0}) -> 0;
get_break_attr_power({30002, 1}) -> 2700;
get_break_attr_power({30002, 2}) -> 5436;
get_break_attr_power({30002, 3}) -> 8208;
get_break_attr_power({30002, 4}) -> 11016;
get_break_attr_power({30002, 5}) -> 13860;
get_break_attr_power({30002, 6}) -> 16740;
get_break_attr_power({30002, 7}) -> 19656;
get_break_attr_power({30002, 8}) -> 22608;
get_break_attr_power({30002, 9}) -> 25596;
get_break_attr_power({30002, 10}) -> 28656;
get_break_attr_power({30002, 11}) -> 31788;
get_break_attr_power({30002, 12}) -> 34992;
get_break_attr_power({30002, 13}) -> 38268;
get_break_attr_power({30002, 14}) -> 41616;
get_break_attr_power({30002, 15}) -> 45036;
get_break_attr_power({30002, 16}) -> 48528;
get_break_attr_power({30002, 17}) -> 52092;
get_break_attr_power({30002, 18}) -> 55728;
get_break_attr_power({30002, 19}) -> 59436;
get_break_attr_power({30002, 20}) -> 63252;
get_break_attr_power({30002, 21}) -> 67176;
get_break_attr_power({30002, 22}) -> 71208;
get_break_attr_power({30002, 23}) -> 75348;
get_break_attr_power({30002, 24}) -> 79596;
get_break_attr_power({30002, 25}) -> 83952;
get_break_attr_power({30002, 26}) -> 88416;
get_break_attr_power({30002, 27}) -> 92988;
get_break_attr_power({30002, 28}) -> 97668;
get_break_attr_power({30002, 29}) -> 102456;
get_break_attr_power({30002, 30}) -> 107388;
get_break_attr_power({30002, 31}) -> 112464;
get_break_attr_power({30002, 32}) -> 117684;
get_break_attr_power({30002, 33}) -> 123048;
get_break_attr_power({30002, 34}) -> 128556;
get_break_attr_power({30002, 35}) -> 134208;
get_break_attr_power({30002, 36}) -> 140004;
get_break_attr_power({30002, 37}) -> 145944;
get_break_attr_power({30002, 38}) -> 152028;
get_break_attr_power({30002, 39}) -> 158256;
get_break_attr_power({30002, 40}) -> 164664;
get_break_attr_power({30003, 0}) -> 0;
get_break_attr_power({30003, 1}) -> 3000;
get_break_attr_power({30003, 2}) -> 6040;
get_break_attr_power({30003, 3}) -> 9120;
get_break_attr_power({30003, 4}) -> 12240;
get_break_attr_power({30003, 5}) -> 15400;
get_break_attr_power({30003, 6}) -> 18600;
get_break_attr_power({30003, 7}) -> 21840;
get_break_attr_power({30003, 8}) -> 25120;
get_break_attr_power({30003, 9}) -> 28440;
get_break_attr_power({30003, 10}) -> 31840;
get_break_attr_power({30003, 11}) -> 35320;
get_break_attr_power({30003, 12}) -> 38880;
get_break_attr_power({30003, 13}) -> 42520;
get_break_attr_power({30003, 14}) -> 46240;
get_break_attr_power({30003, 15}) -> 50040;
get_break_attr_power({30003, 16}) -> 53920;
get_break_attr_power({30003, 17}) -> 57880;
get_break_attr_power({30003, 18}) -> 61920;
get_break_attr_power({30003, 19}) -> 66040;
get_break_attr_power({30003, 20}) -> 70280;
get_break_attr_power({30003, 21}) -> 74640;
get_break_attr_power({30003, 22}) -> 79120;
get_break_attr_power({30003, 23}) -> 83720;
get_break_attr_power({30003, 24}) -> 88440;
get_break_attr_power({30003, 25}) -> 93280;
get_break_attr_power({30003, 26}) -> 98240;
get_break_attr_power({30003, 27}) -> 103320;
get_break_attr_power({30003, 28}) -> 108520;
get_break_attr_power({30003, 29}) -> 113840;
get_break_attr_power({30003, 30}) -> 119320;
get_break_attr_power({30003, 31}) -> 124960;
get_break_attr_power({30003, 32}) -> 130760;
get_break_attr_power({30003, 33}) -> 136720;
get_break_attr_power({30003, 34}) -> 142840;
get_break_attr_power({30003, 35}) -> 149120;
get_break_attr_power({30003, 36}) -> 155560;
get_break_attr_power({30003, 37}) -> 162160;
get_break_attr_power({30003, 38}) -> 168920;
get_break_attr_power({30003, 39}) -> 175840;
get_break_attr_power({30003, 40}) -> 182960;
get_break_attr_power({30004, 0}) -> 0;
get_break_attr_power({30004, 1}) -> 3000;
get_break_attr_power({30004, 2}) -> 6040;
get_break_attr_power({30004, 3}) -> 9120;
get_break_attr_power({30004, 4}) -> 12240;
get_break_attr_power({30004, 5}) -> 15400;
get_break_attr_power({30004, 6}) -> 18600;
get_break_attr_power({30004, 7}) -> 21840;
get_break_attr_power({30004, 8}) -> 25120;
get_break_attr_power({30004, 9}) -> 28440;
get_break_attr_power({30004, 10}) -> 31840;
get_break_attr_power({30004, 11}) -> 35320;
get_break_attr_power({30004, 12}) -> 38880;
get_break_attr_power({30004, 13}) -> 42520;
get_break_attr_power({30004, 14}) -> 46240;
get_break_attr_power({30004, 15}) -> 50040;
get_break_attr_power({30004, 16}) -> 53920;
get_break_attr_power({30004, 17}) -> 57880;
get_break_attr_power({30004, 18}) -> 61920;
get_break_attr_power({30004, 19}) -> 66040;
get_break_attr_power({30004, 20}) -> 70280;
get_break_attr_power({30004, 21}) -> 74640;
get_break_attr_power({30004, 22}) -> 79120;
get_break_attr_power({30004, 23}) -> 83720;
get_break_attr_power({30004, 24}) -> 88440;
get_break_attr_power({30004, 25}) -> 93280;
get_break_attr_power({30004, 26}) -> 98240;
get_break_attr_power({30004, 27}) -> 103320;
get_break_attr_power({30004, 28}) -> 108520;
get_break_attr_power({30004, 29}) -> 113840;
get_break_attr_power({30004, 30}) -> 119320;
get_break_attr_power({30004, 31}) -> 124960;
get_break_attr_power({30004, 32}) -> 130760;
get_break_attr_power({30004, 33}) -> 136720;
get_break_attr_power({30004, 34}) -> 142840;
get_break_attr_power({30004, 35}) -> 149120;
get_break_attr_power({30004, 36}) -> 155560;
get_break_attr_power({30004, 37}) -> 162160;
get_break_attr_power({30004, 38}) -> 168920;
get_break_attr_power({30004, 39}) -> 175840;
get_break_attr_power({30004, 40}) -> 182960;
get_break_attr_power({40001, 0}) -> 0;
get_break_attr_power({40001, 1}) -> 2700;
get_break_attr_power({40001, 2}) -> 5436;
get_break_attr_power({40001, 3}) -> 8208;
get_break_attr_power({40001, 4}) -> 11016;
get_break_attr_power({40001, 5}) -> 13860;
get_break_attr_power({40001, 6}) -> 16740;
get_break_attr_power({40001, 7}) -> 19656;
get_break_attr_power({40001, 8}) -> 22608;
get_break_attr_power({40001, 9}) -> 25596;
get_break_attr_power({40001, 10}) -> 28656;
get_break_attr_power({40001, 11}) -> 31788;
get_break_attr_power({40001, 12}) -> 34992;
get_break_attr_power({40001, 13}) -> 38268;
get_break_attr_power({40001, 14}) -> 41616;
get_break_attr_power({40001, 15}) -> 45036;
get_break_attr_power({40001, 16}) -> 48528;
get_break_attr_power({40001, 17}) -> 52092;
get_break_attr_power({40001, 18}) -> 55728;
get_break_attr_power({40001, 19}) -> 59436;
get_break_attr_power({40001, 20}) -> 63252;
get_break_attr_power({40001, 21}) -> 67176;
get_break_attr_power({40001, 22}) -> 71208;
get_break_attr_power({40001, 23}) -> 75348;
get_break_attr_power({40001, 24}) -> 79596;
get_break_attr_power({40001, 25}) -> 83952;
get_break_attr_power({40001, 26}) -> 88416;
get_break_attr_power({40001, 27}) -> 92988;
get_break_attr_power({40001, 28}) -> 97668;
get_break_attr_power({40001, 29}) -> 102456;
get_break_attr_power({40001, 30}) -> 107388;
get_break_attr_power({40001, 31}) -> 112464;
get_break_attr_power({40001, 32}) -> 117684;
get_break_attr_power({40001, 33}) -> 123048;
get_break_attr_power({40001, 34}) -> 128556;
get_break_attr_power({40001, 35}) -> 134208;
get_break_attr_power({40001, 36}) -> 140004;
get_break_attr_power({40001, 37}) -> 145944;
get_break_attr_power({40001, 38}) -> 152028;
get_break_attr_power({40001, 39}) -> 158256;
get_break_attr_power({40001, 40}) -> 164664;
get_break_attr_power({40002, 0}) -> 0;
get_break_attr_power({40002, 1}) -> 2700;
get_break_attr_power({40002, 2}) -> 5436;
get_break_attr_power({40002, 3}) -> 8208;
get_break_attr_power({40002, 4}) -> 11016;
get_break_attr_power({40002, 5}) -> 13860;
get_break_attr_power({40002, 6}) -> 16740;
get_break_attr_power({40002, 7}) -> 19656;
get_break_attr_power({40002, 8}) -> 22608;
get_break_attr_power({40002, 9}) -> 25596;
get_break_attr_power({40002, 10}) -> 28656;
get_break_attr_power({40002, 11}) -> 31788;
get_break_attr_power({40002, 12}) -> 34992;
get_break_attr_power({40002, 13}) -> 38268;
get_break_attr_power({40002, 14}) -> 41616;
get_break_attr_power({40002, 15}) -> 45036;
get_break_attr_power({40002, 16}) -> 48528;
get_break_attr_power({40002, 17}) -> 52092;
get_break_attr_power({40002, 18}) -> 55728;
get_break_attr_power({40002, 19}) -> 59436;
get_break_attr_power({40002, 20}) -> 63252;
get_break_attr_power({40002, 21}) -> 67176;
get_break_attr_power({40002, 22}) -> 71208;
get_break_attr_power({40002, 23}) -> 75348;
get_break_attr_power({40002, 24}) -> 79596;
get_break_attr_power({40002, 25}) -> 83952;
get_break_attr_power({40002, 26}) -> 88416;
get_break_attr_power({40002, 27}) -> 92988;
get_break_attr_power({40002, 28}) -> 97668;
get_break_attr_power({40002, 29}) -> 102456;
get_break_attr_power({40002, 30}) -> 107388;
get_break_attr_power({40002, 31}) -> 112464;
get_break_attr_power({40002, 32}) -> 117684;
get_break_attr_power({40002, 33}) -> 123048;
get_break_attr_power({40002, 34}) -> 128556;
get_break_attr_power({40002, 35}) -> 134208;
get_break_attr_power({40002, 36}) -> 140004;
get_break_attr_power({40002, 37}) -> 145944;
get_break_attr_power({40002, 38}) -> 152028;
get_break_attr_power({40002, 39}) -> 158256;
get_break_attr_power({40002, 40}) -> 164664;
get_break_attr_power({40003, 0}) -> 0;
get_break_attr_power({40003, 1}) -> 3000;
get_break_attr_power({40003, 2}) -> 6040;
get_break_attr_power({40003, 3}) -> 9120;
get_break_attr_power({40003, 4}) -> 12240;
get_break_attr_power({40003, 5}) -> 15400;
get_break_attr_power({40003, 6}) -> 18600;
get_break_attr_power({40003, 7}) -> 21840;
get_break_attr_power({40003, 8}) -> 25120;
get_break_attr_power({40003, 9}) -> 28440;
get_break_attr_power({40003, 10}) -> 31840;
get_break_attr_power({40003, 11}) -> 35320;
get_break_attr_power({40003, 12}) -> 38880;
get_break_attr_power({40003, 13}) -> 42520;
get_break_attr_power({40003, 14}) -> 46240;
get_break_attr_power({40003, 15}) -> 50040;
get_break_attr_power({40003, 16}) -> 53920;
get_break_attr_power({40003, 17}) -> 57880;
get_break_attr_power({40003, 18}) -> 61920;
get_break_attr_power({40003, 19}) -> 66040;
get_break_attr_power({40003, 20}) -> 70280;
get_break_attr_power({40003, 21}) -> 74640;
get_break_attr_power({40003, 22}) -> 79120;
get_break_attr_power({40003, 23}) -> 83720;
get_break_attr_power({40003, 24}) -> 88440;
get_break_attr_power({40003, 25}) -> 93280;
get_break_attr_power({40003, 26}) -> 98240;
get_break_attr_power({40003, 27}) -> 103320;
get_break_attr_power({40003, 28}) -> 108520;
get_break_attr_power({40003, 29}) -> 113840;
get_break_attr_power({40003, 30}) -> 119320;
get_break_attr_power({40003, 31}) -> 124960;
get_break_attr_power({40003, 32}) -> 130760;
get_break_attr_power({40003, 33}) -> 136720;
get_break_attr_power({40003, 34}) -> 142840;
get_break_attr_power({40003, 35}) -> 149120;
get_break_attr_power({40003, 36}) -> 155560;
get_break_attr_power({40003, 37}) -> 162160;
get_break_attr_power({40003, 38}) -> 168920;
get_break_attr_power({40003, 39}) -> 175840;
get_break_attr_power({40003, 40}) -> 182960;
get_break_attr_power({40004, 0}) -> 0;
get_break_attr_power({40004, 1}) -> 3000;
get_break_attr_power({40004, 2}) -> 6040;
get_break_attr_power({40004, 3}) -> 9120;
get_break_attr_power({40004, 4}) -> 12240;
get_break_attr_power({40004, 5}) -> 15400;
get_break_attr_power({40004, 6}) -> 18600;
get_break_attr_power({40004, 7}) -> 21840;
get_break_attr_power({40004, 8}) -> 25120;
get_break_attr_power({40004, 9}) -> 28440;
get_break_attr_power({40004, 10}) -> 31840;
get_break_attr_power({40004, 11}) -> 35320;
get_break_attr_power({40004, 12}) -> 38880;
get_break_attr_power({40004, 13}) -> 42520;
get_break_attr_power({40004, 14}) -> 46240;
get_break_attr_power({40004, 15}) -> 50040;
get_break_attr_power({40004, 16}) -> 53920;
get_break_attr_power({40004, 17}) -> 57880;
get_break_attr_power({40004, 18}) -> 61920;
get_break_attr_power({40004, 19}) -> 66040;
get_break_attr_power({40004, 20}) -> 70280;
get_break_attr_power({40004, 21}) -> 74640;
get_break_attr_power({40004, 22}) -> 79120;
get_break_attr_power({40004, 23}) -> 83720;
get_break_attr_power({40004, 24}) -> 88440;
get_break_attr_power({40004, 25}) -> 93280;
get_break_attr_power({40004, 26}) -> 98240;
get_break_attr_power({40004, 27}) -> 103320;
get_break_attr_power({40004, 28}) -> 108520;
get_break_attr_power({40004, 29}) -> 113840;
get_break_attr_power({40004, 30}) -> 119320;
get_break_attr_power({40004, 31}) -> 124960;
get_break_attr_power({40004, 32}) -> 130760;
get_break_attr_power({40004, 33}) -> 136720;
get_break_attr_power({40004, 34}) -> 142840;
get_break_attr_power({40004, 35}) -> 149120;
get_break_attr_power({40004, 36}) -> 155560;
get_break_attr_power({40004, 37}) -> 162160;
get_break_attr_power({40004, 38}) -> 168920;
get_break_attr_power({40004, 39}) -> 175840;
get_break_attr_power({40004, 40}) -> 182960;
get_break_attr_power(_Info)-> ?ERR("get_break_attr_power_data_not_exist===>~w", [_Info]), undefined.

get_break_skill_power({3, 0}) -> 0;
get_break_skill_power({3, 1}) -> 30000;
get_break_skill_power({3, 2}) -> 60000;
get_break_skill_power({3, 3}) -> 90000;
get_break_skill_power({3, 4}) -> 120000;
get_break_skill_power({3, 5}) -> 150000;
get_break_skill_power({3, 6}) -> 180000;
get_break_skill_power({3, 7}) -> 210000;
get_break_skill_power({3, 8}) -> 240000;
get_break_skill_power({2, 0}) -> 0;
get_break_skill_power({2, 1}) -> 30000;
get_break_skill_power({2, 2}) -> 60000;
get_break_skill_power({2, 3}) -> 90000;
get_break_skill_power({2, 4}) -> 120000;
get_break_skill_power({2, 5}) -> 150000;
get_break_skill_power({2, 6}) -> 180000;
get_break_skill_power({2, 7}) -> 210000;
get_break_skill_power({2, 8}) -> 240000;
get_break_skill_power({4, 0}) -> 0;
get_break_skill_power({4, 1}) -> 30000;
get_break_skill_power({4, 2}) -> 60000;
get_break_skill_power({4, 3}) -> 90000;
get_break_skill_power({4, 4}) -> 120000;
get_break_skill_power({4, 5}) -> 150000;
get_break_skill_power({4, 6}) -> 180000;
get_break_skill_power({4, 7}) -> 210000;
get_break_skill_power({4, 8}) -> 240000;
get_break_skill_power({5, 0}) -> 0;
get_break_skill_power({5, 1}) -> 30000;
get_break_skill_power({5, 2}) -> 60000;
get_break_skill_power({5, 3}) -> 90000;
get_break_skill_power({5, 4}) -> 120000;
get_break_skill_power({5, 5}) -> 150000;
get_break_skill_power({5, 6}) -> 180000;
get_break_skill_power({5, 7}) -> 210000;
get_break_skill_power({5, 8}) -> 240000;
get_break_skill_power(_Info)-> ?ERR("get_break_skill_power_data_not_exist===>~w", [_Info]), undefined.

get_attr_num(10001) -> 1;
get_attr_num(10002) -> 2;
get_attr_num(10003) -> 3;
get_attr_num(10004) -> 4;
get_attr_num(20001) -> 1;
get_attr_num(20002) -> 2;
get_attr_num(20003) -> 3;
get_attr_num(20004) -> 4;
get_attr_num(30001) -> 1;
get_attr_num(30002) -> 2;
get_attr_num(30003) -> 3;
get_attr_num(30004) -> 4;
get_attr_num(40001) -> 1;
get_attr_num(40002) -> 2;
get_attr_num(40003) -> 3;
get_attr_num(40004) -> 4;
get_attr_num(_Info)-> ?ERR("get_attr_num_data_not_exist===>~w", [_Info]), undefined.