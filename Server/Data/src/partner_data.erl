%%----------------------------------------------------
%% 此文件由数据工具生成 partner_data.xml
%% 伙伴配置数据
%%----------------------------------------------------
-module(partner_data).
-export([
	get_constant/1,
	list/0,
	get_base/1,
	get_attr/1,
	get_lev_attr/1,
	get_lev_expend/1,
	get_lev_get_item/1,
	get_break_levs/1,
	get_break_group_attr/1,
	get_break_attr/1,
	get_break_max_lev/1,
	get_break_expend/1,
	get_skill_num/1,
	get_break_get_item/1,
	get_break_limit/1,
	get_break_by_lev/1,
	get_stars_by_bid/1,
	get_star_attr/1,
	get_skills/1,
	get_star_max_lev/1,
	get_star_expend/1,
	get_star_other_expend/1,
	get_skill_order/1,
	get_star_group_attr/1,
	get_star_get_item1/1,
	get_star_get_item2/1,
	get_rebirth_get_item2/1,
	get_partner_item_id/1,
	get_rollback_star_list/0,
	get_rollback_info/1,
	get_compound_info/1,
	get_rand_list/1,
	get_buy_num_info/1,
	get_partner_location/1,
	get_partner_cystal_lev_limit/1
]).
-include("partner.hrl").
-include("common.hrl").
-include("attr.hrl").

get_constant(default_head_icon) -> 10401;
get_constant(initial_herobag_num) -> 150;
get_constant(artifact_one) -> {lev,100};
get_constant(artifact_two) -> {star,7};
get_constant(advanced_limit) -> [{1,1},{2,2},{3,3},{4,4},{5,5},{6,6},{7,6},{8,6},{9,6},{10,6},{11,6},{12,6},{13,6}];
get_constant(random_hero_icon) -> [{0,29105},{1,29105},{2,29205},{3,29305},{4,29405},{5,29505}];
get_constant(hero_man) -> 10401;
get_constant(hero_woman) -> 20402;
get_constant(source_hero_combination) -> [{0,3,29903},{0,4,29904},{0,5,29905},{1,3,29103},{1,4,29104},{1,5,29105},{2,3,29203},{2,4,29204},{2,5,29205},{3,3,29303},{3,4,29304},{3,5,29305},{4,3,27700},{4,4,29404},{4,5,29405},{5,3,28700},{5,4,29504},{5,5,29505},{0,6,29960},{1,6,29960},{2,6,29960},{3,6,29960},{4,6,29960},{5,6,29960}];
get_constant(game_rule1) -> 1;
get_constant(game_rule2) -> 2;
get_constant(vertical_zoom) -> [0.6,1.5];
get_constant(staropen11_world_lev) -> {world_lev,100};
get_constant(staropen12_world_lev) -> {world_lev,140};
get_constant(staropen11_player_lev) -> {lev,110};
get_constant(staropen12_player_lev) -> {lev,150};
get_constant(staropen13_limit_lev1) -> [{world_lev,170},{lev,170}];
get_constant(staropen13_limit_lev2) -> {lev,180};
get_constant(staropen13_limit_partner) -> {12,2};
get_constant(staropen11_3rd_open_limit) -> [{lev,100}, {hero_star, 10, 5}];
get_constant(staropen12_3rd_open_limit) -> [{lev,120}, {hero_star, 11, 5}];
get_constant(staropen13_3rd_open_limit) -> [{lev,150}, {hero_star, 12, 5}];
get_constant(star_11_show_lv) -> {lv,100};
get_constant(star_11_show_worldlv) -> {world_lev,90};
get_constant(star_12_show_lv) -> {lv,140};
get_constant(star_12_show_worldlv) -> {world_lev,130};
get_constant(star_13_show_lv) -> {lv,160};
get_constant(star_13_show_worldlv) -> {world_lev,160};
get_constant(holy_eqm_show_lev) -> {lv,90};
get_constant(reborn_condition) -> [{30507,10},{30507,11},{30507,12}];
get_constant(reborn_pre_reward) -> [{26406,1},{90503,1},{90900,1}];
get_constant(reborn_desc1) -> 1;
get_constant(reborn_desc2) -> 1;
get_constant(reborn_desc3) -> 1;
get_constant(reborn_cost) -> [{10010,5}];
get_constant(return_condition) -> [11,12,13];
get_constant(return_pre_reward) -> [{90900,1},{90501,1},{10001,1}];
get_constant(return_desc1) -> 1;
get_constant(return_desc2) -> 1;
get_constant(return_desc3) -> 1;
get_constant(return_cost) -> [{37005,5}];
get_constant(return_star) -> 10;
get_constant(return_lv) -> 255;
get_constant(return_stage) -> 6;
get_constant(return_rate) -> 800;
get_constant(reborn_skin_id) -> [{115,23043},{108,23022}];
get_constant(reborn_skin_reward) -> 39078;
get_constant(library_level) -> 10;
get_constant(hero_exchange_limit) -> 70;
get_constant(hero_return_limit) -> 70;
get_constant(hero_fragment_sign_star_4) -> [24800,24801,24802,24803,24804,25800,25801,25802,25803,25804,26800,26801,26802,26803,26804,27800,27801,27802,27803,28800,28801,28802,28803,29104,29204,29304,29404,29504,29904];
get_constant(hero_fragment_sign_star_5) -> [24900,24901,24902,24903,24904,24905,24906,24907,24908,24909,24910,25900,25901,25902,25903,25904,25905,25906,25907,25908,25909,25910,26900,26901,26902,26903,26904,26905,26906,26907,26908,26909,26910,27900,27901,27902,27903,27904,27905,27906,27907,27908,27909,28900,28901,28902,28903,28904,28905,28906,28907,28908,28909,29105,29205,29305,29405,29505,29905,29906];
get_constant(born_num) -> 3;
get_constant(born_cd_time) -> 180;
get_constant(born_limit_lev) -> 100;
get_constant(_)->undefined.

list()->[10101, 10201, 10202, 10301, 10302, 10303, 10304, 10305, 10401, 10402, 10403, 10404, 10405, 10501, 10502, 10503, 10504, 10505, 10506, 10507, 10508, 10509, 10510, 10511, 10512, 20101, 20201, 20202, 20301, 20302, 20303, 20304, 20305, 20401, 20402, 20403, 20404, 20405, 20501, 20502, 20503, 20504, 20505, 20506, 20507, 20508, 20509, 20510, 20511, 20512, 30101, 30201, 30202, 30301, 30302, 30303, 30304, 30305, 30401, 30402, 30403, 30404, 30405, 30501, 30502, 30503, 30504, 30505, 30506, 30507, 30508, 30509, 30510, 30511, 30512, 40301, 40401, 40402, 40403, 40404, 40501, 40502, 40503, 40504, 40505, 40506, 40507, 40508, 40509, 40510, 50301, 50401, 50402, 50403, 50404, 50501, 50502, 50503, 50504, 50505, 50506, 50507, 50508, 50509, 50510].

get_base(10101) -> 
	#partner_base_data{
		bid = 10101
		,name = ?T("莉莉丝")
		,type = 2
		,pos_type = 1
		,camp_type = 1
		,break_id = 101
		,init_star = 1
		,ai = 0
		,hook_skills = [259001]
		,other_skills = []
		,item_id = 24000
	};
get_base(10201) -> 
	#partner_base_data{
		bid = 10201
		,name = ?T("巫女")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 201
		,init_star = 2
		,ai = 0
		,hook_skills = [258901]
		,other_skills = []
		,item_id = 24100
	};
get_base(10202) -> 
	#partner_base_data{
		bid = 10202
		,name = ?T("兽族步兵")
		,type = 3
		,pos_type = 2
		,camp_type = 1
		,break_id = 201
		,init_star = 2
		,ai = 0
		,hook_skills = [260001]
		,other_skills = []
		,item_id = 24101
	};
get_base(10301) -> 
	#partner_base_data{
		bid = 10301
		,name = ?T("魔法女学徒")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [261001]
		,other_skills = []
		,item_id = 24200
	};
get_base(10302) -> 
	#partner_base_data{
		bid = 10302
		,name = ?T("美狄亚")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [262901]
		,other_skills = []
		,item_id = 24201
	};
get_base(10303) -> 
	#partner_base_data{
		bid = 10303
		,name = ?T("破坏者")
		,type = 4
		,pos_type = 1
		,camp_type = 1
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [264901]
		,other_skills = []
		,item_id = 24202
	};
get_base(10304) -> 
	#partner_base_data{
		bid = 10304
		,name = ?T("埃恩德隆")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [225901]
		,other_skills = []
		,item_id = 24203
	};
get_base(10305) -> 
	#partner_base_data{
		bid = 10305
		,name = ?T("月之骑士")
		,type = 3
		,pos_type = 2
		,camp_type = 1
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [263901]
		,other_skills = []
		,item_id = 24204
	};
get_base(10401) -> 
	#partner_base_data{
		bid = 10401
		,name = ?T("亚瑟")
		,type = 4
		,pos_type = 1
		,camp_type = 1
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [200901]
		,other_skills = []
		,item_id = 24300
	};
get_base(10402) -> 
	#partner_base_data{
		bid = 10402
		,name = ?T("竖琴海妖")
		,type = 5
		,pos_type = 2
		,camp_type = 1
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [246001]
		,other_skills = []
		,item_id = 24301
	};
get_base(10403) -> 
	#partner_base_data{
		bid = 10403
		,name = ?T("水元素")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [230001]
		,other_skills = []
		,item_id = 24302
	};
get_base(10404) -> 
	#partner_base_data{
		bid = 10404
		,name = ?T("冰晶魔法师")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [270901]
		,other_skills = []
		,item_id = 24303
	};
get_base(10405) -> 
	#partner_base_data{
		bid = 10405
		,name = ?T("娜迦侍女")
		,type = 5
		,pos_type = 2
		,camp_type = 1
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [255001]
		,other_skills = []
		,item_id = 24304
	};
get_base(10501) -> 
	#partner_base_data{
		bid = 10501
		,name = ?T("娜迦公主")
		,type = 5
		,pos_type = 2
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [216001]
		,other_skills = []
		,item_id = 24400
	};
get_base(10502) -> 
	#partner_base_data{
		bid = 10502
		,name = ?T("冰雪女王")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [151901]
		,other_skills = [151011,151111,151112,151113,151311,151312,151313,151021,151121,151122,151123,151321,151322,151323,151031,151131,151132,151133,151331,151332,151333]
		,item_id = 24401
	};
get_base(10503) -> 
	#partner_base_data{
		bid = 10503
		,name = ?T("冰霜巨龙")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [226901]
		,other_skills = []
		,item_id = 24402
	};
get_base(10504) -> 
	#partner_base_data{
		bid = 10504
		,name = ?T("泰坦")
		,type = 4
		,pos_type = 1
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [509901]
		,other_skills = [509011,509021,509031]
		,item_id = 24403
	};
get_base(10505) -> 
	#partner_base_data{
		bid = 10505
		,name = ?T("波塞冬")
		,type = 3
		,pos_type = 2
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [220001]
		,other_skills = []
		,item_id = 24404
	};
get_base(10506) -> 
	#partner_base_data{
		bid = 10506
		,name = ?T("派西斯")
		,type = 5
		,pos_type = 2
		,camp_type = 1
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [254001]
		,other_skills = []
		,item_id = 24405
	};
get_base(10507) -> 
	#partner_base_data{
		bid = 10507
		,name = ?T("少年梅林")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [243901]
		,other_skills = []
		,item_id = 24406
	};
get_base(10508) -> 
	#partner_base_data{
		bid = 10508
		,name = ?T("海宁芙")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [253901]
		,other_skills = []
		,item_id = 24407
	};
get_base(10509) -> 
	#partner_base_data{
		bid = 10509
		,name = ?T("阿瑞斯")
		,type = 4
		,pos_type = 1
		,camp_type = 1
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [240901]
		,other_skills = []
		,item_id = 24408
	};
get_base(10510) -> 
	#partner_base_data{
		bid = 10510
		,name = ?T("耶梦加得")
		,type = 2
		,pos_type = 3
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [513001]
		,other_skills = []
		,item_id = 24409
	};
get_base(10511) -> 
	#partner_base_data{
		bid = 10511
		,name = ?T("酒神")
		,type = 5
		,pos_type = 2
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [518901]
		,other_skills = []
		,item_id = 24410
	};
get_base(10512) -> 
	#partner_base_data{
		bid = 10512
		,name = ?T("利维坦")
		,type = 3
		,pos_type = 2
		,camp_type = 1
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [526901]
		,other_skills = []
		,item_id = 24411
	};
get_base(20101) -> 
	#partner_base_data{
		bid = 20101
		,name = ?T("地狱犬")
		,type = 3
		,pos_type = 1
		,camp_type = 2
		,break_id = 101
		,init_star = 1
		,ai = 0
		,hook_skills = [272001]
		,other_skills = []
		,item_id = 25000
	};
get_base(20201) -> 
	#partner_base_data{
		bid = 20201
		,name = ?T("死灵巫师")
		,type = 2
		,pos_type = 3
		,camp_type = 2
		,break_id = 201
		,init_star = 2
		,ai = 0
		,hook_skills = [273001]
		,other_skills = []
		,item_id = 25100
	};
get_base(20202) -> 
	#partner_base_data{
		bid = 20202
		,name = ?T("精灵希尔")
		,type = 5
		,pos_type = 2
		,camp_type = 2
		,break_id = 201
		,init_star = 2
		,ai = 0
		,hook_skills = [274001]
		,other_skills = []
		,item_id = 25101
	};
get_base(20301) -> 
	#partner_base_data{
		bid = 20301
		,name = ?T("邪狼·加鲁鲁")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [275001]
		,other_skills = []
		,item_id = 25200
	};
get_base(20302) -> 
	#partner_base_data{
		bid = 20302
		,name = ?T("矮人守卫")
		,type = 4
		,pos_type = 1
		,camp_type = 2
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [276901]
		,other_skills = []
		,item_id = 25201
	};
get_base(20303) -> 
	#partner_base_data{
		bid = 20303
		,name = ?T("维京海盗")
		,type = 3
		,pos_type = 1
		,camp_type = 2
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [277001]
		,other_skills = []
		,item_id = 25202
	};
get_base(20304) -> 
	#partner_base_data{
		bid = 20304
		,name = ?T("地狱火")
		,type = 2
		,pos_type = 3
		,camp_type = 2
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [278001]
		,other_skills = []
		,item_id = 25203
	};
get_base(20305) -> 
	#partner_base_data{
		bid = 20305
		,name = ?T("奥杜尔·铜须")
		,type = 2
		,pos_type = 3
		,camp_type = 2
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [279001]
		,other_skills = []
		,item_id = 25204
	};
get_base(20401) -> 
	#partner_base_data{
		bid = 20401
		,name = ?T("火枪艾克")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [205901]
		,other_skills = []
		,item_id = 25300
	};
get_base(20402) -> 
	#partner_base_data{
		bid = 20402
		,name = ?T("凯瑟琳")
		,type = 2
		,pos_type = 3
		,camp_type = 2
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [210901]
		,other_skills = []
		,item_id = 25301
	};
get_base(20403) -> 
	#partner_base_data{
		bid = 20403
		,name = ?T("阿伽门农")
		,type = 4
		,pos_type = 1
		,camp_type = 2
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [284901]
		,other_skills = []
		,item_id = 25302
	};
get_base(20404) -> 
	#partner_base_data{
		bid = 20404
		,name = ?T("雷诺·蛮锤")
		,type = 4
		,pos_type = 1
		,camp_type = 2
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [280901]
		,other_skills = [280311]
		,item_id = 25303
	};
get_base(20405) -> 
	#partner_base_data{
		bid = 20405
		,name = ?T("翼女")
		,type = 2
		,pos_type = 3
		,camp_type = 2
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [212001]
		,other_skills = []
		,item_id = 25304
	};
get_base(20501) -> 
	#partner_base_data{
		bid = 20501
		,name = ?T("炽天使")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [208001]
		,other_skills = []
		,item_id = 25400
	};
get_base(20502) -> 
	#partner_base_data{
		bid = 20502
		,name = ?T("炎魔之王")
		,type = 2
		,pos_type = 3
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [224001]
		,other_skills = []
		,item_id = 25401
	};
get_base(20503) -> 
	#partner_base_data{
		bid = 20503
		,name = ?T("剑豪卡赞")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [209001]
		,other_skills = []
		,item_id = 25402
	};
get_base(20504) -> 
	#partner_base_data{
		bid = 20504
		,name = ?T("菲尼克斯")
		,type = 4
		,pos_type = 1
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [213001]
		,other_skills = []
		,item_id = 25403
	};
get_base(20505) -> 
	#partner_base_data{
		bid = 20505
		,name = ?T("阿波罗")
		,type = 2
		,pos_type = 3
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [244901]
		,other_skills = []
		,item_id = 25404
	};
get_base(20506) -> 
	#partner_base_data{
		bid = 20506
		,name = ?T("吸血伯爵")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [223901]
		,other_skills = []
		,item_id = 25405
	};
get_base(20507) -> 
	#partner_base_data{
		bid = 20507
		,name = ?T("普罗米修斯")
		,type = 5
		,pos_type = 2
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [507901]
		,other_skills = []
		,item_id = 25406
	};
get_base(20508) -> 
	#partner_base_data{
		bid = 20508
		,name = ?T("瓦尔基里")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [506901]
		,other_skills = []
		,item_id = 25407
	};
get_base(20509) -> 
	#partner_base_data{
		bid = 20509
		,name = ?T("洛基")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [512001]
		,other_skills = []
		,item_id = 25408
	};
get_base(20510) -> 
	#partner_base_data{
		bid = 20510
		,name = ?T("哪吒")
		,type = 3
		,pos_type = 2
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [520001]
		,other_skills = []
		,item_id = 25409
	};
get_base(20511) -> 
	#partner_base_data{
		bid = 20511
		,name = ?T("海姆达尔")
		,type = 4
		,pos_type = 1
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [523901]
		,other_skills = []
		,item_id = 25410
	};
get_base(20512) -> 
	#partner_base_data{
		bid = 20512
		,name = ?T("阿奇丽")
		,type = 5
		,pos_type = 2
		,camp_type = 2
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [528201]
		,other_skills = []
		,item_id = 25411
	};
get_base(30101) -> 
	#partner_base_data{
		bid = 30101
		,name = ?T("树精灵")
		,type = 2
		,pos_type = 3
		,camp_type = 3
		,break_id = 101
		,init_star = 1
		,ai = 0
		,hook_skills = [265001]
		,other_skills = []
		,item_id = 26000
	};
get_base(30201) -> 
	#partner_base_data{
		bid = 30201
		,name = ?T("花精灵")
		,type = 5
		,pos_type = 2
		,camp_type = 3
		,break_id = 201
		,init_star = 2
		,ai = 0
		,hook_skills = [266001]
		,other_skills = []
		,item_id = 26100
	};
get_base(30202) -> 
	#partner_base_data{
		bid = 30202
		,name = ?T("精灵射手")
		,type = 3
		,pos_type = 2
		,camp_type = 3
		,break_id = 201
		,init_star = 2
		,ai = 0
		,hook_skills = [267001]
		,other_skills = []
		,item_id = 26101
	};
get_base(30301) -> 
	#partner_base_data{
		bid = 30301
		,name = ?T("树人")
		,type = 4
		,pos_type = 1
		,camp_type = 3
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [268001]
		,other_skills = []
		,item_id = 26200
	};
get_base(30302) -> 
	#partner_base_data{
		bid = 30302
		,name = ?T("风暴猎手")
		,type = 3
		,pos_type = 2
		,camp_type = 3
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [269001]
		,other_skills = []
		,item_id = 26201
	};
get_base(30303) -> 
	#partner_base_data{
		bid = 30303
		,name = ?T("雷霆狮鹫")
		,type = 4
		,pos_type = 1
		,camp_type = 3
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [202901]
		,other_skills = []
		,item_id = 26202
	};
get_base(30304) -> 
	#partner_base_data{
		bid = 30304
		,name = ?T("岩灵")
		,type = 4
		,pos_type = 1
		,camp_type = 3
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [201901]
		,other_skills = []
		,item_id = 26203
	};
get_base(30305) -> 
	#partner_base_data{
		bid = 30305
		,name = ?T("游侠射手")
		,type = 3
		,pos_type = 2
		,camp_type = 3
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [221901]
		,other_skills = []
		,item_id = 26204
	};
get_base(30401) -> 
	#partner_base_data{
		bid = 30401
		,name = ?T("吟游诗人")
		,type = 5
		,pos_type = 2
		,camp_type = 3
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [271901]
		,other_skills = []
		,item_id = 26300
	};
get_base(30402) -> 
	#partner_base_data{
		bid = 30402
		,name = ?T("亡灵收割者")
		,type = 3
		,pos_type = 2
		,camp_type = 3
		,break_id = 401
		,init_star = 4
		,ai = 0
		,hook_skills = [157001]
		,other_skills = []
		,item_id = 26301
	};
get_base(30403) -> 
	#partner_base_data{
		bid = 30403
		,name = ?T("圣锤提尔")
		,type = 4
		,pos_type = 1
		,camp_type = 3
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [311901]
		,other_skills = []
		,item_id = 26302
	};
get_base(30404) -> 
	#partner_base_data{
		bid = 30404
		,name = ?T("甘道夫")
		,type = 2
		,pos_type = 3
		,camp_type = 3
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [310001]
		,other_skills = []
		,item_id = 26303
	};
get_base(30405) -> 
	#partner_base_data{
		bid = 30405
		,name = ?T("德鲁伊")
		,type = 5
		,pos_type = 2
		,camp_type = 3
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [217901]
		,other_skills = []
		,item_id = 26304
	};
get_base(30501) -> 
	#partner_base_data{
		bid = 30501
		,name = ?T("奥丁")
		,type = 4
		,pos_type = 1
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [203901]
		,other_skills = []
		,item_id = 26400
	};
get_base(30502) -> 
	#partner_base_data{
		bid = 30502
		,name = ?T("影刹")
		,type = 4
		,pos_type = 1
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [248901]
		,other_skills = []
		,item_id = 26401
	};
get_base(30503) -> 
	#partner_base_data{
		bid = 30503
		,name = ?T("凯兰崔尔")
		,type = 5
		,pos_type = 2
		,camp_type = 3
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [247901]
		,other_skills = []
		,item_id = 26402
	};
get_base(30504) -> 
	#partner_base_data{
		bid = 30504
		,name = ?T("魅魔女王")
		,type = 3
		,pos_type = 2
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [242001]
		,other_skills = []
		,item_id = 26403
	};
get_base(30505) -> 
	#partner_base_data{
		bid = 30505
		,name = ?T("美杜莎")
		,type = 2
		,pos_type = 3
		,camp_type = 3
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [312001]
		,other_skills = []
		,item_id = 26404
	};
get_base(30506) -> 
	#partner_base_data{
		bid = 30506
		,name = ?T("雅典娜")
		,type = 2
		,pos_type = 3
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [150901]
		,other_skills = []
		,item_id = 26405
	};
get_base(30507) -> 
	#partner_base_data{
		bid = 30507
		,name = ?T("潘")
		,type = 5
		,pos_type = 2
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [504901]
		,other_skills = []
		,item_id = 26406
	};
get_base(30508) -> 
	#partner_base_data{
		bid = 30508
		,name = ?T("斯芬克斯")
		,type = 3
		,pos_type = 2
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [503901]
		,other_skills = []
		,item_id = 26407
	};
get_base(30509) -> 
	#partner_base_data{
		bid = 30509
		,name = ?T("芬尼尔")
		,type = 3
		,pos_type = 2
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [515901]
		,other_skills = []
		,item_id = 26408
	};
get_base(30510) -> 
	#partner_base_data{
		bid = 30510
		,name = ?T("拉塔托斯克")
		,type = 2
		,pos_type = 3
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [517901]
		,other_skills = []
		,item_id = 26409
	};
get_base(30511) -> 
	#partner_base_data{
		bid = 30511
		,name = ?T("辛西娅")
		,type = 5
		,pos_type = 2
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [522901]
		,other_skills = []
		,item_id = 26410
	};
get_base(30512) -> 
	#partner_base_data{
		bid = 30512
		,name = ?T("塞莎特")
		,type = 2
		,pos_type = 3
		,camp_type = 3
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [527001]
		,other_skills = []
		,item_id = 26411
	};
get_base(40301) -> 
	#partner_base_data{
		bid = 40301
		,name = ?T("光之苏尔")
		,type = 2
		,pos_type = 3
		,camp_type = 4
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [281001]
		,other_skills = []
		,item_id = 27200
	};
get_base(40401) -> 
	#partner_base_data{
		bid = 40401
		,name = ?T("光明牧师")
		,type = 5
		,pos_type = 2
		,camp_type = 4
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [228001]
		,other_skills = []
		,item_id = 27300
	};
get_base(40402) -> 
	#partner_base_data{
		bid = 40402
		,name = ?T("月之祭司")
		,type = 5
		,pos_type = 2
		,camp_type = 4
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [245001]
		,other_skills = []
		,item_id = 27301
	};
get_base(40403) -> 
	#partner_base_data{
		bid = 40403
		,name = ?T("精灵王子")
		,type = 3
		,pos_type = 2
		,camp_type = 4
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [204901]
		,other_skills = []
		,item_id = 27302
	};
get_base(40404) -> 
	#partner_base_data{
		bid = 40404
		,name = ?T("丘比特")
		,type = 2
		,pos_type = 3
		,camp_type = 4
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [257901]
		,other_skills = []
		,item_id = 27303
	};
get_base(40501) -> 
	#partner_base_data{
		bid = 40501
		,name = ?T("伊西斯")
		,type = 3
		,pos_type = 2
		,camp_type = 4
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [250901]
		,other_skills = []
		,item_id = 27400
	};
get_base(40502) -> 
	#partner_base_data{
		bid = 40502
		,name = ?T("宙斯")
		,type = 2
		,pos_type = 3
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [152001]
		,other_skills = []
		,item_id = 27401
	};
get_base(40503) -> 
	#partner_base_data{
		bid = 40503
		,name = ?T("赫拉")
		,type = 2
		,pos_type = 3
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [256901]
		,other_skills = []
		,item_id = 27402
	};
get_base(40504) -> 
	#partner_base_data{
		bid = 40504
		,name = ?T("雷神")
		,type = 3
		,pos_type = 2
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [510001]
		,other_skills = [510311,510321,510331,510801]
		,item_id = 27403
	};
get_base(40505) -> 
	#partner_base_data{
		bid = 40505
		,name = ?T("盖亚")
		,type = 4
		,pos_type = 1
		,camp_type = 4
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [241001]
		,other_skills = []
		,item_id = 27404
	};
get_base(40506) -> 
	#partner_base_data{
		bid = 40506
		,name = ?T("艾蕾莉亚")
		,type = 5
		,pos_type = 2
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [249001]
		,other_skills = []
		,item_id = 27405
	};
get_base(40507) -> 
	#partner_base_data{
		bid = 40507
		,name = ?T("神灵大祭司")
		,type = 5
		,pos_type = 2
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [508901]
		,other_skills = []
		,item_id = 27406
	};
get_base(40508) -> 
	#partner_base_data{
		bid = 40508
		,name = ?T("拉斐尔")
		,type = 5
		,pos_type = 2
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [514901]
		,other_skills = []
		,item_id = 27407
	};
get_base(40509) -> 
	#partner_base_data{
		bid = 40509
		,name = ?T("维纳斯")
		,type = 2
		,pos_type = 3
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [519901]
		,other_skills = []
		,item_id = 27408
	};
get_base(40510) -> 
	#partner_base_data{
		bid = 40510
		,name = ?T("加百列")
		,type = 4
		,pos_type = 1
		,camp_type = 4
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [525901]
		,other_skills = []
		,item_id = 27409
	};
get_base(50301) -> 
	#partner_base_data{
		bid = 50301
		,name = ?T("暗影剑士")
		,type = 3
		,pos_type = 2
		,camp_type = 5
		,break_id = 301
		,init_star = 3
		,ai = 0
		,hook_skills = [282001]
		,other_skills = []
		,item_id = 28200
	};
get_base(50401) -> 
	#partner_base_data{
		bid = 50401
		,name = ?T("毒咒女巫")
		,type = 2
		,pos_type = 3
		,camp_type = 5
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [283901]
		,other_skills = []
		,item_id = 28300
	};
get_base(50402) -> 
	#partner_base_data{
		bid = 50402
		,name = ?T("死亡骑士")
		,type = 4
		,pos_type = 1
		,camp_type = 5
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [252901]
		,other_skills = []
		,item_id = 28301
	};
get_base(50403) -> 
	#partner_base_data{
		bid = 50403
		,name = ?T("阿喀琉斯")
		,type = 4
		,pos_type = 1
		,camp_type = 5
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [285001]
		,other_skills = []
		,item_id = 28302
	};
get_base(50404) -> 
	#partner_base_data{
		bid = 50404
		,name = ?T("黑精灵秘言")
		,type = 2
		,pos_type = 3
		,camp_type = 5
		,break_id = 402
		,init_star = 4
		,ai = 0
		,hook_skills = [286001]
		,other_skills = []
		,item_id = 28303
	};
get_base(50501) -> 
	#partner_base_data{
		bid = 50501
		,name = ?T("蛇女墨莎")
		,type = 2
		,pos_type = 3
		,camp_type = 5
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [227901]
		,other_skills = []
		,item_id = 28400
	};
get_base(50502) -> 
	#partner_base_data{
		bid = 50502
		,name = ?T("哈迪斯")
		,type = 3
		,pos_type = 2
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [214001]
		,other_skills = []
		,item_id = 28401
	};
get_base(50503) -> 
	#partner_base_data{
		bid = 50503
		,name = ?T("亚巴顿")
		,type = 4
		,pos_type = 1
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [511901]
		,other_skills = []
		,item_id = 28402
	};
get_base(50504) -> 
	#partner_base_data{
		bid = 50504
		,name = ?T("黑暗之主")
		,type = 3
		,pos_type = 2
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [153901]
		,other_skills = []
		,item_id = 28403
	};
get_base(50505) -> 
	#partner_base_data{
		bid = 50505
		,name = ?T("阿努比斯")
		,type = 2
		,pos_type = 3
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [251001]
		,other_skills = []
		,item_id = 28404
	};
get_base(50506) -> 
	#partner_base_data{
		bid = 50506
		,name = ?T("路西法")
		,type = 3
		,pos_type = 2
		,camp_type = 5
		,break_id = 502
		,init_star = 5
		,ai = 0
		,hook_skills = [222001]
		,other_skills = []
		,item_id = 28405
	};
get_base(50507) -> 
	#partner_base_data{
		bid = 50507
		,name = ?T("潘多拉")
		,type = 5
		,pos_type = 2
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [505901]
		,other_skills = []
		,item_id = 28406
	};
get_base(50508) -> 
	#partner_base_data{
		bid = 50508
		,name = ?T("海拉")
		,type = 3
		,pos_type = 2
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [516901]
		,other_skills = []
		,item_id = 28407
	};
get_base(50509) -> 
	#partner_base_data{
		bid = 50509
		,name = ?T("尼德霍格")
		,type = 3
		,pos_type = 2
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [521901]
		,other_skills = []
		,item_id = 28408
	};
get_base(50510) -> 
	#partner_base_data{
		bid = 50510
		,name = ?T("阿蒙")
		,type = 5
		,pos_type = 2
		,camp_type = 5
		,break_id = 501
		,init_star = 5
		,ai = 0
		,hook_skills = [524901]
		,other_skills = []
		,item_id = 28409
	};
get_base(_Info)-> ?ERR("get_base_data_not_exist===>~w", [_Info]), undefined.

get_attr(10101) -> 
	#attr{
		hp_max = 165
		,atk = 33
		,def = 14
		,speed = 33
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10201) -> 
	#attr{
		hp_max = 225
		,atk = 45
		,def = 19
		,speed = 45
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10202) -> 
	#attr{
		hp_max = 230
		,atk = 46
		,def = 19
		,speed = 45
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10301) -> 
	#attr{
		hp_max = 285
		,atk = 57
		,def = 23
		,speed = 58
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10302) -> 
	#attr{
		hp_max = 285
		,atk = 57
		,def = 23
		,speed = 58
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10303) -> 
	#attr{
		hp_max = 334
		,atk = 40
		,def = 25
		,speed = 59
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10304) -> 
	#attr{
		hp_max = 285
		,atk = 57
		,def = 23
		,speed = 58
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10305) -> 
	#attr{
		hp_max = 291
		,atk = 58
		,def = 24
		,speed = 57
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10401) -> 
	#attr{
		hp_max = 411
		,atk = 49
		,def = 31
		,speed = 73
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10402) -> 
	#attr{
		hp_max = 384
		,atk = 60
		,def = 30
		,speed = 71
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10403) -> 
	#attr{
		hp_max = 350
		,atk = 70
		,def = 29
		,speed = 71
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10404) -> 
	#attr{
		hp_max = 350
		,atk = 70
		,def = 29
		,speed = 71
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10405) -> 
	#attr{
		hp_max = 384
		,atk = 60
		,def = 30
		,speed = 71
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10501) -> 
	#attr{
		hp_max = 548
		,atk = 86
		,def = 43
		,speed = 102
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10502) -> 
	#attr{
		hp_max = 500
		,atk = 100
		,def = 41
		,speed = 101
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10503) -> 
	#attr{
		hp_max = 500
		,atk = 100
		,def = 41
		,speed = 101
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10504) -> 
	#attr{
		hp_max = 587
		,atk = 70
		,def = 44
		,speed = 104
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10505) -> 
	#attr{
		hp_max = 510
		,atk = 102
		,def = 42
		,speed = 100
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10506) -> 
	#attr{
		hp_max = 548
		,atk = 86
		,def = 43
		,speed = 102
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10507) -> 
	#attr{
		hp_max = 500
		,atk = 100
		,def = 41
		,speed = 101
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10508) -> 
	#attr{
		hp_max = 500
		,atk = 100
		,def = 41
		,speed = 101
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10509) -> 
	#attr{
		hp_max = 587
		,atk = 70
		,def = 44
		,speed = 104
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10510) -> 
	#attr{
		hp_max = 500
		,atk = 100
		,def = 41
		,speed = 103
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10511) -> 
	#attr{
		hp_max = 548
		,atk = 86
		,def = 43
		,speed = 107
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(10512) -> 
	#attr{
		hp_max = 510
		,atk = 100
		,def = 41
		,speed = 100
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20101) -> 
	#attr{
		hp_max = 165
		,atk = 35
		,def = 13
		,speed = 34
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20201) -> 
	#attr{
		hp_max = 221
		,atk = 46
		,def = 18
		,speed = 46
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20202) -> 
	#attr{
		hp_max = 242
		,atk = 40
		,def = 18
		,speed = 47
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20301) -> 
	#attr{
		hp_max = 285
		,atk = 60
		,def = 23
		,speed = 58
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20302) -> 
	#attr{
		hp_max = 328
		,atk = 41
		,def = 24
		,speed = 60
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20303) -> 
	#attr{
		hp_max = 328
		,atk = 41
		,def = 24
		,speed = 60
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20304) -> 
	#attr{
		hp_max = 279
		,atk = 59
		,def = 22
		,speed = 59
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20305) -> 
	#attr{
		hp_max = 279
		,atk = 59
		,def = 22
		,speed = 59
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20401) -> 
	#attr{
		hp_max = 350
		,atk = 74
		,def = 28
		,speed = 71
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20402) -> 
	#attr{
		hp_max = 343
		,atk = 72
		,def = 27
		,speed = 72
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20403) -> 
	#attr{
		hp_max = 403
		,atk = 50
		,def = 29
		,speed = 74
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20404) -> 
	#attr{
		hp_max = 403
		,atk = 50
		,def = 29
		,speed = 74
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20405) -> 
	#attr{
		hp_max = 343
		,atk = 72
		,def = 27
		,speed = 72
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20501) -> 
	#attr{
		hp_max = 500
		,atk = 105
		,def = 40
		,speed = 102
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20502) -> 
	#attr{
		hp_max = 490
		,atk = 103
		,def = 39
		,speed = 103
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20503) -> 
	#attr{
		hp_max = 500
		,atk = 105
		,def = 40
		,speed = 102
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20504) -> 
	#attr{
		hp_max = 575
		,atk = 72
		,def = 42
		,speed = 106
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20505) -> 
	#attr{
		hp_max = 490
		,atk = 103
		,def = 39
		,speed = 103
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20506) -> 
	#attr{
		hp_max = 500
		,atk = 105
		,def = 40
		,speed = 102
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20507) -> 
	#attr{
		hp_max = 490
		,atk = 103
		,def = 39
		,speed = 103
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20508) -> 
	#attr{
		hp_max = 500
		,atk = 105
		,def = 40
		,speed = 102
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20509) -> 
	#attr{
		hp_max = 500
		,atk = 105
		,def = 40
		,speed = 105
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20510) -> 
	#attr{
		hp_max = 500
		,atk = 105
		,def = 40
		,speed = 105
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20511) -> 
	#attr{
		hp_max = 575
		,atk = 72
		,def = 42
		,speed = 107
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(20512) -> 
	#attr{
		hp_max = 490
		,atk = 103
		,def = 39
		,speed = 105
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30101) -> 
	#attr{
		hp_max = 158
		,atk = 35
		,def = 13
		,speed = 35
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30201) -> 
	#attr{
		hp_max = 237
		,atk = 41
		,def = 18
		,speed = 48
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30202) -> 
	#attr{
		hp_max = 221
		,atk = 48
		,def = 18
		,speed = 47
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30301) -> 
	#attr{
		hp_max = 321
		,atk = 42
		,def = 23
		,speed = 62
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30302) -> 
	#attr{
		hp_max = 279
		,atk = 61
		,def = 22
		,speed = 60
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30303) -> 
	#attr{
		hp_max = 321
		,atk = 42
		,def = 23
		,speed = 62
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30304) -> 
	#attr{
		hp_max = 321
		,atk = 42
		,def = 23
		,speed = 62
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30305) -> 
	#attr{
		hp_max = 279
		,atk = 61
		,def = 22
		,speed = 60
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30401) -> 
	#attr{
		hp_max = 369
		,atk = 63
		,def = 28
		,speed = 75
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30402) -> 
	#attr{
		hp_max = 343
		,atk = 75
		,def = 27
		,speed = 74
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30403) -> 
	#attr{
		hp_max = 394
		,atk = 51
		,def = 29
		,speed = 76
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30404) -> 
	#attr{
		hp_max = 336
		,atk = 74
		,def = 27
		,speed = 74
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30405) -> 
	#attr{
		hp_max = 369
		,atk = 63
		,def = 28
		,speed = 75
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30501) -> 
	#attr{
		hp_max = 564
		,atk = 74
		,def = 41
		,speed = 109
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30502) -> 
	#attr{
		hp_max = 564
		,atk = 74
		,def = 41
		,speed = 109
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30503) -> 
	#attr{
		hp_max = 527
		,atk = 90
		,def = 40
		,speed = 107
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30504) -> 
	#attr{
		hp_max = 490
		,atk = 107
		,def = 39
		,speed = 105
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30505) -> 
	#attr{
		hp_max = 480
		,atk = 105
		,def = 38
		,speed = 106
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30506) -> 
	#attr{
		hp_max = 480
		,atk = 105
		,def = 38
		,speed = 106
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30507) -> 
	#attr{
		hp_max = 527
		,atk = 90
		,def = 40
		,speed = 107
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30508) -> 
	#attr{
		hp_max = 490
		,atk = 107
		,def = 39
		,speed = 105
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30509) -> 
	#attr{
		hp_max = 490
		,atk = 107
		,def = 39
		,speed = 108
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30510) -> 
	#attr{
		hp_max = 480
		,atk = 105
		,def = 38
		,speed = 106
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30511) -> 
	#attr{
		hp_max = 480
		,atk = 105
		,def = 38
		,speed = 106
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(30512) -> 
	#attr{
		hp_max = 485
		,atk = 107
		,def = 39
		,speed = 107
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40301) -> 
	#attr{
		hp_max = 302
		,atk = 62
		,def = 24
		,speed = 63
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40401) -> 
	#attr{
		hp_max = 406
		,atk = 65
		,def = 31
		,speed = 79
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40402) -> 
	#attr{
		hp_max = 406
		,atk = 65
		,def = 31
		,speed = 79
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40403) -> 
	#attr{
		hp_max = 378
		,atk = 77
		,def = 30
		,speed = 77
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40404) -> 
	#attr{
		hp_max = 370
		,atk = 76
		,def = 30
		,speed = 78
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40501) -> 
	#attr{
		hp_max = 540
		,atk = 110
		,def = 43
		,speed = 110
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40502) -> 
	#attr{
		hp_max = 529
		,atk = 108
		,def = 42
		,speed = 111
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40503) -> 
	#attr{
		hp_max = 529
		,atk = 108
		,def = 42
		,speed = 111
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40504) -> 
	#attr{
		hp_max = 540
		,atk = 110
		,def = 43
		,speed = 110
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40505) -> 
	#attr{
		hp_max = 621
		,atk = 76
		,def = 45
		,speed = 114
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40506) -> 
	#attr{
		hp_max = 581
		,atk = 93
		,def = 44
		,speed = 112
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40507) -> 
	#attr{
		hp_max = 581
		,atk = 93
		,def = 44
		,speed = 112
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40508) -> 
	#attr{
		hp_max = 580
		,atk = 94
		,def = 44
		,speed = 112
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40509) -> 
	#attr{
		hp_max = 529
		,atk = 108
		,def = 42
		,speed = 111
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(40510) -> 
	#attr{
		hp_max = 625
		,atk = 77
		,def = 45
		,speed = 112
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50301) -> 
	#attr{
		hp_max = 331
		,atk = 54
		,def = 25
		,speed = 63
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50401) -> 
	#attr{
		hp_max = 370
		,atk = 77
		,def = 30
		,speed = 76
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50402) -> 
	#attr{
		hp_max = 435
		,atk = 54
		,def = 32
		,speed = 79
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50403) -> 
	#attr{
		hp_max = 435
		,atk = 54
		,def = 32
		,speed = 79
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50404) -> 
	#attr{
		hp_max = 370
		,atk = 77
		,def = 30
		,speed = 76
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50501) -> 
	#attr{
		hp_max = 529
		,atk = 110
		,def = 42
		,speed = 109
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50502) -> 
	#attr{
		hp_max = 540
		,atk = 112
		,def = 43
		,speed = 108
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50503) -> 
	#attr{
		hp_max = 621
		,atk = 77
		,def = 45
		,speed = 112
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50504) -> 
	#attr{
		hp_max = 540
		,atk = 112
		,def = 43
		,speed = 108
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50505) -> 
	#attr{
		hp_max = 529
		,atk = 110
		,def = 42
		,speed = 109
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50506) -> 
	#attr{
		hp_max = 540
		,atk = 112
		,def = 43
		,speed = 108
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50507) -> 
	#attr{
		hp_max = 581
		,atk = 95
		,def = 44
		,speed = 110
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50508) -> 
	#attr{
		hp_max = 540
		,atk = 112
		,def = 43
		,speed = 110
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50509) -> 
	#attr{
		hp_max = 542
		,atk = 113
		,def = 41
		,speed = 108
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(50510) -> 
	#attr{
		hp_max = 581
		,atk = 95
		,def = 44
		,speed = 110
		,crit_rate = 0
		,crit_ratio = 1500
		,hit_magic = 0
		,dodge_magic = 0
		,hit_rate = 1000
		,dodge_rate = 0
	};
get_attr(_Info)-> ?ERR("get_attr_data_not_exist===>~w", [_Info]), undefined.

get_lev_attr(10101) -> 
	#partner_lev_data{
		add_hp = 16525
		,add_atk = 3314
		,add_def = 2040
		,add_speed = 1667
	};
get_lev_attr(10201) -> 
	#partner_lev_data{
		add_hp = 22536
		,add_atk = 4527
		,add_def = 2785
		,add_speed = 2273
	};
get_lev_attr(10202) -> 
	#partner_lev_data{
		add_hp = 23006
		,add_atk = 4621
		,add_def = 2851
		,add_speed = 2250
	};
get_lev_attr(10301) -> 
	#partner_lev_data{
		add_hp = 28554
		,add_atk = 5746
		,add_def = 3532
		,add_speed = 2879
	};
get_lev_attr(10302) -> 
	#partner_lev_data{
		add_hp = 28555
		,add_atk = 5735
		,add_def = 3526
		,add_speed = 2879
	};
get_lev_attr(10303) -> 
	#partner_lev_data{
		add_hp = 33516
		,add_atk = 4038
		,add_def = 3790
		,add_speed = 2964
	};
get_lev_attr(10304) -> 
	#partner_lev_data{
		add_hp = 28565
		,add_atk = 5731
		,add_def = 3522
		,add_speed = 2879
	};
get_lev_attr(10305) -> 
	#partner_lev_data{
		add_hp = 29159
		,add_atk = 5850
		,add_def = 3598
		,add_speed = 2850
	};
get_lev_attr(10401) -> 
	#partner_lev_data{
		add_hp = 41123
		,add_atk = 4937
		,add_def = 4646
		,add_speed = 3640
	};
get_lev_attr(10402) -> 
	#partner_lev_data{
		add_hp = 38470
		,add_atk = 6040
		,add_def = 4513
		,add_speed = 3500
	};
get_lev_attr(10403) -> 
	#partner_lev_data{
		add_hp = 35071
		,add_atk = 7020
		,add_def = 4340
		,add_speed = 3535
	};
get_lev_attr(10404) -> 
	#partner_lev_data{
		add_hp = 35021
		,add_atk = 7047
		,add_def = 4332
		,add_speed = 3535
	};
get_lev_attr(10405) -> 
	#partner_lev_data{
		add_hp = 38434
		,add_atk = 6058
		,add_def = 4499
		,add_speed = 3500
	};
get_lev_attr(10501) -> 
	#partner_lev_data{
		add_hp = 54909
		,add_atk = 8617
		,add_def = 6434
		,add_speed = 5000
	};
get_lev_attr(10502) -> 
	#partner_lev_data{
		add_hp = 50063
		,add_atk = 10020
		,add_def = 6188
		,add_speed = 5050
	};
get_lev_attr(10503) -> 
	#partner_lev_data{
		add_hp = 50044
		,add_atk = 10014
		,add_def = 6182
		,add_speed = 5050
	};
get_lev_attr(10504) -> 
	#partner_lev_data{
		add_hp = 58706
		,add_atk = 7016
		,add_def = 6634
		,add_speed = 5200
	};
get_lev_attr(10505) -> 
	#partner_lev_data{
		add_hp = 51010
		,add_atk = 10233
		,add_def = 6314
		,add_speed = 5000
	};
get_lev_attr(10506) -> 
	#partner_lev_data{
		add_hp = 54924
		,add_atk = 8615
		,add_def = 6429
		,add_speed = 5000
	};
get_lev_attr(10507) -> 
	#partner_lev_data{
		add_hp = 50018
		,add_atk = 10016
		,add_def = 6191
		,add_speed = 5050
	};
get_lev_attr(10508) -> 
	#partner_lev_data{
		add_hp = 50064
		,add_atk = 10017
		,add_def = 6192
		,add_speed = 5050
	};
get_lev_attr(10509) -> 
	#partner_lev_data{
		add_hp = 58725
		,add_atk = 7044
		,add_def = 6618
		,add_speed = 5200
	};
get_lev_attr(10510) -> 
	#partner_lev_data{
		add_hp = 50076
		,add_atk = 10515
		,add_def = 6191
		,add_speed = 5250
	};
get_lev_attr(10511) -> 
	#partner_lev_data{
		add_hp = 54920
		,add_atk = 8615
		,add_def = 6420
		,add_speed = 5260
	};
get_lev_attr(10512) -> 
	#partner_lev_data{
		add_hp = 51098
		,add_atk = 10240
		,add_def = 6310
		,add_speed = 5005
	};
get_lev_attr(20101) -> 
	#partner_lev_data{
		add_hp = 16514
		,add_atk = 3499
		,add_def = 1988
		,add_speed = 1683
	};
get_lev_attr(20201) -> 
	#partner_lev_data{
		add_hp = 22098
		,add_atk = 4650
		,add_def = 2661
		,add_speed = 2318
	};
get_lev_attr(20202) -> 
	#partner_lev_data{
		add_hp = 24200
		,add_atk = 3996
		,add_def = 2770
		,add_speed = 2295
	};
get_lev_attr(20301) -> 
	#partner_lev_data{
		add_hp = 28576
		,add_atk = 6029
		,add_def = 3431
		,add_speed = 2907
	};
get_lev_attr(20302) -> 
	#partner_lev_data{
		add_hp = 32859
		,add_atk = 4156
		,add_def = 3606
		,add_speed = 3023
	};
get_lev_attr(20303) -> 
	#partner_lev_data{
		add_hp = 32834
		,add_atk = 4136
		,add_def = 3603
		,add_speed = 3023
	};
get_lev_attr(20304) -> 
	#partner_lev_data{
		add_hp = 27964
		,add_atk = 5904
		,add_def = 3356
		,add_speed = 2936
	};
get_lev_attr(20305) -> 
	#partner_lev_data{
		add_hp = 27998
		,add_atk = 5915
		,add_def = 3368
		,add_speed = 2936
	};
get_lev_attr(20401) -> 
	#partner_lev_data{
		add_hp = 35068
		,add_atk = 7376
		,add_def = 4204
		,add_speed = 3570
	};
get_lev_attr(20402) -> 
	#partner_lev_data{
		add_hp = 34317
		,add_atk = 7221
		,add_def = 4133
		,add_speed = 3606
	};
get_lev_attr(20403) -> 
	#partner_lev_data{
		add_hp = 40291
		,add_atk = 5075
		,add_def = 4417
		,add_speed = 3713
	};
get_lev_attr(20404) -> 
	#partner_lev_data{
		add_hp = 40328
		,add_atk = 5076
		,add_def = 4418
		,add_speed = 3713
	};
get_lev_attr(20405) -> 
	#partner_lev_data{
		add_hp = 34355
		,add_atk = 7244
		,add_def = 4132
		,add_speed = 3606
	};
get_lev_attr(20501) -> 
	#partner_lev_data{
		add_hp = 50086
		,add_atk = 10555
		,add_def = 6020
		,add_speed = 5100
	};
get_lev_attr(20502) -> 
	#partner_lev_data{
		add_hp = 49080
		,add_atk = 10312
		,add_def = 5891
		,add_speed = 5151
	};
get_lev_attr(20503) -> 
	#partner_lev_data{
		add_hp = 50066
		,add_atk = 10521
		,add_def = 6013
		,add_speed = 5100
	};
get_lev_attr(20504) -> 
	#partner_lev_data{
		add_hp = 57513
		,add_atk = 7252
		,add_def = 6314
		,add_speed = 5304
	};
get_lev_attr(20505) -> 
	#partner_lev_data{
		add_hp = 49041
		,add_atk = 10333
		,add_def = 5899
		,add_speed = 5151
	};
get_lev_attr(20506) -> 
	#partner_lev_data{
		add_hp = 50081
		,add_atk = 10517
		,add_def = 6004
		,add_speed = 5100
	};
get_lev_attr(20507) -> 
	#partner_lev_data{
		add_hp = 49034
		,add_atk = 10323
		,add_def = 5883
		,add_speed = 5151
	};
get_lev_attr(20508) -> 
	#partner_lev_data{
		add_hp = 50018
		,add_atk = 10519
		,add_def = 6009
		,add_speed = 5100
	};
get_lev_attr(20509) -> 
	#partner_lev_data{
		add_hp = 50018
		,add_atk = 10519
		,add_def = 6009
		,add_speed = 5250
	};
get_lev_attr(20510) -> 
	#partner_lev_data{
		add_hp = 50107
		,add_atk = 10532
		,add_def = 5996
		,add_speed = 5100
	};
get_lev_attr(20511) -> 
	#partner_lev_data{
		add_hp = 57814
		,add_atk = 7262
		,add_def = 6304
		,add_speed = 5304
	};
get_lev_attr(20512) -> 
	#partner_lev_data{
		add_hp = 50211
		,add_atk = 9298
		,add_def = 6013
		,add_speed = 5250
	};
get_lev_attr(30101) -> 
	#partner_lev_data{
		add_hp = 15937
		,add_atk = 3484
		,add_def = 1919
		,add_speed = 1750
	};
get_lev_attr(30201) -> 
	#partner_lev_data{
		add_hp = 23741
		,add_atk = 4088
		,add_def = 2709
		,add_speed = 2363
	};
get_lev_attr(30202) -> 
	#partner_lev_data{
		add_hp = 22149
		,add_atk = 4858
		,add_def = 2652
		,add_speed = 2363
	};
get_lev_attr(30301) -> 
	#partner_lev_data{
		add_hp = 32200
		,add_atk = 4216
		,add_def = 3539
		,add_speed = 3112
	};
get_lev_attr(30302) -> 
	#partner_lev_data{
		add_hp = 28029
		,add_atk = 6144
		,add_def = 3355
		,add_speed = 2993
	};
get_lev_attr(30303) -> 
	#partner_lev_data{
		add_hp = 32161
		,add_atk = 4218
		,add_def = 3528
		,add_speed = 3112
	};
get_lev_attr(30304) -> 
	#partner_lev_data{
		add_hp = 32159
		,add_atk = 4213
		,add_def = 3533
		,add_speed = 3112
	};
get_lev_attr(30305) -> 
	#partner_lev_data{
		add_hp = 28006
		,add_atk = 6150
		,add_def = 3353
		,add_speed = 2993
	};
get_lev_attr(30401) -> 
	#partner_lev_data{
		add_hp = 36886
		,add_atk = 6343
		,add_def = 4209
		,add_speed = 3675
	};
get_lev_attr(30402) -> 
	#partner_lev_data{
		add_hp = 48077
		,add_atk = 10321
		,add_def = 5688
		,add_speed = 5200
	};
get_lev_attr(30403) -> 
	#partner_lev_data{
		add_hp = 39472
		,add_atk = 5170
		,add_def = 4334
		,add_speed = 3822
	};
get_lev_attr(30404) -> 
	#partner_lev_data{
		add_hp = 33708
		,add_atk = 7390
		,add_def = 4051
		,add_speed = 3712
	};
get_lev_attr(30405) -> 
	#partner_lev_data{
		add_hp = 36909
		,add_atk = 6362
		,add_def = 4210
		,add_speed = 3675
	};
get_lev_attr(30501) -> 
	#partner_lev_data{
		add_hp = 56366
		,add_atk = 7397
		,add_def = 6179
		,add_speed = 5460
	};
get_lev_attr(30502) -> 
	#partner_lev_data{
		add_hp = 56371
		,add_atk = 7363
		,add_def = 6185
		,add_speed = 5460
	};
get_lev_attr(30503) -> 
	#partner_lev_data{
		add_hp = 52720
		,add_atk = 9060
		,add_def = 6012
		,add_speed = 5250
	};
get_lev_attr(30504) -> 
	#partner_lev_data{
		add_hp = 49077
		,add_atk = 10721
		,add_def = 5888
		,add_speed = 5250
	};
get_lev_attr(30505) -> 
	#partner_lev_data{
		add_hp = 48044
		,add_atk = 10537
		,add_def = 5769
		,add_speed = 5303
	};
get_lev_attr(30506) -> 
	#partner_lev_data{
		add_hp = 48032
		,add_atk = 10510
		,add_def = 5764
		,add_speed = 5303
	};
get_lev_attr(30507) -> 
	#partner_lev_data{
		add_hp = 52711
		,add_atk = 9047
		,add_def = 6003
		,add_speed = 5250
	};
get_lev_attr(30508) -> 
	#partner_lev_data{
		add_hp = 49084
		,add_atk = 10739
		,add_def = 5884
		,add_speed = 5250
	};
get_lev_attr(30509) -> 
	#partner_lev_data{
		add_hp = 50087
		,add_atk = 10632
		,add_def = 5904
		,add_speed = 5250
	};
get_lev_attr(30510) -> 
	#partner_lev_data{
		add_hp = 48195
		,add_atk = 10545
		,add_def = 5791
		,add_speed = 5310
	};
get_lev_attr(30511) -> 
	#partner_lev_data{
		add_hp = 51211
		,add_atk = 9198
		,add_def = 6000
		,add_speed = 5303
	};
get_lev_attr(30512) -> 
	#partner_lev_data{
		add_hp = 48720
		,add_atk = 10610
		,add_def = 5775
		,add_speed = 5400
	};
get_lev_attr(40301) -> 
	#partner_lev_data{
		add_hp = 30295
		,add_atk = 6214
		,add_def = 3641
		,add_speed = 3166
	};
get_lev_attr(40401) -> 
	#partner_lev_data{
		add_hp = 40775
		,add_atk = 6562
		,add_def = 4656
		,add_speed = 3850
	};
get_lev_attr(40402) -> 
	#partner_lev_data{
		add_hp = 40821
		,add_atk = 6597
		,add_def = 4651
		,add_speed = 3850
	};
get_lev_attr(40403) -> 
	#partner_lev_data{
		add_hp = 37939
		,add_atk = 7781
		,add_def = 4560
		,add_speed = 3850
	};
get_lev_attr(40404) -> 
	#partner_lev_data{
		add_hp = 37174
		,add_atk = 7632
		,add_def = 4471
		,add_speed = 3889
	};
get_lev_attr(40501) -> 
	#partner_lev_data{
		add_hp = 54135
		,add_atk = 11071
		,add_def = 6505
		,add_speed = 5500
	};
get_lev_attr(40502) -> 
	#partner_lev_data{
		add_hp = 53024
		,add_atk = 10857
		,add_def = 6374
		,add_speed = 5555
	};
get_lev_attr(40503) -> 
	#partner_lev_data{
		add_hp = 53025
		,add_atk = 10876
		,add_def = 6375
		,add_speed = 5555
	};
get_lev_attr(40504) -> 
	#partner_lev_data{
		add_hp = 54185
		,add_atk = 11109
		,add_def = 6506
		,add_speed = 5500
	};
get_lev_attr(40505) -> 
	#partner_lev_data{
		add_hp = 62274
		,add_atk = 7615
		,add_def = 6834
		,add_speed = 5720
	};
get_lev_attr(40506) -> 
	#partner_lev_data{
		add_hp = 58220
		,add_atk = 9381
		,add_def = 6634
		,add_speed = 5500
	};
get_lev_attr(40507) -> 
	#partner_lev_data{
		add_hp = 58150
		,add_atk = 9348
		,add_def = 6633
		,add_speed = 5500
	};
get_lev_attr(40508) -> 
	#partner_lev_data{
		add_hp = 58120
		,add_atk = 9362
		,add_def = 6645
		,add_speed = 5500
	};
get_lev_attr(40509) -> 
	#partner_lev_data{
		add_hp = 53019
		,add_atk = 10877
		,add_def = 6374
		,add_speed = 5555
	};
get_lev_attr(40510) -> 
	#partner_lev_data{
		add_hp = 62295
		,add_atk = 7752
		,add_def = 6823
		,add_speed = 5616
	};
get_lev_attr(50301) -> 
	#partner_lev_data{
		add_hp = 33251
		,add_atk = 5480
		,add_def = 3796
		,add_speed = 3078
	};
get_lev_attr(50401) -> 
	#partner_lev_data{
		add_hp = 37173
		,add_atk = 7774
		,add_def = 4465
		,add_speed = 3818
	};
get_lev_attr(50402) -> 
	#partner_lev_data{
		add_hp = 43634
		,add_atk = 5450
		,add_def = 4786
		,add_speed = 3931
	};
get_lev_attr(50403) -> 
	#partner_lev_data{
		add_hp = 43661
		,add_atk = 5465
		,add_def = 4792
		,add_speed = 3931
	};
get_lev_attr(50404) -> 
	#partner_lev_data{
		add_hp = 37238
		,add_atk = 7782
		,add_def = 4473
		,add_speed = 3818
	};
get_lev_attr(50501) -> 
	#partner_lev_data{
		add_hp = 53087
		,add_atk = 11091
		,add_def = 6370
		,add_speed = 5454
	};
get_lev_attr(50502) -> 
	#partner_lev_data{
		add_hp = 54134
		,add_atk = 11302
		,add_def = 6502
		,add_speed = 5400
	};
get_lev_attr(50503) -> 
	#partner_lev_data{
		add_hp = 62232
		,add_atk = 7766
		,add_def = 6825
		,add_speed = 5616
	};
get_lev_attr(50504) -> 
	#partner_lev_data{
		add_hp = 54109
		,add_atk = 11309
		,add_def = 6510
		,add_speed = 5400
	};
get_lev_attr(50505) -> 
	#partner_lev_data{
		add_hp = 53034
		,add_atk = 11079
		,add_def = 6378
		,add_speed = 5454
	};
get_lev_attr(50506) -> 
	#partner_lev_data{
		add_hp = 54131
		,add_atk = 11270
		,add_def = 6508
		,add_speed = 5400
	};
get_lev_attr(50507) -> 
	#partner_lev_data{
		add_hp = 58229
		,add_atk = 9524
		,add_def = 6640
		,add_speed = 5400
	};
get_lev_attr(50508) -> 
	#partner_lev_data{
		add_hp = 53550
		,add_atk = 11410
		,add_def = 6500
		,add_speed = 5420
	};
get_lev_attr(50509) -> 
	#partner_lev_data{
		add_hp = 54281
		,add_atk = 11418
		,add_def = 6485
		,add_speed = 5400
	};
get_lev_attr(50510) -> 
	#partner_lev_data{
		add_hp = 58209
		,add_atk = 9571
		,add_def = 6639
		,add_speed = 5421
	};
get_lev_attr(_Info)-> ?ERR("get_lev_attr_data_not_exist===>~w", [_Info]), undefined.

get_lev_expend(1) -> [{22,12},{1,53}];
get_lev_expend(2) -> [{22,15},{1,60}];
get_lev_expend(3) -> [{22,19},{1,74}];
get_lev_expend(4) -> [{22,25},{1,96}];
get_lev_expend(5) -> [{22,34},{1,127}];
get_lev_expend(6) -> [{22,46},{1,167}];
get_lev_expend(7) -> [{22,62},{1,219}];
get_lev_expend(8) -> [{22,82},{1,283}];
get_lev_expend(9) -> [{22,106},{1,359}];
get_lev_expend(10) -> [{22,136},{1,449}];
get_lev_expend(11) -> [{22,171},{1,553}];
get_lev_expend(12) -> [{22,212},{1,672}];
get_lev_expend(13) -> [{22,260},{1,807}];
get_lev_expend(14) -> [{22,315},{1,958}];
get_lev_expend(15) -> [{22,377},{1,1125}];
get_lev_expend(16) -> [{22,447},{1,1310}];
get_lev_expend(17) -> [{22,525},{1,1513}];
get_lev_expend(18) -> [{22,613},{1,1735}];
get_lev_expend(19) -> [{22,709},{1,1976}];
get_lev_expend(20) -> [{22,815},{1,2236}];
get_lev_expend(21) -> [{22,931},{1,2517}];
get_lev_expend(22) -> [{22,1058},{1,2818}];
get_lev_expend(23) -> [{22,1196},{1,3140}];
get_lev_expend(24) -> [{22,1345},{1,3484}];
get_lev_expend(25) -> [{22,1506},{1,3850}];
get_lev_expend(26) -> [{22,1679},{1,4238}];
get_lev_expend(27) -> [{22,1864},{1,4649}];
get_lev_expend(28) -> [{22,2063},{1,5084}];
get_lev_expend(29) -> [{22,2275},{1,5542}];
get_lev_expend(30) -> [{22,2501},{1,6025}];
get_lev_expend(31) -> [{22,2741},{1,6532}];
get_lev_expend(32) -> [{22,2996},{1,7065}];
get_lev_expend(33) -> [{22,3266},{1,7622}];
get_lev_expend(34) -> [{22,3551},{1,8206}];
get_lev_expend(35) -> [{22,3852},{1,8816}];
get_lev_expend(36) -> [{22,4170},{1,9453}];
get_lev_expend(37) -> [{22,4504},{1,10116}];
get_lev_expend(38) -> [{22,4855},{1,10807}];
get_lev_expend(39) -> [{22,5224},{1,11526}];
get_lev_expend(40) -> [{22,5610},{1,12273}];
get_lev_expend(41) -> [{22,6014},{1,13048}];
get_lev_expend(42) -> [{22,6437},{1,13852}];
get_lev_expend(43) -> [{22,6879},{1,14685}];
get_lev_expend(44) -> [{22,7341},{1,15548}];
get_lev_expend(45) -> [{22,7822},{1,16440}];
get_lev_expend(46) -> [{22,8323},{1,17363}];
get_lev_expend(47) -> [{22,8845},{1,18316}];
get_lev_expend(48) -> [{22,9387},{1,19301}];
get_lev_expend(49) -> [{22,9951},{1,20316}];
get_lev_expend(50) -> [{22,10536},{1,21363}];
get_lev_expend(51) -> [{22,11144},{1,22441}];
get_lev_expend(52) -> [{22,11774},{1,23552}];
get_lev_expend(53) -> [{22,12426},{1,24695}];
get_lev_expend(54) -> [{22,13102},{1,25871}];
get_lev_expend(55) -> [{22,13801},{1,27080}];
get_lev_expend(56) -> [{22,14524},{1,28323}];
get_lev_expend(57) -> [{22,15271},{1,29599}];
get_lev_expend(58) -> [{22,16042},{1,30909}];
get_lev_expend(59) -> [{22,16839},{1,32253}];
get_lev_expend(60) -> [{22,17661},{1,33632}];
get_lev_expend(61) -> [{22,18509},{1,35046}];
get_lev_expend(62) -> [{22,19382},{1,36495}];
get_lev_expend(63) -> [{22,20283},{1,37979}];
get_lev_expend(64) -> [{22,21209},{1,39499}];
get_lev_expend(65) -> [{22,22163},{1,41055}];
get_lev_expend(66) -> [{22,23145},{1,42647}];
get_lev_expend(67) -> [{22,24154},{1,44276}];
get_lev_expend(68) -> [{22,25192},{1,45942}];
get_lev_expend(69) -> [{22,26258},{1,47645}];
get_lev_expend(70) -> [{22,27353},{1,49385}];
get_lev_expend(71) -> [{22,28477},{1,51163}];
get_lev_expend(72) -> [{22,29631},{1,52979}];
get_lev_expend(73) -> [{22,30815},{1,54833}];
get_lev_expend(74) -> [{22,32029},{1,56725}];
get_lev_expend(75) -> [{22,33274},{1,58656}];
get_lev_expend(76) -> [{22,34550},{1,60626}];
get_lev_expend(77) -> [{22,35857},{1,62636}];
get_lev_expend(78) -> [{22,37196},{1,64684}];
get_lev_expend(79) -> [{22,38567},{1,66773}];
get_lev_expend(80) -> [{22,39971},{1,68902}];
get_lev_expend(81) -> [{22,41407},{1,71070}];
get_lev_expend(82) -> [{22,42877},{1,73280}];
get_lev_expend(83) -> [{22,44380},{1,75530}];
get_lev_expend(84) -> [{22,45917},{1,77821}];
get_lev_expend(85) -> [{22,47488},{1,80153}];
get_lev_expend(86) -> [{22,49093},{1,82527}];
get_lev_expend(87) -> [{22,50733},{1,84942}];
get_lev_expend(88) -> [{22,52409},{1,87400}];
get_lev_expend(89) -> [{22,54120},{1,89899}];
get_lev_expend(90) -> [{22,55867},{1,92442}];
get_lev_expend(91) -> [{22,57651},{1,95026}];
get_lev_expend(92) -> [{22,59471},{1,97654}];
get_lev_expend(93) -> [{22,61327},{1,100325}];
get_lev_expend(94) -> [{22,63221},{1,103039}];
get_lev_expend(95) -> [{22,65153},{1,105797}];
get_lev_expend(96) -> [{22,67123},{1,108599}];
get_lev_expend(97) -> [{22,69131},{1,111445}];
get_lev_expend(98) -> [{22,71177},{1,114335}];
get_lev_expend(99) -> [{22,73263},{1,117270}];
get_lev_expend(100) -> [{22,75388},{1,120250}];
get_lev_expend(101) -> [{22,77552},{1,123274}];
get_lev_expend(102) -> [{22,79756},{1,126344}];
get_lev_expend(103) -> [{22,82001},{1,129459}];
get_lev_expend(104) -> [{22,84287},{1,132620}];
get_lev_expend(105) -> [{22,86613},{1,135827}];
get_lev_expend(106) -> [{22,88981},{1,139080}];
get_lev_expend(107) -> [{22,91390},{1,142379}];
get_lev_expend(108) -> [{22,93841},{1,145725}];
get_lev_expend(109) -> [{22,96335},{1,149117}];
get_lev_expend(110) -> [{22,98871},{1,152557}];
get_lev_expend(111) -> [{22,101450},{1,156043}];
get_lev_expend(112) -> [{22,104073},{1,159577}];
get_lev_expend(113) -> [{22,106739},{1,163159}];
get_lev_expend(114) -> [{22,109449},{1,166789}];
get_lev_expend(115) -> [{22,112204},{1,170466}];
get_lev_expend(116) -> [{22,115003},{1,174192}];
get_lev_expend(117) -> [{22,117847},{1,177967}];
get_lev_expend(118) -> [{22,120737},{1,181790}];
get_lev_expend(119) -> [{22,123672},{1,185661}];
get_lev_expend(120) -> [{22,126653},{1,189582}];
get_lev_expend(121) -> [{22,129680},{1,193553}];
get_lev_expend(122) -> [{22,132754},{1,197572}];
get_lev_expend(123) -> [{22,135875},{1,201642}];
get_lev_expend(124) -> [{22,139043},{1,205761}];
get_lev_expend(125) -> [{22,142258},{1,209931}];
get_lev_expend(126) -> [{22,145522},{1,214151}];
get_lev_expend(127) -> [{22,148834},{1,218421}];
get_lev_expend(128) -> [{22,152194},{1,222742}];
get_lev_expend(129) -> [{22,155603},{1,227114}];
get_lev_expend(130) -> [{22,159062},{1,231537}];
get_lev_expend(131) -> [{22,162570},{1,236011}];
get_lev_expend(132) -> [{22,166128},{1,240537}];
get_lev_expend(133) -> [{22,169736},{1,245115}];
get_lev_expend(134) -> [{22,173395},{1,249744}];
get_lev_expend(135) -> [{22,177104},{1,254426}];
get_lev_expend(136) -> [{22,180865},{1,259160}];
get_lev_expend(137) -> [{22,184677},{1,263946}];
get_lev_expend(138) -> [{22,188541},{1,268785}];
get_lev_expend(139) -> [{22,192457},{1,273677}];
get_lev_expend(140) -> [{22,196425},{1,278622}];
get_lev_expend(141) -> [{22,200446},{1,283620}];
get_lev_expend(142) -> [{22,204520},{1,288672}];
get_lev_expend(143) -> [{22,208648},{1,293777}];
get_lev_expend(144) -> [{22,212830},{1,298936}];
get_lev_expend(145) -> [{22,217065},{1,304149}];
get_lev_expend(146) -> [{22,221355},{1,309416}];
get_lev_expend(147) -> [{22,225699},{1,314738}];
get_lev_expend(148) -> [{22,230099},{1,320114}];
get_lev_expend(149) -> [{22,234553},{1,325545}];
get_lev_expend(150) -> [{22,239064},{1,331031}];
get_lev_expend(151) -> [{22,243630},{1,336572}];
get_lev_expend(152) -> [{22,248253},{1,342168}];
get_lev_expend(153) -> [{22,252932},{1,347820}];
get_lev_expend(154) -> [{22,257668},{1,353527}];
get_lev_expend(155) -> [{22,262461},{1,359290}];
get_lev_expend(156) -> [{22,267312},{1,365109}];
get_lev_expend(157) -> [{22,272221},{1,370985}];
get_lev_expend(158) -> [{22,277188},{1,376917}];
get_lev_expend(159) -> [{22,282213},{1,382905}];
get_lev_expend(160) -> [{22,287297},{1,388950}];
get_lev_expend(161) -> [{22,292441},{1,395052}];
get_lev_expend(162) -> [{22,297643},{1,401211}];
get_lev_expend(163) -> [{22,302906},{1,407428}];
get_lev_expend(164) -> [{22,308228},{1,413702}];
get_lev_expend(165) -> [{22,313611},{1,420033}];
get_lev_expend(166) -> [{22,319054},{1,426423}];
get_lev_expend(167) -> [{22,324559},{1,432870}];
get_lev_expend(168) -> [{22,330124},{1,439375}];
get_lev_expend(169) -> [{22,335752},{1,445939}];
get_lev_expend(170) -> [{22,341441},{1,452561}];
get_lev_expend(171) -> [{22,347192},{1,459242}];
get_lev_expend(172) -> [{22,353006},{1,465982}];
get_lev_expend(173) -> [{22,358883},{1,472781}];
get_lev_expend(174) -> [{22,364823},{1,479639}];
get_lev_expend(175) -> [{22,370827},{1,486556}];
get_lev_expend(176) -> [{22,376894},{1,493533}];
get_lev_expend(177) -> [{22,383025},{1,500570}];
get_lev_expend(178) -> [{22,389221},{1,507666}];
get_lev_expend(179) -> [{22,395481},{1,514823}];
get_lev_expend(180) -> [{22,401807},{1,522039}];
get_lev_expend(181) -> [{22,408198},{1,529317}];
get_lev_expend(182) -> [{22,414654},{1,536654}];
get_lev_expend(183) -> [{22,421177},{1,544052}];
get_lev_expend(184) -> [{22,427765},{1,551512}];
get_lev_expend(185) -> [{22,434420},{1,559032}];
get_lev_expend(186) -> [{22,441142},{1,566613}];
get_lev_expend(187) -> [{22,447932},{1,574256}];
get_lev_expend(188) -> [{22,454788},{1,581961}];
get_lev_expend(189) -> [{22,461713},{1,589727}];
get_lev_expend(190) -> [{22,468706},{1,597554}];
get_lev_expend(191) -> [{22,475767},{1,605444}];
get_lev_expend(192) -> [{22,482896},{1,613397}];
get_lev_expend(193) -> [{22,490095},{1,621411}];
get_lev_expend(194) -> [{22,497363},{1,629488}];
get_lev_expend(195) -> [{22,504701},{1,637628}];
get_lev_expend(196) -> [{22,512108},{1,645830}];
get_lev_expend(197) -> [{22,519586},{1,654096}];
get_lev_expend(198) -> [{22,527134},{1,662425}];
get_lev_expend(199) -> [{22,534753},{1,670817}];
get_lev_expend(200) -> [{22,542444},{1,679272}];
get_lev_expend(201) -> [{22,550206},{1,687791}];
get_lev_expend(202) -> [{22,558039},{1,696374}];
get_lev_expend(203) -> [{22,565945},{1,705021}];
get_lev_expend(204) -> [{22,573923},{1,713732}];
get_lev_expend(205) -> [{22,581973},{1,722507}];
get_lev_expend(206) -> [{22,590097},{1,731347}];
get_lev_expend(207) -> [{22,598293},{1,740251}];
get_lev_expend(208) -> [{22,606564},{1,749220}];
get_lev_expend(209) -> [{22,614908},{1,758254}];
get_lev_expend(210) -> [{22,623327},{1,767353}];
get_lev_expend(211) -> [{22,631819},{1,776517}];
get_lev_expend(212) -> [{22,640387},{1,785747}];
get_lev_expend(213) -> [{22,649030},{1,795042}];
get_lev_expend(214) -> [{22,657748},{1,804403}];
get_lev_expend(215) -> [{22,666542},{1,813829}];
get_lev_expend(216) -> [{22,675411},{1,823322}];
get_lev_expend(217) -> [{22,684358},{1,832881}];
get_lev_expend(218) -> [{22,693380},{1,842506}];
get_lev_expend(219) -> [{22,702480},{1,852197}];
get_lev_expend(220) -> [{22,711656},{1,861955}];
get_lev_expend(221) -> [{22,720910},{1,871780}];
get_lev_expend(222) -> [{22,730242},{1,881672}];
get_lev_expend(223) -> [{22,739652},{1,891630}];
get_lev_expend(224) -> [{22,749141},{1,901656}];
get_lev_expend(225) -> [{22,758708},{1,911750}];
get_lev_expend(226) -> [{22,768354},{1,921910}];
get_lev_expend(227) -> [{22,778079},{1,932139}];
get_lev_expend(228) -> [{22,787884},{1,942435}];
get_lev_expend(229) -> [{22,797769},{1,952799}];
get_lev_expend(230) -> [{22,807734},{1,963231}];
get_lev_expend(231) -> [{22,817779},{1,973732}];
get_lev_expend(232) -> [{22,827905},{1,984301}];
get_lev_expend(233) -> [{22,838112},{1,994938}];
get_lev_expend(234) -> [{22,848401},{1,1005644}];
get_lev_expend(235) -> [{22,858771},{1,1016419}];
get_lev_expend(236) -> [{22,869223},{1,1027263}];
get_lev_expend(237) -> [{22,879757},{1,1038176}];
get_lev_expend(238) -> [{22,890374},{1,1049159}];
get_lev_expend(239) -> [{22,901074},{1,1060211}];
get_lev_expend(240) -> [{22,911856},{1,1071332}];
get_lev_expend(241) -> [{22,922723},{1,1082523}];
get_lev_expend(242) -> [{22,933673},{1,1093784}];
get_lev_expend(243) -> [{22,944707},{1,1105115}];
get_lev_expend(244) -> [{22,955825},{1,1116516}];
get_lev_expend(245) -> [{22,967028},{1,1127987}];
get_lev_expend(246) -> [{22,978316},{1,1139529}];
get_lev_expend(247) -> [{22,989689},{1,1151142}];
get_lev_expend(248) -> [{22,1001147},{1,1162825}];
get_lev_expend(249) -> [{22,1012691},{1,1174579}];
get_lev_expend(250) -> [{22,1024322},{1,1186404}];
get_lev_expend(251) -> [{22,1036038},{1,1198300}];
get_lev_expend(252) -> [{22,1047842},{1,1210267}];
get_lev_expend(253) -> [{22,1059732},{1,1222306}];
get_lev_expend(254) -> [{22,1071710},{1,1234417}];
get_lev_expend(255) -> [{22,1429604},{1,1246599}];
get_lev_expend(256) -> [{22,1445919},{1,1258853}];
get_lev_expend(257) -> [{22,1462355},{1,1271179}];
get_lev_expend(258) -> [{22,1478913},{1,1283577}];
get_lev_expend(259) -> [{22,1495594},{1,1296047}];
get_lev_expend(260) -> [{22,1512398},{1,1308590}];
get_lev_expend(261) -> [{22,1529325},{1,1321206}];
get_lev_expend(262) -> [{22,1546375},{1,1333894}];
get_lev_expend(263) -> [{22,1563550},{1,1346655}];
get_lev_expend(264) -> [{22,1580849},{1,1359489}];
get_lev_expend(265) -> [{22,1598273},{1,1372396}];
get_lev_expend(266) -> [{22,1615822},{1,1385376}];
get_lev_expend(267) -> [{22,1633497},{1,1398430}];
get_lev_expend(268) -> [{22,1651299},{1,1411557}];
get_lev_expend(269) -> [{22,1669227},{1,1424758}];
get_lev_expend(270) -> [{22,1687282},{1,1438033}];
get_lev_expend(271) -> [{22,1705464},{1,1451381}];
get_lev_expend(272) -> [{22,1723775},{1,1464804}];
get_lev_expend(273) -> [{22,1742214},{1,1478301}];
get_lev_expend(274) -> [{22,1760781},{1,1491872}];
get_lev_expend(275) -> [{22,1779478},{1,1505518}];
get_lev_expend(276) -> [{22,1798304},{1,1519238}];
get_lev_expend(277) -> [{22,1817261},{1,1533034}];
get_lev_expend(278) -> [{22,1836348},{1,1546904}];
get_lev_expend(279) -> [{22,1855566},{1,1560849}];
get_lev_expend(280) -> [{22,1874915},{1,1574869}];
get_lev_expend(281) -> [{22,1894395},{1,1588965}];
get_lev_expend(282) -> [{22,1914008},{1,1603136}];
get_lev_expend(283) -> [{22,1933754},{1,1617382}];
get_lev_expend(284) -> [{22,1953632},{1,1631704}];
get_lev_expend(285) -> [{22,1973644},{1,1646102}];
get_lev_expend(286) -> [{22,1993790},{1,1660577}];
get_lev_expend(287) -> [{22,2014070},{1,1675127}];
get_lev_expend(288) -> [{22,2034485},{1,1689753}];
get_lev_expend(289) -> [{22,2055035},{1,1704456}];
get_lev_expend(290) -> [{22,2075720},{1,1719235}];
get_lev_expend(291) -> [{22,2096542},{1,1734091}];
get_lev_expend(292) -> [{22,2117499},{1,1749024}];
get_lev_expend(293) -> [{22,2138594},{1,1764033}];
get_lev_expend(294) -> [{22,2159826},{1,1779120}];
get_lev_expend(295) -> [{22,2181195},{1,1794284}];
get_lev_expend(296) -> [{22,2202702},{1,1809525}];
get_lev_expend(297) -> [{22,2224348},{1,1824843}];
get_lev_expend(298) -> [{22,2246133},{1,1840239}];
get_lev_expend(299) -> [{22,2268057},{1,1855713}];
get_lev_expend(300) -> [{22,2290121},{1,1871264}];
get_lev_expend(301) -> [{22,2312325},{1,1886894}];
get_lev_expend(302) -> [{22,2334670},{1,1902601}];
get_lev_expend(303) -> [{22,2357156},{1,1918387}];
get_lev_expend(304) -> [{22,2379783},{1,1934251}];
get_lev_expend(305) -> [{22,2402552},{1,1950194}];
get_lev_expend(306) -> [{22,2425463},{1,1966215}];
get_lev_expend(307) -> [{22,2448517},{1,1982315}];
get_lev_expend(308) -> [{22,2471714},{1,1998493}];
get_lev_expend(309) -> [{22,2495055},{1,2014751}];
get_lev_expend(310) -> [{22,2518539},{1,2031088}];
get_lev_expend(311) -> [{22,2568909},{1,2071709}];
get_lev_expend(312) -> [{22,2620287},{1,2113143}];
get_lev_expend(313) -> [{22,2672692},{1,2155405}];
get_lev_expend(314) -> [{22,2726145},{1,2198513}];
get_lev_expend(315) -> [{22,2780667},{1,2242483}];
get_lev_expend(316) -> [{22,2836280},{1,2287332}];
get_lev_expend(317) -> [{22,2893005},{1,2333078}];
get_lev_expend(318) -> [{22,2950865},{1,2379739}];
get_lev_expend(319) -> [{22,3009882},{1,2427333}];
get_lev_expend(320) -> [{22,3070079},{1,2475879}];
get_lev_expend(321) -> [{22,3131480},{1,2525396}];
get_lev_expend(322) -> [{22,3194109},{1,2575903}];
get_lev_expend(323) -> [{22,3257991},{1,2627421}];
get_lev_expend(324) -> [{22,3323150},{1,2679969}];
get_lev_expend(325) -> [{22,3389613},{1,2733568}];
get_lev_expend(326) -> [{22,3457405},{1,2788239}];
get_lev_expend(327) -> [{22,3526553},{1,2844003}];
get_lev_expend(328) -> [{22,3597084},{1,2900883}];
get_lev_expend(329) -> [{22,3669025},{1,2958900}];
get_lev_expend(330) -> [{22,3742405},{1,3018078}];
get_lev_expend(331) -> [{22,3817253},{1,3078439}];
get_lev_expend(332) -> [{22,3893598},{1,3140007}];
get_lev_expend(333) -> [{22,3971469},{1,3202807}];
get_lev_expend(334) -> [{22,4050898},{1,3266863}];
get_lev_expend(335) -> [{22,4131915},{1,3332200}];
get_lev_expend(336) -> [{22,4214553},{1,3398844}];
get_lev_expend(337) -> [{22,4298844},{1,3466820}];
get_lev_expend(338) -> [{22,4384820},{1,3536156}];
get_lev_expend(339) -> [{22,4472516},{1,3606879}];
get_lev_expend(_Info)-> ?ERR("get_lev_expend_data_not_exist===>~w", [_Info]), undefined.

get_lev_get_item(1) -> [];
get_lev_get_item(2) -> [{22,12},{1,53}];
get_lev_get_item(3) -> [{22,27},{1,113}];
get_lev_get_item(4) -> [{22,46},{1,187}];
get_lev_get_item(5) -> [{22,71},{1,283}];
get_lev_get_item(6) -> [{22,105},{1,410}];
get_lev_get_item(7) -> [{22,151},{1,577}];
get_lev_get_item(8) -> [{22,213},{1,796}];
get_lev_get_item(9) -> [{22,295},{1,1079}];
get_lev_get_item(10) -> [{22,401},{1,1438}];
get_lev_get_item(11) -> [{22,537},{1,1887}];
get_lev_get_item(12) -> [{22,708},{1,2440}];
get_lev_get_item(13) -> [{22,920},{1,3112}];
get_lev_get_item(14) -> [{22,1180},{1,3919}];
get_lev_get_item(15) -> [{22,1495},{1,4877}];
get_lev_get_item(16) -> [{22,1872},{1,6002}];
get_lev_get_item(17) -> [{22,2319},{1,7312}];
get_lev_get_item(18) -> [{22,2844},{1,8825}];
get_lev_get_item(19) -> [{22,3457},{1,10560}];
get_lev_get_item(20) -> [{22,4166},{1,12536}];
get_lev_get_item(21) -> [{22,4981},{1,14772}];
get_lev_get_item(22) -> [{22,5912},{1,17289}];
get_lev_get_item(23) -> [{22,6970},{1,20107}];
get_lev_get_item(24) -> [{22,8166},{1,23247}];
get_lev_get_item(25) -> [{22,9511},{1,26731}];
get_lev_get_item(26) -> [{22,11017},{1,30581}];
get_lev_get_item(27) -> [{22,12696},{1,34819}];
get_lev_get_item(28) -> [{22,14560},{1,39468}];
get_lev_get_item(29) -> [{22,16623},{1,44552}];
get_lev_get_item(30) -> [{22,18898},{1,50094}];
get_lev_get_item(31) -> [{22,21399},{1,56119}];
get_lev_get_item(32) -> [{22,24140},{1,62651}];
get_lev_get_item(33) -> [{22,27136},{1,69716}];
get_lev_get_item(34) -> [{22,30402},{1,77338}];
get_lev_get_item(35) -> [{22,33953},{1,85544}];
get_lev_get_item(36) -> [{22,37805},{1,94360}];
get_lev_get_item(37) -> [{22,41975},{1,103813}];
get_lev_get_item(38) -> [{22,46479},{1,113929}];
get_lev_get_item(39) -> [{22,51334},{1,124736}];
get_lev_get_item(40) -> [{22,56558},{1,136262}];
get_lev_get_item(41) -> [{22,62168},{1,148535}];
get_lev_get_item(42) -> [{22,68182},{1,161583}];
get_lev_get_item(43) -> [{22,74619},{1,175435}];
get_lev_get_item(44) -> [{22,81498},{1,190120}];
get_lev_get_item(45) -> [{22,88839},{1,205668}];
get_lev_get_item(46) -> [{22,96661},{1,222108}];
get_lev_get_item(47) -> [{22,104984},{1,239471}];
get_lev_get_item(48) -> [{22,113829},{1,257787}];
get_lev_get_item(49) -> [{22,123216},{1,277088}];
get_lev_get_item(50) -> [{22,133167},{1,297404}];
get_lev_get_item(51) -> [{22,143703},{1,318767}];
get_lev_get_item(52) -> [{22,154847},{1,341208}];
get_lev_get_item(53) -> [{22,166621},{1,364760}];
get_lev_get_item(54) -> [{22,179047},{1,389455}];
get_lev_get_item(55) -> [{22,192149},{1,415326}];
get_lev_get_item(56) -> [{22,205950},{1,442406}];
get_lev_get_item(57) -> [{22,220474},{1,470729}];
get_lev_get_item(58) -> [{22,235745},{1,500328}];
get_lev_get_item(59) -> [{22,251787},{1,531237}];
get_lev_get_item(60) -> [{22,268626},{1,563490}];
get_lev_get_item(61) -> [{22,286287},{1,597122}];
get_lev_get_item(62) -> [{22,304796},{1,632168}];
get_lev_get_item(63) -> [{22,324178},{1,668663}];
get_lev_get_item(64) -> [{22,344461},{1,706642}];
get_lev_get_item(65) -> [{22,365670},{1,746141}];
get_lev_get_item(66) -> [{22,387833},{1,787196}];
get_lev_get_item(67) -> [{22,410978},{1,829843}];
get_lev_get_item(68) -> [{22,435132},{1,874119}];
get_lev_get_item(69) -> [{22,460324},{1,920061}];
get_lev_get_item(70) -> [{22,486582},{1,967706}];
get_lev_get_item(71) -> [{22,513935},{1,1017091}];
get_lev_get_item(72) -> [{22,542412},{1,1068254}];
get_lev_get_item(73) -> [{22,572043},{1,1121233}];
get_lev_get_item(74) -> [{22,602858},{1,1176066}];
get_lev_get_item(75) -> [{22,634887},{1,1232791}];
get_lev_get_item(76) -> [{22,668161},{1,1291447}];
get_lev_get_item(77) -> [{22,702711},{1,1352073}];
get_lev_get_item(78) -> [{22,738568},{1,1414709}];
get_lev_get_item(79) -> [{22,775764},{1,1479393}];
get_lev_get_item(80) -> [{22,814331},{1,1546166}];
get_lev_get_item(81) -> [{22,854302},{1,1615068}];
get_lev_get_item(82) -> [{22,895709},{1,1686138}];
get_lev_get_item(83) -> [{22,938586},{1,1759418}];
get_lev_get_item(84) -> [{22,982966},{1,1834948}];
get_lev_get_item(85) -> [{22,1028883},{1,1912769}];
get_lev_get_item(86) -> [{22,1076371},{1,1992922}];
get_lev_get_item(87) -> [{22,1125464},{1,2075449}];
get_lev_get_item(88) -> [{22,1176197},{1,2160391}];
get_lev_get_item(89) -> [{22,1228606},{1,2247791}];
get_lev_get_item(90) -> [{22,1282726},{1,2337690}];
get_lev_get_item(91) -> [{22,1338593},{1,2430132}];
get_lev_get_item(92) -> [{22,1396244},{1,2525158}];
get_lev_get_item(93) -> [{22,1455715},{1,2622812}];
get_lev_get_item(94) -> [{22,1517042},{1,2723137}];
get_lev_get_item(95) -> [{22,1580263},{1,2826176}];
get_lev_get_item(96) -> [{22,1645416},{1,2931973}];
get_lev_get_item(97) -> [{22,1712539},{1,3040572}];
get_lev_get_item(98) -> [{22,1781670},{1,3152017}];
get_lev_get_item(99) -> [{22,1852847},{1,3266352}];
get_lev_get_item(100) -> [{22,1926110},{1,3383622}];
get_lev_get_item(101) -> [{22,2001498},{1,3503872}];
get_lev_get_item(102) -> [{22,2079050},{1,3627146}];
get_lev_get_item(103) -> [{22,2158806},{1,3753490}];
get_lev_get_item(104) -> [{22,2240807},{1,3882949}];
get_lev_get_item(105) -> [{22,2325094},{1,4015569}];
get_lev_get_item(106) -> [{22,2411707},{1,4151396}];
get_lev_get_item(107) -> [{22,2500688},{1,4290476}];
get_lev_get_item(108) -> [{22,2592078},{1,4432855}];
get_lev_get_item(109) -> [{22,2685919},{1,4578580}];
get_lev_get_item(110) -> [{22,2782254},{1,4727697}];
get_lev_get_item(111) -> [{22,2881125},{1,4880254}];
get_lev_get_item(112) -> [{22,2982575},{1,5036297}];
get_lev_get_item(113) -> [{22,3086648},{1,5195874}];
get_lev_get_item(114) -> [{22,3193387},{1,5359033}];
get_lev_get_item(115) -> [{22,3302836},{1,5525822}];
get_lev_get_item(116) -> [{22,3415040},{1,5696288}];
get_lev_get_item(117) -> [{22,3530043},{1,5870480}];
get_lev_get_item(118) -> [{22,3647890},{1,6048447}];
get_lev_get_item(119) -> [{22,3768627},{1,6230237}];
get_lev_get_item(120) -> [{22,3892299},{1,6415898}];
get_lev_get_item(121) -> [{22,4018952},{1,6605480}];
get_lev_get_item(122) -> [{22,4148632},{1,6799033}];
get_lev_get_item(123) -> [{22,4281386},{1,6996605}];
get_lev_get_item(124) -> [{22,4417261},{1,7198247}];
get_lev_get_item(125) -> [{22,4556304},{1,7404008}];
get_lev_get_item(126) -> [{22,4698562},{1,7613939}];
get_lev_get_item(127) -> [{22,4844084},{1,7828090}];
get_lev_get_item(128) -> [{22,4992918},{1,8046511}];
get_lev_get_item(129) -> [{22,5145112},{1,8269253}];
get_lev_get_item(130) -> [{22,5300715},{1,8496367}];
get_lev_get_item(131) -> [{22,5459777},{1,8727904}];
get_lev_get_item(132) -> [{22,5622347},{1,8963915}];
get_lev_get_item(133) -> [{22,5788475},{1,9204452}];
get_lev_get_item(134) -> [{22,5958211},{1,9449567}];
get_lev_get_item(135) -> [{22,6131606},{1,9699311}];
get_lev_get_item(136) -> [{22,6308710},{1,9953737}];
get_lev_get_item(137) -> [{22,6489575},{1,10212897}];
get_lev_get_item(138) -> [{22,6674252},{1,10476843}];
get_lev_get_item(139) -> [{22,6862793},{1,10745628}];
get_lev_get_item(140) -> [{22,7055250},{1,11019305}];
get_lev_get_item(141) -> [{22,7251675},{1,11297927}];
get_lev_get_item(142) -> [{22,7452121},{1,11581547}];
get_lev_get_item(143) -> [{22,7656641},{1,11870219}];
get_lev_get_item(144) -> [{22,7865289},{1,12163996}];
get_lev_get_item(145) -> [{22,8078119},{1,12462932}];
get_lev_get_item(146) -> [{22,8295184},{1,12767081}];
get_lev_get_item(147) -> [{22,8516539},{1,13076497}];
get_lev_get_item(148) -> [{22,8742238},{1,13391235}];
get_lev_get_item(149) -> [{22,8972337},{1,13711349}];
get_lev_get_item(150) -> [{22,9206890},{1,14036894}];
get_lev_get_item(151) -> [{22,9445954},{1,14367925}];
get_lev_get_item(152) -> [{22,9689584},{1,14704497}];
get_lev_get_item(153) -> [{22,9937837},{1,15046665}];
get_lev_get_item(154) -> [{22,10190769},{1,15394485}];
get_lev_get_item(155) -> [{22,10448437},{1,15748012}];
get_lev_get_item(156) -> [{22,10710898},{1,16107302}];
get_lev_get_item(157) -> [{22,10978210},{1,16472411}];
get_lev_get_item(158) -> [{22,11250431},{1,16843396}];
get_lev_get_item(159) -> [{22,11527619},{1,17220313}];
get_lev_get_item(160) -> [{22,11809832},{1,17603218}];
get_lev_get_item(161) -> [{22,12097129},{1,17992168}];
get_lev_get_item(162) -> [{22,12389570},{1,18387220}];
get_lev_get_item(163) -> [{22,12687213},{1,18788431}];
get_lev_get_item(164) -> [{22,12990119},{1,19195859}];
get_lev_get_item(165) -> [{22,13298347},{1,19609561}];
get_lev_get_item(166) -> [{22,13611958},{1,20029594}];
get_lev_get_item(167) -> [{22,13931012},{1,20456017}];
get_lev_get_item(168) -> [{22,14255571},{1,20888887}];
get_lev_get_item(169) -> [{22,14585695},{1,21328262}];
get_lev_get_item(170) -> [{22,14921447},{1,21774201}];
get_lev_get_item(171) -> [{22,15262888},{1,22226762}];
get_lev_get_item(172) -> [{22,15610080},{1,22686004}];
get_lev_get_item(173) -> [{22,15963086},{1,23151986}];
get_lev_get_item(174) -> [{22,16321969},{1,23624767}];
get_lev_get_item(175) -> [{22,16686792},{1,24104406}];
get_lev_get_item(176) -> [{22,17057619},{1,24590962}];
get_lev_get_item(177) -> [{22,17434513},{1,25084495}];
get_lev_get_item(178) -> [{22,17817538},{1,25585065}];
get_lev_get_item(179) -> [{22,18206759},{1,26092731}];
get_lev_get_item(180) -> [{22,18602240},{1,26607554}];
get_lev_get_item(181) -> [{22,19004047},{1,27129593}];
get_lev_get_item(182) -> [{22,19412245},{1,27658910}];
get_lev_get_item(183) -> [{22,19826899},{1,28195564}];
get_lev_get_item(184) -> [{22,20248076},{1,28739616}];
get_lev_get_item(185) -> [{22,20675841},{1,29291128}];
get_lev_get_item(186) -> [{22,21110261},{1,29850160}];
get_lev_get_item(187) -> [{22,21551403},{1,30416773}];
get_lev_get_item(188) -> [{22,21999335},{1,30991029}];
get_lev_get_item(189) -> [{22,22454123},{1,31572990}];
get_lev_get_item(190) -> [{22,22915836},{1,32162717}];
get_lev_get_item(191) -> [{22,23384542},{1,32760271}];
get_lev_get_item(192) -> [{22,23860309},{1,33365715}];
get_lev_get_item(193) -> [{22,24343205},{1,33979112}];
get_lev_get_item(194) -> [{22,24833300},{1,34600523}];
get_lev_get_item(195) -> [{22,25330663},{1,35230011}];
get_lev_get_item(196) -> [{22,25835364},{1,35867639}];
get_lev_get_item(197) -> [{22,26347472},{1,36513469}];
get_lev_get_item(198) -> [{22,26867058},{1,37167565}];
get_lev_get_item(199) -> [{22,27394192},{1,37829990}];
get_lev_get_item(200) -> [{22,27928945},{1,38500807}];
get_lev_get_item(201) -> [{22,28471389},{1,39180079}];
get_lev_get_item(202) -> [{22,29021595},{1,39867870}];
get_lev_get_item(203) -> [{22,29579634},{1,40564244}];
get_lev_get_item(204) -> [{22,30145579},{1,41269265}];
get_lev_get_item(205) -> [{22,30719502},{1,41982997}];
get_lev_get_item(206) -> [{22,31301475},{1,42705504}];
get_lev_get_item(207) -> [{22,31891572},{1,43436851}];
get_lev_get_item(208) -> [{22,32489865},{1,44177102}];
get_lev_get_item(209) -> [{22,33096429},{1,44926322}];
get_lev_get_item(210) -> [{22,33711337},{1,45684576}];
get_lev_get_item(211) -> [{22,34334664},{1,46451929}];
get_lev_get_item(212) -> [{22,34966483},{1,47228446}];
get_lev_get_item(213) -> [{22,35606870},{1,48014193}];
get_lev_get_item(214) -> [{22,36255900},{1,48809235}];
get_lev_get_item(215) -> [{22,36913648},{1,49613638}];
get_lev_get_item(216) -> [{22,37580190},{1,50427467}];
get_lev_get_item(217) -> [{22,38255601},{1,51250789}];
get_lev_get_item(218) -> [{22,38939959},{1,52083670}];
get_lev_get_item(219) -> [{22,39633339},{1,52926176}];
get_lev_get_item(220) -> [{22,40335819},{1,53778373}];
get_lev_get_item(221) -> [{22,41047475},{1,54640328}];
get_lev_get_item(222) -> [{22,41768385},{1,55512108}];
get_lev_get_item(223) -> [{22,42498627},{1,56393780}];
get_lev_get_item(224) -> [{22,43238279},{1,57285410}];
get_lev_get_item(225) -> [{22,43987420},{1,58187066}];
get_lev_get_item(226) -> [{22,44746128},{1,59098816}];
get_lev_get_item(227) -> [{22,45514482},{1,60020726}];
get_lev_get_item(228) -> [{22,46292561},{1,60952865}];
get_lev_get_item(229) -> [{22,47080445},{1,61895300}];
get_lev_get_item(230) -> [{22,47878214},{1,62848099}];
get_lev_get_item(231) -> [{22,48685948},{1,63811330}];
get_lev_get_item(232) -> [{22,49503727},{1,64785062}];
get_lev_get_item(233) -> [{22,50331632},{1,65769363}];
get_lev_get_item(234) -> [{22,51169744},{1,66764301}];
get_lev_get_item(235) -> [{22,52018145},{1,67769945}];
get_lev_get_item(236) -> [{22,52876916},{1,68786364}];
get_lev_get_item(237) -> [{22,53746139},{1,69813627}];
get_lev_get_item(238) -> [{22,54625896},{1,70851803}];
get_lev_get_item(239) -> [{22,55516270},{1,71900962}];
get_lev_get_item(240) -> [{22,56417344},{1,72961173}];
get_lev_get_item(241) -> [{22,57329200},{1,74032505}];
get_lev_get_item(242) -> [{22,58251923},{1,75115028}];
get_lev_get_item(243) -> [{22,59185596},{1,76208812}];
get_lev_get_item(244) -> [{22,60130303},{1,77313927}];
get_lev_get_item(245) -> [{22,61086128},{1,78430443}];
get_lev_get_item(246) -> [{22,62053156},{1,79558430}];
get_lev_get_item(247) -> [{22,63031472},{1,80697959}];
get_lev_get_item(248) -> [{22,64021161},{1,81849101}];
get_lev_get_item(249) -> [{22,65022308},{1,83011926}];
get_lev_get_item(250) -> [{22,66034999},{1,84186505}];
get_lev_get_item(251) -> [{22,67059321},{1,85372909}];
get_lev_get_item(252) -> [{22,68095359},{1,86571209}];
get_lev_get_item(253) -> [{22,69143201},{1,87781476}];
get_lev_get_item(254) -> [{22,70202933},{1,89003782}];
get_lev_get_item(255) -> [{22,71274643},{1,90238199}];
get_lev_get_item(256) -> [{22,72704247},{1,91484798}];
get_lev_get_item(257) -> [{22,74150166},{1,92743651}];
get_lev_get_item(258) -> [{22,75612521},{1,94014830}];
get_lev_get_item(259) -> [{22,77091434},{1,95298407}];
get_lev_get_item(260) -> [{22,78587028},{1,96594454}];
get_lev_get_item(261) -> [{22,80099426},{1,97903044}];
get_lev_get_item(262) -> [{22,81628751},{1,99224250}];
get_lev_get_item(263) -> [{22,83175126},{1,100558144}];
get_lev_get_item(264) -> [{22,84738676},{1,101904799}];
get_lev_get_item(265) -> [{22,86319525},{1,103264288}];
get_lev_get_item(266) -> [{22,87917798},{1,104636684}];
get_lev_get_item(267) -> [{22,89533620},{1,106022060}];
get_lev_get_item(268) -> [{22,91167117},{1,107420490}];
get_lev_get_item(269) -> [{22,92818416},{1,108832047}];
get_lev_get_item(270) -> [{22,94487643},{1,110256805}];
get_lev_get_item(271) -> [{22,96174925},{1,111694838}];
get_lev_get_item(272) -> [{22,97880389},{1,113146219}];
get_lev_get_item(273) -> [{22,99604164},{1,114611023}];
get_lev_get_item(274) -> [{22,101346378},{1,116089324}];
get_lev_get_item(275) -> [{22,103107159},{1,117581196}];
get_lev_get_item(276) -> [{22,104886637},{1,119086714}];
get_lev_get_item(277) -> [{22,106684941},{1,120605952}];
get_lev_get_item(278) -> [{22,108502202},{1,122138986}];
get_lev_get_item(279) -> [{22,110338550},{1,123685890}];
get_lev_get_item(280) -> [{22,112194116},{1,125246739}];
get_lev_get_item(281) -> [{22,114069031},{1,126821608}];
get_lev_get_item(282) -> [{22,115963426},{1,128410573}];
get_lev_get_item(283) -> [{22,117877434},{1,130013709}];
get_lev_get_item(284) -> [{22,119811188},{1,131631091}];
get_lev_get_item(285) -> [{22,121764820},{1,133262795}];
get_lev_get_item(286) -> [{22,123738464},{1,134908897}];
get_lev_get_item(287) -> [{22,125732254},{1,136569474}];
get_lev_get_item(288) -> [{22,127746324},{1,138244601}];
get_lev_get_item(289) -> [{22,129780809},{1,139934354}];
get_lev_get_item(290) -> [{22,131835844},{1,141638810}];
get_lev_get_item(291) -> [{22,133911564},{1,143358045}];
get_lev_get_item(292) -> [{22,136008106},{1,145092136}];
get_lev_get_item(293) -> [{22,138125605},{1,146841160}];
get_lev_get_item(294) -> [{22,140264199},{1,148605193}];
get_lev_get_item(295) -> [{22,142424025},{1,150384313}];
get_lev_get_item(296) -> [{22,144605220},{1,152178597}];
get_lev_get_item(297) -> [{22,146807922},{1,153988122}];
get_lev_get_item(298) -> [{22,149032270},{1,155812965}];
get_lev_get_item(299) -> [{22,151278403},{1,157653204}];
get_lev_get_item(300) -> [{22,153546460},{1,159508917}];
get_lev_get_item(301) -> [{22,155836581},{1,161380181}];
get_lev_get_item(302) -> [{22,158148906},{1,163267075}];
get_lev_get_item(303) -> [{22,160483576},{1,165169676}];
get_lev_get_item(304) -> [{22,162840732},{1,167088063}];
get_lev_get_item(305) -> [{22,165220515},{1,169022314}];
get_lev_get_item(306) -> [{22,167623067},{1,170972508}];
get_lev_get_item(307) -> [{22,170048530},{1,172938723}];
get_lev_get_item(308) -> [{22,172497047},{1,174921038}];
get_lev_get_item(309) -> [{22,174968761},{1,176919531}];
get_lev_get_item(310) -> [{22,177463816},{1,178934282}];
get_lev_get_item(311) -> [{22,179982355},{1,180965370}];
get_lev_get_item(312) -> [{22,182551264},{1,183037079}];
get_lev_get_item(313) -> [{22,185171551},{1,185150222}];
get_lev_get_item(314) -> [{22,187844243},{1,187305627}];
get_lev_get_item(315) -> [{22,190570388},{1,189504140}];
get_lev_get_item(316) -> [{22,193351055},{1,191746623}];
get_lev_get_item(317) -> [{22,196187335},{1,194033955}];
get_lev_get_item(318) -> [{22,199080340},{1,196367033}];
get_lev_get_item(319) -> [{22,202031205},{1,198746772}];
get_lev_get_item(320) -> [{22,205041087},{1,201174105}];
get_lev_get_item(321) -> [{22,208111166},{1,203649984}];
get_lev_get_item(322) -> [{22,211242646},{1,206175380}];
get_lev_get_item(323) -> [{22,214436755},{1,208751283}];
get_lev_get_item(324) -> [{22,217694746},{1,211378704}];
get_lev_get_item(325) -> [{22,221017896},{1,214058673}];
get_lev_get_item(326) -> [{22,224407509},{1,216792241}];
get_lev_get_item(327) -> [{22,227864914},{1,219580480}];
get_lev_get_item(328) -> [{22,231391467},{1,222424483}];
get_lev_get_item(329) -> [{22,234988551},{1,225325366}];
get_lev_get_item(330) -> [{22,238657576},{1,228284266}];
get_lev_get_item(331) -> [{22,242399981},{1,231302344}];
get_lev_get_item(332) -> [{22,246217234},{1,234380783}];
get_lev_get_item(333) -> [{22,250110832},{1,237520790}];
get_lev_get_item(334) -> [{22,254082301},{1,240723597}];
get_lev_get_item(335) -> [{22,258133199},{1,243990460}];
get_lev_get_item(336) -> [{22,262265114},{1,247322660}];
get_lev_get_item(337) -> [{22,266479667},{1,250721504}];
get_lev_get_item(338) -> [{22,270778511},{1,254188324}];
get_lev_get_item(339) -> [{22,275163331},{1,257724480}];
get_lev_get_item(340) -> [{22,279635847},{1,261331359}];
get_lev_get_item(_)->[].

get_break_levs({5, 502}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({2, 502}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({3, 502}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({4, 502}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({5, 402}) ->   [0, 1, 2, 3, 4, 5];
get_break_levs({2, 402}) ->   [0, 1, 2, 3, 4, 5];
get_break_levs({3, 402}) ->   [0, 1, 2, 3, 4, 5];
get_break_levs({4, 402}) ->   [0, 1, 2, 3, 4, 5];
get_break_levs({5, 501}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({2, 501}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({3, 501}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({4, 501}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({5, 401}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({2, 401}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({3, 401}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({4, 401}) ->   [0, 1, 2, 3, 4, 5, 6];
get_break_levs({5, 301}) ->   [0, 1, 2, 3];
get_break_levs({2, 301}) ->   [0, 1, 2, 3];
get_break_levs({3, 301}) ->   [0, 1, 2, 3];
get_break_levs({4, 301}) ->   [0, 1, 2, 3];
get_break_levs({5, 201}) ->   [0, 1, 2];
get_break_levs({2, 201}) ->   [0, 1, 2];
get_break_levs({3, 201}) ->   [0, 1, 2];
get_break_levs({4, 201}) ->   [0, 1, 2];
get_break_levs({5, 101}) ->   [0, 1];
get_break_levs({2, 101}) ->   [0, 1];
get_break_levs({3, 101}) ->   [0, 1];
get_break_levs({4, 101}) ->   [0, 1];
get_break_levs(_)->[].

get_break_group_attr({4, 101, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 101, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 101, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 101, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 101, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 101, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 101, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 101, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 201, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 201, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 201, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 201, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 201, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 201, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 201, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 201, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 201, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 201, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 201, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 201, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 301, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 301, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 301, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 301, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 301, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 301, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 301, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 301, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 301, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 301, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 301, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 301, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 301, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 301, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 301, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 301, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 401, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 401, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 401, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 401, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 401, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 401, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 401, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 401, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 401, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 401, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 401, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 401, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 401, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 401, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 401, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 401, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 401, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 401, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 401, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 401, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 401, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 401, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 401, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 401, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 401, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 401, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 401, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 401, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 501, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 501, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 501, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 501, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 501, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 501, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 501, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 501, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 501, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 501, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 501, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 501, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 501, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 501, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 501, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 501, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 501, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 501, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 501, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 501, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 501, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 501, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 501, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 501, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 501, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 501, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 501, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 501, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 402, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 402, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 402, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 402, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 402, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 402, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 402, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 402, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 402, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 402, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 402, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 402, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 402, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 402, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 402, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 402, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 402, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 402, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 402, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 402, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 402, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 402, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 402, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 402, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 502, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 502, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 502, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 502, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 502, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 502, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({4, 502, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 502, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 502, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 502, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 502, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 502, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 502, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({3, 502, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 502, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 502, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 502, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 502, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 502, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 502, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({2, 502, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 502, 0}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 502, 1}) -> 
	#partner_lev_data{
		add_hp = 1160
		,add_atk = 1160
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 502, 2}) -> 
	#partner_lev_data{
		add_hp = 1345
		,add_atk = 1345
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 502, 3}) -> 
	#partner_lev_data{
		add_hp = 1560
		,add_atk = 1560
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 502, 4}) -> 
	#partner_lev_data{
		add_hp = 1809
		,add_atk = 1809
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 502, 5}) -> 
	#partner_lev_data{
		add_hp = 2098
		,add_atk = 2098
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr({5, 502, 6}) -> 
	#partner_lev_data{
		add_hp = 2433
		,add_atk = 2433
		,add_def = 1000
		,add_speed = 1000
	};
get_break_group_attr(_Info)-> ?ERR("get_break_group_attr_data_not_exist===>~w", [_Info]), undefined.

get_break_attr({4, 101, 0}) -> [];
get_break_attr({4, 101, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({3, 101, 0}) -> [];
get_break_attr({3, 101, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({2, 101, 0}) -> [];
get_break_attr({2, 101, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({5, 101, 0}) -> [];
get_break_attr({5, 101, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({4, 201, 0}) -> [];
get_break_attr({4, 201, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({4, 201, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({3, 201, 0}) -> [];
get_break_attr({3, 201, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({3, 201, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({2, 201, 0}) -> [];
get_break_attr({2, 201, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({2, 201, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({5, 201, 0}) -> [];
get_break_attr({5, 201, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({5, 201, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({4, 301, 0}) -> [];
get_break_attr({4, 301, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({4, 301, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({4, 301, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({3, 301, 0}) -> [];
get_break_attr({3, 301, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({3, 301, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({3, 301, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({2, 301, 0}) -> [];
get_break_attr({2, 301, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({2, 301, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({2, 301, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({5, 301, 0}) -> [];
get_break_attr({5, 301, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({5, 301, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({5, 301, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({4, 401, 0}) -> [];
get_break_attr({4, 401, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({4, 401, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({4, 401, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({4, 401, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({4, 401, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({4, 401, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({3, 401, 0}) -> [];
get_break_attr({3, 401, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({3, 401, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({3, 401, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({3, 401, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({3, 401, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({3, 401, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({2, 401, 0}) -> [];
get_break_attr({2, 401, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({2, 401, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({2, 401, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({2, 401, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({2, 401, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({2, 401, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({5, 401, 0}) -> [];
get_break_attr({5, 401, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({5, 401, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({5, 401, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({5, 401, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({5, 401, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({5, 401, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({4, 501, 0}) -> [];
get_break_attr({4, 501, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({4, 501, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({4, 501, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({4, 501, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({4, 501, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({4, 501, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({3, 501, 0}) -> [];
get_break_attr({3, 501, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({3, 501, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({3, 501, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({3, 501, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({3, 501, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({3, 501, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({2, 501, 0}) -> [];
get_break_attr({2, 501, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({2, 501, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({2, 501, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({2, 501, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({2, 501, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({2, 501, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({5, 501, 0}) -> [];
get_break_attr({5, 501, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({5, 501, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({5, 501, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({5, 501, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({5, 501, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({5, 501, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({4, 402, 0}) -> [];
get_break_attr({4, 402, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({4, 402, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({4, 402, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({4, 402, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({4, 402, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({3, 402, 0}) -> [];
get_break_attr({3, 402, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({3, 402, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({3, 402, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({3, 402, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({3, 402, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({2, 402, 0}) -> [];
get_break_attr({2, 402, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({2, 402, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({2, 402, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({2, 402, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({2, 402, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({5, 402, 0}) -> [];
get_break_attr({5, 402, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({5, 402, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({5, 402, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({5, 402, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({5, 402, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({4, 502, 0}) -> [];
get_break_attr({4, 502, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({4, 502, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({4, 502, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({4, 502, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({4, 502, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({4, 502, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({3, 502, 0}) -> [];
get_break_attr({3, 502, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({3, 502, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({3, 502, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({3, 502, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({3, 502, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({3, 502, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({2, 502, 0}) -> [];
get_break_attr({2, 502, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({2, 502, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({2, 502, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({2, 502, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({2, 502, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({2, 502, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr({5, 502, 0}) -> [];
get_break_attr({5, 502, 1}) -> [{hp_max,200},{atk,40},{def,16},{speed,10}];
get_break_attr({5, 502, 2}) -> [{hp_max,400},{atk,80},{def,32},{speed,20}];
get_break_attr({5, 502, 3}) -> [{hp_max,600},{atk,120},{def,48},{speed,30}];
get_break_attr({5, 502, 4}) -> [{hp_max,800},{atk,160},{def,64},{speed,40}];
get_break_attr({5, 502, 5}) -> [{hp_max,1000},{atk,200},{def,80},{speed,50}];
get_break_attr({5, 502, 6}) -> [{hp_max,1200},{atk,240},{def,96},{speed,60}];
get_break_attr(_Info)-> ?ERR("get_break_attr_data_not_exist===>~w", [_Info]), undefined.

get_break_max_lev({4, 101, 0}) -> 30;
get_break_max_lev({4, 101, 1}) -> 40;
get_break_max_lev({3, 101, 0}) -> 30;
get_break_max_lev({3, 101, 1}) -> 40;
get_break_max_lev({2, 101, 0}) -> 30;
get_break_max_lev({2, 101, 1}) -> 40;
get_break_max_lev({5, 101, 0}) -> 30;
get_break_max_lev({5, 101, 1}) -> 40;
get_break_max_lev({4, 201, 0}) -> 30;
get_break_max_lev({4, 201, 1}) -> 40;
get_break_max_lev({4, 201, 2}) -> 50;
get_break_max_lev({3, 201, 0}) -> 30;
get_break_max_lev({3, 201, 1}) -> 40;
get_break_max_lev({3, 201, 2}) -> 50;
get_break_max_lev({2, 201, 0}) -> 30;
get_break_max_lev({2, 201, 1}) -> 40;
get_break_max_lev({2, 201, 2}) -> 50;
get_break_max_lev({5, 201, 0}) -> 30;
get_break_max_lev({5, 201, 1}) -> 40;
get_break_max_lev({5, 201, 2}) -> 50;
get_break_max_lev({4, 301, 0}) -> 30;
get_break_max_lev({4, 301, 1}) -> 40;
get_break_max_lev({4, 301, 2}) -> 50;
get_break_max_lev({4, 301, 3}) -> 60;
get_break_max_lev({3, 301, 0}) -> 30;
get_break_max_lev({3, 301, 1}) -> 40;
get_break_max_lev({3, 301, 2}) -> 50;
get_break_max_lev({3, 301, 3}) -> 60;
get_break_max_lev({2, 301, 0}) -> 30;
get_break_max_lev({2, 301, 1}) -> 40;
get_break_max_lev({2, 301, 2}) -> 50;
get_break_max_lev({2, 301, 3}) -> 60;
get_break_max_lev({5, 301, 0}) -> 30;
get_break_max_lev({5, 301, 1}) -> 40;
get_break_max_lev({5, 301, 2}) -> 50;
get_break_max_lev({5, 301, 3}) -> 60;
get_break_max_lev({4, 401, 0}) -> 30;
get_break_max_lev({4, 401, 1}) -> 40;
get_break_max_lev({4, 401, 2}) -> 50;
get_break_max_lev({4, 401, 3}) -> 60;
get_break_max_lev({4, 401, 4}) -> 80;
get_break_max_lev({4, 401, 5}) -> 100;
get_break_max_lev({4, 401, 6}) -> 145;
get_break_max_lev({3, 401, 0}) -> 30;
get_break_max_lev({3, 401, 1}) -> 40;
get_break_max_lev({3, 401, 2}) -> 50;
get_break_max_lev({3, 401, 3}) -> 60;
get_break_max_lev({3, 401, 4}) -> 80;
get_break_max_lev({3, 401, 5}) -> 100;
get_break_max_lev({3, 401, 6}) -> 145;
get_break_max_lev({2, 401, 0}) -> 30;
get_break_max_lev({2, 401, 1}) -> 40;
get_break_max_lev({2, 401, 2}) -> 50;
get_break_max_lev({2, 401, 3}) -> 60;
get_break_max_lev({2, 401, 4}) -> 80;
get_break_max_lev({2, 401, 5}) -> 100;
get_break_max_lev({2, 401, 6}) -> 145;
get_break_max_lev({5, 401, 0}) -> 30;
get_break_max_lev({5, 401, 1}) -> 40;
get_break_max_lev({5, 401, 2}) -> 50;
get_break_max_lev({5, 401, 3}) -> 60;
get_break_max_lev({5, 401, 4}) -> 80;
get_break_max_lev({5, 401, 5}) -> 100;
get_break_max_lev({5, 401, 6}) -> 145;
get_break_max_lev({4, 501, 0}) -> 30;
get_break_max_lev({4, 501, 1}) -> 40;
get_break_max_lev({4, 501, 2}) -> 50;
get_break_max_lev({4, 501, 3}) -> 60;
get_break_max_lev({4, 501, 4}) -> 80;
get_break_max_lev({4, 501, 5}) -> 100;
get_break_max_lev({4, 501, 6}) -> 145;
get_break_max_lev({3, 501, 0}) -> 30;
get_break_max_lev({3, 501, 1}) -> 40;
get_break_max_lev({3, 501, 2}) -> 50;
get_break_max_lev({3, 501, 3}) -> 60;
get_break_max_lev({3, 501, 4}) -> 80;
get_break_max_lev({3, 501, 5}) -> 100;
get_break_max_lev({3, 501, 6}) -> 145;
get_break_max_lev({2, 501, 0}) -> 30;
get_break_max_lev({2, 501, 1}) -> 40;
get_break_max_lev({2, 501, 2}) -> 50;
get_break_max_lev({2, 501, 3}) -> 60;
get_break_max_lev({2, 501, 4}) -> 80;
get_break_max_lev({2, 501, 5}) -> 100;
get_break_max_lev({2, 501, 6}) -> 145;
get_break_max_lev({5, 501, 0}) -> 30;
get_break_max_lev({5, 501, 1}) -> 40;
get_break_max_lev({5, 501, 2}) -> 50;
get_break_max_lev({5, 501, 3}) -> 60;
get_break_max_lev({5, 501, 4}) -> 80;
get_break_max_lev({5, 501, 5}) -> 100;
get_break_max_lev({5, 501, 6}) -> 145;
get_break_max_lev({4, 402, 0}) -> 30;
get_break_max_lev({4, 402, 1}) -> 40;
get_break_max_lev({4, 402, 2}) -> 50;
get_break_max_lev({4, 402, 3}) -> 60;
get_break_max_lev({4, 402, 4}) -> 80;
get_break_max_lev({4, 402, 5}) -> 100;
get_break_max_lev({3, 402, 0}) -> 30;
get_break_max_lev({3, 402, 1}) -> 40;
get_break_max_lev({3, 402, 2}) -> 50;
get_break_max_lev({3, 402, 3}) -> 60;
get_break_max_lev({3, 402, 4}) -> 80;
get_break_max_lev({3, 402, 5}) -> 100;
get_break_max_lev({2, 402, 0}) -> 30;
get_break_max_lev({2, 402, 1}) -> 40;
get_break_max_lev({2, 402, 2}) -> 50;
get_break_max_lev({2, 402, 3}) -> 60;
get_break_max_lev({2, 402, 4}) -> 80;
get_break_max_lev({2, 402, 5}) -> 100;
get_break_max_lev({5, 402, 0}) -> 30;
get_break_max_lev({5, 402, 1}) -> 40;
get_break_max_lev({5, 402, 2}) -> 50;
get_break_max_lev({5, 402, 3}) -> 60;
get_break_max_lev({5, 402, 4}) -> 80;
get_break_max_lev({5, 402, 5}) -> 100;
get_break_max_lev({4, 502, 0}) -> 30;
get_break_max_lev({4, 502, 1}) -> 40;
get_break_max_lev({4, 502, 2}) -> 50;
get_break_max_lev({4, 502, 3}) -> 60;
get_break_max_lev({4, 502, 4}) -> 80;
get_break_max_lev({4, 502, 5}) -> 100;
get_break_max_lev({4, 502, 6}) -> 145;
get_break_max_lev({3, 502, 0}) -> 30;
get_break_max_lev({3, 502, 1}) -> 40;
get_break_max_lev({3, 502, 2}) -> 50;
get_break_max_lev({3, 502, 3}) -> 60;
get_break_max_lev({3, 502, 4}) -> 80;
get_break_max_lev({3, 502, 5}) -> 100;
get_break_max_lev({3, 502, 6}) -> 145;
get_break_max_lev({2, 502, 0}) -> 30;
get_break_max_lev({2, 502, 1}) -> 40;
get_break_max_lev({2, 502, 2}) -> 50;
get_break_max_lev({2, 502, 3}) -> 60;
get_break_max_lev({2, 502, 4}) -> 80;
get_break_max_lev({2, 502, 5}) -> 100;
get_break_max_lev({2, 502, 6}) -> 145;
get_break_max_lev({5, 502, 0}) -> 30;
get_break_max_lev({5, 502, 1}) -> 40;
get_break_max_lev({5, 502, 2}) -> 50;
get_break_max_lev({5, 502, 3}) -> 60;
get_break_max_lev({5, 502, 4}) -> 80;
get_break_max_lev({5, 502, 5}) -> 100;
get_break_max_lev({5, 502, 6}) -> 145;
get_break_max_lev(_Info)-> ?ERR("get_break_max_lev_data_not_exist===>~w", [_Info]), undefined.

get_break_expend({4, 101, 0}) -> [{1,10000},{10001,50}];
get_break_expend({4, 101, 1}) -> [{1,20000},{10001,100}];
get_break_expend({3, 101, 0}) -> [{1,10000},{10001,50}];
get_break_expend({3, 101, 1}) -> [{1,20000},{10001,100}];
get_break_expend({2, 101, 0}) -> [{1,10000},{10001,50}];
get_break_expend({2, 101, 1}) -> [{1,20000},{10001,100}];
get_break_expend({5, 101, 0}) -> [{1,10000},{10001,50}];
get_break_expend({5, 101, 1}) -> [{1,20000},{10001,100}];
get_break_expend({4, 201, 0}) -> [{1,10000},{10001,50}];
get_break_expend({4, 201, 1}) -> [{1,20000},{10001,100}];
get_break_expend({4, 201, 2}) -> [{1,40000},{10001,200}];
get_break_expend({3, 201, 0}) -> [{1,10000},{10001,50}];
get_break_expend({3, 201, 1}) -> [{1,20000},{10001,100}];
get_break_expend({3, 201, 2}) -> [{1,40000},{10001,200}];
get_break_expend({2, 201, 0}) -> [{1,10000},{10001,50}];
get_break_expend({2, 201, 1}) -> [{1,20000},{10001,100}];
get_break_expend({2, 201, 2}) -> [{1,40000},{10001,200}];
get_break_expend({5, 201, 0}) -> [{1,10000},{10001,50}];
get_break_expend({5, 201, 1}) -> [{1,20000},{10001,100}];
get_break_expend({5, 201, 2}) -> [];
get_break_expend({4, 301, 0}) -> [{1,10000},{10001,50}];
get_break_expend({4, 301, 1}) -> [{1,20000},{10001,100}];
get_break_expend({4, 301, 2}) -> [{1,40000},{10001,200}];
get_break_expend({4, 301, 3}) -> [{1,100000},{10001,500}];
get_break_expend({3, 301, 0}) -> [{1,10000},{10001,50}];
get_break_expend({3, 301, 1}) -> [{1,20000},{10001,100}];
get_break_expend({3, 301, 2}) -> [{1,40000},{10001,200}];
get_break_expend({3, 301, 3}) -> [{1,100000},{10001,500}];
get_break_expend({2, 301, 0}) -> [{1,10000},{10001,50}];
get_break_expend({2, 301, 1}) -> [{1,20000},{10001,100}];
get_break_expend({2, 301, 2}) -> [{1,40000},{10001,200}];
get_break_expend({2, 301, 3}) -> [{1,100000},{10001,500}];
get_break_expend({5, 301, 0}) -> [{1,10000},{10001,50}];
get_break_expend({5, 301, 1}) -> [{1,20000},{10001,100}];
get_break_expend({5, 301, 2}) -> [{1,40000},{10001,200}];
get_break_expend({5, 301, 3}) -> [];
get_break_expend({4, 401, 0}) -> [{1,10000},{10001,50}];
get_break_expend({4, 401, 1}) -> [{1,20000},{10001,100}];
get_break_expend({4, 401, 2}) -> [{1,40000},{10001,200}];
get_break_expend({4, 401, 3}) -> [{1,100000},{10001,500}];
get_break_expend({4, 401, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({4, 401, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({4, 401, 6}) -> [{1,0},{10001,0}];
get_break_expend({3, 401, 0}) -> [{1,10000},{10001,50}];
get_break_expend({3, 401, 1}) -> [{1,20000},{10001,100}];
get_break_expend({3, 401, 2}) -> [{1,40000},{10001,200}];
get_break_expend({3, 401, 3}) -> [{1,100000},{10001,500}];
get_break_expend({3, 401, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({3, 401, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({3, 401, 6}) -> [{1,0},{10001,0}];
get_break_expend({2, 401, 0}) -> [{1,10000},{10001,50}];
get_break_expend({2, 401, 1}) -> [{1,20000},{10001,100}];
get_break_expend({2, 401, 2}) -> [{1,40000},{10001,200}];
get_break_expend({2, 401, 3}) -> [{1,100000},{10001,500}];
get_break_expend({2, 401, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({2, 401, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({2, 401, 6}) -> [{1,0},{10001,0}];
get_break_expend({5, 401, 0}) -> [{1,10000},{10001,50}];
get_break_expend({5, 401, 1}) -> [{1,20000},{10001,100}];
get_break_expend({5, 401, 2}) -> [{1,40000},{10001,200}];
get_break_expend({5, 401, 3}) -> [{1,100000},{10001,500}];
get_break_expend({5, 401, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({5, 401, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({5, 401, 6}) -> [];
get_break_expend({4, 501, 0}) -> [{1,10000},{10001,50}];
get_break_expend({4, 501, 1}) -> [{1,20000},{10001,100}];
get_break_expend({4, 501, 2}) -> [{1,40000},{10001,200}];
get_break_expend({4, 501, 3}) -> [{1,100000},{10001,500}];
get_break_expend({4, 501, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({4, 501, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({4, 501, 6}) -> [{1,0},{10001,0}];
get_break_expend({3, 501, 0}) -> [{1,10000},{10001,50}];
get_break_expend({3, 501, 1}) -> [{1,20000},{10001,100}];
get_break_expend({3, 501, 2}) -> [{1,40000},{10001,200}];
get_break_expend({3, 501, 3}) -> [{1,100000},{10001,500}];
get_break_expend({3, 501, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({3, 501, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({3, 501, 6}) -> [{1,0},{10001,0}];
get_break_expend({2, 501, 0}) -> [{1,10000},{10001,50}];
get_break_expend({2, 501, 1}) -> [{1,20000},{10001,100}];
get_break_expend({2, 501, 2}) -> [{1,40000},{10001,200}];
get_break_expend({2, 501, 3}) -> [{1,100000},{10001,500}];
get_break_expend({2, 501, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({2, 501, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({2, 501, 6}) -> [{1,0},{10001,0}];
get_break_expend({5, 501, 0}) -> [{1,10000},{10001,50}];
get_break_expend({5, 501, 1}) -> [{1,20000},{10001,100}];
get_break_expend({5, 501, 2}) -> [{1,40000},{10001,200}];
get_break_expend({5, 501, 3}) -> [{1,100000},{10001,500}];
get_break_expend({5, 501, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({5, 501, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({5, 501, 6}) -> [];
get_break_expend({4, 402, 0}) -> [{1,10000},{10001,50}];
get_break_expend({4, 402, 1}) -> [{1,20000},{10001,100}];
get_break_expend({4, 402, 2}) -> [{1,40000},{10001,200}];
get_break_expend({4, 402, 3}) -> [{1,100000},{10001,500}];
get_break_expend({4, 402, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({4, 402, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({3, 402, 0}) -> [{1,10000},{10001,50}];
get_break_expend({3, 402, 1}) -> [{1,20000},{10001,100}];
get_break_expend({3, 402, 2}) -> [{1,40000},{10001,200}];
get_break_expend({3, 402, 3}) -> [{1,100000},{10001,500}];
get_break_expend({3, 402, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({3, 402, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({2, 402, 0}) -> [{1,10000},{10001,50}];
get_break_expend({2, 402, 1}) -> [{1,20000},{10001,100}];
get_break_expend({2, 402, 2}) -> [{1,40000},{10001,200}];
get_break_expend({2, 402, 3}) -> [{1,100000},{10001,500}];
get_break_expend({2, 402, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({2, 402, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({5, 402, 0}) -> [{1,10000},{10001,50}];
get_break_expend({5, 402, 1}) -> [{1,20000},{10001,100}];
get_break_expend({5, 402, 2}) -> [{1,40000},{10001,200}];
get_break_expend({5, 402, 3}) -> [{1,100000},{10001,500}];
get_break_expend({5, 402, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({5, 402, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({4, 502, 0}) -> [{1,10000},{10001,50}];
get_break_expend({4, 502, 1}) -> [{1,20000},{10001,100}];
get_break_expend({4, 502, 2}) -> [{1,40000},{10001,200}];
get_break_expend({4, 502, 3}) -> [{1,100000},{10001,500}];
get_break_expend({4, 502, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({4, 502, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({4, 502, 6}) -> [{1,0},{10001,0}];
get_break_expend({3, 502, 0}) -> [{1,10000},{10001,50}];
get_break_expend({3, 502, 1}) -> [{1,20000},{10001,100}];
get_break_expend({3, 502, 2}) -> [{1,40000},{10001,200}];
get_break_expend({3, 502, 3}) -> [{1,100000},{10001,500}];
get_break_expend({3, 502, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({3, 502, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({3, 502, 6}) -> [{1,0},{10001,0}];
get_break_expend({2, 502, 0}) -> [{1,10000},{10001,50}];
get_break_expend({2, 502, 1}) -> [{1,20000},{10001,100}];
get_break_expend({2, 502, 2}) -> [{1,40000},{10001,200}];
get_break_expend({2, 502, 3}) -> [{1,100000},{10001,500}];
get_break_expend({2, 502, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({2, 502, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({2, 502, 6}) -> [{1,0},{10001,0}];
get_break_expend({5, 502, 0}) -> [{1,10000},{10001,50}];
get_break_expend({5, 502, 1}) -> [{1,20000},{10001,100}];
get_break_expend({5, 502, 2}) -> [{1,40000},{10001,200}];
get_break_expend({5, 502, 3}) -> [{1,100000},{10001,500}];
get_break_expend({5, 502, 4}) -> [{1,200000},{10001,1000}];
get_break_expend({5, 502, 5}) -> [{1,500000},{10001,2000}];
get_break_expend({5, 502, 6}) -> [];
get_break_expend(_Info)-> ?ERR("get_break_expend_data_not_exist===>~w", [_Info]), undefined.

get_skill_num({4, 101, 0}) -> 2;
get_skill_num({4, 101, 1}) -> 2;
get_skill_num({3, 101, 0}) -> 2;
get_skill_num({3, 101, 1}) -> 2;
get_skill_num({2, 101, 0}) -> 2;
get_skill_num({2, 101, 1}) -> 2;
get_skill_num({5, 101, 0}) -> 2;
get_skill_num({5, 101, 1}) -> 2;
get_skill_num({4, 201, 0}) -> 2;
get_skill_num({4, 201, 1}) -> 3;
get_skill_num({4, 201, 2}) -> 3;
get_skill_num({3, 201, 0}) -> 2;
get_skill_num({3, 201, 1}) -> 3;
get_skill_num({3, 201, 2}) -> 3;
get_skill_num({2, 201, 0}) -> 2;
get_skill_num({2, 201, 1}) -> 3;
get_skill_num({2, 201, 2}) -> 3;
get_skill_num({5, 201, 0}) -> 2;
get_skill_num({5, 201, 1}) -> 3;
get_skill_num({5, 201, 2}) -> 3;
get_skill_num({4, 301, 0}) -> 2;
get_skill_num({4, 301, 1}) -> 3;
get_skill_num({4, 301, 2}) -> 3;
get_skill_num({4, 301, 3}) -> 4;
get_skill_num({3, 301, 0}) -> 2;
get_skill_num({3, 301, 1}) -> 3;
get_skill_num({3, 301, 2}) -> 3;
get_skill_num({3, 301, 3}) -> 4;
get_skill_num({2, 301, 0}) -> 2;
get_skill_num({2, 301, 1}) -> 3;
get_skill_num({2, 301, 2}) -> 3;
get_skill_num({2, 301, 3}) -> 4;
get_skill_num({5, 301, 0}) -> 2;
get_skill_num({5, 301, 1}) -> 3;
get_skill_num({5, 301, 2}) -> 3;
get_skill_num({5, 301, 3}) -> 4;
get_skill_num({4, 401, 0}) -> 2;
get_skill_num({4, 401, 1}) -> 3;
get_skill_num({4, 401, 2}) -> 3;
get_skill_num({4, 401, 3}) -> 4;
get_skill_num({4, 401, 4}) -> 4;
get_skill_num({4, 401, 5}) -> 5;
get_skill_num({4, 401, 6}) -> 5;
get_skill_num({3, 401, 0}) -> 2;
get_skill_num({3, 401, 1}) -> 3;
get_skill_num({3, 401, 2}) -> 3;
get_skill_num({3, 401, 3}) -> 4;
get_skill_num({3, 401, 4}) -> 4;
get_skill_num({3, 401, 5}) -> 5;
get_skill_num({3, 401, 6}) -> 5;
get_skill_num({2, 401, 0}) -> 2;
get_skill_num({2, 401, 1}) -> 3;
get_skill_num({2, 401, 2}) -> 3;
get_skill_num({2, 401, 3}) -> 4;
get_skill_num({2, 401, 4}) -> 4;
get_skill_num({2, 401, 5}) -> 5;
get_skill_num({2, 401, 6}) -> 5;
get_skill_num({5, 401, 0}) -> 2;
get_skill_num({5, 401, 1}) -> 3;
get_skill_num({5, 401, 2}) -> 3;
get_skill_num({5, 401, 3}) -> 4;
get_skill_num({5, 401, 4}) -> 4;
get_skill_num({5, 401, 5}) -> 5;
get_skill_num({5, 401, 6}) -> 5;
get_skill_num({4, 501, 0}) -> 2;
get_skill_num({4, 501, 1}) -> 3;
get_skill_num({4, 501, 2}) -> 3;
get_skill_num({4, 501, 3}) -> 4;
get_skill_num({4, 501, 4}) -> 4;
get_skill_num({4, 501, 5}) -> 5;
get_skill_num({4, 501, 6}) -> 5;
get_skill_num({3, 501, 0}) -> 2;
get_skill_num({3, 501, 1}) -> 3;
get_skill_num({3, 501, 2}) -> 3;
get_skill_num({3, 501, 3}) -> 4;
get_skill_num({3, 501, 4}) -> 4;
get_skill_num({3, 501, 5}) -> 5;
get_skill_num({3, 501, 6}) -> 5;
get_skill_num({2, 501, 0}) -> 2;
get_skill_num({2, 501, 1}) -> 3;
get_skill_num({2, 501, 2}) -> 3;
get_skill_num({2, 501, 3}) -> 4;
get_skill_num({2, 501, 4}) -> 4;
get_skill_num({2, 501, 5}) -> 5;
get_skill_num({2, 501, 6}) -> 5;
get_skill_num({5, 501, 0}) -> 2;
get_skill_num({5, 501, 1}) -> 3;
get_skill_num({5, 501, 2}) -> 3;
get_skill_num({5, 501, 3}) -> 4;
get_skill_num({5, 501, 4}) -> 4;
get_skill_num({5, 501, 5}) -> 5;
get_skill_num({5, 501, 6}) -> 5;
get_skill_num({4, 402, 0}) -> 2;
get_skill_num({4, 402, 1}) -> 3;
get_skill_num({4, 402, 2}) -> 3;
get_skill_num({4, 402, 3}) -> 4;
get_skill_num({4, 402, 4}) -> 4;
get_skill_num({4, 402, 5}) -> 4;
get_skill_num({3, 402, 0}) -> 2;
get_skill_num({3, 402, 1}) -> 3;
get_skill_num({3, 402, 2}) -> 3;
get_skill_num({3, 402, 3}) -> 4;
get_skill_num({3, 402, 4}) -> 4;
get_skill_num({3, 402, 5}) -> 4;
get_skill_num({2, 402, 0}) -> 2;
get_skill_num({2, 402, 1}) -> 3;
get_skill_num({2, 402, 2}) -> 3;
get_skill_num({2, 402, 3}) -> 4;
get_skill_num({2, 402, 4}) -> 4;
get_skill_num({2, 402, 5}) -> 4;
get_skill_num({5, 402, 0}) -> 2;
get_skill_num({5, 402, 1}) -> 3;
get_skill_num({5, 402, 2}) -> 3;
get_skill_num({5, 402, 3}) -> 4;
get_skill_num({5, 402, 4}) -> 4;
get_skill_num({5, 402, 5}) -> 4;
get_skill_num({4, 502, 0}) -> 2;
get_skill_num({4, 502, 1}) -> 3;
get_skill_num({4, 502, 2}) -> 3;
get_skill_num({4, 502, 3}) -> 4;
get_skill_num({4, 502, 4}) -> 4;
get_skill_num({4, 502, 5}) -> 4;
get_skill_num({4, 502, 6}) -> 4;
get_skill_num({3, 502, 0}) -> 2;
get_skill_num({3, 502, 1}) -> 3;
get_skill_num({3, 502, 2}) -> 3;
get_skill_num({3, 502, 3}) -> 4;
get_skill_num({3, 502, 4}) -> 4;
get_skill_num({3, 502, 5}) -> 4;
get_skill_num({3, 502, 6}) -> 4;
get_skill_num({2, 502, 0}) -> 2;
get_skill_num({2, 502, 1}) -> 3;
get_skill_num({2, 502, 2}) -> 3;
get_skill_num({2, 502, 3}) -> 4;
get_skill_num({2, 502, 4}) -> 4;
get_skill_num({2, 502, 5}) -> 4;
get_skill_num({2, 502, 6}) -> 4;
get_skill_num({5, 502, 0}) -> 2;
get_skill_num({5, 502, 1}) -> 3;
get_skill_num({5, 502, 2}) -> 3;
get_skill_num({5, 502, 3}) -> 4;
get_skill_num({5, 502, 4}) -> 4;
get_skill_num({5, 502, 5}) -> 4;
get_skill_num({5, 502, 6}) -> 4;
get_skill_num(_)->1.

get_break_get_item({4, 101, 0}) -> [];
get_break_get_item({4, 101, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({3, 101, 0}) -> [{1,0},{10001,0}];
get_break_get_item({3, 101, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({2, 101, 0}) -> [{1,0},{10001,0}];
get_break_get_item({2, 101, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({5, 101, 0}) -> [{1,0},{10001,0}];
get_break_get_item({5, 101, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({4, 201, 0}) -> [];
get_break_get_item({4, 201, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({4, 201, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({3, 201, 0}) -> [{1,0},{10001,0}];
get_break_get_item({3, 201, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({3, 201, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({2, 201, 0}) -> [{1,0},{10001,0}];
get_break_get_item({2, 201, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({2, 201, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({5, 201, 0}) -> [{1,0},{10001,0}];
get_break_get_item({5, 201, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({5, 201, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({4, 301, 0}) -> [];
get_break_get_item({4, 301, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({4, 301, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({4, 301, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({3, 301, 0}) -> [{1,0},{10001,0}];
get_break_get_item({3, 301, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({3, 301, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({3, 301, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({2, 301, 0}) -> [{1,0},{10001,0}];
get_break_get_item({2, 301, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({2, 301, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({2, 301, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({5, 301, 0}) -> [{1,0},{10001,0}];
get_break_get_item({5, 301, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({5, 301, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({5, 301, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({4, 401, 0}) -> [];
get_break_get_item({4, 401, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({4, 401, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({4, 401, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({4, 401, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({4, 401, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({4, 401, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({3, 401, 0}) -> [{1,0},{10001,0}];
get_break_get_item({3, 401, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({3, 401, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({3, 401, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({3, 401, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({3, 401, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({3, 401, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({2, 401, 0}) -> [{1,0},{10001,0}];
get_break_get_item({2, 401, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({2, 401, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({2, 401, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({2, 401, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({2, 401, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({2, 401, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({5, 401, 0}) -> [{1,0},{10001,0}];
get_break_get_item({5, 401, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({5, 401, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({5, 401, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({5, 401, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({5, 401, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({5, 401, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({4, 501, 0}) -> [];
get_break_get_item({4, 501, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({4, 501, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({4, 501, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({4, 501, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({4, 501, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({4, 501, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({3, 501, 0}) -> [{1,0},{10001,0}];
get_break_get_item({3, 501, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({3, 501, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({3, 501, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({3, 501, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({3, 501, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({3, 501, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({2, 501, 0}) -> [{1,0},{10001,0}];
get_break_get_item({2, 501, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({2, 501, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({2, 501, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({2, 501, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({2, 501, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({2, 501, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({5, 501, 0}) -> [{1,0},{10001,0}];
get_break_get_item({5, 501, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({5, 501, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({5, 501, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({5, 501, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({5, 501, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({5, 501, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({4, 402, 0}) -> [];
get_break_get_item({4, 402, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({4, 402, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({4, 402, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({4, 402, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({4, 402, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({3, 402, 0}) -> [{1,0},{10001,0}];
get_break_get_item({3, 402, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({3, 402, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({3, 402, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({3, 402, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({3, 402, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({2, 402, 0}) -> [{1,0},{10001,0}];
get_break_get_item({2, 402, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({2, 402, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({2, 402, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({2, 402, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({2, 402, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({5, 402, 0}) -> [{1,0},{10001,0}];
get_break_get_item({5, 402, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({5, 402, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({5, 402, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({5, 402, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({5, 402, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({4, 502, 0}) -> [];
get_break_get_item({4, 502, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({4, 502, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({4, 502, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({4, 502, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({4, 502, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({4, 502, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({3, 502, 0}) -> [{1,0},{10001,0}];
get_break_get_item({3, 502, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({3, 502, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({3, 502, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({3, 502, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({3, 502, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({3, 502, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({2, 502, 0}) -> [{1,0},{10001,0}];
get_break_get_item({2, 502, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({2, 502, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({2, 502, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({2, 502, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({2, 502, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({2, 502, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item({5, 502, 0}) -> [{1,0},{10001,0}];
get_break_get_item({5, 502, 1}) -> [{1,10000},{10001,50}];
get_break_get_item({5, 502, 2}) -> [{1,30000},{10001,150}];
get_break_get_item({5, 502, 3}) -> [{1,70000},{10001,350}];
get_break_get_item({5, 502, 4}) -> [{1,170000},{10001,850}];
get_break_get_item({5, 502, 5}) -> [{1,370000},{10001,1850}];
get_break_get_item({5, 502, 6}) -> [{1,870000},{10001,3850}];
get_break_get_item(_)->[].

get_break_limit({4, 101, 0}) -> [];
get_break_limit({4, 101, 1}) -> [];
get_break_limit({3, 101, 0}) -> [];
get_break_limit({3, 101, 1}) -> [];
get_break_limit({2, 101, 0}) -> [];
get_break_limit({2, 101, 1}) -> [];
get_break_limit({5, 101, 0}) -> [];
get_break_limit({5, 101, 1}) -> [];
get_break_limit({4, 201, 0}) -> [];
get_break_limit({4, 201, 1}) -> [];
get_break_limit({4, 201, 2}) -> [];
get_break_limit({3, 201, 0}) -> [];
get_break_limit({3, 201, 1}) -> [];
get_break_limit({3, 201, 2}) -> [];
get_break_limit({2, 201, 0}) -> [];
get_break_limit({2, 201, 1}) -> [];
get_break_limit({2, 201, 2}) -> [];
get_break_limit({5, 201, 0}) -> [];
get_break_limit({5, 201, 1}) -> [];
get_break_limit({5, 201, 2}) -> [];
get_break_limit({4, 301, 0}) -> [];
get_break_limit({4, 301, 1}) -> [];
get_break_limit({4, 301, 2}) -> [];
get_break_limit({4, 301, 3}) -> [];
get_break_limit({3, 301, 0}) -> [];
get_break_limit({3, 301, 1}) -> [];
get_break_limit({3, 301, 2}) -> [];
get_break_limit({3, 301, 3}) -> [];
get_break_limit({2, 301, 0}) -> [];
get_break_limit({2, 301, 1}) -> [];
get_break_limit({2, 301, 2}) -> [];
get_break_limit({2, 301, 3}) -> [];
get_break_limit({5, 301, 0}) -> [];
get_break_limit({5, 301, 1}) -> [];
get_break_limit({5, 301, 2}) -> [];
get_break_limit({5, 301, 3}) -> [];
get_break_limit({4, 401, 0}) -> [];
get_break_limit({4, 401, 1}) -> [];
get_break_limit({4, 401, 2}) -> [];
get_break_limit({4, 401, 3}) -> [];
get_break_limit({4, 401, 4}) -> [];
get_break_limit({4, 401, 5}) -> [{star,5}];
get_break_limit({4, 401, 6}) -> [{star,6}];
get_break_limit({3, 401, 0}) -> [];
get_break_limit({3, 401, 1}) -> [];
get_break_limit({3, 401, 2}) -> [];
get_break_limit({3, 401, 3}) -> [];
get_break_limit({3, 401, 4}) -> [];
get_break_limit({3, 401, 5}) -> [{star,5}];
get_break_limit({3, 401, 6}) -> [{star,6}];
get_break_limit({2, 401, 0}) -> [];
get_break_limit({2, 401, 1}) -> [];
get_break_limit({2, 401, 2}) -> [];
get_break_limit({2, 401, 3}) -> [];
get_break_limit({2, 401, 4}) -> [];
get_break_limit({2, 401, 5}) -> [{star,5}];
get_break_limit({2, 401, 6}) -> [{star,6}];
get_break_limit({5, 401, 0}) -> [];
get_break_limit({5, 401, 1}) -> [];
get_break_limit({5, 401, 2}) -> [];
get_break_limit({5, 401, 3}) -> [];
get_break_limit({5, 401, 4}) -> [];
get_break_limit({5, 401, 5}) -> [{star,5}];
get_break_limit({5, 401, 6}) -> [{star,6}];
get_break_limit({4, 501, 0}) -> [];
get_break_limit({4, 501, 1}) -> [];
get_break_limit({4, 501, 2}) -> [];
get_break_limit({4, 501, 3}) -> [];
get_break_limit({4, 501, 4}) -> [];
get_break_limit({4, 501, 5}) -> [];
get_break_limit({4, 501, 6}) -> [{star,6}];
get_break_limit({3, 501, 0}) -> [];
get_break_limit({3, 501, 1}) -> [];
get_break_limit({3, 501, 2}) -> [];
get_break_limit({3, 501, 3}) -> [];
get_break_limit({3, 501, 4}) -> [];
get_break_limit({3, 501, 5}) -> [];
get_break_limit({3, 501, 6}) -> [{star,6}];
get_break_limit({2, 501, 0}) -> [];
get_break_limit({2, 501, 1}) -> [];
get_break_limit({2, 501, 2}) -> [];
get_break_limit({2, 501, 3}) -> [];
get_break_limit({2, 501, 4}) -> [];
get_break_limit({2, 501, 5}) -> [];
get_break_limit({2, 501, 6}) -> [{star,6}];
get_break_limit({5, 501, 0}) -> [];
get_break_limit({5, 501, 1}) -> [];
get_break_limit({5, 501, 2}) -> [];
get_break_limit({5, 501, 3}) -> [];
get_break_limit({5, 501, 4}) -> [];
get_break_limit({5, 501, 5}) -> [];
get_break_limit({5, 501, 6}) -> [{star,6}];
get_break_limit({4, 402, 0}) -> [];
get_break_limit({4, 402, 1}) -> [];
get_break_limit({4, 402, 2}) -> [];
get_break_limit({4, 402, 3}) -> [];
get_break_limit({4, 402, 4}) -> [];
get_break_limit({4, 402, 5}) -> [{star,5}];
get_break_limit({3, 402, 0}) -> [];
get_break_limit({3, 402, 1}) -> [];
get_break_limit({3, 402, 2}) -> [];
get_break_limit({3, 402, 3}) -> [];
get_break_limit({3, 402, 4}) -> [];
get_break_limit({3, 402, 5}) -> [{star,5}];
get_break_limit({2, 402, 0}) -> [];
get_break_limit({2, 402, 1}) -> [];
get_break_limit({2, 402, 2}) -> [];
get_break_limit({2, 402, 3}) -> [];
get_break_limit({2, 402, 4}) -> [];
get_break_limit({2, 402, 5}) -> [{star,5}];
get_break_limit({5, 402, 0}) -> [];
get_break_limit({5, 402, 1}) -> [];
get_break_limit({5, 402, 2}) -> [];
get_break_limit({5, 402, 3}) -> [];
get_break_limit({5, 402, 4}) -> [];
get_break_limit({5, 402, 5}) -> [{star,5}];
get_break_limit({4, 502, 0}) -> [];
get_break_limit({4, 502, 1}) -> [];
get_break_limit({4, 502, 2}) -> [];
get_break_limit({4, 502, 3}) -> [];
get_break_limit({4, 502, 4}) -> [];
get_break_limit({4, 502, 5}) -> [];
get_break_limit({4, 502, 6}) -> [{star,6}];
get_break_limit({3, 502, 0}) -> [];
get_break_limit({3, 502, 1}) -> [];
get_break_limit({3, 502, 2}) -> [];
get_break_limit({3, 502, 3}) -> [];
get_break_limit({3, 502, 4}) -> [];
get_break_limit({3, 502, 5}) -> [];
get_break_limit({3, 502, 6}) -> [{star,6}];
get_break_limit({2, 502, 0}) -> [];
get_break_limit({2, 502, 1}) -> [];
get_break_limit({2, 502, 2}) -> [];
get_break_limit({2, 502, 3}) -> [];
get_break_limit({2, 502, 4}) -> [];
get_break_limit({2, 502, 5}) -> [];
get_break_limit({2, 502, 6}) -> [{star,6}];
get_break_limit({5, 502, 0}) -> [];
get_break_limit({5, 502, 1}) -> [];
get_break_limit({5, 502, 2}) -> [];
get_break_limit({5, 502, 3}) -> [];
get_break_limit({5, 502, 4}) -> [];
get_break_limit({5, 502, 5}) -> [];
get_break_limit({5, 502, 6}) -> [{star,6}];
get_break_limit(_)->[].

get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 145 -> 6 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 100 -> 5 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 80 -> 4 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 60 -> 3 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 50 -> 2 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 40 -> 1 + 1;
get_break_by_lev(ResonateLev) when ResonateLev >= 30 -> 0 + 1;
get_break_by_lev(_)->0.

get_stars_by_bid(50510) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50509) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50508) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50507) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50506) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(50505) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50504) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50503) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50502) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(50501) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(50404) ->   [4, 5];
get_stars_by_bid(50403) ->   [4, 5];
get_stars_by_bid(50402) ->   [4, 5];
get_stars_by_bid(50401) ->   [4, 5];
get_stars_by_bid(50301) ->   [3];
get_stars_by_bid(40510) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40509) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40508) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40507) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40506) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40505) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(40504) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40503) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40502) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(40501) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(40404) ->   [4, 5];
get_stars_by_bid(40403) ->   [4, 5];
get_stars_by_bid(40402) ->   [4, 5];
get_stars_by_bid(40401) ->   [4, 5];
get_stars_by_bid(40301) ->   [3];
get_stars_by_bid(30512) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30511) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30510) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30509) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30508) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30507) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30506) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30505) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(30504) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30503) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(30502) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30501) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(30405) ->   [4, 5];
get_stars_by_bid(30404) ->   [4, 5];
get_stars_by_bid(30403) ->   [4, 5];
get_stars_by_bid(30402) ->   [4, 5, 6, 7, 8, 9];
get_stars_by_bid(30401) ->   [4, 5];
get_stars_by_bid(30305) ->   [3];
get_stars_by_bid(30304) ->   [3];
get_stars_by_bid(30303) ->   [3];
get_stars_by_bid(30302) ->   [3];
get_stars_by_bid(30301) ->   [3];
get_stars_by_bid(30202) ->   [2];
get_stars_by_bid(30201) ->   [2];
get_stars_by_bid(30101) ->   [1];
get_stars_by_bid(20512) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20511) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20510) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20509) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20508) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20507) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20506) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(20505) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20504) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20503) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(20502) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20501) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(20405) ->   [4, 5];
get_stars_by_bid(20404) ->   [4, 5];
get_stars_by_bid(20403) ->   [4, 5];
get_stars_by_bid(20402) ->   [4, 5];
get_stars_by_bid(20401) ->   [4, 5];
get_stars_by_bid(20305) ->   [3];
get_stars_by_bid(20304) ->   [3];
get_stars_by_bid(20303) ->   [3];
get_stars_by_bid(20302) ->   [3];
get_stars_by_bid(20301) ->   [3];
get_stars_by_bid(20202) ->   [2];
get_stars_by_bid(20201) ->   [2];
get_stars_by_bid(20101) ->   [1];
get_stars_by_bid(10512) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10511) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10510) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10509) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(10508) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(10507) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10506) ->   [5, 6, 7, 8, 9];
get_stars_by_bid(10505) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10504) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10503) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10502) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10501) ->   [5, 6, 7, 8, 9, 10, 11, 12, 13];
get_stars_by_bid(10405) ->   [4, 5];
get_stars_by_bid(10404) ->   [4, 5];
get_stars_by_bid(10403) ->   [4, 5];
get_stars_by_bid(10402) ->   [4, 5];
get_stars_by_bid(10401) ->   [4, 5];
get_stars_by_bid(10305) ->   [3];
get_stars_by_bid(10304) ->   [3];
get_stars_by_bid(10303) ->   [3];
get_stars_by_bid(10302) ->   [3];
get_stars_by_bid(10301) ->   [3];
get_stars_by_bid(10202) ->   [2];
get_stars_by_bid(10201) ->   [2];
get_stars_by_bid(10101) ->   [1];
get_stars_by_bid(_)->[].

get_star_attr({10101, 1}) -> [];
get_star_attr({10201, 2}) -> [];
get_star_attr({10202, 2}) -> [];
get_star_attr({10301, 3}) -> [];
get_star_attr({10302, 3}) -> [];
get_star_attr({10303, 3}) -> [];
get_star_attr({10304, 3}) -> [];
get_star_attr({10305, 3}) -> [];
get_star_attr({10401, 4}) -> [];
get_star_attr({10401, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10402, 4}) -> [];
get_star_attr({10402, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10403, 4}) -> [];
get_star_attr({10403, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10404, 4}) -> [];
get_star_attr({10404, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10405, 4}) -> [];
get_star_attr({10405, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10501, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10501, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10501, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10501, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10501, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10501, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10501, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({10501, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10501, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10502, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10502, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10502, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10502, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10502, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10502, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10502, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({10502, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10502, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10503, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10503, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10503, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10503, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10503, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10503, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10503, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({10503, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10503, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10504, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10504, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10504, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10504, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10504, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10504, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10504, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({10504, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10504, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10505, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10505, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10505, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10505, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10505, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10505, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10505, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({10505, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10505, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10506, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10506, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10506, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10506, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10506, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10507, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10507, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10507, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10507, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10507, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10507, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10507, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({10507, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10507, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10508, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10508, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10508, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10508, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10508, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10509, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10509, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10509, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10509, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10509, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10510, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10510, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10510, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10510, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10510, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10510, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10510, 11}) -> [{hp_max,1200},{atk,240},{speed,70}];
get_star_attr({10510, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10510, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10511, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10511, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10511, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10511, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10511, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10511, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10511, 11}) -> [{hp_max,1200},{atk,240},{speed,70}];
get_star_attr({10511, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10511, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({10512, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({10512, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({10512, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({10512, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({10512, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({10512, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({10512, 11}) -> [{hp_max,1200},{atk,240},{speed,70}];
get_star_attr({10512, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({10512, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20101, 1}) -> [];
get_star_attr({20201, 2}) -> [];
get_star_attr({20202, 2}) -> [];
get_star_attr({20301, 3}) -> [];
get_star_attr({20302, 3}) -> [];
get_star_attr({20303, 3}) -> [];
get_star_attr({20304, 3}) -> [];
get_star_attr({20305, 3}) -> [];
get_star_attr({20401, 4}) -> [];
get_star_attr({20401, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20402, 4}) -> [];
get_star_attr({20402, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20403, 4}) -> [];
get_star_attr({20403, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20404, 4}) -> [];
get_star_attr({20404, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20405, 4}) -> [];
get_star_attr({20405, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20501, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20501, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20501, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20501, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20501, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20501, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20501, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20501, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20501, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20502, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20502, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20502, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20502, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20502, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20502, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20502, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20502, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20502, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20503, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20503, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20503, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20503, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20503, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20504, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20504, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20504, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20504, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20504, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20504, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20504, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20504, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20504, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20505, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20505, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20505, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20505, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20505, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20505, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20505, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20505, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20505, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20506, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20506, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20506, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20506, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20506, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20507, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20507, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20507, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20507, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20507, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20507, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20507, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20507, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20507, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20508, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20508, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20508, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20508, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20508, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20508, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20508, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20508, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20508, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20509, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20509, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20509, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20509, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20509, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20509, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20509, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20509, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20509, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20510, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20510, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20510, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20510, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20510, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20510, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20510, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20510, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20510, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20511, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20511, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20511, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20511, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20511, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20511, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20511, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20511, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20511, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({20512, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({20512, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({20512, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({20512, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({20512, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({20512, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({20512, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({20512, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({20512, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30101, 1}) -> [];
get_star_attr({30201, 2}) -> [];
get_star_attr({30202, 2}) -> [];
get_star_attr({30301, 3}) -> [];
get_star_attr({30302, 3}) -> [];
get_star_attr({30303, 3}) -> [];
get_star_attr({30304, 3}) -> [];
get_star_attr({30305, 3}) -> [];
get_star_attr({30401, 4}) -> [];
get_star_attr({30401, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30402, 4}) -> [];
get_star_attr({30402, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30402, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30402, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30402, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30402, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30403, 4}) -> [];
get_star_attr({30403, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30404, 4}) -> [];
get_star_attr({30404, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30405, 4}) -> [];
get_star_attr({30405, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30501, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30501, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30501, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30501, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30501, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30501, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30501, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30501, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30501, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30502, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30502, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30502, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30502, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30502, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30502, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30502, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30502, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30502, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30503, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30503, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30503, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30503, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30503, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30504, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30504, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30504, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30504, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30504, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30504, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30504, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30504, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30504, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30505, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30505, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30505, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30505, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30505, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30506, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30506, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30506, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30506, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30506, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30506, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30506, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30506, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30506, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30507, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30507, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30507, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30507, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30507, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30507, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30507, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30507, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30507, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30508, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30508, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30508, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30508, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30508, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30508, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30508, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30508, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30508, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30509, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30509, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30509, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30509, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30509, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30509, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30509, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30509, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30509, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30510, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30510, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30510, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30510, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30510, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30510, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30510, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30510, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30510, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30511, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30511, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30511, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30511, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30511, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30511, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30511, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30511, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30511, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({30512, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({30512, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({30512, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({30512, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({30512, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({30512, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({30512, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({30512, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({30512, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40301, 3}) -> [];
get_star_attr({40401, 4}) -> [];
get_star_attr({40401, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40402, 4}) -> [];
get_star_attr({40402, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40403, 4}) -> [];
get_star_attr({40403, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40404, 4}) -> [];
get_star_attr({40404, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40501, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40501, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40501, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40501, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40501, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40502, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40502, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40502, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40502, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40502, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40502, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40502, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40502, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40502, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40503, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40503, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40503, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40503, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40503, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40503, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40503, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40503, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40503, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40504, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40504, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40504, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40504, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40504, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40504, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40504, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40504, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40504, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40505, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40505, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40505, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40505, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40505, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40506, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40506, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40506, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40506, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40506, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40506, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40506, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40506, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40506, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40507, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40507, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40507, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40507, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40507, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40507, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40507, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40507, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40507, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40508, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40508, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40508, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40508, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40508, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40508, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40508, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40508, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40508, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40509, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40509, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40509, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40509, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40509, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40509, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40509, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40509, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40509, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({40510, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({40510, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({40510, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({40510, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({40510, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({40510, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({40510, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({40510, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({40510, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50301, 3}) -> [];
get_star_attr({50401, 4}) -> [];
get_star_attr({50401, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50402, 4}) -> [];
get_star_attr({50402, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50403, 4}) -> [];
get_star_attr({50403, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50404, 4}) -> [];
get_star_attr({50404, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50501, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50501, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50501, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50501, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50501, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50502, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50502, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50502, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50502, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50502, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50502, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50502, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50502, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50502, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50503, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50503, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50503, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50503, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50503, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50503, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50503, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50503, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50503, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50504, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50504, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50504, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50504, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50504, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50504, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50504, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50504, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50504, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50505, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50505, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50505, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50505, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50505, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50505, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50505, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50505, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50505, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50506, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50506, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50506, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50506, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50506, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50507, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50507, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50507, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50507, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50507, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50507, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50507, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50507, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50507, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50508, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50508, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50508, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50508, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50508, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50508, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50508, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50508, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50508, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50509, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50509, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50509, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50509, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50509, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50509, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50509, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50509, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50509, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr({50510, 5}) -> [{hp_max,200},{atk,40},{speed,10}];
get_star_attr({50510, 6}) -> [{hp_max,400},{atk,80},{speed,20}];
get_star_attr({50510, 7}) -> [{hp_max,600},{atk,120},{speed,30}];
get_star_attr({50510, 8}) -> [{hp_max,800},{atk,160},{speed,40}];
get_star_attr({50510, 9}) -> [{hp_max,1000},{atk,200},{speed,50}];
get_star_attr({50510, 10}) -> [{hp_max,1200},{atk,240},{speed,60}];
get_star_attr({50510, 11}) -> [{hp_max,1400},{atk,280},{speed,70}];
get_star_attr({50510, 12}) -> [{hp_max,1600},{atk,320},{speed,80}];
get_star_attr({50510, 13}) -> [{hp_max,1800},{atk,360},{speed,90}];
get_star_attr(_Info)-> ?ERR("get_star_attr_data_not_exist===>~w", [_Info]), undefined.

get_skills({10101, 1}) -> [{1,259001},{2,259101}];
get_skills({10201, 2}) -> [{1,258001},{2,258101},{3,258201}];
get_skills({10202, 2}) -> [{1,260001},{2,260101},{3,260201}];
get_skills({10301, 3}) -> [{1,261001},{2,261101},{3,261201}];
get_skills({10302, 3}) -> [{1,262001},{2,262101},{3,262201},{4,262301}];
get_skills({10303, 3}) -> [{1,264001},{2,264101},{3,264201}];
get_skills({10304, 3}) -> [{1,225001},{2,225101},{3,225201}];
get_skills({10305, 3}) -> [{1,263001},{2,263101},{3,263201},{4,263301}];
get_skills({10401, 4}) -> [{1,200001},{2,200101},{3,200201},{4,200301}];
get_skills({10401, 5}) -> [{1,200001},{2,200101},{3,200201},{4,200301}];
get_skills({10402, 4}) -> [{1,246001},{2,246101},{3,246201},{4,246301}];
get_skills({10402, 5}) -> [{1,246001},{2,246101},{3,246201},{4,246301}];
get_skills({10403, 4}) -> [{1,230001},{2,230101},{3,230201},{4,230301}];
get_skills({10403, 5}) -> [{1,230001},{2,230101},{3,230201},{4,230301}];
get_skills({10404, 4}) -> [{1,270001},{2,270101},{3,270201},{4,270301}];
get_skills({10404, 5}) -> [{1,270001},{2,270101},{3,270201},{4,270301}];
get_skills({10405, 4}) -> [{1,255001},{2,255101},{3,255201},{4,255301}];
get_skills({10405, 5}) -> [{1,255001},{2,255101},{3,255201},{4,255301}];
get_skills({10501, 5}) -> [{1,216001},{2,216301},{3,216201},{4,216101},{5,216401}];
get_skills({10501, 6}) -> [{1,216001},{2,216302},{3,216202},{4,216102},{5,216402}];
get_skills({10501, 7}) -> [{1,216001},{2,216303},{3,216202},{4,216102},{5,216402}];
get_skills({10501, 8}) -> [{1,216001},{2,216303},{3,216203},{4,216102},{5,216402}];
get_skills({10501, 9}) -> [{1,216001},{2,216303},{3,216203},{4,216103},{5,216402}];
get_skills({10501, 10}) -> [{1,216001},{2,216303},{3,216203},{4,216103},{5,216403}];
get_skills({10501, 11}) -> [{1,216001},{2,216303},{3,216203},{4,216103},{5,216403}];
get_skills({10501, 12}) -> [{1,216001},{2,216303},{3,216203},{4,216103},{5,216403}];
get_skills({10501, 13}) -> [{1,216001},{2,216303},{3,216203},{4,216103},{5,216403}];
get_skills({10502, 5}) -> [{1,151001},{2,151101},{3,151201},{4,151301},{5,151401}];
get_skills({10502, 6}) -> [{1,151001},{2,151102},{3,151202},{4,151302},{5,151402}];
get_skills({10502, 7}) -> [{1,151001},{2,151103},{3,151202},{4,151302},{5,151402}];
get_skills({10502, 8}) -> [{1,151001},{2,151103},{3,151203},{4,151302},{5,151402}];
get_skills({10502, 9}) -> [{1,151001},{2,151103},{3,151203},{4,151303},{5,151402}];
get_skills({10502, 10}) -> [{1,151001},{2,151103},{3,151203},{4,151303},{5,151403}];
get_skills({10502, 11}) -> [{1,151001},{2,151103},{3,151203},{4,151303},{5,151403}];
get_skills({10502, 12}) -> [{1,151001},{2,151103},{3,151203},{4,151303},{5,151403}];
get_skills({10502, 13}) -> [{1,151001},{2,151103},{3,151203},{4,151303},{5,151403}];
get_skills({10503, 5}) -> [{1,226001},{2,226101},{3,226201},{4,226301},{5,226401}];
get_skills({10503, 6}) -> [{1,226001},{2,226102},{3,226202},{4,226302},{5,226402}];
get_skills({10503, 7}) -> [{1,226001},{2,226103},{3,226202},{4,226302},{5,226402}];
get_skills({10503, 8}) -> [{1,226001},{2,226103},{3,226203},{4,226302},{5,226402}];
get_skills({10503, 9}) -> [{1,226001},{2,226103},{3,226203},{4,226303},{5,226402}];
get_skills({10503, 10}) -> [{1,226001},{2,226103},{3,226203},{4,226303},{5,226403}];
get_skills({10503, 11}) -> [{1,226001},{2,226103},{3,226203},{4,226303},{5,226403}];
get_skills({10503, 12}) -> [{1,226001},{2,226103},{3,226203},{4,226303},{5,226403}];
get_skills({10503, 13}) -> [{1,226001},{2,226103},{3,226203},{4,226303},{5,226403}];
get_skills({10504, 5}) -> [{1,509001},{2,509101},{3,509201},{4,509301},{5,509401}];
get_skills({10504, 6}) -> [{1,509001},{2,509102},{3,509202},{4,509302},{5,509402}];
get_skills({10504, 7}) -> [{1,509001},{2,509103},{3,509202},{4,509302},{5,509402}];
get_skills({10504, 8}) -> [{1,509001},{2,509103},{3,509203},{4,509302},{5,509402}];
get_skills({10504, 9}) -> [{1,509001},{2,509103},{3,509203},{4,509303},{5,509402}];
get_skills({10504, 10}) -> [{1,509001},{2,509103},{3,509203},{4,509303},{5,509403}];
get_skills({10504, 11}) -> [{1,509001},{2,509103},{3,509203},{4,509303},{5,509403}];
get_skills({10504, 12}) -> [{1,509001},{2,509103},{3,509203},{4,509303},{5,509403}];
get_skills({10504, 13}) -> [{1,509001},{2,509103},{3,509203},{4,509303},{5,509403}];
get_skills({10505, 5}) -> [{1,220001},{2,220101},{3,220201},{4,220301},{5,220401}];
get_skills({10505, 6}) -> [{1,220001},{2,220102},{3,220202},{4,220302},{5,220402}];
get_skills({10505, 7}) -> [{1,220001},{2,220103},{3,220202},{4,220302},{5,220402}];
get_skills({10505, 8}) -> [{1,220001},{2,220103},{3,220203},{4,220302},{5,220402}];
get_skills({10505, 9}) -> [{1,220001},{2,220103},{3,220203},{4,220303},{5,220402}];
get_skills({10505, 10}) -> [{1,220001},{2,220103},{3,220203},{4,220303},{5,220403}];
get_skills({10505, 11}) -> [{1,220001},{2,220103},{3,220203},{4,220303},{5,220403}];
get_skills({10505, 12}) -> [{1,220001},{2,220103},{3,220203},{4,220303},{5,220403}];
get_skills({10505, 13}) -> [{1,220001},{2,220103},{3,220203},{4,220303},{5,220403}];
get_skills({10506, 5}) -> [{1,254001},{2,254101},{3,254201},{4,254301}];
get_skills({10506, 6}) -> [{1,254001},{2,254102},{3,254202},{4,254302}];
get_skills({10506, 7}) -> [{1,254001},{2,254103},{3,254202},{4,254302}];
get_skills({10506, 8}) -> [{1,254001},{2,254103},{3,254203},{4,254302}];
get_skills({10506, 9}) -> [{1,254001},{2,254103},{3,254203},{4,254303}];
get_skills({10507, 5}) -> [{1,243001},{2,243101},{3,243201},{4,243301},{5,243401}];
get_skills({10507, 6}) -> [{1,243001},{2,243102},{3,243202},{4,243302},{5,243402}];
get_skills({10507, 7}) -> [{1,243001},{2,243103},{3,243202},{4,243302},{5,243402}];
get_skills({10507, 8}) -> [{1,243001},{2,243103},{3,243203},{4,243302},{5,243402}];
get_skills({10507, 9}) -> [{1,243001},{2,243103},{3,243203},{4,243303},{5,243402}];
get_skills({10507, 10}) -> [{1,243001},{2,243103},{3,243203},{4,243303},{5,243403}];
get_skills({10507, 11}) -> [{1,243001},{2,243103},{3,243203},{4,243303},{5,243403}];
get_skills({10507, 12}) -> [{1,243001},{2,243103},{3,243203},{4,243303},{5,243403}];
get_skills({10507, 13}) -> [{1,243001},{2,243103},{3,243203},{4,243303},{5,243403}];
get_skills({10508, 5}) -> [{1,253001},{2,253101},{3,253201},{4,253301}];
get_skills({10508, 6}) -> [{1,253001},{2,253102},{3,253202},{4,253302}];
get_skills({10508, 7}) -> [{1,253001},{2,253103},{3,253202},{4,253302}];
get_skills({10508, 8}) -> [{1,253001},{2,253103},{3,253203},{4,253302}];
get_skills({10508, 9}) -> [{1,253001},{2,253103},{3,253203},{4,253303}];
get_skills({10509, 5}) -> [{1,240001},{2,240101},{3,240201},{4,240301}];
get_skills({10509, 6}) -> [{1,240001},{2,240102},{3,240202},{4,240302}];
get_skills({10509, 7}) -> [{1,240001},{2,240103},{3,240202},{4,240302}];
get_skills({10509, 8}) -> [{1,240001},{2,240103},{3,240203},{4,240302}];
get_skills({10509, 9}) -> [{1,240001},{2,240103},{3,240203},{4,240303}];
get_skills({10510, 5}) -> [{1,513001},{2,513101},{3,513201},{4,513301},{5,513401}];
get_skills({10510, 6}) -> [{1,513001},{2,513102},{3,513202},{4,513302},{5,513402}];
get_skills({10510, 7}) -> [{1,513001},{2,513103},{3,513202},{4,513302},{5,513402}];
get_skills({10510, 8}) -> [{1,513001},{2,513103},{3,513203},{4,513302},{5,513402}];
get_skills({10510, 9}) -> [{1,513001},{2,513103},{3,513203},{4,513303},{5,513402}];
get_skills({10510, 10}) -> [{1,513001},{2,513103},{3,513203},{4,513303},{5,513403}];
get_skills({10510, 11}) -> [{1,513001},{2,513103},{3,513203},{4,513303},{5,513403}];
get_skills({10510, 12}) -> [{1,513001},{2,513103},{3,513203},{4,513303},{5,513403}];
get_skills({10510, 13}) -> [{1,513001},{2,513103},{3,513203},{4,513303},{5,513403}];
get_skills({10511, 5}) -> [{1,518001},{2,518101},{3,518201},{4,518301},{5,518401}];
get_skills({10511, 6}) -> [{1,518001},{2,518102},{3,518202},{4,518302},{5,518402}];
get_skills({10511, 7}) -> [{1,518001},{2,518103},{3,518202},{4,518302},{5,518402}];
get_skills({10511, 8}) -> [{1,518001},{2,518103},{3,518203},{4,518302},{5,518402}];
get_skills({10511, 9}) -> [{1,518001},{2,518103},{3,518203},{4,518303},{5,518402}];
get_skills({10511, 10}) -> [{1,518001},{2,518103},{3,518203},{4,518303},{5,518403}];
get_skills({10511, 11}) -> [{1,518001},{2,518103},{3,518203},{4,518303},{5,518403}];
get_skills({10511, 12}) -> [{1,518001},{2,518103},{3,518203},{4,518303},{5,518403}];
get_skills({10511, 13}) -> [{1,518001},{2,518103},{3,518203},{4,518303},{5,518403}];
get_skills({10512, 5}) -> [{1,526001},{2,526101},{3,526201},{4,526301},{5,526401}];
get_skills({10512, 6}) -> [{1,526001},{2,526102},{3,526202},{4,526302},{5,526402}];
get_skills({10512, 7}) -> [{1,526001},{2,526103},{3,526202},{4,526302},{5,526402}];
get_skills({10512, 8}) -> [{1,526001},{2,526103},{3,526203},{4,526302},{5,526402}];
get_skills({10512, 9}) -> [{1,526001},{2,526103},{3,526203},{4,526303},{5,526402}];
get_skills({10512, 10}) -> [{1,526001},{2,526103},{3,526203},{4,526303},{5,526403}];
get_skills({10512, 11}) -> [{1,526001},{2,526103},{3,526203},{4,526303},{5,526403}];
get_skills({10512, 12}) -> [{1,526001},{2,526103},{3,526203},{4,526303},{5,526403}];
get_skills({10512, 13}) -> [{1,526001},{2,526103},{3,526203},{4,526303},{5,526403}];
get_skills({20101, 1}) -> [{1,272001},{2,272101}];
get_skills({20201, 2}) -> [{1,273001},{2,273101},{3,273201}];
get_skills({20202, 2}) -> [{1,274001},{2,274101},{3,274201}];
get_skills({20301, 3}) -> [{1,275001},{2,275101},{3,275201}];
get_skills({20302, 3}) -> [{1,276001},{2,276101},{3,276201}];
get_skills({20303, 3}) -> [{1,277001},{2,277101},{3,277201}];
get_skills({20304, 3}) -> [{1,278001},{2,278101},{3,278201}];
get_skills({20305, 3}) -> [{1,279001},{2,279101},{3,279201}];
get_skills({20401, 4}) -> [{1,205001},{2,205101},{3,205201},{4,205301}];
get_skills({20401, 5}) -> [{1,205001},{2,205101},{3,205201},{4,205301}];
get_skills({20402, 4}) -> [{1,210001},{2,210101},{3,210201},{4,210301}];
get_skills({20402, 5}) -> [{1,210001},{2,210101},{3,210201},{4,210301}];
get_skills({20403, 4}) -> [{1,284001},{2,284101},{3,284201},{4,284301}];
get_skills({20403, 5}) -> [{1,284001},{2,284101},{3,284201},{4,284301}];
get_skills({20404, 4}) -> [{1,280001},{2,280101},{3,280201},{4,280301}];
get_skills({20404, 5}) -> [{1,280001},{2,280101},{3,280201},{4,280301}];
get_skills({20405, 4}) -> [{1,212001},{2,212101},{3,212201},{4,212301}];
get_skills({20405, 5}) -> [{1,212001},{2,212101},{3,212201},{4,212301}];
get_skills({20501, 5}) -> [{1,208001},{2,208101},{3,208201},{4,208301},{5,208401}];
get_skills({20501, 6}) -> [{1,208001},{2,208102},{3,208202},{4,208302},{5,208402}];
get_skills({20501, 7}) -> [{1,208001},{2,208103},{3,208202},{4,208302},{5,208402}];
get_skills({20501, 8}) -> [{1,208001},{2,208103},{3,208203},{4,208302},{5,208402}];
get_skills({20501, 9}) -> [{1,208001},{2,208103},{3,208203},{4,208303},{5,208402}];
get_skills({20501, 10}) -> [{1,208001},{2,208103},{3,208203},{4,208303},{5,208403}];
get_skills({20501, 11}) -> [{1,208001},{2,208103},{3,208203},{4,208303},{5,208403}];
get_skills({20501, 12}) -> [{1,208001},{2,208103},{3,208203},{4,208303},{5,208403}];
get_skills({20501, 13}) -> [{1,208001},{2,208103},{3,208203},{4,208303},{5,208403}];
get_skills({20502, 5}) -> [{1,224001},{2,224101},{3,224201},{4,224301},{5,224401}];
get_skills({20502, 6}) -> [{1,224001},{2,224102},{3,224202},{4,224302},{5,224402}];
get_skills({20502, 7}) -> [{1,224001},{2,224103},{3,224202},{4,224302},{5,224402}];
get_skills({20502, 8}) -> [{1,224001},{2,224103},{3,224203},{4,224302},{5,224402}];
get_skills({20502, 9}) -> [{1,224001},{2,224103},{3,224203},{4,224303},{5,224402}];
get_skills({20502, 10}) -> [{1,224001},{2,224103},{3,224203},{4,224303},{5,224403}];
get_skills({20502, 11}) -> [{1,224001},{2,224103},{3,224203},{4,224303},{5,224403}];
get_skills({20502, 12}) -> [{1,224001},{2,224103},{3,224203},{4,224303},{5,224403}];
get_skills({20502, 13}) -> [{1,224001},{2,224103},{3,224203},{4,224303},{5,224403}];
get_skills({20503, 5}) -> [{1,209001},{2,209101},{3,209201},{4,209301}];
get_skills({20503, 6}) -> [{1,209001},{2,209102},{3,209202},{4,209302}];
get_skills({20503, 7}) -> [{1,209001},{2,209103},{3,209202},{4,209302}];
get_skills({20503, 8}) -> [{1,209001},{2,209103},{3,209203},{4,209302}];
get_skills({20503, 9}) -> [{1,209001},{2,209103},{3,209203},{4,209303}];
get_skills({20504, 5}) -> [{1,213001},{2,213101},{3,213201},{4,213301},{5,213401}];
get_skills({20504, 6}) -> [{1,213001},{2,213102},{3,213202},{4,213302},{5,213402}];
get_skills({20504, 7}) -> [{1,213001},{2,213103},{3,213202},{4,213302},{5,213402}];
get_skills({20504, 8}) -> [{1,213001},{2,213103},{3,213203},{4,213302},{5,213402}];
get_skills({20504, 9}) -> [{1,213001},{2,213103},{3,213203},{4,213303},{5,213402}];
get_skills({20504, 10}) -> [{1,213001},{2,213103},{3,213203},{4,213303},{5,213403}];
get_skills({20504, 11}) -> [{1,213001},{2,213103},{3,213203},{4,213303},{5,213403}];
get_skills({20504, 12}) -> [{1,213001},{2,213103},{3,213203},{4,213303},{5,213403}];
get_skills({20504, 13}) -> [{1,213001},{2,213103},{3,213203},{4,213303},{5,213403}];
get_skills({20505, 5}) -> [{1,244001},{2,244101},{3,244201},{4,244301},{5,244401}];
get_skills({20505, 6}) -> [{1,244001},{2,244102},{3,244202},{4,244302},{5,244402}];
get_skills({20505, 7}) -> [{1,244001},{2,244103},{3,244202},{4,244302},{5,244402}];
get_skills({20505, 8}) -> [{1,244001},{2,244103},{3,244203},{4,244302},{5,244402}];
get_skills({20505, 9}) -> [{1,244001},{2,244103},{3,244203},{4,244303},{5,244402}];
get_skills({20505, 10}) -> [{1,244001},{2,244103},{3,244203},{4,244303},{5,244403}];
get_skills({20505, 11}) -> [{1,244001},{2,244103},{3,244203},{4,244303},{5,244403}];
get_skills({20505, 12}) -> [{1,244001},{2,244103},{3,244203},{4,244303},{5,244403}];
get_skills({20505, 13}) -> [{1,244001},{2,244103},{3,244203},{4,244303},{5,244403}];
get_skills({20506, 5}) -> [{1,223001},{2,223101},{3,223201},{4,223301}];
get_skills({20506, 6}) -> [{1,223001},{2,223102},{3,223202},{4,223302}];
get_skills({20506, 7}) -> [{1,223001},{2,223103},{3,223202},{4,223302}];
get_skills({20506, 8}) -> [{1,223001},{2,223103},{3,223203},{4,223302}];
get_skills({20506, 9}) -> [{1,223001},{2,223103},{3,223203},{4,223303}];
get_skills({20507, 5}) -> [{1,507001},{2,507101},{3,507201},{4,507301},{5,507401}];
get_skills({20507, 6}) -> [{1,507001},{2,507102},{3,507202},{4,507302},{5,507402}];
get_skills({20507, 7}) -> [{1,507001},{2,507103},{3,507202},{4,507302},{5,507402}];
get_skills({20507, 8}) -> [{1,507001},{2,507103},{3,507203},{4,507302},{5,507402}];
get_skills({20507, 9}) -> [{1,507001},{2,507103},{3,507203},{4,507303},{5,507402}];
get_skills({20507, 10}) -> [{1,507001},{2,507103},{3,507203},{4,507303},{5,507403}];
get_skills({20507, 11}) -> [{1,507001},{2,507103},{3,507203},{4,507303},{5,507403}];
get_skills({20507, 12}) -> [{1,507001},{2,507103},{3,507203},{4,507303},{5,507403}];
get_skills({20507, 13}) -> [{1,507001},{2,507103},{3,507203},{4,507303},{5,507403}];
get_skills({20508, 5}) -> [{1,506001},{2,506101},{3,506201},{4,506301},{5,506401}];
get_skills({20508, 6}) -> [{1,506001},{2,506102},{3,506202},{4,506302},{5,506402}];
get_skills({20508, 7}) -> [{1,506001},{2,506103},{3,506202},{4,506302},{5,506402}];
get_skills({20508, 8}) -> [{1,506001},{2,506103},{3,506203},{4,506302},{5,506402}];
get_skills({20508, 9}) -> [{1,506001},{2,506103},{3,506203},{4,506303},{5,506402}];
get_skills({20508, 10}) -> [{1,506001},{2,506103},{3,506203},{4,506303},{5,506403}];
get_skills({20508, 11}) -> [{1,506001},{2,506103},{3,506203},{4,506303},{5,506403}];
get_skills({20508, 12}) -> [{1,506001},{2,506103},{3,506203},{4,506303},{5,506403}];
get_skills({20508, 13}) -> [{1,506001},{2,506103},{3,506203},{4,506303},{5,506403}];
get_skills({20509, 5}) -> [{1,512001},{2,512101},{3,512201},{4,512301},{5,512401}];
get_skills({20509, 6}) -> [{1,512001},{2,512102},{3,512202},{4,512302},{5,512402}];
get_skills({20509, 7}) -> [{1,512001},{2,512103},{3,512202},{4,512302},{5,512402}];
get_skills({20509, 8}) -> [{1,512001},{2,512103},{3,512203},{4,512302},{5,512402}];
get_skills({20509, 9}) -> [{1,512001},{2,512103},{3,512203},{4,512303},{5,512402}];
get_skills({20509, 10}) -> [{1,512001},{2,512103},{3,512203},{4,512303},{5,512403}];
get_skills({20509, 11}) -> [{1,512001},{2,512103},{3,512203},{4,512303},{5,512403}];
get_skills({20509, 12}) -> [{1,512001},{2,512103},{3,512203},{4,512303},{5,512403}];
get_skills({20509, 13}) -> [{1,512001},{2,512103},{3,512203},{4,512303},{5,512403}];
get_skills({20510, 5}) -> [{1,520001},{2,520101},{3,520201},{4,520301},{5,520401}];
get_skills({20510, 6}) -> [{1,520001},{2,520102},{3,520202},{4,520302},{5,520402}];
get_skills({20510, 7}) -> [{1,520001},{2,520103},{3,520202},{4,520302},{5,520402}];
get_skills({20510, 8}) -> [{1,520001},{2,520103},{3,520203},{4,520302},{5,520402}];
get_skills({20510, 9}) -> [{1,520001},{2,520103},{3,520203},{4,520303},{5,520402}];
get_skills({20510, 10}) -> [{1,520001},{2,520103},{3,520203},{4,520303},{5,520403}];
get_skills({20510, 11}) -> [{1,520001},{2,520103},{3,520203},{4,520303},{5,520403}];
get_skills({20510, 12}) -> [{1,520001},{2,520103},{3,520203},{4,520303},{5,520403}];
get_skills({20510, 13}) -> [{1,520001},{2,520103},{3,520203},{4,520303},{5,520403}];
get_skills({20511, 5}) -> [{1,523001},{2,523101},{3,523201},{4,523301},{5,523401}];
get_skills({20511, 6}) -> [{1,523001},{2,523102},{3,523202},{4,523302},{5,523402}];
get_skills({20511, 7}) -> [{1,523001},{2,523103},{3,523202},{4,523302},{5,523402}];
get_skills({20511, 8}) -> [{1,523001},{2,523103},{3,523203},{4,523302},{5,523402}];
get_skills({20511, 9}) -> [{1,523001},{2,523103},{3,523203},{4,523303},{5,523402}];
get_skills({20511, 10}) -> [{1,523001},{2,523103},{3,523203},{4,523303},{5,523403}];
get_skills({20511, 11}) -> [{1,523001},{2,523103},{3,523203},{4,523303},{5,523403}];
get_skills({20511, 12}) -> [{1,523001},{2,523103},{3,523203},{4,523303},{5,523403}];
get_skills({20511, 13}) -> [{1,523001},{2,523103},{3,523203},{4,523303},{5,523403}];
get_skills({20512, 5}) -> [{1,528001},{2,528101},{3,528201},{4,528301},{5,528401}];
get_skills({20512, 6}) -> [{1,528001},{2,528102},{3,528202},{4,528302},{5,528402}];
get_skills({20512, 7}) -> [{1,528001},{2,528103},{3,528202},{4,528302},{5,528402}];
get_skills({20512, 8}) -> [{1,528001},{2,528103},{3,528203},{4,528302},{5,528402}];
get_skills({20512, 9}) -> [{1,528001},{2,528103},{3,528203},{4,528303},{5,528402}];
get_skills({20512, 10}) -> [{1,528001},{2,528103},{3,528203},{4,528303},{5,528403}];
get_skills({20512, 11}) -> [{1,528001},{2,528103},{3,528203},{4,528303},{5,528403}];
get_skills({20512, 12}) -> [{1,528001},{2,528103},{3,528203},{4,528303},{5,528403}];
get_skills({20512, 13}) -> [{1,528001},{2,528103},{3,528203},{4,528303},{5,528403}];
get_skills({30101, 1}) -> [{1,265001},{2,265101}];
get_skills({30201, 2}) -> [{1,266001},{2,266101},{3,266201}];
get_skills({30202, 2}) -> [{1,267001},{2,267101},{3,267201}];
get_skills({30301, 3}) -> [{1,268001},{2,268101},{3,268201}];
get_skills({30302, 3}) -> [{1,269001},{2,269101},{3,269201}];
get_skills({30303, 3}) -> [{1,202001},{2,202101},{3,202201},{4,202301}];
get_skills({30304, 3}) -> [{1,201001},{2,201101},{3,201201}];
get_skills({30305, 3}) -> [{1,221001},{2,221101},{3,221201}];
get_skills({30401, 4}) -> [{1,271001},{2,271101},{3,271201},{4,271301}];
get_skills({30401, 5}) -> [{1,271001},{2,271101},{3,271201},{4,271301}];
get_skills({30402, 4}) -> [{1,157001},{2,157101},{3,157201},{4,157301}];
get_skills({30402, 5}) -> [{1,157001},{2,157101},{3,157201},{4,157301}];
get_skills({30402, 6}) -> [{1,157001},{2,157102},{3,157202},{4,157302}];
get_skills({30402, 7}) -> [{1,157001},{2,157103},{3,157202},{4,157302}];
get_skills({30402, 8}) -> [{1,157001},{2,157103},{3,157203},{4,157302}];
get_skills({30402, 9}) -> [{1,157001},{2,157103},{3,157203},{4,157303}];
get_skills({30403, 4}) -> [{1,311001},{2,311101},{3,311201},{4,311301}];
get_skills({30403, 5}) -> [{1,311001},{2,311101},{3,311201},{4,311301}];
get_skills({30404, 4}) -> [{1,310001},{2,310101},{3,310201},{4,310301}];
get_skills({30404, 5}) -> [{1,310001},{2,310101},{3,310201},{4,310301}];
get_skills({30405, 4}) -> [{1,217001},{2,217101},{3,217201},{4,217301}];
get_skills({30405, 5}) -> [{1,217001},{2,217101},{3,217201},{4,217301}];
get_skills({30501, 5}) -> [{1,203001},{2,203101},{3,203201},{4,203301},{5,203401}];
get_skills({30501, 6}) -> [{1,203001},{2,203102},{3,203202},{4,203302},{5,203402}];
get_skills({30501, 7}) -> [{1,203001},{2,203103},{3,203202},{4,203302},{5,203402}];
get_skills({30501, 8}) -> [{1,203001},{2,203103},{3,203203},{4,203302},{5,203402}];
get_skills({30501, 9}) -> [{1,203001},{2,203103},{3,203203},{4,203303},{5,203402}];
get_skills({30501, 10}) -> [{1,203001},{2,203103},{3,203203},{4,203303},{5,203403}];
get_skills({30501, 11}) -> [{1,203001},{2,203103},{3,203203},{4,203303},{5,203403}];
get_skills({30501, 12}) -> [{1,203001},{2,203103},{3,203203},{4,203303},{5,203403}];
get_skills({30501, 13}) -> [{1,203001},{2,203103},{3,203203},{4,203303},{5,203403}];
get_skills({30502, 5}) -> [{1,248001},{2,248101},{3,248201},{4,248301},{5,248401}];
get_skills({30502, 6}) -> [{1,248001},{2,248102},{3,248202},{4,248302},{5,248402}];
get_skills({30502, 7}) -> [{1,248001},{2,248103},{3,248202},{4,248302},{5,248402}];
get_skills({30502, 8}) -> [{1,248001},{2,248103},{3,248203},{4,248302},{5,248402}];
get_skills({30502, 9}) -> [{1,248001},{2,248103},{3,248203},{4,248303},{5,248402}];
get_skills({30502, 10}) -> [{1,248001},{2,248103},{3,248203},{4,248303},{5,248403}];
get_skills({30502, 11}) -> [{1,248001},{2,248103},{3,248203},{4,248303},{5,248403}];
get_skills({30502, 12}) -> [{1,248001},{2,248103},{3,248203},{4,248303},{5,248403}];
get_skills({30502, 13}) -> [{1,248001},{2,248103},{3,248203},{4,248303},{5,248403}];
get_skills({30503, 5}) -> [{1,247001},{2,247101},{3,247201},{4,247301}];
get_skills({30503, 6}) -> [{1,247001},{2,247102},{3,247202},{4,247302}];
get_skills({30503, 7}) -> [{1,247001},{2,247103},{3,247202},{4,247302}];
get_skills({30503, 8}) -> [{1,247001},{2,247103},{3,247203},{4,247302}];
get_skills({30503, 9}) -> [{1,247001},{2,247103},{3,247203},{4,247303}];
get_skills({30504, 5}) -> [{1,242001},{2,242101},{3,242201},{4,242301},{5,242401}];
get_skills({30504, 6}) -> [{1,242001},{2,242102},{3,242202},{4,242302},{5,242402}];
get_skills({30504, 7}) -> [{1,242001},{2,242103},{3,242202},{4,242302},{5,242402}];
get_skills({30504, 8}) -> [{1,242001},{2,242103},{3,242203},{4,242302},{5,242402}];
get_skills({30504, 9}) -> [{1,242001},{2,242103},{3,242203},{4,242303},{5,242402}];
get_skills({30504, 10}) -> [{1,242001},{2,242103},{3,242203},{4,242303},{5,242403}];
get_skills({30504, 11}) -> [{1,242001},{2,242103},{3,242203},{4,242303},{5,242403}];
get_skills({30504, 12}) -> [{1,242001},{2,242103},{3,242203},{4,242303},{5,242403}];
get_skills({30504, 13}) -> [{1,242001},{2,242103},{3,242203},{4,242303},{5,242403}];
get_skills({30505, 5}) -> [{1,312001},{2,312101},{3,312201},{4,312301}];
get_skills({30505, 6}) -> [{1,312001},{2,312102},{3,312202},{4,312302}];
get_skills({30505, 7}) -> [{1,312001},{2,312103},{3,312202},{4,312302}];
get_skills({30505, 8}) -> [{1,312001},{2,312103},{3,312203},{4,312302}];
get_skills({30505, 9}) -> [{1,312001},{2,312103},{3,312203},{4,312303}];
get_skills({30506, 5}) -> [{1,150001},{2,150101},{3,150201},{4,150301},{5,150401}];
get_skills({30506, 6}) -> [{1,150001},{2,150102},{3,150202},{4,150302},{5,150402}];
get_skills({30506, 7}) -> [{1,150001},{2,150103},{3,150202},{4,150302},{5,150402}];
get_skills({30506, 8}) -> [{1,150001},{2,150103},{3,150203},{4,150302},{5,150402}];
get_skills({30506, 9}) -> [{1,150001},{2,150103},{3,150203},{4,150303},{5,150402}];
get_skills({30506, 10}) -> [{1,150001},{2,150103},{3,150203},{4,150303},{5,150403}];
get_skills({30506, 11}) -> [{1,150001},{2,150103},{3,150203},{4,150303},{5,150403}];
get_skills({30506, 12}) -> [{1,150001},{2,150103},{3,150203},{4,150303},{5,150403}];
get_skills({30506, 13}) -> [{1,150001},{2,150103},{3,150203},{4,150303},{5,150403}];
get_skills({30507, 5}) -> [{1,504001},{2,504101},{3,504201},{4,504301},{5,504401}];
get_skills({30507, 6}) -> [{1,504001},{2,504102},{3,504202},{4,504302},{5,504402}];
get_skills({30507, 7}) -> [{1,504001},{2,504103},{3,504202},{4,504302},{5,504402}];
get_skills({30507, 8}) -> [{1,504001},{2,504103},{3,504203},{4,504302},{5,504402}];
get_skills({30507, 9}) -> [{1,504001},{2,504103},{3,504203},{4,504303},{5,504402}];
get_skills({30507, 10}) -> [{1,504001},{2,504103},{3,504203},{4,504303},{5,504403}];
get_skills({30507, 11}) -> [{1,504001},{2,504103},{3,504203},{4,504303},{5,504403}];
get_skills({30507, 12}) -> [{1,504001},{2,504103},{3,504203},{4,504303},{5,504403}];
get_skills({30507, 13}) -> [{1,504001},{2,504103},{3,504203},{4,504303},{5,504403}];
get_skills({30508, 5}) -> [{1,503001},{2,503101},{3,503201},{4,503301},{5,503401}];
get_skills({30508, 6}) -> [{1,503001},{2,503102},{3,503202},{4,503302},{5,503402}];
get_skills({30508, 7}) -> [{1,503001},{2,503103},{3,503202},{4,503302},{5,503402}];
get_skills({30508, 8}) -> [{1,503001},{2,503103},{3,503203},{4,503302},{5,503402}];
get_skills({30508, 9}) -> [{1,503001},{2,503103},{3,503203},{4,503303},{5,503402}];
get_skills({30508, 10}) -> [{1,503001},{2,503103},{3,503203},{4,503303},{5,503403}];
get_skills({30508, 11}) -> [{1,503001},{2,503103},{3,503203},{4,503303},{5,503403}];
get_skills({30508, 12}) -> [{1,503001},{2,503103},{3,503203},{4,503303},{5,503403}];
get_skills({30508, 13}) -> [{1,503001},{2,503103},{3,503203},{4,503303},{5,503403}];
get_skills({30509, 5}) -> [{1,515001},{2,515101},{3,515201},{4,515301},{5,515401}];
get_skills({30509, 6}) -> [{1,515001},{2,515102},{3,515202},{4,515302},{5,515402}];
get_skills({30509, 7}) -> [{1,515001},{2,515103},{3,515202},{4,515302},{5,515402}];
get_skills({30509, 8}) -> [{1,515001},{2,515103},{3,515203},{4,515302},{5,515402}];
get_skills({30509, 9}) -> [{1,515001},{2,515103},{3,515203},{4,515303},{5,515402}];
get_skills({30509, 10}) -> [{1,515001},{2,515103},{3,515203},{4,515303},{5,515403}];
get_skills({30509, 11}) -> [{1,515001},{2,515103},{3,515203},{4,515303},{5,515403}];
get_skills({30509, 12}) -> [{1,515001},{2,515103},{3,515203},{4,515303},{5,515403}];
get_skills({30509, 13}) -> [{1,515001},{2,515103},{3,515203},{4,515303},{5,515403}];
get_skills({30510, 5}) -> [{1,517001},{2,517101},{3,517201},{4,517301},{5,517401}];
get_skills({30510, 6}) -> [{1,517001},{2,517102},{3,517202},{4,517302},{5,517402}];
get_skills({30510, 7}) -> [{1,517001},{2,517103},{3,517202},{4,517302},{5,517402}];
get_skills({30510, 8}) -> [{1,517001},{2,517103},{3,517203},{4,517302},{5,517402}];
get_skills({30510, 9}) -> [{1,517001},{2,517103},{3,517203},{4,517303},{5,517402}];
get_skills({30510, 10}) -> [{1,517001},{2,517103},{3,517203},{4,517303},{5,517403}];
get_skills({30510, 11}) -> [{1,517001},{2,517103},{3,517203},{4,517303},{5,517403}];
get_skills({30510, 12}) -> [{1,517001},{2,517103},{3,517203},{4,517303},{5,517403}];
get_skills({30510, 13}) -> [{1,517001},{2,517103},{3,517203},{4,517303},{5,517403}];
get_skills({30511, 5}) -> [{1,522001},{2,522101},{3,522201},{4,522301},{5,522401}];
get_skills({30511, 6}) -> [{1,522001},{2,522102},{3,522202},{4,522302},{5,522402}];
get_skills({30511, 7}) -> [{1,522001},{2,522103},{3,522202},{4,522302},{5,522402}];
get_skills({30511, 8}) -> [{1,522001},{2,522103},{3,522203},{4,522302},{5,522402}];
get_skills({30511, 9}) -> [{1,522001},{2,522103},{3,522203},{4,522303},{5,522402}];
get_skills({30511, 10}) -> [{1,522001},{2,522103},{3,522203},{4,522303},{5,522403}];
get_skills({30511, 11}) -> [{1,522001},{2,522103},{3,522203},{4,522303},{5,522403}];
get_skills({30511, 12}) -> [{1,522001},{2,522103},{3,522203},{4,522303},{5,522403}];
get_skills({30511, 13}) -> [{1,522001},{2,522103},{3,522203},{4,522303},{5,522403}];
get_skills({30512, 5}) -> [{1,527001},{2,527101},{3,527201},{4,527301},{5,527401}];
get_skills({30512, 6}) -> [{1,527001},{2,527102},{3,527202},{4,527302},{5,527402}];
get_skills({30512, 7}) -> [{1,527001},{2,527103},{3,527202},{4,527302},{5,527402}];
get_skills({30512, 8}) -> [{1,527001},{2,527103},{3,527203},{4,527302},{5,527402}];
get_skills({30512, 9}) -> [{1,527001},{2,527103},{3,527203},{4,527303},{5,527402}];
get_skills({30512, 10}) -> [{1,527001},{2,527103},{3,527203},{4,527303},{5,527403}];
get_skills({30512, 11}) -> [{1,527001},{2,527103},{3,527203},{4,527303},{5,527403}];
get_skills({30512, 12}) -> [{1,527001},{2,527103},{3,527203},{4,527303},{5,527403}];
get_skills({30512, 13}) -> [{1,527001},{2,527103},{3,527203},{4,527303},{5,527403}];
get_skills({40301, 3}) -> [{1,281001},{2,281101},{3,281201}];
get_skills({40401, 4}) -> [{1,228001},{2,228101},{3,228201},{4,228301}];
get_skills({40401, 5}) -> [{1,228001},{2,228101},{3,228201},{4,228301}];
get_skills({40402, 4}) -> [{1,245001},{2,245101},{3,245201},{4,245301}];
get_skills({40402, 5}) -> [{1,245001},{2,245101},{3,245201},{4,245301}];
get_skills({40403, 4}) -> [{1,204001},{2,204101},{3,204201},{4,204301}];
get_skills({40403, 5}) -> [{1,204001},{2,204101},{3,204201},{4,204301}];
get_skills({40404, 4}) -> [{1,257001},{2,257101},{3,257201},{4,257301}];
get_skills({40404, 5}) -> [{1,257001},{2,257101},{3,257201},{4,257301}];
get_skills({40501, 5}) -> [{1,250001},{2,250101},{3,250201},{4,250301}];
get_skills({40501, 6}) -> [{1,250001},{2,250102},{3,250202},{4,250302}];
get_skills({40501, 7}) -> [{1,250001},{2,250103},{3,250202},{4,250302}];
get_skills({40501, 8}) -> [{1,250001},{2,250103},{3,250203},{4,250302}];
get_skills({40501, 9}) -> [{1,250001},{2,250103},{3,250203},{4,250303}];
get_skills({40502, 5}) -> [{1,152001},{2,152101},{3,152201},{4,152301},{5,152401}];
get_skills({40502, 6}) -> [{1,152001},{2,152102},{3,152202},{4,152302},{5,152402}];
get_skills({40502, 7}) -> [{1,152001},{2,152103},{3,152202},{4,152302},{5,152402}];
get_skills({40502, 8}) -> [{1,152001},{2,152103},{3,152203},{4,152302},{5,152402}];
get_skills({40502, 9}) -> [{1,152001},{2,152103},{3,152203},{4,152303},{5,152402}];
get_skills({40502, 10}) -> [{1,152001},{2,152103},{3,152203},{4,152303},{5,152403}];
get_skills({40502, 11}) -> [{1,152001},{2,152103},{3,152203},{4,152303},{5,152403}];
get_skills({40502, 12}) -> [{1,152001},{2,152103},{3,152203},{4,152303},{5,152403}];
get_skills({40502, 13}) -> [{1,152001},{2,152103},{3,152203},{4,152303},{5,152403}];
get_skills({40503, 5}) -> [{1,256001},{2,256101},{3,256201},{4,256301},{5,256401}];
get_skills({40503, 6}) -> [{1,256001},{2,256102},{3,256202},{4,256302},{5,256402}];
get_skills({40503, 7}) -> [{1,256001},{2,256103},{3,256202},{4,256302},{5,256402}];
get_skills({40503, 8}) -> [{1,256001},{2,256103},{3,256203},{4,256302},{5,256402}];
get_skills({40503, 9}) -> [{1,256001},{2,256103},{3,256203},{4,256303},{5,256402}];
get_skills({40503, 10}) -> [{1,256001},{2,256103},{3,256203},{4,256303},{5,256403}];
get_skills({40503, 11}) -> [{1,256001},{2,256103},{3,256203},{4,256303},{5,256403}];
get_skills({40503, 12}) -> [{1,256001},{2,256103},{3,256203},{4,256303},{5,256403}];
get_skills({40503, 13}) -> [{1,256001},{2,256103},{3,256203},{4,256303},{5,256403}];
get_skills({40504, 5}) -> [{1,510001},{2,510101},{3,510201},{4,510301},{5,510401}];
get_skills({40504, 6}) -> [{1,510001},{2,510102},{3,510202},{4,510302},{5,510402}];
get_skills({40504, 7}) -> [{1,510001},{2,510103},{3,510202},{4,510302},{5,510402}];
get_skills({40504, 8}) -> [{1,510001},{2,510103},{3,510203},{4,510302},{5,510402}];
get_skills({40504, 9}) -> [{1,510001},{2,510103},{3,510203},{4,510303},{5,510402}];
get_skills({40504, 10}) -> [{1,510001},{2,510103},{3,510203},{4,510303},{5,510403}];
get_skills({40504, 11}) -> [{1,510001},{2,510103},{3,510203},{4,510303},{5,510403}];
get_skills({40504, 12}) -> [{1,510001},{2,510103},{3,510203},{4,510303},{5,510403}];
get_skills({40504, 13}) -> [{1,510001},{2,510103},{3,510203},{4,510303},{5,510403}];
get_skills({40505, 5}) -> [{1,241001},{2,241101},{3,241201},{4,241401}];
get_skills({40505, 6}) -> [{1,241001},{2,241102},{3,241202},{4,241402}];
get_skills({40505, 7}) -> [{1,241001},{2,241103},{3,241202},{4,241402}];
get_skills({40505, 8}) -> [{1,241001},{2,241103},{3,241203},{4,241402}];
get_skills({40505, 9}) -> [{1,241001},{2,241103},{3,241203},{4,241403}];
get_skills({40506, 5}) -> [{1,249001},{2,249101},{3,249201},{4,249301},{5,249401}];
get_skills({40506, 6}) -> [{1,249001},{2,249102},{3,249202},{4,249302},{5,249402}];
get_skills({40506, 7}) -> [{1,249001},{2,249103},{3,249202},{4,249302},{5,249402}];
get_skills({40506, 8}) -> [{1,249001},{2,249103},{3,249203},{4,249302},{5,249402}];
get_skills({40506, 9}) -> [{1,249001},{2,249103},{3,249203},{4,249303},{5,249402}];
get_skills({40506, 10}) -> [{1,249001},{2,249103},{3,249203},{4,249303},{5,249403}];
get_skills({40506, 11}) -> [{1,249001},{2,249103},{3,249203},{4,249303},{5,249403}];
get_skills({40506, 12}) -> [{1,249001},{2,249103},{3,249203},{4,249303},{5,249403}];
get_skills({40506, 13}) -> [{1,249001},{2,249103},{3,249203},{4,249303},{5,249403}];
get_skills({40507, 5}) -> [{1,508001},{2,508101},{3,508201},{4,508301},{5,508401}];
get_skills({40507, 6}) -> [{1,508001},{2,508102},{3,508202},{4,508302},{5,508402}];
get_skills({40507, 7}) -> [{1,508001},{2,508103},{3,508202},{4,508302},{5,508402}];
get_skills({40507, 8}) -> [{1,508001},{2,508103},{3,508203},{4,508302},{5,508402}];
get_skills({40507, 9}) -> [{1,508001},{2,508103},{3,508203},{4,508303},{5,508402}];
get_skills({40507, 10}) -> [{1,508001},{2,508103},{3,508203},{4,508303},{5,508403}];
get_skills({40507, 11}) -> [{1,508001},{2,508103},{3,508203},{4,508303},{5,508403}];
get_skills({40507, 12}) -> [{1,508001},{2,508103},{3,508203},{4,508303},{5,508403}];
get_skills({40507, 13}) -> [{1,508001},{2,508103},{3,508203},{4,508303},{5,508403}];
get_skills({40508, 5}) -> [{1,514001},{2,514101},{3,514201},{4,514301},{5,514401}];
get_skills({40508, 6}) -> [{1,514001},{2,514102},{3,514202},{4,514302},{5,514402}];
get_skills({40508, 7}) -> [{1,514001},{2,514103},{3,514202},{4,514302},{5,514402}];
get_skills({40508, 8}) -> [{1,514001},{2,514103},{3,514203},{4,514302},{5,514402}];
get_skills({40508, 9}) -> [{1,514001},{2,514103},{3,514203},{4,514303},{5,514402}];
get_skills({40508, 10}) -> [{1,514001},{2,514103},{3,514203},{4,514303},{5,514403}];
get_skills({40508, 11}) -> [{1,514001},{2,514103},{3,514203},{4,514303},{5,514403}];
get_skills({40508, 12}) -> [{1,514001},{2,514103},{3,514203},{4,514303},{5,514403}];
get_skills({40508, 13}) -> [{1,514001},{2,514103},{3,514203},{4,514303},{5,514403}];
get_skills({40509, 5}) -> [{1,519001},{2,519101},{3,519201},{4,519301},{5,519401}];
get_skills({40509, 6}) -> [{1,519001},{2,519102},{3,519202},{4,519302},{5,519402}];
get_skills({40509, 7}) -> [{1,519001},{2,519103},{3,519202},{4,519302},{5,519402}];
get_skills({40509, 8}) -> [{1,519001},{2,519103},{3,519203},{4,519302},{5,519402}];
get_skills({40509, 9}) -> [{1,519001},{2,519103},{3,519203},{4,519303},{5,519402}];
get_skills({40509, 10}) -> [{1,519001},{2,519103},{3,519203},{4,519303},{5,519403}];
get_skills({40509, 11}) -> [{1,519001},{2,519103},{3,519203},{4,519303},{5,519403}];
get_skills({40509, 12}) -> [{1,519001},{2,519103},{3,519203},{4,519303},{5,519403}];
get_skills({40509, 13}) -> [{1,519001},{2,519103},{3,519203},{4,519303},{5,519403}];
get_skills({40510, 5}) -> [{1,525001},{2,525101},{3,525201},{4,525301},{5,525401}];
get_skills({40510, 6}) -> [{1,525001},{2,525102},{3,525202},{4,525302},{5,525402}];
get_skills({40510, 7}) -> [{1,525001},{2,525103},{3,525202},{4,525302},{5,525402}];
get_skills({40510, 8}) -> [{1,525001},{2,525103},{3,525203},{4,525302},{5,525402}];
get_skills({40510, 9}) -> [{1,525001},{2,525103},{3,525203},{4,525303},{5,525402}];
get_skills({40510, 10}) -> [{1,525001},{2,525103},{3,525203},{4,525303},{5,525403}];
get_skills({40510, 11}) -> [{1,525001},{2,525103},{3,525203},{4,525303},{5,525403}];
get_skills({40510, 12}) -> [{1,525001},{2,525103},{3,525203},{4,525303},{5,525403}];
get_skills({40510, 13}) -> [{1,525001},{2,525103},{3,525203},{4,525303},{5,525403}];
get_skills({50301, 3}) -> [{1,282001},{2,282101},{3,282201}];
get_skills({50401, 4}) -> [{1,283001},{2,283101},{3,283201},{4,283301}];
get_skills({50401, 5}) -> [{1,283001},{2,283101},{3,283201},{4,283301}];
get_skills({50402, 4}) -> [{1,252001},{2,252101},{3,252201},{4,252301}];
get_skills({50402, 5}) -> [{1,252001},{2,252101},{3,252201},{4,252301}];
get_skills({50403, 4}) -> [{1,285001},{2,285101},{3,285201},{4,285301}];
get_skills({50403, 5}) -> [{1,285001},{2,285101},{3,285201},{4,285301}];
get_skills({50404, 4}) -> [{1,286001},{2,286101},{3,286201},{4,286301}];
get_skills({50404, 5}) -> [{1,286001},{2,286101},{3,286201},{4,286301}];
get_skills({50501, 5}) -> [{1,227001},{2,227101},{3,227201},{4,227301}];
get_skills({50501, 6}) -> [{1,227001},{2,227102},{3,227202},{4,227302}];
get_skills({50501, 7}) -> [{1,227001},{2,227103},{3,227202},{4,227302}];
get_skills({50501, 8}) -> [{1,227001},{2,227103},{3,227203},{4,227302}];
get_skills({50501, 9}) -> [{1,227001},{2,227103},{3,227203},{4,227303}];
get_skills({50502, 5}) -> [{1,214001},{2,214101},{3,214201},{4,214301},{5,214401}];
get_skills({50502, 6}) -> [{1,214001},{2,214102},{3,214202},{4,214302},{5,214402}];
get_skills({50502, 7}) -> [{1,214001},{2,214103},{3,214202},{4,214302},{5,214402}];
get_skills({50502, 8}) -> [{1,214001},{2,214103},{3,214203},{4,214302},{5,214402}];
get_skills({50502, 9}) -> [{1,214001},{2,214103},{3,214203},{4,214303},{5,214402}];
get_skills({50502, 10}) -> [{1,214001},{2,214103},{3,214203},{4,214303},{5,214403}];
get_skills({50502, 11}) -> [{1,214001},{2,214103},{3,214203},{4,214303},{5,214403}];
get_skills({50502, 12}) -> [{1,214001},{2,214103},{3,214203},{4,214303},{5,214403}];
get_skills({50502, 13}) -> [{1,214001},{2,214103},{3,214203},{4,214303},{5,214403}];
get_skills({50503, 5}) -> [{1,511001},{2,511101},{3,511201},{4,511301},{5,511401}];
get_skills({50503, 6}) -> [{1,511001},{2,511102},{3,511202},{4,511302},{5,511402}];
get_skills({50503, 7}) -> [{1,511001},{2,511103},{3,511202},{4,511302},{5,511402}];
get_skills({50503, 8}) -> [{1,511001},{2,511103},{3,511203},{4,511302},{5,511402}];
get_skills({50503, 9}) -> [{1,511001},{2,511103},{3,511203},{4,511303},{5,511402}];
get_skills({50503, 10}) -> [{1,511001},{2,511103},{3,511203},{4,511303},{5,511403}];
get_skills({50503, 11}) -> [{1,511001},{2,511103},{3,511203},{4,511303},{5,511403}];
get_skills({50503, 12}) -> [{1,511001},{2,511103},{3,511203},{4,511303},{5,511403}];
get_skills({50503, 13}) -> [{1,511001},{2,511103},{3,511203},{4,511303},{5,511403}];
get_skills({50504, 5}) -> [{1,153001},{2,153101},{3,153201},{4,153301},{5,153401}];
get_skills({50504, 6}) -> [{1,153001},{2,153102},{3,153202},{4,153302},{5,153402}];
get_skills({50504, 7}) -> [{1,153001},{2,153103},{3,153202},{4,153302},{5,153402}];
get_skills({50504, 8}) -> [{1,153001},{2,153103},{3,153203},{4,153302},{5,153402}];
get_skills({50504, 9}) -> [{1,153001},{2,153103},{3,153203},{4,153303},{5,153402}];
get_skills({50504, 10}) -> [{1,153001},{2,153103},{3,153203},{4,153303},{5,153403}];
get_skills({50504, 11}) -> [{1,153001},{2,153103},{3,153203},{4,153303},{5,153403}];
get_skills({50504, 12}) -> [{1,153001},{2,153103},{3,153203},{4,153303},{5,153403}];
get_skills({50504, 13}) -> [{1,153001},{2,153103},{3,153203},{4,153303},{5,153403}];
get_skills({50505, 5}) -> [{1,251001},{2,251101},{3,251201},{4,251301},{5,251401}];
get_skills({50505, 6}) -> [{1,251001},{2,251102},{3,251202},{4,251302},{5,251402}];
get_skills({50505, 7}) -> [{1,251001},{2,251103},{3,251202},{4,251302},{5,251402}];
get_skills({50505, 8}) -> [{1,251001},{2,251103},{3,251203},{4,251302},{5,251402}];
get_skills({50505, 9}) -> [{1,251001},{2,251103},{3,251203},{4,251303},{5,251402}];
get_skills({50505, 10}) -> [{1,251001},{2,251103},{3,251203},{4,251303},{5,251403}];
get_skills({50505, 11}) -> [{1,251001},{2,251103},{3,251203},{4,251303},{5,251403}];
get_skills({50505, 12}) -> [{1,251001},{2,251103},{3,251203},{4,251303},{5,251403}];
get_skills({50505, 13}) -> [{1,251001},{2,251103},{3,251203},{4,251303},{5,251403}];
get_skills({50506, 5}) -> [{1,222001},{2,222101},{3,222201},{4,222301}];
get_skills({50506, 6}) -> [{1,222001},{2,222102},{3,222202},{4,222302}];
get_skills({50506, 7}) -> [{1,222001},{2,222103},{3,222202},{4,222302}];
get_skills({50506, 8}) -> [{1,222001},{2,222103},{3,222203},{4,222302}];
get_skills({50506, 9}) -> [{1,222001},{2,222103},{3,222203},{4,222303}];
get_skills({50507, 5}) -> [{1,505001},{2,505101},{3,505201},{4,505301},{5,505401}];
get_skills({50507, 6}) -> [{1,505001},{2,505102},{3,505202},{4,505302},{5,505402}];
get_skills({50507, 7}) -> [{1,505001},{2,505103},{3,505202},{4,505302},{5,505402}];
get_skills({50507, 8}) -> [{1,505001},{2,505103},{3,505203},{4,505302},{5,505402}];
get_skills({50507, 9}) -> [{1,505001},{2,505103},{3,505203},{4,505303},{5,505402}];
get_skills({50507, 10}) -> [{1,505001},{2,505103},{3,505203},{4,505303},{5,505403}];
get_skills({50507, 11}) -> [{1,505001},{2,505103},{3,505203},{4,505303},{5,505403}];
get_skills({50507, 12}) -> [{1,505001},{2,505103},{3,505203},{4,505303},{5,505403}];
get_skills({50507, 13}) -> [{1,505001},{2,505103},{3,505203},{4,505303},{5,505403}];
get_skills({50508, 5}) -> [{1,516001},{2,516101},{3,516201},{4,516301},{5,516401}];
get_skills({50508, 6}) -> [{1,516001},{2,516102},{3,516202},{4,516302},{5,516402}];
get_skills({50508, 7}) -> [{1,516001},{2,516103},{3,516202},{4,516302},{5,516402}];
get_skills({50508, 8}) -> [{1,516001},{2,516103},{3,516203},{4,516302},{5,516402}];
get_skills({50508, 9}) -> [{1,516001},{2,516103},{3,516203},{4,516303},{5,516402}];
get_skills({50508, 10}) -> [{1,516001},{2,516103},{3,516203},{4,516303},{5,516403}];
get_skills({50508, 11}) -> [{1,516001},{2,516103},{3,516203},{4,516303},{5,516403}];
get_skills({50508, 12}) -> [{1,516001},{2,516103},{3,516203},{4,516303},{5,516403}];
get_skills({50508, 13}) -> [{1,516001},{2,516103},{3,516203},{4,516303},{5,516403}];
get_skills({50509, 5}) -> [{1,521001},{2,521101},{3,521201},{4,521301},{5,521401}];
get_skills({50509, 6}) -> [{1,521001},{2,521102},{3,521202},{4,521302},{5,521402}];
get_skills({50509, 7}) -> [{1,521001},{2,521103},{3,521202},{4,521302},{5,521402}];
get_skills({50509, 8}) -> [{1,521001},{2,521103},{3,521203},{4,521302},{5,521402}];
get_skills({50509, 9}) -> [{1,521001},{2,521103},{3,521203},{4,521303},{5,521402}];
get_skills({50509, 10}) -> [{1,521001},{2,521103},{3,521203},{4,521303},{5,521403}];
get_skills({50509, 11}) -> [{1,521001},{2,521103},{3,521203},{4,521303},{5,521403}];
get_skills({50509, 12}) -> [{1,521001},{2,521103},{3,521203},{4,521303},{5,521403}];
get_skills({50509, 13}) -> [{1,521001},{2,521103},{3,521203},{4,521303},{5,521403}];
get_skills({50510, 5}) -> [{1,524001},{2,524101},{3,524201},{4,524301},{5,524401}];
get_skills({50510, 6}) -> [{1,524001},{2,524102},{3,524202},{4,524302},{5,524402}];
get_skills({50510, 7}) -> [{1,524001},{2,524103},{3,524202},{4,524302},{5,524402}];
get_skills({50510, 8}) -> [{1,524001},{2,524103},{3,524203},{4,524302},{5,524402}];
get_skills({50510, 9}) -> [{1,524001},{2,524103},{3,524203},{4,524303},{5,524402}];
get_skills({50510, 10}) -> [{1,524001},{2,524103},{3,524203},{4,524303},{5,524403}];
get_skills({50510, 11}) -> [{1,524001},{2,524103},{3,524203},{4,524303},{5,524403}];
get_skills({50510, 12}) -> [{1,524001},{2,524103},{3,524203},{4,524303},{5,524403}];
get_skills({50510, 13}) -> [{1,524001},{2,524103},{3,524203},{4,524303},{5,524403}];
get_skills(_Info)-> ?ERR("get_skills_data_not_exist===>~w", [_Info]), undefined.

get_star_max_lev({10101, 1}) -> 40;
get_star_max_lev({10201, 2}) -> 50;
get_star_max_lev({10202, 2}) -> 50;
get_star_max_lev({10301, 3}) -> 60;
get_star_max_lev({10302, 3}) -> 60;
get_star_max_lev({10303, 3}) -> 60;
get_star_max_lev({10304, 3}) -> 60;
get_star_max_lev({10305, 3}) -> 60;
get_star_max_lev({10401, 4}) -> 80;
get_star_max_lev({10401, 5}) -> 100;
get_star_max_lev({10402, 4}) -> 80;
get_star_max_lev({10402, 5}) -> 100;
get_star_max_lev({10403, 4}) -> 80;
get_star_max_lev({10403, 5}) -> 100;
get_star_max_lev({10404, 4}) -> 80;
get_star_max_lev({10404, 5}) -> 100;
get_star_max_lev({10405, 4}) -> 80;
get_star_max_lev({10405, 5}) -> 100;
get_star_max_lev({10501, 5}) -> 100;
get_star_max_lev({10501, 6}) -> 145;
get_star_max_lev({10501, 7}) -> 165;
get_star_max_lev({10501, 8}) -> 185;
get_star_max_lev({10501, 9}) -> 205;
get_star_max_lev({10501, 10}) -> 255;
get_star_max_lev({10501, 11}) -> 280;
get_star_max_lev({10501, 12}) -> 310;
get_star_max_lev({10501, 13}) -> 340;
get_star_max_lev({10502, 5}) -> 100;
get_star_max_lev({10502, 6}) -> 145;
get_star_max_lev({10502, 7}) -> 165;
get_star_max_lev({10502, 8}) -> 185;
get_star_max_lev({10502, 9}) -> 205;
get_star_max_lev({10502, 10}) -> 255;
get_star_max_lev({10502, 11}) -> 280;
get_star_max_lev({10502, 12}) -> 310;
get_star_max_lev({10502, 13}) -> 340;
get_star_max_lev({10503, 5}) -> 100;
get_star_max_lev({10503, 6}) -> 145;
get_star_max_lev({10503, 7}) -> 165;
get_star_max_lev({10503, 8}) -> 185;
get_star_max_lev({10503, 9}) -> 205;
get_star_max_lev({10503, 10}) -> 255;
get_star_max_lev({10503, 11}) -> 280;
get_star_max_lev({10503, 12}) -> 310;
get_star_max_lev({10503, 13}) -> 340;
get_star_max_lev({10504, 5}) -> 100;
get_star_max_lev({10504, 6}) -> 145;
get_star_max_lev({10504, 7}) -> 165;
get_star_max_lev({10504, 8}) -> 185;
get_star_max_lev({10504, 9}) -> 205;
get_star_max_lev({10504, 10}) -> 255;
get_star_max_lev({10504, 11}) -> 280;
get_star_max_lev({10504, 12}) -> 310;
get_star_max_lev({10504, 13}) -> 340;
get_star_max_lev({10505, 5}) -> 100;
get_star_max_lev({10505, 6}) -> 145;
get_star_max_lev({10505, 7}) -> 165;
get_star_max_lev({10505, 8}) -> 185;
get_star_max_lev({10505, 9}) -> 205;
get_star_max_lev({10505, 10}) -> 255;
get_star_max_lev({10505, 11}) -> 280;
get_star_max_lev({10505, 12}) -> 310;
get_star_max_lev({10505, 13}) -> 340;
get_star_max_lev({10506, 5}) -> 100;
get_star_max_lev({10506, 6}) -> 145;
get_star_max_lev({10506, 7}) -> 165;
get_star_max_lev({10506, 8}) -> 185;
get_star_max_lev({10506, 9}) -> 205;
get_star_max_lev({10507, 5}) -> 100;
get_star_max_lev({10507, 6}) -> 145;
get_star_max_lev({10507, 7}) -> 165;
get_star_max_lev({10507, 8}) -> 185;
get_star_max_lev({10507, 9}) -> 205;
get_star_max_lev({10507, 10}) -> 255;
get_star_max_lev({10507, 11}) -> 280;
get_star_max_lev({10507, 12}) -> 310;
get_star_max_lev({10507, 13}) -> 340;
get_star_max_lev({10508, 5}) -> 100;
get_star_max_lev({10508, 6}) -> 145;
get_star_max_lev({10508, 7}) -> 165;
get_star_max_lev({10508, 8}) -> 185;
get_star_max_lev({10508, 9}) -> 205;
get_star_max_lev({10509, 5}) -> 100;
get_star_max_lev({10509, 6}) -> 145;
get_star_max_lev({10509, 7}) -> 165;
get_star_max_lev({10509, 8}) -> 185;
get_star_max_lev({10509, 9}) -> 205;
get_star_max_lev({10510, 5}) -> 100;
get_star_max_lev({10510, 6}) -> 145;
get_star_max_lev({10510, 7}) -> 165;
get_star_max_lev({10510, 8}) -> 185;
get_star_max_lev({10510, 9}) -> 205;
get_star_max_lev({10510, 10}) -> 255;
get_star_max_lev({10510, 11}) -> 280;
get_star_max_lev({10510, 12}) -> 310;
get_star_max_lev({10510, 13}) -> 340;
get_star_max_lev({10511, 5}) -> 100;
get_star_max_lev({10511, 6}) -> 145;
get_star_max_lev({10511, 7}) -> 165;
get_star_max_lev({10511, 8}) -> 185;
get_star_max_lev({10511, 9}) -> 205;
get_star_max_lev({10511, 10}) -> 255;
get_star_max_lev({10511, 11}) -> 280;
get_star_max_lev({10511, 12}) -> 310;
get_star_max_lev({10511, 13}) -> 340;
get_star_max_lev({10512, 5}) -> 100;
get_star_max_lev({10512, 6}) -> 145;
get_star_max_lev({10512, 7}) -> 165;
get_star_max_lev({10512, 8}) -> 185;
get_star_max_lev({10512, 9}) -> 205;
get_star_max_lev({10512, 10}) -> 255;
get_star_max_lev({10512, 11}) -> 280;
get_star_max_lev({10512, 12}) -> 310;
get_star_max_lev({10512, 13}) -> 340;
get_star_max_lev({20101, 1}) -> 40;
get_star_max_lev({20201, 2}) -> 50;
get_star_max_lev({20202, 2}) -> 50;
get_star_max_lev({20301, 3}) -> 60;
get_star_max_lev({20302, 3}) -> 60;
get_star_max_lev({20303, 3}) -> 60;
get_star_max_lev({20304, 3}) -> 60;
get_star_max_lev({20305, 3}) -> 60;
get_star_max_lev({20401, 4}) -> 80;
get_star_max_lev({20401, 5}) -> 100;
get_star_max_lev({20402, 4}) -> 80;
get_star_max_lev({20402, 5}) -> 100;
get_star_max_lev({20403, 4}) -> 80;
get_star_max_lev({20403, 5}) -> 100;
get_star_max_lev({20404, 4}) -> 80;
get_star_max_lev({20404, 5}) -> 100;
get_star_max_lev({20405, 4}) -> 80;
get_star_max_lev({20405, 5}) -> 100;
get_star_max_lev({20501, 5}) -> 100;
get_star_max_lev({20501, 6}) -> 145;
get_star_max_lev({20501, 7}) -> 165;
get_star_max_lev({20501, 8}) -> 185;
get_star_max_lev({20501, 9}) -> 205;
get_star_max_lev({20501, 10}) -> 255;
get_star_max_lev({20501, 11}) -> 280;
get_star_max_lev({20501, 12}) -> 310;
get_star_max_lev({20501, 13}) -> 340;
get_star_max_lev({20502, 5}) -> 100;
get_star_max_lev({20502, 6}) -> 145;
get_star_max_lev({20502, 7}) -> 165;
get_star_max_lev({20502, 8}) -> 185;
get_star_max_lev({20502, 9}) -> 205;
get_star_max_lev({20502, 10}) -> 255;
get_star_max_lev({20502, 11}) -> 280;
get_star_max_lev({20502, 12}) -> 310;
get_star_max_lev({20502, 13}) -> 340;
get_star_max_lev({20503, 5}) -> 100;
get_star_max_lev({20503, 6}) -> 145;
get_star_max_lev({20503, 7}) -> 165;
get_star_max_lev({20503, 8}) -> 185;
get_star_max_lev({20503, 9}) -> 205;
get_star_max_lev({20504, 5}) -> 100;
get_star_max_lev({20504, 6}) -> 145;
get_star_max_lev({20504, 7}) -> 165;
get_star_max_lev({20504, 8}) -> 185;
get_star_max_lev({20504, 9}) -> 205;
get_star_max_lev({20504, 10}) -> 255;
get_star_max_lev({20504, 11}) -> 280;
get_star_max_lev({20504, 12}) -> 310;
get_star_max_lev({20504, 13}) -> 340;
get_star_max_lev({20505, 5}) -> 100;
get_star_max_lev({20505, 6}) -> 145;
get_star_max_lev({20505, 7}) -> 165;
get_star_max_lev({20505, 8}) -> 185;
get_star_max_lev({20505, 9}) -> 205;
get_star_max_lev({20505, 10}) -> 255;
get_star_max_lev({20505, 11}) -> 280;
get_star_max_lev({20505, 12}) -> 310;
get_star_max_lev({20505, 13}) -> 340;
get_star_max_lev({20506, 5}) -> 100;
get_star_max_lev({20506, 6}) -> 145;
get_star_max_lev({20506, 7}) -> 165;
get_star_max_lev({20506, 8}) -> 185;
get_star_max_lev({20506, 9}) -> 205;
get_star_max_lev({20507, 5}) -> 100;
get_star_max_lev({20507, 6}) -> 145;
get_star_max_lev({20507, 7}) -> 165;
get_star_max_lev({20507, 8}) -> 185;
get_star_max_lev({20507, 9}) -> 205;
get_star_max_lev({20507, 10}) -> 255;
get_star_max_lev({20507, 11}) -> 280;
get_star_max_lev({20507, 12}) -> 310;
get_star_max_lev({20507, 13}) -> 340;
get_star_max_lev({20508, 5}) -> 100;
get_star_max_lev({20508, 6}) -> 145;
get_star_max_lev({20508, 7}) -> 165;
get_star_max_lev({20508, 8}) -> 185;
get_star_max_lev({20508, 9}) -> 205;
get_star_max_lev({20508, 10}) -> 255;
get_star_max_lev({20508, 11}) -> 280;
get_star_max_lev({20508, 12}) -> 310;
get_star_max_lev({20508, 13}) -> 340;
get_star_max_lev({20509, 5}) -> 100;
get_star_max_lev({20509, 6}) -> 145;
get_star_max_lev({20509, 7}) -> 165;
get_star_max_lev({20509, 8}) -> 185;
get_star_max_lev({20509, 9}) -> 205;
get_star_max_lev({20509, 10}) -> 255;
get_star_max_lev({20509, 11}) -> 280;
get_star_max_lev({20509, 12}) -> 310;
get_star_max_lev({20509, 13}) -> 340;
get_star_max_lev({20510, 5}) -> 100;
get_star_max_lev({20510, 6}) -> 145;
get_star_max_lev({20510, 7}) -> 165;
get_star_max_lev({20510, 8}) -> 185;
get_star_max_lev({20510, 9}) -> 205;
get_star_max_lev({20510, 10}) -> 255;
get_star_max_lev({20510, 11}) -> 280;
get_star_max_lev({20510, 12}) -> 310;
get_star_max_lev({20510, 13}) -> 340;
get_star_max_lev({20511, 5}) -> 100;
get_star_max_lev({20511, 6}) -> 145;
get_star_max_lev({20511, 7}) -> 165;
get_star_max_lev({20511, 8}) -> 185;
get_star_max_lev({20511, 9}) -> 205;
get_star_max_lev({20511, 10}) -> 255;
get_star_max_lev({20511, 11}) -> 280;
get_star_max_lev({20511, 12}) -> 310;
get_star_max_lev({20511, 13}) -> 340;
get_star_max_lev({20512, 5}) -> 100;
get_star_max_lev({20512, 6}) -> 145;
get_star_max_lev({20512, 7}) -> 165;
get_star_max_lev({20512, 8}) -> 185;
get_star_max_lev({20512, 9}) -> 205;
get_star_max_lev({20512, 10}) -> 255;
get_star_max_lev({20512, 11}) -> 280;
get_star_max_lev({20512, 12}) -> 310;
get_star_max_lev({20512, 13}) -> 340;
get_star_max_lev({30101, 1}) -> 40;
get_star_max_lev({30201, 2}) -> 50;
get_star_max_lev({30202, 2}) -> 50;
get_star_max_lev({30301, 3}) -> 60;
get_star_max_lev({30302, 3}) -> 60;
get_star_max_lev({30303, 3}) -> 60;
get_star_max_lev({30304, 3}) -> 60;
get_star_max_lev({30305, 3}) -> 60;
get_star_max_lev({30401, 4}) -> 80;
get_star_max_lev({30401, 5}) -> 100;
get_star_max_lev({30402, 4}) -> 80;
get_star_max_lev({30402, 5}) -> 100;
get_star_max_lev({30402, 6}) -> 145;
get_star_max_lev({30402, 7}) -> 165;
get_star_max_lev({30402, 8}) -> 185;
get_star_max_lev({30402, 9}) -> 205;
get_star_max_lev({30403, 4}) -> 80;
get_star_max_lev({30403, 5}) -> 100;
get_star_max_lev({30404, 4}) -> 80;
get_star_max_lev({30404, 5}) -> 100;
get_star_max_lev({30405, 4}) -> 80;
get_star_max_lev({30405, 5}) -> 100;
get_star_max_lev({30501, 5}) -> 100;
get_star_max_lev({30501, 6}) -> 145;
get_star_max_lev({30501, 7}) -> 165;
get_star_max_lev({30501, 8}) -> 185;
get_star_max_lev({30501, 9}) -> 205;
get_star_max_lev({30501, 10}) -> 255;
get_star_max_lev({30501, 11}) -> 280;
get_star_max_lev({30501, 12}) -> 310;
get_star_max_lev({30501, 13}) -> 340;
get_star_max_lev({30502, 5}) -> 100;
get_star_max_lev({30502, 6}) -> 145;
get_star_max_lev({30502, 7}) -> 165;
get_star_max_lev({30502, 8}) -> 185;
get_star_max_lev({30502, 9}) -> 205;
get_star_max_lev({30502, 10}) -> 255;
get_star_max_lev({30502, 11}) -> 280;
get_star_max_lev({30502, 12}) -> 310;
get_star_max_lev({30502, 13}) -> 340;
get_star_max_lev({30503, 5}) -> 100;
get_star_max_lev({30503, 6}) -> 145;
get_star_max_lev({30503, 7}) -> 165;
get_star_max_lev({30503, 8}) -> 185;
get_star_max_lev({30503, 9}) -> 205;
get_star_max_lev({30504, 5}) -> 100;
get_star_max_lev({30504, 6}) -> 145;
get_star_max_lev({30504, 7}) -> 165;
get_star_max_lev({30504, 8}) -> 185;
get_star_max_lev({30504, 9}) -> 205;
get_star_max_lev({30504, 10}) -> 255;
get_star_max_lev({30504, 11}) -> 280;
get_star_max_lev({30504, 12}) -> 310;
get_star_max_lev({30504, 13}) -> 340;
get_star_max_lev({30505, 5}) -> 100;
get_star_max_lev({30505, 6}) -> 145;
get_star_max_lev({30505, 7}) -> 165;
get_star_max_lev({30505, 8}) -> 185;
get_star_max_lev({30505, 9}) -> 205;
get_star_max_lev({30506, 5}) -> 100;
get_star_max_lev({30506, 6}) -> 145;
get_star_max_lev({30506, 7}) -> 165;
get_star_max_lev({30506, 8}) -> 185;
get_star_max_lev({30506, 9}) -> 205;
get_star_max_lev({30506, 10}) -> 255;
get_star_max_lev({30506, 11}) -> 280;
get_star_max_lev({30506, 12}) -> 310;
get_star_max_lev({30506, 13}) -> 340;
get_star_max_lev({30507, 5}) -> 100;
get_star_max_lev({30507, 6}) -> 145;
get_star_max_lev({30507, 7}) -> 165;
get_star_max_lev({30507, 8}) -> 185;
get_star_max_lev({30507, 9}) -> 205;
get_star_max_lev({30507, 10}) -> 255;
get_star_max_lev({30507, 11}) -> 280;
get_star_max_lev({30507, 12}) -> 310;
get_star_max_lev({30507, 13}) -> 340;
get_star_max_lev({30508, 5}) -> 100;
get_star_max_lev({30508, 6}) -> 145;
get_star_max_lev({30508, 7}) -> 165;
get_star_max_lev({30508, 8}) -> 185;
get_star_max_lev({30508, 9}) -> 205;
get_star_max_lev({30508, 10}) -> 255;
get_star_max_lev({30508, 11}) -> 280;
get_star_max_lev({30508, 12}) -> 310;
get_star_max_lev({30508, 13}) -> 340;
get_star_max_lev({30509, 5}) -> 100;
get_star_max_lev({30509, 6}) -> 145;
get_star_max_lev({30509, 7}) -> 165;
get_star_max_lev({30509, 8}) -> 185;
get_star_max_lev({30509, 9}) -> 205;
get_star_max_lev({30509, 10}) -> 255;
get_star_max_lev({30509, 11}) -> 280;
get_star_max_lev({30509, 12}) -> 310;
get_star_max_lev({30509, 13}) -> 340;
get_star_max_lev({30510, 5}) -> 100;
get_star_max_lev({30510, 6}) -> 145;
get_star_max_lev({30510, 7}) -> 165;
get_star_max_lev({30510, 8}) -> 185;
get_star_max_lev({30510, 9}) -> 205;
get_star_max_lev({30510, 10}) -> 255;
get_star_max_lev({30510, 11}) -> 280;
get_star_max_lev({30510, 12}) -> 310;
get_star_max_lev({30510, 13}) -> 340;
get_star_max_lev({30511, 5}) -> 100;
get_star_max_lev({30511, 6}) -> 145;
get_star_max_lev({30511, 7}) -> 165;
get_star_max_lev({30511, 8}) -> 185;
get_star_max_lev({30511, 9}) -> 205;
get_star_max_lev({30511, 10}) -> 255;
get_star_max_lev({30511, 11}) -> 280;
get_star_max_lev({30511, 12}) -> 310;
get_star_max_lev({30511, 13}) -> 340;
get_star_max_lev({30512, 5}) -> 100;
get_star_max_lev({30512, 6}) -> 145;
get_star_max_lev({30512, 7}) -> 165;
get_star_max_lev({30512, 8}) -> 185;
get_star_max_lev({30512, 9}) -> 205;
get_star_max_lev({30512, 10}) -> 255;
get_star_max_lev({30512, 11}) -> 280;
get_star_max_lev({30512, 12}) -> 310;
get_star_max_lev({30512, 13}) -> 340;
get_star_max_lev({40301, 3}) -> 60;
get_star_max_lev({40401, 4}) -> 80;
get_star_max_lev({40401, 5}) -> 100;
get_star_max_lev({40402, 4}) -> 80;
get_star_max_lev({40402, 5}) -> 100;
get_star_max_lev({40403, 4}) -> 80;
get_star_max_lev({40403, 5}) -> 100;
get_star_max_lev({40404, 4}) -> 80;
get_star_max_lev({40404, 5}) -> 100;
get_star_max_lev({40501, 5}) -> 100;
get_star_max_lev({40501, 6}) -> 145;
get_star_max_lev({40501, 7}) -> 165;
get_star_max_lev({40501, 8}) -> 185;
get_star_max_lev({40501, 9}) -> 205;
get_star_max_lev({40502, 5}) -> 100;
get_star_max_lev({40502, 6}) -> 145;
get_star_max_lev({40502, 7}) -> 165;
get_star_max_lev({40502, 8}) -> 185;
get_star_max_lev({40502, 9}) -> 205;
get_star_max_lev({40502, 10}) -> 255;
get_star_max_lev({40502, 11}) -> 280;
get_star_max_lev({40502, 12}) -> 310;
get_star_max_lev({40502, 13}) -> 340;
get_star_max_lev({40503, 5}) -> 100;
get_star_max_lev({40503, 6}) -> 145;
get_star_max_lev({40503, 7}) -> 165;
get_star_max_lev({40503, 8}) -> 185;
get_star_max_lev({40503, 9}) -> 205;
get_star_max_lev({40503, 10}) -> 255;
get_star_max_lev({40503, 11}) -> 280;
get_star_max_lev({40503, 12}) -> 310;
get_star_max_lev({40503, 13}) -> 340;
get_star_max_lev({40504, 5}) -> 100;
get_star_max_lev({40504, 6}) -> 145;
get_star_max_lev({40504, 7}) -> 165;
get_star_max_lev({40504, 8}) -> 185;
get_star_max_lev({40504, 9}) -> 205;
get_star_max_lev({40504, 10}) -> 255;
get_star_max_lev({40504, 11}) -> 280;
get_star_max_lev({40504, 12}) -> 310;
get_star_max_lev({40504, 13}) -> 340;
get_star_max_lev({40505, 5}) -> 100;
get_star_max_lev({40505, 6}) -> 145;
get_star_max_lev({40505, 7}) -> 165;
get_star_max_lev({40505, 8}) -> 185;
get_star_max_lev({40505, 9}) -> 205;
get_star_max_lev({40506, 5}) -> 100;
get_star_max_lev({40506, 6}) -> 145;
get_star_max_lev({40506, 7}) -> 165;
get_star_max_lev({40506, 8}) -> 185;
get_star_max_lev({40506, 9}) -> 205;
get_star_max_lev({40506, 10}) -> 255;
get_star_max_lev({40506, 11}) -> 280;
get_star_max_lev({40506, 12}) -> 310;
get_star_max_lev({40506, 13}) -> 340;
get_star_max_lev({40507, 5}) -> 100;
get_star_max_lev({40507, 6}) -> 145;
get_star_max_lev({40507, 7}) -> 165;
get_star_max_lev({40507, 8}) -> 185;
get_star_max_lev({40507, 9}) -> 205;
get_star_max_lev({40507, 10}) -> 255;
get_star_max_lev({40507, 11}) -> 280;
get_star_max_lev({40507, 12}) -> 310;
get_star_max_lev({40507, 13}) -> 340;
get_star_max_lev({40508, 5}) -> 100;
get_star_max_lev({40508, 6}) -> 145;
get_star_max_lev({40508, 7}) -> 165;
get_star_max_lev({40508, 8}) -> 185;
get_star_max_lev({40508, 9}) -> 205;
get_star_max_lev({40508, 10}) -> 255;
get_star_max_lev({40508, 11}) -> 280;
get_star_max_lev({40508, 12}) -> 310;
get_star_max_lev({40508, 13}) -> 340;
get_star_max_lev({40509, 5}) -> 100;
get_star_max_lev({40509, 6}) -> 145;
get_star_max_lev({40509, 7}) -> 165;
get_star_max_lev({40509, 8}) -> 185;
get_star_max_lev({40509, 9}) -> 205;
get_star_max_lev({40509, 10}) -> 255;
get_star_max_lev({40509, 11}) -> 280;
get_star_max_lev({40509, 12}) -> 310;
get_star_max_lev({40509, 13}) -> 340;
get_star_max_lev({40510, 5}) -> 100;
get_star_max_lev({40510, 6}) -> 145;
get_star_max_lev({40510, 7}) -> 165;
get_star_max_lev({40510, 8}) -> 185;
get_star_max_lev({40510, 9}) -> 205;
get_star_max_lev({40510, 10}) -> 255;
get_star_max_lev({40510, 11}) -> 280;
get_star_max_lev({40510, 12}) -> 310;
get_star_max_lev({40510, 13}) -> 340;
get_star_max_lev({50301, 3}) -> 60;
get_star_max_lev({50401, 4}) -> 80;
get_star_max_lev({50401, 5}) -> 100;
get_star_max_lev({50402, 4}) -> 80;
get_star_max_lev({50402, 5}) -> 100;
get_star_max_lev({50403, 4}) -> 80;
get_star_max_lev({50403, 5}) -> 100;
get_star_max_lev({50404, 4}) -> 80;
get_star_max_lev({50404, 5}) -> 100;
get_star_max_lev({50501, 5}) -> 100;
get_star_max_lev({50501, 6}) -> 145;
get_star_max_lev({50501, 7}) -> 165;
get_star_max_lev({50501, 8}) -> 185;
get_star_max_lev({50501, 9}) -> 205;
get_star_max_lev({50502, 5}) -> 100;
get_star_max_lev({50502, 6}) -> 145;
get_star_max_lev({50502, 7}) -> 165;
get_star_max_lev({50502, 8}) -> 185;
get_star_max_lev({50502, 9}) -> 205;
get_star_max_lev({50502, 10}) -> 255;
get_star_max_lev({50502, 11}) -> 280;
get_star_max_lev({50502, 12}) -> 310;
get_star_max_lev({50502, 13}) -> 340;
get_star_max_lev({50503, 5}) -> 100;
get_star_max_lev({50503, 6}) -> 145;
get_star_max_lev({50503, 7}) -> 165;
get_star_max_lev({50503, 8}) -> 185;
get_star_max_lev({50503, 9}) -> 205;
get_star_max_lev({50503, 10}) -> 255;
get_star_max_lev({50503, 11}) -> 280;
get_star_max_lev({50503, 12}) -> 310;
get_star_max_lev({50503, 13}) -> 340;
get_star_max_lev({50504, 5}) -> 100;
get_star_max_lev({50504, 6}) -> 145;
get_star_max_lev({50504, 7}) -> 165;
get_star_max_lev({50504, 8}) -> 185;
get_star_max_lev({50504, 9}) -> 205;
get_star_max_lev({50504, 10}) -> 255;
get_star_max_lev({50504, 11}) -> 280;
get_star_max_lev({50504, 12}) -> 310;
get_star_max_lev({50504, 13}) -> 340;
get_star_max_lev({50505, 5}) -> 100;
get_star_max_lev({50505, 6}) -> 145;
get_star_max_lev({50505, 7}) -> 165;
get_star_max_lev({50505, 8}) -> 185;
get_star_max_lev({50505, 9}) -> 205;
get_star_max_lev({50505, 10}) -> 255;
get_star_max_lev({50505, 11}) -> 280;
get_star_max_lev({50505, 12}) -> 310;
get_star_max_lev({50505, 13}) -> 340;
get_star_max_lev({50506, 5}) -> 100;
get_star_max_lev({50506, 6}) -> 145;
get_star_max_lev({50506, 7}) -> 165;
get_star_max_lev({50506, 8}) -> 185;
get_star_max_lev({50506, 9}) -> 205;
get_star_max_lev({50507, 5}) -> 100;
get_star_max_lev({50507, 6}) -> 145;
get_star_max_lev({50507, 7}) -> 165;
get_star_max_lev({50507, 8}) -> 185;
get_star_max_lev({50507, 9}) -> 205;
get_star_max_lev({50507, 10}) -> 255;
get_star_max_lev({50507, 11}) -> 280;
get_star_max_lev({50507, 12}) -> 310;
get_star_max_lev({50507, 13}) -> 340;
get_star_max_lev({50508, 5}) -> 100;
get_star_max_lev({50508, 6}) -> 145;
get_star_max_lev({50508, 7}) -> 165;
get_star_max_lev({50508, 8}) -> 185;
get_star_max_lev({50508, 9}) -> 205;
get_star_max_lev({50508, 10}) -> 255;
get_star_max_lev({50508, 11}) -> 280;
get_star_max_lev({50508, 12}) -> 310;
get_star_max_lev({50508, 13}) -> 340;
get_star_max_lev({50509, 5}) -> 100;
get_star_max_lev({50509, 6}) -> 145;
get_star_max_lev({50509, 7}) -> 165;
get_star_max_lev({50509, 8}) -> 185;
get_star_max_lev({50509, 9}) -> 205;
get_star_max_lev({50509, 10}) -> 255;
get_star_max_lev({50509, 11}) -> 280;
get_star_max_lev({50509, 12}) -> 310;
get_star_max_lev({50509, 13}) -> 340;
get_star_max_lev({50510, 5}) -> 100;
get_star_max_lev({50510, 6}) -> 145;
get_star_max_lev({50510, 7}) -> 165;
get_star_max_lev({50510, 8}) -> 185;
get_star_max_lev({50510, 9}) -> 205;
get_star_max_lev({50510, 10}) -> 255;
get_star_max_lev({50510, 11}) -> 280;
get_star_max_lev({50510, 12}) -> 310;
get_star_max_lev({50510, 13}) -> 340;
get_star_max_lev(_Info)-> ?ERR("get_star_max_lev_data_not_exist===>~w", [_Info]), undefined.

get_star_expend({10101, 1}) -> {[], [], []};
get_star_expend({10201, 2}) -> {[], [], []};
get_star_expend({10202, 2}) -> {[], [], []};
get_star_expend({10301, 3}) -> {[], [], []};
get_star_expend({10302, 3}) -> {[], [], []};
get_star_expend({10303, 3}) -> {[], [], []};
get_star_expend({10304, 3}) -> {[], [], []};
get_star_expend({10305, 3}) -> {[], [], []};
get_star_expend({10401, 4}) -> {[], [], []};
get_star_expend({10401, 5}) -> {[{10401,4,1}], [{10401,4,2}], [{1,4,5},{1,3,4}]};
get_star_expend({10402, 4}) -> {[], [], []};
get_star_expend({10402, 5}) -> {[{10402,4,1}], [{10402,4,2}], [{1,4,5},{1,3,4}]};
get_star_expend({10403, 4}) -> {[], [], []};
get_star_expend({10403, 5}) -> {[{10403,4,1}], [{10403,4,2}], [{1,4,5},{1,3,4}]};
get_star_expend({10404, 4}) -> {[], [], []};
get_star_expend({10404, 5}) -> {[{10404,4,1}], [{10404,4,2}], [{1,4,5},{1,3,4}]};
get_star_expend({10405, 4}) -> {[], [], []};
get_star_expend({10405, 5}) -> {[{10405,4,1}], [{10405,4,2}], [{1,4,5},{1,3,4}]};
get_star_expend({10501, 5}) -> {[], [], []};
get_star_expend({10501, 6}) -> {[{10501,5,1}], [{10501,5,1},{10405,5,1}], [{1,5,3}]};
get_star_expend({10501, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10501, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10501, 9}) -> {[], [{10501,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10501, 10}) -> {[], [{10501,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10501, 11}) -> {[], [{10501,6,1}], [{0,9,1}]};
get_star_expend({10501, 12}) -> {[], [{10501,6,1}], [{0,10,1}]};
get_star_expend({10501, 13}) -> {[], [{10501,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10502, 5}) -> {[], [], []};
get_star_expend({10502, 6}) -> {[{10502,5,1}], [{10502,5,1},{10508,5,1}], [{1,5,3}]};
get_star_expend({10502, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10502, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10502, 9}) -> {[], [{10502,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10502, 10}) -> {[], [{10502,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10502, 11}) -> {[], [{10502,6,1}], [{0,9,1}]};
get_star_expend({10502, 12}) -> {[], [{10502,6,1}], [{0,10,1}]};
get_star_expend({10502, 13}) -> {[], [{10502,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10503, 5}) -> {[], [], []};
get_star_expend({10503, 6}) -> {[{10503,5,1}], [{10503,5,1},{10403,5,1}], [{1,5,3}]};
get_star_expend({10503, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10503, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10503, 9}) -> {[], [{10503,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10503, 10}) -> {[], [{10503,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10503, 11}) -> {[], [{10503,6,1}], [{0,9,1}]};
get_star_expend({10503, 12}) -> {[], [{10503,6,1}], [{0,10,1}]};
get_star_expend({10503, 13}) -> {[], [{10503,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10504, 5}) -> {[], [], []};
get_star_expend({10504, 6}) -> {[{10504,5,1}], [{10504,5,1},{10401,5,1}], [{1,5,3}]};
get_star_expend({10504, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10504, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10504, 9}) -> {[], [{10504,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10504, 10}) -> {[], [{10504,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10504, 11}) -> {[], [{10504,6,1}], [{0,9,1}]};
get_star_expend({10504, 12}) -> {[], [{10504,6,1}], [{0,10,1}]};
get_star_expend({10504, 13}) -> {[], [{10504,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10505, 5}) -> {[], [], []};
get_star_expend({10505, 6}) -> {[{10505,5,1}], [{10505,5,1},{10509,5,1}], [{1,5,3}]};
get_star_expend({10505, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10505, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10505, 9}) -> {[], [{10505,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10505, 10}) -> {[], [{10505,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10505, 11}) -> {[], [{10505,6,1}], [{0,9,1}]};
get_star_expend({10505, 12}) -> {[], [{10505,6,1}], [{0,10,1}]};
get_star_expend({10505, 13}) -> {[], [{10505,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10506, 5}) -> {[], [], []};
get_star_expend({10506, 6}) -> {[{10506,5,1}], [{10506,5,1},{10402,5,1}], [{1,5,3}]};
get_star_expend({10506, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10506, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10506, 9}) -> {[], [{10506,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10507, 5}) -> {[], [], []};
get_star_expend({10507, 6}) -> {[{10507,5,1}], [{10507,5,1},{10404,5,1}], [{1,5,3}]};
get_star_expend({10507, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10507, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10507, 9}) -> {[], [{10507,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10507, 10}) -> {[], [{10507,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10507, 11}) -> {[], [{10507,6,1}], [{0,9,1}]};
get_star_expend({10507, 12}) -> {[], [{10507,6,1}], [{0,10,1}]};
get_star_expend({10507, 13}) -> {[], [{10507,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10508, 5}) -> {[], [], []};
get_star_expend({10508, 6}) -> {[{10508,5,1}], [{10508,5,1},{10506,5,1}], [{1,5,3}]};
get_star_expend({10508, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10508, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10508, 9}) -> {[], [{10508,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10509, 5}) -> {[], [], []};
get_star_expend({10509, 6}) -> {[{10509,5,1}], [{10509,5,1},{10401,5,1}], [{1,5,3}]};
get_star_expend({10509, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10509, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10509, 9}) -> {[], [{10509,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10510, 5}) -> {[], [], []};
get_star_expend({10510, 6}) -> {[{10510,5,1}], [{10510,5,1},{10404,5,1}], [{1,5,3}]};
get_star_expend({10510, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10510, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10510, 9}) -> {[], [{10510,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10510, 10}) -> {[], [{10510,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10510, 11}) -> {[], [{10510,6,1}], [{0,9,1}]};
get_star_expend({10510, 12}) -> {[], [{10510,6,1}], [{0,10,1}]};
get_star_expend({10510, 13}) -> {[], [{10510,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10511, 5}) -> {[], [], []};
get_star_expend({10511, 6}) -> {[{10511,5,1}], [{10511,5,1},{10404,5,1}], [{1,5,3}]};
get_star_expend({10511, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10511, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10511, 9}) -> {[], [{10511,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10511, 10}) -> {[], [{10511,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10511, 11}) -> {[], [{10511,6,1}], [{0,9,1}]};
get_star_expend({10511, 12}) -> {[], [{10511,6,1}], [{0,10,1}]};
get_star_expend({10511, 13}) -> {[], [{10511,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({10512, 5}) -> {[], [], []};
get_star_expend({10512, 6}) -> {[{10512,5,1}], [{10512,5,1},{10401,5,1}], [{1,5,3}]};
get_star_expend({10512, 7}) -> {[], [], [{1,5,4}]};
get_star_expend({10512, 8}) -> {[], [], [{1,5,3},{1,6,1}]};
get_star_expend({10512, 9}) -> {[], [{10512,5,1}], [{1,5,2},{1,6,1}]};
get_star_expend({10512, 10}) -> {[], [{10512,5,2}], [{1,6,1},{0,9,1}]};
get_star_expend({10512, 11}) -> {[], [{10512,6,1}], [{0,9,1}]};
get_star_expend({10512, 12}) -> {[], [{10512,6,1}], [{0,10,1}]};
get_star_expend({10512, 13}) -> {[], [{10512,5,4}], [{1,6,1},{0,10,1}]};
get_star_expend({20101, 1}) -> {[], [], []};
get_star_expend({20201, 2}) -> {[], [], []};
get_star_expend({20202, 2}) -> {[], [], []};
get_star_expend({20301, 3}) -> {[], [], []};
get_star_expend({20302, 3}) -> {[], [], []};
get_star_expend({20303, 3}) -> {[], [], []};
get_star_expend({20304, 3}) -> {[], [], []};
get_star_expend({20305, 3}) -> {[], [], []};
get_star_expend({20401, 4}) -> {[], [], []};
get_star_expend({20401, 5}) -> {[{20401,4,1}], [{20401,4,2}], [{2,4,5},{2,3,4}]};
get_star_expend({20402, 4}) -> {[], [], []};
get_star_expend({20402, 5}) -> {[{20402,4,1}], [{20402,4,2}], [{2,4,5},{2,3,4}]};
get_star_expend({20403, 4}) -> {[], [], []};
get_star_expend({20403, 5}) -> {[{20403,4,1}], [{20403,4,2}], [{2,4,5},{2,3,4}]};
get_star_expend({20404, 4}) -> {[], [], []};
get_star_expend({20404, 5}) -> {[{20404,4,1}], [{20404,4,2}], [{2,4,5},{2,3,4}]};
get_star_expend({20405, 4}) -> {[], [], []};
get_star_expend({20405, 5}) -> {[{20405,4,1}], [{20405,4,2}], [{2,4,5},{2,3,4}]};
get_star_expend({20501, 5}) -> {[], [], []};
get_star_expend({20501, 6}) -> {[{20501,5,1}], [{20501,5,1},{20506,5,1}], [{2,5,3}]};
get_star_expend({20501, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20501, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20501, 9}) -> {[], [{20501,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20501, 10}) -> {[], [{20501,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20501, 11}) -> {[], [{20501,6,1}], [{0,9,1}]};
get_star_expend({20501, 12}) -> {[], [{20501,6,1}], [{0,10,1}]};
get_star_expend({20501, 13}) -> {[], [{20501,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20502, 5}) -> {[], [], []};
get_star_expend({20502, 6}) -> {[{20502,5,1}], [{20502,5,1},{20505,5,1}], [{2,5,3}]};
get_star_expend({20502, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20502, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20502, 9}) -> {[], [{20502,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20502, 10}) -> {[], [{20502,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20502, 11}) -> {[], [{20502,6,1}], [{0,9,1}]};
get_star_expend({20502, 12}) -> {[], [{20502,6,1}], [{0,10,1}]};
get_star_expend({20502, 13}) -> {[], [{20502,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20503, 5}) -> {[], [], []};
get_star_expend({20503, 6}) -> {[{20503,5,1}], [{20503,5,1},{20404,5,1}], [{2,5,3}]};
get_star_expend({20503, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20503, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20503, 9}) -> {[], [{20503,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20504, 5}) -> {[], [], []};
get_star_expend({20504, 6}) -> {[{20504,5,1}], [{20504,5,1},{20405,5,1}], [{2,5,3}]};
get_star_expend({20504, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20504, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20504, 9}) -> {[], [{20504,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20504, 10}) -> {[], [{20504,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20504, 11}) -> {[], [{20504,6,1}], [{0,9,1}]};
get_star_expend({20504, 12}) -> {[], [{20504,6,1}], [{0,10,1}]};
get_star_expend({20504, 13}) -> {[], [{20504,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20505, 5}) -> {[], [], []};
get_star_expend({20505, 6}) -> {[{20505,5,1}], [{20505,5,1},{20402,5,1}], [{2,5,3}]};
get_star_expend({20505, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20505, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20505, 9}) -> {[], [{20505,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20505, 10}) -> {[], [{20505,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20505, 11}) -> {[], [{20505,6,1}], [{0,9,1}]};
get_star_expend({20505, 12}) -> {[], [{20505,6,1}], [{0,10,1}]};
get_star_expend({20505, 13}) -> {[], [{20505,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20506, 5}) -> {[], [], []};
get_star_expend({20506, 6}) -> {[{20506,5,1}], [{20506,5,1},{20403,5,1}], [{2,5,3}]};
get_star_expend({20506, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20506, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20506, 9}) -> {[], [{20506,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20507, 5}) -> {[], [], []};
get_star_expend({20507, 6}) -> {[{20507,5,1}], [{20507,5,1},{20505,5,1}], [{2,5,3}]};
get_star_expend({20507, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20507, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20507, 9}) -> {[], [{20507,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20507, 10}) -> {[], [{20507,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20507, 11}) -> {[], [{20507,6,1}], [{0,9,1}]};
get_star_expend({20507, 12}) -> {[], [{20507,6,1}], [{0,10,1}]};
get_star_expend({20507, 13}) -> {[], [{20507,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20508, 5}) -> {[], [], []};
get_star_expend({20508, 6}) -> {[{20508,5,1}], [{20508,5,1},{20503,5,1}], [{2,5,3}]};
get_star_expend({20508, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20508, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20508, 9}) -> {[], [{20508,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20508, 10}) -> {[], [{20508,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20508, 11}) -> {[], [{20508,6,1}], [{0,9,1}]};
get_star_expend({20508, 12}) -> {[], [{20508,6,1}], [{0,10,1}]};
get_star_expend({20508, 13}) -> {[], [{20508,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20509, 5}) -> {[], [], []};
get_star_expend({20509, 6}) -> {[{20509,5,1}], [{20509,5,1},{20501,5,1}], [{2,5,3}]};
get_star_expend({20509, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20509, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20509, 9}) -> {[], [{20509,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20509, 10}) -> {[], [{20509,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20509, 11}) -> {[], [{20509,6,1}], [{0,9,1}]};
get_star_expend({20509, 12}) -> {[], [{20509,6,1}], [{0,10,1}]};
get_star_expend({20509, 13}) -> {[], [{20509,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20510, 5}) -> {[], [], []};
get_star_expend({20510, 6}) -> {[{20510,5,1}], [{20510,5,1},{20506,5,1}], [{2,5,3}]};
get_star_expend({20510, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20510, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20510, 9}) -> {[], [{20510,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20510, 10}) -> {[], [{20510,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20510, 11}) -> {[], [{20510,6,1}], [{0,9,1}]};
get_star_expend({20510, 12}) -> {[], [{20510,6,1}], [{0,10,1}]};
get_star_expend({20510, 13}) -> {[], [{20510,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20511, 5}) -> {[], [], []};
get_star_expend({20511, 6}) -> {[{20511,5,1}], [{20511,5,1},{20403,5,1}], [{2,5,3}]};
get_star_expend({20511, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20511, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20511, 9}) -> {[], [{20511,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20511, 10}) -> {[], [{20511,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20511, 11}) -> {[], [{20511,6,1}], [{0,9,1}]};
get_star_expend({20511, 12}) -> {[], [{20511,6,1}], [{0,10,1}]};
get_star_expend({20511, 13}) -> {[], [{20511,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({20512, 5}) -> {[], [], []};
get_star_expend({20512, 6}) -> {[{20512,5,1}], [{20512,5,1},{20405,5,1}], [{2,5,3}]};
get_star_expend({20512, 7}) -> {[], [], [{2,5,4}]};
get_star_expend({20512, 8}) -> {[], [], [{2,5,3},{2,6,1}]};
get_star_expend({20512, 9}) -> {[], [{20512,5,1}], [{2,5,2},{2,6,1}]};
get_star_expend({20512, 10}) -> {[], [{20512,5,2}], [{2,6,1},{0,9,1}]};
get_star_expend({20512, 11}) -> {[], [{20512,6,1}], [{0,9,1}]};
get_star_expend({20512, 12}) -> {[], [{20512,6,1}], [{0,10,1}]};
get_star_expend({20512, 13}) -> {[], [{20512,5,4}], [{2,6,1},{0,10,1}]};
get_star_expend({30101, 1}) -> {[], [], []};
get_star_expend({30201, 2}) -> {[], [], []};
get_star_expend({30202, 2}) -> {[], [], []};
get_star_expend({30301, 3}) -> {[], [], []};
get_star_expend({30302, 3}) -> {[], [], []};
get_star_expend({30303, 3}) -> {[], [], []};
get_star_expend({30304, 3}) -> {[], [], []};
get_star_expend({30305, 3}) -> {[], [], []};
get_star_expend({30401, 4}) -> {[], [], []};
get_star_expend({30401, 5}) -> {[{30401,4,1}], [{30401,4,2}], [{3,4,5},{3,3,4}]};
get_star_expend({30402, 4}) -> {[], [], []};
get_star_expend({30402, 5}) -> {[{30402,4,1}], [{30402,4,2}], [{3,4,5},{3,3,4}]};
get_star_expend({30402, 6}) -> {[{30402,5,1}], [{30402,5,1},{30505,5,1}], [{3,5,3}]};
get_star_expend({30402, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30402, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30402, 9}) -> {[], [{30402,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30403, 4}) -> {[], [], []};
get_star_expend({30403, 5}) -> {[{30403,4,1}], [{30403,4,2}], [{3,4,5},{3,3,4}]};
get_star_expend({30404, 4}) -> {[], [], []};
get_star_expend({30404, 5}) -> {[{30404,4,1}], [{30404,4,2}], [{3,4,5},{3,3,4}]};
get_star_expend({30405, 4}) -> {[], [], []};
get_star_expend({30405, 5}) -> {[{30405,4,1}], [{30405,4,2}], [{3,4,5},{3,3,4}]};
get_star_expend({30501, 5}) -> {[], [], []};
get_star_expend({30501, 6}) -> {[{30501,5,1}], [{30501,5,1},{30403,5,1}], [{3,5,3}]};
get_star_expend({30501, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30501, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30501, 9}) -> {[], [{30501,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30501, 10}) -> {[], [{30501,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30501, 11}) -> {[], [{30501,6,1}], [{0,9,1}]};
get_star_expend({30501, 12}) -> {[], [{30501,6,1}], [{0,10,1}]};
get_star_expend({30501, 13}) -> {[], [{30501,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30502, 5}) -> {[], [], []};
get_star_expend({30502, 6}) -> {[{30502,5,1}], [{30502,5,1},{30501,5,1}], [{3,5,3}]};
get_star_expend({30502, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30502, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30502, 9}) -> {[], [{30502,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30502, 10}) -> {[], [{30502,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30502, 11}) -> {[], [{30502,6,1}], [{0,9,1}]};
get_star_expend({30502, 12}) -> {[], [{30502,6,1}], [{0,10,1}]};
get_star_expend({30502, 13}) -> {[], [{30502,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30503, 5}) -> {[], [], []};
get_star_expend({30503, 6}) -> {[{30503,5,1}], [{30503,5,1},{30405,5,1}], [{3,5,3}]};
get_star_expend({30503, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30503, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30503, 9}) -> {[], [{30503,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30504, 5}) -> {[], [], []};
get_star_expend({30504, 6}) -> {[{30504,5,1}], [{30504,5,1},{30402,5,1}], [{3,5,3}]};
get_star_expend({30504, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30504, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30504, 9}) -> {[], [{30504,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30504, 10}) -> {[], [{30504,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30504, 11}) -> {[], [{30504,6,1}], [{0,9,1}]};
get_star_expend({30504, 12}) -> {[], [{30504,6,1}], [{0,10,1}]};
get_star_expend({30504, 13}) -> {[], [{30504,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30505, 5}) -> {[], [], []};
get_star_expend({30505, 6}) -> {[{30505,5,1}], [{30505,5,1},{30401,5,1}], [{3,5,3}]};
get_star_expend({30505, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30505, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30505, 9}) -> {[], [{30505,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30506, 5}) -> {[], [], []};
get_star_expend({30506, 6}) -> {[{30506,5,1}], [{30506,5,1},{30404,5,1}], [{3,5,3}]};
get_star_expend({30506, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30506, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30506, 9}) -> {[], [{30506,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30506, 10}) -> {[], [{30506,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30506, 11}) -> {[], [{30506,6,1}], [{0,9,1}]};
get_star_expend({30506, 12}) -> {[], [{30506,6,1}], [{0,10,1}]};
get_star_expend({30506, 13}) -> {[], [{30506,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30507, 5}) -> {[], [], []};
get_star_expend({30507, 6}) -> {[{30507,5,1}], [{30507,5,1},{30503,5,1}], [{3,5,3}]};
get_star_expend({30507, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30507, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30507, 9}) -> {[], [{30507,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30507, 10}) -> {[], [{30507,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30507, 11}) -> {[], [{30507,6,1}], [{0,9,1}]};
get_star_expend({30507, 12}) -> {[], [{30507,6,1}], [{0,10,1}]};
get_star_expend({30507, 13}) -> {[], [{30507,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30508, 5}) -> {[], [], []};
get_star_expend({30508, 6}) -> {[{30508,5,1}], [{30508,5,1},{30504,5,1}], [{3,5,3}]};
get_star_expend({30508, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30508, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30508, 9}) -> {[], [{30508,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30508, 10}) -> {[], [{30508,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30508, 11}) -> {[], [{30508,6,1}], [{0,9,1}]};
get_star_expend({30508, 12}) -> {[], [{30508,6,1}], [{0,10,1}]};
get_star_expend({30508, 13}) -> {[], [{30508,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30509, 5}) -> {[], [], []};
get_star_expend({30509, 6}) -> {[{30509,5,1}], [{30509,5,1},{30504,5,1}], [{3,5,3}]};
get_star_expend({30509, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30509, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30509, 9}) -> {[], [{30509,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30509, 10}) -> {[], [{30509,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30509, 11}) -> {[], [{30509,6,1}], [{0,9,1}]};
get_star_expend({30509, 12}) -> {[], [{30509,6,1}], [{0,10,1}]};
get_star_expend({30509, 13}) -> {[], [{30509,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30510, 5}) -> {[], [], []};
get_star_expend({30510, 6}) -> {[{30510,5,1}], [{30510,5,1},{30404,5,1}], [{3,5,3}]};
get_star_expend({30510, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30510, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30510, 9}) -> {[], [{30510,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30510, 10}) -> {[], [{30510,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30510, 11}) -> {[], [{30510,6,1}], [{0,9,1}]};
get_star_expend({30510, 12}) -> {[], [{30510,6,1}], [{0,10,1}]};
get_star_expend({30510, 13}) -> {[], [{30510,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30511, 5}) -> {[], [], []};
get_star_expend({30511, 6}) -> {[{30511,5,1}], [{30511,5,1},{30405,5,1}], [{3,5,3}]};
get_star_expend({30511, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30511, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30511, 9}) -> {[], [{30511,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30511, 10}) -> {[], [{30511,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30511, 11}) -> {[], [{30511,6,1}], [{0,9,1}]};
get_star_expend({30511, 12}) -> {[], [{30511,6,1}], [{0,10,1}]};
get_star_expend({30511, 13}) -> {[], [{30511,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({30512, 5}) -> {[], [], []};
get_star_expend({30512, 6}) -> {[{30512,5,1}], [{30512,5,1},{30404,5,1}], [{3,5,3}]};
get_star_expend({30512, 7}) -> {[], [], [{3,5,4}]};
get_star_expend({30512, 8}) -> {[], [], [{3,5,3},{3,6,1}]};
get_star_expend({30512, 9}) -> {[], [{30512,5,1}], [{3,5,2},{3,6,1}]};
get_star_expend({30512, 10}) -> {[], [{30512,5,2}], [{3,6,1},{0,9,1}]};
get_star_expend({30512, 11}) -> {[], [{30512,6,1}], [{0,9,1}]};
get_star_expend({30512, 12}) -> {[], [{30512,6,1}], [{0,10,1}]};
get_star_expend({30512, 13}) -> {[], [{30512,5,4}], [{3,6,1},{0,10,1}]};
get_star_expend({40301, 3}) -> {[], [], []};
get_star_expend({40401, 4}) -> {[], [], []};
get_star_expend({40401, 5}) -> {[{40401,4,1}], [{40401,4,2}], [{4,4,5},{4,3,4}]};
get_star_expend({40402, 4}) -> {[], [], []};
get_star_expend({40402, 5}) -> {[{40402,4,1}], [{40402,4,2}], [{4,4,5},{4,3,4}]};
get_star_expend({40403, 4}) -> {[], [], []};
get_star_expend({40403, 5}) -> {[{40403,4,1}], [{40403,4,2}], [{4,4,5},{4,3,4}]};
get_star_expend({40404, 4}) -> {[], [], []};
get_star_expend({40404, 5}) -> {[{40404,4,1}], [{40404,4,2}], [{4,4,5},{4,3,4}]};
get_star_expend({40501, 5}) -> {[], [], []};
get_star_expend({40501, 6}) -> {[{40501,5,1}], [{40501,5,1},{40403,5,1}], [{4,5,3}]};
get_star_expend({40501, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40501, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40501, 9}) -> {[], [{40501,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40502, 5}) -> {[], [], []};
get_star_expend({40502, 6}) -> {[{40502,5,1}], [{40502,5,1},{40404,5,1}], [{4,5,3}]};
get_star_expend({40502, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40502, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40502, 9}) -> {[], [{40502,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40502, 10}) -> {[], [{40502,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40502, 11}) -> {[], [{40502,6,1}], [{0,9,1}]};
get_star_expend({40502, 12}) -> {[], [{40502,6,1}], [{0,10,1}]};
get_star_expend({40502, 13}) -> {[], [{40502,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({40503, 5}) -> {[], [], []};
get_star_expend({40503, 6}) -> {[{40503,5,1}], [{40503,5,1},{40404,5,1}], [{4,5,3}]};
get_star_expend({40503, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40503, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40503, 9}) -> {[], [{40503,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40503, 10}) -> {[], [{40503,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40503, 11}) -> {[], [{40503,6,1}], [{0,9,1}]};
get_star_expend({40503, 12}) -> {[], [{40503,6,1}], [{0,10,1}]};
get_star_expend({40503, 13}) -> {[], [{40503,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({40504, 5}) -> {[], [], []};
get_star_expend({40504, 6}) -> {[{40504,5,1}], [{40504,5,1},{40501,5,1}], [{4,5,3}]};
get_star_expend({40504, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40504, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40504, 9}) -> {[], [{40504,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40504, 10}) -> {[], [{40504,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40504, 11}) -> {[], [{40504,6,1}], [{0,9,1}]};
get_star_expend({40504, 12}) -> {[], [{40504,6,1}], [{0,10,1}]};
get_star_expend({40504, 13}) -> {[], [{40504,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({40505, 5}) -> {[], [], []};
get_star_expend({40505, 6}) -> {[{40505,5,1}], [{40505,5,1},{40403,5,1}], [{4,5,3}]};
get_star_expend({40505, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40505, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40505, 9}) -> {[], [{40505,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40506, 5}) -> {[], [], []};
get_star_expend({40506, 6}) -> {[{40506,5,1}], [{40506,5,1},{40402,5,1}], [{4,5,3}]};
get_star_expend({40506, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40506, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40506, 9}) -> {[], [{40506,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40506, 10}) -> {[], [{40506,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40506, 11}) -> {[], [{40506,6,1}], [{0,9,1}]};
get_star_expend({40506, 12}) -> {[], [{40506,6,1}], [{0,10,1}]};
get_star_expend({40506, 13}) -> {[], [{40506,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({40507, 5}) -> {[], [], []};
get_star_expend({40507, 6}) -> {[{40507,5,1}], [{40507,5,1},{40401,5,1}], [{4,5,3}]};
get_star_expend({40507, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40507, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40507, 9}) -> {[], [{40507,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40507, 10}) -> {[], [{40507,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40507, 11}) -> {[], [{40507,6,1}], [{0,9,1}]};
get_star_expend({40507, 12}) -> {[], [{40507,6,1}], [{0,10,1}]};
get_star_expend({40507, 13}) -> {[], [{40507,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({40508, 5}) -> {[], [], []};
get_star_expend({40508, 6}) -> {[{40508,5,1}], [{40508,5,1},{40403,5,1}], [{4,5,3}]};
get_star_expend({40508, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40508, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40508, 9}) -> {[], [{40508,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40508, 10}) -> {[], [{40508,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40508, 11}) -> {[], [{40508,6,1}], [{0,9,1}]};
get_star_expend({40508, 12}) -> {[], [{40508,6,1}], [{0,10,1}]};
get_star_expend({40508, 13}) -> {[], [{40508,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({40509, 5}) -> {[], [], []};
get_star_expend({40509, 6}) -> {[{40509,5,1}], [{40509,5,1},{40401,5,1}], [{4,5,3}]};
get_star_expend({40509, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40509, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40509, 9}) -> {[], [{40509,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40509, 10}) -> {[], [{40509,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40509, 11}) -> {[], [{40509,6,1}], [{0,9,1}]};
get_star_expend({40509, 12}) -> {[], [{40509,6,1}], [{0,10,1}]};
get_star_expend({40509, 13}) -> {[], [{40509,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({40510, 5}) -> {[], [], []};
get_star_expend({40510, 6}) -> {[{40510,5,1}], [{40510,5,1},{40505,5,1}], [{4,5,3}]};
get_star_expend({40510, 7}) -> {[], [], [{4,5,4}]};
get_star_expend({40510, 8}) -> {[], [], [{4,5,3},{4,6,1}]};
get_star_expend({40510, 9}) -> {[], [{40510,5,1}], [{4,5,2},{4,6,1}]};
get_star_expend({40510, 10}) -> {[], [{40510,5,2}], [{4,6,1},{0,9,1}]};
get_star_expend({40510, 11}) -> {[], [{40510,6,1}], [{0,9,1}]};
get_star_expend({40510, 12}) -> {[], [{40510,6,1}], [{0,10,1}]};
get_star_expend({40510, 13}) -> {[], [{40510,5,4}], [{4,6,1},{0,10,1}]};
get_star_expend({50301, 3}) -> {[], [], []};
get_star_expend({50401, 4}) -> {[], [], []};
get_star_expend({50401, 5}) -> {[{50401,4,1}], [{50401,4,2}], [{5,4,5},{5,3,4}]};
get_star_expend({50402, 4}) -> {[], [], []};
get_star_expend({50402, 5}) -> {[{50402,4,1}], [{50402,4,2}], [{5,4,5},{5,3,4}]};
get_star_expend({50403, 4}) -> {[], [], []};
get_star_expend({50403, 5}) -> {[{50403,4,1}], [{50403,4,2}], [{5,4,5},{5,3,4}]};
get_star_expend({50404, 4}) -> {[], [], []};
get_star_expend({50404, 5}) -> {[{50404,4,1}], [{50404,4,2}], [{5,4,5},{5,3,4}]};
get_star_expend({50501, 5}) -> {[], [], []};
get_star_expend({50501, 6}) -> {[{50501,5,1}], [{50501,5,1},{50404,5,1}], [{5,5,3}]};
get_star_expend({50501, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50501, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50501, 9}) -> {[], [{50501,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50502, 5}) -> {[], [], []};
get_star_expend({50502, 6}) -> {[{50502,5,1}], [{50502,5,1},{50506,5,1}], [{5,5,3}]};
get_star_expend({50502, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50502, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50502, 9}) -> {[], [{50502,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50502, 10}) -> {[], [{50502,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50502, 11}) -> {[], [{50502,6,1}], [{0,9,1}]};
get_star_expend({50502, 12}) -> {[], [{50502,6,1}], [{0,10,1}]};
get_star_expend({50502, 13}) -> {[], [{50502,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend({50503, 5}) -> {[], [], []};
get_star_expend({50503, 6}) -> {[{50503,5,1}], [{50503,5,1},{50402,5,1}], [{5,5,3}]};
get_star_expend({50503, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50503, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50503, 9}) -> {[], [{50503,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50503, 10}) -> {[], [{50503,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50503, 11}) -> {[], [{50503,6,1}], [{0,9,1}]};
get_star_expend({50503, 12}) -> {[], [{50503,6,1}], [{0,10,1}]};
get_star_expend({50503, 13}) -> {[], [{50503,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend({50504, 5}) -> {[], [], []};
get_star_expend({50504, 6}) -> {[{50504,5,1}], [{50504,5,1},{50506,5,1}], [{5,5,3}]};
get_star_expend({50504, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50504, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50504, 9}) -> {[], [{50504,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50504, 10}) -> {[], [{50504,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50504, 11}) -> {[], [{50504,6,1}], [{0,9,1}]};
get_star_expend({50504, 12}) -> {[], [{50504,6,1}], [{0,10,1}]};
get_star_expend({50504, 13}) -> {[], [{50504,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend({50505, 5}) -> {[], [], []};
get_star_expend({50505, 6}) -> {[{50505,5,1}], [{50505,5,1},{50401,5,1}], [{5,5,3}]};
get_star_expend({50505, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50505, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50505, 9}) -> {[], [{50505,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50505, 10}) -> {[], [{50505,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50505, 11}) -> {[], [{50505,6,1}], [{0,9,1}]};
get_star_expend({50505, 12}) -> {[], [{50505,6,1}], [{0,10,1}]};
get_star_expend({50505, 13}) -> {[], [{50505,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend({50506, 5}) -> {[], [], []};
get_star_expend({50506, 6}) -> {[{50506,5,1}], [{50506,5,1},{50403,5,1}], [{5,5,3}]};
get_star_expend({50506, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50506, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50506, 9}) -> {[], [{50506,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50507, 5}) -> {[], [], []};
get_star_expend({50507, 6}) -> {[{50507,5,1}], [{50507,5,1},{50501,5,1}], [{5,5,3}]};
get_star_expend({50507, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50507, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50507, 9}) -> {[], [{50507,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50507, 10}) -> {[], [{50507,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50507, 11}) -> {[], [{50507,6,1}], [{0,9,1}]};
get_star_expend({50507, 12}) -> {[], [{50507,6,1}], [{0,10,1}]};
get_star_expend({50507, 13}) -> {[], [{50507,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend({50508, 5}) -> {[], [], []};
get_star_expend({50508, 6}) -> {[{50508,5,1}], [{50508,5,1},{50506,5,1}], [{5,5,3}]};
get_star_expend({50508, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50508, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50508, 9}) -> {[], [{50508,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50508, 10}) -> {[], [{50508,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50508, 11}) -> {[], [{50508,6,1}], [{0,9,1}]};
get_star_expend({50508, 12}) -> {[], [{50508,6,1}], [{0,10,1}]};
get_star_expend({50508, 13}) -> {[], [{50508,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend({50509, 5}) -> {[], [], []};
get_star_expend({50509, 6}) -> {[{50509,5,1}], [{50509,5,1},{50403,5,1}], [{5,5,3}]};
get_star_expend({50509, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50509, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50509, 9}) -> {[], [{50509,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50509, 10}) -> {[], [{50509,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50509, 11}) -> {[], [{50509,6,1}], [{0,9,1}]};
get_star_expend({50509, 12}) -> {[], [{50509,6,1}], [{0,10,1}]};
get_star_expend({50509, 13}) -> {[], [{50509,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend({50510, 5}) -> {[], [], []};
get_star_expend({50510, 6}) -> {[{50510,5,1}], [{50510,5,1},{50403,5,1}], [{5,5,3}]};
get_star_expend({50510, 7}) -> {[], [], [{5,5,4}]};
get_star_expend({50510, 8}) -> {[], [], [{5,5,3},{5,6,1}]};
get_star_expend({50510, 9}) -> {[], [{50510,5,1}], [{5,5,2},{5,6,1}]};
get_star_expend({50510, 10}) -> {[], [{50510,5,2}], [{5,6,1},{0,9,1}]};
get_star_expend({50510, 11}) -> {[], [{50510,6,1}], [{0,9,1}]};
get_star_expend({50510, 12}) -> {[], [{50510,6,1}], [{0,10,1}]};
get_star_expend({50510, 13}) -> {[], [{50510,5,4}], [{5,6,1},{0,10,1}]};
get_star_expend(_Info)-> ?ERR("get_star_expend_data_not_exist===>~w", [_Info]), undefined.

get_star_other_expend({10101, 1}) -> [];
get_star_other_expend({10201, 2}) -> [];
get_star_other_expend({10202, 2}) -> [];
get_star_other_expend({10301, 3}) -> [];
get_star_other_expend({10302, 3}) -> [];
get_star_other_expend({10303, 3}) -> [];
get_star_other_expend({10304, 3}) -> [];
get_star_other_expend({10305, 3}) -> [];
get_star_other_expend({10401, 4}) -> [];
get_star_other_expend({10401, 5}) -> [];
get_star_other_expend({10402, 4}) -> [];
get_star_other_expend({10402, 5}) -> [];
get_star_other_expend({10403, 4}) -> [];
get_star_other_expend({10403, 5}) -> [];
get_star_other_expend({10404, 4}) -> [];
get_star_other_expend({10404, 5}) -> [];
get_star_other_expend({10405, 4}) -> [];
get_star_other_expend({10405, 5}) -> [];
get_star_other_expend({10501, 5}) -> [];
get_star_other_expend({10501, 6}) -> [];
get_star_other_expend({10501, 7}) -> [{10001,1000}];
get_star_other_expend({10501, 8}) -> [{10001,2000}];
get_star_other_expend({10501, 9}) -> [{10001,4000}];
get_star_other_expend({10501, 10}) -> [{10001,10000}];
get_star_other_expend({10501, 11}) -> [{10001,15000}];
get_star_other_expend({10501, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10501, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10502, 5}) -> [];
get_star_other_expend({10502, 6}) -> [];
get_star_other_expend({10502, 7}) -> [{10001,1000}];
get_star_other_expend({10502, 8}) -> [{10001,2000}];
get_star_other_expend({10502, 9}) -> [{10001,4000}];
get_star_other_expend({10502, 10}) -> [{10001,10000}];
get_star_other_expend({10502, 11}) -> [{10001,15000}];
get_star_other_expend({10502, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10502, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10503, 5}) -> [];
get_star_other_expend({10503, 6}) -> [];
get_star_other_expend({10503, 7}) -> [{10001,1000}];
get_star_other_expend({10503, 8}) -> [{10001,2000}];
get_star_other_expend({10503, 9}) -> [{10001,4000}];
get_star_other_expend({10503, 10}) -> [{10001,10000}];
get_star_other_expend({10503, 11}) -> [{10001,15000}];
get_star_other_expend({10503, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10503, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10504, 5}) -> [];
get_star_other_expend({10504, 6}) -> [];
get_star_other_expend({10504, 7}) -> [{10001,1000}];
get_star_other_expend({10504, 8}) -> [{10001,2000}];
get_star_other_expend({10504, 9}) -> [{10001,4000}];
get_star_other_expend({10504, 10}) -> [{10001,10000}];
get_star_other_expend({10504, 11}) -> [{10001,15000}];
get_star_other_expend({10504, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10504, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10505, 5}) -> [];
get_star_other_expend({10505, 6}) -> [];
get_star_other_expend({10505, 7}) -> [{10001,1000}];
get_star_other_expend({10505, 8}) -> [{10001,2000}];
get_star_other_expend({10505, 9}) -> [{10001,4000}];
get_star_other_expend({10505, 10}) -> [{10001,10000}];
get_star_other_expend({10505, 11}) -> [{10001,15000}];
get_star_other_expend({10505, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10505, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10506, 5}) -> [];
get_star_other_expend({10506, 6}) -> [];
get_star_other_expend({10506, 7}) -> [{10001,1000}];
get_star_other_expend({10506, 8}) -> [{10001,2000}];
get_star_other_expend({10506, 9}) -> [{10001,4000}];
get_star_other_expend({10507, 5}) -> [];
get_star_other_expend({10507, 6}) -> [];
get_star_other_expend({10507, 7}) -> [{10001,1000}];
get_star_other_expend({10507, 8}) -> [{10001,2000}];
get_star_other_expend({10507, 9}) -> [{10001,4000}];
get_star_other_expend({10507, 10}) -> [{10001,10000}];
get_star_other_expend({10507, 11}) -> [{10001,15000}];
get_star_other_expend({10507, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10507, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10508, 5}) -> [];
get_star_other_expend({10508, 6}) -> [];
get_star_other_expend({10508, 7}) -> [{10001,1000}];
get_star_other_expend({10508, 8}) -> [{10001,2000}];
get_star_other_expend({10508, 9}) -> [{10001,4000}];
get_star_other_expend({10509, 5}) -> [];
get_star_other_expend({10509, 6}) -> [];
get_star_other_expend({10509, 7}) -> [{10001,1000}];
get_star_other_expend({10509, 8}) -> [{10001,2000}];
get_star_other_expend({10509, 9}) -> [{10001,4000}];
get_star_other_expend({10510, 5}) -> [];
get_star_other_expend({10510, 6}) -> [];
get_star_other_expend({10510, 7}) -> [{10001,1000}];
get_star_other_expend({10510, 8}) -> [{10001,2000}];
get_star_other_expend({10510, 9}) -> [{10001,4000}];
get_star_other_expend({10510, 10}) -> [{10001,10000}];
get_star_other_expend({10510, 11}) -> [{10001,15000}];
get_star_other_expend({10510, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10510, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10511, 5}) -> [];
get_star_other_expend({10511, 6}) -> [];
get_star_other_expend({10511, 7}) -> [{10001,1000}];
get_star_other_expend({10511, 8}) -> [{10001,2000}];
get_star_other_expend({10511, 9}) -> [{10001,4000}];
get_star_other_expend({10511, 10}) -> [{10001,10000}];
get_star_other_expend({10511, 11}) -> [{10001,15000}];
get_star_other_expend({10511, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10511, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({10512, 5}) -> [];
get_star_other_expend({10512, 6}) -> [];
get_star_other_expend({10512, 7}) -> [{10001,1000}];
get_star_other_expend({10512, 8}) -> [{10001,2000}];
get_star_other_expend({10512, 9}) -> [{10001,4000}];
get_star_other_expend({10512, 10}) -> [{10001,10000}];
get_star_other_expend({10512, 11}) -> [{10001,15000}];
get_star_other_expend({10512, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({10512, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20101, 1}) -> [];
get_star_other_expend({20201, 2}) -> [];
get_star_other_expend({20202, 2}) -> [];
get_star_other_expend({20301, 3}) -> [];
get_star_other_expend({20302, 3}) -> [];
get_star_other_expend({20303, 3}) -> [];
get_star_other_expend({20304, 3}) -> [];
get_star_other_expend({20305, 3}) -> [];
get_star_other_expend({20401, 4}) -> [];
get_star_other_expend({20401, 5}) -> [];
get_star_other_expend({20402, 4}) -> [];
get_star_other_expend({20402, 5}) -> [];
get_star_other_expend({20403, 4}) -> [];
get_star_other_expend({20403, 5}) -> [];
get_star_other_expend({20404, 4}) -> [];
get_star_other_expend({20404, 5}) -> [];
get_star_other_expend({20405, 4}) -> [];
get_star_other_expend({20405, 5}) -> [];
get_star_other_expend({20501, 5}) -> [];
get_star_other_expend({20501, 6}) -> [];
get_star_other_expend({20501, 7}) -> [{10001,1000}];
get_star_other_expend({20501, 8}) -> [{10001,2000}];
get_star_other_expend({20501, 9}) -> [{10001,4000}];
get_star_other_expend({20501, 10}) -> [{10001,10000}];
get_star_other_expend({20501, 11}) -> [{10001,15000}];
get_star_other_expend({20501, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20501, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20502, 5}) -> [];
get_star_other_expend({20502, 6}) -> [];
get_star_other_expend({20502, 7}) -> [{10001,1000}];
get_star_other_expend({20502, 8}) -> [{10001,2000}];
get_star_other_expend({20502, 9}) -> [{10001,4000}];
get_star_other_expend({20502, 10}) -> [{10001,10000}];
get_star_other_expend({20502, 11}) -> [{10001,15000}];
get_star_other_expend({20502, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20502, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20503, 5}) -> [];
get_star_other_expend({20503, 6}) -> [];
get_star_other_expend({20503, 7}) -> [{10001,1000}];
get_star_other_expend({20503, 8}) -> [{10001,2000}];
get_star_other_expend({20503, 9}) -> [{10001,4000}];
get_star_other_expend({20504, 5}) -> [];
get_star_other_expend({20504, 6}) -> [];
get_star_other_expend({20504, 7}) -> [{10001,1000}];
get_star_other_expend({20504, 8}) -> [{10001,2000}];
get_star_other_expend({20504, 9}) -> [{10001,4000}];
get_star_other_expend({20504, 10}) -> [{10001,10000}];
get_star_other_expend({20504, 11}) -> [{10001,15000}];
get_star_other_expend({20504, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20504, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20505, 5}) -> [];
get_star_other_expend({20505, 6}) -> [];
get_star_other_expend({20505, 7}) -> [{10001,1000}];
get_star_other_expend({20505, 8}) -> [{10001,2000}];
get_star_other_expend({20505, 9}) -> [{10001,4000}];
get_star_other_expend({20505, 10}) -> [{10001,10000}];
get_star_other_expend({20505, 11}) -> [{10001,15000}];
get_star_other_expend({20505, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20505, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20506, 5}) -> [];
get_star_other_expend({20506, 6}) -> [];
get_star_other_expend({20506, 7}) -> [{10001,1000}];
get_star_other_expend({20506, 8}) -> [{10001,2000}];
get_star_other_expend({20506, 9}) -> [{10001,4000}];
get_star_other_expend({20507, 5}) -> [];
get_star_other_expend({20507, 6}) -> [];
get_star_other_expend({20507, 7}) -> [{10001,1000}];
get_star_other_expend({20507, 8}) -> [{10001,2000}];
get_star_other_expend({20507, 9}) -> [{10001,4000}];
get_star_other_expend({20507, 10}) -> [{10001,10000}];
get_star_other_expend({20507, 11}) -> [{10001,15000}];
get_star_other_expend({20507, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20507, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20508, 5}) -> [];
get_star_other_expend({20508, 6}) -> [];
get_star_other_expend({20508, 7}) -> [{10001,1000}];
get_star_other_expend({20508, 8}) -> [{10001,2000}];
get_star_other_expend({20508, 9}) -> [{10001,4000}];
get_star_other_expend({20508, 10}) -> [{10001,10000}];
get_star_other_expend({20508, 11}) -> [{10001,15000}];
get_star_other_expend({20508, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20508, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20509, 5}) -> [];
get_star_other_expend({20509, 6}) -> [];
get_star_other_expend({20509, 7}) -> [{10001,1000}];
get_star_other_expend({20509, 8}) -> [{10001,2000}];
get_star_other_expend({20509, 9}) -> [{10001,4000}];
get_star_other_expend({20509, 10}) -> [{10001,10000}];
get_star_other_expend({20509, 11}) -> [{10001,15000}];
get_star_other_expend({20509, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20509, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20510, 5}) -> [];
get_star_other_expend({20510, 6}) -> [];
get_star_other_expend({20510, 7}) -> [{10001,1000}];
get_star_other_expend({20510, 8}) -> [{10001,2000}];
get_star_other_expend({20510, 9}) -> [{10001,4000}];
get_star_other_expend({20510, 10}) -> [{10001,10000}];
get_star_other_expend({20510, 11}) -> [{10001,15000}];
get_star_other_expend({20510, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20510, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20511, 5}) -> [];
get_star_other_expend({20511, 6}) -> [];
get_star_other_expend({20511, 7}) -> [{10001,1000}];
get_star_other_expend({20511, 8}) -> [{10001,2000}];
get_star_other_expend({20511, 9}) -> [{10001,4000}];
get_star_other_expend({20511, 10}) -> [{10001,10000}];
get_star_other_expend({20511, 11}) -> [{10001,15000}];
get_star_other_expend({20511, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20511, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({20512, 5}) -> [];
get_star_other_expend({20512, 6}) -> [];
get_star_other_expend({20512, 7}) -> [{10001,1000}];
get_star_other_expend({20512, 8}) -> [{10001,2000}];
get_star_other_expend({20512, 9}) -> [{10001,4000}];
get_star_other_expend({20512, 10}) -> [{10001,10000}];
get_star_other_expend({20512, 11}) -> [{10001,15000}];
get_star_other_expend({20512, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({20512, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30101, 1}) -> [];
get_star_other_expend({30201, 2}) -> [];
get_star_other_expend({30202, 2}) -> [];
get_star_other_expend({30301, 3}) -> [];
get_star_other_expend({30302, 3}) -> [];
get_star_other_expend({30303, 3}) -> [];
get_star_other_expend({30304, 3}) -> [];
get_star_other_expend({30305, 3}) -> [];
get_star_other_expend({30401, 4}) -> [];
get_star_other_expend({30401, 5}) -> [];
get_star_other_expend({30402, 4}) -> [];
get_star_other_expend({30402, 5}) -> [];
get_star_other_expend({30402, 6}) -> [];
get_star_other_expend({30402, 7}) -> [{10001,1000}];
get_star_other_expend({30402, 8}) -> [{10001,2000}];
get_star_other_expend({30402, 9}) -> [{10001,4000}];
get_star_other_expend({30403, 4}) -> [];
get_star_other_expend({30403, 5}) -> [];
get_star_other_expend({30404, 4}) -> [];
get_star_other_expend({30404, 5}) -> [];
get_star_other_expend({30405, 4}) -> [];
get_star_other_expend({30405, 5}) -> [];
get_star_other_expend({30501, 5}) -> [];
get_star_other_expend({30501, 6}) -> [];
get_star_other_expend({30501, 7}) -> [{10001,1000}];
get_star_other_expend({30501, 8}) -> [{10001,2000}];
get_star_other_expend({30501, 9}) -> [{10001,4000}];
get_star_other_expend({30501, 10}) -> [{10001,10000}];
get_star_other_expend({30501, 11}) -> [{10001,15000}];
get_star_other_expend({30501, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30501, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30502, 5}) -> [];
get_star_other_expend({30502, 6}) -> [];
get_star_other_expend({30502, 7}) -> [{10001,1000}];
get_star_other_expend({30502, 8}) -> [{10001,2000}];
get_star_other_expend({30502, 9}) -> [{10001,4000}];
get_star_other_expend({30502, 10}) -> [{10001,10000}];
get_star_other_expend({30502, 11}) -> [{10001,15000}];
get_star_other_expend({30502, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30502, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30503, 5}) -> [];
get_star_other_expend({30503, 6}) -> [];
get_star_other_expend({30503, 7}) -> [{10001,1000}];
get_star_other_expend({30503, 8}) -> [{10001,2000}];
get_star_other_expend({30503, 9}) -> [{10001,4000}];
get_star_other_expend({30504, 5}) -> [];
get_star_other_expend({30504, 6}) -> [];
get_star_other_expend({30504, 7}) -> [{10001,1000}];
get_star_other_expend({30504, 8}) -> [{10001,2000}];
get_star_other_expend({30504, 9}) -> [{10001,4000}];
get_star_other_expend({30504, 10}) -> [{10001,10000}];
get_star_other_expend({30504, 11}) -> [{10001,15000}];
get_star_other_expend({30504, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30504, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30505, 5}) -> [];
get_star_other_expend({30505, 6}) -> [];
get_star_other_expend({30505, 7}) -> [{10001,1000}];
get_star_other_expend({30505, 8}) -> [{10001,2000}];
get_star_other_expend({30505, 9}) -> [{10001,4000}];
get_star_other_expend({30506, 5}) -> [];
get_star_other_expend({30506, 6}) -> [];
get_star_other_expend({30506, 7}) -> [{10001,1000}];
get_star_other_expend({30506, 8}) -> [{10001,2000}];
get_star_other_expend({30506, 9}) -> [{10001,4000}];
get_star_other_expend({30506, 10}) -> [{10001,10000}];
get_star_other_expend({30506, 11}) -> [{10001,15000}];
get_star_other_expend({30506, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30506, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30507, 5}) -> [];
get_star_other_expend({30507, 6}) -> [];
get_star_other_expend({30507, 7}) -> [{10001,1000}];
get_star_other_expend({30507, 8}) -> [{10001,2000}];
get_star_other_expend({30507, 9}) -> [{10001,4000}];
get_star_other_expend({30507, 10}) -> [{10001,10000}];
get_star_other_expend({30507, 11}) -> [{10001,15000}];
get_star_other_expend({30507, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30507, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30508, 5}) -> [];
get_star_other_expend({30508, 6}) -> [];
get_star_other_expend({30508, 7}) -> [{10001,1000}];
get_star_other_expend({30508, 8}) -> [{10001,2000}];
get_star_other_expend({30508, 9}) -> [{10001,4000}];
get_star_other_expend({30508, 10}) -> [{10001,10000}];
get_star_other_expend({30508, 11}) -> [{10001,15000}];
get_star_other_expend({30508, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30508, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30509, 5}) -> [];
get_star_other_expend({30509, 6}) -> [];
get_star_other_expend({30509, 7}) -> [{10001,1000}];
get_star_other_expend({30509, 8}) -> [{10001,2000}];
get_star_other_expend({30509, 9}) -> [{10001,4000}];
get_star_other_expend({30509, 10}) -> [{10001,10000}];
get_star_other_expend({30509, 11}) -> [{10001,15000}];
get_star_other_expend({30509, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30509, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30510, 5}) -> [];
get_star_other_expend({30510, 6}) -> [];
get_star_other_expend({30510, 7}) -> [{10001,1000}];
get_star_other_expend({30510, 8}) -> [{10001,2000}];
get_star_other_expend({30510, 9}) -> [{10001,4000}];
get_star_other_expend({30510, 10}) -> [{10001,10000}];
get_star_other_expend({30510, 11}) -> [{10001,15000}];
get_star_other_expend({30510, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30510, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30511, 5}) -> [];
get_star_other_expend({30511, 6}) -> [];
get_star_other_expend({30511, 7}) -> [{10001,1000}];
get_star_other_expend({30511, 8}) -> [{10001,2000}];
get_star_other_expend({30511, 9}) -> [{10001,4000}];
get_star_other_expend({30511, 10}) -> [{10001,10000}];
get_star_other_expend({30511, 11}) -> [{10001,15000}];
get_star_other_expend({30511, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30511, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({30512, 5}) -> [];
get_star_other_expend({30512, 6}) -> [];
get_star_other_expend({30512, 7}) -> [{10001,1000}];
get_star_other_expend({30512, 8}) -> [{10001,2000}];
get_star_other_expend({30512, 9}) -> [{10001,4000}];
get_star_other_expend({30512, 10}) -> [{10001,10000}];
get_star_other_expend({30512, 11}) -> [{10001,15000}];
get_star_other_expend({30512, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({30512, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40301, 3}) -> [];
get_star_other_expend({40401, 4}) -> [];
get_star_other_expend({40401, 5}) -> [];
get_star_other_expend({40402, 4}) -> [];
get_star_other_expend({40402, 5}) -> [];
get_star_other_expend({40403, 4}) -> [];
get_star_other_expend({40403, 5}) -> [];
get_star_other_expend({40404, 4}) -> [];
get_star_other_expend({40404, 5}) -> [];
get_star_other_expend({40501, 5}) -> [];
get_star_other_expend({40501, 6}) -> [];
get_star_other_expend({40501, 7}) -> [{10001,1000}];
get_star_other_expend({40501, 8}) -> [{10001,2000}];
get_star_other_expend({40501, 9}) -> [{10001,4000}];
get_star_other_expend({40502, 5}) -> [];
get_star_other_expend({40502, 6}) -> [];
get_star_other_expend({40502, 7}) -> [{10001,1000}];
get_star_other_expend({40502, 8}) -> [{10001,2000}];
get_star_other_expend({40502, 9}) -> [{10001,4000}];
get_star_other_expend({40502, 10}) -> [{10001,10000}];
get_star_other_expend({40502, 11}) -> [{10001,15000}];
get_star_other_expend({40502, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40502, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40503, 5}) -> [];
get_star_other_expend({40503, 6}) -> [];
get_star_other_expend({40503, 7}) -> [{10001,1000}];
get_star_other_expend({40503, 8}) -> [{10001,2000}];
get_star_other_expend({40503, 9}) -> [{10001,4000}];
get_star_other_expend({40503, 10}) -> [{10001,10000}];
get_star_other_expend({40503, 11}) -> [{10001,15000}];
get_star_other_expend({40503, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40503, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40504, 5}) -> [];
get_star_other_expend({40504, 6}) -> [];
get_star_other_expend({40504, 7}) -> [{10001,1000}];
get_star_other_expend({40504, 8}) -> [{10001,2000}];
get_star_other_expend({40504, 9}) -> [{10001,4000}];
get_star_other_expend({40504, 10}) -> [{10001,10000}];
get_star_other_expend({40504, 11}) -> [{10001,15000}];
get_star_other_expend({40504, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40504, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40505, 5}) -> [];
get_star_other_expend({40505, 6}) -> [];
get_star_other_expend({40505, 7}) -> [{10001,1000}];
get_star_other_expend({40505, 8}) -> [{10001,2000}];
get_star_other_expend({40505, 9}) -> [{10001,4000}];
get_star_other_expend({40506, 5}) -> [];
get_star_other_expend({40506, 6}) -> [];
get_star_other_expend({40506, 7}) -> [{10001,1000}];
get_star_other_expend({40506, 8}) -> [{10001,2000}];
get_star_other_expend({40506, 9}) -> [{10001,4000}];
get_star_other_expend({40506, 10}) -> [{10001,10000}];
get_star_other_expend({40506, 11}) -> [{10001,15000}];
get_star_other_expend({40506, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40506, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40507, 5}) -> [];
get_star_other_expend({40507, 6}) -> [];
get_star_other_expend({40507, 7}) -> [{10001,1000}];
get_star_other_expend({40507, 8}) -> [{10001,2000}];
get_star_other_expend({40507, 9}) -> [{10001,4000}];
get_star_other_expend({40507, 10}) -> [{10001,10000}];
get_star_other_expend({40507, 11}) -> [{10001,15000}];
get_star_other_expend({40507, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40507, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40508, 5}) -> [];
get_star_other_expend({40508, 6}) -> [];
get_star_other_expend({40508, 7}) -> [{10001,1000}];
get_star_other_expend({40508, 8}) -> [{10001,2000}];
get_star_other_expend({40508, 9}) -> [{10001,4000}];
get_star_other_expend({40508, 10}) -> [{10001,10000}];
get_star_other_expend({40508, 11}) -> [{10001,15000}];
get_star_other_expend({40508, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40508, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40509, 5}) -> [];
get_star_other_expend({40509, 6}) -> [];
get_star_other_expend({40509, 7}) -> [{10001,1000}];
get_star_other_expend({40509, 8}) -> [{10001,2000}];
get_star_other_expend({40509, 9}) -> [{10001,4000}];
get_star_other_expend({40509, 10}) -> [{10001,10000}];
get_star_other_expend({40509, 11}) -> [{10001,15000}];
get_star_other_expend({40509, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40509, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({40510, 5}) -> [];
get_star_other_expend({40510, 6}) -> [];
get_star_other_expend({40510, 7}) -> [{10001,1000}];
get_star_other_expend({40510, 8}) -> [{10001,2000}];
get_star_other_expend({40510, 9}) -> [{10001,4000}];
get_star_other_expend({40510, 10}) -> [{10001,10000}];
get_star_other_expend({40510, 11}) -> [{10001,15000}];
get_star_other_expend({40510, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({40510, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50301, 3}) -> [];
get_star_other_expend({50401, 4}) -> [];
get_star_other_expend({50401, 5}) -> [];
get_star_other_expend({50402, 4}) -> [];
get_star_other_expend({50402, 5}) -> [];
get_star_other_expend({50403, 4}) -> [];
get_star_other_expend({50403, 5}) -> [];
get_star_other_expend({50404, 4}) -> [];
get_star_other_expend({50404, 5}) -> [];
get_star_other_expend({50501, 5}) -> [];
get_star_other_expend({50501, 6}) -> [];
get_star_other_expend({50501, 7}) -> [{10001,1000}];
get_star_other_expend({50501, 8}) -> [{10001,2000}];
get_star_other_expend({50501, 9}) -> [{10001,4000}];
get_star_other_expend({50502, 5}) -> [];
get_star_other_expend({50502, 6}) -> [];
get_star_other_expend({50502, 7}) -> [{10001,1000}];
get_star_other_expend({50502, 8}) -> [{10001,2000}];
get_star_other_expend({50502, 9}) -> [{10001,4000}];
get_star_other_expend({50502, 10}) -> [{10001,10000}];
get_star_other_expend({50502, 11}) -> [{10001,15000}];
get_star_other_expend({50502, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50502, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50503, 5}) -> [];
get_star_other_expend({50503, 6}) -> [];
get_star_other_expend({50503, 7}) -> [{10001,1000}];
get_star_other_expend({50503, 8}) -> [{10001,2000}];
get_star_other_expend({50503, 9}) -> [{10001,4000}];
get_star_other_expend({50503, 10}) -> [{10001,10000}];
get_star_other_expend({50503, 11}) -> [{10001,15000}];
get_star_other_expend({50503, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50503, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50504, 5}) -> [];
get_star_other_expend({50504, 6}) -> [];
get_star_other_expend({50504, 7}) -> [{10001,1000}];
get_star_other_expend({50504, 8}) -> [{10001,2000}];
get_star_other_expend({50504, 9}) -> [{10001,4000}];
get_star_other_expend({50504, 10}) -> [{10001,10000}];
get_star_other_expend({50504, 11}) -> [{10001,15000}];
get_star_other_expend({50504, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50504, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50505, 5}) -> [];
get_star_other_expend({50505, 6}) -> [];
get_star_other_expend({50505, 7}) -> [{10001,1000}];
get_star_other_expend({50505, 8}) -> [{10001,2000}];
get_star_other_expend({50505, 9}) -> [{10001,4000}];
get_star_other_expend({50505, 10}) -> [{10001,10000}];
get_star_other_expend({50505, 11}) -> [{10001,15000}];
get_star_other_expend({50505, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50505, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50506, 5}) -> [];
get_star_other_expend({50506, 6}) -> [];
get_star_other_expend({50506, 7}) -> [{10001,1000}];
get_star_other_expend({50506, 8}) -> [{10001,2000}];
get_star_other_expend({50506, 9}) -> [{10001,4000}];
get_star_other_expend({50507, 5}) -> [];
get_star_other_expend({50507, 6}) -> [];
get_star_other_expend({50507, 7}) -> [{10001,1000}];
get_star_other_expend({50507, 8}) -> [{10001,2000}];
get_star_other_expend({50507, 9}) -> [{10001,4000}];
get_star_other_expend({50507, 10}) -> [{10001,10000}];
get_star_other_expend({50507, 11}) -> [{10001,15000}];
get_star_other_expend({50507, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50507, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50508, 5}) -> [];
get_star_other_expend({50508, 6}) -> [];
get_star_other_expend({50508, 7}) -> [{10001,1000}];
get_star_other_expend({50508, 8}) -> [{10001,2000}];
get_star_other_expend({50508, 9}) -> [{10001,4000}];
get_star_other_expend({50508, 10}) -> [{10001,10000}];
get_star_other_expend({50508, 11}) -> [{10001,15000}];
get_star_other_expend({50508, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50508, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50509, 5}) -> [];
get_star_other_expend({50509, 6}) -> [];
get_star_other_expend({50509, 7}) -> [{10001,1000}];
get_star_other_expend({50509, 8}) -> [{10001,2000}];
get_star_other_expend({50509, 9}) -> [{10001,4000}];
get_star_other_expend({50509, 10}) -> [{10001,10000}];
get_star_other_expend({50509, 11}) -> [{10001,15000}];
get_star_other_expend({50509, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50509, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend({50510, 5}) -> [];
get_star_other_expend({50510, 6}) -> [];
get_star_other_expend({50510, 7}) -> [{10001,1000}];
get_star_other_expend({50510, 8}) -> [{10001,2000}];
get_star_other_expend({50510, 9}) -> [{10001,4000}];
get_star_other_expend({50510, 10}) -> [{10001,10000}];
get_star_other_expend({50510, 11}) -> [{10001,15000}];
get_star_other_expend({50510, 12}) -> [{10090,10},{10001,20000}];
get_star_other_expend({50510, 13}) -> [{10090,15},{10001,20000}];
get_star_other_expend(_Info)-> ?ERR("get_star_other_expend_data_not_exist===>~w", [_Info]), undefined.

get_skill_order({10101, 1}) -> [25910,25900,25900,25900];
get_skill_order({10201, 2}) -> [25810,25800,25800,25800];
get_skill_order({10202, 2}) -> [26010,26000,26000,26000];
get_skill_order({10301, 3}) -> [26110,26100,26100,26100];
get_skill_order({10302, 3}) -> [26210,26230,26210,26200];
get_skill_order({10303, 3}) -> [26410,26400,26400,26400];
get_skill_order({10304, 3}) -> [22510,22500,22500,22500];
get_skill_order({10305, 3}) -> [26310,26330,26310,26300];
get_skill_order({10401, 4}) -> [20010,20030,20010,20000];
get_skill_order({10401, 5}) -> [20010,20030,20010,20000];
get_skill_order({10402, 4}) -> [24610,24630,24610,24600];
get_skill_order({10402, 5}) -> [24610,24630,24610,24600];
get_skill_order({10403, 4}) -> [23010,23030,23010,23000];
get_skill_order({10403, 5}) -> [23010,23030,23010,23000];
get_skill_order({10404, 4}) -> [27010,27000,27000,27000];
get_skill_order({10404, 5}) -> [27010,27000,27000,27000];
get_skill_order({10405, 4}) -> [25510,25530,25510,25500];
get_skill_order({10405, 5}) -> [25510,25530,25510,25500];
get_skill_order({10501, 5}) -> [21630,21610,21600,21600];
get_skill_order({10501, 6}) -> [21630,21610,21600,21600];
get_skill_order({10501, 7}) -> [21630,21610,21600,21600];
get_skill_order({10501, 8}) -> [21630,21610,21600,21600];
get_skill_order({10501, 9}) -> [21630,21610,21600,21600];
get_skill_order({10501, 10}) -> [21630,21610,21600,21600];
get_skill_order({10501, 11}) -> [21630,21610,21600,21600];
get_skill_order({10501, 12}) -> [21630,21610,21600,21600];
get_skill_order({10501, 13}) -> [21630,21610,21600,21600];
get_skill_order({10502, 5}) -> [15110,15130,15110,15100];
get_skill_order({10502, 6}) -> [15110,15130,15110,15100];
get_skill_order({10502, 7}) -> [15110,15130,15110,15100];
get_skill_order({10502, 8}) -> [15110,15130,15110,15100];
get_skill_order({10502, 9}) -> [15110,15130,15110,15100];
get_skill_order({10502, 10}) -> [15110,15130,15110,15100];
get_skill_order({10502, 11}) -> [15110,15130,15110,15100];
get_skill_order({10502, 12}) -> [15110,15130,15110,15100];
get_skill_order({10502, 13}) -> [15110,15130,15110,15100];
get_skill_order({10503, 5}) -> [22610,22630,22610,22600];
get_skill_order({10503, 6}) -> [22610,22630,22610,22600];
get_skill_order({10503, 7}) -> [22610,22630,22610,22600];
get_skill_order({10503, 8}) -> [22610,22630,22610,22600];
get_skill_order({10503, 9}) -> [22610,22630,22610,22600];
get_skill_order({10503, 10}) -> [22610,22630,22610,22600];
get_skill_order({10503, 11}) -> [22610,22630,22610,22600];
get_skill_order({10503, 12}) -> [22610,22630,22610,22600];
get_skill_order({10503, 13}) -> [22610,22630,22610,22600];
get_skill_order({10504, 5}) -> [50910,50930,50910,50900];
get_skill_order({10504, 6}) -> [50910,50930,50910,50900];
get_skill_order({10504, 7}) -> [50910,50930,50910,50900];
get_skill_order({10504, 8}) -> [50910,50930,50910,50900];
get_skill_order({10504, 9}) -> [50910,50930,50910,50900];
get_skill_order({10504, 10}) -> [50910,50930,50910,50900];
get_skill_order({10504, 11}) -> [50910,50930,50910,50900];
get_skill_order({10504, 12}) -> [50910,50930,50910,50900];
get_skill_order({10504, 13}) -> [50910,50930,50910,50900];
get_skill_order({10505, 5}) -> [22010,22030,22010,22000];
get_skill_order({10505, 6}) -> [22010,22030,22010,22000];
get_skill_order({10505, 7}) -> [22010,22030,22010,22000];
get_skill_order({10505, 8}) -> [22010,22030,22010,22000];
get_skill_order({10505, 9}) -> [22010,22030,22010,22000];
get_skill_order({10505, 10}) -> [22010,22030,22010,22000];
get_skill_order({10505, 11}) -> [22010,22030,22010,22000];
get_skill_order({10505, 12}) -> [22010,22030,22010,22000];
get_skill_order({10505, 13}) -> [22010,22030,22010,22000];
get_skill_order({10506, 5}) -> [25410,25430,25410,25400];
get_skill_order({10506, 6}) -> [25410,25430,25410,25400];
get_skill_order({10506, 7}) -> [25410,25430,25410,25400];
get_skill_order({10506, 8}) -> [25410,25430,25410,25400];
get_skill_order({10506, 9}) -> [25410,25430,25410,25400];
get_skill_order({10507, 5}) -> [24310,24330,24310,24300];
get_skill_order({10507, 6}) -> [24310,24330,24310,24300];
get_skill_order({10507, 7}) -> [24310,24330,24310,24300];
get_skill_order({10507, 8}) -> [24310,24330,24310,24300];
get_skill_order({10507, 9}) -> [24310,24330,24310,24300];
get_skill_order({10507, 10}) -> [24310,24330,24310,24300];
get_skill_order({10507, 11}) -> [24310,24330,24310,24300];
get_skill_order({10507, 12}) -> [24310,24330,24310,24300];
get_skill_order({10507, 13}) -> [24310,24330,24310,24300];
get_skill_order({10508, 5}) -> [25310,25330,25310,25300];
get_skill_order({10508, 6}) -> [25310,25330,25310,25300];
get_skill_order({10508, 7}) -> [25310,25330,25310,25300];
get_skill_order({10508, 8}) -> [25310,25330,25310,25300];
get_skill_order({10508, 9}) -> [25310,25330,25310,25300];
get_skill_order({10509, 5}) -> [24010,24030,24010,24000];
get_skill_order({10509, 6}) -> [24010,24030,24010,24000];
get_skill_order({10509, 7}) -> [24010,24030,24010,24000];
get_skill_order({10509, 8}) -> [24010,24030,24010,24000];
get_skill_order({10509, 9}) -> [24010,24030,24010,24000];
get_skill_order({10510, 5}) -> [51310,51330,51300,51300];
get_skill_order({10510, 6}) -> [51310,51330,51300,51300];
get_skill_order({10510, 7}) -> [51310,51330,51300,51300];
get_skill_order({10510, 8}) -> [51310,51330,51300,51300];
get_skill_order({10510, 9}) -> [51310,51330,51300,51300];
get_skill_order({10510, 10}) -> [51310,51330,51300,51300];
get_skill_order({10510, 11}) -> [51310,51330,51300,51300];
get_skill_order({10510, 12}) -> [51310,51330,51300,51300];
get_skill_order({10510, 13}) -> [51310,51330,51300,51300];
get_skill_order({10511, 5}) -> [51810,51830,51800,51800];
get_skill_order({10511, 6}) -> [51810,51830,51800,51800];
get_skill_order({10511, 7}) -> [51810,51830,51800,51800];
get_skill_order({10511, 8}) -> [51810,51830,51800,51800];
get_skill_order({10511, 9}) -> [51810,51830,51800,51800];
get_skill_order({10511, 10}) -> [51810,51830,51800,51800];
get_skill_order({10511, 11}) -> [51810,51830,51800,51800];
get_skill_order({10511, 12}) -> [51810,51830,51800,51800];
get_skill_order({10511, 13}) -> [51810,51830,51800,51800];
get_skill_order({10512, 5}) -> [52610,52630,52610,52600];
get_skill_order({10512, 6}) -> [52610,52630,52610,52600];
get_skill_order({10512, 7}) -> [52610,52630,52610,52600];
get_skill_order({10512, 8}) -> [52610,52630,52610,52600];
get_skill_order({10512, 9}) -> [52610,52630,52610,52600];
get_skill_order({10512, 10}) -> [52610,52630,52610,52600];
get_skill_order({10512, 11}) -> [52610,52630,52610,52600];
get_skill_order({10512, 12}) -> [52610,52630,52610,52600];
get_skill_order({10512, 13}) -> [52610,52630,52610,52600];
get_skill_order({20101, 1}) -> [27210,27200,27200,27200];
get_skill_order({20201, 2}) -> [27310,27300,27300,27300];
get_skill_order({20202, 2}) -> [27410,27400,27400,27400];
get_skill_order({20301, 3}) -> [27510,27500,27500,27500];
get_skill_order({20302, 3}) -> [27610,27600,27600,27600];
get_skill_order({20303, 3}) -> [27710,27700,27700,27700];
get_skill_order({20304, 3}) -> [27810,27800,27800,27800];
get_skill_order({20305, 3}) -> [27910,27900,27900,27900];
get_skill_order({20401, 4}) -> [20530,20510,20500,20510];
get_skill_order({20401, 5}) -> [20530,20510,20500,20510];
get_skill_order({20402, 4}) -> [21030,21010,21000,21010];
get_skill_order({20402, 5}) -> [21030,21010,21000,21010];
get_skill_order({20403, 4}) -> [28410,28430,28410,28400];
get_skill_order({20403, 5}) -> [28410,28430,28410,28400];
get_skill_order({20404, 4}) -> [28010,28000,28000,28000];
get_skill_order({20404, 5}) -> [28010,28000,28000,28000];
get_skill_order({20405, 4}) -> [21210,21230,21210,21200];
get_skill_order({20405, 5}) -> [21210,21230,21210,21200];
get_skill_order({20501, 5}) -> [20810,20830,20810,20800];
get_skill_order({20501, 6}) -> [20810,20830,20810,20800];
get_skill_order({20501, 7}) -> [20810,20830,20810,20800];
get_skill_order({20501, 8}) -> [20810,20830,20810,20800];
get_skill_order({20501, 9}) -> [20810,20830,20810,20800];
get_skill_order({20501, 10}) -> [20810,20830,20810,20800];
get_skill_order({20501, 11}) -> [20810,20830,20810,20800];
get_skill_order({20501, 12}) -> [20810,20830,20810,20800];
get_skill_order({20501, 13}) -> [20810,20830,20810,20800];
get_skill_order({20502, 5}) -> [22410,22430,22410,22400];
get_skill_order({20502, 6}) -> [22410,22430,22410,22400];
get_skill_order({20502, 7}) -> [22410,22430,22410,22400];
get_skill_order({20502, 8}) -> [22410,22430,22410,22400];
get_skill_order({20502, 9}) -> [22410,22430,22410,22400];
get_skill_order({20502, 10}) -> [22410,22430,22410,22400];
get_skill_order({20502, 11}) -> [22410,22430,22410,22400];
get_skill_order({20502, 12}) -> [22410,22430,22410,22400];
get_skill_order({20502, 13}) -> [22410,22430,22410,22400];
get_skill_order({20503, 5}) -> [20910,20930,20900,20900];
get_skill_order({20503, 6}) -> [20910,20930,20900,20900];
get_skill_order({20503, 7}) -> [20910,20930,20900,20900];
get_skill_order({20503, 8}) -> [20910,20930,20900,20900];
get_skill_order({20503, 9}) -> [20910,20930,20900,20900];
get_skill_order({20504, 5}) -> [21310,21310,21310,21310];
get_skill_order({20504, 6}) -> [21310,21310,21310,21310];
get_skill_order({20504, 7}) -> [21310,21310,21310,21310];
get_skill_order({20504, 8}) -> [21310,21310,21310,21310];
get_skill_order({20504, 9}) -> [21310,21310,21310,21310];
get_skill_order({20504, 10}) -> [21310,21310,21310,21310];
get_skill_order({20504, 11}) -> [21310,21310,21310,21310];
get_skill_order({20504, 12}) -> [21310,21310,21310,21310];
get_skill_order({20504, 13}) -> [21310,21310,21310,21310];
get_skill_order({20505, 5}) -> [24410,24430,24410,24400];
get_skill_order({20505, 6}) -> [24410,24430,24410,24400];
get_skill_order({20505, 7}) -> [24410,24430,24410,24400];
get_skill_order({20505, 8}) -> [24410,24430,24410,24400];
get_skill_order({20505, 9}) -> [24410,24430,24410,24400];
get_skill_order({20505, 10}) -> [24410,24430,24410,24400];
get_skill_order({20505, 11}) -> [24410,24430,24410,24400];
get_skill_order({20505, 12}) -> [24410,24430,24410,24400];
get_skill_order({20505, 13}) -> [24410,24430,24410,24400];
get_skill_order({20506, 5}) -> [22310,22330,22310,22300];
get_skill_order({20506, 6}) -> [22310,22330,22310,22300];
get_skill_order({20506, 7}) -> [22310,22330,22310,22300];
get_skill_order({20506, 8}) -> [22310,22330,22310,22300];
get_skill_order({20506, 9}) -> [22310,22330,22310,22300];
get_skill_order({20507, 5}) -> [50710,50730,50710,50700];
get_skill_order({20507, 6}) -> [50710,50730,50710,50700];
get_skill_order({20507, 7}) -> [50710,50730,50710,50700];
get_skill_order({20507, 8}) -> [50710,50730,50710,50700];
get_skill_order({20507, 9}) -> [50710,50730,50710,50700];
get_skill_order({20507, 10}) -> [50710,50730,50710,50700];
get_skill_order({20507, 11}) -> [50710,50730,50710,50700];
get_skill_order({20507, 12}) -> [50710,50730,50710,50700];
get_skill_order({20507, 13}) -> [50710,50730,50710,50700];
get_skill_order({20508, 5}) -> [50610,50630,50610,50600];
get_skill_order({20508, 6}) -> [50610,50630,50610,50600];
get_skill_order({20508, 7}) -> [50610,50630,50610,50600];
get_skill_order({20508, 8}) -> [50610,50630,50610,50600];
get_skill_order({20508, 9}) -> [50610,50630,50610,50600];
get_skill_order({20508, 10}) -> [50610,50630,50610,50600];
get_skill_order({20508, 11}) -> [50610,50630,50610,50600];
get_skill_order({20508, 12}) -> [50610,50630,50610,50600];
get_skill_order({20508, 13}) -> [50610,50630,50610,50600];
get_skill_order({20509, 5}) -> [51210,51230,51210,51200];
get_skill_order({20509, 6}) -> [51210,51230,51210,51200];
get_skill_order({20509, 7}) -> [51210,51230,51210,51200];
get_skill_order({20509, 8}) -> [51210,51230,51210,51200];
get_skill_order({20509, 9}) -> [51210,51230,51210,51200];
get_skill_order({20509, 10}) -> [51210,51230,51210,51200];
get_skill_order({20509, 11}) -> [51210,51230,51210,51200];
get_skill_order({20509, 12}) -> [51210,51230,51210,51200];
get_skill_order({20509, 13}) -> [51210,51230,51210,51200];
get_skill_order({20510, 5}) -> [52010,52000,52010,52000];
get_skill_order({20510, 6}) -> [52010,52000,52010,52000];
get_skill_order({20510, 7}) -> [52010,52000,52010,52000];
get_skill_order({20510, 8}) -> [52010,52000,52010,52000];
get_skill_order({20510, 9}) -> [52010,52000,52010,52000];
get_skill_order({20510, 10}) -> [52010,52000,52010,52000];
get_skill_order({20510, 11}) -> [52010,52000,52010,52000];
get_skill_order({20510, 12}) -> [52010,52000,52010,52000];
get_skill_order({20510, 13}) -> [52010,52000,52010,52000];
get_skill_order({20511, 5}) -> [52310,52330,52300,52300];
get_skill_order({20511, 6}) -> [52310,52330,52300,52300];
get_skill_order({20511, 7}) -> [52310,52330,52300,52300];
get_skill_order({20511, 8}) -> [52310,52330,52300,52300];
get_skill_order({20511, 9}) -> [52310,52330,52300,52300];
get_skill_order({20511, 10}) -> [52310,52330,52300,52300];
get_skill_order({20511, 11}) -> [52310,52330,52300,52300];
get_skill_order({20511, 12}) -> [52310,52330,52300,52300];
get_skill_order({20511, 13}) -> [52310,52330,52300,52300];
get_skill_order({20512, 5}) -> [52810,52830,52810,52800];
get_skill_order({20512, 6}) -> [52810,52830,52810,52800];
get_skill_order({20512, 7}) -> [52810,52830,52810,52800];
get_skill_order({20512, 8}) -> [52810,52830,52810,52800];
get_skill_order({20512, 9}) -> [52810,52830,52810,52800];
get_skill_order({20512, 10}) -> [52810,52830,52810,52800];
get_skill_order({20512, 11}) -> [52810,52830,52810,52800];
get_skill_order({20512, 12}) -> [52810,52830,52810,52800];
get_skill_order({20512, 13}) -> [52810,52830,52810,52800];
get_skill_order({30101, 1}) -> [26510,26500,26500,26500];
get_skill_order({30201, 2}) -> [26610,26600,26600,26600];
get_skill_order({30202, 2}) -> [26710,26700,26700,26700];
get_skill_order({30301, 3}) -> [26810,26800,26800,26800];
get_skill_order({30302, 3}) -> [26910,26900,26900,26900];
get_skill_order({30303, 3}) -> [20210,20200,20200,20200];
get_skill_order({30304, 3}) -> [20110,20100,20100,20100];
get_skill_order({30305, 3}) -> [22110,22100,22100,22100];
get_skill_order({30401, 4}) -> [27130,27110,27100,27110];
get_skill_order({30401, 5}) -> [27130,27110,27100,27110];
get_skill_order({30402, 4}) -> [15710,15730,15710,15700];
get_skill_order({30402, 5}) -> [15710,15730,15710,15700];
get_skill_order({30402, 6}) -> [15710,15730,15710,15700];
get_skill_order({30402, 7}) -> [15710,15730,15710,15700];
get_skill_order({30402, 8}) -> [15710,15730,15710,15700];
get_skill_order({30402, 9}) -> [15710,15730,15710,15700];
get_skill_order({30403, 4}) -> [31110,31130,31110,31100];
get_skill_order({30403, 5}) -> [31110,31130,31110,31100];
get_skill_order({30404, 4}) -> [31010,31030,31010,31000];
get_skill_order({30404, 5}) -> [31010,31030,31010,31000];
get_skill_order({30405, 4}) -> [21710,21730,21710,21700];
get_skill_order({30405, 5}) -> [21710,21730,21710,21700];
get_skill_order({30501, 5}) -> [20310,20330,20300,20300];
get_skill_order({30501, 6}) -> [20310,20330,20300,20300];
get_skill_order({30501, 7}) -> [20310,20330,20300,20300];
get_skill_order({30501, 8}) -> [20310,20330,20300,20300];
get_skill_order({30501, 9}) -> [20310,20330,20300,20300];
get_skill_order({30501, 10}) -> [20310,20330,20300,20300];
get_skill_order({30501, 11}) -> [20310,20330,20300,20300];
get_skill_order({30501, 12}) -> [20310,20330,20300,20300];
get_skill_order({30501, 13}) -> [20310,20330,20300,20300];
get_skill_order({30502, 5}) -> [24810,24830,24800,24800];
get_skill_order({30502, 6}) -> [24810,24830,24800,24800];
get_skill_order({30502, 7}) -> [24810,24830,24800,24800];
get_skill_order({30502, 8}) -> [24810,24830,24800,24800];
get_skill_order({30502, 9}) -> [24810,24830,24800,24800];
get_skill_order({30502, 10}) -> [24810,24830,24800,24800];
get_skill_order({30502, 11}) -> [24810,24830,24800,24800];
get_skill_order({30502, 12}) -> [24810,24830,24800,24800];
get_skill_order({30502, 13}) -> [24810,24830,24800,24800];
get_skill_order({30503, 5}) -> [24710,24730,24710,24700];
get_skill_order({30503, 6}) -> [24710,24730,24710,24700];
get_skill_order({30503, 7}) -> [24710,24730,24710,24700];
get_skill_order({30503, 8}) -> [24710,24730,24710,24700];
get_skill_order({30503, 9}) -> [24710,24730,24710,24700];
get_skill_order({30504, 5}) -> [24210,24230,24210,24200];
get_skill_order({30504, 6}) -> [24210,24230,24210,24200];
get_skill_order({30504, 7}) -> [24210,24230,24210,24200];
get_skill_order({30504, 8}) -> [24210,24230,24210,24200];
get_skill_order({30504, 9}) -> [24210,24230,24210,24200];
get_skill_order({30504, 10}) -> [24210,24230,24210,24200];
get_skill_order({30504, 11}) -> [24210,24230,24210,24200];
get_skill_order({30504, 12}) -> [24210,24230,24210,24200];
get_skill_order({30504, 13}) -> [24210,24230,24210,24200];
get_skill_order({30505, 5}) -> [31210,31230,31210,31200];
get_skill_order({30505, 6}) -> [31210,31230,31210,31200];
get_skill_order({30505, 7}) -> [31210,31230,31210,31200];
get_skill_order({30505, 8}) -> [31210,31230,31210,31200];
get_skill_order({30505, 9}) -> [31210,31230,31210,31200];
get_skill_order({30506, 5}) -> [15010,15030,15010,15000];
get_skill_order({30506, 6}) -> [15010,15030,15010,15000];
get_skill_order({30506, 7}) -> [15010,15030,15010,15000];
get_skill_order({30506, 8}) -> [15010,15030,15010,15000];
get_skill_order({30506, 9}) -> [15010,15030,15010,15000];
get_skill_order({30506, 10}) -> [15010,15030,15010,15000];
get_skill_order({30506, 11}) -> [15010,15030,15010,15000];
get_skill_order({30506, 12}) -> [15010,15030,15010,15000];
get_skill_order({30506, 13}) -> [15010,15030,15010,15000];
get_skill_order({30507, 5}) -> [50410,50430,50400,50400];
get_skill_order({30507, 6}) -> [50410,50430,50400,50400];
get_skill_order({30507, 7}) -> [50410,50430,50400,50400];
get_skill_order({30507, 8}) -> [50410,50430,50400,50400];
get_skill_order({30507, 9}) -> [50410,50430,50400,50400];
get_skill_order({30507, 10}) -> [50410,50430,50400,50400];
get_skill_order({30507, 11}) -> [50410,50430,50400,50400];
get_skill_order({30507, 12}) -> [50410,50430,50400,50400];
get_skill_order({30507, 13}) -> [50410,50430,50400,50400];
get_skill_order({30508, 5}) -> [50310,50330,50300,50300];
get_skill_order({30508, 6}) -> [50310,50330,50300,50300];
get_skill_order({30508, 7}) -> [50310,50330,50300,50300];
get_skill_order({30508, 8}) -> [50310,50330,50300,50300];
get_skill_order({30508, 9}) -> [50310,50330,50300,50300];
get_skill_order({30508, 10}) -> [50310,50330,50300,50300];
get_skill_order({30508, 11}) -> [50310,50330,50300,50300];
get_skill_order({30508, 12}) -> [50310,50330,50300,50300];
get_skill_order({30508, 13}) -> [50310,50330,50300,50300];
get_skill_order({30509, 5}) -> [51510,51530,51500,51500];
get_skill_order({30509, 6}) -> [51510,51530,51500,51500];
get_skill_order({30509, 7}) -> [51510,51530,51500,51500];
get_skill_order({30509, 8}) -> [51510,51530,51500,51500];
get_skill_order({30509, 9}) -> [51510,51530,51500,51500];
get_skill_order({30509, 10}) -> [51510,51530,51500,51500];
get_skill_order({30509, 11}) -> [51510,51530,51500,51500];
get_skill_order({30509, 12}) -> [51510,51530,51500,51500];
get_skill_order({30509, 13}) -> [51510,51530,51500,51500];
get_skill_order({30510, 5}) -> [51710,51730,51710,51700];
get_skill_order({30510, 6}) -> [51710,51730,51710,51700];
get_skill_order({30510, 7}) -> [51710,51730,51710,51700];
get_skill_order({30510, 8}) -> [51710,51730,51710,51700];
get_skill_order({30510, 9}) -> [51710,51730,51710,51700];
get_skill_order({30510, 10}) -> [51710,51730,51710,51700];
get_skill_order({30510, 11}) -> [51710,51730,51710,51700];
get_skill_order({30510, 12}) -> [51710,51730,51710,51700];
get_skill_order({30510, 13}) -> [51710,51730,51710,51700];
get_skill_order({30511, 5}) -> [52210,52230,52200,52200];
get_skill_order({30511, 6}) -> [52210,52230,52200,52200];
get_skill_order({30511, 7}) -> [52210,52230,52200,52200];
get_skill_order({30511, 8}) -> [52210,52230,52200,52200];
get_skill_order({30511, 9}) -> [52210,52230,52200,52200];
get_skill_order({30511, 10}) -> [52210,52230,52200,52200];
get_skill_order({30511, 11}) -> [52210,52230,52200,52200];
get_skill_order({30511, 12}) -> [52210,52230,52200,52200];
get_skill_order({30511, 13}) -> [52210,52230,52200,52200];
get_skill_order({30512, 5}) -> [52710,52730,52710,52700];
get_skill_order({30512, 6}) -> [52710,52730,52710,52700];
get_skill_order({30512, 7}) -> [52710,52730,52710,52700];
get_skill_order({30512, 8}) -> [52710,52730,52710,52700];
get_skill_order({30512, 9}) -> [52710,52730,52710,52700];
get_skill_order({30512, 10}) -> [52710,52730,52710,52700];
get_skill_order({30512, 11}) -> [52710,52730,52710,52700];
get_skill_order({30512, 12}) -> [52710,52730,52710,52700];
get_skill_order({30512, 13}) -> [52710,52730,52710,52700];
get_skill_order({40301, 3}) -> [28110,28100,28100,28100];
get_skill_order({40401, 4}) -> [22810,22830,22810,22800];
get_skill_order({40401, 5}) -> [22810,22830,22810,22800];
get_skill_order({40402, 4}) -> [24510,24530,24510,24500];
get_skill_order({40402, 5}) -> [24510,24530,24510,24500];
get_skill_order({40403, 4}) -> [20410,20430,20400,20400];
get_skill_order({40403, 5}) -> [20410,20430,20400,20400];
get_skill_order({40404, 4}) -> [25710,25730,25710,25700];
get_skill_order({40404, 5}) -> [25710,25730,25710,25700];
get_skill_order({40501, 5}) -> [25030,25010,25000,25000];
get_skill_order({40501, 6}) -> [25030,25010,25000,25000];
get_skill_order({40501, 7}) -> [25030,25010,25000,25000];
get_skill_order({40501, 8}) -> [25030,25010,25000,25000];
get_skill_order({40501, 9}) -> [25030,25010,25000,25000];
get_skill_order({40502, 5}) -> [15210,15230,15200,15200];
get_skill_order({40502, 6}) -> [15210,15230,15200,15200];
get_skill_order({40502, 7}) -> [15210,15230,15200,15200];
get_skill_order({40502, 8}) -> [15210,15230,15200,15200];
get_skill_order({40502, 9}) -> [15210,15230,15200,15200];
get_skill_order({40502, 10}) -> [15210,15230,15200,15200];
get_skill_order({40502, 11}) -> [15210,15230,15200,15200];
get_skill_order({40502, 12}) -> [15210,15230,15200,15200];
get_skill_order({40502, 13}) -> [15210,15230,15200,15200];
get_skill_order({40503, 5}) -> [25610,25630,25610,25600];
get_skill_order({40503, 6}) -> [25610,25630,25610,25600];
get_skill_order({40503, 7}) -> [25610,25630,25610,25600];
get_skill_order({40503, 8}) -> [25610,25630,25610,25600];
get_skill_order({40503, 9}) -> [25610,25630,25610,25600];
get_skill_order({40503, 10}) -> [25610,25630,25610,25600];
get_skill_order({40503, 11}) -> [25610,25630,25610,25600];
get_skill_order({40503, 12}) -> [25610,25630,25610,25600];
get_skill_order({40503, 13}) -> [25610,25630,25610,25600];
get_skill_order({40504, 5}) -> [51010,51000,51010,51000];
get_skill_order({40504, 6}) -> [51010,51000,51010,51000];
get_skill_order({40504, 7}) -> [51010,51000,51010,51000];
get_skill_order({40504, 8}) -> [51010,51000,51010,51000];
get_skill_order({40504, 9}) -> [51010,51000,51010,51000];
get_skill_order({40504, 10}) -> [51010,51000,51010,51000];
get_skill_order({40504, 11}) -> [51010,51000,51010,51000];
get_skill_order({40504, 12}) -> [51010,51000,51010,51000];
get_skill_order({40504, 13}) -> [51010,51000,51010,51000];
get_skill_order({40505, 5}) -> [24110,24100,24100,24100];
get_skill_order({40505, 6}) -> [24110,24100,24100,24100];
get_skill_order({40505, 7}) -> [24110,24100,24100,24100];
get_skill_order({40505, 8}) -> [24110,24100,24100,24100];
get_skill_order({40505, 9}) -> [24110,24100,24100,24100];
get_skill_order({40506, 5}) -> [24910,24930,24900,24900];
get_skill_order({40506, 6}) -> [24910,24930,24900,24900];
get_skill_order({40506, 7}) -> [24910,24930,24900,24900];
get_skill_order({40506, 8}) -> [24910,24930,24900,24900];
get_skill_order({40506, 9}) -> [24910,24930,24900,24900];
get_skill_order({40506, 10}) -> [24910,24930,24900,24900];
get_skill_order({40506, 11}) -> [24910,24930,24900,24900];
get_skill_order({40506, 12}) -> [24910,24930,24900,24900];
get_skill_order({40506, 13}) -> [24910,24930,24900,24900];
get_skill_order({40507, 5}) -> [50810,50830,50810,50800];
get_skill_order({40507, 6}) -> [50810,50830,50810,50800];
get_skill_order({40507, 7}) -> [50810,50830,50810,50800];
get_skill_order({40507, 8}) -> [50810,50830,50810,50800];
get_skill_order({40507, 9}) -> [50810,50830,50810,50800];
get_skill_order({40507, 10}) -> [50810,50830,50810,50800];
get_skill_order({40507, 11}) -> [50810,50830,50810,50800];
get_skill_order({40507, 12}) -> [50810,50830,50810,50800];
get_skill_order({40507, 13}) -> [50810,50830,50810,50800];
get_skill_order({40508, 5}) -> [51410,51430,51400,51400];
get_skill_order({40508, 6}) -> [51410,51430,51400,51400];
get_skill_order({40508, 7}) -> [51410,51430,51400,51400];
get_skill_order({40508, 8}) -> [51410,51430,51400,51400];
get_skill_order({40508, 9}) -> [51410,51430,51400,51400];
get_skill_order({40508, 10}) -> [51410,51430,51400,51400];
get_skill_order({40508, 11}) -> [51410,51430,51400,51400];
get_skill_order({40508, 12}) -> [51410,51430,51400,51400];
get_skill_order({40508, 13}) -> [51410,51430,51400,51400];
get_skill_order({40509, 5}) -> [51910,51930,51900,51900];
get_skill_order({40509, 6}) -> [51910,51930,51900,51900];
get_skill_order({40509, 7}) -> [51910,51930,51900,51900];
get_skill_order({40509, 8}) -> [51910,51930,51900,51900];
get_skill_order({40509, 9}) -> [51910,51930,51900,51900];
get_skill_order({40509, 10}) -> [51910,51930,51900,51900];
get_skill_order({40509, 11}) -> [51910,51930,51900,51900];
get_skill_order({40509, 12}) -> [51910,51930,51900,51900];
get_skill_order({40509, 13}) -> [51910,51930,51900,51900];
get_skill_order({40510, 5}) -> [52510,52500,52500,52500];
get_skill_order({40510, 6}) -> [52510,52500,52500,52500];
get_skill_order({40510, 7}) -> [52510,52500,52500,52500];
get_skill_order({40510, 8}) -> [52510,52500,52500,52500];
get_skill_order({40510, 9}) -> [52510,52500,52500,52500];
get_skill_order({40510, 10}) -> [52510,52500,52500,52500];
get_skill_order({40510, 11}) -> [52510,52500,52500,52500];
get_skill_order({40510, 12}) -> [52510,52500,52500,52500];
get_skill_order({40510, 13}) -> [52510,52500,52500,52500];
get_skill_order({50301, 3}) -> [28210,28200,28200,28200];
get_skill_order({50401, 4}) -> [28310,28300,28300,28300];
get_skill_order({50401, 5}) -> [28310,28300,28300,28300];
get_skill_order({50402, 4}) -> [25210,25200,25200,25200];
get_skill_order({50402, 5}) -> [25210,25200,25200,25200];
get_skill_order({50403, 4}) -> [28510,28530,28510,28500];
get_skill_order({50403, 5}) -> [28510,28530,28510,28500];
get_skill_order({50404, 4}) -> [28610,28630,28610,28600];
get_skill_order({50404, 5}) -> [28610,28630,28610,28600];
get_skill_order({50501, 5}) -> [22710,22730,22710,22700];
get_skill_order({50501, 6}) -> [22710,22730,22710,22700];
get_skill_order({50501, 7}) -> [22710,22730,22710,22700];
get_skill_order({50501, 8}) -> [22710,22730,22710,22700];
get_skill_order({50501, 9}) -> [22710,22730,22710,22700];
get_skill_order({50502, 5}) -> [21410,21430,21400,21400];
get_skill_order({50502, 6}) -> [21410,21430,21400,21400];
get_skill_order({50502, 7}) -> [21410,21430,21400,21400];
get_skill_order({50502, 8}) -> [21410,21430,21400,21400];
get_skill_order({50502, 9}) -> [21410,21430,21400,21400];
get_skill_order({50502, 10}) -> [21410,21430,21400,21400];
get_skill_order({50502, 11}) -> [21410,21430,21400,21400];
get_skill_order({50502, 12}) -> [21410,21430,21400,21400];
get_skill_order({50502, 13}) -> [21410,21430,21400,21400];
get_skill_order({50503, 5}) -> [51110,51130,51110,51100];
get_skill_order({50503, 6}) -> [51110,51130,51110,51100];
get_skill_order({50503, 7}) -> [51110,51130,51110,51100];
get_skill_order({50503, 8}) -> [51110,51130,51110,51100];
get_skill_order({50503, 9}) -> [51110,51130,51110,51100];
get_skill_order({50503, 10}) -> [51110,51130,51110,51100];
get_skill_order({50503, 11}) -> [51110,51130,51110,51100];
get_skill_order({50503, 12}) -> [51110,51130,51110,51100];
get_skill_order({50503, 13}) -> [51110,51130,51110,51100];
get_skill_order({50504, 5}) -> [15310,15330,15300,15300];
get_skill_order({50504, 6}) -> [15310,15330,15300,15300];
get_skill_order({50504, 7}) -> [15310,15330,15300,15300];
get_skill_order({50504, 8}) -> [15310,15330,15300,15300];
get_skill_order({50504, 9}) -> [15310,15330,15300,15300];
get_skill_order({50504, 10}) -> [15310,15330,15300,15300];
get_skill_order({50504, 11}) -> [15310,15330,15300,15300];
get_skill_order({50504, 12}) -> [15310,15330,15300,15300];
get_skill_order({50504, 13}) -> [15310,15330,15300,15300];
get_skill_order({50505, 5}) -> [25110,25130,25110,25100];
get_skill_order({50505, 6}) -> [25110,25130,25110,25100];
get_skill_order({50505, 7}) -> [25110,25130,25110,25100];
get_skill_order({50505, 8}) -> [25110,25130,25110,25100];
get_skill_order({50505, 9}) -> [25110,25130,25110,25100];
get_skill_order({50505, 10}) -> [25110,25130,25110,25100];
get_skill_order({50505, 11}) -> [25110,25130,25110,25100];
get_skill_order({50505, 12}) -> [25110,25130,25110,25100];
get_skill_order({50505, 13}) -> [25110,25130,25110,25100];
get_skill_order({50506, 5}) -> [22210,22230,22210,22200];
get_skill_order({50506, 6}) -> [22210,22230,22210,22200];
get_skill_order({50506, 7}) -> [22210,22230,22210,22200];
get_skill_order({50506, 8}) -> [22210,22230,22210,22200];
get_skill_order({50506, 9}) -> [22210,22230,22210,22200];
get_skill_order({50507, 5}) -> [50510,50530,50500,50500];
get_skill_order({50507, 6}) -> [50510,50530,50500,50500];
get_skill_order({50507, 7}) -> [50510,50530,50500,50500];
get_skill_order({50507, 8}) -> [50510,50530,50500,50500];
get_skill_order({50507, 9}) -> [50510,50530,50500,50500];
get_skill_order({50507, 10}) -> [50510,50530,50500,50500];
get_skill_order({50507, 11}) -> [50510,50530,50500,50500];
get_skill_order({50507, 12}) -> [50510,50530,50500,50500];
get_skill_order({50507, 13}) -> [50510,50530,50500,50500];
get_skill_order({50508, 5}) -> [51610,51630,51610,51600];
get_skill_order({50508, 6}) -> [51610,51630,51610,51600];
get_skill_order({50508, 7}) -> [51610,51630,51610,51600];
get_skill_order({50508, 8}) -> [51610,51630,51610,51600];
get_skill_order({50508, 9}) -> [51610,51630,51610,51600];
get_skill_order({50508, 10}) -> [51610,51630,51610,51600];
get_skill_order({50508, 11}) -> [51610,51630,51610,51600];
get_skill_order({50508, 12}) -> [51610,51630,51610,51600];
get_skill_order({50508, 13}) -> [51610,51630,51610,51600];
get_skill_order({50509, 5}) -> [52110,52100,52110,52100];
get_skill_order({50509, 6}) -> [52110,52100,52110,52100];
get_skill_order({50509, 7}) -> [52110,52100,52110,52100];
get_skill_order({50509, 8}) -> [52110,52100,52110,52100];
get_skill_order({50509, 9}) -> [52110,52100,52110,52100];
get_skill_order({50509, 10}) -> [52110,52100,52110,52100];
get_skill_order({50509, 11}) -> [52110,52100,52110,52100];
get_skill_order({50509, 12}) -> [52110,52100,52110,52100];
get_skill_order({50509, 13}) -> [52110,52100,52110,52100];
get_skill_order({50510, 5}) -> [52410,52430,52410,52400];
get_skill_order({50510, 6}) -> [52410,52430,52410,52400];
get_skill_order({50510, 7}) -> [52410,52430,52410,52400];
get_skill_order({50510, 8}) -> [52410,52430,52410,52400];
get_skill_order({50510, 9}) -> [52410,52430,52410,52400];
get_skill_order({50510, 10}) -> [52410,52430,52410,52400];
get_skill_order({50510, 11}) -> [52410,52430,52410,52400];
get_skill_order({50510, 12}) -> [52410,52430,52410,52400];
get_skill_order({50510, 13}) -> [52410,52430,52410,52400];
get_skill_order(_Info)-> ?ERR("get_skill_order_data_not_exist===>~w", [_Info]), undefined.

get_star_group_attr({10101, 1}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10201, 2}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10202, 2}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10301, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10302, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10303, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10304, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10305, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10401, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10401, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10402, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10402, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10403, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10403, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10404, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10404, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10405, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10405, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10501, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10502, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10502, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10503, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10503, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10504, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10504, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10505, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10505, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10506, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10506, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10506, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10506, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10506, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10507, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10508, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10508, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10508, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10508, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10508, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10509, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10509, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10509, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10509, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10509, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10510, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10511, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10511, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({10512, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({10512, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20101, 1}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20201, 2}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20202, 2}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20301, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20302, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20303, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20304, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20305, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20401, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20401, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20402, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20402, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20403, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20403, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20404, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20404, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20405, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20405, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20501, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20502, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20502, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20503, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20503, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20503, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20503, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20503, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20504, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20505, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20505, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20506, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20506, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20506, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20506, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20506, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20507, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20508, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20508, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20509, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20509, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20510, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20510, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20511, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20511, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({20512, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({20512, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30101, 1}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30201, 2}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30202, 2}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30301, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30302, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30303, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30304, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30305, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30401, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30401, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30402, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30402, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30402, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30402, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30402, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30402, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30403, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30403, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30404, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30404, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30405, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30405, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30501, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30502, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30502, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30503, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30503, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30503, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30503, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30503, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30504, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30505, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30505, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30505, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30505, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30505, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30506, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30507, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30507, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30508, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30508, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30509, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30509, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30510, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30510, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30511, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30511, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({30512, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({30512, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40301, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40401, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40401, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40402, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40402, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40403, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40403, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40404, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40404, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40501, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40501, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40501, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40501, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40501, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40502, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40503, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40503, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40504, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40504, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40505, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40505, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40505, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40505, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40505, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40506, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40507, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40507, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40508, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40508, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40509, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40509, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({40510, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({40510, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50301, 3}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50401, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50401, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50402, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50402, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50403, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50403, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50404, 4}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50404, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50501, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50501, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50501, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50501, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50501, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50502, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50503, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50503, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50504, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50504, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50505, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50505, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50506, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50506, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50506, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50506, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50506, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50507, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50508, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50508, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50509, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50509, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr({50510, 5}) -> 
	#partner_lev_data{
		add_hp = 1000
		,add_atk = 1000
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 6}) -> 
	#partner_lev_data{
		add_hp = 1500
		,add_atk = 1400
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 7}) -> 
	#partner_lev_data{
		add_hp = 2250
		,add_atk = 1960
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 8}) -> 
	#partner_lev_data{
		add_hp = 3375
		,add_atk = 2744
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 9}) -> 
	#partner_lev_data{
		add_hp = 5062
		,add_atk = 3841
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 10}) -> 
	#partner_lev_data{
		add_hp = 7593
		,add_atk = 5377
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 11}) -> 
	#partner_lev_data{
		add_hp = 9870
		,add_atk = 6452
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 12}) -> 
	#partner_lev_data{
		add_hp = 12831
		,add_atk = 7742
		,add_def = 1000
		,add_speed = 1000
	};
get_star_group_attr({50510, 13}) -> 
	#partner_lev_data{
		add_hp = 15397
		,add_atk = 8903
		,add_def = 1200
		,add_speed = 1000
	};
get_star_group_attr(_Info)-> ?ERR("get_star_group_attr_data_not_exist===>~w", [_Info]), undefined.

get_star_get_item1(1) -> [{22,100},{10001,2}];
get_star_get_item1(2) -> [{22,200},{10001,5}];
get_star_get_item1(3) -> [{22,500},{10001,10},{11,10}];
get_star_get_item1(4) -> [{22,1000},{10001,25},{11,25}];
get_star_get_item1(5) -> [{22,5000},{10001,250},{11,250}];
get_star_get_item1(6) -> [{22,10000},{10001,1250},{11,1250}];
get_star_get_item1(7) -> [{22,20000},{10001,2500},{11,2500}];
get_star_get_item1(8) -> [{22,40000},{10001,5000},{11,5000}];
get_star_get_item1(9) -> [{22,80000},{10001,10000},{11,10000}];
get_star_get_item1(10) -> [{22,160000},{10001,20000},{11,20000}];
get_star_get_item1(11) -> [{22,320000},{10001,35000},{11,25000}];
get_star_get_item1(12) -> [{22,640000},{10001,55000},{11,42000},{10090,10}];
get_star_get_item1(13) -> [{22,730000},{10001,75000},{11,63750},{10090,25}];
get_star_get_item1(_)->[].

get_star_get_item2(1) -> [];
get_star_get_item2(2) -> [];
get_star_get_item2(3) -> [];
get_star_get_item2(4) -> [];
get_star_get_item2(5) -> [];
get_star_get_item2(6) -> [];
get_star_get_item2(7) -> [];
get_star_get_item2(8) -> [];
get_star_get_item2(9) -> [];
get_star_get_item2(10) -> [];
get_star_get_item2(11) -> [];
get_star_get_item2(12) -> [];
get_star_get_item2(13) -> [];
get_star_get_item2(_)->[].

get_rebirth_get_item2(1) -> [{22,100},{10001,2}];
get_rebirth_get_item2(2) -> [{22,200},{10001,5}];
get_rebirth_get_item2(3) -> [{22,500},{10001,10},{11,10}];
get_rebirth_get_item2(4) -> [{22,1000},{10001,25},{11,25}];
get_rebirth_get_item2(5) -> [{22,5000},{10001,250},{11,250}];
get_rebirth_get_item2(6) -> [{22,10000},{10001,1250},{11,1250}];
get_rebirth_get_item2(7) -> [{22,20000},{10001,2500},{11,2500}];
get_rebirth_get_item2(8) -> [{22,40000},{10001,5000},{11,5000}];
get_rebirth_get_item2(9) -> [{22,80000},{10001,10000},{11,10000}];
get_rebirth_get_item2(10) -> [{26406,5},{90900,2},{90503,3},{10001,10000}];
get_rebirth_get_item2(11) -> [{26406,7},{90900,3},{90503,7},{10001,25000}];
get_rebirth_get_item2(12) -> [{26406,9},{90900,5},{90503,19},{10090,10},{10001,55000}];
get_rebirth_get_item2(13) -> [{26406,13},{90900,7},{90503,33},{10090,25},{10001,85000}];
get_rebirth_get_item2(_)->[].

get_partner_item_id(10101) -> 24000;
get_partner_item_id(10201) -> 24100;
get_partner_item_id(10202) -> 24101;
get_partner_item_id(10301) -> 24200;
get_partner_item_id(10302) -> 24201;
get_partner_item_id(10303) -> 24202;
get_partner_item_id(10304) -> 24203;
get_partner_item_id(10305) -> 24204;
get_partner_item_id(10401) -> 24300;
get_partner_item_id(10402) -> 24301;
get_partner_item_id(10403) -> 24302;
get_partner_item_id(10404) -> 24303;
get_partner_item_id(10405) -> 24304;
get_partner_item_id(10501) -> 24400;
get_partner_item_id(10502) -> 24401;
get_partner_item_id(10503) -> 24402;
get_partner_item_id(10504) -> 24403;
get_partner_item_id(10505) -> 24404;
get_partner_item_id(10506) -> 24405;
get_partner_item_id(10507) -> 24406;
get_partner_item_id(10508) -> 24407;
get_partner_item_id(10509) -> 24408;
get_partner_item_id(10510) -> 24409;
get_partner_item_id(10511) -> 24410;
get_partner_item_id(10512) -> 24411;
get_partner_item_id(20101) -> 25000;
get_partner_item_id(20201) -> 25100;
get_partner_item_id(20202) -> 25101;
get_partner_item_id(20301) -> 25200;
get_partner_item_id(20302) -> 25201;
get_partner_item_id(20303) -> 25202;
get_partner_item_id(20304) -> 25203;
get_partner_item_id(20305) -> 25204;
get_partner_item_id(20401) -> 25300;
get_partner_item_id(20402) -> 25301;
get_partner_item_id(20403) -> 25302;
get_partner_item_id(20404) -> 25303;
get_partner_item_id(20405) -> 25304;
get_partner_item_id(20501) -> 25400;
get_partner_item_id(20502) -> 25401;
get_partner_item_id(20503) -> 25402;
get_partner_item_id(20504) -> 25403;
get_partner_item_id(20505) -> 25404;
get_partner_item_id(20506) -> 25405;
get_partner_item_id(20507) -> 25406;
get_partner_item_id(20508) -> 25407;
get_partner_item_id(20509) -> 25408;
get_partner_item_id(20510) -> 25409;
get_partner_item_id(20511) -> 25410;
get_partner_item_id(20512) -> 25411;
get_partner_item_id(30101) -> 26000;
get_partner_item_id(30201) -> 26100;
get_partner_item_id(30202) -> 26101;
get_partner_item_id(30301) -> 26200;
get_partner_item_id(30302) -> 26201;
get_partner_item_id(30303) -> 26202;
get_partner_item_id(30304) -> 26203;
get_partner_item_id(30305) -> 26204;
get_partner_item_id(30401) -> 26300;
get_partner_item_id(30402) -> 26301;
get_partner_item_id(30403) -> 26302;
get_partner_item_id(30404) -> 26303;
get_partner_item_id(30405) -> 26304;
get_partner_item_id(30501) -> 26400;
get_partner_item_id(30502) -> 26401;
get_partner_item_id(30503) -> 26402;
get_partner_item_id(30504) -> 26403;
get_partner_item_id(30505) -> 26404;
get_partner_item_id(30506) -> 26405;
get_partner_item_id(30507) -> 26406;
get_partner_item_id(30508) -> 26407;
get_partner_item_id(30509) -> 26408;
get_partner_item_id(30510) -> 26409;
get_partner_item_id(30511) -> 26410;
get_partner_item_id(30512) -> 26411;
get_partner_item_id(40301) -> 27200;
get_partner_item_id(40401) -> 27300;
get_partner_item_id(40402) -> 27301;
get_partner_item_id(40403) -> 27302;
get_partner_item_id(40404) -> 27303;
get_partner_item_id(40501) -> 27400;
get_partner_item_id(40502) -> 27401;
get_partner_item_id(40503) -> 27402;
get_partner_item_id(40504) -> 27403;
get_partner_item_id(40505) -> 27404;
get_partner_item_id(40506) -> 27405;
get_partner_item_id(40507) -> 27406;
get_partner_item_id(40508) -> 27407;
get_partner_item_id(40509) -> 27408;
get_partner_item_id(40510) -> 27409;
get_partner_item_id(50301) -> 28200;
get_partner_item_id(50401) -> 28300;
get_partner_item_id(50402) -> 28301;
get_partner_item_id(50403) -> 28302;
get_partner_item_id(50404) -> 28303;
get_partner_item_id(50501) -> 28400;
get_partner_item_id(50502) -> 28401;
get_partner_item_id(50503) -> 28402;
get_partner_item_id(50504) -> 28403;
get_partner_item_id(50505) -> 28404;
get_partner_item_id(50506) -> 28405;
get_partner_item_id(50507) -> 28406;
get_partner_item_id(50508) -> 28407;
get_partner_item_id(50509) -> 28408;
get_partner_item_id(50510) -> 28409;
get_partner_item_id(_Info)-> ?ERR("get_partner_item_id_data_not_exist===>~w", [_Info]), undefined.

get_rollback_star_list()->[11, 12, 13, 11, 12, 13, 11, 12, 13, 11, 12, 13, 11, 12, 13].

get_rollback_info({11, 1}) -> {2, [{90900,1},{90501,4},{10001,12000}]};
get_rollback_info({12, 1}) -> {4, [{90900,3},{90501,16},{10090,10},{10001,36000}]};
get_rollback_info({13, 1}) -> {8, [{91000,2},{90900,1},{90501,14},{10090,25},{10001,44000}]};
get_rollback_info({11, 2}) -> {2, [{90900,1},{90502,4},{10001,12000}]};
get_rollback_info({12, 2}) -> {4, [{90900,3},{90502,16},{10090,10},{10001,36000}]};
get_rollback_info({13, 2}) -> {8, [{91000,2},{90900,1},{90502,14},{10090,25},{10001,44000}]};
get_rollback_info({11, 3}) -> {2, [{90900,1},{90503,4},{10001,12000}]};
get_rollback_info({12, 3}) -> {4, [{90900,3},{90503,16},{10090,10},{10001,36000}]};
get_rollback_info({13, 3}) -> {8, [{91000,2},{90900,1},{90503,14},{10090,25},{10001,44000}]};
get_rollback_info({11, 4}) -> {2, [{90900,1},{90504,4},{10001,12000}]};
get_rollback_info({12, 4}) -> {4, [{90900,3},{90504,16},{10090,10},{10001,36000}]};
get_rollback_info({13, 4}) -> {8, [{91000,2},{90900,1},{90504,14},{10090,25},{10001,44000}]};
get_rollback_info({11, 5}) -> {2, [{90900,1},{90505,4},{10001,12000}]};
get_rollback_info({12, 5}) -> {4, [{90900,3},{90505,16},{10090,10},{10001,36000}]};
get_rollback_info({13, 5}) -> {8, [{91000,2},{90900,1},{90505,14},{10090,25},{10001,44000}]};
get_rollback_info(_)->[].

get_compound_info(29103) -> {20, 103};
get_compound_info(29104) -> {30, 104};
get_compound_info(29105) -> {50, 105};
get_compound_info(29203) -> {20, 203};
get_compound_info(29204) -> {30, 204};
get_compound_info(29205) -> {50, 205};
get_compound_info(29303) -> {20, 303};
get_compound_info(29304) -> {30, 304};
get_compound_info(29305) -> {50, 305};
get_compound_info(29404) -> {30, 404};
get_compound_info(29405) -> {50, 405};
get_compound_info(29504) -> {30, 504};
get_compound_info(29505) -> {50, 505};
get_compound_info(29903) -> {20, 903};
get_compound_info(29904) -> {30, 904};
get_compound_info(29905) -> {50, 905};
get_compound_info(29906) -> {50, 906};
get_compound_info(24500) -> {5, 24500};
get_compound_info(24600) -> {10, 24600};
get_compound_info(24601) -> {10, 24601};
get_compound_info(24700) -> {20, 24700};
get_compound_info(24701) -> {20, 24701};
get_compound_info(24702) -> {20, 24702};
get_compound_info(24703) -> {20, 24703};
get_compound_info(24704) -> {20, 24704};
get_compound_info(24800) -> {30, 24800};
get_compound_info(24801) -> {30, 24801};
get_compound_info(24802) -> {30, 24802};
get_compound_info(24803) -> {30, 24803};
get_compound_info(24804) -> {30, 24804};
get_compound_info(24900) -> {50, 24900};
get_compound_info(24901) -> {50, 24901};
get_compound_info(24902) -> {50, 24902};
get_compound_info(24903) -> {50, 24903};
get_compound_info(24904) -> {50, 24904};
get_compound_info(24905) -> {50, 24905};
get_compound_info(24906) -> {50, 24906};
get_compound_info(24907) -> {50, 24907};
get_compound_info(24908) -> {50, 24908};
get_compound_info(24909) -> {50, 24909};
get_compound_info(24910) -> {50, 24910};
get_compound_info(24911) -> {50, 24911};
get_compound_info(25500) -> {5, 25500};
get_compound_info(25600) -> {10, 25600};
get_compound_info(25601) -> {10, 25601};
get_compound_info(25700) -> {20, 25700};
get_compound_info(25701) -> {20, 25701};
get_compound_info(25702) -> {20, 25702};
get_compound_info(25703) -> {20, 25703};
get_compound_info(25704) -> {20, 25704};
get_compound_info(25800) -> {30, 25800};
get_compound_info(25801) -> {30, 25801};
get_compound_info(25802) -> {30, 25802};
get_compound_info(25803) -> {30, 25803};
get_compound_info(25804) -> {30, 25804};
get_compound_info(25900) -> {50, 25900};
get_compound_info(25901) -> {50, 25901};
get_compound_info(25902) -> {50, 25902};
get_compound_info(25903) -> {50, 25903};
get_compound_info(25904) -> {50, 25904};
get_compound_info(25905) -> {50, 25905};
get_compound_info(25906) -> {50, 25906};
get_compound_info(25907) -> {50, 25907};
get_compound_info(25908) -> {50, 25908};
get_compound_info(25909) -> {50, 25909};
get_compound_info(25910) -> {50, 25910};
get_compound_info(25911) -> {50, 25911};
get_compound_info(26500) -> {5, 26500};
get_compound_info(26600) -> {10, 26600};
get_compound_info(26601) -> {10, 26601};
get_compound_info(26700) -> {20, 26700};
get_compound_info(26701) -> {20, 26701};
get_compound_info(26702) -> {20, 26702};
get_compound_info(26703) -> {20, 26703};
get_compound_info(26704) -> {20, 26704};
get_compound_info(26800) -> {30, 26800};
get_compound_info(26801) -> {30, 26801};
get_compound_info(26802) -> {30, 26802};
get_compound_info(26803) -> {30, 26803};
get_compound_info(26804) -> {30, 26804};
get_compound_info(26900) -> {50, 26900};
get_compound_info(26901) -> {50, 26901};
get_compound_info(26902) -> {50, 26902};
get_compound_info(26903) -> {50, 26903};
get_compound_info(26904) -> {50, 26904};
get_compound_info(26905) -> {50, 26905};
get_compound_info(26906) -> {50, 26906};
get_compound_info(26907) -> {50, 26907};
get_compound_info(26908) -> {50, 26908};
get_compound_info(26909) -> {50, 26909};
get_compound_info(26910) -> {50, 26910};
get_compound_info(26911) -> {50, 26911};
get_compound_info(27700) -> {20, 27700};
get_compound_info(27800) -> {30, 27800};
get_compound_info(27801) -> {30, 27801};
get_compound_info(27802) -> {30, 27802};
get_compound_info(27803) -> {30, 27803};
get_compound_info(27900) -> {50, 27900};
get_compound_info(27901) -> {50, 27901};
get_compound_info(27902) -> {50, 27902};
get_compound_info(27903) -> {50, 27903};
get_compound_info(27904) -> {50, 27904};
get_compound_info(27905) -> {50, 27905};
get_compound_info(27906) -> {50, 27906};
get_compound_info(27907) -> {50, 27907};
get_compound_info(27908) -> {50, 27908};
get_compound_info(27909) -> {50, 27909};
get_compound_info(28700) -> {20, 28700};
get_compound_info(28800) -> {30, 28800};
get_compound_info(28801) -> {30, 28801};
get_compound_info(28802) -> {30, 28802};
get_compound_info(28803) -> {30, 28803};
get_compound_info(28900) -> {50, 28900};
get_compound_info(28901) -> {50, 28901};
get_compound_info(28902) -> {50, 28902};
get_compound_info(28903) -> {50, 28903};
get_compound_info(28904) -> {50, 28904};
get_compound_info(28905) -> {50, 28905};
get_compound_info(28906) -> {50, 28906};
get_compound_info(28907) -> {50, 28907};
get_compound_info(28908) -> {50, 28908};
get_compound_info(28909) -> {50, 28909};
get_compound_info(_Info)-> ?ERR("get_compound_info_data_not_exist===>~w", [_Info]), undefined.

get_rand_list(28909) ->   [{50510, 100}];
get_rand_list(28908) ->   [{50509, 100}];
get_rand_list(28907) ->   [{50508, 100}];
get_rand_list(28906) ->   [{50507, 100}];
get_rand_list(28905) ->   [{50506, 100}];
get_rand_list(28904) ->   [{50505, 100}];
get_rand_list(28903) ->   [{50504, 100}];
get_rand_list(28902) ->   [{50503, 100}];
get_rand_list(28901) ->   [{50502, 100}];
get_rand_list(28900) ->   [{50501, 100}];
get_rand_list(28803) ->   [{50404, 100}];
get_rand_list(28802) ->   [{50403, 100}];
get_rand_list(28801) ->   [{50402, 100}];
get_rand_list(28800) ->   [{50401, 100}];
get_rand_list(28700) ->   [{50301, 100}];
get_rand_list(27909) ->   [{40510, 100}];
get_rand_list(27908) ->   [{40509, 100}];
get_rand_list(27907) ->   [{40508, 100}];
get_rand_list(27906) ->   [{40507, 100}];
get_rand_list(27905) ->   [{40506, 100}];
get_rand_list(27904) ->   [{40505, 100}];
get_rand_list(27903) ->   [{40504, 100}];
get_rand_list(27902) ->   [{40503, 100}];
get_rand_list(27901) ->   [{40502, 100}];
get_rand_list(27900) ->   [{40501, 100}];
get_rand_list(27803) ->   [{40404, 100}];
get_rand_list(27802) ->   [{40403, 100}];
get_rand_list(27801) ->   [{40402, 100}];
get_rand_list(27800) ->   [{40401, 100}];
get_rand_list(27700) ->   [{40301, 100}];
get_rand_list(26911) ->   [{30512, 100}];
get_rand_list(26910) ->   [{30511, 100}];
get_rand_list(26909) ->   [{30510, 100}];
get_rand_list(26908) ->   [{30509, 100}];
get_rand_list(26907) ->   [{30508, 100}];
get_rand_list(26906) ->   [{30507, 100}];
get_rand_list(26905) ->   [{30506, 100}];
get_rand_list(26904) ->   [{30505, 100}];
get_rand_list(26903) ->   [{30504, 100}];
get_rand_list(26902) ->   [{30503, 100}];
get_rand_list(26901) ->   [{30502, 100}];
get_rand_list(26900) ->   [{30501, 100}];
get_rand_list(26804) ->   [{30405, 100}];
get_rand_list(26803) ->   [{30404, 100}];
get_rand_list(26802) ->   [{30403, 100}];
get_rand_list(26801) ->   [{30402, 100}];
get_rand_list(26800) ->   [{30401, 100}];
get_rand_list(26704) ->   [{30305, 100}];
get_rand_list(26703) ->   [{30304, 100}];
get_rand_list(26702) ->   [{30303, 100}];
get_rand_list(26701) ->   [{30302, 100}];
get_rand_list(26700) ->   [{30301, 100}];
get_rand_list(26601) ->   [{30202, 100}];
get_rand_list(26600) ->   [{30201, 100}];
get_rand_list(26500) ->   [{30101, 100}];
get_rand_list(25911) ->   [{20512, 100}];
get_rand_list(25910) ->   [{20511, 100}];
get_rand_list(25909) ->   [{20510, 100}];
get_rand_list(25908) ->   [{20509, 100}];
get_rand_list(25907) ->   [{20508, 100}];
get_rand_list(25906) ->   [{20507, 100}];
get_rand_list(25905) ->   [{20506, 100}];
get_rand_list(25904) ->   [{20505, 100}];
get_rand_list(25903) ->   [{20504, 100}];
get_rand_list(25902) ->   [{20503, 100}];
get_rand_list(25901) ->   [{20502, 100}];
get_rand_list(25900) ->   [{20501, 100}];
get_rand_list(25804) ->   [{20405, 100}];
get_rand_list(25803) ->   [{20404, 100}];
get_rand_list(25802) ->   [{20403, 100}];
get_rand_list(25801) ->   [{20402, 100}];
get_rand_list(25800) ->   [{20401, 100}];
get_rand_list(25704) ->   [{20305, 100}];
get_rand_list(25703) ->   [{20304, 100}];
get_rand_list(25702) ->   [{20303, 100}];
get_rand_list(25701) ->   [{20302, 100}];
get_rand_list(25700) ->   [{20301, 100}];
get_rand_list(25601) ->   [{20202, 100}];
get_rand_list(25600) ->   [{20201, 100}];
get_rand_list(25500) ->   [{20101, 100}];
get_rand_list(24911) ->   [{10512, 100}];
get_rand_list(24910) ->   [{10511, 100}];
get_rand_list(24909) ->   [{10510, 100}];
get_rand_list(24908) ->   [{10509, 100}];
get_rand_list(24907) ->   [{10508, 100}];
get_rand_list(24906) ->   [{10507, 100}];
get_rand_list(24905) ->   [{10506, 100}];
get_rand_list(24904) ->   [{10505, 100}];
get_rand_list(24903) ->   [{10504, 100}];
get_rand_list(24902) ->   [{10503, 100}];
get_rand_list(24901) ->   [{10502, 100}];
get_rand_list(24900) ->   [{10501, 100}];
get_rand_list(24804) ->   [{10405, 100}];
get_rand_list(24803) ->   [{10404, 100}];
get_rand_list(24802) ->   [{10403, 100}];
get_rand_list(24801) ->   [{10402, 100}];
get_rand_list(24800) ->   [{10401, 100}];
get_rand_list(24704) ->   [{10305, 100}];
get_rand_list(24703) ->   [{10304, 100}];
get_rand_list(24702) ->   [{10303, 100}];
get_rand_list(24701) ->   [{10302, 100}];
get_rand_list(24700) ->   [{10301, 100}];
get_rand_list(24601) ->   [{10202, 100}];
get_rand_list(24600) ->   [{10201, 100}];
get_rand_list(24500) ->   [{10101, 100}];
get_rand_list(906) ->   [{40501, 180}, {40502, 30}, {40503, 50}, {40504, 120}, {40505, 180}, {40506, 120}, {40507, 15}, {40508, 15}, {40509, 20}, {40510, 20}, {50501, 200}, {50502, 15}, {50503, 100}, {50504, 20}, {50505, 150}, {50506, 200}, {50507, 20}, {50508, 15}, {50509, 15}, {50510, 15}];
get_rand_list(905) ->   [{10501, 277}, {10502, 40}, {10503, 275}, {10504, 275}, {10505, 40}, {10506, 450}, {10507, 450}, {10508, 450}, {10509, 450}, {10510, 40}, {10511, 40}, {10512, 40}, {20501, 350}, {20502, 350}, {20503, 710}, {20504, 170}, {20505, 350}, {20506, 710}, {20507, 34}, {20508, 34}, {20509, 56}, {20510, 33}, {20511, 33}, {20512, 10}, {30501, 500}, {30502, 34}, {30503, 630}, {30504, 500}, {30505, 700}, {30506, 300}, {30507, 34}, {30508, 33}, {30509, 33}, {30510, 33}, {30511, 33}, {30512, 33}, {40501, 180}, {40502, 30}, {40503, 50}, {40504, 120}, {40505, 180}, {40506, 120}, {40507, 15}, {40508, 15}, {40509, 20}, {40510, 20}, {50501, 300}, {50502, 20}, {50503, 100}, {50504, 20}, {50505, 180}, {50506, 300}, {50507, 20}, {50508, 20}, {50509, 20}, {50510, 20}];
get_rand_list(904) ->   [{10401, 100}, {10402, 100}, {10403, 100}, {10404, 100}, {10405, 100}, {20401, 100}, {20402, 100}, {20403, 100}, {20404, 100}, {20405, 100}, {30401, 100}, {30402, 100}, {30403, 100}, {30404, 100}, {30405, 100}, {40401, 50}, {40402, 50}, {40403, 50}, {40404, 50}, {50401, 50}, {50402, 50}, {50403, 50}, {50404, 50}];
get_rand_list(903) ->   [{10301, 100}, {10302, 100}, {10303, 100}, {10304, 100}, {10305, 100}, {20301, 100}, {20302, 100}, {20303, 100}, {20304, 100}, {20305, 100}, {30301, 100}, {30302, 100}, {30303, 100}, {30304, 100}, {30305, 100}, {40301, 100}, {50301, 100}];
get_rand_list(505) ->   [{50501, 300}, {50502, 20}, {50503, 100}, {50504, 20}, {50505, 180}, {50506, 300}, {50507, 20}, {50508, 20}, {50509, 20}, {50510, 20}];
get_rand_list(504) ->   [{50401, 100}, {50402, 100}, {50403, 100}, {50404, 100}];
get_rand_list(405) ->   [{40501, 230}, {40502, 30}, {40503, 100}, {40504, 210}, {40505, 210}, {40506, 150}, {40507, 20}, {40508, 20}, {40509, 20}, {40510, 10}];
get_rand_list(404) ->   [{40401, 100}, {40402, 100}, {40403, 100}, {40404, 100}];
get_rand_list(305) ->   [{30501, 250}, {30502, 25}, {30503, 150}, {30504, 100}, {30505, 300}, {30506, 100}, {30507, 13}, {30508, 13}, {30509, 13}, {30510, 12}, {30511, 12}, {30512, 12}];
get_rand_list(304) ->   [{30401, 100}, {30402, 100}, {30403, 100}, {30404, 100}, {30405, 100}];
get_rand_list(303) ->   [{30301, 100}, {30302, 100}, {30303, 100}, {30304, 100}, {30305, 100}];
get_rand_list(205) ->   [{20501, 135}, {20502, 135}, {20503, 250}, {20504, 30}, {20505, 100}, {20506, 250}, {20507, 20}, {20508, 20}, {20509, 20}, {20510, 15}, {20511, 15}, {20512, 10}];
get_rand_list(204) ->   [{20401, 100}, {20402, 100}, {20403, 100}, {20404, 100}, {20405, 100}];
get_rand_list(203) ->   [{20301, 100}, {20302, 100}, {20303, 100}, {20304, 100}, {20305, 100}];
get_rand_list(105) ->   [{10501, 65}, {10502, 15}, {10503, 100}, {10504, 30}, {10505, 20}, {10506, 180}, {10507, 180}, {10508, 180}, {10509, 180}, {10510, 20}, {10511, 15}, {10512, 15}];
get_rand_list(104) ->   [{10401, 100}, {10402, 100}, {10403, 100}, {10404, 100}, {10405, 100}];
get_rand_list(103) ->   [{10301, 100}, {10302, 100}, {10303, 100}, {10304, 100}, {10305, 100}];
get_rand_list(_)->[].

get_buy_num_info(1) -> {[{3,100}], 5};
get_buy_num_info(2) -> {[{3,150}], 5};
get_buy_num_info(3) -> {[{3,200}], 5};
get_buy_num_info(4) -> {[{3,250}], 5};
get_buy_num_info(5) -> {[{3,300}], 5};
get_buy_num_info(6) -> {[{3,300}], 5};
get_buy_num_info(7) -> {[{3,300}], 5};
get_buy_num_info(8) -> {[{3,300}], 5};
get_buy_num_info(9) -> {[{3,300}], 5};
get_buy_num_info(10) -> {[{3,300}], 5};
get_buy_num_info(_Info)-> ?ERR("get_buy_num_info_data_not_exist===>~w", [_Info]), undefined.

get_partner_location(10101) -> [1];
get_partner_location(10201) -> [1];
get_partner_location(10202) -> [1];
get_partner_location(10301) -> [1];
get_partner_location(10302) -> [1];
get_partner_location(10303) -> [4];
get_partner_location(10304) -> [1];
get_partner_location(10305) -> [1];
get_partner_location(10401) -> [4];
get_partner_location(10402) -> [2];
get_partner_location(10403) -> [1];
get_partner_location(10404) -> [1];
get_partner_location(10405) -> [2];
get_partner_location(10501) -> [2,3];
get_partner_location(10502) -> [1,5];
get_partner_location(10503) -> [1,5];
get_partner_location(10504) -> [4];
get_partner_location(10505) -> [1];
get_partner_location(10506) -> [2,3];
get_partner_location(10507) -> [1];
get_partner_location(10508) -> [5];
get_partner_location(10509) -> [4,5];
get_partner_location(10510) -> [1,5];
get_partner_location(10511) -> [3];
get_partner_location(10512) -> [1];
get_partner_location(20101) -> [1];
get_partner_location(20201) -> [1];
get_partner_location(20202) -> [3];
get_partner_location(20301) -> [1];
get_partner_location(20302) -> [4];
get_partner_location(20303) -> [1];
get_partner_location(20304) -> [1];
get_partner_location(20305) -> [1];
get_partner_location(20401) -> [1];
get_partner_location(20402) -> [1];
get_partner_location(20403) -> [4];
get_partner_location(20404) -> [4];
get_partner_location(20405) -> [1];
get_partner_location(20501) -> [1];
get_partner_location(20502) -> [1];
get_partner_location(20503) -> [1];
get_partner_location(20504) -> [4];
get_partner_location(20505) -> [1,6];
get_partner_location(20506) -> [1];
get_partner_location(20507) -> [1,2,6];
get_partner_location(20508) -> [1];
get_partner_location(20509) -> [1,6];
get_partner_location(20510) -> [1];
get_partner_location(20511) -> [4];
get_partner_location(20512) -> [1];
get_partner_location(30101) -> [1];
get_partner_location(30201) -> [2];
get_partner_location(30202) -> [1];
get_partner_location(30301) -> [4];
get_partner_location(30302) -> [1];
get_partner_location(30303) -> [4];
get_partner_location(30304) -> [4];
get_partner_location(30305) -> [1];
get_partner_location(30401) -> [3];
get_partner_location(30402) -> [1];
get_partner_location(30403) -> [4];
get_partner_location(30404) -> [1];
get_partner_location(30405) -> [2];
get_partner_location(30501) -> [4,5];
get_partner_location(30502) -> [3,4];
get_partner_location(30503) -> [2];
get_partner_location(30504) -> [1];
get_partner_location(30505) -> [1,5];
get_partner_location(30506) -> [1,6];
get_partner_location(30507) -> [2,3];
get_partner_location(30508) -> [1,5];
get_partner_location(30509) -> [1];
get_partner_location(30510) -> [1,5];
get_partner_location(30511) -> [2,3];
get_partner_location(30512) -> [1,5];
get_partner_location(40301) -> [1];
get_partner_location(40401) -> [2];
get_partner_location(40402) -> [2];
get_partner_location(40403) -> [1];
get_partner_location(40404) -> [1,6];
get_partner_location(40501) -> [1,6];
get_partner_location(40502) -> [1,5];
get_partner_location(40503) -> [1,6];
get_partner_location(40504) -> [1];
get_partner_location(40505) -> [4,5];
get_partner_location(40506) -> [2,3];
get_partner_location(40507) -> [2];
get_partner_location(40508) -> [3];
get_partner_location(40509) -> [1];
get_partner_location(40510) -> [4,6];
get_partner_location(50301) -> [1];
get_partner_location(50401) -> [1];
get_partner_location(50402) -> [4];
get_partner_location(50403) -> [4];
get_partner_location(50404) -> [1];
get_partner_location(50501) -> [1,5];
get_partner_location(50502) -> [1];
get_partner_location(50503) -> [4,5];
get_partner_location(50504) -> [1];
get_partner_location(50505) -> [1,6];
get_partner_location(50506) -> [1,6];
get_partner_location(50507) -> [3,6];
get_partner_location(50508) -> [1,2];
get_partner_location(50509) -> [1];
get_partner_location(50510) -> [2,3];
get_partner_location(_Info)-> ?ERR("get_partner_location_data_not_exist===>~w", [_Info]), undefined.

get_partner_cystal_lev_limit(10101) -> 40;
get_partner_cystal_lev_limit(10201) -> 50;
get_partner_cystal_lev_limit(10202) -> 50;
get_partner_cystal_lev_limit(10301) -> 60;
get_partner_cystal_lev_limit(10302) -> 60;
get_partner_cystal_lev_limit(10303) -> 60;
get_partner_cystal_lev_limit(10304) -> 60;
get_partner_cystal_lev_limit(10305) -> 60;
get_partner_cystal_lev_limit(10401) -> 100;
get_partner_cystal_lev_limit(10402) -> 100;
get_partner_cystal_lev_limit(10403) -> 100;
get_partner_cystal_lev_limit(10404) -> 100;
get_partner_cystal_lev_limit(10405) -> 100;
get_partner_cystal_lev_limit(10501) -> 400;
get_partner_cystal_lev_limit(10502) -> 400;
get_partner_cystal_lev_limit(10503) -> 400;
get_partner_cystal_lev_limit(10504) -> 400;
get_partner_cystal_lev_limit(10505) -> 400;
get_partner_cystal_lev_limit(10506) -> 205;
get_partner_cystal_lev_limit(10507) -> 400;
get_partner_cystal_lev_limit(10508) -> 205;
get_partner_cystal_lev_limit(10509) -> 205;
get_partner_cystal_lev_limit(10510) -> 400;
get_partner_cystal_lev_limit(10511) -> 400;
get_partner_cystal_lev_limit(10512) -> 400;
get_partner_cystal_lev_limit(20101) -> 40;
get_partner_cystal_lev_limit(20201) -> 50;
get_partner_cystal_lev_limit(20202) -> 50;
get_partner_cystal_lev_limit(20301) -> 60;
get_partner_cystal_lev_limit(20302) -> 60;
get_partner_cystal_lev_limit(20303) -> 60;
get_partner_cystal_lev_limit(20304) -> 60;
get_partner_cystal_lev_limit(20305) -> 60;
get_partner_cystal_lev_limit(20401) -> 100;
get_partner_cystal_lev_limit(20402) -> 100;
get_partner_cystal_lev_limit(20403) -> 100;
get_partner_cystal_lev_limit(20404) -> 100;
get_partner_cystal_lev_limit(20405) -> 100;
get_partner_cystal_lev_limit(20501) -> 400;
get_partner_cystal_lev_limit(20502) -> 400;
get_partner_cystal_lev_limit(20503) -> 205;
get_partner_cystal_lev_limit(20504) -> 400;
get_partner_cystal_lev_limit(20505) -> 400;
get_partner_cystal_lev_limit(20506) -> 205;
get_partner_cystal_lev_limit(20507) -> 400;
get_partner_cystal_lev_limit(20508) -> 400;
get_partner_cystal_lev_limit(20509) -> 400;
get_partner_cystal_lev_limit(20510) -> 400;
get_partner_cystal_lev_limit(20511) -> 400;
get_partner_cystal_lev_limit(20512) -> 400;
get_partner_cystal_lev_limit(30101) -> 40;
get_partner_cystal_lev_limit(30201) -> 50;
get_partner_cystal_lev_limit(30202) -> 50;
get_partner_cystal_lev_limit(30301) -> 60;
get_partner_cystal_lev_limit(30302) -> 60;
get_partner_cystal_lev_limit(30303) -> 60;
get_partner_cystal_lev_limit(30304) -> 60;
get_partner_cystal_lev_limit(30305) -> 60;
get_partner_cystal_lev_limit(30401) -> 100;
get_partner_cystal_lev_limit(30402) -> 205;
get_partner_cystal_lev_limit(30403) -> 100;
get_partner_cystal_lev_limit(30404) -> 100;
get_partner_cystal_lev_limit(30405) -> 100;
get_partner_cystal_lev_limit(30501) -> 400;
get_partner_cystal_lev_limit(30502) -> 400;
get_partner_cystal_lev_limit(30503) -> 205;
get_partner_cystal_lev_limit(30504) -> 400;
get_partner_cystal_lev_limit(30505) -> 205;
get_partner_cystal_lev_limit(30506) -> 400;
get_partner_cystal_lev_limit(30507) -> 400;
get_partner_cystal_lev_limit(30508) -> 400;
get_partner_cystal_lev_limit(30509) -> 400;
get_partner_cystal_lev_limit(30510) -> 400;
get_partner_cystal_lev_limit(30511) -> 400;
get_partner_cystal_lev_limit(30512) -> 400;
get_partner_cystal_lev_limit(40301) -> 60;
get_partner_cystal_lev_limit(40401) -> 100;
get_partner_cystal_lev_limit(40402) -> 100;
get_partner_cystal_lev_limit(40403) -> 100;
get_partner_cystal_lev_limit(40404) -> 100;
get_partner_cystal_lev_limit(40501) -> 205;
get_partner_cystal_lev_limit(40502) -> 400;
get_partner_cystal_lev_limit(40503) -> 400;
get_partner_cystal_lev_limit(40504) -> 400;
get_partner_cystal_lev_limit(40505) -> 205;
get_partner_cystal_lev_limit(40506) -> 400;
get_partner_cystal_lev_limit(40507) -> 400;
get_partner_cystal_lev_limit(40508) -> 400;
get_partner_cystal_lev_limit(40509) -> 400;
get_partner_cystal_lev_limit(40510) -> 400;
get_partner_cystal_lev_limit(50301) -> 60;
get_partner_cystal_lev_limit(50401) -> 100;
get_partner_cystal_lev_limit(50402) -> 100;
get_partner_cystal_lev_limit(50403) -> 100;
get_partner_cystal_lev_limit(50404) -> 100;
get_partner_cystal_lev_limit(50501) -> 205;
get_partner_cystal_lev_limit(50502) -> 400;
get_partner_cystal_lev_limit(50503) -> 400;
get_partner_cystal_lev_limit(50504) -> 400;
get_partner_cystal_lev_limit(50505) -> 400;
get_partner_cystal_lev_limit(50506) -> 205;
get_partner_cystal_lev_limit(50507) -> 400;
get_partner_cystal_lev_limit(50508) -> 400;
get_partner_cystal_lev_limit(50509) -> 400;
get_partner_cystal_lev_limit(50510) -> 400;
get_partner_cystal_lev_limit(_Info)-> ?ERR("get_partner_cystal_lev_limit_data_not_exist===>~w", [_Info]), undefined.