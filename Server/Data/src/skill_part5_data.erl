%%----------------------------------------------------
%% 此文件由数据工具生成 skill_part5_data.xml
%% skill配置数据
%%----------------------------------------------------
-module(skill_part5_data).
-export([
	list_ids/0,
	get_skill/1,
	get_effect/1,
	get_skill_id_by_group/2
]).
-include("skill.hrl").
-include("common.hrl").

list_ids()->[50001, 50002, 50003, 50101, 50102, 50103, 50201, 50202, 50203, 50301, 50302, 50303, 50401, 50402, 50403, 50501, 50502, 50503, 50601, 50602, 50603, 50701, 50702, 50703, 50801, 50802, 50803, 50901, 50902, 50903, 51002, 51003, 51102, 51103, 51202, 51203, 51302, 51303, 51402, 51403, 51502, 51503, 51602, 51603, 51702, 51703, 70103, 70203, 70303, 70403, 70503, 70603, 70703, 70803, 70903, 71003, 71103, 71203, 71303, 71403, 60101, 60102, 60103, 60201, 60202, 60203, 60301, 60302, 60303, 61101, 61102, 61103, 61201, 61202, 61203, 61301, 61302, 61303, 62101, 62201, 62301, 62102, 62202, 62302, 62103, 62203, 62303, 63101, 63102, 63103, 63201, 63202, 63203].

get_skill(50001) -> 
	#skill_data{
		bid = 50001
		,name = ?T("涂毒")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5000
		,next_id = 50002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [500001]
	};
get_skill(50002) -> 
	#skill_data{
		bid = 50002
		,name = ?T("涂毒")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5000
		,next_id = 50003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [500002]
	};
get_skill(50003) -> 
	#skill_data{
		bid = 50003
		,name = ?T("涂毒")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5000
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [500003]
	};
get_skill(50101) -> 
	#skill_data{
		bid = 50101
		,name = ?T("伤害加深")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5010
		,next_id = 50102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [501001]
	};
get_skill(50102) -> 
	#skill_data{
		bid = 50102
		,name = ?T("伤害加深")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5010
		,next_id = 50103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [501002]
	};
get_skill(50103) -> 
	#skill_data{
		bid = 50103
		,name = ?T("伤害加深")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [501003]
	};
get_skill(50201) -> 
	#skill_data{
		bid = 50201
		,name = ?T("受创急疗")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5020
		,next_id = 50202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_be_crit
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [502001]
	};
get_skill(50202) -> 
	#skill_data{
		bid = 50202
		,name = ?T("受创急疗")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5020
		,next_id = 50203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_be_crit
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [502002]
	};
get_skill(50203) -> 
	#skill_data{
		bid = 50203
		,name = ?T("受创急疗")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_be_crit
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [502003]
	};
get_skill(50301) -> 
	#skill_data{
		bid = 50301
		,name = ?T("格挡盾")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5030
		,next_id = 50302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [503001]
	};
get_skill(50302) -> 
	#skill_data{
		bid = 50302
		,name = ?T("格挡盾")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5030
		,next_id = 50303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [503002]
	};
get_skill(50303) -> 
	#skill_data{
		bid = 50303
		,name = ?T("格挡盾")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [503003]
	};
get_skill(50401) -> 
	#skill_data{
		bid = 50401
		,name = ?T("自我修复")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5040
		,next_id = 50402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [504001]
	};
get_skill(50402) -> 
	#skill_data{
		bid = 50402
		,name = ?T("自我修复")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5040
		,next_id = 50403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [504002]
	};
get_skill(50403) -> 
	#skill_data{
		bid = 50403
		,name = ?T("自我修复")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [504003]
	};
get_skill(50501) -> 
	#skill_data{
		bid = 50501
		,name = ?T("折刃")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5050
		,next_id = 50502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [505001]
	};
get_skill(50502) -> 
	#skill_data{
		bid = 50502
		,name = ?T("折刃")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5050
		,next_id = 50503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [505002]
	};
