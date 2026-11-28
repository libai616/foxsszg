%%----------------------------------------------------
%% 此文件由数据工具生成 skill_part6_data.xml
%% skill配置数据
%%----------------------------------------------------
-module(skill_part6_data).
-export([
	list_ids/0,
	get_skill/1,
	get_effect/1,
	get_skill_id_by_group/2
]).
-include("skill.hrl").
-include("common.hrl").

list_ids()->[9500001, 9500101, 9500102, 9500103, 9500201, 9500202, 9500203, 9500301, 9500302, 9500303, 9500401, 9500402, 9500403, 9500901, 9501001, 9501101, 9501102, 9501103, 9501201, 9501202, 9501203, 9501301, 9501302, 9501303, 9501401, 9501402, 9501403, 9501901, 9501151, 9501152, 9501153, 9502001, 9502801, 9502101, 9502102, 9502103, 9502201, 9502202, 9502203, 9502301, 9502302, 9502303, 9502401, 9502402, 9502403, 9502501, 9502502, 9502503, 9502399, 9502901, 9503001, 9503101, 9503102, 9503103, 9503201, 9503202, 9503203, 9503301, 9503302, 9503303, 9503401, 9503402, 9503403, 9503901, 9503011, 9503111, 9503112, 9503113, 9503311, 9503312, 9503313, 9503021, 9503121, 9503122, 9503123, 9503321, 9503322, 9503323, 9504001, 9504101, 9504102, 9504103, 9504201, 9504202, 9504203, 9504301, 9504302, 9504303, 9504401, 9504402, 9504403, 9504901, 9504351, 9504352, 9504353, 9505001, 9505101, 9505102, 9505103, 9505201, 9505202, 9505203, 9505301, 9505302, 9505303, 9505401, 9505402, 9505403, 9505901].

get_skill(9500001) -> 
	#skill_data{
		bid = 9500001
		,name = ?T("普通攻击")
		,owner = ?T("潘演示")
		,group = 950000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95000001]
	};
get_skill(9500101) -> 
	#skill_data{
		bid = 9500101
		,name = ?T("风之乐章")
		,owner = ?T("潘演示")
		,group = 950010
		,next_id = 9500102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95001001,95001011]
	};
get_skill(9500102) -> 
	#skill_data{
		bid = 9500102
		,name = ?T("风之乐章")
		,owner = ?T("潘演示")
		,group = 950010
		,next_id = 9500103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95001002,95001012,95001022]
	};
get_skill(9500103) -> 
	#skill_data{
		bid = 9500103
		,name = ?T("风之乐章")
		,owner = ?T("潘演示")
		,group = 950010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95001003,95001013,95001023]
	};
get_skill(9500201) -> 
	#skill_data{
		bid = 9500201
		,name = ?T("自然祝福")
		,owner = ?T("潘演示")
		,group = 950020
		,next_id = 9500202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100}]
	};
get_skill(9500202) -> 
	#skill_data{
		bid = 9500202
		,name = ?T("自然祝福")
		,owner = ?T("潘演示")
		,group = 950020
		,next_id = 9500203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{dodge_rate,50}]
	};
get_skill(9500203) -> 
	#skill_data{
		bid = 9500203
		,name = ?T("自然祝福")
		,owner = ?T("潘演示")
		,group = 950020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{atk_per,200},{dodge_rate,100}]
	};
get_skill(9500301) -> 
	#skill_data{
		bid = 9500301
		,name = ?T("自然赞歌")
		,owner = ?T("潘演示")
		,group = 950030
		,next_id = 9500302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [95003001,95003011]
	};
get_skill(9500302) -> 
	#skill_data{
		bid = 9500302
		,name = ?T("自然赞歌")
		,owner = ?T("潘演示")
		,group = 950030
		,next_id = 9500303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [95003002,95003012]
	};
get_skill(9500303) -> 
	#skill_data{
		bid = 9500303
		,name = ?T("自然赞歌")
		,owner = ?T("潘演示")
		,group = 950030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [95003003,95003013]
	};
get_skill(9500401) -> 
	#skill_data{
		bid = 9500401
		,name = ?T("森林印记")
		,owner = ?T("潘演示")
		,group = 950040
		,next_id = 9500402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [95004001]
	};
get_skill(9500402) -> 
	#skill_data{
		bid = 9500402
		,name = ?T("森林印记")
		,owner = ?T("潘演示")
		,group = 950040
		,next_id = 9500403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [95004002]
	};
get_skill(9500403) -> 
	#skill_data{
		bid = 9500403
		,name = ?T("森林印记")
		,owner = ?T("潘演示")
		,group = 950040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [95004003]
	};
get_skill(9500901) -> 
	#skill_data{
		bid = 9500901
		,name = ?T("假战斗普攻")
		,owner = ?T("潘演示")
		,group = 950090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95009001]
	};
get_skill(9501001) -> 
	#skill_data{
		bid = 9501001
		,name = ?T("普通攻击")
		,owner = ?T("斯芬克斯")
		,group = 950100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95010001]
	};
get_skill(9501101) -> 
	#skill_data{
		bid = 9501101
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 950110
		,next_id = 9501102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95011001,95011011,95011021]
	};
get_skill(9501102) -> 
	#skill_data{
		bid = 9501102
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 950110
		,next_id = 9501103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95011002,95011012,95011021]
	};
get_skill(9501103) -> 
	#skill_data{
		bid = 9501103
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 950110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95011003,95011013,95011021]
	};
get_skill(9501201) -> 
	#skill_data{
		bid = 9501201
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯")
		,group = 950120
		,next_id = 9501202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,100}]
	};
get_skill(9501202) -> 
	#skill_data{
		bid = 9501202
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯")
		,group = 950120
		,next_id = 9501203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{crit_rate,150}]
	};
get_skill(9501203) -> 
	#skill_data{
		bid = 9501203
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯")
		,group = 950120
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
get_skill(9501301) -> 
	#skill_data{
		bid = 9501301
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯")
		,group = 950130
		,next_id = 9501302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95013001,95013011,95013021]
	};
get_skill(9501302) -> 
	#skill_data{
		bid = 9501302
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯")
		,group = 950130
		,next_id = 9501303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95013002,95013012,95013022]
	};
get_skill(9501303) -> 
	#skill_data{
		bid = 9501303
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯")
		,group = 950130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95013003,95013013,95013023]
	};
get_skill(9501401) -> 
	#skill_data{
		bid = 9501401
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯")
		,group = 950140
		,next_id = 9501402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [95014001,95014011]
	};
