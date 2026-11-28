%%----------------------------------------------------
%% 此文件由数据工具生成 guild_data.xml
%% 公会配置数据
%%----------------------------------------------------
-module(guild_data).
-export([
	list_position/0,
	get_position/1,
	get_position_num/1,
	get_limit_id/1,
	get/1,
	get_donate/1,
	donate_box/1,
	donate_boxes/0,
	mem_red_packet/1,
	charge/1,
	get_const/1
]).
-include("common.hrl").
-include("guild.hrl").

list_position()->[1, 2, 3].

get_position(1) -> 
	#guild_position{
		id = 1
		,name = ?T("会长")
		,limit = [1,2,3,4,5,6,7,8,9,10,11,12,13]
	};
get_position(2) -> 
	#guild_position{
		id = 2
		,name = ?T("副会长")
		,limit = [2,3,4,5,6,7,8,9,10,11,12]
	};
get_position(3) -> 
	#guild_position{
		id = 3
		,name = ?T("成员")
	};
get_position(_Info)-> ?ERR("get_position_data_not_exist===>~w", [_Info]), undefined.

get_position_num({2, 1}) -> 2;
get_position_num({2, 2}) -> 2;
get_position_num({2, 3}) -> 2;
get_position_num({2, 4}) -> 2;
get_position_num({2, 5}) -> 2;
get_position_num({2, 6}) -> 3;
get_position_num({2, 7}) -> 3;
get_position_num({2, 8}) -> 3;
get_position_num({2, 9}) -> 3;
get_position_num({2, 10}) -> 3;
get_position_num({2, 11}) -> 4;
get_position_num({2, 12}) -> 4;
get_position_num({2, 13}) -> 4;
get_position_num({2, 14}) -> 4;
get_position_num({2, 15}) -> 4;
get_position_num({2, 16}) -> 5;
get_position_num({2, 17}) -> 5;
get_position_num({2, 18}) -> 5;
get_position_num({2, 19}) -> 5;
get_position_num({2, 20}) -> 5;
get_position_num({2, 21}) -> 5;
get_position_num({3, 1}) -> 999;
get_position_num({3, 2}) -> 999;
get_position_num({3, 3}) -> 999;
get_position_num({3, 4}) -> 999;
get_position_num({3, 5}) -> 999;
get_position_num({3, 6}) -> 999;
get_position_num({3, 7}) -> 999;
get_position_num({3, 8}) -> 999;
get_position_num({3, 9}) -> 999;
get_position_num({3, 10}) -> 999;
get_position_num({3, 11}) -> 999;
get_position_num({3, 12}) -> 999;
get_position_num({3, 13}) -> 999;
get_position_num({3, 14}) -> 999;
get_position_num({3, 15}) -> 999;
get_position_num({3, 16}) -> 999;
get_position_num({3, 17}) -> 999;
get_position_num({3, 18}) -> 999;
get_position_num({3, 19}) -> 999;
get_position_num({3, 20}) -> 999;
get_position_num(_)->0.

get_limit_id(recall_position) -> 1; %% ?T("职位任免")
get_limit_id(verify_request) -> 2; %% ?T("审核入帮申请")
get_limit_id(kick_member) -> 3; %% ?T("踢除成员")
get_limit_id(set_sign) -> 4; %% ?T("修改宣言")
get_limit_id(guild_war) -> 5; %% ?T("公会战权限")
get_limit_id(set_apply) -> 6; %% ?T("申请权限设置")
get_limit_id(recruit) -> 7; %% ?T("招募权限")
get_limit_id(invite_join_guild) -> 8; %% ?T("邀请权限")
get_limit_id(guild_dun) -> 9; %% ?T("副本重置权限")
get_limit_id(world_guild_move) -> 10; %% ?T("公会要塞迁营")
get_limit_id(guild_rename) -> 11; %% ?T("公会改名")
get_limit_id(attack_city_select) -> 12; %% ?T("选择攻城目标")
get_limit_id(guild_merge) -> 13; %% ?T("公会合并权限")
get_limit_id(_)->0.

get(1) -> 
	#guild_data{
		lev = 1
		,exp = 750
		,num = 15
		,maintain = 0
	};
get(2) -> 
	#guild_data{
		lev = 2
		,exp = 1600
		,num = 16
		,maintain = 0
	};
