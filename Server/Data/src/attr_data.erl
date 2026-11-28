%%----------------------------------------------------
%% 此文件由数据工具生成 attr_data.xml
%% attr配置数据
%%----------------------------------------------------
-module(attr_data).
-export([
	do_sub_list/4,
	do_sub/4,
	do_sub1/4,
	get_attr_val/2,
	add_attr_val/3,
	attr2per/1,
	attr2atom_kv/1,
	mix_attr_and_attr/2,
	mix_attr_and_ratio/2,
	attr_ratio/1,
	attr_round/1,
	attr_uround/1,
	attr_atom2power/1,
	attr_atom2partner_power/1,
	attr_atom2id/1,
	attr_atom2name/1,
	base_power/1,
	partner_base_power/1,
	print_attr/1,
	atom_to_int/1,
	int_to_atom/1,
	attr_addition/2,
	all_attr/0
]).
-include("common.hrl").
-include("attr.hrl").

do_sub_list([], _AType, _RType, AC) -> {ok, AC};
do_sub_list([H | T], AType, RType, AC) ->
	 {ok, AC1} = do_sub(H, AType, RType, AC), 
	 do_sub_list(T, AType, RType, AC1);
do_sub_list(Sub, _AType, _RType, AC) ->
    ?ERR("do sub list error ~w,~w", [Sub, util:get_stacktrace()]),
    {ok, AC}.

