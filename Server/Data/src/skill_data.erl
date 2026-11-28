%%----------------------------------------------------
%% 此文件由数据工具生成 skill_other_part_data.xml
%%----------------------------------------------------
% 
%% @author whjing2011@gmail.com
%%----------------------------------------------------
-module(skill_data).
-export([
        check_skill_data/0,
        check_skill_data_id/1,
        check_skill_data_normal/2,
        check_skill_data_active/2,
        check_skill_data_passive/2,
        get_skill/1,
        get_effect/1,
        get_buff/1,
        get_buff_pro/1,
        get_skill_id_by_group/2
]).
-include("common.hrl").
-include("skill.hrl").

check_skill_data() ->
    check_skill_id_repeat(list_ids(), #{}),
    [check_skill_data_id(Id) || Id <- list_ids()].
check_skill_data_id(Id) ->
    case is_check_data({skill, Id}) of 
        true ->
            case skill_data:get_skill(Id) of 
                #skill_data{effect_list = EffList, type = Type} ->
                    [check_skill_data_eff(EId, Id, Type) || EId <- EffList];
                _ -> pass 
            end;
        _ -> pass 
    end.
check_skill_id_repeat([], IdMap) ->
    IdMap;
check_skill_id_repeat([Id | T], IdMap) ->
    case maps:get(Id, IdMap, 0) of 
        0 -> check_skill_id_repeat(T, maps:put(Id, 1, IdMap));
        _ -> 
            ?DATA_ERR("技能ID重复了:~w", [Id]),
            check_skill_id_repeat(T, IdMap)
    end.
check_skill_data_eff(Id, SkillId, SkillType) ->
    case is_check_data({skill_eff, Id}) of 
        true ->
            case skill_data:get_effect(Id) of 
                %% #effect_data{effect_type = hurt} when SkillType =:= passive_skill ->
                %%     ?DATA_ERR("被动技能~w====~w的效果类型为hurt", [SkillId, Id]);
                #effect_data{passive_effect = Passive, effect_type = hurt} when Passive =/= none ->
                    ?DATA_ERR("被动技能====~w的效果类型为hurt", [Id]);
                _ -> skip 
            end,
            case skill_data:get_effect(Id) of 
                #effect_data{effect_param = Params = [_ | _]} ->
                    case lists:keyfind(buff, 1, Params) of 
                        {buff, Buffs = [_ | _]} ->
                            [check_buff_data(BuffId) || BuffId <- Buffs];
                        {buff, BuffId} -> 
                            check_buff_data(BuffId);
                        _ -> pass 
                    end,
                    case lists:keyfind(self_buff, 1, Params) of 
                        {self_buff, Buffs1 = [_ | _]} ->
                            [check_buff_data(BuffId) || BuffId <- Buffs1];
                        {self_buff, BuffId1} -> 
                            check_buff_data(BuffId1);
                        _ -> pass 
                    end,
                    case lists:keyfind(target_to_self_buff, 1, Params) of 
                        {target_to_self_buff, Buffs2 = [_ | _]} ->
                            [check_buff_data(BuffId2) || BuffId2 <- Buffs2];
                        {target_to_self_buff, BuffId2} -> 
                            check_buff_data(BuffId2);
                        _ -> pass 
                    end;
                _ -> pass 
            end;
        _ -> pass 
    end.

is_check_data(Key) ->
    Map = get(check_info),
    put(check_info, maps:put(Key, 1, Map)),
    maps:get(Key, Map, 0) =:= 0.

check_buff_data(BuffId) ->
    case skill_data:get_buff(BuffId) of 
        #combat_buff_data{join_type = use_by_pro} ->
            skill_data:get_buff_pro(BuffId);
        _ -> pass 
    end.
    
check_skill_data_normal([], From) ->
    ?DATA_ERR("[~w]没有配置普攻技能", [From]);
check_skill_data_normal([SkillId | T], From) ->
    case skill_data:get_skill(SkillId) of
        #skill_data{is_normal_skill = ?true} -> true;
        _ -> check_skill_data_normal(T, From) 
    end.

check_skill_data_active(SkillId, From) ->
    case is_check_data({skill_active, SkillId}) of 
        true ->
            case skill_data:get_skill(SkillId) of 
                #skill_data{type = active_skill} -> pass;
                #skill_data{} ->
                    ?DATA_ERR("不是主动技能:~w ~w", [SkillId, From]);
                _ -> pass 
            end;
        _ -> pass 
    end.

check_skill_data_passive(SkillId, From) ->
    case is_check_data({skill_passive, SkillId}) of 
        true ->
            case skill_data:get_skill(SkillId) of 
                #skill_data{type = passive_skill} -> pass;
                #skill_data{} ->
                    ?DATA_ERR("不是被动技能:~w ~w", [SkillId, From]);
                _ -> pass 
            end;
        _ -> pass
    end.

list_ids() ->
    lists:concat([
        skill_part1_data:list_ids()
        ,skill_part2_data:list_ids()
        ,skill_part3_data:list_ids()
        ,skill_part4_data:list_ids()
        ,skill_part5_data:list_ids()
        ,skill_part6_data:list_ids()
    ]).

get_skill(SkillId) ->
    case skill_part1_data:get_skill(SkillId) of 
        undefined ->
            case skill_part2_data:get_skill(SkillId) of 
                undefined ->
                    case skill_part3_data:get_skill(SkillId) of
                        undefined -> 
                            case skill_part4_data:get_skill(SkillId) of 
                                undefined -> 
                                    case skill_part5_data:get_skill(SkillId) of 
                                        undefined -> skill_part6_data:get_skill(SkillId);
                                        Ret -> Ret 
                                    end;
                                Ret -> Ret 
                            end;
                        Ret -> Ret 
                    end;
                Ret -> Ret 
            end;
        Ret -> Ret 
    end.

get_effect(EffectId) ->
    case skill_part1_data:get_effect(EffectId) of 
        undefined ->
            case skill_part2_data:get_effect(EffectId) of 
                undefined ->
                    case skill_part3_data:get_effect(EffectId) of
                        undefined -> 
                            case skill_part4_data:get_effect(EffectId) of 
                                undefined ->  
                                    case skill_part5_data:get_effect(EffectId) of 
                                        undefined ->  skill_part6_data:get_effect(EffectId);
                                        Ret -> Ret 
                                    end;
                                Ret -> Ret 
                            end;
                        Ret -> Ret 
                    end;
                Ret -> Ret 
            end;
        Ret -> Ret 
    end.

get_skill_id_by_group(SkillId, Lev) ->
    case skill_part1_data:get_skill_id_by_group(SkillId, Lev) of 
        undefined ->
            case skill_part2_data:get_skill_id_by_group(SkillId, Lev) of 
                undefined ->
                    case skill_part3_data:get_skill_id_by_group(SkillId, Lev) of
                        undefined -> 
                            case skill_part4_data:get_skill_id_by_group(SkillId, Lev) of
                                undefined -> 
                                    case skill_part5_data:get_skill_id_by_group(SkillId, Lev) of
                                        undefined -> skill_part6_data:get_skill_id_by_group(SkillId, Lev);
                                        Ret -> Ret 
                                    end;
                                Ret -> Ret 
                            end;
                        Ret -> Ret 
                    end;
                Ret -> Ret 
            end;
        Ret -> Ret 
    end.

get_buff(10101) -> 
	#combat_buff_data{
		bid = 10101
		,name = ?T("攻击提升")
		,group = 1010
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升5%，持续2回合")
		,is_show = true
		,group_pro = 101
		,dot_type = 0
	};
get_buff(10102) -> 
	#combat_buff_data{
		bid = 10102
		,name = ?T("攻击提升")
		,group = 1010
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,80}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升8%，持续2回合")
		,is_show = true
		,group_pro = 102
		,dot_type = 0
	};
get_buff(10103) -> 
	#combat_buff_data{
		bid = 10103
		,name = ?T("攻击提升")
		,group = 1010
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,120}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升12%，持续2回合")
		,is_show = true
		,group_pro = 103
		,dot_type = 0
	};
get_buff(10104) -> 
	#combat_buff_data{
		bid = 10104
		,name = ?T("攻击提升")
		,group = 101
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,20}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升2%，该状态可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10105) -> 
	#combat_buff_data{
		bid = 10105
		,name = ?T("攻击提升")
		,group = 101
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,30}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升3%，该状态可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10111) -> 
	#combat_buff_data{
		bid = 10111
		,name = ?T("攻击提升")
		,group = 1011
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,20}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升2%，最多可叠加10层")
		,is_show = true
		,group_pro = 111
		,dot_type = 0
	};
get_buff(10112) -> 
	#combat_buff_data{
		bid = 10112
		,name = ?T("攻击提升")
		,group = 1011
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,30}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升3%，最多可叠加10层")
		,is_show = true
		,group_pro = 112
		,dot_type = 0
	};
get_buff(10121) -> 
	#combat_buff_data{
		bid = 10121
		,name = ?T("攻击提升")
		,group = 1012
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，持续3回合")
		,is_show = true
		,group_pro = 151
		,dot_type = 0
	};
get_buff(10122) -> 
	#combat_buff_data{
		bid = 10122
		,name = ?T("攻击提升")
		,group = 1012
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续3回合")
		,is_show = true
		,group_pro = 201
		,dot_type = 0
	};
get_buff(10123) -> 
	#combat_buff_data{
		bid = 10123
		,name = ?T("攻击提升")
		,group = 1012
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升25%，持续3回合")
		,is_show = true
		,group_pro = 251
		,dot_type = 0
	};
get_buff(10131) -> 
	#combat_buff_data{
		bid = 10131
		,name = ?T("攻击提升")
		,group = 1013
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10132) -> 
	#combat_buff_data{
		bid = 10132
		,name = ?T("攻击提升")
		,group = 1013
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10133) -> 
	#combat_buff_data{
		bid = 10133
		,name = ?T("攻击提升")
		,group = 1013
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10141) -> 
	#combat_buff_data{
		bid = 10141
		,name = ?T("攻击提升")
		,group = 1014
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，持续2回合，该效果最多可叠加5层")
		,is_show = true
		,group_pro = 101
		,dot_type = 0
	};
get_buff(10151) -> 
	#combat_buff_data{
		bid = 10151
		,name = ?T("攻击提升")
		,group = 1015
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk, {actor_atk, 50}},{atk_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升【施法者攻击力的5%】+【单位自身攻击力的5%】攻击力，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10152) -> 
	#combat_buff_data{
		bid = 10152
		,name = ?T("攻击提升")
		,group = 1015
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk, {actor_atk, 60}},{atk_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升【施法者攻击力的6%】+【单位自身攻击力的5%】攻击力，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10153) -> 
	#combat_buff_data{
		bid = 10153
		,name = ?T("攻击提升")
		,group = 1015
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk, {actor_atk, 70}},{atk_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升【施法者攻击力的7%】+【单位自身攻击力的5%】攻击力，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10154) -> 
	#combat_buff_data{
		bid = 10154
		,name = ?T("攻击提升")
		,group = 1015
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk, {actor_atk, 80}},{atk_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升【施法者攻击力的8%】+【单位自身攻击力的5%】攻击力，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10155) -> 
	#combat_buff_data{
		bid = 10155
		,name = ?T("攻击提升")
		,group = 1015
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk, {actor_atk, 100}},{atk_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升【施法者攻击力的10%】+【单位自身攻击力的5%】攻击力，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10161) -> 
	#combat_buff_data{
		bid = 10161
		,name = ?T("攻击提升")
		,group = 1016
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 1
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，持续1回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10162) -> 
	#combat_buff_data{
		bid = 10162
		,name = ?T("攻击提升")
		,group = 1016
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 1
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续1回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10163) -> 
	#combat_buff_data{
		bid = 10163
		,name = ?T("攻击提升")
		,group = 1016
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 1
		,probability = 1000
		,buff_result = [{atk_per,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升30%，持续1回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10171) -> 
	#combat_buff_data{
		bid = 10171
		,name = ?T("攻击提升")
		,group = 1017
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,30}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升3%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 30
		,dot_type = 0
	};
get_buff(10172) -> 
	#combat_buff_data{
		bid = 10172
		,name = ?T("攻击提升")
		,group = 1017
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,60}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升6%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 60
		,dot_type = 0
	};
get_buff(10173) -> 
	#combat_buff_data{
		bid = 10173
		,name = ?T("攻击提升")
		,group = 1017
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10200) -> 
	#combat_buff_data{
		bid = 10200
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，持续2回合")
		,is_show = true
		,group_pro = 151
		,dot_type = 0
	};
get_buff(10201) -> 
	#combat_buff_data{
		bid = 10201
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续2回合")
		,is_show = true
		,group_pro = 201
		,dot_type = 0
	};
get_buff(10202) -> 
	#combat_buff_data{
		bid = 10202
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升25%，持续2回合")
		,is_show = true
		,group_pro = 251
		,dot_type = 0
	};
get_buff(10203) -> 
	#combat_buff_data{
		bid = 10203
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10204) -> 
	#combat_buff_data{
		bid = 10204
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10211) -> 
	#combat_buff_data{
		bid = 10211
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提20%，持续1回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10212) -> 
	#combat_buff_data{
		bid = 10212
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提25%，持续1回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10230) -> 
	#combat_buff_data{
		bid = 10230
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10231) -> 
	#combat_buff_data{
		bid = 10231
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10232) -> 
	#combat_buff_data{
		bid = 10232
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10235) -> 
	#combat_buff_data{
		bid = 10235
		,name = ?T("攻击提升")
		,group = 102
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升25%，持续4回合")
		,is_show = true
		,group_pro = 251
		,dot_type = 0
	};
get_buff(10250) -> 
	#combat_buff_data{
		bid = 10250
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,30},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 20
		,dot_type = 0
	};
get_buff(10251) -> 
	#combat_buff_data{
		bid = 10251
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,31},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.1%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 21
		,dot_type = 0
	};
get_buff(10252) -> 
	#combat_buff_data{
		bid = 10252
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,32},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.2%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 22
		,dot_type = 0
	};
get_buff(10253) -> 
	#combat_buff_data{
		bid = 10253
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,33},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.3%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 23
		,dot_type = 0
	};
get_buff(10254) -> 
	#combat_buff_data{
		bid = 10254
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,34},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.4%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 24
		,dot_type = 0
	};
get_buff(10255) -> 
	#combat_buff_data{
		bid = 10255
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,35},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.5%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 25
		,dot_type = 0
	};
get_buff(10256) -> 
	#combat_buff_data{
		bid = 10256
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,36},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.6%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 26
		,dot_type = 0
	};
get_buff(10257) -> 
	#combat_buff_data{
		bid = 10257
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,37},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.7%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 27
		,dot_type = 0
	};
get_buff(10258) -> 
	#combat_buff_data{
		bid = 10258
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,38},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升3.8%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 28
		,dot_type = 0
	};
get_buff(10259) -> 
	#combat_buff_data{
		bid = 10259
		,name = ?T("伤害提升")
		,group = 1025
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,40},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("每层buff提升4%伤害，最多叠加5层（该效果不可驱散）")
		,is_show = true
		,group_pro = 30
		,dot_type = 0
	};
get_buff(10261) -> 
	#combat_buff_data{
		bid = 10261
		,name = ?T("伤害提升")
		,group = 1026
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,80},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位伤害提升8%，持续1回合")
		,is_show = true
		,group_pro = 30
		,dot_type = 0
	};
get_buff(10262) -> 
	#combat_buff_data{
		bid = 10262
		,name = ?T("伤害提升")
		,group = 1026
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,110},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位伤害提升11%，持续1回合")
		,is_show = true
		,group_pro = 30
		,dot_type = 0
	};
get_buff(10263) -> 
	#combat_buff_data{
		bid = 10263
		,name = ?T("伤害提升")
		,group = 1026
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位伤害提升15%，持续1回合")
		,is_show = true
		,group_pro = 30
		,dot_type = 0
	};
get_buff(10301) -> 
	#combat_buff_data{
		bid = 10301
		,name = ?T("攻击提升")
		,group = 103
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,50}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升5%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10302) -> 
	#combat_buff_data{
		bid = 10302
		,name = ?T("攻击提升")
		,group = 103
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,80},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升8%，该效果自身可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10303) -> 
	#combat_buff_data{
		bid = 10303
		,name = ?T("攻击提升")
		,group = 103
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,100},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，该效果自身可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10304) -> 
	#combat_buff_data{
		bid = 10304
		,name = ?T("攻击提升")
		,group = 103
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,120}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升12%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10305) -> 
	#combat_buff_data{
		bid = 10305
		,name = ?T("攻击提升")
		,group = 103
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，该效果自身可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10401) -> 
	#combat_buff_data{
		bid = 10401
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10402) -> 
	#combat_buff_data{
		bid = 10402
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10403) -> 
	#combat_buff_data{
		bid = 10403
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10404) -> 
	#combat_buff_data{
		bid = 10404
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10405) -> 
	#combat_buff_data{
		bid = 10405
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 130}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升13%，持续2回合")
		,is_show = true
		,group_pro = 130
		,dot_type = 0
	};
get_buff(10406) -> 
	#combat_buff_data{
		bid = 10406
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 160}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升16%，持续2回合")
		,is_show = true
		,group_pro = 160
		,dot_type = 0
	};
get_buff(10407) -> 
	#combat_buff_data{
		bid = 10407
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 190}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升19%，持续2回合")
		,is_show = true
		,group_pro = 190
		,dot_type = 0
	};
get_buff(10408) -> 
	#combat_buff_data{
		bid = 10408
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 220}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升22%，持续2回合")
		,is_show = true
		,group_pro = 220
		,dot_type = 0
	};
get_buff(10409) -> 
	#combat_buff_data{
		bid = 10409
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10410) -> 
	#combat_buff_data{
		bid = 10410
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升5%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10411) -> 
	#combat_buff_data{
		bid = 10411
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升20%，持续4回合")
		,is_show = true
		,group_pro = 210
		,dot_type = 0
	};
get_buff(10412) -> 
	#combat_buff_data{
		bid = 10412
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击率提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10413) -> 
	#combat_buff_data{
		bid = 10413
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击率提升30%，持续2回合，该效果可叠加")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10414) -> 
	#combat_buff_data{
		bid = 10414
		,name = ?T("暴击率提升")
		,group = 104
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击率提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10431) -> 
	#combat_buff_data{
		bid = 10431
		,name = ?T("暴击率提升")
		,group = 1043
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 150},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击率提升15%（不可叠加，斯芬克斯用）")
		,is_show = false
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10432) -> 
	#combat_buff_data{
		bid = 10432
		,name = ?T("暴击率提升")
		,group = 1043
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击率提升20%（不可叠加，斯芬克斯用）")
		,is_show = false
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10441) -> 
	#combat_buff_data{
		bid = 10441
		,name = ?T("暴击率提升")
		,group = 1044
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升5%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10442) -> 
	#combat_buff_data{
		bid = 10442
		,name = ?T("暴击率提升")
		,group = 1044
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升7%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10443) -> 
	#combat_buff_data{
		bid = 10443
		,name = ?T("暴击率提升")
		,group = 1044
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 90}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升9%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10444) -> 
	#combat_buff_data{
		bid = 10444
		,name = ?T("暴击率提升")
		,group = 1044
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 110}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升11%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(10445) -> 
	#combat_buff_data{
		bid = 10445
		,name = ?T("暴击率提升")
		,group = 1044
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 130}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升13%，持续2回合")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(10451) -> 
	#combat_buff_data{
		bid = 10451
		,name = ?T("暴击率提升")
		,group = 1045
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升20%，持续1回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10501) -> 
	#combat_buff_data{
		bid = 10501
		,name = ?T("暴击伤害")
		,group = 105
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升30%，持续2回合，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10502) -> 
	#combat_buff_data{
		bid = 10502
		,name = ?T("暴击伤害")
		,group = 105
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升30%，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10503) -> 
	#combat_buff_data{
		bid = 10503
		,name = ?T("暴击伤害")
		,group = 105
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升30%，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10504) -> 
	#combat_buff_data{
		bid = 10504
		,name = ?T("暴击伤害")
		,group = 105
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升10%，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10505) -> 
	#combat_buff_data{
		bid = 10505
		,name = ?T("暴伤提升")
		,group = 105
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升20%，持续1回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10506) -> 
	#combat_buff_data{
		bid = 10506
		,name = ?T("暴伤提升")
		,group = 105
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升20%，持续2回合")
		,is_show = true
		,group_pro = 201
		,dot_type = 0
	};
get_buff(10511) -> 
	#combat_buff_data{
		bid = 10511
		,name = ?T("暴伤提升")
		,group = 1051
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升30%，持续3回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10521) -> 
	#combat_buff_data{
		bid = 10521
		,name = ?T("暴伤提升")
		,group = 1052
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升30%，持续1回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10531) -> 
	#combat_buff_data{
		bid = 10531
		,name = ?T("暴伤提升")
		,group = 1053
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{crit_ratio,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升10%，不会被驱散且复活后不会被清除，复活后不会被清除")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10532) -> 
	#combat_buff_data{
		bid = 10532
		,name = ?T("暴伤提升")
		,group = 1053
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{crit_ratio,150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升15%，不会被驱散且复活后不会被清除，复活后不会被清除")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10533) -> 
	#combat_buff_data{
		bid = 10533
		,name = ?T("暴伤提升")
		,group = 1053
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{crit_ratio,200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升20%，不会被驱散且复活后不会被清除，复活后不会被清除")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10601) -> 
	#combat_buff_data{
		bid = 10601
		,name = ?T("防御提升")
		,group = 106
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升10%，该效果持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10602) -> 
	#combat_buff_data{
		bid = 10602
		,name = ?T("防御提升")
		,group = 106
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升15%，该效果持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10603) -> 
	#combat_buff_data{
		bid = 10603
		,name = ?T("防御提升")
		,group = 106
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升20%，该效果持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10701) -> 
	#combat_buff_data{
		bid = 10701
		,name = ?T("速度提升")
		,group = 107
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed, 30}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升30，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10702) -> 
	#combat_buff_data{
		bid = 10702
		,name = ?T("速度提升")
		,group = 107
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed, 70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升70，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10711) -> 
	#combat_buff_data{
		bid = 10711
		,name = ?T("速度提升")
		,group = 1071
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升5%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10712) -> 
	#combat_buff_data{
		bid = 10712
		,name = ?T("速度提升")
		,group = 1071
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10713) -> 
	#combat_buff_data{
		bid = 10713
		,name = ?T("速度提升")
		,group = 1071
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升15%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10721) -> 
	#combat_buff_data{
		bid = 10721
		,name = ?T("速度提升")
		,group = 1072
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 30},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升3%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10722) -> 
	#combat_buff_data{
		bid = 10722
		,name = ?T("速度提升")
		,group = 1072
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 50},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升5%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10723) -> 
	#combat_buff_data{
		bid = 10723
		,name = ?T("速度提升")
		,group = 1072
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 80},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升8%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(10731) -> 
	#combat_buff_data{
		bid = 10731
		,name = ?T("速度提升")
		,group = 1073
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 999
		,probability = 1000
		,buff_result = [{speed_per, 20}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升2%，最多可叠加5层，持续至战斗结束，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(10741) -> 
	#combat_buff_data{
		bid = 10741
		,name = ?T("速度提升")
		,group = 1074
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed  ,{actor_speed, 100}}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升施法者速度的10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10742) -> 
	#combat_buff_data{
		bid = 10742
		,name = ?T("速度提升")
		,group = 1074
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed  ,{actor_speed, 140}}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升施法者速度的14%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10743) -> 
	#combat_buff_data{
		bid = 10743
		,name = ?T("速度提升")
		,group = 1074
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed  ,{actor_speed, 180}}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升施法者速度的18%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10744) -> 
	#combat_buff_data{
		bid = 10744
		,name = ?T("速度提升")
		,group = 1074
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed  ,{actor_speed, 220}}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升施法者速度的22%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(10745) -> 
	#combat_buff_data{
		bid = 10745
		,name = ?T("速度提升")
		,group = 1074
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed  ,{actor_speed, 260}}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升施法者速度的26%，持续2回合")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(10801) -> 
	#combat_buff_data{
		bid = 10801
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10802) -> 
	#combat_buff_data{
		bid = 10802
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10803) -> 
	#combat_buff_data{
		bid = 10803
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10804) -> 
	#combat_buff_data{
		bid = 10804
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10805) -> 
	#combat_buff_data{
		bid = 10805
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,400}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升40%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(10806) -> 
	#combat_buff_data{
		bid = 10806
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(10807) -> 
	#combat_buff_data{
		bid = 10807
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10808) -> 
	#combat_buff_data{
		bid = 10808
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升10%，持续1回合")
		,is_show = true
		,group_pro = 49
		,dot_type = 0
	};
get_buff(10809) -> 
	#combat_buff_data{
		bid = 10809
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续1回合")
		,is_show = true
		,group_pro = 99
		,dot_type = 0
	};
get_buff(10811) -> 
	#combat_buff_data{
		bid = 10811
		,name = ?T("免伤提升")
		,group = 1081
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10812) -> 
	#combat_buff_data{
		bid = 10812
		,name = ?T("免伤提升")
		,group = 1081
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10813) -> 
	#combat_buff_data{
		bid = 10813
		,name = ?T("免伤提升")
		,group = 108
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升25%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10820) -> 
	#combat_buff_data{
		bid = 10820
		,name = ?T("免伤提升")
		,group = 108
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升15%，持续3回合，不可与其他免伤提升效果叠加")
		,is_show = true
		,group_pro = 151
		,dot_type = 0
	};
get_buff(10821) -> 
	#combat_buff_data{
		bid = 10821
		,name = ?T("免伤提升")
		,group = 1082
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10822) -> 
	#combat_buff_data{
		bid = 10822
		,name = ?T("免伤提升")
		,group = 108
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,90}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升9%，持续2回合，可与其他免伤提升效果叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10823) -> 
	#combat_buff_data{
		bid = 10823
		,name = ?T("免伤提升")
		,group = 108
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,120}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升12%，持续2回合，可与其他免伤提升效果叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10831) -> 
	#combat_buff_data{
		bid = 10831
		,name = ?T("免伤提升")
		,group = 1083
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10832) -> 
	#combat_buff_data{
		bid = 10832
		,name = ?T("免伤提升")
		,group = 1083
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升10%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10833) -> 
	#combat_buff_data{
		bid = 10833
		,name = ?T("免伤提升")
		,group = 1083
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10841) -> 
	#combat_buff_data{
		bid = 10841
		,name = ?T("免伤提升")
		,group = 1084
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10843) -> 
	#combat_buff_data{
		bid = 10843
		,name = ?T("免伤提升")
		,group = 1084
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升30%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10851) -> 
	#combat_buff_data{
		bid = 10851
		,name = ?T("免伤提升")
		,group = 1085
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10852) -> 
	#combat_buff_data{
		bid = 10852
		,name = ?T("免伤提升")
		,group = 1085
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10853) -> 
	#combat_buff_data{
		bid = 10853
		,name = ?T("免伤提升")
		,group = 1085
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(10861) -> 
	#combat_buff_data{
		bid = 10861
		,name = ?T("免伤提升")
		,group = 1086
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10862) -> 
	#combat_buff_data{
		bid = 10862
		,name = ?T("免伤提升")
		,group = 1086
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升15%，持续3回合")
		,is_show = true
		,group_pro = 151
		,dot_type = 0
	};