get_skill(9501402) -> 
	#skill_data{
		bid = 9501402
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯")
		,group = 950140
		,next_id = 9501403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [95014002,95014012]
	};
get_skill(9501403) -> 
	#skill_data{
		bid = 9501403
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯")
		,group = 950140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [95014003,95014013]
	};
get_skill(9501901) -> 
	#skill_data{
		bid = 9501901
		,name = ?T("假战斗普攻")
		,owner = ?T("斯芬克斯")
		,group = 950190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95019001]
	};
get_skill(9501151) -> 
	#skill_data{
		bid = 9501151
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 950115
		,next_id = 9501152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95011501,95011511,95011521]
	};
get_skill(9501152) -> 
	#skill_data{
		bid = 9501152
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 950115
		,next_id = 9501153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95011502,95011512,95011521]
	};
get_skill(9501153) -> 
	#skill_data{
		bid = 9501153
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 950115
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95011503,95011513,95011521]
	};
get_skill(9502001) -> 
	#skill_data{
		bid = 9502001
		,name = ?T("普通攻击")
		,owner = ?T("尼德霍格")
		,group = 950200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95020001]
	};
get_skill(9502801) -> 
	#skill_data{
		bid = 9502801
		,name = ?T("普通攻击（龙）")
		,owner = ?T("尼德霍格")
		,group = 950280
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95028001]
	};
get_skill(9502101) -> 
	#skill_data{
		bid = 9502101
		,name = ?T("暗影利爪")
		,owner = ?T("尼德霍格")
		,group = 950210
		,next_id = 9502102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95021001]
	};
get_skill(9502102) -> 
	#skill_data{
		bid = 9502102
		,name = ?T("暗影利爪")
		,owner = ?T("尼德霍格")
		,group = 950210
		,next_id = 9502103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95021002]
	};
get_skill(9502103) -> 
	#skill_data{
		bid = 9502103
		,name = ?T("暗影利爪")
		,owner = ?T("尼德霍格")
		,group = 950210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95021003]
	};
get_skill(9502201) -> 
	#skill_data{
		bid = 9502201
		,name = ?T("诅咒龙躯")
		,owner = ?T("尼德霍格")
		,group = 950220
		,next_id = 9502202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(9502202) -> 
	#skill_data{
		bid = 9502202
		,name = ?T("诅咒龙躯")
		,owner = ?T("尼德霍格")
		,group = 950220
		,next_id = 9502203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(9502203) -> 
	#skill_data{
		bid = 9502203
		,name = ?T("诅咒龙躯")
		,owner = ?T("尼德霍格")
		,group = 950220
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
get_skill(9502301) -> 
	#skill_data{
		bid = 9502301
		,name = ?T("黯龙形态")
		,owner = ?T("尼德霍格")
		,group = 950230
		,next_id = 9502302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [95023001,95023011,95023041,95023021]
	};
get_skill(9502302) -> 
	#skill_data{
		bid = 9502302
		,name = ?T("黯龙形态")
		,owner = ?T("尼德霍格")
		,group = 950230
		,next_id = 9502303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [95023002,95023012,95023042,95023022]
	};
get_skill(9502303) -> 
	#skill_data{
		bid = 9502303
		,name = ?T("黯龙形态")
		,owner = ?T("尼德霍格")
		,group = 950230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [95023003,95023013,95023043,95023023]
	};
get_skill(9502401) -> 
	#skill_data{
		bid = 9502401
		,name = ?T("诅咒侵袭")
		,owner = ?T("尼德霍格")
		,group = 950240
		,next_id = 9502402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [95024001]
	};
get_skill(9502402) -> 
	#skill_data{
		bid = 9502402
		,name = ?T("诅咒侵袭")
		,owner = ?T("尼德霍格")
		,group = 950240
		,next_id = 9502403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [95024012,95024002]
	};
get_skill(9502403) -> 
	#skill_data{
		bid = 9502403
		,name = ?T("诅咒侵袭")
		,owner = ?T("尼德霍格")
		,group = 950240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [95024013,95024003]
	};
get_skill(9502501) -> 
	#skill_data{
		bid = 9502501
		,name = ?T("湮灭冲击")
		,owner = ?T("尼德霍格")
		,group = 950250
		,next_id = 9502502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95025001]
	};
get_skill(9502502) -> 
	#skill_data{
		bid = 9502502
		,name = ?T("湮灭冲击")
		,owner = ?T("尼德霍格")
		,group = 950250
		,next_id = 9502503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95025002]
	};
get_skill(9502503) -> 
	#skill_data{
		bid = 9502503
		,name = ?T("湮灭冲击")
		,owner = ?T("尼德霍格")
		,group = 950250
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95025003]
	};
get_skill(9502399) -> 
	#skill_data{
		bid = 9502399
		,name = ?T("形态还原")
		,owner = ?T("尼德霍格")
		,group = 950239
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(9502901) -> 
	#skill_data{
		bid = 9502901
		,name = ?T("跑打动作")
		,owner = ?T("尼德霍格")
		,group = 950290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95029001]
	};
get_skill(9503001) -> 
	#skill_data{
		bid = 9503001
		,name = ?T("普通攻击")
		,owner = ?T("海拉")
		,group = 950300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95030001]
	};
get_skill(9503101) -> 
	#skill_data{
		bid = 9503101
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950310
		,next_id = 9503102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031001,95031011]
	};
get_skill(9503102) -> 
	#skill_data{
		bid = 9503102
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950310
		,next_id = 9503103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031002,95031012]
	};
get_skill(9503103) -> 
	#skill_data{
		bid = 9503103
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031003,95031013]
	};
get_skill(9503201) -> 
	#skill_data{
		bid = 9503201
		,name = ?T("冥国死神")
		,owner = ?T("海拉")
		,group = 950320
		,next_id = 9503202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(9503202) -> 
	#skill_data{
		bid = 9503202
		,name = ?T("冥国死神")
		,owner = ?T("海拉")
		,group = 950320
		,next_id = 9503203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(9503203) -> 
	#skill_data{
		bid = 9503203
		,name = ?T("冥国死神")
		,owner = ?T("海拉")
		,group = 950320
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
get_skill(9503301) -> 
	#skill_data{
		bid = 9503301
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 950330
		,next_id = 9503302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033001,95033011]
	};
get_skill(9503302) -> 
	#skill_data{
		bid = 9503302
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 950330
		,next_id = 9503303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033002,95033012]
	};
get_skill(9503303) -> 
	#skill_data{
		bid = 9503303
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 950330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033003,95033013]
	};
