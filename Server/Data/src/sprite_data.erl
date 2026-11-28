%%----------------------------------------------------
%% 此文件由数据工具生成 sprite_data.xml
%% 精灵配置表
%%----------------------------------------------------
-module(sprite_data).
-export([
	get_const/1,
	get_hatch_ids/0,
	get_hatch_cond/1,
	get_hatch_open_expend/1,
	get_need_time/1,
	get_lev_expend/1,
	get_lev_max/0,
	get_lev_mail_award/1,
	get_need_piont/1,
	get_hatch_award/1,
	get_baodi_count/1,
	get_baodi_quality/1,
	get_reset_award/1,
	get_egg_bids/0,
	get_del_piont/1,
	get_egg_buy_info/1,
	get_item_buy_info/1,
	get_tree_attr/0,
	get_lev_group/0,
	get_break_group/1,
	get_break_attr/1,
	get_tree_break_expend/1,
	get_limit_sprite_num/1,
	get_tree_max_lev/1,
	get_tree_lev_expend/1,
	get_sprite_skill/1,
	get_sprite_type/1,
	get_sprite_power/1,
	get_sprite_holiday_decompound/1,
	get_sprite_compound_info/1,
	get_all_sprites_plan/0,
	get_sprite_plan/1,
	get_sprite_type_team/1
]).
-include("common.hrl").
-include("attr.hrl").

get_const(sprite_unlocked_lv) -> 80; %% ?T("精灵系统将在80级开放")
get_const(hatch_desc) -> 1; %% ?T("Lv.<div fontcolor=#32CD32>0</div>；<div fontcolor=#32CD32>11</div>秒减一点孵化点；<div fontcolor=#32CD32>0</div>钻石；需要vip<div fontcolor=#32CD32>0</div>\nLv.<div fontcolor=#32CD32>1</div>；<div fontcolor=#32CD32>10</div>秒减一点孵化点；<div fontcolor=#32CD32>100</div>钻石；需要vip<div fontcolor=#32CD32>0</div>\nLv.<div fontcolor=#32CD32>2</div>；<div fontcolor=#32CD32>9</div>秒减一点孵化点；<div fontcolor=#32CD32>200</div>钻石；需要vip<div fontcolor=#32CD32>1</div>\nLv.<div fontcolor=#32CD32>3</div>；<div fontcolor=#32CD32>8</div>秒减一点孵化点；<div fontcolor=#32CD32>500</div>钻石；需要vip<div fontcolor=#32CD32>3</div>\nLv.<div fontcolor=#32CD32>4</div>；<div fontcolor=#32CD32>7</div>秒减一点孵化点；<div fontcolor=#32CD32>800</div>钻石；需要vip<div fontcolor=#32CD32>4</div>\nLv.<div fontcolor=#32CD32>5</div>；<div fontcolor=#32CD32>6</div>秒减一点孵化点；<div fontcolor=#32CD32>1200</div>钻石；需要vip<div fontcolor=#32CD32>5</div>\nLv.<div fontcolor=#32CD32>6</div>；<div fontcolor=#32CD32>5</div>秒减一点孵化点；<div fontcolor=#32CD32>1600</div>钻石；需要vip<div fontcolor=#32CD32>6</div>")
get_const(ancient_desc) -> 1; %% ?T("1.每个精灵都携带一种<div fontcolor=#32CD32>专属技能</div>，精灵融合可提升技能等级。\n2.玩家可以将精灵依附在古树上，借助古树的属性。\n3.依附在古树上的精灵，将作为特殊作战单位，在战斗中协同作战。\n4.古树唤醒后可解锁更多供精灵依附的位置。\n5.同名精灵只能依附<div fontcolor=#32CD32>一个</div>在古树身上。\n6.精灵的位置，决定了其技能在战斗中的<div fontcolor=#32CD32>施法顺序</div>。\n7.精灵通过<div fontcolor=#32CD32>精灵蛋孵化</div>获取，将精灵蛋置于灵窝中，等待一段时间随机孵化出一只精灵。\n8.通过<div fontcolor=#32CD32>挂机奖励、萌宠出行、冠军商店、活动、补充</div>等途径可获得相应数量的精灵蛋。\n9.除了正常孵化以外，多余精灵的<div fontcolor=#32CD32>羽化</div>也可以转化为古树复苏所需的奥术之尘。")
get_const(ancient_story) -> 1; %% ?T("卡达尔森林的中心屹立着一棵参天大树，精灵族视其为守护之树，并尊称其为“费普斯”。\n费普斯庇护着精灵一族生存的森林，而精灵们也以天生的精灵之力反哺费普斯，让其得以延续生命。\n没人能说得清费普斯已经存活了多少岁月了，就连费普斯也不能。现在的它只能记得那场大战几乎毁灭了所有的生命，众神陨落，旺盛如世界树无法逃避凋零的命运，神树费普斯自然也无法幸免于难。\n但某一天，费普斯发现自己竟然在一片绿意盎然的森林中醒来。只剩下枯枝残叶的身躯与周围显得格格不入，但这样的身躯之上竟然有小精灵居住着。\n感受着精灵们身上的充沛的精灵气息，费普斯突然明白了自己为何能够在沉睡中复苏，它对着居住在身上的小精灵们笑了笑，僵硬的树干让这个笑容看起来有点阴森。\n有着源源不断充沛的精灵之力，自己很快就能恢复到原来枝繁叶茂的模样，费普斯这样想着，卡达尔森林中传出了低沉的笑声。")
get_const(egg_buy_limit) -> 1; %% ?T("蛋蛋购买次数/每日")
get_const(egg_buy_price) -> {10603, [{3,2000000}]}; %% ?T("蛋蛋购买价格 （itemid_钻石价格）")
get_const(prop_buy_limit) -> 2; %% ?T("加速道具购买次数/每日")
get_const(prop_buy_price) -> {10701, [{3,100}]}; %% ?T("加速道具购买价格 (itemid_钻石价格）")
get_const(awake_gain) -> 10042; %% val_not_exist
get_const(daily_free_gift) -> [{10601,2}]; %% ?T("特权每日赠送道具")
get_const(end_time) -> 1300; %% ?T("孵化结束时，光效开始播放n毫秒后，请求弹窗。")
get_const(reborn_exhibition) -> [{39067,1},{10040,1}]; %% ?T("精灵重生获得预览")
get_const(reborn_tips) -> 1; %% ?T("1.本期限时重生只能选择<div fontcolor=#32CD32>圣林行者</div>与<div fontcolor=#32CD32>冰岩巨兽</div>,但无法重生一级圣林行者与一级冰岩巨兽\n2.重生会保留<div fontcolor=#32CD32>1个</div>一级精灵本体\n3.重生返还等同于精灵培养消耗所需本体数量的精灵之魂与全部奥术之尘\n4.精灵之魂能自选兑换除本期重生精灵外的任意现有的橙色精灵\n5.本期活动结束时间：<div fontcolor=#32CD32>2020年1月16号 0点</div>")
get_const(sprite_max_star_show) -> 5; %% ?T("图鉴显示最大星级")
get_const(hatch_rate) -> 5; %% ?T("孵化效率")
get_const(free_programmes) -> 2; %% ?T("精灵管理方案免费数量")
get_const(total_programmes) -> 10; %% ?T("精灵管理总方案数量")
get_const(programme_add_cost) -> {3,300}; %% ?T("精灵管理开启方案价格")
get_const(_)->undefined.

