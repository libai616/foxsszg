%%----------------------------------------------------
%% 此文件由数据工具生成 skill_part3_data.xml
%% skill配置数据
%%----------------------------------------------------
-module(skill_part3_data).
-export([
	list_ids/0,
	get_skill/1,
	get_effect/1,
	get_skill_id_by_group/2
]).
-include("skill.hrl").
-include("common.hrl").

list_ids()->[915001, 915101, 915201, 915301, 915401, 915901, 915511, 915521, 915531, 915541, 915551, 916001, 916101, 916201, 916301, 916401, 916511, 916521, 916531, 916541, 916551, 917001, 917101, 917201, 917301, 917401, 917511, 917521, 917531, 917541, 917551, 917601, 918001, 918101, 918201, 918301, 918401, 918511, 918521, 918531, 918541, 918551, 919001, 919101, 919102, 919103, 919201, 919401, 919501, 919601, 919701, 920001, 920002, 920101, 920102, 920103, 920201, 920202, 920203, 920301, 920302, 920303, 920401, 920402, 920403, 920501, 921001, 921101, 921102, 921103, 921201, 921202, 921203, 921301, 921302, 921303, 921401, 921402, 921403, 921501, 922001, 922101, 922102, 922103, 922201, 922202, 922203, 922301, 922302, 922303, 922401, 922402, 922403, 922501, 923001, 923002, 923003, 923004, 923101, 923102, 923103, 923201, 923202, 923203, 923301, 923302, 923303, 923401, 923402, 923403, 923501, 924001, 924101, 924102, 924103, 924201, 924202, 924203, 924301, 924302, 924303, 924401, 924402, 924403, 924011, 924111, 924112, 924113, 924311, 924312, 924313, 924021, 924121, 924122, 924123, 924321, 924322, 924323, 924031, 924131, 924132, 924133, 924331, 924332, 924333, 924501, 925001, 925011, 925021, 925031, 925101, 925102, 925103, 925201, 925202, 925203, 925301, 925302, 925303, 925401, 925402, 925403, 925901, 926001, 926101, 926102, 926103, 926111, 926112, 926113, 926121, 926122, 926123, 926131, 926132, 926133, 926201, 926202, 926203, 926301, 926302, 926303, 926401, 926402, 926403, 700501, 927001, 927101, 927102, 927103, 927201, 927202, 927203, 927301, 927302, 927303, 927311, 927312, 927313, 927401, 927402, 927403, 927601, 927701, 928001, 928002, 928003, 928004, 928101, 928102, 928103, 928201, 928202, 928203, 928301, 928302, 928303, 928401, 928402, 928403, 928501, 750009, 929001, 929101, 929102, 929103, 929191, 929192, 929193, 929301, 929302, 929303, 929401, 929402, 929403, 929501, 930001, 930101, 930102, 930103, 930201, 930202, 930203, 930301, 930302, 930303, 930401, 930402, 930403, 930501, 930502, 930503, 700206, 999001, 998001, 931001, 931101, 931102, 931103, 931201, 931202, 931203, 931301, 931302, 931303, 931311, 931312, 931313, 931321, 931322, 931323, 931331, 931332, 931333, 931401, 931402, 931403, 931901, 931902, 931903, 932001, 932101, 932102, 932103, 932201, 932202, 932203, 932301, 932302, 932303, 932401, 932402, 932403, 932901, 932902, 932903, 933001, 933101, 933102, 933103, 933201, 933202, 933203, 933301, 933302, 933303, 933401, 933402, 933403, 933501, 933502, 933503, 935601, 933901, 933902, 933903, 934001, 934101, 934102, 934103, 934111, 934112, 934113, 934121, 934122, 934123, 934131, 934132, 934133, 934201, 934202, 934203, 934301, 934302, 934303, 934311, 934312, 934313, 934321, 934322, 934323, 934331, 934332, 934333, 934401, 934402, 934403, 934501, 934901, 934902, 934903, 935001, 935101, 935102, 935103, 935201, 935202, 935203, 935301, 935302, 935303, 935401, 935402, 935403, 935501, 935901, 935902, 935903, 936001, 936101, 936102, 936103, 936201, 936202, 936936, 936301, 936302, 936303, 936401, 936402, 936403, 936501, 936601, 936901, 936902, 936903, 937001, 937101, 937102, 937103, 937201, 937202, 937203, 937301, 937302, 937303, 937311, 937312, 937313, 937321, 937322, 937323, 937331, 937332, 937333, 937401, 937402, 937403, 700601, 937901, 937902, 937903, 938001, 938011, 938021, 938031, 938101, 938102, 938103, 938201, 938202, 938203, 938301, 938302, 938303, 938401, 938402, 938403, 938901, 938902, 938903, 939001, 939101, 939102, 939103, 939191, 939192, 939193, 939301, 939302, 939303, 939401, 939402, 939403, 939501, 939901, 939902, 939903, 940001, 940101, 940102, 940103, 940201, 940202, 940203, 940301, 940302, 940303, 940401, 940402, 940403, 940501, 940901, 940902, 940903, 941001, 941101, 941102, 941103, 941201, 941202, 941203, 941301, 941302, 941303, 941401, 941402, 941403, 942001, 942101, 942102, 942103, 942201, 942202, 942203, 942301, 942302, 942303, 942401, 942402, 942403, 942901, 943001, 943101, 943102, 943103, 943201, 943202, 943203, 943301, 943302, 943303, 943401, 943402, 943403, 943501, 943502, 943503, 944001, 944101, 944102, 944103, 944201, 944202, 944203, 944301, 944302, 944303, 944401, 944402, 944403, 944901, 945001, 945101, 945102, 945103, 945201, 945202, 945203, 945301, 945302, 945303, 945401, 945402, 945403, 945901, 950001, 950101, 951001, 951101, 951111, 951201, 951211, 951301, 951401, 951801, 952001, 952101, 952111, 952201, 952211, 952301, 952401, 952801, 953001, 953101, 953111, 953201, 953211, 953301, 953401, 953801, 954001, 954101, 954111, 954201, 954211, 954301, 954401, 954801, 955001, 955101, 955111, 955201, 955211, 955301, 955401, 955801, 961001, 961101, 961201, 961301, 961401, 962001, 962101, 962201, 962301, 962401, 963001, 963101, 963201, 963301, 963401, 964001, 964101, 964201, 964301, 964401, 965001, 965101, 965201, 965301, 965401, 965501, 966001, 966101, 966111, 966201, 966301, 966311, 966401, 967001, 967011, 967101, 967201, 967301, 967401, 968001, 968011, 968101, 968201, 968301, 968401, 969001, 969101, 969191, 969301, 969401, 970001, 970101, 970201, 970301, 970401, 970011, 970111, 970311, 971001, 971002, 971101, 971201, 971301, 971401, 972101, 972301, 973001, 973101, 973201, 973301, 973401, 974001, 974101, 974201, 974301, 974311, 974312, 974313, 974401, 975001, 975101, 975201, 975301, 975401, 976001, 976101, 976201, 976301, 977301, 978001, 978101, 978201, 978301, 978901].

get_skill(915001) -> 
	#skill_data{
		bid = 915001
		,name = ?T("普通攻击")
		,owner = ?T("阿奇丽")
		,group = 91500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9150001]
	};
get_skill(915101) -> 
	#skill_data{
		bid = 915101
		,name = ?T("火灵加护")
		,owner = ?T("阿奇丽")
		,group = 91510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [9151011,9151001]
	};
get_skill(915201) -> 
	#skill_data{
		bid = 915201
		,name = ?T("炎龙血统")
		,owner = ?T("阿奇丽")
		,group = 91520
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [9152001]
	};
get_skill(915301) -> 
	#skill_data{
		bid = 915301
		,name = ?T("炎煌冲击")
		,owner = ?T("阿奇丽")
		,group = 91530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9153001]
	};
get_skill(915401) -> 
	#skill_data{
		bid = 915401
		,name = ?T("异能萃集")
		,owner = ?T("阿奇丽")
		,group = 91540
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
	};
get_skill(915901) -> 
	#skill_data{
		bid = 915901
		,name = ?T("火灵加护")
		,owner = ?T("阿奇丽")
		,group = 52850
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9159001]
	};
get_skill(915511) -> 
	#skill_data{
		bid = 915511
		,name = ?T("自我强化")
		,owner = ?T("阿奇丽")
		,group = 91551
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [1,2]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9155001,9155001]
	};
get_skill(915521) -> 
	#skill_data{
		bid = 915521
		,name = ?T("自我强化")
		,owner = ?T("阿奇丽")
		,group = 91552
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [3,4]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9155001,9155001,9155001]
	};
get_skill(915531) -> 
	#skill_data{
		bid = 915531
		,name = ?T("自我强化")
		,owner = ?T("阿奇丽")
		,group = 91553
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [5,6]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9155001,9155001,9155001,9155001]
	};
get_skill(915541) -> 
	#skill_data{
		bid = 915541
		,name = ?T("自我强化")
		,owner = ?T("阿奇丽")
		,group = 91554
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [7,8]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9155001,9155001,9155001,9155001,9155001,9155001]
	};
get_skill(915551) -> 
	#skill_data{
		bid = 915551
		,name = ?T("自我强化")
		,owner = ?T("阿奇丽")
		,group = 91555
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [9,10,11,12]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9155001,9155001,9155001,9155001,9155001,9155001,9155001]
	};
get_skill(916001) -> 
	#skill_data{
		bid = 916001
		,name = ?T("普通攻击")
		,owner = ?T("元气拉拉队")
		,group = 91600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9160001]
	};
get_skill(916101) -> 
	#skill_data{
		bid = 916101
		,name = ?T("神愈洗礼")
		,owner = ?T("元气拉拉队")
		,group = 91610
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9161011,9161001,9161021]
	};
get_skill(916201) -> 
	#skill_data{
		bid = 916201
		,name = ?T("圣光之惩")
		,owner = ?T("元气拉拉队")
		,group = 91620
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
	};
get_skill(916301) -> 
	#skill_data{
		bid = 916301
		,name = ?T("圣光结界")
		,owner = ?T("元气拉拉队")
		,group = 91630
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9163001]
	};
get_skill(916401) -> 
	#skill_data{
		bid = 916401
		,name = ?T("女神霸体")
		,owner = ?T("元气拉拉队")
		,group = 91640
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9164001]
	};
get_skill(916511) -> 
	#skill_data{
		bid = 916511
		,name = ?T("自我强化")
		,owner = ?T("元气拉拉队")
		,group = 91651
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [1,2]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9165001,9165001]
	};
get_skill(916521) -> 
	#skill_data{
		bid = 916521
		,name = ?T("自我强化")
		,owner = ?T("元气拉拉队")
		,group = 91652
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [3,4]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9165001,9165001,9165001]
	};
get_skill(916531) -> 
	#skill_data{
		bid = 916531
		,name = ?T("自我强化")
		,owner = ?T("元气拉拉队")
		,group = 91653
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [5,6]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9165001,9165001,9165001,9165001]
	};
get_skill(916541) -> 
	#skill_data{
		bid = 916541
		,name = ?T("自我强化")
		,owner = ?T("元气拉拉队")
		,group = 91654
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [7,8]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9165001,9165001,9165001,9165001,9165001,9165001]
	};
get_skill(916551) -> 
	#skill_data{
		bid = 916551
		,name = ?T("自我强化")
		,owner = ?T("元气拉拉队")
		,group = 91655
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [9,10,11,12]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9165001,9165001,9165001,9165001,9165001,9165001,9165001]
	};
get_skill(917001) -> 
	#skill_data{
		bid = 917001
		,name = ?T("普通攻击")
		,owner = ?T("塞莎特")
		,group = 91700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9170001]
	};
get_skill(917101) -> 
	#skill_data{
		bid = 917101
		,name = ?T("暴风冲击")
		,owner = ?T("塞莎特")
		,group = 91710
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9171001,9171011]
	};
get_skill(917201) -> 
	#skill_data{
		bid = 917201
		,name = ?T("风能支配")
		,owner = ?T("塞莎特")
		,group = 91720
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [9172001]
	};
get_skill(917301) -> 
	#skill_data{
		bid = 917301
		,name = ?T("风灵爆裂")
		,owner = ?T("塞莎特")
		,group = 91730
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9173001,9173011]
	};
get_skill(917401) -> 
	#skill_data{
		bid = 917401
		,name = ?T("风灵侵袭")
		,owner = ?T("塞莎特")
		,group = 91740
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_hurt_effect
		,target = alive_enemy
		,count = 1
		,effect_list = [9174001]
	};
get_skill(917511) -> 
	#skill_data{
		bid = 917511
		,name = ?T("风能叠加")
		,owner = ?T("塞莎特")
		,group = 91751
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [1,2]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9175001,9175001]
	};
get_skill(917521) -> 
	#skill_data{
		bid = 917521
		,name = ?T("风能叠加")
		,owner = ?T("塞莎特")
		,group = 91752
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [3,4]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9175001,9175001,9175001]
	};
get_skill(917531) -> 
	#skill_data{
		bid = 917531
		,name = ?T("风能叠加")
		,owner = ?T("塞莎特")
		,group = 91753
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [5,6]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9175001,9175001,9175001,9175001]
	};
get_skill(917541) -> 
	#skill_data{
		bid = 917541
		,name = ?T("风能叠加")
		,owner = ?T("塞莎特")
		,group = 91754
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [7,8]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9175001,9175001,9175001,9175001,9175001,9175001]
	};
get_skill(917551) -> 
	#skill_data{
		bid = 917551
		,name = ?T("风能叠加")
		,owner = ?T("塞莎特")
		,group = 91755
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [9,10,11,12]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9175001,9175001,9175001,9175001,9175001,9175001,9175001]
	};
get_skill(917601) -> 
	#skill_data{
		bid = 917601
		,name = ?T("女神霸体")
		,owner = ?T("玫瑰之恋")
		,group = 91760
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9176001]
	};
get_skill(918001) -> 
	#skill_data{
		bid = 918001
		,name = ?T("普通攻击")
		,owner = ?T("玫瑰之恋")
		,group = 91800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9180001]
	};
get_skill(918101) -> 
	#skill_data{
		bid = 918101
		,name = ?T("玫瑰风暴")
		,owner = ?T("玫瑰之恋")
		,group = 91810
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9181001,9181011]
	};
get_skill(918201) -> 
	#skill_data{
		bid = 918201
		,name = ?T("女神霸体")
		,owner = ?T("玫瑰之恋")
		,group = 91830
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9182001]
	};
get_skill(918301) -> 
	#skill_data{
		bid = 918301
		,name = ?T("玫瑰巨镰")
		,owner = ?T("玫瑰之恋")
		,group = 91820
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9183001,9183011]
	};
get_skill(918401) -> 
	#skill_data{
		bid = 918401
		,name = ?T("追踪")
		,owner = ?T("玫瑰之恋")
		,group = 91830
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_ally
		,count = 1
		,effect_list = [9184001]
	};
get_skill(918511) -> 
	#skill_data{
		bid = 918511
		,name = ?T("自我强化")
		,owner = ?T("玫瑰之恋")
		,group = 91851
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [1,2]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9185001,9185001]
	};
get_skill(918521) -> 
	#skill_data{
		bid = 918521
		,name = ?T("自我强化")
		,owner = ?T("玫瑰之恋")
		,group = 91852
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [3,4]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9185001,9185001,9185001]
	};
get_skill(918531) -> 
	#skill_data{
		bid = 918531
		,name = ?T("自我强化")
		,owner = ?T("玫瑰之恋")
		,group = 91853
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [5,6]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9185001,9185001,9185001,9185001]
	};
get_skill(918541) -> 
	#skill_data{
		bid = 918541
		,name = ?T("自我强化")
		,owner = ?T("玫瑰之恋")
		,group = 91854
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [7,8,9]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9185001,9185001,9185001,9185001,9185001]
	};
get_skill(918551) -> 
	#skill_data{
		bid = 918551
		,name = ?T("自我强化")
		,owner = ?T("玫瑰之恋")
		,group = 91855
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [10,11,12]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9185001,9185001,9185001,9185001,9185001,9185001]
	};
get_skill(919001) -> 
	#skill_data{
		bid = 919001
		,name = ?T("爪击")
		,owner = ?T("年兽2020")
		,group = 91900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9190001]
	};
get_skill(919101) -> 
	#skill_data{
		bid = 919101
		,name = ?T("烟火")
		,owner = ?T("年兽2020")
		,group = 91910
		,next_id = 919102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9191001]
	};
get_skill(919102) -> 
	#skill_data{
		bid = 919102
		,name = ?T("烟火")
		,owner = ?T("年兽2020")
		,group = 91910
		,next_id = 919103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9191002]
	};
get_skill(919103) -> 
	#skill_data{
		bid = 919103
		,name = ?T("烟火")
		,owner = ?T("年兽2020")
		,group = 91910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9191003]
	};
get_skill(919201) -> 
	#skill_data{
		bid = 919201
		,name = ?T("霸体")
		,owner = ?T("年兽2020")
		,group = 91930
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9192001]
	};
get_skill(919401) -> 
	#skill_data{
		bid = 919401
		,name = ?T("自我强化")
		,owner = ?T("年兽2020")
		,group = 91940
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [1,2,3]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9193001]
	};
get_skill(919501) -> 
	#skill_data{
		bid = 919501
		,name = ?T("自我强化")
		,owner = ?T("年兽2020")
		,group = 91950
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [4,5,6]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9193001,9193001]
	};
get_skill(919601) -> 
	#skill_data{
		bid = 919601
		,name = ?T("自我强化")
		,owner = ?T("年兽2020")
		,group = 91960
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [7,8,9]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9193001,9193001,9193001]
	};
get_skill(919701) -> 
	#skill_data{
		bid = 919701
		,name = ?T("自我强化")
		,owner = ?T("年兽2020")
		,group = 91970
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [10,11,12,13,14,15]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9193001,9193001,9193001,9193001]
	};
get_skill(920001) -> 
	#skill_data{
		bid = 920001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿炎魔之王")
		,group = 92000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9200001]
	};
get_skill(920002) -> 
	#skill_data{
		bid = 920002
		,name = ?T("普通攻击")
		,owner = ?T("圣殿炎魔之王")
		,group = 92001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9200101]
	};
get_skill(920101) -> 
	#skill_data{
		bid = 920101
		,name = ?T("熔岩爆裂")
		,owner = ?T("圣殿炎魔之王")
		,group = 92010
		,next_id = 920102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9201001,9201101]
	};
get_skill(920102) -> 
	#skill_data{
		bid = 920102
		,name = ?T("熔岩爆裂")
		,owner = ?T("圣殿炎魔之王")
		,group = 92010
		,next_id = 920103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9201002,9201101]
	};
get_skill(920103) -> 
	#skill_data{
		bid = 920103
		,name = ?T("熔岩爆裂")
		,owner = ?T("圣殿炎魔之王")
		,group = 92010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9201003,9201101]
	};
get_skill(920201) -> 
	#skill_data{
		bid = 920201
		,name = ?T("暴怒之炎")
		,owner = ?T("圣殿炎魔之王")
		,group = 92020
		,next_id = 920202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(920202) -> 
	#skill_data{
		bid = 920202
		,name = ?T("暴怒之炎")
		,owner = ?T("圣殿炎魔之王")
		,group = 92021
		,next_id = 920203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(920203) -> 
	#skill_data{
		bid = 920203
		,name = ?T("暴怒之炎")
		,owner = ?T("圣殿炎魔之王")
		,group = 92022
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,350},{hp_max_per,150}]
	};
get_skill(920301) -> 
	#skill_data{
		bid = 920301
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿炎魔之王")
		,group = 92030
		,next_id = 920302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9203001,9201101]
	};
get_skill(920302) -> 
	#skill_data{
		bid = 920302
		,name = ?T("炎魔之力")
		,owner = ?T("圣殿炎魔之王")
		,group = 92030
		,next_id = 920303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9203002,9201101]
	};
get_skill(920303) -> 
	#skill_data{
		bid = 920303
		,name = ?T("火焰之心")
		,owner = ?T("圣殿炎魔之王")
		,group = 92030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9203003,9201101]
	};
get_skill(920401) -> 
	#skill_data{
		bid = 920401
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿炎魔之王")
		,group = 92040
		,next_id = 920402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9204001]
	};
get_skill(920402) -> 
	#skill_data{
		bid = 920402
		,name = ?T("炎魔之力")
		,owner = ?T("圣殿炎魔之王")
		,group = 92040
		,next_id = 920403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9204002]
	};
get_skill(920403) -> 
	#skill_data{
		bid = 920403
		,name = ?T("火焰之心")
		,owner = ?T("圣殿炎魔之王")
		,group = 92040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9204003]
		,skill_changed = [{92000,92001}]
	};
get_skill(920501) -> 
	#skill_data{
		bid = 920501
		,name = ?T("免控")
		,owner = ?T("圣殿炎魔之王")
		,group = 92050
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9205001]
	};
get_skill(921001) -> 
	#skill_data{
		bid = 921001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9210001]
	};
get_skill(921101) -> 
	#skill_data{
		bid = 921101
		,name = ?T("赤炎漩涡")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9211001]
	};
get_skill(921102) -> 
	#skill_data{
		bid = 921102
		,name = ?T("赤炎漩涡")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92110
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9211002]
	};
get_skill(921103) -> 
	#skill_data{
		bid = 921103
		,name = ?T("赤炎漩涡")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9211003,9211103]
	};
get_skill(921201) -> 
	#skill_data{
		bid = 921201
		,name = ?T("不屈意志")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92120
		,next_id = 921202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,5}]
	};
get_skill(921202) -> 
	#skill_data{
		bid = 921202
		,name = ?T("不屈意志")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92120
		,next_id = 921203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{speed,10}]
	};
get_skill(921203) -> 
	#skill_data{
		bid = 921203
		,name = ?T("不屈意志")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92120
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{atk_per,200},{speed,15}]
	};
get_skill(921301) -> 
	#skill_data{
		bid = 921301
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92130
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9213001]
	};
get_skill(921302) -> 
	#skill_data{
		bid = 921302
		,name = ?T("生命火种强化")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92130
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9213002]
	};
get_skill(921303) -> 
	#skill_data{
		bid = 921303
		,name = ?T("火焰崇拜")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9213003]
	};
get_skill(921401) -> 
	#skill_data{
		bid = 921401
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92140
		,next_id = 921402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_ally_crit
		,target = alive_ally
		,count = 1
		,effect_list = [9214001]
	};
get_skill(921402) -> 
	#skill_data{
		bid = 921402
		,name = ?T("真·生命火种")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92140
		,next_id = 921403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_ally_crit
		,target = alive_ally
		,count = 1
		,effect_list = [9214002]
	};
get_skill(921403) -> 
	#skill_data{
		bid = 921403
		,name = ?T("火焰崇拜")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_ally_crit
		,target = alive_ally
		,count = 1
		,effect_list = [9214003]
	};
get_skill(921501) -> 
	#skill_data{
		bid = 921501
		,name = ?T("友方增加暴击率")
		,owner = ?T("圣殿普罗米修斯")
		,group = 92150
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9215001]
	};
get_skill(922001) -> 
	#skill_data{
		bid = 922001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿雅典娜")
		,group = 92200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9220001,9221013]
	};
get_skill(922101) -> 
	#skill_data{
		bid = 922101
		,name = ?T("神圣审判")
		,owner = ?T("圣殿雅典娜")
		,group = 92210
		,next_id = 922102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9221001,9221013]
	};
get_skill(922102) -> 
	#skill_data{
		bid = 922102
		,name = ?T("神圣审判")
		,owner = ?T("圣殿雅典娜")
		,group = 92210
		,next_id = 922103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9221002,9221013]
	};
get_skill(922103) -> 
	#skill_data{
		bid = 922103
		,name = ?T("神圣审判")
		,owner = ?T("圣殿雅典娜")
		,group = 92210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9221023,9221003,9221013]
	};
get_skill(922201) -> 
	#skill_data{
		bid = 922201
		,name = ?T("胜利荣光")
		,owner = ?T("圣殿雅典娜")
		,group = 92220
		,next_id = 922202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(922202) -> 
	#skill_data{
		bid = 922202
		,name = ?T("胜利荣光")
		,owner = ?T("圣殿雅典娜")
		,group = 92220
		,next_id = 922203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(922203) -> 
	#skill_data{
		bid = 922203
		,name = ?T("胜利荣光")
		,owner = ?T("圣殿雅典娜")
		,group = 92220
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,350},{hp_max_per,150}]
	};
get_skill(922301) -> 
	#skill_data{
		bid = 922301
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿雅典娜")
		,group = 92230
		,next_id = 922302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9223001,9223011,9221013]
	};
get_skill(922302) -> 
	#skill_data{
		bid = 922302
		,name = ?T("制裁之光")
		,owner = ?T("圣殿雅典娜")
		,group = 92230
		,next_id = 922303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9223002,9223012,9221013]
	};
get_skill(922303) -> 
	#skill_data{
		bid = 922303
		,name = ?T("神之荣耀")
		,owner = ?T("圣殿雅典娜")
		,group = 92230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9223003,9223013,9221013]
	};
get_skill(922401) -> 
	#skill_data{
		bid = 922401
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿雅典娜")
		,group = 92240
		,next_id = 922402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9224001,9224011]
	};
get_skill(922402) -> 
	#skill_data{
		bid = 922402
		,name = ?T("制裁之光")
		,owner = ?T("圣殿雅典娜")
		,group = 92240
		,next_id = 922403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9224002,9224011]
	};
get_skill(922403) -> 
	#skill_data{
		bid = 922403
		,name = ?T("神之荣耀")
		,owner = ?T("圣殿雅典娜")
		,group = 92240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9224003,9224012]
	};
get_skill(922501) -> 
	#skill_data{
		bid = 922501
		,name = ?T("攻击提升")
		,owner = ?T("圣殿雅典娜")
		,group = 92250
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = self
		,count = 1
		,effect_list = [9225001]
	};
get_skill(923001) -> 
	#skill_data{
		bid = 923001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿影刹")
		,group = 92300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9230004]
	};
get_skill(923002) -> 
	#skill_data{
		bid = 923002
		,name = ?T("普通攻击")
		,owner = ?T("圣殿影刹")
		,group = 92301
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9230101,9230201,9230301,9234003]
	};
get_skill(923003) -> 
	#skill_data{
		bid = 923003
		,name = ?T("普通攻击")
		,owner = ?T("圣殿影刹")
		,group = 92302
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9230102,9230202,9230302,9234003]
	};
get_skill(923004) -> 
	#skill_data{
		bid = 923004
		,name = ?T("普通攻击")
		,owner = ?T("圣殿影刹")
		,group = 92303
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9230103,9230203,9230303,9234003]
	};
get_skill(923101) -> 
	#skill_data{
		bid = 923101
		,name = ?T("密林护法")
		,owner = ?T("圣殿影刹")
		,group = 92310
		,next_id = 923102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9231001,9231101]
	};
get_skill(923102) -> 
	#skill_data{
		bid = 923102
		,name = ?T("密林护法")
		,owner = ?T("圣殿影刹")
		,group = 92310
		,next_id = 923103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9231002,9231102]
	};
get_skill(923103) -> 
	#skill_data{
		bid = 923103
		,name = ?T("密林护法")
		,owner = ?T("圣殿影刹")
		,group = 92310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9231003,9231103]
	};
get_skill(923201) -> 
	#skill_data{
		bid = 923201
		,name = ?T("强健体魄")
		,owner = ?T("圣殿影刹")
		,group = 92320
		,next_id = 923202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{def_per,100}]
	};
get_skill(923202) -> 
	#skill_data{
		bid = 923202
		,name = ?T("强健体魄")
		,owner = ?T("圣殿影刹")
		,group = 92320
		,next_id = 923203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{def_per,150},{res,50}]
	};
get_skill(923203) -> 
	#skill_data{
		bid = 923203
		,name = ?T("强健体魄")
		,owner = ?T("圣殿影刹")
		,group = 92320
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{def_per,200},{res,100}]
	};
get_skill(923301) -> 
	#skill_data{
		bid = 923301
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿影刹")
		,group = 92330
		,next_id = 923302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [9233001,9233101]
	};
get_skill(923302) -> 
	#skill_data{
		bid = 923302
		,name = ?T("体术精通强化")
		,owner = ?T("圣殿影刹")
		,group = 92330
		,next_id = 923303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [9233002,9233101]
	};
get_skill(923303) -> 
	#skill_data{
		bid = 923303
		,name = ?T("熊猫之心")
		,owner = ?T("圣殿影刹")
		,group = 92330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [9233003,9233101,9233011]
	};
get_skill(923401) -> 
	#skill_data{
		bid = 923401
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿影刹")
		,group = 92340
		,next_id = 923402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{res,50}]
		,skill_changed = [{92300,92301}]
	};
get_skill(923402) -> 
	#skill_data{
		bid = 923402
		,name = ?T("真·体术精通")
		,owner = ?T("圣殿影刹")
		,group = 92340
		,next_id = 923403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{res,100}]
		,skill_changed = [{92300,92302}]
	};
get_skill(923403) -> 
	#skill_data{
		bid = 923403
		,name = ?T("熊猫之心")
		,owner = ?T("圣殿影刹")
		,group = 92340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{res,150}]
		,skill_changed = [{92300,92303}]
	};
get_skill(923501) -> 
	#skill_data{
		bid = 923501
		,name = ?T("免伤提升")
		,owner = ?T("圣殿影刹")
		,group = 92350
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_ally_dead
		,target = self
		,count = 1
		,effect_list = [9235001]
	};
get_skill(924001) -> 
	#skill_data{
		bid = 924001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿冰雪女王")
		,group = 92400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9240001]
	};
get_skill(924101) -> 
	#skill_data{
		bid = 924101
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92410
		,next_id = 924102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241001]
	};
get_skill(924102) -> 
	#skill_data{
		bid = 924102
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92410
		,next_id = 924103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241002]
	};
get_skill(924103) -> 
	#skill_data{
		bid = 924103
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241003]
	};
get_skill(924201) -> 
	#skill_data{
		bid = 924201
		,name = ?T("魔法智慧")
		,owner = ?T("圣殿冰雪女王")
		,group = 92420
		,next_id = 924202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(924202) -> 
	#skill_data{
		bid = 924202
		,name = ?T("魔法智慧")
		,owner = ?T("圣殿冰雪女王")
		,group = 92420
		,next_id = 924203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{hit_magic,50}]
	};
get_skill(924203) -> 
	#skill_data{
		bid = 924203
		,name = ?T("魔法智慧")
		,owner = ?T("圣殿冰雪女王")
		,group = 92420
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{hit_magic,100}]
	};
get_skill(924301) -> 
	#skill_data{
		bid = 924301
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿冰雪女王")
		,group = 92430
		,next_id = 924302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243001]
	};