get_buff(10871) -> 
	#combat_buff_data{
		bid = 10871
		,name = ?T("免伤提升")
		,group = 1087
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(10872) -> 
	#combat_buff_data{
		bid = 10872
		,name = ?T("免伤提升")
		,group = 1087
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10873) -> 
	#combat_buff_data{
		bid = 10873
		,name = ?T("免伤提升")
		,group = 1087
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10881) -> 
	#combat_buff_data{
		bid = 10881
		,name = ?T("免伤提升")
		,group = 1088
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升15%，持续3回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10882) -> 
	#combat_buff_data{
		bid = 10882
		,name = ?T("免伤提升")
		,group = 1088
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续3回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10883) -> 
	#combat_buff_data{
		bid = 10883
		,name = ?T("免伤提升")
		,group = 1088
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升25%，持续3回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10891) -> 
	#combat_buff_data{
		bid = 10891
		,name = ?T("免伤提升")
		,group = 1089
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升7%，持续2回合")
		,is_show = true
		,group_pro = 70
		,dot_type = 0
	};
get_buff(10892) -> 
	#combat_buff_data{
		bid = 10892
		,name = ?T("免伤提升")
		,group = 1089
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,90}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升9%，持续2回合")
		,is_show = true
		,group_pro = 90
		,dot_type = 0
	};
get_buff(10893) -> 
	#combat_buff_data{
		bid = 10893
		,name = ?T("免伤提升")
		,group = 1089
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,120}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升12%，持续2回合")
		,is_show = true
		,group_pro = 120
		,dot_type = 0
	};
get_buff(10901) -> 
	#combat_buff_data{
		bid = 10901
		,name = ?T("抵抗提升")
		,group = 109
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10902) -> 
	#combat_buff_data{
		bid = 10902
		,name = ?T("抵抗提升")
		,group = 109
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10903) -> 
	#combat_buff_data{
		bid = 10903
		,name = ?T("抵抗提升")
		,group = 109
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(10904) -> 
	#combat_buff_data{
		bid = 10904
		,name = ?T("抵抗提升")
		,group = 109
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(10905) -> 
	#combat_buff_data{
		bid = 10905
		,name = ?T("抵抗提升")
		,group = 109
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(10906) -> 
	#combat_buff_data{
		bid = 10906
		,name = ?T("抵抗提升")
		,group = 109
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10911) -> 
	#combat_buff_data{
		bid = 10911
		,name = ?T("抵抗提升")
		,group = 1091
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升15%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10912) -> 
	#combat_buff_data{
		bid = 10912
		,name = ?T("抵抗提升")
		,group = 1091
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升20%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10921) -> 
	#combat_buff_data{
		bid = 10921
		,name = ?T("抵抗提升")
		,group = 1092
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升10%，持续3回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10922) -> 
	#combat_buff_data{
		bid = 10922
		,name = ?T("抵抗提升")
		,group = 1092
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升15%，持续3回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10923) -> 
	#combat_buff_data{
		bid = 10923
		,name = ?T("抵抗提升")
		,group = 109
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抵抗提升15%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(10931) -> 
	#combat_buff_data{
		bid = 10931
		,name = ?T("抵抗提升")
		,group = 1093
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(10932) -> 
	#combat_buff_data{
		bid = 10932
		,name = ?T("抵抗提升")
		,group = 1093
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(10933) -> 
	#combat_buff_data{
		bid = 10933
		,name = ?T("抵抗提升")
		,group = 1093
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(10991) -> 
	#combat_buff_data{
		bid = 10991
		,name = ?T("免伤提升")
		,group = 1099
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(10992) -> 
	#combat_buff_data{
		bid = 10992
		,name = ?T("免伤提升")
		,group = 1099
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升7%，持续2回合")
		,is_show = true
		,group_pro = 70
		,dot_type = 0
	};
get_buff(10993) -> 
	#combat_buff_data{
		bid = 10993
		,name = ?T("免伤提升")
		,group = 1099
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,90}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升9%，持续2回合")
		,is_show = true
		,group_pro = 90
		,dot_type = 0
	};
get_buff(10994) -> 
	#combat_buff_data{
		bid = 10994
		,name = ?T("免伤提升")
		,group = 1099
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,110}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升11%，持续2回合")
		,is_show = true
		,group_pro = 110
		,dot_type = 0
	};
get_buff(10995) -> 
	#combat_buff_data{
		bid = 10995
		,name = ?T("免伤提升")
		,group = 1099
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,130}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升13%，持续2回合")
		,is_show = true
		,group_pro = 130
		,dot_type = 0
	};
get_buff(11001) -> 
	#combat_buff_data{
		bid = 11001
		,name = ?T("魔法免伤提升")
		,group = 110
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位魔法免伤提升10%，持续2回合，该效果不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(11002) -> 
	#combat_buff_data{
		bid = 11002
		,name = ?T("魔法免伤提升")
		,group = 110
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位魔法免伤提升15%，持续2回合，该效果不可被驱散")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(11005) -> 
	#combat_buff_data{
		bid = 11005
		,name = ?T("魔法免伤提升")
		,group = 110
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位魔法免伤提升15%，持续4回合，该效果不可被驱散")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(11201) -> 
	#combat_buff_data{
		bid = 11201
		,name = ?T("治疗提升")
		,group = 112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("治疗效果提高10%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11202) -> 
	#combat_buff_data{
		bid = 11202
		,name = ?T("治疗提升")
		,group = 112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("治疗效果提高20%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11203) -> 
	#combat_buff_data{
		bid = 11203
		,name = ?T("治疗提升")
		,group = 112
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("治疗效果提高30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(11204) -> 
	#combat_buff_data{
		bid = 11204
		,name = ?T("治疗提升")
		,group = 112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 400}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("治疗效果提高40%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11205) -> 
	#combat_buff_data{
		bid = 11205
		,name = ?T("治疗提升")
		,group = 112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 500}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("治疗效果提高50%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11210) -> 
	#combat_buff_data{
		bid = 11210
		,name = ?T("治疗提升")
		,group = 112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("治疗效果提高15%，持续至战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(11301) -> 
	#combat_buff_data{
		bid = 11301
		,name = ?T("暴击率提升")
		,group = 113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击率提升10%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11302) -> 
	#combat_buff_data{
		bid = 11302
		,name = ?T("暴击率提升")
		,group = 113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击率提升15%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11303) -> 
	#combat_buff_data{
		bid = 11303
		,name = ?T("暴击率提升")
		,group = 113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击率提升20%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11401) -> 
	#combat_buff_data{
		bid = 11401
		,name = ?T("闪避提升")
		,group = 114
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,50},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位闪避提升5%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11402) -> 
	#combat_buff_data{
		bid = 11402
		,name = ?T("闪避提升")
		,group = 114
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,100},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位闪避提升10%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11403) -> 
	#combat_buff_data{
		bid = 11403
		,name = ?T("闪避提升")
		,group = 114
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位闪避提升15%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11501) -> 
	#combat_buff_data{
		bid = 11501
		,name = ?T("持续回复")
		,group = 115
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 150}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合回复【施法者攻击力*15%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11502) -> 
	#combat_buff_data{
		bid = 11502
		,name = ?T("持续回复")
		,group = 115
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 250}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合回复【施法者攻击力*25%】的生命值，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11503) -> 
	#combat_buff_data{
		bid = 11503
		,name = ?T("持续回复")
		,group = 115
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 200}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合回复【施法者攻击力*20%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11511) -> 
	#combat_buff_data{
		bid = 11511
		,name = ?T("持续回复")
		,group = 1151
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, 100}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合回复【施法者生命值上限*10%】的生命值，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(11512) -> 
	#combat_buff_data{
		bid = 11512
		,name = ?T("持续回复")
		,group = 1151
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, 120}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合回复【施法者生命值上限*12%】的生命值，持续2回合")
		,is_show = true
		,group_pro = 120
		,dot_type = 0
	};
get_buff(11513) -> 
	#combat_buff_data{
		bid = 11513
		,name = ?T("持续回复")
		,group = 1151
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, 150}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合回复【施法者生命值上限*15%】的生命值，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(11550) -> 
	#combat_buff_data{
		bid = 11550
		,name = ?T("自然愈合")
		,group = 115
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 50}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合回复【携带者生命值上限*5%】的生命值，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(11601) -> 
	#combat_buff_data{
		bid = 11601
		,name = ?T("持续回复")
		,group = 116
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, 50}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("持续回血，每回合回复施法者5%生命值上限的生命值，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11701) -> 
	#combat_buff_data{
		bid = 11701
		,name = ?T("抗暴提升")
		,group = 117
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗暴提升5%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11702) -> 
	#combat_buff_data{
		bid = 11702
		,name = ?T("抗暴提升")
		,group = 117
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗暴提升7%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11703) -> 
	#combat_buff_data{
		bid = 11703
		,name = ?T("抗暴提升")
		,group = 117
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 90}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗暴提升9%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11704) -> 
	#combat_buff_data{
		bid = 11704
		,name = ?T("抗暴提升")
		,group = 117
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 110}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗暴提升11%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11705) -> 
	#combat_buff_data{
		bid = 11705
		,name = ?T("抗暴提升")
		,group = 117
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 130}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗暴提升13%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11711) -> 
	#combat_buff_data{
		bid = 11711
		,name = ?T("抗暴提升")
		,group = 1171
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 80}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗暴提升8%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11801) -> 
	#combat_buff_data{
		bid = 11801
		,name = ?T("伤害提升")
		,group = 118
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,150},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("伤害提升15%（不可叠加，斯芬克斯用）")
		,is_show = false
		,dot_type = 0
	};
get_buff(11802) -> 
	#combat_buff_data{
		bid = 11802
		,name = ?T("伤害提升")
		,group = 118
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,200},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("伤害提升20%（不可叠加，斯芬克斯用）")
		,is_show = false
		,dot_type = 0
	};
get_buff(11803) -> 
	#combat_buff_data{
		bid = 11803
		,name = ?T("伤害提升")
		,group = 118
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,250},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("伤害提升25%（不可叠加，斯芬克斯用）")
		,is_show = false
		,dot_type = 0
	};
get_buff(11811) -> 
	#combat_buff_data{
		bid = 11811
		,name = ?T("伤害提升")
		,group = 1181
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升5%，持续4回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11812) -> 
	#combat_buff_data{
		bid = 11812
		,name = ?T("伤害提升")
		,group = 1181
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升10%，持续4回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11813) -> 
	#combat_buff_data{
		bid = 11813
		,name = ?T("伤害提升")
		,group = 1181
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升15%，持续4回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11821) -> 
	#combat_buff_data{
		bid = 11821
		,name = ?T("伤害提升")
		,group = 1182
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,50},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升5%，持续2回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(11822) -> 
	#combat_buff_data{
		bid = 11822
		,name = ?T("伤害提升")
		,group = 1182
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,100},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升10%，持续2回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(11823) -> 
	#combat_buff_data{
		bid = 11823
		,name = ?T("伤害提升")
		,group = 1182
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升15%，持续2回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118301) -> 
	#combat_buff_data{
		bid = 118301
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,100},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升10%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118302) -> 
	#combat_buff_data{
		bid = 118302
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,120},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升12%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118303) -> 
	#combat_buff_data{
		bid = 118303
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,140},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升14%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118304) -> 
	#combat_buff_data{
		bid = 118304
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,160},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升16%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118305) -> 
	#combat_buff_data{
		bid = 118305
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,180},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升18%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118306) -> 
	#combat_buff_data{
		bid = 118306
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升20%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118307) -> 
	#combat_buff_data{
		bid = 118307
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,220},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升22%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(118308) -> 
	#combat_buff_data{
		bid = 118308
		,name = ?T("伤害提升")
		,group = 1183
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,240},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升24%，持续1回合，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(11901) -> 
	#combat_buff_data{
		bid = 11901
		,name = ?T("魔法伤害提升")
		,group = 119
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升5%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11902) -> 
	#combat_buff_data{
		bid = 11902
		,name = ?T("魔法伤害提升")
		,group = 119
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,60}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升6%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11903) -> 
	#combat_buff_data{
		bid = 11903
		,name = ?T("魔法伤害提升")
		,group = 119
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升7%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11904) -> 
	#combat_buff_data{
		bid = 11904
		,name = ?T("魔法伤害提升")
		,group = 119
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,80}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升8%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(11905) -> 
	#combat_buff_data{
		bid = 11905
		,name = ?T("魔法伤害提升")
		,group = 119
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(12001) -> 
	#combat_buff_data{
		bid = 12001
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{atk,1500}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者攻击力的150%伤害，持续2回合")
		,is_show = true
		,group_pro = 1500
		,dot_type = 0
	};
get_buff(12002) -> 
	#combat_buff_data{
		bid = 12002
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{atk,1700}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者攻击力的170%伤害，持续2回合")
		,is_show = true
		,group_pro = 1700
		,dot_type = 0
	};
get_buff(12003) -> 
	#combat_buff_data{
		bid = 12003
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{atk,1700}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者攻击力的170%伤害，持续2回合")
		,is_show = true
		,group_pro = 1700
		,dot_type = 0
	};
get_buff(12101) -> 
	#combat_buff_data{
		bid = 12101
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_hurt, 1000}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者本次技能100%伤害数字的伤害，持续2回合")
		,is_show = true
		,group_pro = 2000
		,dot_type = 0
	};
get_buff(12011) -> 
	#combat_buff_data{
		bid = 12011
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 80}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的8%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2001
		,dot_type = 0
	};
get_buff(12012) -> 
	#combat_buff_data{
		bid = 12012
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 90}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的9%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2002
		,dot_type = 0
	};
get_buff(12013) -> 
	#combat_buff_data{
		bid = 12013
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 100}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的10%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2003
		,dot_type = 0
	};
get_buff(12014) -> 
	#combat_buff_data{
		bid = 12014
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 110}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的11%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2004
		,dot_type = 0
	};
get_buff(12015) -> 
	#combat_buff_data{
		bid = 12015
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 120}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的12%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2005
		,dot_type = 0
	};
get_buff(12016) -> 
	#combat_buff_data{
		bid = 12016
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 130}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的13%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2006
		,dot_type = 0
	};
get_buff(12017) -> 
	#combat_buff_data{
		bid = 12017
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 140}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的14%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2007
		,dot_type = 0
	};
get_buff(12018) -> 
	#combat_buff_data{
		bid = 12018
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 150}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的15%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2008
		,dot_type = 0
	};
get_buff(12051) -> 
	#combat_buff_data{
		bid = 12051
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 110}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的11%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2001
		,dot_type = 0
	};
get_buff(12052) -> 
	#combat_buff_data{
		bid = 12052
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 120}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的12%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2002
		,dot_type = 0
	};
get_buff(12053) -> 
	#combat_buff_data{
		bid = 12053
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 130}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的13%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2003
		,dot_type = 0
	};
get_buff(12054) -> 
	#combat_buff_data{
		bid = 12054
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 150}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的15%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2004
		,dot_type = 0
	};
get_buff(12055) -> 
	#combat_buff_data{
		bid = 12055
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 160}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的16%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2005
		,dot_type = 0
	};
get_buff(12056) -> 
	#combat_buff_data{
		bid = 12056
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 170}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的17%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2006
		,dot_type = 0
	};
get_buff(12057) -> 
	#combat_buff_data{
		bid = 12057
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 190}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的19%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2007
		,dot_type = 0
	};
get_buff(12058) -> 
	#combat_buff_data{
		bid = 12058
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{actor_max_hp_per, 200}]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者生命值上限的20%伤害，持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 2008
		,dot_type = 0
	};
get_buff(12102) -> 
	#combat_buff_data{
		bid = 12102
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_hurt, 100}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者本次技能10%伤害数字的伤害，持续2回合")
		,is_show = true
		,group_pro = 2000
		,dot_type = 0
	};
get_buff(12103) -> 
	#combat_buff_data{
		bid = 12103
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_hurt, 200}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者本次技能20%伤害数字的伤害，持续2回合")
		,is_show = true
		,group_pro = 2000
		,dot_type = 0
	};
get_buff(12104) -> 
	#combat_buff_data{
		bid = 12104
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_hurt, 300}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者本次技能30%伤害数字的伤害，持续2回合")
		,is_show = true
		,group_pro = 2000
		,dot_type = 0
	};
get_buff(12201) -> 
	#combat_buff_data{
		bid = 12201
		,name = ?T("海蛇庇护")
		,group = 122
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = passive_skill
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [513501]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位在受到物理攻击时，有40%概率对攻击者附加持续2回合的【冰冻】效果，庇护效果持续1回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(12202) -> 
	#combat_buff_data{
		bid = 12202
		,name = ?T("海蛇庇护")
		,group = 122
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = passive_skill
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [513502]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位在受到物理攻击时，有50%概率对攻击者附加持续2回合的【冰冻】效果，庇护效果持续1回合")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(12203) -> 
	#combat_buff_data{
		bid = 12203
		,name = ?T("海蛇庇护")
		,group = 122
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = passive_skill
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [513503]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位在受到物理攻击时，有60%概率对攻击者附加持续2回合的【冰冻】效果，庇护效果持续1回合")
		,is_show = true
		,group_pro = 600
		,dot_type = 0
	};
get_buff(12301) -> 
	#combat_buff_data{
		bid = 12301
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_hurt, 500}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者本次技能50%伤害数字的伤害，持续2回合")
		,is_show = true
		,group_pro = 5000
		,dot_type = 0
	};
get_buff(12302) -> 
	#combat_buff_data{
		bid = 12302
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_hurt, 1000}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者本次技能100%伤害数字的伤害，持续2回合")
		,is_show = true
		,group_pro = 6000
		,dot_type = 0
	};
get_buff(12303) -> 
	#combat_buff_data{
		bid = 12303
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_hurt, 1500}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者本次技能150%伤害数字的伤害，持续2回合")
		,is_show = true
		,group_pro = 7000
		,dot_type = 0
	};
get_buff(12501) -> 
	#combat_buff_data{
		bid = 12501
		,name = ?T("格挡盾")
		,group = 125
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,1}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫1次伤害，对Buff类持续伤害、灵魂结界效果、精灵和神器伤害不生效，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(12502) -> 
	#combat_buff_data{
		bid = 12502
		,name = ?T("格挡盾")
		,group = 125
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,1}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫1次伤害，对Buff类持续伤害、灵魂结界效果、精灵和神器伤害不生效，持续2回合，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(12510) -> 
	#combat_buff_data{
		bid = 12510
		,name = ?T("格挡盾")
		,group = 125
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,3}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫3次攻击伤害，对Buff类持续伤害、灵魂结界效果、精灵和神器伤害不生效，持续2回合，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(12401) -> 
	#combat_buff_data{
		bid = 12401
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者者生命上限15%伤害，持续2回合")
		,is_show = true
		,group_pro = 1501
		,dot_type = 0
	};
get_buff(12402) -> 
	#combat_buff_data{
		bid = 12402
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 100}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者者生命上限10%伤害，持续1回合")
		,is_show = true
		,group_pro = 1501
		,dot_type = 0
	};
get_buff(12403) -> 
	#combat_buff_data{
		bid = 12403
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者者生命上限15%伤害，持续1回合")
		,is_show = true
		,group_pro = 1501
		,dot_type = 0
	};
get_buff(12404) -> 
	#combat_buff_data{
		bid = 12404
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 200}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者者生命上限20%伤害，持续1回合")
		,is_show = true
		,group_pro = 1501
		,dot_type = 0
	};
get_buff(12601) -> 
	#combat_buff_data{
		bid = 12601
		,name = ?T("初级护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 40}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者生命上限4%伤害，持续2回合")
		,is_show = true
		,group_pro = 7000
		,dot_type = 0
	};
get_buff(12602) -> 
	#combat_buff_data{
		bid = 12602
		,name = ?T("中级护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 80}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者生命上限8%伤害，持续2回合")
		,is_show = true
		,group_pro = 8000
		,dot_type = 0
	};
get_buff(12603) -> 
	#combat_buff_data{
		bid = 12603
		,name = ?T("高级护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 120}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("该护盾能吸收施法者生命上限12%伤害，持续2回合")
		,is_show = true
		,group_pro = 9000
		,dot_type = 0
	};
get_buff(12750) -> 
	#combat_buff_data{
		bid = 12750
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 200}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量20%的伤害，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(12751) -> 
	#combat_buff_data{
		bid = 12751
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 210}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量21%的伤害，持续2回合")
		,is_show = true
		,group_pro = 210
		,dot_type = 0
	};
get_buff(12752) -> 
	#combat_buff_data{
		bid = 12752
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 220}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量22%的伤害，持续2回合")
		,is_show = true
		,group_pro = 220
		,dot_type = 0
	};
get_buff(12753) -> 
	#combat_buff_data{
		bid = 12753
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 230}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量23%的伤害，持续2回合")
		,is_show = true
		,group_pro = 230
		,dot_type = 0
	};
get_buff(12754) -> 
	#combat_buff_data{
		bid = 12754
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 240}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量24%的伤害，持续2回合")
		,is_show = true
		,group_pro = 240
		,dot_type = 0
	};
get_buff(12755) -> 
	#combat_buff_data{
		bid = 12755
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 250}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量25%的伤害，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(12756) -> 
	#combat_buff_data{
		bid = 12756
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 260}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量26%的伤害，持续2回合")
		,is_show = true
		,group_pro = 260
		,dot_type = 0
	};
get_buff(12757) -> 
	#combat_buff_data{
		bid = 12757
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 270}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量27%的伤害，持续2回合")
		,is_show = true
		,group_pro = 270
		,dot_type = 0
	};
get_buff(12758) -> 
	#combat_buff_data{
		bid = 12758
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 280}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量28%的伤害，持续2回合")
		,is_show = true
		,group_pro = 280
		,dot_type = 0
	};
get_buff(12759) -> 
	#combat_buff_data{
		bid = 12759
		,name = ?T("护盾")
		,group = 120
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{last_cure, 300}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该护盾能吸收施法者上次治疗量30%的伤害，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(12701) -> 
	#combat_buff_data{
		bid = 12701
		,name = ?T("初级反伤")
		,group = 127
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 250
		,buff_result = [{per, 300},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("25%概率反弹30%伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(12702) -> 
	#combat_buff_data{
		bid = 12702
		,name = ?T("中级反伤")
		,group = 127
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 350
		,buff_result = [{per, 350},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("35%概率反弹35%伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(12703) -> 
	#combat_buff_data{
		bid = 12703
		,name = ?T("高级反伤")
		,group = 127
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 450
		,buff_result = [{per, 400},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("45%概率反弹40%伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(12801) -> 
	#combat_buff_data{
		bid = 12801
		,name = ?T("援护")
		,group = 128
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 500},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位受到援护，自身受到伤害的50%将由援护施放者承担")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(12802) -> 
	#combat_buff_data{
		bid = 12802
		,name = ?T("援护")
		,group = 128
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 400},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位受到援护，自身受到伤害的40%将由援护施放者承担")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(12803) -> 
	#combat_buff_data{
		bid = 12803
		,name = ?T("援护")
		,group = 128
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 500},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位受到援护，自身受到伤害的50%将由援护施放者承担")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(12851) -> 
	#combat_buff_data{
		bid = 12851
		,name = ?T("绝对援护")
		,group = 1285
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 1000},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位受到援护，自身受到的伤害将全部由援护施放者承担（部分特殊类型伤害不能被承担，如斩杀伤害）")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(12852) -> 
	#combat_buff_data{
		bid = 12852
		,name = ?T("绝对援护")
		,group = 1285
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 1000},{self_hurt, 750},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位受到援护，自身受到的伤害将全部由援护施放者承担，且施放者只需承受其75%伤害（部分特殊类型伤害不能被承担，如斩杀伤害）")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(12901) -> 
	#combat_buff_data{
		bid = 12901
		,name = ?T("初级英勇")
		,group = 129
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,100},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位物理伤害提高10%，该效果持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(12902) -> 
	#combat_buff_data{
		bid = 12902
		,name = ?T("中级英勇")
		,group = 129
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,150},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位物理伤害提高15%，该效果持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(12903) -> 
	#combat_buff_data{
		bid = 12903
		,name = ?T("高级英勇")
		,group = 129
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,200},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位物理伤害提高20%，该效果持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(13001) -> 
	#combat_buff_data{
		bid = 13001
		,name = ?T("初级专注")
		,group = 130
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,100},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位魔法伤害提高10%，该效果持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(13002) -> 
	#combat_buff_data{
		bid = 13002
		,name = ?T("中级专注")
		,group = 130
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,150},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位魔法伤害提高15%，该效果持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(13003) -> 
	#combat_buff_data{
		bid = 13003
		,name = ?T("高级专注")
		,group = 130
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,200},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位魔法伤害提高20%，该效果持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(13101) -> 
	#combat_buff_data{
		bid = 13101
		,name = ?T("均衡音符")
		,group = 131
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_and_reduction
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{reduction_per, 700}, {anti_per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受击时将减免并反弹30%攻击伤害（该技能只可减免来自英雄攻击的伤害，且无法减免斩杀伤害）")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(13201) -> 
	#combat_buff_data{
		bid = 13201
		,name = ?T("抗控提升")
		,group = 132
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗控提高5%，该效果持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(13202) -> 
	#combat_buff_data{
		bid = 13202
		,name = ?T("抗控提升")
		,group = 132
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,80}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗控提高8%，该效果持续2回合")
		,is_show = true
		,group_pro = 80
		,dot_type = 0
	};