get_hatch_ids()->[1, 4, 5, 6, 2, 3].

get_hatch_cond(1) -> {lev, 80};
get_hatch_cond(4) -> {sprite_tree_lv, 15};
get_hatch_cond(5) -> {has_any_sprite,[113201,113202,113203,113204,113205,113206,113207,113208]};
get_hatch_cond(6) -> {sprite_power, 1200};
get_hatch_cond(2) -> {privilege,5};
get_hatch_cond(3) -> {privilege,5};
get_hatch_cond(_Info)-> ?ERR("get_hatch_cond_data_not_exist===>~w", [_Info]), undefined.

get_hatch_open_expend(1) -> [];
get_hatch_open_expend(4) -> [{3, 50}];
get_hatch_open_expend(5) -> [{3, 100}];
get_hatch_open_expend(6) -> [{3, 200}];
get_hatch_open_expend(2) -> [];
get_hatch_open_expend(3) -> [];
get_hatch_open_expend(_Info)-> ?ERR("get_hatch_open_expend_data_not_exist===>~w", [_Info]), undefined.

get_need_time(0) -> 0;
get_need_time(1) -> 0;
get_need_time(2) -> 0;
get_need_time(3) -> 0;
get_need_time(4) -> 0;
get_need_time(5) -> 0;
get_need_time(6) -> 0;
get_need_time(_Info)-> ?ERR("get_need_time_data_not_exist===>~w", [_Info]), undefined.

get_lev_expend(0) -> {0, [{3,0}]};
get_lev_expend(1) -> {0, [{3,100}]};
get_lev_expend(2) -> {1, [{3,200}]};
get_lev_expend(3) -> {3, [{3,500}]};
get_lev_expend(4) -> {4, [{3,800}]};
get_lev_expend(5) -> {5, [{3,1200}]};
get_lev_expend(6) -> {6, [{3,1600}]};
get_lev_expend(_Info)-> ?ERR("get_lev_expend_data_not_exist===>~w", [_Info]), undefined.

get_lev_max()->6.

get_lev_mail_award(0) -> [];
get_lev_mail_award(1) -> [{3,100}];
get_lev_mail_award(2) -> [{3,300}];
get_lev_mail_award(3) -> [{3,800}];
get_lev_mail_award(4) -> [{3,1600}];
get_lev_mail_award(5) -> [{3,2800}];
get_lev_mail_award(6) -> [{3,4400}];
get_lev_mail_award(_Info)-> ?ERR("get_lev_mail_award_data_not_exist===>~w", [_Info]), undefined.

get_need_piont(10601) -> 2880;
get_need_piont(10602) -> 5760;
get_need_piont(10603) -> 8640;
get_need_piont(_Info)-> ?ERR("get_need_piont_data_not_exist===>~w", [_Info]), undefined.

get_hatch_award(10601) -> {[81001], [], [], []};
get_hatch_award(10602) -> {[81002], [], [], [{10040,3}]};
get_hatch_award(10603) -> {[81003], [81004], [], [{10040,6}]};
get_hatch_award(_Info)-> ?ERR("get_hatch_award_data_not_exist===>~w", [_Info]), undefined.

get_baodi_count(10601) -> 0;
get_baodi_count(10602) -> 0;
get_baodi_count(10603) -> 14;
get_baodi_count(_)->0.

get_baodi_quality(10601) -> 999;
get_baodi_quality(10602) -> 999;
get_baodi_quality(10603) -> 4;
get_baodi_quality(_)->999.

get_reset_award(10601) -> [{10601,1}];
get_reset_award(10602) -> [{10601,2}];
get_reset_award(10603) -> [{10602,2}];
get_reset_award(_)->[].

get_egg_bids()->[10601, 10602, 10603].

get_del_piont(10701) -> 2592;
get_del_piont(10702) -> 12960;
get_del_piont(10703) -> 25920;
get_del_piont(_Info)-> ?ERR("get_del_piont_data_not_exist===>~w", [_Info]), undefined.

get_egg_buy_info(10601) -> {1, [{1,1200000}], 30};
get_egg_buy_info(10602) -> {1, [{3,300}], 5};
get_egg_buy_info(10603) -> {0, [], 0};
get_egg_buy_info(_Info)-> ?ERR("get_egg_buy_info_data_not_exist===>~w", [_Info]), undefined.

get_item_buy_info(10701) -> {1, [{3,15}], 20};
get_item_buy_info(10702) -> {1, [{3,75}], 20};
get_item_buy_info(10703) -> {1, [{3,150}], 20};
get_item_buy_info(_Info)-> ?ERR("get_item_buy_info_data_not_exist===>~w", [_Info]), undefined.

get_tree_attr() -> #attr{hp_max = 34450, atk = 5642, def = 200, speed = 100, crit_rate = 2000, crit_ratio = 1200, hit_magic = 0, dodge_magic = 0, hit_rate = 9999, dodge_rate = 0}.

get_lev_group() -> {405504, 115200, 10000, 5000}.

get_break_group(0) -> {1000, 1000, 1000, 1000};
get_break_group(1) -> {1300, 1300, 1000, 1000};
get_break_group(2) -> {1690, 1690, 1000, 1000};
get_break_group(3) -> {2197, 2197, 1000, 1000};
get_break_group(4) -> {2856, 2856, 1000, 1000};
get_break_group(5) -> {3712, 3712, 1000, 1000};
get_break_group(6) -> {4825, 4825, 1000, 1000};
get_break_group(7) -> {6272, 6272, 1000, 1000};
get_break_group(_Info)-> ?ERR("get_break_group_data_not_exist===>~w", [_Info]), undefined.