get_skill(924302) -> 
	#skill_data{
		bid = 924302
		,name = ?T("极冰盛宴强化")
		,owner = ?T("圣殿冰雪女王")
		,group = 92430
		,next_id = 924303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243002,9243102,9243202]
	};
get_skill(924303) -> 
	#skill_data{
		bid = 924303
		,name = ?T("冰雪意志")
		,owner = ?T("圣殿冰雪女王")
		,group = 92430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243003,9243103,9243203]
	};
get_skill(924401) -> 
	#skill_data{
		bid = 924401
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿冰雪女王")
		,group = 92440
		,next_id = 924402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin_before_order
		,target = alive_enemy
		,count = 1
		,effect_list = [9244101]
		,skill_changed = [{92400,92401},{92410,92411},{92430,92431}]
	};
get_skill(924402) -> 
	#skill_data{
		bid = 924402
		,name = ?T("真·极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92440
		,next_id = 924403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin_before_order
		,target = alive_enemy
		,count = 1
		,effect_list = [9244101]
		,skill_changed = [{92400,92402},{92410,92412},{92430,92432}]
	};
get_skill(924403) -> 
	#skill_data{
		bid = 924403
		,name = ?T("冰雪意志")
		,owner = ?T("圣殿冰雪女王")
		,group = 92440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin_before_order
		,target = alive_enemy
		,count = 1
		,effect_list = [9244101]
		,skill_changed = [{92400,92403},{92410,92413},{92430,92433}]
	};
get_skill(924011) -> 
	#skill_data{
		bid = 924011
		,name = ?T("普通攻击")
		,owner = ?T("圣殿冰雪女王")
		,group = 92401
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9240001,9244001]
	};
get_skill(924111) -> 
	#skill_data{
		bid = 924111
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92411
		,next_id = 924112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241001,9244001]
	};
get_skill(924112) -> 
	#skill_data{
		bid = 924112
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92411
		,next_id = 924113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241002,9244001]
	};
get_skill(924113) -> 
	#skill_data{
		bid = 924113
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92411
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241003,9244001]
	};
get_skill(924311) -> 
	#skill_data{
		bid = 924311
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92431
		,next_id = 924312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243001,9244001]
	};
get_skill(924312) -> 
	#skill_data{
		bid = 924312
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92431
		,next_id = 924313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243002,9243102,9243202,9244001]
	};
get_skill(924313) -> 
	#skill_data{
		bid = 924313
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92431
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243003,9243103,9243203,9244001]
	};
get_skill(924021) -> 
	#skill_data{
		bid = 924021
		,name = ?T("普通攻击")
		,owner = ?T("圣殿冰雪女王")
		,group = 92402
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9240001,9244002]
	};
get_skill(924121) -> 
	#skill_data{
		bid = 924121
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92412
		,next_id = 924122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241001,9244002]
	};
get_skill(924122) -> 
	#skill_data{
		bid = 924122
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92412
		,next_id = 924123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241002,9244002]
	};
get_skill(924123) -> 
	#skill_data{
		bid = 924123
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92412
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241003,9244002]
	};
get_skill(924321) -> 
	#skill_data{
		bid = 924321
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92432
		,next_id = 924322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243001,9244002]
	};
get_skill(924322) -> 
	#skill_data{
		bid = 924322
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92432
		,next_id = 924323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243002,9243102,9243202,9244002]
	};
get_skill(924323) -> 
	#skill_data{
		bid = 924323
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92432
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243003,9243103,9243203,9244002]
	};
get_skill(924031) -> 
	#skill_data{
		bid = 924031
		,name = ?T("普通攻击")
		,owner = ?T("圣殿冰雪女王")
		,group = 92403
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9240001,9244003]
	};
get_skill(924131) -> 
	#skill_data{
		bid = 924131
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92413
		,next_id = 924132
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241001,9244003]
	};
get_skill(924132) -> 
	#skill_data{
		bid = 924132
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92413
		,next_id = 924133
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241002,9244003]
	};
get_skill(924133) -> 
	#skill_data{
		bid = 924133
		,name = ?T("女王雪舞")
		,owner = ?T("圣殿冰雪女王")
		,group = 92413
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9241003,9244003]
	};
get_skill(924331) -> 
	#skill_data{
		bid = 924331
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92433
		,next_id = 924332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243001,9244003]
	};
get_skill(924332) -> 
	#skill_data{
		bid = 924332
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92433
		,next_id = 924333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243002,9243102,9243202,9244003]
	};
get_skill(924333) -> 
	#skill_data{
		bid = 924333
		,name = ?T("极冰盛宴")
		,owner = ?T("圣殿冰雪女王")
		,group = 92433
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9243003,9243103,9243203,9244003]
	};
get_skill(924501) -> 
	#skill_data{
		bid = 924501
		,name = ?T("友方对冰冻伤害提升")
		,owner = ?T("圣殿冰雪女王")
		,group = 92450
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_ally_hurt
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9245001]
	};
get_skill(925001) -> 
	#skill_data{
		bid = 925001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿泰坦")
		,group = 92500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9250001]
	};
get_skill(925011) -> 
	#skill_data{
		bid = 925011
		,name = ?T("反击")
		,owner = ?T("圣殿泰坦")
		,group = 92501
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9254201,9250101,9254101]
	};
get_skill(925021) -> 
	#skill_data{
		bid = 925021
		,name = ?T("反击")
		,owner = ?T("圣殿泰坦")
		,group = 92502
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9254201,9250201,9254101]
	};
get_skill(925031) -> 
	#skill_data{
		bid = 925031
		,name = ?T("反击")
		,owner = ?T("圣殿泰坦")
		,group = 92503
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9254201,9250301,9254101]
	};
get_skill(925101) -> 
	#skill_data{
		bid = 925101
		,name = ?T("泰坦陨击")
		,owner = ?T("圣殿泰坦")
		,group = 92510
		,next_id = 925102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type2
		,target = alive_enemy
		,count = 1
		,effect_list = [9251001,9251101,9251201]
	};
get_skill(925102) -> 
	#skill_data{
		bid = 925102
		,name = ?T("泰坦陨击")
		,owner = ?T("圣殿泰坦")
		,group = 92510
		,next_id = 925103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type2
		,target = alive_enemy
		,count = 1
		,effect_list = [9251002,9251102,9251202]
	};
get_skill(925103) -> 
	#skill_data{
		bid = 925103
		,name = ?T("泰坦陨击")
		,owner = ?T("圣殿泰坦")
		,group = 92510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type2
		,target = alive_enemy
		,count = 1
		,effect_list = [9251003,9251103,9251203]
	};
get_skill(925201) -> 
	#skill_data{
		bid = 925201
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿泰坦")
		,group = 92520
		,next_id = 925202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,200},{hp_max_per,100},{res,100}]
	};
get_skill(925202) -> 
	#skill_data{
		bid = 925202
		,name = ?T("真·巨神反击")
		,owner = ?T("圣殿泰坦")
		,group = 92520
		,next_id = 925203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,300},{hp_max_per,150},{res,150}]
	};
get_skill(925203) -> 
	#skill_data{
		bid = 925203
		,name = ?T("远古守护强化")
		,owner = ?T("圣殿泰坦")
		,group = 92520
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,400},{hp_max_per,200},{res,200}]
	};
get_skill(925301) -> 
	#skill_data{
		bid = 925301
		,name = ?T("远古守护")
		,owner = ?T("圣殿泰坦")
		,group = 92530
		,next_id = 925302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9253001,9253101]
	};
get_skill(925302) -> 
	#skill_data{
		bid = 925302
		,name = ?T("远古守护")
		,owner = ?T("圣殿泰坦")
		,group = 92530
		,next_id = 925303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9253002,9253101,9253202]
	};
get_skill(925303) -> 
	#skill_data{
		bid = 925303
		,name = ?T("远古守护")
		,owner = ?T("圣殿泰坦")
		,group = 92530
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9253003,9253101,9253203]
	};
get_skill(925401) -> 
	#skill_data{
		bid = 925401
		,name = ?T("巨神反击")
		,owner = ?T("圣殿泰坦")
		,group = 92540
		,next_id = 925402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9254001]
	};
get_skill(925402) -> 
	#skill_data{
		bid = 925402
		,name = ?T("巨神反击")
		,owner = ?T("圣殿泰坦")
		,group = 92540
		,next_id = 925403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9254002]
	};
get_skill(925403) -> 
	#skill_data{
		bid = 925403
		,name = ?T("巨神反击")
		,owner = ?T("圣殿泰坦")
		,group = 92540
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9254003]
	};
get_skill(925901) -> 
	#skill_data{
		bid = 925901
		,name = ?T("普通攻击")
		,owner = ?T("圣殿泰坦")
		,group = 92590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9259001]
	};
get_skill(926001) -> 
	#skill_data{
		bid = 926001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿赫拉")
		,group = 92600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9260001]
	};
get_skill(926101) -> 
	#skill_data{
		bid = 926101
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿赫拉")
		,group = 92610
		,next_id = 926102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261001]
	};
get_skill(926102) -> 
	#skill_data{
		bid = 926102
		,name = ?T("泯灭之光强化")
		,owner = ?T("圣殿赫拉")
		,group = 92610
		,next_id = 926103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261002]
	};
get_skill(926103) -> 
	#skill_data{
		bid = 926103
		,name = ?T("神之恩赐")
		,owner = ?T("圣殿赫拉")
		,group = 92610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261003]
	};
get_skill(926111) -> 
	#skill_data{
		bid = 926111
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92611
		,next_id = 926112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261001,9261111]
	};
get_skill(926112) -> 
	#skill_data{
		bid = 926112
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92611
		,next_id = 926113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261002,9261111]
	};
get_skill(926113) -> 
	#skill_data{
		bid = 926113
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92611
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261003,9261111]
	};
get_skill(926121) -> 
	#skill_data{
		bid = 926121
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92612
		,next_id = 926122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261001,9261112]
	};
get_skill(926122) -> 
	#skill_data{
		bid = 926122
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92612
		,next_id = 926123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261002,9261112]
	};
get_skill(926123) -> 
	#skill_data{
		bid = 926123
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92612
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261003,9261112]
	};
get_skill(926131) -> 
	#skill_data{
		bid = 926131
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92613
		,next_id = 926132
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261001,9261113]
	};
get_skill(926132) -> 
	#skill_data{
		bid = 926132
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92613
		,next_id = 926133
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261002,9261113]
	};
get_skill(926133) -> 
	#skill_data{
		bid = 926133
		,name = ?T("雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92613
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9261003,9261113]
	};
get_skill(926201) -> 
	#skill_data{
		bid = 926201
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿赫拉")
		,group = 92620
		,next_id = 926202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{atk_per,150}]
	};
get_skill(926202) -> 
	#skill_data{
		bid = 926202
		,name = ?T("真·泯灭之光")
		,owner = ?T("圣殿赫拉")
		,group = 92620
		,next_id = 926203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,150},{atk_per,250},{speed,10}]
	};
get_skill(926203) -> 
	#skill_data{
		bid = 926203
		,name = ?T("神之恩赐")
		,owner = ?T("圣殿赫拉")
		,group = 92620
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,350},{speed,20}]
	};
get_skill(926301) -> 
	#skill_data{
		bid = 926301
		,name = ?T("泯灭之光")
		,owner = ?T("圣殿赫拉")
		,group = 92630
		,next_id = 926302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9263001,9263011]
	};
get_skill(926302) -> 
	#skill_data{
		bid = 926302
		,name = ?T("泯灭之光")
		,owner = ?T("圣殿赫拉")
		,group = 92630
		,next_id = 926303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9263002,9263012]
	};
get_skill(926303) -> 
	#skill_data{
		bid = 926303
		,name = ?T("泯灭之光")
		,owner = ?T("圣殿赫拉")
		,group = 92630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9263003,9263013]
	};
get_skill(926401) -> 
	#skill_data{
		bid = 926401
		,name = ?T("真·雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92640
		,next_id = 926402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,skill_changed = [{92610,92611}]
	};
get_skill(926402) -> 
	#skill_data{
		bid = 926402
		,name = ?T("真·雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92640
		,next_id = 926403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,skill_changed = [{92610,92612}]
	};
get_skill(926403) -> 
	#skill_data{
		bid = 926403
		,name = ?T("真·雷罚")
		,owner = ?T("圣殿赫拉")
		,group = 92640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,skill_changed = [{92610,92613}]
	};
get_skill(700501) -> 
	#skill_data{
		bid = 700501
		,name = ?T("小怪加BUFF")
		,owner = ?T("通用被动")
		,group = 70050
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7005001]
		,power = 3500
	};
get_skill(927001) -> 
	#skill_data{
		bid = 927001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿雷神")
		,group = 92700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9270001]
	};
get_skill(927101) -> 
	#skill_data{
		bid = 927101
		,name = ?T("雷神之锤")
		,owner = ?T("圣殿雷神")
		,group = 92710
		,next_id = 927102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9271001,9271101,9271301]
	};
get_skill(927102) -> 
	#skill_data{
		bid = 927102
		,name = ?T("雷神之锤")
		,owner = ?T("圣殿雷神")
		,group = 92710
		,next_id = 927103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9271002,9271102,9271302]
	};
get_skill(927103) -> 
	#skill_data{
		bid = 927103
		,name = ?T("雷神之锤")
		,owner = ?T("圣殿雷神")
		,group = 92710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9271003,9271102,9271201,9271303]
	};
get_skill(927201) -> 
	#skill_data{
		bid = 927201
		,name = ?T("狂雷之影")
		,owner = ?T("圣殿雷神")
		,group = 92720
		,next_id = 927202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_be_hurt
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,150},{crit_ratio,100}]
	};
get_skill(927202) -> 
	#skill_data{
		bid = 927202
		,name = ?T("狂雷之影")
		,owner = ?T("圣殿雷神")
		,group = 92720
		,next_id = 927203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_be_hurt
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,250},{crit_ratio,150},{crit_rate,50}]
	};
get_skill(927203) -> 
	#skill_data{
		bid = 927203
		,name = ?T("狂雷之影")
		,owner = ?T("圣殿雷神")
		,group = 92720
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9274101]
		,add_attr = [{atk_per,350},{crit_ratio,200},{crit_rate,100}]
	};
get_skill(927301) -> 
	#skill_data{
		bid = 927301
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿雷神")
		,group = 92730
		,next_id = 927302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9273001]
	};
get_skill(927302) -> 
	#skill_data{
		bid = 927302
		,name = ?T("献祭之力")
		,owner = ?T("圣殿雷神")
		,group = 92730
		,next_id = 927303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9273002]
	};
get_skill(927303) -> 
	#skill_data{
		bid = 927303
		,name = ?T("真·狂雷之影")
		,owner = ?T("圣殿雷神")
		,group = 92730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9273003]
	};
get_skill(927311) -> 
	#skill_data{
		bid = 927311
		,name = ?T("雷霆追击")
		,owner = ?T("圣殿雷神")
		,group = 92731
		,next_id = 927312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9273101]
	};
get_skill(927312) -> 
	#skill_data{
		bid = 927312
		,name = ?T("雷霆追击")
		,owner = ?T("圣殿雷神")
		,group = 92732
		,next_id = 927313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9273201]
	};
get_skill(927313) -> 
	#skill_data{
		bid = 927313
		,name = ?T("雷霆追击")
		,owner = ?T("圣殿雷神")
		,group = 92733
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9273301]
	};
get_skill(927401) -> 
	#skill_data{
		bid = 927401
		,name = ?T("天怒反击")
		,owner = ?T("圣殿雷神")
		,group = 92740
		,next_id = 927402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9274001]
	};
get_skill(927402) -> 
	#skill_data{
		bid = 927402
		,name = ?T("天怒反击")
		,owner = ?T("圣殿雷神")
		,group = 92740
		,next_id = 927403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9274002]
	};
get_skill(927403) -> 
	#skill_data{
		bid = 927403
		,name = ?T("天怒反击")
		,owner = ?T("圣殿雷神")
		,group = 92740
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9274003]
	};
get_skill(927601) -> 
	#skill_data{
		bid = 927601
		,name = ?T("牺牲小怪加属性")
		,owner = ?T("圣殿雷神")
		,group = 92760
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9276001,9276002,9276003]
	};
get_skill(927701) -> 
	#skill_data{
		bid = 927701
		,name = ?T("免控")
		,owner = ?T("圣殿雷神")
		,group = 92770
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9277001]
	};
get_skill(928001) -> 
	#skill_data{
		bid = 928001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿阿努比斯")
		,group = 92800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9280001]
	};
get_skill(928002) -> 
	#skill_data{
		bid = 928002
		,name = ?T("普通攻击")
		,owner = ?T("圣殿阿努比斯")
		,group = 92801
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9280011]
	};
get_skill(928003) -> 
	#skill_data{
		bid = 928003
		,name = ?T("普通攻击")
		,owner = ?T("圣殿阿努比斯")
		,group = 92802
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9280021]
	};
get_skill(928004) -> 
	#skill_data{
		bid = 928004
		,name = ?T("普通攻击")
		,owner = ?T("圣殿阿努比斯")
		,group = 92803
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9280031]
	};
get_skill(928101) -> 
	#skill_data{
		bid = 928101
		,name = ?T("死神之吻")
		,owner = ?T("圣殿阿努比斯")
		,group = 92810
		,next_id = 928102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9281001]
	};
get_skill(928102) -> 
	#skill_data{
		bid = 928102
		,name = ?T("死神之吻")
		,owner = ?T("圣殿阿努比斯")
		,group = 92810
		,next_id = 928103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9281002]
	};
get_skill(928103) -> 
	#skill_data{
		bid = 928103
		,name = ?T("死神之吻")
		,owner = ?T("圣殿阿努比斯")
		,group = 92810
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9281003,9281101,9281102]
	};
get_skill(928201) -> 
	#skill_data{
		bid = 928201
		,name = ?T("亡魂加持")
		,owner = ?T("圣殿阿努比斯")
		,group = 92820
		,next_id = 928202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(928202) -> 
	#skill_data{
		bid = 928202
		,name = ?T("亡魂加持")
		,owner = ?T("圣殿阿努比斯")
		,group = 92820
		,next_id = 928203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(928203) -> 
	#skill_data{
		bid = 928203
		,name = ?T("亡魂加持")
		,owner = ?T("圣殿阿努比斯")
		,group = 92820
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,350},{hp_max_per,150}]
	};
get_skill(928301) -> 
	#skill_data{
		bid = 928301
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿阿努比斯")
		,group = 92830
		,next_id = 928302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9283001,9283101]
	};
get_skill(928302) -> 
	#skill_data{
		bid = 928302
		,name = ?T("咒印强化")
		,owner = ?T("圣殿阿努比斯")
		,group = 92830
		,next_id = 928303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9283002,9283101]
	};
get_skill(928303) -> 
	#skill_data{
		bid = 928303
		,name = ?T("神级法连")
		,owner = ?T("圣殿阿努比斯")
		,group = 92830
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9283003,9283004,9283101]
	};
get_skill(928401) -> 
	#skill_data{
		bid = 928401
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿阿努比斯")
		,group = 92840
		,next_id = 928402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{92800,92801}]
	};
get_skill(928402) -> 
	#skill_data{
		bid = 928402
		,name = ?T("咒印强化")
		,owner = ?T("圣殿阿努比斯")
		,group = 92840
		,next_id = 928403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{92800,92802}]
	};
get_skill(928403) -> 
	#skill_data{
		bid = 928403
		,name = ?T("神级法连")
		,owner = ?T("圣殿阿努比斯")
		,group = 92840
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{92800,92803}]
	};
get_skill(928501) -> 
	#skill_data{
		bid = 928501
		,name = ?T("多层咒印")
		,owner = ?T("圣殿阿努比斯")
		,group = 92850
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(750009) -> 
	#skill_data{
		bid = 750009
		,name = ?T("法连")
		,owner = ?T("通用被动")
		,group = 75001
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7500009]
		,power = 1500
	};
get_skill(929001) -> 
	#skill_data{
		bid = 929001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿黑暗之主")
		,group = 92900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9290001]
	};
get_skill(929101) -> 
	#skill_data{
		bid = 929101
		,name = ?T("湮影暴斩")
		,owner = ?T("圣殿黑暗之主")
		,group = 92910
		,next_id = 929102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9291001]
	};
get_skill(929102) -> 
	#skill_data{
		bid = 929102
		,name = ?T("湮影暴斩")
		,owner = ?T("圣殿黑暗之主")
		,group = 92910
		,next_id = 929103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9291002]
	};
get_skill(929103) -> 
	#skill_data{
		bid = 929103
		,name = ?T("湮影暴斩")
		,owner = ?T("圣殿黑暗之主")
		,group = 92910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9291003]
	};
get_skill(929191) -> 
	#skill_data{
		bid = 929191
		,name = ?T("深渊诅咒")
		,owner = ?T("圣殿黑暗之主")
		,group = 92919
		,next_id = 929192
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(929192) -> 
	#skill_data{
		bid = 929192
		,name = ?T("深渊诅咒")
		,owner = ?T("圣殿黑暗之主")
		,group = 92919
		,next_id = 929193
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(929193) -> 
	#skill_data{
		bid = 929193
		,name = ?T("深渊诅咒")
		,owner = ?T("圣殿黑暗之主")
		,group = 92919
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{crit_rate,150}]
	};
get_skill(929301) -> 
	#skill_data{
		bid = 929301
		,name = ?T("真·邪能刃舞")
		,owner = ?T("圣殿黑暗之主")
		,group = 92930
		,next_id = 929302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9293001,9293101,9293201,9293301,9293401]
	};
get_skill(929302) -> 
	#skill_data{
		bid = 929302
		,name = ?T("真·邪能刃舞")
		,owner = ?T("圣殿黑暗之主")
		,group = 92930
		,next_id = 929303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9293002,9293102,9293202,9293301,9293401]
	};
get_skill(929303) -> 
	#skill_data{
		bid = 929303
		,name = ?T("真·邪能刃舞")
		,owner = ?T("圣殿黑暗之主")
		,group = 92930
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9293003,9293103,9293203,9293301,9293403]
	};
get_skill(929401) -> 
	#skill_data{
		bid = 929401
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿黑暗之主")
		,group = 92940
		,next_id = 929402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [9294101,9294001]
	};
get_skill(929402) -> 
	#skill_data{
		bid = 929402
		,name = ?T("真·邪能刃舞")
		,owner = ?T("圣殿黑暗之主")
		,group = 92940
		,next_id = 929403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [9294102,9294002]
	};
get_skill(929403) -> 
	#skill_data{
		bid = 929403
		,name = ?T("真·杀戮之心")
		,owner = ?T("圣殿黑暗之主")
		,group = 92940
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [9294103,9294003]
	};
get_skill(929501) -> 
	#skill_data{
		bid = 929501
		,name = ?T("杀戮之心被动")
		,owner = ?T("圣殿黑暗之主")
		,group = 92950
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,target = self
		,count = 1
		,effect_list = [9295001]
	};
get_skill(930001) -> 
	#skill_data{
		bid = 930001
		,name = ?T("普通攻击")
		,owner = ?T("耶梦加得（展示）")
		,group = 93000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9300001]
	};
get_skill(930101) -> 
	#skill_data{
		bid = 930101
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得（展示）")
		,group = 93010
		,next_id = 930102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9301001,9301011,9301021]
	};
get_skill(930102) -> 
	#skill_data{
		bid = 930102
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得（展示）")
		,group = 93010
		,next_id = 930103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9301002,9301012,9301022]
	};
get_skill(930103) -> 
	#skill_data{
		bid = 930103
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得（展示）")
		,group = 93010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9301003,9301013,9301023]
	};
get_skill(930201) -> 
	#skill_data{
		bid = 930201
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得（展示）")
		,group = 93020
		,next_id = 930202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,5}]
	};
get_skill(930202) -> 
	#skill_data{
		bid = 930202
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得（展示）")
		,group = 93020
		,next_id = 930203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,10}]
	};
get_skill(930203) -> 
	#skill_data{
		bid = 930203
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得（展示）")
		,group = 93020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{speed,15}]
	};
get_skill(930301) -> 
	#skill_data{
		bid = 930301
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得（展示）")
		,group = 93030
		,next_id = 930302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9303001,9303021]
	};
get_skill(930302) -> 
	#skill_data{
		bid = 930302
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得（展示）")
		,group = 93030
		,next_id = 930303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9303002,9303021]
	};
get_skill(930303) -> 
	#skill_data{
		bid = 930303
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得（展示）")
		,group = 93030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9303003,9303021]
	};
get_skill(930401) -> 
	#skill_data{
		bid = 930401
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得（展示）")
		,group = 93040
		,next_id = 930402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9304001,9304011]
	};
get_skill(930402) -> 
	#skill_data{
		bid = 930402
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得（展示）")
		,group = 93040
		,next_id = 930403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9304002,9304012]
	};
get_skill(930403) -> 
	#skill_data{
		bid = 930403
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得（展示）")
		,group = 93040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9304003,9304013]
	};
get_skill(930501) -> 
	#skill_data{
		bid = 930501
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得（展示）")
		,group = 93050
		,next_id = 930502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9305001]
	};
get_skill(930502) -> 
	#skill_data{
		bid = 930502
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得（展示）")
		,group = 93050
		,next_id = 930503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9305002]
	};
get_skill(930503) -> 
	#skill_data{
		bid = 930503
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得（展示）")
		,group = 93050
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9305003]
	};
get_skill(700206) -> 
	#skill_data{
		bid = 700206
		,name = ?T("高级净化")
		,owner = ?T("通用被动")
		,group = 70021
		,next_id = 0
		,min_play_time = 800
		,level = 0
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7002006]
		,power = 3500
	};
get_skill(999001) -> 
	#skill_data{
		bid = 999001
		,name = ?T("BUFF被动")
		,owner = ?T("沙包")
		,group = 99900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9990001]
	};
get_skill(998001) -> 
	#skill_data{
		bid = 998001
		,name = ?T("BUFF被动")
		,owner = ?T("沙包")
		,group = 99800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9980001,9980011]
	};
get_skill(931001) -> 
	#skill_data{
		bid = 931001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿洛基")
		,group = 93100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9310001,9313013]
	};
get_skill(931101) -> 
	#skill_data{
		bid = 931101
		,name = ?T("诡诈暗杀")
		,owner = ?T("圣殿洛基")
		,group = 93110
		,next_id = 931102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9311001,9311011,9313013]
	};
get_skill(931102) -> 
	#skill_data{
		bid = 931102
		,name = ?T("诡诈暗杀")
		,owner = ?T("圣殿洛基")
		,group = 93110
		,next_id = 931103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9311002,9311012,9313013]
	};
get_skill(931103) -> 
	#skill_data{
		bid = 931103
		,name = ?T("诡诈暗杀")
		,owner = ?T("圣殿洛基")
		,group = 93110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9311003,9311013,9313013]
	};
get_skill(931201) -> 
	#skill_data{
		bid = 931201
		,name = ?T("神祗天赋")
		,owner = ?T("圣殿洛基")
		,group = 93120
		,next_id = 931202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,50},{speed,5}]
	};
get_skill(931202) -> 
	#skill_data{
		bid = 931202
		,name = ?T("神祗天赋")
		,owner = ?T("圣殿洛基")
		,group = 93120
		,next_id = 931203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{crit_rate,100},{speed,10}]
	};
get_skill(931203) -> 
	#skill_data{
		bid = 931203
		,name = ?T("神祗天赋")
		,owner = ?T("圣殿洛基")
		,group = 93120
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{crit_rate,150},{speed,15}]
	};
get_skill(931301) -> 
	#skill_data{
		bid = 931301
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93130
		,next_id = 931302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313001]
	};
get_skill(931302) -> 
	#skill_data{
		bid = 931302
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93130
		,next_id = 931303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313002,9313012]
	};
get_skill(931303) -> 
	#skill_data{
		bid = 931303
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313003,9313013]
	};
get_skill(931311) -> 
	#skill_data{
		bid = 931311
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93131
		,next_id = 931312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313001,9314001,9314011]
	};
get_skill(931312) -> 
	#skill_data{
		bid = 931312
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93131
		,next_id = 931313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313002,9313012,9314001,9314011]
	};
get_skill(931313) -> 
	#skill_data{
		bid = 931313
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93131
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313003,9313013,9314001,9314011]
	};
get_skill(931321) -> 
	#skill_data{
		bid = 931321
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93132
		,next_id = 931322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313001,9314002,9314012]
	};
get_skill(931322) -> 
	#skill_data{
		bid = 931322
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93132
		,next_id = 931323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313002,9313012,9314002,9314012]
	};
get_skill(931323) -> 
	#skill_data{
		bid = 931323
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93132
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313003,9313013,9314002,9314012]
	};
get_skill(931331) -> 
	#skill_data{
		bid = 931331
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93133
		,next_id = 931332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313001,9314003,9314013]
	};
get_skill(931332) -> 
	#skill_data{
		bid = 931332
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93133
		,next_id = 931333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313002,9313012,9314003,9314013]
	};
get_skill(931333) -> 
	#skill_data{
		bid = 931333
		,name = ?T("邪焰飞刃")
		,owner = ?T("圣殿洛基")
		,group = 93133
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9313003,9313013,9314003,9314013]
	};
get_skill(931401) -> 
	#skill_data{
		bid = 931401
		,name = ?T("不忠邪念")
		,owner = ?T("圣殿洛基")
		,group = 93140
		,next_id = 931402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,skill_changed = [{93130,93131}]
	};
get_skill(931402) -> 
	#skill_data{
		bid = 931402
		,name = ?T("不忠邪念")
		,owner = ?T("圣殿洛基")
		,group = 93140
		,next_id = 931403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,skill_changed = [{93130,93132}]
	};
get_skill(931403) -> 
	#skill_data{
		bid = 931403
		,name = ?T("不忠邪念")
		,owner = ?T("圣殿洛基")
		,group = 93140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,skill_changed = [{93130,93133}]
	};
get_skill(931901) -> 
	#skill_data{
		bid = 931901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿洛基")
		,group = 93190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(931902) -> 
	#skill_data{
		bid = 931902
		,name = ?T("真·诡诈暗杀")
		,owner = ?T("圣殿洛基")
		,group = 93190
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(931903) -> 
	#skill_data{
		bid = 931903
		,name = ?T("混乱制造者")
		,owner = ?T("圣殿洛基")
		,group = 93190
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(932001) -> 
	#skill_data{
		bid = 932001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9320001]
	};
get_skill(932101) -> 
	#skill_data{
		bid = 932101
		,name = ?T("冰火之焰")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93210
		,next_id = 932102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9321001]
	};
get_skill(932102) -> 
	#skill_data{
		bid = 932102
		,name = ?T("冰火之焰")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93210
		,next_id = 932103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9321002]
	};
get_skill(932103) -> 
	#skill_data{
		bid = 932103
		,name = ?T("冰火之焰")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9321003]
	};
get_skill(932201) -> 
	#skill_data{
		bid = 932201
		,name = ?T("神火护体")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93220
		,next_id = 932202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,150}]
	};