get_buff(13203) -> 
	#combat_buff_data{
		bid = 13203
		,name = ?T("抗控提升")
		,group = 132
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抗控提高10%，该效果持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(15001) -> 
	#combat_buff_data{
		bid = 15001
		,name = ?T("灵魂印记")
		,group = 150
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 100},{be_cure, 200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("带有灵魂印记的单位免伤增加10%、受疗效果增加20%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(15002) -> 
	#combat_buff_data{
		bid = 15002
		,name = ?T("灵魂印记")
		,group = 150
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 150},{be_cure, 250},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("带有灵魂印记的单位免伤增加15%、受疗效果增加25%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(15012) -> 
	#combat_buff_data{
		bid = 15012
		,name = ?T("灵魂印记")
		,group = 150
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 150},{be_cure, 250},{add_buff_when_dead, 11210},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("带有灵魂印记的单位免伤增加15%、受疗效果增加25%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(15201) -> 
	#combat_buff_data{
		bid = 15201
		,name = ?T("怒气")
		,group = 152
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,10},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身1%攻击力，最多可叠加10层，该效果不可被驱散，使用【风暴剑舞】会释放怒气提升技能效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(15202) -> 
	#combat_buff_data{
		bid = 15202
		,name = ?T("怒气")
		,group = 152
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,20},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身2%攻击力，最多可叠加10层，该效果不可被驱散，使用【风暴剑舞】会释放怒气提升技能效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(15203) -> 
	#combat_buff_data{
		bid = 15203
		,name = ?T("怒气")
		,group = 152
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,30},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身3%攻击力，最多可叠加10层，该效果不可被驱散，使用【风暴剑舞】会释放怒气提升技能效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(15501) -> 
	#combat_buff_data{
		bid = 15501
		,name = ?T("烈焰护盾")
		,group = 155
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位在受到攻击时，攻击者将会承受本次攻击10%伤害，护盾持续2回合，不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(15502) -> 
	#combat_buff_data{
		bid = 15502
		,name = ?T("烈焰护盾")
		,group = 155
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位在受到攻击时，攻击者将会承受本次攻击15%伤害，护盾持续2回合，不可被驱散")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(15503) -> 
	#combat_buff_data{
		bid = 15503
		,name = ?T("烈焰护盾")
		,group = 155
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位在受到攻击时，攻击者将会承受本次攻击20%伤害，护盾持续3回合，不可被驱散")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(16001) -> 
	#combat_buff_data{
		bid = 16001
		,name = ?T("幽冥之力")
		,group = 160
		,join_type = to_join
		,lev = 1
		,join_num = 20
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,100},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("来自冥府的强大力量，每层使哈迪斯伤害提升10%，该效果可叠加，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(16002) -> 
	#combat_buff_data{
		bid = 16002
		,name = ?T("幽冥之力")
		,group = 160
		,join_type = to_join
		,lev = 1
		,join_num = 20
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,120},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("来自冥府的强大力量，每层使哈迪斯伤害提升12%，该效果可叠加，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(16003) -> 
	#combat_buff_data{
		bid = 16003
		,name = ?T("幽冥之力")
		,group = 160
		,join_type = to_join
		,lev = 1
		,join_num = 20
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("来自冥府的强大力量，每层使哈迪斯伤害提升15%，该效果可叠加，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(16101) -> 
	#combat_buff_data{
		bid = 16101
		,name = ?T("风灵之能")
		,group = 161
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 10},{atk_per, 20},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升1%，攻击提升2%，最多可叠加5层，持续至战斗结束且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16102) -> 
	#combat_buff_data{
		bid = 16102
		,name = ?T("风灵之能")
		,group = 161
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 10},{atk_per, 30},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升1%，攻击提升3%，最多可叠加5层，持续至战斗结束且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16103) -> 
	#combat_buff_data{
		bid = 16103
		,name = ?T("风灵之能")
		,group = 161
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 20},{atk_per, 40},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度提升2%，攻击提升4%，最多可叠加5层，持续至战斗结束且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16201) -> 
	#combat_buff_data{
		bid = 16201
		,name = ?T("狼魂")
		,group = 162
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200},{res, 150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("觉醒蕴含强大野性力量的狼魂，增加暴击率20%和免伤15%，持续2回合，该效果不可被驱散")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(16202) -> 
	#combat_buff_data{
		bid = 16202
		,name = ?T("狼魂")
		,group = 162
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 250},{res, 200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("觉醒蕴含强大野性力量的狼魂，增加暴击率25%和免伤20%，持续2回合，该效果不可被驱散")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(16203) -> 
	#combat_buff_data{
		bid = 16203
		,name = ?T("狼魂")
		,group = 162
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 300},{res, 250},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("觉醒蕴含强大野性力量的狼魂，增加暴击率30%和免伤25%，持续2回合，该效果不可被驱散")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(16204) -> 
	#combat_buff_data{
		bid = 16204
		,name = ?T("狼魂")
		,group = 162
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 300},{res, 250},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("觉醒蕴含强大野性力量的狼魂，增加暴击率30%和免伤25%，持续2回合，该效果不可被驱散")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(16301) -> 
	#combat_buff_data{
		bid = 16301
		,name = ?T("治疗盾")
		,group = 163
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{over_hp_to_shield,1000}]},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("治疗盾，吸收量等于施法者本次治疗技能溢出的治疗量，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16401) -> 
	#combat_buff_data{
		bid = 16401
		,name = ?T("魔化")
		,group = 164
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[52010,52010], [{520101,520501},{520102,520502},{520103,520503}]}},{atk_per, 150},{crit_rate, 50},{remove_play_eff, {520399,5203099}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身15%攻击力、5%暴击率，免疫所有控制技能，【神枪连击】技能伤害提升且无冷却时间，魔化状态持续4回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16402) -> 
	#combat_buff_data{
		bid = 16402
		,name = ?T("魔化")
		,group = 164
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[52010,52010], [{520101,520501},{520102,520502},{520103,520503}]}},{atk_per, 300},{crit_rate, 100},{remove_play_eff, {520399,5203099}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身30%攻击力、10%暴击率，免疫所有控制技能，【神枪连击】技能伤害提升且无冷却时间，魔化状态持续4回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16403) -> 
	#combat_buff_data{
		bid = 16403
		,name = ?T("魔化")
		,group = 164
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[52010,52010], [{520101,520501},{520102,520502},{520103,520503}]}},{atk_per, 300},{crit_rate, 100},{crit_ratio, 200},{remove_play_eff, {520399,5203099}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身30%攻击力、10%暴击率、20%暴击伤害，免疫所有控制技能，【神枪连击】技能伤害提升且无冷却时间，魔化状态持续4回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16501) -> 
	#combat_buff_data{
		bid = 16501
		,name = ?T("黯龙形态")
		,group = 165
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[52110,52110], [{521101,521501},{521102,521502},{521103,521503}]}},{atk_per, 150},{res_s, 100},{remove_play_eff, {521399,5213099}},{fetch_buff, false},{normal_skill, 521801}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身15%攻击力、10%魔法免伤，免疫所有控制技能，所有攻击变为【湮灭冲击】，该状态持续4回合，且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16502) -> 
	#combat_buff_data{
		bid = 16502
		,name = ?T("黯龙形态")
		,group = 165
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[52110,52110], [{521101,521501},{521102,521502},{521103,521503}]}},{atk_per, 200},{res_s, 150},{remove_play_eff, {521399,5213099}},{fetch_buff, false},{normal_skill, 521801}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身20%攻击力、15%魔法免伤，免疫所有控制技能，所有攻击变为【湮灭冲击】，该状态持续4回合，且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16503) -> 
	#combat_buff_data{
		bid = 16503
		,name = ?T("黯龙形态")
		,group = 165
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[52110,52110], [{521101,521501},{521102,521502},{521103,521503}]}},{atk_per, 300},{res_s, 200},{remove_play_eff, {521399,5213099}},{fetch_buff, false},{normal_skill, 521801}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身30%攻击力、20%魔法免伤，免疫所有控制技能，所有攻击变为【湮灭冲击】，该状态持续4回合，且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16511) -> 
	#combat_buff_data{
		bid = 16511
		,name = ?T("黯龙形态")
		,group = 1651
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[950210,950210], [{9502101,9502501},{9502102,9502502},{9502103,9502503}]}},{atk_per, 150},{res_s, 100},{remove_play_eff, {9502399,95023099}},{fetch_buff, false},{normal_skill, 9502801}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身15%攻击力、10%魔法免伤，免疫所有控制技能，所有攻击变为【湮灭冲击】，该状态持续4回合，且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16512) -> 
	#combat_buff_data{
		bid = 16512
		,name = ?T("黯龙形态")
		,group = 1651
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[950210,950210], [{9502101,9502501},{9502102,9502502},{9502103,9502503}]}},{atk_per, 200},{res_s, 150},{remove_play_eff, {9502399,95023099}},{fetch_buff, false},{normal_skill, 9502801}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身20%攻击力、15%魔法免伤，免疫所有控制技能，所有攻击变为【湮灭冲击】，该状态持续4回合，且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16513) -> 
	#combat_buff_data{
		bid = 16513
		,name = ?T("黯龙形态")
		,group = 1651
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[950210,950210], [{9502101,9502501},{9502102,9502502},{9502103,9502503}]}},{atk_per, 300},{res_s, 200},{remove_play_eff, {9502399,95023099}},{fetch_buff, false},{normal_skill, 9502801}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("提升自身30%攻击力、20%魔法免伤，免疫所有控制技能，所有攻击变为【湮灭冲击】，该状态持续4回合，且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16599) -> 
	#combat_buff_data{
		bid = 16599
		,name = ?T("湮灭冲击")
		,group = 1659
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 1
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("黑龙施放出能湮灭一切的冲击波，造成的总伤害由受击的单位平摊，伤害系数、伤害规则与当前等级的【暗影利爪】相同，触发【诅咒】的概率较“利爪”提高10%，该技能无冷却时间")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16601) -> 
	#combat_buff_data{
		bid = 16601
		,name = ?T("圣鹿庇护")
		,group = 166
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [522111,522121,{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带庇护的单位在生命值低于40%时，回复单位自身40%的生命值；若单位死亡则以25%生命值复活，两种效果之一触发后庇护失效；该效果持续2回合，不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16701) -> 
	#combat_buff_data{
		bid = 16701
		,name = ?T("霜寒护盾")
		,group = 167
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [23001,{def_per, 150},{tenacity, 70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升15%，抗暴提升7%，且受到物理攻击时15%概率对攻击者附加持续2回合的【冰冻】效果，护盾效果持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16702) -> 
	#combat_buff_data{
		bid = 16702
		,name = ?T("霜寒护盾")
		,group = 167
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [23002,{def_per, 180},{tenacity, 90}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升17%，抗暴提升9%，且受到物理攻击时18%概率对攻击者附加持续2回合的【冰冻】效果，护盾效果持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16703) -> 
	#combat_buff_data{
		bid = 16703
		,name = ?T("霜寒护盾")
		,group = 167
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [23003,{def_per, 210},{tenacity, 110}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升19%，抗暴提升11%，且受到物理攻击时21%概率对攻击者附加持续2回合的【冰冻】效果，护盾效果持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16704) -> 
	#combat_buff_data{
		bid = 16704
		,name = ?T("霜寒护盾")
		,group = 167
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [23004,{def_per, 240},{tenacity, 130}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升21%，抗暴提升13%，且受到物理攻击时24%概率对攻击者附加持续2回合的【冰冻】效果，护盾效果持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16705) -> 
	#combat_buff_data{
		bid = 16705
		,name = ?T("霜寒护盾")
		,group = 167
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [23005,{def_per, 270},{tenacity, 150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御提升25%，抗暴提升15%，且受到物理攻击时27%概率对攻击者附加持续2回合的【冰冻】效果，护盾效果持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16801) -> 
	#combat_buff_data{
		bid = 16801
		,name = ?T("控制格挡")
		,group = 168
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = count_def_control
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,1}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位能抵消1次控制效果，抵消后状态消失，持续1回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16901) -> 
	#combat_buff_data{
		bid = 16901
		,name = ?T("火灵加护")
		,group = 169
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = passive_skill
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [528501,{def_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位防御提升10%，受到攻击时50%对攻击者附加持续1回合的【烈焰灼烧】，加护效果持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16902) -> 
	#combat_buff_data{
		bid = 16902
		,name = ?T("火灵加护")
		,group = 169
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = passive_skill
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [528502,{def_per, 100},{tenacity, 50}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位防御提升10%，抗暴提升5%，受到攻击时65%对攻击者附加持续1回合的【烈焰灼烧】，加护效果持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(16903) -> 
	#combat_buff_data{
		bid = 16903
		,name = ?T("火灵加护")
		,group = 169
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = passive_skill
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [528503,{def_per, 150},{tenacity, 80}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位防御提升15%，抗暴提升8%，受到攻击时80%对攻击者附加持续1回合的【烈焰灼烧】，加护效果持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(19501) -> 
	#combat_buff_data{
		bid = 19501
		,name = ?T("灵魂状态")
		,group = 195
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = ghost
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{base_ratio, 50},{add_ratio_list, [{1,50},{2,100},{3,150},{4,1000}]},{per, 150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位会以灵魂的形式在战场上出现，下回合有5%概率复活，每过1回合复活概率增加5%，死亡后第5回合必定复活，复活后恢复15%生命值")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(19502) -> 
	#combat_buff_data{
		bid = 19502
		,name = ?T("灵魂状态")
		,group = 195
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = ghost
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{base_ratio, 100},{add_ratio_list, [{1,50},{2,100},{3,150},{4,1000}]},{per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位会以灵魂的形式在战场上出现，下回合有10%概率复活，每过1回合复活概率增加5%，死亡后第5回合必定复活，复活后恢复20%生命值")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(19503) -> 
	#combat_buff_data{
		bid = 19503
		,name = ?T("灵魂状态")
		,group = 195
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = ghost
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{base_ratio, 150},{add_ratio_list, [{1,50},{2,100},{3,150},{4,1000}]},{per, 250}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位会以灵魂的形式在战场上出现，下回合有15%概率复活，每过1回合复活概率增加5%，死亡后第5回合必定复活，复活后恢复25%生命值")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(19001) -> 
	#combat_buff_data{
		bid = 19001
		,name = ?T("吸血")
		,group = 190
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [252302,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位增加50%吸血效果，该效果持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(19801) -> 
	#combat_buff_data{
		bid = 19801
		,name = ?T("免疫控制")
		,group = 198
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = immune
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(19851) -> 
	#combat_buff_data{
		bid = 19851
		,name = ?T("免疫负面状态")
		,group = 1985
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = immune
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [2,3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有负面效果，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(19802) -> 
	#combat_buff_data{
		bid = 19802
		,name = ?T("免疫控制")
		,group = 198
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(19901) -> 
	#combat_buff_data{
		bid = 19901
		,name = ?T("免疫禁疗降疗")
		,group = 199
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{buff, [207, 208, 218, 3210]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫【受疗降低】、【治疗降低】和【禁疗】，效果持续到战斗结束，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(19803) -> 
	#combat_buff_data{
		bid = 19803
		,name = ?T("免疫控制")
		,group = 198
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(19902) -> 
	#combat_buff_data{
		bid = 19902
		,name = ?T("免疫禁疗降疗")
		,group = 199
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{buff, [207, 208, 218, 3210]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫【受疗降低】、【治疗降低】和【禁疗】，效果持续到战斗结束，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(19101) -> 
	#combat_buff_data{
		bid = 19101
		,name = ?T("灵魂结界")
		,group = 191
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = enchantment
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位将承受队友的受击伤害（只分摊敌人攻击造成的伤害，负面Buff（如灼烧）和反伤带来的伤害不会被分摊），持续2回合，该效果不可被驱散，分摊后的伤害无视护盾、格挡盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(19102) -> 
	#combat_buff_data{
		bid = 19102
		,name = ?T("灵魂结界")
		,group = 191
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = enchantment
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 820},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位将承受队友的受击伤害（只分摊敌人攻击造成的伤害，负面Buff（如灼烧）和反伤带来的伤害不会被分摊），持续2回合，该效果不可被驱散，分摊后的伤害无视护盾、格挡盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(19103) -> 
	#combat_buff_data{
		bid = 19103
		,name = ?T("灵魂结界")
		,group = 191
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = enchantment
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 980},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位将承受队友的受击伤害（只分摊敌人攻击造成的伤害，负面Buff（如灼烧）和反伤带来的伤害不会被分摊），持续2回合，该效果不可被驱散，分摊后的伤害无视护盾、格挡盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(19105) -> 
	#combat_buff_data{
		bid = 19105
		,name = ?T("灵魂结界")
		,group = 191
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = enchantment
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 980},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位将承受队友的受击伤害（只分摊敌人攻击造成的伤害，负面Buff（如灼烧）和反伤带来的伤害不会被分摊），持续4回合，该效果不可被驱散，分摊后的伤害无视护盾、格挡盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(19106) -> 
	#combat_buff_data{
		bid = 19106
		,name = ?T("灵魂结界")
		,group = 191
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = enchantment
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 980},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位将承受队友的受击伤害（只分摊敌人攻击造成的伤害，负面Buff（如灼烧）和反伤带来的伤害不会被分摊），持续2回合，该效果不可被驱散，分摊后的伤害无视护盾、格挡盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(19201) -> 
	#combat_buff_data{
		bid = 19201
		,name = ?T("不屈意志")
		,group = 192
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [23029,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位在死亡时100%复活，复活后保留1点生命值；该效果持续1回合，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(19301) -> 
	#combat_buff_data{
		bid = 19301
		,name = ?T("蓄力")
		,group = 193
		,join_type = to_join
		,lev = 1
		,join_num = 20
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{skill_dam,150},{fetch_buff, false},{remove_by_use_skill,1}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("下次释放技能攻击时，额外提高15%伤害，该效果可叠加，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(19302) -> 
	#combat_buff_data{
		bid = 19302
		,name = ?T("蓄力")
		,group = 193
		,join_type = to_join
		,lev = 1
		,join_num = 20
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{skill_dam,200},{fetch_buff, false},{remove_by_use_skill,1}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("下次释放技能攻击时，额外提高20%伤害，该效果可叠加，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(19303) -> 
	#combat_buff_data{
		bid = 19303
		,name = ?T("蓄力")
		,group = 193
		,join_type = to_join
		,lev = 1
		,join_num = 20
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{skill_dam,250},{fetch_buff, false},{remove_by_use_skill,1}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("下次释放技能攻击时，额外提高25%伤害，该效果可叠加，且不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(70902) -> 
	#combat_buff_data{
		bid = 70902
		,name = ?T("攻击提升")
		,group = 709
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升5%，该效果可叠加")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(70903) -> 
	#combat_buff_data{
		bid = 70903
		,name = ?T("攻击提升")
		,group = 709
		,join_type = use_by_pro
		,lev = 1
		,join_num = 2
		,duration = 5
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,1000}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升8%，该效果可叠加")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(70904) -> 
	#combat_buff_data{
		bid = 70904
		,name = ?T("攻击提升")
		,group = 709
		,join_type = use_by_pro
		,lev = 1
		,join_num = 3
		,duration = 10
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,1500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升12%，该效果可叠加")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(81011) -> 
	#combat_buff_data{
		bid = 81011
		,name = ?T("灼烧")
		,group = 810
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 10
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -200}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*20%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 3
	};
get_buff(20101) -> 
	#combat_buff_data{
		bid = 20101
		,name = ?T("狩猎印记")
		,group = 201
		,join_type = to_join
		,lev = 1
		,join_num = 3
		,duration = 2
		,buff_result_type = damage_mark
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{damage_mark_hurt, [{atk, 70}]}, {res, -60}, {dodge_magic, -40},{remove_buff, false}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带印记的单位免伤降低6%，抗控降低4%，且在受到攻击时额外承受施法者攻击力7%的伤害，印记持续2回合，最多可叠加3层")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(20201) -> 
	#combat_buff_data{
		bid = 20201
		,name = ?T("神灵暴印")
		,group = 202
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 99
		,buff_result_type = crit_stamp
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, -40}},{remove_buff, false}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("特殊伤害印记，受到英雄暴击伤害时引爆，引爆后每层印记造成施法者生命值4%的伤害，最多叠加10层且不可驱散，持续到战斗结束")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(20301) -> 
	#combat_buff_data{
		bid = 20301
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -200}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*20%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 201
		,dot_type = 0
	};
get_buff(20302) -> 
	#combat_buff_data{
		bid = 20302
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -220}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*22%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 202
		,dot_type = 0
	};
get_buff(20303) -> 
	#combat_buff_data{
		bid = 20303
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -240}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*24%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 203
		,dot_type = 0
	};
get_buff(20304) -> 
	#combat_buff_data{
		bid = 20304
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -260}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*26%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 204
		,dot_type = 0
	};
get_buff(20305) -> 
	#combat_buff_data{
		bid = 20305
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -280}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*28%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 205
		,dot_type = 0
	};
get_buff(20306) -> 
	#combat_buff_data{
		bid = 20306
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -300}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*30%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 206
		,dot_type = 0
	};
get_buff(20307) -> 
	#combat_buff_data{
		bid = 20307
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -320}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*32%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 207
		,dot_type = 0
	};
get_buff(20308) -> 
	#combat_buff_data{
		bid = 20308
		,name = ?T("伤害反噬")
		,group = 203
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_all
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -350}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出攻击时，会受到【施法者攻击力*35%】的伤害，效果持续2回合")
		,is_show = true
		,group_pro = 208
		,dot_type = 0
	};
get_buff(20401) -> 
	#combat_buff_data{
		bid = 20401
		,name = ?T("法术反噬")
		,group = 204
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_spells
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -200}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出魔法攻击时，会遭受【施法者攻击力*20%】的伤害")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(20402) -> 
	#combat_buff_data{
		bid = 20402
		,name = ?T("法术反噬")
		,group = 204
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_spells
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -250}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出魔法攻击时，会遭受【施法者攻击力*25%】的伤害")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(20403) -> 
	#combat_buff_data{
		bid = 20403
		,name = ?T("法术反噬")
		,group = 204
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_spells
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -330}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出魔法攻击时，会遭受【施法者攻击力*33%】的伤害")
		,is_show = true
		,group_pro = 330
		,dot_type = 0
	};
get_buff(20404) -> 
	#combat_buff_data{
		bid = 20404
		,name = ?T("法术反噬")
		,group = 204
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = iron_maiden_spells
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -400}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每次发出魔法攻击时，会遭受【施法者攻击力*40%】的伤害")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(20501) -> 
	#combat_buff_data{
		bid = 20501
		,name = ?T("抗控下降")
		,group = 205
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位抵抗下降10%")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(20502) -> 
	#combat_buff_data{
		bid = 20502
		,name = ?T("抗控下降")
		,group = 205
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("抵抗下降15%，该效果不可叠加")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(20503) -> 
	#combat_buff_data{
		bid = 20503
		,name = ?T("抗控下降")
		,group = 205
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("抵抗下降20%，该效果不可叠加")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(20504) -> 
	#combat_buff_data{
		bid = 20504
		,name = ?T("抗控下降")
		,group = 205
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-250}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("抵抗下降25%，该效果不可叠加")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(20601) -> 
	#combat_buff_data{
		bid = 20601
		,name = ?T("禁止复活")
		,group = 206
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = forbidden_revive
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法复活，持续1回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(20602) -> 
	#combat_buff_data{
		bid = 20602
		,name = ?T("禁止复活")
		,group = 206
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = forbidden_revive
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法复活，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(20603) -> 
	#combat_buff_data{
		bid = 20603
		,name = ?T("禁止复活")
		,group = 206
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = forbidden_revive
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法复活，持续3回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(20699) -> 
	#combat_buff_data{
		bid = 20699
		,name = ?T("禁止复活")
		,group = 206
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = forbidden_revive
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法复活，持续至战斗结束")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(20701) -> 
	#combat_buff_data{
		bid = 20701
		,name = ?T("治疗下降")
		,group = 207
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -400}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗能力下降40%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(20702) -> 
	#combat_buff_data{
		bid = 20702
		,name = ?T("治疗下降")
		,group = 207
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗能力下降10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(20703) -> 
	#combat_buff_data{
		bid = 20703
		,name = ?T("治疗下降")
		,group = 207
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗能力下降20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(20704) -> 
	#combat_buff_data{
		bid = 20704
		,name = ?T("治疗下降")
		,group = 207
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗能力下降30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(20801) -> 
	#combat_buff_data{
		bid = 20801
		,name = ?T("受疗下降")
		,group = 208
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到的治疗效果下降25%，持续3回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(20802) -> 
	#combat_buff_data{
		bid = 20802
		,name = ?T("受疗下降")
		,group = 208
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到的治疗效果下降30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(20803) -> 
	#combat_buff_data{
		bid = 20803
		,name = ?T("受疗下降")
		,group = 208
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-400}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到的治疗效果下降40%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(20804) -> 
	#combat_buff_data{
		bid = 20804
		,name = ?T("受疗下降")
		,group = 208
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-500}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到的治疗效果下降50%，持续2回合")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(20805) -> 
	#combat_buff_data{
		bid = 20805
		,name = ?T("受疗下降")
		,group = 208
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到的治疗效果下降30%，持续3回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(20806) -> 
	#combat_buff_data{
		bid = 20806
		,name = ?T("受疗下降")
		,group = 208
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-400}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到的治疗效果下降40%，持续3回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(20807) -> 
	#combat_buff_data{
		bid = 20807
		,name = ?T("受疗下降")
		,group = 208
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-500}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到的治疗效果下降50%，持续4回合")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(20901) -> 
	#combat_buff_data{
		bid = 20901
		,name = ?T("感电")
		,group = 209
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = other_atk
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -150}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到1次攻击时额外损失【施法者攻击力*15%】的生命值，持续3回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(21001) -> 
	#combat_buff_data{
		bid = 21001
		,name = ?T("灼烧")
		,group = 210
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -150}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*15%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 3
	};
get_buff(21008) -> 
	#combat_buff_data{
		bid = 21008
		,name = ?T("烈焰灼烧")
		,group = 210
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, -150}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者生命值上限*15%】的生命值，持续2回合")
		,is_show = true
		,dot_type = 3
	};
get_buff(21009) -> 
	#combat_buff_data{
		bid = 21009
		,name = ?T("烈焰灼烧")
		,group = 210
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, -70}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者生命值上限*7%】的生命值，持续1回合")
		,is_show = true
		,dot_type = 3
	};
get_buff(21010) -> 
	#combat_buff_data{
		bid = 21010
		,name = ?T("灼烧")
		,group = 210
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 3
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -200}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*20%】的生命值，持续3回合，该效果可叠加")
		,is_show = true
		,dot_type = 3
	};
get_buff(21011) -> 
	#combat_buff_data{
		bid = 21011
		,name = ?T("灼烧")
		,group = 210
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -200}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*20%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 3
	};
get_buff(21101) -> 
	#combat_buff_data{
		bid = 21101
		,name = ?T("烈焰灼烧")
		,group = 211
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, -70}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者生命值上限*7%】的生命值，持续1回合")
		,is_show = true
		,dot_type = 3
	};