get_skill(9503401) -> 
	#skill_data{
		bid = 9503401
		,name = ?T("亡魂转化")
		,owner = ?T("海拉")
		,group = 950340
		,next_id = 9503402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_all_ally_kill_enemy
		,target = alive_ally
		,count = 1
		,effect_list = [95034011]
	};
get_skill(9503402) -> 
	#skill_data{
		bid = 9503402
		,name = ?T("亡魂转化")
		,owner = ?T("海拉")
		,group = 950340
		,next_id = 9503403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_all_ally_kill_enemy
		,target = alive_ally
		,count = 1
		,effect_list = [95034012]
		,skill_changed = [{950300,950301},{950310,950311},{950330,950331}]
	};
get_skill(9503403) -> 
	#skill_data{
		bid = 9503403
		,name = ?T("亡魂转化")
		,owner = ?T("海拉")
		,group = 950340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_all_ally_kill_enemy
		,target = alive_ally
		,count = 1
		,effect_list = [95034013]
		,skill_changed = [{950300,950302},{950310,950312},{950330,950332}]
	};
get_skill(9503901) -> 
	#skill_data{
		bid = 9503901
		,name = ?T("跑打动作")
		,owner = ?T("海拉")
		,group = 950390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,count = 1
		,effect_list = [95039001]
	};
get_skill(9503011) -> 
	#skill_data{
		bid = 9503011
		,name = ?T("普通攻击")
		,owner = ?T("海拉")
		,group = 950301
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95030001,95034002]
	};
get_skill(9503111) -> 
	#skill_data{
		bid = 9503111
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950311
		,next_id = 9503112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031001,95031011,95034002]
	};
get_skill(9503112) -> 
	#skill_data{
		bid = 9503112
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950311
		,next_id = 9503113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031002,95031012,95034002]
	};
get_skill(9503113) -> 
	#skill_data{
		bid = 9503113
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950311
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031003,95031013,95034002]
	};
get_skill(9503311) -> 
	#skill_data{
		bid = 9503311
		,name = ?T("冥灭巨镰")
		,owner = ?T("海拉")
		,group = 950331
		,next_id = 9503312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033001,95033011,95034002]
	};
get_skill(9503312) -> 
	#skill_data{
		bid = 9503312
		,name = ?T("冥灭巨镰")
		,owner = ?T("海拉")
		,group = 950331
		,next_id = 9503313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033002,95033012,95034002]
	};
get_skill(9503313) -> 
	#skill_data{
		bid = 9503313
		,name = ?T("冥灭巨镰")
		,owner = ?T("海拉")
		,group = 950331
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033003,95033013,95034002]
	};
get_skill(9503021) -> 
	#skill_data{
		bid = 9503021
		,name = ?T("普通攻击")
		,owner = ?T("海拉")
		,group = 950302
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95030001,95034003]
	};
get_skill(9503121) -> 
	#skill_data{
		bid = 9503121
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950312
		,next_id = 9503122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031001,95031011,95034003]
	};
get_skill(9503122) -> 
	#skill_data{
		bid = 9503122
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950312
		,next_id = 9503123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031002,95031012,95034003]
	};
get_skill(9503123) -> 
	#skill_data{
		bid = 9503123
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 950312
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95031003,95031013,95034003]
	};
get_skill(9503321) -> 
	#skill_data{
		bid = 9503321
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 950332
		,next_id = 9503322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033001,95033011,95034003]
	};
get_skill(9503322) -> 
	#skill_data{
		bid = 9503322
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 950332
		,next_id = 9503323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033002,95033012,95034003]
	};
get_skill(9503323) -> 
	#skill_data{
		bid = 9503323
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 950332
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95033003,95033013,95034003]
	};
get_skill(9504001) -> 
	#skill_data{
		bid = 9504001
		,name = ?T("普通攻击")
		,owner = ?T("芬尼尔")
		,group = 950400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95040001]
	};
get_skill(9504101) -> 
	#skill_data{
		bid = 9504101
		,name = ?T("狼魂觉醒")
		,owner = ?T("芬尼尔")
		,group = 950410
		,next_id = 9504102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = all_use
		,target = self
		,count = 1
		,effect_list = [95041011,95041001,95041021]
		,priority = 1
	};
get_skill(9504102) -> 
	#skill_data{
		bid = 9504102
		,name = ?T("狼魂觉醒")
		,owner = ?T("芬尼尔")
		,group = 950410
		,next_id = 9504103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = all_use
		,target = self
		,count = 1
		,effect_list = [95041012,95041002,95041021]
		,priority = 1
	};
get_skill(9504103) -> 
	#skill_data{
		bid = 9504103
		,name = ?T("狼魂觉醒")
		,owner = ?T("芬尼尔")
		,group = 950410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = all_use
		,target = self
		,count = 1
		,effect_list = [95041013,95041003,95041021]
		,priority = 1
	};
get_skill(9504201) -> 
	#skill_data{
		bid = 9504201
		,name = ?T("狼神天赋")
		,owner = ?T("芬尼尔")
		,group = 950420
		,next_id = 9504202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(9504202) -> 
	#skill_data{
		bid = 9504202
		,name = ?T("狼神天赋")
		,owner = ?T("芬尼尔")
		,group = 950420
		,next_id = 9504203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(9504203) -> 
	#skill_data{
		bid = 9504203
		,name = ?T("狼神天赋")
		,owner = ?T("芬尼尔")
		,group = 950420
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
get_skill(9504301) -> 
	#skill_data{
		bid = 9504301
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 950430
		,next_id = 9504302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [95043001]
	};
get_skill(9504302) -> 
	#skill_data{
		bid = 9504302
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 950430
		,next_id = 9504303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [95043501,95043002]
	};
get_skill(9504303) -> 
	#skill_data{
		bid = 9504303
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 950430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [95043501,95043003]
	};
get_skill(9504401) -> 
	#skill_data{
		bid = 9504401
		,name = ?T("狼神之怒")
		,owner = ?T("芬尼尔")
		,group = 950440
		,next_id = 9504402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [95044001]
	};
get_skill(9504402) -> 
	#skill_data{
		bid = 9504402
		,name = ?T("狼神之怒")
		,owner = ?T("芬尼尔")
		,group = 950440
		,next_id = 9504403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [95044002]
	};
get_skill(9504403) -> 
	#skill_data{
		bid = 9504403
		,name = ?T("狼神之怒")
		,owner = ?T("芬尼尔")
		,group = 950440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [95044003]
	};
get_skill(9504901) -> 
	#skill_data{
		bid = 9504901
		,name = ?T("跑打动作")
		,owner = ?T("芬尼尔")
		,group = 950490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95049001]
	};