get_skill(50503) -> 
	#skill_data{
		bid = 50503
		,name = ?T("折刃")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5050
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [505003]
	};
get_skill(50601) -> 
	#skill_data{
		bid = 50601
		,name = ?T("汲魂之术")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5060
		,next_id = 50602
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,target = self
		,count = 1
		,effect_list = [506001]
	};
get_skill(50602) -> 
	#skill_data{
		bid = 50602
		,name = ?T("汲魂之术")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5060
		,next_id = 50603
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,target = self
		,count = 1
		,effect_list = [506002]
	};
get_skill(50603) -> 
	#skill_data{
		bid = 50603
		,name = ?T("汲魂之术")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5060
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,target = self
		,count = 1
		,effect_list = [506003]
	};
get_skill(50701) -> 
	#skill_data{
		bid = 50701
		,name = ?T("轻羽之术")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5070
		,next_id = 50702
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [507001]
	};
get_skill(50702) -> 
	#skill_data{
		bid = 50702
		,name = ?T("轻羽之术")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5070
		,next_id = 50703
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [507002]
	};
get_skill(50703) -> 
	#skill_data{
		bid = 50703
		,name = ?T("轻羽之术")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5070
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [507003]
	};
get_skill(50801) -> 
	#skill_data{
		bid = 50801
		,name = ?T("活力之萃")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5080
		,next_id = 50802
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [508001]
	};
get_skill(50802) -> 
	#skill_data{
		bid = 50802
		,name = ?T("活力之萃")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5080
		,next_id = 50803
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [508002]
	};
get_skill(50803) -> 
	#skill_data{
		bid = 50803
		,name = ?T("活力之萃")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5080
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [508003]
	};
get_skill(50901) -> 
	#skill_data{
		bid = 50901
		,name = ?T("冰霜之手")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 5090
		,next_id = 50902
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [509001]
	};
get_skill(50902) -> 
	#skill_data{
		bid = 50902
		,name = ?T("冰霜之手")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5090
		,next_id = 50903
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [509002]
	};
get_skill(50903) -> 
	#skill_data{
		bid = 50903
		,name = ?T("冰霜之手")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5090
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [509003]
	};
get_skill(51002) -> 
	#skill_data{
		bid = 51002
		,name = ?T("寒冰侵袭")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5100
		,next_id = 51003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [510002]
	};
get_skill(51003) -> 
	#skill_data{
		bid = 51003
		,name = ?T("寒冰侵袭")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5100
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [510003]
	};
get_skill(51102) -> 
	#skill_data{
		bid = 51102
		,name = ?T("烈焰之躯")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5110
		,next_id = 51103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [511002]
	};
get_skill(51103) -> 
	#skill_data{
		bid = 51103
		,name = ?T("烈焰之躯")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [511003]
	};
get_skill(51202) -> 
	#skill_data{
		bid = 51202
		,name = ?T("灼热之刃")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5120
		,next_id = 51203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [512002]
	};
get_skill(51203) -> 
	#skill_data{
		bid = 51203
		,name = ?T("灼热之刃")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5120
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [512003]
	};
get_skill(51302) -> 
	#skill_data{
		bid = 51302
		,name = ?T("疾风一击")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5130
		,next_id = 51303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [513002]
	};
get_skill(51303) -> 
	#skill_data{
		bid = 51303
		,name = ?T("疾风一击")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [513003]
	};
get_skill(51402) -> 
	#skill_data{
		bid = 51402
		,name = ?T("神灵之志")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5140
		,next_id = 51403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [514002]
	};
get_skill(51403) -> 
	#skill_data{
		bid = 51403
		,name = ?T("神灵之志")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [514003]
	};
get_skill(51502) -> 
	#skill_data{
		bid = 51502
		,name = ?T("诅咒之刃")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5150
		,next_id = 51503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [515002]
	};
get_skill(51503) -> 
	#skill_data{
		bid = 51503
		,name = ?T("诅咒之刃")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5150
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [515003]
	};