get_break_attr(0) -> [];
get_break_attr(1) -> [{hp_max,700},{atk,100},{def,10},{speed,5}];
get_break_attr(2) -> [{hp_max,1400},{atk,200},{def,20},{speed,10}];
get_break_attr(3) -> [{hp_max,2100},{atk,300},{def,30},{speed,15}];
get_break_attr(4) -> [{hp_max,2800},{atk,400},{def,40},{speed,20}];
get_break_attr(5) -> [{hp_max,3500},{atk,500},{def,50},{speed,25}];
get_break_attr(6) -> [{hp_max,4200},{atk,600},{def,60},{speed,30}];
get_break_attr(7) -> [{hp_max,4900},{atk,700},{def,70},{speed,35}];
get_break_attr(_)->[].

get_tree_break_expend(0) -> [{10041,1},{10040,50}];
get_tree_break_expend(1) -> [{10041,2},{10040,100}];
get_tree_break_expend(2) -> [{10041,3},{10040,150}];
get_tree_break_expend(3) -> [{10041,4},{10040,200}];
get_tree_break_expend(4) -> [{10041,6},{10040,250}];
get_tree_break_expend(5) -> [{10041,8},{10040,300}];
get_tree_break_expend(6) -> [{10041,10},{10040,350}];
get_tree_break_expend(7) -> [];
get_tree_break_expend(_Info)-> ?ERR("get_tree_break_expend_data_not_exist===>~w", [_Info]), undefined.

get_limit_sprite_num(0) -> 1;
get_limit_sprite_num(1) -> 2;
get_limit_sprite_num(2) -> 3;
get_limit_sprite_num(3) -> 4;
get_limit_sprite_num(4) -> 4;
get_limit_sprite_num(5) -> 4;
get_limit_sprite_num(6) -> 4;
get_limit_sprite_num(7) -> 4;
get_limit_sprite_num(_Info)-> ?ERR("get_limit_sprite_num_data_not_exist===>~w", [_Info]), undefined.

get_tree_max_lev(0) -> 10;
get_tree_max_lev(1) -> 30;
get_tree_max_lev(2) -> 50;
get_tree_max_lev(3) -> 80;
get_tree_max_lev(4) -> 110;
get_tree_max_lev(5) -> 140;
get_tree_max_lev(6) -> 170;
get_tree_max_lev(7) -> 200;
get_tree_max_lev(_Info)-> ?ERR("get_tree_max_lev_data_not_exist===>~w", [_Info]), undefined.