get_skill(9504351) -> 
	#skill_data{
		bid = 9504351
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 950435
		,next_id = 9504352
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [95049901]
	};
get_skill(9504352) -> 
	#skill_data{
		bid = 9504352
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 950435
		,next_id = 9504353
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [95043501,95049902]
	};
get_skill(9504353) -> 
	#skill_data{
		bid = 9504353
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 950435
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [95043501,95049903]
	};
get_skill(9505001) -> 
	#skill_data{
		bid = 9505001
		,name = ?T("普通攻击")
		,owner = ?T("拉斐尔")
		,group = 950500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95050001]
	};
get_skill(9505101) -> 
	#skill_data{
		bid = 9505101
		,name = ?T("神愈洗礼")
		,owner = ?T("拉斐尔")
		,group = 950510
		,next_id = 9505102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [95051011,95051001]
	};
get_skill(9505102) -> 
	#skill_data{
		bid = 9505102
		,name = ?T("神愈洗礼")
		,owner = ?T("拉斐尔")
		,group = 950510
		,next_id = 9505103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [95051012,95051002,95051022,95051032]
	};
get_skill(9505103) -> 
	#skill_data{
		bid = 9505103
		,name = ?T("神愈洗礼")
		,owner = ?T("拉斐尔")
		,group = 950510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [95051013,95051003,95051023,95051033]
	};
get_skill(9505201) -> 
	#skill_data{
		bid = 9505201
		,name = ?T("圣洁之心")
		,owner = ?T("拉斐尔")
		,group = 950520
		,next_id = 9505202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,10}]
	};
get_skill(9505202) -> 
	#skill_data{
		bid = 9505202
		,name = ?T("圣洁之心")
		,owner = ?T("拉斐尔")
		,group = 950520
		,next_id = 9505203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,20}]
	};
get_skill(9505203) -> 
	#skill_data{
		bid = 9505203
		,name = ?T("圣洁之心")
		,owner = ?T("拉斐尔")
		,group = 950520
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
get_skill(9505301) -> 
	#skill_data{
		bid = 9505301
		,name = ?T("圣光结界")
		,owner = ?T("拉斐尔")
		,group = 950530
		,next_id = 9505302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [95053001]
	};
get_skill(9505302) -> 
	#skill_data{
		bid = 9505302
		,name = ?T("圣光结界")
		,owner = ?T("拉斐尔")
		,group = 950530
		,next_id = 9505303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [95053002]
	};
get_skill(9505303) -> 
	#skill_data{
		bid = 9505303
		,name = ?T("圣光结界")
		,owner = ?T("拉斐尔")
		,group = 950530
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [95053003]
	};
get_skill(9505401) -> 
	#skill_data{
		bid = 9505401
		,name = ?T("荣辉之赐")
		,owner = ?T("拉斐尔")
		,group = 950540
		,next_id = 9505402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [95054001]
	};
get_skill(9505402) -> 
	#skill_data{
		bid = 9505402
		,name = ?T("荣辉之赐")
		,owner = ?T("拉斐尔")
		,group = 950540
		,next_id = 9505403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [95054002]
	};
get_skill(9505403) -> 
	#skill_data{
		bid = 9505403
		,name = ?T("荣辉之赐")
		,owner = ?T("拉斐尔")
		,group = 950540
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [95054003]
	};
get_skill(9505901) -> 
	#skill_data{
		bid = 9505901
		,name = ?T("跑打动作")
		,owner = ?T("拉斐尔")
		,group = 950590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [95059001]
	};
get_skill(_Info)-> ?ERR("get_skill_data_not_exist===>~w", [_Info]), undefined.