get_skill(51602) -> 
	#skill_data{
		bid = 51602
		,name = ?T("黑暗侵袭")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5160
		,next_id = 51603
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [516002]
	};
get_skill(51603) -> 
	#skill_data{
		bid = 51603
		,name = ?T("黑暗侵袭")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5160
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [516003]
	};
get_skill(51702) -> 
	#skill_data{
		bid = 51702
		,name = ?T("荣光守护")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 5170
		,next_id = 51703
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = limit_pos_all_dead
		,trigger_param = [{all_dead_pos, [1,2,3]}, {do_pos, [7,8,9]}]
		,target = self
		,count = 1
		,effect_list = [517002]
	};
get_skill(51703) -> 
	#skill_data{
		bid = 51703
		,name = ?T("荣光守护")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 5170
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = limit_pos_all_dead
		,trigger_param = [{all_dead_pos, [1,2,3]}, {do_pos, [7,8,9]}]
		,target = self
		,count = 1
		,effect_list = [517003]
	};
get_skill(70103) -> 
	#skill_data{
		bid = 70103
		,name = ?T("强化-崩裂戟击")
		,owner = ?T("波塞冬")
		,group = 7010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{22030,22035}]
	};
get_skill(70203) -> 
	#skill_data{
		bid = 70203
		,name = ?T("强化-加属性")
		,owner = ?T("冰雪女王")
		,group = 7020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,add_attr = [{speed_per, 100},{hit_magic, 150}]
	};
get_skill(70303) -> 
	#skill_data{
		bid = 70303
		,name = ?T("强化-武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 7030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{50610,50615}]
	};
get_skill(70403) -> 
	#skill_data{
		bid = 70403
		,name = ?T("强化-赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 7040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{50710,50715}]
	};
get_skill(70503) -> 
	#skill_data{
		bid = 70503
		,name = ?T("强化-狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 7050
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{50310,50315}]
	};
get_skill(70603) -> 
	#skill_data{
		bid = 70603
		,name = ?T("强化-风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 7060
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{51530,51535}]
	};
get_skill(70703) -> 
	#skill_data{
		bid = 70703
		,name = ?T("强化-魔力音符")
		,owner = ?T("维纳斯")
		,group = 7070
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{51910,51915}]
	};
get_skill(70803) -> 
	#skill_data{
		bid = 70803
		,name = ?T("强化-加属性")
		,owner = ?T("大祭司")
		,group = 7023
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,add_attr = [{cure, 300}]
	};
get_skill(70903) -> 
	#skill_data{
		bid = 70903
		,name = ?T("强化-涅影暴斩")
		,owner = ?T("黑暗之主")
		,group = 7090
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{15310,15315}]
	};
get_skill(71003) -> 
	#skill_data{
		bid = 71003
		,name = ?T("强化-冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 7100
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{21410,21415}]
	};
get_skill(71103) -> 
	#skill_data{
		bid = 71103
		,name = ?T("强化-海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 7110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{51330,51335}]
	};
get_skill(71203) -> 
	#skill_data{
		bid = 71203
		,name = ?T("强化-冰火之焰")
		,owner = ?T("菲尼克斯")
		,group = 7120
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{21310,21315}]
	};
get_skill(71303) -> 
	#skill_data{
		bid = 71303
		,name = ?T("强化-松鼠轰击")
		,owner = ?T("拉塔托斯克")
		,group = 7130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{51730,51735}]
	};
get_skill(71403) -> 
	#skill_data{
		bid = 71403
		,name = ?T("强化-深海祝福")
		,owner = ?T("娜迦公主")
		,group = 7140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{21610,21615}]
	};
get_skill(60101) -> 
	#skill_data{
		bid = 60101
		,name = ?T("奥技物连")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 75020
		,next_id = 60102
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [601001]
	};
get_skill(60102) -> 
	#skill_data{
		bid = 60102
		,name = ?T("奥技物连")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 75020
		,next_id = 60103
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [601002]
	};