get_skill(932202) -> 
	#skill_data{
		bid = 932202
		,name = ?T("神火护体")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93220
		,next_id = 932203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,250},{dodge_magic,50}]
	};
get_skill(932203) -> 
	#skill_data{
		bid = 932203
		,name = ?T("神火护体")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93220
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,350},{dodge_magic,100}]
	};
get_skill(932301) -> 
	#skill_data{
		bid = 932301
		,name = ?T("浴火重生")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93230
		,next_id = 932302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 3
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [9323001,9323101]
		,priority = 1
	};
get_skill(932302) -> 
	#skill_data{
		bid = 932302
		,name = ?T("浴火重生")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93230
		,next_id = 932303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 3
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [9323002,9323102]
		,priority = 1
	};
get_skill(932303) -> 
	#skill_data{
		bid = 932303
		,name = ?T("浴火重生")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 3
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [9323003,9323103]
		,priority = 1
	};
get_skill(932401) -> 
	#skill_data{
		bid = 932401
		,name = ?T("烈焰之躯")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93240
		,next_id = 932402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9324001]
	};
get_skill(932402) -> 
	#skill_data{
		bid = 932402
		,name = ?T("烈焰之躯")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93240
		,next_id = 932403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9324002]
	};
get_skill(932403) -> 
	#skill_data{
		bid = 932403
		,name = ?T("烈焰之躯")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9324003]
	};
get_skill(932901) -> 
	#skill_data{
		bid = 932901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(932902) -> 
	#skill_data{
		bid = 932902
		,name = ?T("浴火重生强化")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93290
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(932903) -> 
	#skill_data{
		bid = 932903
		,name = ?T("真·浴火重生")
		,owner = ?T("圣殿菲尼克斯")
		,group = 93290
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(933001) -> 
	#skill_data{
		bid = 933001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿耶梦加得")
		,group = 93300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9330001]
	};
get_skill(933101) -> 
	#skill_data{
		bid = 933101
		,name = ?T("狂蟒怒击")
		,owner = ?T("圣殿耶梦加得")
		,group = 93310
		,next_id = 933102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9331001,9331011,9331021]
	};
get_skill(933102) -> 
	#skill_data{
		bid = 933102
		,name = ?T("狂蟒怒击")
		,owner = ?T("圣殿耶梦加得")
		,group = 93310
		,next_id = 933103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9331002,9331012,9331022]
	};
get_skill(933103) -> 
	#skill_data{
		bid = 933103
		,name = ?T("狂蟒怒击")
		,owner = ?T("圣殿耶梦加得")
		,group = 93310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9331003,9331013,9331023]
	};
get_skill(933201) -> 
	#skill_data{
		bid = 933201
		,name = ?T("深海守护")
		,owner = ?T("圣殿耶梦加得")
		,group = 93320
		,next_id = 933202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,5}]
	};
get_skill(933202) -> 
	#skill_data{
		bid = 933202
		,name = ?T("深海守护")
		,owner = ?T("圣殿耶梦加得")
		,group = 93320
		,next_id = 933203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,10}]
	};
get_skill(933203) -> 
	#skill_data{
		bid = 933203
		,name = ?T("深海守护")
		,owner = ?T("圣殿耶梦加得")
		,group = 93320
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{speed,15}]
	};
get_skill(933301) -> 
	#skill_data{
		bid = 933301
		,name = ?T("海蛇之拥")
		,owner = ?T("圣殿耶梦加得")
		,group = 93330
		,next_id = 933302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9333001,9333021]
	};
get_skill(933302) -> 
	#skill_data{
		bid = 933302
		,name = ?T("海蛇之拥")
		,owner = ?T("圣殿耶梦加得")
		,group = 93330
		,next_id = 933303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9333002,9333022]
	};
get_skill(933303) -> 
	#skill_data{
		bid = 933303
		,name = ?T("海蛇之拥")
		,owner = ?T("圣殿耶梦加得")
		,group = 93330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9333003,9333023]
	};
get_skill(933401) -> 
	#skill_data{
		bid = 933401
		,name = ?T("苍蓝之心")
		,owner = ?T("圣殿耶梦加得")
		,group = 93340
		,next_id = 933402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9334001,9334011]
	};
get_skill(933402) -> 
	#skill_data{
		bid = 933402
		,name = ?T("苍蓝之心")
		,owner = ?T("圣殿耶梦加得")
		,group = 93340
		,next_id = 933403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9334002,9334012]
	};
get_skill(933403) -> 
	#skill_data{
		bid = 933403
		,name = ?T("苍蓝之心")
		,owner = ?T("圣殿耶梦加得")
		,group = 93340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9334003,9334013]
	};
get_skill(933501) -> 
	#skill_data{
		bid = 933501
		,name = ?T("海蛇庇护")
		,owner = ?T("圣殿耶梦加得")
		,group = 93350
		,next_id = 933502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9335001]
	};
get_skill(933502) -> 
	#skill_data{
		bid = 933502
		,name = ?T("海蛇庇护")
		,owner = ?T("圣殿耶梦加得")
		,group = 93350
		,next_id = 933503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9335002]
	};
get_skill(933503) -> 
	#skill_data{
		bid = 933503
		,name = ?T("海蛇庇护")
		,owner = ?T("圣殿耶梦加得")
		,group = 93350
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9335003]
	};
get_skill(935601) -> 
	#skill_data{
		bid = 935601
		,name = ?T("对冰冻单位伤害提升")
		,owner = ?T("圣殿耶梦加得")
		,group = 93360
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9356001]
	};
get_skill(933901) -> 
	#skill_data{
		bid = 933901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿耶梦加得")
		,group = 93390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(933902) -> 
	#skill_data{
		bid = 933902
		,name = ?T("真·海蛇之拥")
		,owner = ?T("圣殿耶梦加得")
		,group = 93390
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(933903) -> 
	#skill_data{
		bid = 933903
		,name = ?T("中庭之怒")
		,owner = ?T("圣殿耶梦加得")
		,group = 93390
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(934001) -> 
	#skill_data{
		bid = 934001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿少年梅林")
		,group = 93400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9340001]
	};
get_skill(934101) -> 
	#skill_data{
		bid = 934101
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93410
		,next_id = 934102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341001]
	};
get_skill(934102) -> 
	#skill_data{
		bid = 934102
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93410
		,next_id = 934103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341002]
	};
get_skill(934103) -> 
	#skill_data{
		bid = 934103
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341003]
	};
get_skill(934111) -> 
	#skill_data{
		bid = 934111
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93411
		,next_id = 934112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341101]
	};
get_skill(934112) -> 
	#skill_data{
		bid = 934112
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93411
		,next_id = 934113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341102]
	};
get_skill(934113) -> 
	#skill_data{
		bid = 934113
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93411
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341103]
	};
get_skill(934121) -> 
	#skill_data{
		bid = 934121
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93412
		,next_id = 934122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341201]
	};
get_skill(934122) -> 
	#skill_data{
		bid = 934122
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93412
		,next_id = 934123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341202]
	};
get_skill(934123) -> 
	#skill_data{
		bid = 934123
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93412
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341203]
	};
get_skill(934131) -> 
	#skill_data{
		bid = 934131
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93413
		,next_id = 934132
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341301]
	};
get_skill(934132) -> 
	#skill_data{
		bid = 934132
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93413
		,next_id = 934133
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341302]
	};
get_skill(934133) -> 
	#skill_data{
		bid = 934133
		,name = ?T("高压水柱")
		,owner = ?T("圣殿少年梅林")
		,group = 93413
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9341303]
	};
get_skill(934201) -> 
	#skill_data{
		bid = 934201
		,name = ?T("魔力领域")
		,owner = ?T("圣殿少年梅林")
		,group = 93420
		,next_id = 934202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50},{speed,10}]
	};
get_skill(934202) -> 
	#skill_data{
		bid = 934202
		,name = ?T("魔力领域")
		,owner = ?T("圣殿少年梅林")
		,group = 93420
		,next_id = 934203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100},{speed,15}]
	};
get_skill(934203) -> 
	#skill_data{
		bid = 934203
		,name = ?T("魔力领域")
		,owner = ?T("圣殿少年梅林")
		,group = 93420
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,350},{hp_max_per,150},{speed,20}]
	};
get_skill(934301) -> 
	#skill_data{
		bid = 934301
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93430
		,next_id = 934302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343001]
	};
get_skill(934302) -> 
	#skill_data{
		bid = 934302
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93430
		,next_id = 934303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343002,9343501]
	};
get_skill(934303) -> 
	#skill_data{
		bid = 934303
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343003,9343501]
	};
get_skill(934311) -> 
	#skill_data{
		bid = 934311
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93431
		,next_id = 934312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343101]
	};
get_skill(934312) -> 
	#skill_data{
		bid = 934312
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93431
		,next_id = 934313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343102,9343501]
	};
get_skill(934313) -> 
	#skill_data{
		bid = 934313
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93431
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343103,9343501]
	};
get_skill(934321) -> 
	#skill_data{
		bid = 934321
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93432
		,next_id = 934322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343201]
	};
get_skill(934322) -> 
	#skill_data{
		bid = 934322
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93432
		,next_id = 934323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343202,9343501]
	};
get_skill(934323) -> 
	#skill_data{
		bid = 934323
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93432
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343203,9343501]
	};
get_skill(934331) -> 
	#skill_data{
		bid = 934331
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93433
		,next_id = 934332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343301]
	};
get_skill(934332) -> 
	#skill_data{
		bid = 934332
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93433
		,next_id = 934333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343302,9343501]
	};
get_skill(934333) -> 
	#skill_data{
		bid = 934333
		,name = ?T("狂风")
		,owner = ?T("圣殿少年梅林")
		,group = 93433
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9343303,9343501]
	};
get_skill(934401) -> 
	#skill_data{
		bid = 934401
		,name = ?T("反噬强化")
		,owner = ?T("圣殿少年梅林")
		,group = 93440
		,next_id = 934402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93410,93411},{93430,93431}]
	};
get_skill(934402) -> 
	#skill_data{
		bid = 934402
		,name = ?T("反噬强化")
		,owner = ?T("圣殿少年梅林")
		,group = 93440
		,next_id = 934403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93410,93412},{93430,93432}]
	};
get_skill(934403) -> 
	#skill_data{
		bid = 934403
		,name = ?T("反噬强化")
		,owner = ?T("圣殿少年梅林")
		,group = 93440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93410,93413},{93430,93433}]
	};
get_skill(934501) -> 
	#skill_data{
		bid = 934501
		,name = ?T("友方对法师伤害提升")
		,owner = ?T("圣殿少年梅林")
		,group = 93450
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_ally_hurt
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9345001]
	};
get_skill(934901) -> 
	#skill_data{
		bid = 934901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿少年梅林")
		,group = 93490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(934902) -> 
	#skill_data{
		bid = 934902
		,name = ?T("法术反噬强化")
		,owner = ?T("圣殿少年梅林")
		,group = 93490
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(934903) -> 
	#skill_data{
		bid = 934903
		,name = ?T("真·魔力领域")
		,owner = ?T("圣殿少年梅林")
		,group = 93490
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(935001) -> 
	#skill_data{
		bid = 935001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9350001]
	};
get_skill(935101) -> 
	#skill_data{
		bid = 935101
		,name = ?T("狂乱突袭")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93510
		,next_id = 935102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9351001,9351011,9351021]
	};
get_skill(935102) -> 
	#skill_data{
		bid = 935102
		,name = ?T("狂乱突袭")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93510
		,next_id = 935103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9351002,9351012,9351021]
	};
get_skill(935103) -> 
	#skill_data{
		bid = 935103
		,name = ?T("狂乱突袭")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9351003,9351013,9351021]
	};
get_skill(935201) -> 
	#skill_data{
		bid = 935201
		,name = ?T("风暴巨翼")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93520
		,next_id = 935202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,100}]
	};
get_skill(935202) -> 
	#skill_data{
		bid = 935202
		,name = ?T("风暴巨翼")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93520
		,next_id = 935203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{crit_rate,150}]
	};
get_skill(935203) -> 
	#skill_data{
		bid = 935203
		,name = ?T("风暴巨翼")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93520
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{crit_rate,200}]
	};
get_skill(935301) -> 
	#skill_data{
		bid = 935301
		,name = ?T("致命审判")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93530
		,next_id = 935302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9353001,9353011,9353021]
	};
get_skill(935302) -> 
	#skill_data{
		bid = 935302
		,name = ?T("致命审判")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93530
		,next_id = 935303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9353002,9353012,9353022]
	};
get_skill(935303) -> 
	#skill_data{
		bid = 935303
		,name = ?T("致命审判")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93530
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9353003,9353013,9353023]
	};
get_skill(935401) -> 
	#skill_data{
		bid = 935401
		,name = ?T("风王领域")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93540
		,next_id = 935402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9354001,9354011]
	};
get_skill(935402) -> 
	#skill_data{
		bid = 935402
		,name = ?T("风王领域")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93540
		,next_id = 935403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9354002,9354012]
	};
get_skill(935403) -> 
	#skill_data{
		bid = 935403
		,name = ?T("风王领域")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93540
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9354003,9354013]
	};
get_skill(935501) -> 
	#skill_data{
		bid = 935501
		,name = ?T("免控")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93550
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9355001]
	};
get_skill(935901) -> 
	#skill_data{
		bid = 935901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(935902) -> 
	#skill_data{
		bid = 935902
		,name = ?T("真·风王领域")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93590
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(935903) -> 
	#skill_data{
		bid = 935903
		,name = ?T("风之加护")
		,owner = ?T("圣殿斯芬克斯")
		,group = 93590
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(936001) -> 
	#skill_data{
		bid = 936001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿奥丁")
		,group = 93600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9360001]
	};
get_skill(936101) -> 
	#skill_data{
		bid = 936101
		,name = ?T("舞动之刃")
		,owner = ?T("圣殿奥丁")
		,group = 93610
		,next_id = 936102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9361001,9361011,9361012]
	};
get_skill(936102) -> 
	#skill_data{
		bid = 936102
		,name = ?T("舞动之刃")
		,owner = ?T("圣殿奥丁")
		,group = 93610
		,next_id = 936103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9361002,9361013,9361014]
	};
get_skill(936103) -> 
	#skill_data{
		bid = 936103
		,name = ?T("舞动之刃")
		,owner = ?T("圣殿奥丁")
		,group = 93610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9361003,9361015,9361016]
	};
get_skill(936201) -> 
	#skill_data{
		bid = 936201
		,name = ?T("至高御守")
		,owner = ?T("圣殿奥丁")
		,group = 93620
		,next_id = 936202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,150},{def_per,50}]
	};
get_skill(936202) -> 
	#skill_data{
		bid = 936202
		,name = ?T("至高御守")
		,owner = ?T("圣殿奥丁")
		,group = 93620
		,next_id = 936936
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,250},{def_per,100}]
	};
get_skill(936936) -> 
	#skill_data{
		bid = 936936
		,name = ?T("至高御守")
		,owner = ?T("圣殿奥丁")
		,group = 93620
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,350},{dodge_rate,50},{def_per,150}]
	};
get_skill(936301) -> 
	#skill_data{
		bid = 936301
		,name = ?T("正义风暴")
		,owner = ?T("圣殿奥丁")
		,group = 93630
		,next_id = 936302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9363001,9363011]
	};
get_skill(936302) -> 
	#skill_data{
		bid = 936302
		,name = ?T("正义风暴")
		,owner = ?T("圣殿奥丁")
		,group = 93630
		,next_id = 936303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9363002,9363012]
	};
get_skill(936303) -> 
	#skill_data{
		bid = 936303
		,name = ?T("正义风暴")
		,owner = ?T("圣殿奥丁")
		,group = 93630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9363003,9363013]
	};
get_skill(936401) -> 
	#skill_data{
		bid = 936401
		,name = ?T("神王领域")
		,owner = ?T("圣殿奥丁")
		,group = 93640
		,next_id = 936402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [9364001]
	};
get_skill(936402) -> 
	#skill_data{
		bid = 936402
		,name = ?T("神王领域")
		,owner = ?T("圣殿奥丁")
		,group = 93640
		,next_id = 936403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [9364003,9364004]
	};
get_skill(936403) -> 
	#skill_data{
		bid = 936403
		,name = ?T("神王领域")
		,owner = ?T("圣殿奥丁")
		,group = 93640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [9364005,9364006]
	};
get_skill(936501) -> 
	#skill_data{
		bid = 936501
		,name = ?T("免控")
		,owner = ?T("圣殿奥丁")
		,group = 93650
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9365001]
	};
get_skill(936601) -> 
	#skill_data{
		bid = 936601
		,name = ?T("真·神王领域")
		,owner = ?T("圣殿奥丁")
		,group = 93660
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9366001]
	};
get_skill(936901) -> 
	#skill_data{
		bid = 936901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿奥丁")
		,group = 93690
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(936902) -> 
	#skill_data{
		bid = 936902
		,name = ?T("绝对控制")
		,owner = ?T("圣殿奥丁")
		,group = 93690
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(936903) -> 
	#skill_data{
		bid = 936903
		,name = ?T("真·神王领域")
		,owner = ?T("圣殿奥丁")
		,group = 93690
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(937001) -> 
	#skill_data{
		bid = 937001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿宙斯")
		,group = 93700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9370001]
	};
get_skill(937101) -> 
	#skill_data{
		bid = 937101
		,name = ?T("雷电场")
		,owner = ?T("圣殿宙斯")
		,group = 93710
		,next_id = 937102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9371001]
	};
get_skill(937102) -> 
	#skill_data{
		bid = 937102
		,name = ?T("雷电场")
		,owner = ?T("圣殿宙斯")
		,group = 93710
		,next_id = 937103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9371002]
	};
get_skill(937103) -> 
	#skill_data{
		bid = 937103
		,name = ?T("雷电场")
		,owner = ?T("圣殿宙斯")
		,group = 93710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9371003]
	};
get_skill(937201) -> 
	#skill_data{
		bid = 937201
		,name = ?T("主神意志")
		,owner = ?T("圣殿宙斯")
		,group = 93720
		,next_id = 937202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,10}]
	};
get_skill(937202) -> 
	#skill_data{
		bid = 937202
		,name = ?T("主神意志")
		,owner = ?T("圣殿宙斯")
		,group = 93720
		,next_id = 937203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,20}]
	};
get_skill(937203) -> 
	#skill_data{
		bid = 937203
		,name = ?T("主神意志")
		,owner = ?T("圣殿宙斯")
		,group = 93720
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{speed,30}]
	};
get_skill(937301) -> 
	#skill_data{
		bid = 937301
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93730
		,next_id = 937302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373001,9373101]
	};
get_skill(937302) -> 
	#skill_data{
		bid = 937302
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93730
		,next_id = 937303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373002,9373102]
	};
get_skill(937303) -> 
	#skill_data{
		bid = 937303
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373003,9373103,9373203]
	};
get_skill(937311) -> 
	#skill_data{
		bid = 937311
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93731
		,next_id = 937312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373001,9373101,9374001]
	};
get_skill(937312) -> 
	#skill_data{
		bid = 937312
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93731
		,next_id = 937313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373002,9373102,9374001]
	};
get_skill(937313) -> 
	#skill_data{
		bid = 937313
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93731
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373003,9373103,9373203,9374001]
	};
get_skill(937321) -> 
	#skill_data{
		bid = 937321
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93732
		,next_id = 937322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373001,9373101,9374002]
	};
get_skill(937322) -> 
	#skill_data{
		bid = 937322
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93732
		,next_id = 937323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373002,9373102,9374002]
	};
get_skill(937323) -> 
	#skill_data{
		bid = 937323
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93732
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373003,9373103,9373203,9374002]
	};
get_skill(937331) -> 
	#skill_data{
		bid = 937331
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93733
		,next_id = 937332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373001,9373101,9374003]
	};
get_skill(937332) -> 
	#skill_data{
		bid = 937332
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93733
		,next_id = 937333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373002,9373102,9374003]
	};
get_skill(937333) -> 
	#skill_data{
		bid = 937333
		,name = ?T("闪电风暴")
		,owner = ?T("圣殿宙斯")
		,group = 93733
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9373003,9373103,9373203,9374003]
	};
get_skill(937401) -> 
	#skill_data{
		bid = 937401
		,name = ?T("神罚之雷")
		,owner = ?T("圣殿宙斯")
		,group = 93740
		,next_id = 937402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93730,93731}]
	};
get_skill(937402) -> 
	#skill_data{
		bid = 937402
		,name = ?T("神罚之雷")
		,owner = ?T("圣殿宙斯")
		,group = 93740
		,next_id = 937403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93730,93732}]
	};
get_skill(937403) -> 
	#skill_data{
		bid = 937403
		,name = ?T("神罚之雷")
		,owner = ?T("圣殿宙斯")
		,group = 93740
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93730,93733}]
	};
get_skill(700601) -> 
	#skill_data{
		bid = 700601
		,name = ?T("感电")
		,owner = ?T("通用被动")
		,group = 70060
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7006001]
		,power = 3500
	};
get_skill(937901) -> 
	#skill_data{
		bid = 937901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿宙斯")
		,group = 93790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(937902) -> 
	#skill_data{
		bid = 937902
		,name = ?T("感电强化")
		,owner = ?T("圣殿宙斯")
		,group = 93790
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(937903) -> 
	#skill_data{
		bid = 937903
		,name = ?T("雷电之力")
		,owner = ?T("圣殿宙斯")
		,group = 93790
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(938001) -> 
	#skill_data{
		bid = 938001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9380001]
	};
get_skill(938011) -> 
	#skill_data{
		bid = 938011
		,name = ?T("普通攻击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93801
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9380001,9384001]
	};
get_skill(938021) -> 
	#skill_data{
		bid = 938021
		,name = ?T("普通攻击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93802
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9380001,9384002]
	};
get_skill(938031) -> 
	#skill_data{
		bid = 938031
		,name = ?T("普通攻击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93803
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9380001,9384003]
	};
get_skill(938101) -> 
	#skill_data{
		bid = 938101
		,name = ?T("幻光轰击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93810
		,next_id = 938102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9381001]
	};
get_skill(938102) -> 
	#skill_data{
		bid = 938102
		,name = ?T("幻光轰击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93810
		,next_id = 938103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9381002]
	};
get_skill(938103) -> 
	#skill_data{
		bid = 938103
		,name = ?T("幻光轰击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93810
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9381003]
	};
get_skill(938201) -> 
	#skill_data{
		bid = 938201
		,name = ?T("戒律之力")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93820
		,next_id = 938202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,150},{atk_per,50},{speed,10}]
	};
get_skill(938202) -> 
	#skill_data{
		bid = 938202
		,name = ?T("戒律之力")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93820
		,next_id = 938203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,250},{atk_per,100},{speed,20}]
	};
get_skill(938203) -> 
	#skill_data{
		bid = 938203
		,name = ?T("戒律之力")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93820
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,350},{atk_per,150},{speed,30}]
	};
get_skill(938301) -> 
	#skill_data{
		bid = 938301
		,name = ?T("鼓舞")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93830
		,next_id = 938302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9383001,9383101]
	};
get_skill(938302) -> 
	#skill_data{
		bid = 938302
		,name = ?T("鼓舞")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93830
		,next_id = 938303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9383002,9383102]
	};
get_skill(938303) -> 
	#skill_data{
		bid = 938303
		,name = ?T("鼓舞")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93830
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9383003,9383103]
	};
get_skill(938401) -> 
	#skill_data{
		bid = 938401
		,name = ?T("惩击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93840
		,next_id = 938402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93800,93801}]
	};
get_skill(938402) -> 
	#skill_data{
		bid = 938402
		,name = ?T("惩击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93840
		,next_id = 938403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93800,93802}]
	};
get_skill(938403) -> 
	#skill_data{
		bid = 938403
		,name = ?T("惩击")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93840
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{93800,93803}]
	};
get_skill(938901) -> 
	#skill_data{
		bid = 938901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93890
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(938902) -> 
	#skill_data{
		bid = 938902
		,name = ?T("幻光轰击强化")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93890
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(938903) -> 
	#skill_data{
		bid = 938903
		,name = ?T("鼓舞强化")
		,owner = ?T("圣殿艾蕾莉亚")
		,group = 93890
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(939001) -> 
	#skill_data{
		bid = 939001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿亚巴顿")
		,group = 93900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9390001]
	};
get_skill(939101) -> 
	#skill_data{
		bid = 939101
		,name = ?T("亡灵斩")
		,owner = ?T("圣殿亚巴顿")
		,group = 93910
		,next_id = 939102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9391001]
	};
get_skill(939102) -> 
	#skill_data{
		bid = 939102
		,name = ?T("亡灵斩")
		,owner = ?T("圣殿亚巴顿")
		,group = 93910
		,next_id = 939103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9391002]
	};
get_skill(939103) -> 
	#skill_data{
		bid = 939103
		,name = ?T("亡灵斩")
		,owner = ?T("圣殿亚巴顿")
		,group = 93910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9391003,9391101]
	};
get_skill(939191) -> 
	#skill_data{
		bid = 939191
		,name = ?T("亡灵邪躯")
		,owner = ?T("圣殿亚巴顿")
		,group = 93919
		,next_id = 939192
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{def_per,100},{res,100}]
	};
get_skill(939192) -> 
	#skill_data{
		bid = 939192
		,name = ?T("亡灵邪躯")
		,owner = ?T("圣殿亚巴顿")
		,group = 93919
		,next_id = 939193
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{def_per,150},{res,150}]
	};
get_skill(939193) -> 
	#skill_data{
		bid = 939193
		,name = ?T("亡灵邪躯")
		,owner = ?T("圣殿亚巴顿")
		,group = 93919
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{def_per,200},{res,200}]
	};
get_skill(939301) -> 
	#skill_data{
		bid = 939301
		,name = ?T("亡灵冲击")
		,owner = ?T("圣殿亚巴顿")
		,group = 93930
		,next_id = 939302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9393001]
	};
get_skill(939302) -> 
	#skill_data{
		bid = 939302
		,name = ?T("亡灵冲击")
		,owner = ?T("圣殿亚巴顿")
		,group = 93930
		,next_id = 939303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9393002,9393011]
	};
get_skill(939303) -> 
	#skill_data{
		bid = 939303
		,name = ?T("亡灵冲击")
		,owner = ?T("圣殿亚巴顿")
		,group = 93930
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9393003,9393012]
	};
get_skill(939401) -> 
	#skill_data{
		bid = 939401
		,name = ?T("诅咒之身")
		,owner = ?T("圣殿亚巴顿")
		,group = 93940
		,next_id = 939402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9394001]
	};
get_skill(939402) -> 
	#skill_data{
		bid = 939402
		,name = ?T("诅咒之身")
		,owner = ?T("圣殿亚巴顿")
		,group = 93940
		,next_id = 939403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9394002]
	};
get_skill(939403) -> 
	#skill_data{
		bid = 939403
		,name = ?T("诅咒之身")
		,owner = ?T("圣殿亚巴顿")
		,group = 93940
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9394003]
	};
get_skill(939501) -> 
	#skill_data{
		bid = 939501
		,name = ?T("真·亡灵邪躯")
		,owner = ?T("圣殿亚巴顿")
		,group = 93950
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_ally_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9395001]
	};
get_skill(939901) -> 
	#skill_data{
		bid = 939901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿亚巴顿")
		,group = 93990
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(939902) -> 
	#skill_data{
		bid = 939902
		,name = ?T("真·亡灵邪躯")
		,owner = ?T("圣殿亚巴顿")
		,group = 93990
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(939903) -> 
	#skill_data{
		bid = 939903
		,name = ?T("亡灵斩强化")
		,owner = ?T("圣殿亚巴顿")
		,group = 93990
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(940001) -> 
	#skill_data{
		bid = 940001
		,name = ?T("普通攻击")
		,owner = ?T("圣殿潘多拉")
		,group = 94000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9400001]
	};
get_skill(940101) -> 
	#skill_data{
		bid = 940101
		,name = ?T("幽冥渡鸦")
		,owner = ?T("圣殿潘多拉")
		,group = 94010
		,next_id = 940102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9401001,9401101]
	};
get_skill(940102) -> 
	#skill_data{
		bid = 940102
		,name = ?T("幽冥渡鸦")
		,owner = ?T("圣殿潘多拉")
		,group = 94010
		,next_id = 940103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9401002,9401102]
	};
get_skill(940103) -> 
	#skill_data{
		bid = 940103
		,name = ?T("幽冥渡鸦")
		,owner = ?T("圣殿潘多拉")
		,group = 94010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9401003,9401103]
	};
get_skill(940201) -> 
	#skill_data{
		bid = 940201
		,name = ?T("灾厄化身")
		,owner = ?T("圣殿潘多拉")
		,group = 94020
		,next_id = 940202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,5}]
	};
get_skill(940202) -> 
	#skill_data{
		bid = 940202
		,name = ?T("灾厄化身")
		,owner = ?T("圣殿潘多拉")
		,group = 94020
		,next_id = 940203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{speed,10}]
	};
get_skill(940203) -> 
	#skill_data{
		bid = 940203
		,name = ?T("灾厄化身")
		,owner = ?T("圣殿潘多拉")
		,group = 94020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{atk_per,200},{speed,15}]
	};
get_skill(940301) -> 
	#skill_data{
		bid = 940301
		,name = ?T("潘多拉魔盒")
		,owner = ?T("圣殿潘多拉")
		,group = 94030
		,next_id = 940302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9403001]
	};
get_skill(940302) -> 
	#skill_data{
		bid = 940302
		,name = ?T("潘多拉魔盒")
		,owner = ?T("圣殿潘多拉")
		,group = 94030
		,next_id = 940303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9403002]
	};
get_skill(940303) -> 
	#skill_data{
		bid = 940303
		,name = ?T("潘多拉魔盒")
		,owner = ?T("圣殿潘多拉")
		,group = 94030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9403003]
	};
get_skill(940401) -> 
	#skill_data{
		bid = 940401
		,name = ?T("梦魇")
		,owner = ?T("圣殿潘多拉")
		,group = 94040
		,next_id = 940402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9404001]
	};
get_skill(940402) -> 
	#skill_data{
		bid = 940402
		,name = ?T("梦魇")
		,owner = ?T("圣殿潘多拉")
		,group = 94040
		,next_id = 940403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9404002]
	};
get_skill(940403) -> 
	#skill_data{
		bid = 940403
		,name = ?T("梦魇")
		,owner = ?T("圣殿潘多拉")
		,group = 94040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9404003]
	};
get_skill(940501) -> 
	#skill_data{
		bid = 940501
		,name = ?T("真·灾厄化身")
		,owner = ?T("圣殿潘多拉")
		,group = 94050
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9405001]
	};