get_effect(10000) -> 
	#effect_data{
		bid = 10000
		,group = 1000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(10011) -> 
	#effect_data{
		bid = 10011
		,group = 1001
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(10031) -> 
	#effect_data{
		bid = 10031
		,group = 1003
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(10051) -> 
	#effect_data{
		bid = 10051
		,group = 1005
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(10110) -> 
	#effect_data{
		bid = 10110
		,group = 1010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10111) -> 
	#effect_data{
		bid = 10111
		,group = 1011
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10121) -> 
	#effect_data{
		bid = 10121
		,group = 1012
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10201) -> 
	#effect_data{
		bid = 10201
		,group = 1020
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10281) -> 
	#effect_data{
		bid = 10281
		,group = 1028
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10211) -> 
	#effect_data{
		bid = 10211
		,group = 1021
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2140}], 3210}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(10231) -> 
	#effect_data{
		bid = 10231
		,group = 1023
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16501,19803]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(10239) -> 
	#effect_data{
		bid = 10239
		,group = 1023
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(10251) -> 
	#effect_data{
		bid = 10251
		,group = 1025
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2140}], 3210}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(10291) -> 
	#effect_data{
		bid = 10291
		,group = 1029
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10301) -> 
	#effect_data{
		bid = 10301
		,group = 1030
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10311) -> 
	#effect_data{
		bid = 10311
		,group = 1031
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10331) -> 
	#effect_data{
		bid = 10331
		,group = 1032
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1610},{target_hp_per, -500}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10391) -> 
	#effect_data{
		bid = 10391
		,group = 1039
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10401) -> 
	#effect_data{
		bid = 10401
		,group = 1040
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10411) -> 
	#effect_data{
		bid = 10411
		,group = 1041
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10431) -> 
	#effect_data{
		bid = 10431
		,group = 1043
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10432) -> 
	#effect_data{
		bid = 10432
		,group = 1043
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10433) -> 
	#effect_data{
		bid = 10433
		,group = 1043
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10491) -> 
	#effect_data{
		bid = 10491
		,group = 1049
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10501) -> 
	#effect_data{
		bid = 10501
		,group = 1050
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10511) -> 
	#effect_data{
		bid = 10511
		,group = 1051
		,target_type = skill
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10232]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10531) -> 
	#effect_data{
		bid = 10531
		,group = 1053
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19103,11002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10591) -> 
	#effect_data{
		bid = 10591
		,group = 1059
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95000001) -> 
	#effect_data{
		bid = 95000001
		,group = 950000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95001001) -> 
	#effect_data{
		bid = 95001001
		,group = 950010
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 810}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95001002) -> 
	#effect_data{
		bid = 95001002
		,group = 950010
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 970}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95001003) -> 
	#effect_data{
		bid = 95001003
		,group = 950010
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95001011) -> 
	#effect_data{
		bid = 95001011
		,group = 950010
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 2080},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95001012) -> 
	#effect_data{
		bid = 95001012
		,group = 950010
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 2490},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95001013) -> 
	#effect_data{
		bid = 95001013
		,group = 950010
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 3000},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95001022) -> 
	#effect_data{
		bid = 95001022
		,group = 950010
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10701]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95001023) -> 
	#effect_data{
		bid = 95001023
		,group = 950010
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10702,10212]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95003001) -> 
	#effect_data{
		bid = 95003001
		,group = 950030
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95003002) -> 
	#effect_data{
		bid = 95003002
		,group = 950030
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1180}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95003003) -> 
	#effect_data{
		bid = 95003003
		,group = 950030
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1420}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95003011) -> 
	#effect_data{
		bid = 95003011
		,group = 950030
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10211]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(95003012) -> 
	#effect_data{
		bid = 95003012
		,group = 950030
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10211,10701]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(95003013) -> 
	#effect_data{
		bid = 95003013
		,group = 950030
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10212,10702]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95004001) -> 
	#effect_data{
		bid = 95004001
		,group = 950040
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37210]},{self_buff, [10111]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(95004002) -> 
	#effect_data{
		bid = 95004002
		,group = 950040
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37220]},{self_buff, [10112]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(95004003) -> 
	#effect_data{
		bid = 95004003
		,group = 950040
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37170]},{self_buff, [10112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95004004) -> 
	#effect_data{
		bid = 95004004
		,group = 950030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95004005) -> 
	#effect_data{
		bid = 95004005
		,group = 950030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10113]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95009001) -> 
	#effect_data{
		bid = 95009001
		,group = 950090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95010001) -> 
	#effect_data{
		bid = 95010001
		,group = 950100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95011001) -> 
	#effect_data{
		bid = 95011001
		,group = 950110
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95011002) -> 
	#effect_data{
		bid = 95011002
		,group = 950110
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95011003) -> 
	#effect_data{
		bid = 95011003
		,group = 950110
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2090}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95011011) -> 
	#effect_data{
		bid = 95011011
		,group = 950110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(95011012) -> 
	#effect_data{
		bid = 95011012
		,group = 950110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(95011013) -> 
	#effect_data{
		bid = 95011013
		,group = 950110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 0
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(95011021) -> 
	#effect_data{
		bid = 95011021
		,group = 950110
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
get_effect(95013001) -> 
	#effect_data{
		bid = 95013001
		,group = 950130
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95013002) -> 
	#effect_data{
		bid = 95013002
		,group = 950130
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3120}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95013003) -> 
	#effect_data{
		bid = 95013003
		,group = 950130
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95013011) -> 
	#effect_data{
		bid = 95013011
		,group = 950130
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
get_effect(95013012) -> 
	#effect_data{
		bid = 95013012
		,group = 950130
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
get_effect(95013013) -> 
	#effect_data{
		bid = 95013013
		,group = 950130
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
get_effect(95013021) -> 
	#effect_data{
		bid = 95013021
		,group = 950130
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95013022) -> 
	#effect_data{
		bid = 95013022
		,group = 950130
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95013023) -> 
	#effect_data{
		bid = 95013023
		,group = 950130
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95014001) -> 
	#effect_data{
		bid = 95014001
		,group = 950140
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
get_effect(95014002) -> 
	#effect_data{
		bid = 95014002
		,group = 950140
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
get_effect(95014003) -> 
	#effect_data{
		bid = 95014003
		,group = 950140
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
get_effect(95014011) -> 
	#effect_data{
		bid = 95014011
		,group = 950140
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
get_effect(95014012) -> 
	#effect_data{
		bid = 95014012
		,group = 950140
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
get_effect(95014013) -> 
	#effect_data{
		bid = 95014013
		,group = 950140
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
get_effect(95019001) -> 
	#effect_data{
		bid = 95019001
		,group = 950190
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95011501) -> 
	#effect_data{
		bid = 95011501
		,group = 950115
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95011502) -> 
	#effect_data{
		bid = 95011502
		,group = 950115
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95011503) -> 
	#effect_data{
		bid = 95011503
		,group = 950115
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2090}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(95011511) -> 
	#effect_data{
		bid = 95011511
		,group = 950115
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 550
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(95011512) -> 
	#effect_data{
		bid = 95011512
		,group = 950115
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 670
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(95011513) -> 
	#effect_data{
		bid = 95011513
		,group = 950115
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 790
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(95011521) -> 
	#effect_data{
		bid = 95011521
		,group = 950115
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
get_effect(95020001) -> 
	#effect_data{
		bid = 95020001
		,group = 950200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95028001) -> 
	#effect_data{
		bid = 95028001
		,group = 950280
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95021001) -> 
	#effect_data{
		bid = 95021001
		,group = 950210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2140}], 3210}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(95021002) -> 
	#effect_data{
		bid = 95021002
		,group = 950210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2560}], 3840}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(95021003) -> 
	#effect_data{
		bid = 95021003
		,group = 950210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 3000}], 4500}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(95023001) -> 
	#effect_data{
		bid = 95023001
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(95023002) -> 
	#effect_data{
		bid = 95023002
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(95023003) -> 
	#effect_data{
		bid = 95023003
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(95023011) -> 
	#effect_data{
		bid = 95023011
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16511,19803]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(95023012) -> 
	#effect_data{
		bid = 95023012
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16512,19803]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(95023013) -> 
	#effect_data{
		bid = 95023013
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16513,19803]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(95023021) -> 
	#effect_data{
		bid = 95023021
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 200}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(95023022) -> 
	#effect_data{
		bid = 95023022
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 200}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(95023023) -> 
	#effect_data{
		bid = 95023023
		,group = 950230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 200}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(95023031) -> 
	#effect_data{
		bid = 95023031
		,group = 950230
		,target_type = enemy_and_random
		,target_num = 5
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21890]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(95023041) -> 
	#effect_data{
		bid = 95023041
		,group = 950230
		,target_type = ally_and_random
		,target_num = 5
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_by_camp_type, [{5, [11811]}]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(95023042) -> 
	#effect_data{
		bid = 95023042
		,group = 950230
		,target_type = ally_and_random
		,target_num = 5
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_by_camp_type, [{5, [11812]}]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(95023043) -> 
	#effect_data{
		bid = 95023043
		,group = 950230
		,target_type = ally_and_random
		,target_num = 5
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_by_camp_type, [{5, [11813]}]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(95023099) -> 
	#effect_data{
		bid = 95023099
		,group = 950239
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(95024001) -> 
	#effect_data{
		bid = 95024001
		,group = 950240
		,target_type = attack
		,target_num = 5
		,effect_type = convert_buff
		,hurt_type = physical
		,effect_param = [{convert_info, [1], {1,1}, 21401}]
		,base_hit = 500
		,hit_type = normal_hit
		,effect_desc = ?T("诅咒转化")
	};