get_tree_lev_expend(1) -> [{10040,1},{1,50000}];
get_tree_lev_expend(2) -> [{10040,2},{1,100000}];
get_tree_lev_expend(3) -> [{10040,3},{1,150000}];
get_tree_lev_expend(4) -> [{10040,4},{1,200000}];
get_tree_lev_expend(5) -> [{10040,5},{1,250000}];
get_tree_lev_expend(6) -> [{10040,6},{1,300000}];
get_tree_lev_expend(7) -> [{10040,7},{1,350000}];
get_tree_lev_expend(8) -> [{10040,8},{1,400000}];
get_tree_lev_expend(9) -> [{10040,9},{1,450000}];
get_tree_lev_expend(10) -> [{10040,10},{1,500000}];
get_tree_lev_expend(11) -> [{10040,11},{1,550000}];
get_tree_lev_expend(12) -> [{10040,12},{1,600000}];
get_tree_lev_expend(13) -> [{10040,13},{1,650000}];
get_tree_lev_expend(14) -> [{10040,14},{1,700000}];
get_tree_lev_expend(15) -> [{10040,15},{1,750000}];
get_tree_lev_expend(16) -> [{10040,16},{1,800000}];
get_tree_lev_expend(17) -> [{10040,17},{1,850000}];
get_tree_lev_expend(18) -> [{10040,18},{1,900000}];
get_tree_lev_expend(19) -> [{10040,19},{1,950000}];
get_tree_lev_expend(20) -> [{10040,20},{1,1000000}];
get_tree_lev_expend(21) -> [{10040,21},{1,1050000}];
get_tree_lev_expend(22) -> [{10040,22},{1,1100000}];
get_tree_lev_expend(23) -> [{10040,23},{1,1150000}];
get_tree_lev_expend(24) -> [{10040,24},{1,1200000}];
get_tree_lev_expend(25) -> [{10040,25},{1,1250000}];
get_tree_lev_expend(26) -> [{10040,26},{1,1300000}];
get_tree_lev_expend(27) -> [{10040,27},{1,1350000}];
get_tree_lev_expend(28) -> [{10040,28},{1,1400000}];
get_tree_lev_expend(29) -> [{10040,30},{1,1500000}];
get_tree_lev_expend(30) -> [{10040,32},{1,1600000}];
get_tree_lev_expend(31) -> [{10040,34},{1,1700000}];
get_tree_lev_expend(32) -> [{10040,36},{1,1800000}];
get_tree_lev_expend(33) -> [{10040,38},{1,1900000}];
get_tree_lev_expend(34) -> [{10040,40},{1,2000000}];
get_tree_lev_expend(35) -> [{10040,42},{1,2100000}];
get_tree_lev_expend(36) -> [{10040,44},{1,2200000}];
get_tree_lev_expend(37) -> [{10040,46},{1,2300000}];
get_tree_lev_expend(38) -> [{10040,48},{1,2400000}];
get_tree_lev_expend(39) -> [{10040,50},{1,2500000}];
get_tree_lev_expend(40) -> [{10040,52},{1,2600000}];
get_tree_lev_expend(41) -> [{10040,54},{1,2700000}];
get_tree_lev_expend(42) -> [{10040,56},{1,2800000}];
get_tree_lev_expend(43) -> [{10040,58},{1,2900000}];
get_tree_lev_expend(44) -> [{10040,60},{1,3000000}];
get_tree_lev_expend(45) -> [{10040,62},{1,3100000}];
get_tree_lev_expend(46) -> [{10040,64},{1,3200000}];
get_tree_lev_expend(47) -> [{10040,66},{1,3300000}];
get_tree_lev_expend(48) -> [{10040,68},{1,3400000}];
get_tree_lev_expend(49) -> [{10040,70},{1,3500000}];
get_tree_lev_expend(50) -> [{10040,72},{1,3600000}];
get_tree_lev_expend(51) -> [{10040,74},{1,3700000}];
get_tree_lev_expend(52) -> [{10040,76},{1,3800000}];
get_tree_lev_expend(53) -> [{10040,78},{1,3900000}];
get_tree_lev_expend(54) -> [{10040,80},{1,4000000}];
get_tree_lev_expend(55) -> [{10040,82},{1,4100000}];
get_tree_lev_expend(56) -> [{10040,84},{1,4200000}];
get_tree_lev_expend(57) -> [{10040,86},{1,4300000}];
get_tree_lev_expend(58) -> [{10040,88},{1,4400000}];
get_tree_lev_expend(59) -> [{10040,90},{1,4500000}];
get_tree_lev_expend(60) -> [{10040,92},{1,4600000}];
get_tree_lev_expend(61) -> [{10040,94},{1,4700000}];
get_tree_lev_expend(62) -> [{10040,96},{1,4800000}];
get_tree_lev_expend(63) -> [{10040,98},{1,4900000}];
get_tree_lev_expend(64) -> [{10040,100},{1,5000000}];
get_tree_lev_expend(65) -> [{10040,102},{1,5100000}];
get_tree_lev_expend(66) -> [{10040,104},{1,5200000}];
get_tree_lev_expend(67) -> [{10040,106},{1,5300000}];
get_tree_lev_expend(68) -> [{10040,108},{1,5400000}];
get_tree_lev_expend(69) -> [{10040,110},{1,5500000}];
get_tree_lev_expend(70) -> [{10040,112},{1,5600000}];
get_tree_lev_expend(71) -> [{10040,114},{1,5700000}];
get_tree_lev_expend(72) -> [{10040,116},{1,5800000}];
get_tree_lev_expend(73) -> [{10040,118},{1,5900000}];
get_tree_lev_expend(74) -> [{10040,120},{1,6000000}];
get_tree_lev_expend(75) -> [{10040,122},{1,6100000}];
get_tree_lev_expend(76) -> [{10040,124},{1,6200000}];
get_tree_lev_expend(77) -> [{10040,126},{1,6300000}];
get_tree_lev_expend(78) -> [{10040,128},{1,6400000}];
get_tree_lev_expend(79) -> [{10040,130},{1,6500000}];
get_tree_lev_expend(80) -> [{10040,132},{1,6600000}];
get_tree_lev_expend(81) -> [{10040,134},{1,6700000}];
get_tree_lev_expend(82) -> [{10040,136},{1,6800000}];
get_tree_lev_expend(83) -> [{10040,138},{1,6900000}];
get_tree_lev_expend(84) -> [{10040,140},{1,7000000}];
get_tree_lev_expend(85) -> [{10040,142},{1,7100000}];
get_tree_lev_expend(86) -> [{10040,144},{1,7200000}];
get_tree_lev_expend(87) -> [{10040,146},{1,7300000}];
get_tree_lev_expend(88) -> [{10040,148},{1,7400000}];
get_tree_lev_expend(89) -> [{10040,150},{1,7500000}];
get_tree_lev_expend(90) -> [{10040,152},{1,7600000}];
get_tree_lev_expend(91) -> [{10040,154},{1,7700000}];
get_tree_lev_expend(92) -> [{10040,156},{1,7800000}];
get_tree_lev_expend(93) -> [{10040,158},{1,7900000}];
get_tree_lev_expend(94) -> [{10040,160},{1,8000000}];
get_tree_lev_expend(95) -> [{10040,162},{1,8100000}];
get_tree_lev_expend(96) -> [{10040,164},{1,8200000}];
get_tree_lev_expend(97) -> [{10040,166},{1,8300000}];
get_tree_lev_expend(98) -> [{10040,168},{1,8400000}];
get_tree_lev_expend(99) -> [{10040,170},{1,8500000}];
get_tree_lev_expend(100) -> [{10040,172},{1,8600000}];
get_tree_lev_expend(101) -> [{10040,174},{1,8700000}];
get_tree_lev_expend(102) -> [{10040,176},{1,8800000}];
get_tree_lev_expend(103) -> [{10040,178},{1,8900000}];
get_tree_lev_expend(104) -> [{10040,180},{1,9000000}];
get_tree_lev_expend(105) -> [{10040,182},{1,9100000}];
get_tree_lev_expend(106) -> [{10040,184},{1,9200000}];
get_tree_lev_expend(107) -> [{10040,186},{1,9300000}];
get_tree_lev_expend(108) -> [{10040,188},{1,9400000}];
get_tree_lev_expend(109) -> [{10040,190},{1,9500000}];
get_tree_lev_expend(110) -> [{10040,192},{1,9600000}];
get_tree_lev_expend(111) -> [{10040,194},{1,9700000}];
get_tree_lev_expend(112) -> [{10040,196},{1,9800000}];
get_tree_lev_expend(113) -> [{10040,198},{1,9900000}];
get_tree_lev_expend(114) -> [{10040,200},{1,10000000}];
get_tree_lev_expend(115) -> [{10040,202},{1,10100000}];
get_tree_lev_expend(116) -> [{10040,204},{1,10200000}];
get_tree_lev_expend(117) -> [{10040,206},{1,10300000}];
get_tree_lev_expend(118) -> [{10040,208},{1,10400000}];
get_tree_lev_expend(119) -> [{10040,210},{1,10500000}];
get_tree_lev_expend(120) -> [{10040,212},{1,10600000}];
get_tree_lev_expend(121) -> [{10040,214},{1,10700000}];
get_tree_lev_expend(122) -> [{10040,216},{1,10800000}];
get_tree_lev_expend(123) -> [{10040,218},{1,10900000}];
get_tree_lev_expend(124) -> [{10040,220},{1,11000000}];
get_tree_lev_expend(125) -> [{10040,222},{1,11100000}];
get_tree_lev_expend(126) -> [{10040,224},{1,11200000}];
get_tree_lev_expend(127) -> [{10040,226},{1,11300000}];
get_tree_lev_expend(128) -> [{10040,228},{1,11400000}];
get_tree_lev_expend(129) -> [{10040,230},{1,11500000}];
get_tree_lev_expend(130) -> [{10040,232},{1,11600000}];
get_tree_lev_expend(131) -> [{10040,234},{1,11700000}];
get_tree_lev_expend(132) -> [{10040,236},{1,11800000}];
get_tree_lev_expend(133) -> [{10040,238},{1,11900000}];
get_tree_lev_expend(134) -> [{10040,240},{1,12000000}];
get_tree_lev_expend(135) -> [{10040,242},{1,12100000}];
get_tree_lev_expend(136) -> [{10040,244},{1,12200000}];
get_tree_lev_expend(137) -> [{10040,246},{1,12300000}];
get_tree_lev_expend(138) -> [{10040,248},{1,12400000}];
get_tree_lev_expend(139) -> [{10040,250},{1,12500000}];
get_tree_lev_expend(140) -> [{10040,252},{1,12600000}];
get_tree_lev_expend(141) -> [{10040,254},{1,12700000}];
get_tree_lev_expend(142) -> [{10040,256},{1,12800000}];
get_tree_lev_expend(143) -> [{10040,258},{1,12900000}];
get_tree_lev_expend(144) -> [{10040,260},{1,13000000}];
get_tree_lev_expend(145) -> [{10040,262},{1,13100000}];
get_tree_lev_expend(146) -> [{10040,264},{1,13200000}];
get_tree_lev_expend(147) -> [{10040,266},{1,13300000}];
get_tree_lev_expend(148) -> [{10040,268},{1,13400000}];
get_tree_lev_expend(149) -> [{10040,270},{1,13500000}];
get_tree_lev_expend(150) -> [{10040,272},{1,13600000}];
get_tree_lev_expend(151) -> [{10040,274},{1,13700000}];
get_tree_lev_expend(152) -> [{10040,276},{1,13800000}];
get_tree_lev_expend(153) -> [{10040,278},{1,13900000}];
get_tree_lev_expend(154) -> [{10040,280},{1,14000000}];
get_tree_lev_expend(155) -> [{10040,282},{1,14100000}];
get_tree_lev_expend(156) -> [{10040,284},{1,14200000}];
get_tree_lev_expend(157) -> [{10040,286},{1,14300000}];
get_tree_lev_expend(158) -> [{10040,288},{1,14400000}];
get_tree_lev_expend(159) -> [{10040,290},{1,14500000}];
get_tree_lev_expend(160) -> [{10040,292},{1,14600000}];
get_tree_lev_expend(161) -> [{10040,294},{1,14700000}];
get_tree_lev_expend(162) -> [{10040,296},{1,14800000}];
get_tree_lev_expend(163) -> [{10040,298},{1,14900000}];
get_tree_lev_expend(164) -> [{10040,300},{1,15000000}];
get_tree_lev_expend(165) -> [{10040,302},{1,15100000}];
get_tree_lev_expend(166) -> [{10040,304},{1,15200000}];
get_tree_lev_expend(167) -> [{10040,306},{1,15300000}];
get_tree_lev_expend(168) -> [{10040,308},{1,15400000}];
get_tree_lev_expend(169) -> [{10040,310},{1,15500000}];
get_tree_lev_expend(170) -> [{10040,312},{1,15600000}];
get_tree_lev_expend(171) -> [{10040,314},{1,15700000}];
get_tree_lev_expend(172) -> [{10040,316},{1,15800000}];
get_tree_lev_expend(173) -> [{10040,318},{1,15900000}];
get_tree_lev_expend(174) -> [{10040,320},{1,16000000}];
get_tree_lev_expend(175) -> [{10040,322},{1,16100000}];
get_tree_lev_expend(176) -> [{10040,324},{1,16200000}];
get_tree_lev_expend(177) -> [{10040,326},{1,16300000}];
get_tree_lev_expend(178) -> [{10040,328},{1,16400000}];
get_tree_lev_expend(179) -> [{10040,330},{1,16500000}];
get_tree_lev_expend(180) -> [{10040,332},{1,16600000}];
get_tree_lev_expend(181) -> [{10040,334},{1,16700000}];
get_tree_lev_expend(182) -> [{10040,336},{1,16800000}];
get_tree_lev_expend(183) -> [{10040,338},{1,16900000}];
get_tree_lev_expend(184) -> [{10040,340},{1,17000000}];
get_tree_lev_expend(185) -> [{10040,342},{1,17100000}];
get_tree_lev_expend(186) -> [{10040,344},{1,17200000}];
get_tree_lev_expend(187) -> [{10040,346},{1,17300000}];
get_tree_lev_expend(188) -> [{10040,348},{1,17400000}];
get_tree_lev_expend(189) -> [{10040,350},{1,17500000}];
get_tree_lev_expend(190) -> [{10040,352},{1,17600000}];
get_tree_lev_expend(191) -> [{10040,354},{1,17700000}];
get_tree_lev_expend(192) -> [{10040,356},{1,17800000}];
get_tree_lev_expend(193) -> [{10040,358},{1,17900000}];
get_tree_lev_expend(194) -> [{10040,360},{1,18000000}];
get_tree_lev_expend(195) -> [{10040,362},{1,18100000}];
get_tree_lev_expend(196) -> [{10040,364},{1,18200000}];
get_tree_lev_expend(197) -> [{10040,366},{1,18300000}];
get_tree_lev_expend(198) -> [{10040,368},{1,18400000}];
get_tree_lev_expend(199) -> [{10040,370},{1,18500000}];
get_tree_lev_expend(_Info)-> ?ERR("get_tree_lev_expend_data_not_exist===>~w", [_Info]), undefined.