get_skill(940901) -> 
	#skill_data{
		bid = 940901
		,name = ?T("圣殿威压")
		,owner = ?T("圣殿潘多拉")
		,group = 94090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(940902) -> 
	#skill_data{
		bid = 940902
		,name = ?T("魔盒强化")
		,owner = ?T("圣殿潘多拉")
		,group = 94090
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(940903) -> 
	#skill_data{
		bid = 940903
		,name = ?T("真·灾厄化身")
		,owner = ?T("圣殿潘多拉")
		,group = 94090
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(941001) -> 
	#skill_data{
		bid = 941001
		,name = ?T("普通攻击")
		,owner = ?T("哈迪斯")
		,group = 94100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9410001]
	};
get_skill(941101) -> 
	#skill_data{
		bid = 941101
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 94110
		,next_id = 941102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9411001]
	};
get_skill(941102) -> 
	#skill_data{
		bid = 941102
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 94110
		,next_id = 941103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9411002]
	};
get_skill(941103) -> 
	#skill_data{
		bid = 941103
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 94110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9411003]
	};
get_skill(941201) -> 
	#skill_data{
		bid = 941201
		,name = ?T("冥王意志")
		,owner = ?T("哈迪斯")
		,group = 94120
		,next_id = 941202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{crit_rate,50}]
	};
get_skill(941202) -> 
	#skill_data{
		bid = 941202
		,name = ?T("冥王意志")
		,owner = ?T("哈迪斯")
		,group = 94120
		,next_id = 941203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{crit_rate,100}]
	};
get_skill(941203) -> 
	#skill_data{
		bid = 941203
		,name = ?T("冥王意志")
		,owner = ?T("哈迪斯")
		,group = 94120
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{atk_per,200},{crit_rate,150}]
	};
get_skill(941301) -> 
	#skill_data{
		bid = 941301
		,name = ?T("灵魂挽歌")
		,owner = ?T("哈迪斯")
		,group = 94130
		,next_id = 941302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9413001,9413101,9413201]
	};
get_skill(941302) -> 
	#skill_data{
		bid = 941302
		,name = ?T("灵魂挽歌")
		,owner = ?T("哈迪斯")
		,group = 94130
		,next_id = 941303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9413002,9413102,9413201]
	};
get_skill(941303) -> 
	#skill_data{
		bid = 941303
		,name = ?T("灵魂挽歌")
		,owner = ?T("哈迪斯")
		,group = 94130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9413003,9413103,9413201,9413301]
	};
get_skill(941401) -> 
	#skill_data{
		bid = 941401
		,name = ?T("幽冥主宰")
		,owner = ?T("哈迪斯")
		,group = 94140
		,next_id = 941402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_other_dead_once
		,target = self
		,count = 1
		,effect_list = [9414001]
		,priority = 1
	};
get_skill(941402) -> 
	#skill_data{
		bid = 941402
		,name = ?T("幽冥主宰")
		,owner = ?T("哈迪斯")
		,group = 94140
		,next_id = 941403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_other_dead_once
		,target = self
		,count = 1
		,effect_list = [9414002]
		,priority = 1
	};
get_skill(941403) -> 
	#skill_data{
		bid = 941403
		,name = ?T("幽冥主宰")
		,owner = ?T("哈迪斯")
		,group = 94140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_other_dead_once
		,target = self
		,count = 1
		,effect_list = [9414003]
		,priority = 1
	};
get_skill(942001) -> 
	#skill_data{
		bid = 942001
		,name = ?T("普通攻击")
		,owner = ?T("酒神")
		,group = 94200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9420001]
	};
get_skill(942101) -> 
	#skill_data{
		bid = 942101
		,name = ?T("沉醉醇酒")
		,owner = ?T("酒神")
		,group = 94210
		,next_id = 942102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [9421001,9421011,9421021]
	};
get_skill(942102) -> 
	#skill_data{
		bid = 942102
		,name = ?T("沉醉醇酒")
		,owner = ?T("酒神")
		,group = 94210
		,next_id = 942103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [9421002,9421012,9421022]
	};
get_skill(942103) -> 
	#skill_data{
		bid = 942103
		,name = ?T("沉醉醇酒")
		,owner = ?T("酒神")
		,group = 94210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [9421003,9421013,9421023]
	};
get_skill(942201) -> 
	#skill_data{
		bid = 942201
		,name = ?T("酒神祝福")
		,owner = ?T("酒神")
		,group = 94220
		,next_id = 942202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100}]
	};
get_skill(942202) -> 
	#skill_data{
		bid = 942202
		,name = ?T("酒神祝福")
		,owner = ?T("酒神")
		,group = 94220
		,next_id = 942203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{cure,50}]
	};
get_skill(942203) -> 
	#skill_data{
		bid = 942203
		,name = ?T("酒神祝福")
		,owner = ?T("酒神")
		,group = 94220
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{atk_per,200},{cure,100}]
	};
get_skill(942301) -> 
	#skill_data{
		bid = 942301
		,name = ?T("圣酿恩赐")
		,owner = ?T("酒神")
		,group = 94230
		,next_id = 942302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9423001,9423011]
	};
get_skill(942302) -> 
	#skill_data{
		bid = 942302
		,name = ?T("圣酿恩赐")
		,owner = ?T("酒神")
		,group = 94230
		,next_id = 942303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9423002,9423012]
	};
get_skill(942303) -> 
	#skill_data{
		bid = 942303
		,name = ?T("圣酿恩赐")
		,owner = ?T("酒神")
		,group = 94230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9423003,9423013]
	};
get_skill(942401) -> 
	#skill_data{
		bid = 942401
		,name = ?T("秘酒涟漪")
		,owner = ?T("酒神")
		,group = 94240
		,next_id = 942402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9424001]
	};
get_skill(942402) -> 
	#skill_data{
		bid = 942402
		,name = ?T("秘酒涟漪")
		,owner = ?T("酒神")
		,group = 94240
		,next_id = 942403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9424002]
	};
get_skill(942403) -> 
	#skill_data{
		bid = 942403
		,name = ?T("秘酒涟漪")
		,owner = ?T("酒神")
		,group = 94240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9424003]
	};
get_skill(942901) -> 
	#skill_data{
		bid = 942901
		,name = ?T("跑打动作")
		,owner = ?T("酒神")
		,group = 94290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9429001]
	};
get_skill(943001) -> 
	#skill_data{
		bid = 943001
		,name = ?T("普通攻击")
		,owner = ?T("耶梦加得（展示）")
		,group = 94300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9430001]
	};
get_skill(943101) -> 
	#skill_data{
		bid = 943101
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得（展示）")
		,group = 94310
		,next_id = 943102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9431001,9431021]
	};
get_skill(943102) -> 
	#skill_data{
		bid = 943102
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得（展示）")
		,group = 94310
		,next_id = 943103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9431002,9431022]
	};
get_skill(943103) -> 
	#skill_data{
		bid = 943103
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得（展示）")
		,group = 94310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9431003,9431023]
	};
get_skill(943201) -> 
	#skill_data{
		bid = 943201
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得（展示）")
		,group = 94320
		,next_id = 943202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,5}]
	};
get_skill(943202) -> 
	#skill_data{
		bid = 943202
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得（展示）")
		,group = 94320
		,next_id = 943203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,10}]
	};
get_skill(943203) -> 
	#skill_data{
		bid = 943203
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得（展示）")
		,group = 94320
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{speed,15}]
	};
get_skill(943301) -> 
	#skill_data{
		bid = 943301
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得（展示）")
		,group = 94330
		,next_id = 943302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9433001,9433011,9433021]
	};
get_skill(943302) -> 
	#skill_data{
		bid = 943302
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得（展示）")
		,group = 94330
		,next_id = 943303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9433002,9433012,9433022]
	};
get_skill(943303) -> 
	#skill_data{
		bid = 943303
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得（展示）")
		,group = 94330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9433003,9433013,9433023]
	};
get_skill(943401) -> 
	#skill_data{
		bid = 943401
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得（展示）")
		,group = 94340
		,next_id = 943402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9434001,9434011]
	};
get_skill(943402) -> 
	#skill_data{
		bid = 943402
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得（展示）")
		,group = 94340
		,next_id = 943403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9434002,9434012]
	};
get_skill(943403) -> 
	#skill_data{
		bid = 943403
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得（展示）")
		,group = 94340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9434003,9434013]
	};
get_skill(943501) -> 
	#skill_data{
		bid = 943501
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得（展示）")
		,group = 94350
		,next_id = 943502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9435001]
	};
get_skill(943502) -> 
	#skill_data{
		bid = 943502
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得（展示）")
		,group = 94350
		,next_id = 943503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9435002]
	};
get_skill(943503) -> 
	#skill_data{
		bid = 943503
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得（展示）")
		,group = 94350
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9435003]
	};
get_skill(944001) -> 
	#skill_data{
		bid = 944001
		,name = ?T("普通攻击")
		,owner = ?T("维纳斯（展示）")
		,group = 94400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9440001]
	};
get_skill(944101) -> 
	#skill_data{
		bid = 944101
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯（展示）")
		,group = 94410
		,next_id = 944102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9441001,9441011,9441021]
	};
get_skill(944102) -> 
	#skill_data{
		bid = 944102
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯（展示）")
		,group = 94410
		,next_id = 944103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9441002,9441012,9441022]
	};
get_skill(944103) -> 
	#skill_data{
		bid = 944103
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯（展示）")
		,group = 94410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9441003,9441013,9441023]
	};
get_skill(944201) -> 
	#skill_data{
		bid = 944201
		,name = ?T("圣赐女神")
		,owner = ?T("维纳斯（展示）")
		,group = 94420
		,next_id = 944202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(944202) -> 
	#skill_data{
		bid = 944202
		,name = ?T("圣赐女神")
		,owner = ?T("维纳斯（展示）")
		,group = 94420
		,next_id = 944203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(944203) -> 
	#skill_data{
		bid = 944203
		,name = ?T("圣赐女神")
		,owner = ?T("维纳斯（展示）")
		,group = 94420
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{crit_rate,150}]
	};
get_skill(944301) -> 
	#skill_data{
		bid = 944301
		,name = ?T("绚蝶天籁")
		,owner = ?T("维纳斯（展示）")
		,group = 94430
		,next_id = 944302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9443011,9443021]
	};
get_skill(944302) -> 
	#skill_data{
		bid = 944302
		,name = ?T("绚蝶天籁")
		,owner = ?T("维纳斯（展示）")
		,group = 94430
		,next_id = 944303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9443012,9443022]
	};
get_skill(944303) -> 
	#skill_data{
		bid = 944303
		,name = ?T("绚蝶天籁")
		,owner = ?T("维纳斯（展示）")
		,group = 94430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9443013,9443023]
	};
get_skill(944401) -> 
	#skill_data{
		bid = 944401
		,name = ?T("光之和弦")
		,owner = ?T("维纳斯（展示）")
		,group = 94440
		,next_id = 944402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9444011,9444021]
	};
get_skill(944402) -> 
	#skill_data{
		bid = 944402
		,name = ?T("光之和弦")
		,owner = ?T("维纳斯（展示）")
		,group = 94440
		,next_id = 944403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9444012,9444022]
	};
get_skill(944403) -> 
	#skill_data{
		bid = 944403
		,name = ?T("光之和弦")
		,owner = ?T("维纳斯（展示）")
		,group = 94440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9444013,9444023]
	};
get_skill(944901) -> 
	#skill_data{
		bid = 944901
		,name = ?T("跑打动作")
		,owner = ?T("维纳斯（展示）")
		,group = 94490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(945001) -> 
	#skill_data{
		bid = 945001
		,name = ?T("普通攻击")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9450001]
	};
get_skill(945101) -> 
	#skill_data{
		bid = 945101
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94510
		,next_id = 945102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9451001,9451011,9451021]
	};
get_skill(945102) -> 
	#skill_data{
		bid = 945102
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94510
		,next_id = 945103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9451002,9451012,9451021]
	};
get_skill(945103) -> 
	#skill_data{
		bid = 945103
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9451003,9451013,9451021]
	};
get_skill(945201) -> 
	#skill_data{
		bid = 945201
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94520
		,next_id = 945202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,100}]
	};
get_skill(945202) -> 
	#skill_data{
		bid = 945202
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94520
		,next_id = 945203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{crit_rate,150}]
	};
get_skill(945203) -> 
	#skill_data{
		bid = 945203
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94520
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{crit_rate,200}]
	};
get_skill(945301) -> 
	#skill_data{
		bid = 945301
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94530
		,next_id = 945302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9453001,9453011,9453021]
	};
get_skill(945302) -> 
	#skill_data{
		bid = 945302
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94530
		,next_id = 945303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9453002,9453012,9453022]
	};
get_skill(945303) -> 
	#skill_data{
		bid = 945303
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94530
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9453003,9453013,9453023]
	};
get_skill(945401) -> 
	#skill_data{
		bid = 945401
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94540
		,next_id = 945402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [9454001,9454011]
	};
get_skill(945402) -> 
	#skill_data{
		bid = 945402
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94540
		,next_id = 945403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [9454002,9454012]
	};
get_skill(945403) -> 
	#skill_data{
		bid = 945403
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94540
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [9454003,9454013]
	};
get_skill(945901) -> 
	#skill_data{
		bid = 945901
		,name = ?T("假战斗普攻")
		,owner = ?T("斯芬克斯（展示）")
		,group = 94590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9459001]
	};
get_skill(950001) -> 
	#skill_data{
		bid = 950001
		,name = ?T("封印免疫")
		,owner = ?T("通用被动")
		,group = 95000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9500001]
	};
get_skill(950101) -> 
	#skill_data{
		bid = 950101
		,name = ?T("攻击提升")
		,owner = ?T("通用被动")
		,group = 95010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9500101]
	};
get_skill(951001) -> 
	#skill_data{
		bid = 951001
		,name = ?T("普通攻击")
		,owner = ?T("冰霜巨龙")
		,group = 95100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2260001]
	};
get_skill(951101) -> 
	#skill_data{
		bid = 951101
		,name = ?T("冷锋冲击")
		,owner = ?T("冰霜巨龙")
		,group = 95110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9511001]
	};
get_skill(951111) -> 
	#skill_data{
		bid = 951111
		,name = ?T("冷锋冲击")
		,owner = ?T("冰霜巨龙")
		,group = 95111
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9511101]
	};
get_skill(951201) -> 
	#skill_data{
		bid = 951201
		,name = ?T("寒霜龙息")
		,owner = ?T("冰霜巨龙")
		,group = 95120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9512001]
	};
get_skill(951211) -> 
	#skill_data{
		bid = 951211
		,name = ?T("寒霜龙息")
		,owner = ?T("冰霜巨龙")
		,group = 95121
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9512101]
	};
get_skill(951301) -> 
	#skill_data{
		bid = 951301
		,name = ?T("极寒气息")
		,owner = ?T("冰霜巨龙")
		,group = 95130
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9513001]
	};
get_skill(951401) -> 
	#skill_data{
		bid = 951401
		,name = ?T("寒霜爆发")
		,owner = ?T("冰霜巨龙")
		,group = 95140
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [10]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9514001,9514011]
	};
get_skill(951801) -> 
	#skill_data{
		bid = 951801
		,name = ?T("变身还原")
		,owner = ?T("冰霜巨龙")
		,group = 95180
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [9514091]
	};
get_skill(952001) -> 
	#skill_data{
		bid = 952001
		,name = ?T("普通攻击")
		,owner = ?T("火焰领主")
		,group = 95200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9520001]
	};
get_skill(952101) -> 
	#skill_data{
		bid = 952101
		,name = ?T("熔岩爆裂")
		,owner = ?T("火焰领主")
		,group = 95210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9521001]
	};
get_skill(952111) -> 
	#skill_data{
		bid = 952111
		,name = ?T("熔岩爆裂")
		,owner = ?T("火焰领主")
		,group = 95211
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9521101]
	};
get_skill(952201) -> 
	#skill_data{
		bid = 952201
		,name = ?T("焚世烈焰")
		,owner = ?T("火焰领主")
		,group = 95220
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9522001,9522011]
	};
get_skill(952211) -> 
	#skill_data{
		bid = 952211
		,name = ?T("焚世烈焰")
		,owner = ?T("火焰领主")
		,group = 95221
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9522101,9522111]
	};
get_skill(952301) -> 
	#skill_data{
		bid = 952301
		,name = ?T("烈焰掌控")
		,owner = ?T("火焰领主")
		,group = 95230
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9523001]
	};
get_skill(952401) -> 
	#skill_data{
		bid = 952401
		,name = ?T("熔炎爆发")
		,owner = ?T("火焰领主")
		,group = 95240
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [10]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9524001,9524011]
	};
get_skill(952801) -> 
	#skill_data{
		bid = 952801
		,name = ?T("变身还原")
		,owner = ?T("火焰领主")
		,group = 95280
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [9524091]
	};
get_skill(953001) -> 
	#skill_data{
		bid = 953001
		,name = ?T("普通攻击")
		,owner = ?T("被遗忘者")
		,group = 95300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9530001]
	};
get_skill(953101) -> 
	#skill_data{
		bid = 953101
		,name = ?T("石化射线")
		,owner = ?T("被遗忘者")
		,group = 95310
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [9531001,9531011,9531021]
	};
get_skill(953111) -> 
	#skill_data{
		bid = 953111
		,name = ?T("石化射线")
		,owner = ?T("被遗忘者")
		,group = 95311
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [9531101,9531111,9531121]
	};
get_skill(953201) -> 
	#skill_data{
		bid = 953201
		,name = ?T("蛇之信")
		,owner = ?T("被遗忘者")
		,group = 95320
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9532001,9532011]
	};
get_skill(953211) -> 
	#skill_data{
		bid = 953211
		,name = ?T("蛇之信")
		,owner = ?T("被遗忘者")
		,group = 95321
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9532101,9532111]
	};
get_skill(953301) -> 
	#skill_data{
		bid = 953301
		,name = ?T("致命蛇毒")
		,owner = ?T("被遗忘者")
		,group = 95330
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9533001]
	};
get_skill(953401) -> 
	#skill_data{
		bid = 953401
		,name = ?T("蛇妖爆发")
		,owner = ?T("被遗忘者")
		,group = 95340
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [10]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9534001,9534011]
	};
get_skill(953801) -> 
	#skill_data{
		bid = 953801
		,name = ?T("变身还原")
		,owner = ?T("被遗忘者")
		,group = 95380
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [9534091]
	};
get_skill(954001) -> 
	#skill_data{
		bid = 954001
		,name = ?T("普通攻击")
		,owner = ?T("雷鸣之主")
		,group = 95400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9540001]
	};
get_skill(954101) -> 
	#skill_data{
		bid = 954101
		,name = ?T("雷电场")
		,owner = ?T("雷鸣之主")
		,group = 95410
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9541001]
	};
get_skill(954111) -> 
	#skill_data{
		bid = 954111
		,name = ?T("雷电场")
		,owner = ?T("雷鸣之主")
		,group = 95411
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9541101]
	};
get_skill(954201) -> 
	#skill_data{
		bid = 954201
		,name = ?T("闪电风暴")
		,owner = ?T("雷鸣之主")
		,group = 95420
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9542001,9542011,9542021,9543001]
	};
get_skill(954211) -> 
	#skill_data{
		bid = 954211
		,name = ?T("闪电风暴")
		,owner = ?T("雷鸣之主")
		,group = 95421
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9542101,9542111,9542121,9543001]
	};
get_skill(954301) -> 
	#skill_data{
		bid = 954301
		,name = ?T("神罚之雷")
		,owner = ?T("雷鸣之主")
		,group = 95430
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(954401) -> 
	#skill_data{
		bid = 954401
		,name = ?T("神力爆发")
		,owner = ?T("雷鸣之主")
		,group = 95440
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [10]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9544001,9544011]
	};
get_skill(954801) -> 
	#skill_data{
		bid = 954801
		,name = ?T("变身还原")
		,owner = ?T("雷鸣之主")
		,group = 95480
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [9544091]
	};
get_skill(955001) -> 
	#skill_data{
		bid = 955001
		,name = ?T("普通攻击")
		,owner = ?T("亡魂之主")
		,group = 95500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9550001]
	};
get_skill(955101) -> 
	#skill_data{
		bid = 955101
		,name = ?T("噩魂风暴")
		,owner = ?T("亡魂之主")
		,group = 95510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9551001,9551011]
	};
get_skill(955111) -> 
	#skill_data{
		bid = 955111
		,name = ?T("噩魂风暴")
		,owner = ?T("亡魂之主")
		,group = 95511
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9551101,9551111]
	};
get_skill(955201) -> 
	#skill_data{
		bid = 955201
		,name = ?T("湮灭巨镰")
		,owner = ?T("亡魂之主")
		,group = 95520
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9552001,9552011]
	};
get_skill(955211) -> 
	#skill_data{
		bid = 955211
		,name = ?T("湮灭巨镰")
		,owner = ?T("亡魂之主")
		,group = 95521
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9552101,9552111]
	};
get_skill(955301) -> 
	#skill_data{
		bid = 955301
		,name = ?T("死亡追踪")
		,owner = ?T("亡魂之主")
		,group = 95530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_ally
		,count = 1
		,effect_list = [9553001]
	};
get_skill(955401) -> 
	#skill_data{
		bid = 955401
		,name = ?T("噩魂爆发")
		,owner = ?T("亡魂之主")
		,group = 95540
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,trigger_param = {limit_order, [10]}
		,target = alive_enemy
		,count = 1
		,effect_list = [9554001,9554011]
	};
get_skill(955801) -> 
	#skill_data{
		bid = 955801
		,name = ?T("变身还原")
		,owner = ?T("亡魂之主")
		,group = 95580
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [9554091]
	};
get_skill(961001) -> 
	#skill_data{
		bid = 961001
		,name = ?T("普通攻击")
		,owner = ?T("斯芬克斯")
		,group = 96100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9610001]
	};
get_skill(961101) -> 
	#skill_data{
		bid = 961101
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 96110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9611001,9611011,9611021]
	};
get_skill(961201) -> 
	#skill_data{
		bid = 961201
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯")
		,group = 96120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,100}]
	};
get_skill(961301) -> 
	#skill_data{
		bid = 961301
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯")
		,group = 96130
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9613001,9613011,9613021]
	};
get_skill(961401) -> 
	#skill_data{
		bid = 961401
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯")
		,group = 96140
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [9614001,9614011]
	};
get_skill(962001) -> 
	#skill_data{
		bid = 962001
		,name = ?T("普通攻击")
		,owner = ?T("波塞冬")
		,group = 96200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9620001]
	};
get_skill(962101) -> 
	#skill_data{
		bid = 962101
		,name = ?T("崩裂戟击")
		,owner = ?T("波塞冬")
		,group = 96210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9621001,9621101]
	};
get_skill(962201) -> 
	#skill_data{
		bid = 962201
		,name = ?T("海神之力")
		,owner = ?T("波塞冬")
		,group = 96220
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(962301) -> 
	#skill_data{
		bid = 962301
		,name = ?T("盛怒巨浪")
		,owner = ?T("波塞冬")
		,group = 96230
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9623001]
	};
get_skill(962401) -> 
	#skill_data{
		bid = 962401
		,name = ?T("深海战意")
		,owner = ?T("波塞冬")
		,group = 96240
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [9624001]
	};
get_skill(963001) -> 
	#skill_data{
		bid = 963001
		,name = ?T("普通攻击")
		,owner = ?T("冰霜巨龙")
		,group = 96300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9630001]
	};
get_skill(963101) -> 
	#skill_data{
		bid = 963101
		,name = ?T("冷锋冲击")
		,owner = ?T("冰霜巨龙")
		,group = 96310
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9631001]
	};
get_skill(963201) -> 
	#skill_data{
		bid = 963201
		,name = ?T("巨龙之躯")
		,owner = ?T("冰霜巨龙")
		,group = 96320
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,150},{speed,10}]
	};
get_skill(963301) -> 
	#skill_data{
		bid = 963301
		,name = ?T("寒霜龙息")
		,owner = ?T("冰霜巨龙")
		,group = 96330
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9633001]
	};
get_skill(963401) -> 
	#skill_data{
		bid = 963401
		,name = ?T("极寒气息")
		,owner = ?T("冰霜巨龙")
		,group = 96340
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [9634001]
	};
get_skill(964001) -> 
	#skill_data{
		bid = 964001
		,name = ?T("普通攻击")
		,owner = ?T("瓦尔基里")
		,group = 96400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9640001]
	};
get_skill(964101) -> 
	#skill_data{
		bid = 964101
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 96410
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9641001]
	};
get_skill(964201) -> 
	#skill_data{
		bid = 964201
		,name = ?T("武神决意")
		,owner = ?T("瓦尔基里")
		,group = 96420
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,5}]
	};
get_skill(964301) -> 
	#skill_data{
		bid = 964301
		,name = ?T("英灵斩")
		,owner = ?T("瓦尔基里")
		,group = 96430
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_enemy
		,count = 1
		,effect_list = [9643001,9643301,9643101]
	};
get_skill(964401) -> 
	#skill_data{
		bid = 964401
		,name = ?T("炎魂")
		,owner = ?T("瓦尔基里")
		,group = 96440
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9644001]
	};
get_skill(965001) -> 
	#skill_data{
		bid = 965001
		,name = ?T("普通攻击")
		,owner = ?T("耶梦加得")
		,group = 96500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9650001]
	};
get_skill(965101) -> 
	#skill_data{
		bid = 965101
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得")
		,group = 96510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9651001,9651011,9651021]
	};
get_skill(965201) -> 
	#skill_data{
		bid = 965201
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得")
		,group = 96520
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,5}]
	};
get_skill(965301) -> 
	#skill_data{
		bid = 965301
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 96530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9653001,9653021]
	};
get_skill(965401) -> 
	#skill_data{
		bid = 965401
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得")
		,group = 96540
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [9654001,9654011]
	};
get_skill(965501) -> 
	#skill_data{
		bid = 965501
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得")
		,group = 96550
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9655001]
	};
get_skill(966001) -> 
	#skill_data{
		bid = 966001
		,name = ?T("普通攻击")
		,owner = ?T("少年梅林")
		,group = 96600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9660001]
	};
get_skill(966101) -> 
	#skill_data{
		bid = 966101
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 96610
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9661001]
	};
get_skill(966111) -> 
	#skill_data{
		bid = 966111
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 96611
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [9661101]
	};
get_skill(966201) -> 
	#skill_data{
		bid = 966201
		,name = ?T("魔力领域")
		,owner = ?T("少年梅林")
		,group = 96620
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50},{speed,10}]
	};
get_skill(966301) -> 
	#skill_data{
		bid = 966301
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 96630
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9663001]
	};
get_skill(966311) -> 
	#skill_data{
		bid = 966311
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 96631
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9663101]
	};
get_skill(966401) -> 
	#skill_data{
		bid = 966401
		,name = ?T("反噬强化")
		,owner = ?T("少年梅林")
		,group = 96640
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{96610,96611},{96630,96631}]
	};
get_skill(967001) -> 
	#skill_data{
		bid = 967001
		,name = ?T("普通攻击")
		,owner = ?T("艾蕾莉亚")
		,group = 96700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9670001]
	};
get_skill(967011) -> 
	#skill_data{
		bid = 967011
		,name = ?T("普通攻击")
		,owner = ?T("艾蕾莉亚")
		,group = 96701
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9670001,9674001]
	};
get_skill(967101) -> 
	#skill_data{
		bid = 967101
		,name = ?T("幻光轰击")
		,owner = ?T("艾蕾莉亚")
		,group = 96710
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9671001]
	};
get_skill(967201) -> 
	#skill_data{
		bid = 967201
		,name = ?T("戒律之力")
		,owner = ?T("艾蕾莉亚")
		,group = 96720
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,150},{atk_per,50},{speed,10}]
	};
get_skill(967301) -> 
	#skill_data{
		bid = 967301
		,name = ?T("鼓舞")
		,owner = ?T("艾蕾莉亚")
		,group = 96730
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9673001,9673101]
	};
get_skill(967401) -> 
	#skill_data{
		bid = 967401
		,name = ?T("惩击")
		,owner = ?T("艾蕾莉亚")
		,group = 96740
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{96700,96701}]
	};
get_skill(968001) -> 
	#skill_data{
		bid = 968001
		,name = ?T("普通攻击")
		,owner = ?T("神灵大祭司")
		,group = 96800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9680001]
	};
get_skill(968011) -> 
	#skill_data{
		bid = 968011
		,name = ?T("普通攻击")
		,owner = ?T("神灵大祭司")
		,group = 96801
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9680001,9684001]
	};
get_skill(968101) -> 
	#skill_data{
		bid = 968101
		,name = ?T("灵魂颂歌")
		,owner = ?T("神灵大祭司")
		,group = 96810
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9681001,9681101]
	};
get_skill(968201) -> 
	#skill_data{
		bid = 968201
		,name = ?T("神灵护佑")
		,owner = ?T("神灵大祭司")
		,group = 96820
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,200}]
	};
get_skill(968301) -> 
	#skill_data{
		bid = 968301
		,name = ?T("神圣复活")
		,owner = ?T("神灵大祭司")
		,group = 96830
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9683001]
	};
get_skill(968401) -> 
	#skill_data{
		bid = 968401
		,name = ?T("神之仁")
		,owner = ?T("神灵大祭司")
		,group = 96840
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{96800,96801}]
	};
get_skill(969001) -> 
	#skill_data{
		bid = 969001
		,name = ?T("普通攻击")
		,owner = ?T("潘")
		,group = 96900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9690001]
	};
get_skill(969101) -> 
	#skill_data{
		bid = 969101
		,name = ?T("风之乐章")
		,owner = ?T("潘")
		,group = 96910
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9691001,9691011]
	};
get_skill(969191) -> 
	#skill_data{
		bid = 969191
		,name = ?T("自然祝福")
		,owner = ?T("潘")
		,group = 96919
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100}]
	};
get_skill(969301) -> 
	#skill_data{
		bid = 969301
		,name = ?T("自然赞歌")
		,owner = ?T("潘")
		,group = 96930
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9693001,9693011]
	};
get_skill(969401) -> 
	#skill_data{
		bid = 969401
		,name = ?T("森林印记")
		,owner = ?T("潘")
		,group = 96940
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [9694001]
	};
get_skill(970001) -> 
	#skill_data{
		bid = 970001
		,name = ?T("普通攻击")
		,owner = ?T("冰雪女王")
		,group = 97000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9700001]
	};
get_skill(970101) -> 
	#skill_data{
		bid = 970101
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 97010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9701001]
	};
get_skill(970201) -> 
	#skill_data{
		bid = 970201
		,name = ?T("魔法智慧")
		,owner = ?T("冰雪女王")
		,group = 97020
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(970301) -> 
	#skill_data{
		bid = 970301
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 97030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9703001]
	};
get_skill(970401) -> 
	#skill_data{
		bid = 970401
		,name = ?T("绝对零度")
		,owner = ?T("冰雪女王")
		,group = 97040
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin_before_order
		,target = alive_enemy
		,count = 1
		,effect_list = [9704101]
		,skill_changed = [{97000,97001},{97010,97011},{97030,97031}]
	};