get_effect(95024002) -> 
	#effect_data{
		bid = 95024002
		,group = 950240
		,target_type = attack
		,target_num = 5
		,effect_type = convert_buff
		,hurt_type = physical
		,effect_param = [{convert_info, [1], {1,1}, 21401}]
		,base_hit = 500
		,hit_type = normal_hit
		,effect_desc = ?T("诅咒转化")
	};
get_effect(95024003) -> 
	#effect_data{
		bid = 95024003
		,group = 950240
		,target_type = attack
		,target_num = 5
		,effect_type = convert_buff
		,hurt_type = physical
		,effect_param = [{convert_info, [1], {1,1}, 21401}]
		,base_hit = 700
		,hit_type = normal_hit
		,effect_desc = ?T("诅咒转化")
	};
get_effect(95024011) -> 
	#effect_data{
		bid = 95024011
		,group = 950240
		,target_type = attack
		,target_num = 5
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{by_buff_group_num, 1, [214], [{dam, 10}],[{max_buff_num, 2}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95024012) -> 
	#effect_data{
		bid = 95024012
		,group = 950240
		,target_type = attack
		,target_num = 5
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{by_buff_group_num, 1, [214], [{dam, 30}],[{max_buff_num, 5}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95024013) -> 
	#effect_data{
		bid = 95024013
		,group = 950240
		,target_type = attack
		,target_num = 5
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{by_buff_group_num, 1, [214], [{dam, 50}],[{max_buff_num, 5}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95025001) -> 
	#effect_data{
		bid = 95025001
		,group = 950250
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2140}], 3210}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(95025002) -> 
	#effect_data{
		bid = 95025002
		,group = 950250
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2560}], 3840}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(95025003) -> 
	#effect_data{
		bid = 95025003
		,group = 950250
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 3000}], 4500}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(95029001) -> 
	#effect_data{
		bid = 95029001
		,group = 950200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95030001) -> 
	#effect_data{
		bid = 95030001
		,group = 950300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95031001) -> 
	#effect_data{
		bid = 95031001
		,group = 950310
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95031002) -> 
	#effect_data{
		bid = 95031002
		,group = 950310
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 860},{enhance_by_buff_style, {[2,3] , 30, 1}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95031003) -> 
	#effect_data{
		bid = 95031003
		,group = 950310
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1040},{enhance_by_buff_style, {[2,3] , 50, 1}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95031011) -> 
	#effect_data{
		bid = 95031011
		,group = 950310
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(95031012) -> 
	#effect_data{
		bid = 95031012
		,group = 950310
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(95031013) -> 
	#effect_data{
		bid = 95031013
		,group = 950310
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95033001) -> 
	#effect_data{
		bid = 95033001
		,group = 950330
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1610},{target_hp_per, -500}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95033002) -> 
	#effect_data{
		bid = 95033002
		,group = 950330
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1940},{target_hp_per, -600}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95033003) -> 
	#effect_data{
		bid = 95033003
		,group = 950330
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,2330},{target_hp_per, -730}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95033011) -> 
	#effect_data{
		bid = 95033011
		,group = 950330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1610},{target_hp_per, -500}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95033012) -> 
	#effect_data{
		bid = 95033012
		,group = 950330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1940},{target_hp_per, -600}]},{kill_target, {hp_per, 200},{max_hurt,4000}},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95033013) -> 
	#effect_data{
		bid = 95033013
		,group = 950330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,2330},{target_hp_per, -730}]},{kill_target, {hp_per, 300},{max_hurt,4000}},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95034001) -> 
	#effect_data{
		bid = 95034001
		,group = 950340
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(95034002) -> 
	#effect_data{
		bid = 95034002
		,group = 950340
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(95034003) -> 
	#effect_data{
		bid = 95034003
		,group = 950340
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(95034011) -> 
	#effect_data{
		bid = 95034011
		,group = 950340
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 800}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95034012) -> 
	#effect_data{
		bid = 95034012
		,group = 950340
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95034013) -> 
	#effect_data{
		bid = 95034013
		,group = 950340
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 1200}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95039001) -> 
	#effect_data{
		bid = 95039001
		,group = 950390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95040001) -> 
	#effect_data{
		bid = 95040001
		,group = 950400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95041001) -> 
	#effect_data{
		bid = 95041001
		,group = 950410
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95041002) -> 
	#effect_data{
		bid = 95041002
		,group = 950410
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95041003) -> 
	#effect_data{
		bid = 95041003
		,group = 950410
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95041011) -> 
	#effect_data{
		bid = 95041011
		,group = 950410
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95041012) -> 
	#effect_data{
		bid = 95041012
		,group = 950410
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95041013) -> 
	#effect_data{
		bid = 95041013
		,group = 950410
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16204]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95041021) -> 
	#effect_data{
		bid = 95041021
		,group = 950410
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [19801,19851]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043001) -> 
	#effect_data{
		bid = 95043001
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [95043101,95043111,95043121]}, {3, [95043201,95043211,95043221,95043231,95043801]}, {6, [95043301,95043311,95043321,95043331,95043341,95043801]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043002) -> 
	#effect_data{
		bid = 95043002
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [95043102,95043112,95043122]}, {3, [95043202,95043212,95043222,95043232,95043802]}, {6, [95043302,95043312,95043322,95043332,95043342,95043802]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043003) -> 
	#effect_data{
		bid = 95043003
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [95043103,95043113,95043123]}, {3, [95043203,95043213,95043223,95043233,95043803]}, {6, [95043303,95043313,95043323,95043333,95043343,95043803]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049901) -> 
	#effect_data{
		bid = 95049901
		,group = 950499
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [95043101,95043111,95043121]}, {3, [95043201,95043211,95043221,95043231,95049801]}, {6, [95043301,95043311,95043321,95043331,95043341,95049801]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049902) -> 
	#effect_data{
		bid = 95049902
		,group = 950499
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [95043102,95043112,95043122]}, {3, [95043202,95043212,95043222,95043232,95049802]}, {6, [95043302,95043312,95043322,95043332,95043342,95049802]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049903) -> 
	#effect_data{
		bid = 95049903
		,group = 950499
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [95043103,95043113,95043123]}, {3, [95043203,95043213,95043223,95043233,95049803]}, {6, [95043303,95043313,95043323,95043333,95043343,95049803]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043101) -> 
	#effect_data{
		bid = 95043101
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043102) -> 
	#effect_data{
		bid = 95043102
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043103) -> 
	#effect_data{
		bid = 95043103
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043111) -> 
	#effect_data{
		bid = 95043111
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043112) -> 
	#effect_data{
		bid = 95043112
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043113) -> 
	#effect_data{
		bid = 95043113
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043121) -> 
	#effect_data{
		bid = 95043121
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043122) -> 
	#effect_data{
		bid = 95043122
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043123) -> 
	#effect_data{
		bid = 95043123
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043201) -> 
	#effect_data{
		bid = 95043201
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043202) -> 
	#effect_data{
		bid = 95043202
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043203) -> 
	#effect_data{
		bid = 95043203
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043211) -> 
	#effect_data{
		bid = 95043211
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043212) -> 
	#effect_data{
		bid = 95043212
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043213) -> 
	#effect_data{
		bid = 95043213
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043221) -> 
	#effect_data{
		bid = 95043221
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043222) -> 
	#effect_data{
		bid = 95043222
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043223) -> 
	#effect_data{
		bid = 95043223
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043231) -> 
	#effect_data{
		bid = 95043231
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043232) -> 
	#effect_data{
		bid = 95043232
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043233) -> 
	#effect_data{
		bid = 95043233
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043301) -> 
	#effect_data{
		bid = 95043301
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043302) -> 
	#effect_data{
		bid = 95043302
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043303) -> 
	#effect_data{
		bid = 95043303
		,group = 950430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043311) -> 
	#effect_data{
		bid = 95043311
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043312) -> 
	#effect_data{
		bid = 95043312
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043313) -> 
	#effect_data{
		bid = 95043313
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043321) -> 
	#effect_data{
		bid = 95043321
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043322) -> 
	#effect_data{
		bid = 95043322
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043323) -> 
	#effect_data{
		bid = 95043323
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043331) -> 
	#effect_data{
		bid = 95043331
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043332) -> 
	#effect_data{
		bid = 95043332
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043333) -> 
	#effect_data{
		bid = 95043333
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043341) -> 
	#effect_data{
		bid = 95043341
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043342) -> 
	#effect_data{
		bid = 95043342
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043343) -> 
	#effect_data{
		bid = 95043343
		,group = 950430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043801) -> 
	#effect_data{
		bid = 95043801
		,group = 950430
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 950451},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043802) -> 
	#effect_data{
		bid = 95043802
		,group = 950430
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 950452},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043803) -> 
	#effect_data{
		bid = 95043803
		,group = 950430
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 950453},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049801) -> 
	#effect_data{
		bid = 95049801
		,group = 950498
		,target_type = enemy_except_skill_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 950491},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049802) -> 
	#effect_data{
		bid = 95049802
		,group = 950498
		,target_type = enemy_except_skill_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 950492},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049803) -> 
	#effect_data{
		bid = 95049803
		,group = 950498
		,target_type = enemy_except_skill_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 950493},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95045101) -> 
	#effect_data{
		bid = 95045101
		,group = 950451
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95045201) -> 
	#effect_data{
		bid = 95045201
		,group = 950452
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95045301) -> 
	#effect_data{
		bid = 95045301
		,group = 950453
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049101) -> 
	#effect_data{
		bid = 95049101
		,group = 950491
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049201) -> 
	#effect_data{
		bid = 95049201
		,group = 950492
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95049301) -> 
	#effect_data{
		bid = 95049301
		,group = 950493
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1700}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043501) -> 
	#effect_data{
		bid = 95043501
		,group = 950430
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_hit
		,hurt_type = physical
		,effect_param = [{hit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043601) -> 
	#effect_data{
		bid = 95043601
		,group = 950430
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95043701) -> 
	#effect_data{
		bid = 95043701
		,group = 950430
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95044001) -> 
	#effect_data{
		bid = 95044001
		,group = 950440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [15201]}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(95044002) -> 
	#effect_data{
		bid = 95044002
		,group = 950440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [15202]}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(95044003) -> 
	#effect_data{
		bid = 95044003
		,group = 950440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [15203]}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(95049001) -> 
	#effect_data{
		bid = 95049001
		,group = 950490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95050001) -> 
	#effect_data{
		bid = 95050001
		,group = 950500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051001) -> 
	#effect_data{
		bid = 95051001
		,group = 950510
		,target_type = last_target
		,target_num = 99
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051002) -> 
	#effect_data{
		bid = 95051002
		,group = 950510
		,target_type = last_target
		,target_num = 99
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 2}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051003) -> 
	#effect_data{
		bid = 95051003
		,group = 950510
		,target_type = last_target
		,target_num = 99
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051011) -> 
	#effect_data{
		bid = 95051011
		,group = 950510
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10230]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051012) -> 
	#effect_data{
		bid = 95051012
		,group = 950510
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10231]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051013) -> 
	#effect_data{
		bid = 95051013
		,group = 950510
		,target_type = skill
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10232]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051022) -> 
	#effect_data{
		bid = 95051022
		,group = 950510
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {no_career_type, 3}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10410]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051023) -> 
	#effect_data{
		bid = 95051023
		,group = 950510
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {no_career_type, 3}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10404]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051032) -> 
	#effect_data{
		bid = 95051032
		,group = 950510
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10404]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95051033) -> 
	#effect_data{
		bid = 95051033
		,group = 950510
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95053001) -> 
	#effect_data{
		bid = 95053001
		,group = 950530
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19101,11001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95053002) -> 
	#effect_data{
		bid = 95053002
		,group = 950530
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19102,11001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95053003) -> 
	#effect_data{
		bid = 95053003
		,group = 950530
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19106,11002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(95054001) -> 
	#effect_data{
		bid = 95054001
		,group = 950540
		,target_type = skill
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1600}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95054002) -> 
	#effect_data{
		bid = 95054002
		,group = 950540
		,target_type = skill
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2000}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95054003) -> 
	#effect_data{
		bid = 95054003
		,group = 950540
		,target_type = skill
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2400}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(95059001) -> 
	#effect_data{
		bid = 95059001
		,group = 950590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(_Info)-> ?ERR("get_effect_data_not_exist===>~w", [_Info]), undefined.