get_sprite_skill(111001) -> 21011;
get_sprite_skill(111002) -> 21021;
get_sprite_skill(111003) -> 21031;
get_sprite_skill(111004) -> 21041;
get_sprite_skill(111005) -> 21051;
get_sprite_skill(112001) -> 22011;
get_sprite_skill(112002) -> 22021;
get_sprite_skill(112003) -> 22031;
get_sprite_skill(112004) -> 22041;
get_sprite_skill(113001) -> 23011;
get_sprite_skill(113002) -> 23021;
get_sprite_skill(113003) -> 23031;
get_sprite_skill(113004) -> 23041;
get_sprite_skill(113005) -> 23051;
get_sprite_skill(113006) -> 23061;
get_sprite_skill(113007) -> 23071;
get_sprite_skill(113008) -> 23081;
get_sprite_skill(111101) -> 21012;
get_sprite_skill(111102) -> 21022;
get_sprite_skill(111103) -> 21032;
get_sprite_skill(111104) -> 21042;
get_sprite_skill(111105) -> 21052;
get_sprite_skill(112101) -> 22012;
get_sprite_skill(112102) -> 22022;
get_sprite_skill(112103) -> 22032;
get_sprite_skill(112104) -> 22042;
get_sprite_skill(113101) -> 23012;
get_sprite_skill(113102) -> 23022;
get_sprite_skill(113103) -> 23032;
get_sprite_skill(113104) -> 23042;
get_sprite_skill(113105) -> 23052;
get_sprite_skill(113106) -> 23062;
get_sprite_skill(113107) -> 23072;
get_sprite_skill(113108) -> 23082;
get_sprite_skill(111201) -> 21013;
get_sprite_skill(111202) -> 21023;
get_sprite_skill(111203) -> 21033;
get_sprite_skill(111204) -> 21043;
get_sprite_skill(111205) -> 21053;
get_sprite_skill(112201) -> 22013;
get_sprite_skill(112202) -> 22023;
get_sprite_skill(112203) -> 22033;
get_sprite_skill(112204) -> 22043;
get_sprite_skill(113201) -> 23013;
get_sprite_skill(113202) -> 23023;
get_sprite_skill(113203) -> 23033;
get_sprite_skill(113204) -> 23043;
get_sprite_skill(113205) -> 23053;
get_sprite_skill(113206) -> 23063;
get_sprite_skill(113207) -> 23073;
get_sprite_skill(113208) -> 23083;
get_sprite_skill(111301) -> 21014;
get_sprite_skill(111302) -> 21024;
get_sprite_skill(111303) -> 21034;
get_sprite_skill(111304) -> 21044;
get_sprite_skill(111305) -> 21054;
get_sprite_skill(112301) -> 22014;
get_sprite_skill(112302) -> 22024;
get_sprite_skill(112303) -> 22034;
get_sprite_skill(112304) -> 22044;
get_sprite_skill(113301) -> 23014;
get_sprite_skill(113302) -> 23024;
get_sprite_skill(113303) -> 23034;
get_sprite_skill(113304) -> 23044;
get_sprite_skill(113305) -> 23054;
get_sprite_skill(113306) -> 23064;
get_sprite_skill(113307) -> 23074;
get_sprite_skill(113308) -> 23084;
get_sprite_skill(111401) -> 21015;
get_sprite_skill(111402) -> 21025;
get_sprite_skill(111403) -> 21035;
get_sprite_skill(111404) -> 21045;
get_sprite_skill(111405) -> 21055;
get_sprite_skill(112401) -> 22015;
get_sprite_skill(112402) -> 22025;
get_sprite_skill(112403) -> 22035;
get_sprite_skill(112404) -> 22045;
get_sprite_skill(113401) -> 23015;
get_sprite_skill(113402) -> 23025;
get_sprite_skill(113403) -> 23035;
get_sprite_skill(113404) -> 23045;
get_sprite_skill(113405) -> 23055;
get_sprite_skill(113406) -> 23065;
get_sprite_skill(113407) -> 23075;
get_sprite_skill(113408) -> 23085;
get_sprite_skill(_)->[].