get_skill(60103) -> 
	#skill_data{
		bid = 60103
		,name = ?T("奥技物连")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 75020
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [601003]
	};
get_skill(60201) -> 
	#skill_data{
		bid = 60201
		,name = ?T("奥技暴追")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 70003
		,next_id = 60202
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [602001]
	};
get_skill(60202) -> 
	#skill_data{
		bid = 60202
		,name = ?T("奥技暴追")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 70003
		,next_id = 60203
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [602002]
	};
get_skill(60203) -> 
	#skill_data{
		bid = 60203
		,name = ?T("奥技暴追")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 70003
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [602003]
	};
get_skill(60301) -> 
	#skill_data{
		bid = 60301
		,name = ?T("奥技穿透")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 70031
		,next_id = 60302
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [603001]
	};
get_skill(60302) -> 
	#skill_data{
		bid = 60302
		,name = ?T("奥技穿透")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 70031
		,next_id = 60303
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [603002]
	};
get_skill(60303) -> 
	#skill_data{
		bid = 60303
		,name = ?T("奥技穿透")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 70031
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [603003]
	};
get_skill(61101) -> 
	#skill_data{
		bid = 61101
		,name = ?T("奥技法连")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 75000
		,next_id = 61302
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [611001]
	};
get_skill(61102) -> 
	#skill_data{
		bid = 61102
		,name = ?T("奥技法连")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 75000
		,next_id = 61303
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [611002]
	};
get_skill(61103) -> 
	#skill_data{
		bid = 61103
		,name = ?T("奥技法连")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 75000
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [611003]
	};
get_skill(61201) -> 
	#skill_data{
		bid = 61201
		,name = ?T("奥技挑衅")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 70014
		,next_id = 61402
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [612001]
	};
get_skill(61202) -> 
	#skill_data{
		bid = 61202
		,name = ?T("奥技挑衅")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 70014
		,next_id = 61403
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [612002]
	};
get_skill(61203) -> 
	#skill_data{
		bid = 61203
		,name = ?T("奥技挑衅")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 70014
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [612003]
	};
get_skill(61301) -> 
	#skill_data{
		bid = 61301
		,name = ?T("奥技波动")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 70041
		,next_id = 61502
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [613001]
	};
get_skill(61302) -> 
	#skill_data{
		bid = 61302
		,name = ?T("奥技波动")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 70041
		,next_id = 61503
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [613002]
	};
get_skill(61303) -> 
	#skill_data{
		bid = 61303
		,name = ?T("奥技波动")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 70041
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [613003]
	};
get_skill(62101) -> 
	#skill_data{
		bid = 62101
		,name = ?T("奥技再生")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 70022
		,next_id = 62201
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [621001]
	};
get_skill(62201) -> 
	#skill_data{
		bid = 62201
		,name = ?T("奥技再生")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 70022
		,next_id = 62301
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [621002]
	};
get_skill(62301) -> 
	#skill_data{
		bid = 62301
		,name = ?T("奥技再生")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 70022
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [621003]
	};
get_skill(62102) -> 
	#skill_data{
		bid = 62102
		,name = ?T("奥技保命")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 70023
		,next_id = 62202
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = [{round_limit, 3},{wave_limit, 3}]
		,target = alive_enemy
		,count = 1
		,effect_list = [622001]
		,priority = -4
	};
get_skill(62202) -> 
	#skill_data{
		bid = 62202
		,name = ?T("奥技保命")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 70023
		,next_id = 62302
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = [{round_limit, 3},{wave_limit, 3}]
		,target = alive_enemy
		,count = 1
		,effect_list = [622002]
		,priority = -4
	};
get_skill(62302) -> 
	#skill_data{
		bid = 62302
		,name = ?T("奥技保命")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 70023
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = [{round_limit, 3},{wave_limit, 3}]
		,target = alive_enemy
		,count = 1
		,effect_list = [622003]
		,priority = -4
	};