get_skill(970011) -> 
	#skill_data{
		bid = 970011
		,name = ?T("普通攻击")
		,owner = ?T("冰雪女王")
		,group = 97001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9700001,9704001]
	};
get_skill(970111) -> 
	#skill_data{
		bid = 970111
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 97011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9701001,9704001]
	};
get_skill(970311) -> 
	#skill_data{
		bid = 970311
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 97031
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9703001,9704001]
	};
get_skill(971001) -> 
	#skill_data{
		bid = 971001
		,name = ?T("普通攻击")
		,owner = ?T("影刹")
		,group = 97100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9710004]
	};
get_skill(971002) -> 
	#skill_data{
		bid = 971002
		,name = ?T("普通攻击")
		,owner = ?T("影刹")
		,group = 97101
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9710004]
	};
get_skill(971101) -> 
	#skill_data{
		bid = 971101
		,name = ?T("密林护法")
		,owner = ?T("影刹")
		,group = 97110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9711001,9711101]
	};
get_skill(971201) -> 
	#skill_data{
		bid = 971201
		,name = ?T("强健体魄")
		,owner = ?T("影刹")
		,group = 97120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{def_per,100}]
	};
get_skill(971301) -> 
	#skill_data{
		bid = 971301
		,name = ?T("壮胆酒")
		,owner = ?T("影刹")
		,group = 97130
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [9713101,9713011]
	};
get_skill(971401) -> 
	#skill_data{
		bid = 971401
		,name = ?T("体术精通")
		,owner = ?T("影刹")
		,group = 97140
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [9714101]
		,add_attr = [{res,50}]
	};
get_skill(972101) -> 
	#skill_data{
		bid = 972101
		,name = ?T("暗影利爪")
		,owner = ?T("尼德霍格")
		,group = 97210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9721001]
	};
get_skill(972301) -> 
	#skill_data{
		bid = 972301
		,name = ?T("黯龙形态")
		,owner = ?T("尼德霍格")
		,group = 97230
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [9723001,9723011,9723041,9723021]
	};
get_skill(973001) -> 
	#skill_data{
		bid = 973001
		,name = ?T("普通攻击")
		,owner = ?T("瓦尔基里")
		,group = 97300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9730001]
	};
get_skill(973101) -> 
	#skill_data{
		bid = 973101
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 97310
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9731001]
	};
get_skill(973201) -> 
	#skill_data{
		bid = 973201
		,name = ?T("武神决意")
		,owner = ?T("瓦尔基里")
		,group = 97320
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,5}]
	};
get_skill(973301) -> 
	#skill_data{
		bid = 973301
		,name = ?T("英灵斩")
		,owner = ?T("瓦尔基里")
		,group = 97330
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_enemy
		,count = 1
		,effect_list = [9733001,9733301,9733101]
	};
get_skill(973401) -> 
	#skill_data{
		bid = 973401
		,name = ?T("炎魂")
		,owner = ?T("瓦尔基里")
		,group = 97340
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9734001]
	};
get_skill(974001) -> 
	#skill_data{
		bid = 974001
		,name = ?T("普通攻击")
		,owner = ?T("洛基")
		,group = 97400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9740001]
	};
get_skill(974101) -> 
	#skill_data{
		bid = 974101
		,name = ?T("诡诈暗杀")
		,owner = ?T("洛基")
		,group = 97410
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9741001,9741011]
	};
get_skill(974201) -> 
	#skill_data{
		bid = 974201
		,name = ?T("神祗天赋")
		,owner = ?T("洛基")
		,group = 97420
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,50},{speed,5}]
	};
get_skill(974301) -> 
	#skill_data{
		bid = 974301
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 97430
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9743001]
	};
get_skill(974311) -> 
	#skill_data{
		bid = 974311
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 97431
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9743001,9744001,9744011]
	};
get_skill(974312) -> 
	#skill_data{
		bid = 974312
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 97431
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9743001,9744001,9744011]
	};
get_skill(974313) -> 
	#skill_data{
		bid = 974313
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 97431
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9743001,9744001,9744011]
	};
get_skill(974401) -> 
	#skill_data{
		bid = 974401
		,name = ?T("不忠邪念")
		,owner = ?T("洛基")
		,group = 97440
		,next_id = 974402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9744021]
		,skill_changed = [{97430,97431}]
	};
get_skill(975001) -> 
	#skill_data{
		bid = 975001
		,name = ?T("普通攻击")
		,owner = ?T("普罗米修斯")
		,group = 97500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9750001]
	};
get_skill(975101) -> 
	#skill_data{
		bid = 975101
		,name = ?T("赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 97510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9751001]
	};
get_skill(975201) -> 
	#skill_data{
		bid = 975201
		,name = ?T("不屈意志")
		,owner = ?T("普罗米修斯")
		,group = 97520
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,5}]
	};
get_skill(975301) -> 
	#skill_data{
		bid = 975301
		,name = ?T("圣炎盾")
		,owner = ?T("普罗米修斯")
		,group = 97530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9753001]
	};
get_skill(975401) -> 
	#skill_data{
		bid = 975401
		,name = ?T("生命火种")
		,owner = ?T("普罗米修斯")
		,group = 97540
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_ally_crit
		,target = alive_ally
		,count = 1
		,effect_list = [9754001]
	};
get_skill(976001) -> 
	#skill_data{
		bid = 976001
		,name = ?T("普通攻击")
		,owner = ?T("阿瑞斯")
		,group = 97600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9760001]
	};
get_skill(976101) -> 
	#skill_data{
		bid = 976101
		,name = ?T("战争之矛")
		,owner = ?T("阿瑞斯")
		,group = 97610
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9761001]
	};
get_skill(976201) -> 
	#skill_data{
		bid = 976201
		,name = ?T("战意")
		,owner = ?T("阿瑞斯")
		,group = 97620
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{hp_max_per,100},{def_per,50}]
	};
get_skill(976301) -> 
	#skill_data{
		bid = 976301
		,name = ?T("战神降临")
		,owner = ?T("阿瑞斯")
		,group = 97630
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [9763001]
	};
get_skill(977301) -> 
	#skill_data{
		bid = 977301
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 97730
		,next_id = 977302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [9773101,9773001]
	};
get_skill(978001) -> 
	#skill_data{
		bid = 978001
		,name = ?T("普通攻击")
		,owner = ?T("冰晶魔法师")
		,group = 97800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9780001]
	};
get_skill(978101) -> 
	#skill_data{
		bid = 978101
		,name = ?T("冰晶冲击")
		,owner = ?T("冰晶魔法师")
		,group = 97810
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9781001]
	};
get_skill(978201) -> 
	#skill_data{
		bid = 978201
		,name = ?T("寒冰之体")
		,owner = ?T("冰晶魔法师")
		,group = 97820
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,50}]
	};
get_skill(978301) -> 
	#skill_data{
		bid = 978301
		,name = ?T("寒冰掌控")
		,owner = ?T("冰晶魔法师")
		,group = 97830
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [9783001]
	};
get_skill(978901) -> 
	#skill_data{
		bid = 978901
		,name = ?T("普通攻击")
		,owner = ?T("冰晶魔法师")
		,group = 97890
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9789001]
	};
get_skill(_)->undefined.

get_effect(9150001) -> 
	#effect_data{
		bid = 9150001
		,group = 91500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9151001) -> 
	#effect_data{
		bid = 9151001
		,group = 91510
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,760}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9151011) -> 
	#effect_data{
		bid = 9151011
		,group = 91510
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{per,760},{buff, [110401,110501,120101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9152001) -> 
	#effect_data{
		bid = 9152001
		,group = 91520
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110001,110201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9153001) -> 
	#effect_data{
		bid = 9153001
		,group = 91530
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,3500},{buff, [21001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9155001) -> 
	#effect_data{
		bid = 9155001
		,group = 91550
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9159001) -> 
	#effect_data{
		bid = 9159001
		,group = 91550
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21001]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(9160001) -> 
	#effect_data{
		bid = 9160001
		,group = 91600
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 3500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9161001) -> 
	#effect_data{
		bid = 9161001
		,group = 91610
		,target_type = last_target
		,target_num = 99
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9161011) -> 
	#effect_data{
		bid = 9161011
		,group = 91610
		,target_type = ally_and_random
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10235]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9161021) -> 
	#effect_data{
		bid = 9161021
		,group = 91610
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10411]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9163001) -> 
	#effect_data{
		bid = 9163001
		,group = 91630
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19105,11005]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9164001) -> 
	#effect_data{
		bid = 9164001
		,group = 91660
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110001,110201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9165001) -> 
	#effect_data{
		bid = 9165001
		,group = 91620
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9170001) -> 
	#effect_data{
		bid = 9170001
		,group = 91700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9171001) -> 
	#effect_data{
		bid = 9171001
		,group = 91710
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,6000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9171011) -> 
	#effect_data{
		bid = 9171011
		,group = 91710
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [29503,22104]}]
		,base_hit = 700
		,extra_param = [{speed_compare_addhit, {'>', 300}}]
		,hit_type = normal_hit
	};
get_effect(9172001) -> 
	#effect_data{
		bid = 9172001
		,group = 91720
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110001,110201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9173001) -> 
	#effect_data{
		bid = 9173001
		,group = 91730
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,3500},{buff, [29603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9173011) -> 
	#effect_data{
		bid = 9173011
		,group = 91730
		,target_type = last_target_select_num
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23413]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9174001) -> 
	#effect_data{
		bid = 9174001
		,group = 91740
		,target_type = acc_hurt_target
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{attr,[{speed_per_lev_control , 100}]},{max_hurt,3000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9175001) -> 
	#effect_data{
		bid = 9175001
		,group = 91750
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9176001) -> 
	#effect_data{
		bid = 9176001
		,group = 91760
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [110001,110201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9180001) -> 
	#effect_data{
		bid = 9180001
		,group = 9180
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9181001) -> 
	#effect_data{
		bid = 9181001
		,group = 91810
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2500},{enhance_by_buff_style, {[2,3] , 50, 1}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9181011) -> 
	#effect_data{
		bid = 9181011
		,group = 91810
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9182001) -> 
	#effect_data{
		bid = 9182001
		,group = 91820
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [110001,110201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9183001) -> 
	#effect_data{
		bid = 9183001
		,group = 91830
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 3000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9183011) -> 
	#effect_data{
		bid = 9183011
		,group = 91830
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 3000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9184001) -> 
	#effect_data{
		bid = 9184001
		,group = 91840
		,target_type = last_target
		,target_num = 5
		,passive_effect = when_hurt
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9185001) -> 
	#effect_data{
		bid = 9185001
		,group = 91851
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [110112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9190001) -> 
	#effect_data{
		bid = 9190001
		,group = 91900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2000}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9191001) -> 
	#effect_data{
		bid = 9191001
		,group = 91910
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2500}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9191002) -> 
	#effect_data{
		bid = 9191002
		,group = 91910
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2500}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9191003) -> 
	#effect_data{
		bid = 9191003
		,group = 91910
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2500}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9192001) -> 
	#effect_data{
		bid = 9192001
		,group = 91920
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [110001,110201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9193001) -> 
	#effect_data{
		bid = 9193001
		,group = 91930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [110111]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9200001) -> 
	#effect_data{
		bid = 9200001
		,group = 92000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9200101) -> 
	#effect_data{
		bid = 9200101
		,group = 92001
		,target_type = enemy_firing_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9201001) -> 
	#effect_data{
		bid = 9201001
		,group = 92010
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9201002) -> 
	#effect_data{
		bid = 9201002
		,group = 92010
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9201003) -> 
	#effect_data{
		bid = 9201003
		,group = 92010
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9203001) -> 
	#effect_data{
		bid = 9203001
		,group = 92030
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,880},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9203002) -> 
	#effect_data{
		bid = 9203002
		,group = 92030
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1060},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9203003) -> 
	#effect_data{
		bid = 9203003
		,group = 92030
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1270},{buff, [80001]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9201101) -> 
	#effect_data{
		bid = 9201101
		,group = 92030
		,target_type = attack
		,target_num = 100
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 800}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9204001) -> 
	#effect_data{
		bid = 9204001
		,group = 92040
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 800}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9204002) -> 
	#effect_data{
		bid = 9204002
		,group = 92040
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 800}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9204003) -> 
	#effect_data{
		bid = 9204003
		,group = 92040
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 800}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9205001) -> 
	#effect_data{
		bid = 9205001
		,group = 92050
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[81201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9210001) -> 
	#effect_data{
		bid = 9210001
		,group = 92100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9211001) -> 
	#effect_data{
		bid = 9211001
		,group = 92110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860},{buff, [21202]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9211002) -> 
	#effect_data{
		bid = 9211002
		,group = 92110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1030},{buff, [21204]}]
		,base_hit = 650
		,hit_type = normal_hit
	};
get_effect(9211003) -> 
	#effect_data{
		bid = 9211003
		,group = 92110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1230},{buff, [21204]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(9211103) -> 
	#effect_data{
		bid = 9211103
		,group = 92110
		,target_type = last_target
		,target_num = 6
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[1], 1}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9213001) -> 
	#effect_data{
		bid = 9213001
		,group = 92130
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9213002) -> 
	#effect_data{
		bid = 9213002
		,group = 92130
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15502]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9213003) -> 
	#effect_data{
		bid = 9213003
		,group = 92130
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15503]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9214001) -> 
	#effect_data{
		bid = 9214001
		,group = 92140
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{hurt,150},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9214002) -> 
	#effect_data{
		bid = 9214002
		,group = 92140
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{hurt,200},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9214003) -> 
	#effect_data{
		bid = 9214003
		,group = 92140
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{hurt,250},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9215001) -> 
	#effect_data{
		bid = 9215001
		,group = 92150
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [80101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9220001) -> 
	#effect_data{
		bid = 9220001
		,group = 92200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9221001) -> 
	#effect_data{
		bid = 9221001
		,group = 92210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1710}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9221002) -> 
	#effect_data{
		bid = 9221002
		,group = 92210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9221003) -> 
	#effect_data{
		bid = 9221003
		,group = 92210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2460}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9221011) -> 
	#effect_data{
		bid = 9221011
		,group = 92210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9221012) -> 
	#effect_data{
		bid = 9221012
		,group = 92210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(9221013) -> 
	#effect_data{
		bid = 9221013
		,group = 92210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9221023) -> 
	#effect_data{
		bid = 9221023
		,group = 92210
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10503]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9223001) -> 
	#effect_data{
		bid = 9223001
		,group = 92230
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9223002) -> 
	#effect_data{
		bid = 9223002
		,group = 92230
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1360}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9223003) -> 
	#effect_data{
		bid = 9223003
		,group = 92230
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1630}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9223011) -> 
	#effect_data{
		bid = 9223011
		,group = 92230
		,target_type = attack
		,target_num = 3
		,condition = compare_attr
		,passive_effect = when_hurt
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9223012) -> 
	#effect_data{
		bid = 9223012
		,group = 92230
		,target_type = attack
		,target_num = 4
		,condition = compare_attr
		,passive_effect = when_hurt
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9223013) -> 
	#effect_data{
		bid = 9223013
		,group = 92230
		,target_type = attack
		,target_num = 4
		,condition = compare_attr
		,passive_effect = when_hurt
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9224001) -> 
	#effect_data{
		bid = 9224001
		,group = 92240
		,target_type = attack
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '>', 700}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9224002) -> 
	#effect_data{
		bid = 9224002
		,group = 92240
		,target_type = attack
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '>', 700}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9224003) -> 
	#effect_data{
		bid = 9224003
		,group = 92240
		,target_type = attack
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '>', 700}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9224011) -> 
	#effect_data{
		bid = 9224011
		,group = 92240
		,target_type = last_target
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '=<', 700}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [24100]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9224012) -> 
	#effect_data{
		bid = 9224012
		,group = 92240
		,target_type = last_target
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '=<', 700}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [24100]}]
		,base_hit = 660
		,hit_type = normal_hit
	};
get_effect(9225001) -> 
	#effect_data{
		bid = 9225001
		,group = 92250
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [80201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230101) -> 
	#effect_data{
		bid = 9230101
		,group = 92301
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 367}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230201) -> 
	#effect_data{
		bid = 9230201
		,group = 92301
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 367}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230301) -> 
	#effect_data{
		bid = 9230301
		,group = 92301
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 366}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230004) -> 
	#effect_data{
		bid = 9230004
		,group = 92300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230102) -> 
	#effect_data{
		bid = 9230102
		,group = 92302
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 383}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230202) -> 
	#effect_data{
		bid = 9230202
		,group = 92302
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 383}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230302) -> 
	#effect_data{
		bid = 9230302
		,group = 92302
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 384}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230103) -> 
	#effect_data{
		bid = 9230103
		,group = 92303
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230203) -> 
	#effect_data{
		bid = 9230203
		,group = 92303
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9230303) -> 
	#effect_data{
		bid = 9230303
		,group = 92303
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9231001) -> 
	#effect_data{
		bid = 9231001
		,group = 92310
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[37150,10831,10921]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9231002) -> 
	#effect_data{
		bid = 9231002
		,group = 92310
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[37150,10832,10922]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9231003) -> 
	#effect_data{
		bid = 9231003
		,group = 92310
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[37151,10833,10923]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9231101) -> 
	#effect_data{
		bid = 9231101
		,group = 92310
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10831,10921]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9231102) -> 
	#effect_data{
		bid = 9231102
		,group = 92310
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10832,10922]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9231103) -> 
	#effect_data{
		bid = 9231103
		,group = 92310
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10833,10923]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9233001) -> 
	#effect_data{
		bid = 9233001
		,group = 92330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31080]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9233002) -> 
	#effect_data{
		bid = 9233002
		,group = 92330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31081]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9233003) -> 
	#effect_data{
		bid = 9233003
		,group = 92330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31082]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9233011) -> 
	#effect_data{
		bid = 9233011
		,group = 92310
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9233101) -> 
	#effect_data{
		bid = 9233101
		,group = 92330
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9234001) -> 
	#effect_data{
		bid = 9234001
		,group = 92340
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37160]}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(9234002) -> 
	#effect_data{
		bid = 9234002
		,group = 92340
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37161]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(9234003) -> 
	#effect_data{
		bid = 9234003
		,group = 92340
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37162]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9235001) -> 
	#effect_data{
		bid = 9235001
		,group = 92350
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [80301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9240001) -> 
	#effect_data{
		bid = 9240001
		,group = 92400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9241001) -> 
	#effect_data{
		bid = 9241001
		,group = 92410
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [23001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9241002) -> 
	#effect_data{
		bid = 9241002
		,group = 92410
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [23002]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9241003) -> 
	#effect_data{
		bid = 9241003
		,group = 92410
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1300},{buff, [23002,23201]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9243001) -> 
	#effect_data{
		bid = 9243001
		,group = 92430
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [28001]}]
		,base_hit = 2000
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,1000},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9243002) -> 
	#effect_data{
		bid = 9243002
		,group = 92430
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1090}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9243003) -> 
	#effect_data{
		bid = 9243003
		,group = 92430
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9243102) -> 
	#effect_data{
		bid = 9243102
		,group = 92430
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 2000
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,1000},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9243103) -> 
	#effect_data{
		bid = 9243103
		,group = 92430
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 2000
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,1000},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9243202) -> 
	#effect_data{
		bid = 9243202
		,group = 92430
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 2000
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,1000},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9243203) -> 
	#effect_data{
		bid = 9243203
		,group = 92430
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 2000
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,1000},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9244001) -> 
	#effect_data{
		bid = 9244001
		,group = 92440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9244002) -> 
	#effect_data{
		bid = 9244002
		,group = 92440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9244003) -> 
	#effect_data{
		bid = 9244003
		,group = 92440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9244101) -> 
	#effect_data{
		bid = 9244101
		,group = 92440
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [80401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9245001) -> 
	#effect_data{
		bid = 9245001
		,group = 92450
		,target_type = enemy_default
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9250001) -> 
	#effect_data{
		bid = 9250001
		,group = 92500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9250101) -> 
	#effect_data{
		bid = 9250101
		,group = 92501
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000},{buff,[80501]}]
		,base_hit = 100
		,hit_type = normal_hit
	};
get_effect(9250201) -> 
	#effect_data{
		bid = 9250201
		,group = 92502
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1200},{buff,[80501]}]
		,base_hit = 100
		,hit_type = normal_hit
	};
get_effect(9250301) -> 
	#effect_data{
		bid = 9250301
		,group = 92503
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1300},{buff,[80501]}]
		,base_hit = 100
		,hit_type = normal_hit
	};
get_effect(9251001) -> 
	#effect_data{
		bid = 9251001
		,group = 92510
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1440}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9251002) -> 
	#effect_data{
		bid = 9251002
		,group = 92510
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1730}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9251003) -> 
	#effect_data{
		bid = 9251003
		,group = 92510
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2070}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9251101) -> 
	#effect_data{
		bid = 9251101
		,group = 92510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {no_career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28210]}]
		,base_hit = 400
		,hit_type = effect_hit
	};
get_effect(9251102) -> 
	#effect_data{
		bid = 9251102
		,group = 92510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {no_career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28210]}]
		,base_hit = 500
		,hit_type = effect_hit
	};
get_effect(9251103) -> 
	#effect_data{
		bid = 9251103
		,group = 92510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {no_career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28210]}]
		,base_hit = 600
		,hit_type = effect_hit
	};
get_effect(9251201) -> 
	#effect_data{
		bid = 9251201
		,group = 92510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28210]}]
		,base_hit = 700
		,hit_type = effect_hit
	};
get_effect(9251202) -> 
	#effect_data{
		bid = 9251202
		,group = 92510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28210]}]
		,base_hit = 800
		,hit_type = effect_hit
	};
get_effect(9251203) -> 
	#effect_data{
		bid = 9251203
		,group = 92510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28210]}]
		,base_hit = 900
		,hit_type = effect_hit
	};