get(3) -> 
	#guild_data{
		lev = 3
		,exp = 2560
		,num = 16
		,maintain = 0
	};
get(4) -> 
	#guild_data{
		lev = 4
		,exp = 4080
		,num = 17
		,maintain = 0
	};
get(5) -> 
	#guild_data{
		lev = 5
		,exp = 5780
		,num = 17
		,maintain = 0
	};
get(6) -> 
	#guild_data{
		lev = 6
		,exp = 8280
		,num = 18
		,maintain = 0
	};
get(7) -> 
	#guild_data{
		lev = 7
		,exp = 10800
		,num = 18
		,maintain = 0
	};
get(8) -> 
	#guild_data{
		lev = 8
		,exp = 14440
		,num = 19
		,maintain = 0
	};
get(9) -> 
	#guild_data{
		lev = 9
		,exp = 17860
		,num = 19
		,maintain = 0
	};
get(10) -> 
	#guild_data{
		lev = 10
		,exp = 22800
		,num = 20
		,maintain = 0
	};
get(11) -> 
	#guild_data{
		lev = 11
		,exp = 27200
		,num = 20
		,maintain = 0
	};
get(12) -> 
	#guild_data{
		lev = 12
		,exp = 33600
		,num = 21
		,maintain = 0
	};
get(13) -> 
	#guild_data{
		lev = 13
		,exp = 39060
		,num = 21
		,maintain = 0
	};
get(14) -> 
	#guild_data{
		lev = 14
		,exp = 47080
		,num = 22
		,maintain = 0
	};
get(15) -> 
	#guild_data{
		lev = 15
		,exp = 53680
		,num = 22
		,maintain = 0
	};
get(16) -> 
	#guild_data{
		lev = 16
		,exp = 63480
		,num = 23
		,maintain = 0
	};
get(17) -> 
	#guild_data{
		lev = 17
		,exp = 71300
		,num = 23
		,maintain = 0
	};
get(18) -> 
	#guild_data{
		lev = 18
		,exp = 83040
		,num = 24
		,maintain = 0
	};
get(19) -> 
	#guild_data{
		lev = 19
		,exp = 92160
		,num = 24
		,maintain = 0
	};
get(20) -> 
	#guild_data{
		lev = 20
		,exp = 106000
		,num = 25
		,maintain = 0
	};
get(_)->undefined.

get_donate(1) -> 
	#{
		id => 1
		,name => ?T("金币捐献")
		,loss => [{2,20000}]
		,gain => [{10,100},{16,50}]
	};
get_donate(2) -> 
	#{
		id => 2
		,name => ?T("钻石捐献")
		,loss => [{15,100}]
		,gain => [{10,250},{16,100}]
	};
get_donate(3) -> 
	#{
		id => 3
		,name => ?T("至尊捐献")
		,loss => [{15,300}]
		,gain => [{10,800},{16,200}]
	};
get_donate(_Info)-> ?ERR("get_donate_data_not_exist===>~w", [_Info]), undefined.

donate_box(1) -> 
	#{
		id => 1
		,box_val => 1000
		,rewards => [{10,50},{1,10000}]
		,effect_id => 109
	};
donate_box(2) -> 
	#{
		id => 2
		,box_val => 2000
		,rewards => [{10,100},{1,15000}]
		,effect_id => 108
	};
donate_box(3) -> 
	#{
		id => 3
		,box_val => 3000
		,rewards => [{10,200},{1,20000}]
		,effect_id => 110
	};
donate_box(_Info)-> ?ERR("donate_box_data_not_exist===>~w", [_Info]), undefined.

donate_boxes()->[1, 2, 3].

mem_red_packet(1) -> 
	#{
		id => 1
		,name => ?T("小清新红包")
		,type => 2
		,charge_id => 501
		,loss_item => [{10800,1}]
		,val => 600000
		,num => 10
		,assets => coin
		,price => 12
		,limit => 30
		,reward => [{3,120},{10,550}]
	};
mem_red_packet(2) -> 
	#{
		id => 2
		,name => ?T("高端大气红包")
		,type => 2
		,charge_id => 502
		,loss_item => [{10801,1}]
		,val => 500
		,num => 10
		,assets => gold
		,price => 50
		,limit => 20
		,reward => [{3,500},{10,650},{10403,4}]
	};