get_buff(21301) -> 
	#combat_buff_data{
		bid = 21301
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -150}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*15%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21302) -> 
	#combat_buff_data{
		bid = 21302
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -200}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*20%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21303) -> 
	#combat_buff_data{
		bid = 21303
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -250}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*25%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21304) -> 
	#combat_buff_data{
		bid = 21304
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -100}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*10%】的生命值，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21310) -> 
	#combat_buff_data{
		bid = 21310
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 3
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -150}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*15%】的生命值，持续3回合，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21313) -> 
	#combat_buff_data{
		bid = 21313
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 3
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -80}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【施法者攻击力*8%】的生命值，持续3回合，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21320) -> 
	#combat_buff_data{
		bid = 21320
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-58}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失58点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21321) -> 
	#combat_buff_data{
		bid = 21321
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-153}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失153点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21322) -> 
	#combat_buff_data{
		bid = 21322
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-353}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失353点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21323) -> 
	#combat_buff_data{
		bid = 21323
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-608}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失608点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21324) -> 
	#combat_buff_data{
		bid = 21324
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-950}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失950点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21325) -> 
	#combat_buff_data{
		bid = 21325
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-1581}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失1581点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21326) -> 
	#combat_buff_data{
		bid = 21326
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-2537}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失2537点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21327) -> 
	#combat_buff_data{
		bid = 21327
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-3802}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失3802点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21328) -> 
	#combat_buff_data{
		bid = 21328
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-5530}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失5530点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21329) -> 
	#combat_buff_data{
		bid = 21329
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-7574}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失7574点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21330) -> 
	#combat_buff_data{
		bid = 21330
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-10146}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失10146点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21331) -> 
	#combat_buff_data{
		bid = 21331
		,name = ?T("流血")
		,group = 213
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp,-13427}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("[流血]每回合损失13427点生命，该效果可叠加")
		,is_show = true
		,dot_type = 2
	};
get_buff(21201) -> 
	#combat_buff_data{
		bid = 21201
		,name = ?T("伤害加深")
		,group = 212
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位所受伤害提升15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(21202) -> 
	#combat_buff_data{
		bid = 21202
		,name = ?T("伤害加深")
		,group = 212
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位所受伤害提升20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(21203) -> 
	#combat_buff_data{
		bid = 21203
		,name = ?T("伤害加深")
		,group = 212
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,-250}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位所受伤害提升25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(21204) -> 
	#combat_buff_data{
		bid = 21204
		,name = ?T("伤害加深")
		,group = 212
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位所受伤害提升30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(21601) -> 
	#combat_buff_data{
		bid = 21601
		,name = ?T("魔法伤害加深")
		,group = 216
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,-50}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位所受魔法伤害提升5%")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(21602) -> 
	#combat_buff_data{
		bid = 21602
		,name = ?T("魔法伤害加深")
		,group = 216
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位所受魔法伤害提升10%")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(21401) -> 
	#combat_buff_data{
		bid = 21401
		,name = ?T("诅咒")
		,group = 214
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = curse
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hurt, [{atk,300}]}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位2回合后受到【施法者30%攻击力】的伤害，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(21402) -> 
	#combat_buff_data{
		bid = 21402
		,name = ?T("诅咒")
		,group = 214
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = curse
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hurt, [{atk,400}]}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位2回合后受到【施法者40%攻击力】的伤害，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(21403) -> 
	#combat_buff_data{
		bid = 21403
		,name = ?T("诅咒")
		,group = 214
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 2
		,buff_result_type = curse
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hurt, [{atk,600}]}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位2回合后受到【施法者60%攻击力】的伤害，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(21501) -> 
	#combat_buff_data{
		bid = 21501
		,name = ?T("中毒")
		,group = 215
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, -40}},{max_hp,{atk, 10}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("每回合损失【生命值上限*5%】的生命值，最大不超过攻击力10倍，持续1回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 1
	};
get_buff(21502) -> 
	#combat_buff_data{
		bid = 21502
		,name = ?T("中毒")
		,group = 215
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, -40}},{max_hp,{atk, 10}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("每回合损失【生命值上限*5%】的生命值，最大不超过攻击力10倍，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 1
	};
get_buff(21503) -> 
	#combat_buff_data{
		bid = 21503
		,name = ?T("中毒")
		,group = 215
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, -40}},{max_hp,{atk, 10}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("每回合损失【生命值上限*5%】的生命值，最大不超过攻击力10倍，持续1回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 1
	};
get_buff(21801) -> 
	#combat_buff_data{
		bid = 21801
		,name = ?T("降疗")
		,group = 218
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -100},{be_cure,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(21802) -> 
	#combat_buff_data{
		bid = 21802
		,name = ?T("降疗")
		,group = 218
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -200},{be_cure,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(21803) -> 
	#combat_buff_data{
		bid = 21803
		,name = ?T("降疗")
		,group = 218
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -300},{be_cure,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(21804) -> 
	#combat_buff_data{
		bid = 21804
		,name = ?T("降疗")
		,group = 218
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -400},{be_cure,-400}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降40%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(21890) -> 
	#combat_buff_data{
		bid = 21890
		,name = ?T("禁疗")
		,group = 218
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = forbidden_add_hp
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法被治疗，持续2回合")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(21891) -> 
	#combat_buff_data{
		bid = 21891
		,name = ?T("禁疗")
		,group = 218
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = forbidden_add_hp
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法被治疗，持续1回合")
		,is_show = true
		,group_pro = 999
		,dot_type = 0
	};
get_buff(21895) -> 
	#combat_buff_data{
		bid = 21895
		,name = ?T("禁疗")
		,group = 218
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = forbidden_add_hp
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法被治疗，持续至战斗结束")
		,is_show = true
		,group_pro = 10001
		,dot_type = 0
	};
get_buff(22001) -> 
	#combat_buff_data{
		bid = 22001
		,name = ?T("封印")
		,group = 220
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = forgotten1
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法产生暴击，且被动技能无法触发，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(22002) -> 
	#combat_buff_data{
		bid = 22002
		,name = ?T("封印")
		,group = 220
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = forgotten2
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的被动技能无法触发，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(22003) -> 
	#combat_buff_data{
		bid = 22003
		,name = ?T("封印")
		,group = 220
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = forgotten3
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法产生暴击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(22101) -> 
	#combat_buff_data{
		bid = 22101
		,name = ?T("破甲")
		,group = 221
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(22102) -> 
	#combat_buff_data{
		bid = 22102
		,name = ?T("破甲")
		,group = 221
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(22103) -> 
	#combat_buff_data{
		bid = 22103
		,name = ?T("破甲")
		,group = 221
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(22104) -> 
	#combat_buff_data{
		bid = 22104
		,name = ?T("破甲")
		,group = 221
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -400}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少40%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(22106) -> 
	#combat_buff_data{
		bid = 22106
		,name = ?T("破甲")
		,group = 221
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少30%，持续3回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(22111) -> 
	#combat_buff_data{
		bid = 22111
		,name = ?T("破甲")
		,group = 2211
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(22201) -> 
	#combat_buff_data{
		bid = 22201
		,name = ?T("抵抗削弱")
		,group = 222
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低20%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(22301) -> 
	#combat_buff_data{
		bid = 22301
		,name = ?T("咒印")
		,group = 223
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位魔法免伤降低10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(22501) -> 
	#combat_buff_data{
		bid = 22501
		,name = ?T("魔法破甲（用不上）")
		,group = 225
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("魔法防御减少20%，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(22601) -> 
	#combat_buff_data{
		bid = 22601
		,name = ?T("物理破甲（用不上）")
		,group = 226
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("物理防御减少20%，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(22602) -> 
	#combat_buff_data{
		bid = 22602
		,name = ?T("破甲")
		,group = 226
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -400}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少40%，持续2回合")
		,is_show = true
		,group_pro = 400
		,dot_type = 0
	};
get_buff(23001) -> 
	#combat_buff_data{
		bid = 23001
		,name = ?T("减速")
		,group = 230
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23002) -> 
	#combat_buff_data{
		bid = 23002
		,name = ?T("减速")
		,group = 230
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度减少15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23003) -> 
	#combat_buff_data{
		bid = 23003
		,name = ?T("减速")
		,group = 230
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -80}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度减少8%，持续2回合，该效果无法被驱散")
		,is_show = true
		,group_pro = 80
		,dot_type = 0
	};
get_buff(23004) -> 
	#combat_buff_data{
		bid = 23004
		,name = ?T("减速")
		,group = 230
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -50}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度减少5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(23011) -> 
	#combat_buff_data{
		bid = 23011
		,name = ?T("减速")
		,group = 230
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度减少10%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(23101) -> 
	#combat_buff_data{
		bid = 23101
		,name = ?T("攻击下降")
		,group = 231
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-100}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击力减少10%，持续2回合，该效果无法被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23102) -> 
	#combat_buff_data{
		bid = 23102
		,name = ?T("攻击下降")
		,group = 231
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-150}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击力减少15%，持续2回合，该效果无法被驱散")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23103) -> 
	#combat_buff_data{
		bid = 23103
		,name = ?T("攻击下降")
		,group = 231
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-200}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击力减少20%，持续2回合，该效果无法被驱散")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(23201) -> 
	#combat_buff_data{
		bid = 23201
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23202) -> 
	#combat_buff_data{
		bid = 23202
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23203) -> 
	#combat_buff_data{
		bid = 23203
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(23204) -> 
	#combat_buff_data{
		bid = 23204
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-250}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(23205) -> 
	#combat_buff_data{
		bid = 23205
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(23206) -> 
	#combat_buff_data{
		bid = 23206
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(23207) -> 
	#combat_buff_data{
		bid = 23207
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(23211) -> 
	#combat_buff_data{
		bid = 23211
		,name = ?T("攻击下降")
		,group = 2321
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-70}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少7%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23212) -> 
	#combat_buff_data{
		bid = 23212
		,name = ?T("攻击下降")
		,group = 2321
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-90}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少9%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23213) -> 
	#combat_buff_data{
		bid = 23213
		,name = ?T("攻击下降")
		,group = 2321
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-110}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少11%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23214) -> 
	#combat_buff_data{
		bid = 23214
		,name = ?T("攻击下降")
		,group = 2321
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-130}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少13%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23215) -> 
	#combat_buff_data{
		bid = 23215
		,name = ?T("攻击下降")
		,group = 2321
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23220) -> 
	#combat_buff_data{
		bid = 23220
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23221) -> 
	#combat_buff_data{
		bid = 23221
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-120}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少12%，持续2回合")
		,is_show = true
		,group_pro = 120
		,dot_type = 0
	};
get_buff(23222) -> 
	#combat_buff_data{
		bid = 23222
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-140}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少14%，持续2回合")
		,is_show = true
		,group_pro = 140
		,dot_type = 0
	};
get_buff(23223) -> 
	#combat_buff_data{
		bid = 23223
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-160}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少16%，持续2回合")
		,is_show = true
		,group_pro = 160
		,dot_type = 0
	};
get_buff(23224) -> 
	#combat_buff_data{
		bid = 23224
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-180}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少18%，持续2回合")
		,is_show = true
		,group_pro = 180
		,dot_type = 0
	};
get_buff(23225) -> 
	#combat_buff_data{
		bid = 23225
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(23226) -> 
	#combat_buff_data{
		bid = 23226
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-220}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少22%，持续2回合")
		,is_show = true
		,group_pro = 220
		,dot_type = 0
	};
get_buff(23227) -> 
	#combat_buff_data{
		bid = 23227
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-240}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少24%，持续2回合")
		,is_show = true
		,group_pro = 240
		,dot_type = 0
	};
get_buff(23228) -> 
	#combat_buff_data{
		bid = 23228
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-260}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少26%，持续2回合")
		,is_show = true
		,group_pro = 260
		,dot_type = 0
	};
get_buff(23229) -> 
	#combat_buff_data{
		bid = 23229
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-280}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少28%，持续2回合")
		,is_show = true
		,group_pro = 280
		,dot_type = 0
	};
get_buff(23230) -> 
	#combat_buff_data{
		bid = 23230
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(23231) -> 
	#combat_buff_data{
		bid = 23231
		,name = ?T("攻击下降")
		,group = 232
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-320}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击力减少32%，持续2回合")
		,is_show = true
		,group_pro = 320
		,dot_type = 0
	};
get_buff(23301) -> 
	#combat_buff_data{
		bid = 23301
		,name = ?T("暴击率下降")
		,group = 233
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23302) -> 
	#combat_buff_data{
		bid = 23302
		,name = ?T("暴击率下降")
		,group = 233
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23303) -> 
	#combat_buff_data{
		bid = 23303
		,name = ?T("暴击率下降")
		,group = 233
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(23304) -> 
	#combat_buff_data{
		bid = 23304
		,name = ?T("暴击率下降")
		,group = 233
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,-250}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(23305) -> 
	#combat_buff_data{
		bid = 23305
		,name = ?T("暴击率下降")
		,group = 233
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(23311) -> 
	#combat_buff_data{
		bid = 23311
		,name = ?T("暴击率下降")
		,group = 2331
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23321) -> 
	#combat_buff_data{
		bid = 23321
		,name = ?T("暴击率下降")
		,group = 2332
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, -50}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少5%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23322) -> 
	#combat_buff_data{
		bid = 23322
		,name = ?T("暴击率下降")
		,group = 2332
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, -70}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少7%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23323) -> 
	#combat_buff_data{
		bid = 23323
		,name = ?T("暴击率下降")
		,group = 2332
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, -90}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少9%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23324) -> 
	#combat_buff_data{
		bid = 23324
		,name = ?T("暴击率下降")
		,group = 2332
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, -110}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少11%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23325) -> 
	#combat_buff_data{
		bid = 23325
		,name = ?T("暴击率下降")
		,group = 2332
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, -130}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率减少13%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23401) -> 
	#combat_buff_data{
		bid = 23401
		,name = ?T("控制下降")
		,group = 234
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("控制命中降低15%")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23411) -> 
	#combat_buff_data{
		bid = 23411
		,name = ?T("控制下降")
		,group = 234
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic,-80}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位控制命中减少8%，持续2回合")
		,is_show = true
		,group_pro = 80
		,dot_type = 0
	};
get_buff(23412) -> 
	#combat_buff_data{
		bid = 23412
		,name = ?T("控制下降")
		,group = 234
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位控制命中减少10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23413) -> 
	#combat_buff_data{
		bid = 23413
		,name = ?T("控制下降")
		,group = 234
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位控制命中减少15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23501) -> 
	#combat_buff_data{
		bid = 23501
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_rate,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("命中降低20%")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(23502) -> 
	#combat_buff_data{
		bid = 23502
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -50}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(23503) -> 
	#combat_buff_data{
		bid = 23503
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -60}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低6%，持续2回合")
		,is_show = true
		,group_pro = 60
		,dot_type = 0
	};
get_buff(23504) -> 
	#combat_buff_data{
		bid = 23504
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -70}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低7%，持续2回合")
		,is_show = true
		,group_pro = 70
		,dot_type = 0
	};
get_buff(23505) -> 
	#combat_buff_data{
		bid = 23505
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -80}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低8%，持续2回合")
		,is_show = true
		,group_pro = 80
		,dot_type = 0
	};
get_buff(23506) -> 
	#combat_buff_data{
		bid = 23506
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -90}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低9%，持续2回合")
		,is_show = true
		,group_pro = 90
		,dot_type = 0
	};
get_buff(23507) -> 
	#combat_buff_data{
		bid = 23507
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(23508) -> 
	#combat_buff_data{
		bid = 23508
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -110}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低11%，持续2回合")
		,is_show = true
		,group_pro = 110
		,dot_type = 0
	};
get_buff(23509) -> 
	#combat_buff_data{
		bid = 23509
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -120}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低12%，持续2回合")
		,is_show = true
		,group_pro = 120
		,dot_type = 0
	};
get_buff(23510) -> 
	#combat_buff_data{
		bid = 23510
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -130}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低13%，持续2回合")
		,is_show = true
		,group_pro = 130
		,dot_type = 0
	};
get_buff(23511) -> 
	#combat_buff_data{
		bid = 23511
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -140}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低14%，持续2回合")
		,is_show = true
		,group_pro = 140
		,dot_type = 0
	};
get_buff(23512) -> 
	#combat_buff_data{
		bid = 23512
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(23513) -> 
	#combat_buff_data{
		bid = 23513
		,name = ?T("命中下降")
		,group = 235
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -160}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低16%，持续2回合")
		,is_show = true
		,group_pro = 160
		,dot_type = 0
	};
get_buff(24001) -> 
	#combat_buff_data{
		bid = 24001
		,name = ?T("嘲讽")
		,group = 240
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = taunt
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位强制普通攻击嘲讽者，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(24002) -> 
	#combat_buff_data{
		bid = 24002
		,name = ?T("嘲讽")
		,group = 240
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = taunt
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位强制普通攻击嘲讽者，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(24003) -> 
	#combat_buff_data{
		bid = 24003
		,name = ?T("嘲讽")
		,group = 240
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = taunt
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位强制普通攻击嘲讽者，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(24100) -> 
	#combat_buff_data{
		bid = 24100
		,name = ?T("破甲")
		,group = 241
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少30%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(24201) -> 
	#combat_buff_data{
		bid = 24201
		,name = ?T("虚弱")
		,group = 242
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{weak,1}]
		,positive_or_negative = control
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位停止行动1回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(24501) -> 
	#combat_buff_data{
		bid = 24501
		,name = ?T("沉默")
		,group = 245
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = silence
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法使用主动技能，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(24502) -> 
	#combat_buff_data{
		bid = 24502
		,name = ?T("沉默")
		,group = 245
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = silence
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法使用主动技能，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(24801) -> 
	#combat_buff_data{
		bid = 24801
		,name = ?T("沉睡")
		,group = 248
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = sleep
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [500,1000,{only_partner, true}]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，受到1次攻击时有50%概率解除状态，受到2次攻击时必定苏醒（精灵、神器的攻击除外）")
		,is_show = true
		,dot_type = 0
	};
get_buff(24802) -> 
	#combat_buff_data{
		bid = 24802
		,name = ?T("沉睡")
		,group = 248
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = sleep
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [500,1000,{only_partner, true}]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，受到1次攻击时有50%概率解除状态，受到2次攻击时必定苏醒（精灵、神器的攻击除外）")
		,is_show = true
		,dot_type = 0
	};
get_buff(24809) -> 
	#combat_buff_data{
		bid = 24809
		,name = ?T("沉睡")
		,group = 248
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = sleep
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [0,1000]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，受到1次攻击时有50%概率解除状态，受到2次攻击时必定苏醒（精灵、神器的攻击除外）")
		,is_show = true
		,dot_type = 0
	};
get_buff(25001) -> 
	#combat_buff_data{
		bid = 25001
		,name = ?T("致盲")
		,group = 250
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_rate, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的命中降低10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(28001) -> 
	#combat_buff_data{
		bid = 28001
		,name = ?T("冰冻")
		,group = 280
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,1,100,{only_partner, true}]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，被攻击3次后状态解除（精灵、神器的攻击除外）")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(28002) -> 
	#combat_buff_data{
		bid = 28002
		,name = ?T("冰冻")
		,group = 280
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,1,100]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，被攻击3次后状态解除")
		,is_show = true
		,group_pro = 190
		,dot_type = 0
	};
get_buff(28011) -> 
	#combat_buff_data{
		bid = 28011
		,name = ?T("冰冻")
		,group = 280
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,1,100,{only_partner, true}]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续1回合，被攻击3次后状态解除（精灵、神器的攻击除外）")
		,is_show = true
		,group_pro = 190
		,dot_type = 0
	};
get_buff(28101) -> 
	#combat_buff_data{
		bid = 28101
		,name = ?T("麻痹")
		,group = 281
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(28201) -> 
	#combat_buff_data{
		bid = 28201
		,name = ?T("眩晕")
		,group = 282
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(28202) -> 
	#combat_buff_data{
		bid = 28202
		,name = ?T("眩晕")
		,group = 282
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，不受控制命中影响")
		,is_show = true
		,dot_type = 0
	};
get_buff(28210) -> 
	#combat_buff_data{
		bid = 28210
		,name = ?T("眩晕")
		,group = 282
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(28301) -> 
	#combat_buff_data{
		bid = 28301
		,name = ?T("石化")
		,group = 283
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per,100},{def_s_per,-100}]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，物理防御提升10%，魔法防御降低10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(28501) -> 
	#combat_buff_data{
		bid = 28501
		,name = ?T("混乱")
		,group = 285
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = confusion
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法分辨敌友，将使用普通攻击随机攻击全场任意目标，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(28601) -> 
	#combat_buff_data{
		bid = 28601
		,name = ?T("离间")
		,group = 286
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = confusion
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_target, 1}]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位行动时将使用普通攻击攻击友方单位，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29001) -> 
	#combat_buff_data{
		bid = 29001
		,name = ?T("嗜血")
		,group = 290
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_res_with_buff,[213],100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位对[流血]目标的伤害提升10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29002) -> 
	#combat_buff_data{
		bid = 29002
		,name = ?T("嗜血")
		,group = 290
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_res_with_buff,[213],150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位对[流血]目标的伤害提升15%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29003) -> 
	#combat_buff_data{
		bid = 29003
		,name = ?T("嗜血")
		,group = 290
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_res_with_buff,[213],200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位对[流血]目标的伤害提升20%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29100) -> 
	#combat_buff_data{
		bid = 29100
		,name = ?T("冥府主宰")
		,group = 291
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk,1}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("哈迪斯被动标记图标")
		,is_show = true
		,dot_type = 0
	};
get_buff(29201) -> 
	#combat_buff_data{
		bid = 29201
		,name = ?T("死亡印记")
		,group = 292
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_p, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位的物理免伤降低20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(29301) -> 
	#combat_buff_data{
		bid = 29301
		,name = ?T("烈焰审判")
		,group = 293
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = anti_hurt_self
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{anti_per, 350}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位在发出攻击时，将会受到本次攻击带来伤害的35%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29302) -> 
	#combat_buff_data{
		bid = 29302
		,name = ?T("烈焰审判")
		,group = 293
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = anti_hurt_self
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{anti_per, 500}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位在发出攻击时，将会受到本次攻击带来伤害的50%，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29401) -> 
	#combat_buff_data{
		bid = 29401
		,name = ?T("深海复仇")
		,group = 294
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{fetch_buff, false}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位会被利维坦选为优先攻击目标，且利维坦对该单位伤害增加30%，持续4回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(29501) -> 
	#combat_buff_data{
		bid = 29501
		,name = ?T("风刃之绕")
		,group = 295
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = range_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp_speed_per_lev_control, -40}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合对周围的队友造成施法者【自身速度值*自身等级/25】的伤害，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29502) -> 
	#combat_buff_data{
		bid = 29502
		,name = ?T("风刃之绕")
		,group = 295
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = range_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp_speed_per_lev_control, -50}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合对周围的队友造成施法者【自身速度值*自身等级/20】的伤害，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29503) -> 
	#combat_buff_data{
		bid = 29503
		,name = ?T("风刃之绕")
		,group = 295
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = range_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp_speed_per_lev_control, -67}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合对周围的队友造成施法者【自身速度值*自身等级/15】的伤害，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(29601) -> 
	#combat_buff_data{
		bid = 29601
		,name = ?T("风刃法阵")
		,group = 296
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp_speed_per_lev_control, -40}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("处于法阵内的单位每回合受到施法者【自身速度值*自身等级/25】的伤害，法阵持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(29602) -> 
	#combat_buff_data{
		bid = 29602
		,name = ?T("风刃法阵")
		,group = 296
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp_speed_per_lev_control, -50}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("处于法阵内的单位每回合受到施法者【自身速度值*自身等级/20】的伤害，法阵持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(29603) -> 
	#combat_buff_data{
		bid = 29603
		,name = ?T("风刃法阵")
		,group = 296
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp_speed_per_lev_control, -67}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("处于法阵内的单位每回合受到施法者【自身速度值*自身等级/15】的伤害，法阵持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(30101) -> 
	#combat_buff_data{
		bid = 30101
		,name = ?T("偷取攻击")
		,group = 301
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{actor_atk, 100}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("偷取敌方攻击，使敌方单位攻击力下降10%，同时攻击力转移加成到自己身上，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(30102) -> 
	#combat_buff_data{
		bid = 30102
		,name = ?T("攻击下降")
		,group = 302
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{target_atk, -100}}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击力下降10%，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(30111) -> 
	#combat_buff_data{
		bid = 30111
		,name = ?T("偷取攻击")
		,group = 301
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{actor_atk, 150}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("偷取敌方攻击，使敌方单位攻击力下降15%，同时攻击力转移加成到自己身上，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(30112) -> 
	#combat_buff_data{
		bid = 30112
		,name = ?T("攻击下降")
		,group = 302
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{target_atk, -150}}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击力下降15%，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(30121) -> 
	#combat_buff_data{
		bid = 30121
		,name = ?T("偷取攻击")
		,group = 301
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{actor_atk, 250}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("偷取敌方攻击，使敌方单位攻击力下降25%，同时攻击力转移加成到自己身上，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(30122) -> 
	#combat_buff_data{
		bid = 30122
		,name = ?T("攻击下降")
		,group = 302
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{target_atk, -250}}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击力下降25%，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(31000) -> 
	#combat_buff_data{
		bid = 31000
		,name = ?T("加速")
		,group = 3100
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("速度提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31010) -> 
	#combat_buff_data{
		bid = 31010
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 100},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(31011) -> 
	#combat_buff_data{
		bid = 31011
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 150},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(31012) -> 
	#combat_buff_data{
		bid = 31012
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 200},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(31013) -> 
	#combat_buff_data{
		bid = 31013
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 250},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升25%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(31014) -> 
	#combat_buff_data{
		bid = 31014
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 300},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升30%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(70101) -> 
	#combat_buff_data{
		bid = 70101
		,name = ?T("伤害提升")
		,group = 701
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(70201) -> 
	#combat_buff_data{
		bid = 70201
		,name = ?T("伤害提升")
		,group = 702
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(70301) -> 
	#combat_buff_data{
		bid = 70301
		,name = ?T("伤害提升")
		,group = 703
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(70401) -> 
	#combat_buff_data{
		bid = 70401
		,name = ?T("伤害提升")
		,group = 704
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(70501) -> 
	#combat_buff_data{
		bid = 70501
		,name = ?T("伤害提升")
		,group = 705
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(70601) -> 
	#combat_buff_data{
		bid = 70601
		,name = ?T("伤害提升")
		,group = 706
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的物理伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(70701) -> 
	#combat_buff_data{
		bid = 70701
		,name = ?T("伤害提升")
		,group = 707
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(71001) -> 
	#combat_buff_data{
		bid = 71001
		,name = ?T("治疗受疗提升")
		,group = 710
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 1000},{be_cure,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位治疗、受疗均提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(71101) -> 
	#combat_buff_data{
		bid = 71101
		,name = ?T("免伤提升")
		,group = 711
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免伤提升100%")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(71301) -> 
	#combat_buff_data{
		bid = 71301
		,name = ?T("控制免疫")
		,group = 713
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制技能")
		,is_show = true
		,dot_type = 0
	};