get_effect(9253001) -> 
	#effect_data{
		bid = 9253001
		,group = 92530
		,target_type = ally_except_self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12801,10801,10901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9253002) -> 
	#effect_data{
		bid = 9253002
		,group = 92530
		,target_type = ally_except_self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12801,10801,10901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9253003) -> 
	#effect_data{
		bid = 9253003
		,group = 92530
		,target_type = ally_except_self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12801,10803,10902]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9253101) -> 
	#effect_data{
		bid = 9253101
		,group = 92530
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9253202) -> 
	#effect_data{
		bid = 9253202
		,group = 92530
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10801,10901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9253203) -> 
	#effect_data{
		bid = 9253203
		,group = 92530
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10803,10902]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9254001) -> 
	#effect_data{
		bid = 9254001
		,group = 92540
		,target_type = attack
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92501}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(9254002) -> 
	#effect_data{
		bid = 9254002
		,group = 92540
		,target_type = attack
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92502}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9254003) -> 
	#effect_data{
		bid = 9254003
		,group = 92540
		,target_type = attack
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92503}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9254101) -> 
	#effect_data{
		bid = 9254101
		,group = 92540
		,target_type = attack
		,target_num = 1
		,passive_effect = when_hurt
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9254201) -> 
	#effect_data{
		bid = 9254201
		,group = 92540
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_hit
		,hurt_type = physical
		,effect_param = [{hit_rate, 9999}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9259001) -> 
	#effect_data{
		bid = 9259001
		,group = 92590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9260001) -> 
	#effect_data{
		bid = 9260001
		,group = 92600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9261001) -> 
	#effect_data{
		bid = 9261001
		,group = 92610
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1800},{buff,[23203]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9261002) -> 
	#effect_data{
		bid = 9261002
		,group = 92610
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2160},{buff,[23204]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(9261003) -> 
	#effect_data{
		bid = 9261003
		,group = 92610
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2590},{buff,[23205]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9261111) -> 
	#effect_data{
		bid = 9261111
		,group = 92611
		,target_type = enemy_except_skill_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{skill_id, 92610},{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9261112) -> 
	#effect_data{
		bid = 9261112
		,group = 92611
		,target_type = enemy_except_skill_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{skill_id, 92610},{per, 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9261113) -> 
	#effect_data{
		bid = 9261113
		,group = 92611
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{skill_id, 92610},{per, 600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9263001) -> 
	#effect_data{
		bid = 9263001
		,group = 92630
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{1, all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9263002) -> 
	#effect_data{
		bid = 9263002
		,group = 92630
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{1, all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9263003) -> 
	#effect_data{
		bid = 9263003
		,group = 92630
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{1, all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9263011) -> 
	#effect_data{
		bid = 9263011
		,group = 92630
		,target_type = last_target
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040},{target_attr, [{hp_max, {reduce_buff, 50}}]},{max_hurt,20000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9263012) -> 
	#effect_data{
		bid = 9263012
		,group = 92630
		,target_type = last_target
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250},{target_attr, [{hp_max, {reduce_buff, 50}}]},{max_hurt,20000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9263013) -> 
	#effect_data{
		bid = 9263013
		,group = 92630
		,target_type = last_target
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{target_attr, [{hp_max, {reduce_buff, 50}}]},{max_hurt,20000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9265001) -> 
	#effect_data{
		bid = 9265001
		,group = 92650
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [80401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7005001) -> 
	#effect_data{
		bid = 7005001
		,group = 70050
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [80601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9270001) -> 
	#effect_data{
		bid = 9270001
		,group = 92700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271001) -> 
	#effect_data{
		bid = 9271001
		,group = 92710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271002) -> 
	#effect_data{
		bid = 9271002
		,group = 92710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1919}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271003) -> 
	#effect_data{
		bid = 9271003
		,group = 92710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271301) -> 
	#effect_data{
		bid = 9271301
		,group = 92710
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 209}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271302) -> 
	#effect_data{
		bid = 9271302
		,group = 92710
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 209}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271303) -> 
	#effect_data{
		bid = 9271303
		,group = 92710
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 209}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271101) -> 
	#effect_data{
		bid = 9271101
		,group = 92710
		,target_type = last_target
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,300},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271102) -> 
	#effect_data{
		bid = 9271102
		,group = 92710
		,target_type = last_target
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,400},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9271201) -> 
	#effect_data{
		bid = 9271201
		,group = 92710
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9273001) -> 
	#effect_data{
		bid = 9273001
		,group = 92730
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92731},{max_trigger_count, 2}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9273002) -> 
	#effect_data{
		bid = 9273002
		,group = 92730
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92732},{max_trigger_count, 2}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9273003) -> 
	#effect_data{
		bid = 9273003
		,group = 92730
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92733},{max_trigger_count, 2}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9273101) -> 
	#effect_data{
		bid = 9273101
		,group = 92731
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 0}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9273201) -> 
	#effect_data{
		bid = 9273201
		,group = 92732
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 0}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9273301) -> 
	#effect_data{
		bid = 9273301
		,group = 92733
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 0}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9274001) -> 
	#effect_data{
		bid = 9274001
		,group = 92740
		,target_type = attack
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92700},{max_trigger_count, 1}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9274002) -> 
	#effect_data{
		bid = 9274002
		,group = 92740
		,target_type = attack
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92700},{max_trigger_count, 1}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(9274003) -> 
	#effect_data{
		bid = 9274003
		,group = 92740
		,target_type = attack
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92700},{max_trigger_count, 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9274101) -> 
	#effect_data{
		bid = 9274101
		,group = 92740
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = patience
		,hurt_type = physical
		,effect_param = [{per,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9276001) -> 
	#effect_data{
		bid = 9276001
		,group = 92760
		,target_type = ally_except_self
		,target_num = 1
		,condition = pre_cond
		,condition_param = {set_cond,1}
		,effect_type = reduce_hp
		,hurt_type = physical
		,effect_param = [{max_hp,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9276002) -> 
	#effect_data{
		bid = 9276002
		,group = 92760
		,target_type = self
		,target_num = 1
		,condition = pre_cond
		,condition_param = {check_cond,1}
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9276003) -> 
	#effect_data{
		bid = 9276003
		,group = 92760
		,target_type = self
		,target_num = 1
		,condition = pre_cond
		,condition_param = {check_cond,1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[80701,81101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9277001) -> 
	#effect_data{
		bid = 9277001
		,group = 92770
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[81201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9280001) -> 
	#effect_data{
		bid = 9280001
		,group = 92800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9280011) -> 
	#effect_data{
		bid = 9280011
		,group = 92801
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9280021) -> 
	#effect_data{
		bid = 9280021
		,group = 92802
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1100},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9280031) -> 
	#effect_data{
		bid = 9280031
		,group = 92803
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1200},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9281001) -> 
	#effect_data{
		bid = 9281001
		,group = 92810
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9281002) -> 
	#effect_data{
		bid = 9281002
		,group = 92810
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,820},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9281003) -> 
	#effect_data{
		bid = 9281003
		,group = 92810
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,880},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9281101) -> 
	#effect_data{
		bid = 9281101
		,group = 92810
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9281102) -> 
	#effect_data{
		bid = 9281102
		,group = 92810
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21401]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(9283001) -> 
	#effect_data{
		bid = 9283001
		,group = 92830
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9283002) -> 
	#effect_data{
		bid = 9283002
		,group = 92830
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9283003) -> 
	#effect_data{
		bid = 9283003
		,group = 92830
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{buff, [80801,80801]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9283004) -> 
	#effect_data{
		bid = 9283004
		,group = 92830
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9283101) -> 
	#effect_data{
		bid = 9283101
		,group = 92830
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = effect_curse
		,hurt_type = spells
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7500009) -> 
	#effect_data{
		bid = 7500009
		,group = 75001
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9290001) -> 
	#effect_data{
		bid = 9290001
		,group = 92900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9291001) -> 
	#effect_data{
		bid = 9291001
		,group = 92910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1700}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9291002) -> 
	#effect_data{
		bid = 9291002
		,group = 92910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9291003) -> 
	#effect_data{
		bid = 9291003
		,group = 92910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2450},{buff, [21301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293001) -> 
	#effect_data{
		bid = 9293001
		,group = 92930
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293002) -> 
	#effect_data{
		bid = 9293002
		,group = 92930
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293003) -> 
	#effect_data{
		bid = 9293003
		,group = 92930
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293101) -> 
	#effect_data{
		bid = 9293101
		,group = 92930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293102) -> 
	#effect_data{
		bid = 9293102
		,group = 92930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293103) -> 
	#effect_data{
		bid = 9293103
		,group = 92930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293201) -> 
	#effect_data{
		bid = 9293201
		,group = 92930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293202) -> 
	#effect_data{
		bid = 9293202
		,group = 92930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293203) -> 
	#effect_data{
		bid = 9293203
		,group = 92930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293301) -> 
	#effect_data{
		bid = 9293301
		,group = 92930
		,target_type = enemy_default
		,target_num = 1
		,passive_effect = after_kill_enemy_back
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92930},{per,500},{def_dizzy,1},{max_trigger_count,20}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293401) -> 
	#effect_data{
		bid = 9293401
		,group = 92930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9293403) -> 
	#effect_data{
		bid = 9293403
		,group = 92930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9294001) -> 
	#effect_data{
		bid = 9294001
		,group = 92940
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,condition_param = {hp_per,'<',300}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9294002) -> 
	#effect_data{
		bid = 9294002
		,group = 92940
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,condition_param = {hp_per,'<',350}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,450}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9294003) -> 
	#effect_data{
		bid = 9294003
		,group = 92940
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,condition_param = {hp_per,'<',400}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9294101) -> 
	#effect_data{
		bid = 9294101
		,group = 92940
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9294102) -> 
	#effect_data{
		bid = 9294102
		,group = 92940
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9294103) -> 
	#effect_data{
		bid = 9294103
		,group = 92940
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9295001) -> 
	#effect_data{
		bid = 9295001
		,group = 92950
		,target_type = enemy_default
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 92930},{per,500},{def_dizzy,5}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9300001) -> 
	#effect_data{
		bid = 9300001
		,group = 93000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9301001) -> 
	#effect_data{
		bid = 9301001
		,group = 93010
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9301002) -> 
	#effect_data{
		bid = 9301002
		,group = 93010
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9301003) -> 
	#effect_data{
		bid = 9301003
		,group = 93010
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9301011) -> 
	#effect_data{
		bid = 9301011
		,group = 93010
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9301012) -> 
	#effect_data{
		bid = 9301012
		,group = 93010
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9301013) -> 
	#effect_data{
		bid = 9301013
		,group = 93010
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9301021) -> 
	#effect_data{
		bid = 9301021
		,group = 93010
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 600}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9301022) -> 
	#effect_data{
		bid = 9301022
		,group = 93010
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 600}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9301023) -> 
	#effect_data{
		bid = 9301023
		,group = 93010
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 600}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9303001) -> 
	#effect_data{
		bid = 9303001
		,group = 93030
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1530},{buff, [28001]}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9303002) -> 
	#effect_data{
		bid = 9303002
		,group = 93030
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1840},{buff, [28001]}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9303003) -> 
	#effect_data{
		bid = 9303003
		,group = 93030
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2200},{buff, [28001]}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9303021) -> 
	#effect_data{
		bid = 9303021
		,group = 93030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9303022) -> 
	#effect_data{
		bid = 9303022
		,group = 93030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9303023) -> 
	#effect_data{
		bid = 9303023
		,group = 93030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12104]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9304001) -> 
	#effect_data{
		bid = 9304001
		,group = 93040
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9304002) -> 
	#effect_data{
		bid = 9304002
		,group = 93040
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9304003) -> 
	#effect_data{
		bid = 9304003
		,group = 93040
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9304011) -> 
	#effect_data{
		bid = 9304011
		,group = 93040
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [81501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9304012) -> 
	#effect_data{
		bid = 9304012
		,group = 93040
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [81501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9304013) -> 
	#effect_data{
		bid = 9304013
		,group = 93040
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [81501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9305001) -> 
	#effect_data{
		bid = 9305001
		,group = 93050
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9305002) -> 
	#effect_data{
		bid = 9305002
		,group = 93050
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9305003) -> 
	#effect_data{
		bid = 9305003
		,group = 93050
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002006) -> 
	#effect_data{
		bid = 7002006
		,group = 70021
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9990001) -> 
	#effect_data{
		bid = 9990001
		,group = 99900
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [70902,70903,70904]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9980001) -> 
	#effect_data{
		bid = 9980001
		,group = 99900
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9980011) -> 
	#effect_data{
		bid = 9980011
		,group = 99900
		,target_type = enemy_except_skill_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24502,21010,21010,22101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9310001) -> 
	#effect_data{
		bid = 9310001
		,group = 93100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9311001) -> 
	#effect_data{
		bid = 9311001
		,group = 93110
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9311002) -> 
	#effect_data{
		bid = 9311002
		,group = 93110
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2160}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9311003) -> 
	#effect_data{
		bid = 9311003
		,group = 93110
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2590}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9311011) -> 
	#effect_data{
		bid = 9311011
		,group = 93110
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{target_to_self_buff,[81901]},{buff, [82001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9311012) -> 
	#effect_data{
		bid = 9311012
		,group = 93110
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{target_to_self_buff,[81901]},{buff, [82001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9311013) -> 
	#effect_data{
		bid = 9311013
		,group = 93110
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{target_to_self_buff,[81901]},{buff, [82001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9313001) -> 
	#effect_data{
		bid = 9313001
		,group = 93130
		,target_type = enemy_face_col_max_num
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1430},{buff, [21011]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9313002) -> 
	#effect_data{
		bid = 9313002
		,group = 93130
		,target_type = enemy_face_col_max_num
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720},{buff, [21011]}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(9313003) -> 
	#effect_data{
		bid = 9313003
		,group = 93130
		,target_type = enemy_face_col_max_num
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2060},{buff, [21011]}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(9313012) -> 
	#effect_data{
		bid = 9313012
		,group = 93130
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28501]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9313013) -> 
	#effect_data{
		bid = 9313013
		,group = 93130
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28501]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9314001) -> 
	#effect_data{
		bid = 9314001
		,group = 93140
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, [2,3,5]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9314002) -> 
	#effect_data{
		bid = 9314002
		,group = 93140
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, [2,3,5]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9314003) -> 
	#effect_data{
		bid = 9314003
		,group = 93140
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, [2,3,5]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9314011) -> 
	#effect_data{
		bid = 9314011
		,group = 93140
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 5}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24502]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9314012) -> 
	#effect_data{
		bid = 9314012
		,group = 93140
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 5}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24502]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9314013) -> 
	#effect_data{
		bid = 9314013
		,group = 93140
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 5}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24502]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9320001) -> 
	#effect_data{
		bid = 9320001
		,group = 93200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321001) -> 
	#effect_data{
		bid = 9321001
		,group = 93210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[9321101,9321201],[9321301,9321401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321002) -> 
	#effect_data{
		bid = 9321002
		,group = 93210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[9321102,9321202],[9321302,9321402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321003) -> 
	#effect_data{
		bid = 9321003
		,group = 93210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[9321103,9321203],[9321303,9321403]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321101) -> 
	#effect_data{
		bid = 9321101
		,group = 93210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9321102) -> 
	#effect_data{
		bid = 9321102
		,group = 93210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9321103) -> 
	#effect_data{
		bid = 9321103
		,group = 93210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1550}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(9321201) -> 
	#effect_data{
		bid = 9321201
		,group = 93210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9321202) -> 
	#effect_data{
		bid = 9321202
		,group = 93210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21001]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9321203) -> 
	#effect_data{
		bid = 9321203
		,group = 93210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21001]}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(9321301) -> 
	#effect_data{
		bid = 9321301
		,group = 93210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321302) -> 
	#effect_data{
		bid = 9321302
		,group = 93210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321303) -> 
	#effect_data{
		bid = 9321303
		,group = 93210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1030}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321401) -> 
	#effect_data{
		bid = 9321401
		,group = 93210
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321402) -> 
	#effect_data{
		bid = 9321402
		,group = 93210
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9321403) -> 
	#effect_data{
		bid = 9321403
		,group = 93210
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9323001) -> 
	#effect_data{
		bid = 9323001
		,group = 93230
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max,600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9323002) -> 
	#effect_data{
		bid = 9323002
		,group = 93230
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max,600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9323003) -> 
	#effect_data{
		bid = 9323003
		,group = 93230
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max,600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9323101) -> 
	#effect_data{
		bid = 9323101
		,group = 93230
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10851]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9323102) -> 
	#effect_data{
		bid = 9323102
		,group = 93230
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10852]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9323103) -> 
	#effect_data{
		bid = 9323103
		,group = 93230
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10853]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9324001) -> 
	#effect_data{
		bid = 9324001
		,group = 93240
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9324002) -> 
	#effect_data{
		bid = 9324002
		,group = 93240
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(9324003) -> 
	#effect_data{
		bid = 9324003
		,group = 93240
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9330001) -> 
	#effect_data{
		bid = 9330001
		,group = 93300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9331001) -> 
	#effect_data{
		bid = 9331001
		,group = 93310
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9331002) -> 
	#effect_data{
		bid = 9331002
		,group = 93310
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9331003) -> 
	#effect_data{
		bid = 9331003
		,group = 93310
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9331011) -> 
	#effect_data{
		bid = 9331011
		,group = 93310
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9331012) -> 
	#effect_data{
		bid = 9331012
		,group = 93310
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9331013) -> 
	#effect_data{
		bid = 9331013
		,group = 93310
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9331021) -> 
	#effect_data{
		bid = 9331021
		,group = 93310
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 600}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9331022) -> 
	#effect_data{
		bid = 9331022
		,group = 93310
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 600}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9331023) -> 
	#effect_data{
		bid = 9331023
		,group = 93310
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 600}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9333001) -> 
	#effect_data{
		bid = 9333001
		,group = 93330
		,target_type = enemy_default
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1530},{buff, [28001]}]
		,base_hit = 700
		,hit_type = effect_hit
	};
get_effect(9333002) -> 
	#effect_data{
		bid = 9333002
		,group = 93330
		,target_type = enemy_default
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1840},{buff, [28001]}]
		,base_hit = 700
		,hit_type = effect_hit
	};
get_effect(9333003) -> 
	#effect_data{
		bid = 9333003
		,group = 93330
		,target_type = enemy_default
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2200},{buff, [28001]}]
		,base_hit = 700
		,hit_type = effect_hit
	};
get_effect(9333021) -> 
	#effect_data{
		bid = 9333021
		,group = 93330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9333022) -> 
	#effect_data{
		bid = 9333022
		,group = 93330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9333023) -> 
	#effect_data{
		bid = 9333023
		,group = 93330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12104]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9334001) -> 
	#effect_data{
		bid = 9334001
		,group = 93340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9334002) -> 
	#effect_data{
		bid = 9334002
		,group = 93340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9334003) -> 
	#effect_data{
		bid = 9334003
		,group = 93340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9334011) -> 
	#effect_data{
		bid = 9334011
		,group = 93340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9334012) -> 
	#effect_data{
		bid = 9334012
		,group = 93340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9334013) -> 
	#effect_data{
		bid = 9334013
		,group = 93340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11403]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9335001) -> 
	#effect_data{
		bid = 9335001
		,group = 93350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9335002) -> 
	#effect_data{
		bid = 9335002
		,group = 93350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9335003) -> 
	#effect_data{
		bid = 9335003
		,group = 93350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9356001) -> 
	#effect_data{
		bid = 9356001
		,group = 93560
		,target_type = enemy_default
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9340001) -> 
	#effect_data{
		bid = 9340001
		,group = 93400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000},{buff, [20404]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341001) -> 
	#effect_data{
		bid = 9341001
		,group = 93410
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20401]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341002) -> 
	#effect_data{
		bid = 9341002
		,group = 93410
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,919},{buff, [20401]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341003) -> 
	#effect_data{
		bid = 9341003
		,group = 93410
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20401]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341101) -> 
	#effect_data{
		bid = 9341101
		,group = 93411
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20402]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341102) -> 
	#effect_data{
		bid = 9341102
		,group = 93411
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,919},{buff, [20402]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341103) -> 
	#effect_data{
		bid = 9341103
		,group = 93411
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20402]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341201) -> 
	#effect_data{
		bid = 9341201
		,group = 93412
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20403]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341202) -> 
	#effect_data{
		bid = 9341202
		,group = 93412
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,919},{buff, [20403]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341203) -> 
	#effect_data{
		bid = 9341203
		,group = 93412
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20403]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341301) -> 
	#effect_data{
		bid = 9341301
		,group = 93413
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20404]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341302) -> 
	#effect_data{
		bid = 9341302
		,group = 93413
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,919},{buff, [20404]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9341303) -> 
	#effect_data{
		bid = 9341303
		,group = 93413
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20404]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343001) -> 
	#effect_data{
		bid = 9343001
		,group = 93430
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20401]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343002) -> 
	#effect_data{
		bid = 9343002
		,group = 93430
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20401]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343003) -> 
	#effect_data{
		bid = 9343003
		,group = 93430
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20401]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343101) -> 
	#effect_data{
		bid = 9343101
		,group = 93431
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20402]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343102) -> 
	#effect_data{
		bid = 9343102
		,group = 93431
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20402]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343103) -> 
	#effect_data{
		bid = 9343103
		,group = 93431
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20402]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343201) -> 
	#effect_data{
		bid = 9343201
		,group = 93432
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20403]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343202) -> 
	#effect_data{
		bid = 9343202
		,group = 93432
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20403]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343203) -> 
	#effect_data{
		bid = 9343203
		,group = 93432
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20403]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343301) -> 
	#effect_data{
		bid = 9343301
		,group = 93433
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20404]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343302) -> 
	#effect_data{
		bid = 9343302
		,group = 93433
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20404]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343303) -> 
	#effect_data{
		bid = 9343303
		,group = 93433
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20404]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9343501) -> 
	#effect_data{
		bid = 9343501
		,group = 29340
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 204}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9345001) -> 
	#effect_data{
		bid = 9345001
		,group = 93450
		,target_type = enemy_default
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9350001) -> 
	#effect_data{
		bid = 9350001
		,group = 93500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9351001) -> 
	#effect_data{
		bid = 9351001
		,group = 93510
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9351002) -> 
	#effect_data{
		bid = 9351002
		,group = 93510
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9351003) -> 
	#effect_data{
		bid = 9351003
		,group = 93510
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2090}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9351011) -> 
	#effect_data{
		bid = 9351011
		,group = 93510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 350
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9351012) -> 
	#effect_data{
		bid = 9351012
		,group = 93510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 470
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9351013) -> 
	#effect_data{
		bid = 9351013
		,group = 93510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 590
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9351021) -> 
	#effect_data{
		bid = 9351021
		,group = 93510
		,target_type = attack
		,target_num = 2
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9353001) -> 
	#effect_data{
		bid = 9353001
		,group = 93530
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9353002) -> 
	#effect_data{
		bid = 9353002
		,group = 93530
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3120}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9353003) -> 
	#effect_data{
		bid = 9353003
		,group = 93530
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9353011) -> 
	#effect_data{
		bid = 9353011
		,group = 93530
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'<',300}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9353012) -> 
	#effect_data{
		bid = 9353012
		,group = 93530
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'<',400}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9353013) -> 
	#effect_data{
		bid = 9353013
		,group = 93530
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'<',400}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9353021) -> 
	#effect_data{
		bid = 9353021
		,group = 93530
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9353022) -> 
	#effect_data{
		bid = 9353022
		,group = 93530
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9353023) -> 
	#effect_data{
		bid = 9353023
		,group = 93530
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9354001) -> 
	#effect_data{
		bid = 9354001
		,group = 93540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11801]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9354002) -> 
	#effect_data{
		bid = 9354002
		,group = 93540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11802,10431]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9354003) -> 
	#effect_data{
		bid = 9354003
		,group = 93540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11803,10432]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9354011) -> 
	#effect_data{
		bid = 9354011
		,group = 93540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37200]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9354012) -> 
	#effect_data{
		bid = 9354012
		,group = 93540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37200]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9354013) -> 
	#effect_data{
		bid = 9354013
		,group = 93540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9355001) -> 
	#effect_data{
		bid = 9355001
		,group = 93550
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[81201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9360001) -> 
	#effect_data{
		bid = 9360001
		,group = 93600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9361001) -> 
	#effect_data{
		bid = 9361001
		,group = 93610
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9361002) -> 
	#effect_data{
		bid = 9361002
		,group = 93610
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9361003) -> 
	#effect_data{
		bid = 9361003
		,group = 93610
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1420}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9361011) -> 
	#effect_data{
		bid = 9361011
		,group = 93610
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 2000
		,hit_type = effect_hit
	};
get_effect(9361012) -> 
	#effect_data{
		bid = 9361012
		,group = 93610
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '=<'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9361013) -> 
	#effect_data{
		bid = 9361013
		,group = 93610
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 2000
		,hit_type = effect_hit
	};
get_effect(9361014) -> 
	#effect_data{
		bid = 9361014
		,group = 93610
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '=<'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9361015) -> 
	#effect_data{
		bid = 9361015
		,group = 93610
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24003]}]
		,base_hit = 2000
		,hit_type = effect_hit
	};
get_effect(9361016) -> 
	#effect_data{
		bid = 9361016
		,group = 93610
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '=<'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24003]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9363001) -> 
	#effect_data{
		bid = 9363001
		,group = 93630
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1890}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9363002) -> 
	#effect_data{
		bid = 9363002
		,group = 93630
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2270}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9363003) -> 
	#effect_data{
		bid = 9363003
		,group = 93630
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9363011) -> 
	#effect_data{
		bid = 9363011
		,group = 93630
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10891]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9363012) -> 
	#effect_data{
		bid = 9363012
		,group = 93630
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10892]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9363013) -> 
	#effect_data{
		bid = 9363013
		,group = 93630
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10893]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9364001) -> 
	#effect_data{
		bid = 9364001
		,group = 93640
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,80}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9364002) -> 
	#effect_data{
		bid = 9364002
		,group = 93640
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '=<'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dodge_magic,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9364003) -> 
	#effect_data{
		bid = 9364003
		,group = 93640
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9364004) -> 
	#effect_data{
		bid = 9364004
		,group = 93640
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '=<'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dodge_magic,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9364005) -> 
	#effect_data{
		bid = 9364005
		,group = 93640
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9364006) -> 
	#effect_data{
		bid = 9364006
		,group = 93640
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '=<'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dodge_magic,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9365001) -> 
	#effect_data{
		bid = 9365001
		,group = 93650
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[81201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9366001) -> 
	#effect_data{
		bid = 9366001
		,group = 93660
		,target_type = ally_except_self
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [80201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9370001) -> 
	#effect_data{
		bid = 9370001
		,group = 93700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9371001) -> 
	#effect_data{
		bid = 9371001
		,group = 93710
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,880},{buff, [20901]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9371002) -> 
	#effect_data{
		bid = 9371002
		,group = 93710
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1060},{buff, [20901]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9371003) -> 
	#effect_data{
		bid = 9371003
		,group = 93710
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1270},{buff, [20901]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9373001) -> 
	#effect_data{
		bid = 9373001
		,group = 93730
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9373002) -> 
	#effect_data{
		bid = 9373002
		,group = 93730
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9373003) -> 
	#effect_data{
		bid = 9373003
		,group = 93730
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9373101) -> 
	#effect_data{
		bid = 9373101
		,group = 93730
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9373102) -> 
	#effect_data{
		bid = 9373102
		,group = 93730
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 350
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9373103) -> 
	#effect_data{
		bid = 9373103
		,group = 93730
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9373203) -> 
	#effect_data{
		bid = 9373203
		,group = 93730
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9374001) -> 
	#effect_data{
		bid = 9374001
		,group = 93740
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22001]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9374002) -> 
	#effect_data{
		bid = 9374002
		,group = 93740
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22001]}]
		,base_hit = 350
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9374003) -> 
	#effect_data{
		bid = 9374003
		,group = 93740
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22001]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(7006001) -> 
	#effect_data{
		bid = 7006001
		,group = 70060
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [20901]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9380001) -> 
	#effect_data{
		bid = 9380001
		,group = 93800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9381001) -> 
	#effect_data{
		bid = 9381001
		,group = 93810
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,810},{buff, [22103]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(9381002) -> 
	#effect_data{
		bid = 9381002
		,group = 93810
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,970},{buff, [22103]}]
		,base_hit = 732
		,hit_type = normal_hit
	};
get_effect(9381003) -> 
	#effect_data{
		bid = 9381003
		,group = 93810
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1170},{buff, [22104]}]
		,base_hit = 764
		,hit_type = normal_hit
	};
get_effect(9384001) -> 
	#effect_data{
		bid = 9384001
		,group = 93840
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22103]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9384002) -> 
	#effect_data{
		bid = 9384002
		,group = 93840
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22103]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9384003) -> 
	#effect_data{
		bid = 9384003
		,group = 93840
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22106]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9383001) -> 
	#effect_data{
		bid = 9383001
		,group = 93830
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9383002) -> 
	#effect_data{
		bid = 9383002
		,group = 93830
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1180}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9383003) -> 
	#effect_data{
		bid = 9383003
		,group = 93830
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1420}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9383101) -> 
	#effect_data{
		bid = 9383101
		,group = 93831
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10200,81801]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9383102) -> 
	#effect_data{
		bid = 9383102
		,group = 93831
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10201,81801]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9383103) -> 
	#effect_data{
		bid = 9383103
		,group = 93831
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10202,81801]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9390001) -> 
	#effect_data{
		bid = 9390001
		,group = 93900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9391001) -> 
	#effect_data{
		bid = 9391001
		,group = 93910
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1220},{buff, [21401,81601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9391002) -> 
	#effect_data{
		bid = 9391002
		,group = 93910
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1470},{buff, [21401,81601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9391003) -> 
	#effect_data{
		bid = 9391003
		,group = 93910
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1760},{buff, [21401,81601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9391101) -> 
	#effect_data{
		bid = 9391101
		,group = 93910
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10861]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9393001) -> 
	#effect_data{
		bid = 9393001
		,group = 93930
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 710},{buff, [21401]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9393002) -> 
	#effect_data{
		bid = 9393002
		,group = 93930
		,target_type = enemy_1_2_row
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 850},{buff, [21401]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(9393003) -> 
	#effect_data{
		bid = 9393003
		,group = 93930
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1020},{buff, [21401]}]
		,base_hit = 580
		,hit_type = normal_hit
	};
get_effect(9393011) -> 
	#effect_data{
		bid = 9393011
		,group = 93930
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9393012) -> 
	#effect_data{
		bid = 9393012
		,group = 93930
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9394001) -> 
	#effect_data{
		bid = 9394001
		,group = 93940
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21401]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9394002) -> 
	#effect_data{
		bid = 9394002
		,group = 93940
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21401]}]
		,base_hit = 650
		,hit_type = normal_hit
	};
get_effect(9394003) -> 
	#effect_data{
		bid = 9394003
		,group = 93940
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21401]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(9395001) -> 
	#effect_data{
		bid = 9395001
		,group = 93950
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21401]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9400001) -> 
	#effect_data{
		bid = 9400001
		,group = 94000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9401001) -> 
	#effect_data{
		bid = 9401001
		,group = 94010
		,target_type = enemy_back_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9401002) -> 
	#effect_data{
		bid = 9401002
		,group = 94010
		,target_type = enemy_back_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9401003) -> 
	#effect_data{
		bid = 9401003
		,group = 94010
		,target_type = enemy_back_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1790}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9401101) -> 
	#effect_data{
		bid = 9401101
		,group = 94010
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9401102) -> 
	#effect_data{
		bid = 9401102
		,group = 94010
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9401103) -> 
	#effect_data{
		bid = 9401103
		,group = 94010
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403001) -> 
	#effect_data{
		bid = 9403001
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[9403101], 125},{[9403102], 125}, {[9403103], 125}, {[9403104], 125}, {[9403201,9403211], 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403002) -> 
	#effect_data{
		bid = 9403002
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[9403105], 125},{[9403106], 125}, {[9403107], 125}, {[9403108], 125}, {[9403201,9403212], 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403003) -> 
	#effect_data{
		bid = 9403003
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[9403105], 125},{[9403106], 125}, {[9403107], 125}, {[9403108], 125}, {[9403202,9403213], 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403101) -> 
	#effect_data{
		bid = 9403101
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23206]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403102) -> 
	#effect_data{
		bid = 9403102
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403103) -> 
	#effect_data{
		bid = 9403103
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21803]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403104) -> 
	#effect_data{
		bid = 9403104
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403105) -> 
	#effect_data{
		bid = 9403105
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23206,23501,21803]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403106) -> 
	#effect_data{
		bid = 9403106
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23501,21803,23206]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403107) -> 
	#effect_data{
		bid = 9403107
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21803,21501,21501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403108) -> 
	#effect_data{
		bid = 9403108
		,group = 94030
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21501,23206,21501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403201) -> 
	#effect_data{
		bid = 9403201
		,group = 94030
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403202) -> 
	#effect_data{
		bid = 9403202
		,group = 94030
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403211) -> 
	#effect_data{
		bid = 9403211
		,group = 94030
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10204]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403212) -> 
	#effect_data{
		bid = 9403212
		,group = 94030
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9403213) -> 
	#effect_data{
		bid = 9403213
		,group = 94030
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9404001) -> 
	#effect_data{
		bid = 9404001
		,group = 94040
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9404002) -> 
	#effect_data{
		bid = 9404002
		,group = 94040
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9404003) -> 
	#effect_data{
		bid = 9404003
		,group = 94040
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9405001) -> 
	#effect_data{
		bid = 9405001
		,group = 94050
		,target_type = ally_except_self
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [81701]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9409001) -> 
	#effect_data{
		bid = 9409001
		,group = 94090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9410001) -> 
	#effect_data{
		bid = 9410001
		,group = 94100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9411001) -> 
	#effect_data{
		bid = 9411001
		,group = 94110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1110},{buff, [21301]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9411002) -> 
	#effect_data{
		bid = 9411002
		,group = 94110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1330},{buff, [21301]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9411003) -> 
	#effect_data{
		bid = 9411003
		,group = 94110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1590},{buff, [21301]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9413001) -> 
	#effect_data{
		bid = 9413001
		,group = 94130
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9413002) -> 
	#effect_data{
		bid = 9413002
		,group = 94130
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1560}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9413003) -> 
	#effect_data{
		bid = 9413003
		,group = 94130
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9413101) -> 
	#effect_data{
		bid = 9413101
		,group = 94130
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9413102) -> 
	#effect_data{
		bid = 9413102
		,group = 94130
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1560}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9413103) -> 
	#effect_data{
		bid = 9413103
		,group = 94130
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9413201) -> 
	#effect_data{
		bid = 9413201
		,group = 94130
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 213}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9413301) -> 
	#effect_data{
		bid = 9413301
		,group = 94130
		,target_type = last_target
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [20699]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9414001) -> 
	#effect_data{
		bid = 9414001
		,group = 94140
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9414002) -> 
	#effect_data{
		bid = 9414002
		,group = 94140
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9414003) -> 
	#effect_data{
		bid = 9414003
		,group = 94140
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9420001) -> 
	#effect_data{
		bid = 9420001
		,group = 94200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9421001) -> 
	#effect_data{
		bid = 9421001
		,group = 94210
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [24809]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9421002) -> 
	#effect_data{
		bid = 9421002
		,group = 94210
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [24809]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9421003) -> 
	#effect_data{
		bid = 9421003
		,group = 94210
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [24809]}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(9421011) -> 
	#effect_data{
		bid = 9421011
		,group = 94210
		,target_type = ally_minimal_hp
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10230]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9421012) -> 
	#effect_data{
		bid = 9421012
		,group = 94210
		,target_type = ally_minimal_hp
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10231]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9421013) -> 
	#effect_data{
		bid = 9421013
		,group = 94210
		,target_type = ally_minimal_hp
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10232]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9421021) -> 
	#effect_data{
		bid = 9421021
		,group = 94210
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12502]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9421022) -> 
	#effect_data{
		bid = 9421022
		,group = 94210
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12502]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9421023) -> 
	#effect_data{
		bid = 9421023
		,group = 94210
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12502]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9423001) -> 
	#effect_data{
		bid = 9423001
		,group = 94230
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 900},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9423002) -> 
	#effect_data{
		bid = 9423002
		,group = 94230
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1080},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9423003) -> 
	#effect_data{
		bid = 9423003
		,group = 94230
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1500},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9423011) -> 
	#effect_data{
		bid = 9423011
		,group = 94230
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9423012) -> 
	#effect_data{
		bid = 9423012
		,group = 94230
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11501,16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9423013) -> 
	#effect_data{
		bid = 9423013
		,group = 94230
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11502,16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9424001) -> 
	#effect_data{
		bid = 9424001
		,group = 94240
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 300}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(9424002) -> 
	#effect_data{
		bid = 9424002
		,group = 94240
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 400}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9424003) -> 
	#effect_data{
		bid = 9424003
		,group = 94240
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 500}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9429001) -> 
	#effect_data{
		bid = 9429001
		,group = 94290
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9430001) -> 
	#effect_data{
		bid = 9430001
		,group = 94300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9431001) -> 
	#effect_data{
		bid = 9431001
		,group = 94310
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1760},{buff, [28001]}]
		,base_hit = 350
		,hit_type = effect_hit
	};
get_effect(9431002) -> 
	#effect_data{
		bid = 9431002
		,group = 94310
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2100},{buff, [28001]}]
		,base_hit = 450
		,hit_type = effect_hit
	};
get_effect(9431003) -> 
	#effect_data{
		bid = 9431003
		,group = 94310
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2080},{buff, [28001]}]
		,base_hit = 2000
		,hit_type = effect_hit
	};