get_skill(62103) -> 
	#skill_data{
		bid = 62103
		,name = ?T("奥技神佑")
		,owner = ?T("遗物Buff_蓝品_通用")
		,group = 70024
		,next_id = 62203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [623001]
		,priority = -3
	};
get_skill(62203) -> 
	#skill_data{
		bid = 62203
		,name = ?T("奥技神佑")
		,owner = ?T("遗物Buff_紫品_通用")
		,group = 70024
		,next_id = 62303
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [623002]
		,priority = -3
	};
get_skill(62303) -> 
	#skill_data{
		bid = 62303
		,name = ?T("奥技神佑")
		,owner = ?T("遗物Buff_橙品_通用")
		,group = 70024
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [623003]
		,priority = -3
	};
get_skill(63101) -> 
	#skill_data{
		bid = 63101
		,name = ?T("奥技禁疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 63102
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [631001]
	};
get_skill(63102) -> 
	#skill_data{
		bid = 63102
		,name = ?T("奥技禁疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 63103
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [631002]
	};
get_skill(63103) -> 
	#skill_data{
		bid = 63103
		,name = ?T("奥技禁疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [631003]
	};
get_skill(63201) -> 
	#skill_data{
		bid = 63201
		,name = ?T("奥技净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 63202
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [632001]
	};
get_skill(63202) -> 
	#skill_data{
		bid = 63202
		,name = ?T("奥技净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 63203
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [632002]
	};
get_skill(63203) -> 
	#skill_data{
		bid = 63203
		,name = ?T("奥技净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 0
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [632003]
	};
get_skill(_)->undefined.

get_effect(500001) -> 
	#effect_data{
		bid = 500001
		,group = 5000
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21503]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(500002) -> 
	#effect_data{
		bid = 500002
		,group = 5000
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21503]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(500003) -> 
	#effect_data{
		bid = 500003
		,group = 5000
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21503]}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(501001) -> 
	#effect_data{
		bid = 501001
		,group = 5010
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21202]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(501002) -> 
	#effect_data{
		bid = 501002
		,group = 5010
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21202]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(501003) -> 
	#effect_data{
		bid = 501003
		,group = 5010
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21202]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(502001) -> 
	#effect_data{
		bid = 502001
		,group = 5020
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(502002) -> 
	#effect_data{
		bid = 502002
		,group = 5020
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(502003) -> 
	#effect_data{
		bid = 502003
		,group = 5020
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(503001) -> 
	#effect_data{
		bid = 503001
		,group = 5030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12502]}]
		,base_hit = 240
		,hit_type = normal_hit
	};
get_effect(503002) -> 
	#effect_data{
		bid = 503002
		,group = 5030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12502]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(503003) -> 
	#effect_data{
		bid = 503003
		,group = 5030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12502]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(504001) -> 
	#effect_data{
		bid = 504001
		,group = 5040
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,150}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(504002) -> 
	#effect_data{
		bid = 504002
		,group = 5040
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,150}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(504003) -> 
	#effect_data{
		bid = 504003
		,group = 5040
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,150}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(505001) -> 
	#effect_data{
		bid = 505001
		,group = 5050
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [92105]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(505002) -> 
	#effect_data{
		bid = 505002
		,group = 5050
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [92105]}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(505003) -> 
	#effect_data{
		bid = 505003
		,group = 5050
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [92105]}]
		,base_hit = 800
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(506001) -> 
	#effect_data{
		bid = 506001
		,group = 5060
		,target_type = self
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(506002) -> 
	#effect_data{
		bid = 506002
		,group = 5060
		,target_type = self
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(506003) -> 
	#effect_data{
		bid = 506003
		,group = 5060
		,target_type = self
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(507001) -> 
	#effect_data{
		bid = 507001
		,group = 5070
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [91202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(507002) -> 
	#effect_data{
		bid = 507002
		,group = 5070
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [91203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(507003) -> 
	#effect_data{
		bid = 507003
		,group = 5070
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [91204]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(508001) -> 
	#effect_data{
		bid = 508001
		,group = 5080
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 900}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 20}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("活力之萃")
	};