get_buff(71401) -> 
	#combat_buff_data{
		bid = 71401
		,name = ?T("魔法免伤提升")
		,group = 714
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位魔法免伤提升100%")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(71501) -> 
	#combat_buff_data{
		bid = 71501
		,name = ?T("物理免伤提升")
		,group = 715
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_p,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位物理免伤提升100%")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(100101) -> 
	#combat_buff_data{
		bid = 100101
		,name = ?T("魔法伤害提升")
		,group = 1001
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(100102) -> 
	#combat_buff_data{
		bid = 100102
		,name = ?T("魔法伤害提升")
		,group = 1001
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_s,2000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的魔法伤害提升200%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(100201) -> 
	#combat_buff_data{
		bid = 100201
		,name = ?T("物理伤害提升")
		,group = 1002
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的物理伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(100202) -> 
	#combat_buff_data{
		bid = 100202
		,name = ?T("物理伤害提升")
		,group = 1002
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam_p,2000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的物理伤害提升200%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(100301) -> 
	#combat_buff_data{
		bid = 100301
		,name = ?T("伤害提升")
		,group = 1003
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(100302) -> 
	#combat_buff_data{
		bid = 100302
		,name = ?T("伤害提升")
		,group = 1003
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,2000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位造成的伤害提升200%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(101101) -> 
	#combat_buff_data{
		bid = 101101
		,name = ?T("受伤加深")
		,group = 1011
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,-2000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位治疗、受疗均提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(102001) -> 
	#combat_buff_data{
		bid = 102001
		,name = ?T("治疗受疗提升")
		,group = 1020
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 1000},{be_cure,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位治疗、受疗均提升100%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(110001) -> 
	#combat_buff_data{
		bid = 110001
		,name = ?T("免疫封印")
		,group = 1100
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{buff, [220]},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫【封印】效果，不可被驱散，持续到战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(110201) -> 
	#combat_buff_data{
		bid = 110201
		,name = ?T("免疫控制")
		,group = 1102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫控制效果，不可被驱散，持续到战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(110101) -> 
	#combat_buff_data{
		bid = 110101
		,name = ?T("攻击提升")
		,group = 1101
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per, 100},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，该效果可叠加，不可被驱散，持续到战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(110111) -> 
	#combat_buff_data{
		bid = 110111
		,name = ?T("攻击提升")
		,group = 1101
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk, 2000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位提升2000攻击，该效果可叠加，不可被驱散，持续到战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(110112) -> 
	#combat_buff_data{
		bid = 110112
		,name = ?T("攻击提升")
		,group = 1101
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk, 3200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位提升3200攻击，该效果可叠加，不可被驱散，持续到战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(110301) -> 
	#combat_buff_data{
		bid = 110301
		,name = ?T("风灵之能")
		,group = 1103
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk, 3500},{speed, 80},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位提升3500攻击和80速度，该效果可叠加，不可被驱散，持续到战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(110401) -> 
	#combat_buff_data{
		bid = 110401
		,name = ?T("暴击率提升")
		,group = 1104
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,500}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击率提升50%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(110501) -> 
	#combat_buff_data{
		bid = 110501
		,name = ?T("暴伤提升")
		,group = 1105
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击伤害提升50%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(120101) -> 
	#combat_buff_data{
		bid = 120101
		,name = ?T("火灵加护")
		,group = 1201
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = passive_skill
		,clean_when_dead = true
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [915901]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位受到攻击时50%对攻击者附加持续2回合的【灼烧】，加护效果持续1回合且不可被驱散")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(111101) -> 
	#combat_buff_data{
		bid = 111101
		,name = ?T("冰霜爆发")
		,group = 1111
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[95120,95120], [{951101,951111},{951201,951211}]}},{remove_play_eff, {951801,9518011}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该状态下【寒霜龙息】的冷却时间变为0回合且每回合施放，额外有对单位200%生命值增伤效果，持续至战斗结束")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(111201) -> 
	#combat_buff_data{
		bid = 111201
		,name = ?T("免疫控制")
		,group = 1112
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(112101) -> 
	#combat_buff_data{
		bid = 112101
		,name = ?T("熔炎爆发")
		,group = 1121
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[95220,95220], [{952101,952111},{952201,952211}]}},{remove_play_eff, {952801,9528011}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该状态下【焚世烈焰】的冷却时间变为0回合且每回合施放，额外有对单位200%生命值增伤效果，持续至战斗结束")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(112201) -> 
	#combat_buff_data{
		bid = 112201
		,name = ?T("免疫控制")
		,group = 1122
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(113101) -> 
	#combat_buff_data{
		bid = 113101
		,name = ?T("蛇妖爆发")
		,group = 1131
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[95320,95320], [{953101,953111},{953201,953211}]}},{remove_play_eff, {953801,9538011}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该状态下【蛇之信】的冷却时间变为0回合且每回合施放，额外有对单位200%生命值增伤效果，持续至战斗结束")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(113201) -> 
	#combat_buff_data{
		bid = 113201
		,name = ?T("免疫控制")
		,group = 1132
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(114101) -> 
	#combat_buff_data{
		bid = 114101
		,name = ?T("神力爆发")
		,group = 1141
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[95420,95420], [{954101,954111},{954201,954211}]}},{remove_play_eff, {954801,9548011}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该状态下【闪电风暴】的冷却时间变为0回合且每回合施放，额外有对单位200%生命值增伤效果，持续至战斗结束")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(114201) -> 
	#combat_buff_data{
		bid = 114201
		,name = ?T("免疫控制")
		,group = 1142
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(115101) -> 
	#combat_buff_data{
		bid = 115101
		,name = ?T("噩魂爆发")
		,group = 1151
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_look
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_order, {[95510,95510], [{955101,955111},{955201,955211}]}},{remove_play_eff, {955801,9558011}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该状态下【噩魂风暴】的冷却时间变为0回合且每回合施放，额外有对单位200%生命值增伤效果，持续至战斗结束")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(115201) -> 
	#combat_buff_data{
		bid = 115201
		,name = ?T("免疫控制")
		,group = 1152
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(80001) -> 
	#combat_buff_data{
		bid = 80001
		,name = ?T("高阶灼烧")
		,group = 800
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, -50}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失【自身最大生命值*5%】的生命值，该效果可叠加")
		,is_show = true
		,dot_type = 3
	};
get_buff(80101) -> 
	#combat_buff_data{
		bid = 80101
		,name = ?T("暴击提升")
		,group = 801
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,500},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击率提升50%，无法被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(80201) -> 
	#combat_buff_data{
		bid = 80201
		,name = ?T("攻击提升")
		,group = 802
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,50},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升5%，该效果可叠加，无法被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(80301) -> 
	#combat_buff_data{
		bid = 80301
		,name = ?T("免伤提升")
		,group = 803
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("免伤提升15%，该效果可叠加，无法被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(80401) -> 
	#combat_buff_data{
		bid = 80401
		,name = ?T("减速")
		,group = 804
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -50}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位速度减少5%，持续2回合，该状态无法被净化")
		,is_show = true
		,dot_type = 0
	};
get_buff(80501) -> 
	#combat_buff_data{
		bid = 80501
		,name = ?T("眩晕")
		,group = 805
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，不受控制命中影响")
		,is_show = true
		,dot_type = 0
	};
get_buff(80601) -> 
	#combat_buff_data{
		bid = 80601
		,name = ?T("神恩")
		,group = 806
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk,1},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升1点，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(80701) -> 
	#combat_buff_data{
		bid = 80701
		,name = ?T("暴击提升")
		,group = 807
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位暴击率提升20%，该状态无法被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(80801) -> 
	#combat_buff_data{
		bid = 80801
		,name = ?T("诅咒")
		,group = 808
		,join_type = to_join
		,lev = 1
		,join_num = 2
		,duration = 2
		,buff_result_type = curse
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hurt, [{atk,300}]}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("诅咒，2回合后使目标受到施术者30%攻击力的无视防御伤害，可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(80901) -> 
	#combat_buff_data{
		bid = 80901
		,name = ?T("伤害提升")
		,group = 809
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,500},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("该英雄伤害提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(81001) -> 
	#combat_buff_data{
		bid = 81001
		,name = ?T("攻击下降")
		,group = 810
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-500}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("该英雄攻击减少50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(81101) -> 
	#combat_buff_data{
		bid = 81101
		,name = ?T("暴伤提升")
		,group = 811
		,join_type = to_replace
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio,150},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("暴击伤害提升15%，该状态无法被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(81201) -> 
	#combat_buff_data{
		bid = 81201
		,name = ?T("免疫")
		,group = 812
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,4]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("免疫所有控制")
		,is_show = false
		,dot_type = 0
	};
get_buff(81301) -> 
	#combat_buff_data{
		bid = 81301
		,name = ?T("控制命中下降")
		,group = 813
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic,-1000}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位控制命中减少15%，持续2回合，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(81401) -> 
	#combat_buff_data{
		bid = 81401
		,name = ?T("海蛇庇护")
		,group = 814
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = passive_skill
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [930503,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位在受到物理攻击时，有60%概率对攻击者附加持续2回合的【冰冻】效果，护盾持续1回合，该效果不可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(81501) -> 
	#combat_buff_data{
		bid = 81501
		,name = ?T("闪避提升")
		,group = 815
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,1500},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位闪避提升15%，持续1回合，可与其他闪避提升效果叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(81601) -> 
	#combat_buff_data{
		bid = 81601
		,name = ?T("免伤降低")
		,group = 816
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤下降30%，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(81701) -> 
	#combat_buff_data{
		bid = 81701
		,name = ?T("暴击提升")
		,group = 817
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,50},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升5%，可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(81801) -> 
	#combat_buff_data{
		bid = 81801
		,name = ?T("暴击提升")
		,group = 818
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate,300},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位暴击率提升30%")
		,is_show = true
		,group_pro = 1000
		,dot_type = 0
	};
get_buff(81901) -> 
	#combat_buff_data{
		bid = 81901
		,name = ?T("偷取攻击")
		,group = 819
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{actor_atk, 300}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("偷取敌方攻击，使敌方单位攻击力下降30%，同时攻击力转移加成到自己身上，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(82001) -> 
	#combat_buff_data{
		bid = 82001
		,name = ?T("攻击下降")
		,group = 820
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk ,{target_atk, -300}}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击力下降30%，持续2回合，不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(83001) -> 
	#combat_buff_data{
		bid = 83001
		,name = ?T("伤害提升")
		,group = 830
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,500},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位伤害提升50%，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(83101) -> 
	#combat_buff_data{
		bid = 83101
		,name = ?T("攻击提升")
		,group = 831
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，该效果可叠加，不可被驱散，持续到战斗结束")
		,is_show = true
		,dot_type = 0
	};
get_buff(83201) -> 
	#combat_buff_data{
		bid = 83201
		,name = ?T("伤害提升")
		,group = 832
		,join_type = to_join
		,lev = 1
		,join_num = 5
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,5000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位伤害提升500%，该效果不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(83401) -> 
	#combat_buff_data{
		bid = 83401
		,name = ?T("免疫控制")
		,group = 834
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [3,4,{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位免疫所有控制效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(91101) -> 
	#combat_buff_data{
		bid = 91101
		,name = ?T("攻击提升")
		,group = 911
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升5%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(91102) -> 
	#combat_buff_data{
		bid = 91102
		,name = ?T("攻击提升")
		,group = 911
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(91103) -> 
	#combat_buff_data{
		bid = 91103
		,name = ?T("攻击提升")
		,group = 911
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, 150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(91104) -> 
	#combat_buff_data{
		bid = 91104
		,name = ?T("攻击提升")
		,group = 911
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(91105) -> 
	#combat_buff_data{
		bid = 91105
		,name = ?T("攻击提升")
		,group = 911
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, 250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升25%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(91106) -> 
	#combat_buff_data{
		bid = 91106
		,name = ?T("攻击提升")
		,group = 911
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升30%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(91111) -> 
	#combat_buff_data{
		bid = 91111
		,name = ?T("攻击提升")
		,group = 9111
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 10
		,probability = 1000
		,buff_result = [{atk_per, 30},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升3%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,dot_type = 0
	};
get_buff(91112) -> 
	#combat_buff_data{
		bid = 91112
		,name = ?T("攻击提升")
		,group = 9111
		,join_type = to_join
		,lev = 1
		,join_num = 10
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 10
		,probability = 1000
		,buff_result = [{atk_per, 50},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击提升5%，持续至战斗结束，不会被驱散且复活后不会被清除")
		,is_show = true
		,dot_type = 0
	};
get_buff(91201) -> 
	#combat_buff_data{
		bid = 91201
		,name = ?T("速度提升")
		,group = 912
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{speed_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升5%，持续4回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(91202) -> 
	#combat_buff_data{
		bid = 91202
		,name = ?T("速度提升")
		,group = 912
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{speed_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升10%，持续4回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(91203) -> 
	#combat_buff_data{
		bid = 91203
		,name = ?T("速度提升")
		,group = 912
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{speed_per, 150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升15%，持续4回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(91204) -> 
	#combat_buff_data{
		bid = 91204
		,name = ?T("速度提升")
		,group = 912
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{speed_per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度提升20%，持续4回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(91301) -> 
	#combat_buff_data{
		bid = 91301
		,name = ?T("免伤提升")
		,group = 913
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 4
		,probability = 1000
		,buff_result = [{res, 100},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升10%，持续4回合，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(91302) -> 
	#combat_buff_data{
		bid = 91302
		,name = ?T("免伤提升")
		,group = 913
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 4
		,probability = 1000
		,buff_result = [{res, 200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升20%，持续4回合，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(91303) -> 
	#combat_buff_data{
		bid = 91303
		,name = ?T("免伤提升")
		,group = 913
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = change_attr
		,clean_next_wave = 4
		,probability = 1000
		,buff_result = [{res, 350},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位免伤提升35%，持续4回合，不会被驱散且复活后不会被清除")
		,is_show = true
		,group_pro = 350
		,dot_type = 0
	};
get_buff(92101) -> 
	#combat_buff_data{
		bid = 92101
		,name = ?T("攻击下降")
		,group = 921
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, -50}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击下降5%，持续2回合")
		,is_show = true
		,group_pro = 50
		,dot_type = 0
	};
get_buff(92102) -> 
	#combat_buff_data{
		bid = 92102
		,name = ?T("攻击下降")
		,group = 921
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击下降10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(92103) -> 
	#combat_buff_data{
		bid = 92103
		,name = ?T("攻击下降")
		,group = 921
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, -150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击下降15%，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(92104) -> 
	#combat_buff_data{
		bid = 92104
		,name = ?T("攻击下降")
		,group = 921
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击下降20%，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(92105) -> 
	#combat_buff_data{
		bid = 92105
		,name = ?T("攻击下降")
		,group = 921
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, -250}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击下降25%，持续2回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(92106) -> 
	#combat_buff_data{
		bid = 92106
		,name = ?T("攻击下降")
		,group = 921
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 2
		,probability = 1000
		,buff_result = [{atk_per, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位攻击下降30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(31015) -> 
	#combat_buff_data{
		bid = 31015
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 20
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 800}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升80%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31016) -> 
	#combat_buff_data{
		bid = 31016
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 5
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 400}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升40%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31017) -> 
	#combat_buff_data{
		bid = 31017
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 150},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升15%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(31018) -> 
	#combat_buff_data{
		bid = 31018
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 200},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升20%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(31019) -> 
	#combat_buff_data{
		bid = 31019
		,name = ?T("攻击提升")
		,group = 3101
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 300},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位攻击提升30%，持续2回合，该效果可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(31020) -> 
	#combat_buff_data{
		bid = 31020
		,name = ?T("防御提升")
		,group = 3102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 500},{def_s_per,500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("双防提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31021) -> 
	#combat_buff_data{
		bid = 31021
		,name = ?T("防御提升")
		,group = 3102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 500},{def_s_per,500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("双防提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31022) -> 
	#combat_buff_data{
		bid = 31022
		,name = ?T("防御提升")
		,group = 3102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 500},{def_s_per,500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("双防提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31023) -> 
	#combat_buff_data{
		bid = 31023
		,name = ?T("防御提升")
		,group = 3102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 20
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 1000},{def_s_per,1000}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("双防提升100%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31024) -> 
	#combat_buff_data{
		bid = 31024
		,name = ?T("防御提升")
		,group = 3102
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 5
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 400},{def_s_per,400}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("双防提升40%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31030) -> 
	#combat_buff_data{
		bid = 31030
		,name = ?T("暴击提升")
		,group = 3103
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击提升15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31031) -> 
	#combat_buff_data{
		bid = 31031
		,name = ?T("暴击提升")
		,group = 3103
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31032) -> 
	#combat_buff_data{
		bid = 31032
		,name = ?T("暴击提升")
		,group = 3103
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 250},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击提升25%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31033) -> 
	#combat_buff_data{
		bid = 31033
		,name = ?T("暴击提升")
		,group = 3103
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 1000}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("暴击提升100%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31040) -> 
	#combat_buff_data{
		bid = 31040
		,name = ?T("抗暴提升")
		,group = 3104
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31050) -> 
	#combat_buff_data{
		bid = 31050
		,name = ?T("治疗提升")
		,group = 3105
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("治疗提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31051) -> 
	#combat_buff_data{
		bid = 31051
		,name = ?T("治疗提升")
		,group = 3105
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 500},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("治疗提升50%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31060) -> 
	#combat_buff_data{
		bid = 31060
		,name = ?T("无敌")
		,group = 3106
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = invincible
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("不受任何伤害")
		,is_show = true
		,dot_type = 0
	};
get_buff(31061) -> 
	#combat_buff_data{
		bid = 31061
		,name = ?T("无敌")
		,group = 3106
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = invincible
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("不受任何伤害")
		,is_show = true
		,dot_type = 0
	};
get_buff(31062) -> 
	#combat_buff_data{
		bid = 31062
		,name = ?T("无敌")
		,group = 3106
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = invincible
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("不受任何伤害")
		,is_show = true
		,dot_type = 0
	};
get_buff(31070) -> 
	#combat_buff_data{
		bid = 31070
		,name = ?T("保命")
		,group = 3107
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = no_dead
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("受到致死攻击时保留1点气血")
		,is_show = true
		,dot_type = 0
	};
get_buff(31080) -> 
	#combat_buff_data{
		bid = 31080
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 400
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31081) -> 
	#combat_buff_data{
		bid = 31081
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 700
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31082) -> 
	#combat_buff_data{
		bid = 31082
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31083) -> 
	#combat_buff_data{
		bid = 31083
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 420
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31084) -> 
	#combat_buff_data{
		bid = 31084
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 460
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31085) -> 
	#combat_buff_data{
		bid = 31085
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 500
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31086) -> 
	#combat_buff_data{
		bid = 31086
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 540
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31087) -> 
	#combat_buff_data{
		bid = 31087
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 580
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31088) -> 
	#combat_buff_data{
		bid = 31088
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 620
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31089) -> 
	#combat_buff_data{
		bid = 31089
		,name = ?T("反击")
		,group = 3108
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 660
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位受到攻击时，将会以普通攻击进行反击，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(31090) -> 
	#combat_buff_data{
		bid = 31090
		,name = ?T("反伤")
		,group = 3109
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("反弹30%伤害")
		,is_show = true
		,dot_type = 0
	};
get_buff(31091) -> 
	#combat_buff_data{
		bid = 31091
		,name = ?T("反伤")
		,group = 3109
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 250
		,buff_result = [{per, 500},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("25%概率反弹50%伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(31092) -> 
	#combat_buff_data{
		bid = 31092
		,name = ?T("反伤")
		,group = 3109
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 300
		,buff_result = [{per, 500},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("30%概率反弹50%伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(31093) -> 
	#combat_buff_data{
		bid = 31093
		,name = ?T("反伤")
		,group = 3109
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 350
		,buff_result = [{per, 500},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("35%概率反弹50%伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(31094) -> 
	#combat_buff_data{
		bid = 31094
		,name = ?T("反伤")
		,group = 3109
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [{per, 600}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("反弹60%伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(31100) -> 
	#combat_buff_data{
		bid = 31100
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = immune
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [2,3,4,5,6]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免疫所有控制和负面效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(31101) -> 
	#combat_buff_data{
		bid = 31101
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [3,4]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("免疫所有控制")
		,is_show = false
		,dot_type = 0
	};
get_buff(31102) -> 
	#combat_buff_data{
		bid = 31102
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = immune
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [2,3,4,5,6]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免疫所有控制和负面效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(31103) -> 
	#combat_buff_data{
		bid = 31103
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [{buff,3202}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("免疫破甲")
		,is_show = false
		,dot_type = 0
	};
get_buff(31104) -> 
	#combat_buff_data{
		bid = 31104
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [3,4,5,{fetch_buff, false}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("免疫控制、打条、增加技能CD效果")
		,is_show = false
		,dot_type = 0
	};
get_buff(31105) -> 
	#combat_buff_data{
		bid = 31105
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{buff,3200}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("免疫减速")
		,is_show = false
		,dot_type = 0
	};
get_buff(31106) -> 
	#combat_buff_data{
		bid = 31106
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{buff,3201}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("免疫减攻")
		,is_show = false
		,dot_type = 0
	};
get_buff(31107) -> 
	#combat_buff_data{
		bid = 31107
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [2,6]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("免疫负面效果")
		,is_show = false
		,dot_type = 0
	};
get_buff(31108) -> 
	#combat_buff_data{
		bid = 31108
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{buff,3305},{fetch_buff, false}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("免疫嘲讽")
		,is_show = false
		,dot_type = 0
	};
get_buff(31109) -> 
	#combat_buff_data{
		bid = 31109
		,name = ?T("免疫")
		,group = 3110
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{buff,3210},{buff,3211}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("免疫禁疗、禁止复活")
		,is_show = true
		,dot_type = 0
	};
get_buff(31110) -> 
	#combat_buff_data{
		bid = 31110
		,name = ?T("持续回复")
		,group = 3111
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 100}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("持续回血每回合回复10%最大气血")
		,is_show = true
		,dot_type = 0
	};
get_buff(31111) -> 
	#combat_buff_data{
		bid = 31111
		,name = ?T("再生")
		,group = 3111
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 40}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("持续回血每回合回复4%最大气血")
		,is_show = false
		,dot_type = 0
	};
get_buff(31112) -> 
	#combat_buff_data{
		bid = 31112
		,name = ?T("中级再生")
		,group = 3111
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 80}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("持续回血每回合回复8%最大气血")
		,is_show = false
		,dot_type = 0
	};
get_buff(31113) -> 
	#combat_buff_data{
		bid = 31113
		,name = ?T("高级再生")
		,group = 3111
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 120}},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("持续回血每回合回复12%最大气血")
		,is_show = false
		,dot_type = 0
	};
get_buff(31114) -> 
	#combat_buff_data{
		bid = 31114
		,name = ?T("持续回复")
		,group = 3111
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 50}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("持续回血每回合回复5%最大气血")
		,is_show = true
		,dot_type = 0
	};
get_buff(31120) -> 
	#combat_buff_data{
		bid = 31120
		,name = ?T("护盾")
		,group = 3112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 50}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限5%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(31121) -> 
	#combat_buff_data{
		bid = 31121
		,name = ?T("护盾")
		,group = 3112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 100}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者者生命上限10%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(31122) -> 
	#combat_buff_data{
		bid = 31122
		,name = ?T("护盾")
		,group = 3112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者者生命上限15%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(31123) -> 
	#combat_buff_data{
		bid = 31123
		,name = ?T("护盾")
		,group = 3112
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max, 100}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者者生命上限10%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(31124) -> 
	#combat_buff_data{
		bid = 31124
		,name = ?T("护盾")
		,group = 3112
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{def_p, 3800}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("护盾，吸收量与施法者物防有关")
		,is_show = true
		,dot_type = 0
	};