%% ?T("角色的物理攻击能力")
do_sub({atk, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{atk = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{atk = V + Val}}};
do_sub({atk, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{atk = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{atk = V + Val}}};
do_sub({atk, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{atk = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{atk = V + Val}}};
do_sub({atk_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{atk = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{atk = V + Val}}};
do_sub({atk_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{atk = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{atk = V + Val}}};

%% ?T("角色抵抗物理攻击的能力")
do_sub({def_p, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{def_p = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{def_p = V + Val}}};
do_sub({def_p, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{def_p = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{def_p = V + Val}}};
do_sub({def_p, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{def_p = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{def_p = V + Val}}};
do_sub({def_p_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{def_p = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{def_p = V + Val}}};
do_sub({def_p_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{def_p = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{def_p = V + Val}}};

%% ?T("角色抵抗法术攻击的能力")
do_sub({def_s, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{def_s = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{def_s = V + Val}}};
do_sub({def_s, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{def_s = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{def_s = V + Val}}};
do_sub({def_s, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{def_s = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{def_s = V + Val}}};
do_sub({def_s_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{def_s = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{def_s = V + Val}}};
do_sub({def_s_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{def_s = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{def_s = V + Val}}};

%% ?T("角色的生命上限值")
do_sub({hp_max, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{hp_max = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{hp_max = V + Val}}};
do_sub({hp_max, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{hp_max = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{hp_max = V + Val}}};
do_sub({hp_max, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{hp_max = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{hp_max = V + Val}}};
do_sub({hp_max_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{hp_max = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{hp_max = V + Val}}};
do_sub({hp_max_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{hp_max = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{hp_max = V + Val}}};

%% ?T("决定单位在战斗中的出手频率")
do_sub({speed, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{speed = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{speed = V + Val}}};
do_sub({speed, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{speed = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{speed = V + Val}}};
do_sub({speed, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{speed = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{speed = V + Val}}};
do_sub({speed_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{speed = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{speed = V + Val}}};
do_sub({speed_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{speed = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{speed = V + Val}}};

%% ?T("角色抵抗物理和法术攻击的能力")
do_sub({def, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{def = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{def = V + Val}}};
do_sub({def, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{def = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{def = V + Val}}};
do_sub({def, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{def = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{def = V + Val}}};
do_sub({def_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{def = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{def = V + Val}}};
do_sub({def_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{def = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{def = V + Val}}};

%% ?T("成功造成伤害的概率")
do_sub({hit_rate, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{hit_rate = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{hit_rate = V + Val}}};
do_sub({hit_rate, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{hit_rate = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{hit_rate = V + Val}}};
do_sub({hit_rate, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{hit_rate = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{hit_rate = V + Val}}};
do_sub({hit_rate_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{hit_rate = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{hit_rate = V + Val}}};
do_sub({hit_rate_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{hit_rate = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{hit_rate = V + Val}}};

%% ?T("躲避伤害的概率")
do_sub({dodge_rate, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{dodge_rate = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{dodge_rate = V + Val}}};
do_sub({dodge_rate, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{dodge_rate = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{dodge_rate = V + Val}}};
do_sub({dodge_rate, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{dodge_rate = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{dodge_rate = V + Val}}};
do_sub({dodge_rate_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{dodge_rate = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{dodge_rate = V + Val}}};
do_sub({dodge_rate_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{dodge_rate = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{dodge_rate = V + Val}}};

%% ?T("攻击方产生暴击的概率")
do_sub({crit_rate, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{crit_rate = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{crit_rate = V + Val}}};
do_sub({crit_rate, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{crit_rate = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{crit_rate = V + Val}}};
do_sub({crit_rate, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{crit_rate = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{crit_rate = V + Val}}};
do_sub({crit_rate_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{crit_rate = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{crit_rate = V + Val}}};
do_sub({crit_rate_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{crit_rate = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{crit_rate = V + Val}}};

%% ?T("暴击产生时，伤害的变化比例")
do_sub({crit_ratio, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{crit_ratio = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{crit_ratio = V + Val}}};
do_sub({crit_ratio, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{crit_ratio = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{crit_ratio = V + Val}}};
do_sub({crit_ratio, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{crit_ratio = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{crit_ratio = V + Val}}};
do_sub({crit_ratio_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{crit_ratio = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{crit_ratio = V + Val}}};
do_sub({crit_ratio_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{crit_ratio = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{crit_ratio = V + Val}}};

%% ?T("增强技能效果命中的比例")
do_sub({hit_magic, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{hit_magic = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{hit_magic = V + Val}}};
do_sub({hit_magic, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{hit_magic = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{hit_magic = V + Val}}};
do_sub({hit_magic, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{hit_magic = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{hit_magic = V + Val}}};
do_sub({hit_magic_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{hit_magic = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{hit_magic = V + Val}}};
do_sub({hit_magic_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{hit_magic = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{hit_magic = V + Val}}};

%% ?T("抵抗技能效果命中的比例")
do_sub({dodge_magic, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{dodge_magic = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{dodge_magic = V + Val}}};
do_sub({dodge_magic, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{dodge_magic = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{dodge_magic = V + Val}}};
do_sub({dodge_magic, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{dodge_magic = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{dodge_magic = V + Val}}};
do_sub({dodge_magic_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{dodge_magic = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{dodge_magic = V + Val}}};
do_sub({dodge_magic_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{dodge_magic = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{dodge_magic = V + Val}}};

%% ?T("受击方被暴击概率降低")
do_sub({tenacity, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{tenacity = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{tenacity = V + Val}}};
do_sub({tenacity, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{tenacity = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{tenacity = V + Val}}};
do_sub({tenacity, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{tenacity = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{tenacity = V + Val}}};
do_sub({tenacity_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{tenacity = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{tenacity = V + Val}}};
do_sub({tenacity_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{tenacity = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{tenacity = V + Val}}};

%% ?T("千分比增加造成的伤害")
do_sub({dam, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{dam = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{dam = V + Val}}};
do_sub({dam, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{dam = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{dam = V + Val}}};
do_sub({dam, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{dam = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{dam = V + Val}}};
do_sub({dam_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{dam = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{dam = V + Val}}};
do_sub({dam_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{dam = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{dam = V + Val}}};

%% ?T("千分比减少受到的伤害")
do_sub({res, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{res = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{res = V + Val}}};
do_sub({res, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{res = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{res = V + Val}}};
do_sub({res, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{res = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{res = V + Val}}};
do_sub({res_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{res = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{res = V + Val}}};
do_sub({res_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{res = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{res = V + Val}}};

%% ?T("千分比增减治疗别人的效果")
do_sub({cure, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{cure = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{cure = V + Val}}};
do_sub({cure, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{cure = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{cure = V + Val}}};
do_sub({cure, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{cure = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{cure = V + Val}}};
do_sub({cure_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{cure = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{cure = V + Val}}};
do_sub({cure_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{cure = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{cure = V + Val}}};

%% ?T("千分比增减受到的治疗效果")
do_sub({be_cure, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{be_cure = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{be_cure = V + Val}}};
do_sub({be_cure, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{be_cure = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{be_cure = V + Val}}};
do_sub({be_cure, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{be_cure = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{be_cure = V + Val}}};
do_sub({be_cure_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{be_cure = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{be_cure = V + Val}}};
do_sub({be_cure_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{be_cure = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{be_cure = V + Val}}};

%% ?T("千分比增加造成的物理伤害")
do_sub({dam_p, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{dam_p = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{dam_p = V + Val}}};
do_sub({dam_p, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{dam_p = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{dam_p = V + Val}}};
do_sub({dam_p, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{dam_p = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{dam_p = V + Val}}};
do_sub({dam_p_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{dam_p = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{dam_p = V + Val}}};
do_sub({dam_p_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{dam_p = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{dam_p = V + Val}}};

%% ?T("千分比增加造成的法术伤害")
do_sub({dam_s, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{dam_s = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{dam_s = V + Val}}};
do_sub({dam_s, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{dam_s = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{dam_s = V + Val}}};
do_sub({dam_s, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{dam_s = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{dam_s = V + Val}}};
do_sub({dam_s_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{dam_s = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{dam_s = V + Val}}};
do_sub({dam_s_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{dam_s = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{dam_s = V + Val}}};

%% ?T("千分比减少受到的物理伤害")
do_sub({res_p, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{res_p = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{res_p = V + Val}}};
do_sub({res_p, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{res_p = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{res_p = V + Val}}};
do_sub({res_p, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{res_p = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{res_p = V + Val}}};
do_sub({res_p_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{res_p = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{res_p = V + Val}}};
do_sub({res_p_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{res_p = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{res_p = V + Val}}};

%% ?T("千分比减少受到的法术伤害")
do_sub({res_s, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{res_s = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{res_s = V + Val}}};
do_sub({res_s, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{res_s = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{res_s = V + Val}}};
do_sub({res_s, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{res_s = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{res_s = V + Val}}};
do_sub({res_s_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{res_s = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{res_s = V + Val}}};
do_sub({res_s_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{res_s = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{res_s = V + Val}}};

%% ?T("千分比减免持续伤害类负面效果带来的伤害")
do_sub({toughness, Val}, ?attr_calc_val, _RType, AC = #attr_calc{attr = Attr = #attr{toughness = V}}) -> {ok, AC#attr_calc{attr = Attr#attr{toughness = V + Val}}};
do_sub({toughness, Val}, ?attr_calc_val_no_ratio, _RType, AC = #attr_calc{attr_no_ratio = Attr = #attr{toughness = V}}) -> {ok, AC#attr_calc{attr_no_ratio = Attr#attr{toughness = V + Val}}};
do_sub({toughness, Val}, ?attr_calc_val_no_fc, _RType, AC = #attr_calc{attr_no_fc = Attr = #attr{toughness = V}}) -> {ok, AC#attr_calc{attr_no_fc = Attr#attr{toughness = V + Val}}};
do_sub({toughness_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{toughness = V}}) -> {ok, AC#attr_calc{ratio = Attr#attr{toughness = V + Val}}};
do_sub({toughness_per, Val}, _AType, ?attr_calc_ratio_no_fc, AC = #attr_calc{ratio_no_fc = Attr = #attr{toughness = V}}) -> {ok, AC#attr_calc{ratio_no_fc = Attr#attr{toughness = V + Val}}};

do_sub(Sub, _AType, _RType, AC) ->
    ?ERR(" 未知属性错误 ~w,~w", [Sub, util:get_stacktrace()]),
    {ok, AC}.

do_sub1({def_per, Val}, _AType, ?attr_calc_ratio, AC = #attr_calc{ratio = Attr = #attr{}}) -> {ok, AC#attr_calc{ratio = Attr#attr{def=Attr#attr.def+Val,def_s=Attr#attr.def_s+Val,def_p=Attr#attr.def_p+Val}}};

do_sub1(Sub, _AType, _RType, AC) ->
    ?ERR(" 未知属性错误 ~w,~w", [Sub, util:get_stacktrace()]),
    {ok, AC}.

get_attr_val(#attr{                      atk = Val},                       atk) -> Val; %% ?T("角色的物理攻击能力")
get_attr_val(#attr{                    def_p = Val},                     def_p) -> Val; %% ?T("角色抵抗物理攻击的能力")
get_attr_val(#attr{                    def_s = Val},                     def_s) -> Val; %% ?T("角色抵抗法术攻击的能力")
get_attr_val(#attr{                   hp_max = Val},                    hp_max) -> Val; %% ?T("角色的生命上限值")
get_attr_val(#attr{                    speed = Val},                     speed) -> Val; %% ?T("决定单位在战斗中的出手频率")
get_attr_val(#attr{                      def = Val},                       def) -> Val; %% ?T("角色抵抗物理和法术攻击的能力")
get_attr_val(#attr{                 hit_rate = Val},                  hit_rate) -> Val; %% ?T("成功造成伤害的概率")
get_attr_val(#attr{               dodge_rate = Val},                dodge_rate) -> Val; %% ?T("躲避伤害的概率")
get_attr_val(#attr{                crit_rate = Val},                 crit_rate) -> Val; %% ?T("攻击方产生暴击的概率")
get_attr_val(#attr{               crit_ratio = Val},                crit_ratio) -> Val; %% ?T("暴击产生时，伤害的变化比例")
get_attr_val(#attr{                hit_magic = Val},                 hit_magic) -> Val; %% ?T("增强技能效果命中的比例")
get_attr_val(#attr{              dodge_magic = Val},               dodge_magic) -> Val; %% ?T("抵抗技能效果命中的比例")
get_attr_val(#attr{                 tenacity = Val},                  tenacity) -> Val; %% ?T("受击方被暴击概率降低")
get_attr_val(#attr{                      dam = Val},                       dam) -> Val; %% ?T("千分比增加造成的伤害")
get_attr_val(#attr{                      res = Val},                       res) -> Val; %% ?T("千分比减少受到的伤害")
get_attr_val(#attr{                     cure = Val},                      cure) -> Val; %% ?T("千分比增减治疗别人的效果")
get_attr_val(#attr{                  be_cure = Val},                   be_cure) -> Val; %% ?T("千分比增减受到的治疗效果")
get_attr_val(#attr{                    dam_p = Val},                     dam_p) -> Val; %% ?T("千分比增加造成的物理伤害")
get_attr_val(#attr{                    dam_s = Val},                     dam_s) -> Val; %% ?T("千分比增加造成的法术伤害")
get_attr_val(#attr{                    res_p = Val},                     res_p) -> Val; %% ?T("千分比减少受到的物理伤害")
get_attr_val(#attr{                    res_s = Val},                     res_s) -> Val; %% ?T("千分比减少受到的法术伤害")
get_attr_val(#attr{                toughness = Val},                 toughness) -> Val; %% ?T("千分比减免持续伤害类负面效果带来的伤害")
get_attr_val(_, _) -> 0.

add_attr_val(Attr = #attr{atk = Val1}, atk, Val) -> Attr#attr{atk = Val1 + Val}; %% ?T("角色的物理攻击能力")
add_attr_val(Attr = #attr{def_p = Val1}, def_p, Val) -> Attr#attr{def_p = Val1 + Val}; %% ?T("角色抵抗物理攻击的能力")
add_attr_val(Attr = #attr{def_s = Val1}, def_s, Val) -> Attr#attr{def_s = Val1 + Val}; %% ?T("角色抵抗法术攻击的能力")
add_attr_val(Attr = #attr{hp_max = Val1}, hp_max, Val) -> Attr#attr{hp_max = Val1 + Val}; %% ?T("角色的生命上限值")
add_attr_val(Attr = #attr{speed = Val1}, speed, Val) -> Attr#attr{speed = Val1 + Val}; %% ?T("决定单位在战斗中的出手频率")
add_attr_val(Attr = #attr{def = Val1}, def, Val) -> Attr#attr{def = Val1 + Val}; %% ?T("角色抵抗物理和法术攻击的能力")
add_attr_val(Attr = #attr{hit_rate = Val1}, hit_rate, Val) -> Attr#attr{hit_rate = Val1 + Val}; %% ?T("成功造成伤害的概率")
add_attr_val(Attr = #attr{dodge_rate = Val1}, dodge_rate, Val) -> Attr#attr{dodge_rate = Val1 + Val}; %% ?T("躲避伤害的概率")
add_attr_val(Attr = #attr{crit_rate = Val1}, crit_rate, Val) -> Attr#attr{crit_rate = Val1 + Val}; %% ?T("攻击方产生暴击的概率")
add_attr_val(Attr = #attr{crit_ratio = Val1}, crit_ratio, Val) -> Attr#attr{crit_ratio = Val1 + Val}; %% ?T("暴击产生时，伤害的变化比例")
add_attr_val(Attr = #attr{hit_magic = Val1}, hit_magic, Val) -> Attr#attr{hit_magic = Val1 + Val}; %% ?T("增强技能效果命中的比例")
add_attr_val(Attr = #attr{dodge_magic = Val1}, dodge_magic, Val) -> Attr#attr{dodge_magic = Val1 + Val}; %% ?T("抵抗技能效果命中的比例")
add_attr_val(Attr = #attr{tenacity = Val1}, tenacity, Val) -> Attr#attr{tenacity = Val1 + Val}; %% ?T("受击方被暴击概率降低")
add_attr_val(Attr = #attr{dam = Val1}, dam, Val) -> Attr#attr{dam = Val1 + Val}; %% ?T("千分比增加造成的伤害")
add_attr_val(Attr = #attr{res = Val1}, res, Val) -> Attr#attr{res = Val1 + Val}; %% ?T("千分比减少受到的伤害")
add_attr_val(Attr = #attr{cure = Val1}, cure, Val) -> Attr#attr{cure = Val1 + Val}; %% ?T("千分比增减治疗别人的效果")
add_attr_val(Attr = #attr{be_cure = Val1}, be_cure, Val) -> Attr#attr{be_cure = Val1 + Val}; %% ?T("千分比增减受到的治疗效果")
add_attr_val(Attr = #attr{dam_p = Val1}, dam_p, Val) -> Attr#attr{dam_p = Val1 + Val}; %% ?T("千分比增加造成的物理伤害")
add_attr_val(Attr = #attr{dam_s = Val1}, dam_s, Val) -> Attr#attr{dam_s = Val1 + Val}; %% ?T("千分比增加造成的法术伤害")
add_attr_val(Attr = #attr{res_p = Val1}, res_p, Val) -> Attr#attr{res_p = Val1 + Val}; %% ?T("千分比减少受到的物理伤害")
add_attr_val(Attr = #attr{res_s = Val1}, res_s, Val) -> Attr#attr{res_s = Val1 + Val}; %% ?T("千分比减少受到的法术伤害")
add_attr_val(Attr = #attr{toughness = Val1}, toughness, Val) -> Attr#attr{toughness = Val1 + Val}; %% ?T("千分比减免持续伤害类负面效果带来的伤害")
add_attr_val(Attr, _, _) -> Attr.

attr2per(                      atk) -> atk_per                  ; %% ?T("角色的物理攻击能力")
attr2per(                    def_p) -> def_p_per                ; %% ?T("角色抵抗物理攻击的能力")
attr2per(                    def_s) -> def_s_per                ; %% ?T("角色抵抗法术攻击的能力")
attr2per(                   hp_max) -> hp_max_per               ; %% ?T("角色的生命上限值")
attr2per(                    speed) -> speed_per                ; %% ?T("决定单位在战斗中的出手频率")
attr2per(                      def) -> def_per                  ; %% ?T("角色抵抗物理和法术攻击的能力")
attr2per(                 hit_rate) -> hit_rate_per             ; %% ?T("成功造成伤害的概率")
attr2per(               dodge_rate) -> dodge_rate_per           ; %% ?T("躲避伤害的概率")
attr2per(                crit_rate) -> crit_rate_per            ; %% ?T("攻击方产生暴击的概率")
attr2per(               crit_ratio) -> crit_ratio_per           ; %% ?T("暴击产生时，伤害的变化比例")
attr2per(                hit_magic) -> hit_magic_per            ; %% ?T("增强技能效果命中的比例")
attr2per(              dodge_magic) -> dodge_magic_per          ; %% ?T("抵抗技能效果命中的比例")
attr2per(                 tenacity) -> tenacity_per             ; %% ?T("受击方被暴击概率降低")
attr2per(                      dam) -> dam_per                  ; %% ?T("千分比增加造成的伤害")
attr2per(                      res) -> res_per                  ; %% ?T("千分比减少受到的伤害")
attr2per(                     cure) -> cure_per                 ; %% ?T("千分比增减治疗别人的效果")
attr2per(                  be_cure) -> be_cure_per              ; %% ?T("千分比增减受到的治疗效果")
attr2per(                    dam_p) -> dam_p_per                ; %% ?T("千分比增加造成的物理伤害")
attr2per(                    dam_s) -> dam_s_per                ; %% ?T("千分比增加造成的法术伤害")
attr2per(                    res_p) -> res_p_per                ; %% ?T("千分比减少受到的物理伤害")
attr2per(                    res_s) -> res_s_per                ; %% ?T("千分比减少受到的法术伤害")
attr2per(                toughness) -> toughness_per            ; %% ?T("千分比减免持续伤害类负面效果带来的伤害")
attr2per(_)->undefined.

attr2atom_kv(Attr) ->[
	{atk                      , Attr#attr.atk                      },
	{def_p                    , Attr#attr.def_p                    },
	{def_s                    , Attr#attr.def_s                    },
	{hp_max                   , Attr#attr.hp_max                   },
	{speed                    , Attr#attr.speed                    },
	{def                      , Attr#attr.def                      },
	{hit_rate                 , Attr#attr.hit_rate                 },
	{dodge_rate               , Attr#attr.dodge_rate               },
	{crit_rate                , Attr#attr.crit_rate                },
	{crit_ratio               , Attr#attr.crit_ratio               },
	{hit_magic                , Attr#attr.hit_magic                },
	{dodge_magic              , Attr#attr.dodge_magic              },
	{tenacity                 , Attr#attr.tenacity                 },
	{dam                      , Attr#attr.dam                      },
	{res                      , Attr#attr.res                      },
	{cure                     , Attr#attr.cure                     },
	{be_cure                  , Attr#attr.be_cure                  },
	{dam_p                    , Attr#attr.dam_p                    },
	{dam_s                    , Attr#attr.dam_s                    },
	{res_p                    , Attr#attr.res_p                    },
	{res_s                    , Attr#attr.res_s                    },
	{toughness                , Attr#attr.toughness                }
].

mix_attr_and_attr(A1, A2) -> #attr{
	atk                      = max(0, util:round(A1#attr.atk                      + A2#attr.atk                      )),
	def_p                    = max(0, util:round(A1#attr.def_p                    + A2#attr.def_p                    )),
	def_s                    = max(0, util:round(A1#attr.def_s                    + A2#attr.def_s                    )),
	hp_max                   = max(0, util:round(A1#attr.hp_max                   + A2#attr.hp_max                   )),
	speed                    = max(0, util:round(A1#attr.speed                    + A2#attr.speed                    )),
	def                      = max(0, util:round(A1#attr.def                      + A2#attr.def                      )),
	hit_rate                 = max(0, util:round(A1#attr.hit_rate                 + A2#attr.hit_rate                 )),
	dodge_rate               = max(0, util:round(A1#attr.dodge_rate               + A2#attr.dodge_rate               )),
	crit_rate                = max(0, util:round(A1#attr.crit_rate                + A2#attr.crit_rate                )),
	crit_ratio               = max(0, util:round(A1#attr.crit_ratio               + A2#attr.crit_ratio               )),
	hit_magic                = max(0, util:round(A1#attr.hit_magic                + A2#attr.hit_magic                )),
	dodge_magic              = max(0, util:round(A1#attr.dodge_magic              + A2#attr.dodge_magic              )),
	tenacity                 = max(0, util:round(A1#attr.tenacity                 + A2#attr.tenacity                 )),
	dam                      = max(0, util:round(A1#attr.dam                      + A2#attr.dam                      )),
	res                      = util:round(A1#attr.res                      + A2#attr.res                      ),
	cure                     = util:round(A1#attr.cure                     + A2#attr.cure                     ),
	be_cure                  = util:round(A1#attr.be_cure                  + A2#attr.be_cure                  ),
	dam_p                    = max(0, util:round(A1#attr.dam_p                    + A2#attr.dam_p                    )),
	dam_s                    = max(0, util:round(A1#attr.dam_s                    + A2#attr.dam_s                    )),
	res_p                    = util:round(A1#attr.res_p                    + A2#attr.res_p                    ),
	res_s                    = util:round(A1#attr.res_s                    + A2#attr.res_s                    ),
	toughness                = max(0, util:round(A1#attr.toughness                + A2#attr.toughness                ))
}.

mix_attr_and_ratio(A1, R1) -> #attr{
	atk                      = util:round(A1#attr.atk                      * R1#attr.atk                      /1000),
	def_p                    = util:round(A1#attr.def_p                    * R1#attr.def_p                    /1000),
	def_s                    = util:round(A1#attr.def_s                    * R1#attr.def_s                    /1000),
	hp_max                   = util:round(A1#attr.hp_max                   * R1#attr.hp_max                   /1000),
	speed                    = util:round(A1#attr.speed                    * R1#attr.speed                    /1000),
	def                      = util:round(A1#attr.def                      * R1#attr.def                      /1000),
	hit_rate                 = util:round(A1#attr.hit_rate                 * R1#attr.hit_rate                 /1000),
	dodge_rate               = util:round(A1#attr.dodge_rate               * R1#attr.dodge_rate               /1000),
	crit_rate                = util:round(A1#attr.crit_rate                * R1#attr.crit_rate                /1000),
	crit_ratio               = util:round(A1#attr.crit_ratio               * R1#attr.crit_ratio               /1000),
	hit_magic                = util:round(A1#attr.hit_magic                * R1#attr.hit_magic                /1000),
	dodge_magic              = util:round(A1#attr.dodge_magic              * R1#attr.dodge_magic              /1000),
	tenacity                 = util:round(A1#attr.tenacity                 * R1#attr.tenacity                 /1000),
	dam                      = util:round(A1#attr.dam                      * R1#attr.dam                      /1000),
	res                      = util:round(A1#attr.res                      * R1#attr.res                      /1000),
	cure                     = util:round(A1#attr.cure                     * R1#attr.cure                     /1000),
	be_cure                  = util:round(A1#attr.be_cure                  * R1#attr.be_cure                  /1000),
	dam_p                    = util:round(A1#attr.dam_p                    * R1#attr.dam_p                    /1000),
	dam_s                    = util:round(A1#attr.dam_s                    * R1#attr.dam_s                    /1000),
	res_p                    = util:round(A1#attr.res_p                    * R1#attr.res_p                    /1000),
	res_s                    = util:round(A1#attr.res_s                    * R1#attr.res_s                    /1000),
	toughness                = util:round(A1#attr.toughness                * R1#attr.toughness                /1000)
}.

attr_ratio({1000, Attr}) -> Attr;
attr_ratio({Ratio, Attr}) ->Attr#attr{
	atk                      = util:round(Attr#attr.atk                  * Ratio / 1000),
	def_p                    = util:round(Attr#attr.def_p                * Ratio / 1000),
	def_s                    = util:round(Attr#attr.def_s                * Ratio / 1000),
	hp_max                   = util:round(Attr#attr.hp_max               * Ratio / 1000),
	speed                    = util:round(Attr#attr.speed                * Ratio / 1000),
	def                      = util:round(Attr#attr.def                  * Ratio / 1000),
	hit_rate                 = util:round(Attr#attr.hit_rate             * Ratio / 1000),
	dodge_rate               = util:round(Attr#attr.dodge_rate           * Ratio / 1000),
	crit_rate                = util:round(Attr#attr.crit_rate            * Ratio / 1000),
	crit_ratio               = util:round(Attr#attr.crit_ratio           * Ratio / 1000),
	hit_magic                = util:round(Attr#attr.hit_magic            * Ratio / 1000),
	dodge_magic              = util:round(Attr#attr.dodge_magic          * Ratio / 1000),
	tenacity                 = util:round(Attr#attr.tenacity             * Ratio / 1000),
	dam                      = util:round(Attr#attr.dam                  * Ratio / 1000),
	res                      = util:round(Attr#attr.res                  * Ratio / 1000),
	cure                     = util:round(Attr#attr.cure                 * Ratio / 1000),
	be_cure                  = util:round(Attr#attr.be_cure              * Ratio / 1000),
	dam_p                    = util:round(Attr#attr.dam_p                * Ratio / 1000),
	dam_s                    = util:round(Attr#attr.dam_s                * Ratio / 1000),
	res_p                    = util:round(Attr#attr.res_p                * Ratio / 1000),
	res_s                    = util:round(Attr#attr.res_s                * Ratio / 1000),
	toughness                = util:round(Attr#attr.toughness            * Ratio / 1000)
}.

attr_round(Attr) ->Attr#attr{
	atk                      = util:round(Attr#attr.atk                      ),
	def_p                    = util:round(Attr#attr.def_p                    ),
	def_s                    = util:round(Attr#attr.def_s                    ),
	hp_max                   = util:round(Attr#attr.hp_max                   ),
	speed                    = util:round(Attr#attr.speed                    ),
	def                      = util:round(Attr#attr.def                      ),
	hit_rate                 = util:round(Attr#attr.hit_rate                 ),
	dodge_rate               = util:round(Attr#attr.dodge_rate               ),
	crit_rate                = util:round(Attr#attr.crit_rate                ),
	crit_ratio               = util:round(Attr#attr.crit_ratio               ),
	hit_magic                = util:round(Attr#attr.hit_magic                ),
	dodge_magic              = util:round(Attr#attr.dodge_magic              ),
	tenacity                 = util:round(Attr#attr.tenacity                 ),
	dam                      = util:round(Attr#attr.dam                      ),
	res                      = util:round(Attr#attr.res                      ),
	cure                     = util:round(Attr#attr.cure                     ),
	be_cure                  = util:round(Attr#attr.be_cure                  ),
	dam_p                    = util:round(Attr#attr.dam_p                    ),
	dam_s                    = util:round(Attr#attr.dam_s                    ),
	res_p                    = util:round(Attr#attr.res_p                    ),
	res_s                    = util:round(Attr#attr.res_s                    ),
	toughness                = util:round(Attr#attr.toughness                )
}.

attr_uround(Attr) ->Attr#attr{
	atk                      = util:uround(Attr#attr.atk                      ),
	def_p                    = util:uround(Attr#attr.def_p                    ),
	def_s                    = util:uround(Attr#attr.def_s                    ),
	hp_max                   = max(util:uround(Attr#attr.hp_max                   ), 1),
	speed                    = util:uround(Attr#attr.speed                    ),
	def                      = util:uround(Attr#attr.def                      ),
	hit_rate                 = util:uround(Attr#attr.hit_rate                 ),
	dodge_rate               = util:uround(Attr#attr.dodge_rate               ),
	crit_rate                = util:uround(Attr#attr.crit_rate                ),
	crit_ratio               = util:uround(Attr#attr.crit_ratio               ),
	hit_magic                = util:uround(Attr#attr.hit_magic                ),
	dodge_magic              = util:uround(Attr#attr.dodge_magic              ),
	tenacity                 = util:uround(Attr#attr.tenacity                 ),
	dam                      = util:uround(Attr#attr.dam                      ),
	res                      = util:uround(Attr#attr.res                      ),
	cure                     = util:uround(Attr#attr.cure                     ),
	be_cure                  = util:uround(Attr#attr.be_cure                  ),
	dam_p                    = util:uround(Attr#attr.dam_p                    ),
	dam_s                    = util:uround(Attr#attr.dam_s                    ),
	res_p                    = util:uround(Attr#attr.res_p                    ),
	res_s                    = util:uround(Attr#attr.res_s                    ),
	toughness                = util:uround(Attr#attr.toughness                )
}.

attr_atom2power(atk                      ) -> 2000;
attr_atom2power(def_p                    ) -> 0;
attr_atom2power(def_s                    ) -> 0;
attr_atom2power(hp_max                   ) -> 400;
attr_atom2power(hp                       ) -> 0;
attr_atom2power(speed                    ) -> 6400;
attr_atom2power(def                      ) -> 2658;
attr_atom2power(hit_rate                 ) -> 0;
attr_atom2power(dodge_rate               ) -> 0;
attr_atom2power(crit_rate                ) -> 14000;
attr_atom2power(crit_ratio               ) -> 20000;
attr_atom2power(hit_magic                ) -> 8000;
attr_atom2power(dodge_magic              ) -> 8000;
attr_atom2power(tenacity                 ) -> 14000;
attr_atom2power(atk_per                  ) -> 0;
attr_atom2power(def_per                  ) -> 0;
attr_atom2power(hp_max_per               ) -> 0;
attr_atom2power(dam                      ) -> 18000;
attr_atom2power(res                      ) -> 18000;
attr_atom2power(cure                     ) -> 0;
attr_atom2power(be_cure                  ) -> 0;
attr_atom2power(dam_p                    ) -> 0;
attr_atom2power(dam_s                    ) -> 0;
attr_atom2power(res_p                    ) -> 18000;
attr_atom2power(res_s                    ) -> 18000;
attr_atom2power(speed_per                ) -> 0;
attr_atom2power(def_p_per                ) -> 0;
attr_atom2power(def_s_per                ) -> 0;
attr_atom2power(toughness                ) -> 0;
attr_atom2power(_)->0.

attr_atom2partner_power(atk                      ) -> 2000;
attr_atom2partner_power(def_p                    ) -> 0;
attr_atom2partner_power(def_s                    ) -> 0;
attr_atom2partner_power(hp_max                   ) -> 400;
attr_atom2partner_power(hp                       ) -> 0;
attr_atom2partner_power(speed                    ) -> 6400;
attr_atom2partner_power(def                      ) -> 2658;
attr_atom2partner_power(hit_rate                 ) -> 0;
attr_atom2partner_power(dodge_rate               ) -> 0;
attr_atom2partner_power(crit_rate                ) -> 14000;
attr_atom2partner_power(crit_ratio               ) -> 20000;
attr_atom2partner_power(hit_magic                ) -> 8000;
attr_atom2partner_power(dodge_magic              ) -> 8000;
attr_atom2partner_power(tenacity                 ) -> 14000;
attr_atom2partner_power(atk_per                  ) -> 0;
attr_atom2partner_power(def_per                  ) -> 0;
attr_atom2partner_power(hp_max_per               ) -> 0;
attr_atom2partner_power(dam                      ) -> 18000;
attr_atom2partner_power(res                      ) -> 18000;
attr_atom2partner_power(cure                     ) -> 0;
attr_atom2partner_power(be_cure                  ) -> 0;
attr_atom2partner_power(dam_p                    ) -> 0;
attr_atom2partner_power(dam_s                    ) -> 0;
attr_atom2partner_power(res_p                    ) -> 18000;
attr_atom2partner_power(res_s                    ) -> 18000;
attr_atom2partner_power(speed_per                ) -> 0;
attr_atom2partner_power(def_p_per                ) -> 0;
attr_atom2partner_power(def_s_per                ) -> 0;
attr_atom2partner_power(toughness                ) -> 0;
attr_atom2partner_power(_)->0.

attr_atom2id(atk                      ) -> 101;
attr_atom2id(def_p                    ) -> 102;
attr_atom2id(def_s                    ) -> 103;
attr_atom2id(hp_max                   ) -> 104;
attr_atom2id(hp                       ) -> 105;
attr_atom2id(speed                    ) -> 106;
attr_atom2id(def                      ) -> 107;
attr_atom2id(hit_rate                 ) -> 111;
attr_atom2id(dodge_rate               ) -> 112;
attr_atom2id(crit_rate                ) -> 113;
attr_atom2id(crit_ratio               ) -> 114;
attr_atom2id(hit_magic                ) -> 115;
attr_atom2id(dodge_magic              ) -> 116;
attr_atom2id(tenacity                 ) -> 117;
attr_atom2id(atk_per                  ) -> 118;
attr_atom2id(def_per                  ) -> 119;
attr_atom2id(hp_max_per               ) -> 120;
attr_atom2id(dam                      ) -> 121;
attr_atom2id(res                      ) -> 122;
attr_atom2id(cure                     ) -> 123;
attr_atom2id(be_cure                  ) -> 124;
attr_atom2id(dam_p                    ) -> 125;
attr_atom2id(dam_s                    ) -> 126;
attr_atom2id(res_p                    ) -> 127;
attr_atom2id(res_s                    ) -> 128;
attr_atom2id(speed_per                ) -> 129;
attr_atom2id(def_p_per                ) -> 130;
attr_atom2id(def_s_per                ) -> 131;
attr_atom2id(toughness                ) -> 132;
attr_atom2id(_)->0.

attr_atom2name(atk                      ) -> ?T("攻击");
attr_atom2name(def_p                    ) -> ?T("物防");
attr_atom2name(def_s                    ) -> ?T("法防");
attr_atom2name(hp_max                   ) -> ?T("生命");
attr_atom2name(hp                       ) -> ?T("生命");
attr_atom2name(speed                    ) -> ?T("速度");
attr_atom2name(def                      ) -> ?T("防御");
attr_atom2name(hit_rate                 ) -> ?T("命中");
attr_atom2name(dodge_rate               ) -> ?T("闪躲");
attr_atom2name(crit_rate                ) -> ?T("暴击率");
attr_atom2name(crit_ratio               ) -> ?T("暴伤");
attr_atom2name(hit_magic                ) -> ?T("控制");
attr_atom2name(dodge_magic              ) -> ?T("抗控");
attr_atom2name(tenacity                 ) -> ?T("抗暴");
attr_atom2name(atk_per                  ) -> ?T("攻击");
attr_atom2name(def_per                  ) -> ?T("防御");
attr_atom2name(hp_max_per               ) -> ?T("生命");
attr_atom2name(dam                      ) -> ?T("伤害加成");
attr_atom2name(res                      ) -> ?T("免伤");
attr_atom2name(cure                     ) -> ?T("治疗");
attr_atom2name(be_cure                  ) -> ?T("受疗");
attr_atom2name(dam_p                    ) -> ?T("物伤");
attr_atom2name(dam_s                    ) -> ?T("法伤");
attr_atom2name(res_p                    ) -> ?T("物免");
attr_atom2name(res_s                    ) -> ?T("法免");
attr_atom2name(speed_per                ) -> ?T("速度");
attr_atom2name(def_p_per                ) -> ?T("物防");
attr_atom2name(def_s_per                ) -> ?T("法防");
attr_atom2name(toughness                ) -> ?T("韧性");
attr_atom2name(_)-><<>>.

base_power(Attr) -> 
	attr_atom2power(atk                      ) * Attr#attr.atk + 
	attr_atom2power(def_p                    ) * Attr#attr.def_p + 
	attr_atom2power(def_s                    ) * Attr#attr.def_s + 
	attr_atom2power(hp_max                   ) * Attr#attr.hp_max + 
	attr_atom2power(speed                    ) * Attr#attr.speed + 
	attr_atom2power(def                      ) * Attr#attr.def + 
	attr_atom2power(hit_rate                 ) * Attr#attr.hit_rate + 
	attr_atom2power(dodge_rate               ) * Attr#attr.dodge_rate + 
	attr_atom2power(crit_rate                ) * Attr#attr.crit_rate + 
	attr_atom2power(crit_ratio               ) * Attr#attr.crit_ratio + 
	attr_atom2power(hit_magic                ) * Attr#attr.hit_magic + 
	attr_atom2power(dodge_magic              ) * Attr#attr.dodge_magic + 
	attr_atom2power(tenacity                 ) * Attr#attr.tenacity + 
	attr_atom2power(dam                      ) * Attr#attr.dam + 
	attr_atom2power(res                      ) * Attr#attr.res + 
	attr_atom2power(cure                     ) * Attr#attr.cure + 
	attr_atom2power(be_cure                  ) * Attr#attr.be_cure + 
	attr_atom2power(dam_p                    ) * Attr#attr.dam_p + 
	attr_atom2power(dam_s                    ) * Attr#attr.dam_s + 
	attr_atom2power(res_p                    ) * Attr#attr.res_p + 
	attr_atom2power(res_s                    ) * Attr#attr.res_s + 
	attr_atom2power(toughness                ) * Attr#attr.toughness
.

partner_base_power(Attr) -> 
	attr_atom2partner_power(atk                      ) * max(Attr#attr.atk - 0, 0) + 
	attr_atom2partner_power(def_p                    ) * max(Attr#attr.def_p - 0, 0) + 
	attr_atom2partner_power(def_s                    ) * max(Attr#attr.def_s - 0, 0) + 
	attr_atom2partner_power(hp_max                   ) * max(Attr#attr.hp_max - 0, 0) + 
	attr_atom2partner_power(speed                    ) * max(Attr#attr.speed - 0, 0) + 
	attr_atom2partner_power(def                      ) * max(Attr#attr.def - 0, 0) + 
	attr_atom2partner_power(hit_rate                 ) * max(Attr#attr.hit_rate - 0, 0) + 
	attr_atom2partner_power(dodge_rate               ) * max(Attr#attr.dodge_rate - 0, 0) + 
	attr_atom2partner_power(crit_rate                ) * max(Attr#attr.crit_rate - 0, 0) + 
	attr_atom2partner_power(crit_ratio               ) * max(Attr#attr.crit_ratio - 1500, 0) + 
	attr_atom2partner_power(hit_magic                ) * max(Attr#attr.hit_magic - 0, 0) + 
	attr_atom2partner_power(dodge_magic              ) * max(Attr#attr.dodge_magic - 0, 0) + 
	attr_atom2partner_power(tenacity                 ) * max(Attr#attr.tenacity - 0, 0) + 
	attr_atom2partner_power(dam                      ) * max(Attr#attr.dam - 0, 0) + 
	attr_atom2partner_power(res                      ) * max(Attr#attr.res - 0, 0) + 
	attr_atom2partner_power(cure                     ) * max(Attr#attr.cure - 0, 0) + 
	attr_atom2partner_power(be_cure                  ) * max(Attr#attr.be_cure - 0, 0) + 
	attr_atom2partner_power(dam_p                    ) * max(Attr#attr.dam_p - 0, 0) + 
	attr_atom2partner_power(dam_s                    ) * max(Attr#attr.dam_s - 0, 0) + 
	attr_atom2partner_power(res_p                    ) * max(Attr#attr.res_p - 0, 0) + 
	attr_atom2partner_power(res_s                    ) * max(Attr#attr.res_s - 0, 0) + 
	attr_atom2partner_power(toughness                ) * max(Attr#attr.toughness - 0, 0)
.

print_attr(Attr) -> 
	?INFO("atk                      =~w", [Attr#attr.atk                      ]),
	?INFO("def_p                    =~w", [Attr#attr.def_p                    ]),
	?INFO("def_s                    =~w", [Attr#attr.def_s                    ]),
	?INFO("hp_max                   =~w", [Attr#attr.hp_max                   ]),
	?INFO("speed                    =~w", [Attr#attr.speed                    ]),
	?INFO("def                      =~w", [Attr#attr.def                      ]),
	?INFO("hit_rate                 =~w", [Attr#attr.hit_rate                 ]),
	?INFO("dodge_rate               =~w", [Attr#attr.dodge_rate               ]),
	?INFO("crit_rate                =~w", [Attr#attr.crit_rate                ]),
	?INFO("crit_ratio               =~w", [Attr#attr.crit_ratio               ]),
	?INFO("hit_magic                =~w", [Attr#attr.hit_magic                ]),
	?INFO("dodge_magic              =~w", [Attr#attr.dodge_magic              ]),
	?INFO("tenacity                 =~w", [Attr#attr.tenacity                 ]),
	?INFO("dam                      =~w", [Attr#attr.dam                      ]),
	?INFO("res                      =~w", [Attr#attr.res                      ]),
	?INFO("cure                     =~w", [Attr#attr.cure                     ]),
	?INFO("be_cure                  =~w", [Attr#attr.be_cure                  ]),
	?INFO("dam_p                    =~w", [Attr#attr.dam_p                    ]),
	?INFO("dam_s                    =~w", [Attr#attr.dam_s                    ]),
	?INFO("res_p                    =~w", [Attr#attr.res_p                    ]),
	?INFO("res_s                    =~w", [Attr#attr.res_s                    ]),
	?INFO("toughness                =~w", [Attr#attr.toughness                ]),
	ok.

atom_to_int(atk) -> 101;
atom_to_int(def_p) -> 102;
atom_to_int(def_s) -> 103;
atom_to_int(hp_max) -> 104;
atom_to_int(hp) -> 105;
atom_to_int(speed) -> 106;
atom_to_int(def) -> 107;
atom_to_int(hit_rate) -> 111;
atom_to_int(dodge_rate) -> 112;
atom_to_int(crit_rate) -> 113;
atom_to_int(crit_ratio) -> 114;
atom_to_int(hit_magic) -> 115;
atom_to_int(dodge_magic) -> 116;
atom_to_int(tenacity) -> 117;
atom_to_int(atk_per) -> 118;
atom_to_int(def_per) -> 119;
atom_to_int(hp_max_per) -> 120;
atom_to_int(dam) -> 121;
atom_to_int(res) -> 122;
atom_to_int(cure) -> 123;
atom_to_int(be_cure) -> 124;
atom_to_int(dam_p) -> 125;
atom_to_int(dam_s) -> 126;
atom_to_int(res_p) -> 127;
atom_to_int(res_s) -> 128;
atom_to_int(speed_per) -> 129;
atom_to_int(def_p_per) -> 130;
atom_to_int(def_s_per) -> 131;
atom_to_int(toughness) -> 132;
atom_to_int(Attr) ->
    ?ERR(" atom to int error ~w", [Attr]),
    undefined.

int_to_atom(101) -> atk;
int_to_atom(102) -> def_p;
int_to_atom(103) -> def_s;
int_to_atom(104) -> hp_max;
int_to_atom(105) -> hp;
int_to_atom(106) -> speed;
int_to_atom(107) -> def;
int_to_atom(111) -> hit_rate;
int_to_atom(112) -> dodge_rate;
int_to_atom(113) -> crit_rate;
int_to_atom(114) -> crit_ratio;
int_to_atom(115) -> hit_magic;
int_to_atom(116) -> dodge_magic;
int_to_atom(117) -> tenacity;
int_to_atom(118) -> atk_per;
int_to_atom(119) -> def_per;
int_to_atom(120) -> hp_max_per;
int_to_atom(121) -> dam;
int_to_atom(122) -> res;
int_to_atom(123) -> cure;
int_to_atom(124) -> be_cure;
int_to_atom(125) -> dam_p;
int_to_atom(126) -> dam_s;
int_to_atom(127) -> res_p;
int_to_atom(128) -> res_s;
int_to_atom(129) -> speed_per;
int_to_atom(130) -> def_p_per;
int_to_atom(131) -> def_s_per;
int_to_atom(132) -> toughness;
int_to_atom(Id) ->
    ?ERR(" int to atom error ~w", [Id]),
    undefined.

attr_addition(Attr, Param) ->Attr#attr{
	atk                      = util:uround(Attr#attr.atk                       * Param),
	def_p                    = util:uround(Attr#attr.def_p                     * Param),
	def_s                    = util:uround(Attr#attr.def_s                     * Param),
	hp_max                   = max(util:uround(Attr#attr.hp_max                    * Param), 1),
	speed                    = util:uround(Attr#attr.speed                     * Param),
	def                      = util:uround(Attr#attr.def                       * Param),
	hit_rate                 = util:uround(Attr#attr.hit_rate                  * Param),
	dodge_rate               = util:uround(Attr#attr.dodge_rate                * Param),
	crit_rate                = util:uround(Attr#attr.crit_rate                 * Param),
	crit_ratio               = util:uround(Attr#attr.crit_ratio                * Param),
	hit_magic                = util:uround(Attr#attr.hit_magic                 * Param),
	dodge_magic              = util:uround(Attr#attr.dodge_magic               * Param),
	tenacity                 = util:uround(Attr#attr.tenacity                  * Param),
	dam                      = util:uround(Attr#attr.dam                       * Param),
	res                      = util:uround(Attr#attr.res                       * Param),
	cure                     = util:uround(Attr#attr.cure                      * Param),
	be_cure                  = util:uround(Attr#attr.be_cure                   * Param),
	dam_p                    = util:uround(Attr#attr.dam_p                     * Param),
	dam_s                    = util:uround(Attr#attr.dam_s                     * Param),
	res_p                    = util:uround(Attr#attr.res_p                     * Param),
	res_s                    = util:uround(Attr#attr.res_s                     * Param),
	toughness                = util:uround(Attr#attr.toughness                 * Param)
}.

all_attr()->[atk, def_p, def_s, hp_max, hp, speed, def, hit_rate, dodge_rate, crit_rate, crit_ratio, hit_magic, dodge_magic, tenacity, atk_per, def_per, hp_max_per, dam, res, cure, be_cure, dam_p, dam_s, res_p, res_s, speed_per, def_p_per, def_s_per, toughness].