get_effect(508002) -> 
	#effect_data{
		bid = 508002
		,group = 5080
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 900}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("活力之萃")
	};
get_effect(508003) -> 
	#effect_data{
		bid = 508003
		,group = 5080
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 900}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("活力之萃")
	};
get_effect(509001) -> 
	#effect_data{
		bid = 509001
		,group = 5090
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28002]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(509002) -> 
	#effect_data{
		bid = 509002
		,group = 5090
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28002]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(509003) -> 
	#effect_data{
		bid = 509003
		,group = 5090
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28002]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(510002) -> 
	#effect_data{
		bid = 510002
		,group = 5100
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, [230,280]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(510003) -> 
	#effect_data{
		bid = 510003
		,group = 5100
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, [230,280]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(511002) -> 
	#effect_data{
		bid = 511002
		,group = 5110
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21009]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(511003) -> 
	#effect_data{
		bid = 511003
		,group = 5110
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21009]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(512002) -> 
	#effect_data{
		bid = 512002
		,group = 5120
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21011]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(512003) -> 
	#effect_data{
		bid = 512003
		,group = 5120
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21011]}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(513002) -> 
	#effect_data{
		bid = 513002
		,group = 5130
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,passive_effect = when_hurt
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(513003) -> 
	#effect_data{
		bid = 513003
		,group = 5130
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,passive_effect = when_hurt
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(514002) -> 
	#effect_data{
		bid = 514002
		,group = 5140
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [91111]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(514003) -> 
	#effect_data{
		bid = 514003
		,group = 5140
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [91112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(515002) -> 
	#effect_data{
		bid = 515002
		,group = 5150
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21402]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(515003) -> 
	#effect_data{
		bid = 515003
		,group = 5150
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21402]}]
		,base_hit = 800
		,extra_param = [{add_buff_target_hit,[{1,800},{2,700},{3,600},{4,500}]}]
		,hit_type = normal_hit
	};
get_effect(516002) -> 
	#effect_data{
		bid = 516002
		,group = 5160
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 214}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 100}, {crit_ratio, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(516003) -> 
	#effect_data{
		bid = 516003
		,group = 5160
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 214}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 200}, {crit_ratio, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(517002) -> 
	#effect_data{
		bid = 517002
		,group = 5170
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [91302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(517003) -> 
	#effect_data{
		bid = 517003
		,group = 5170
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [91303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(601001) -> 
	#effect_data{
		bid = 601001
		,group = 75020
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500},{def_dizzy,1},{control_per, 500}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(601002) -> 
	#effect_data{
		bid = 601002
		,group = 75020
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500},{def_dizzy,1},{control_per, 500}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(601003) -> 
	#effect_data{
		bid = 601003
		,group = 75020
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500},{def_dizzy,1},{control_per, 500}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(602001) -> 
	#effect_data{
		bid = 602001
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(602002) -> 
	#effect_data{
		bid = 602002
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(602003) -> 
	#effect_data{
		bid = 602003
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(603001) -> 
	#effect_data{
		bid = 603001
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,130},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(603002) -> 
	#effect_data{
		bid = 603002
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,250},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(603003) -> 
	#effect_data{
		bid = 603003
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,380},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(611001) -> 
	#effect_data{
		bid = 611001
		,group = 75000
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(611002) -> 
	#effect_data{
		bid = 611002
		,group = 75000
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(611003) -> 
	#effect_data{
		bid = 611003
		,group = 75000
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(612001) -> 
	#effect_data{
		bid = 612001
		,group = 70014
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 50
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(612002) -> 
	#effect_data{
		bid = 612002
		,group = 70014
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(612003) -> 
	#effect_data{
		bid = 612003
		,group = 70014
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 150
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(613001) -> 
	#effect_data{
		bid = 613001
		,group = 70041
		,target_type = attack
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{hurt_rand,{990,1380}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(613002) -> 
	#effect_data{
		bid = 613002
		,group = 70041
		,target_type = attack
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{hurt_rand,{1040,1440}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(613003) -> 
	#effect_data{
		bid = 613003
		,group = 70041
		,target_type = attack
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{hurt_rand,{1100,1500}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(621001) -> 
	#effect_data{
		bid = 621001
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 25}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(621002) -> 
	#effect_data{
		bid = 621002
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(621003) -> 
	#effect_data{
		bid = 621003
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 75}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(622001) -> 
	#effect_data{
		bid = 622001
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 150
		,extra_param = [{base_hit_by_round_skill,[{2,80},{3,60}]}]
		,hit_type = normal_hit
	};