get_buff(31130) -> 
	#combat_buff_data{
		bid = 31130
		,name = ?T("圣盾")
		,group = 3113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,2}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("无敌，受到2次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(31131) -> 
	#combat_buff_data{
		bid = 31131
		,name = ?T("禁制之盾")
		,group = 3113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,3}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("无敌，受到3次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(31132) -> 
	#combat_buff_data{
		bid = 31132
		,name = ?T("禁制之盾")
		,group = 3113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,4}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("无敌，受到4次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(31133) -> 
	#combat_buff_data{
		bid = 31133
		,name = ?T("禁制之盾")
		,group = 3113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,5}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("无敌，受到5次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(31134) -> 
	#combat_buff_data{
		bid = 31134
		,name = ?T("禁制之盾")
		,group = 3113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,6}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("无敌，受到6次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(31135) -> 
	#combat_buff_data{
		bid = 31135
		,name = ?T("圣盾")
		,group = 3113
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,1}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("无敌，受到1次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(31140) -> 
	#combat_buff_data{
		bid = 31140
		,name = ?T("命中提升")
		,group = 3114
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("控制命中提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31141) -> 
	#combat_buff_data{
		bid = 31141
		,name = ?T("命中提升")
		,group = 3114
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("控制命中提升10%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31142) -> 
	#combat_buff_data{
		bid = 31142
		,name = ?T("命中提升")
		,group = 3114
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, 1000}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("控制命中提升100%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31150) -> 
	#combat_buff_data{
		bid = 31150
		,name = ?T("抵抗提升")
		,group = 3115
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31151) -> 
	#combat_buff_data{
		bid = 31151
		,name = ?T("抵抗提升")
		,group = 3115
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 1000}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("效果抵抗提升100%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31160) -> 
	#combat_buff_data{
		bid = 31160
		,name = ?T("护盾")
		,group = 3116
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 500}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("护盾，吸收量为伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31170) -> 
	#combat_buff_data{
		bid = 31170
		,name = ?T("伤害提升")
		,group = 3117
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,50}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("伤害提高5%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31171) -> 
	#combat_buff_data{
		bid = 31171
		,name = ?T("法伤提升")
		,group = 3117
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 998
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [{dam_s,200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("魔法伤害提高20%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31172) -> 
	#combat_buff_data{
		bid = 31172
		,name = ?T("伤害提升")
		,group = 3117
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,500},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("伤害提高50%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31180) -> 
	#combat_buff_data{
		bid = 31180
		,name = ?T("伤害减免")
		,group = 3118
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("伤害减免提高15%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31190) -> 
	#combat_buff_data{
		bid = 31190
		,name = ?T("免疫")
		,group = 3119
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{buff,3205}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("免疫持续伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(31200) -> 
	#combat_buff_data{
		bid = 31200
		,name = ?T("法术免伤")
		,group = 3120
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,990}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("魔法免伤提高99%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31300) -> 
	#combat_buff_data{
		bid = 31300
		,name = ?T("物理免伤")
		,group = 3130
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_p,990}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("物理免伤提高99%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31310) -> 
	#combat_buff_data{
		bid = 31310
		,name = ?T("治疗提升")
		,group = 3131
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [{cure, 150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("治疗提升15%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31311) -> 
	#combat_buff_data{
		bid = 31311
		,name = ?T("治疗提升")
		,group = 3131
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure, 300},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("治疗提升30%")
		,is_show = false
		,dot_type = 0
	};
get_buff(31320) -> 
	#combat_buff_data{
		bid = 31320
		,name = ?T("法术免伤")
		,group = 3132
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_s,800}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("魔法免伤提高80%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31330) -> 
	#combat_buff_data{
		bid = 31330
		,name = ?T("物理免伤")
		,group = 3133
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res_p,800}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("物理免伤提高80%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31400) -> 
	#combat_buff_data{
		bid = 31400
		,name = ?T("闪避")
		,group = 3140
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,50},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("闪避提高5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31401) -> 
	#combat_buff_data{
		bid = 31401
		,name = ?T("闪避")
		,group = 3140
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,100},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("闪避提高10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31402) -> 
	#combat_buff_data{
		bid = 31402
		,name = ?T("闪避")
		,group = 3140
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,150},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("闪避提高15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31403) -> 
	#combat_buff_data{
		bid = 31403
		,name = ?T("闪避")
		,group = 3140
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,200},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("闪避提高20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(31404) -> 
	#combat_buff_data{
		bid = 31404
		,name = ?T("闪避")
		,group = 3140
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,250},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("闪避提高25%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32000) -> 
	#combat_buff_data{
		bid = 32000
		,name = ?T("减速")
		,group = 3200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -50}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度减少5%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(32001) -> 
	#combat_buff_data{
		bid = 32001
		,name = ?T("减速")
		,group = 3200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位速度减少10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(32010) -> 
	#combat_buff_data{
		bid = 32010
		,name = ?T("减攻")
		,group = 3201
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击减少15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32011) -> 
	#combat_buff_data{
		bid = 32011
		,name = ?T("减攻")
		,group = 3201
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -500}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("攻击减少50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32012) -> 
	#combat_buff_data{
		bid = 32012
		,name = ?T("减攻")
		,group = 3201
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击减少20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32013) -> 
	#combat_buff_data{
		bid = 32013
		,name = ?T("减攻")
		,group = 3201
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -250}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击减少25%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32014) -> 
	#combat_buff_data{
		bid = 32014
		,name = ?T("减攻")
		,group = 3201
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -320}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击减少32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32020) -> 
	#combat_buff_data{
		bid = 32020
		,name = ?T("破甲")
		,group = 3202
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -180},{def_s_per,-180}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少18%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(32021) -> 
	#combat_buff_data{
		bid = 32021
		,name = ?T("破甲")
		,group = 3202
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -240},{def_s_per,-240}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少24%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(32022) -> 
	#combat_buff_data{
		bid = 32022
		,name = ?T("破甲")
		,group = 3202
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -100},{def_s_per,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(32023) -> 
	#combat_buff_data{
		bid = 32023
		,name = ?T("防御降低")
		,group = 3202
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -300},{def_s_per,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("双防减少30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32024) -> 
	#combat_buff_data{
		bid = 32024
		,name = ?T("防御降低")
		,group = 3202
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -200},{def_s_per,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("双防减少20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32025) -> 
	#combat_buff_data{
		bid = 32025
		,name = ?T("防御降低")
		,group = 3202
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -180},{def_s_per,-180}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("双防减少18%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32030) -> 
	#combat_buff_data{
		bid = 32030
		,name = ?T("减暴")
		,group = 3203
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, -500}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("暴击减少50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32040) -> 
	#combat_buff_data{
		bid = 32040
		,name = ?T("致盲")
		,group = 3204
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = blinding
		,clean_next_wave = 0
		,probability = 500
		,buff_result = [250]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("未命中提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32041) -> 
	#combat_buff_data{
		bid = 32041
		,name = ?T("致盲")
		,group = 3204
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = blinding
		,clean_next_wave = 0
		,probability = 500
		,buff_result = [250]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("未命中提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32042) -> 
	#combat_buff_data{
		bid = 32042
		,name = ?T("致盲")
		,group = 3204
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = blinding
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [250]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("未命中提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32050) -> 
	#combat_buff_data{
		bid = 32050
		,name = ?T("持续伤害")
		,group = 3205
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, -20}},{max_hp,{lev, 1000}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("每回合损失2%最大生命")
		,is_show = true
		,dot_type = 0
	};
get_buff(32051) -> 
	#combat_buff_data{
		bid = 32051
		,name = ?T("持续伤害")
		,group = 3205
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, -30}},{max_hp,{lev, 1000}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("每回合损失3%最大生命")
		,is_show = true
		,dot_type = 0
	};
get_buff(32052) -> 
	#combat_buff_data{
		bid = 32052
		,name = ?T("持续伤害")
		,group = 3205
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {max_hp_per, -50}},{max_hp,{lev, 1000}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("每回合损失5%最大生命")
		,is_show = true
		,dot_type = 0
	};
get_buff(32060) -> 
	#combat_buff_data{
		bid = 32060
		,name = ?T("持续伤害")
		,group = 3206
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -1000}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("每回合损失一定气血，跟施法者攻击力有关")
		,is_show = true
		,dot_type = 0
	};
get_buff(32070) -> 
	#combat_buff_data{
		bid = 32070
		,name = ?T("命中降低")
		,group = 3207
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("控制命中降低30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32080) -> 
	#combat_buff_data{
		bid = 32080
		,name = ?T("法术破甲")
		,group = 3208
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, -500}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("法防减少50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32090) -> 
	#combat_buff_data{
		bid = 32090
		,name = ?T("物理破甲")
		,group = 3209
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -500}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("物防减少50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32100) -> 
	#combat_buff_data{
		bid = 32100
		,name = ?T("禁疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = forbidden_add_hp
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法被治疗，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(32101) -> 
	#combat_buff_data{
		bid = 32101
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -100},{be_cure,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降10%，持续3回合")
		,is_show = true
		,group_pro = 40
		,dot_type = 0
	};
get_buff(32103) -> 
	#combat_buff_data{
		bid = 32103
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -200},{be_cure,-200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降20%，持续3回合")
		,is_show = true
		,group_pro = 120
		,dot_type = 0
	};
get_buff(32104) -> 
	#combat_buff_data{
		bid = 32104
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位被治疗效果下降30%，持续2回合")
		,is_show = true
		,group_pro = 300
		,dot_type = 0
	};
get_buff(32105) -> 
	#combat_buff_data{
		bid = 32105
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure,-500}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位被治疗效果下降50%，持续2回合")
		,is_show = true
		,group_pro = 500
		,dot_type = 0
	};
get_buff(32107) -> 
	#combat_buff_data{
		bid = 32107
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -300},{be_cure,-300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降30%，持续3回合")
		,is_show = true
		,group_pro = 250
		,dot_type = 0
	};
get_buff(32102) -> 
	#combat_buff_data{
		bid = 32102
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -100},{be_cure,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降10%，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(32106) -> 
	#combat_buff_data{
		bid = 32106
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -190},{be_cure,-190}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降19%，持续2回合")
		,is_show = true
		,group_pro = 190
		,dot_type = 0
	};
get_buff(32108) -> 
	#combat_buff_data{
		bid = 32108
		,name = ?T("降疗")
		,group = 3210
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, -320},{be_cure,-320}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位治疗和被治疗效果下降32%，持续2回合")
		,is_show = true
		,group_pro = 320
		,dot_type = 0
	};
get_buff(32110) -> 
	#combat_buff_data{
		bid = 32110
		,name = ?T("禁止复活")
		,group = 3211
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = forbidden_revive
		,clean_when_dead = false
		,clean_next_wave = 5
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("无法复活")
		,is_show = true
		,dot_type = 0
	};
get_buff(32111) -> 
	#combat_buff_data{
		bid = 32111
		,name = ?T("禁止复活")
		,group = 3211
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = forbidden_revive
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位死亡后无法复活，持续4回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(32120) -> 
	#combat_buff_data{
		bid = 32120
		,name = ?T("削弱抵抗")
		,group = 3212
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, -700}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗减少70%")
		,is_show = true
		,dot_type = 0
	};
get_buff(32130) -> 
	#combat_buff_data{
		bid = 32130
		,name = ?T("诅咒")
		,group = 3213
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = curse
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hurt, [{atk,800}]}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("诅咒，回合结束时受到无视防御伤害")
		,is_show = true
		,dot_type = 0
	};
get_buff(32131) -> 
	#combat_buff_data{
		bid = 32131
		,name = ?T("诅咒")
		,group = 3213
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = curse
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hurt, [{atk,800}]}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("诅咒，回合结束时受到无视防御伤害，不可驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(32140) -> 
	#combat_buff_data{
		bid = 32140
		,name = ?T("流血")
		,group = 3214
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -80}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失一定气血，持续2回合")
		,is_show = true
		,dot_type = 2
	};
get_buff(32141) -> 
	#combat_buff_data{
		bid = 32141
		,name = ?T("流血")
		,group = 3214
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -80}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失一定气血，持续1回合")
		,is_show = true
		,dot_type = 2
	};
get_buff(32150) -> 
	#combat_buff_data{
		bid = 32150
		,name = ?T("灼烧")
		,group = 3215
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -100}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失一定气血，持续2回合")
		,is_show = true
		,dot_type = 3
	};
get_buff(32151) -> 
	#combat_buff_data{
		bid = 32151
		,name = ?T("灼烧")
		,group = 3215
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, -100}},{special_skill_add_hurt, {20510, 52040}}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位每回合损失一定气血，持续1回合")
		,is_show = true
		,dot_type = 3
	};
get_buff(32160) -> 
	#combat_buff_data{
		bid = 32160
		,name = ?T("拉条削弱")
		,group = 3216
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_distance
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per,-500}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("拉条效果降低50%")
		,is_show = false
		,dot_type = 0
	};
get_buff(32170) -> 
	#combat_buff_data{
		bid = 32170
		,name = ?T("禁制")
		,group = 3217
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = immune
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [1]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("无法获得增益效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(33000) -> 
	#combat_buff_data{
		bid = 33000
		,name = ?T("眩晕")
		,group = 3300
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续1回合，不受控制命中影响")
		,is_show = true
		,dot_type = 0
	};
get_buff(33001) -> 
	#combat_buff_data{
		bid = 33001
		,name = ?T("眩晕")
		,group = 3300
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续1回合，不受控制命中影响")
		,is_show = true
		,dot_type = 0
	};
get_buff(33002) -> 
	#combat_buff_data{
		bid = 33002
		,name = ?T("眩晕")
		,group = 3300
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，不受控制命中影响")
		,is_show = true
		,dot_type = 0
	};
get_buff(33010) -> 
	#combat_buff_data{
		bid = 33010
		,name = ?T("冰冻")
		,group = 3301
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,1,100]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续1回合，被攻击3次后状态解除（精灵、神器的攻击除外）")
		,is_show = true
		,dot_type = 0
	};
get_buff(33011) -> 
	#combat_buff_data{
		bid = 33011
		,name = ?T("冰冻")
		,group = 3301
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [3,1,100]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，被攻击3次后状态解除（精灵、神器的攻击除外）")
		,is_show = true
		,dot_type = 0
	};
get_buff(33020) -> 
	#combat_buff_data{
		bid = 33020
		,name = ?T("石化")
		,group = 3302
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per,100},{def_s_per,-100}]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，物理防御提升10%，魔法防御降低10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(33030) -> 
	#combat_buff_data{
		bid = 33030
		,name = ?T("沉默")
		,group = 3303
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = silence
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法使用主动技能，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(33031) -> 
	#combat_buff_data{
		bid = 33031
		,name = ?T("沉默")
		,group = 3303
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = silence
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法使用主动技能，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(33040) -> 
	#combat_buff_data{
		bid = 33040
		,name = ?T("封印")
		,group = 3304
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = forgotten
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法产生暴击，被动技能无法触发，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(33050) -> 
	#combat_buff_data{
		bid = 33050
		,name = ?T("嘲讽")
		,group = 3305
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = taunt
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位强制普通攻击嘲讽者，持续1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(33051) -> 
	#combat_buff_data{
		bid = 33051
		,name = ?T("嘲讽")
		,group = 3305
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = taunt
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位强制普通攻击嘲讽者，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(33060) -> 
	#combat_buff_data{
		bid = 33060
		,name = ?T("混乱")
		,group = 3306
		,join_type = to_replace
		,lev = 3
		,join_num = 1
		,duration = 2
		,buff_result_type = confusion
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("随机攻击全场目标")
		,is_show = true
		,dot_type = 0
	};
get_buff(33070) -> 
	#combat_buff_data{
		bid = 33070
		,name = ?T("变身")
		,group = 3307
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("变羊，无法行动")
		,is_show = true
		,dot_type = 0
	};
get_buff(33080) -> 
	#combat_buff_data{
		bid = 33080
		,name = ?T("沉睡")
		,group = 3308
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = sleep
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [500,1000]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续2回合，受到1次攻击时有50%概率解除状态，受到2次攻击时必定苏醒（精灵、神器的攻击除外）")
		,is_show = true
		,dot_type = 0
	};
get_buff(33081) -> 
	#combat_buff_data{
		bid = 33081
		,name = ?T("沉睡")
		,group = 3308
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = sleep
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [500,1000]
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位无法行动，持续1回合，受到1次攻击时有50%概率解除状态，受到2次攻击时必定苏醒（精灵、神器的攻击除外）")
		,is_show = true
		,dot_type = 0
	};
get_buff(33090) -> 
	#combat_buff_data{
		bid = 33090
		,name = ?T("麻痹")
		,group = 3309
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_reduce
		,desc = ?T("麻痹，无法行动")
		,is_show = true
		,dot_type = 0
	};
get_buff(33100) -> 
	#combat_buff_data{
		bid = 33100
		,name = ?T("虚弱")
		,group = 3310
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = dizzy
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = control
		,can_reduce = can_not_reduce
		,desc = ?T("携带该状态的单位停止行动1回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(33200) -> 
	#combat_buff_data{
		bid = 33200
		,name = ?T("冰霜之焰")
		,group = 3320
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk,-1}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("冰焰标记效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(34000) -> 
	#combat_buff_data{
		bid = 34000
		,name = ?T("加速")
		,group = 3400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全队速度提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(34001) -> 
	#combat_buff_data{
		bid = 34001
		,name = ?T("加速")
		,group = 3400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 70}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全队速度提升7%")
		,is_show = true
		,dot_type = 0
	};
get_buff(34002) -> 
	#combat_buff_data{
		bid = 34002
		,name = ?T("加速")
		,group = 3400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 160}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队速度提升16%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34003) -> 
	#combat_buff_data{
		bid = 34003
		,name = ?T("加速")
		,group = 3400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 80}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队速度提升8%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34004) -> 
	#combat_buff_data{
		bid = 34004
		,name = ?T("加速")
		,group = 3400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 100000},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("自身速度达到最快")
		,is_show = false
		,dot_type = 0
	};
get_buff(34010) -> 
	#combat_buff_data{
		bid = 34010
		,name = ?T("攻击提升")
		,group = 3401
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(34011) -> 
	#combat_buff_data{
		bid = 34011
		,name = ?T("攻击提升")
		,group = 3401
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(34012) -> 
	#combat_buff_data{
		bid = 34012
		,name = ?T("攻击提升")
		,group = 3401
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 240},{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队攻击提升24%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34013) -> 
	#combat_buff_data{
		bid = 34013
		,name = ?T("攻击提升")
		,group = 3401
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 120},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队攻击提升12%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34014) -> 
	#combat_buff_data{
		bid = 34014
		,name = ?T("攻击提升")
		,group = 3401
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 240},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队攻击提升24%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34020) -> 
	#combat_buff_data{
		bid = 34020
		,name = ?T("防御提升")
		,group = 3402
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 300},{def_s_per,300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队防御提升30%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34021) -> 
	#combat_buff_data{
		bid = 34021
		,name = ?T("防御提升")
		,group = 3402
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 400},{def_s_per,400}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队防御提升40%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34022) -> 
	#combat_buff_data{
		bid = 34022
		,name = ?T("防御提升")
		,group = 3402
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 250},{def_s_per,250}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队防御提升25%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34023) -> 
	#combat_buff_data{
		bid = 34023
		,name = ?T("防御提升")
		,group = 3402
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 200},{def_s_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队防御提升20%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34030) -> 
	#combat_buff_data{
		bid = 34030
		,name = ?T("暴击提升")
		,group = 3403
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队暴击提升20%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34031) -> 
	#combat_buff_data{
		bid = 34031
		,name = ?T("暴击提升")
		,group = 3403
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 240}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队暴击提升24%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34032) -> 
	#combat_buff_data{
		bid = 34032
		,name = ?T("暴击提升")
		,group = 3403
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 160}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队暴击提升16%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34040) -> 
	#combat_buff_data{
		bid = 34040
		,name = ?T("治疗提升")
		,group = 3404
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure, 300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队被治疗效果提升30%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34050) -> 
	#combat_buff_data{
		bid = 34050
		,name = ?T("控制命中提升")
		,group = 3405
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, 300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队控制命中提升30%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34060) -> 
	#combat_buff_data{
		bid = 34060
		,name = ?T("效果抵抗提升")
		,group = 3406
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队效果抵抗提升30%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34061) -> 
	#combat_buff_data{
		bid = 34061
		,name = ?T("效果抵抗提升")
		,group = 3406
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队效果抵抗提升20%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34070) -> 
	#combat_buff_data{
		bid = 34070
		,name = ?T("气血提升")
		,group = 3407
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hp_max_per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队气血提升20%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34071) -> 
	#combat_buff_data{
		bid = 34071
		,name = ?T("气血提升")
		,group = 3407
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hp_max_per, 280}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队气血提升28%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34072) -> 
	#combat_buff_data{
		bid = 34072
		,name = ?T("气血提升")
		,group = 3407
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hp_max_per, 160}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队气血提升16%")
		,is_show = false
		,dot_type = 0
	};
get_buff(34073) -> 
	#combat_buff_data{
		bid = 34073
		,name = ?T("气血提升")
		,group = 3407
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hp_max_per, 120}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("队长技能，全队气血提升12%")
		,is_show = false
		,dot_type = 0
	};
get_buff(35000) -> 
	#combat_buff_data{
		bid = 35000
		,name = ?T("反震")
		,group = 3500
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = anti_hurt
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("被动反伤技能")
		,is_show = false
		,dot_type = 0
	};
get_buff(36000) -> 
	#combat_buff_data{
		bid = 36000
		,name = ?T("测试全免伤")
		,group = 3600
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全免伤100%")
		,is_show = false
		,dot_type = 0
	};
get_buff(36010) -> 
	#combat_buff_data{
		bid = 36010
		,name = ?T("新手引导亚瑟必定上灼烧")
		,group = 3601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,is_show = false
		,dot_type = 3
	};
get_buff(36020) -> 
	#combat_buff_data{
		bid = 36020
		,name = ?T("联盟副本BOSS")
		,group = 3602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk, 999999}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击大幅提升")
		,is_show = false
		,dot_type = 0
	};
get_buff(36030) -> 
	#combat_buff_data{
		bid = 36030
		,name = ?T("联盟副本BOSS")
		,group = 3603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("伤害大幅提升")
		,is_show = false
		,dot_type = 0
	};
get_buff(36040) -> 
	#combat_buff_data{
		bid = 36040
		,name = ?T("联盟副本BOSS")
		,group = 3604
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = invincible
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("不受任何伤害")
		,is_show = false
		,dot_type = 0
	};
get_buff(36050) -> 
	#combat_buff_data{
		bid = 36050
		,name = ?T("狂暴")
		,group = 3605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 1000}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("狂暴，攻击力提升")
		,is_show = true
		,dot_type = 0
	};
get_buff(36060) -> 
	#combat_buff_data{
		bid = 36060
		,name = ?T("衰弱")
		,group = 3606
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -500}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("衰弱，攻击力下降")
		,is_show = true
		,dot_type = 0
	};
get_buff(36070) -> 
	#combat_buff_data{
		bid = 36070
		,name = ?T("攻击提升")
		,group = 3607
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(36080) -> 
	#combat_buff_data{
		bid = 36080
		,name = ?T("暴伤提升")
		,group = 3608
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 150}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("暴击提升15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37000) -> 
	#combat_buff_data{
		bid = 37000
		,name = ?T("免伤提升")
		,group = 3700
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37001) -> 
	#combat_buff_data{
		bid = 37001
		,name = ?T("免伤提升")
		,group = 3700
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,400}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升40%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37002) -> 
	#combat_buff_data{
		bid = 37002
		,name = ?T("免伤提升")
		,group = 3700
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37010) -> 
	#combat_buff_data{
		bid = 37010
		,name = ?T("禁制之盾")
		,group = 3701
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,1}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("无敌，受到1次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(37011) -> 
	#combat_buff_data{
		bid = 37011
		,name = ?T("禁制之盾")
		,group = 3701
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,2}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("无敌，受到2次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(37012) -> 
	#combat_buff_data{
		bid = 37012
		,name = ?T("禁制之盾")
		,group = 3701
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,3}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("无敌，受到3次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(37020) -> 
	#combat_buff_data{
		bid = 37020
		,name = ?T("免伤提升")
		,group = 3702
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37021) -> 
	#combat_buff_data{
		bid = 37021
		,name = ?T("免伤提升")
		,group = 3702
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37022) -> 
	#combat_buff_data{
		bid = 37022
		,name = ?T("免伤提升")
		,group = 3702
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37030) -> 
	#combat_buff_data{
		bid = 37030
		,name = ?T("隐身")
		,group = 3703
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = hidden
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -400}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("隐身2回合，且攻击降低40%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37031) -> 
	#combat_buff_data{
		bid = 37031
		,name = ?T("隐身")
		,group = 3703
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = hidden
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("隐身2回合，且攻击降低30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37032) -> 
	#combat_buff_data{
		bid = 37032
		,name = ?T("隐身")
		,group = 3703
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = hidden
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("隐身2回合，且攻击降低20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37040) -> 
	#combat_buff_data{
		bid = 37040
		,name = ?T("洞察")
		,group = 3704
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = insight
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("可攻击隐身单位")
		,is_show = true
		,dot_type = 0
	};
get_buff(37050) -> 
	#combat_buff_data{
		bid = 37050
		,name = ?T("加速")
		,group = 3705
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("加速10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37060) -> 
	#combat_buff_data{
		bid = 37060
		,name = ?T("免疫")
		,group = 3706
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = immune
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [6]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("免疫暗伤")
		,is_show = false
		,dot_type = 0
	};
get_buff(37070) -> 
	#combat_buff_data{
		bid = 37070
		,name = ?T("冰寒")
		,group = 3707
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, -300},{speed_per, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("冰寒，攻速和攻击力下降30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37080) -> 
	#combat_buff_data{
		bid = 37080
		,name = ?T("战意")
		,group = 3708
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("战意，暴击提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37090) -> 
	#combat_buff_data{
		bid = 37090
		,name = ?T("攻击提升")
		,group = 3709
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击力提升10%，可叠加")
		,is_show = false
		,dot_type = 0
	};
get_buff(37091) -> 
	#combat_buff_data{
		bid = 37091
		,name = ?T("龙血沸腾")
		,group = 3709
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 500}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击力提升50%，可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(37100) -> 
	#combat_buff_data{
		bid = 37100
		,name = ?T("攻防提升")
		,group = 3710
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 300},{def_p_per, 300},{def_s_per,300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击和双防提升30%，可叠加")
		,is_show = true
		,dot_type = 0
	};
get_buff(37110) -> 
	#combat_buff_data{
		bid = 37110
		,name = ?T("伤害提升")
		,group = 3711
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("伤害提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37120) -> 
	#combat_buff_data{
		bid = 37120
		,name = ?T("免伤提升")
		,group = 3712
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [{res,300},{dam,-200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("免伤提升30%")
		,is_show = false
		,dot_type = 0
	};
get_buff(37130) -> 
	#combat_buff_data{
		bid = 37130
		,name = ?T("伤害提升")
		,group = 3713
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 999
		,buff_result_type = change_attr
		,clean_next_wave = 3
		,probability = 1000
		,buff_result = [{dam,200},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("伤害提升20%")
		,is_show = false
		,dot_type = 0
	};
get_buff(37140) -> 
	#combat_buff_data{
		bid = 37140
		,name = ?T("治疗提升")
		,group = 3714
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure, 200},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("被治疗效果提升20%")
		,is_show = false
		,dot_type = 0
	};
get_buff(37141) -> 
	#combat_buff_data{
		bid = 37141
		,name = ?T("治疗提升")
		,group = 3714
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure, 250},{dodge_magic,100},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("被治疗效果提升25%,抗控提升10%")
		,is_show = false
		,dot_type = 0
	};
get_buff(37142) -> 
	#combat_buff_data{
		bid = 37142
		,name = ?T("治疗提升")
		,group = 3714
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure, 300},{dodge_magic,150},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("被治疗效果提升30%,抗控提升15%")
		,is_show = false
		,dot_type = 0
	};
get_buff(37150) -> 
	#combat_buff_data{
		bid = 37150
		,name = ?T("援护")
		,group = 3715
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 400},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("援护，保护受到伤害的队友")
		,is_show = true
		,dot_type = 0
	};
get_buff(37151) -> 
	#combat_buff_data{
		bid = 37151
		,name = ?T("援护")
		,group = 3715
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 500},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("援护，保护受到伤害的队友")
		,is_show = true
		,dot_type = 0
	};
get_buff(37160) -> 
	#combat_buff_data{
		bid = 37160
		,name = ?T("防御降低")
		,group = 3716
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("防御减少10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37161) -> 
	#combat_buff_data{
		bid = 37161
		,name = ?T("防御降低")
		,group = 3716
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("防御减少20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37162) -> 
	#combat_buff_data{
		bid = 37162
		,name = ?T("防御降低")
		,group = 3716
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_per, -300}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少30%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(37170) -> 
	#combat_buff_data{
		bid = 37170
		,name = ?T("森林印记")
		,group = 3717
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,3,-300}]
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("单位每携带1个该印记则提升潘3%攻击，最多可叠加10层攻击提升，印记不可被驱散；携带3个印记则受到的伤害增加30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37180) -> 
	#combat_buff_data{
		bid = 37180
		,name = ?T("速度提升")
		,group = 3718
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed, 30}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("速度提升")
		,is_show = true
		,dot_type = 0
	};
get_buff(37181) -> 
	#combat_buff_data{
		bid = 37181
		,name = ?T("速度提升")
		,group = 3718
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed, 70}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("速度提升")
		,is_show = true
		,dot_type = 0
	};
get_buff(37190) -> 
	#combat_buff_data{
		bid = 37190
		,name = ?T("攻击提升")
		,group = 3719
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 30}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升3%（可叠加）")
		,is_show = true
		,dot_type = 0
	};
get_buff(37191) -> 
	#combat_buff_data{
		bid = 37191
		,name = ?T("攻击提升")
		,group = 3719
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 50}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升5%（可叠加）")
		,is_show = true
		,dot_type = 0
	};
get_buff(37192) -> 
	#combat_buff_data{
		bid = 37192
		,name = ?T("攻击提升")
		,group = 3719
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37193) -> 
	#combat_buff_data{
		bid = 37193
		,name = ?T("攻击提升")
		,group = 3719
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(37200) -> 
	#combat_buff_data{
		bid = 37200
		,name = ?T("斯芬克斯专用")
		,group = 3720
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{fetch_buff, false},{fake_buff}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("斯芬克斯专用")
		,is_show = false
		,dot_type = 0
	};