get_sprite_type(111001) -> 1;
get_sprite_type(111002) -> 2;
get_sprite_type(111003) -> 3;
get_sprite_type(111004) -> 4;
get_sprite_type(111005) -> 5;
get_sprite_type(112001) -> 6;
get_sprite_type(112002) -> 7;
get_sprite_type(112003) -> 8;
get_sprite_type(112004) -> 9;
get_sprite_type(113001) -> 10;
get_sprite_type(113002) -> 11;
get_sprite_type(113003) -> 12;
get_sprite_type(113004) -> 13;
get_sprite_type(113005) -> 14;
get_sprite_type(113006) -> 15;
get_sprite_type(113007) -> 16;
get_sprite_type(113008) -> 17;
get_sprite_type(111101) -> 1;
get_sprite_type(111102) -> 2;
get_sprite_type(111103) -> 3;
get_sprite_type(111104) -> 4;
get_sprite_type(111105) -> 5;
get_sprite_type(112101) -> 6;
get_sprite_type(112102) -> 7;
get_sprite_type(112103) -> 8;
get_sprite_type(112104) -> 9;
get_sprite_type(113101) -> 10;
get_sprite_type(113102) -> 11;
get_sprite_type(113103) -> 12;
get_sprite_type(113104) -> 13;
get_sprite_type(113105) -> 14;
get_sprite_type(113106) -> 15;
get_sprite_type(113107) -> 16;
get_sprite_type(113108) -> 17;
get_sprite_type(111201) -> 1;
get_sprite_type(111202) -> 2;
get_sprite_type(111203) -> 3;
get_sprite_type(111204) -> 4;
get_sprite_type(111205) -> 5;
get_sprite_type(112201) -> 6;
get_sprite_type(112202) -> 7;
get_sprite_type(112203) -> 8;
get_sprite_type(112204) -> 9;
get_sprite_type(113201) -> 10;
get_sprite_type(113202) -> 11;
get_sprite_type(113203) -> 12;
get_sprite_type(113204) -> 13;
get_sprite_type(113205) -> 14;
get_sprite_type(113206) -> 15;
get_sprite_type(113207) -> 16;
get_sprite_type(113208) -> 17;
get_sprite_type(111301) -> 1;
get_sprite_type(111302) -> 2;
get_sprite_type(111303) -> 3;
get_sprite_type(111304) -> 4;
get_sprite_type(111305) -> 5;
get_sprite_type(112301) -> 6;
get_sprite_type(112302) -> 7;
get_sprite_type(112303) -> 8;
get_sprite_type(112304) -> 9;
get_sprite_type(113301) -> 10;
get_sprite_type(113302) -> 11;
get_sprite_type(113303) -> 12;
get_sprite_type(113304) -> 13;
get_sprite_type(113305) -> 14;
get_sprite_type(113306) -> 15;
get_sprite_type(113307) -> 16;
get_sprite_type(113308) -> 17;
get_sprite_type(111401) -> 1;
get_sprite_type(111402) -> 2;
get_sprite_type(111403) -> 3;
get_sprite_type(111404) -> 4;
get_sprite_type(111405) -> 5;
get_sprite_type(112401) -> 6;
get_sprite_type(112402) -> 7;
get_sprite_type(112403) -> 8;
get_sprite_type(112404) -> 9;
get_sprite_type(113401) -> 10;
get_sprite_type(113402) -> 11;
get_sprite_type(113403) -> 12;
get_sprite_type(113404) -> 13;
get_sprite_type(113405) -> 14;
get_sprite_type(113406) -> 15;
get_sprite_type(113407) -> 16;
get_sprite_type(113408) -> 17;
get_sprite_type(_)->undefined.