get_effect(622002) -> 
	#effect_data{
		bid = 622002
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 450
		,extra_param = [{base_hit_by_round_skill,[{2,200},{3,120}]}]
		,hit_type = normal_hit
	};
get_effect(622003) -> 
	#effect_data{
		bid = 622003
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 750
		,extra_param = [{base_hit_by_round_skill,[{2,400},{3,300}]}]
		,hit_type = normal_hit
	};
get_effect(623001) -> 
	#effect_data{
		bid = 623001
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 300}]
		,base_hit = 100
		,extra_param = [{base_hit_by_round_skill,[{2,60},{3,40}]}]
		,hit_type = normal_hit
	};
get_effect(623002) -> 
	#effect_data{
		bid = 623002
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 400}]
		,base_hit = 150
		,extra_param = [{base_hit_by_round_skill,[{2,100},{3,80}]}]
		,hit_type = normal_hit
	};
get_effect(623003) -> 
	#effect_data{
		bid = 623003
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 500}]
		,base_hit = 200
		,extra_param = [{base_hit_by_round_skill,[{2,120},{3,100}]}]
		,hit_type = normal_hit
	};
get_effect(631001) -> 
	#effect_data{
		bid = 631001
		,group = 70010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32102]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(631002) -> 
	#effect_data{
		bid = 631002
		,group = 70010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32106]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(631003) -> 
	#effect_data{
		bid = 631003
		,group = 70010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32108]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(632001) -> 
	#effect_data{
		bid = 632001
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(632002) -> 
	#effect_data{
		bid = 632002
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 570
		,hit_type = normal_hit
	};
get_effect(632003) -> 
	#effect_data{
		bid = 632003
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(_)->undefined.