get_buff(37210) -> 
	#combat_buff_data{
		bid = 37210
		,name = ?T("森林印记")
		,group = 3721
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("单位每携带1个该印记则提升潘2%攻击，最多可叠加10层攻击提升，印记不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(37220) -> 
	#combat_buff_data{
		bid = 37220
		,name = ?T("森林印记")
		,group = 3722
		,join_type = to_join
		,lev = 1
		,join_num = 99
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = negative
		,can_reduce = can_not_reduce
		,desc = ?T("单位每携带1个该印记则提升潘3%攻击，最多可叠加10层攻击提升，印记不可被驱散")
		,is_show = true
		,dot_type = 0
	};
get_buff(40000) -> 
	#combat_buff_data{
		bid = 40000
		,name = ?T("加速")
		,group = 4000
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("速度提升")
		,is_show = true
		,dot_type = 0
	};
get_buff(41000) -> 
	#combat_buff_data{
		bid = 41000
		,name = ?T("攻击提升")
		,group = 4100
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41001) -> 
	#combat_buff_data{
		bid = 41001
		,name = ?T("攻击提升")
		,group = 4100
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升")
		,is_show = true
		,dot_type = 0
	};
get_buff(41002) -> 
	#combat_buff_data{
		bid = 41002
		,name = ?T("攻击提升")
		,group = 4100
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,120}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升")
		,is_show = true
		,dot_type = 0
	};
get_buff(41010) -> 
	#combat_buff_data{
		bid = 41010
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41011) -> 
	#combat_buff_data{
		bid = 41011
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,212}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升21.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41012) -> 
	#combat_buff_data{
		bid = 41012
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,224}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升22.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41013) -> 
	#combat_buff_data{
		bid = 41013
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,236}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升23.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41014) -> 
	#combat_buff_data{
		bid = 41014
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,248}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升24.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41015) -> 
	#combat_buff_data{
		bid = 41015
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,260}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升26%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41016) -> 
	#combat_buff_data{
		bid = 41016
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,272}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升27.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41017) -> 
	#combat_buff_data{
		bid = 41017
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,284}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升28.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41018) -> 
	#combat_buff_data{
		bid = 41018
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,296}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升29.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41019) -> 
	#combat_buff_data{
		bid = 41019
		,name = ?T("攻击提升")
		,group = 4101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,320}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41020) -> 
	#combat_buff_data{
		bid = 41020
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,80}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41021) -> 
	#combat_buff_data{
		bid = 41021
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,92}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41022) -> 
	#combat_buff_data{
		bid = 41022
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,104}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41023) -> 
	#combat_buff_data{
		bid = 41023
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,116}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41024) -> 
	#combat_buff_data{
		bid = 41024
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,128}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41025) -> 
	#combat_buff_data{
		bid = 41025
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,140}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41026) -> 
	#combat_buff_data{
		bid = 41026
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,152}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41027) -> 
	#combat_buff_data{
		bid = 41027
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,164}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41028) -> 
	#combat_buff_data{
		bid = 41028
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,176}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(41029) -> 
	#combat_buff_data{
		bid = 41029
		,name = ?T("攻击提升")
		,group = 4102
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,195}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("攻击提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42000) -> 
	#combat_buff_data{
		bid = 42000
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 280},{def_p_per, 280}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升28%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42001) -> 
	#combat_buff_data{
		bid = 42001
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 292},{def_p_per, 292}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升29.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42002) -> 
	#combat_buff_data{
		bid = 42002
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 304},{def_p_per, 304}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升30.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42003) -> 
	#combat_buff_data{
		bid = 42003
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 316},{def_p_per, 316}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升31.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42004) -> 
	#combat_buff_data{
		bid = 42004
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 328},{def_p_per, 328}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升32.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42005) -> 
	#combat_buff_data{
		bid = 42005
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 340},{def_p_per, 340}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升34%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42006) -> 
	#combat_buff_data{
		bid = 42006
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 352},{def_p_per, 352}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升35.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42007) -> 
	#combat_buff_data{
		bid = 42007
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 364},{def_p_per, 364}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升36.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42008) -> 
	#combat_buff_data{
		bid = 42008
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 376},{def_p_per, 376}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升37.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42009) -> 
	#combat_buff_data{
		bid = 42009
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 390},{def_p_per, 390}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升40%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42010) -> 
	#combat_buff_data{
		bid = 42010
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 160},{def_p_per, 160}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升16%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42011) -> 
	#combat_buff_data{
		bid = 42011
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 196},{def_p_per, 196}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升19.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42012) -> 
	#combat_buff_data{
		bid = 42012
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 250},{def_p_per, 250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升25%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42020) -> 
	#combat_buff_data{
		bid = 42020
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 214},{def_p_per, 214}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升21.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42021) -> 
	#combat_buff_data{
		bid = 42021
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 255},{def_p_per, 255}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升25.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42022) -> 
	#combat_buff_data{
		bid = 42022
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 320},{def_p_per, 320}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42030) -> 
	#combat_buff_data{
		bid = 42030
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 200},{def_p_per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42031) -> 
	#combat_buff_data{
		bid = 42031
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 240},{def_p_per, 240}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升24%")
		,is_show = true
		,dot_type = 0
	};
get_buff(42032) -> 
	#combat_buff_data{
		bid = 42032
		,name = ?T("防御提升")
		,group = 4200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, 320},{def_p_per, 320}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("防御提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(43000) -> 
	#combat_buff_data{
		bid = 43000
		,name = ?T("暴击提升")
		,group = 4300
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(43001) -> 
	#combat_buff_data{
		bid = 43001
		,name = ?T("暴击提升")
		,group = 4300
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(43002) -> 
	#combat_buff_data{
		bid = 43002
		,name = ?T("暴击提升")
		,group = 4300
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(43010) -> 
	#combat_buff_data{
		bid = 43010
		,name = ?T("暴击提升")
		,group = 4301
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("暴击提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44000) -> 
	#combat_buff_data{
		bid = 44000
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44001) -> 
	#combat_buff_data{
		bid = 44001
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44002) -> 
	#combat_buff_data{
		bid = 44002
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44003) -> 
	#combat_buff_data{
		bid = 44003
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44004) -> 
	#combat_buff_data{
		bid = 44004
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44005) -> 
	#combat_buff_data{
		bid = 44005
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44006) -> 
	#combat_buff_data{
		bid = 44006
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44007) -> 
	#combat_buff_data{
		bid = 44007
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44008) -> 
	#combat_buff_data{
		bid = 44008
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44009) -> 
	#combat_buff_data{
		bid = 44009
		,name = ?T("抗暴提升")
		,group = 4400
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("抗暴提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(44500) -> 
	#combat_buff_data{
		bid = 44500
		,name = ?T("治疗提升")
		,group = 4450
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{cure, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("治疗提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(45000) -> 
	#combat_buff_data{
		bid = 45000
		,name = ?T("伤害提升")
		,group = 4500
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dam,500}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("伤害提高50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46000) -> 
	#combat_buff_data{
		bid = 46000
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,180}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升18%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46001) -> 
	#combat_buff_data{
		bid = 46001
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,192}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升19.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46002) -> 
	#combat_buff_data{
		bid = 46002
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,204}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升20.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46003) -> 
	#combat_buff_data{
		bid = 46003
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,216}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升21.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46004) -> 
	#combat_buff_data{
		bid = 46004
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,228}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升22.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46005) -> 
	#combat_buff_data{
		bid = 46005
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,240}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升24%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46006) -> 
	#combat_buff_data{
		bid = 46006
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,252}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升25.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46007) -> 
	#combat_buff_data{
		bid = 46007
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,264}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升26.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46008) -> 
	#combat_buff_data{
		bid = 46008
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,276}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升27.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46009) -> 
	#combat_buff_data{
		bid = 46009
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,288}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升28.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46010) -> 
	#combat_buff_data{
		bid = 46010
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升25%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46011) -> 
	#combat_buff_data{
		bid = 46011
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 262}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升26.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46012) -> 
	#combat_buff_data{
		bid = 46012
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 274}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升27.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46013) -> 
	#combat_buff_data{
		bid = 46013
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 286}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升28.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46014) -> 
	#combat_buff_data{
		bid = 46014
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 298}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升29.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46015) -> 
	#combat_buff_data{
		bid = 46015
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 310}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升31%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46016) -> 
	#combat_buff_data{
		bid = 46016
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 322}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升32.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46017) -> 
	#combat_buff_data{
		bid = 46017
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 334}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升33.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46018) -> 
	#combat_buff_data{
		bid = 46018
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 346}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升34.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46019) -> 
	#combat_buff_data{
		bid = 46019
		,name = ?T("免伤提升")
		,group = 4601
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 360}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升36%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46020) -> 
	#combat_buff_data{
		bid = 46020
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 254},{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升25.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46021) -> 
	#combat_buff_data{
		bid = 46021
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 265},{dodge_magic,161}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升26.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46022) -> 
	#combat_buff_data{
		bid = 46022
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 276},{dodge_magic,172}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升27.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46023) -> 
	#combat_buff_data{
		bid = 46023
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 287},{dodge_magic,183}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升28.7%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46024) -> 
	#combat_buff_data{
		bid = 46024
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 298},{dodge_magic,194}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升29.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46025) -> 
	#combat_buff_data{
		bid = 46025
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 309},{dodge_magic,205}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升30.9%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46026) -> 
	#combat_buff_data{
		bid = 46026
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 320},{dodge_magic,216}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46027) -> 
	#combat_buff_data{
		bid = 46027
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 331},{dodge_magic,227}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升33.1%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46028) -> 
	#combat_buff_data{
		bid = 46028
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 342},{dodge_magic,238}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升34.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46029) -> 
	#combat_buff_data{
		bid = 46029
		,name = ?T("免伤提升")
		,group = 4602
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 360},{dodge_magic,250}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升36%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46030) -> 
	#combat_buff_data{
		bid = 46030
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 250},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升25%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46031) -> 
	#combat_buff_data{
		bid = 46031
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 262},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升26.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46032) -> 
	#combat_buff_data{
		bid = 46032
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 274},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升27.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46033) -> 
	#combat_buff_data{
		bid = 46033
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 286},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升28.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46034) -> 
	#combat_buff_data{
		bid = 46034
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 298},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升29.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46035) -> 
	#combat_buff_data{
		bid = 46035
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 310},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升31%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46036) -> 
	#combat_buff_data{
		bid = 46036
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 322},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升32.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46037) -> 
	#combat_buff_data{
		bid = 46037
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 334},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升33.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46038) -> 
	#combat_buff_data{
		bid = 46038
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 346},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升34.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46039) -> 
	#combat_buff_data{
		bid = 46039
		,name = ?T("免伤提升")
		,group = 4603
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 360},{tenacity,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升36%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46040) -> 
	#combat_buff_data{
		bid = 46040
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,120}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升12%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46041) -> 
	#combat_buff_data{
		bid = 46041
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,131}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升13.1%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46042) -> 
	#combat_buff_data{
		bid = 46042
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,142}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升14.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46043) -> 
	#combat_buff_data{
		bid = 46043
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,153}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15.3%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46044) -> 
	#combat_buff_data{
		bid = 46044
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,164}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升16.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46045) -> 
	#combat_buff_data{
		bid = 46045
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,175}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升17.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46046) -> 
	#combat_buff_data{
		bid = 46046
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,186}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升18.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46047) -> 
	#combat_buff_data{
		bid = 46047
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,197}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升19.7%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46048) -> 
	#combat_buff_data{
		bid = 46048
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,208}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升20.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46049) -> 
	#combat_buff_data{
		bid = 46049
		,name = ?T("免伤提升")
		,group = 4600
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,220}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升22%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46050) -> 
	#combat_buff_data{
		bid = 46050
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,220},{dodge_magic,120}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46051) -> 
	#combat_buff_data{
		bid = 46051
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,229},{dodge_magic,131}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升11%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46052) -> 
	#combat_buff_data{
		bid = 46052
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,238},{dodge_magic,142}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升12%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46053) -> 
	#combat_buff_data{
		bid = 46053
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,247},{dodge_magic,153}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升13%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46054) -> 
	#combat_buff_data{
		bid = 46054
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,256},{dodge_magic,164}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升14%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46055) -> 
	#combat_buff_data{
		bid = 46055
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,265},{dodge_magic,175}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46056) -> 
	#combat_buff_data{
		bid = 46056
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,274},{dodge_magic,186}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升16%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46057) -> 
	#combat_buff_data{
		bid = 46057
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,283},{dodge_magic,197}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升17%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46058) -> 
	#combat_buff_data{
		bid = 46058
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,292},{dodge_magic,208}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升18%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46059) -> 
	#combat_buff_data{
		bid = 46059
		,name = ?T("免伤提升")
		,group = 4605
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,305},{dodge_magic,225}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升19%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46100) -> 
	#combat_buff_data{
		bid = 46100
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150},{dodge_magic,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%,效果抵抗提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46101) -> 
	#combat_buff_data{
		bid = 46101
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,164},{dodge_magic,105}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升16.4%,效果抵抗提升10.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46102) -> 
	#combat_buff_data{
		bid = 46102
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,178},{dodge_magic,110}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升17.8%,效果抵抗提升11%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46103) -> 
	#combat_buff_data{
		bid = 46103
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,192},{dodge_magic,115}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升19.2%,效果抵抗提升11.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46104) -> 
	#combat_buff_data{
		bid = 46104
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,206},{dodge_magic,120}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升20.6%,效果抵抗提升12%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46105) -> 
	#combat_buff_data{
		bid = 46105
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,220},{dodge_magic,125}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升22%,效果抵抗提升12.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46106) -> 
	#combat_buff_data{
		bid = 46106
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,234},{dodge_magic,130}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升23.4%,效果抵抗提升13%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46107) -> 
	#combat_buff_data{
		bid = 46107
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,248},{dodge_magic,135}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升24.8%,效果抵抗提升13.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46108) -> 
	#combat_buff_data{
		bid = 46108
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,262},{dodge_magic,140}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升26.2%,效果抵抗提升14%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46109) -> 
	#combat_buff_data{
		bid = 46109
		,name = ?T("免伤提升")
		,group = 4610
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,280},{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升28%,效果抵抗提升15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46110) -> 
	#combat_buff_data{
		bid = 46110
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46111) -> 
	#combat_buff_data{
		bid = 46111
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 218}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升21.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46112) -> 
	#combat_buff_data{
		bid = 46112
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 236}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升23.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46113) -> 
	#combat_buff_data{
		bid = 46113
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 254}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升25.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46114) -> 
	#combat_buff_data{
		bid = 46114
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 272}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升27.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46115) -> 
	#combat_buff_data{
		bid = 46115
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 290}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升29%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46116) -> 
	#combat_buff_data{
		bid = 46116
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 308}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升30.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46117) -> 
	#combat_buff_data{
		bid = 46117
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 326}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升32.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46118) -> 
	#combat_buff_data{
		bid = 46118
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 344}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升34.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46119) -> 
	#combat_buff_data{
		bid = 46119
		,name = ?T("免伤提升")
		,group = 4611
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res, 362}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升36.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46120) -> 
	#combat_buff_data{
		bid = 46120
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46121) -> 
	#combat_buff_data{
		bid = 46121
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,162}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升16.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46122) -> 
	#combat_buff_data{
		bid = 46122
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,174}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升17.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46123) -> 
	#combat_buff_data{
		bid = 46123
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,186}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升18.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46124) -> 
	#combat_buff_data{
		bid = 46124
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,198}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升19.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46125) -> 
	#combat_buff_data{
		bid = 46125
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,210}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升21%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46126) -> 
	#combat_buff_data{
		bid = 46126
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,222}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升22.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46127) -> 
	#combat_buff_data{
		bid = 46127
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,234}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升23.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46128) -> 
	#combat_buff_data{
		bid = 46128
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,246}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升24.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(46129) -> 
	#combat_buff_data{
		bid = 46129
		,name = ?T("免伤提升")
		,group = 4612
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,258}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升25.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(47000) -> 
	#combat_buff_data{
		bid = 47000
		,name = ?T("免伤提升")
		,group = 4700
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,800}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升80%")
		,is_show = true
		,dot_type = 0
	};
get_buff(47001) -> 
	#combat_buff_data{
		bid = 47001
		,name = ?T("免伤提升")
		,group = 4700
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免伤提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(48000) -> 
	#combat_buff_data{
		bid = 48000
		,name = ?T("命中提升")
		,group = 4800
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_magic, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("控制命中提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49000) -> 
	#combat_buff_data{
		bid = 49000
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49001) -> 
	#combat_buff_data{
		bid = 49001
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 109}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升10.9%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49002) -> 
	#combat_buff_data{
		bid = 49002
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 118}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升11.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49003) -> 
	#combat_buff_data{
		bid = 49003
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 127}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升12.7%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49004) -> 
	#combat_buff_data{
		bid = 49004
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 136}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升13.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49005) -> 
	#combat_buff_data{
		bid = 49005
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 145}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升14.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49006) -> 
	#combat_buff_data{
		bid = 49006
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 154}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升15.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49007) -> 
	#combat_buff_data{
		bid = 49007
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 163}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升16.3%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49008) -> 
	#combat_buff_data{
		bid = 49008
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 172}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升17.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49009) -> 
	#combat_buff_data{
		bid = 49009
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic, 181}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升18.1%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49010) -> 
	#combat_buff_data{
		bid = 49010
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,100}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49011) -> 
	#combat_buff_data{
		bid = 49011
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,125}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升12.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49012) -> 
	#combat_buff_data{
		bid = 49012
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,180}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升18%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49020) -> 
	#combat_buff_data{
		bid = 49020
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升18%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49021) -> 
	#combat_buff_data{
		bid = 49021
		,name = ?T("抵抗提升")
		,group = 4900
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,150}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗提升15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(49030) -> 
	#combat_buff_data{
		bid = 49030
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-85}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49031) -> 
	#combat_buff_data{
		bid = 49031
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-92}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49032) -> 
	#combat_buff_data{
		bid = 49032
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-99}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49033) -> 
	#combat_buff_data{
		bid = 49033
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-106}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49034) -> 
	#combat_buff_data{
		bid = 49034
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-113}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49035) -> 
	#combat_buff_data{
		bid = 49035
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-120}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49036) -> 
	#combat_buff_data{
		bid = 49036
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-127}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49037) -> 
	#combat_buff_data{
		bid = 49037
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-134}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49038) -> 
	#combat_buff_data{
		bid = 49038
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-141}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(49039) -> 
	#combat_buff_data{
		bid = 49039
		,name = ?T("抵抗降低")
		,group = 4903
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("效果抵抗降低")
		,is_show = true
		,dot_type = 0
	};
get_buff(50000) -> 
	#combat_buff_data{
		bid = 50000
		,name = ?T("无敌")
		,group = 5000
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = invincible
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("不受任何伤害")
		,is_show = true
		,dot_type = 0
	};
get_buff(50010) -> 
	#combat_buff_data{
		bid = 50010
		,name = ?T("蓄力")
		,group = 5001
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,is_show = true
		,dot_type = 0
	};
get_buff(50020) -> 
	#combat_buff_data{
		bid = 50020
		,name = ?T("惩戒之力")
		,group = 5002
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 6
		,buff_result_type = normal_skill
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{skill_id,249401}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("转化为惩戒技能")
		,is_show = true
		,dot_type = 0
	};
get_buff(50100) -> 
	#combat_buff_data{
		bid = 50100
		,name = ?T("保命")
		,group = 5010
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 5
		,buff_result_type = no_dead
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("受到致死攻击时保留1点气血")
		,is_show = true
		,dot_type = 0
	};
get_buff(50110) -> 
	#combat_buff_data{
		bid = 50110
		,name = ?T("援护")
		,group = 5011
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 300},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("援护，保护受到伤害的队友")
		,is_show = true
		,dot_type = 0
	};
get_buff(50120) -> 
	#combat_buff_data{
		bid = 50120
		,name = ?T("援护")
		,group = 5011
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = aid
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hurt_dec, 500},{self_hurt, 1000},{fetch_buff, false}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("援护，保护受到伤害的队友")
		,is_show = true
		,dot_type = 0
	};
get_buff(50200) -> 
	#combat_buff_data{
		bid = 50200
		,name = ?T("反击")
		,group = 5020
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_attack
		,clean_next_wave = 0
		,probability = 1000
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("受到攻击时以普攻反击")
		,is_show = true
		,dot_type = 0
	};
get_buff(50210) -> 
	#combat_buff_data{
		bid = 50210
		,name = ?T("免伤提升")
		,group = 5021
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{res,200},{dodge_magic, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("免伤提升20%,抗控提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50220) -> 
	#combat_buff_data{
		bid = 50220
		,name = ?T("吸血")
		,group = 5022
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 3
		,buff_result_type = passive_skill
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [500001]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("增加50%吸血的Buff")
		,is_show = true
		,dot_type = 0
	};
get_buff(50300) -> 
	#combat_buff_data{
		bid = 50300
		,name = ?T("反伤")
		,group = 5030
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = anti_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{per, 300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("反弹30%伤害")
		,is_show = true
		,dot_type = 0
	};
get_buff(50400) -> 
	#combat_buff_data{
		bid = 50400
		,name = ?T("免疫")
		,group = 5040
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = immune
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [2,3,4,5,6]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("免疫所有控制和负面效果")
		,is_show = true
		,dot_type = 0
	};
get_buff(50500) -> 
	#combat_buff_data{
		bid = 50500
		,name = ?T("持续回复")
		,group = 5050
		,join_type = to_join
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 100}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("持续回血每回合回复10%最大气血")
		,is_show = true
		,dot_type = 0
	};
get_buff(50600) -> 
	#combat_buff_data{
		bid = 50600
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,100}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限10%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50601) -> 
	#combat_buff_data{
		bid = 50601
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,108}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限10.8%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50602) -> 
	#combat_buff_data{
		bid = 50602
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,116}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限11.6%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50603) -> 
	#combat_buff_data{
		bid = 50603
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,124}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限12.4%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50604) -> 
	#combat_buff_data{
		bid = 50604
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,132}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限13.2%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50605) -> 
	#combat_buff_data{
		bid = 50605
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,140}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限14%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50606) -> 
	#combat_buff_data{
		bid = 50606
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,148}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限14.8%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50607) -> 
	#combat_buff_data{
		bid = 50607
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,156}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限15.6%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50608) -> 
	#combat_buff_data{
		bid = 50608
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,164}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限16.4%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50609) -> 
	#combat_buff_data{
		bid = 50609
		,name = ?T("护盾")
		,group = 5060
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,175}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限17.5%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50610) -> 
	#combat_buff_data{
		bid = 50610
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,72}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限7.2%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50611) -> 
	#combat_buff_data{
		bid = 50611
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,78}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限7.8%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50612) -> 
	#combat_buff_data{
		bid = 50612
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,84}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限8.4%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50613) -> 
	#combat_buff_data{
		bid = 50613
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,90}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限9%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50614) -> 
	#combat_buff_data{
		bid = 50614
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,96}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限9.6%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50615) -> 
	#combat_buff_data{
		bid = 50615
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,102}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限10.2%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50616) -> 
	#combat_buff_data{
		bid = 50616
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,108}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限10.8%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50617) -> 
	#combat_buff_data{
		bid = 50617
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,114}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限11.4%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50618) -> 
	#combat_buff_data{
		bid = 50618
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,120}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限12%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50619) -> 
	#combat_buff_data{
		bid = 50619
		,name = ?T("护盾")
		,group = 5061
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,128}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限12.8%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50620) -> 
	#combat_buff_data{
		bid = 50620
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,60}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限6%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50621) -> 
	#combat_buff_data{
		bid = 50621
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,67}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限6.7%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50622) -> 
	#combat_buff_data{
		bid = 50622
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,74}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限7.4%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50623) -> 
	#combat_buff_data{
		bid = 50623
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,81}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限8.1%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50624) -> 
	#combat_buff_data{
		bid = 50624
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,88}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限8.8%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50625) -> 
	#combat_buff_data{
		bid = 50625
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,95}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限9.5%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50626) -> 
	#combat_buff_data{
		bid = 50626
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,102}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限10.2%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50627) -> 
	#combat_buff_data{
		bid = 50627
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,109}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限10.9%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50628) -> 
	#combat_buff_data{
		bid = 50628
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,116}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限11.6%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50629) -> 
	#combat_buff_data{
		bid = 50629
		,name = ?T("护盾")
		,group = 5062
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,125}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限12.5%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50630) -> 
	#combat_buff_data{
		bid = 50630
		,name = ?T("护盾")
		,group = 5063
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,90}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限9%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50631) -> 
	#combat_buff_data{
		bid = 50631
		,name = ?T("护盾")
		,group = 5063
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,113}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限11.3%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50632) -> 
	#combat_buff_data{
		bid = 50632
		,name = ?T("护盾")
		,group = 5063
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,156}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限15.6%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50640) -> 
	#combat_buff_data{
		bid = 50640
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50641) -> 
	#combat_buff_data{
		bid = 50641
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50642) -> 
	#combat_buff_data{
		bid = 50642
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50643) -> 
	#combat_buff_data{
		bid = 50643
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50644) -> 
	#combat_buff_data{
		bid = 50644
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50645) -> 
	#combat_buff_data{
		bid = 50645
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50646) -> 
	#combat_buff_data{
		bid = 50646
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50647) -> 
	#combat_buff_data{
		bid = 50647
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50648) -> 
	#combat_buff_data{
		bid = 50648
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50649) -> 
	#combat_buff_data{
		bid = 50649
		,name = ?T("护盾")
		,group = 5064
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield,[{last_hurt, 150}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收伤害量的50%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50800) -> 
	#combat_buff_data{
		bid = 50800
		,name = ?T("禁制之盾")
		,group = 5080
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = count_invincible
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{hit_count,4}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("无敌，受到5次攻击后消失")
		,is_show = true
		,dot_type = 0
	};
get_buff(50810) -> 
	#combat_buff_data{
		bid = 50810
		,name = ?T("护盾")
		,group = 5081
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 4
		,buff_result_type = add_shield
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_shield, [{hp_max,300}]}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("吸收施法者生命上限30%伤害的护盾")
		,is_show = true
		,dot_type = 0
	};
get_buff(50900) -> 
	#combat_buff_data{
		bid = 50900
		,name = ?T("躲避提升")
		,group = 5090
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50910) -> 
	#combat_buff_data{
		bid = 50910
		,name = ?T("躲避提升")
		,group = 5091
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 1
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50920) -> 
	#combat_buff_data{
		bid = 50920
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,200}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50921) -> 
	#combat_buff_data{
		bid = 50921
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,220}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升22%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50922) -> 
	#combat_buff_data{
		bid = 50922
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,240}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升24%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50923) -> 
	#combat_buff_data{
		bid = 50923
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,260}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升26%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50924) -> 
	#combat_buff_data{
		bid = 50924
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,280}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升28%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50925) -> 
	#combat_buff_data{
		bid = 50925
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,300}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升30%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50926) -> 
	#combat_buff_data{
		bid = 50926
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,320}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升32%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50927) -> 
	#combat_buff_data{
		bid = 50927
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,340}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升34%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50928) -> 
	#combat_buff_data{
		bid = 50928
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,360}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升36%")
		,is_show = true
		,dot_type = 0
	};