get_skill_id_by_group(950000, 1) -> 9500001;
get_skill_id_by_group(950010, 1) -> 9500101;
get_skill_id_by_group(950010, 2) -> 9500102;
get_skill_id_by_group(950010, 3) -> 9500103;
get_skill_id_by_group(950020, 1) -> 9500201;
get_skill_id_by_group(950020, 2) -> 9500202;
get_skill_id_by_group(950020, 3) -> 9500203;
get_skill_id_by_group(950030, 1) -> 9500301;
get_skill_id_by_group(950030, 2) -> 9500302;
get_skill_id_by_group(950030, 3) -> 9500303;
get_skill_id_by_group(950040, 1) -> 9500401;
get_skill_id_by_group(950040, 2) -> 9500402;
get_skill_id_by_group(950040, 3) -> 9500403;
get_skill_id_by_group(950090, 1) -> 9500901;
get_skill_id_by_group(950100, 1) -> 9501001;
get_skill_id_by_group(950110, 1) -> 9501101;
get_skill_id_by_group(950110, 2) -> 9501102;
get_skill_id_by_group(950110, 3) -> 9501103;
get_skill_id_by_group(950120, 1) -> 9501201;
get_skill_id_by_group(950120, 2) -> 9501202;
get_skill_id_by_group(950120, 3) -> 9501203;
get_skill_id_by_group(950130, 1) -> 9501301;
get_skill_id_by_group(950130, 2) -> 9501302;
get_skill_id_by_group(950130, 3) -> 9501303;
get_skill_id_by_group(950140, 1) -> 9501401;
get_skill_id_by_group(950140, 2) -> 9501402;
get_skill_id_by_group(950140, 3) -> 9501403;
get_skill_id_by_group(950190, 1) -> 9501901;
get_skill_id_by_group(950115, 1) -> 9501151;
get_skill_id_by_group(950115, 2) -> 9501152;
get_skill_id_by_group(950115, 3) -> 9501153;
get_skill_id_by_group(950200, 1) -> 9502001;
get_skill_id_by_group(950280, 1) -> 9502801;
get_skill_id_by_group(950210, 1) -> 9502101;
get_skill_id_by_group(950210, 2) -> 9502102;
get_skill_id_by_group(950210, 3) -> 9502103;
get_skill_id_by_group(950220, 1) -> 9502201;
get_skill_id_by_group(950220, 2) -> 9502202;
get_skill_id_by_group(950220, 3) -> 9502203;
get_skill_id_by_group(950230, 1) -> 9502301;
get_skill_id_by_group(950230, 2) -> 9502302;
get_skill_id_by_group(950230, 3) -> 9502303;
get_skill_id_by_group(950240, 1) -> 9502401;
get_skill_id_by_group(950240, 2) -> 9502402;
get_skill_id_by_group(950240, 3) -> 9502403;
get_skill_id_by_group(950250, 1) -> 9502501;
get_skill_id_by_group(950250, 2) -> 9502502;
get_skill_id_by_group(950250, 3) -> 9502503;
get_skill_id_by_group(950239, 1) -> 9502399;
get_skill_id_by_group(950290, 1) -> 9502901;
get_skill_id_by_group(950300, 1) -> 9503001;
get_skill_id_by_group(950310, 1) -> 9503101;
get_skill_id_by_group(950310, 2) -> 9503102;
get_skill_id_by_group(950310, 3) -> 9503103;
get_skill_id_by_group(950320, 1) -> 9503201;
get_skill_id_by_group(950320, 2) -> 9503202;
get_skill_id_by_group(950320, 3) -> 9503203;
get_skill_id_by_group(950330, 1) -> 9503301;
get_skill_id_by_group(950330, 2) -> 9503302;
get_skill_id_by_group(950330, 3) -> 9503303;
get_skill_id_by_group(950340, 1) -> 9503401;
get_skill_id_by_group(950340, 2) -> 9503402;
get_skill_id_by_group(950340, 3) -> 9503403;
get_skill_id_by_group(950390, 1) -> 9503901;
get_skill_id_by_group(950301, 1) -> 9503011;
get_skill_id_by_group(950311, 1) -> 9503111;
get_skill_id_by_group(950311, 2) -> 9503112;
get_skill_id_by_group(950311, 3) -> 9503113;
get_skill_id_by_group(950331, 1) -> 9503311;
get_skill_id_by_group(950331, 2) -> 9503312;
get_skill_id_by_group(950331, 3) -> 9503313;
get_skill_id_by_group(950302, 1) -> 9503021;
get_skill_id_by_group(950312, 1) -> 9503121;
get_skill_id_by_group(950312, 2) -> 9503122;
get_skill_id_by_group(950312, 3) -> 9503123;
get_skill_id_by_group(950332, 1) -> 9503321;
get_skill_id_by_group(950332, 2) -> 9503322;
get_skill_id_by_group(950332, 3) -> 9503323;
get_skill_id_by_group(950400, 1) -> 9504001;
get_skill_id_by_group(950410, 1) -> 9504101;
get_skill_id_by_group(950410, 2) -> 9504102;
get_skill_id_by_group(950410, 3) -> 9504103;
get_skill_id_by_group(950420, 1) -> 9504201;
get_skill_id_by_group(950420, 2) -> 9504202;
get_skill_id_by_group(950420, 3) -> 9504203;
get_skill_id_by_group(950430, 1) -> 9504301;
get_skill_id_by_group(950430, 2) -> 9504302;
get_skill_id_by_group(950430, 3) -> 9504303;
get_skill_id_by_group(950440, 1) -> 9504401;
get_skill_id_by_group(950440, 2) -> 9504402;
get_skill_id_by_group(950440, 3) -> 9504403;
get_skill_id_by_group(950490, 1) -> 9504901;
get_skill_id_by_group(950435, 1) -> 9504351;
get_skill_id_by_group(950435, 2) -> 9504352;
get_skill_id_by_group(950435, 3) -> 9504353;
get_skill_id_by_group(950500, 1) -> 9505001;
get_skill_id_by_group(950510, 1) -> 9505101;
get_skill_id_by_group(950510, 2) -> 9505102;
get_skill_id_by_group(950510, 3) -> 9505103;
get_skill_id_by_group(950520, 1) -> 9505201;
get_skill_id_by_group(950520, 2) -> 9505202;
get_skill_id_by_group(950520, 3) -> 9505203;
get_skill_id_by_group(950530, 1) -> 9505301;
get_skill_id_by_group(950530, 2) -> 9505302;
get_skill_id_by_group(950530, 3) -> 9505303;
get_skill_id_by_group(950540, 1) -> 9505401;
get_skill_id_by_group(950540, 2) -> 9505402;
get_skill_id_by_group(950540, 3) -> 9505403;
get_skill_id_by_group(950590, 1) -> 9505901;
get_skill_id_by_group(_Id, _Lev) -> undefined.