get_effect(9431021) -> 
	#effect_data{
		bid = 9431021
		,group = 94310
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12201,10711]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9431022) -> 
	#effect_data{
		bid = 9431022
		,group = 94310
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12201,10712]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9431023) -> 
	#effect_data{
		bid = 9431023
		,group = 94310
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12201,10713]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9433001) -> 
	#effect_data{
		bid = 9433001
		,group = 94330
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9433002) -> 
	#effect_data{
		bid = 9433002
		,group = 94330
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9433003) -> 
	#effect_data{
		bid = 9433003
		,group = 94330
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9433011) -> 
	#effect_data{
		bid = 9433011
		,group = 94330
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23411]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9433012) -> 
	#effect_data{
		bid = 9433012
		,group = 94330
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23412]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9433013) -> 
	#effect_data{
		bid = 9433013
		,group = 94330
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23413]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9433021) -> 
	#effect_data{
		bid = 9433021
		,group = 94330
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 300}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_ratio, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9433022) -> 
	#effect_data{
		bid = 9433022
		,group = 94330
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 300}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_ratio, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9433023) -> 
	#effect_data{
		bid = 9433023
		,group = 94330
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 300}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_ratio, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9434001) -> 
	#effect_data{
		bid = 9434001
		,group = 94340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9434002) -> 
	#effect_data{
		bid = 9434002
		,group = 94340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9434003) -> 
	#effect_data{
		bid = 9434003
		,group = 94340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9434011) -> 
	#effect_data{
		bid = 9434011
		,group = 94340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9434012) -> 
	#effect_data{
		bid = 9434012
		,group = 94340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9434013) -> 
	#effect_data{
		bid = 9434013
		,group = 94340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11403]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9435001) -> 
	#effect_data{
		bid = 9435001
		,group = 94350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9435002) -> 
	#effect_data{
		bid = 9435002
		,group = 94350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9435003) -> 
	#effect_data{
		bid = 9435003
		,group = 94350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9440001) -> 
	#effect_data{
		bid = 9440001
		,group = 94400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441001) -> 
	#effect_data{
		bid = 9441001
		,group = 94410
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1370}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441002) -> 
	#effect_data{
		bid = 9441002
		,group = 94410
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1650}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441003) -> 
	#effect_data{
		bid = 9441003
		,group = 94410
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441011) -> 
	#effect_data{
		bid = 9441011
		,group = 94410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441012) -> 
	#effect_data{
		bid = 9441012
		,group = 94410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441013) -> 
	#effect_data{
		bid = 9441013
		,group = 94410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441021) -> 
	#effect_data{
		bid = 9441021
		,group = 94410
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441022) -> 
	#effect_data{
		bid = 9441022
		,group = 94410
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9441023) -> 
	#effect_data{
		bid = 9441023
		,group = 94410
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9443011) -> 
	#effect_data{
		bid = 9443011
		,group = 94430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,5210},{hurt_by_target_num,true},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9443012) -> 
	#effect_data{
		bid = 9443012
		,group = 94430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,6260},{hurt_by_target_num,true},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9443013) -> 
	#effect_data{
		bid = 9443013
		,group = 94430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,14510},{hurt_by_target_num,true},{max_hurt,5500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9443021) -> 
	#effect_data{
		bid = 9443021
		,group = 94430
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [25001]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9443022) -> 
	#effect_data{
		bid = 9443022
		,group = 94430
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [25001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(9443023) -> 
	#effect_data{
		bid = 9443023
		,group = 94430
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [25001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9444011) -> 
	#effect_data{
		bid = 9444011
		,group = 94440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10531]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9444012) -> 
	#effect_data{
		bid = 9444012
		,group = 94440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10532]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9444013) -> 
	#effect_data{
		bid = 9444013
		,group = 94440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10533]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9444021) -> 
	#effect_data{
		bid = 9444021
		,group = 94440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,4,[{1,[10131]},{2,[10133,10131]},{3,[10133,10131,10131]},{4,[10133,10131,10131,10131]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9444022) -> 
	#effect_data{
		bid = 9444022
		,group = 94440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,4,[{1,[10132]},{2,[10133,10132]},{3,[10133,10132,10132]},{4,[10133,10132,10132,10132]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9444023) -> 
	#effect_data{
		bid = 9444023
		,group = 94440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,4,[{1,[10133]},{2,[10133,10133]},{3,[10133,10133,10133]},{4,[10133,10133,10133,10133]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9450001) -> 
	#effect_data{
		bid = 9450001
		,group = 94500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9451001) -> 
	#effect_data{
		bid = 9451001
		,group = 94510
		,target_type = enemy_back_row
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9451002) -> 
	#effect_data{
		bid = 9451002
		,group = 94510
		,target_type = enemy_back_row
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9451003) -> 
	#effect_data{
		bid = 9451003
		,group = 94510
		,target_type = enemy_back_row
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2090}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9451011) -> 
	#effect_data{
		bid = 9451011
		,group = 94510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9451012) -> 
	#effect_data{
		bid = 9451012
		,group = 94510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9451013) -> 
	#effect_data{
		bid = 9451013
		,group = 94510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9451021) -> 
	#effect_data{
		bid = 9451021
		,group = 94510
		,target_type = attack
		,target_num = 2
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9453001) -> 
	#effect_data{
		bid = 9453001
		,group = 94530
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9453002) -> 
	#effect_data{
		bid = 9453002
		,group = 94530
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3120}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9453003) -> 
	#effect_data{
		bid = 9453003
		,group = 94530
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9453011) -> 
	#effect_data{
		bid = 9453011
		,group = 94530
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'<',300}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9453012) -> 
	#effect_data{
		bid = 9453012
		,group = 94530
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'<',400}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9453013) -> 
	#effect_data{
		bid = 9453013
		,group = 94530
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'<',400}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9453021) -> 
	#effect_data{
		bid = 9453021
		,group = 94530
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9453022) -> 
	#effect_data{
		bid = 9453022
		,group = 94530
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9453023) -> 
	#effect_data{
		bid = 9453023
		,group = 94530
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9454001) -> 
	#effect_data{
		bid = 9454001
		,group = 94540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '=<',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11801]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9454002) -> 
	#effect_data{
		bid = 9454002
		,group = 94540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '=<',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11802,10431]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9454003) -> 
	#effect_data{
		bid = 9454003
		,group = 94540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '=<',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11803,10432]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9454011) -> 
	#effect_data{
		bid = 9454011
		,group = 94540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '>',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37200]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9454012) -> 
	#effect_data{
		bid = 9454012
		,group = 94540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '>',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37200]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9454013) -> 
	#effect_data{
		bid = 9454013
		,group = 94540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '>',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9459001) -> 
	#effect_data{
		bid = 9459001
		,group = 94590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9500001) -> 
	#effect_data{
		bid = 9500001
		,group = 95000
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9500101) -> 
	#effect_data{
		bid = 9500101
		,group = 95010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [110101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9510001) -> 
	#effect_data{
		bid = 9510001
		,group = 95100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9511001) -> 
	#effect_data{
		bid = 9511001
		,group = 95110
		,target_type = enemy_face_col_max_num
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1620},{buff, [20602]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9511101) -> 
	#effect_data{
		bid = 9511101
		,group = 95111
		,target_type = enemy_face_col_max_num
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1620},{target_attr, [{hp_max, 2000}]},{buff, [20602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9512001) -> 
	#effect_data{
		bid = 9512001
		,group = 95120
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{buff, [28001]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9512101) -> 
	#effect_data{
		bid = 9512101
		,group = 95121
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{target_attr, [{hp_max, 2000}]},{buff, [28001]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9513001) -> 
	#effect_data{
		bid = 9513001
		,group = 95130
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21895]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9514001) -> 
	#effect_data{
		bid = 9514001
		,group = 95140
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(9514011) -> 
	#effect_data{
		bid = 9514011
		,group = 95140
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [111101,111201]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(9514091) -> 
	#effect_data{
		bid = 9514091
		,group = 95140
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(9520001) -> 
	#effect_data{
		bid = 9520001
		,group = 95200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9521001) -> 
	#effect_data{
		bid = 9521001
		,group = 95210
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1200},{buff, [21001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9521101) -> 
	#effect_data{
		bid = 9521101
		,group = 95211
		,target_type = enemy_firing_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1200},{target_attr, [{hp_max, 2000}]},{buff, [21001,21001,21001,21001,21001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9522001) -> 
	#effect_data{
		bid = 9522001
		,group = 95220
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9522011) -> 
	#effect_data{
		bid = 9522011
		,group = 95220
		,target_type = attack
		,target_num = 100
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9522101) -> 
	#effect_data{
		bid = 9522101
		,group = 95221
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{target_attr, [{hp_max, 2000}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9522111) -> 
	#effect_data{
		bid = 9522111
		,group = 95221
		,target_type = attack
		,target_num = 100
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9523001) -> 
	#effect_data{
		bid = 9523001
		,group = 95230
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9524001) -> 
	#effect_data{
		bid = 9524001
		,group = 95240
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(9524011) -> 
	#effect_data{
		bid = 9524011
		,group = 95240
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [112101,112201]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(9524091) -> 
	#effect_data{
		bid = 9524091
		,group = 95240
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(9530001) -> 
	#effect_data{
		bid = 9530001
		,group = 95300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9531001) -> 
	#effect_data{
		bid = 9531001
		,group = 95310
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1850}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9531011) -> 
	#effect_data{
		bid = 9531011
		,group = 95310
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9531021) -> 
	#effect_data{
		bid = 9531021
		,group = 95310
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37162]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9531101) -> 
	#effect_data{
		bid = 9531101
		,group = 95311
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1850},{target_attr, [{hp_max, 2000}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9531111) -> 
	#effect_data{
		bid = 9531111
		,group = 95311
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9531121) -> 
	#effect_data{
		bid = 9531121
		,group = 95311
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37162]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9532001) -> 
	#effect_data{
		bid = 9532001
		,group = 95320
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9532011) -> 
	#effect_data{
		bid = 9532011
		,group = 95320
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff,283}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9532101) -> 
	#effect_data{
		bid = 9532101
		,group = 95321
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1870},{target_attr, [{hp_max, 2000}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9532111) -> 
	#effect_data{
		bid = 9532111
		,group = 95321
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff,283}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9533001) -> 
	#effect_data{
		bid = 9533001
		,group = 95330
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9534001) -> 
	#effect_data{
		bid = 9534001
		,group = 95340
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(9534011) -> 
	#effect_data{
		bid = 9534011
		,group = 95340
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [113101,113201]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(9534091) -> 
	#effect_data{
		bid = 9534091
		,group = 95340
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(9540001) -> 
	#effect_data{
		bid = 9540001
		,group = 95400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9541001) -> 
	#effect_data{
		bid = 9541001
		,group = 95410
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1300},{buff, [20901]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9541101) -> 
	#effect_data{
		bid = 9541101
		,group = 95411
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1300},{target_attr, [{hp_max, 2000}]},{buff, [20901]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9542001) -> 
	#effect_data{
		bid = 9542001
		,group = 95420
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9542011) -> 
	#effect_data{
		bid = 9542011
		,group = 95420
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9542021) -> 
	#effect_data{
		bid = 9542021
		,group = 95420
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9542101) -> 
	#effect_data{
		bid = 9542101
		,group = 95421
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{target_attr, [{hp_max, 2000}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9542111) -> 
	#effect_data{
		bid = 9542111
		,group = 95421
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9542121) -> 
	#effect_data{
		bid = 9542121
		,group = 95421
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9543001) -> 
	#effect_data{
		bid = 9543001
		,group = 95430
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22001]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9544001) -> 
	#effect_data{
		bid = 9544001
		,group = 95440
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(9544011) -> 
	#effect_data{
		bid = 9544011
		,group = 95440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [114101,114201]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(9544091) -> 
	#effect_data{
		bid = 9544091
		,group = 95440
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(9550001) -> 
	#effect_data{
		bid = 9550001
		,group = 9550
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9551001) -> 
	#effect_data{
		bid = 9551001
		,group = 95510
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1100},{enhance_by_buff_style, {[2,3] , 50, 1}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9551011) -> 
	#effect_data{
		bid = 9551011
		,group = 95510
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9551101) -> 
	#effect_data{
		bid = 9551101
		,group = 95511
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1100},{target_attr, [{hp_max, 2000}]},{enhance_by_buff_style, {[2,3] , 50, 1}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9551111) -> 
	#effect_data{
		bid = 9551111
		,group = 95511
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9552001) -> 
	#effect_data{
		bid = 9552001
		,group = 95520
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9552011) -> 
	#effect_data{
		bid = 9552011
		,group = 95520
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9552101) -> 
	#effect_data{
		bid = 9552101
		,group = 95521
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2500},{target_attr, [{hp_max, 400}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9552111) -> 
	#effect_data{
		bid = 9552111
		,group = 95521
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2500},{target_attr, [{hp_max, 400}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9553001) -> 
	#effect_data{
		bid = 9553001
		,group = 95530
		,target_type = last_target
		,target_num = 5
		,passive_effect = when_hurt
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9554001) -> 
	#effect_data{
		bid = 9554001
		,group = 95540
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(9554011) -> 
	#effect_data{
		bid = 9554011
		,group = 95540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [115101,115201]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(9554091) -> 
	#effect_data{
		bid = 9554091
		,group = 95540
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(9610001) -> 
	#effect_data{
		bid = 9610001
		,group = 96100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9611001) -> 
	#effect_data{
		bid = 9611001
		,group = 96110
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9611011) -> 
	#effect_data{
		bid = 9611011
		,group = 96110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9611021) -> 
	#effect_data{
		bid = 9611021
		,group = 96110
		,target_type = attack
		,target_num = 2
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9613001) -> 
	#effect_data{
		bid = 9613001
		,group = 96130
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(9613011) -> 
	#effect_data{
		bid = 9613011
		,group = 96130
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'<',300}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9613021) -> 
	#effect_data{
		bid = 9613021
		,group = 96130
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9614001) -> 
	#effect_data{
		bid = 9614001
		,group = 96140
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '=<',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11801]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9614011) -> 
	#effect_data{
		bid = 9614011
		,group = 96140
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {order, '>',1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9620001) -> 
	#effect_data{
		bid = 9620001
		,group = 96200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9621001) -> 
	#effect_data{
		bid = 9621001
		,group = 96210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1800},{ignore_def,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9621101) -> 
	#effect_data{
		bid = 9621101
		,group = 96210
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10121]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9623001) -> 
	#effect_data{
		bid = 9623001
		,group = 96230
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1300},{buff, [23302]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9624001) -> 
	#effect_data{
		bid = 9624001
		,group = 96240
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10101]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9630001) -> 
	#effect_data{
		bid = 9630001
		,group = 96300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9631001) -> 
	#effect_data{
		bid = 9631001
		,group = 96310
		,target_type = enemy_face_col_max_num
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1130},{buff, [20602]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9631011) -> 
	#effect_data{
		bid = 9631011
		,group = 96310
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,condition_param = {career_type, 5}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20701]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9633001) -> 
	#effect_data{
		bid = 9633001
		,group = 96330
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [28001]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9634001) -> 
	#effect_data{
		bid = 9634001
		,group = 96340
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20805]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9640001) -> 
	#effect_data{
		bid = 9640001
		,group = 96400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9641001) -> 
	#effect_data{
		bid = 9641001
		,group = 96410
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,880},{buff, [21010]},{target_attr_by_career, [{4, [{hp_max, 70}]}]},{max_hurt,10000}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9642001) -> 
	#effect_data{
		bid = 9642001
		,group = 96420
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21011]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9643001) -> 
	#effect_data{
		bid = 9643001
		,group = 96430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1235}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9643301) -> 
	#effect_data{
		bid = 9643301
		,group = 96430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1235}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9643101) -> 
	#effect_data{
		bid = 9643101
		,group = 96430
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 9999}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9643102) -> 
	#effect_data{
		bid = 9643102
		,group = 96430
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 9999},{crit_ratio,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9644001) -> 
	#effect_data{
		bid = 9644001
		,group = 96440
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9650001) -> 
	#effect_data{
		bid = 9650001
		,group = 96500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9651001) -> 
	#effect_data{
		bid = 9651001
		,group = 96510
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9651011) -> 
	#effect_data{
		bid = 9651011
		,group = 96510
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(9651021) -> 
	#effect_data{
		bid = 9651021
		,group = 96510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '>=', 600}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9653001) -> 
	#effect_data{
		bid = 9653001
		,group = 96530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1760},{buff, [28001]}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9653021) -> 
	#effect_data{
		bid = 9653021
		,group = 96530
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9654001) -> 
	#effect_data{
		bid = 9654001
		,group = 96540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9654011) -> 
	#effect_data{
		bid = 9654011
		,group = 96540
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10161]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9655001) -> 
	#effect_data{
		bid = 9655001
		,group = 96550
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9660001) -> 
	#effect_data{
		bid = 9660001
		,group = 96600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9661001) -> 
	#effect_data{
		bid = 9661001
		,group = 96610
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20401]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9661101) -> 
	#effect_data{
		bid = 9661101
		,group = 96611
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20402]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9661201) -> 
	#effect_data{
		bid = 9661201
		,group = 96612
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20403]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9661301) -> 
	#effect_data{
		bid = 9661301
		,group = 96613
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20404]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9663001) -> 
	#effect_data{
		bid = 9663001
		,group = 96630
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20401]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9663101) -> 
	#effect_data{
		bid = 9663101
		,group = 96631
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20402]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9663201) -> 
	#effect_data{
		bid = 9663201
		,group = 96632
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20403]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9663301) -> 
	#effect_data{
		bid = 9663301
		,group = 96633
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20404]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9663501) -> 
	#effect_data{
		bid = 9663501
		,group = 96630
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 204}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9670001) -> 
	#effect_data{
		bid = 9670001
		,group = 96700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9671001) -> 
	#effect_data{
		bid = 9671001
		,group = 96710
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,810},{buff, [22602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9674001) -> 
	#effect_data{
		bid = 9674001
		,group = 96740
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9673001) -> 
	#effect_data{
		bid = 9673001
		,group = 96730
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9673101) -> 
	#effect_data{
		bid = 9673101
		,group = 96731
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9680001) -> 
	#effect_data{
		bid = 9680001
		,group = 96800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9681001) -> 
	#effect_data{
		bid = 9681001
		,group = 96810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 680}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9681101) -> 
	#effect_data{
		bid = 9681101
		,group = 96810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15001]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9683001) -> 
	#effect_data{
		bid = 9683001
		,group = 96830
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[9683101],[9683201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9683101) -> 
	#effect_data{
		bid = 9683101
		,group = 96830
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1090}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9683201) -> 
	#effect_data{
		bid = 9683201
		,group = 96830
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1850}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9684001) -> 
	#effect_data{
		bid = 9684001
		,group = 96840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9690001) -> 
	#effect_data{
		bid = 9690001
		,group = 96900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9691001) -> 
	#effect_data{
		bid = 9691001
		,group = 96910
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1030}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9691011) -> 
	#effect_data{
		bid = 9691011
		,group = 96910
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1870},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9693001) -> 
	#effect_data{
		bid = 9693001
		,group = 96930
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9693011) -> 
	#effect_data{
		bid = 9693011
		,group = 96930
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10211]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9694001) -> 
	#effect_data{
		bid = 9694001
		,group = 96940
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37210]},{self_buff, [10111]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9694002) -> 
	#effect_data{
		bid = 9694002
		,group = 96940
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37220]},{self_buff, [10112]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(9699001) -> 
	#effect_data{
		bid = 9699001
		,group = 96990
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9700001) -> 
	#effect_data{
		bid = 9700001
		,group = 97000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9701001) -> 
	#effect_data{
		bid = 9701001
		,group = 97010
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,650},{buff, [23001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9701002) -> 
	#effect_data{
		bid = 9701002
		,group = 97010
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,780},{buff, [23002]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(9701003) -> 
	#effect_data{
		bid = 9701003
		,group = 97010
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,930},{buff, [23002,23202]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(9703001) -> 
	#effect_data{
		bid = 9703001
		,group = 97030
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [28001]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9704001) -> 
	#effect_data{
		bid = 9704001
		,group = 97040
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9704101) -> 
	#effect_data{
		bid = 9704101
		,group = 97040
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9710101) -> 
	#effect_data{
		bid = 9710101
		,group = 97101
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 367}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9710004) -> 
	#effect_data{
		bid = 9710004
		,group = 97100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9710102) -> 
	#effect_data{
		bid = 9710102
		,group = 97102
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 383}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9710103) -> 
	#effect_data{
		bid = 9710103
		,group = 97103
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9711001) -> 
	#effect_data{
		bid = 9711001
		,group = 97110
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[37150,10806,10905]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9711101) -> 
	#effect_data{
		bid = 9711101
		,group = 97110
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10871,10931]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9713011) -> 
	#effect_data{
		bid = 9713011
		,group = 97130
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9713101) -> 
	#effect_data{
		bid = 9713101
		,group = 97130
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9714001) -> 
	#effect_data{
		bid = 9714001
		,group = 97140
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37160]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9714101) -> 
	#effect_data{
		bid = 9714101
		,group = 97140
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 97101}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(9721001) -> 
	#effect_data{
		bid = 9721001
		,group = 97210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2140}], 3210}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(9723001) -> 
	#effect_data{
		bid = 9723001
		,group = 97230
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(9723011) -> 
	#effect_data{
		bid = 9723011
		,group = 97230
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16501,19803]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(9723021) -> 
	#effect_data{
		bid = 9723021
		,group = 97230
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 200}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(9723041) -> 
	#effect_data{
		bid = 9723041
		,group = 97230
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_by_camp_type, [{5, [11811]}]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(9730001) -> 
	#effect_data{
		bid = 9730001
		,group = 97300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9731001) -> 
	#effect_data{
		bid = 9731001
		,group = 97310
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,880},{buff, [21010]},{target_attr_by_career, [{4, [{hp_max, 70}]}]},{max_hurt,10000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9732001) -> 
	#effect_data{
		bid = 9732001
		,group = 97320
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21011]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(9733001) -> 
	#effect_data{
		bid = 9733001
		,group = 97330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1235}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9733301) -> 
	#effect_data{
		bid = 9733301
		,group = 97330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1235}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9733101) -> 
	#effect_data{
		bid = 9733101
		,group = 97330
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 9999}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9734001) -> 
	#effect_data{
		bid = 9734001
		,group = 97340
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9739001) -> 
	#effect_data{
		bid = 9739001
		,group = 97390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9740001) -> 
	#effect_data{
		bid = 9740001
		,group = 97400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9741001) -> 
	#effect_data{
		bid = 9741001
		,group = 97410
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9741011) -> 
	#effect_data{
		bid = 9741011
		,group = 97410
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{target_to_self_buff,[30101]},{buff, [30102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9743001) -> 
	#effect_data{
		bid = 9743001
		,group = 97430
		,target_type = enemy_face_col_max_num
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1430},{buff, [21011]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9744001) -> 
	#effect_data{
		bid = 9744001
		,group = 97440
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9744011) -> 
	#effect_data{
		bid = 9744011
		,group = 97440
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 5}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24502]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,1000},{2,1000},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9744021) -> 
	#effect_data{
		bid = 9744021
		,group = 97440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9750001) -> 
	#effect_data{
		bid = 9750001
		,group = 97500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9751001) -> 
	#effect_data{
		bid = 9751001
		,group = 97510
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860},{buff, [21202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9753001) -> 
	#effect_data{
		bid = 9753001
		,group = 97530
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9754001) -> 
	#effect_data{
		bid = 9754001
		,group = 97540
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{crit_hurt,150},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(9760001) -> 
	#effect_data{
		bid = 9760001
		,group = 97600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9761001) -> 
	#effect_data{
		bid = 9761001
		,group = 97610
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(9763001) -> 
	#effect_data{
		bid = 9763001
		,group = 97630
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10881]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9773001) -> 
	#effect_data{
		bid = 9773001
		,group = 97730
		,target_type = last_target
		,target_num = 2
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9773101) -> 
	#effect_data{
		bid = 9773101
		,group = 97730
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10232,10404]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9780001) -> 
	#effect_data{
		bid = 9780001
		,group = 97800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9781001) -> 
	#effect_data{
		bid = 9781001
		,group = 97810
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1070},{buff, [28001]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,600},{2,300},{3,100},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(9783001) -> 
	#effect_data{
		bid = 9783001
		,group = 97830
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9789001) -> 
	#effect_data{
		bid = 9789001
		,group = 97890
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(_)->undefined.