get_buff(50929) -> 
	#combat_buff_data{
		bid = 50929
		,name = ?T("躲避提升")
		,group = 5092
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,400}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("躲避提升40%")
		,is_show = true
		,dot_type = 0
	};
get_buff(51000) -> 
	#combat_buff_data{
		bid = 51000
		,name = ?T("持续回复")
		,group = 5100
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {actor_max_hp_per, 50}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("持续回血每回合回复5%最大气血")
		,is_show = true
		,dot_type = 0
	};
get_buff(51010) -> 
	#combat_buff_data{
		bid = 51010
		,name = ?T("持续回复")
		,group = 5101
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 80}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("持续回血每回合回复8%关联凯兰崔尔攻击的生命值，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(51011) -> 
	#combat_buff_data{
		bid = 51011
		,name = ?T("持续回复")
		,group = 5101
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 100}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位，每回合回复施法者10%攻击的生命值，持续2回合")
		,is_show = true
		,group_pro = 100
		,dot_type = 0
	};
get_buff(51012) -> 
	#combat_buff_data{
		bid = 51012
		,name = ?T("持续回复")
		,group = 5101
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 150}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位，每回合回复施法者15%攻击的生命值，持续2回合")
		,is_show = true
		,group_pro = 150
		,dot_type = 0
	};
get_buff(51013) -> 
	#combat_buff_data{
		bid = 51013
		,name = ?T("持续回复")
		,group = 5101
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 200}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位，每回合回复施法者20%攻击的生命值，持续2回合")
		,is_show = true
		,group_pro = 200
		,dot_type = 0
	};
get_buff(51014) -> 
	#combat_buff_data{
		bid = 51014
		,name = ?T("持续回复")
		,group = 5101
		,join_type = use_by_pro
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = continue_hurt
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{add_hp, {atk, 200}}]
		,positive_or_negative = positive
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位，每回合回复施法者20%攻击的生命值，持续2回合")
		,is_show = true
		,group_pro = 201
		,dot_type = 0
	};
get_buff(51100) -> 
	#combat_buff_data{
		bid = 51100
		,name = ?T("破甲")
		,group = 5110
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -100},{def_s_per,-100}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少10%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(51101) -> 
	#combat_buff_data{
		bid = 51101
		,name = ?T("破甲")
		,group = 5110
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -120},{def_s_per,-120}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少12%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(51102) -> 
	#combat_buff_data{
		bid = 51102
		,name = ?T("破甲")
		,group = 5110
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_p_per, -180},{def_s_per,-180}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("携带该状态的单位防御减少18%，持续2回合")
		,is_show = true
		,dot_type = 0
	};
get_buff(52000) -> 
	#combat_buff_data{
		bid = 52000
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-180}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低18%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52001) -> 
	#combat_buff_data{
		bid = 52001
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-196}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低19.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52002) -> 
	#combat_buff_data{
		bid = 52002
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-212}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低21.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52003) -> 
	#combat_buff_data{
		bid = 52003
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-228}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低22.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52004) -> 
	#combat_buff_data{
		bid = 52004
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-244}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低24.4%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52005) -> 
	#combat_buff_data{
		bid = 52005
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-260}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低26%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52006) -> 
	#combat_buff_data{
		bid = 52006
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-276}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低27.6%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52007) -> 
	#combat_buff_data{
		bid = 52007
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-292}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低29.2%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52008) -> 
	#combat_buff_data{
		bid = 52008
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-308}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低30.8%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52009) -> 
	#combat_buff_data{
		bid = 52009
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-325}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低32.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52010) -> 
	#combat_buff_data{
		bid = 52010
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-150}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低15%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52011) -> 
	#combat_buff_data{
		bid = 52011
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-165}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低16.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52012) -> 
	#combat_buff_data{
		bid = 52012
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-180}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低18%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52013) -> 
	#combat_buff_data{
		bid = 52013
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-195}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低19.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52014) -> 
	#combat_buff_data{
		bid = 52014
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-210}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低21%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52015) -> 
	#combat_buff_data{
		bid = 52015
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-225}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低22.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52016) -> 
	#combat_buff_data{
		bid = 52016
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-240}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低24%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52017) -> 
	#combat_buff_data{
		bid = 52017
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-255}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低25.5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52018) -> 
	#combat_buff_data{
		bid = 52018
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-270}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低27%")
		,is_show = true
		,dot_type = 0
	};
get_buff(52019) -> 
	#combat_buff_data{
		bid = 52019
		,name = ?T("减攻")
		,group = 5200
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,-293}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("攻击降低29.3%")
		,is_show = true
		,dot_type = 0
	};
get_buff(53000) -> 
	#combat_buff_data{
		bid = 53000
		,name = ?T("暴击降低")
		,group = 5300
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("暴击降低20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(53100) -> 
	#combat_buff_data{
		bid = 53100
		,name = ?T("法防降低")
		,group = 5310
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 2
		,buff_result_type = change_attr
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, -200}]
		,positive_or_negative = negative
		,can_reduce = can_reduce
		,desc = ?T("法防降低20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60000) -> 
	#combat_buff_data{
		bid = 60000
		,name = ?T("攻击提升")
		,group = 6000
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体攻击提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60010) -> 
	#combat_buff_data{
		bid = 60010
		,name = ?T("暴击提升")
		,group = 6001
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_rate, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体暴击提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60020) -> 
	#combat_buff_data{
		bid = 60020
		,name = ?T("暴伤提升")
		,group = 6002
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{crit_ratio, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体暴击伤害提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60030) -> 
	#combat_buff_data{
		bid = 60030
		,name = ?T("防御提升")
		,group = 6003
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{def_s_per, 100},{def_p_per, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体防御提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60040) -> 
	#combat_buff_data{
		bid = 60040
		,name = ?T("抗暴提升")
		,group = 6004
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{tenacity, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体抗暴提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60050) -> 
	#combat_buff_data{
		bid = 60050
		,name = ?T("抵抗提升")
		,group = 6005
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_magic,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体效果抵抗提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60060) -> 
	#combat_buff_data{
		bid = 60060
		,name = ?T("被治疗提升")
		,group = 6006
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{be_cure, 100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体被治疗效果提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60090) -> 
	#combat_buff_data{
		bid = 60090
		,name = ?T("速度提升")
		,group = 6009
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{speed_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体速度提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60100) -> 
	#combat_buff_data{
		bid = 60100
		,name = ?T("闪躲提升")
		,group = 6010
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 50
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,50}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体闪躲提升5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60211) -> 
	#combat_buff_data{
		bid = 60211
		,name = ?T("攻击提升")
		,group = 6021
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,30}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体攻击提升3%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60212) -> 
	#combat_buff_data{
		bid = 60212
		,name = ?T("攻击提升")
		,group = 6021
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,50}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体攻击提升5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60213) -> 
	#combat_buff_data{
		bid = 60213
		,name = ?T("攻击提升")
		,group = 6021
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,70}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体攻击提升7%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60214) -> 
	#combat_buff_data{
		bid = 60214
		,name = ?T("攻击提升")
		,group = 6021
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,90}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体攻击提升9%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60215) -> 
	#combat_buff_data{
		bid = 60215
		,name = ?T("攻击提升")
		,group = 6021
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{atk_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体攻击提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60221) -> 
	#combat_buff_data{
		bid = 60221
		,name = ?T("防御提升")
		,group = 6022
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{def_per,30}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体防御提升3%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60222) -> 
	#combat_buff_data{
		bid = 60222
		,name = ?T("防御提升")
		,group = 6022
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{def_per,50}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体防御提升5%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60223) -> 
	#combat_buff_data{
		bid = 60223
		,name = ?T("防御提升")
		,group = 6022
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{def_per,70}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体防御提升7%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60224) -> 
	#combat_buff_data{
		bid = 60224
		,name = ?T("防御提升")
		,group = 6022
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{def_per,90}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体防御提升9%")
		,is_show = true
		,dot_type = 0
	};
get_buff(60225) -> 
	#combat_buff_data{
		bid = 60225
		,name = ?T("防御提升")
		,group = 6022
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 99
		,probability = 1000
		,buff_result = [{def_per,100}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("全体防御提升10%")
		,is_show = true
		,dot_type = 0
	};
get_buff(90000) -> 
	#combat_buff_data{
		bid = 90000
		,name = ?T("闪避")
		,group = 9000
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{dodge_rate,350}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("闪避提高35%")
		,is_show = true
		,dot_type = 0
	};
get_buff(90010) -> 
	#combat_buff_data{
		bid = 90010
		,name = ?T("攻击提升")
		,group = 9001
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 1000}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升100%")
		,is_show = true
		,dot_type = 0
	};
get_buff(90020) -> 
	#combat_buff_data{
		bid = 90020
		,name = ?T("攻击提升")
		,group = 9002
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk_per, 200}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("攻击提升20%")
		,is_show = true
		,dot_type = 0
	};
get_buff(95001) -> 
	#combat_buff_data{
		bid = 95001
		,name = ?T("持续负面伤害")
		,group = 9500
		,join_type = to_replace
		,lev = 1
		,join_num = 1
		,duration = 99
		,buff_result_type = change_attr
		,clean_when_dead = false
		,clean_next_wave = 0
		,probability = 1000
		,buff_result = [{atk, 1}]
		,positive_or_negative = positive
		,can_reduce = can_not_reduce
		,desc = ?T("包括灼烧、烈焰灼烧、流血、中毒、诅咒&诅咒引爆、风刃之绕、风刃法阵")
		,is_show = true
		,dot_type = 0
	};
get_buff(_Info)-> ?DATA_ERR("get_buff_data_not_exist===>~w", [_Info]), undefined.

get_buff_pro(10101) -> 101;
get_buff_pro(10102) -> 102;
get_buff_pro(10103) -> 103;
get_buff_pro(10111) -> 111;
get_buff_pro(10112) -> 112;
get_buff_pro(10121) -> 151;
get_buff_pro(10122) -> 201;
get_buff_pro(10123) -> 251;
get_buff_pro(10131) -> 150;
get_buff_pro(10132) -> 200;
get_buff_pro(10133) -> 250;
get_buff_pro(10141) -> 101;
get_buff_pro(10151) -> 150;
get_buff_pro(10152) -> 200;
get_buff_pro(10153) -> 250;
get_buff_pro(10154) -> 250;
get_buff_pro(10155) -> 250;
get_buff_pro(10161) -> 100;
get_buff_pro(10162) -> 150;
get_buff_pro(10163) -> 200;
get_buff_pro(10171) -> 30;
get_buff_pro(10172) -> 60;
get_buff_pro(10173) -> 100;
get_buff_pro(10200) -> 151;
get_buff_pro(10201) -> 201;
get_buff_pro(10202) -> 251;
get_buff_pro(10203) -> 300;
get_buff_pro(10204) -> 100;
get_buff_pro(10211) -> 200;
get_buff_pro(10212) -> 250;
get_buff_pro(10230) -> 150;
get_buff_pro(10231) -> 200;
get_buff_pro(10232) -> 250;
get_buff_pro(10235) -> 251;
get_buff_pro(10250) -> 20;
get_buff_pro(10251) -> 21;
get_buff_pro(10252) -> 22;
get_buff_pro(10253) -> 23;
get_buff_pro(10254) -> 24;
get_buff_pro(10255) -> 25;
get_buff_pro(10256) -> 26;
get_buff_pro(10257) -> 27;
get_buff_pro(10258) -> 28;
get_buff_pro(10259) -> 30;
get_buff_pro(10261) -> 30;
get_buff_pro(10262) -> 30;
get_buff_pro(10263) -> 30;
get_buff_pro(10401) -> 150;
get_buff_pro(10402) -> 200;
get_buff_pro(10403) -> 300;
get_buff_pro(10404) -> 100;
get_buff_pro(10405) -> 130;
get_buff_pro(10406) -> 160;
get_buff_pro(10407) -> 190;
get_buff_pro(10408) -> 220;
get_buff_pro(10409) -> 250;
get_buff_pro(10410) -> 250;
get_buff_pro(10411) -> 210;
get_buff_pro(10412) -> 200;
get_buff_pro(10413) -> 300;
get_buff_pro(10414) -> 100;
get_buff_pro(10431) -> 150;
get_buff_pro(10432) -> 200;
get_buff_pro(10441) -> 100;
get_buff_pro(10442) -> 200;
get_buff_pro(10443) -> 300;
get_buff_pro(10444) -> 400;
get_buff_pro(10445) -> 500;
get_buff_pro(10451) -> 150;
get_buff_pro(10505) -> 200;
get_buff_pro(10506) -> 201;
get_buff_pro(10511) -> 300;
get_buff_pro(10521) -> 300;
get_buff_pro(10531) -> 150;
get_buff_pro(10532) -> 200;
get_buff_pro(10533) -> 300;
get_buff_pro(10741) -> 100;
get_buff_pro(10742) -> 200;
get_buff_pro(10743) -> 300;
get_buff_pro(10744) -> 400;
get_buff_pro(10745) -> 500;
get_buff_pro(10801) -> 150;
get_buff_pro(10802) -> 200;
get_buff_pro(10803) -> 250;
get_buff_pro(10804) -> 300;
get_buff_pro(10805) -> 400;
get_buff_pro(10806) -> 50;
get_buff_pro(10807) -> 100;
get_buff_pro(10808) -> 49;
get_buff_pro(10809) -> 99;
get_buff_pro(10811) -> 100;
get_buff_pro(10812) -> 200;
get_buff_pro(10820) -> 151;
get_buff_pro(10821) -> 150;
get_buff_pro(10831) -> 150;
get_buff_pro(10841) -> 150;
get_buff_pro(10843) -> 250;
get_buff_pro(10851) -> 200;
get_buff_pro(10852) -> 250;
get_buff_pro(10853) -> 300;
get_buff_pro(10861) -> 200;
get_buff_pro(10862) -> 151;
get_buff_pro(10871) -> 50;
get_buff_pro(10872) -> 100;
get_buff_pro(10873) -> 150;
get_buff_pro(10881) -> 150;
get_buff_pro(10882) -> 200;
get_buff_pro(10883) -> 250;
get_buff_pro(10891) -> 70;
get_buff_pro(10892) -> 90;
get_buff_pro(10893) -> 120;
get_buff_pro(10901) -> 100;
get_buff_pro(10902) -> 150;
get_buff_pro(10903) -> 200;
get_buff_pro(10904) -> 250;
get_buff_pro(10905) -> 50;
get_buff_pro(10906) -> 150;
get_buff_pro(10911) -> 100;
get_buff_pro(10912) -> 150;
get_buff_pro(10921) -> 100;
get_buff_pro(10922) -> 150;
get_buff_pro(10931) -> 50;
get_buff_pro(10932) -> 100;
get_buff_pro(10933) -> 150;
get_buff_pro(10991) -> 50;
get_buff_pro(10992) -> 70;
get_buff_pro(10993) -> 90;
get_buff_pro(10994) -> 110;
get_buff_pro(10995) -> 130;
get_buff_pro(11001) -> 100;
get_buff_pro(11002) -> 150;
get_buff_pro(11005) -> 150;
get_buff_pro(11203) -> 300;
get_buff_pro(11511) -> 100;
get_buff_pro(11512) -> 120;
get_buff_pro(11513) -> 150;
get_buff_pro(12001) -> 1500;
get_buff_pro(12002) -> 1700;
get_buff_pro(12003) -> 1700;
get_buff_pro(12101) -> 2000;
get_buff_pro(12011) -> 2001;
get_buff_pro(12012) -> 2002;
get_buff_pro(12013) -> 2003;
get_buff_pro(12014) -> 2004;
get_buff_pro(12015) -> 2005;
get_buff_pro(12016) -> 2006;
get_buff_pro(12017) -> 2007;
get_buff_pro(12018) -> 2008;
get_buff_pro(12051) -> 2001;
get_buff_pro(12052) -> 2002;
get_buff_pro(12053) -> 2003;
get_buff_pro(12054) -> 2004;
get_buff_pro(12055) -> 2005;
get_buff_pro(12056) -> 2006;
get_buff_pro(12057) -> 2007;
get_buff_pro(12058) -> 2008;
get_buff_pro(12102) -> 2000;
get_buff_pro(12103) -> 2000;
get_buff_pro(12104) -> 2000;
get_buff_pro(12201) -> 400;
get_buff_pro(12202) -> 500;
get_buff_pro(12203) -> 600;
get_buff_pro(12301) -> 5000;
get_buff_pro(12302) -> 6000;
get_buff_pro(12303) -> 7000;
get_buff_pro(12401) -> 1501;
get_buff_pro(12402) -> 1501;
get_buff_pro(12403) -> 1501;
get_buff_pro(12404) -> 1501;
get_buff_pro(12601) -> 7000;
get_buff_pro(12602) -> 8000;
get_buff_pro(12603) -> 9000;
get_buff_pro(12750) -> 200;
get_buff_pro(12751) -> 210;
get_buff_pro(12752) -> 220;
get_buff_pro(12753) -> 230;
get_buff_pro(12754) -> 240;
get_buff_pro(12755) -> 250;
get_buff_pro(12756) -> 260;
get_buff_pro(12757) -> 270;
get_buff_pro(12758) -> 280;
get_buff_pro(12759) -> 300;
get_buff_pro(12801) -> 200;
get_buff_pro(12802) -> 200;
get_buff_pro(12803) -> 300;
get_buff_pro(12851) -> 300;
get_buff_pro(12852) -> 400;
get_buff_pro(13101) -> 100;
get_buff_pro(13201) -> 50;
get_buff_pro(13202) -> 80;
get_buff_pro(13203) -> 100;
get_buff_pro(15501) -> 100;
get_buff_pro(15502) -> 150;
get_buff_pro(15503) -> 200;
get_buff_pro(16101) -> 100;
get_buff_pro(16102) -> 100;
get_buff_pro(16103) -> 100;
get_buff_pro(16201) -> 150;
get_buff_pro(16202) -> 200;
get_buff_pro(16203) -> 250;
get_buff_pro(16204) -> 250;
get_buff_pro(16301) -> 100;
get_buff_pro(16401) -> 100;
get_buff_pro(16402) -> 100;
get_buff_pro(16403) -> 100;
get_buff_pro(16501) -> 100;
get_buff_pro(16502) -> 100;
get_buff_pro(16503) -> 100;
get_buff_pro(16511) -> 100;
get_buff_pro(16512) -> 100;
get_buff_pro(16513) -> 100;
get_buff_pro(16599) -> 100;
get_buff_pro(16601) -> 100;
get_buff_pro(16701) -> 100;
get_buff_pro(16702) -> 100;
get_buff_pro(16703) -> 100;
get_buff_pro(16704) -> 100;
get_buff_pro(16705) -> 100;
get_buff_pro(16801) -> 100;
get_buff_pro(16901) -> 100;
get_buff_pro(16902) -> 100;
get_buff_pro(16903) -> 100;
get_buff_pro(19501) -> 100;
get_buff_pro(19502) -> 200;
get_buff_pro(19503) -> 300;
get_buff_pro(70902) -> 200;
get_buff_pro(70903) -> 100;
get_buff_pro(70904) -> 50;
get_buff_pro(20101) -> 100;
get_buff_pro(20201) -> 100;
get_buff_pro(20301) -> 201;
get_buff_pro(20302) -> 202;
get_buff_pro(20303) -> 203;
get_buff_pro(20304) -> 204;
get_buff_pro(20305) -> 205;
get_buff_pro(20306) -> 206;
get_buff_pro(20307) -> 207;
get_buff_pro(20308) -> 208;
get_buff_pro(20401) -> 200;
get_buff_pro(20402) -> 250;
get_buff_pro(20403) -> 330;
get_buff_pro(20404) -> 400;
get_buff_pro(20501) -> 100;
get_buff_pro(20502) -> 150;
get_buff_pro(20503) -> 200;
get_buff_pro(20504) -> 250;
get_buff_pro(20601) -> 100;
get_buff_pro(20602) -> 200;
get_buff_pro(20603) -> 300;
get_buff_pro(20699) -> 200;
get_buff_pro(20701) -> 400;
get_buff_pro(20702) -> 100;
get_buff_pro(20703) -> 200;
get_buff_pro(20704) -> 300;
get_buff_pro(20801) -> 250;
get_buff_pro(20802) -> 300;
get_buff_pro(20803) -> 400;
get_buff_pro(20804) -> 500;
get_buff_pro(20805) -> 300;
get_buff_pro(20806) -> 400;
get_buff_pro(20807) -> 500;
get_buff_pro(20901) -> 100;
get_buff_pro(21201) -> 150;
get_buff_pro(21202) -> 200;
get_buff_pro(21203) -> 250;
get_buff_pro(21204) -> 300;
get_buff_pro(21601) -> 200;
get_buff_pro(21602) -> 300;
get_buff_pro(21501) -> 200;
get_buff_pro(21502) -> 200;
get_buff_pro(21503) -> 100;
get_buff_pro(21801) -> 100;
get_buff_pro(21802) -> 200;
get_buff_pro(21803) -> 300;
get_buff_pro(21804) -> 400;
get_buff_pro(21890) -> 1000;
get_buff_pro(21891) -> 999;
get_buff_pro(21895) -> 10001;
get_buff_pro(22101) -> 100;
get_buff_pro(22102) -> 200;
get_buff_pro(22103) -> 300;
get_buff_pro(22104) -> 400;
get_buff_pro(22106) -> 300;
get_buff_pro(22111) -> 100;
get_buff_pro(22602) -> 400;
get_buff_pro(23001) -> 100;
get_buff_pro(23002) -> 150;
get_buff_pro(23003) -> 80;
get_buff_pro(23004) -> 50;
get_buff_pro(23011) -> 50;
get_buff_pro(23101) -> 100;
get_buff_pro(23102) -> 150;
get_buff_pro(23103) -> 200;
get_buff_pro(23201) -> 100;
get_buff_pro(23202) -> 150;
get_buff_pro(23203) -> 200;
get_buff_pro(23204) -> 250;
get_buff_pro(23205) -> 300;
get_buff_pro(23206) -> 200;
get_buff_pro(23207) -> 300;
get_buff_pro(23211) -> 150;
get_buff_pro(23212) -> 150;
get_buff_pro(23213) -> 150;
get_buff_pro(23214) -> 150;
get_buff_pro(23215) -> 150;
get_buff_pro(23220) -> 100;
get_buff_pro(23221) -> 120;
get_buff_pro(23222) -> 140;
get_buff_pro(23223) -> 160;
get_buff_pro(23224) -> 180;
get_buff_pro(23225) -> 200;
get_buff_pro(23226) -> 220;
get_buff_pro(23227) -> 240;
get_buff_pro(23228) -> 260;
get_buff_pro(23229) -> 280;
get_buff_pro(23230) -> 300;
get_buff_pro(23231) -> 320;
get_buff_pro(23301) -> 100;
get_buff_pro(23302) -> 150;
get_buff_pro(23303) -> 200;
get_buff_pro(23304) -> 250;
get_buff_pro(23305) -> 300;
get_buff_pro(23311) -> 100;
get_buff_pro(23321) -> 100;
get_buff_pro(23322) -> 100;
get_buff_pro(23323) -> 100;
get_buff_pro(23324) -> 100;
get_buff_pro(23325) -> 100;
get_buff_pro(23401) -> 150;
get_buff_pro(23411) -> 80;
get_buff_pro(23412) -> 100;
get_buff_pro(23413) -> 150;
get_buff_pro(23501) -> 200;
get_buff_pro(23502) -> 50;
get_buff_pro(23503) -> 60;
get_buff_pro(23504) -> 70;
get_buff_pro(23505) -> 80;
get_buff_pro(23506) -> 90;
get_buff_pro(23507) -> 100;
get_buff_pro(23508) -> 110;
get_buff_pro(23509) -> 120;
get_buff_pro(23510) -> 130;
get_buff_pro(23511) -> 140;
get_buff_pro(23512) -> 150;
get_buff_pro(23513) -> 160;
get_buff_pro(28001) -> 200;
get_buff_pro(28002) -> 190;
get_buff_pro(28011) -> 190;
get_buff_pro(70101) -> 1000;
get_buff_pro(70201) -> 1000;
get_buff_pro(70301) -> 1000;
get_buff_pro(70401) -> 1000;
get_buff_pro(70501) -> 1000;
get_buff_pro(70601) -> 1000;
get_buff_pro(70701) -> 1000;
get_buff_pro(71001) -> 1000;
get_buff_pro(71101) -> 500;
get_buff_pro(71401) -> 500;
get_buff_pro(71501) -> 500;
get_buff_pro(100101) -> 1000;
get_buff_pro(100102) -> 1000;
get_buff_pro(100201) -> 1000;
get_buff_pro(100202) -> 1000;
get_buff_pro(100301) -> 1000;
get_buff_pro(100302) -> 1000;
get_buff_pro(101101) -> 1000;
get_buff_pro(102001) -> 1000;
get_buff_pro(110501) -> 300;
get_buff_pro(120101) -> 100;
get_buff_pro(111101) -> 100;
get_buff_pro(112101) -> 100;
get_buff_pro(113101) -> 100;
get_buff_pro(114101) -> 100;
get_buff_pro(115101) -> 100;
get_buff_pro(81801) -> 1000;
get_buff_pro(91201) -> 50;
get_buff_pro(91202) -> 100;
get_buff_pro(91203) -> 150;
get_buff_pro(91204) -> 200;
get_buff_pro(91301) -> 100;
get_buff_pro(91302) -> 200;
get_buff_pro(91303) -> 350;
get_buff_pro(92101) -> 50;
get_buff_pro(92102) -> 100;
get_buff_pro(92103) -> 150;
get_buff_pro(92104) -> 200;
get_buff_pro(92105) -> 250;
get_buff_pro(92106) -> 300;
get_buff_pro(32100) -> 300;
get_buff_pro(32101) -> 40;
get_buff_pro(32103) -> 120;
get_buff_pro(32104) -> 300;
get_buff_pro(32105) -> 500;
get_buff_pro(32107) -> 250;
get_buff_pro(32102) -> 100;
get_buff_pro(32106) -> 190;
get_buff_pro(32108) -> 320;
get_buff_pro(51011) -> 100;
get_buff_pro(51012) -> 150;
get_buff_pro(51013) -> 200;
get_buff_pro(51014) -> 201;
get_buff_pro(_Info)-> ?DATA_ERR("get_buff_pro_data_not_exist===>~w", [_Info]), undefined.