mem_red_packet(3) -> 
	#{
		id => 3
		,name => ?T("至尊土豪红包")
		,type => 2
		,charge_id => 503
		,val => 6480
		,num => 15
		,assets => gold
		,price => 648
		,limit => 10
		,reward => [{3,6480},{10,10000},{14001,12}]
	};
mem_red_packet(_Info)-> ?ERR("mem_red_packet_data_not_exist===>~w", [_Info]), undefined.

charge(501) -> {1, 2};
charge(502) -> {2, 2};
charge(503) -> {3, 2};
charge(_)->undefined.

get_const(create_gold) -> 100; %% ?T("创建消耗钻石")
get_const(day_exp_max) -> 3000; %% ?T("每日经验上限")
get_const(ad_free) -> 1; %% ?T("每日免费广告次数")
get_const(ad_cost) -> 20; %% ?T("发布广告消耗")
get_const(impeach_gold) -> [{15,300}]; %% ?T("弹劾会长所需费用/钻")
get_const(impeach_offline_day1) -> 3; %% ?T("会长X天不上线副会长可弹劾")
get_const(impeach_offline_day2) -> 7; %% ?T("会长X天不上线普通成员可弹劾")
get_const(rename_gold) -> 500; %% ?T("公会改名消耗钻石")
get_const(rename_time) -> 48; %% ?T("公会改名冷却时间/小时")
get_const(maintain_min_exp) -> 0; %% ?T("公会经验达到多少后自动解散")
get_const(maintain_start_time) -> 21600; %% ?T("创建公会后6小时后开启维护")
get_const(guild_merge_lev) -> 2; %% ?T("公会等级达到X级后才可合并")
get_const(merge_cost) -> 200; %% ?T("合并消耗钻石")
get_const(merge_time) -> 86400; %% ?T("合并发送请求持续时间（单位秒）")
get_const(guild_min_lev) -> 18; %% ?T("创建或加入公会所需等级")
get_const(recruit_cost) -> 20; %% ?T("招募消耗钻石")
get_const(recruit_limit) -> 5; %% ?T("每日招募限制次数")
get_const(red_packet_send) -> 10; %% ?T("每日发红包次数")
get_const(red_packet_get) -> 10; %% ?T("每日领取红包次数")
get_const(guild_quit_cd) -> 43200; %% ?T("退会再入会时间（单位：秒）")
get_const(game_rule) -> 1; %% ?T("1.会长拥有会内最高权限，拥有修改公会内部信息、管理成员、任命/罢免副会长等权限。\n2.公会可发布招募消息，发布后在世界聊天频道中显示。\n3.退出公会后，12小时内不可加入其他公会。\n4.捐献是提高公会经验的重要途径，提高公会经验可令公会升级，公会升级后会增加总人数上限和副会长职位上限，还可开启各种公会玩法。\n5.会长在离线3天时，副会长有权弹劾他成为新的会长；会长离线七天以上，所有成员可以弹劾他成为新的会长。\n6.每一类型公会红包每日只可发放10次，每日的00:00重置次数。")
get_const(game_rule1) -> 2; %% ?T("1.所有公会成员每天只可捐献1次（0点重置），从3种捐献中选择，不同捐献项带来的收益不一样，捐献时请留意\n2.捐献后可获得<div fontcolor=289b14>公会经验</div>和<div fontcolor=289b14>公会贡献</div>，捐献是提升公会等级的重要途径\n3.当天捐献后若更换公会，不可继续捐献")
get_const(maintain_vip_condition) -> 2; %% ?T("创建公会所需vip等级")
get_const(remove_limit) -> 10; %% ?T("联盟每日可踢人次数")
get_const(transfer_time_condition) -> 48; %% ?T("转让会长需要联盟创建x小时")
get_const(gold_donate_remove_limit) -> 3; %% ?T("联盟每日可踢捐钻石的人次数")
get_const(guild_limit_power_choice) -> {0,50000,100000,200000,400000,800000,1500000,3000000}; %% ?T("加入公会战力条件的分段")
get_const(guild_leader_create_guild_cd) -> 24; %% ?T("会长解散公会再建会CD(小时)")
get_const(guild_mem_create_guild_cd) -> 12; %% ?T("会员退会再建会CD(小时)")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.