get_skill_id_by_group(91500, 1) -> 915001;
get_skill_id_by_group(91510, 1) -> 915101;
get_skill_id_by_group(91520, 1) -> 915201;
get_skill_id_by_group(91530, 1) -> 915301;
get_skill_id_by_group(91540, 1) -> 915401;
get_skill_id_by_group(52850, 1) -> 915901;
get_skill_id_by_group(91551, 1) -> 915511;
get_skill_id_by_group(91552, 1) -> 915521;
get_skill_id_by_group(91553, 1) -> 915531;
get_skill_id_by_group(91554, 1) -> 915541;
get_skill_id_by_group(91555, 1) -> 915551;
get_skill_id_by_group(91600, 1) -> 916001;
get_skill_id_by_group(91610, 1) -> 916101;
get_skill_id_by_group(91620, 1) -> 916201;
get_skill_id_by_group(91630, 1) -> 916301;
get_skill_id_by_group(91640, 1) -> 916401;
get_skill_id_by_group(91651, 1) -> 916511;
get_skill_id_by_group(91652, 1) -> 916521;
get_skill_id_by_group(91653, 1) -> 916531;
get_skill_id_by_group(91654, 1) -> 916541;
get_skill_id_by_group(91655, 1) -> 916551;
get_skill_id_by_group(91700, 1) -> 917001;
get_skill_id_by_group(91710, 1) -> 917101;
get_skill_id_by_group(91720, 1) -> 917201;
get_skill_id_by_group(91730, 1) -> 917301;
get_skill_id_by_group(91740, 1) -> 917401;
get_skill_id_by_group(91751, 1) -> 917511;
get_skill_id_by_group(91752, 1) -> 917521;
get_skill_id_by_group(91753, 1) -> 917531;
get_skill_id_by_group(91754, 1) -> 917541;
get_skill_id_by_group(91755, 1) -> 917551;
get_skill_id_by_group(91760, 1) -> 917601;
get_skill_id_by_group(91800, 1) -> 918001;
get_skill_id_by_group(91810, 1) -> 918101;
get_skill_id_by_group(91830, 1) -> 918201;
get_skill_id_by_group(91820, 1) -> 918301;
get_skill_id_by_group(91830, 1) -> 918401;
get_skill_id_by_group(91851, 1) -> 918511;
get_skill_id_by_group(91852, 1) -> 918521;
get_skill_id_by_group(91853, 1) -> 918531;
get_skill_id_by_group(91854, 1) -> 918541;
get_skill_id_by_group(91855, 1) -> 918551;
get_skill_id_by_group(91900, 1) -> 919001;
get_skill_id_by_group(91910, 1) -> 919101;
get_skill_id_by_group(91910, 2) -> 919102;
get_skill_id_by_group(91910, 3) -> 919103;
get_skill_id_by_group(91930, 1) -> 919201;
get_skill_id_by_group(91940, 1) -> 919401;
get_skill_id_by_group(91950, 1) -> 919501;
get_skill_id_by_group(91960, 1) -> 919601;
get_skill_id_by_group(91970, 1) -> 919701;
get_skill_id_by_group(92000, 1) -> 920001;
get_skill_id_by_group(92001, 1) -> 920002;
get_skill_id_by_group(92010, 1) -> 920101;
get_skill_id_by_group(92010, 2) -> 920102;
get_skill_id_by_group(92010, 3) -> 920103;
get_skill_id_by_group(92020, 1) -> 920201;
get_skill_id_by_group(92021, 2) -> 920202;
get_skill_id_by_group(92022, 3) -> 920203;
get_skill_id_by_group(92030, 1) -> 920301;
get_skill_id_by_group(92030, 2) -> 920302;
get_skill_id_by_group(92030, 3) -> 920303;
get_skill_id_by_group(92040, 1) -> 920401;
get_skill_id_by_group(92040, 2) -> 920402;
get_skill_id_by_group(92040, 3) -> 920403;
get_skill_id_by_group(92050, 1) -> 920501;
get_skill_id_by_group(92100, 1) -> 921001;
get_skill_id_by_group(92110, 1) -> 921101;
get_skill_id_by_group(92110, 2) -> 921102;
get_skill_id_by_group(92110, 3) -> 921103;
get_skill_id_by_group(92120, 1) -> 921201;
get_skill_id_by_group(92120, 2) -> 921202;
get_skill_id_by_group(92120, 3) -> 921203;
get_skill_id_by_group(92130, 1) -> 921301;
get_skill_id_by_group(92130, 2) -> 921302;
get_skill_id_by_group(92130, 3) -> 921303;
get_skill_id_by_group(92140, 1) -> 921401;
get_skill_id_by_group(92140, 2) -> 921402;
get_skill_id_by_group(92140, 3) -> 921403;
get_skill_id_by_group(92150, 1) -> 921501;
get_skill_id_by_group(92200, 1) -> 922001;
get_skill_id_by_group(92210, 1) -> 922101;
get_skill_id_by_group(92210, 2) -> 922102;
get_skill_id_by_group(92210, 3) -> 922103;
get_skill_id_by_group(92220, 1) -> 922201;
get_skill_id_by_group(92220, 2) -> 922202;
get_skill_id_by_group(92220, 3) -> 922203;
get_skill_id_by_group(92230, 1) -> 922301;
get_skill_id_by_group(92230, 2) -> 922302;
get_skill_id_by_group(92230, 3) -> 922303;
get_skill_id_by_group(92240, 1) -> 922401;
get_skill_id_by_group(92240, 2) -> 922402;
get_skill_id_by_group(92240, 3) -> 922403;
get_skill_id_by_group(92250, 1) -> 922501;
get_skill_id_by_group(92300, 1) -> 923001;
get_skill_id_by_group(92301, 1) -> 923002;
get_skill_id_by_group(92302, 1) -> 923003;
get_skill_id_by_group(92303, 1) -> 923004;
get_skill_id_by_group(92310, 1) -> 923101;
get_skill_id_by_group(92310, 2) -> 923102;
get_skill_id_by_group(92310, 3) -> 923103;
get_skill_id_by_group(92320, 1) -> 923201;
get_skill_id_by_group(92320, 2) -> 923202;
get_skill_id_by_group(92320, 3) -> 923203;
get_skill_id_by_group(92330, 1) -> 923301;
get_skill_id_by_group(92330, 2) -> 923302;
get_skill_id_by_group(92330, 3) -> 923303;
get_skill_id_by_group(92340, 1) -> 923401;
get_skill_id_by_group(92340, 2) -> 923402;
get_skill_id_by_group(92340, 3) -> 923403;
get_skill_id_by_group(92350, 1) -> 923501;
get_skill_id_by_group(92400, 1) -> 924001;
get_skill_id_by_group(92410, 1) -> 924101;
get_skill_id_by_group(92410, 2) -> 924102;
get_skill_id_by_group(92410, 3) -> 924103;
get_skill_id_by_group(92420, 1) -> 924201;
get_skill_id_by_group(92420, 2) -> 924202;
get_skill_id_by_group(92420, 3) -> 924203;
get_skill_id_by_group(92430, 1) -> 924301;
get_skill_id_by_group(92430, 2) -> 924302;
get_skill_id_by_group(92430, 3) -> 924303;
get_skill_id_by_group(92440, 1) -> 924401;
get_skill_id_by_group(92440, 2) -> 924402;
get_skill_id_by_group(92440, 3) -> 924403;
get_skill_id_by_group(92401, 1) -> 924011;
get_skill_id_by_group(92411, 1) -> 924111;
get_skill_id_by_group(92411, 2) -> 924112;
get_skill_id_by_group(92411, 3) -> 924113;
get_skill_id_by_group(92431, 1) -> 924311;
get_skill_id_by_group(92431, 2) -> 924312;
get_skill_id_by_group(92431, 3) -> 924313;
get_skill_id_by_group(92402, 1) -> 924021;
get_skill_id_by_group(92412, 1) -> 924121;
get_skill_id_by_group(92412, 2) -> 924122;
get_skill_id_by_group(92412, 3) -> 924123;
get_skill_id_by_group(92432, 1) -> 924321;
get_skill_id_by_group(92432, 2) -> 924322;
get_skill_id_by_group(92432, 3) -> 924323;
get_skill_id_by_group(92403, 1) -> 924031;
get_skill_id_by_group(92413, 1) -> 924131;
get_skill_id_by_group(92413, 2) -> 924132;
get_skill_id_by_group(92413, 3) -> 924133;
get_skill_id_by_group(92433, 1) -> 924331;
get_skill_id_by_group(92433, 2) -> 924332;
get_skill_id_by_group(92433, 3) -> 924333;
get_skill_id_by_group(92450, 1) -> 924501;
get_skill_id_by_group(92500, 1) -> 925001;
get_skill_id_by_group(92501, 1) -> 925011;
get_skill_id_by_group(92502, 1) -> 925021;
get_skill_id_by_group(92503, 1) -> 925031;
get_skill_id_by_group(92510, 1) -> 925101;
get_skill_id_by_group(92510, 2) -> 925102;
get_skill_id_by_group(92510, 3) -> 925103;
get_skill_id_by_group(92520, 1) -> 925201;
get_skill_id_by_group(92520, 2) -> 925202;
get_skill_id_by_group(92520, 3) -> 925203;
get_skill_id_by_group(92530, 1) -> 925301;
get_skill_id_by_group(92530, 2) -> 925302;
get_skill_id_by_group(92530, 3) -> 925303;
get_skill_id_by_group(92540, 1) -> 925401;
get_skill_id_by_group(92540, 2) -> 925402;
get_skill_id_by_group(92540, 3) -> 925403;
get_skill_id_by_group(92590, 1) -> 925901;
get_skill_id_by_group(92600, 1) -> 926001;
get_skill_id_by_group(92610, 1) -> 926101;
get_skill_id_by_group(92610, 2) -> 926102;
get_skill_id_by_group(92610, 3) -> 926103;
get_skill_id_by_group(92611, 1) -> 926111;
get_skill_id_by_group(92611, 2) -> 926112;
get_skill_id_by_group(92611, 3) -> 926113;
get_skill_id_by_group(92612, 1) -> 926121;
get_skill_id_by_group(92612, 2) -> 926122;
get_skill_id_by_group(92612, 3) -> 926123;
get_skill_id_by_group(92613, 1) -> 926131;
get_skill_id_by_group(92613, 2) -> 926132;
get_skill_id_by_group(92613, 3) -> 926133;
get_skill_id_by_group(92620, 1) -> 926201;
get_skill_id_by_group(92620, 2) -> 926202;
get_skill_id_by_group(92620, 3) -> 926203;
get_skill_id_by_group(92630, 1) -> 926301;
get_skill_id_by_group(92630, 2) -> 926302;
get_skill_id_by_group(92630, 3) -> 926303;
get_skill_id_by_group(92640, 1) -> 926401;
get_skill_id_by_group(92640, 2) -> 926402;
get_skill_id_by_group(92640, 3) -> 926403;
get_skill_id_by_group(70050, 1) -> 700501;
get_skill_id_by_group(92700, 1) -> 927001;
get_skill_id_by_group(92710, 1) -> 927101;
get_skill_id_by_group(92710, 2) -> 927102;
get_skill_id_by_group(92710, 3) -> 927103;
get_skill_id_by_group(92720, 1) -> 927201;
get_skill_id_by_group(92720, 2) -> 927202;
get_skill_id_by_group(92720, 3) -> 927203;
get_skill_id_by_group(92730, 1) -> 927301;
get_skill_id_by_group(92730, 2) -> 927302;
get_skill_id_by_group(92730, 3) -> 927303;
get_skill_id_by_group(92731, 1) -> 927311;
get_skill_id_by_group(92732, 2) -> 927312;
get_skill_id_by_group(92733, 3) -> 927313;
get_skill_id_by_group(92740, 1) -> 927401;
get_skill_id_by_group(92740, 2) -> 927402;
get_skill_id_by_group(92740, 3) -> 927403;
get_skill_id_by_group(92760, 1) -> 927601;
get_skill_id_by_group(92770, 1) -> 927701;
get_skill_id_by_group(92800, 1) -> 928001;
get_skill_id_by_group(92801, 1) -> 928002;
get_skill_id_by_group(92802, 1) -> 928003;
get_skill_id_by_group(92803, 1) -> 928004;
get_skill_id_by_group(92810, 1) -> 928101;
get_skill_id_by_group(92810, 2) -> 928102;
get_skill_id_by_group(92810, 3) -> 928103;
get_skill_id_by_group(92820, 1) -> 928201;
get_skill_id_by_group(92820, 2) -> 928202;
get_skill_id_by_group(92820, 3) -> 928203;
get_skill_id_by_group(92830, 1) -> 928301;
get_skill_id_by_group(92830, 2) -> 928302;
get_skill_id_by_group(92830, 3) -> 928303;
get_skill_id_by_group(92840, 1) -> 928401;
get_skill_id_by_group(92840, 2) -> 928402;
get_skill_id_by_group(92840, 3) -> 928403;
get_skill_id_by_group(92850, 1) -> 928501;
get_skill_id_by_group(75001, 3) -> 750009;
get_skill_id_by_group(92900, 1) -> 929001;
get_skill_id_by_group(92910, 1) -> 929101;
get_skill_id_by_group(92910, 2) -> 929102;
get_skill_id_by_group(92910, 3) -> 929103;
get_skill_id_by_group(92919, 1) -> 929191;
get_skill_id_by_group(92919, 2) -> 929192;
get_skill_id_by_group(92919, 3) -> 929193;
get_skill_id_by_group(92930, 1) -> 929301;
get_skill_id_by_group(92930, 2) -> 929302;
get_skill_id_by_group(92930, 3) -> 929303;
get_skill_id_by_group(92940, 1) -> 929401;
get_skill_id_by_group(92940, 2) -> 929402;
get_skill_id_by_group(92940, 3) -> 929403;
get_skill_id_by_group(92950, 1) -> 929501;
get_skill_id_by_group(93000, 1) -> 930001;
get_skill_id_by_group(93010, 1) -> 930101;
get_skill_id_by_group(93010, 2) -> 930102;
get_skill_id_by_group(93010, 3) -> 930103;
get_skill_id_by_group(93020, 1) -> 930201;
get_skill_id_by_group(93020, 2) -> 930202;
get_skill_id_by_group(93020, 3) -> 930203;
get_skill_id_by_group(93030, 1) -> 930301;
get_skill_id_by_group(93030, 2) -> 930302;
get_skill_id_by_group(93030, 3) -> 930303;
get_skill_id_by_group(93040, 1) -> 930401;
get_skill_id_by_group(93040, 2) -> 930402;
get_skill_id_by_group(93040, 3) -> 930403;
get_skill_id_by_group(93050, 1) -> 930501;
get_skill_id_by_group(93050, 2) -> 930502;
get_skill_id_by_group(93050, 3) -> 930503;
get_skill_id_by_group(70021, 0) -> 700206;
get_skill_id_by_group(99900, 1) -> 999001;
get_skill_id_by_group(99800, 1) -> 998001;
get_skill_id_by_group(93100, 1) -> 931001;
get_skill_id_by_group(93110, 1) -> 931101;
get_skill_id_by_group(93110, 2) -> 931102;
get_skill_id_by_group(93110, 3) -> 931103;
get_skill_id_by_group(93120, 1) -> 931201;
get_skill_id_by_group(93120, 2) -> 931202;
get_skill_id_by_group(93120, 3) -> 931203;
get_skill_id_by_group(93130, 1) -> 931301;
get_skill_id_by_group(93130, 2) -> 931302;
get_skill_id_by_group(93130, 3) -> 931303;
get_skill_id_by_group(93131, 1) -> 931311;
get_skill_id_by_group(93131, 2) -> 931312;
get_skill_id_by_group(93131, 3) -> 931313;
get_skill_id_by_group(93132, 1) -> 931321;
get_skill_id_by_group(93132, 2) -> 931322;
get_skill_id_by_group(93132, 3) -> 931323;
get_skill_id_by_group(93133, 1) -> 931331;
get_skill_id_by_group(93133, 2) -> 931332;
get_skill_id_by_group(93133, 3) -> 931333;
get_skill_id_by_group(93140, 1) -> 931401;
get_skill_id_by_group(93140, 2) -> 931402;
get_skill_id_by_group(93140, 3) -> 931403;
get_skill_id_by_group(93190, 1) -> 931901;
get_skill_id_by_group(93190, 2) -> 931902;
get_skill_id_by_group(93190, 3) -> 931903;
get_skill_id_by_group(93200, 1) -> 932001;
get_skill_id_by_group(93210, 1) -> 932101;
get_skill_id_by_group(93210, 2) -> 932102;
get_skill_id_by_group(93210, 3) -> 932103;
get_skill_id_by_group(93220, 1) -> 932201;
get_skill_id_by_group(93220, 2) -> 932202;
get_skill_id_by_group(93220, 3) -> 932203;
get_skill_id_by_group(93230, 1) -> 932301;
get_skill_id_by_group(93230, 2) -> 932302;
get_skill_id_by_group(93230, 3) -> 932303;
get_skill_id_by_group(93240, 1) -> 932401;
get_skill_id_by_group(93240, 2) -> 932402;
get_skill_id_by_group(93240, 3) -> 932403;
get_skill_id_by_group(93290, 1) -> 932901;
get_skill_id_by_group(93290, 2) -> 932902;
get_skill_id_by_group(93290, 3) -> 932903;
get_skill_id_by_group(93300, 1) -> 933001;
get_skill_id_by_group(93310, 1) -> 933101;
get_skill_id_by_group(93310, 2) -> 933102;
get_skill_id_by_group(93310, 3) -> 933103;
get_skill_id_by_group(93320, 1) -> 933201;
get_skill_id_by_group(93320, 2) -> 933202;
get_skill_id_by_group(93320, 3) -> 933203;
get_skill_id_by_group(93330, 1) -> 933301;
get_skill_id_by_group(93330, 2) -> 933302;
get_skill_id_by_group(93330, 3) -> 933303;
get_skill_id_by_group(93340, 1) -> 933401;
get_skill_id_by_group(93340, 2) -> 933402;
get_skill_id_by_group(93340, 3) -> 933403;
get_skill_id_by_group(93350, 1) -> 933501;
get_skill_id_by_group(93350, 2) -> 933502;
get_skill_id_by_group(93350, 3) -> 933503;
get_skill_id_by_group(93360, 1) -> 935601;
get_skill_id_by_group(93390, 1) -> 933901;
get_skill_id_by_group(93390, 2) -> 933902;
get_skill_id_by_group(93390, 3) -> 933903;
get_skill_id_by_group(93400, 1) -> 934001;
get_skill_id_by_group(93410, 1) -> 934101;
get_skill_id_by_group(93410, 2) -> 934102;
get_skill_id_by_group(93410, 3) -> 934103;
get_skill_id_by_group(93411, 1) -> 934111;
get_skill_id_by_group(93411, 2) -> 934112;
get_skill_id_by_group(93411, 3) -> 934113;
get_skill_id_by_group(93412, 1) -> 934121;
get_skill_id_by_group(93412, 2) -> 934122;
get_skill_id_by_group(93412, 3) -> 934123;
get_skill_id_by_group(93413, 1) -> 934131;
get_skill_id_by_group(93413, 2) -> 934132;
get_skill_id_by_group(93413, 3) -> 934133;
get_skill_id_by_group(93420, 1) -> 934201;
get_skill_id_by_group(93420, 2) -> 934202;
get_skill_id_by_group(93420, 3) -> 934203;
get_skill_id_by_group(93430, 1) -> 934301;
get_skill_id_by_group(93430, 2) -> 934302;
get_skill_id_by_group(93430, 3) -> 934303;
get_skill_id_by_group(93431, 1) -> 934311;
get_skill_id_by_group(93431, 2) -> 934312;
get_skill_id_by_group(93431, 3) -> 934313;
get_skill_id_by_group(93432, 1) -> 934321;
get_skill_id_by_group(93432, 2) -> 934322;
get_skill_id_by_group(93432, 3) -> 934323;
get_skill_id_by_group(93433, 1) -> 934331;
get_skill_id_by_group(93433, 2) -> 934332;
get_skill_id_by_group(93433, 3) -> 934333;
get_skill_id_by_group(93440, 1) -> 934401;
get_skill_id_by_group(93440, 2) -> 934402;
get_skill_id_by_group(93440, 3) -> 934403;
get_skill_id_by_group(93450, 1) -> 934501;
get_skill_id_by_group(93490, 1) -> 934901;
get_skill_id_by_group(93490, 2) -> 934902;
get_skill_id_by_group(93490, 3) -> 934903;
get_skill_id_by_group(93500, 1) -> 935001;
get_skill_id_by_group(93510, 1) -> 935101;
get_skill_id_by_group(93510, 2) -> 935102;
get_skill_id_by_group(93510, 3) -> 935103;
get_skill_id_by_group(93520, 1) -> 935201;
get_skill_id_by_group(93520, 2) -> 935202;
get_skill_id_by_group(93520, 3) -> 935203;
get_skill_id_by_group(93530, 1) -> 935301;
get_skill_id_by_group(93530, 2) -> 935302;
get_skill_id_by_group(93530, 3) -> 935303;
get_skill_id_by_group(93540, 1) -> 935401;
get_skill_id_by_group(93540, 2) -> 935402;
get_skill_id_by_group(93540, 3) -> 935403;
get_skill_id_by_group(93550, 1) -> 935501;
get_skill_id_by_group(93590, 1) -> 935901;
get_skill_id_by_group(93590, 2) -> 935902;
get_skill_id_by_group(93590, 3) -> 935903;
get_skill_id_by_group(93600, 1) -> 936001;
get_skill_id_by_group(93610, 1) -> 936101;
get_skill_id_by_group(93610, 2) -> 936102;
get_skill_id_by_group(93610, 3) -> 936103;
get_skill_id_by_group(93620, 1) -> 936201;
get_skill_id_by_group(93620, 2) -> 936202;
get_skill_id_by_group(93620, 3) -> 936936;
get_skill_id_by_group(93630, 1) -> 936301;
get_skill_id_by_group(93630, 2) -> 936302;
get_skill_id_by_group(93630, 3) -> 936303;
get_skill_id_by_group(93640, 1) -> 936401;
get_skill_id_by_group(93640, 2) -> 936402;
get_skill_id_by_group(93640, 3) -> 936403;
get_skill_id_by_group(93650, 1) -> 936501;
get_skill_id_by_group(93660, 1) -> 936601;
get_skill_id_by_group(93690, 1) -> 936901;
get_skill_id_by_group(93690, 2) -> 936902;
get_skill_id_by_group(93690, 3) -> 936903;
get_skill_id_by_group(93700, 1) -> 937001;
get_skill_id_by_group(93710, 1) -> 937101;
get_skill_id_by_group(93710, 2) -> 937102;
get_skill_id_by_group(93710, 3) -> 937103;
get_skill_id_by_group(93720, 1) -> 937201;
get_skill_id_by_group(93720, 2) -> 937202;
get_skill_id_by_group(93720, 3) -> 937203;
get_skill_id_by_group(93730, 1) -> 937301;
get_skill_id_by_group(93730, 2) -> 937302;
get_skill_id_by_group(93730, 3) -> 937303;
get_skill_id_by_group(93731, 1) -> 937311;
get_skill_id_by_group(93731, 2) -> 937312;
get_skill_id_by_group(93731, 3) -> 937313;
get_skill_id_by_group(93732, 1) -> 937321;
get_skill_id_by_group(93732, 2) -> 937322;
get_skill_id_by_group(93732, 3) -> 937323;
get_skill_id_by_group(93733, 1) -> 937331;
get_skill_id_by_group(93733, 2) -> 937332;
get_skill_id_by_group(93733, 3) -> 937333;
get_skill_id_by_group(93740, 1) -> 937401;
get_skill_id_by_group(93740, 2) -> 937402;
get_skill_id_by_group(93740, 3) -> 937403;
get_skill_id_by_group(70060, 1) -> 700601;
get_skill_id_by_group(93790, 1) -> 937901;
get_skill_id_by_group(93790, 2) -> 937902;
get_skill_id_by_group(93790, 3) -> 937903;
get_skill_id_by_group(93800, 1) -> 938001;
get_skill_id_by_group(93801, 1) -> 938011;
get_skill_id_by_group(93802, 1) -> 938021;
get_skill_id_by_group(93803, 1) -> 938031;
get_skill_id_by_group(93810, 1) -> 938101;
get_skill_id_by_group(93810, 2) -> 938102;
get_skill_id_by_group(93810, 3) -> 938103;
get_skill_id_by_group(93820, 1) -> 938201;
get_skill_id_by_group(93820, 2) -> 938202;
get_skill_id_by_group(93820, 3) -> 938203;
get_skill_id_by_group(93830, 1) -> 938301;
get_skill_id_by_group(93830, 2) -> 938302;
get_skill_id_by_group(93830, 3) -> 938303;
get_skill_id_by_group(93840, 1) -> 938401;
get_skill_id_by_group(93840, 2) -> 938402;
get_skill_id_by_group(93840, 3) -> 938403;
get_skill_id_by_group(93890, 1) -> 938901;
get_skill_id_by_group(93890, 2) -> 938902;
get_skill_id_by_group(93890, 3) -> 938903;
get_skill_id_by_group(93900, 1) -> 939001;
get_skill_id_by_group(93910, 1) -> 939101;
get_skill_id_by_group(93910, 2) -> 939102;
get_skill_id_by_group(93910, 3) -> 939103;
get_skill_id_by_group(93919, 1) -> 939191;
get_skill_id_by_group(93919, 2) -> 939192;
get_skill_id_by_group(93919, 3) -> 939193;
get_skill_id_by_group(93930, 1) -> 939301;
get_skill_id_by_group(93930, 2) -> 939302;
get_skill_id_by_group(93930, 3) -> 939303;
get_skill_id_by_group(93940, 1) -> 939401;
get_skill_id_by_group(93940, 2) -> 939402;
get_skill_id_by_group(93940, 3) -> 939403;
get_skill_id_by_group(93950, 1) -> 939501;
get_skill_id_by_group(93990, 1) -> 939901;
get_skill_id_by_group(93990, 2) -> 939902;
get_skill_id_by_group(93990, 3) -> 939903;
get_skill_id_by_group(94000, 1) -> 940001;
get_skill_id_by_group(94010, 1) -> 940101;
get_skill_id_by_group(94010, 2) -> 940102;
get_skill_id_by_group(94010, 3) -> 940103;
get_skill_id_by_group(94020, 1) -> 940201;
get_skill_id_by_group(94020, 2) -> 940202;
get_skill_id_by_group(94020, 3) -> 940203;
get_skill_id_by_group(94030, 1) -> 940301;
get_skill_id_by_group(94030, 2) -> 940302;
get_skill_id_by_group(94030, 3) -> 940303;
get_skill_id_by_group(94040, 1) -> 940401;
get_skill_id_by_group(94040, 2) -> 940402;
get_skill_id_by_group(94040, 3) -> 940403;
get_skill_id_by_group(94050, 1) -> 940501;
get_skill_id_by_group(94090, 1) -> 940901;
get_skill_id_by_group(94090, 2) -> 940902;
get_skill_id_by_group(94090, 3) -> 940903;
get_skill_id_by_group(94100, 1) -> 941001;
get_skill_id_by_group(94110, 1) -> 941101;
get_skill_id_by_group(94110, 2) -> 941102;
get_skill_id_by_group(94110, 3) -> 941103;
get_skill_id_by_group(94120, 1) -> 941201;
get_skill_id_by_group(94120, 2) -> 941202;
get_skill_id_by_group(94120, 3) -> 941203;
get_skill_id_by_group(94130, 1) -> 941301;
get_skill_id_by_group(94130, 2) -> 941302;
get_skill_id_by_group(94130, 3) -> 941303;
get_skill_id_by_group(94140, 1) -> 941401;
get_skill_id_by_group(94140, 2) -> 941402;
get_skill_id_by_group(94140, 3) -> 941403;
get_skill_id_by_group(94200, 1) -> 942001;
get_skill_id_by_group(94210, 1) -> 942101;
get_skill_id_by_group(94210, 2) -> 942102;
get_skill_id_by_group(94210, 3) -> 942103;
get_skill_id_by_group(94220, 1) -> 942201;
get_skill_id_by_group(94220, 2) -> 942202;
get_skill_id_by_group(94220, 3) -> 942203;
get_skill_id_by_group(94230, 1) -> 942301;
get_skill_id_by_group(94230, 2) -> 942302;
get_skill_id_by_group(94230, 3) -> 942303;
get_skill_id_by_group(94240, 1) -> 942401;
get_skill_id_by_group(94240, 2) -> 942402;
get_skill_id_by_group(94240, 3) -> 942403;
get_skill_id_by_group(94290, 1) -> 942901;
get_skill_id_by_group(94300, 1) -> 943001;
get_skill_id_by_group(94310, 1) -> 943101;
get_skill_id_by_group(94310, 2) -> 943102;
get_skill_id_by_group(94310, 3) -> 943103;
get_skill_id_by_group(94320, 1) -> 943201;
get_skill_id_by_group(94320, 2) -> 943202;
get_skill_id_by_group(94320, 3) -> 943203;
get_skill_id_by_group(94330, 1) -> 943301;
get_skill_id_by_group(94330, 2) -> 943302;
get_skill_id_by_group(94330, 3) -> 943303;
get_skill_id_by_group(94340, 1) -> 943401;
get_skill_id_by_group(94340, 2) -> 943402;
get_skill_id_by_group(94340, 3) -> 943403;
get_skill_id_by_group(94350, 1) -> 943501;
get_skill_id_by_group(94350, 2) -> 943502;
get_skill_id_by_group(94350, 3) -> 943503;
get_skill_id_by_group(94400, 1) -> 944001;
get_skill_id_by_group(94410, 1) -> 944101;
get_skill_id_by_group(94410, 2) -> 944102;
get_skill_id_by_group(94410, 3) -> 944103;
get_skill_id_by_group(94420, 1) -> 944201;
get_skill_id_by_group(94420, 2) -> 944202;
get_skill_id_by_group(94420, 3) -> 944203;
get_skill_id_by_group(94430, 1) -> 944301;
get_skill_id_by_group(94430, 2) -> 944302;
get_skill_id_by_group(94430, 3) -> 944303;
get_skill_id_by_group(94440, 1) -> 944401;
get_skill_id_by_group(94440, 2) -> 944402;
get_skill_id_by_group(94440, 3) -> 944403;
get_skill_id_by_group(94490, 1) -> 944901;
get_skill_id_by_group(94500, 1) -> 945001;
get_skill_id_by_group(94510, 1) -> 945101;
get_skill_id_by_group(94510, 2) -> 945102;
get_skill_id_by_group(94510, 3) -> 945103;
get_skill_id_by_group(94520, 1) -> 945201;
get_skill_id_by_group(94520, 2) -> 945202;
get_skill_id_by_group(94520, 3) -> 945203;
get_skill_id_by_group(94530, 1) -> 945301;
get_skill_id_by_group(94530, 2) -> 945302;
get_skill_id_by_group(94530, 3) -> 945303;
get_skill_id_by_group(94540, 1) -> 945401;
get_skill_id_by_group(94540, 2) -> 945402;
get_skill_id_by_group(94540, 3) -> 945403;
get_skill_id_by_group(94590, 1) -> 945901;
get_skill_id_by_group(95000, 1) -> 950001;
get_skill_id_by_group(95010, 1) -> 950101;
get_skill_id_by_group(95100, 1) -> 951001;
get_skill_id_by_group(95110, 1) -> 951101;
get_skill_id_by_group(95111, 1) -> 951111;
get_skill_id_by_group(95120, 1) -> 951201;
get_skill_id_by_group(95121, 1) -> 951211;
get_skill_id_by_group(95130, 1) -> 951301;
get_skill_id_by_group(95140, 1) -> 951401;
get_skill_id_by_group(95180, 1) -> 951801;
get_skill_id_by_group(95200, 1) -> 952001;
get_skill_id_by_group(95210, 1) -> 952101;
get_skill_id_by_group(95211, 1) -> 952111;
get_skill_id_by_group(95220, 1) -> 952201;
get_skill_id_by_group(95221, 1) -> 952211;
get_skill_id_by_group(95230, 1) -> 952301;
get_skill_id_by_group(95240, 1) -> 952401;
get_skill_id_by_group(95280, 1) -> 952801;
get_skill_id_by_group(95300, 1) -> 953001;
get_skill_id_by_group(95310, 1) -> 953101;
get_skill_id_by_group(95311, 1) -> 953111;
get_skill_id_by_group(95320, 1) -> 953201;
get_skill_id_by_group(95321, 1) -> 953211;
get_skill_id_by_group(95330, 1) -> 953301;
get_skill_id_by_group(95340, 1) -> 953401;
get_skill_id_by_group(95380, 1) -> 953801;
get_skill_id_by_group(95400, 1) -> 954001;
get_skill_id_by_group(95410, 1) -> 954101;
get_skill_id_by_group(95411, 1) -> 954111;
get_skill_id_by_group(95420, 1) -> 954201;
get_skill_id_by_group(95421, 1) -> 954211;
get_skill_id_by_group(95430, 1) -> 954301;
get_skill_id_by_group(95440, 1) -> 954401;
get_skill_id_by_group(95480, 1) -> 954801;
get_skill_id_by_group(95500, 1) -> 955001;
get_skill_id_by_group(95510, 1) -> 955101;
get_skill_id_by_group(95511, 1) -> 955111;
get_skill_id_by_group(95520, 1) -> 955201;
get_skill_id_by_group(95521, 1) -> 955211;
get_skill_id_by_group(95530, 1) -> 955301;
get_skill_id_by_group(95540, 1) -> 955401;
get_skill_id_by_group(95580, 1) -> 955801;
get_skill_id_by_group(96100, 1) -> 961001;
get_skill_id_by_group(96110, 1) -> 961101;
get_skill_id_by_group(96120, 1) -> 961201;
get_skill_id_by_group(96130, 1) -> 961301;
get_skill_id_by_group(96140, 1) -> 961401;
get_skill_id_by_group(96200, 1) -> 962001;
get_skill_id_by_group(96210, 1) -> 962101;
get_skill_id_by_group(96220, 1) -> 962201;
get_skill_id_by_group(96230, 1) -> 962301;
get_skill_id_by_group(96240, 1) -> 962401;
get_skill_id_by_group(96300, 1) -> 963001;
get_skill_id_by_group(96310, 1) -> 963101;
get_skill_id_by_group(96320, 1) -> 963201;
get_skill_id_by_group(96330, 1) -> 963301;
get_skill_id_by_group(96340, 1) -> 963401;
get_skill_id_by_group(96400, 1) -> 964001;
get_skill_id_by_group(96410, 1) -> 964101;
get_skill_id_by_group(96420, 1) -> 964201;
get_skill_id_by_group(96430, 1) -> 964301;
get_skill_id_by_group(96440, 1) -> 964401;
get_skill_id_by_group(96500, 1) -> 965001;
get_skill_id_by_group(96510, 1) -> 965101;
get_skill_id_by_group(96520, 1) -> 965201;
get_skill_id_by_group(96530, 1) -> 965301;
get_skill_id_by_group(96540, 1) -> 965401;
get_skill_id_by_group(96550, 1) -> 965501;
get_skill_id_by_group(96600, 1) -> 966001;
get_skill_id_by_group(96610, 1) -> 966101;
get_skill_id_by_group(96611, 1) -> 966111;
get_skill_id_by_group(96620, 1) -> 966201;
get_skill_id_by_group(96630, 1) -> 966301;
get_skill_id_by_group(96631, 1) -> 966311;
get_skill_id_by_group(96640, 1) -> 966401;
get_skill_id_by_group(96700, 1) -> 967001;
get_skill_id_by_group(96701, 1) -> 967011;
get_skill_id_by_group(96710, 1) -> 967101;
get_skill_id_by_group(96720, 1) -> 967201;
get_skill_id_by_group(96730, 1) -> 967301;
get_skill_id_by_group(96740, 1) -> 967401;
get_skill_id_by_group(96800, 1) -> 968001;
get_skill_id_by_group(96801, 1) -> 968011;
get_skill_id_by_group(96810, 1) -> 968101;
get_skill_id_by_group(96820, 1) -> 968201;
get_skill_id_by_group(96830, 1) -> 968301;
get_skill_id_by_group(96840, 1) -> 968401;
get_skill_id_by_group(96900, 1) -> 969001;
get_skill_id_by_group(96910, 1) -> 969101;
get_skill_id_by_group(96919, 1) -> 969191;
get_skill_id_by_group(96930, 1) -> 969301;
get_skill_id_by_group(96940, 1) -> 969401;
get_skill_id_by_group(97000, 1) -> 970001;
get_skill_id_by_group(97010, 1) -> 970101;
get_skill_id_by_group(97020, 1) -> 970201;
get_skill_id_by_group(97030, 1) -> 970301;
get_skill_id_by_group(97040, 1) -> 970401;
get_skill_id_by_group(97001, 1) -> 970011;
get_skill_id_by_group(97011, 1) -> 970111;
get_skill_id_by_group(97031, 1) -> 970311;
get_skill_id_by_group(97100, 1) -> 971001;
get_skill_id_by_group(97101, 1) -> 971002;
get_skill_id_by_group(97110, 1) -> 971101;
get_skill_id_by_group(97120, 1) -> 971201;
get_skill_id_by_group(97130, 1) -> 971301;
get_skill_id_by_group(97140, 1) -> 971401;
get_skill_id_by_group(97210, 1) -> 972101;
get_skill_id_by_group(97230, 1) -> 972301;
get_skill_id_by_group(97300, 1) -> 973001;
get_skill_id_by_group(97310, 1) -> 973101;
get_skill_id_by_group(97320, 1) -> 973201;
get_skill_id_by_group(97330, 1) -> 973301;
get_skill_id_by_group(97340, 1) -> 973401;
get_skill_id_by_group(97400, 1) -> 974001;
get_skill_id_by_group(97410, 1) -> 974101;
get_skill_id_by_group(97420, 1) -> 974201;
get_skill_id_by_group(97430, 1) -> 974301;
get_skill_id_by_group(97431, 1) -> 974311;
get_skill_id_by_group(97431, 2) -> 974312;
get_skill_id_by_group(97431, 3) -> 974313;
get_skill_id_by_group(97440, 1) -> 974401;
get_skill_id_by_group(97500, 1) -> 975001;
get_skill_id_by_group(97510, 1) -> 975101;
get_skill_id_by_group(97520, 1) -> 975201;
get_skill_id_by_group(97530, 1) -> 975301;
get_skill_id_by_group(97540, 1) -> 975401;
get_skill_id_by_group(97600, 1) -> 976001;
get_skill_id_by_group(97610, 1) -> 976101;
get_skill_id_by_group(97620, 1) -> 976201;
get_skill_id_by_group(97630, 1) -> 976301;
get_skill_id_by_group(97730, 1) -> 977301;
get_skill_id_by_group(97800, 1) -> 978001;
get_skill_id_by_group(97810, 1) -> 978101;
get_skill_id_by_group(97820, 1) -> 978201;
get_skill_id_by_group(97830, 1) -> 978301;
get_skill_id_by_group(97890, 1) -> 978901;
get_skill_id_by_group(_Id, _Lev) -> undefined.