get_skill_id_by_group(5000, 1) -> 50001;
get_skill_id_by_group(5000, 2) -> 50002;
get_skill_id_by_group(5000, 3) -> 50003;
get_skill_id_by_group(5010, 1) -> 50101;
get_skill_id_by_group(5010, 2) -> 50102;
get_skill_id_by_group(5010, 3) -> 50103;
get_skill_id_by_group(5020, 1) -> 50201;
get_skill_id_by_group(5020, 2) -> 50202;
get_skill_id_by_group(5020, 3) -> 50203;
get_skill_id_by_group(5030, 1) -> 50301;
get_skill_id_by_group(5030, 2) -> 50302;
get_skill_id_by_group(5030, 3) -> 50303;
get_skill_id_by_group(5040, 1) -> 50401;
get_skill_id_by_group(5040, 2) -> 50402;
get_skill_id_by_group(5040, 3) -> 50403;
get_skill_id_by_group(5050, 1) -> 50501;
get_skill_id_by_group(5050, 2) -> 50502;
get_skill_id_by_group(5050, 3) -> 50503;
get_skill_id_by_group(5060, 1) -> 50601;
get_skill_id_by_group(5060, 2) -> 50602;
get_skill_id_by_group(5060, 3) -> 50603;
get_skill_id_by_group(5070, 1) -> 50701;
get_skill_id_by_group(5070, 2) -> 50702;
get_skill_id_by_group(5070, 3) -> 50703;
get_skill_id_by_group(5080, 1) -> 50801;
get_skill_id_by_group(5080, 2) -> 50802;
get_skill_id_by_group(5080, 3) -> 50803;
get_skill_id_by_group(5090, 1) -> 50901;
get_skill_id_by_group(5090, 2) -> 50902;
get_skill_id_by_group(5090, 3) -> 50903;
get_skill_id_by_group(5100, 2) -> 51002;
get_skill_id_by_group(5100, 3) -> 51003;
get_skill_id_by_group(5110, 2) -> 51102;
get_skill_id_by_group(5110, 3) -> 51103;
get_skill_id_by_group(5120, 2) -> 51202;
get_skill_id_by_group(5120, 3) -> 51203;
get_skill_id_by_group(5130, 2) -> 51302;
get_skill_id_by_group(5130, 3) -> 51303;
get_skill_id_by_group(5140, 2) -> 51402;
get_skill_id_by_group(5140, 3) -> 51403;
get_skill_id_by_group(5150, 2) -> 51502;
get_skill_id_by_group(5150, 3) -> 51503;
get_skill_id_by_group(5160, 2) -> 51602;
get_skill_id_by_group(5160, 3) -> 51603;
get_skill_id_by_group(5170, 2) -> 51702;
get_skill_id_by_group(5170, 3) -> 51703;
get_skill_id_by_group(7010, 3) -> 70103;
get_skill_id_by_group(7020, 3) -> 70203;
get_skill_id_by_group(7030, 3) -> 70303;
get_skill_id_by_group(7040, 3) -> 70403;
get_skill_id_by_group(7050, 3) -> 70503;
get_skill_id_by_group(7060, 3) -> 70603;
get_skill_id_by_group(7070, 3) -> 70703;
get_skill_id_by_group(7023, 3) -> 70803;
get_skill_id_by_group(7090, 3) -> 70903;
get_skill_id_by_group(7100, 3) -> 71003;
get_skill_id_by_group(7110, 3) -> 71103;
get_skill_id_by_group(7120, 3) -> 71203;
get_skill_id_by_group(7130, 3) -> 71303;
get_skill_id_by_group(7140, 3) -> 71403;
get_skill_id_by_group(75020, 2) -> 60101;
get_skill_id_by_group(75020, 4) -> 60102;
get_skill_id_by_group(75020, 6) -> 60103;
get_skill_id_by_group(70003, 2) -> 60201;
get_skill_id_by_group(70003, 4) -> 60202;
get_skill_id_by_group(70003, 6) -> 60203;
get_skill_id_by_group(70031, 2) -> 60301;
get_skill_id_by_group(70031, 4) -> 60302;
get_skill_id_by_group(70031, 6) -> 60303;
get_skill_id_by_group(75000, 2) -> 61101;
get_skill_id_by_group(75000, 4) -> 61102;
get_skill_id_by_group(75000, 6) -> 61103;
get_skill_id_by_group(70014, 2) -> 61201;
get_skill_id_by_group(70014, 4) -> 61202;
get_skill_id_by_group(70014, 6) -> 61203;
get_skill_id_by_group(70041, 2) -> 61301;
get_skill_id_by_group(70041, 4) -> 61302;
get_skill_id_by_group(70041, 6) -> 61303;
get_skill_id_by_group(70022, 2) -> 62101;
get_skill_id_by_group(70022, 4) -> 62201;
get_skill_id_by_group(70022, 6) -> 62301;
get_skill_id_by_group(70023, 2) -> 62102;
get_skill_id_by_group(70023, 4) -> 62202;
get_skill_id_by_group(70023, 6) -> 62302;
get_skill_id_by_group(70024, 2) -> 62103;
get_skill_id_by_group(70024, 4) -> 62203;
get_skill_id_by_group(70024, 6) -> 62303;
get_skill_id_by_group(70010, 2) -> 63101;
get_skill_id_by_group(70010, 4) -> 63102;
get_skill_id_by_group(70010, 6) -> 63103;
get_skill_id_by_group(70020, 2) -> 63201;
get_skill_id_by_group(70020, 4) -> 63202;
get_skill_id_by_group(70020, 6) -> 63203;
get_skill_id_by_group(_Id, _Lev) -> undefined.