get_sprite_power(111001) -> 50;
get_sprite_power(111002) -> 50;
get_sprite_power(111003) -> 75;
get_sprite_power(111004) -> 75;
get_sprite_power(111005) -> 50;
get_sprite_power(112001) -> 150;
get_sprite_power(112002) -> 150;
get_sprite_power(112003) -> 150;
get_sprite_power(112004) -> 150;
get_sprite_power(113001) -> 475;
get_sprite_power(113002) -> 500;
get_sprite_power(113003) -> 475;
get_sprite_power(113004) -> 500;
get_sprite_power(113005) -> 500;
get_sprite_power(113006) -> 500;
get_sprite_power(113007) -> 500;
get_sprite_power(113008) -> 500;
get_sprite_power(111101) -> 100;
get_sprite_power(111102) -> 100;
get_sprite_power(111103) -> 150;
get_sprite_power(111104) -> 150;
get_sprite_power(111105) -> 100;
get_sprite_power(112101) -> 300;
get_sprite_power(112102) -> 300;
get_sprite_power(112103) -> 300;
get_sprite_power(112104) -> 300;
get_sprite_power(113101) -> 950;
get_sprite_power(113102) -> 1000;
get_sprite_power(113103) -> 950;
get_sprite_power(113104) -> 1000;
get_sprite_power(113105) -> 1000;
get_sprite_power(113106) -> 1000;
get_sprite_power(113107) -> 1000;
get_sprite_power(113108) -> 1000;
get_sprite_power(111201) -> 200;
get_sprite_power(111202) -> 200;
get_sprite_power(111203) -> 300;
get_sprite_power(111204) -> 300;
get_sprite_power(111205) -> 200;
get_sprite_power(112201) -> 600;
get_sprite_power(112202) -> 600;
get_sprite_power(112203) -> 600;
get_sprite_power(112204) -> 600;
get_sprite_power(113201) -> 1900;
get_sprite_power(113202) -> 2000;
get_sprite_power(113203) -> 1900;
get_sprite_power(113204) -> 2000;
get_sprite_power(113205) -> 2000;
get_sprite_power(113206) -> 2000;
get_sprite_power(113207) -> 2000;
get_sprite_power(113208) -> 2000;
get_sprite_power(111301) -> 350;
get_sprite_power(111302) -> 350;
get_sprite_power(111303) -> 525;
get_sprite_power(111304) -> 525;
get_sprite_power(111305) -> 350;
get_sprite_power(112301) -> 1050;
get_sprite_power(112302) -> 1050;
get_sprite_power(112303) -> 1050;
get_sprite_power(112304) -> 1050;
get_sprite_power(113301) -> 3325;
get_sprite_power(113302) -> 3500;
get_sprite_power(113303) -> 3325;
get_sprite_power(113304) -> 3500;
get_sprite_power(113305) -> 3500;
get_sprite_power(113306) -> 3500;
get_sprite_power(113307) -> 3500;
get_sprite_power(113308) -> 3500;
get_sprite_power(111401) -> 550;
get_sprite_power(111402) -> 550;
get_sprite_power(111403) -> 825;
get_sprite_power(111404) -> 825;
get_sprite_power(111405) -> 550;
get_sprite_power(112401) -> 1650;
get_sprite_power(112402) -> 1650;
get_sprite_power(112403) -> 1650;
get_sprite_power(112404) -> 1650;
get_sprite_power(113401) -> 5225;
get_sprite_power(113402) -> 5500;
get_sprite_power(113403) -> 5225;
get_sprite_power(113404) -> 5500;
get_sprite_power(113405) -> 5500;
get_sprite_power(113406) -> 5500;
get_sprite_power(113407) -> 5500;
get_sprite_power(113408) -> 5500;
get_sprite_power(_)->0.

get_sprite_holiday_decompound({17422, 113104}) -> [{39067,1},{10040,10},{113004,1}];
get_sprite_holiday_decompound({17422, 113204}) -> [{39067,3},{10040,50},{113004,1}];
get_sprite_holiday_decompound({17422, 113304}) -> [{39067,6},{10040,170},{113004,1}];
get_sprite_holiday_decompound({17422, 113404}) -> [{39067,10},{10040,410},{113004,1}];
get_sprite_holiday_decompound({17422, 113107}) -> [{39067,1},{10040,10},{113007,1}];
get_sprite_holiday_decompound({17422, 113207}) -> [{39067,3},{10040,50},{113007,1}];
get_sprite_holiday_decompound({17422, 113307}) -> [{39067,6},{10040,170},{113007,1}];
get_sprite_holiday_decompound({17422, 113407}) -> [{39067,10},{10040,410},{113007,1}];
get_sprite_holiday_decompound(_)->undefined.

