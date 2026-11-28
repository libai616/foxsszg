%%----------------------------------------------------
%% 此文件由数据工具生成 honor_data.xml
%% 称号数据
%%----------------------------------------------------
-module(honor_data).
-export([
	get/1,
	const/1
]).
-include("common.hrl").
-include("honor.hrl").

get(90003) -> 
	#honor_data{
		base_id = 90003
		,name = ?T("最强王者")
		,group = 1001
		,loss = [{50012,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 5760
		,is_panel = 1
		,attr = [{hp_max,1200},{atk,250}]
	};
get(90004) -> 
	#honor_data{
		base_id = 90004
		,name = ?T("星辰勇者")
		,group = 1002
		,loss = [{50013,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 5760
		,is_panel = 1
		,attr = [{hp_max,800},{atk,150}]
	};
get(90005) -> 
	#honor_data{
		base_id = 90005
		,name = ?T("苍蓝斗士")
		,group = 1003
		,loss = [{50014,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 5760
		,is_panel = 1
		,attr = [{hp_max,500},{atk,100}]
	};
get(90006) -> 
	#honor_data{
		base_id = 90006
		,name = ?T("大探险家")
		,group = 1004
		,loss = [{50101,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90007) -> 
	#honor_data{
		base_id = 90007
		,name = ?T("爬塔达人")
		,group = 1005
		,loss = [{50102,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90008) -> 
	#honor_data{
		base_id = 90008
		,name = ?T("竞技天王")
		,group = 1006
		,loss = [{50103,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90009) -> 
	#honor_data{
		base_id = 90009
		,name = ?T("地表最强")
		,group = 1007
		,loss = [{50104,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90010) -> 
	#honor_data{
		base_id = 90010
		,name = ?T("星耀之灵")
		,group = 1008
		,loss = [{50105,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90011) -> 
	#honor_data{
		base_id = 90011
		,name = ?T("最强英雄")
		,group = 1009
		,loss = [{50106,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90012) -> 
	#honor_data{
		base_id = 90012
		,name = ?T("翱游神界")
		,group = 1010
		,loss = [{50107,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90013) -> 
	#honor_data{
		base_id = 90013
		,name = ?T("寻宝专家")
		,group = 1033
		,loss = [{50108,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90100) -> 
	#honor_data{
		base_id = 90100
		,name = ?T("爬塔新手")
		,group = 1011
		,loss = [{50200,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 0
		,attr = [{hp_max,100},{atk,20}]
	};
get(90101) -> 
	#honor_data{
		base_id = 90101
		,name = ?T("节节攀升")
		,group = 1012
		,loss = [{50200,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 0
		,attr = [{hp_max,100},{atk,20},{def,15}]
	};
get(90102) -> 
	#honor_data{
		base_id = 90102
		,name = ?T("爬塔能手")
		,group = 1013
		,loss = [{50200,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 0
		,attr = [{hp_max,100},{atk,20},{def,15}]
	};
get(90103) -> 
	#honor_data{
		base_id = 90103
		,name = ?T("一览无穷")
		,group = 1014
		,loss = [{50200,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 0
		,attr = [{hp_max,200},{atk,40},{def,30}]
	};
get(90104) -> 
	#honor_data{
		base_id = 90104
		,name = ?T("突破天际")
		,group = 1015
		,loss = [{50200,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 0
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90105) -> 
	#honor_data{
		base_id = 90105
		,name = ?T("越战越勇")
		,group = 1016
		,loss = [{50200,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 0
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90106) -> 
	#honor_data{
		base_id = 90106
		,name = ?T("冠军之心")
		,group = 1017
		,loss = [{50301,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90401) -> 
	#honor_data{
		base_id = 90401
		,name = ?T("破军之巅")
		,group = 1018
		,loss = [{50401,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 1440
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90402) -> 
	#honor_data{
		base_id = 90402
		,name = ?T("不屈意志")
		,group = 1019
		,loss = [{50402,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 1440
		,is_panel = 1
		,attr = [{hp_max,200},{atk,40},{def,30}]
	};
get(90403) -> 
	#honor_data{
		base_id = 90403
		,name = ?T("初露锋芒")
		,group = 1020
		,loss = [{50403,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 1440
		,is_panel = 1
		,attr = [{hp_max,100},{atk,20},{def,15}]
	};
get(90501) -> 
	#honor_data{
		base_id = 90501
		,name = ?T("冰天雪地")
		,group = 1021
		,loss = [{50501,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,200},{atk,40},{def,30}]
	};
get(90502) -> 
	#honor_data{
		base_id = 90502
		,name = ?T("黑暗世界")
		,group = 1022
		,loss = [{50502,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,200},{atk,40},{def,30}]
	};
get(90601) -> 
	#honor_data{
		base_id = 90601
		,name = ?T("战场勇者")
		,group = 1023
		,loss = [{50601,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 1440
		,is_panel = 1
		,attr = [{hp_max,100},{atk,20},{def,15}]
	};
get(90602) -> 
	#honor_data{
		base_id = 90602
		,name = ?T("战场霸主")
		,group = 1024
		,loss = [{50602,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 1440
		,is_panel = 1
		,attr = [{hp_max,200},{atk,40},{def,30}]
	};
get(90603) -> 
	#honor_data{
		base_id = 90603
		,name = ?T("不败神话")
		,group = 1025
		,loss = [{50603,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 1440
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90701) -> 
	#honor_data{
		base_id = 90701
		,name = ?T("耀眼光芒")
		,group = 1026
		,loss = [{50111,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90702) -> 
	#honor_data{
		base_id = 90702
		,name = ?T("圣器王者")
		,group = 1027
		,loss = [{50112,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90703) -> 
	#honor_data{
		base_id = 90703
		,name = ?T("观星大师")
		,group = 1028
		,loss = [{50113,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90704) -> 
	#honor_data{
		base_id = 90704
		,name = ?T("试炼之王")
		,group = 1029
		,loss = [{50114,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90705) -> 
	#honor_data{
		base_id = 90705
		,name = ?T("英雄无敌")
		,group = 1030
		,loss = [{50115,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90706) -> 
	#honor_data{
		base_id = 90706
		,name = ?T("战力至上")
		,group = 1031
		,loss = [{50116,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90707) -> 
	#honor_data{
		base_id = 90707
		,name = ?T("最强土豪")
		,group = 1032
		,loss = [{50117,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90801) -> 
	#honor_data{
		base_id = 90801
		,name = ?T("万殿之巅")
		,group = 1050
		,loss = [{50701,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max_per,30},{atk_per,30}]
		,dynamic = 1
	};
get(90802) -> 
	#honor_data{
		base_id = 90802
		,name = ?T("泰坦神耀")
		,group = 1051
		,loss = [{50702,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
		,dynamic = 1
	};
get(90803) -> 
	#honor_data{
		base_id = 90803
		,name = ?T("瀚海星灵")
		,group = 1052
		,loss = [{50703,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max_per,10},{atk_per,10}]
		,dynamic = 1
	};
get(90901) -> 
	#honor_data{
		base_id = 90901
		,name = ?T("寻宝幸运星")
		,group = 1053
		,loss = [{50302,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90902) -> 
	#honor_data{
		base_id = 90902
		,name = ?T("最强幸运星")
		,group = 1054
		,loss = [{50303,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(90903) -> 
	#honor_data{
		base_id = 90903
		,name = ?T("神之眷顾")
		,group = 1055
		,loss = [{50304,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
	};
get(91001) -> 
	#honor_data{
		base_id = 91001
		,name = ?T("登峰造极")
		,group = 1056
		,loss = [{50801,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,1200},{atk,250}]
	};
get(91002) -> 
	#honor_data{
		base_id = 91002
		,name = ?T("名列前茅")
		,group = 1057
		,loss = [{50802,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,800},{atk,150}]
	};
get(91003) -> 
	#honor_data{
		base_id = 91003
		,name = ?T("天梯达人")
		,group = 1058
		,loss = [{50803,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,500},{atk,100}]
	};
get(92001) -> 
	#honor_data{
		base_id = 92001
		,name = ?T("闪烁之光")
		,group = 1060
		,loss = [{50305,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,300},{atk,60},{def,45}]
		,add_exp = 100
	};
get(99003) -> 
	#honor_data{
		base_id = 99003
		,name = ?T("花灯福愿")
		,group = 1061
		,loss = [{50901,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99004) -> 
	#honor_data{
		base_id = 99004
		,name = ?T("心动闪烁")
		,group = 1062
		,loss = [{50902,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99005) -> 
	#honor_data{
		base_id = 99005
		,name = ?T("缤纷夏日")
		,group = 1063
		,loss = [{50903,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99006) -> 
	#honor_data{
		base_id = 99006
		,name = ?T("英灵勇士")
		,group = 1064
		,loss = [{50904,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99007) -> 
	#honor_data{
		base_id = 99007
		,name = ?T("荣耀之光")
		,group = 1065
		,loss = [{50905,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99008) -> 
	#honor_data{
		base_id = 99008
		,name = ?T("冒险骑士团")
		,group = 1066
		,loss = [{50906,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99009) -> 
	#honor_data{
		base_id = 99009
		,name = ?T("冒险勇士")
		,group = 1067
		,loss = [{50907,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99010) -> 
	#honor_data{
		base_id = 99010
		,name = ?T("勇者归来")
		,group = 1068
		,loss = [{50908,1}]
		,overlap = 0
		,expire_type = 0
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99011) -> 
	#honor_data{
		base_id = 99011
		,name = ?T("潮汐猎人")
		,group = 1069
		,loss = [{50909,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99012) -> 
	#honor_data{
		base_id = 99012
		,name = ?T("神奏之音")
		,group = 1070
		,loss = [{50910,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99013) -> 
	#honor_data{
		base_id = 99013
		,name = ?T("一等学霸")
		,group = 1171
		,loss = [{50911,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99014) -> 
	#honor_data{
		base_id = 99014
		,name = ?T("花火映秋")
		,group = 1172
		,loss = [{50912,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99015) -> 
	#honor_data{
		base_id = 99015
		,name = ?T("神壕登场")
		,group = 1173
		,loss = [{50913,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99016) -> 
	#honor_data{
		base_id = 99016
		,name = ?T("奇妙之夜")
		,group = 1174
		,loss = [{50914,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99017) -> 
	#honor_data{
		base_id = 99017
		,name = ?T("雪舞冬季")
		,group = 1175
		,loss = [{50915,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99018) -> 
	#honor_data{
		base_id = 99018
		,name = ?T("王者之辉")
		,group = 1176
		,loss = [{50916,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99019) -> 
	#honor_data{
		base_id = 99019
		,name = ?T("重逢之旅")
		,group = 1177
		,loss = [{50917,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99020) -> 
	#honor_data{
		base_id = 99020
		,name = <<"2020">>
		,group = 1178
		,loss = [{50918,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(99021) -> 
	#honor_data{
		base_id = 99021
		,name = ?T("最强土豪")
		,group = 1179
		,loss = [{50919,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max,10},{atk,10}]
	};
get(99022) -> 
	#honor_data{
		base_id = 99022
		,name = ?T("踏雪花晨")
		,group = 1180
		,loss = [{50920,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 43200
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(91101) -> 
	#honor_data{
		base_id = 91101
		,name = ?T("超凡之巅")
		,group = 1071
		,loss = [{51001,1}]
		,overlap = 0
		,expire_type = 2
		,is_panel = 1
		,attr = [{hp_max_per,30},{atk_per,30}]
	};
get(91102) -> 
	#honor_data{
		base_id = 91102
		,name = ?T("灵耀王者")
		,group = 1072
		,loss = [{51002,1}]
		,overlap = 0
		,expire_type = 2
		,is_panel = 1
		,attr = [{hp_max_per,20},{atk_per,20}]
	};
get(91103) -> 
	#honor_data{
		base_id = 91103
		,name = ?T("洛辉宗师")
		,group = 1073
		,loss = [{51003,1}]
		,overlap = 0
		,expire_type = 2
		,is_panel = 1
		,attr = [{hp_max_per,10},{atk_per,10}]
	};
get(91201) -> 
	#honor_data{
		base_id = 91201
		,name = ?T("天启战神")
		,group = 1081
		,loss = [{51101,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,1200},{atk,250}]
	};
get(91202) -> 
	#honor_data{
		base_id = 91202
		,name = ?T("月耀领主")
		,group = 1082
		,loss = [{51102,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,800},{atk,150}]
	};
get(91203) -> 
	#honor_data{
		base_id = 91203
		,name = ?T("星灵勇者")
		,group = 1083
		,loss = [{51103,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,500},{atk,100}]
	};
get(91301) -> 
	#honor_data{
		base_id = 91301
		,name = ?T("闪耀群星")
		,group = 1091
		,loss = [{51201,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,1200},{atk,250}]
	};
get(91302) -> 
	#honor_data{
		base_id = 91302
		,name = ?T("荣耀军团")
		,group = 1092
		,loss = [{51202,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,800},{atk,150}]
	};
get(91303) -> 
	#honor_data{
		base_id = 91303
		,name = ?T("强强联合")
		,group = 1093
		,loss = [{51203,1}]
		,overlap = 0
		,expire_type = 1
		,expire_time = 10080
		,is_panel = 1
		,attr = [{hp_max,500},{atk,100}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.


const(_Info)-> ?ERR("const_data_not_exist===>~w", [_Info]), undefined.