get_sprite_compound_info(111001) -> {[{111001,1},{10040,10}], 111101};
get_sprite_compound_info(111002) -> {[{111002,1},{10040,10}], 111102};
get_sprite_compound_info(111003) -> {[{111003,1},{10040,10}], 111103};
get_sprite_compound_info(111004) -> {[{111004,1},{10040,10}], 111104};
get_sprite_compound_info(111005) -> {[{111005,1},{10040,10}], 111105};
get_sprite_compound_info(112001) -> {[{112001,1},{10040,10}], 112101};
get_sprite_compound_info(112002) -> {[{112002,1},{10040,10}], 112102};
get_sprite_compound_info(112003) -> {[{112003,1},{10040,10}], 112103};
get_sprite_compound_info(112004) -> {[{112004,1},{10040,10}], 112104};
get_sprite_compound_info(113001) -> {[{113001,1},{10040,10}], 113101};
get_sprite_compound_info(113002) -> {[{113002,1},{10040,10}], 113102};
get_sprite_compound_info(113003) -> {[{113003,1},{10040,10}], 113103};
get_sprite_compound_info(113004) -> {[{113004,1},{10040,10}], 113104};
get_sprite_compound_info(113005) -> {[{113005,1},{10040,10}], 113105};
get_sprite_compound_info(113006) -> {[{113006,1},{10040,10}], 113106};
get_sprite_compound_info(113007) -> {[{113007,1},{10040,10}], 113107};
get_sprite_compound_info(113008) -> {[{113008,1},{10040,10}], 113108};
get_sprite_compound_info(111101) -> {[{111001,2},{10040,40}], 111201};
get_sprite_compound_info(111102) -> {[{111002,2},{10040,40}], 111202};
get_sprite_compound_info(111103) -> {[{111003,2},{10040,40}], 111203};
get_sprite_compound_info(111104) -> {[{111004,2},{10040,40}], 111204};
get_sprite_compound_info(111105) -> {[{111005,2},{10040,40}], 111205};
get_sprite_compound_info(112101) -> {[{112001,2},{10040,40}], 112201};
get_sprite_compound_info(112102) -> {[{112002,2},{10040,40}], 112202};
get_sprite_compound_info(112103) -> {[{112003,2},{10040,40}], 112203};
get_sprite_compound_info(112104) -> {[{112004,2},{10040,40}], 112204};
get_sprite_compound_info(113101) -> {[{113001,2},{10040,40}], 113201};
get_sprite_compound_info(113102) -> {[{113002,2},{10040,40}], 113202};
get_sprite_compound_info(113103) -> {[{113003,2},{10040,40}], 113203};
get_sprite_compound_info(113104) -> {[{113004,2},{10040,40}], 113204};
get_sprite_compound_info(113105) -> {[{113005,2},{10040,40}], 113205};
get_sprite_compound_info(113106) -> {[{113006,2},{10040,40}], 113206};
get_sprite_compound_info(113107) -> {[{113007,2},{10040,40}], 113207};
get_sprite_compound_info(113108) -> {[{113008,2},{10040,40}], 113208};
get_sprite_compound_info(111201) -> {[{111001,3},{10040,120}], 111301};
get_sprite_compound_info(111202) -> {[{111002,3},{10040,120}], 111302};
get_sprite_compound_info(111203) -> {[{111003,3},{10040,120}], 111303};
get_sprite_compound_info(111204) -> {[{111004,3},{10040,120}], 111304};
get_sprite_compound_info(111205) -> {[{111005,3},{10040,120}], 111305};
get_sprite_compound_info(112201) -> {[{112001,3},{10040,120}], 112301};
get_sprite_compound_info(112202) -> {[{112002,3},{10040,120}], 112302};
get_sprite_compound_info(112203) -> {[{112003,3},{10040,120}], 112303};
get_sprite_compound_info(112204) -> {[{112004,3},{10040,120}], 112304};
get_sprite_compound_info(113201) -> {[{113001,3},{10040,120}], 113301};
get_sprite_compound_info(113202) -> {[{113002,3},{10040,120}], 113302};
get_sprite_compound_info(113203) -> {[{113003,3},{10040,120}], 113303};
get_sprite_compound_info(113204) -> {[{113004,3},{10040,120}], 113304};
get_sprite_compound_info(113205) -> {[{113005,3},{10040,120}], 113305};
get_sprite_compound_info(113206) -> {[{113006,3},{10040,120}], 113306};
get_sprite_compound_info(113207) -> {[{113007,3},{10040,120}], 113307};
get_sprite_compound_info(113208) -> {[{113008,3},{10040,120}], 113308};
get_sprite_compound_info(111301) -> {[{111001,4},{10040,240}], 111401};
get_sprite_compound_info(111302) -> {[{111002,4},{10040,240}], 111402};
get_sprite_compound_info(111303) -> {[{111003,4},{10040,240}], 111403};
get_sprite_compound_info(111304) -> {[{111004,4},{10040,240}], 111404};
get_sprite_compound_info(111305) -> {[{111005,4},{10040,240}], 111405};
get_sprite_compound_info(112301) -> {[{112001,4},{10040,240}], 112401};
get_sprite_compound_info(112302) -> {[{112002,4},{10040,240}], 112402};
get_sprite_compound_info(112303) -> {[{112003,4},{10040,240}], 112403};
get_sprite_compound_info(112304) -> {[{112004,4},{10040,240}], 112404};
get_sprite_compound_info(113301) -> {[{113001,4},{10040,240}], 113401};
get_sprite_compound_info(113302) -> {[{113002,4},{10040,240}], 113402};
get_sprite_compound_info(113303) -> {[{113003,4},{10040,240}], 113403};
get_sprite_compound_info(113304) -> {[{113004,4},{10040,240}], 113404};
get_sprite_compound_info(113305) -> {[{113005,4},{10040,240}], 113405};
get_sprite_compound_info(113306) -> {[{113006,4},{10040,240}], 113406};
get_sprite_compound_info(113307) -> {[{113007,4},{10040,240}], 113407};
get_sprite_compound_info(113308) -> {[{113008,4},{10040,240}], 113408};
get_sprite_compound_info(10601) -> {[{10601,2},{1,100000}], 10602};
get_sprite_compound_info(_)->undefined.

get_all_sprites_plan()->[{8, ?T("方案8"), 0}, {7, ?T("方案7"), 0}, {6, ?T("方案6"), 0}, {5, ?T("方案5"), 0}, {4, ?T("方案4"), 0}, {3, ?T("方案3"), 1}, {2, ?T("方案2"), 1}, {1, ?T("方案1"), 1}].

get_sprite_plan(1) -> {?T("方案1"), []};
get_sprite_plan(2) -> {?T("方案2"), []};
get_sprite_plan(3) -> {?T("方案3"), []};
get_sprite_plan(4) -> {?T("方案4"), [{3,300}]};
get_sprite_plan(5) -> {?T("方案5"), [{3,400}]};
get_sprite_plan(6) -> {?T("方案6"), [{3,500}]};
get_sprite_plan(7) -> {?T("方案7"), [{3,600}]};
get_sprite_plan(8) -> {?T("方案8"), [{3,700}]};
get_sprite_plan(_Info)-> ?ERR("get_sprite_plan_data_not_exist===>~w", [_Info]), undefined.

get_sprite_type_team(95) -> 3;
get_sprite_type_team(19) -> 3;
get_sprite_type_team(20) -> 3;
get_sprite_type_team(97) -> 2;
get_sprite_type_team(99) -> 2;
get_sprite_type_team(_)->undefined.