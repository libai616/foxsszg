%%----------------------------------------------------
%% 此文件由数据工具生成 skill_part2_data.xml
%% skill配置数据
%%----------------------------------------------------
-module(skill_part2_data).
-export([
	list_ids/0,
	get_skill/1,
	get_effect/1,
	get_skill_id_by_group/2
]).
-include("skill.hrl").
-include("common.hrl").

list_ids()->[207001, 207101, 207102, 207103, 207104, 207105, 207106, 207107, 207108, 207109, 207110, 207201, 207202, 207203, 207204, 207205, 207206, 207207, 207208, 207209, 207210, 207301, 500001, 600001, 600011, 600021, 600031, 600041, 600051, 600061, 600071, 600081, 600091, 600101, 601001, 601002, 650011, 650021, 650031, 650041, 650051, 650061, 650071, 650081, 650091, 650101, 650111, 650121, 650131, 650141, 650151, 660011, 660021, 660031, 660041, 660051, 660061, 660071, 660081, 660091, 660101, 660111, 660121, 660131, 660141, 660151, 660161, 660171, 660181, 660191, 670011, 670021, 670031, 670041, 670101, 670201, 670301, 670401, 670501, 670601, 670701, 670801, 670901, 671001, 671101, 671201, 671301, 671401, 671501, 671601, 700001, 700011, 700021, 700031, 700041, 700051, 700061, 700071, 700081, 700091, 700101, 700111, 700121, 700131, 700141, 700151, 700161, 700171, 700181, 700191, 700201, 700211, 700221, 700231, 700241, 700251, 700261, 700271, 700281, 700291, 700301, 700311, 700321, 700331, 700341, 700351, 700361, 700371, 700381, 700391, 700401, 700411, 700421, 700431, 700441, 700451, 701001, 701011, 701021, 701031, 701041, 701051, 701061, 701071, 700002, 700012, 700022, 700032, 700042, 700052, 700062, 700072, 700082, 700092, 700102, 700112, 700122, 700132, 700142, 700152, 700162, 700172, 700182, 700192, 700202, 700212, 700222, 700232, 700242, 700252, 700262, 700272, 700282, 700292, 700302, 700312, 700322, 700332, 700342, 700352, 700003, 700013, 700023, 700033, 700043, 700053, 700063, 700073, 700083, 700093, 700103, 700113, 700123, 700133, 700143, 700153, 700163, 700173, 700183, 700193, 700203, 700213, 700223, 700233, 700243, 700253, 700263, 700273, 700283, 700293, 700303, 700313, 700323, 700333, 700343, 700353, 700363, 700373, 700383, 700393, 700403, 700413, 700423, 700433, 700443, 700453, 701003, 701013, 701023, 701033, 701043, 701053, 701063, 701073, 700004, 700014, 700024, 700034, 700044, 700054, 700064, 700074, 700084, 700094, 700104, 700114, 700124, 700134, 700144, 700154, 700164, 700174, 700184, 700194, 700204, 700214, 700224, 700234, 700244, 700254, 700264, 700274, 700284, 700294, 700304, 700314, 700324, 700334, 700344, 700354, 700005, 700015, 700025, 700035, 700045, 700055, 700065, 700075, 700085, 700095, 700105, 700115, 700125, 700135, 700145, 700155, 700165, 700175, 700185, 700195, 700205, 700215, 700225, 700235, 700245, 700255, 700265, 700275, 700285, 700295, 700305, 700315, 700325, 700335, 700345, 700355, 700365, 700375, 700385, 700395, 700405, 700415, 700425, 700435, 700445, 700455, 701005, 701015, 701025, 701035, 701045, 701055, 701065, 701075, 700901, 700219, 750000, 750001, 750002, 750008, 750100, 750101, 750102, 750200, 750201, 750202, 750209, 750300, 750301, 750302, 750400, 750401, 750402, 750500, 750501, 750502, 750600, 750601, 750602, 750700, 750701, 750702, 750800, 750801, 750802, 750900, 750901, 750902, 751000, 751001, 751002, 751100, 751101, 751102, 761001, 761002, 761003, 761004, 761005, 761006, 761007, 761008, 761009, 761010, 762001, 762002, 762003, 762004, 762005, 762006, 762007, 762008, 762009, 762010, 763001, 763002, 763003, 763004, 763005, 763006, 763007, 763008, 763009, 763010, 764001, 764002, 764003, 764004, 764005, 764006, 764007, 764008, 764009, 764010, 771001, 771002, 771003, 771004, 771005, 771006, 771007, 771008, 771009, 771010, 772001, 772002, 772003, 772004, 772005, 772006, 772007, 772008, 772009, 772010, 773001, 773002, 773003, 773004, 773005, 773006, 773007, 773008, 773009, 773010, 774001, 774002, 774003, 774004, 774005, 774006, 774007, 774008, 774009, 774010, 775001, 775002, 775003, 775004, 775005, 775006, 775007, 775008, 775009, 775010, 776001, 776002, 776003, 776004, 776005, 776006, 776007, 776008, 776009, 776010, 800011, 800021, 800031, 800041, 800051, 800061, 800071, 800081, 800091, 800101, 800111, 800121, 800131, 800141, 800151, 810001, 810011, 810021, 810031, 810041, 810051, 810061, 810071, 810081, 810091, 810101, 810111, 810121, 810131, 810141, 810151, 811002, 811012, 811022, 811032, 811042, 811052, 811062, 811072, 811082, 811092, 811102, 811112, 811122, 811132, 811142, 811152, 812003, 812013, 812023, 812033, 812043, 812053, 812063, 812073, 812083, 812093, 812103, 812113, 812123, 812133, 812143, 812153, 820010, 820020, 820030, 820110, 820120, 820130, 820210, 820220, 820230, 835001, 835002, 835003, 835011, 835012, 835013, 835021, 835022, 835023, 835031, 835032, 835033, 835041, 835042, 835043, 835051, 835052, 835053, 835061, 835062, 835063, 835071, 835072, 835073, 835081, 835082, 835083, 835091, 835092, 835093, 835101, 835102, 835103, 835111, 835112, 835113, 835121, 835122, 835123, 835131, 835132, 835133, 835141, 835142, 835143, 835151, 835152, 835153, 835161, 835162, 835163, 835171, 835172, 835173, 835181, 835182, 835183, 835191, 835192, 835193, 835201, 835202, 835203, 835211, 835212, 835213, 835221, 835222, 835223, 835231, 835232, 835233, 835241, 835242, 835243, 900011, 900021, 900031, 900041, 900051, 900061, 900071, 900081, 900091, 900101, 900111, 900121, 900131, 900141, 900151, 900161, 900171, 900181, 901001, 901011, 901021, 901091, 901041, 901051, 901061, 901071, 901081, 901101, 901111, 901121, 901131, 901141, 901151, 901161, 901171, 901181, 901191, 901201, 901211, 901221, 901231, 910000, 910010, 910020, 910040, 901031, 902601, 801001, 801002, 801003, 801004, 801005, 801006, 801007, 801008, 801009, 801010, 801011, 801012, 801101, 801102, 801103, 801104, 801105, 801106, 801107, 801108, 801109, 801110, 801111, 801112, 801201, 801202, 801203, 801204, 801205, 801206, 801207, 801208, 801209, 801210, 801211, 801212, 801301, 801302, 801303, 801304, 801305, 801306, 801307, 801308, 801309, 801310, 801311, 801312, 801401, 801402, 801403, 801404, 801405, 801406, 801407, 801408, 801409, 801410, 801411, 801412, 802001, 802002, 802003, 802004, 802005, 802006, 802007, 802008, 802009, 802010, 802011, 802012, 802101, 802102, 802103, 802104, 802105, 802106, 802107, 802108, 802109, 802110, 802111, 802112, 802201, 802202, 802203, 802204, 802205, 802206, 802207, 802208, 802209, 802210, 802211, 802212, 802301, 802302, 802303, 802304, 802305, 802306, 802307, 802308, 802309, 802310, 802311, 802312, 802401, 802402, 802403, 802404, 802405, 802406, 802407, 802408, 802409, 802410, 802411, 802412, 803001, 803002, 803003, 803004, 803005, 803006, 803007, 803008, 803009, 803010, 803011, 803012, 803101, 803102, 803103, 803104, 803105, 803106, 803107, 803108, 803109, 803110, 803111, 803112, 803201, 803202, 803203, 803204, 803205, 803206, 803207, 803208, 803209, 803210, 803211, 803212, 803301, 803302, 803303, 803304, 803305, 803306, 803307, 803308, 803309, 803310, 803311, 803312, 803401, 803402, 803403, 803404, 803405, 803406, 803407, 803408, 803409, 803410, 803411, 803412, 805001, 805002, 805003, 805004, 805005, 805006, 805007, 805008, 805009, 805010, 805011, 805012, 805101, 805102, 805103, 805104, 805105, 805106, 805107, 805108, 805109, 805110, 805111, 805112, 805201, 805202, 805203, 805204, 805205, 805206, 805207, 805208, 805209, 805210, 805211, 805212, 805301, 805302, 805303, 805304, 805305, 805306, 805307, 805308, 805309, 805310, 805311, 805312, 805401, 805402, 805403, 805404, 805405, 805406, 805407, 805408, 805409, 805410, 805411, 805412, 807001, 807002, 807003, 807004, 807005, 807006, 807007, 807008, 807009, 807010, 807011, 807012, 807101, 807102, 807103, 807104, 807105, 807106, 807107, 807108, 807109, 807110, 807111, 807112, 807201, 807202, 807203, 807204, 807205, 807206, 807207, 807208, 807209, 807210, 807211, 807212, 807301, 807302, 807303, 807304, 807305, 807306, 807307, 807308, 807309, 807310, 807311, 807312, 807401, 807402, 807403, 807404, 807405, 807406, 807407, 807408, 807409, 807410, 807411, 807412, 1000101, 1000102, 1000103, 1000104, 1000105, 1000106, 1000107, 1000108, 1000109, 1000110, 1000111, 1000112, 1000113, 1000114, 1000115, 1000116, 1000117, 1000118, 1000119, 1000120, 1000121, 1000122, 1000123, 1000124, 1000125, 1000126, 1000127, 1000128, 1000129, 1000130, 1000131, 1000132, 1000133, 1000134, 1000135, 1000136, 1000137, 1000138, 1000139, 1000140, 1000201, 1000202, 1000203, 1000204, 1000205, 1000206, 1000207, 1000208, 1000209, 1000210, 1000211, 1000212, 1000213, 1000214, 1000215, 1000216, 1000217, 1000218, 1000219, 1000220, 1000221, 1000222, 1000223, 1000224, 1000225, 1000226, 1000227, 1000228, 1000229, 1000230, 1000231, 1000232, 1000233, 1000234, 1000235, 1000236, 1000237, 1000238, 1000239, 1000240, 1000301, 1000302, 1000303, 1000304, 1000305, 1000306, 1000307, 1000308, 1000309, 1000310, 1000311, 1000312, 1000313, 1000314, 1000315, 1000316, 1000317, 1000318, 1000319, 1000320, 1000321, 1000322, 1000323, 1000324, 1000325, 1000326, 1000327, 1000328, 1000329, 1000330, 1000331, 1000332, 1000333, 1000334, 1000335, 1000336, 1000337, 1000338, 1000339, 1000340, 1000401, 1000402, 1000403, 1000404, 1000405, 1000406, 1000407, 1000408, 1000409, 1000410, 1000411, 1000412, 1000413, 1000414, 1000415, 1000416, 1000417, 1000418, 1000419, 1000420, 1000421, 1000422, 1000423, 1000424, 1000425, 1000426, 1000427, 1000428, 1000429, 1000430, 1000431, 1000432, 1000433, 1000434, 1000435, 1000436, 1000437, 1000438, 1000439, 1000440, 1001101, 1001102, 1001103, 1001104, 1001105, 1001106, 1001107, 1001108, 1001201, 1001202, 1001203, 1001204, 1001205, 1001206, 1001207, 1001208, 1001301, 1001302, 1001303, 1001304, 1001305, 1001306, 1001307, 1001308, 1001401, 1001402, 1001403, 1001404, 1001405, 1001406, 1001407, 1001408].

get_skill(207001) -> 
	#skill_data{
		bid = 207001
		,name = ?T("普通攻击")
		,owner = ?T("月之骑士")
		,group = 20700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2070001]
	};
get_skill(207101) -> 
	#skill_data{
		bid = 207101
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071001,2071101,2071201]
	};
get_skill(207102) -> 
	#skill_data{
		bid = 207102
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071002,2071101,2071201]
	};
get_skill(207103) -> 
	#skill_data{
		bid = 207103
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071003,2071101,2071201]
	};
get_skill(207104) -> 
	#skill_data{
		bid = 207104
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071004,2071101,2071201]
	};
get_skill(207105) -> 
	#skill_data{
		bid = 207105
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071005,2071101,2071201]
	};
get_skill(207106) -> 
	#skill_data{
		bid = 207106
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071006,2071101,2071201]
	};
get_skill(207107) -> 
	#skill_data{
		bid = 207107
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071007,2071101,2071201]
	};
get_skill(207108) -> 
	#skill_data{
		bid = 207108
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071008,2071101,2071201]
	};
get_skill(207109) -> 
	#skill_data{
		bid = 207109
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 207110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071009,2071101,2071201]
	};
get_skill(207110) -> 
	#skill_data{
		bid = 207110
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 20710
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2071010,2071101,2071201]
	};
get_skill(207201) -> 
	#skill_data{
		bid = 207201
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072001,2072101]
	};
get_skill(207202) -> 
	#skill_data{
		bid = 207202
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072002,2072101]
	};
get_skill(207203) -> 
	#skill_data{
		bid = 207203
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072003,2072101]
	};
get_skill(207204) -> 
	#skill_data{
		bid = 207204
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072004,2072101]
	};
get_skill(207205) -> 
	#skill_data{
		bid = 207205
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072005,2072101]
	};
get_skill(207206) -> 
	#skill_data{
		bid = 207206
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072006,2072101]
	};
get_skill(207207) -> 
	#skill_data{
		bid = 207207
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072007,2072101]
	};
get_skill(207208) -> 
	#skill_data{
		bid = 207208
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072008,2072101]
	};
get_skill(207209) -> 
	#skill_data{
		bid = 207209
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 207210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072009,2072101]
	};
get_skill(207210) -> 
	#skill_data{
		bid = 207210
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 20720
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [2072010,2072101]
	};
get_skill(207301) -> 
	#skill_data{
		bid = 207301
		,name = ?T("普通攻击")
		,owner = ?T("月之骑士")
		,group = 20730
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2073001]
	};
get_skill(500001) -> 
	#skill_data{
		bid = 500001
		,name = ?T("攻击带吸血")
		,owner = ?T("通用被动")
		,group = 50000
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
	};
get_skill(600001) -> 
	#skill_data{
		bid = 600001
		,name = ?T("攻击提升")
		,owner = ?T("无尽试炼")
		,group = 60000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000001]
	};
get_skill(600011) -> 
	#skill_data{
		bid = 600011
		,name = ?T("暴击提升")
		,owner = ?T("无尽试炼")
		,group = 60001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000101]
	};
get_skill(600021) -> 
	#skill_data{
		bid = 600021
		,name = ?T("暴击伤害提升")
		,owner = ?T("无尽试炼")
		,group = 60002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000201]
	};
get_skill(600031) -> 
	#skill_data{
		bid = 600031
		,name = ?T("防御提升")
		,owner = ?T("无尽试炼")
		,group = 60003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000301]
	};
get_skill(600041) -> 
	#skill_data{
		bid = 600041
		,name = ?T("抗暴提升")
		,owner = ?T("无尽试炼")
		,group = 60004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000401]
	};
get_skill(600051) -> 
	#skill_data{
		bid = 600051
		,name = ?T("效果抵抗提升")
		,owner = ?T("无尽试炼")
		,group = 60005
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000501]
	};
get_skill(600061) -> 
	#skill_data{
		bid = 600061
		,name = ?T("被治疗提升")
		,owner = ?T("无尽试炼")
		,group = 60006
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000601]
	};
get_skill(600071) -> 
	#skill_data{
		bid = 600071
		,name = ?T("复活")
		,owner = ?T("无尽试炼")
		,group = 60007
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = dead_ally
		,count = 1
		,effect_list = [6000701]
	};
get_skill(600081) -> 
	#skill_data{
		bid = 600081
		,name = ?T("生命恢复")
		,owner = ?T("无尽试炼")
		,group = 60008
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000801]
	};
get_skill(600091) -> 
	#skill_data{
		bid = 600091
		,name = ?T("增加速度")
		,owner = ?T("无尽试炼")
		,group = 60009
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6000901]
	};
get_skill(600101) -> 
	#skill_data{
		bid = 600101
		,name = ?T("增加闪躲")
		,owner = ?T("无尽试炼")
		,group = 60010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [6001001]
	};
get_skill(601001) -> 
	#skill_data{
		bid = 601001
		,name = ?T("伤害提升")
		,owner = ?T("元素圣殿")
		,group = 60101
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [6010001]
	};
get_skill(601002) -> 
	#skill_data{
		bid = 601002
		,name = ?T("减攻击")
		,owner = ?T("元素圣殿")
		,group = 60102
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [6010002]
	};
get_skill(650011) -> 
	#skill_data{
		bid = 650011
		,name = ?T("光系强化")
		,owner = ?T("活动副本")
		,group = 65001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500011]
	};
get_skill(650021) -> 
	#skill_data{
		bid = 650021
		,name = ?T("暗系强化")
		,owner = ?T("活动副本")
		,group = 65002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500021]
	};
get_skill(650031) -> 
	#skill_data{
		bid = 650031
		,name = ?T("风系强化")
		,owner = ?T("活动副本")
		,group = 65003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500031]
	};
get_skill(650041) -> 
	#skill_data{
		bid = 650041
		,name = ?T("水系强化")
		,owner = ?T("活动副本")
		,group = 65004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500041]
	};
get_skill(650051) -> 
	#skill_data{
		bid = 650051
		,name = ?T("火系强化")
		,owner = ?T("活动副本")
		,group = 65005
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500051]
	};
get_skill(650061) -> 
	#skill_data{
		bid = 650061
		,name = ?T("物理强化")
		,owner = ?T("活动副本")
		,group = 65006
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500061]
	};
get_skill(650071) -> 
	#skill_data{
		bid = 650071
		,name = ?T("魔法强化")
		,owner = ?T("活动副本")
		,group = 65007
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500071]
	};
get_skill(650081) -> 
	#skill_data{
		bid = 650081
		,name = ?T("诅咒沙漏")
		,owner = ?T("活动副本")
		,group = 65008
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = self
		,count = 1
		,effect_list = [6500081]
	};
get_skill(650091) -> 
	#skill_data{
		bid = 650091
		,name = ?T("控制增伤")
		,owner = ?T("活动副本")
		,group = 65009
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [6500091]
	};
get_skill(650101) -> 
	#skill_data{
		bid = 650101
		,name = ?T("治疗提升")
		,owner = ?T("活动副本")
		,group = 65010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500101]
	};
get_skill(650111) -> 
	#skill_data{
		bid = 650111
		,name = ?T("免伤提升")
		,owner = ?T("活动副本")
		,group = 65011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500111]
	};
get_skill(650121) -> 
	#skill_data{
		bid = 650121
		,name = ?T("治疗伤害敌人")
		,owner = ?T("活动副本")
		,group = 65012
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = self
		,count = 1
		,effect_list = [6500121]
	};
get_skill(650131) -> 
	#skill_data{
		bid = 650131
		,name = ?T("免控")
		,owner = ?T("活动副本")
		,group = 65013
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500131]
	};
get_skill(650141) -> 
	#skill_data{
		bid = 650141
		,name = ?T("物理免疫")
		,owner = ?T("活动副本")
		,group = 65014
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500141]
	};
get_skill(650151) -> 
	#skill_data{
		bid = 650151
		,name = ?T("魔法免疫")
		,owner = ?T("活动副本")
		,group = 65015
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6500151]
	};
get_skill(660011) -> 
	#skill_data{
		bid = 660011
		,name = ?T("魔法伤害强化")
		,owner = ?T("活动副本")
		,group = 66001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6600011]
	};
get_skill(660021) -> 
	#skill_data{
		bid = 660021
		,name = ?T("物理伤害强化")
		,owner = ?T("活动副本")
		,group = 66002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6600021]
	};
get_skill(660031) -> 
	#skill_data{
		bid = 660031
		,name = ?T("魔法伤害强化")
		,owner = ?T("活动副本")
		,group = 66003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6600031]
	};
get_skill(660041) -> 
	#skill_data{
		bid = 660041
		,name = ?T("控制伤害强化")
		,owner = ?T("活动副本")
		,group = 66004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [6600041]
	};
get_skill(660051) -> 
	#skill_data{
		bid = 660051
		,name = ?T("治疗提升")
		,owner = ?T("活动副本")
		,group = 66005
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6600051]
	};
get_skill(660061) -> 
	#skill_data{
		bid = 660061
		,name = ?T("火系伤害提升200%")
		,owner = ?T("活动副本")
		,group = 66006
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600061]
	};
get_skill(660071) -> 
	#skill_data{
		bid = 660071
		,name = ?T("水系伤害提升200%")
		,owner = ?T("活动副本")
		,group = 66007
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600071]
	};
get_skill(660081) -> 
	#skill_data{
		bid = 660081
		,name = ?T("风系伤害提升200%")
		,owner = ?T("活动副本")
		,group = 66008
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600081]
	};
get_skill(660091) -> 
	#skill_data{
		bid = 660091
		,name = ?T("治疗伤害敌人")
		,owner = ?T("活动副本")
		,group = 66009
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600091]
	};
get_skill(660101) -> 
	#skill_data{
		bid = 660101
		,name = ?T("诅咒沙漏")
		,owner = ?T("活动副本")
		,group = 66010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600101]
	};
get_skill(660111) -> 
	#skill_data{
		bid = 660111
		,name = ?T("生命值增伤")
		,owner = ?T("活动副本")
		,group = 66011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600111]
	};
get_skill(660121) -> 
	#skill_data{
		bid = 660121
		,name = ?T("火系伤害提升100%")
		,owner = ?T("活动副本")
		,group = 66012
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600121]
	};
get_skill(660131) -> 
	#skill_data{
		bid = 660131
		,name = ?T("水系伤害提升100%")
		,owner = ?T("活动副本")
		,group = 66013
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600131]
	};
get_skill(660141) -> 
	#skill_data{
		bid = 660141
		,name = ?T("物理伤害提升100%")
		,owner = ?T("活动副本")
		,group = 66014
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600141]
	};
get_skill(660151) -> 
	#skill_data{
		bid = 660151
		,name = ?T("初始半血")
		,owner = ?T("活动副本")
		,group = 66015
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600151]
	};
get_skill(660161) -> 
	#skill_data{
		bid = 660161
		,name = ?T("英雄免控")
		,owner = ?T("活动副本")
		,group = 66016
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600161]
	};
get_skill(660171) -> 
	#skill_data{
		bid = 660171
		,name = ?T("暗系伤害提升100%")
		,owner = ?T("活动副本")
		,group = 66017
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600171]
	};
get_skill(660181) -> 
	#skill_data{
		bid = 660181
		,name = ?T("风系伤害提升100%")
		,owner = ?T("活动副本")
		,group = 66018
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600181]
	};
get_skill(660191) -> 
	#skill_data{
		bid = 660191
		,name = ?T("光系伤害提升100%")
		,owner = ?T("活动副本")
		,group = 66019
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [6600191]
	};
get_skill(670011) -> 
	#skill_data{
		bid = 670011
		,name = ?T("伤害提升50%")
		,owner = ?T("活动副本")
		,group = 67001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6700011]
	};
get_skill(670021) -> 
	#skill_data{
		bid = 670021
		,name = ?T("攻击提升")
		,owner = ?T("活动副本")
		,group = 67002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [6700021]
	};
get_skill(670031) -> 
	#skill_data{
		bid = 670031
		,name = ?T("伤害提升500%")
		,owner = ?T("活动副本")
		,group = 67003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6700031]
	};
get_skill(670041) -> 
	#skill_data{
		bid = 670041
		,name = ?T("免疫控制")
		,owner = ?T("活动副本")
		,group = 67004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [6700041]
	};
get_skill(670101) -> 
	#skill_data{
		bid = 670101
		,name = ?T("箭雨")
		,owner = ?T("万圣节射手")
		,group = 67010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6701001]
	};
get_skill(670201) -> 
	#skill_data{
		bid = 670201
		,name = ?T("冰灵术")
		,owner = ?T("万圣节女学徒")
		,group = 67020
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6702001]
	};
get_skill(670301) -> 
	#skill_data{
		bid = 670301
		,name = ?T("高压水柱")
		,owner = ?T("万圣节魔法使")
		,group = 67030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6703001]
	};
get_skill(670401) -> 
	#skill_data{
		bid = 670401
		,name = ?T("赤炎漩涡")
		,owner = ?T("万圣节伯爵")
		,group = 67040
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6704001]
	};
get_skill(670501) -> 
	#skill_data{
		bid = 670501
		,name = ?T("死灵巫术")
		,owner = ?T("万圣节死灵巫师")
		,group = 67050
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6705001]
	};
get_skill(670601) -> 
	#skill_data{
		bid = 670601
		,name = ?T("火焰风暴")
		,owner = ?T("万圣节鸟人")
		,group = 67060
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6706001]
	};
get_skill(670701) -> 
	#skill_data{
		bid = 670701
		,name = ?T("地狱烈焰")
		,owner = ?T("万圣节火怪")
		,group = 67070
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6707001]
	};
get_skill(670801) -> 
	#skill_data{
		bid = 670801
		,name = ?T("破灭之咒")
		,owner = ?T("万圣节犬法使")
		,group = 67080
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6708001]
	};
get_skill(670901) -> 
	#skill_data{
		bid = 670901
		,name = ?T("树妖魔法")
		,owner = ?T("万圣节树妖")
		,group = 67090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6709001]
	};
get_skill(671001) -> 
	#skill_data{
		bid = 671001
		,name = ?T("狂风")
		,owner = ?T("万圣节老者")
		,group = 67100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6710001]
	};
get_skill(671101) -> 
	#skill_data{
		bid = 671101
		,name = ?T("巫术秘药")
		,owner = ?T("万圣节牛头人")
		,group = 67110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [6711001]
	};
get_skill(671201) -> 
	#skill_data{
		bid = 671201
		,name = ?T("松鼠轰击")
		,owner = ?T("万圣节糖果小偷")
		,group = 67120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6712001]
	};
get_skill(671301) -> 
	#skill_data{
		bid = 671301
		,name = ?T("剧毒巫术")
		,owner = ?T("万圣节女巫")
		,group = 67130
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6713001]
	};
get_skill(671401) -> 
	#skill_data{
		bid = 671401
		,name = ?T("疯狂屠戮")
		,owner = ?T("火枪艾克")
		,group = 67140
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6714001]
	};
get_skill(671501) -> 
	#skill_data{
		bid = 671501
		,name = ?T("暗言术")
		,owner = ?T("万圣节神秘人")
		,group = 67150
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6715001]
	};
get_skill(671601) -> 
	#skill_data{
		bid = 671601
		,name = ?T("湮影暴斩")
		,owner = ?T("万圣节猛男")
		,group = 67160
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [6716001]
	};
get_skill(700001) -> 
	#skill_data{
		bid = 700001
		,name = ?T("初级魔力")
		,owner = ?T("通用被动")
		,group = 70000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_s,50},{atk,60}]
		,power = 500
	};
get_skill(700011) -> 
	#skill_data{
		bid = 700011
		,name = ?T("初级神力")
		,owner = ?T("通用被动")
		,group = 70001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_p,50},{atk,60}]
		,power = 500
	};
get_skill(700021) -> 
	#skill_data{
		bid = 700021
		,name = ?T("初级追击")
		,owner = ?T("通用被动")
		,group = 70002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000201]
		,power = 700
	};
get_skill(700031) -> 
	#skill_data{
		bid = 700031
		,name = ?T("初级暴追")
		,owner = ?T("通用被动")
		,group = 70003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000301]
		,power = 700
	};
get_skill(700041) -> 
	#skill_data{
		bid = 700041
		,name = ?T("初级暴怒")
		,owner = ?T("通用被动")
		,group = 70004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_ratio,100}]
		,power = 0
	};
get_skill(700051) -> 
	#skill_data{
		bid = 700051
		,name = ?T("初级狂暴")
		,owner = ?T("通用被动")
		,group = 70005
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_rate,50}]
		,power = 0
	};
get_skill(700061) -> 
	#skill_data{
		bid = 700061
		,name = ?T("初级战意")
		,owner = ?T("通用被动")
		,group = 70006
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7000601]
		,power = 700
	};
get_skill(700071) -> 
	#skill_data{
		bid = 700071
		,name = ?T("初级迅捷")
		,owner = ?T("通用被动")
		,group = 70007
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,30},{speed,10}]
		,power = 180
	};
get_skill(700081) -> 
	#skill_data{
		bid = 700081
		,name = ?T("初级回音")
		,owner = ?T("通用被动")
		,group = 70008
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = self
		,count = 1
		,effect_list = [7000801]
		,power = 700
	};
get_skill(700091) -> 
	#skill_data{
		bid = 700091
		,name = ?T("初级降临")
		,owner = ?T("通用被动")
		,group = 70009
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = alive_enemy
		,count = 1
		,effect_list = [7000901]
		,power = 700
	};
get_skill(700101) -> 
	#skill_data{
		bid = 700101
		,name = ?T("初级降疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001001]
		,power = 700
	};
get_skill(700111) -> 
	#skill_data{
		bid = 700111
		,name = ?T("初级灭魂")
		,owner = ?T("通用被动")
		,group = 70011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001101,7001111]
		,power = 700
	};
get_skill(700121) -> 
	#skill_data{
		bid = 700121
		,name = ?T("初级驱散")
		,owner = ?T("通用被动")
		,group = 70012
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001201]
		,power = 700
	};
get_skill(700131) -> 
	#skill_data{
		bid = 700131
		,name = ?T("初级冲击")
		,owner = ?T("通用被动")
		,group = 70013
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001301]
		,power = 700
		,priority = 1
	};
get_skill(700141) -> 
	#skill_data{
		bid = 700141
		,name = ?T("初级挑衅")
		,owner = ?T("通用被动")
		,group = 70014
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001401]
		,power = 700
	};
get_skill(700151) -> 
	#skill_data{
		bid = 700151
		,name = ?T("初级减速")
		,owner = ?T("通用被动")
		,group = 70015
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001501]
		,power = 700
	};
get_skill(700161) -> 
	#skill_data{
		bid = 700161
		,name = ?T("初级荣光")
		,owner = ?T("通用被动")
		,group = 70016
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7001601]
		,power = 700
	};
get_skill(700171) -> 
	#skill_data{
		bid = 700171
		,name = ?T("初级闪避")
		,owner = ?T("通用被动")
		,group = 70017
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001701]
		,add_attr = [{dodge_rate,60}]
		,power = 700
	};
get_skill(700181) -> 
	#skill_data{
		bid = 700181
		,name = ?T("初级镇压")
		,owner = ?T("通用被动")
		,group = 70018
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001801]
		,power = 700
	};
get_skill(700191) -> 
	#skill_data{
		bid = 700191
		,name = ?T("初级精准")
		,owner = ?T("通用被动")
		,group = 70019
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001901]
		,add_attr = [{hit_rate,60}]
		,power = 700
	};
get_skill(700201) -> 
	#skill_data{
		bid = 700201
		,name = ?T("初级净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7002001]
		,power = 700
	};
get_skill(700211) -> 
	#skill_data{
		bid = 700211
		,name = ?T("初级抗控")
		,owner = ?T("通用被动")
		,group = 70021
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,40}]
		,power = 0
	};
get_skill(700221) -> 
	#skill_data{
		bid = 700221
		,name = ?T("初级再生")
		,owner = ?T("通用被动")
		,group = 70022
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7002201]
		,power = 700
	};
get_skill(700231) -> 
	#skill_data{
		bid = 700231
		,name = ?T("初级保命")
		,owner = ?T("通用被动")
		,group = 70023
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = [{round_limit, 3},{wave_limit, 3}]
		,target = alive_enemy
		,count = 1
		,effect_list = [7002301]
		,power = 700
		,priority = -4
	};
get_skill(700241) -> 
	#skill_data{
		bid = 700241
		,name = ?T("初级神佑")
		,owner = ?T("通用被动")
		,group = 70024
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [7002401]
		,power = 700
		,priority = -3
	};
get_skill(700251) -> 
	#skill_data{
		bid = 700251
		,name = ?T("初级抗暴")
		,owner = ?T("通用被动")
		,group = 70025
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{tenacity,50}]
		,power = 0
	};
get_skill(700261) -> 
	#skill_data{
		bid = 700261
		,name = ?T("初级魔免")
		,owner = ?T("通用被动")
		,group = 70026
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_s,50}]
		,power = 700
	};
get_skill(700271) -> 
	#skill_data{
		bid = 700271
		,name = ?T("初级铁甲")
		,owner = ?T("通用被动")
		,group = 70027
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_p,50}]
		,power = 700
	};
get_skill(700281) -> 
	#skill_data{
		bid = 700281
		,name = ?T("初级神体")
		,owner = ?T("通用被动")
		,group = 70028
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [7002801]
		,power = 700
	};
get_skill(700291) -> 
	#skill_data{
		bid = 700291
		,name = ?T("初级生机")
		,owner = ?T("通用被动")
		,group = 70029
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{cure,50},{be_cure,50}]
		,power = 700
	};
get_skill(700301) -> 
	#skill_data{
		bid = 700301
		,name = ?T("初级迟缓")
		,owner = ?T("通用被动")
		,group = 70030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,-100},{hp_max_per,30}]
		,power = 700
	};
get_skill(700311) -> 
	#skill_data{
		bid = 700311
		,name = ?T("初级穿透")
		,owner = ?T("通用被动")
		,group = 70031
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7003101]
		,power = 700
	};
get_skill(700321) -> 
	#skill_data{
		bid = 700321
		,name = ?T("初级命中")
		,owner = ?T("通用被动")
		,group = 70032
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,30},{crit_rate,-100}]
		,power = 1860
	};
get_skill(700331) -> 
	#skill_data{
		bid = 700331
		,name = ?T("初级猛攻")
		,owner = ?T("通用被动")
		,group = 70033
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,atk,2000,10}]
		,power = 0
	};
get_skill(700341) -> 
	#skill_data{
		bid = 700341
		,name = ?T("初级坚守")
		,owner = ?T("通用被动")
		,group = 70034
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,def,2000,10}]
		,power = 0
	};
get_skill(700351) -> 
	#skill_data{
		bid = 700351
		,name = ?T("初级强壮")
		,owner = ?T("通用被动")
		,group = 70035
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,hp_max,10000,50}]
		,power = 0
	};
get_skill(700361) -> 
	#skill_data{
		bid = 700361
		,name = ?T("初级护盾")
		,owner = ?T("通用被动")
		,group = 70036
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_ally
		,count = 1
		,effect_list = [7003601]
		,power = 700
	};
get_skill(700371) -> 
	#skill_data{
		bid = 700371
		,name = ?T("初级清心")
		,owner = ?T("通用被动")
		,group = 70037
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_revive_or_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [7003701]
		,power = 700
	};
get_skill(700381) -> 
	#skill_data{
		bid = 700381
		,name = ?T("初级反伤")
		,owner = ?T("通用被动")
		,group = 70038
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7003801]
		,power = 700
	};
get_skill(700391) -> 
	#skill_data{
		bid = 700391
		,name = ?T("初级英勇")
		,owner = ?T("通用被动")
		,group = 70039
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7003901]
		,power = 700
	};
get_skill(700401) -> 
	#skill_data{
		bid = 700401
		,name = ?T("初级专注")
		,owner = ?T("通用被动")
		,group = 70040
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7004001]
		,power = 700
	};
get_skill(700411) -> 
	#skill_data{
		bid = 700411
		,name = ?T("初级波动")
		,owner = ?T("通用被动")
		,group = 70041
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7004101]
		,power = 700
	};
get_skill(700421) -> 
	#skill_data{
		bid = 700421
		,name = ?T("初级神赦")
		,owner = ?T("通用被动")
		,group = 70042
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [7004201]
		,add_attr = [{atk_per,20}]
		,power = 700
	};
get_skill(700431) -> 
	#skill_data{
		bid = 700431
		,name = ?T("初级圣灵")
		,owner = ?T("通用被动")
		,group = 70043
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {not_skillgroups, [70044]}
		,target = self
		,count = 1
		,effect_list = [7004301]
		,power = 700
		,priority = -6
	};
get_skill(700441) -> 
	#skill_data{
		bid = 700441
		,name = ?T("初级驱灵")
		,owner = ?T("通用被动")
		,group = 70044
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7004401]
		,power = 700
	};
get_skill(700451) -> 
	#skill_data{
		bid = 700451
		,name = ?T("初级贪婪")
		,owner = ?T("通用被动")
		,group = 70045
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7004501]
		,power = 500
	};
get_skill(701001) -> 
	#skill_data{
		bid = 701001
		,name = ?T("初级破裂")
		,owner = ?T("战士觉醒")
		,group = 70100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7010001]
		,power = 700
	};
get_skill(701011) -> 
	#skill_data{
		bid = 701011
		,name = ?T("初级蓄力")
		,owner = ?T("战士觉醒")
		,group = 70101
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = self
		,count = 1
		,effect_list = [7010101]
		,power = 700
	};
get_skill(701021) -> 
	#skill_data{
		bid = 701021
		,name = ?T("初级灵巧")
		,owner = ?T("法师觉醒")
		,group = 70102
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7010201]
		,power = 700
	};
get_skill(701031) -> 
	#skill_data{
		bid = 701031
		,name = ?T("初级制裁")
		,owner = ?T("法师觉醒")
		,group = 70103
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_hurt_effect
		,target = alive_enemy
		,count = 1
		,effect_list = [7010301]
		,power = 700
	};
get_skill(701041) -> 
	#skill_data{
		bid = 701041
		,name = ?T("初级信仰")
		,owner = ?T("坦克觉醒")
		,group = 70104
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_be_hurt_or_be_cure
		,target = self
		,count = 1
		,effect_list = [7010401,7010411]
		,power = 700
	};
get_skill(701051) -> 
	#skill_data{
		bid = 701051
		,name = ?T("初级庇护")
		,owner = ?T("坦克觉醒")
		,group = 70105
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_ally_be_dead
		,target = dead_ally
		,count = 1
		,effect_list = [7010501]
		,power = 700
	};
get_skill(701061) -> 
	#skill_data{
		bid = 701061
		,name = ?T("初级灵感")
		,owner = ?T("辅助觉醒")
		,group = 70106
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = by_time
		,target = self
		,count = 1
		,effect_list = [7010601]
		,power = 700
	};
get_skill(701071) -> 
	#skill_data{
		bid = 701071
		,name = ?T("初级急救")
		,owner = ?T("辅助觉醒")
		,group = 70107
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7010701]
		,power = 700
	};
get_skill(700002) -> 
	#skill_data{
		bid = 700002
		,name = ?T("中级（伪）魔力")
		,owner = ?T("通用被动")
		,group = 70000
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_s,50},{atk,120}]
		,power = 1000
	};
get_skill(700012) -> 
	#skill_data{
		bid = 700012
		,name = ?T("中级（伪）神力")
		,owner = ?T("通用被动")
		,group = 70001
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_p,50},{atk,120}]
		,power = 1000
	};
get_skill(700022) -> 
	#skill_data{
		bid = 700022
		,name = ?T("中级（伪）追击")
		,owner = ?T("通用被动")
		,group = 70002
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000202]
		,power = 1400
	};
get_skill(700032) -> 
	#skill_data{
		bid = 700032
		,name = ?T("中级（伪）暴追")
		,owner = ?T("通用被动")
		,group = 70003
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000302]
		,power = 1400
	};
get_skill(700042) -> 
	#skill_data{
		bid = 700042
		,name = ?T("中级（伪）暴怒")
		,owner = ?T("通用被动")
		,group = 70004
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_ratio,150}]
		,power = 0
	};
get_skill(700052) -> 
	#skill_data{
		bid = 700052
		,name = ?T("中级（伪）狂暴")
		,owner = ?T("通用被动")
		,group = 70005
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_rate,80}]
		,power = 0
	};
get_skill(700062) -> 
	#skill_data{
		bid = 700062
		,name = ?T("中级（伪）战意")
		,owner = ?T("通用被动")
		,group = 70006
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7000602]
		,power = 1400
	};
get_skill(700072) -> 
	#skill_data{
		bid = 700072
		,name = ?T("中级（伪）迅捷")
		,owner = ?T("通用被动")
		,group = 70007
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,60},{speed,15}]
		,power = 360
	};
get_skill(700082) -> 
	#skill_data{
		bid = 700082
		,name = ?T("中级（伪）回音")
		,owner = ?T("通用被动")
		,group = 70008
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = self
		,count = 1
		,effect_list = [7000802]
		,power = 1400
	};
get_skill(700092) -> 
	#skill_data{
		bid = 700092
		,name = ?T("中级（伪）降临")
		,owner = ?T("通用被动")
		,group = 70009
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = alive_enemy
		,count = 1
		,effect_list = [7000902]
		,power = 1400
	};
get_skill(700102) -> 
	#skill_data{
		bid = 700102
		,name = ?T("中级（伪）禁疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001002]
		,power = 1400
	};
get_skill(700112) -> 
	#skill_data{
		bid = 700112
		,name = ?T("中级（伪）灭魂")
		,owner = ?T("通用被动")
		,group = 70011
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001102,7001112]
		,power = 1400
	};
get_skill(700122) -> 
	#skill_data{
		bid = 700122
		,name = ?T("中级（伪）驱散")
		,owner = ?T("通用被动")
		,group = 70012
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001202]
		,power = 1400
	};
get_skill(700132) -> 
	#skill_data{
		bid = 700132
		,name = ?T("中级（伪）冲击")
		,owner = ?T("通用被动")
		,group = 70013
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001302]
		,power = 1400
	};
get_skill(700142) -> 
	#skill_data{
		bid = 700142
		,name = ?T("中级（伪）挑衅")
		,owner = ?T("通用被动")
		,group = 70014
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001402]
		,power = 1400
	};
get_skill(700152) -> 
	#skill_data{
		bid = 700152
		,name = ?T("中级（伪）减速")
		,owner = ?T("通用被动")
		,group = 70015
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001502]
		,power = 1400
	};
get_skill(700162) -> 
	#skill_data{
		bid = 700162
		,name = ?T("中级（伪）荣光")
		,owner = ?T("通用被动")
		,group = 70016
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7001602]
		,power = 1400
	};
get_skill(700172) -> 
	#skill_data{
		bid = 700172
		,name = ?T("中级（伪）闪避")
		,owner = ?T("通用被动")
		,group = 70017
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001702]
		,add_attr = [{dodge_rate,80}]
		,power = 1400
	};
get_skill(700182) -> 
	#skill_data{
		bid = 700182
		,name = ?T("中级（伪）镇压")
		,owner = ?T("通用被动")
		,group = 70018
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001802]
		,power = 1400
	};
get_skill(700192) -> 
	#skill_data{
		bid = 700192
		,name = ?T("中级（伪）精准")
		,owner = ?T("通用被动")
		,group = 70019
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001902]
		,add_attr = [{hit_rate,80}]
		,power = 1400
	};
get_skill(700202) -> 
	#skill_data{
		bid = 700202
		,name = ?T("中级（伪）净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7002002]
		,power = 1400
	};
get_skill(700212) -> 
	#skill_data{
		bid = 700212
		,name = ?T("中级（伪）抗控")
		,owner = ?T("通用被动")
		,group = 70021
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,80}]
		,power = 0
	};
get_skill(700222) -> 
	#skill_data{
		bid = 700222
		,name = ?T("中级（伪）再生")
		,owner = ?T("通用被动")
		,group = 70022
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7002202]
		,power = 1400
	};
get_skill(700232) -> 
	#skill_data{
		bid = 700232
		,name = ?T("中级（伪）保命")
		,owner = ?T("通用被动")
		,group = 70023
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [7002302]
		,power = 1400
	};
get_skill(700242) -> 
	#skill_data{
		bid = 700242
		,name = ?T("中级（伪）神佑")
		,owner = ?T("通用被动")
		,group = 70024
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [7002402]
		,power = 1400
	};
get_skill(700252) -> 
	#skill_data{
		bid = 700252
		,name = ?T("中级（伪）抗暴")
		,owner = ?T("通用被动")
		,group = 70025
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{tenacity,80}]
		,power = 0
	};
get_skill(700262) -> 
	#skill_data{
		bid = 700262
		,name = ?T("中级（伪）魔免")
		,owner = ?T("通用被动")
		,group = 70026
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_s,50}]
		,power = 1400
	};
get_skill(700272) -> 
	#skill_data{
		bid = 700272
		,name = ?T("中级（伪）铁甲")
		,owner = ?T("通用被动")
		,group = 70027
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_p,50}]
		,power = 1400
	};
get_skill(700282) -> 
	#skill_data{
		bid = 700282
		,name = ?T("中级（伪）神盾")
		,owner = ?T("通用被动")
		,group = 70028
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [7002802]
		,power = 1400
	};
get_skill(700292) -> 
	#skill_data{
		bid = 700292
		,name = ?T("中级（伪）生机")
		,owner = ?T("通用被动")
		,group = 70029
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{cure,60},{be_cure,60}]
		,power = 1400
	};
get_skill(700302) -> 
	#skill_data{
		bid = 700302
		,name = ?T("中级（伪）迟缓")
		,owner = ?T("通用被动")
		,group = 70030
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,-100},{hp_max_per,60}]
		,power = 1400
	};
get_skill(700312) -> 
	#skill_data{
		bid = 700312
		,name = ?T("中级（伪）穿透")
		,owner = ?T("通用被动")
		,group = 70031
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7003102]
		,power = 1400
	};
get_skill(700322) -> 
	#skill_data{
		bid = 700322
		,name = ?T("中级（伪）命中")
		,owner = ?T("通用被动")
		,group = 70032
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,50},{crit_rate,-100}]
		,power = 2400
	};
get_skill(700332) -> 
	#skill_data{
		bid = 700332
		,name = ?T("中级（伪）猛攻")
		,owner = ?T("通用被动")
		,group = 70033
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,atk,4000,20}]
		,power = 0
	};
get_skill(700342) -> 
	#skill_data{
		bid = 700342
		,name = ?T("中级（伪）坚守")
		,owner = ?T("通用被动")
		,group = 70034
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,def,4000,20}]
		,power = 0
	};
get_skill(700352) -> 
	#skill_data{
		bid = 700352
		,name = ?T("中级（伪）强壮")
		,owner = ?T("通用被动")
		,group = 70035
		,next_id = 0
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,hp_max,20000,100}]
		,power = 0
	};
get_skill(700003) -> 
	#skill_data{
		bid = 700003
		,name = ?T("中级魔力")
		,owner = ?T("通用被动")
		,group = 70000
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_s,100},{atk,180}]
		,power = 1500
	};
get_skill(700013) -> 
	#skill_data{
		bid = 700013
		,name = ?T("中级神力")
		,owner = ?T("通用被动")
		,group = 70001
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_p,100},{atk,180}]
		,power = 1500
	};
get_skill(700023) -> 
	#skill_data{
		bid = 700023
		,name = ?T("中级追击")
		,owner = ?T("通用被动")
		,group = 70002
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000203]
		,power = 2100
	};
get_skill(700033) -> 
	#skill_data{
		bid = 700033
		,name = ?T("中级暴追")
		,owner = ?T("通用被动")
		,group = 70003
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000303]
		,power = 2100
	};
get_skill(700043) -> 
	#skill_data{
		bid = 700043
		,name = ?T("中级暴怒")
		,owner = ?T("通用被动")
		,group = 70004
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_ratio,200}]
		,power = 0
	};
get_skill(700053) -> 
	#skill_data{
		bid = 700053
		,name = ?T("中级狂暴")
		,owner = ?T("通用被动")
		,group = 70005
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_rate,110}]
		,power = 0
	};
get_skill(700063) -> 
	#skill_data{
		bid = 700063
		,name = ?T("中级战意")
		,owner = ?T("通用被动")
		,group = 70006
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7000603]
		,power = 2100
	};
get_skill(700073) -> 
	#skill_data{
		bid = 700073
		,name = ?T("中级迅捷")
		,owner = ?T("通用被动")
		,group = 70007
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,90},{speed,20}]
		,power = 540
	};
get_skill(700083) -> 
	#skill_data{
		bid = 700083
		,name = ?T("中级回音")
		,owner = ?T("通用被动")
		,group = 70008
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = self
		,count = 1
		,effect_list = [7000803]
		,power = 2100
	};
get_skill(700093) -> 
	#skill_data{
		bid = 700093
		,name = ?T("中级降临")
		,owner = ?T("通用被动")
		,group = 70009
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = alive_enemy
		,count = 1
		,effect_list = [7000903]
		,power = 2100
	};
get_skill(700103) -> 
	#skill_data{
		bid = 700103
		,name = ?T("中级降疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001003]
		,power = 2100
	};
get_skill(700113) -> 
	#skill_data{
		bid = 700113
		,name = ?T("中级灭魂")
		,owner = ?T("通用被动")
		,group = 70011
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001103,7001113]
		,power = 2100
	};
get_skill(700123) -> 
	#skill_data{
		bid = 700123
		,name = ?T("中级驱散")
		,owner = ?T("通用被动")
		,group = 70012
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001203]
		,power = 2100
	};
get_skill(700133) -> 
	#skill_data{
		bid = 700133
		,name = ?T("中级冲击")
		,owner = ?T("通用被动")
		,group = 70013
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001303]
		,power = 2100
		,priority = 1
	};
get_skill(700143) -> 
	#skill_data{
		bid = 700143
		,name = ?T("中级挑衅")
		,owner = ?T("通用被动")
		,group = 70014
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001403]
		,power = 2100
	};
get_skill(700153) -> 
	#skill_data{
		bid = 700153
		,name = ?T("中级减速")
		,owner = ?T("通用被动")
		,group = 70015
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001503]
		,power = 2100
	};
get_skill(700163) -> 
	#skill_data{
		bid = 700163
		,name = ?T("中级荣光")
		,owner = ?T("通用被动")
		,group = 70016
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7001603]
		,power = 2100
	};
get_skill(700173) -> 
	#skill_data{
		bid = 700173
		,name = ?T("中级闪避")
		,owner = ?T("通用被动")
		,group = 70017
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001703]
		,add_attr = [{dodge_rate,100}]
		,power = 2100
	};
get_skill(700183) -> 
	#skill_data{
		bid = 700183
		,name = ?T("中级镇压")
		,owner = ?T("通用被动")
		,group = 70018
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001803]
		,power = 2100
	};
get_skill(700193) -> 
	#skill_data{
		bid = 700193
		,name = ?T("中级精准")
		,owner = ?T("通用被动")
		,group = 70019
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001903]
		,add_attr = [{hit_rate,100}]
		,power = 2100
	};
get_skill(700203) -> 
	#skill_data{
		bid = 700203
		,name = ?T("中级净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7002003]
		,power = 2100
	};
get_skill(700213) -> 
	#skill_data{
		bid = 700213
		,name = ?T("中级抗控")
		,owner = ?T("通用被动")
		,group = 70021
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,120}]
		,power = 0
	};
get_skill(700223) -> 
	#skill_data{
		bid = 700223
		,name = ?T("中级再生")
		,owner = ?T("通用被动")
		,group = 70022
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7002203]
		,power = 2100
	};
get_skill(700233) -> 
	#skill_data{
		bid = 700233
		,name = ?T("中级保命")
		,owner = ?T("通用被动")
		,group = 70023
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = [{round_limit, 3},{wave_limit, 3}]
		,target = alive_enemy
		,count = 1
		,effect_list = [7002303]
		,power = 2100
		,priority = -4
	};
get_skill(700243) -> 
	#skill_data{
		bid = 700243
		,name = ?T("中级神佑")
		,owner = ?T("通用被动")
		,group = 70024
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [7002403]
		,power = 2100
		,priority = -3
	};
get_skill(700253) -> 
	#skill_data{
		bid = 700253
		,name = ?T("中级抗暴")
		,owner = ?T("通用被动")
		,group = 70025
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{tenacity,120}]
		,power = 0
	};
get_skill(700263) -> 
	#skill_data{
		bid = 700263
		,name = ?T("中级魔免")
		,owner = ?T("通用被动")
		,group = 70026
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_s,100}]
		,power = 2100
	};
get_skill(700273) -> 
	#skill_data{
		bid = 700273
		,name = ?T("中级铁甲")
		,owner = ?T("通用被动")
		,group = 70027
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_p,100}]
		,power = 2100
	};
get_skill(700283) -> 
	#skill_data{
		bid = 700283
		,name = ?T("中级神体")
		,owner = ?T("通用被动")
		,group = 70028
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [7002803]
		,power = 2100
	};
get_skill(700293) -> 
	#skill_data{
		bid = 700293
		,name = ?T("中级生机")
		,owner = ?T("通用被动")
		,group = 70029
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{cure,100},{be_cure,100}]
		,power = 2100
	};
get_skill(700303) -> 
	#skill_data{
		bid = 700303
		,name = ?T("中级迟缓")
		,owner = ?T("通用被动")
		,group = 70030
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,-100},{hp_max_per,90}]
		,power = 2100
	};
get_skill(700313) -> 
	#skill_data{
		bid = 700313
		,name = ?T("中级穿透")
		,owner = ?T("通用被动")
		,group = 70031
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7003103]
		,power = 2100
	};
get_skill(700323) -> 
	#skill_data{
		bid = 700323
		,name = ?T("中级命中")
		,owner = ?T("通用被动")
		,group = 70032
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,70},{crit_rate,-100}]
		,power = 2940
	};
get_skill(700333) -> 
	#skill_data{
		bid = 700333
		,name = ?T("中级猛攻")
		,owner = ?T("通用被动")
		,group = 70033
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,atk,6000,30}]
		,power = 0
	};
get_skill(700343) -> 
	#skill_data{
		bid = 700343
		,name = ?T("中级坚守")
		,owner = ?T("通用被动")
		,group = 70034
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,def,6000,30}]
		,power = 0
	};
get_skill(700353) -> 
	#skill_data{
		bid = 700353
		,name = ?T("中级强壮")
		,owner = ?T("通用被动")
		,group = 70035
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,hp_max,30000,150}]
		,power = 0
	};
get_skill(700363) -> 
	#skill_data{
		bid = 700363
		,name = ?T("中级护盾")
		,owner = ?T("通用被动")
		,group = 70036
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_ally
		,count = 1
		,effect_list = [7003603]
		,power = 2100
	};
get_skill(700373) -> 
	#skill_data{
		bid = 700373
		,name = ?T("中级清心")
		,owner = ?T("通用被动")
		,group = 70037
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_revive_or_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [7003703]
		,power = 2100
	};
get_skill(700383) -> 
	#skill_data{
		bid = 700383
		,name = ?T("中级反伤")
		,owner = ?T("通用被动")
		,group = 70038
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7003803]
		,power = 2100
	};
get_skill(700393) -> 
	#skill_data{
		bid = 700393
		,name = ?T("中级英勇")
		,owner = ?T("通用被动")
		,group = 70039
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7003903]
		,power = 2100
	};
get_skill(700403) -> 
	#skill_data{
		bid = 700403
		,name = ?T("中级专注")
		,owner = ?T("通用被动")
		,group = 70040
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7004003]
		,power = 2100
	};
get_skill(700413) -> 
	#skill_data{
		bid = 700413
		,name = ?T("中级波动")
		,owner = ?T("通用被动")
		,group = 70041
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7004103]
		,power = 2100
	};
get_skill(700423) -> 
	#skill_data{
		bid = 700423
		,name = ?T("中级神赦")
		,owner = ?T("通用被动")
		,group = 70042
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [7004203]
		,add_attr = [{atk_per,40}]
		,power = 2100
	};
get_skill(700433) -> 
	#skill_data{
		bid = 700433
		,name = ?T("中级圣灵")
		,owner = ?T("通用被动")
		,group = 70043
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {not_skillgroups, [70044]}
		,target = self
		,count = 1
		,effect_list = [7004303]
		,power = 2100
		,priority = -6
	};
get_skill(700443) -> 
	#skill_data{
		bid = 700443
		,name = ?T("中级驱灵")
		,owner = ?T("通用被动")
		,group = 70044
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7004403]
		,power = 2100
	};
get_skill(700453) -> 
	#skill_data{
		bid = 700453
		,name = ?T("中级贪婪")
		,owner = ?T("通用被动")
		,group = 70045
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7004503]
		,power = 1000
	};
get_skill(701003) -> 
	#skill_data{
		bid = 701003
		,name = ?T("中级破裂")
		,owner = ?T("战士觉醒")
		,group = 70100
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7010003]
		,power = 2100
	};
get_skill(701013) -> 
	#skill_data{
		bid = 701013
		,name = ?T("中级蓄力")
		,owner = ?T("战士觉醒")
		,group = 70101
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = self
		,count = 1
		,effect_list = [7010103]
		,power = 2100
	};
get_skill(701023) -> 
	#skill_data{
		bid = 701023
		,name = ?T("中级灵巧")
		,owner = ?T("法师觉醒")
		,group = 70102
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7010203]
		,power = 2100
	};
get_skill(701033) -> 
	#skill_data{
		bid = 701033
		,name = ?T("中级制裁")
		,owner = ?T("法师觉醒")
		,group = 70103
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_hurt_effect
		,target = alive_enemy
		,count = 1
		,effect_list = [7010303]
		,power = 2100
	};
get_skill(701043) -> 
	#skill_data{
		bid = 701043
		,name = ?T("中级信仰")
		,owner = ?T("坦克觉醒")
		,group = 70104
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_be_hurt_or_be_cure
		,target = self
		,count = 1
		,effect_list = [7010403,7010413]
		,power = 2100
	};
get_skill(701053) -> 
	#skill_data{
		bid = 701053
		,name = ?T("中级庇护")
		,owner = ?T("坦克觉醒")
		,group = 70105
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_ally_be_dead
		,target = dead_ally
		,count = 1
		,effect_list = [7010503]
		,power = 2100
	};
get_skill(701063) -> 
	#skill_data{
		bid = 701063
		,name = ?T("中级灵感")
		,owner = ?T("辅助觉醒")
		,group = 70106
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = by_time
		,target = self
		,count = 1
		,effect_list = [7010603]
		,power = 2100
	};
get_skill(701073) -> 
	#skill_data{
		bid = 701073
		,name = ?T("中级急救")
		,owner = ?T("辅助觉醒")
		,group = 70107
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7010703]
		,power = 2100
	};
get_skill(700004) -> 
	#skill_data{
		bid = 700004
		,name = ?T("特级魔力")
		,owner = ?T("通用被动")
		,group = 70000
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_s,100},{atk,240}]
		,power = 1500
	};
get_skill(700014) -> 
	#skill_data{
		bid = 700014
		,name = ?T("特级神力")
		,owner = ?T("通用被动")
		,group = 70001
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_p,100},{atk,240}]
		,power = 1500
	};
get_skill(700024) -> 
	#skill_data{
		bid = 700024
		,name = ?T("特级追击")
		,owner = ?T("通用被动")
		,group = 70002
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000204]
		,power = 2800
	};
get_skill(700034) -> 
	#skill_data{
		bid = 700034
		,name = ?T("特级暴追")
		,owner = ?T("通用被动")
		,group = 70003
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000304]
		,power = 2800
	};
get_skill(700044) -> 
	#skill_data{
		bid = 700044
		,name = ?T("特级暴怒")
		,owner = ?T("通用被动")
		,group = 70004
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_ratio,250}]
		,power = 0
	};
get_skill(700054) -> 
	#skill_data{
		bid = 700054
		,name = ?T("特级狂暴")
		,owner = ?T("通用被动")
		,group = 70005
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_rate,140}]
		,power = 0
	};
get_skill(700064) -> 
	#skill_data{
		bid = 700064
		,name = ?T("特级战意")
		,owner = ?T("通用被动")
		,group = 70006
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7000604]
		,power = 2800
	};
get_skill(700074) -> 
	#skill_data{
		bid = 700074
		,name = ?T("特级迅捷")
		,owner = ?T("通用被动")
		,group = 70007
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,120},{speed,25}]
		,power = 720
	};
get_skill(700084) -> 
	#skill_data{
		bid = 700084
		,name = ?T("特级回音")
		,owner = ?T("通用被动")
		,group = 70008
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = self
		,count = 1
		,effect_list = [7000804]
		,power = 2800
	};
get_skill(700094) -> 
	#skill_data{
		bid = 700094
		,name = ?T("特级降临")
		,owner = ?T("通用被动")
		,group = 70009
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = alive_enemy
		,count = 1
		,effect_list = [7000904]
		,power = 2800
	};
get_skill(700104) -> 
	#skill_data{
		bid = 700104
		,name = ?T("特级禁疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001004]
		,power = 2800
	};
get_skill(700114) -> 
	#skill_data{
		bid = 700114
		,name = ?T("特级灭魂")
		,owner = ?T("通用被动")
		,group = 70011
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001104,7001114]
		,power = 2800
	};
get_skill(700124) -> 
	#skill_data{
		bid = 700124
		,name = ?T("特级驱散")
		,owner = ?T("通用被动")
		,group = 70012
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001204]
		,power = 2800
	};
get_skill(700134) -> 
	#skill_data{
		bid = 700134
		,name = ?T("特级冲击")
		,owner = ?T("通用被动")
		,group = 70013
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001304]
		,power = 2800
	};
get_skill(700144) -> 
	#skill_data{
		bid = 700144
		,name = ?T("特级挑衅")
		,owner = ?T("通用被动")
		,group = 70014
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001404]
		,power = 2800
	};
get_skill(700154) -> 
	#skill_data{
		bid = 700154
		,name = ?T("特级减速")
		,owner = ?T("通用被动")
		,group = 70015
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7001504]
		,power = 2800
	};
get_skill(700164) -> 
	#skill_data{
		bid = 700164
		,name = ?T("特级荣光")
		,owner = ?T("通用被动")
		,group = 70016
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7001604]
		,power = 2800
	};
get_skill(700174) -> 
	#skill_data{
		bid = 700174
		,name = ?T("特级闪避")
		,owner = ?T("通用被动")
		,group = 70017
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001704]
		,add_attr = [{dodge_rate,120}]
		,power = 2800
	};
get_skill(700184) -> 
	#skill_data{
		bid = 700184
		,name = ?T("特级镇压")
		,owner = ?T("通用被动")
		,group = 70018
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001804]
		,power = 2800
	};
get_skill(700194) -> 
	#skill_data{
		bid = 700194
		,name = ?T("特级精准")
		,owner = ?T("通用被动")
		,group = 70019
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001904]
		,add_attr = [{hit_rate,120}]
		,power = 2800
	};
get_skill(700204) -> 
	#skill_data{
		bid = 700204
		,name = ?T("特级净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7002004]
		,power = 2800
	};
get_skill(700214) -> 
	#skill_data{
		bid = 700214
		,name = ?T("特级抗控")
		,owner = ?T("通用被动")
		,group = 70021
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,160}]
		,power = 0
	};
get_skill(700224) -> 
	#skill_data{
		bid = 700224
		,name = ?T("特级再生")
		,owner = ?T("通用被动")
		,group = 70022
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7002204]
		,power = 2800
	};
get_skill(700234) -> 
	#skill_data{
		bid = 700234
		,name = ?T("特级保命")
		,owner = ?T("通用被动")
		,group = 70023
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [7002304]
		,power = 2800
	};
get_skill(700244) -> 
	#skill_data{
		bid = 700244
		,name = ?T("特级神佑")
		,owner = ?T("通用被动")
		,group = 70024
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [7002404]
		,power = 2800
	};
get_skill(700254) -> 
	#skill_data{
		bid = 700254
		,name = ?T("特级抗暴")
		,owner = ?T("通用被动")
		,group = 70025
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{tenacity,160}]
		,power = 0
	};
get_skill(700264) -> 
	#skill_data{
		bid = 700264
		,name = ?T("特级魔免")
		,owner = ?T("通用被动")
		,group = 70026
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_s,100}]
		,power = 2800
	};
get_skill(700274) -> 
	#skill_data{
		bid = 700274
		,name = ?T("特级铁甲")
		,owner = ?T("通用被动")
		,group = 70027
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_p,100}]
		,power = 2800
	};
get_skill(700284) -> 
	#skill_data{
		bid = 700284
		,name = ?T("特级神盾")
		,owner = ?T("通用被动")
		,group = 70028
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [7002804]
		,power = 2800
	};
get_skill(700294) -> 
	#skill_data{
		bid = 700294
		,name = ?T("特级生机")
		,owner = ?T("通用被动")
		,group = 70029
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{cure,100},{be_cure,100}]
		,power = 2800
	};
get_skill(700304) -> 
	#skill_data{
		bid = 700304
		,name = ?T("特级迟缓")
		,owner = ?T("通用被动")
		,group = 70030
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,-100},{hp_max_per,120}]
		,power = 2800
	};
get_skill(700314) -> 
	#skill_data{
		bid = 700314
		,name = ?T("特级穿透")
		,owner = ?T("通用被动")
		,group = 70031
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7003103]
		,power = 2100
	};
get_skill(700324) -> 
	#skill_data{
		bid = 700324
		,name = ?T("特级命中")
		,owner = ?T("通用被动")
		,group = 70032
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,90},{crit_rate,-100}]
		,power = 3480
	};
get_skill(700334) -> 
	#skill_data{
		bid = 700334
		,name = ?T("特级猛攻")
		,owner = ?T("通用被动")
		,group = 70033
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,atk,8000,40}]
		,power = 0
	};
get_skill(700344) -> 
	#skill_data{
		bid = 700344
		,name = ?T("特级坚守")
		,owner = ?T("通用被动")
		,group = 70034
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,def,8000,40}]
		,power = 0
	};
get_skill(700354) -> 
	#skill_data{
		bid = 700354
		,name = ?T("特级强壮")
		,owner = ?T("通用被动")
		,group = 70035
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,hp_max,40000,200}]
		,power = 0
	};
get_skill(700005) -> 
	#skill_data{
		bid = 700005
		,name = ?T("高级魔力")
		,owner = ?T("通用被动")
		,group = 70000
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_s,150},{atk,300}]
		,power = 1500
	};
get_skill(700015) -> 
	#skill_data{
		bid = 700015
		,name = ?T("高级神力")
		,owner = ?T("通用被动")
		,group = 70001
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{dam_p,150},{atk,300}]
		,power = 1500
	};
get_skill(700025) -> 
	#skill_data{
		bid = 700025
		,name = ?T("高级追击")
		,owner = ?T("通用被动")
		,group = 70002
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000205]
		,power = 3500
	};
get_skill(700035) -> 
	#skill_data{
		bid = 700035
		,name = ?T("高级暴追")
		,owner = ?T("通用被动")
		,group = 70003
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_crit
		,trigger_param = physical
		,target = alive_enemy
		,count = 1
		,effect_list = [7000305]
		,power = 3500
	};
get_skill(700045) -> 
	#skill_data{
		bid = 700045
		,name = ?T("高级暴怒")
		,owner = ?T("通用被动")
		,group = 70004
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_ratio,300}]
		,power = 0
	};
get_skill(700055) -> 
	#skill_data{
		bid = 700055
		,name = ?T("高级狂暴")
		,owner = ?T("通用被动")
		,group = 70005
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,add_attr = [{crit_rate,170}]
		,power = 0
	};
get_skill(700065) -> 
	#skill_data{
		bid = 700065
		,name = ?T("高级战意")
		,owner = ?T("通用被动")
		,group = 70006
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [7000605]
		,power = 3500
	};
get_skill(700075) -> 
	#skill_data{
		bid = 700075
		,name = ?T("高级迅捷")
		,owner = ?T("通用被动")
		,group = 70007
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,150},{speed,30}]
		,power = 900
	};
get_skill(700085) -> 
	#skill_data{
		bid = 700085
		,name = ?T("高级回音")
		,owner = ?T("通用被动")
		,group = 70008
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = self
		,count = 1
		,effect_list = [7000805]
		,power = 3500
	};
get_skill(700095) -> 
	#skill_data{
		bid = 700095
		,name = ?T("高级降临")
		,owner = ?T("通用被动")
		,group = 70009
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_revive
		,target = alive_enemy
		,count = 1
		,effect_list = [7000905]
		,power = 3500
	};
get_skill(700105) -> 
	#skill_data{
		bid = 700105
		,name = ?T("高级降疗")
		,owner = ?T("通用被动")
		,group = 70010
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001005]
		,power = 3500
	};
get_skill(700115) -> 
	#skill_data{
		bid = 700115
		,name = ?T("高级灭魂")
		,owner = ?T("通用被动")
		,group = 70011
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001105,7001115]
		,power = 3500
	};
get_skill(700125) -> 
	#skill_data{
		bid = 700125
		,name = ?T("高级驱散")
		,owner = ?T("通用被动")
		,group = 70012
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001205]
		,power = 3500
	};
get_skill(700135) -> 
	#skill_data{
		bid = 700135
		,name = ?T("高级冲击")
		,owner = ?T("通用被动")
		,group = 70013
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001305]
		,power = 3500
		,priority = 1
	};
get_skill(700145) -> 
	#skill_data{
		bid = 700145
		,name = ?T("高级挑衅")
		,owner = ?T("通用被动")
		,group = 70014
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001405]
		,power = 3500
	};
get_skill(700155) -> 
	#skill_data{
		bid = 700155
		,name = ?T("高级减速")
		,owner = ?T("通用被动")
		,group = 70015
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7001505]
		,power = 3500
	};
get_skill(700165) -> 
	#skill_data{
		bid = 700165
		,name = ?T("高级荣光")
		,owner = ?T("通用被动")
		,group = 70016
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7001605]
		,power = 3500
	};
get_skill(700175) -> 
	#skill_data{
		bid = 700175
		,name = ?T("高级闪避")
		,owner = ?T("通用被动")
		,group = 70017
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001705]
		,add_attr = [{dodge_rate,140}]
		,power = 3500
	};
get_skill(700185) -> 
	#skill_data{
		bid = 700185
		,name = ?T("高级镇压")
		,owner = ?T("通用被动")
		,group = 70018
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001805]
		,power = 3500
	};
get_skill(700195) -> 
	#skill_data{
		bid = 700195
		,name = ?T("高级精准")
		,owner = ?T("通用被动")
		,group = 70019
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7001905]
		,add_attr = [{hit_rate,140}]
		,power = 3500
	};
get_skill(700205) -> 
	#skill_data{
		bid = 700205
		,name = ?T("高级净化")
		,owner = ?T("通用被动")
		,group = 70020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7002005]
		,power = 3500
	};
get_skill(700215) -> 
	#skill_data{
		bid = 700215
		,name = ?T("高级抗控")
		,owner = ?T("通用被动")
		,group = 70021
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,200}]
		,power = 0
	};
get_skill(700225) -> 
	#skill_data{
		bid = 700225
		,name = ?T("高级再生")
		,owner = ?T("通用被动")
		,group = 70022
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7002205]
		,power = 3500
	};
get_skill(700235) -> 
	#skill_data{
		bid = 700235
		,name = ?T("高级保命")
		,owner = ?T("通用被动")
		,group = 70023
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = [{round_limit, 3},{wave_limit, 3}]
		,target = alive_enemy
		,count = 1
		,effect_list = [7002305]
		,power = 3500
		,priority = -4
	};
get_skill(700245) -> 
	#skill_data{
		bid = 700245
		,name = ?T("高级神佑")
		,owner = ?T("通用被动")
		,group = 70024
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {round_limit,3}
		,target = alive_enemy
		,count = 1
		,effect_list = [7002405]
		,power = 3500
		,priority = -3
	};
get_skill(700255) -> 
	#skill_data{
		bid = 700255
		,name = ?T("高级抗暴")
		,owner = ?T("通用被动")
		,group = 70025
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{tenacity,200}]
		,power = 0
	};
get_skill(700265) -> 
	#skill_data{
		bid = 700265
		,name = ?T("高级魔免")
		,owner = ?T("通用被动")
		,group = 70026
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_s,150}]
		,power = 3500
	};
get_skill(700275) -> 
	#skill_data{
		bid = 700275
		,name = ?T("高级铁甲")
		,owner = ?T("通用被动")
		,group = 70027
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{res_p,150}]
		,power = 3500
	};
get_skill(700285) -> 
	#skill_data{
		bid = 700285
		,name = ?T("高级神体")
		,owner = ?T("通用被动")
		,group = 70028
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [7002805]
		,power = 3500
	};
get_skill(700295) -> 
	#skill_data{
		bid = 700295
		,name = ?T("高级生机")
		,owner = ?T("通用被动")
		,group = 70029
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{cure,150},{be_cure,150}]
		,power = 3500
	};
get_skill(700305) -> 
	#skill_data{
		bid = 700305
		,name = ?T("高级迟缓")
		,owner = ?T("通用被动")
		,group = 70030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed_per,-100},{hp_max_per,150}]
		,power = 3500
	};
get_skill(700315) -> 
	#skill_data{
		bid = 700315
		,name = ?T("高级穿透")
		,owner = ?T("通用被动")
		,group = 70031
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7003105]
		,power = 2100
	};
get_skill(700325) -> 
	#skill_data{
		bid = 700325
		,name = ?T("高级命中")
		,owner = ?T("通用被动")
		,group = 70032
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,110},{crit_rate,-100}]
		,power = 4020
	};
get_skill(700335) -> 
	#skill_data{
		bid = 700335
		,name = ?T("高级猛攻")
		,owner = ?T("通用被动")
		,group = 70033
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,atk,8000,40}]
		,power = 0
	};
get_skill(700345) -> 
	#skill_data{
		bid = 700345
		,name = ?T("高级坚守")
		,owner = ?T("通用被动")
		,group = 70034
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,def,8000,40}]
		,power = 0
	};
get_skill(700355) -> 
	#skill_data{
		bid = 700355
		,name = ?T("高级强壮")
		,owner = ?T("通用被动")
		,group = 70035
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{lev,hp_max,40000,200}]
		,power = 0
	};
get_skill(700365) -> 
	#skill_data{
		bid = 700365
		,name = ?T("高级护盾")
		,owner = ?T("通用被动")
		,group = 70036
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_ally
		,count = 1
		,effect_list = [7003605]
		,power = 3500
	};
get_skill(700375) -> 
	#skill_data{
		bid = 700375
		,name = ?T("高级清心")
		,owner = ?T("通用被动")
		,group = 70037
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_revive_or_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [7003705]
		,power = 3500
	};
get_skill(700385) -> 
	#skill_data{
		bid = 700385
		,name = ?T("高级反伤")
		,owner = ?T("通用被动")
		,group = 70038
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7003805]
		,power = 3500
	};
get_skill(700395) -> 
	#skill_data{
		bid = 700395
		,name = ?T("高级英勇")
		,owner = ?T("通用被动")
		,group = 70039
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7003905]
		,power = 3500
	};
get_skill(700405) -> 
	#skill_data{
		bid = 700405
		,name = ?T("高级专注")
		,owner = ?T("通用被动")
		,group = 70040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7004005]
		,power = 3500
	};
get_skill(700415) -> 
	#skill_data{
		bid = 700415
		,name = ?T("高级波动")
		,owner = ?T("通用被动")
		,group = 70041
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7004105]
		,power = 3500
	};
get_skill(700425) -> 
	#skill_data{
		bid = 700425
		,name = ?T("高级神赦")
		,owner = ?T("通用被动")
		,group = 70042
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [7004205]
		,add_attr = [{atk_per,60}]
		,power = 3500
	};
get_skill(700435) -> 
	#skill_data{
		bid = 700435
		,name = ?T("高级圣灵")
		,owner = ?T("通用被动")
		,group = 70043
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = {not_skillgroups, [70044]}
		,target = self
		,count = 1
		,effect_list = [7004305]
		,power = 3500
		,priority = -6
	};
get_skill(700445) -> 
	#skill_data{
		bid = 700445
		,name = ?T("高级驱灵")
		,owner = ?T("通用被动")
		,group = 70044
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7004405]
		,power = 3500
	};
get_skill(700455) -> 
	#skill_data{
		bid = 700455
		,name = ?T("高级贪婪")
		,owner = ?T("通用被动")
		,group = 70045
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7004505]
		,power = 1500
	};
get_skill(701005) -> 
	#skill_data{
		bid = 701005
		,name = ?T("高级破裂")
		,owner = ?T("战士觉醒")
		,group = 70100
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7010005]
		,power = 3500
	};
get_skill(701015) -> 
	#skill_data{
		bid = 701015
		,name = ?T("高级蓄力")
		,owner = ?T("战士觉醒")
		,group = 70101
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_end
		,target = self
		,count = 1
		,effect_list = [7010105]
		,power = 3500
	};
get_skill(701025) -> 
	#skill_data{
		bid = 701025
		,name = ?T("高级灵巧")
		,owner = ?T("法师觉醒")
		,group = 70102
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [7010205]
		,power = 3500
	};
get_skill(701035) -> 
	#skill_data{
		bid = 701035
		,name = ?T("高级制裁")
		,owner = ?T("法师觉醒")
		,group = 70103
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_hurt_effect
		,target = alive_enemy
		,count = 1
		,effect_list = [7010305]
		,power = 3500
	};
get_skill(701045) -> 
	#skill_data{
		bid = 701045
		,name = ?T("高级信仰")
		,owner = ?T("坦克觉醒")
		,group = 70104
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_be_hurt_or_be_cure
		,target = self
		,count = 1
		,effect_list = [7010405,7010415]
		,power = 3500
	};
get_skill(701055) -> 
	#skill_data{
		bid = 701055
		,name = ?T("高级庇护")
		,owner = ?T("坦克觉醒")
		,group = 70105
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_ally_be_dead
		,target = dead_ally
		,count = 1
		,effect_list = [7010505]
		,power = 3500
	};
get_skill(701065) -> 
	#skill_data{
		bid = 701065
		,name = ?T("高级灵感")
		,owner = ?T("辅助觉醒")
		,group = 70106
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = by_time
		,target = self
		,count = 1
		,effect_list = [7010605]
		,power = 3500
	};
get_skill(701075) -> 
	#skill_data{
		bid = 701075
		,name = ?T("高级急救")
		,owner = ?T("辅助觉醒")
		,group = 70107
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7010705]
		,power = 3500
	};
get_skill(700901) -> 
	#skill_data{
		bid = 700901
		,name = ?T("圣灵复活")
		,owner = ?T("通用被动")
		,group = 70090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,effect_list = [7009001]
	};
get_skill(700219) -> 
	#skill_data{
		bid = 700219
		,name = ?T("神级抗控（展示用）")
		,owner = ?T("通用被动")
		,group = 75003
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,2000}]
		,power = 0
	};
get_skill(750000) -> 
	#skill_data{
		bid = 750000
		,name = ?T("初级法连")
		,owner = ?T("通用被动")
		,group = 75000
		,next_id = 750001
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7500001]
		,power = 500
	};
get_skill(750001) -> 
	#skill_data{
		bid = 750001
		,name = ?T("中级法连")
		,owner = ?T("通用被动")
		,group = 75000
		,next_id = 750002
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7500002]
		,power = 1000
	};
get_skill(750002) -> 
	#skill_data{
		bid = 750002
		,name = ?T("高级法连")
		,owner = ?T("通用被动")
		,group = 75000
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = spells
		,target = self
		,count = 1
		,effect_list = [7500003]
		,power = 1500
	};
get_skill(750008) -> 
	#skill_data{
		bid = 750008
		,name = ?T("高级法连")
		,owner = ?T("通用被动")
		,group = 75002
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
		,effect_list = [7500008]
		,power = 1500
	};
get_skill(750100) -> 
	#skill_data{
		bid = 750100
		,name = ?T("初级免伤")
		,owner = ?T("通用被动")
		,group = 75010
		,next_id = 750101
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7501001]
		,power = 500
	};
get_skill(750101) -> 
	#skill_data{
		bid = 750101
		,name = ?T("中级免伤")
		,owner = ?T("通用被动")
		,group = 75010
		,next_id = 750102
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7501002]
		,power = 1000
	};
get_skill(750102) -> 
	#skill_data{
		bid = 750102
		,name = ?T("高级免伤")
		,owner = ?T("通用被动")
		,group = 75010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7501003]
		,power = 1500
	};
get_skill(750200) -> 
	#skill_data{
		bid = 750200
		,name = ?T("初级物连")
		,owner = ?T("通用被动")
		,group = 75020
		,next_id = 750201
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [7502001]
		,power = 500
	};
get_skill(750201) -> 
	#skill_data{
		bid = 750201
		,name = ?T("中级物连")
		,owner = ?T("通用被动")
		,group = 75020
		,next_id = 750202
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [7502002]
		,power = 1000
	};
get_skill(750202) -> 
	#skill_data{
		bid = 750202
		,name = ?T("高级物连")
		,owner = ?T("通用被动")
		,group = 75020
		,next_id = 0
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [7502003]
		,power = 1500
	};
get_skill(750209) -> 
	#skill_data{
		bid = 750209
		,name = ?T("高级物连")
		,owner = ?T("通用被动")
		,group = 75021
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [7502009]
		,power = 1500
	};
get_skill(750300) -> 
	#skill_data{
		bid = 750300
		,name = ?T("巨蟹之力")
		,owner = ?T("星命被动")
		,group = 75030
		,next_id = 750301
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7503001]
		,add_attr = [{hit_magic,50}]
		,power = 500
	};
get_skill(750301) -> 
	#skill_data{
		bid = 750301
		,name = ?T("巨蟹之力")
		,owner = ?T("星命被动")
		,group = 75030
		,next_id = 750302
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7503002]
		,add_attr = [{hit_magic,100}]
		,power = 1000
	};
get_skill(750302) -> 
	#skill_data{
		bid = 750302
		,name = ?T("巨蟹之力")
		,owner = ?T("星命被动")
		,group = 75030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7503003]
		,add_attr = [{hit_magic,150}]
		,power = 1500
	};
get_skill(750400) -> 
	#skill_data{
		bid = 750400
		,name = ?T("初级吸取")
		,owner = ?T("通用被动")
		,group = 75040
		,next_id = 750401
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [7504001]
		,power = 500
	};
get_skill(750401) -> 
	#skill_data{
		bid = 750401
		,name = ?T("中级吸取")
		,owner = ?T("通用被动")
		,group = 75040
		,next_id = 750402
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [7504002]
		,power = 1000
	};
get_skill(750402) -> 
	#skill_data{
		bid = 750402
		,name = ?T("高级吸取")
		,owner = ?T("通用被动")
		,group = 75040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [7504003]
		,power = 1500
	};
get_skill(750500) -> 
	#skill_data{
		bid = 750500
		,name = ?T("少女之力")
		,owner = ?T("星命被动")
		,group = 75050
		,next_id = 750501
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [7505001]
		,power = 500
	};
get_skill(750501) -> 
	#skill_data{
		bid = 750501
		,name = ?T("少女之力")
		,owner = ?T("星命被动")
		,group = 75050
		,next_id = 750502
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [7505002]
		,power = 1000
	};
get_skill(750502) -> 
	#skill_data{
		bid = 750502
		,name = ?T("少女之力")
		,owner = ?T("星命被动")
		,group = 75050
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [7505003]
		,power = 1500
	};
get_skill(750600) -> 
	#skill_data{
		bid = 750600
		,name = ?T("天秤之力")
		,owner = ?T("星命被动")
		,group = 75060
		,next_id = 750601
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7506001]
		,power = 500
	};
get_skill(750601) -> 
	#skill_data{
		bid = 750601
		,name = ?T("天秤之力")
		,owner = ?T("星命被动")
		,group = 75060
		,next_id = 750602
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7506002]
		,power = 1000
	};
get_skill(750602) -> 
	#skill_data{
		bid = 750602
		,name = ?T("天秤之力")
		,owner = ?T("星命被动")
		,group = 75060
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7506003]
		,power = 1500
	};
get_skill(750700) -> 
	#skill_data{
		bid = 750700
		,name = ?T("天蝎之力")
		,owner = ?T("星命被动")
		,group = 75070
		,next_id = 750701
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [7507001]
		,power = 500
	};
get_skill(750701) -> 
	#skill_data{
		bid = 750701
		,name = ?T("天蝎之力")
		,owner = ?T("星命被动")
		,group = 75070
		,next_id = 750702
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [7507002]
		,power = 1000
	};
get_skill(750702) -> 
	#skill_data{
		bid = 750702
		,name = ?T("天蝎之力")
		,owner = ?T("星命被动")
		,group = 75070
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [7507003]
		,power = 1500
	};
get_skill(750800) -> 
	#skill_data{
		bid = 750800
		,name = ?T("射手之力")
		,owner = ?T("星命被动")
		,group = 75080
		,next_id = 750801
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7508001]
		,power = 500
	};
get_skill(750801) -> 
	#skill_data{
		bid = 750801
		,name = ?T("射手之力")
		,owner = ?T("星命被动")
		,group = 75080
		,next_id = 750802
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7508002]
		,power = 1000
	};
get_skill(750802) -> 
	#skill_data{
		bid = 750802
		,name = ?T("射手之力")
		,owner = ?T("星命被动")
		,group = 75080
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [7508003]
		,power = 1500
	};
get_skill(750900) -> 
	#skill_data{
		bid = 750900
		,name = ?T("摩羯之力")
		,owner = ?T("星命被动")
		,group = 75090
		,next_id = 750901
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [7509001,7509011]
		,power = 500
	};
get_skill(750901) -> 
	#skill_data{
		bid = 750901
		,name = ?T("摩羯之力")
		,owner = ?T("星命被动")
		,group = 75090
		,next_id = 750902
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [7509002,7509012]
		,power = 1000
	};
get_skill(750902) -> 
	#skill_data{
		bid = 750902
		,name = ?T("摩羯之力")
		,owner = ?T("星命被动")
		,group = 75090
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [7509003,7509013]
		,power = 1500
	};
get_skill(751000) -> 
	#skill_data{
		bid = 751000
		,name = ?T("水瓶之力")
		,owner = ?T("星命被动")
		,group = 75100
		,next_id = 751001
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_cure
		,target = self
		,count = 1
		,effect_list = [7510001]
		,power = 500
	};
get_skill(751001) -> 
	#skill_data{
		bid = 751001
		,name = ?T("水瓶之力")
		,owner = ?T("星命被动")
		,group = 75100
		,next_id = 751002
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_cure
		,target = self
		,count = 1
		,effect_list = [7510002]
		,power = 1000
	};
get_skill(751002) -> 
	#skill_data{
		bid = 751002
		,name = ?T("水瓶之力")
		,owner = ?T("星命被动")
		,group = 75100
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_cure
		,target = self
		,count = 1
		,effect_list = [7510003]
		,power = 1500
	};
get_skill(751100) -> 
	#skill_data{
		bid = 751100
		,name = ?T("双鱼之力")
		,owner = ?T("星命被动")
		,group = 75110
		,next_id = 751101
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [7511001]
		,power = 500
	};
get_skill(751101) -> 
	#skill_data{
		bid = 751101
		,name = ?T("双鱼之力")
		,owner = ?T("星命被动")
		,group = 75110
		,next_id = 751102
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [7511002]
		,power = 1000
	};
get_skill(751102) -> 
	#skill_data{
		bid = 751102
		,name = ?T("双鱼之力")
		,owner = ?T("星命被动")
		,group = 75110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [7511003]
		,power = 1500
	};
get_skill(761001) -> 
	#skill_data{
		bid = 761001
		,name = ?T("法师克星1")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610001]
	};
get_skill(761002) -> 
	#skill_data{
		bid = 761002
		,name = ?T("法师克星2")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610002]
	};
get_skill(761003) -> 
	#skill_data{
		bid = 761003
		,name = ?T("法师克星3")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610003]
	};
get_skill(761004) -> 
	#skill_data{
		bid = 761004
		,name = ?T("法师克星4")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610004]
	};
get_skill(761005) -> 
	#skill_data{
		bid = 761005
		,name = ?T("法师克星5")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610005]
	};
get_skill(761006) -> 
	#skill_data{
		bid = 761006
		,name = ?T("法师克星6")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610006]
	};
get_skill(761007) -> 
	#skill_data{
		bid = 761007
		,name = ?T("法师克星7")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610007]
	};
get_skill(761008) -> 
	#skill_data{
		bid = 761008
		,name = ?T("法师克星8")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610008]
	};
get_skill(761009) -> 
	#skill_data{
		bid = 761009
		,name = ?T("法师克星9")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 761010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610009]
	};
get_skill(761010) -> 
	#skill_data{
		bid = 761010
		,name = ?T("法师克星10")
		,owner = ?T("通用被动")
		,group = 76100
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7610010]
	};
get_skill(762001) -> 
	#skill_data{
		bid = 762001
		,name = ?T("战士克星1")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620001]
	};
get_skill(762002) -> 
	#skill_data{
		bid = 762002
		,name = ?T("战士克星2")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620002]
	};
get_skill(762003) -> 
	#skill_data{
		bid = 762003
		,name = ?T("战士克星3")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620003]
	};
get_skill(762004) -> 
	#skill_data{
		bid = 762004
		,name = ?T("战士克星4")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620004]
	};
get_skill(762005) -> 
	#skill_data{
		bid = 762005
		,name = ?T("战士克星5")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620005]
	};
get_skill(762006) -> 
	#skill_data{
		bid = 762006
		,name = ?T("战士克星6")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620006]
	};
get_skill(762007) -> 
	#skill_data{
		bid = 762007
		,name = ?T("战士克星7")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620007]
	};
get_skill(762008) -> 
	#skill_data{
		bid = 762008
		,name = ?T("战士克星8")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620008]
	};
get_skill(762009) -> 
	#skill_data{
		bid = 762009
		,name = ?T("战士克星9")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 762010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620009]
	};
get_skill(762010) -> 
	#skill_data{
		bid = 762010
		,name = ?T("战士克星10")
		,owner = ?T("通用被动")
		,group = 76200
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7620010]
	};
get_skill(763001) -> 
	#skill_data{
		bid = 763001
		,name = ?T("坦克克星1")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630001]
	};
get_skill(763002) -> 
	#skill_data{
		bid = 763002
		,name = ?T("坦克克星2")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630002]
	};
get_skill(763003) -> 
	#skill_data{
		bid = 763003
		,name = ?T("坦克克星3")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630003]
	};
get_skill(763004) -> 
	#skill_data{
		bid = 763004
		,name = ?T("坦克克星4")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630004]
	};
get_skill(763005) -> 
	#skill_data{
		bid = 763005
		,name = ?T("坦克克星5")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630005]
	};
get_skill(763006) -> 
	#skill_data{
		bid = 763006
		,name = ?T("坦克克星6")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630006]
	};
get_skill(763007) -> 
	#skill_data{
		bid = 763007
		,name = ?T("坦克克星7")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630007]
	};
get_skill(763008) -> 
	#skill_data{
		bid = 763008
		,name = ?T("坦克克星8")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630008]
	};
get_skill(763009) -> 
	#skill_data{
		bid = 763009
		,name = ?T("坦克克星9")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 763010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630009]
	};
get_skill(763010) -> 
	#skill_data{
		bid = 763010
		,name = ?T("坦克克星10")
		,owner = ?T("通用被动")
		,group = 76300
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7630010]
	};
get_skill(764001) -> 
	#skill_data{
		bid = 764001
		,name = ?T("辅助克星1")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640001]
	};
get_skill(764002) -> 
	#skill_data{
		bid = 764002
		,name = ?T("辅助克星2")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640002]
	};
get_skill(764003) -> 
	#skill_data{
		bid = 764003
		,name = ?T("辅助克星3")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640003]
	};
get_skill(764004) -> 
	#skill_data{
		bid = 764004
		,name = ?T("辅助克星4")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640004]
	};
get_skill(764005) -> 
	#skill_data{
		bid = 764005
		,name = ?T("辅助克星5")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640005]
	};
get_skill(764006) -> 
	#skill_data{
		bid = 764006
		,name = ?T("辅助克星6")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640006]
	};
get_skill(764007) -> 
	#skill_data{
		bid = 764007
		,name = ?T("辅助克星7")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640007]
	};
get_skill(764008) -> 
	#skill_data{
		bid = 764008
		,name = ?T("辅助克星8")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640008]
	};
get_skill(764009) -> 
	#skill_data{
		bid = 764009
		,name = ?T("辅助克星9")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 764010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640009]
	};
get_skill(764010) -> 
	#skill_data{
		bid = 764010
		,name = ?T("辅助克星10")
		,owner = ?T("通用被动")
		,group = 76400
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [7640010]
	};
get_skill(771001) -> 
	#skill_data{
		bid = 771001
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710001]
	};
get_skill(771002) -> 
	#skill_data{
		bid = 771002
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710002]
	};
get_skill(771003) -> 
	#skill_data{
		bid = 771003
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710003]
	};
get_skill(771004) -> 
	#skill_data{
		bid = 771004
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710004]
	};
get_skill(771005) -> 
	#skill_data{
		bid = 771005
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710005]
	};
get_skill(771006) -> 
	#skill_data{
		bid = 771006
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710006]
	};
get_skill(771007) -> 
	#skill_data{
		bid = 771007
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710007]
	};
get_skill(771008) -> 
	#skill_data{
		bid = 771008
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710008]
	};
get_skill(771009) -> 
	#skill_data{
		bid = 771009
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 771010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710009]
	};
get_skill(771010) -> 
	#skill_data{
		bid = 771010
		,name = ?T("魔甲")
		,owner = ?T("通用被动")
		,group = 77100
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [7710010]
	};
get_skill(772001) -> 
	#skill_data{
		bid = 772001
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720001]
	};
get_skill(772002) -> 
	#skill_data{
		bid = 772002
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720002]
	};
get_skill(772003) -> 
	#skill_data{
		bid = 772003
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720003]
	};
get_skill(772004) -> 
	#skill_data{
		bid = 772004
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720004]
	};
get_skill(772005) -> 
	#skill_data{
		bid = 772005
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720005]
	};
get_skill(772006) -> 
	#skill_data{
		bid = 772006
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720006]
	};
get_skill(772007) -> 
	#skill_data{
		bid = 772007
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720007]
	};
get_skill(772008) -> 
	#skill_data{
		bid = 772008
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720008]
	};
get_skill(772009) -> 
	#skill_data{
		bid = 772009
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 772010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720009]
	};
get_skill(772010) -> 
	#skill_data{
		bid = 772010
		,name = ?T("神战")
		,owner = ?T("通用被动")
		,group = 77200
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [7720010]
	};
get_skill(773001) -> 
	#skill_data{
		bid = 773001
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730001]
	};
get_skill(773002) -> 
	#skill_data{
		bid = 773002
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730002]
	};
get_skill(773003) -> 
	#skill_data{
		bid = 773003
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730003]
	};
get_skill(773004) -> 
	#skill_data{
		bid = 773004
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730004]
	};
get_skill(773005) -> 
	#skill_data{
		bid = 773005
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730005]
	};
get_skill(773006) -> 
	#skill_data{
		bid = 773006
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730006]
	};
get_skill(773007) -> 
	#skill_data{
		bid = 773007
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730007]
	};
get_skill(773008) -> 
	#skill_data{
		bid = 773008
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730008]
	};
get_skill(773009) -> 
	#skill_data{
		bid = 773009
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 773010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730009]
	};
get_skill(773010) -> 
	#skill_data{
		bid = 773010
		,name = ?T("龙威")
		,owner = ?T("通用被动")
		,group = 77300
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_crit_before_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [7730010]
	};
get_skill(774001) -> 
	#skill_data{
		bid = 774001
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740001]
	};
get_skill(774002) -> 
	#skill_data{
		bid = 774002
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740002]
	};
get_skill(774003) -> 
	#skill_data{
		bid = 774003
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740003]
	};
get_skill(774004) -> 
	#skill_data{
		bid = 774004
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740004]
	};
get_skill(774005) -> 
	#skill_data{
		bid = 774005
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740005]
	};
get_skill(774006) -> 
	#skill_data{
		bid = 774006
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740006]
	};
get_skill(774007) -> 
	#skill_data{
		bid = 774007
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740007]
	};
get_skill(774008) -> 
	#skill_data{
		bid = 774008
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740008]
	};
get_skill(774009) -> 
	#skill_data{
		bid = 774009
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 774010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740009]
	};
get_skill(774010) -> 
	#skill_data{
		bid = 774010
		,name = ?T("神愈")
		,owner = ?T("通用被动")
		,group = 77400
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_cure
		,target = alive_ally
		,count = 1
		,effect_list = [7740010]
	};
get_skill(775001) -> 
	#skill_data{
		bid = 775001
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750001]
	};
get_skill(775002) -> 
	#skill_data{
		bid = 775002
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750002]
	};
get_skill(775003) -> 
	#skill_data{
		bid = 775003
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750003]
	};
get_skill(775004) -> 
	#skill_data{
		bid = 775004
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750004]
	};
get_skill(775005) -> 
	#skill_data{
		bid = 775005
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750005]
	};
get_skill(775006) -> 
	#skill_data{
		bid = 775006
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750006]
	};
get_skill(775007) -> 
	#skill_data{
		bid = 775007
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750007]
	};
get_skill(775008) -> 
	#skill_data{
		bid = 775008
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750008]
	};
get_skill(775009) -> 
	#skill_data{
		bid = 775009
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 775010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750009]
	};
get_skill(775010) -> 
	#skill_data{
		bid = 775010
		,name = ?T("玄护")
		,owner = ?T("通用被动")
		,group = 77500
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = when_self_be_control
		,trigger_param = {round_limit, 1}
		,target = self
		,count = 1
		,effect_list = [7750010]
	};
get_skill(776001) -> 
	#skill_data{
		bid = 776001
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 79}]
	};
get_skill(776002) -> 
	#skill_data{
		bid = 776002
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 120}]
	};
get_skill(776003) -> 
	#skill_data{
		bid = 776003
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 164}]
	};
get_skill(776004) -> 
	#skill_data{
		bid = 776004
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 213}]
	};
get_skill(776005) -> 
	#skill_data{
		bid = 776005
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 267}]
	};
get_skill(776006) -> 
	#skill_data{
		bid = 776006
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 327}]
	};
get_skill(776007) -> 
	#skill_data{
		bid = 776007
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 394}]
	};
get_skill(776008) -> 
	#skill_data{
		bid = 776008
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 470}]
	};
get_skill(776009) -> 
	#skill_data{
		bid = 776009
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 776010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 556}]
	};
get_skill(776010) -> 
	#skill_data{
		bid = 776010
		,name = ?T("芊佑")
		,owner = ?T("通用被动")
		,group = 77600
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{toughness, 655}]
	};
get_skill(800011) -> 
	#skill_data{
		bid = 800011
		,name = ?T("破军")
		,owner = ?T("装备被动")
		,group = 80001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_ally
		,count = 1
		,effect_list = [8000101]
		,power = 100
	};
get_skill(800021) -> 
	#skill_data{
		bid = 800021
		,name = ?T("预言者")
		,owner = ?T("装备被动")
		,group = 80002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_round_end
		,target = alive_ally
		,count = 1
		,effect_list = [8000201]
		,power = 100
	};
get_skill(800031) -> 
	#skill_data{
		bid = 800031
		,name = ?T("玄武")
		,owner = ?T("装备被动")
		,group = 80003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = alive_ally
		,count = 1
		,effect_list = [8000301]
		,power = 100
	};
get_skill(800041) -> 
	#skill_data{
		bid = 800041
		,name = ?T("信仰")
		,owner = ?T("装备被动")
		,group = 80004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = alive_ally
		,count = 1
		,effect_list = [8000401]
		,power = 100
	};
get_skill(800051) -> 
	#skill_data{
		bid = 800051
		,name = ?T("英勇")
		,owner = ?T("装备被动")
		,group = 80005
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_ally
		,count = 1
		,effect_list = [8000501]
		,power = 100
	};
get_skill(800061) -> 
	#skill_data{
		bid = 800061
		,name = ?T("战吼")
		,owner = ?T("装备被动")
		,group = 80006
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = alive_ally
		,count = 1
		,effect_list = [8000601]
		,power = 100
	};
get_skill(800071) -> 
	#skill_data{
		bid = 800071
		,name = ?T("轩辕")
		,owner = ?T("装备被动")
		,group = 80007
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_crit
		,target = alive_ally
		,count = 1
		,effect_list = [8000701]
		,power = 100
	};
get_skill(800081) -> 
	#skill_data{
		bid = 800081
		,name = ?T("追风")
		,owner = ?T("装备被动")
		,group = 80008
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = alive_ally
		,count = 1
		,add_attr = [{speed_per,200}]
		,power = 100
	};
get_skill(800091) -> 
	#skill_data{
		bid = 800091
		,name = ?T("秩序")
		,owner = ?T("装备被动")
		,group = 80009
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8000901]
		,power = 100
	};
get_skill(800101) -> 
	#skill_data{
		bid = 800101
		,name = ?T("木灵")
		,owner = ?T("装备被动")
		,group = 80010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_cure
		,target = alive_ally
		,count = 1
		,effect_list = [8001001]
		,power = 100
	};
get_skill(800111) -> 
	#skill_data{
		bid = 800111
		,name = ?T("嗜血")
		,owner = ?T("装备被动")
		,group = 80011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8001101]
		,power = 100
	};
get_skill(800121) -> 
	#skill_data{
		bid = 800121
		,name = ?T("圣光")
		,owner = ?T("装备被动")
		,group = 80012
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_dead
		,target = alive_ally
		,count = 1
		,effect_list = [8001201]
		,power = 100
	};
get_skill(800131) -> 
	#skill_data{
		bid = 800131
		,name = ?T("复仇")
		,owner = ?T("装备被动")
		,group = 80013
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [8001301]
		,power = 100
	};
get_skill(800141) -> 
	#skill_data{
		bid = 800141
		,name = ?T("回音")
		,owner = ?T("装备被动")
		,group = 80014
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_ally
		,count = 1
		,effect_list = [8001401]
		,power = 100
	};
get_skill(800151) -> 
	#skill_data{
		bid = 800151
		,name = ?T("元素")
		,owner = ?T("装备被动")
		,group = 80015
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_ally
		,count = 1
		,effect_list = [8001501]
		,power = 100
	};
get_skill(810001) -> 
	#skill_data{
		bid = 810001
		,name = ?T("必杀")
		,owner = ?T("英雄被动")
		,group = 81000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{crit_rate, 100}]
		,power = 100
	};
get_skill(810011) -> 
	#skill_data{
		bid = 810011
		,name = ?T("暴躁")
		,owner = ?T("英雄被动")
		,group = 81001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{crit_ratio, 200}]
		,power = 100
	};
get_skill(810021) -> 
	#skill_data{
		bid = 810021
		,name = ?T("精准")
		,owner = ?T("英雄被动")
		,group = 81002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,100}]
		,power = 100
	};
get_skill(810031) -> 
	#skill_data{
		bid = 810031
		,name = ?T("物理连击")
		,owner = ?T("英雄被动")
		,group = 81003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8100310]
		,power = 100
	};
get_skill(810041) -> 
	#skill_data{
		bid = 810041
		,name = ?T("伤害波动")
		,owner = ?T("英雄被动")
		,group = 81004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [8100410]
		,power = 100
	};
get_skill(810051) -> 
	#skill_data{
		bid = 810051
		,name = ?T("神佑")
		,owner = ?T("英雄被动")
		,group = 81005
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8100510]
		,power = 100
	};
get_skill(810061) -> 
	#skill_data{
		bid = 810061
		,name = ?T("气势")
		,owner = ?T("英雄被动")
		,group = 81006
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [8100610]
		,power = 100
	};
get_skill(810071) -> 
	#skill_data{
		bid = 810071
		,name = ?T("幸运")
		,owner = ?T("英雄被动")
		,group = 81007
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{tenacity,100}]
		,power = 100
	};
get_skill(810081) -> 
	#skill_data{
		bid = 810081
		,name = ?T("神迹")
		,owner = ?T("英雄被动")
		,group = 81008
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8100810]
		,power = 100
	};
get_skill(810091) -> 
	#skill_data{
		bid = 810091
		,name = ?T("凝神")
		,owner = ?T("英雄被动")
		,group = 81009
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,100}]
		,power = 100
	};
get_skill(810101) -> 
	#skill_data{
		bid = 810101
		,name = ?T("保命")
		,owner = ?T("英雄被动")
		,group = 81010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8101010]
		,power = 100
	};
get_skill(810111) -> 
	#skill_data{
		bid = 810111
		,name = ?T("暴烈")
		,owner = ?T("英雄被动")
		,group = 81011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_crit
		,target = self
		,count = 1
		,effect_list = [8101110]
		,power = 100
	};
get_skill(810121) -> 
	#skill_data{
		bid = 810121
		,name = ?T("护盾")
		,owner = ?T("英雄被动")
		,group = 81012
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8101210]
		,power = 100
	};
get_skill(810131) -> 
	#skill_data{
		bid = 810131
		,name = ?T("再生")
		,owner = ?T("英雄被动")
		,group = 81013
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [8101310]
		,power = 100
	};
get_skill(810141) -> 
	#skill_data{
		bid = 810141
		,name = ?T("庇佑")
		,owner = ?T("英雄被动")
		,group = 81014
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_ally_be_hurt
		,target = alive_ally
		,count = 1
		,effect_list = [8101410]
		,power = 100
	};
get_skill(810151) -> 
	#skill_data{
		bid = 810151
		,name = ?T("法术连击")
		,owner = ?T("英雄被动")
		,group = 81015
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8100310]
		,power = 100
	};
get_skill(811002) -> 
	#skill_data{
		bid = 811002
		,name = ?T("中级必杀")
		,owner = ?T("英雄被动")
		,group = 81100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{crit_rate, 150}]
		,power = 100
	};
get_skill(811012) -> 
	#skill_data{
		bid = 811012
		,name = ?T("中级暴躁")
		,owner = ?T("英雄被动")
		,group = 81101
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{crit_ratio, 300}]
		,power = 100
	};
get_skill(811022) -> 
	#skill_data{
		bid = 811022
		,name = ?T("中级精准")
		,owner = ?T("英雄被动")
		,group = 81102
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,150}]
		,power = 100
	};
get_skill(811032) -> 
	#skill_data{
		bid = 811032
		,name = ?T("中级物连")
		,owner = ?T("英雄被动")
		,group = 81103
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8110310]
		,power = 100
	};
get_skill(811042) -> 
	#skill_data{
		bid = 811042
		,name = ?T("中级波动")
		,owner = ?T("英雄被动")
		,group = 81104
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [8110410]
		,power = 100
	};
get_skill(811052) -> 
	#skill_data{
		bid = 811052
		,name = ?T("中级神佑")
		,owner = ?T("英雄被动")
		,group = 81105
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8110510]
		,power = 100
	};
get_skill(811062) -> 
	#skill_data{
		bid = 811062
		,name = ?T("中级气势")
		,owner = ?T("英雄被动")
		,group = 81106
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [8110610]
		,power = 100
	};
get_skill(811072) -> 
	#skill_data{
		bid = 811072
		,name = ?T("中级幸运")
		,owner = ?T("英雄被动")
		,group = 81107
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{tenacity,150}]
		,power = 100
	};
get_skill(811082) -> 
	#skill_data{
		bid = 811082
		,name = ?T("中级神迹")
		,owner = ?T("英雄被动")
		,group = 81108
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8110810]
		,power = 100
	};
get_skill(811092) -> 
	#skill_data{
		bid = 811092
		,name = ?T("中级凝神")
		,owner = ?T("英雄被动")
		,group = 81109
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,150}]
		,power = 100
	};
get_skill(811102) -> 
	#skill_data{
		bid = 811102
		,name = ?T("中级保命")
		,owner = ?T("英雄被动")
		,group = 81110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8111010]
		,power = 100
	};
get_skill(811112) -> 
	#skill_data{
		bid = 811112
		,name = ?T("中级暴烈")
		,owner = ?T("英雄被动")
		,group = 81111
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_crit
		,target = self
		,count = 1
		,effect_list = [8111110]
		,power = 100
	};
get_skill(811122) -> 
	#skill_data{
		bid = 811122
		,name = ?T("中级护盾")
		,owner = ?T("英雄被动")
		,group = 81112
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8111210]
		,power = 100
	};
get_skill(811132) -> 
	#skill_data{
		bid = 811132
		,name = ?T("中级再生")
		,owner = ?T("英雄被动")
		,group = 81113
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [8111310]
		,power = 100
	};
get_skill(811142) -> 
	#skill_data{
		bid = 811142
		,name = ?T("中级庇佑")
		,owner = ?T("英雄被动")
		,group = 81114
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_ally_be_hurt
		,target = alive_ally
		,count = 1
		,effect_list = [8111410]
		,power = 100
	};
get_skill(811152) -> 
	#skill_data{
		bid = 811152
		,name = ?T("中级法连")
		,owner = ?T("英雄被动")
		,group = 81115
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8110310]
		,power = 100
	};
get_skill(812003) -> 
	#skill_data{
		bid = 812003
		,name = ?T("高级必杀")
		,owner = ?T("英雄被动")
		,group = 81200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{crit_rate, 200}]
		,power = 100
	};
get_skill(812013) -> 
	#skill_data{
		bid = 812013
		,name = ?T("高级暴躁")
		,owner = ?T("英雄被动")
		,group = 81201
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{crit_ratio, 400}]
		,power = 100
	};
get_skill(812023) -> 
	#skill_data{
		bid = 812023
		,name = ?T("高级精准")
		,owner = ?T("英雄被动")
		,group = 81202
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,200}]
		,power = 100
	};
get_skill(812033) -> 
	#skill_data{
		bid = 812033
		,name = ?T("高级连击")
		,owner = ?T("英雄被动")
		,group = 81203
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8120310]
		,power = 100
	};
get_skill(812043) -> 
	#skill_data{
		bid = 812043
		,name = ?T("高级波动")
		,owner = ?T("英雄被动")
		,group = 81204
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [8120410]
		,power = 100
	};
get_skill(812053) -> 
	#skill_data{
		bid = 812053
		,name = ?T("高级神佑")
		,owner = ?T("英雄被动")
		,group = 81205
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8120510]
		,power = 100
	};
get_skill(812063) -> 
	#skill_data{
		bid = 812063
		,name = ?T("高级气势")
		,owner = ?T("英雄被动")
		,group = 81206
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [8120610]
		,power = 100
	};
get_skill(812073) -> 
	#skill_data{
		bid = 812073
		,name = ?T("高级幸运")
		,owner = ?T("英雄被动")
		,group = 81207
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{tenacity,200}]
		,power = 100
	};
get_skill(812083) -> 
	#skill_data{
		bid = 812083
		,name = ?T("高级神迹")
		,owner = ?T("英雄被动")
		,group = 81208
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8120810]
		,power = 100
	};
get_skill(812093) -> 
	#skill_data{
		bid = 812093
		,name = ?T("高级凝神")
		,owner = ?T("英雄被动")
		,group = 81209
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,200}]
		,power = 100
	};
get_skill(812103) -> 
	#skill_data{
		bid = 812103
		,name = ?T("高级保命")
		,owner = ?T("英雄被动")
		,group = 81210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8121010]
		,power = 100
	};
get_skill(812113) -> 
	#skill_data{
		bid = 812113
		,name = ?T("高级暴烈")
		,owner = ?T("英雄被动")
		,group = 81211
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_crit
		,target = self
		,count = 1
		,effect_list = [8121110]
		,power = 100
	};
get_skill(812123) -> 
	#skill_data{
		bid = 812123
		,name = ?T("高级护盾")
		,owner = ?T("英雄被动")
		,group = 81212
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8121210]
		,power = 100
	};
get_skill(812133) -> 
	#skill_data{
		bid = 812133
		,name = ?T("高级再生")
		,owner = ?T("英雄被动")
		,group = 81213
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [8121310]
		,power = 100
	};
get_skill(812143) -> 
	#skill_data{
		bid = 812143
		,name = ?T("海神庇佑")
		,owner = ?T("英雄被动")
		,group = 81214
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_ally_be_hurt
		,target = alive_ally
		,count = 1
		,effect_list = [8121410]
		,power = 100
	};
get_skill(812153) -> 
	#skill_data{
		bid = 812153
		,name = ?T("高级法连")
		,owner = ?T("英雄被动")
		,group = 81215
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8120310]
		,power = 100
	};
get_skill(820010) -> 
	#skill_data{
		bid = 820010
		,name = ?T("强壮")
		,owner = ?T("英雄被动2")
		,group = 82001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per, 200}]
		,power = 100
	};
get_skill(820020) -> 
	#skill_data{
		bid = 820020
		,name = ?T("中级强壮")
		,owner = ?T("英雄被动2")
		,group = 82002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per, 250}]
		,power = 100
	};
get_skill(820030) -> 
	#skill_data{
		bid = 820030
		,name = ?T("高级强壮")
		,owner = ?T("英雄被动2")
		,group = 82003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per, 300}]
		,power = 100
	};
get_skill(820110) -> 
	#skill_data{
		bid = 820110
		,name = ?T("强力")
		,owner = ?T("英雄被动2")
		,group = 82011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 200}]
		,power = 100
	};
get_skill(820120) -> 
	#skill_data{
		bid = 820120
		,name = ?T("中级强力")
		,owner = ?T("英雄被动2")
		,group = 82012
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 250}]
		,power = 100
	};
get_skill(820130) -> 
	#skill_data{
		bid = 820130
		,name = ?T("高级强力")
		,owner = ?T("英雄被动2")
		,group = 82013
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 300}]
		,power = 100
	};
get_skill(820210) -> 
	#skill_data{
		bid = 820210
		,name = ?T("固守")
		,owner = ?T("英雄被动2")
		,group = 82021
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per, 200}]
		,power = 100
	};
get_skill(820220) -> 
	#skill_data{
		bid = 820220
		,name = ?T("中级固守")
		,owner = ?T("英雄被动2")
		,group = 82022
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per, 250}]
		,power = 100
	};
get_skill(820230) -> 
	#skill_data{
		bid = 820230
		,name = ?T("高级固守")
		,owner = ?T("英雄被动2")
		,group = 82023
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per, 300}]
		,power = 100
	};
get_skill(835001) -> 
	#skill_data{
		bid = 835001
		,name = ?T("刚毅")
		,owner = ?T("神器被动")
		,group = 83500
		,next_id = 835002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 6
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8350001]
		,power = 800
	};
get_skill(835002) -> 
	#skill_data{
		bid = 835002
		,name = ?T("中级刚毅")
		,owner = ?T("神器被动")
		,group = 83500
		,next_id = 835003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 6
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8350002]
		,power = 1500
	};
get_skill(835003) -> 
	#skill_data{
		bid = 835003
		,name = ?T("高级刚毅")
		,owner = ?T("神器被动")
		,group = 83500
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 6
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8350003]
		,power = 2100
	};
get_skill(835011) -> 
	#skill_data{
		bid = 835011
		,name = ?T("圣盾")
		,owner = ?T("神器被动")
		,group = 83501
		,next_id = 835012
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8350101]
		,power = 800
	};
get_skill(835012) -> 
	#skill_data{
		bid = 835012
		,name = ?T("中级圣盾")
		,owner = ?T("神器被动")
		,group = 83501
		,next_id = 835013
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8350102]
		,power = 1500
	};
get_skill(835013) -> 
	#skill_data{
		bid = 835013
		,name = ?T("高级圣盾")
		,owner = ?T("神器被动")
		,group = 83501
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8350103]
		,power = 2100
	};
get_skill(835021) -> 
	#skill_data{
		bid = 835021
		,name = ?T("幸运")
		,owner = ?T("神器被动")
		,group = 83502
		,next_id = 835022
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [8350201]
		,power = 800
	};
get_skill(835022) -> 
	#skill_data{
		bid = 835022
		,name = ?T("中级幸运")
		,owner = ?T("神器被动")
		,group = 83502
		,next_id = 835023
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [8350202]
		,power = 1500
	};
get_skill(835023) -> 
	#skill_data{
		bid = 835023
		,name = ?T("高级幸运")
		,owner = ?T("神器被动")
		,group = 83502
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [8350203]
		,power = 2100
	};
get_skill(835031) -> 
	#skill_data{
		bid = 835031
		,name = ?T("抗暴")
		,owner = ?T("神器被动")
		,group = 83503
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{tenacity,100}]
		,power = 800
	};
get_skill(835032) -> 
	#skill_data{
		bid = 835032
		,name = ?T("中级抗暴")
		,owner = ?T("神器被动")
		,group = 83503
		,next_id = 835032
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{tenacity,150}]
		,power = 1500
	};
get_skill(835033) -> 
	#skill_data{
		bid = 835033
		,name = ?T("高级抗暴")
		,owner = ?T("神器被动")
		,group = 83503
		,next_id = 835033
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{tenacity,200}]
		,power = 2100
	};
get_skill(835041) -> 
	#skill_data{
		bid = 835041
		,name = ?T("神迹")
		,owner = ?T("神器被动")
		,group = 83504
		,next_id = 835042
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8350401]
		,power = 800
	};
get_skill(835042) -> 
	#skill_data{
		bid = 835042
		,name = ?T("中级神迹")
		,owner = ?T("神器被动")
		,group = 83504
		,next_id = 835043
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8350402]
		,power = 1500
	};
get_skill(835043) -> 
	#skill_data{
		bid = 835043
		,name = ?T("高级神迹")
		,owner = ?T("神器被动")
		,group = 83504
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [8350403]
		,power = 2100
	};
get_skill(835051) -> 
	#skill_data{
		bid = 835051
		,name = ?T("连击")
		,owner = ?T("神器被动")
		,group = 83505
		,next_id = 835052
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8350501]
		,power = 800
	};
get_skill(835052) -> 
	#skill_data{
		bid = 835052
		,name = ?T("中级连击")
		,owner = ?T("神器被动")
		,group = 83505
		,next_id = 835053
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8350502]
		,power = 1500
	};
get_skill(835053) -> 
	#skill_data{
		bid = 835053
		,name = ?T("高级连击")
		,owner = ?T("神器被动")
		,group = 83505
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = self
		,count = 1
		,effect_list = [8350503]
		,power = 2100
	};
get_skill(835061) -> 
	#skill_data{
		bid = 835061
		,name = ?T("穿甲")
		,owner = ?T("神器被动")
		,group = 83506
		,next_id = 835062
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8350601]
		,power = 800
	};
get_skill(835062) -> 
	#skill_data{
		bid = 835062
		,name = ?T("中级穿甲")
		,owner = ?T("神器被动")
		,group = 83506
		,next_id = 835063
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8350602]
		,power = 1500
	};
get_skill(835063) -> 
	#skill_data{
		bid = 835063
		,name = ?T("高级穿甲")
		,owner = ?T("神器被动")
		,group = 83506
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8350603]
		,power = 2100
	};
get_skill(835071) -> 
	#skill_data{
		bid = 835071
		,name = ?T("隐身")
		,owner = ?T("神器被动")
		,group = 83507
		,next_id = 835072
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [8350701]
		,power = 800
	};
get_skill(835072) -> 
	#skill_data{
		bid = 835072
		,name = ?T("中级隐身")
		,owner = ?T("神器被动")
		,group = 83507
		,next_id = 835073
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [8350702]
		,power = 1500
	};
get_skill(835073) -> 
	#skill_data{
		bid = 835073
		,name = ?T("高级隐身")
		,owner = ?T("神器被动")
		,group = 83507
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [8350703]
		,power = 2100
	};
get_skill(835081) -> 
	#skill_data{
		bid = 835081
		,name = ?T("洞察")
		,owner = ?T("神器被动")
		,group = 83508
		,next_id = 835082
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [8350801]
		,add_attr = [{dam,50}]
		,power = 800
	};
get_skill(835082) -> 
	#skill_data{
		bid = 835082
		,name = ?T("中级洞察")
		,owner = ?T("神器被动")
		,group = 83508
		,next_id = 835083
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [8350801]
		,add_attr = [{dam,100}]
		,power = 1500
	};
get_skill(835083) -> 
	#skill_data{
		bid = 835083
		,name = ?T("高级洞察")
		,owner = ?T("神器被动")
		,group = 83508
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [8350801]
		,add_attr = [{dam,150}]
		,power = 2100
	};
get_skill(835091) -> 
	#skill_data{
		bid = 835091
		,name = ?T("洞察")
		,owner = ?T("神器被动")
		,group = 83509
		,next_id = 835092
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8350901]
		,power = 800
	};
get_skill(835092) -> 
	#skill_data{
		bid = 835092
		,name = ?T("中级洞察")
		,owner = ?T("神器被动")
		,group = 83509
		,next_id = 835093
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8350901]
		,power = 1500
	};
get_skill(835093) -> 
	#skill_data{
		bid = 835093
		,name = ?T("高级洞察")
		,owner = ?T("神器被动")
		,group = 83509
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8350901]
		,power = 2100
	};
get_skill(835101) -> 
	#skill_data{
		bid = 835101
		,name = ?T("暗伤")
		,owner = ?T("神器被动")
		,group = 83510
		,next_id = 835102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351001]
		,power = 800
	};
get_skill(835102) -> 
	#skill_data{
		bid = 835102
		,name = ?T("中级暗伤")
		,owner = ?T("神器被动")
		,group = 83510
		,next_id = 835103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351002]
		,power = 1500
	};
get_skill(835103) -> 
	#skill_data{
		bid = 835103
		,name = ?T("高级暗伤")
		,owner = ?T("神器被动")
		,group = 83510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351003]
		,power = 2100
	};
get_skill(835111) -> 
	#skill_data{
		bid = 835111
		,name = ?T("疗愈")
		,owner = ?T("神器被动")
		,group = 83511
		,next_id = 835112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [8351101]
		,add_attr = [{cure,50}]
		,power = 800
	};
get_skill(835112) -> 
	#skill_data{
		bid = 835112
		,name = ?T("中级疗愈")
		,owner = ?T("神器被动")
		,group = 83511
		,next_id = 835113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [8351102]
		,add_attr = [{cure,100}]
		,power = 1500
	};
get_skill(835113) -> 
	#skill_data{
		bid = 835113
		,name = ?T("高级疗愈")
		,owner = ?T("神器被动")
		,group = 83511
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_use_cure_skill
		,target = alive_ally
		,count = 1
		,effect_list = [8351103]
		,add_attr = [{cure,150}]
		,power = 2100
	};
get_skill(835121) -> 
	#skill_data{
		bid = 835121
		,name = ?T("蓄势")
		,owner = ?T("神器被动")
		,group = 83512
		,next_id = 835122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8351201]
		,power = 800
	};
get_skill(835122) -> 
	#skill_data{
		bid = 835122
		,name = ?T("中级蓄势")
		,owner = ?T("神器被动")
		,group = 83512
		,next_id = 835123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8351202]
		,power = 1500
	};
get_skill(835123) -> 
	#skill_data{
		bid = 835123
		,name = ?T("高级蓄势")
		,owner = ?T("神器被动")
		,group = 83512
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_be_hurt
		,target = self
		,count = 1
		,effect_list = [8351203]
		,power = 2100
	};
get_skill(835131) -> 
	#skill_data{
		bid = 835131
		,name = ?T("禁制")
		,owner = ?T("神器被动")
		,group = 83513
		,next_id = 835132
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351301]
		,power = 800
	};
get_skill(835132) -> 
	#skill_data{
		bid = 835132
		,name = ?T("中级禁制")
		,owner = ?T("神器被动")
		,group = 83513
		,next_id = 835133
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351302]
		,power = 1500
	};
get_skill(835133) -> 
	#skill_data{
		bid = 835133
		,name = ?T("高级禁制")
		,owner = ?T("神器被动")
		,group = 83513
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351303]
		,power = 2100
	};
get_skill(835141) -> 
	#skill_data{
		bid = 835141
		,name = ?T("扰咒")
		,owner = ?T("神器被动")
		,group = 83514
		,next_id = 835142
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351401]
		,add_attr = [{crit_rate,50}]
		,power = 800
	};
get_skill(835142) -> 
	#skill_data{
		bid = 835142
		,name = ?T("中级扰咒")
		,owner = ?T("神器被动")
		,group = 83514
		,next_id = 835143
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351402]
		,add_attr = [{crit_rate,100}]
		,power = 1500
	};
get_skill(835143) -> 
	#skill_data{
		bid = 835143
		,name = ?T("高级扰咒")
		,owner = ?T("神器被动")
		,group = 83514
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351403]
		,add_attr = [{crit_rate,150}]
		,power = 2100
	};
get_skill(835151) -> 
	#skill_data{
		bid = 835151
		,name = ?T("破壁")
		,owner = ?T("神器被动")
		,group = 83515
		,next_id = 835152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351501]
		,add_attr = [{crit_ratio,50}]
		,power = 800
	};
get_skill(835152) -> 
	#skill_data{
		bid = 835152
		,name = ?T("中级破壁")
		,owner = ?T("神器被动")
		,group = 83515
		,next_id = 835153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351502]
		,add_attr = [{crit_ratio,100}]
		,power = 1500
	};
get_skill(835153) -> 
	#skill_data{
		bid = 835153
		,name = ?T("高级破壁")
		,owner = ?T("神器被动")
		,group = 83515
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351503]
		,add_attr = [{crit_ratio,150}]
		,power = 2100
	};
get_skill(835161) -> 
	#skill_data{
		bid = 835161
		,name = ?T("穿刺")
		,owner = ?T("神器被动")
		,group = 83516
		,next_id = 835162
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351601]
		,add_attr = [{dam_s,50}]
		,power = 800
	};
get_skill(835162) -> 
	#skill_data{
		bid = 835162
		,name = ?T("中级穿刺")
		,owner = ?T("神器被动")
		,group = 83516
		,next_id = 835163
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351602]
		,add_attr = [{dam_s,100}]
		,power = 1500
	};
get_skill(835163) -> 
	#skill_data{
		bid = 835163
		,name = ?T("高级穿刺")
		,owner = ?T("神器被动")
		,group = 83516
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351603]
		,add_attr = [{dam_s,150}]
		,power = 2100
	};
get_skill(835171) -> 
	#skill_data{
		bid = 835171
		,name = ?T("狂暴")
		,owner = ?T("神器被动")
		,group = 83517
		,next_id = 835172
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351701]
		,add_attr = [{dam_p,50}]
		,power = 800
	};
get_skill(835172) -> 
	#skill_data{
		bid = 835172
		,name = ?T("中级狂暴")
		,owner = ?T("神器被动")
		,group = 83517
		,next_id = 835173
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351702]
		,add_attr = [{dam_p,100}]
		,power = 1500
	};
get_skill(835173) -> 
	#skill_data{
		bid = 835173
		,name = ?T("高级狂暴")
		,owner = ?T("神器被动")
		,group = 83517
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351703]
		,add_attr = [{dam_p,150}]
		,power = 2100
	};
get_skill(835181) -> 
	#skill_data{
		bid = 835181
		,name = ?T("重击")
		,owner = ?T("神器被动")
		,group = 83518
		,next_id = 835182
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351801]
		,power = 800
	};
get_skill(835182) -> 
	#skill_data{
		bid = 835182
		,name = ?T("中级重击")
		,owner = ?T("神器被动")
		,group = 83518
		,next_id = 835183
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351802]
		,power = 1500
	};
get_skill(835183) -> 
	#skill_data{
		bid = 835183
		,name = ?T("高级重击")
		,owner = ?T("神器被动")
		,group = 83518
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8351803]
		,power = 2100
	};
get_skill(835191) -> 
	#skill_data{
		bid = 835191
		,name = ?T("复生")
		,owner = ?T("神器被动")
		,group = 83519
		,next_id = 835192
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8351901]
		,power = 800
	};
get_skill(835192) -> 
	#skill_data{
		bid = 835192
		,name = ?T("中级复生")
		,owner = ?T("神器被动")
		,group = 83519
		,next_id = 835193
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8351902]
		,power = 1500
	};
get_skill(835193) -> 
	#skill_data{
		bid = 835193
		,name = ?T("高级复生")
		,owner = ?T("神器被动")
		,group = 83519
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [8351903]
		,power = 2100
	};
get_skill(835201) -> 
	#skill_data{
		bid = 835201
		,name = ?T("玄甲")
		,owner = ?T("神器被动")
		,group = 83520
		,next_id = 835202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [8352001]
		,power = 800
	};
get_skill(835202) -> 
	#skill_data{
		bid = 835202
		,name = ?T("中级玄甲")
		,owner = ?T("神器被动")
		,group = 83520
		,next_id = 835203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [8352002]
		,power = 1500
	};
get_skill(835203) -> 
	#skill_data{
		bid = 835203
		,name = ?T("高级玄甲")
		,owner = ?T("神器被动")
		,group = 83520
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [8352003]
		,power = 2100
	};
get_skill(835211) -> 
	#skill_data{
		bid = 835211
		,name = ?T("冲锋")
		,owner = ?T("神器被动")
		,group = 83521
		,next_id = 835212
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_enemy_round_end
		,target = self
		,count = 1
		,effect_list = [8352101]
		,power = 800
	};
get_skill(835212) -> 
	#skill_data{
		bid = 835212
		,name = ?T("中级冲锋")
		,owner = ?T("神器被动")
		,group = 83521
		,next_id = 835213
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_enemy_round_end
		,target = self
		,count = 1
		,effect_list = [8352102]
		,power = 1500
	};
get_skill(835213) -> 
	#skill_data{
		bid = 835213
		,name = ?T("高级冲锋")
		,owner = ?T("神器被动")
		,group = 83521
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = when_enemy_round_end
		,target = self
		,count = 1
		,effect_list = [8352103]
		,power = 2100
	};
get_skill(835221) -> 
	#skill_data{
		bid = 835221
		,name = ?T("封印")
		,owner = ?T("神器被动")
		,group = 83522
		,next_id = 835222
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8352201]
		,power = 800
	};
get_skill(835222) -> 
	#skill_data{
		bid = 835222
		,name = ?T("中级封印")
		,owner = ?T("神器被动")
		,group = 83522
		,next_id = 835223
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8352202]
		,power = 1500
	};
get_skill(835223) -> 
	#skill_data{
		bid = 835223
		,name = ?T("高级封印")
		,owner = ?T("神器被动")
		,group = 83522
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [8352203]
		,power = 2100
	};
get_skill(835231) -> 
	#skill_data{
		bid = 835231
		,name = ?T("命中")
		,owner = ?T("神器被动")
		,group = 83523
		,next_id = 835232
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,100}]
		,power = 800
	};
get_skill(835232) -> 
	#skill_data{
		bid = 835232
		,name = ?T("中级命中")
		,owner = ?T("神器被动")
		,group = 83523
		,next_id = 835233
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,150}]
		,power = 1500
	};
get_skill(835233) -> 
	#skill_data{
		bid = 835233
		,name = ?T("高级命中")
		,owner = ?T("神器被动")
		,group = 83523
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{hit_magic,200}]
		,power = 2100
	};
get_skill(835241) -> 
	#skill_data{
		bid = 835241
		,name = ?T("抵抗")
		,owner = ?T("神器被动")
		,group = 83524
		,next_id = 835242
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,100}]
		,power = 800
	};
get_skill(835242) -> 
	#skill_data{
		bid = 835242
		,name = ?T("中级抵抗")
		,owner = ?T("神器被动")
		,group = 83524
		,next_id = 835243
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,150}]
		,power = 1500
	};
get_skill(835243) -> 
	#skill_data{
		bid = 835243
		,name = ?T("高级抵抗")
		,owner = ?T("神器被动")
		,group = 83524
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = eqm_passive_skill
		,target = self
		,count = 1
		,add_attr = [{dodge_magic,200}]
		,power = 2100
	};
get_skill(900011) -> 
	#skill_data{
		bid = 900011
		,name = ?T("寒霜吐息")
		,owner = ?T("冰霜巨龙")
		,group = 90001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9000101]
		,power = 100
	};
get_skill(900021) -> 
	#skill_data{
		bid = 900021
		,name = ?T("寒霜吐息Ⅱ")
		,owner = ?T("冰霜巨龙")
		,group = 90002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9000201]
		,power = 100
	};
get_skill(900031) -> 
	#skill_data{
		bid = 900031
		,name = ?T("复活")
		,owner = ?T("塔怪物")
		,group = 90003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = dead_ally
		,count = 1
		,effect_list = [9000301,9000302]
		,power = 100
	};
get_skill(900041) -> 
	#skill_data{
		bid = 900041
		,name = ?T("游侠遗愿")
		,owner = ?T("通用被动")
		,group = 90004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [9000401]
		,power = 180
	};
get_skill(900051) -> 
	#skill_data{
		bid = 900051
		,name = ?T("愤怒")
		,owner = ?T("通用被动")
		,group = 90005
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [9000501]
		,power = 180
	};
get_skill(900061) -> 
	#skill_data{
		bid = 900061
		,name = ?T("骑士遗愿")
		,owner = ?T("通用被动")
		,group = 90006
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 5
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [9000601]
		,power = 180
	};
get_skill(900071) -> 
	#skill_data{
		bid = 900071
		,name = ?T("狂暴")
		,owner = ?T("通用")
		,group = 90007
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9000701]
		,power = 100
	};
get_skill(900081) -> 
	#skill_data{
		bid = 900081
		,name = ?T("溅射火焰")
		,owner = ?T("菲尼克斯")
		,group = 90008
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,best_target = has_reduce_def
		,target = alive_enemy
		,count = 1
		,effect_list = [9000801,9000811]
		,power = 100
	};
get_skill(900091) -> 
	#skill_data{
		bid = 900091
		,name = ?T("红莲天翔")
		,owner = ?T("菲尼克斯")
		,group = 90009
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9000901]
	};
get_skill(900101) -> 
	#skill_data{
		bid = 900101
		,name = ?T("烈日流星")
		,owner = ?T("阿波罗")
		,group = 90010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9001001]
	};
get_skill(900111) -> 
	#skill_data{
		bid = 900111
		,name = ?T("烈日流星")
		,owner = ?T("阿波罗")
		,group = 90011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9001101]
	};
get_skill(900121) -> 
	#skill_data{
		bid = 900121
		,name = ?T("烈日流星")
		,owner = ?T("阿波罗")
		,group = 90012
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9001201]
	};
get_skill(900131) -> 
	#skill_data{
		bid = 900131
		,name = ?T("割裂")
		,owner = ?T("亡灵收割者")
		,group = 90013
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = active_skill
		,best_target = min_def
		,target = alive_enemy
		,count = 1
		,effect_list = [9001301,9001302,9001303,9001304,9001305]
		,power = 100
	};
get_skill(900141) -> 
	#skill_data{
		bid = 900141
		,name = ?T("刺骨")
		,owner = ?T("亡灵收割者")
		,group = 90014
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [9001401,9001402,9001403,9001404,9001405]
	};
get_skill(900151) -> 
	#skill_data{
		bid = 900151
		,name = ?T("切割")
		,owner = ?T("魅魔女王")
		,group = 90015
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9001501,9001502,9001503]
		,add_attr = [{hp_max,675}]
		,power = 900
	};
get_skill(900161) -> 
	#skill_data{
		bid = 900161
		,name = ?T("抹喉")
		,owner = ?T("魅魔女王")
		,group = 90016
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9001601]
		,add_attr = [{atk,171}]
		,power = 1000
	};
get_skill(900171) -> 
	#skill_data{
		bid = 900171
		,name = ?T("野蛮咆哮")
		,owner = ?T("雷诺·蛮锤")
		,group = 90017
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9001701]
	};
get_skill(900181) -> 
	#skill_data{
		bid = 900181
		,name = ?T("太阳之耀")
		,owner = ?T("Boss被动")
		,group = 90018
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [9001801]
		,power = 500
	};
get_skill(901001) -> 
	#skill_data{
		bid = 901001
		,name = ?T("精灵祝福")
		,owner = ?T("塔20层")
		,group = 90100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = dead_ally
		,count = 1
		,effect_list = [9010001]
		,power = 100
	};
get_skill(901011) -> 
	#skill_data{
		bid = 901011
		,name = ?T("舞动之刃")
		,owner = ?T("塔30层")
		,group = 90101
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9010101]
	};
get_skill(901021) -> 
	#skill_data{
		bid = 901021
		,name = ?T("冥王之怒")
		,owner = ?T("塔40层")
		,group = 90102
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9010201]
	};
get_skill(901091) -> 
	#skill_data{
		bid = 901091
		,name = ?T("女神呼唤")
		,owner = ?T("塔50层")
		,group = 90109
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9010901]
	};
get_skill(901041) -> 
	#skill_data{
		bid = 901041
		,name = ?T("元素召唤")
		,owner = ?T("塔50层")
		,group = 90104
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9010401]
	};
get_skill(901051) -> 
	#skill_data{
		bid = 901051
		,name = ?T("冰雪领域")
		,owner = ?T("塔50层")
		,group = 90105
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9010501]
	};
get_skill(901061) -> 
	#skill_data{
		bid = 901061
		,name = ?T("圣光之力")
		,owner = ?T("塔60层")
		,group = 90106
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9010601]
	};
get_skill(901071) -> 
	#skill_data{
		bid = 901071
		,name = ?T("大地神剑")
		,owner = ?T("塔90层")
		,group = 90107
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9010701]
	};
get_skill(901081) -> 
	#skill_data{
		bid = 901081
		,name = ?T("毒蛇诅咒")
		,owner = ?T("塔100层")
		,group = 90108
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9010801]
	};
get_skill(901101) -> 
	#skill_data{
		bid = 901101
		,name = ?T("反震")
		,owner = ?T("塔70层")
		,group = 90110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [9011001,9011011]
	};
get_skill(901111) -> 
	#skill_data{
		bid = 901111
		,name = ?T("智慧之光")
		,owner = ?T("塔80层")
		,group = 90111
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = dead_ally
		,count = 1
		,effect_list = [9011101]
	};
get_skill(901121) -> 
	#skill_data{
		bid = 901121
		,name = ?T("暗黑苏生")
		,owner = ?T("塔80层")
		,group = 90112
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = dead_ally
		,count = 1
		,effect_list = [9011201]
	};
get_skill(901131) -> 
	#skill_data{
		bid = 901131
		,name = ?T("献祭召唤")
		,owner = ?T("塔110")
		,group = 90113
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9011301]
	};
get_skill(901141) -> 
	#skill_data{
		bid = 901141
		,name = ?T("献祭召唤")
		,owner = ?T("塔110")
		,group = 90114
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9011401]
	};
get_skill(901151) -> 
	#skill_data{
		bid = 901151
		,name = ?T("丛林滋养")
		,owner = ?T("塔120层")
		,group = 90115
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9011501]
		,priority = 1
	};
get_skill(901161) -> 
	#skill_data{
		bid = 901161
		,name = ?T("海洋护盾")
		,owner = ?T("塔130层")
		,group = 90116
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [9011601,9011602]
	};
get_skill(901171) -> 
	#skill_data{
		bid = 901171
		,name = ?T("不死之力")
		,owner = ?T("塔140层")
		,group = 90117
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = dead_ally
		,count = 1
		,effect_list = [9011701]
		,power = 100
	};
get_skill(901181) -> 
	#skill_data{
		bid = 901181
		,name = ?T("正义之光")
		,owner = ?T("塔140层")
		,group = 90118
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = dead_ally
		,count = 1
		,effect_list = [9011801]
		,power = 100
	};
get_skill(901191) -> 
	#skill_data{
		bid = 901191
		,name = ?T("炎魔之怒")
		,owner = ?T("塔160层")
		,group = 90119
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9011901]
		,power = 100
	};
get_skill(901201) -> 
	#skill_data{
		bid = 901201
		,name = ?T("圣光呼唤")
		,owner = ?T("塔170层")
		,group = 90120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9012001]
	};
get_skill(901211) -> 
	#skill_data{
		bid = 901211
		,name = ?T("圣光呼唤")
		,owner = ?T("塔170层")
		,group = 90121
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9012101]
	};
get_skill(901221) -> 
	#skill_data{
		bid = 901221
		,name = ?T("分身")
		,owner = ?T("塔170层")
		,group = 90122
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9012201]
	};
get_skill(901231) -> 
	#skill_data{
		bid = 901231
		,name = ?T("女王祝福")
		,owner = ?T("塔180层")
		,group = 90123
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9012301]
	};
get_skill(910000) -> 
	#skill_data{
		bid = 910000
		,name = ?T("测试不屈")
		,owner = ?T("通用被动")
		,group = 91000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_enemy
		,count = 1
		,effect_list = [9100000]
		,power = 180
	};
get_skill(910010) -> 
	#skill_data{
		bid = 910010
		,name = ?T("自然之力")
		,owner = ?T("测试")
		,group = 91001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [9100101]
		,power = 180
	};
get_skill(910020) -> 
	#skill_data{
		bid = 910020
		,name = ?T("凤翼天翔")
		,owner = ?T("测试")
		,group = 91002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [9100201]
		,power = 180
	};
get_skill(910040) -> 
	#skill_data{
		bid = 910040
		,name = ?T("普攻")
		,owner = ?T("测试")
		,group = 91004
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,count = 1
		,effect_list = [9100401]
		,power = 180
	};
get_skill(901031) -> 
	#skill_data{
		bid = 901031
		,name = ?T("狂暴")
		,owner = ?T("通用")
		,group = 90103
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [9010301]
		,power = 100
	};
get_skill(902601) -> 
	#skill_data{
		bid = 902601
		,name = ?T("免疫")
		,owner = ?T("通用")
		,group = 90260
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_wave_begin
		,target = self
		,count = 1
		,effect_list = [9026001]
		,power = 100
	};
get_skill(801001) -> 
	#skill_data{
		bid = 801001
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010001,8010101]
		,priority = 9999
	};
get_skill(801002) -> 
	#skill_data{
		bid = 801002
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010002,8010102]
		,priority = 9999
	};
get_skill(801003) -> 
	#skill_data{
		bid = 801003
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010003,8010103]
		,priority = 9999
	};
get_skill(801004) -> 
	#skill_data{
		bid = 801004
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010004,8010104]
		,priority = 9999
	};
get_skill(801005) -> 
	#skill_data{
		bid = 801005
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010005,8010105]
		,priority = 9999
	};
get_skill(801006) -> 
	#skill_data{
		bid = 801006
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010006,8010106]
		,priority = 9999
	};
get_skill(801007) -> 
	#skill_data{
		bid = 801007
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010007,8010107]
		,priority = 9999
	};
get_skill(801008) -> 
	#skill_data{
		bid = 801008
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010008,8010108]
		,priority = 9999
	};
get_skill(801009) -> 
	#skill_data{
		bid = 801009
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010009,8010109]
		,priority = 9999
	};
get_skill(801010) -> 
	#skill_data{
		bid = 801010
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801011
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010010,8010110,8010210]
		,priority = 9999
	};
get_skill(801011) -> 
	#skill_data{
		bid = 801011
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 801012
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010011,8010111,8010211]
		,priority = 9999
	};
get_skill(801012) -> 
	#skill_data{
		bid = 801012
		,name = ?T("嗜血")
		,owner = ?T("埃里克血斧")
		,group = 80100
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8010012,8010112,8010212]
		,priority = 9999
	};
get_skill(801101) -> 
	#skill_data{
		bid = 801101
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011001,8011101]
		,priority = 9999
	};
get_skill(801102) -> 
	#skill_data{
		bid = 801102
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011002,8011102]
		,priority = 9999
	};
get_skill(801103) -> 
	#skill_data{
		bid = 801103
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011003,8011103]
		,priority = 9999
	};
get_skill(801104) -> 
	#skill_data{
		bid = 801104
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011004,8011104]
		,priority = 9999
	};
get_skill(801105) -> 
	#skill_data{
		bid = 801105
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011005,8011105]
		,priority = 9999
	};
get_skill(801106) -> 
	#skill_data{
		bid = 801106
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011006,8011106]
		,priority = 9999
	};
get_skill(801107) -> 
	#skill_data{
		bid = 801107
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011007,8011107]
		,priority = 9999
	};
get_skill(801108) -> 
	#skill_data{
		bid = 801108
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011008,8011108]
		,priority = 9999
	};
get_skill(801109) -> 
	#skill_data{
		bid = 801109
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011009,8011109]
		,priority = 9999
	};
get_skill(801110) -> 
	#skill_data{
		bid = 801110
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801111
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011010,8011110,8011210]
		,priority = 9999
	};
get_skill(801111) -> 
	#skill_data{
		bid = 801111
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 801112
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011011,8011111,8011211]
		,priority = 9999
	};
get_skill(801112) -> 
	#skill_data{
		bid = 801112
		,name = ?T("泣灵")
		,owner = ?T("埃里克血斧（死神镰刀外观）")
		,group = 80110
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8011012,8011112,8011212]
		,priority = 9999
	};
get_skill(801201) -> 
	#skill_data{
		bid = 801201
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012001,8012101]
		,priority = 9999
	};
get_skill(801202) -> 
	#skill_data{
		bid = 801202
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012002,8012102]
		,priority = 9999
	};
get_skill(801203) -> 
	#skill_data{
		bid = 801203
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012003,8012103]
		,priority = 9999
	};
get_skill(801204) -> 
	#skill_data{
		bid = 801204
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012004,8012104]
		,priority = 9999
	};
get_skill(801205) -> 
	#skill_data{
		bid = 801205
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012005,8012105]
		,priority = 9999
	};
get_skill(801206) -> 
	#skill_data{
		bid = 801206
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012006,8012106]
		,priority = 9999
	};
get_skill(801207) -> 
	#skill_data{
		bid = 801207
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012007,8012107]
		,priority = 9999
	};
get_skill(801208) -> 
	#skill_data{
		bid = 801208
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012008,8012108]
		,priority = 9999
	};
get_skill(801209) -> 
	#skill_data{
		bid = 801209
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012009,8012109]
		,priority = 9999
	};
get_skill(801210) -> 
	#skill_data{
		bid = 801210
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801211
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012010,8012110,8012210]
		,priority = 9999
	};
get_skill(801211) -> 
	#skill_data{
		bid = 801211
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 801212
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012011,8012111,8012211]
		,priority = 9999
	};
get_skill(801212) -> 
	#skill_data{
		bid = 801212
		,name = ?T("斩锋")
		,owner = ?T("埃里克血斧（烈焰之剑外观）")
		,group = 80120
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8012012,8012112,8012212]
		,priority = 9999
	};
get_skill(801301) -> 
	#skill_data{
		bid = 801301
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013001,8013101]
		,priority = 9999
	};
get_skill(801302) -> 
	#skill_data{
		bid = 801302
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013002,8013102]
		,priority = 9999
	};
get_skill(801303) -> 
	#skill_data{
		bid = 801303
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801304
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013003,8013103]
		,priority = 9999
	};
get_skill(801304) -> 
	#skill_data{
		bid = 801304
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801305
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013004,8013104]
		,priority = 9999
	};
get_skill(801305) -> 
	#skill_data{
		bid = 801305
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801306
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013005,8013105]
		,priority = 9999
	};
get_skill(801306) -> 
	#skill_data{
		bid = 801306
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801307
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013006,8013106]
		,priority = 9999
	};
get_skill(801307) -> 
	#skill_data{
		bid = 801307
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801308
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013007,8013107]
		,priority = 9999
	};
get_skill(801308) -> 
	#skill_data{
		bid = 801308
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801309
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013008,8013108]
		,priority = 9999
	};
get_skill(801309) -> 
	#skill_data{
		bid = 801309
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801310
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013009,8013109]
		,priority = 9999
	};
get_skill(801310) -> 
	#skill_data{
		bid = 801310
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801311
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013010,8013110,8013210]
		,priority = 9999
	};
get_skill(801311) -> 
	#skill_data{
		bid = 801311
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 801312
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013011,8013111,8013211]
		,priority = 9999
	};
get_skill(801312) -> 
	#skill_data{
		bid = 801312
		,name = ?T("浪涌")
		,owner = ?T("埃里克血斧（海神三叉戟外观）")
		,group = 80130
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8013012,8013112,8013212]
		,priority = 9999
	};
get_skill(801401) -> 
	#skill_data{
		bid = 801401
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014001,8014101]
		,priority = 9999
	};
get_skill(801402) -> 
	#skill_data{
		bid = 801402
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014002,8014102]
		,priority = 9999
	};
get_skill(801403) -> 
	#skill_data{
		bid = 801403
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801404
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014003,8014103]
		,priority = 9999
	};
get_skill(801404) -> 
	#skill_data{
		bid = 801404
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801405
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014004,8014104]
		,priority = 9999
	};
get_skill(801405) -> 
	#skill_data{
		bid = 801405
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801406
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014005,8014105]
		,priority = 9999
	};
get_skill(801406) -> 
	#skill_data{
		bid = 801406
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801407
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014006,8014106]
		,priority = 9999
	};
get_skill(801407) -> 
	#skill_data{
		bid = 801407
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801408
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014007,8014107]
		,priority = 9999
	};
get_skill(801408) -> 
	#skill_data{
		bid = 801408
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801409
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014008,8014108]
		,priority = 9999
	};
get_skill(801409) -> 
	#skill_data{
		bid = 801409
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801410
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014009,8014109]
		,priority = 9999
	};
get_skill(801410) -> 
	#skill_data{
		bid = 801410
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801411
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014010,8014110,8014210]
		,priority = 9999
	};
get_skill(801411) -> 
	#skill_data{
		bid = 801411
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 801412
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014011,8014111,8014211]
		,priority = 9999
	};
get_skill(801412) -> 
	#skill_data{
		bid = 801412
		,name = ?T("精灵之惩")
		,owner = ?T("埃里克血斧（精灵秘典外观）")
		,group = 80140
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8014012,8014112,8014212]
		,priority = 9999
	};
get_skill(802001) -> 
	#skill_data{
		bid = 802001
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020001,8020101]
		,priority = 9999
	};
get_skill(802002) -> 
	#skill_data{
		bid = 802002
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020002,8020102]
		,priority = 9999
	};
get_skill(802003) -> 
	#skill_data{
		bid = 802003
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020003,8020103]
		,priority = 9999
	};
get_skill(802004) -> 
	#skill_data{
		bid = 802004
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020004,8020104]
		,priority = 9999
	};
get_skill(802005) -> 
	#skill_data{
		bid = 802005
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020005,8020105]
		,priority = 9999
	};
get_skill(802006) -> 
	#skill_data{
		bid = 802006
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020006,8020106]
		,priority = 9999
	};
get_skill(802007) -> 
	#skill_data{
		bid = 802007
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020007,8020107]
		,priority = 9999
	};
get_skill(802008) -> 
	#skill_data{
		bid = 802008
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020008,8020108]
		,priority = 9999
	};
get_skill(802009) -> 
	#skill_data{
		bid = 802009
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020009,8020109]
		,priority = 9999
	};
get_skill(802010) -> 
	#skill_data{
		bid = 802010
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802011
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020010,8020110,8020210]
		,priority = 9999
	};
get_skill(802011) -> 
	#skill_data{
		bid = 802011
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 802012
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020011,8020111,8020211]
		,priority = 9999
	};
get_skill(802012) -> 
	#skill_data{
		bid = 802012
		,name = ?T("碎魄")
		,owner = ?T("阿瑞斯战腕")
		,group = 80200
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8020012,8020112,8020212]
		,priority = 9999
	};
get_skill(802101) -> 
	#skill_data{
		bid = 802101
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021001,8021101]
		,priority = 9999
	};
get_skill(802102) -> 
	#skill_data{
		bid = 802102
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021002,8021102]
		,priority = 9999
	};
get_skill(802103) -> 
	#skill_data{
		bid = 802103
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021003,8021103]
		,priority = 9999
	};
get_skill(802104) -> 
	#skill_data{
		bid = 802104
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021004,8021104]
		,priority = 9999
	};
get_skill(802105) -> 
	#skill_data{
		bid = 802105
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021005,8021105]
		,priority = 9999
	};
get_skill(802106) -> 
	#skill_data{
		bid = 802106
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021006,8021106]
		,priority = 9999
	};
get_skill(802107) -> 
	#skill_data{
		bid = 802107
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021007,8021107]
		,priority = 9999
	};
get_skill(802108) -> 
	#skill_data{
		bid = 802108
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021008,8021108]
		,priority = 9999
	};
get_skill(802109) -> 
	#skill_data{
		bid = 802109
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021009,8021109]
		,priority = 9999
	};
get_skill(802110) -> 
	#skill_data{
		bid = 802110
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802111
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021010,8021110,8021210]
		,priority = 9999
	};
get_skill(802111) -> 
	#skill_data{
		bid = 802111
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 802112
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021011,8021111,8021211]
		,priority = 9999
	};
get_skill(802112) -> 
	#skill_data{
		bid = 802112
		,name = ?T("泣灵")
		,owner = ?T("阿瑞斯战腕（死神镰刀外观）")
		,group = 80210
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8021012,8021112,8021212]
		,priority = 9999
	};
get_skill(802201) -> 
	#skill_data{
		bid = 802201
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022001,8022101]
		,priority = 9999
	};
get_skill(802202) -> 
	#skill_data{
		bid = 802202
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022002,8022102]
		,priority = 9999
	};
get_skill(802203) -> 
	#skill_data{
		bid = 802203
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022003,8022103]
		,priority = 9999
	};
get_skill(802204) -> 
	#skill_data{
		bid = 802204
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022004,8022104]
		,priority = 9999
	};
get_skill(802205) -> 
	#skill_data{
		bid = 802205
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022005,8022105]
		,priority = 9999
	};
get_skill(802206) -> 
	#skill_data{
		bid = 802206
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022006,8022106]
		,priority = 9999
	};
get_skill(802207) -> 
	#skill_data{
		bid = 802207
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022007,8022107]
		,priority = 9999
	};
get_skill(802208) -> 
	#skill_data{
		bid = 802208
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022008,8022108]
		,priority = 9999
	};
get_skill(802209) -> 
	#skill_data{
		bid = 802209
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022009,8022109]
		,priority = 9999
	};
get_skill(802210) -> 
	#skill_data{
		bid = 802210
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802211
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022010,8022110,8022210]
		,priority = 9999
	};
get_skill(802211) -> 
	#skill_data{
		bid = 802211
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 802212
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022011,8022111,8022211]
		,priority = 9999
	};
get_skill(802212) -> 
	#skill_data{
		bid = 802212
		,name = ?T("斩锋")
		,owner = ?T("阿瑞斯战腕（烈焰之剑外观）")
		,group = 80220
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8022012,8022112,8022212]
		,priority = 9999
	};
get_skill(802301) -> 
	#skill_data{
		bid = 802301
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023001,8023101]
		,priority = 9999
	};
get_skill(802302) -> 
	#skill_data{
		bid = 802302
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023002,8023102]
		,priority = 9999
	};
get_skill(802303) -> 
	#skill_data{
		bid = 802303
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802304
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023003,8023103]
		,priority = 9999
	};
get_skill(802304) -> 
	#skill_data{
		bid = 802304
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802305
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023004,8023104]
		,priority = 9999
	};
get_skill(802305) -> 
	#skill_data{
		bid = 802305
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802306
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023005,8023105]
		,priority = 9999
	};
get_skill(802306) -> 
	#skill_data{
		bid = 802306
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802307
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023006,8023106]
		,priority = 9999
	};
get_skill(802307) -> 
	#skill_data{
		bid = 802307
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802308
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023007,8023107]
		,priority = 9999
	};
get_skill(802308) -> 
	#skill_data{
		bid = 802308
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802309
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023008,8023108]
		,priority = 9999
	};
get_skill(802309) -> 
	#skill_data{
		bid = 802309
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802310
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023009,8023109]
		,priority = 9999
	};
get_skill(802310) -> 
	#skill_data{
		bid = 802310
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802311
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023010,8023110,8023210]
		,priority = 9999
	};
get_skill(802311) -> 
	#skill_data{
		bid = 802311
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 802312
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023011,8023111,8023211]
		,priority = 9999
	};
get_skill(802312) -> 
	#skill_data{
		bid = 802312
		,name = ?T("浪涌")
		,owner = ?T("阿瑞斯战腕（海神三叉戟外观）")
		,group = 80230
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8023012,8023112,8023212]
		,priority = 9999
	};
get_skill(802401) -> 
	#skill_data{
		bid = 802401
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024001,8024101]
		,priority = 9999
	};
get_skill(802402) -> 
	#skill_data{
		bid = 802402
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024002,8024102]
		,priority = 9999
	};
get_skill(802403) -> 
	#skill_data{
		bid = 802403
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802404
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024003,8024103]
		,priority = 9999
	};
get_skill(802404) -> 
	#skill_data{
		bid = 802404
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802405
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024004,8024104]
		,priority = 9999
	};
get_skill(802405) -> 
	#skill_data{
		bid = 802405
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802406
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024005,8024105]
		,priority = 9999
	};
get_skill(802406) -> 
	#skill_data{
		bid = 802406
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802407
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024006,8024106]
		,priority = 9999
	};
get_skill(802407) -> 
	#skill_data{
		bid = 802407
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802408
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024007,8024107]
		,priority = 9999
	};
get_skill(802408) -> 
	#skill_data{
		bid = 802408
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802409
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024008,8024108]
		,priority = 9999
	};
get_skill(802409) -> 
	#skill_data{
		bid = 802409
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802410
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024009,8024109]
		,priority = 9999
	};
get_skill(802410) -> 
	#skill_data{
		bid = 802410
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802411
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024010,8024110,8024210]
		,priority = 9999
	};
get_skill(802411) -> 
	#skill_data{
		bid = 802411
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 802412
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024011,8024111,8024211]
		,priority = 9999
	};
get_skill(802412) -> 
	#skill_data{
		bid = 802412
		,name = ?T("精灵之惩")
		,owner = ?T("阿瑞斯战腕（精灵秘典外观）")
		,group = 80240
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8024012,8024112,8024212]
		,priority = 9999
	};
get_skill(803001) -> 
	#skill_data{
		bid = 803001
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030001,8030101]
		,priority = 9999
	};
get_skill(803002) -> 
	#skill_data{
		bid = 803002
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030002,8030102]
		,priority = 9999
	};
get_skill(803003) -> 
	#skill_data{
		bid = 803003
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030003,8030103]
		,priority = 9999
	};
get_skill(803004) -> 
	#skill_data{
		bid = 803004
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030004,8030104]
		,priority = 9999
	};
get_skill(803005) -> 
	#skill_data{
		bid = 803005
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030005,8030105]
		,priority = 9999
	};
get_skill(803006) -> 
	#skill_data{
		bid = 803006
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030006,8030106]
		,priority = 9999
	};
get_skill(803007) -> 
	#skill_data{
		bid = 803007
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030007,8030107]
		,priority = 9999
	};
get_skill(803008) -> 
	#skill_data{
		bid = 803008
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030008,8030108]
		,priority = 9999
	};
get_skill(803009) -> 
	#skill_data{
		bid = 803009
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030009,8030109]
		,priority = 9999
	};
get_skill(803010) -> 
	#skill_data{
		bid = 803010
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803011
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030010,8030110,8030210]
		,priority = 9999
	};
get_skill(803011) -> 
	#skill_data{
		bid = 803011
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 803012
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030011,8030111,8030211]
		,priority = 9999
	};
get_skill(803012) -> 
	#skill_data{
		bid = 803012
		,name = ?T("破灭")
		,owner = ?T("永恒神枪")
		,group = 80300
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8030012,8030112,8030212]
		,priority = 9999
	};
get_skill(803101) -> 
	#skill_data{
		bid = 803101
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031001,8031101]
		,priority = 9999
	};
get_skill(803102) -> 
	#skill_data{
		bid = 803102
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031002,8031102]
		,priority = 9999
	};
get_skill(803103) -> 
	#skill_data{
		bid = 803103
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031003,8031103]
		,priority = 9999
	};
get_skill(803104) -> 
	#skill_data{
		bid = 803104
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031004,8031104]
		,priority = 9999
	};
get_skill(803105) -> 
	#skill_data{
		bid = 803105
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031005,8031105]
		,priority = 9999
	};
get_skill(803106) -> 
	#skill_data{
		bid = 803106
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031006,8031106]
		,priority = 9999
	};
get_skill(803107) -> 
	#skill_data{
		bid = 803107
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031007,8031107]
		,priority = 9999
	};
get_skill(803108) -> 
	#skill_data{
		bid = 803108
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031008,8031108]
		,priority = 9999
	};
get_skill(803109) -> 
	#skill_data{
		bid = 803109
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031009,8031109]
		,priority = 9999
	};
get_skill(803110) -> 
	#skill_data{
		bid = 803110
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803111
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031010,8031110,8031210]
		,priority = 9999
	};
get_skill(803111) -> 
	#skill_data{
		bid = 803111
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 803112
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031011,8031111,8031211]
		,priority = 9999
	};
get_skill(803112) -> 
	#skill_data{
		bid = 803112
		,name = ?T("泣灵")
		,owner = ?T("永恒神枪（死神镰刀外观）")
		,group = 80310
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8031012,8031112,8031212]
		,priority = 9999
	};
get_skill(803201) -> 
	#skill_data{
		bid = 803201
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032001,8032101]
		,priority = 9999
	};
get_skill(803202) -> 
	#skill_data{
		bid = 803202
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032002,8032102]
		,priority = 9999
	};
get_skill(803203) -> 
	#skill_data{
		bid = 803203
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032003,8032103]
		,priority = 9999
	};
get_skill(803204) -> 
	#skill_data{
		bid = 803204
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032004,8032104]
		,priority = 9999
	};
get_skill(803205) -> 
	#skill_data{
		bid = 803205
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032005,8032105]
		,priority = 9999
	};
get_skill(803206) -> 
	#skill_data{
		bid = 803206
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032006,8032106]
		,priority = 9999
	};
get_skill(803207) -> 
	#skill_data{
		bid = 803207
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032007,8032107]
		,priority = 9999
	};
get_skill(803208) -> 
	#skill_data{
		bid = 803208
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032008,8032108]
		,priority = 9999
	};
get_skill(803209) -> 
	#skill_data{
		bid = 803209
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032009,8032109]
		,priority = 9999
	};
get_skill(803210) -> 
	#skill_data{
		bid = 803210
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803211
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032010,8032110,8032210]
		,priority = 9999
	};
get_skill(803211) -> 
	#skill_data{
		bid = 803211
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 803212
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032011,8032111,8032211]
		,priority = 9999
	};
get_skill(803212) -> 
	#skill_data{
		bid = 803212
		,name = ?T("斩锋")
		,owner = ?T("永恒神枪（烈焰之剑外观）")
		,group = 80320
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8032012,8032112,8032212]
		,priority = 9999
	};
get_skill(803301) -> 
	#skill_data{
		bid = 803301
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033001,8033101]
		,priority = 9999
	};
get_skill(803302) -> 
	#skill_data{
		bid = 803302
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033002,8033102]
		,priority = 9999
	};
get_skill(803303) -> 
	#skill_data{
		bid = 803303
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803304
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033003,8033103]
		,priority = 9999
	};
get_skill(803304) -> 
	#skill_data{
		bid = 803304
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803305
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033004,8033104]
		,priority = 9999
	};
get_skill(803305) -> 
	#skill_data{
		bid = 803305
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803306
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033005,8033105]
		,priority = 9999
	};
get_skill(803306) -> 
	#skill_data{
		bid = 803306
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803307
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033006,8033106]
		,priority = 9999
	};
get_skill(803307) -> 
	#skill_data{
		bid = 803307
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803308
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033007,8033107]
		,priority = 9999
	};
get_skill(803308) -> 
	#skill_data{
		bid = 803308
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803309
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033008,8033108]
		,priority = 9999
	};
get_skill(803309) -> 
	#skill_data{
		bid = 803309
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803310
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033009,8033109]
		,priority = 9999
	};
get_skill(803310) -> 
	#skill_data{
		bid = 803310
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803311
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033010,8033110,8033210]
		,priority = 9999
	};
get_skill(803311) -> 
	#skill_data{
		bid = 803311
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 803312
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033011,8033111,8033211]
		,priority = 9999
	};
get_skill(803312) -> 
	#skill_data{
		bid = 803312
		,name = ?T("浪涌")
		,owner = ?T("永恒神枪（海神三叉戟外观）")
		,group = 80330
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8033012,8033112,8033212]
		,priority = 9999
	};
get_skill(803401) -> 
	#skill_data{
		bid = 803401
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034001,8034101]
		,priority = 9999
	};
get_skill(803402) -> 
	#skill_data{
		bid = 803402
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034002,8034102]
		,priority = 9999
	};
get_skill(803403) -> 
	#skill_data{
		bid = 803403
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803404
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034003,8034103]
		,priority = 9999
	};
get_skill(803404) -> 
	#skill_data{
		bid = 803404
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803405
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034004,8034104]
		,priority = 9999
	};
get_skill(803405) -> 
	#skill_data{
		bid = 803405
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803406
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034005,8034105]
		,priority = 9999
	};
get_skill(803406) -> 
	#skill_data{
		bid = 803406
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803407
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034006,8034106]
		,priority = 9999
	};
get_skill(803407) -> 
	#skill_data{
		bid = 803407
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803408
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034007,8034107]
		,priority = 9999
	};
get_skill(803408) -> 
	#skill_data{
		bid = 803408
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803409
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034008,8034108]
		,priority = 9999
	};
get_skill(803409) -> 
	#skill_data{
		bid = 803409
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803410
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034009,8034109]
		,priority = 9999
	};
get_skill(803410) -> 
	#skill_data{
		bid = 803410
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803411
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034010,8034110,8034210]
		,priority = 9999
	};
get_skill(803411) -> 
	#skill_data{
		bid = 803411
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 803412
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034011,8034111,8034211]
		,priority = 9999
	};
get_skill(803412) -> 
	#skill_data{
		bid = 803412
		,name = ?T("精灵之惩")
		,owner = ?T("永恒神枪（精灵秘典外观）")
		,group = 80340
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8034012,8034112,8034212]
		,priority = 9999
	};
get_skill(805001) -> 
	#skill_data{
		bid = 805001
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050001,8050101]
		,priority = 9999
	};
get_skill(805002) -> 
	#skill_data{
		bid = 805002
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050002,8050102]
		,priority = 9999
	};
get_skill(805003) -> 
	#skill_data{
		bid = 805003
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050003,8050103]
		,priority = 9999
	};
get_skill(805004) -> 
	#skill_data{
		bid = 805004
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050004,8050104]
		,priority = 9999
	};
get_skill(805005) -> 
	#skill_data{
		bid = 805005
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050005,8050105]
		,priority = 9999
	};
get_skill(805006) -> 
	#skill_data{
		bid = 805006
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050006,8050106]
		,priority = 9999
	};
get_skill(805007) -> 
	#skill_data{
		bid = 805007
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050007,8050107]
		,priority = 9999
	};
get_skill(805008) -> 
	#skill_data{
		bid = 805008
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050008,8050108]
		,priority = 9999
	};
get_skill(805009) -> 
	#skill_data{
		bid = 805009
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050009,8050109]
		,priority = 9999
	};
get_skill(805010) -> 
	#skill_data{
		bid = 805010
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805011
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050010,8050110,8050210]
		,priority = 9999
	};
get_skill(805011) -> 
	#skill_data{
		bid = 805011
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 805012
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050011,8050111,8050211]
		,priority = 9999
	};
get_skill(805012) -> 
	#skill_data{
		bid = 805012
		,name = ?T("追星")
		,owner = ?T("罗睺之弓")
		,group = 80400
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8050012,8050112,8050212]
		,priority = 9999
	};
get_skill(805101) -> 
	#skill_data{
		bid = 805101
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051001,8051101]
		,priority = 9999
	};
get_skill(805102) -> 
	#skill_data{
		bid = 805102
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051002,8051102]
		,priority = 9999
	};
get_skill(805103) -> 
	#skill_data{
		bid = 805103
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051003,8051103]
		,priority = 9999
	};
get_skill(805104) -> 
	#skill_data{
		bid = 805104
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051004,8051104]
		,priority = 9999
	};
get_skill(805105) -> 
	#skill_data{
		bid = 805105
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051005,8051105]
		,priority = 9999
	};
get_skill(805106) -> 
	#skill_data{
		bid = 805106
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051006,8051106]
		,priority = 9999
	};
get_skill(805107) -> 
	#skill_data{
		bid = 805107
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051007,8051107]
		,priority = 9999
	};
get_skill(805108) -> 
	#skill_data{
		bid = 805108
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051008,8051108]
		,priority = 9999
	};
get_skill(805109) -> 
	#skill_data{
		bid = 805109
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051009,8051109]
		,priority = 9999
	};
get_skill(805110) -> 
	#skill_data{
		bid = 805110
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805111
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051010,8051110,8051210]
		,priority = 9999
	};
get_skill(805111) -> 
	#skill_data{
		bid = 805111
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 805112
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051011,8051111,8051211]
		,priority = 9999
	};
get_skill(805112) -> 
	#skill_data{
		bid = 805112
		,name = ?T("泣灵")
		,owner = ?T("罗睺之弓（死神镰刀外观）")
		,group = 80410
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8051012,8051112,8051212]
		,priority = 9999
	};
get_skill(805201) -> 
	#skill_data{
		bid = 805201
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052001,8052101]
		,priority = 9999
	};
get_skill(805202) -> 
	#skill_data{
		bid = 805202
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052002,8052102]
		,priority = 9999
	};
get_skill(805203) -> 
	#skill_data{
		bid = 805203
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052003,8052103]
		,priority = 9999
	};
get_skill(805204) -> 
	#skill_data{
		bid = 805204
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052004,8052104]
		,priority = 9999
	};
get_skill(805205) -> 
	#skill_data{
		bid = 805205
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052005,8052105]
		,priority = 9999
	};
get_skill(805206) -> 
	#skill_data{
		bid = 805206
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052006,8052106]
		,priority = 9999
	};
get_skill(805207) -> 
	#skill_data{
		bid = 805207
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052007,8052107]
		,priority = 9999
	};
get_skill(805208) -> 
	#skill_data{
		bid = 805208
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052008,8052108]
		,priority = 9999
	};
get_skill(805209) -> 
	#skill_data{
		bid = 805209
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052009,8052109]
		,priority = 9999
	};
get_skill(805210) -> 
	#skill_data{
		bid = 805210
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805211
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052010,8052110,8052210]
		,priority = 9999
	};
get_skill(805211) -> 
	#skill_data{
		bid = 805211
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 805212
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052011,8052111,8052211]
		,priority = 9999
	};
get_skill(805212) -> 
	#skill_data{
		bid = 805212
		,name = ?T("斩锋")
		,owner = ?T("罗睺之弓（烈焰之剑外观）")
		,group = 80420
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8052012,8052112,8052212]
		,priority = 9999
	};
get_skill(805301) -> 
	#skill_data{
		bid = 805301
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053001,8053101]
		,priority = 9999
	};
get_skill(805302) -> 
	#skill_data{
		bid = 805302
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053002,8053102]
		,priority = 9999
	};
get_skill(805303) -> 
	#skill_data{
		bid = 805303
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805304
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053003,8053103]
		,priority = 9999
	};
get_skill(805304) -> 
	#skill_data{
		bid = 805304
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805305
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053004,8053104]
		,priority = 9999
	};
get_skill(805305) -> 
	#skill_data{
		bid = 805305
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805306
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053005,8053105]
		,priority = 9999
	};
get_skill(805306) -> 
	#skill_data{
		bid = 805306
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805307
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053006,8053106]
		,priority = 9999
	};
get_skill(805307) -> 
	#skill_data{
		bid = 805307
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805308
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053007,8053107]
		,priority = 9999
	};
get_skill(805308) -> 
	#skill_data{
		bid = 805308
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805309
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053008,8053108]
		,priority = 9999
	};
get_skill(805309) -> 
	#skill_data{
		bid = 805309
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805310
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053009,8053109]
		,priority = 9999
	};
get_skill(805310) -> 
	#skill_data{
		bid = 805310
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805311
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053010,8053110,8053210]
		,priority = 9999
	};
get_skill(805311) -> 
	#skill_data{
		bid = 805311
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 805312
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053011,8053111,8053211]
		,priority = 9999
	};
get_skill(805312) -> 
	#skill_data{
		bid = 805312
		,name = ?T("浪涌")
		,owner = ?T("罗睺之弓（海神三叉戟外观）")
		,group = 80430
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8053012,8053112,8053212]
		,priority = 9999
	};
get_skill(805401) -> 
	#skill_data{
		bid = 805401
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054001,8054101]
		,priority = 9999
	};
get_skill(805402) -> 
	#skill_data{
		bid = 805402
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054002,8054102]
		,priority = 9999
	};
get_skill(805403) -> 
	#skill_data{
		bid = 805403
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805404
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054003,8054103]
		,priority = 9999
	};
get_skill(805404) -> 
	#skill_data{
		bid = 805404
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805405
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054004,8054104]
		,priority = 9999
	};
get_skill(805405) -> 
	#skill_data{
		bid = 805405
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805406
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054005,8054105]
		,priority = 9999
	};
get_skill(805406) -> 
	#skill_data{
		bid = 805406
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805407
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054006,8054106]
		,priority = 9999
	};
get_skill(805407) -> 
	#skill_data{
		bid = 805407
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805408
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054007,8054107]
		,priority = 9999
	};
get_skill(805408) -> 
	#skill_data{
		bid = 805408
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805409
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054008,8054108]
		,priority = 9999
	};
get_skill(805409) -> 
	#skill_data{
		bid = 805409
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805410
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054009,8054109]
		,priority = 9999
	};
get_skill(805410) -> 
	#skill_data{
		bid = 805410
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805411
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054010,8054110,8054210]
		,priority = 9999
	};
get_skill(805411) -> 
	#skill_data{
		bid = 805411
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 805412
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054011,8054111,8054211]
		,priority = 9999
	};
get_skill(805412) -> 
	#skill_data{
		bid = 805412
		,name = ?T("精灵之惩")
		,owner = ?T("罗睺之弓（精灵秘典外观）")
		,group = 80540
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8054012,8054112,8054212]
		,priority = 9999
	};
get_skill(807001) -> 
	#skill_data{
		bid = 807001
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807002
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070001,8070101]
		,priority = 9999
	};
get_skill(807002) -> 
	#skill_data{
		bid = 807002
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807003
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070002,8070102]
		,priority = 9999
	};
get_skill(807003) -> 
	#skill_data{
		bid = 807003
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807004
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070003,8070103]
		,priority = 9999
	};
get_skill(807004) -> 
	#skill_data{
		bid = 807004
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807005
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070004,8070104]
		,priority = 9999
	};
get_skill(807005) -> 
	#skill_data{
		bid = 807005
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807006
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070005,8070105]
		,priority = 9999
	};
get_skill(807006) -> 
	#skill_data{
		bid = 807006
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807007
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070006,8070106]
		,priority = 9999
	};
get_skill(807007) -> 
	#skill_data{
		bid = 807007
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807008
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070007,8070107]
		,priority = 9999
	};
get_skill(807008) -> 
	#skill_data{
		bid = 807008
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807009
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070008,8070108]
		,priority = 9999
	};
get_skill(807009) -> 
	#skill_data{
		bid = 807009
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807010
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070009,8070109]
		,priority = 9999
	};
get_skill(807010) -> 
	#skill_data{
		bid = 807010
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807011
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070010,8070110,8070210]
		,priority = 9999
	};
get_skill(807011) -> 
	#skill_data{
		bid = 807011
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 807012
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070011,8070111,8070211]
		,priority = 9999
	};
get_skill(807012) -> 
	#skill_data{
		bid = 807012
		,name = ?T("裂魂")
		,owner = ?T("魔神之锤")
		,group = 80500
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8070012,8070112,8070212]
		,priority = 9999
	};
get_skill(807101) -> 
	#skill_data{
		bid = 807101
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071001,8071101]
		,priority = 9999
	};
get_skill(807102) -> 
	#skill_data{
		bid = 807102
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071002,8071102]
		,priority = 9999
	};
get_skill(807103) -> 
	#skill_data{
		bid = 807103
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071003,8071103]
		,priority = 9999
	};
get_skill(807104) -> 
	#skill_data{
		bid = 807104
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071004,8071104]
		,priority = 9999
	};
get_skill(807105) -> 
	#skill_data{
		bid = 807105
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071005,8071105]
		,priority = 9999
	};
get_skill(807106) -> 
	#skill_data{
		bid = 807106
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071006,8071106]
		,priority = 9999
	};
get_skill(807107) -> 
	#skill_data{
		bid = 807107
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071007,8071107]
		,priority = 9999
	};
get_skill(807108) -> 
	#skill_data{
		bid = 807108
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071008,8071108]
		,priority = 9999
	};
get_skill(807109) -> 
	#skill_data{
		bid = 807109
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071009,8071109]
		,priority = 9999
	};
get_skill(807110) -> 
	#skill_data{
		bid = 807110
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807111
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071010,8071110,8071210]
		,priority = 9999
	};
get_skill(807111) -> 
	#skill_data{
		bid = 807111
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 807112
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071011,8071111,8071211]
		,priority = 9999
	};
get_skill(807112) -> 
	#skill_data{
		bid = 807112
		,name = ?T("泣灵")
		,owner = ?T("魔神之锤（死神镰刀外观）")
		,group = 80510
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8071012,8071112,8071212]
		,priority = 9999
	};
get_skill(807201) -> 
	#skill_data{
		bid = 807201
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072001,8072101]
		,priority = 9999
	};
get_skill(807202) -> 
	#skill_data{
		bid = 807202
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072002,8072102]
		,priority = 9999
	};
get_skill(807203) -> 
	#skill_data{
		bid = 807203
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072003,8072103]
		,priority = 9999
	};
get_skill(807204) -> 
	#skill_data{
		bid = 807204
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072004,8072104]
		,priority = 9999
	};
get_skill(807205) -> 
	#skill_data{
		bid = 807205
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072005,8072105]
		,priority = 9999
	};
get_skill(807206) -> 
	#skill_data{
		bid = 807206
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072006,8072106]
		,priority = 9999
	};
get_skill(807207) -> 
	#skill_data{
		bid = 807207
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072007,8072107]
		,priority = 9999
	};
get_skill(807208) -> 
	#skill_data{
		bid = 807208
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072008,8072108]
		,priority = 9999
	};
get_skill(807209) -> 
	#skill_data{
		bid = 807209
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072009,8072109]
		,priority = 9999
	};
get_skill(807210) -> 
	#skill_data{
		bid = 807210
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807211
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072010,8072110,8072210]
		,priority = 9999
	};
get_skill(807211) -> 
	#skill_data{
		bid = 807211
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 807212
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072011,8072111,8072211]
		,priority = 9999
	};
get_skill(807212) -> 
	#skill_data{
		bid = 807212
		,name = ?T("斩锋")
		,owner = ?T("魔神之锤（烈焰之剑外观）")
		,group = 80520
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8072012,8072112,8072212]
		,priority = 9999
	};
get_skill(807301) -> 
	#skill_data{
		bid = 807301
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073001,8073101]
		,priority = 9999
	};
get_skill(807302) -> 
	#skill_data{
		bid = 807302
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073002,8073102]
		,priority = 9999
	};
get_skill(807303) -> 
	#skill_data{
		bid = 807303
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807304
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073003,8073103]
		,priority = 9999
	};
get_skill(807304) -> 
	#skill_data{
		bid = 807304
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807305
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073004,8073104]
		,priority = 9999
	};
get_skill(807305) -> 
	#skill_data{
		bid = 807305
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807306
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073005,8073105]
		,priority = 9999
	};
get_skill(807306) -> 
	#skill_data{
		bid = 807306
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807307
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073006,8073106]
		,priority = 9999
	};
get_skill(807307) -> 
	#skill_data{
		bid = 807307
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807308
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073007,8073107]
		,priority = 9999
	};
get_skill(807308) -> 
	#skill_data{
		bid = 807308
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807309
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073008,8073108]
		,priority = 9999
	};
get_skill(807309) -> 
	#skill_data{
		bid = 807309
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807310
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073009,8073109]
		,priority = 9999
	};
get_skill(807310) -> 
	#skill_data{
		bid = 807310
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807311
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073010,8073110,8073210]
		,priority = 9999
	};
get_skill(807311) -> 
	#skill_data{
		bid = 807311
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 807312
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073011,8073111,8073211]
		,priority = 9999
	};
get_skill(807312) -> 
	#skill_data{
		bid = 807312
		,name = ?T("浪涌")
		,owner = ?T("魔神之锤（海神三叉戟外观）")
		,group = 80530
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8073012,8073112,8073212]
		,priority = 9999
	};
get_skill(807401) -> 
	#skill_data{
		bid = 807401
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074001,8074101]
		,priority = 9999
	};
get_skill(807402) -> 
	#skill_data{
		bid = 807402
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074002,8074102]
		,priority = 9999
	};
get_skill(807403) -> 
	#skill_data{
		bid = 807403
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807404
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074003,8074103]
		,priority = 9999
	};
get_skill(807404) -> 
	#skill_data{
		bid = 807404
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807405
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074004,8074104]
		,priority = 9999
	};
get_skill(807405) -> 
	#skill_data{
		bid = 807405
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807406
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074005,8074105]
		,priority = 9999
	};
get_skill(807406) -> 
	#skill_data{
		bid = 807406
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807407
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074006,8074106]
		,priority = 9999
	};
get_skill(807407) -> 
	#skill_data{
		bid = 807407
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807408
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074007,8074107]
		,priority = 9999
	};
get_skill(807408) -> 
	#skill_data{
		bid = 807408
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807409
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074008,8074108]
		,priority = 9999
	};
get_skill(807409) -> 
	#skill_data{
		bid = 807409
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807410
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074009,8074109]
		,priority = 9999
	};
get_skill(807410) -> 
	#skill_data{
		bid = 807410
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807411
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074010,8074110,8074210]
		,priority = 9999
	};
get_skill(807411) -> 
	#skill_data{
		bid = 807411
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 807412
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074011,8074111,8074211]
		,priority = 9999
	};
get_skill(807412) -> 
	#skill_data{
		bid = 807412
		,name = ?T("精灵之惩")
		,owner = ?T("魔神之锤（精灵秘典外观）")
		,group = 80740
		,next_id = 0
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [8074012,8074112,8074212]
		,priority = 9999
	};
get_skill(1000101) -> 
	#skill_data{
		bid = 1000101
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001001]
	};
get_skill(1000102) -> 
	#skill_data{
		bid = 1000102
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001002]
	};
get_skill(1000103) -> 
	#skill_data{
		bid = 1000103
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001003]
	};
get_skill(1000104) -> 
	#skill_data{
		bid = 1000104
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001004]
	};
get_skill(1000105) -> 
	#skill_data{
		bid = 1000105
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001005]
	};
get_skill(1000106) -> 
	#skill_data{
		bid = 1000106
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001006]
	};
get_skill(1000107) -> 
	#skill_data{
		bid = 1000107
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001007]
	};
get_skill(1000108) -> 
	#skill_data{
		bid = 1000108
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001008]
	};
get_skill(1000109) -> 
	#skill_data{
		bid = 1000109
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001009]
	};
get_skill(1000110) -> 
	#skill_data{
		bid = 1000110
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000111
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001010]
	};
get_skill(1000111) -> 
	#skill_data{
		bid = 1000111
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000112
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001011]
	};
get_skill(1000112) -> 
	#skill_data{
		bid = 1000112
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000113
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001012]
	};
get_skill(1000113) -> 
	#skill_data{
		bid = 1000113
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000114
		,min_play_time = 800
		,level = 13
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001013]
	};
get_skill(1000114) -> 
	#skill_data{
		bid = 1000114
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000115
		,min_play_time = 800
		,level = 14
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001014]
	};
get_skill(1000115) -> 
	#skill_data{
		bid = 1000115
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000116
		,min_play_time = 800
		,level = 15
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001015]
	};
get_skill(1000116) -> 
	#skill_data{
		bid = 1000116
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000117
		,min_play_time = 800
		,level = 16
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001016]
	};
get_skill(1000117) -> 
	#skill_data{
		bid = 1000117
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000118
		,min_play_time = 800
		,level = 17
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001017]
	};
get_skill(1000118) -> 
	#skill_data{
		bid = 1000118
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000119
		,min_play_time = 800
		,level = 18
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001018]
	};
get_skill(1000119) -> 
	#skill_data{
		bid = 1000119
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000120
		,min_play_time = 800
		,level = 19
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001019]
	};
get_skill(1000120) -> 
	#skill_data{
		bid = 1000120
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000121
		,min_play_time = 800
		,level = 20
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001020]
	};
get_skill(1000121) -> 
	#skill_data{
		bid = 1000121
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000122
		,min_play_time = 800
		,level = 21
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001021]
	};
get_skill(1000122) -> 
	#skill_data{
		bid = 1000122
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000123
		,min_play_time = 800
		,level = 22
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001022]
	};
get_skill(1000123) -> 
	#skill_data{
		bid = 1000123
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000124
		,min_play_time = 800
		,level = 23
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001023]
	};
get_skill(1000124) -> 
	#skill_data{
		bid = 1000124
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000125
		,min_play_time = 800
		,level = 24
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001024]
	};
get_skill(1000125) -> 
	#skill_data{
		bid = 1000125
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000126
		,min_play_time = 800
		,level = 25
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001025]
	};
get_skill(1000126) -> 
	#skill_data{
		bid = 1000126
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000127
		,min_play_time = 800
		,level = 26
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001026]
	};
get_skill(1000127) -> 
	#skill_data{
		bid = 1000127
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000128
		,min_play_time = 800
		,level = 27
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001027]
	};
get_skill(1000128) -> 
	#skill_data{
		bid = 1000128
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000129
		,min_play_time = 800
		,level = 28
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001028]
	};
get_skill(1000129) -> 
	#skill_data{
		bid = 1000129
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000130
		,min_play_time = 800
		,level = 29
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001029]
	};
get_skill(1000130) -> 
	#skill_data{
		bid = 1000130
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000131
		,min_play_time = 800
		,level = 30
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001030]
	};
get_skill(1000131) -> 
	#skill_data{
		bid = 1000131
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000132
		,min_play_time = 800
		,level = 31
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001031]
	};
get_skill(1000132) -> 
	#skill_data{
		bid = 1000132
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000133
		,min_play_time = 800
		,level = 32
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001032]
	};
get_skill(1000133) -> 
	#skill_data{
		bid = 1000133
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000134
		,min_play_time = 800
		,level = 33
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001033]
	};
get_skill(1000134) -> 
	#skill_data{
		bid = 1000134
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000135
		,min_play_time = 800
		,level = 34
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001034]
	};
get_skill(1000135) -> 
	#skill_data{
		bid = 1000135
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000136
		,min_play_time = 800
		,level = 35
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001035]
	};
get_skill(1000136) -> 
	#skill_data{
		bid = 1000136
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000137
		,min_play_time = 800
		,level = 36
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001036]
	};
get_skill(1000137) -> 
	#skill_data{
		bid = 1000137
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000138
		,min_play_time = 800
		,level = 37
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001037]
	};
get_skill(1000138) -> 
	#skill_data{
		bid = 1000138
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000139
		,min_play_time = 800
		,level = 38
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001038]
	};
get_skill(1000139) -> 
	#skill_data{
		bid = 1000139
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 1000140
		,min_play_time = 800
		,level = 39
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001039]
	};
get_skill(1000140) -> 
	#skill_data{
		bid = 1000140
		,name = ?T("公会技：坦克增伤")
		,owner = ?T("通用被动")
		,group = 10001
		,next_id = 0
		,min_play_time = 800
		,level = 40
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10001040]
	};
get_skill(1000201) -> 
	#skill_data{
		bid = 1000201
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002001]
	};
get_skill(1000202) -> 
	#skill_data{
		bid = 1000202
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002002]
	};
get_skill(1000203) -> 
	#skill_data{
		bid = 1000203
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002003]
	};
get_skill(1000204) -> 
	#skill_data{
		bid = 1000204
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002004]
	};
get_skill(1000205) -> 
	#skill_data{
		bid = 1000205
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002005]
	};
get_skill(1000206) -> 
	#skill_data{
		bid = 1000206
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002006]
	};
get_skill(1000207) -> 
	#skill_data{
		bid = 1000207
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002007]
	};
get_skill(1000208) -> 
	#skill_data{
		bid = 1000208
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002008]
	};
get_skill(1000209) -> 
	#skill_data{
		bid = 1000209
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002009]
	};
get_skill(1000210) -> 
	#skill_data{
		bid = 1000210
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000211
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002010]
	};
get_skill(1000211) -> 
	#skill_data{
		bid = 1000211
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000212
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002011]
	};
get_skill(1000212) -> 
	#skill_data{
		bid = 1000212
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000213
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002012]
	};
get_skill(1000213) -> 
	#skill_data{
		bid = 1000213
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000214
		,min_play_time = 800
		,level = 13
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002013]
	};
get_skill(1000214) -> 
	#skill_data{
		bid = 1000214
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000215
		,min_play_time = 800
		,level = 14
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002014]
	};
get_skill(1000215) -> 
	#skill_data{
		bid = 1000215
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000216
		,min_play_time = 800
		,level = 15
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002015]
	};
get_skill(1000216) -> 
	#skill_data{
		bid = 1000216
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000217
		,min_play_time = 800
		,level = 16
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002016]
	};
get_skill(1000217) -> 
	#skill_data{
		bid = 1000217
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000218
		,min_play_time = 800
		,level = 17
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002017]
	};
get_skill(1000218) -> 
	#skill_data{
		bid = 1000218
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000219
		,min_play_time = 800
		,level = 18
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002018]
	};
get_skill(1000219) -> 
	#skill_data{
		bid = 1000219
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000220
		,min_play_time = 800
		,level = 19
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002019]
	};
get_skill(1000220) -> 
	#skill_data{
		bid = 1000220
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000221
		,min_play_time = 800
		,level = 20
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002020]
	};
get_skill(1000221) -> 
	#skill_data{
		bid = 1000221
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000222
		,min_play_time = 800
		,level = 21
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002021]
	};
get_skill(1000222) -> 
	#skill_data{
		bid = 1000222
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000223
		,min_play_time = 800
		,level = 22
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002022]
	};
get_skill(1000223) -> 
	#skill_data{
		bid = 1000223
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000224
		,min_play_time = 800
		,level = 23
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002023]
	};
get_skill(1000224) -> 
	#skill_data{
		bid = 1000224
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000225
		,min_play_time = 800
		,level = 24
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002024]
	};
get_skill(1000225) -> 
	#skill_data{
		bid = 1000225
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000226
		,min_play_time = 800
		,level = 25
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002025]
	};
get_skill(1000226) -> 
	#skill_data{
		bid = 1000226
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000227
		,min_play_time = 800
		,level = 26
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002026]
	};
get_skill(1000227) -> 
	#skill_data{
		bid = 1000227
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000228
		,min_play_time = 800
		,level = 27
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002027]
	};
get_skill(1000228) -> 
	#skill_data{
		bid = 1000228
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000229
		,min_play_time = 800
		,level = 28
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002028]
	};
get_skill(1000229) -> 
	#skill_data{
		bid = 1000229
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000230
		,min_play_time = 800
		,level = 29
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002029]
	};
get_skill(1000230) -> 
	#skill_data{
		bid = 1000230
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000231
		,min_play_time = 800
		,level = 30
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002030]
	};
get_skill(1000231) -> 
	#skill_data{
		bid = 1000231
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000232
		,min_play_time = 800
		,level = 31
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002031]
	};
get_skill(1000232) -> 
	#skill_data{
		bid = 1000232
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000233
		,min_play_time = 800
		,level = 32
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002032]
	};
get_skill(1000233) -> 
	#skill_data{
		bid = 1000233
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000234
		,min_play_time = 800
		,level = 33
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002033]
	};
get_skill(1000234) -> 
	#skill_data{
		bid = 1000234
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000235
		,min_play_time = 800
		,level = 34
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002034]
	};
get_skill(1000235) -> 
	#skill_data{
		bid = 1000235
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000236
		,min_play_time = 800
		,level = 35
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002035]
	};
get_skill(1000236) -> 
	#skill_data{
		bid = 1000236
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000237
		,min_play_time = 800
		,level = 36
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002036]
	};
get_skill(1000237) -> 
	#skill_data{
		bid = 1000237
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000238
		,min_play_time = 800
		,level = 37
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002037]
	};
get_skill(1000238) -> 
	#skill_data{
		bid = 1000238
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000239
		,min_play_time = 800
		,level = 38
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002038]
	};
get_skill(1000239) -> 
	#skill_data{
		bid = 1000239
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 1000240
		,min_play_time = 800
		,level = 39
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002039]
	};
get_skill(1000240) -> 
	#skill_data{
		bid = 1000240
		,name = ?T("公会技：辅助增伤")
		,owner = ?T("通用被动")
		,group = 10002
		,next_id = 0
		,min_play_time = 800
		,level = 40
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10002040]
	};
get_skill(1000301) -> 
	#skill_data{
		bid = 1000301
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003001]
	};
get_skill(1000302) -> 
	#skill_data{
		bid = 1000302
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003002]
	};
get_skill(1000303) -> 
	#skill_data{
		bid = 1000303
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000304
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003003]
	};
get_skill(1000304) -> 
	#skill_data{
		bid = 1000304
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000305
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003004]
	};
get_skill(1000305) -> 
	#skill_data{
		bid = 1000305
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000306
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003005]
	};
get_skill(1000306) -> 
	#skill_data{
		bid = 1000306
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000307
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003006]
	};
get_skill(1000307) -> 
	#skill_data{
		bid = 1000307
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000308
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003007]
	};
get_skill(1000308) -> 
	#skill_data{
		bid = 1000308
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000309
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003008]
	};
get_skill(1000309) -> 
	#skill_data{
		bid = 1000309
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000310
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003009]
	};
get_skill(1000310) -> 
	#skill_data{
		bid = 1000310
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000311
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003010]
	};
get_skill(1000311) -> 
	#skill_data{
		bid = 1000311
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000312
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003011]
	};
get_skill(1000312) -> 
	#skill_data{
		bid = 1000312
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000313
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003012]
	};
get_skill(1000313) -> 
	#skill_data{
		bid = 1000313
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000314
		,min_play_time = 800
		,level = 13
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003013]
	};
get_skill(1000314) -> 
	#skill_data{
		bid = 1000314
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000315
		,min_play_time = 800
		,level = 14
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003014]
	};
get_skill(1000315) -> 
	#skill_data{
		bid = 1000315
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000316
		,min_play_time = 800
		,level = 15
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003015]
	};
get_skill(1000316) -> 
	#skill_data{
		bid = 1000316
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000317
		,min_play_time = 800
		,level = 16
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003016]
	};
get_skill(1000317) -> 
	#skill_data{
		bid = 1000317
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000318
		,min_play_time = 800
		,level = 17
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003017]
	};
get_skill(1000318) -> 
	#skill_data{
		bid = 1000318
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000319
		,min_play_time = 800
		,level = 18
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003018]
	};
get_skill(1000319) -> 
	#skill_data{
		bid = 1000319
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000320
		,min_play_time = 800
		,level = 19
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003019]
	};
get_skill(1000320) -> 
	#skill_data{
		bid = 1000320
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000321
		,min_play_time = 800
		,level = 20
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003020]
	};
get_skill(1000321) -> 
	#skill_data{
		bid = 1000321
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000322
		,min_play_time = 800
		,level = 21
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003021]
	};
get_skill(1000322) -> 
	#skill_data{
		bid = 1000322
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000323
		,min_play_time = 800
		,level = 22
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003022]
	};
get_skill(1000323) -> 
	#skill_data{
		bid = 1000323
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000324
		,min_play_time = 800
		,level = 23
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003023]
	};
get_skill(1000324) -> 
	#skill_data{
		bid = 1000324
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000325
		,min_play_time = 800
		,level = 24
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003024]
	};
get_skill(1000325) -> 
	#skill_data{
		bid = 1000325
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000326
		,min_play_time = 800
		,level = 25
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003025]
	};
get_skill(1000326) -> 
	#skill_data{
		bid = 1000326
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000327
		,min_play_time = 800
		,level = 26
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003026]
	};
get_skill(1000327) -> 
	#skill_data{
		bid = 1000327
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000328
		,min_play_time = 800
		,level = 27
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003027]
	};
get_skill(1000328) -> 
	#skill_data{
		bid = 1000328
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000329
		,min_play_time = 800
		,level = 28
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003028]
	};
get_skill(1000329) -> 
	#skill_data{
		bid = 1000329
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000330
		,min_play_time = 800
		,level = 29
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003029]
	};
get_skill(1000330) -> 
	#skill_data{
		bid = 1000330
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000331
		,min_play_time = 800
		,level = 30
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003030]
	};
get_skill(1000331) -> 
	#skill_data{
		bid = 1000331
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000332
		,min_play_time = 800
		,level = 31
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003031]
	};
get_skill(1000332) -> 
	#skill_data{
		bid = 1000332
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000333
		,min_play_time = 800
		,level = 32
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003032]
	};
get_skill(1000333) -> 
	#skill_data{
		bid = 1000333
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000334
		,min_play_time = 800
		,level = 33
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003033]
	};
get_skill(1000334) -> 
	#skill_data{
		bid = 1000334
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000335
		,min_play_time = 800
		,level = 34
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003034]
	};
get_skill(1000335) -> 
	#skill_data{
		bid = 1000335
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000336
		,min_play_time = 800
		,level = 35
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003035]
	};
get_skill(1000336) -> 
	#skill_data{
		bid = 1000336
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000337
		,min_play_time = 800
		,level = 36
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003036]
	};
get_skill(1000337) -> 
	#skill_data{
		bid = 1000337
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000338
		,min_play_time = 800
		,level = 37
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003037]
	};
get_skill(1000338) -> 
	#skill_data{
		bid = 1000338
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000339
		,min_play_time = 800
		,level = 38
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003038]
	};
get_skill(1000339) -> 
	#skill_data{
		bid = 1000339
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 1000340
		,min_play_time = 800
		,level = 39
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003039]
	};
get_skill(1000340) -> 
	#skill_data{
		bid = 1000340
		,name = ?T("公会技：对战士免伤")
		,owner = ?T("通用被动")
		,group = 10003
		,next_id = 0
		,min_play_time = 800
		,level = 40
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10003040]
	};
get_skill(1000401) -> 
	#skill_data{
		bid = 1000401
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004001]
	};
get_skill(1000402) -> 
	#skill_data{
		bid = 1000402
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004002]
	};
get_skill(1000403) -> 
	#skill_data{
		bid = 1000403
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000404
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004003]
	};
get_skill(1000404) -> 
	#skill_data{
		bid = 1000404
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000405
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004004]
	};
get_skill(1000405) -> 
	#skill_data{
		bid = 1000405
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000406
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004005]
	};
get_skill(1000406) -> 
	#skill_data{
		bid = 1000406
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000407
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004006]
	};
get_skill(1000407) -> 
	#skill_data{
		bid = 1000407
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000408
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004007]
	};
get_skill(1000408) -> 
	#skill_data{
		bid = 1000408
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000409
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004008]
	};
get_skill(1000409) -> 
	#skill_data{
		bid = 1000409
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000410
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004009]
	};
get_skill(1000410) -> 
	#skill_data{
		bid = 1000410
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000411
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004010]
	};
get_skill(1000411) -> 
	#skill_data{
		bid = 1000411
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000412
		,min_play_time = 800
		,level = 11
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004011]
	};
get_skill(1000412) -> 
	#skill_data{
		bid = 1000412
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000413
		,min_play_time = 800
		,level = 12
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004012]
	};
get_skill(1000413) -> 
	#skill_data{
		bid = 1000413
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000414
		,min_play_time = 800
		,level = 13
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004013]
	};
get_skill(1000414) -> 
	#skill_data{
		bid = 1000414
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000415
		,min_play_time = 800
		,level = 14
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004014]
	};
get_skill(1000415) -> 
	#skill_data{
		bid = 1000415
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000416
		,min_play_time = 800
		,level = 15
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004015]
	};
get_skill(1000416) -> 
	#skill_data{
		bid = 1000416
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000417
		,min_play_time = 800
		,level = 16
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004016]
	};
get_skill(1000417) -> 
	#skill_data{
		bid = 1000417
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000418
		,min_play_time = 800
		,level = 17
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004017]
	};
get_skill(1000418) -> 
	#skill_data{
		bid = 1000418
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000419
		,min_play_time = 800
		,level = 18
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004018]
	};
get_skill(1000419) -> 
	#skill_data{
		bid = 1000419
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000420
		,min_play_time = 800
		,level = 19
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004019]
	};
get_skill(1000420) -> 
	#skill_data{
		bid = 1000420
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000421
		,min_play_time = 800
		,level = 20
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004020]
	};
get_skill(1000421) -> 
	#skill_data{
		bid = 1000421
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000422
		,min_play_time = 800
		,level = 21
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004021]
	};
get_skill(1000422) -> 
	#skill_data{
		bid = 1000422
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000423
		,min_play_time = 800
		,level = 22
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004022]
	};
get_skill(1000423) -> 
	#skill_data{
		bid = 1000423
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000424
		,min_play_time = 800
		,level = 23
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004023]
	};
get_skill(1000424) -> 
	#skill_data{
		bid = 1000424
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000425
		,min_play_time = 800
		,level = 24
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004024]
	};
get_skill(1000425) -> 
	#skill_data{
		bid = 1000425
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000426
		,min_play_time = 800
		,level = 25
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004025]
	};
get_skill(1000426) -> 
	#skill_data{
		bid = 1000426
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000427
		,min_play_time = 800
		,level = 26
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004026]
	};
get_skill(1000427) -> 
	#skill_data{
		bid = 1000427
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000428
		,min_play_time = 800
		,level = 27
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004027]
	};
get_skill(1000428) -> 
	#skill_data{
		bid = 1000428
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000429
		,min_play_time = 800
		,level = 28
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004028]
	};
get_skill(1000429) -> 
	#skill_data{
		bid = 1000429
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000430
		,min_play_time = 800
		,level = 29
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004029]
	};
get_skill(1000430) -> 
	#skill_data{
		bid = 1000430
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000431
		,min_play_time = 800
		,level = 30
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004030]
	};
get_skill(1000431) -> 
	#skill_data{
		bid = 1000431
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000432
		,min_play_time = 800
		,level = 31
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004031]
	};
get_skill(1000432) -> 
	#skill_data{
		bid = 1000432
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000433
		,min_play_time = 800
		,level = 32
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004032]
	};
get_skill(1000433) -> 
	#skill_data{
		bid = 1000433
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000434
		,min_play_time = 800
		,level = 33
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004033]
	};
get_skill(1000434) -> 
	#skill_data{
		bid = 1000434
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000435
		,min_play_time = 800
		,level = 34
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004034]
	};
get_skill(1000435) -> 
	#skill_data{
		bid = 1000435
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000436
		,min_play_time = 800
		,level = 35
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004035]
	};
get_skill(1000436) -> 
	#skill_data{
		bid = 1000436
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000437
		,min_play_time = 800
		,level = 36
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004036]
	};
get_skill(1000437) -> 
	#skill_data{
		bid = 1000437
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000438
		,min_play_time = 800
		,level = 37
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004037]
	};
get_skill(1000438) -> 
	#skill_data{
		bid = 1000438
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000439
		,min_play_time = 800
		,level = 38
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004038]
	};
get_skill(1000439) -> 
	#skill_data{
		bid = 1000439
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 1000440
		,min_play_time = 800
		,level = 39
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004039]
	};
get_skill(1000440) -> 
	#skill_data{
		bid = 1000440
		,name = ?T("公会技：对法师免伤")
		,owner = ?T("通用被动")
		,group = 10004
		,next_id = 0
		,min_play_time = 800
		,level = 40
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [10004040]
	};
get_skill(1001101) -> 
	#skill_data{
		bid = 1001101
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011001]
	};
get_skill(1001102) -> 
	#skill_data{
		bid = 1001102
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011002]
	};
get_skill(1001103) -> 
	#skill_data{
		bid = 1001103
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011003]
	};
get_skill(1001104) -> 
	#skill_data{
		bid = 1001104
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011004]
	};
get_skill(1001105) -> 
	#skill_data{
		bid = 1001105
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011005]
	};
get_skill(1001106) -> 
	#skill_data{
		bid = 1001106
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011006]
	};
get_skill(1001107) -> 
	#skill_data{
		bid = 1001107
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011007]
	};
get_skill(1001108) -> 
	#skill_data{
		bid = 1001108
		,name = ?T("致命一击")
		,owner = ?T("通用被动")
		,group = 10011
		,next_id = 1001109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 4
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [10011008]
	};
get_skill(1001201) -> 
	#skill_data{
		bid = 1001201
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012001]
	};
get_skill(1001202) -> 
	#skill_data{
		bid = 1001202
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012002]
	};
get_skill(1001203) -> 
	#skill_data{
		bid = 1001203
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012003]
	};
get_skill(1001204) -> 
	#skill_data{
		bid = 1001204
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012004]
	};
get_skill(1001205) -> 
	#skill_data{
		bid = 1001205
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012005]
	};
get_skill(1001206) -> 
	#skill_data{
		bid = 1001206
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012006]
	};
get_skill(1001207) -> 
	#skill_data{
		bid = 1001207
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012007]
	};
get_skill(1001208) -> 
	#skill_data{
		bid = 1001208
		,name = ?T("反噬")
		,owner = ?T("通用被动")
		,group = 10012
		,next_id = 1001209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [10012008]
	};
get_skill(1001301) -> 
	#skill_data{
		bid = 1001301
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013001,10013101]
	};
get_skill(1001302) -> 
	#skill_data{
		bid = 1001302
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013002,10013102]
	};
get_skill(1001303) -> 
	#skill_data{
		bid = 1001303
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001304
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013003,10013103]
	};
get_skill(1001304) -> 
	#skill_data{
		bid = 1001304
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001305
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013004,10013104]
	};
get_skill(1001305) -> 
	#skill_data{
		bid = 1001305
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001306
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013005,10013105]
	};
get_skill(1001306) -> 
	#skill_data{
		bid = 1001306
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001307
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013006,10013106]
	};
get_skill(1001307) -> 
	#skill_data{
		bid = 1001307
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001308
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013007,10013107]
	};
get_skill(1001308) -> 
	#skill_data{
		bid = 1001308
		,name = ?T("巨灵守护")
		,owner = ?T("通用被动")
		,group = 10013
		,next_id = 1001309
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10013008,10013108]
	};
get_skill(1001401) -> 
	#skill_data{
		bid = 1001401
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014001]
	};
get_skill(1001402) -> 
	#skill_data{
		bid = 1001402
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014002]
	};
get_skill(1001403) -> 
	#skill_data{
		bid = 1001403
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001404
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014003]
	};
get_skill(1001404) -> 
	#skill_data{
		bid = 1001404
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001405
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014004]
	};
get_skill(1001405) -> 
	#skill_data{
		bid = 1001405
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001406
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014005]
	};
get_skill(1001406) -> 
	#skill_data{
		bid = 1001406
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001407
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014006]
	};
get_skill(1001407) -> 
	#skill_data{
		bid = 1001407
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001408
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014007]
	};
get_skill(1001408) -> 
	#skill_data{
		bid = 1001408
		,name = ?T("天元之咏")
		,owner = ?T("通用被动")
		,group = 10014
		,next_id = 1001409
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,best_target = max_atk
		,trigger_condition = before_use_skill
		,target = alive_ally
		,count = 1
		,effect_list = [10014008]
	};
get_skill(_)->undefined.

get_effect(6000001) -> 
	#effect_data{
		bid = 6000001
		,group = 60000
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60000]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000101) -> 
	#effect_data{
		bid = 6000101
		,group = 60001
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60010]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000201) -> 
	#effect_data{
		bid = 6000201
		,group = 60002
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60020]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000301) -> 
	#effect_data{
		bid = 6000301
		,group = 60003
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60030]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000401) -> 
	#effect_data{
		bid = 6000401
		,group = 60004
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60040]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000501) -> 
	#effect_data{
		bid = 6000501
		,group = 60005
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60050]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000601) -> 
	#effect_data{
		bid = 6000601
		,group = 60006
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60060]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000701) -> 
	#effect_data{
		bid = 6000701
		,group = 60007
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000801) -> 
	#effect_data{
		bid = 6000801
		,group = 60008
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6000901) -> 
	#effect_data{
		bid = 6000901
		,group = 60009
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60090]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6001001) -> 
	#effect_data{
		bid = 6001001
		,group = 60010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [60100]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6010001) -> 
	#effect_data{
		bid = 6010001
		,group = 60101
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [80901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6010002) -> 
	#effect_data{
		bid = 6010002
		,group = 60102
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [81001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500011) -> 
	#effect_data{
		bid = 6500011
		,group = 65001
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [70101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500021) -> 
	#effect_data{
		bid = 6500021
		,group = 65002
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [70201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500031) -> 
	#effect_data{
		bid = 6500031
		,group = 65003
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [70301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500041) -> 
	#effect_data{
		bid = 6500041
		,group = 65004
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [70401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500051) -> 
	#effect_data{
		bid = 6500051
		,group = 65005
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [70501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500061) -> 
	#effect_data{
		bid = 6500061
		,group = 65006
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [70601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500071) -> 
	#effect_data{
		bid = 6500071
		,group = 65007
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [70701]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500081) -> 
	#effect_data{
		bid = 6500081
		,group = 65008
		,target_type = self
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{real_attr,[{hp_max,80}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500091) -> 
	#effect_data{
		bid = 6500091
		,group = 65009
		,target_type = self
		,target_num = 1
		,condition = target_state
		,condition_param = {buff,dizzy}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500101) -> 
	#effect_data{
		bid = 6500101
		,group = 65010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [71001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500111) -> 
	#effect_data{
		bid = 6500111
		,group = 65011
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [71101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500121) -> 
	#effect_data{
		bid = 6500121
		,group = 65012
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{real_last_cure, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500131) -> 
	#effect_data{
		bid = 6500131
		,group = 65013
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [71301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500141) -> 
	#effect_data{
		bid = 6500141
		,group = 65014
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [71401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6500151) -> 
	#effect_data{
		bid = 6500151
		,group = 65015
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [71501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600011) -> 
	#effect_data{
		bid = 6600011
		,group = 66001
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600021) -> 
	#effect_data{
		bid = 6600021
		,group = 66002
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600031) -> 
	#effect_data{
		bid = 6600031
		,group = 66003
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600041) -> 
	#effect_data{
		bid = 6600041
		,group = 66004
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {buff,dizzy}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600051) -> 
	#effect_data{
		bid = 6600051
		,group = 66005
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [102001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600061) -> 
	#effect_data{
		bid = 6600061
		,group = 66006
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600071) -> 
	#effect_data{
		bid = 6600071
		,group = 66007
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600081) -> 
	#effect_data{
		bid = 6600081
		,group = 66008
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600091) -> 
	#effect_data{
		bid = 6600091
		,group = 66009
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600101) -> 
	#effect_data{
		bid = 6600101
		,group = 66010
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600111) -> 
	#effect_data{
		bid = 6600111
		,group = 66011
		,target_type = self
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>=', 900}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600121) -> 
	#effect_data{
		bid = 6600121
		,group = 66012
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600131) -> 
	#effect_data{
		bid = 6600131
		,group = 66013
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600141) -> 
	#effect_data{
		bid = 6600141
		,group = 66014
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600151) -> 
	#effect_data{
		bid = 6600151
		,group = 66015
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600161) -> 
	#effect_data{
		bid = 6600161
		,group = 66016
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [71301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600171) -> 
	#effect_data{
		bid = 6600171
		,group = 66017
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600181) -> 
	#effect_data{
		bid = 6600181
		,group = 66018
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6600191) -> 
	#effect_data{
		bid = 6600191
		,group = 66019
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [100301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6700011) -> 
	#effect_data{
		bid = 6700011
		,group = 67001
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [83001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6700021) -> 
	#effect_data{
		bid = 6700021
		,group = 67002
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [83101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6700031) -> 
	#effect_data{
		bid = 6700031
		,group = 67003
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [83201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6700041) -> 
	#effect_data{
		bid = 6700041
		,group = 67004
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [83401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6701001) -> 
	#effect_data{
		bid = 6701001
		,group = 67010
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6702001) -> 
	#effect_data{
		bid = 6702001
		,group = 67020
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(6703001) -> 
	#effect_data{
		bid = 6703001
		,group = 67030
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6704001) -> 
	#effect_data{
		bid = 6704001
		,group = 67040
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6705001) -> 
	#effect_data{
		bid = 6705001
		,group = 67050
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6706001) -> 
	#effect_data{
		bid = 6706001
		,group = 67060
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6707001) -> 
	#effect_data{
		bid = 6707001
		,group = 67070
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6708001) -> 
	#effect_data{
		bid = 6708001
		,group = 67080
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(6709001) -> 
	#effect_data{
		bid = 6709001
		,group = 67090
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6710001) -> 
	#effect_data{
		bid = 6710001
		,group = 67100
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6711001) -> 
	#effect_data{
		bid = 6711001
		,group = 67110
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6712001) -> 
	#effect_data{
		bid = 6712001
		,group = 67120
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(6713001) -> 
	#effect_data{
		bid = 6713001
		,group = 67130
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(6714001) -> 
	#effect_data{
		bid = 6714001
		,group = 67140
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(6715001) -> 
	#effect_data{
		bid = 6715001
		,group = 67150
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2600}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(6716001) -> 
	#effect_data{
		bid = 6716001
		,group = 67160
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000201) -> 
	#effect_data{
		bid = 7000201
		,group = 70002
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(7000301) -> 
	#effect_data{
		bid = 7000301
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(7000601) -> 
	#effect_data{
		bid = 7000601
		,group = 70006
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 20},{dam, 2}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000801) -> 
	#effect_data{
		bid = 7000801
		,group = 70008
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31400]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000901) -> 
	#effect_data{
		bid = 7000901
		,group = 70009
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31010]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001001) -> 
	#effect_data{
		bid = 7001001
		,group = 70010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32101]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001101) -> 
	#effect_data{
		bid = 7001101
		,group = 70011
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32111]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001111) -> 
	#effect_data{
		bid = 7001111
		,group = 70011
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70023,70024]}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001201) -> 
	#effect_data{
		bid = 7001201
		,group = 70012
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[1],all}]
		,base_hit = 100
		,hit_type = normal_hit
	};
get_effect(7001301) -> 
	#effect_data{
		bid = 7001301
		,group = 70013
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 300
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28202]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001401) -> 
	#effect_data{
		bid = 7001401
		,group = 70014
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 30
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001501) -> 
	#effect_data{
		bid = 7001501
		,group = 70015
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32001]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001601) -> 
	#effect_data{
		bid = 7001601
		,group = 70016
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7001611], 1000}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(7001611) -> 
	#effect_data{
		bid = 7001611
		,group = 70016
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31017]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001701) -> 
	#effect_data{
		bid = 7001701
		,group = 70017
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70000,70001]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001801) -> 
	#effect_data{
		bid = 7001801
		,group = 70018
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70022,70029]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001901) -> 
	#effect_data{
		bid = 7001901
		,group = 70019
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70007,70017]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002001) -> 
	#effect_data{
		bid = 7002001
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(7002201) -> 
	#effect_data{
		bid = 7002201
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 20}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002301) -> 
	#effect_data{
		bid = 7002301
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 100
		,extra_param = [{base_hit_by_round_skill,[{2,80},{3,60}]}]
		,hit_type = normal_hit
	};
get_effect(7002401) -> 
	#effect_data{
		bid = 7002401
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 300}]
		,base_hit = 80
		,extra_param = [{base_hit_by_round_skill,[{2,60},{3,40}]}]
		,hit_type = normal_hit
	};
get_effect(7002801) -> 
	#effect_data{
		bid = 7002801
		,group = 70028
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70005,75000,75020]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003101) -> 
	#effect_data{
		bid = 7003101
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,100},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003601) -> 
	#effect_data{
		bid = 7003601
		,group = 70036
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003701) -> 
	#effect_data{
		bid = 7003701
		,group = 70037
		,target_type = ally_negative_buff_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, negative}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("净化")
	};
get_effect(7003801) -> 
	#effect_data{
		bid = 7003801
		,group = 70038
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12701]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003901) -> 
	#effect_data{
		bid = 7003901
		,group = 70039
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004001) -> 
	#effect_data{
		bid = 7004001
		,group = 70040
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [13001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004101) -> 
	#effect_data{
		bid = 7004101
		,group = 70041
		,target_type = attack
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{hurt_rand,{900,1100}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004201) -> 
	#effect_data{
		bid = 7004201
		,group = 70042
		,target_type = attack
		,target_num = 1
		,condition = when_temp_be_hurt_more_than
		,condition_param = 400
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{temp_be_hurt,700}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("初级神赦")
	};
get_effect(7004301) -> 
	#effect_data{
		bid = 7004301
		,group = 70043
		,target_type = attack
		,target_num = 1
		,condition = self_state
		,condition_param = {trigger_ghost, 70044}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{self_buff, [19501]}]
		,base_hit = 1000
		,extra_param = [{skill_cd, 99}]
		,hit_type = normal_hit
	};
get_effect(7004401) -> 
	#effect_data{
		bid = 7004401
		,group = 70044
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70043]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004501) -> 
	#effect_data{
		bid = 7004501
		,group = 70045
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = spells
		,effect_param = [{hurt,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010001) -> 
	#effect_data{
		bid = 7010001
		,group = 70100
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = has_shield
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,50},{ignore_shield,300}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("初级破裂")
	};
get_effect(7010101) -> 
	#effect_data{
		bid = 7010101
		,group = 70101
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = round_no_action
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [19301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010201) -> 
	#effect_data{
		bid = 7010201
		,group = 70102
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{1, [{speed_per,30}]}, {2,[{speed_per,60}]},{3,[{speed_per,90}]},{4,[{speed_per,110}]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("初级灵巧")
	};
get_effect(7010301) -> 
	#effect_data{
		bid = 7010301
		,group = 70103
		,target_type = acc_once_hurt_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,30}]},{max_hurt_by_last_hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010401) -> 
	#effect_data{
		bid = 7010401
		,group = 70104
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res_p,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010411) -> 
	#effect_data{
		bid = 7010411
		,group = 70104
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{be_cure,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010501) -> 
	#effect_data{
		bid = 7010501
		,group = 70105
		,target_type = attack
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>', 400}
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{max_hp_move_to_per,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010601) -> 
	#effect_data{
		bid = 7010601
		,group = 70106
		,target_type = self
		,target_num = 1
		,hurt_type = physical
		,base_hit = 1000
		,extra_param = [{buff_negative, 50},{buff_positive, {200, 1}}]
		,hit_type = normal_hit
		,effect_desc = ?T("初级灵感")
	};
get_effect(7010701) -> 
	#effect_data{
		bid = 7010701
		,group = 70107
		,target_type = ally_and_random
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '<', 200}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{cure_by_losehp,200}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("初级急救")
	};
get_effect(7000202) -> 
	#effect_data{
		bid = 7000202
		,group = 70002
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(7000302) -> 
	#effect_data{
		bid = 7000302
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(7000602) -> 
	#effect_data{
		bid = 7000602
		,group = 70006
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 20},{dam, 3}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000802) -> 
	#effect_data{
		bid = 7000802
		,group = 70008
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000902) -> 
	#effect_data{
		bid = 7000902
		,group = 70009
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31011]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001002) -> 
	#effect_data{
		bid = 7001002
		,group = 70010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32102]}]
		,base_hit = 150
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001102) -> 
	#effect_data{
		bid = 7001102
		,group = 70011
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32111]}]
		,base_hit = 150
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001112) -> 
	#effect_data{
		bid = 7001112
		,group = 70011
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70023,70024]}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,60}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001202) -> 
	#effect_data{
		bid = 7001202
		,group = 70012
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[1],all}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(7001302) -> 
	#effect_data{
		bid = 7001302
		,group = 70013
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 290
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28201]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001402) -> 
	#effect_data{
		bid = 7001402
		,group = 70014
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 60
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001502) -> 
	#effect_data{
		bid = 7001502
		,group = 70015
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32001]}]
		,base_hit = 160
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001602) -> 
	#effect_data{
		bid = 7001602
		,group = 70016
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7001612], 1000}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(7001612) -> 
	#effect_data{
		bid = 7001612
		,group = 70016
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31010]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001702) -> 
	#effect_data{
		bid = 7001702
		,group = 70017
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70000,70001]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001802) -> 
	#effect_data{
		bid = 7001802
		,group = 70018
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70022,70029]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001902) -> 
	#effect_data{
		bid = 7001902
		,group = 70019
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70007,70017]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002002) -> 
	#effect_data{
		bid = 7002002
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 160
		,hit_type = normal_hit
	};
get_effect(7002202) -> 
	#effect_data{
		bid = 7002202
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 30}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002302) -> 
	#effect_data{
		bid = 7002302
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 200
		,extra_param = [{base_hit_by_round_skill,[{2,160},{3,120}]}]
		,hit_type = normal_hit
	};
get_effect(7002402) -> 
	#effect_data{
		bid = 7002402
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 600}]
		,base_hit = 100
		,extra_param = [{base_hit_by_round_skill,[{2,80},{3,60}]}]
		,hit_type = normal_hit
	};
get_effect(7002802) -> 
	#effect_data{
		bid = 7002802
		,group = 70028
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70005,75000,75020]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003102) -> 
	#effect_data{
		bid = 7003102
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,150},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000203) -> 
	#effect_data{
		bid = 7000203
		,group = 70002
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(7000303) -> 
	#effect_data{
		bid = 7000303
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(7000603) -> 
	#effect_data{
		bid = 7000603
		,group = 70006
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 20},{dam, 4}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000803) -> 
	#effect_data{
		bid = 7000803
		,group = 70008
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000903) -> 
	#effect_data{
		bid = 7000903
		,group = 70009
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31012]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001003) -> 
	#effect_data{
		bid = 7001003
		,group = 70010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32103]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001103) -> 
	#effect_data{
		bid = 7001103
		,group = 70011
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32111]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001113) -> 
	#effect_data{
		bid = 7001113
		,group = 70011
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70023,70024]}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001203) -> 
	#effect_data{
		bid = 7001203
		,group = 70012
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[1],all}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(7001303) -> 
	#effect_data{
		bid = 7001303
		,group = 70013
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 280
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28202]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001403) -> 
	#effect_data{
		bid = 7001403
		,group = 70014
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 70
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001503) -> 
	#effect_data{
		bid = 7001503
		,group = 70015
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32001]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001603) -> 
	#effect_data{
		bid = 7001603
		,group = 70016
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7001613], 1000}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(7001613) -> 
	#effect_data{
		bid = 7001613
		,group = 70016
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31018]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001703) -> 
	#effect_data{
		bid = 7001703
		,group = 70017
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70000,70001]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001803) -> 
	#effect_data{
		bid = 7001803
		,group = 70018
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70022,70029]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001903) -> 
	#effect_data{
		bid = 7001903
		,group = 70019
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70007,70017]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002003) -> 
	#effect_data{
		bid = 7002003
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 450
		,hit_type = normal_hit
	};
get_effect(7002203) -> 
	#effect_data{
		bid = 7002203
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 40}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002303) -> 
	#effect_data{
		bid = 7002303
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 300
		,extra_param = [{base_hit_by_round_skill,[{2,200},{3,120}]}]
		,hit_type = normal_hit
	};
get_effect(7002403) -> 
	#effect_data{
		bid = 7002403
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 400}]
		,base_hit = 120
		,extra_param = [{base_hit_by_round_skill,[{2,100},{3,80}]}]
		,hit_type = normal_hit
	};
get_effect(7002803) -> 
	#effect_data{
		bid = 7002803
		,group = 70028
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70005,75000,75020]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003103) -> 
	#effect_data{
		bid = 7003103
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,200},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003603) -> 
	#effect_data{
		bid = 7003603
		,group = 70036
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003703) -> 
	#effect_data{
		bid = 7003703
		,group = 70037
		,target_type = ally_negative_buff_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, negative}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("净化")
	};
get_effect(7003803) -> 
	#effect_data{
		bid = 7003803
		,group = 70038
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12702]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003903) -> 
	#effect_data{
		bid = 7003903
		,group = 70039
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12902]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004003) -> 
	#effect_data{
		bid = 7004003
		,group = 70040
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [13002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004103) -> 
	#effect_data{
		bid = 7004103
		,group = 70041
		,target_type = attack
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{hurt_rand,{950,1150}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004203) -> 
	#effect_data{
		bid = 7004203
		,group = 70042
		,target_type = attack
		,target_num = 1
		,condition = when_temp_be_hurt_more_than
		,condition_param = 400
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{temp_be_hurt,600}]
		,base_hit = 250
		,hit_type = normal_hit
		,effect_desc = ?T("中级神赦")
	};
get_effect(7004303) -> 
	#effect_data{
		bid = 7004303
		,group = 70043
		,target_type = attack
		,target_num = 1
		,condition = self_state
		,condition_param = {trigger_ghost, 70044}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{self_buff, [19502]}]
		,base_hit = 1000
		,extra_param = [{skill_cd, 99}]
		,hit_type = normal_hit
	};
get_effect(7004403) -> 
	#effect_data{
		bid = 7004403
		,group = 70044
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70043]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004503) -> 
	#effect_data{
		bid = 7004503
		,group = 70045
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = spells
		,effect_param = [{hurt,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010003) -> 
	#effect_data{
		bid = 7010003
		,group = 70100
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = has_shield
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100},{ignore_shield,400}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级破裂")
	};
get_effect(7010103) -> 
	#effect_data{
		bid = 7010103
		,group = 70101
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = round_no_action
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [19302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010203) -> 
	#effect_data{
		bid = 7010203
		,group = 70102
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{1, [{speed_per,50}]}, {2,[{speed_per,80}]},{3,[{speed_per,110}]},{4,[{speed_per,130}]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级灵巧")
	};
get_effect(7010303) -> 
	#effect_data{
		bid = 7010303
		,group = 70103
		,target_type = acc_once_hurt_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,50}]},{max_hurt_by_last_hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010403) -> 
	#effect_data{
		bid = 7010403
		,group = 70104
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res_p,80}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010413) -> 
	#effect_data{
		bid = 7010413
		,group = 70104
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{be_cure,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010503) -> 
	#effect_data{
		bid = 7010503
		,group = 70105
		,target_type = attack
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>', 350}
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{max_hp_move_to_per,120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010603) -> 
	#effect_data{
		bid = 7010603
		,group = 70106
		,target_type = self
		,target_num = 1
		,hurt_type = physical
		,base_hit = 1000
		,extra_param = [{buff_negative, 70},{buff_positive, {250, 1}}]
		,hit_type = normal_hit
		,effect_desc = ?T("中级灵感")
	};
get_effect(7010703) -> 
	#effect_data{
		bid = 7010703
		,group = 70107
		,target_type = ally_and_random
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '<', 250}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{cure_by_losehp,250}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级急救")
	};
get_effect(7000204) -> 
	#effect_data{
		bid = 7000204
		,group = 70002
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(7000304) -> 
	#effect_data{
		bid = 7000304
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(7000604) -> 
	#effect_data{
		bid = 7000604
		,group = 70006
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 20},{dam, 5}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000804) -> 
	#effect_data{
		bid = 7000804
		,group = 70008
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31403]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000904) -> 
	#effect_data{
		bid = 7000904
		,group = 70009
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31013]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001004) -> 
	#effect_data{
		bid = 7001004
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
get_effect(7001104) -> 
	#effect_data{
		bid = 7001104
		,group = 70011
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32111]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001114) -> 
	#effect_data{
		bid = 7001114
		,group = 70011
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70023,70024]}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001204) -> 
	#effect_data{
		bid = 7001204
		,group = 70012
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[1],all}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(7001304) -> 
	#effect_data{
		bid = 7001304
		,group = 70013
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 270
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28201]}]
		,base_hit = 350
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001404) -> 
	#effect_data{
		bid = 7001404
		,group = 70014
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 120
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001504) -> 
	#effect_data{
		bid = 7001504
		,group = 70015
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32001]}]
		,base_hit = 320
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001604) -> 
	#effect_data{
		bid = 7001604
		,group = 70016
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7001613], 1000}]
		,base_hit = 450
		,hit_type = normal_hit
	};
get_effect(7001614) -> 
	#effect_data{
		bid = 7001614
		,group = 70016
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31012]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001704) -> 
	#effect_data{
		bid = 7001704
		,group = 70017
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70000,70001]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001804) -> 
	#effect_data{
		bid = 7001804
		,group = 70018
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70022,70029]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001904) -> 
	#effect_data{
		bid = 7001904
		,group = 70019
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70007,70017]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002004) -> 
	#effect_data{
		bid = 7002004
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(7002204) -> 
	#effect_data{
		bid = 7002204
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002304) -> 
	#effect_data{
		bid = 7002304
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 400
		,extra_param = [{base_hit_by_round_skill,[{2,320},{3,250}]}]
		,hit_type = normal_hit
	};
get_effect(7002404) -> 
	#effect_data{
		bid = 7002404
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 600}]
		,base_hit = 140
		,extra_param = [{base_hit_by_round_skill,[{2,120},{3,100}]}]
		,hit_type = normal_hit
	};
get_effect(7002804) -> 
	#effect_data{
		bid = 7002804
		,group = 70028
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70005,75000,75020]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003104) -> 
	#effect_data{
		bid = 7003104
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,250},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000205) -> 
	#effect_data{
		bid = 7000205
		,group = 70002
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000305) -> 
	#effect_data{
		bid = 7000305
		,group = 70003
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1},{def_dizzy,1}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(7000605) -> 
	#effect_data{
		bid = 7000605
		,group = 70006
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 20},{dam, 6}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000805) -> 
	#effect_data{
		bid = 7000805
		,group = 70008
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31404]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7000905) -> 
	#effect_data{
		bid = 7000905
		,group = 70009
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31014]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001005) -> 
	#effect_data{
		bid = 7001005
		,group = 70010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32107]}]
		,base_hit = 360
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001105) -> 
	#effect_data{
		bid = 7001105
		,group = 70011
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32111]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001115) -> 
	#effect_data{
		bid = 7001115
		,group = 70011
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70023,70024]}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001205) -> 
	#effect_data{
		bid = 7001205
		,group = 70012
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[1],all}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(7001305) -> 
	#effect_data{
		bid = 7001305
		,group = 70013
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 260
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28202]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001405) -> 
	#effect_data{
		bid = 7001405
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
get_effect(7001505) -> 
	#effect_data{
		bid = 7001505
		,group = 70015
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32001]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7001605) -> 
	#effect_data{
		bid = 7001605
		,group = 70016
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7001615], 1000}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(7001615) -> 
	#effect_data{
		bid = 7001615
		,group = 70016
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31019]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001705) -> 
	#effect_data{
		bid = 7001705
		,group = 70017
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70000,70001]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001805) -> 
	#effect_data{
		bid = 7001805
		,group = 70018
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70022,70029]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7001905) -> 
	#effect_data{
		bid = 7001905
		,group = 70019
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70007,70017]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002005) -> 
	#effect_data{
		bid = 7002005
		,group = 70020
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(7002205) -> 
	#effect_data{
		bid = 7002205
		,group = 70022
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 60}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7002305) -> 
	#effect_data{
		bid = 7002305
		,group = 70023
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 500
		,extra_param = [{base_hit_by_round_skill,[{2,400},{3,300}]}]
		,hit_type = normal_hit
	};
get_effect(7002405) -> 
	#effect_data{
		bid = 7002405
		,group = 70024
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 500}]
		,base_hit = 160
		,extra_param = [{base_hit_by_round_skill,[{2,120},{3,100}]}]
		,hit_type = normal_hit
	};
get_effect(7002805) -> 
	#effect_data{
		bid = 7002805
		,group = 70028
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,[70005,75000,75020]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003105) -> 
	#effect_data{
		bid = 7003105
		,group = 70031
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,300},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003605) -> 
	#effect_data{
		bid = 7003605
		,group = 70036
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003705) -> 
	#effect_data{
		bid = 7003705
		,group = 70037
		,target_type = ally_negative_buff_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, negative}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 400
		,hit_type = normal_hit
		,effect_desc = ?T("净化")
	};
get_effect(7003805) -> 
	#effect_data{
		bid = 7003805
		,group = 70038
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12703]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7003905) -> 
	#effect_data{
		bid = 7003905
		,group = 70039
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12903]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004005) -> 
	#effect_data{
		bid = 7004005
		,group = 70040
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [13003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004105) -> 
	#effect_data{
		bid = 7004105
		,group = 70041
		,target_type = attack
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{hurt_rand,{1000,1200}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004205) -> 
	#effect_data{
		bid = 7004205
		,group = 70042
		,target_type = attack
		,target_num = 1
		,condition = when_temp_be_hurt_more_than
		,condition_param = 400
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{temp_be_hurt,500}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("高级神赦")
	};
get_effect(7004305) -> 
	#effect_data{
		bid = 7004305
		,group = 70043
		,target_type = attack
		,target_num = 1
		,condition = self_state
		,condition_param = {trigger_ghost, 70044}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{self_buff, [19503]}]
		,base_hit = 1000
		,extra_param = [{skill_cd, 99}]
		,hit_type = normal_hit
	};
get_effect(7004405) -> 
	#effect_data{
		bid = 7004405
		,group = 70044
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {skill,[70043]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7004505) -> 
	#effect_data{
		bid = 7004505
		,group = 70045
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = spells
		,effect_param = [{hurt,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010005) -> 
	#effect_data{
		bid = 7010005
		,group = 70100
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = has_shield
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150},{ignore_shield,500}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级破裂")
	};
get_effect(7010105) -> 
	#effect_data{
		bid = 7010105
		,group = 70101
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = round_no_action
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [19303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010205) -> 
	#effect_data{
		bid = 7010205
		,group = 70102
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{1, [{speed_per,70}]}, {2,[{speed_per,100}]},{3,[{speed_per,130}]},{4,[{speed_per,150}]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级灵巧")
	};
get_effect(7010305) -> 
	#effect_data{
		bid = 7010305
		,group = 70103
		,target_type = acc_once_hurt_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,70}]},{max_hurt_by_last_hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010405) -> 
	#effect_data{
		bid = 7010405
		,group = 70104
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>=', 500}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res_p,120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010415) -> 
	#effect_data{
		bid = 7010415
		,group = 70104
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 500}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{be_cure,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010505) -> 
	#effect_data{
		bid = 7010505
		,group = 70105
		,target_type = attack
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{max_hp_move_to_per,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7010605) -> 
	#effect_data{
		bid = 7010605
		,group = 70106
		,target_type = self
		,target_num = 1
		,hurt_type = physical
		,base_hit = 1000
		,extra_param = [{buff_negative, 100},{buff_positive, {300, 1}}]
		,hit_type = normal_hit
		,effect_desc = ?T("高级灵感")
	};
get_effect(7010705) -> 
	#effect_data{
		bid = 7010705
		,group = 70107
		,target_type = ally_and_random
		,target_num = 5
		,condition = target_state
		,condition_param = {hp_per, '<', 300}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{cure_by_losehp,300}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级急救")
	};
get_effect(7009001) -> 
	#effect_data{
		bid = 7009001
		,group = 70090
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610001) -> 
	#effect_data{
		bid = 7610001
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610002) -> 
	#effect_data{
		bid = 7610002
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610003) -> 
	#effect_data{
		bid = 7610003
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610004) -> 
	#effect_data{
		bid = 7610004
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610005) -> 
	#effect_data{
		bid = 7610005
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610006) -> 
	#effect_data{
		bid = 7610006
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610007) -> 
	#effect_data{
		bid = 7610007
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610008) -> 
	#effect_data{
		bid = 7610008
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,210}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610009) -> 
	#effect_data{
		bid = 7610009
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,230}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7610010) -> 
	#effect_data{
		bid = 7610010
		,group = 76100
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620001) -> 
	#effect_data{
		bid = 7620001
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620002) -> 
	#effect_data{
		bid = 7620002
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620003) -> 
	#effect_data{
		bid = 7620003
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620004) -> 
	#effect_data{
		bid = 7620004
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620005) -> 
	#effect_data{
		bid = 7620005
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620006) -> 
	#effect_data{
		bid = 7620006
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620007) -> 
	#effect_data{
		bid = 7620007
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620008) -> 
	#effect_data{
		bid = 7620008
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,210}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620009) -> 
	#effect_data{
		bid = 7620009
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,230}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7620010) -> 
	#effect_data{
		bid = 7620010
		,group = 76200
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630001) -> 
	#effect_data{
		bid = 7630001
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630002) -> 
	#effect_data{
		bid = 7630002
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630003) -> 
	#effect_data{
		bid = 7630003
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630004) -> 
	#effect_data{
		bid = 7630004
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630005) -> 
	#effect_data{
		bid = 7630005
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630006) -> 
	#effect_data{
		bid = 7630006
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630007) -> 
	#effect_data{
		bid = 7630007
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630008) -> 
	#effect_data{
		bid = 7630008
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,210}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630009) -> 
	#effect_data{
		bid = 7630009
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,230}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7630010) -> 
	#effect_data{
		bid = 7630010
		,group = 76300
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640001) -> 
	#effect_data{
		bid = 7640001
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640002) -> 
	#effect_data{
		bid = 7640002
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640003) -> 
	#effect_data{
		bid = 7640003
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640004) -> 
	#effect_data{
		bid = 7640004
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640005) -> 
	#effect_data{
		bid = 7640005
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640006) -> 
	#effect_data{
		bid = 7640006
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640007) -> 
	#effect_data{
		bid = 7640007
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640008) -> 
	#effect_data{
		bid = 7640008
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,210}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640009) -> 
	#effect_data{
		bid = 7640009
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,230}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7640010) -> 
	#effect_data{
		bid = 7640010
		,group = 76400
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710001) -> 
	#effect_data{
		bid = 7710001
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 25}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710002) -> 
	#effect_data{
		bid = 7710002
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 26}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710003) -> 
	#effect_data{
		bid = 7710003
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 27}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710004) -> 
	#effect_data{
		bid = 7710004
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 28}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710005) -> 
	#effect_data{
		bid = 7710005
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 29}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710006) -> 
	#effect_data{
		bid = 7710006
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 30}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710007) -> 
	#effect_data{
		bid = 7710007
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 31}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710008) -> 
	#effect_data{
		bid = 7710008
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 32}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710009) -> 
	#effect_data{
		bid = 7710009
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 33}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7710010) -> 
	#effect_data{
		bid = 7710010
		,group = 77100
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr,[{hp_max, 35}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720001) -> 
	#effect_data{
		bid = 7720001
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10250]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720002) -> 
	#effect_data{
		bid = 7720002
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10251]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720003) -> 
	#effect_data{
		bid = 7720003
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10252]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720004) -> 
	#effect_data{
		bid = 7720004
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10253]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720005) -> 
	#effect_data{
		bid = 7720005
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10254]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720006) -> 
	#effect_data{
		bid = 7720006
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10255]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720007) -> 
	#effect_data{
		bid = 7720007
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10256]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720008) -> 
	#effect_data{
		bid = 7720008
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10257]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720009) -> 
	#effect_data{
		bid = 7720009
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10258]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7720010) -> 
	#effect_data{
		bid = 7720010
		,group = 77200
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10259]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730001) -> 
	#effect_data{
		bid = 7730001
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730011], 1000}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(7730002) -> 
	#effect_data{
		bid = 7730002
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730012], 1000}]
		,base_hit = 260
		,hit_type = normal_hit
	};
get_effect(7730003) -> 
	#effect_data{
		bid = 7730003
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730013], 1000}]
		,base_hit = 270
		,hit_type = normal_hit
	};
get_effect(7730004) -> 
	#effect_data{
		bid = 7730004
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730014], 1000}]
		,base_hit = 280
		,hit_type = normal_hit
	};
get_effect(7730005) -> 
	#effect_data{
		bid = 7730005
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730015], 1000}]
		,base_hit = 290
		,hit_type = normal_hit
	};
get_effect(7730006) -> 
	#effect_data{
		bid = 7730006
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730016], 1000}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(7730007) -> 
	#effect_data{
		bid = 7730007
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730017], 1000}]
		,base_hit = 310
		,hit_type = normal_hit
	};
get_effect(7730008) -> 
	#effect_data{
		bid = 7730008
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730018], 1000}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(7730009) -> 
	#effect_data{
		bid = 7730009
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730019], 1000}]
		,base_hit = 330
		,hit_type = normal_hit
	};
get_effect(7730010) -> 
	#effect_data{
		bid = 7730010
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7730020], 1000}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(7730011) -> 
	#effect_data{
		bid = 7730011
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730012) -> 
	#effect_data{
		bid = 7730012
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730013) -> 
	#effect_data{
		bid = 7730013
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730014) -> 
	#effect_data{
		bid = 7730014
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730015) -> 
	#effect_data{
		bid = 7730015
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730016) -> 
	#effect_data{
		bid = 7730016
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730017) -> 
	#effect_data{
		bid = 7730017
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730018) -> 
	#effect_data{
		bid = 7730018
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730019) -> 
	#effect_data{
		bid = 7730019
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7730020) -> 
	#effect_data{
		bid = 7730020
		,group = 77300
		,target_type = targets_be_crit
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_target_attr,[{hp_max,80}]},{max_hurt,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740001) -> 
	#effect_data{
		bid = 7740001
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12750]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740002) -> 
	#effect_data{
		bid = 7740002
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12751]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740003) -> 
	#effect_data{
		bid = 7740003
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12752]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740004) -> 
	#effect_data{
		bid = 7740004
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12753]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740005) -> 
	#effect_data{
		bid = 7740005
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12754]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740006) -> 
	#effect_data{
		bid = 7740006
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12755]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740007) -> 
	#effect_data{
		bid = 7740007
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12756]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740008) -> 
	#effect_data{
		bid = 7740008
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12757]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740009) -> 
	#effect_data{
		bid = 7740009
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12758]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7740010) -> 
	#effect_data{
		bid = 7740010
		,group = 77400
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12759]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750001) -> 
	#effect_data{
		bid = 7750001
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750002) -> 
	#effect_data{
		bid = 7750002
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750003) -> 
	#effect_data{
		bid = 7750003
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750004) -> 
	#effect_data{
		bid = 7750004
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750005) -> 
	#effect_data{
		bid = 7750005
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750006) -> 
	#effect_data{
		bid = 7750006
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750007) -> 
	#effect_data{
		bid = 7750007
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750008) -> 
	#effect_data{
		bid = 7750008
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 210}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750009) -> 
	#effect_data{
		bid = 7750009
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 230}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7750010) -> 
	#effect_data{
		bid = 7750010
		,group = 77500
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7500001) -> 
	#effect_data{
		bid = 7500001
		,group = 75000
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500},{cure_per, 500}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(7500002) -> 
	#effect_data{
		bid = 7500002
		,group = 75000
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500},{cure_per, 500}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(7500003) -> 
	#effect_data{
		bid = 7500003
		,group = 75000
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500},{cure_per, 500}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(7500008) -> 
	#effect_data{
		bid = 7500008
		,group = 75002
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500},{control_per, 500}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(7501001) -> 
	#effect_data{
		bid = 7501001
		,group = 75010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37020]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7501002) -> 
	#effect_data{
		bid = 7501002
		,group = 75010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37021]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7501003) -> 
	#effect_data{
		bid = 7501003
		,group = 75010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37022]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7502001) -> 
	#effect_data{
		bid = 7502001
		,group = 75020
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500},{def_dizzy,1},{control_per, 500}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(7502002) -> 
	#effect_data{
		bid = 7502002
		,group = 75020
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500},{def_dizzy,1},{control_per, 500}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(7502003) -> 
	#effect_data{
		bid = 7502003
		,group = 75020
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500},{def_dizzy,1},{control_per, 500}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(7502009) -> 
	#effect_data{
		bid = 7502009
		,group = 75021
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500},{def_dizzy,1},{control_per, 500}]
		,base_hit = 2000
		,hit_type = normal_hit
	};
get_effect(7503001) -> 
	#effect_data{
		bid = 7503001
		,group = 75030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [31100]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7503002) -> 
	#effect_data{
		bid = 7503002
		,group = 75030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [31100]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7503003) -> 
	#effect_data{
		bid = 7503003
		,group = 75030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [31100]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7504001) -> 
	#effect_data{
		bid = 7504001
		,group = 75040
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7504002) -> 
	#effect_data{
		bid = 7504002
		,group = 75040
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7504003) -> 
	#effect_data{
		bid = 7504003
		,group = 75040
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7505001) -> 
	#effect_data{
		bid = 7505001
		,group = 75050
		,target_type = ally_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, negative}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("净化")
	};
get_effect(7505002) -> 
	#effect_data{
		bid = 7505002
		,group = 75050
		,target_type = ally_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, negative}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("净化")
	};
get_effect(7505003) -> 
	#effect_data{
		bid = 7505003
		,group = 75050
		,target_type = ally_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, negative}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 400
		,hit_type = normal_hit
		,effect_desc = ?T("净化")
	};
get_effect(7506001) -> 
	#effect_data{
		bid = 7506001
		,group = 75060
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31120]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7506002) -> 
	#effect_data{
		bid = 7506002
		,group = 75060
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31121]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7506003) -> 
	#effect_data{
		bid = 7506003
		,group = 75060
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31122]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7507001) -> 
	#effect_data{
		bid = 7507001
		,group = 75070
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32052]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7507002) -> 
	#effect_data{
		bid = 7507002
		,group = 75070
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32052]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7507003) -> 
	#effect_data{
		bid = 7507003
		,group = 75070
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32052]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(7508001) -> 
	#effect_data{
		bid = 7508001
		,group = 75080
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31030]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7508002) -> 
	#effect_data{
		bid = 7508002
		,group = 75080
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31031]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7508003) -> 
	#effect_data{
		bid = 7508003
		,group = 75080
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31032]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7509001) -> 
	#effect_data{
		bid = 7509001
		,group = 75090
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31091]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7509002) -> 
	#effect_data{
		bid = 7509002
		,group = 75090
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31092]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7509003) -> 
	#effect_data{
		bid = 7509003
		,group = 75090
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31093]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7509011) -> 
	#effect_data{
		bid = 7509011
		,group = 75090
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 50}]
		,base_hit = 250
		,hit_type = normal_hit
		,effect_desc = ?T("伤害反弹")
	};
get_effect(7509012) -> 
	#effect_data{
		bid = 7509012
		,group = 75090
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 50}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(7509013) -> 
	#effect_data{
		bid = 7509013
		,group = 75090
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 50}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(7510001) -> 
	#effect_data{
		bid = 7510001
		,group = 75100
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{cure,200}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(7510002) -> 
	#effect_data{
		bid = 7510002
		,group = 75100
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{cure,250}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(7510003) -> 
	#effect_data{
		bid = 7510003
		,group = 75100
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{cure,300}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(7511001) -> 
	#effect_data{
		bid = 7511001
		,group = 75110
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7511011], 500},{[7511021], 500}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(7511002) -> 
	#effect_data{
		bid = 7511002
		,group = 75110
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7510011], 500},{[7510021], 500}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(7511003) -> 
	#effect_data{
		bid = 7511003
		,group = 75110
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[7510011], 500},{[7510021], 500}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(7511011) -> 
	#effect_data{
		bid = 7511011
		,group = 75110
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 1},{max_trigger_count, 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(7511021) -> 
	#effect_data{
		bid = 7511021
		,group = 75110
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [33060]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8000101) -> 
	#effect_data{
		bid = 8000101
		,group = 80001
		,target_type = enemy_and_random
		,target_num = 0
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per,'>',700}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8000201) -> 
	#effect_data{
		bid = 8000201
		,group = 80002
		,target_type = self
		,target_num = 1
		,effect_type = change_distance
		,hurt_type = physical
		,effect_param = [{max, 1000}]
		,base_hit = 170
		,hit_type = normal_hit
		,effect_desc = ?T("获得回合")
	};
get_effect(8000301) -> 
	#effect_data{
		bid = 8000301
		,group = 80003
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per,50},{res,10}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("免伤提高")
	};
get_effect(8000401) -> 
	#effect_data{
		bid = 8000401
		,group = 80004
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8000501) -> 
	#effect_data{
		bid = 8000501
		,group = 80005
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31091]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("伤害反弹")
	};
get_effect(8000601) -> 
	#effect_data{
		bid = 8000601
		,group = 80006
		,target_type = ally_and_random
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31121]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8000701) -> 
	#effect_data{
		bid = 8000701
		,group = 80007
		,target_type = targets_be_crit
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per_min, 220},{per_max,660}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8000901) -> 
	#effect_data{
		bid = 8000901
		,group = 80009
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [33001]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = effect_hit
	};
get_effect(8001001) -> 
	#effect_data{
		bid = 8001001
		,group = 80010
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{cure, 300}]
		,base_hit = 500
		,hit_type = normal_hit
		,effect_desc = ?T("治疗提升")
	};
get_effect(8001101) -> 
	#effect_data{
		bid = 8001101
		,group = 80011
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8001201) -> 
	#effect_data{
		bid = 8001201
		,group = 80012
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 600}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(8001301) -> 
	#effect_data{
		bid = 8001301
		,group = 80013
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 0}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(8001401) -> 
	#effect_data{
		bid = 8001401
		,group = 80014
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8001501) -> 
	#effect_data{
		bid = 8001501
		,group = 80015
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = spells
		,effect_param = [{per,500}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8100310) -> 
	#effect_data{
		bid = 8100310
		,group = 81003
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500}]
		,base_hit = 100
		,hit_type = normal_hit
	};
get_effect(8100410) -> 
	#effect_data{
		bid = 8100410
		,group = 81004
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{per_min, 900},{per_max,1100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8100510) -> 
	#effect_data{
		bid = 8100510
		,group = 81005
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 600}]
		,base_hit = 100
		,hit_type = normal_hit
	};
get_effect(8100610) -> 
	#effect_data{
		bid = 8100610
		,group = 81006
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [34011]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8100810) -> 
	#effect_data{
		bid = 8100810
		,group = 80908
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 1}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("神迹")
	};
get_effect(8101010) -> 
	#effect_data{
		bid = 8101010
		,group = 81010
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8101110) -> 
	#effect_data{
		bid = 8101110
		,group = 81011
		,target_type = targets_be_crit
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per_min, 100},{per_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8101210) -> 
	#effect_data{
		bid = 8101210
		,group = 81012
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31123]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8101310) -> 
	#effect_data{
		bid = 8101310
		,group = 81013
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31111]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8101410) -> 
	#effect_data{
		bid = 8101410
		,group = 81014
		,target_type = min_hp_except_self_in_last
		,target_num = 1
		,effect_type = aid_ally
		,hurt_type = physical
		,effect_param = [{hurt_dec, 500},{self_hurt, 600}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8110310) -> 
	#effect_data{
		bid = 8110310
		,group = 81103
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(8110410) -> 
	#effect_data{
		bid = 8110410
		,group = 81104
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{per_min, 900},{per_max,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8110510) -> 
	#effect_data{
		bid = 8110510
		,group = 81105
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 600}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(8110610) -> 
	#effect_data{
		bid = 8110610
		,group = 81106
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [34012]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8110810) -> 
	#effect_data{
		bid = 8110810
		,group = 81008
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("神迹")
	};
get_effect(8111010) -> 
	#effect_data{
		bid = 8111010
		,group = 81110
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8111110) -> 
	#effect_data{
		bid = 8111110
		,group = 81111
		,target_type = targets_be_crit
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per_min, 150},{per_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8111210) -> 
	#effect_data{
		bid = 8111210
		,group = 81112
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31123]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8111310) -> 
	#effect_data{
		bid = 8111310
		,group = 81113
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8111410) -> 
	#effect_data{
		bid = 8111410
		,group = 81114
		,target_type = min_hp_except_self_in_last
		,target_num = 1
		,effect_type = aid_ally
		,hurt_type = physical
		,effect_param = [{hurt_dec, 500},{self_hurt, 400}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8120310) -> 
	#effect_data{
		bid = 8120310
		,group = 81203
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8120410) -> 
	#effect_data{
		bid = 8120410
		,group = 81204
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{per_min, 900},{per_max,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8120510) -> 
	#effect_data{
		bid = 8120510
		,group = 81205
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 600}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8120610) -> 
	#effect_data{
		bid = 8120610
		,group = 81206
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [34010]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8120810) -> 
	#effect_data{
		bid = 8120810
		,group = 81108
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("神迹")
	};
get_effect(8121010) -> 
	#effect_data{
		bid = 8121010
		,group = 81210
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8121110) -> 
	#effect_data{
		bid = 8121110
		,group = 81211
		,target_type = targets_be_crit
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per_min, 200},{per_max,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8121210) -> 
	#effect_data{
		bid = 8121210
		,group = 81212
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31123]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8121310) -> 
	#effect_data{
		bid = 8121310
		,group = 81213
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31113]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8121410) -> 
	#effect_data{
		bid = 8121410
		,group = 81214
		,target_type = min_hp_except_self_in_last
		,target_num = 1
		,effect_type = aid_ally
		,hurt_type = physical
		,effect_param = [{hurt_dec, 500},{self_hurt, 200}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8350001) -> 
	#effect_data{
		bid = 8350001
		,group = 83500
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37000]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("刚毅")
	};
get_effect(8350002) -> 
	#effect_data{
		bid = 8350002
		,group = 83500
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37001]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级刚毅")
	};
get_effect(8350003) -> 
	#effect_data{
		bid = 8350003
		,group = 83500
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37002]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级刚毅")
	};
get_effect(8350101) -> 
	#effect_data{
		bid = 8350101
		,group = 83501
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37010]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("圣盾")
	};
get_effect(8350102) -> 
	#effect_data{
		bid = 8350102
		,group = 83501
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37011]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级圣盾")
	};
get_effect(8350103) -> 
	#effect_data{
		bid = 8350103
		,group = 83501
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37012]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级圣盾")
	};
get_effect(8350201) -> 
	#effect_data{
		bid = 8350201
		,group = 83502
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{reduce_hurt,300}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8350202) -> 
	#effect_data{
		bid = 8350202
		,group = 83502
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{reduce_hurt,400}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8350203) -> 
	#effect_data{
		bid = 8350203
		,group = 83502
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{reduce_hurt,500}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(8350401) -> 
	#effect_data{
		bid = 8350401
		,group = 83504
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3],all}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("神迹")
	};
get_effect(8350402) -> 
	#effect_data{
		bid = 8350402
		,group = 83504
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3],all}]
		,base_hit = 250
		,hit_type = normal_hit
		,effect_desc = ?T("中级神迹")
	};
get_effect(8350403) -> 
	#effect_data{
		bid = 8350403
		,group = 83504
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3],all}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("高级神迹")
	};
get_effect(8350501) -> 
	#effect_data{
		bid = 8350501
		,group = 83505
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500}]
		,base_hit = 100
		,hit_type = normal_hit
		,effect_desc = ?T("连击")
	};
get_effect(8350502) -> 
	#effect_data{
		bid = 8350502
		,group = 83505
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500}]
		,base_hit = 150
		,hit_type = normal_hit
		,effect_desc = ?T("中级连击")
	};
get_effect(8350503) -> 
	#effect_data{
		bid = 8350503
		,group = 83505
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = continue_attack
		,hurt_type = physical
		,effect_param = [{per,500}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("高级连击")
	};
get_effect(8350601) -> 
	#effect_data{
		bid = 8350601
		,group = 83506
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,300},{desc_target, target}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("穿甲")
	};
get_effect(8350602) -> 
	#effect_data{
		bid = 8350602
		,group = 83506
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,400},{desc_target, target}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("中级穿甲")
	};
get_effect(8350603) -> 
	#effect_data{
		bid = 8350603
		,group = 83506
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,500},{desc_target, target}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("高级穿甲")
	};
get_effect(8350701) -> 
	#effect_data{
		bid = 8350701
		,group = 83507
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37030]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("隐身")
	};
get_effect(8350702) -> 
	#effect_data{
		bid = 8350702
		,group = 83507
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37031]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("隐身")
	};
get_effect(8350703) -> 
	#effect_data{
		bid = 8350703
		,group = 83507
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37032]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("隐身")
	};
get_effect(8350801) -> 
	#effect_data{
		bid = 8350801
		,group = 83508
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37040]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8350901) -> 
	#effect_data{
		bid = 8350901
		,group = 83509
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{bid,3703}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8351001) -> 
	#effect_data{
		bid = 8351001
		,group = 83510
		,target_type = last_target
		,target_num = 1
		,effect_type = dark_hurt
		,hurt_type = physical
		,effect_param = [{per,100},{max_per, 50},{max,500}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("暗伤")
	};
get_effect(8351002) -> 
	#effect_data{
		bid = 8351002
		,group = 83510
		,target_type = last_target
		,target_num = 1
		,effect_type = dark_hurt
		,hurt_type = physical
		,effect_param = [{per,100},{max_per, 50},{max,500}]
		,base_hit = 400
		,hit_type = normal_hit
		,effect_desc = ?T("中级暗伤")
	};
get_effect(8351003) -> 
	#effect_data{
		bid = 8351003
		,group = 83510
		,target_type = last_target
		,target_num = 1
		,effect_type = dark_hurt
		,hurt_type = physical
		,effect_param = [{per,100},{max_per, 50},{max,500}]
		,base_hit = 500
		,hit_type = normal_hit
		,effect_desc = ?T("高级暗伤")
	};
get_effect(8351101) -> 
	#effect_data{
		bid = 8351101
		,group = 83511
		,target_type = last_target
		,target_num = 1
		,effect_type = clear_dark_hurt
		,hurt_type = spells
		,effect_param = [{per,100}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("疗愈")
	};
get_effect(8351102) -> 
	#effect_data{
		bid = 8351102
		,group = 83511
		,target_type = last_target
		,target_num = 1
		,effect_type = clear_dark_hurt
		,hurt_type = spells
		,effect_param = [{per,100}]
		,base_hit = 250
		,hit_type = normal_hit
		,effect_desc = ?T("中级疗愈")
	};
get_effect(8351103) -> 
	#effect_data{
		bid = 8351103
		,group = 83511
		,target_type = last_target
		,target_num = 1
		,effect_type = clear_dark_hurt
		,hurt_type = spells
		,effect_param = [{per,100}]
		,base_hit = 300
		,hit_type = normal_hit
		,effect_desc = ?T("高级疗愈")
	};
get_effect(8351201) -> 
	#effect_data{
		bid = 8351201
		,group = 83512
		,target_type = self
		,target_num = 1
		,condition = when_be_hurt_more_than
		,condition_param = 150
		,effect_type = change_distance
		,hurt_type = spells
		,effect_param = [{max,50}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("蓄势")
	};
get_effect(8351202) -> 
	#effect_data{
		bid = 8351202
		,group = 83512
		,target_type = self
		,target_num = 1
		,condition = when_be_hurt_more_than
		,condition_param = 100
		,effect_type = change_distance
		,hurt_type = spells
		,effect_param = [{max,50}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级蓄势")
	};
get_effect(8351203) -> 
	#effect_data{
		bid = 8351203
		,group = 83512
		,target_type = self
		,target_num = 1
		,condition = when_be_hurt_more_than
		,condition_param = 100
		,effect_type = change_distance
		,hurt_type = spells
		,effect_param = [{max,100}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级蓄势")
	};
get_effect(8351301) -> 
	#effect_data{
		bid = 8351301
		,group = 83513
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[32170]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("禁制")
	};
get_effect(8351302) -> 
	#effect_data{
		bid = 8351302
		,group = 83513
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[32170]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("中级禁制")
	};
get_effect(8351303) -> 
	#effect_data{
		bid = 8351303
		,group = 83513
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[32170]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("高级禁制")
	};
get_effect(8351401) -> 
	#effect_data{
		bid = 8351401
		,group = 83514
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83502}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("扰咒")
	};
get_effect(8351402) -> 
	#effect_data{
		bid = 8351402
		,group = 83514
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83502}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级扰咒")
	};
get_effect(8351403) -> 
	#effect_data{
		bid = 8351403
		,group = 83514
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83502}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级扰咒")
	};
get_effect(8351501) -> 
	#effect_data{
		bid = 8351501
		,group = 83515
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83500}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("破壁")
	};
get_effect(8351502) -> 
	#effect_data{
		bid = 8351502
		,group = 83515
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83500}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级破壁")
	};
get_effect(8351503) -> 
	#effect_data{
		bid = 8351503
		,group = 83515
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83500}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级破壁")
	};
get_effect(8351601) -> 
	#effect_data{
		bid = 8351601
		,group = 83516
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83501}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("穿刺")
	};
get_effect(8351602) -> 
	#effect_data{
		bid = 8351602
		,group = 83516
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83501}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级穿刺")
	};
get_effect(8351603) -> 
	#effect_data{
		bid = 8351603
		,group = 83516
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83501}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级穿刺")
	};
get_effect(8351701) -> 
	#effect_data{
		bid = 8351701
		,group = 83517
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83503}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("狂暴")
	};
get_effect(8351702) -> 
	#effect_data{
		bid = 8351702
		,group = 83517
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83503}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级狂暴")
	};
get_effect(8351703) -> 
	#effect_data{
		bid = 8351703
		,group = 83517
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {skill,83503}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级狂暴")
	};
get_effect(8351801) -> 
	#effect_data{
		bid = 8351801
		,group = 83518
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 350
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [33000]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("重击")
	};
get_effect(8351802) -> 
	#effect_data{
		bid = 8351802
		,group = 83518
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 350
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [33000]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("中级重击")
	};
get_effect(8351803) -> 
	#effect_data{
		bid = 8351803
		,group = 83518
		,target_type = last_target
		,target_num = 1
		,condition = when_hurt_more_than
		,condition_param = 350
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [33000]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("高级重击")
	};
get_effect(8351901) -> 
	#effect_data{
		bid = 8351901
		,group = 83519
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 300}]
		,base_hit = 100
		,hit_type = normal_hit
		,effect_desc = ?T("复生")
	};
get_effect(8351902) -> 
	#effect_data{
		bid = 8351902
		,group = 83519
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 400}]
		,base_hit = 100
		,hit_type = normal_hit
		,effect_desc = ?T("中级复生")
	};
get_effect(8351903) -> 
	#effect_data{
		bid = 8351903
		,group = 83519
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 500}]
		,base_hit = 100
		,hit_type = normal_hit
		,effect_desc = ?T("高级复生")
	};
get_effect(8352001) -> 
	#effect_data{
		bid = 8352001
		,group = 83520
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37020]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("玄甲")
	};
get_effect(8352002) -> 
	#effect_data{
		bid = 8352002
		,group = 83520
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37021]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("中级玄甲")
	};
get_effect(8352003) -> 
	#effect_data{
		bid = 8352003
		,group = 83520
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37022]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("高级玄甲")
	};
get_effect(8352101) -> 
	#effect_data{
		bid = 8352101
		,group = 83521
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37050]}]
		,base_hit = 150
		,hit_type = normal_hit
		,effect_desc = ?T("冲锋")
	};
get_effect(8352102) -> 
	#effect_data{
		bid = 8352102
		,group = 83521
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37050]}]
		,base_hit = 200
		,hit_type = normal_hit
		,effect_desc = ?T("中级冲锋")
	};
get_effect(8352103) -> 
	#effect_data{
		bid = 8352103
		,group = 83521
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[37050]}]
		,base_hit = 250
		,hit_type = normal_hit
		,effect_desc = ?T("高级冲锋")
	};
get_effect(8352201) -> 
	#effect_data{
		bid = 8352201
		,group = 83522
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[33040]}]
		,base_hit = 150
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("封印")
	};
get_effect(8352202) -> 
	#effect_data{
		bid = 8352202
		,group = 83522
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[33040]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("中级封印")
	};
get_effect(8352203) -> 
	#effect_data{
		bid = 8352203
		,group = 83522
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[33040]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
		,effect_desc = ?T("高级封印")
	};
get_effect(9000101) -> 
	#effect_data{
		bid = 9000101
		,group = 90001
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1567},{buff, [33010]}]
		,base_hit = 350
		,hit_type = effect_hit
	};
get_effect(9000201) -> 
	#effect_data{
		bid = 9000201
		,group = 90002
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2123}]
		,base_hit = 500
		,hit_type = effect_hit
	};
get_effect(9000301) -> 
	#effect_data{
		bid = 9000301
		,group = 90200
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000302) -> 
	#effect_data{
		bid = 9000302
		,group = 90200
		,target_type = self
		,target_num = 1
		,effect_type = change_distance
		,hurt_type = physical
		,effect_param = [{max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("获得回合")
	};
get_effect(9000401) -> 
	#effect_data{
		bid = 9000401
		,group = 90004
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[9000402], 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000402) -> 
	#effect_data{
		bid = 9000402
		,group = 90004
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [90000]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000501) -> 
	#effect_data{
		bid = 9000501
		,group = 90005
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[9000502], 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000502) -> 
	#effect_data{
		bid = 9000502
		,group = 90005
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [90010]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000601) -> 
	#effect_data{
		bid = 9000601
		,group = 90006
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = physical
		,effect_param = [{[9000602], 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000602) -> 
	#effect_data{
		bid = 9000602
		,group = 90006
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [90020]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000701) -> 
	#effect_data{
		bid = 9000701
		,group = 90007
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [36030]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000711) -> 
	#effect_data{
		bid = 9000711
		,group = 90008
		,target_type = self
		,target_num = 1
		,effect_type = change_distance
		,hurt_type = physical
		,effect_param = [{max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000801) -> 
	#effect_data{
		bid = 9000801
		,group = 90008
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1300}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9000811) -> 
	#effect_data{
		bid = 9000811
		,group = 90008
		,target_type = enemy_and_random
		,target_num = 99
		,passive_effect = when_crit
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [32151]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9000901) -> 
	#effect_data{
		bid = 9000901
		,group = 90009
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1680},{buff, [32150]}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001001) -> 
	#effect_data{
		bid = 9001001
		,group = 90010
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,990}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001101) -> 
	#effect_data{
		bid = 9001101
		,group = 90011
		,target_type = enemy_firing_target
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1090}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001201) -> 
	#effect_data{
		bid = 9001201
		,group = 90012
		,target_type = enemy_firing_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1190}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001301) -> 
	#effect_data{
		bid = 9001301
		,group = 90013
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1155}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001302) -> 
	#effect_data{
		bid = 9001302
		,group = 90013
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1155}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001303) -> 
	#effect_data{
		bid = 9001303
		,group = 90013
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 3200}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 222}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9001304) -> 
	#effect_data{
		bid = 9001304
		,group = 90013
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 3301}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 322}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9001305) -> 
	#effect_data{
		bid = 9001305
		,group = 90013
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 3308}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 422}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9001401) -> 
	#effect_data{
		bid = 9001401
		,group = 90014
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1908},{buff, [33030]}]
		,base_hit = 780
		,hit_type = effect_hit
	};
get_effect(9001402) -> 
	#effect_data{
		bid = 9001402
		,group = 90014
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 3214}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [33030]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(9001403) -> 
	#effect_data{
		bid = 9001403
		,group = 90014
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 3200}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 222}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9001404) -> 
	#effect_data{
		bid = 9001404
		,group = 90014
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 3301}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 322}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9001405) -> 
	#effect_data{
		bid = 9001405
		,group = 90014
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 3308}
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 422}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9001501) -> 
	#effect_data{
		bid = 9001501
		,group = 90015
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 918}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001502) -> 
	#effect_data{
		bid = 9001502
		,group = 90015
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 918}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9001503) -> 
	#effect_data{
		bid = 9001503
		,group = 90015
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [32023]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,650},{3,300},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(9001601) -> 
	#effect_data{
		bid = 9001601
		,group = 90016
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2915},{target_attr, [{hp_max, 120}]},{max_hurt,10000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9001701) -> 
	#effect_data{
		bid = 9001701
		,group = 90017
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,799},{buff, [24003]}]
		,base_hit = 500
		,hit_type = effect_hit
	};
get_effect(9001801) -> 
	#effect_data{
		bid = 9001801
		,group = 90018
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9010001) -> 
	#effect_data{
		bid = 9010001
		,group = 90100
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9010101) -> 
	#effect_data{
		bid = 9010101
		,group = 90101
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 500},{buff, [24003]}]
		,base_hit = 650
		,hit_type = effect_hit
	};
get_effect(9010201) -> 
	#effect_data{
		bid = 9010201
		,group = 90102
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,500},{buff, [33030]}]
		,base_hit = 800
		,hit_type = effect_hit
	};
get_effect(9010901) -> 
	#effect_data{
		bid = 9010901
		,group = 90109
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = summon
		,hurt_type = spells
		,effect_param = [{unit,[{1,200490},{2,200491}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9010401) -> 
	#effect_data{
		bid = 9010401
		,group = 90104
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = summon
		,hurt_type = spells
		,effect_param = [{unit,[{3,200492},{4,200493}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9010501) -> 
	#effect_data{
		bid = 9010501
		,group = 90105
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,500},{buff, [33011]}]
		,base_hit = 650
		,hit_type = effect_hit
	};
get_effect(9010601) -> 
	#effect_data{
		bid = 9010601
		,group = 90106
		,target_type = ally_and_random
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [47000]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9010701) -> 
	#effect_data{
		bid = 9010701
		,group = 90107
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,626},{buff, [24003]}]
		,base_hit = 800
		,hit_type = effect_hit
	};
get_effect(9010801) -> 
	#effect_data{
		bid = 9010801
		,group = 90108
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [33030]}]
		,base_hit = 800
		,hit_type = effect_hit
	};
get_effect(9011001) -> 
	#effect_data{
		bid = 9011001
		,group = 90110
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31091]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011011) -> 
	#effect_data{
		bid = 9011011
		,group = 90110
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 50}]
		,base_hit = 250
		,hit_type = normal_hit
		,effect_desc = ?T("伤害反弹")
	};
get_effect(9011101) -> 
	#effect_data{
		bid = 9011101
		,group = 90111
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011201) -> 
	#effect_data{
		bid = 9011201
		,group = 90112
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011301) -> 
	#effect_data{
		bid = 9011301
		,group = 90113
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = summon
		,hurt_type = spells
		,effect_param = [{unit,[{1,201090}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011401) -> 
	#effect_data{
		bid = 9011401
		,group = 90114
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = summon
		,hurt_type = spells
		,effect_param = [{unit,[{2,201091},{3,201092},{4,201093}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011501) -> 
	#effect_data{
		bid = 9011501
		,group = 90115
		,target_type = ally_and_random
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [47000]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011601) -> 
	#effect_data{
		bid = 9011601
		,group = 90116
		,target_type = ally_and_random
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [50810]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011602) -> 
	#effect_data{
		bid = 9011602
		,group = 90116
		,target_type = self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [46059]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011701) -> 
	#effect_data{
		bid = 9011701
		,group = 90117
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011801) -> 
	#effect_data{
		bid = 9011801
		,group = 90118
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9011901) -> 
	#effect_data{
		bid = 9011901
		,group = 90119
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [33030]}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(9012001) -> 
	#effect_data{
		bid = 9012001
		,group = 90120
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = summon
		,hurt_type = spells
		,effect_param = [{unit,[{1,201690}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9012101) -> 
	#effect_data{
		bid = 9012101
		,group = 90121
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = summon
		,hurt_type = spells
		,effect_param = [{unit,[{2,201691},{3,201692}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9012201) -> 
	#effect_data{
		bid = 9012201
		,group = 90122
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = summon
		,hurt_type = spells
		,effect_param = [{unit,[{4,201693}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9012301) -> 
	#effect_data{
		bid = 9012301
		,group = 90123
		,target_type = ally_and_random
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [47000]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9100000) -> 
	#effect_data{
		bid = 9100000
		,group = 91000
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 1}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("不屈")
	};
get_effect(9100101) -> 
	#effect_data{
		bid = 9100101
		,group = 91001
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[9100102],[9100103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9100102) -> 
	#effect_data{
		bid = 9100102
		,group = 91001
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9100103) -> 
	#effect_data{
		bid = 9100103
		,group = 91001
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9100201) -> 
	#effect_data{
		bid = 9100201
		,group = 91002
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[9100202,9100205],[9100203,9100204]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9100202) -> 
	#effect_data{
		bid = 9100202
		,group = 91002
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 800}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9100203) -> 
	#effect_data{
		bid = 9100203
		,group = 91002
		,target_type = enemy_face_col
		,target_num = 3
		,condition = target_state
		,condition_param = {no_buff, 3320}
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9100204) -> 
	#effect_data{
		bid = 9100204
		,group = 91002
		,target_type = enemy_face_col
		,target_num = 3
		,condition = target_state
		,condition_param = {buff, 3320}
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2000}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9100205) -> 
	#effect_data{
		bid = 9100205
		,group = 91002
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[33200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9100401) -> 
	#effect_data{
		bid = 9100401
		,group = 91004
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(9010301) -> 
	#effect_data{
		bid = 9010301
		,group = 90103
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37130]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(9026001) -> 
	#effect_data{
		bid = 9026001
		,group = 90260
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [31104,31108]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3006001) -> 
	#effect_data{
		bid = 3006001
		,group = 30060
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(3006101) -> 
	#effect_data{
		bid = 3006101
		,group = 30061
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,600}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(3017001) -> 
	#effect_data{
		bid = 3017001
		,group = 30170
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3017101) -> 
	#effect_data{
		bid = 3017101
		,group = 30171
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2006001) -> 
	#effect_data{
		bid = 2006001
		,group = 20060
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(2006101) -> 
	#effect_data{
		bid = 2006101
		,group = 20061
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2000}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(8010001) -> 
	#effect_data{
		bid = 8010001
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,290}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010002) -> 
	#effect_data{
		bid = 8010002
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,769}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010003) -> 
	#effect_data{
		bid = 8010003
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1767}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010004) -> 
	#effect_data{
		bid = 8010004
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010005) -> 
	#effect_data{
		bid = 8010005
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4754}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010006) -> 
	#effect_data{
		bid = 8010006
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7907}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010007) -> 
	#effect_data{
		bid = 8010007
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,12685}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010008) -> 
	#effect_data{
		bid = 8010008
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,19012}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010009) -> 
	#effect_data{
		bid = 8010009
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,27652}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010010) -> 
	#effect_data{
		bid = 8010010
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,37872}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010011) -> 
	#effect_data{
		bid = 8010011
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,50732}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010012) -> 
	#effect_data{
		bid = 8010012
		,group = 80100
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,67136}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010101) -> 
	#effect_data{
		bid = 8010101
		,group = 80100
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21320]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8010102) -> 
	#effect_data{
		bid = 8010102
		,group = 80100
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21321]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8010103) -> 
	#effect_data{
		bid = 8010103
		,group = 80100
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21322]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8010104) -> 
	#effect_data{
		bid = 8010104
		,group = 80100
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21323]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8010105) -> 
	#effect_data{
		bid = 8010105
		,group = 80100
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21324]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8010106) -> 
	#effect_data{
		bid = 8010106
		,group = 80100
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21325]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8010107) -> 
	#effect_data{
		bid = 8010107
		,group = 80100
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21326]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8010108) -> 
	#effect_data{
		bid = 8010108
		,group = 80100
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21327]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8010109) -> 
	#effect_data{
		bid = 8010109
		,group = 80100
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21328]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8010110) -> 
	#effect_data{
		bid = 8010110
		,group = 80100
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21329]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8010111) -> 
	#effect_data{
		bid = 8010111
		,group = 80100
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21330]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8010112) -> 
	#effect_data{
		bid = 8010112
		,group = 80100
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21331]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8010210) -> 
	#effect_data{
		bid = 8010210
		,group = 80100
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010211) -> 
	#effect_data{
		bid = 8010211
		,group = 80100
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8010212) -> 
	#effect_data{
		bid = 8010212
		,group = 80100
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011001) -> 
	#effect_data{
		bid = 8011001
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,290}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011002) -> 
	#effect_data{
		bid = 8011002
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,769}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011003) -> 
	#effect_data{
		bid = 8011003
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1767}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011004) -> 
	#effect_data{
		bid = 8011004
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011005) -> 
	#effect_data{
		bid = 8011005
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4754}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011006) -> 
	#effect_data{
		bid = 8011006
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7907}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011007) -> 
	#effect_data{
		bid = 8011007
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,12685}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011008) -> 
	#effect_data{
		bid = 8011008
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,19012}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011009) -> 
	#effect_data{
		bid = 8011009
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,27652}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011010) -> 
	#effect_data{
		bid = 8011010
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,37872}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011011) -> 
	#effect_data{
		bid = 8011011
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,50732}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011012) -> 
	#effect_data{
		bid = 8011012
		,group = 80110
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,67136}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011101) -> 
	#effect_data{
		bid = 8011101
		,group = 80110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21320]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8011102) -> 
	#effect_data{
		bid = 8011102
		,group = 80110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21321]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8011103) -> 
	#effect_data{
		bid = 8011103
		,group = 80110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21322]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8011104) -> 
	#effect_data{
		bid = 8011104
		,group = 80110
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21323]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8011105) -> 
	#effect_data{
		bid = 8011105
		,group = 80110
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21324]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8011106) -> 
	#effect_data{
		bid = 8011106
		,group = 80110
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21325]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8011107) -> 
	#effect_data{
		bid = 8011107
		,group = 80110
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21326]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8011108) -> 
	#effect_data{
		bid = 8011108
		,group = 80110
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21327]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8011109) -> 
	#effect_data{
		bid = 8011109
		,group = 80110
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21328]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8011110) -> 
	#effect_data{
		bid = 8011110
		,group = 80110
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21329]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8011111) -> 
	#effect_data{
		bid = 8011111
		,group = 80110
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21330]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8011112) -> 
	#effect_data{
		bid = 8011112
		,group = 80110
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21331]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8011210) -> 
	#effect_data{
		bid = 8011210
		,group = 80110
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011211) -> 
	#effect_data{
		bid = 8011211
		,group = 80110
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8011212) -> 
	#effect_data{
		bid = 8011212
		,group = 80110
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012001) -> 
	#effect_data{
		bid = 8012001
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,290}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012002) -> 
	#effect_data{
		bid = 8012002
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,769}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012003) -> 
	#effect_data{
		bid = 8012003
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1767}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012004) -> 
	#effect_data{
		bid = 8012004
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012005) -> 
	#effect_data{
		bid = 8012005
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4754}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012006) -> 
	#effect_data{
		bid = 8012006
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7907}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012007) -> 
	#effect_data{
		bid = 8012007
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,12685}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012008) -> 
	#effect_data{
		bid = 8012008
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,19012}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012009) -> 
	#effect_data{
		bid = 8012009
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,27652}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012010) -> 
	#effect_data{
		bid = 8012010
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,37872}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012011) -> 
	#effect_data{
		bid = 8012011
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,50732}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012012) -> 
	#effect_data{
		bid = 8012012
		,group = 80120
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,67136}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012101) -> 
	#effect_data{
		bid = 8012101
		,group = 80120
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21320]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8012102) -> 
	#effect_data{
		bid = 8012102
		,group = 80120
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21321]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8012103) -> 
	#effect_data{
		bid = 8012103
		,group = 80120
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21322]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8012104) -> 
	#effect_data{
		bid = 8012104
		,group = 80120
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21323]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8012105) -> 
	#effect_data{
		bid = 8012105
		,group = 80120
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21324]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8012106) -> 
	#effect_data{
		bid = 8012106
		,group = 80120
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21325]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8012107) -> 
	#effect_data{
		bid = 8012107
		,group = 80120
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21326]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8012108) -> 
	#effect_data{
		bid = 8012108
		,group = 80120
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21327]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8012109) -> 
	#effect_data{
		bid = 8012109
		,group = 80120
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21328]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8012110) -> 
	#effect_data{
		bid = 8012110
		,group = 80120
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21329]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8012111) -> 
	#effect_data{
		bid = 8012111
		,group = 80120
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21330]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8012112) -> 
	#effect_data{
		bid = 8012112
		,group = 80120
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21331]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8012210) -> 
	#effect_data{
		bid = 8012210
		,group = 80120
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012211) -> 
	#effect_data{
		bid = 8012211
		,group = 80120
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8012212) -> 
	#effect_data{
		bid = 8012212
		,group = 80120
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013001) -> 
	#effect_data{
		bid = 8013001
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,290}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013002) -> 
	#effect_data{
		bid = 8013002
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,769}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013003) -> 
	#effect_data{
		bid = 8013003
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1767}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013004) -> 
	#effect_data{
		bid = 8013004
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013005) -> 
	#effect_data{
		bid = 8013005
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4754}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013006) -> 
	#effect_data{
		bid = 8013006
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7907}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013007) -> 
	#effect_data{
		bid = 8013007
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,12685}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013008) -> 
	#effect_data{
		bid = 8013008
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,19012}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013009) -> 
	#effect_data{
		bid = 8013009
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,27652}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013010) -> 
	#effect_data{
		bid = 8013010
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,37872}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013011) -> 
	#effect_data{
		bid = 8013011
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,50732}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013012) -> 
	#effect_data{
		bid = 8013012
		,group = 80130
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,67136}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013101) -> 
	#effect_data{
		bid = 8013101
		,group = 80130
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21320]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8013102) -> 
	#effect_data{
		bid = 8013102
		,group = 80130
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21321]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8013103) -> 
	#effect_data{
		bid = 8013103
		,group = 80130
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21322]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8013104) -> 
	#effect_data{
		bid = 8013104
		,group = 80130
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21323]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8013105) -> 
	#effect_data{
		bid = 8013105
		,group = 80130
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21324]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8013106) -> 
	#effect_data{
		bid = 8013106
		,group = 80130
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21325]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8013107) -> 
	#effect_data{
		bid = 8013107
		,group = 80130
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21326]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8013108) -> 
	#effect_data{
		bid = 8013108
		,group = 80130
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21327]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8013109) -> 
	#effect_data{
		bid = 8013109
		,group = 80130
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21328]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8013110) -> 
	#effect_data{
		bid = 8013110
		,group = 80130
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21329]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8013111) -> 
	#effect_data{
		bid = 8013111
		,group = 80130
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21330]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8013112) -> 
	#effect_data{
		bid = 8013112
		,group = 80130
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21331]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8013210) -> 
	#effect_data{
		bid = 8013210
		,group = 80130
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013211) -> 
	#effect_data{
		bid = 8013211
		,group = 80130
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8013212) -> 
	#effect_data{
		bid = 8013212
		,group = 80130
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014001) -> 
	#effect_data{
		bid = 8014001
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,290}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014002) -> 
	#effect_data{
		bid = 8014002
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,769}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014003) -> 
	#effect_data{
		bid = 8014003
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1767}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014004) -> 
	#effect_data{
		bid = 8014004
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014005) -> 
	#effect_data{
		bid = 8014005
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4754}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014006) -> 
	#effect_data{
		bid = 8014006
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7907}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014007) -> 
	#effect_data{
		bid = 8014007
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,12685}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014008) -> 
	#effect_data{
		bid = 8014008
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,19012}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014009) -> 
	#effect_data{
		bid = 8014009
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,27652}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014010) -> 
	#effect_data{
		bid = 8014010
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,37872}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014011) -> 
	#effect_data{
		bid = 8014011
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,50732}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014012) -> 
	#effect_data{
		bid = 8014012
		,group = 80140
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,67136}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014101) -> 
	#effect_data{
		bid = 8014101
		,group = 80140
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21320]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8014102) -> 
	#effect_data{
		bid = 8014102
		,group = 80140
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21321]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8014103) -> 
	#effect_data{
		bid = 8014103
		,group = 80140
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21322]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8014104) -> 
	#effect_data{
		bid = 8014104
		,group = 80140
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21323]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8014105) -> 
	#effect_data{
		bid = 8014105
		,group = 80140
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21324]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8014106) -> 
	#effect_data{
		bid = 8014106
		,group = 80140
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21325]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8014107) -> 
	#effect_data{
		bid = 8014107
		,group = 80140
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21326]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8014108) -> 
	#effect_data{
		bid = 8014108
		,group = 80140
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21327]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8014109) -> 
	#effect_data{
		bid = 8014109
		,group = 80140
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21328]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8014110) -> 
	#effect_data{
		bid = 8014110
		,group = 80140
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21329]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8014111) -> 
	#effect_data{
		bid = 8014111
		,group = 80140
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21330]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8014112) -> 
	#effect_data{
		bid = 8014112
		,group = 80140
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21331]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8014210) -> 
	#effect_data{
		bid = 8014210
		,group = 80140
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014211) -> 
	#effect_data{
		bid = 8014211
		,group = 80140
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8014212) -> 
	#effect_data{
		bid = 8014212
		,group = 80140
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020001) -> 
	#effect_data{
		bid = 8020001
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,604}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020002) -> 
	#effect_data{
		bid = 8020002
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1107}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020003) -> 
	#effect_data{
		bid = 8020003
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2155}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020004) -> 
	#effect_data{
		bid = 8020004
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3492}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020005) -> 
	#effect_data{
		bid = 8020005
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,5291}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020006) -> 
	#effect_data{
		bid = 8020006
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,8602}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020007) -> 
	#effect_data{
		bid = 8020007
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,13619}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020008) -> 
	#effect_data{
		bid = 8020008
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,20262}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020009) -> 
	#effect_data{
		bid = 8020009
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,29334}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020010) -> 
	#effect_data{
		bid = 8020010
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,40065}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020011) -> 
	#effect_data{
		bid = 8020011
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,53568}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020012) -> 
	#effect_data{
		bid = 8020012
		,group = 80200
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,70792}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020101) -> 
	#effect_data{
		bid = 8020101
		,group = 80200
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23220]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8020102) -> 
	#effect_data{
		bid = 8020102
		,group = 80200
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23221]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8020103) -> 
	#effect_data{
		bid = 8020103
		,group = 80200
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23222]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8020104) -> 
	#effect_data{
		bid = 8020104
		,group = 80200
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23223]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8020105) -> 
	#effect_data{
		bid = 8020105
		,group = 80200
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23224]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8020106) -> 
	#effect_data{
		bid = 8020106
		,group = 80200
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23225]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8020107) -> 
	#effect_data{
		bid = 8020107
		,group = 80200
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23226]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8020108) -> 
	#effect_data{
		bid = 8020108
		,group = 80200
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23227]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8020109) -> 
	#effect_data{
		bid = 8020109
		,group = 80200
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23228]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8020110) -> 
	#effect_data{
		bid = 8020110
		,group = 80200
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23229]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8020111) -> 
	#effect_data{
		bid = 8020111
		,group = 80200
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23230]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8020112) -> 
	#effect_data{
		bid = 8020112
		,group = 80200
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23231]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8020210) -> 
	#effect_data{
		bid = 8020210
		,group = 80200
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020211) -> 
	#effect_data{
		bid = 8020211
		,group = 80200
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8020212) -> 
	#effect_data{
		bid = 8020212
		,group = 80200
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021001) -> 
	#effect_data{
		bid = 8021001
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,604}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021002) -> 
	#effect_data{
		bid = 8021002
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1107}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021003) -> 
	#effect_data{
		bid = 8021003
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2155}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021004) -> 
	#effect_data{
		bid = 8021004
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3492}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021005) -> 
	#effect_data{
		bid = 8021005
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,5291}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021006) -> 
	#effect_data{
		bid = 8021006
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,8602}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021007) -> 
	#effect_data{
		bid = 8021007
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,13619}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021008) -> 
	#effect_data{
		bid = 8021008
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,20262}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021009) -> 
	#effect_data{
		bid = 8021009
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,29334}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021010) -> 
	#effect_data{
		bid = 8021010
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,40065}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021011) -> 
	#effect_data{
		bid = 8021011
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,53568}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021012) -> 
	#effect_data{
		bid = 8021012
		,group = 80210
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,70792}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021101) -> 
	#effect_data{
		bid = 8021101
		,group = 80210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23220]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8021102) -> 
	#effect_data{
		bid = 8021102
		,group = 80210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23221]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8021103) -> 
	#effect_data{
		bid = 8021103
		,group = 80210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23222]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8021104) -> 
	#effect_data{
		bid = 8021104
		,group = 80210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23223]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8021105) -> 
	#effect_data{
		bid = 8021105
		,group = 80210
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23224]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8021106) -> 
	#effect_data{
		bid = 8021106
		,group = 80210
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23225]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8021107) -> 
	#effect_data{
		bid = 8021107
		,group = 80210
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23226]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8021108) -> 
	#effect_data{
		bid = 8021108
		,group = 80210
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23227]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8021109) -> 
	#effect_data{
		bid = 8021109
		,group = 80210
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23228]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8021110) -> 
	#effect_data{
		bid = 8021110
		,group = 80210
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23229]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8021111) -> 
	#effect_data{
		bid = 8021111
		,group = 80210
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23230]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8021112) -> 
	#effect_data{
		bid = 8021112
		,group = 80210
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23231]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8021210) -> 
	#effect_data{
		bid = 8021210
		,group = 80210
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021211) -> 
	#effect_data{
		bid = 8021211
		,group = 80210
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8021212) -> 
	#effect_data{
		bid = 8021212
		,group = 80210
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022001) -> 
	#effect_data{
		bid = 8022001
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,604}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022002) -> 
	#effect_data{
		bid = 8022002
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1107}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022003) -> 
	#effect_data{
		bid = 8022003
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2155}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022004) -> 
	#effect_data{
		bid = 8022004
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3492}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022005) -> 
	#effect_data{
		bid = 8022005
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,5291}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022006) -> 
	#effect_data{
		bid = 8022006
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,8602}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022007) -> 
	#effect_data{
		bid = 8022007
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,13619}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022008) -> 
	#effect_data{
		bid = 8022008
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,20262}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022009) -> 
	#effect_data{
		bid = 8022009
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,29334}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022010) -> 
	#effect_data{
		bid = 8022010
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,40065}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022011) -> 
	#effect_data{
		bid = 8022011
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,53568}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022012) -> 
	#effect_data{
		bid = 8022012
		,group = 80220
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,70792}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022101) -> 
	#effect_data{
		bid = 8022101
		,group = 80220
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23220]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8022102) -> 
	#effect_data{
		bid = 8022102
		,group = 80220
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23221]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8022103) -> 
	#effect_data{
		bid = 8022103
		,group = 80220
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23222]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8022104) -> 
	#effect_data{
		bid = 8022104
		,group = 80220
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23223]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8022105) -> 
	#effect_data{
		bid = 8022105
		,group = 80220
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23224]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8022106) -> 
	#effect_data{
		bid = 8022106
		,group = 80220
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23225]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8022107) -> 
	#effect_data{
		bid = 8022107
		,group = 80220
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23226]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8022108) -> 
	#effect_data{
		bid = 8022108
		,group = 80220
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23227]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8022109) -> 
	#effect_data{
		bid = 8022109
		,group = 80220
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23228]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8022110) -> 
	#effect_data{
		bid = 8022110
		,group = 80220
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23229]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8022111) -> 
	#effect_data{
		bid = 8022111
		,group = 80220
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23230]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8022112) -> 
	#effect_data{
		bid = 8022112
		,group = 80220
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23231]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8022210) -> 
	#effect_data{
		bid = 8022210
		,group = 80220
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022211) -> 
	#effect_data{
		bid = 8022211
		,group = 80220
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8022212) -> 
	#effect_data{
		bid = 8022212
		,group = 80220
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023001) -> 
	#effect_data{
		bid = 8023001
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,604}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023002) -> 
	#effect_data{
		bid = 8023002
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1107}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023003) -> 
	#effect_data{
		bid = 8023003
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2155}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023004) -> 
	#effect_data{
		bid = 8023004
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3492}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023005) -> 
	#effect_data{
		bid = 8023005
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,5291}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023006) -> 
	#effect_data{
		bid = 8023006
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,8602}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023007) -> 
	#effect_data{
		bid = 8023007
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,13619}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023008) -> 
	#effect_data{
		bid = 8023008
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,20262}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023009) -> 
	#effect_data{
		bid = 8023009
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,29334}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023010) -> 
	#effect_data{
		bid = 8023010
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,40065}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023011) -> 
	#effect_data{
		bid = 8023011
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,53568}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023012) -> 
	#effect_data{
		bid = 8023012
		,group = 80230
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,70792}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023101) -> 
	#effect_data{
		bid = 8023101
		,group = 80230
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23220]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8023102) -> 
	#effect_data{
		bid = 8023102
		,group = 80230
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23221]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8023103) -> 
	#effect_data{
		bid = 8023103
		,group = 80230
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23222]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8023104) -> 
	#effect_data{
		bid = 8023104
		,group = 80230
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23223]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8023105) -> 
	#effect_data{
		bid = 8023105
		,group = 80230
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23224]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8023106) -> 
	#effect_data{
		bid = 8023106
		,group = 80230
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23225]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8023107) -> 
	#effect_data{
		bid = 8023107
		,group = 80230
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23226]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8023108) -> 
	#effect_data{
		bid = 8023108
		,group = 80230
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23227]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8023109) -> 
	#effect_data{
		bid = 8023109
		,group = 80230
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23228]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8023110) -> 
	#effect_data{
		bid = 8023110
		,group = 80230
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23229]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8023111) -> 
	#effect_data{
		bid = 8023111
		,group = 80230
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23230]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8023112) -> 
	#effect_data{
		bid = 8023112
		,group = 80230
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23231]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8023210) -> 
	#effect_data{
		bid = 8023210
		,group = 80230
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023211) -> 
	#effect_data{
		bid = 8023211
		,group = 80230
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8023212) -> 
	#effect_data{
		bid = 8023212
		,group = 80230
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024001) -> 
	#effect_data{
		bid = 8024001
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,604}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024002) -> 
	#effect_data{
		bid = 8024002
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1107}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024003) -> 
	#effect_data{
		bid = 8024003
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2155}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024004) -> 
	#effect_data{
		bid = 8024004
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3492}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024005) -> 
	#effect_data{
		bid = 8024005
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,5291}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024006) -> 
	#effect_data{
		bid = 8024006
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,8602}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024007) -> 
	#effect_data{
		bid = 8024007
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,13619}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024008) -> 
	#effect_data{
		bid = 8024008
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,20262}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024009) -> 
	#effect_data{
		bid = 8024009
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,29334}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024010) -> 
	#effect_data{
		bid = 8024010
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,40065}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024011) -> 
	#effect_data{
		bid = 8024011
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,53568}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024012) -> 
	#effect_data{
		bid = 8024012
		,group = 80240
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,70792}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024101) -> 
	#effect_data{
		bid = 8024101
		,group = 80240
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23220]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8024102) -> 
	#effect_data{
		bid = 8024102
		,group = 80240
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23221]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8024103) -> 
	#effect_data{
		bid = 8024103
		,group = 80240
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23222]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8024104) -> 
	#effect_data{
		bid = 8024104
		,group = 80240
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23223]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8024105) -> 
	#effect_data{
		bid = 8024105
		,group = 80240
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23224]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8024106) -> 
	#effect_data{
		bid = 8024106
		,group = 80240
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23225]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8024107) -> 
	#effect_data{
		bid = 8024107
		,group = 80240
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23226]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8024108) -> 
	#effect_data{
		bid = 8024108
		,group = 80240
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23227]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8024109) -> 
	#effect_data{
		bid = 8024109
		,group = 80240
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23228]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8024110) -> 
	#effect_data{
		bid = 8024110
		,group = 80240
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23229]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8024111) -> 
	#effect_data{
		bid = 8024111
		,group = 80240
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23230]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8024112) -> 
	#effect_data{
		bid = 8024112
		,group = 80240
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23231]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8024210) -> 
	#effect_data{
		bid = 8024210
		,group = 80240
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024211) -> 
	#effect_data{
		bid = 8024211
		,group = 80240
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8024212) -> 
	#effect_data{
		bid = 8024212
		,group = 80240
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030001) -> 
	#effect_data{
		bid = 8030001
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,934}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030002) -> 
	#effect_data{
		bid = 8030002
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,1462}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030003) -> 
	#effect_data{
		bid = 8030003
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,2562}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030004) -> 
	#effect_data{
		bid = 8030004
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,3966}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030005) -> 
	#effect_data{
		bid = 8030005
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,5855}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030006) -> 
	#effect_data{
		bid = 8030006
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,9332}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030007) -> 
	#effect_data{
		bid = 8030007
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,14599}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030008) -> 
	#effect_data{
		bid = 8030008
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,21575}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030009) -> 
	#effect_data{
		bid = 8030009
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,31100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030010) -> 
	#effect_data{
		bid = 8030010
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,42368}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030011) -> 
	#effect_data{
		bid = 8030011
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,56546}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030012) -> 
	#effect_data{
		bid = 8030012
		,group = 80300
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,74631}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030101) -> 
	#effect_data{
		bid = 8030101
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,50},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030102) -> 
	#effect_data{
		bid = 8030102
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,55},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030103) -> 
	#effect_data{
		bid = 8030103
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,60},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030104) -> 
	#effect_data{
		bid = 8030104
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,65},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030105) -> 
	#effect_data{
		bid = 8030105
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,70},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030106) -> 
	#effect_data{
		bid = 8030106
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,75},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030107) -> 
	#effect_data{
		bid = 8030107
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,80},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030108) -> 
	#effect_data{
		bid = 8030108
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,85},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030109) -> 
	#effect_data{
		bid = 8030109
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,90},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030110) -> 
	#effect_data{
		bid = 8030110
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,95},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030111) -> 
	#effect_data{
		bid = 8030111
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,100},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030112) -> 
	#effect_data{
		bid = 8030112
		,group = 80300
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,120},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030210) -> 
	#effect_data{
		bid = 8030210
		,group = 80300
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030211) -> 
	#effect_data{
		bid = 8030211
		,group = 80300
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8030212) -> 
	#effect_data{
		bid = 8030212
		,group = 80300
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031001) -> 
	#effect_data{
		bid = 8031001
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,934}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031002) -> 
	#effect_data{
		bid = 8031002
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,1462}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031003) -> 
	#effect_data{
		bid = 8031003
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,2562}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031004) -> 
	#effect_data{
		bid = 8031004
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,3966}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031005) -> 
	#effect_data{
		bid = 8031005
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,5855}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031006) -> 
	#effect_data{
		bid = 8031006
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,9332}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031007) -> 
	#effect_data{
		bid = 8031007
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,14599}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031008) -> 
	#effect_data{
		bid = 8031008
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,21575}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031009) -> 
	#effect_data{
		bid = 8031009
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,31100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031010) -> 
	#effect_data{
		bid = 8031010
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,42368}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031011) -> 
	#effect_data{
		bid = 8031011
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,56546}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031012) -> 
	#effect_data{
		bid = 8031012
		,group = 80310
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,74631}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031101) -> 
	#effect_data{
		bid = 8031101
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,50},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031102) -> 
	#effect_data{
		bid = 8031102
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,55},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031103) -> 
	#effect_data{
		bid = 8031103
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,60},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031104) -> 
	#effect_data{
		bid = 8031104
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,65},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031105) -> 
	#effect_data{
		bid = 8031105
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,70},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031106) -> 
	#effect_data{
		bid = 8031106
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,75},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031107) -> 
	#effect_data{
		bid = 8031107
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,80},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031108) -> 
	#effect_data{
		bid = 8031108
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,85},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031109) -> 
	#effect_data{
		bid = 8031109
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,90},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031110) -> 
	#effect_data{
		bid = 8031110
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,95},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031111) -> 
	#effect_data{
		bid = 8031111
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,100},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031112) -> 
	#effect_data{
		bid = 8031112
		,group = 80310
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,120},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031210) -> 
	#effect_data{
		bid = 8031210
		,group = 80310
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031211) -> 
	#effect_data{
		bid = 8031211
		,group = 80310
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8031212) -> 
	#effect_data{
		bid = 8031212
		,group = 80310
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032001) -> 
	#effect_data{
		bid = 8032001
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,934}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032002) -> 
	#effect_data{
		bid = 8032002
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,1462}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032003) -> 
	#effect_data{
		bid = 8032003
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,2562}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032004) -> 
	#effect_data{
		bid = 8032004
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,3966}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032005) -> 
	#effect_data{
		bid = 8032005
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,5855}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032006) -> 
	#effect_data{
		bid = 8032006
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,9332}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032007) -> 
	#effect_data{
		bid = 8032007
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,14599}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032008) -> 
	#effect_data{
		bid = 8032008
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,21575}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032009) -> 
	#effect_data{
		bid = 8032009
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,31100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032010) -> 
	#effect_data{
		bid = 8032010
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,42368}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032011) -> 
	#effect_data{
		bid = 8032011
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,56546}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032012) -> 
	#effect_data{
		bid = 8032012
		,group = 80320
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,74631}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032101) -> 
	#effect_data{
		bid = 8032101
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,50},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032102) -> 
	#effect_data{
		bid = 8032102
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,55},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032103) -> 
	#effect_data{
		bid = 8032103
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,60},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032104) -> 
	#effect_data{
		bid = 8032104
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,65},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032105) -> 
	#effect_data{
		bid = 8032105
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,70},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032106) -> 
	#effect_data{
		bid = 8032106
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,75},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032107) -> 
	#effect_data{
		bid = 8032107
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,80},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032108) -> 
	#effect_data{
		bid = 8032108
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,85},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032109) -> 
	#effect_data{
		bid = 8032109
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,90},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032110) -> 
	#effect_data{
		bid = 8032110
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,95},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032111) -> 
	#effect_data{
		bid = 8032111
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,100},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032112) -> 
	#effect_data{
		bid = 8032112
		,group = 80320
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,120},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032210) -> 
	#effect_data{
		bid = 8032210
		,group = 80320
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032211) -> 
	#effect_data{
		bid = 8032211
		,group = 80320
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8032212) -> 
	#effect_data{
		bid = 8032212
		,group = 80320
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033001) -> 
	#effect_data{
		bid = 8033001
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,934}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033002) -> 
	#effect_data{
		bid = 8033002
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,1462}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033003) -> 
	#effect_data{
		bid = 8033003
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,2562}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033004) -> 
	#effect_data{
		bid = 8033004
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,3966}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033005) -> 
	#effect_data{
		bid = 8033005
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,5855}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033006) -> 
	#effect_data{
		bid = 8033006
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,9332}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033007) -> 
	#effect_data{
		bid = 8033007
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,14599}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033008) -> 
	#effect_data{
		bid = 8033008
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,21575}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033009) -> 
	#effect_data{
		bid = 8033009
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,31100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033010) -> 
	#effect_data{
		bid = 8033010
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,42368}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033011) -> 
	#effect_data{
		bid = 8033011
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,56546}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033012) -> 
	#effect_data{
		bid = 8033012
		,group = 80330
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,74631}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033101) -> 
	#effect_data{
		bid = 8033101
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,50},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033102) -> 
	#effect_data{
		bid = 8033102
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,55},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033103) -> 
	#effect_data{
		bid = 8033103
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,60},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033104) -> 
	#effect_data{
		bid = 8033104
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,65},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033105) -> 
	#effect_data{
		bid = 8033105
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,70},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033106) -> 
	#effect_data{
		bid = 8033106
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,75},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033107) -> 
	#effect_data{
		bid = 8033107
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,80},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033108) -> 
	#effect_data{
		bid = 8033108
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,85},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033109) -> 
	#effect_data{
		bid = 8033109
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,90},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033110) -> 
	#effect_data{
		bid = 8033110
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,95},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033111) -> 
	#effect_data{
		bid = 8033111
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,100},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033112) -> 
	#effect_data{
		bid = 8033112
		,group = 80330
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,120},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033210) -> 
	#effect_data{
		bid = 8033210
		,group = 80330
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033211) -> 
	#effect_data{
		bid = 8033211
		,group = 80330
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8033212) -> 
	#effect_data{
		bid = 8033212
		,group = 80330
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034001) -> 
	#effect_data{
		bid = 8034001
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,934}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034002) -> 
	#effect_data{
		bid = 8034002
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,1462}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034003) -> 
	#effect_data{
		bid = 8034003
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,2562}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034004) -> 
	#effect_data{
		bid = 8034004
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,3966}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034005) -> 
	#effect_data{
		bid = 8034005
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,5855}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034006) -> 
	#effect_data{
		bid = 8034006
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,9332}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034007) -> 
	#effect_data{
		bid = 8034007
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,14599}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034008) -> 
	#effect_data{
		bid = 8034008
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,21575}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034009) -> 
	#effect_data{
		bid = 8034009
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,31100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034010) -> 
	#effect_data{
		bid = 8034010
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,42368}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034011) -> 
	#effect_data{
		bid = 8034011
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,56546}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034012) -> 
	#effect_data{
		bid = 8034012
		,group = 80340
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{extra2,74631}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034101) -> 
	#effect_data{
		bid = 8034101
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,50},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034102) -> 
	#effect_data{
		bid = 8034102
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,55},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034103) -> 
	#effect_data{
		bid = 8034103
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,60},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034104) -> 
	#effect_data{
		bid = 8034104
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,65},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034105) -> 
	#effect_data{
		bid = 8034105
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,70},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034106) -> 
	#effect_data{
		bid = 8034106
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,75},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034107) -> 
	#effect_data{
		bid = 8034107
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,80},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034108) -> 
	#effect_data{
		bid = 8034108
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,85},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034109) -> 
	#effect_data{
		bid = 8034109
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,90},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034110) -> 
	#effect_data{
		bid = 8034110
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,95},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034111) -> 
	#effect_data{
		bid = 8034111
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,100},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034112) -> 
	#effect_data{
		bid = 8034112
		,group = 80340
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,120},{eff_play,sub_effect}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034210) -> 
	#effect_data{
		bid = 8034210
		,group = 80340
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034211) -> 
	#effect_data{
		bid = 8034211
		,group = 80340
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8034212) -> 
	#effect_data{
		bid = 8034212
		,group = 80340
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050001) -> 
	#effect_data{
		bid = 8050001
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050002) -> 
	#effect_data{
		bid = 8050002
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1835}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050003) -> 
	#effect_data{
		bid = 8050003
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050004) -> 
	#effect_data{
		bid = 8050004
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4464}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050005) -> 
	#effect_data{
		bid = 8050005
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,6447}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050006) -> 
	#effect_data{
		bid = 8050006
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10098}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050007) -> 
	#effect_data{
		bid = 8050007
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,15628}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050008) -> 
	#effect_data{
		bid = 8050008
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,22953}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050009) -> 
	#effect_data{
		bid = 8050009
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,32955}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050010) -> 
	#effect_data{
		bid = 8050010
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,44786}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050011) -> 
	#effect_data{
		bid = 8050011
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,59673}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050012) -> 
	#effect_data{
		bid = 8050012
		,group = 80400
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,78662}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050101) -> 
	#effect_data{
		bid = 8050101
		,group = 80400
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8050102) -> 
	#effect_data{
		bid = 8050102
		,group = 80400
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23503]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8050103) -> 
	#effect_data{
		bid = 8050103
		,group = 80400
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23504]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8050104) -> 
	#effect_data{
		bid = 8050104
		,group = 80400
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23505]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8050105) -> 
	#effect_data{
		bid = 8050105
		,group = 80400
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23506]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8050106) -> 
	#effect_data{
		bid = 8050106
		,group = 80400
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23507]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8050107) -> 
	#effect_data{
		bid = 8050107
		,group = 80400
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23508]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8050108) -> 
	#effect_data{
		bid = 8050108
		,group = 80400
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23509]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8050109) -> 
	#effect_data{
		bid = 8050109
		,group = 80400
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23510]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8050110) -> 
	#effect_data{
		bid = 8050110
		,group = 80400
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23511]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8050111) -> 
	#effect_data{
		bid = 8050111
		,group = 80400
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23512]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8050112) -> 
	#effect_data{
		bid = 8050112
		,group = 80400
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23513]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8050210) -> 
	#effect_data{
		bid = 8050210
		,group = 80400
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050211) -> 
	#effect_data{
		bid = 8050211
		,group = 80400
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8050212) -> 
	#effect_data{
		bid = 8050212
		,group = 80400
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051001) -> 
	#effect_data{
		bid = 8051001
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051002) -> 
	#effect_data{
		bid = 8051002
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1835}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051003) -> 
	#effect_data{
		bid = 8051003
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051004) -> 
	#effect_data{
		bid = 8051004
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4464}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051005) -> 
	#effect_data{
		bid = 8051005
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,6447}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051006) -> 
	#effect_data{
		bid = 8051006
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10098}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051007) -> 
	#effect_data{
		bid = 8051007
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,15628}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051008) -> 
	#effect_data{
		bid = 8051008
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,22953}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051009) -> 
	#effect_data{
		bid = 8051009
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,32955}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051010) -> 
	#effect_data{
		bid = 8051010
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,44786}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051011) -> 
	#effect_data{
		bid = 8051011
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,59673}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051012) -> 
	#effect_data{
		bid = 8051012
		,group = 80410
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,78662}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051101) -> 
	#effect_data{
		bid = 8051101
		,group = 80410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8051102) -> 
	#effect_data{
		bid = 8051102
		,group = 80410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23503]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8051103) -> 
	#effect_data{
		bid = 8051103
		,group = 80410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23504]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8051104) -> 
	#effect_data{
		bid = 8051104
		,group = 80410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23505]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8051105) -> 
	#effect_data{
		bid = 8051105
		,group = 80410
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23506]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8051106) -> 
	#effect_data{
		bid = 8051106
		,group = 80410
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23507]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8051107) -> 
	#effect_data{
		bid = 8051107
		,group = 80410
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23508]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8051108) -> 
	#effect_data{
		bid = 8051108
		,group = 80410
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23509]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8051109) -> 
	#effect_data{
		bid = 8051109
		,group = 80410
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23510]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8051110) -> 
	#effect_data{
		bid = 8051110
		,group = 80410
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23511]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8051111) -> 
	#effect_data{
		bid = 8051111
		,group = 80410
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23512]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8051112) -> 
	#effect_data{
		bid = 8051112
		,group = 80410
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23513]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8051210) -> 
	#effect_data{
		bid = 8051210
		,group = 80410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051211) -> 
	#effect_data{
		bid = 8051211
		,group = 80410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8051212) -> 
	#effect_data{
		bid = 8051212
		,group = 80410
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052001) -> 
	#effect_data{
		bid = 8052001
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052002) -> 
	#effect_data{
		bid = 8052002
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1835}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052003) -> 
	#effect_data{
		bid = 8052003
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052004) -> 
	#effect_data{
		bid = 8052004
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4464}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052005) -> 
	#effect_data{
		bid = 8052005
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,6447}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052006) -> 
	#effect_data{
		bid = 8052006
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10098}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052007) -> 
	#effect_data{
		bid = 8052007
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,15628}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052008) -> 
	#effect_data{
		bid = 8052008
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,22953}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052009) -> 
	#effect_data{
		bid = 8052009
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,32955}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052010) -> 
	#effect_data{
		bid = 8052010
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,44786}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052011) -> 
	#effect_data{
		bid = 8052011
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,59673}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052012) -> 
	#effect_data{
		bid = 8052012
		,group = 80420
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,78662}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052101) -> 
	#effect_data{
		bid = 8052101
		,group = 80420
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8052102) -> 
	#effect_data{
		bid = 8052102
		,group = 80420
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23503]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8052103) -> 
	#effect_data{
		bid = 8052103
		,group = 80420
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23504]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8052104) -> 
	#effect_data{
		bid = 8052104
		,group = 80420
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23505]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8052105) -> 
	#effect_data{
		bid = 8052105
		,group = 80420
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23506]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8052106) -> 
	#effect_data{
		bid = 8052106
		,group = 80420
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23507]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8052107) -> 
	#effect_data{
		bid = 8052107
		,group = 80420
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23508]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8052108) -> 
	#effect_data{
		bid = 8052108
		,group = 80420
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23509]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8052109) -> 
	#effect_data{
		bid = 8052109
		,group = 80420
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23510]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8052110) -> 
	#effect_data{
		bid = 8052110
		,group = 80420
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23511]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8052111) -> 
	#effect_data{
		bid = 8052111
		,group = 80420
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23512]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8052112) -> 
	#effect_data{
		bid = 8052112
		,group = 80420
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23513]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8052210) -> 
	#effect_data{
		bid = 8052210
		,group = 80420
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052211) -> 
	#effect_data{
		bid = 8052211
		,group = 80420
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8052212) -> 
	#effect_data{
		bid = 8052212
		,group = 80420
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053001) -> 
	#effect_data{
		bid = 8053001
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053002) -> 
	#effect_data{
		bid = 8053002
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1835}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053003) -> 
	#effect_data{
		bid = 8053003
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053004) -> 
	#effect_data{
		bid = 8053004
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4464}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053005) -> 
	#effect_data{
		bid = 8053005
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,6447}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053006) -> 
	#effect_data{
		bid = 8053006
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10098}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053007) -> 
	#effect_data{
		bid = 8053007
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,15628}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053008) -> 
	#effect_data{
		bid = 8053008
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,22953}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053009) -> 
	#effect_data{
		bid = 8053009
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,32955}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053010) -> 
	#effect_data{
		bid = 8053010
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,44786}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053011) -> 
	#effect_data{
		bid = 8053011
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,59673}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053012) -> 
	#effect_data{
		bid = 8053012
		,group = 80430
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,78662}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053101) -> 
	#effect_data{
		bid = 8053101
		,group = 80430
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8053102) -> 
	#effect_data{
		bid = 8053102
		,group = 80430
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23503]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8053103) -> 
	#effect_data{
		bid = 8053103
		,group = 80430
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23504]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8053104) -> 
	#effect_data{
		bid = 8053104
		,group = 80430
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23505]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8053105) -> 
	#effect_data{
		bid = 8053105
		,group = 80430
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23506]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8053106) -> 
	#effect_data{
		bid = 8053106
		,group = 80430
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23507]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8053107) -> 
	#effect_data{
		bid = 8053107
		,group = 80430
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23508]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8053108) -> 
	#effect_data{
		bid = 8053108
		,group = 80430
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23509]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8053109) -> 
	#effect_data{
		bid = 8053109
		,group = 80430
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23510]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8053110) -> 
	#effect_data{
		bid = 8053110
		,group = 80430
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23511]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8053111) -> 
	#effect_data{
		bid = 8053111
		,group = 80430
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23512]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8053112) -> 
	#effect_data{
		bid = 8053112
		,group = 80430
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23513]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8053210) -> 
	#effect_data{
		bid = 8053210
		,group = 80430
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053211) -> 
	#effect_data{
		bid = 8053211
		,group = 80430
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8053212) -> 
	#effect_data{
		bid = 8053212
		,group = 80430
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054001) -> 
	#effect_data{
		bid = 8054001
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054002) -> 
	#effect_data{
		bid = 8054002
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1835}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054003) -> 
	#effect_data{
		bid = 8054003
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054004) -> 
	#effect_data{
		bid = 8054004
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4464}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054005) -> 
	#effect_data{
		bid = 8054005
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,6447}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054006) -> 
	#effect_data{
		bid = 8054006
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10098}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054007) -> 
	#effect_data{
		bid = 8054007
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,15628}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054008) -> 
	#effect_data{
		bid = 8054008
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,22953}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054009) -> 
	#effect_data{
		bid = 8054009
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,32955}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054010) -> 
	#effect_data{
		bid = 8054010
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,44786}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054011) -> 
	#effect_data{
		bid = 8054011
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,59673}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054012) -> 
	#effect_data{
		bid = 8054012
		,group = 80440
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,78662}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054101) -> 
	#effect_data{
		bid = 8054101
		,group = 80440
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(8054102) -> 
	#effect_data{
		bid = 8054102
		,group = 80440
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23503]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(8054103) -> 
	#effect_data{
		bid = 8054103
		,group = 80440
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23504]}]
		,base_hit = 340
		,hit_type = normal_hit
	};
get_effect(8054104) -> 
	#effect_data{
		bid = 8054104
		,group = 80440
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23505]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(8054105) -> 
	#effect_data{
		bid = 8054105
		,group = 80440
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23506]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(8054106) -> 
	#effect_data{
		bid = 8054106
		,group = 80440
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23507]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(8054107) -> 
	#effect_data{
		bid = 8054107
		,group = 80440
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23508]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(8054108) -> 
	#effect_data{
		bid = 8054108
		,group = 80440
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23509]}]
		,base_hit = 440
		,hit_type = normal_hit
	};
get_effect(8054109) -> 
	#effect_data{
		bid = 8054109
		,group = 80440
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23510]}]
		,base_hit = 460
		,hit_type = normal_hit
	};
get_effect(8054110) -> 
	#effect_data{
		bid = 8054110
		,group = 80440
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23511]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(8054111) -> 
	#effect_data{
		bid = 8054111
		,group = 80440
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23512]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(8054112) -> 
	#effect_data{
		bid = 8054112
		,group = 80440
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[23513]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(8054210) -> 
	#effect_data{
		bid = 8054210
		,group = 80440
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054211) -> 
	#effect_data{
		bid = 8054211
		,group = 80440
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8054212) -> 
	#effect_data{
		bid = 8054212
		,group = 80440
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[21203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070001) -> 
	#effect_data{
		bid = 8070001
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1644}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070002) -> 
	#effect_data{
		bid = 8070002
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2226}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070003) -> 
	#effect_data{
		bid = 8070003
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3439}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070004) -> 
	#effect_data{
		bid = 8070004
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4987}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070005) -> 
	#effect_data{
		bid = 8070005
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7069}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070006) -> 
	#effect_data{
		bid = 8070006
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10902}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070007) -> 
	#effect_data{
		bid = 8070007
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,16709}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070008) -> 
	#effect_data{
		bid = 8070008
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,24400}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070009) -> 
	#effect_data{
		bid = 8070009
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,34902}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070010) -> 
	#effect_data{
		bid = 8070010
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,47325}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070011) -> 
	#effect_data{
		bid = 8070011
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,62956}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070012) -> 
	#effect_data{
		bid = 8070012
		,group = 80500
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,82895}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070101) -> 
	#effect_data{
		bid = 8070101
		,group = 80500
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070102) -> 
	#effect_data{
		bid = 8070102
		,group = 80500
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 120
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070103) -> 
	#effect_data{
		bid = 8070103
		,group = 80500
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 140
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070104) -> 
	#effect_data{
		bid = 8070104
		,group = 80500
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 160
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070105) -> 
	#effect_data{
		bid = 8070105
		,group = 80500
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070106) -> 
	#effect_data{
		bid = 8070106
		,group = 80500
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070107) -> 
	#effect_data{
		bid = 8070107
		,group = 80500
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 220
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070108) -> 
	#effect_data{
		bid = 8070108
		,group = 80500
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 240
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070109) -> 
	#effect_data{
		bid = 8070109
		,group = 80500
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 260
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070110) -> 
	#effect_data{
		bid = 8070110
		,group = 80500
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070111) -> 
	#effect_data{
		bid = 8070111
		,group = 80500
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070112) -> 
	#effect_data{
		bid = 8070112
		,group = 80500
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 320
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8070210) -> 
	#effect_data{
		bid = 8070210
		,group = 80500
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070211) -> 
	#effect_data{
		bid = 8070211
		,group = 80500
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8070212) -> 
	#effect_data{
		bid = 8070212
		,group = 80500
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071001) -> 
	#effect_data{
		bid = 8071001
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1644}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071002) -> 
	#effect_data{
		bid = 8071002
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2226}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071003) -> 
	#effect_data{
		bid = 8071003
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3439}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071004) -> 
	#effect_data{
		bid = 8071004
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4987}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071005) -> 
	#effect_data{
		bid = 8071005
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7069}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071006) -> 
	#effect_data{
		bid = 8071006
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10902}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071007) -> 
	#effect_data{
		bid = 8071007
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,16709}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071008) -> 
	#effect_data{
		bid = 8071008
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,24400}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071009) -> 
	#effect_data{
		bid = 8071009
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,34902}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071010) -> 
	#effect_data{
		bid = 8071010
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,47325}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071011) -> 
	#effect_data{
		bid = 8071011
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,62956}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071012) -> 
	#effect_data{
		bid = 8071012
		,group = 80510
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,82895}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071101) -> 
	#effect_data{
		bid = 8071101
		,group = 80510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071102) -> 
	#effect_data{
		bid = 8071102
		,group = 80510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 120
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071103) -> 
	#effect_data{
		bid = 8071103
		,group = 80510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 140
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071104) -> 
	#effect_data{
		bid = 8071104
		,group = 80510
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 160
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071105) -> 
	#effect_data{
		bid = 8071105
		,group = 80510
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071106) -> 
	#effect_data{
		bid = 8071106
		,group = 80510
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071107) -> 
	#effect_data{
		bid = 8071107
		,group = 80510
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 220
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071108) -> 
	#effect_data{
		bid = 8071108
		,group = 80510
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 240
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071109) -> 
	#effect_data{
		bid = 8071109
		,group = 80510
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 260
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071110) -> 
	#effect_data{
		bid = 8071110
		,group = 80510
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071111) -> 
	#effect_data{
		bid = 8071111
		,group = 80510
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071112) -> 
	#effect_data{
		bid = 8071112
		,group = 80510
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 320
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8071210) -> 
	#effect_data{
		bid = 8071210
		,group = 80510
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071211) -> 
	#effect_data{
		bid = 8071211
		,group = 80510
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8071212) -> 
	#effect_data{
		bid = 8071212
		,group = 80510
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072001) -> 
	#effect_data{
		bid = 8072001
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1644}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072002) -> 
	#effect_data{
		bid = 8072002
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2226}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072003) -> 
	#effect_data{
		bid = 8072003
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3439}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072004) -> 
	#effect_data{
		bid = 8072004
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4987}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072005) -> 
	#effect_data{
		bid = 8072005
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7069}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072006) -> 
	#effect_data{
		bid = 8072006
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10902}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072007) -> 
	#effect_data{
		bid = 8072007
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,16709}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072008) -> 
	#effect_data{
		bid = 8072008
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,24400}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072009) -> 
	#effect_data{
		bid = 8072009
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,34902}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072010) -> 
	#effect_data{
		bid = 8072010
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,47325}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072011) -> 
	#effect_data{
		bid = 8072011
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,62956}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072012) -> 
	#effect_data{
		bid = 8072012
		,group = 80520
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,82895}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072101) -> 
	#effect_data{
		bid = 8072101
		,group = 80520
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072102) -> 
	#effect_data{
		bid = 8072102
		,group = 80520
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 120
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072103) -> 
	#effect_data{
		bid = 8072103
		,group = 80520
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 140
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072104) -> 
	#effect_data{
		bid = 8072104
		,group = 80520
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 160
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072105) -> 
	#effect_data{
		bid = 8072105
		,group = 80520
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072106) -> 
	#effect_data{
		bid = 8072106
		,group = 80520
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072107) -> 
	#effect_data{
		bid = 8072107
		,group = 80520
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 220
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072108) -> 
	#effect_data{
		bid = 8072108
		,group = 80520
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 240
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072109) -> 
	#effect_data{
		bid = 8072109
		,group = 80520
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 260
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072110) -> 
	#effect_data{
		bid = 8072110
		,group = 80520
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072111) -> 
	#effect_data{
		bid = 8072111
		,group = 80520
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072112) -> 
	#effect_data{
		bid = 8072112
		,group = 80520
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 320
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8072210) -> 
	#effect_data{
		bid = 8072210
		,group = 80520
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072211) -> 
	#effect_data{
		bid = 8072211
		,group = 80520
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8072212) -> 
	#effect_data{
		bid = 8072212
		,group = 80520
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073001) -> 
	#effect_data{
		bid = 8073001
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1644}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073002) -> 
	#effect_data{
		bid = 8073002
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2226}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073003) -> 
	#effect_data{
		bid = 8073003
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3439}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073004) -> 
	#effect_data{
		bid = 8073004
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4987}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073005) -> 
	#effect_data{
		bid = 8073005
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7069}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073006) -> 
	#effect_data{
		bid = 8073006
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10902}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073007) -> 
	#effect_data{
		bid = 8073007
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,16709}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073008) -> 
	#effect_data{
		bid = 8073008
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,24400}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073009) -> 
	#effect_data{
		bid = 8073009
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,34902}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073010) -> 
	#effect_data{
		bid = 8073010
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,47325}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073011) -> 
	#effect_data{
		bid = 8073011
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,62956}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073012) -> 
	#effect_data{
		bid = 8073012
		,group = 80530
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,82895}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073101) -> 
	#effect_data{
		bid = 8073101
		,group = 80530
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073102) -> 
	#effect_data{
		bid = 8073102
		,group = 80530
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 120
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073103) -> 
	#effect_data{
		bid = 8073103
		,group = 80530
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 140
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073104) -> 
	#effect_data{
		bid = 8073104
		,group = 80530
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 160
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073105) -> 
	#effect_data{
		bid = 8073105
		,group = 80530
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073106) -> 
	#effect_data{
		bid = 8073106
		,group = 80530
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073107) -> 
	#effect_data{
		bid = 8073107
		,group = 80530
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 220
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073108) -> 
	#effect_data{
		bid = 8073108
		,group = 80530
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 240
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073109) -> 
	#effect_data{
		bid = 8073109
		,group = 80530
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 260
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073110) -> 
	#effect_data{
		bid = 8073110
		,group = 80530
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073111) -> 
	#effect_data{
		bid = 8073111
		,group = 80530
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073112) -> 
	#effect_data{
		bid = 8073112
		,group = 80530
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 320
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8073210) -> 
	#effect_data{
		bid = 8073210
		,group = 80530
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073211) -> 
	#effect_data{
		bid = 8073211
		,group = 80530
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8073212) -> 
	#effect_data{
		bid = 8073212
		,group = 80530
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074001) -> 
	#effect_data{
		bid = 8074001
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,1644}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074002) -> 
	#effect_data{
		bid = 8074002
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,2226}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074003) -> 
	#effect_data{
		bid = 8074003
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,3439}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074004) -> 
	#effect_data{
		bid = 8074004
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,4987}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074005) -> 
	#effect_data{
		bid = 8074005
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,7069}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074006) -> 
	#effect_data{
		bid = 8074006
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,10902}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074007) -> 
	#effect_data{
		bid = 8074007
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,16709}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074008) -> 
	#effect_data{
		bid = 8074008
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,24400}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,900},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074009) -> 
	#effect_data{
		bid = 8074009
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,34902}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074010) -> 
	#effect_data{
		bid = 8074010
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,47325}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074011) -> 
	#effect_data{
		bid = 8074011
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,62956}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074012) -> 
	#effect_data{
		bid = 8074012
		,group = 80540
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{extra2,82895}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074101) -> 
	#effect_data{
		bid = 8074101
		,group = 80540
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 100
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074102) -> 
	#effect_data{
		bid = 8074102
		,group = 80540
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 120
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074103) -> 
	#effect_data{
		bid = 8074103
		,group = 80540
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 140
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074104) -> 
	#effect_data{
		bid = 8074104
		,group = 80540
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 160
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074105) -> 
	#effect_data{
		bid = 8074105
		,group = 80540
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074106) -> 
	#effect_data{
		bid = 8074106
		,group = 80540
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074107) -> 
	#effect_data{
		bid = 8074107
		,group = 80540
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 220
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074108) -> 
	#effect_data{
		bid = 8074108
		,group = 80540
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 240
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074109) -> 
	#effect_data{
		bid = 8074109
		,group = 80540
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 260
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074110) -> 
	#effect_data{
		bid = 8074110
		,group = 80540
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074111) -> 
	#effect_data{
		bid = 8074111
		,group = 80540
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074112) -> 
	#effect_data{
		bid = 8074112
		,group = 80540
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28201]}]
		,base_hit = 320
		,extra_param = [{add_buff_target_hit,[{1,800},{2,0},{3,0},{4,0}]}]
		,hit_type = normal_hit
	};
get_effect(8074210) -> 
	#effect_data{
		bid = 8074210
		,group = 80540
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074211) -> 
	#effect_data{
		bid = 8074211
		,group = 80540
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(8074212) -> 
	#effect_data{
		bid = 8074212
		,group = 80540
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001001) -> 
	#effect_data{
		bid = 10001001
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,5}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001002) -> 
	#effect_data{
		bid = 10001002
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,10}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001003) -> 
	#effect_data{
		bid = 10001003
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,15}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001004) -> 
	#effect_data{
		bid = 10001004
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,20}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001005) -> 
	#effect_data{
		bid = 10001005
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,25}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001006) -> 
	#effect_data{
		bid = 10001006
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,30}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001007) -> 
	#effect_data{
		bid = 10001007
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,35}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001008) -> 
	#effect_data{
		bid = 10001008
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,40}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001009) -> 
	#effect_data{
		bid = 10001009
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,45}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001010) -> 
	#effect_data{
		bid = 10001010
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001011) -> 
	#effect_data{
		bid = 10001011
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,55}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001012) -> 
	#effect_data{
		bid = 10001012
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,60}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001013) -> 
	#effect_data{
		bid = 10001013
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,65}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001014) -> 
	#effect_data{
		bid = 10001014
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001015) -> 
	#effect_data{
		bid = 10001015
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,75}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001016) -> 
	#effect_data{
		bid = 10001016
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,80}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001017) -> 
	#effect_data{
		bid = 10001017
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,85}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001018) -> 
	#effect_data{
		bid = 10001018
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001019) -> 
	#effect_data{
		bid = 10001019
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,95}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001020) -> 
	#effect_data{
		bid = 10001020
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001021) -> 
	#effect_data{
		bid = 10001021
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,105}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001022) -> 
	#effect_data{
		bid = 10001022
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001023) -> 
	#effect_data{
		bid = 10001023
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,115}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001024) -> 
	#effect_data{
		bid = 10001024
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001025) -> 
	#effect_data{
		bid = 10001025
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,125}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001026) -> 
	#effect_data{
		bid = 10001026
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001027) -> 
	#effect_data{
		bid = 10001027
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,135}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001028) -> 
	#effect_data{
		bid = 10001028
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,140}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001029) -> 
	#effect_data{
		bid = 10001029
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,145}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001030) -> 
	#effect_data{
		bid = 10001030
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001031) -> 
	#effect_data{
		bid = 10001031
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,155}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001032) -> 
	#effect_data{
		bid = 10001032
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,160}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001033) -> 
	#effect_data{
		bid = 10001033
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,165}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001034) -> 
	#effect_data{
		bid = 10001034
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001035) -> 
	#effect_data{
		bid = 10001035
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,175}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001036) -> 
	#effect_data{
		bid = 10001036
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,180}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001037) -> 
	#effect_data{
		bid = 10001037
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,185}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001038) -> 
	#effect_data{
		bid = 10001038
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001039) -> 
	#effect_data{
		bid = 10001039
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,195}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10001040) -> 
	#effect_data{
		bid = 10001040
		,group = 10001
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 4}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002001) -> 
	#effect_data{
		bid = 10002001
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,5}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002002) -> 
	#effect_data{
		bid = 10002002
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,10}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002003) -> 
	#effect_data{
		bid = 10002003
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,15}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002004) -> 
	#effect_data{
		bid = 10002004
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,20}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002005) -> 
	#effect_data{
		bid = 10002005
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,25}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002006) -> 
	#effect_data{
		bid = 10002006
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,30}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002007) -> 
	#effect_data{
		bid = 10002007
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,35}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002008) -> 
	#effect_data{
		bid = 10002008
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,40}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002009) -> 
	#effect_data{
		bid = 10002009
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,45}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002010) -> 
	#effect_data{
		bid = 10002010
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002011) -> 
	#effect_data{
		bid = 10002011
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,55}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002012) -> 
	#effect_data{
		bid = 10002012
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,60}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002013) -> 
	#effect_data{
		bid = 10002013
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,65}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002014) -> 
	#effect_data{
		bid = 10002014
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002015) -> 
	#effect_data{
		bid = 10002015
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,75}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002016) -> 
	#effect_data{
		bid = 10002016
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,80}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002017) -> 
	#effect_data{
		bid = 10002017
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,85}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002018) -> 
	#effect_data{
		bid = 10002018
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,90}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002019) -> 
	#effect_data{
		bid = 10002019
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,95}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002020) -> 
	#effect_data{
		bid = 10002020
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002021) -> 
	#effect_data{
		bid = 10002021
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,105}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002022) -> 
	#effect_data{
		bid = 10002022
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002023) -> 
	#effect_data{
		bid = 10002023
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,115}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002024) -> 
	#effect_data{
		bid = 10002024
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002025) -> 
	#effect_data{
		bid = 10002025
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,125}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002026) -> 
	#effect_data{
		bid = 10002026
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002027) -> 
	#effect_data{
		bid = 10002027
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,135}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002028) -> 
	#effect_data{
		bid = 10002028
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,140}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002029) -> 
	#effect_data{
		bid = 10002029
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,145}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002030) -> 
	#effect_data{
		bid = 10002030
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002031) -> 
	#effect_data{
		bid = 10002031
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,155}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002032) -> 
	#effect_data{
		bid = 10002032
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,160}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002033) -> 
	#effect_data{
		bid = 10002033
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,165}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002034) -> 
	#effect_data{
		bid = 10002034
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002035) -> 
	#effect_data{
		bid = 10002035
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,175}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002036) -> 
	#effect_data{
		bid = 10002036
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,180}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002037) -> 
	#effect_data{
		bid = 10002037
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,185}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002038) -> 
	#effect_data{
		bid = 10002038
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002039) -> 
	#effect_data{
		bid = 10002039
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,195}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10002040) -> 
	#effect_data{
		bid = 10002040
		,group = 10002
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003001) -> 
	#effect_data{
		bid = 10003001
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 995}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003002) -> 
	#effect_data{
		bid = 10003002
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003003) -> 
	#effect_data{
		bid = 10003003
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 985}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003004) -> 
	#effect_data{
		bid = 10003004
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003005) -> 
	#effect_data{
		bid = 10003005
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 975}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003006) -> 
	#effect_data{
		bid = 10003006
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 970}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003007) -> 
	#effect_data{
		bid = 10003007
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 965}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003008) -> 
	#effect_data{
		bid = 10003008
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 960}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003009) -> 
	#effect_data{
		bid = 10003009
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 955}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003010) -> 
	#effect_data{
		bid = 10003010
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 950}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003011) -> 
	#effect_data{
		bid = 10003011
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 945}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003012) -> 
	#effect_data{
		bid = 10003012
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 940}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003013) -> 
	#effect_data{
		bid = 10003013
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 935}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003014) -> 
	#effect_data{
		bid = 10003014
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 930}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003015) -> 
	#effect_data{
		bid = 10003015
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 925}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003016) -> 
	#effect_data{
		bid = 10003016
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 920}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003017) -> 
	#effect_data{
		bid = 10003017
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 915}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003018) -> 
	#effect_data{
		bid = 10003018
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 910}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003019) -> 
	#effect_data{
		bid = 10003019
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 905}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003020) -> 
	#effect_data{
		bid = 10003020
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003021) -> 
	#effect_data{
		bid = 10003021
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 895}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003022) -> 
	#effect_data{
		bid = 10003022
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 890}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003023) -> 
	#effect_data{
		bid = 10003023
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 885}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003024) -> 
	#effect_data{
		bid = 10003024
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 880}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003025) -> 
	#effect_data{
		bid = 10003025
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 875}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003026) -> 
	#effect_data{
		bid = 10003026
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003027) -> 
	#effect_data{
		bid = 10003027
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 865}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003028) -> 
	#effect_data{
		bid = 10003028
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 860}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003029) -> 
	#effect_data{
		bid = 10003029
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 855}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003030) -> 
	#effect_data{
		bid = 10003030
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 850}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003031) -> 
	#effect_data{
		bid = 10003031
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 845}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003032) -> 
	#effect_data{
		bid = 10003032
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 840}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003033) -> 
	#effect_data{
		bid = 10003033
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 835}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003034) -> 
	#effect_data{
		bid = 10003034
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 830}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003035) -> 
	#effect_data{
		bid = 10003035
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 825}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003036) -> 
	#effect_data{
		bid = 10003036
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 820}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003037) -> 
	#effect_data{
		bid = 10003037
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 815}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003038) -> 
	#effect_data{
		bid = 10003038
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 810}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003039) -> 
	#effect_data{
		bid = 10003039
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 805}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10003040) -> 
	#effect_data{
		bid = 10003040
		,group = 10003
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004001) -> 
	#effect_data{
		bid = 10004001
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 995}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004002) -> 
	#effect_data{
		bid = 10004002
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004003) -> 
	#effect_data{
		bid = 10004003
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 985}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004004) -> 
	#effect_data{
		bid = 10004004
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004005) -> 
	#effect_data{
		bid = 10004005
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 975}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004006) -> 
	#effect_data{
		bid = 10004006
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 970}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004007) -> 
	#effect_data{
		bid = 10004007
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 965}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004008) -> 
	#effect_data{
		bid = 10004008
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 960}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004009) -> 
	#effect_data{
		bid = 10004009
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 955}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004010) -> 
	#effect_data{
		bid = 10004010
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 950}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004011) -> 
	#effect_data{
		bid = 10004011
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 945}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004012) -> 
	#effect_data{
		bid = 10004012
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 940}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004013) -> 
	#effect_data{
		bid = 10004013
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 935}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004014) -> 
	#effect_data{
		bid = 10004014
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 930}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004015) -> 
	#effect_data{
		bid = 10004015
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 925}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004016) -> 
	#effect_data{
		bid = 10004016
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 920}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004017) -> 
	#effect_data{
		bid = 10004017
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 915}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004018) -> 
	#effect_data{
		bid = 10004018
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 910}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004019) -> 
	#effect_data{
		bid = 10004019
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 905}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004020) -> 
	#effect_data{
		bid = 10004020
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004021) -> 
	#effect_data{
		bid = 10004021
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 895}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004022) -> 
	#effect_data{
		bid = 10004022
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 890}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004023) -> 
	#effect_data{
		bid = 10004023
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 885}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004024) -> 
	#effect_data{
		bid = 10004024
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 880}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004025) -> 
	#effect_data{
		bid = 10004025
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 875}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004026) -> 
	#effect_data{
		bid = 10004026
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004027) -> 
	#effect_data{
		bid = 10004027
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 865}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004028) -> 
	#effect_data{
		bid = 10004028
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 860}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004029) -> 
	#effect_data{
		bid = 10004029
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 855}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004030) -> 
	#effect_data{
		bid = 10004030
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 850}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004031) -> 
	#effect_data{
		bid = 10004031
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 845}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004032) -> 
	#effect_data{
		bid = 10004032
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 840}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004033) -> 
	#effect_data{
		bid = 10004033
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 835}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004034) -> 
	#effect_data{
		bid = 10004034
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 830}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004035) -> 
	#effect_data{
		bid = 10004035
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 825}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004036) -> 
	#effect_data{
		bid = 10004036
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 820}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004037) -> 
	#effect_data{
		bid = 10004037
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 815}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004038) -> 
	#effect_data{
		bid = 10004038
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 810}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004039) -> 
	#effect_data{
		bid = 10004039
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 805}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10004040) -> 
	#effect_data{
		bid = 10004040
		,group = 10004
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(10011001) -> 
	#effect_data{
		bid = 10011001
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1300,1300}}]
		,base_hit = 100
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10011002) -> 
	#effect_data{
		bid = 10011002
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1350,1350}}]
		,base_hit = 100
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10011003) -> 
	#effect_data{
		bid = 10011003
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1350,1350}}]
		,base_hit = 110
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10011004) -> 
	#effect_data{
		bid = 10011004
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1400,1400}}]
		,base_hit = 110
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10011005) -> 
	#effect_data{
		bid = 10011005
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1400,1400}}]
		,base_hit = 120
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10011006) -> 
	#effect_data{
		bid = 10011006
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1450,1450}}]
		,base_hit = 130
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10011007) -> 
	#effect_data{
		bid = 10011007
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1450,1450}}]
		,base_hit = 140
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10011008) -> 
	#effect_data{
		bid = 10011008
		,group = 10011
		,target_type = attack
		,target_num = 99
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{hurt_rand,{1500,1500}}]
		,base_hit = 150
		,hit_type = normal_hit
		,effect_desc = ?T("致命一击")
	};
get_effect(10012001) -> 
	#effect_data{
		bid = 10012001
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20301]}]
		,base_hit = 220
		,hit_type = normal_hit
	};
get_effect(10012002) -> 
	#effect_data{
		bid = 10012002
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20302]}]
		,base_hit = 230
		,hit_type = normal_hit
	};
get_effect(10012003) -> 
	#effect_data{
		bid = 10012003
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20303]}]
		,base_hit = 240
		,hit_type = normal_hit
	};
get_effect(10012004) -> 
	#effect_data{
		bid = 10012004
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20304]}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(10012005) -> 
	#effect_data{
		bid = 10012005
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20305]}]
		,base_hit = 260
		,hit_type = normal_hit
	};
get_effect(10012006) -> 
	#effect_data{
		bid = 10012006
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20306]}]
		,base_hit = 270
		,hit_type = normal_hit
	};
get_effect(10012007) -> 
	#effect_data{
		bid = 10012007
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20307]}]
		,base_hit = 280
		,hit_type = normal_hit
	};
get_effect(10012008) -> 
	#effect_data{
		bid = 10012008
		,group = 10012
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20308]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(10013001) -> 
	#effect_data{
		bid = 10013001
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12011]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013002) -> 
	#effect_data{
		bid = 10013002
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12012]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013003) -> 
	#effect_data{
		bid = 10013003
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12013]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013004) -> 
	#effect_data{
		bid = 10013004
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12014]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013005) -> 
	#effect_data{
		bid = 10013005
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12015]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013006) -> 
	#effect_data{
		bid = 10013006
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12016]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013007) -> 
	#effect_data{
		bid = 10013007
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12017]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013008) -> 
	#effect_data{
		bid = 10013008
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '>', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12018]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013101) -> 
	#effect_data{
		bid = 10013101
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12051]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013102) -> 
	#effect_data{
		bid = 10013102
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12052]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013103) -> 
	#effect_data{
		bid = 10013103
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12053]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013104) -> 
	#effect_data{
		bid = 10013104
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12054]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013105) -> 
	#effect_data{
		bid = 10013105
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12055]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013106) -> 
	#effect_data{
		bid = 10013106
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12056]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013107) -> 
	#effect_data{
		bid = 10013107
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12057]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10013108) -> 
	#effect_data{
		bid = 10013108
		,group = 10013
		,target_type = ally_minimal_hp
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per, '<=', 300}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12058]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨灵守护")
	};
get_effect(10014001) -> 
	#effect_data{
		bid = 10014001
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118301]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(10014002) -> 
	#effect_data{
		bid = 10014002
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118302]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(10014003) -> 
	#effect_data{
		bid = 10014003
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118303]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(10014004) -> 
	#effect_data{
		bid = 10014004
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118304]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(10014005) -> 
	#effect_data{
		bid = 10014005
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118305]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(10014006) -> 
	#effect_data{
		bid = 10014006
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118306]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(10014007) -> 
	#effect_data{
		bid = 10014007
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118307]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(10014008) -> 
	#effect_data{
		bid = 10014008
		,group = 10014
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [118308]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("天元之咏")
	};
get_effect(_)->undefined.

get_skill_id_by_group(20700, 1) -> 207001;
get_skill_id_by_group(20710, 1) -> 207101;
get_skill_id_by_group(20710, 2) -> 207102;
get_skill_id_by_group(20710, 3) -> 207103;
get_skill_id_by_group(20710, 4) -> 207104;
get_skill_id_by_group(20710, 5) -> 207105;
get_skill_id_by_group(20710, 6) -> 207106;
get_skill_id_by_group(20710, 7) -> 207107;
get_skill_id_by_group(20710, 8) -> 207108;
get_skill_id_by_group(20710, 9) -> 207109;
get_skill_id_by_group(20710, 10) -> 207110;
get_skill_id_by_group(20720, 1) -> 207201;
get_skill_id_by_group(20720, 2) -> 207202;
get_skill_id_by_group(20720, 3) -> 207203;
get_skill_id_by_group(20720, 4) -> 207204;
get_skill_id_by_group(20720, 5) -> 207205;
get_skill_id_by_group(20720, 6) -> 207206;
get_skill_id_by_group(20720, 7) -> 207207;
get_skill_id_by_group(20720, 8) -> 207208;
get_skill_id_by_group(20720, 9) -> 207209;
get_skill_id_by_group(20720, 10) -> 207210;
get_skill_id_by_group(20730, 1) -> 207301;
get_skill_id_by_group(50000, 10) -> 500001;
get_skill_id_by_group(60000, 1) -> 600001;
get_skill_id_by_group(60001, 1) -> 600011;
get_skill_id_by_group(60002, 1) -> 600021;
get_skill_id_by_group(60003, 1) -> 600031;
get_skill_id_by_group(60004, 1) -> 600041;
get_skill_id_by_group(60005, 1) -> 600051;
get_skill_id_by_group(60006, 1) -> 600061;
get_skill_id_by_group(60007, 1) -> 600071;
get_skill_id_by_group(60008, 1) -> 600081;
get_skill_id_by_group(60009, 1) -> 600091;
get_skill_id_by_group(60010, 1) -> 600101;
get_skill_id_by_group(60101, 1) -> 601001;
get_skill_id_by_group(60102, 1) -> 601002;
get_skill_id_by_group(65001, 1) -> 650011;
get_skill_id_by_group(65002, 1) -> 650021;
get_skill_id_by_group(65003, 1) -> 650031;
get_skill_id_by_group(65004, 1) -> 650041;
get_skill_id_by_group(65005, 1) -> 650051;
get_skill_id_by_group(65006, 1) -> 650061;
get_skill_id_by_group(65007, 1) -> 650071;
get_skill_id_by_group(65008, 1) -> 650081;
get_skill_id_by_group(65009, 1) -> 650091;
get_skill_id_by_group(65010, 1) -> 650101;
get_skill_id_by_group(65011, 1) -> 650111;
get_skill_id_by_group(65012, 1) -> 650121;
get_skill_id_by_group(65013, 1) -> 650131;
get_skill_id_by_group(65014, 1) -> 650141;
get_skill_id_by_group(65015, 1) -> 650151;
get_skill_id_by_group(66001, 1) -> 660011;
get_skill_id_by_group(66002, 1) -> 660021;
get_skill_id_by_group(66003, 1) -> 660031;
get_skill_id_by_group(66004, 1) -> 660041;
get_skill_id_by_group(66005, 1) -> 660051;
get_skill_id_by_group(66006, 1) -> 660061;
get_skill_id_by_group(66007, 1) -> 660071;
get_skill_id_by_group(66008, 1) -> 660081;
get_skill_id_by_group(66009, 1) -> 660091;
get_skill_id_by_group(66010, 1) -> 660101;
get_skill_id_by_group(66011, 1) -> 660111;
get_skill_id_by_group(66012, 1) -> 660121;
get_skill_id_by_group(66013, 1) -> 660131;
get_skill_id_by_group(66014, 1) -> 660141;
get_skill_id_by_group(66015, 1) -> 660151;
get_skill_id_by_group(66016, 1) -> 660161;
get_skill_id_by_group(66017, 1) -> 660171;
get_skill_id_by_group(66018, 1) -> 660181;
get_skill_id_by_group(66019, 1) -> 660191;
get_skill_id_by_group(67001, 1) -> 670011;
get_skill_id_by_group(67002, 1) -> 670021;
get_skill_id_by_group(67003, 1) -> 670031;
get_skill_id_by_group(67004, 1) -> 670041;
get_skill_id_by_group(67010, 1) -> 670101;
get_skill_id_by_group(67020, 1) -> 670201;
get_skill_id_by_group(67030, 1) -> 670301;
get_skill_id_by_group(67040, 1) -> 670401;
get_skill_id_by_group(67050, 1) -> 670501;
get_skill_id_by_group(67060, 1) -> 670601;
get_skill_id_by_group(67070, 1) -> 670701;
get_skill_id_by_group(67080, 1) -> 670801;
get_skill_id_by_group(67090, 1) -> 670901;
get_skill_id_by_group(67100, 1) -> 671001;
get_skill_id_by_group(67110, 1) -> 671101;
get_skill_id_by_group(67120, 1) -> 671201;
get_skill_id_by_group(67130, 1) -> 671301;
get_skill_id_by_group(67140, 1) -> 671401;
get_skill_id_by_group(67150, 1) -> 671501;
get_skill_id_by_group(67160, 1) -> 671601;
get_skill_id_by_group(70000, 1) -> 700001;
get_skill_id_by_group(70001, 1) -> 700011;
get_skill_id_by_group(70002, 1) -> 700021;
get_skill_id_by_group(70003, 1) -> 700031;
get_skill_id_by_group(70004, 1) -> 700041;
get_skill_id_by_group(70005, 1) -> 700051;
get_skill_id_by_group(70006, 1) -> 700061;
get_skill_id_by_group(70007, 1) -> 700071;
get_skill_id_by_group(70008, 1) -> 700081;
get_skill_id_by_group(70009, 1) -> 700091;
get_skill_id_by_group(70010, 1) -> 700101;
get_skill_id_by_group(70011, 1) -> 700111;
get_skill_id_by_group(70012, 1) -> 700121;
get_skill_id_by_group(70013, 1) -> 700131;
get_skill_id_by_group(70014, 1) -> 700141;
get_skill_id_by_group(70015, 1) -> 700151;
get_skill_id_by_group(70016, 1) -> 700161;
get_skill_id_by_group(70017, 1) -> 700171;
get_skill_id_by_group(70018, 1) -> 700181;
get_skill_id_by_group(70019, 1) -> 700191;
get_skill_id_by_group(70020, 1) -> 700201;
get_skill_id_by_group(70021, 1) -> 700211;
get_skill_id_by_group(70022, 1) -> 700221;
get_skill_id_by_group(70023, 1) -> 700231;
get_skill_id_by_group(70024, 1) -> 700241;
get_skill_id_by_group(70025, 1) -> 700251;
get_skill_id_by_group(70026, 1) -> 700261;
get_skill_id_by_group(70027, 1) -> 700271;
get_skill_id_by_group(70028, 1) -> 700281;
get_skill_id_by_group(70029, 1) -> 700291;
get_skill_id_by_group(70030, 1) -> 700301;
get_skill_id_by_group(70031, 1) -> 700311;
get_skill_id_by_group(70032, 1) -> 700321;
get_skill_id_by_group(70033, 1) -> 700331;
get_skill_id_by_group(70034, 1) -> 700341;
get_skill_id_by_group(70035, 1) -> 700351;
get_skill_id_by_group(70036, 1) -> 700361;
get_skill_id_by_group(70037, 1) -> 700371;
get_skill_id_by_group(70038, 1) -> 700381;
get_skill_id_by_group(70039, 1) -> 700391;
get_skill_id_by_group(70040, 1) -> 700401;
get_skill_id_by_group(70041, 1) -> 700411;
get_skill_id_by_group(70042, 1) -> 700421;
get_skill_id_by_group(70043, 1) -> 700431;
get_skill_id_by_group(70044, 1) -> 700441;
get_skill_id_by_group(70045, 1) -> 700451;
get_skill_id_by_group(70100, 1) -> 701001;
get_skill_id_by_group(70101, 1) -> 701011;
get_skill_id_by_group(70102, 1) -> 701021;
get_skill_id_by_group(70103, 1) -> 701031;
get_skill_id_by_group(70104, 1) -> 701041;
get_skill_id_by_group(70105, 1) -> 701051;
get_skill_id_by_group(70106, 1) -> 701061;
get_skill_id_by_group(70107, 1) -> 701071;
get_skill_id_by_group(70000, 4) -> 700002;
get_skill_id_by_group(70001, 4) -> 700012;
get_skill_id_by_group(70002, 4) -> 700022;
get_skill_id_by_group(70003, 4) -> 700032;
get_skill_id_by_group(70004, 4) -> 700042;
get_skill_id_by_group(70005, 4) -> 700052;
get_skill_id_by_group(70006, 4) -> 700062;
get_skill_id_by_group(70007, 4) -> 700072;
get_skill_id_by_group(70008, 4) -> 700082;
get_skill_id_by_group(70009, 4) -> 700092;
get_skill_id_by_group(70010, 4) -> 700102;
get_skill_id_by_group(70011, 4) -> 700112;
get_skill_id_by_group(70012, 4) -> 700122;
get_skill_id_by_group(70013, 4) -> 700132;
get_skill_id_by_group(70014, 4) -> 700142;
get_skill_id_by_group(70015, 4) -> 700152;
get_skill_id_by_group(70016, 4) -> 700162;
get_skill_id_by_group(70017, 4) -> 700172;
get_skill_id_by_group(70018, 4) -> 700182;
get_skill_id_by_group(70019, 4) -> 700192;
get_skill_id_by_group(70020, 4) -> 700202;
get_skill_id_by_group(70021, 4) -> 700212;
get_skill_id_by_group(70022, 4) -> 700222;
get_skill_id_by_group(70023, 4) -> 700232;
get_skill_id_by_group(70024, 4) -> 700242;
get_skill_id_by_group(70025, 4) -> 700252;
get_skill_id_by_group(70026, 4) -> 700262;
get_skill_id_by_group(70027, 4) -> 700272;
get_skill_id_by_group(70028, 4) -> 700282;
get_skill_id_by_group(70029, 4) -> 700292;
get_skill_id_by_group(70030, 4) -> 700302;
get_skill_id_by_group(70031, 4) -> 700312;
get_skill_id_by_group(70032, 4) -> 700322;
get_skill_id_by_group(70033, 4) -> 700332;
get_skill_id_by_group(70034, 4) -> 700342;
get_skill_id_by_group(70035, 4) -> 700352;
get_skill_id_by_group(70000, 2) -> 700003;
get_skill_id_by_group(70001, 2) -> 700013;
get_skill_id_by_group(70002, 2) -> 700023;
get_skill_id_by_group(70003, 3) -> 700033;
get_skill_id_by_group(70004, 2) -> 700043;
get_skill_id_by_group(70005, 2) -> 700053;
get_skill_id_by_group(70006, 2) -> 700063;
get_skill_id_by_group(70007, 2) -> 700073;
get_skill_id_by_group(70008, 2) -> 700083;
get_skill_id_by_group(70009, 2) -> 700093;
get_skill_id_by_group(70010, 3) -> 700103;
get_skill_id_by_group(70011, 2) -> 700113;
get_skill_id_by_group(70012, 2) -> 700123;
get_skill_id_by_group(70013, 2) -> 700133;
get_skill_id_by_group(70014, 3) -> 700143;
get_skill_id_by_group(70015, 2) -> 700153;
get_skill_id_by_group(70016, 2) -> 700163;
get_skill_id_by_group(70017, 2) -> 700173;
get_skill_id_by_group(70018, 2) -> 700183;
get_skill_id_by_group(70019, 2) -> 700193;
get_skill_id_by_group(70020, 2) -> 700203;
get_skill_id_by_group(70021, 2) -> 700213;
get_skill_id_by_group(70022, 3) -> 700223;
get_skill_id_by_group(70023, 3) -> 700233;
get_skill_id_by_group(70024, 3) -> 700243;
get_skill_id_by_group(70025, 2) -> 700253;
get_skill_id_by_group(70026, 2) -> 700263;
get_skill_id_by_group(70027, 2) -> 700273;
get_skill_id_by_group(70028, 2) -> 700283;
get_skill_id_by_group(70029, 2) -> 700293;
get_skill_id_by_group(70030, 2) -> 700303;
get_skill_id_by_group(70031, 3) -> 700313;
get_skill_id_by_group(70032, 2) -> 700323;
get_skill_id_by_group(70033, 2) -> 700333;
get_skill_id_by_group(70034, 2) -> 700343;
get_skill_id_by_group(70035, 2) -> 700353;
get_skill_id_by_group(70036, 2) -> 700363;
get_skill_id_by_group(70037, 2) -> 700373;
get_skill_id_by_group(70038, 2) -> 700383;
get_skill_id_by_group(70039, 2) -> 700393;
get_skill_id_by_group(70040, 2) -> 700403;
get_skill_id_by_group(70041, 3) -> 700413;
get_skill_id_by_group(70042, 2) -> 700423;
get_skill_id_by_group(70043, 2) -> 700433;
get_skill_id_by_group(70044, 2) -> 700443;
get_skill_id_by_group(70045, 2) -> 700453;
get_skill_id_by_group(70100, 2) -> 701003;
get_skill_id_by_group(70101, 2) -> 701013;
get_skill_id_by_group(70102, 2) -> 701023;
get_skill_id_by_group(70103, 2) -> 701033;
get_skill_id_by_group(70104, 2) -> 701043;
get_skill_id_by_group(70105, 2) -> 701053;
get_skill_id_by_group(70106, 2) -> 701063;
get_skill_id_by_group(70107, 2) -> 701073;
get_skill_id_by_group(70000, 5) -> 700004;
get_skill_id_by_group(70001, 5) -> 700014;
get_skill_id_by_group(70002, 5) -> 700024;
get_skill_id_by_group(70003, 5) -> 700034;
get_skill_id_by_group(70004, 5) -> 700044;
get_skill_id_by_group(70005, 5) -> 700054;
get_skill_id_by_group(70006, 5) -> 700064;
get_skill_id_by_group(70007, 5) -> 700074;
get_skill_id_by_group(70008, 5) -> 700084;
get_skill_id_by_group(70009, 5) -> 700094;
get_skill_id_by_group(70010, 5) -> 700104;
get_skill_id_by_group(70011, 5) -> 700114;
get_skill_id_by_group(70012, 5) -> 700124;
get_skill_id_by_group(70013, 5) -> 700134;
get_skill_id_by_group(70014, 5) -> 700144;
get_skill_id_by_group(70015, 5) -> 700154;
get_skill_id_by_group(70016, 5) -> 700164;
get_skill_id_by_group(70017, 5) -> 700174;
get_skill_id_by_group(70018, 5) -> 700184;
get_skill_id_by_group(70019, 5) -> 700194;
get_skill_id_by_group(70020, 5) -> 700204;
get_skill_id_by_group(70021, 5) -> 700214;
get_skill_id_by_group(70022, 5) -> 700224;
get_skill_id_by_group(70023, 5) -> 700234;
get_skill_id_by_group(70024, 5) -> 700244;
get_skill_id_by_group(70025, 5) -> 700254;
get_skill_id_by_group(70026, 5) -> 700264;
get_skill_id_by_group(70027, 5) -> 700274;
get_skill_id_by_group(70028, 5) -> 700284;
get_skill_id_by_group(70029, 5) -> 700294;
get_skill_id_by_group(70030, 5) -> 700304;
get_skill_id_by_group(70031, 5) -> 700314;
get_skill_id_by_group(70032, 5) -> 700324;
get_skill_id_by_group(70033, 5) -> 700334;
get_skill_id_by_group(70034, 5) -> 700344;
get_skill_id_by_group(70035, 5) -> 700354;
get_skill_id_by_group(70000, 3) -> 700005;
get_skill_id_by_group(70001, 3) -> 700015;
get_skill_id_by_group(70002, 3) -> 700025;
get_skill_id_by_group(70003, 5) -> 700035;
get_skill_id_by_group(70004, 3) -> 700045;
get_skill_id_by_group(70005, 3) -> 700055;
get_skill_id_by_group(70006, 3) -> 700065;
get_skill_id_by_group(70007, 3) -> 700075;
get_skill_id_by_group(70008, 3) -> 700085;
get_skill_id_by_group(70009, 3) -> 700095;
get_skill_id_by_group(70010, 5) -> 700105;
get_skill_id_by_group(70011, 3) -> 700115;
get_skill_id_by_group(70012, 3) -> 700125;
get_skill_id_by_group(70013, 3) -> 700135;
get_skill_id_by_group(70014, 5) -> 700145;
get_skill_id_by_group(70015, 3) -> 700155;
get_skill_id_by_group(70016, 3) -> 700165;
get_skill_id_by_group(70017, 3) -> 700175;
get_skill_id_by_group(70018, 3) -> 700185;
get_skill_id_by_group(70019, 3) -> 700195;
get_skill_id_by_group(70020, 3) -> 700205;
get_skill_id_by_group(70021, 3) -> 700215;
get_skill_id_by_group(70022, 5) -> 700225;
get_skill_id_by_group(70023, 5) -> 700235;
get_skill_id_by_group(70024, 5) -> 700245;
get_skill_id_by_group(70025, 3) -> 700255;
get_skill_id_by_group(70026, 3) -> 700265;
get_skill_id_by_group(70027, 3) -> 700275;
get_skill_id_by_group(70028, 3) -> 700285;
get_skill_id_by_group(70029, 3) -> 700295;
get_skill_id_by_group(70030, 3) -> 700305;
get_skill_id_by_group(70031, 5) -> 700315;
get_skill_id_by_group(70032, 3) -> 700325;
get_skill_id_by_group(70033, 3) -> 700335;
get_skill_id_by_group(70034, 3) -> 700345;
get_skill_id_by_group(70035, 3) -> 700355;
get_skill_id_by_group(70036, 3) -> 700365;
get_skill_id_by_group(70037, 3) -> 700375;
get_skill_id_by_group(70038, 3) -> 700385;
get_skill_id_by_group(70039, 3) -> 700395;
get_skill_id_by_group(70040, 3) -> 700405;
get_skill_id_by_group(70041, 5) -> 700415;
get_skill_id_by_group(70042, 3) -> 700425;
get_skill_id_by_group(70043, 3) -> 700435;
get_skill_id_by_group(70044, 3) -> 700445;
get_skill_id_by_group(70045, 3) -> 700455;
get_skill_id_by_group(70100, 3) -> 701005;
get_skill_id_by_group(70101, 3) -> 701015;
get_skill_id_by_group(70102, 3) -> 701025;
get_skill_id_by_group(70103, 3) -> 701035;
get_skill_id_by_group(70104, 3) -> 701045;
get_skill_id_by_group(70105, 3) -> 701055;
get_skill_id_by_group(70106, 3) -> 701065;
get_skill_id_by_group(70107, 3) -> 701075;
get_skill_id_by_group(70090, 1) -> 700901;
get_skill_id_by_group(75003, 3) -> 700219;
get_skill_id_by_group(75000, 1) -> 750000;
get_skill_id_by_group(75000, 3) -> 750001;
get_skill_id_by_group(75000, 5) -> 750002;
get_skill_id_by_group(75002, 3) -> 750008;
get_skill_id_by_group(75010, 1) -> 750100;
get_skill_id_by_group(75010, 2) -> 750101;
get_skill_id_by_group(75010, 3) -> 750102;
get_skill_id_by_group(75020, 1) -> 750200;
get_skill_id_by_group(75020, 3) -> 750201;
get_skill_id_by_group(75020, 5) -> 750202;
get_skill_id_by_group(75021, 1) -> 750209;
get_skill_id_by_group(75030, 1) -> 750300;
get_skill_id_by_group(75030, 2) -> 750301;
get_skill_id_by_group(75030, 3) -> 750302;
get_skill_id_by_group(75040, 1) -> 750400;
get_skill_id_by_group(75040, 2) -> 750401;
get_skill_id_by_group(75040, 3) -> 750402;
get_skill_id_by_group(75050, 1) -> 750500;
get_skill_id_by_group(75050, 2) -> 750501;
get_skill_id_by_group(75050, 3) -> 750502;
get_skill_id_by_group(75060, 1) -> 750600;
get_skill_id_by_group(75060, 2) -> 750601;
get_skill_id_by_group(75060, 3) -> 750602;
get_skill_id_by_group(75070, 1) -> 750700;
get_skill_id_by_group(75070, 2) -> 750701;
get_skill_id_by_group(75070, 3) -> 750702;
get_skill_id_by_group(75080, 1) -> 750800;
get_skill_id_by_group(75080, 2) -> 750801;
get_skill_id_by_group(75080, 3) -> 750802;
get_skill_id_by_group(75090, 1) -> 750900;
get_skill_id_by_group(75090, 2) -> 750901;
get_skill_id_by_group(75090, 3) -> 750902;
get_skill_id_by_group(75100, 1) -> 751000;
get_skill_id_by_group(75100, 2) -> 751001;
get_skill_id_by_group(75100, 3) -> 751002;
get_skill_id_by_group(75110, 1) -> 751100;
get_skill_id_by_group(75110, 2) -> 751101;
get_skill_id_by_group(75110, 3) -> 751102;
get_skill_id_by_group(76100, 1) -> 761001;
get_skill_id_by_group(76100, 2) -> 761002;
get_skill_id_by_group(76100, 3) -> 761003;
get_skill_id_by_group(76100, 4) -> 761004;
get_skill_id_by_group(76100, 5) -> 761005;
get_skill_id_by_group(76100, 6) -> 761006;
get_skill_id_by_group(76100, 7) -> 761007;
get_skill_id_by_group(76100, 8) -> 761008;
get_skill_id_by_group(76100, 9) -> 761009;
get_skill_id_by_group(76100, 10) -> 761010;
get_skill_id_by_group(76200, 1) -> 762001;
get_skill_id_by_group(76200, 2) -> 762002;
get_skill_id_by_group(76200, 3) -> 762003;
get_skill_id_by_group(76200, 4) -> 762004;
get_skill_id_by_group(76200, 5) -> 762005;
get_skill_id_by_group(76200, 6) -> 762006;
get_skill_id_by_group(76200, 7) -> 762007;
get_skill_id_by_group(76200, 8) -> 762008;
get_skill_id_by_group(76200, 9) -> 762009;
get_skill_id_by_group(76200, 10) -> 762010;
get_skill_id_by_group(76300, 1) -> 763001;
get_skill_id_by_group(76300, 2) -> 763002;
get_skill_id_by_group(76300, 3) -> 763003;
get_skill_id_by_group(76300, 4) -> 763004;
get_skill_id_by_group(76300, 5) -> 763005;
get_skill_id_by_group(76300, 6) -> 763006;
get_skill_id_by_group(76300, 7) -> 763007;
get_skill_id_by_group(76300, 8) -> 763008;
get_skill_id_by_group(76300, 9) -> 763009;
get_skill_id_by_group(76300, 10) -> 763010;
get_skill_id_by_group(76400, 1) -> 764001;
get_skill_id_by_group(76400, 2) -> 764002;
get_skill_id_by_group(76400, 3) -> 764003;
get_skill_id_by_group(76400, 4) -> 764004;
get_skill_id_by_group(76400, 5) -> 764005;
get_skill_id_by_group(76400, 6) -> 764006;
get_skill_id_by_group(76400, 7) -> 764007;
get_skill_id_by_group(76400, 8) -> 764008;
get_skill_id_by_group(76400, 9) -> 764009;
get_skill_id_by_group(76400, 10) -> 764010;
get_skill_id_by_group(77100, 1) -> 771001;
get_skill_id_by_group(77100, 2) -> 771002;
get_skill_id_by_group(77100, 3) -> 771003;
get_skill_id_by_group(77100, 4) -> 771004;
get_skill_id_by_group(77100, 5) -> 771005;
get_skill_id_by_group(77100, 6) -> 771006;
get_skill_id_by_group(77100, 7) -> 771007;
get_skill_id_by_group(77100, 8) -> 771008;
get_skill_id_by_group(77100, 9) -> 771009;
get_skill_id_by_group(77100, 10) -> 771010;
get_skill_id_by_group(77200, 1) -> 772001;
get_skill_id_by_group(77200, 2) -> 772002;
get_skill_id_by_group(77200, 3) -> 772003;
get_skill_id_by_group(77200, 4) -> 772004;
get_skill_id_by_group(77200, 5) -> 772005;
get_skill_id_by_group(77200, 6) -> 772006;
get_skill_id_by_group(77200, 7) -> 772007;
get_skill_id_by_group(77200, 8) -> 772008;
get_skill_id_by_group(77200, 9) -> 772009;
get_skill_id_by_group(77200, 10) -> 772010;
get_skill_id_by_group(77300, 1) -> 773001;
get_skill_id_by_group(77300, 2) -> 773002;
get_skill_id_by_group(77300, 3) -> 773003;
get_skill_id_by_group(77300, 4) -> 773004;
get_skill_id_by_group(77300, 5) -> 773005;
get_skill_id_by_group(77300, 6) -> 773006;
get_skill_id_by_group(77300, 7) -> 773007;
get_skill_id_by_group(77300, 8) -> 773008;
get_skill_id_by_group(77300, 9) -> 773009;
get_skill_id_by_group(77300, 10) -> 773010;
get_skill_id_by_group(77400, 1) -> 774001;
get_skill_id_by_group(77400, 2) -> 774002;
get_skill_id_by_group(77400, 3) -> 774003;
get_skill_id_by_group(77400, 4) -> 774004;
get_skill_id_by_group(77400, 5) -> 774005;
get_skill_id_by_group(77400, 6) -> 774006;
get_skill_id_by_group(77400, 7) -> 774007;
get_skill_id_by_group(77400, 8) -> 774008;
get_skill_id_by_group(77400, 9) -> 774009;
get_skill_id_by_group(77400, 10) -> 774010;
get_skill_id_by_group(77500, 1) -> 775001;
get_skill_id_by_group(77500, 2) -> 775002;
get_skill_id_by_group(77500, 3) -> 775003;
get_skill_id_by_group(77500, 4) -> 775004;
get_skill_id_by_group(77500, 5) -> 775005;
get_skill_id_by_group(77500, 6) -> 775006;
get_skill_id_by_group(77500, 7) -> 775007;
get_skill_id_by_group(77500, 8) -> 775008;
get_skill_id_by_group(77500, 9) -> 775009;
get_skill_id_by_group(77500, 10) -> 775010;
get_skill_id_by_group(77600, 1) -> 776001;
get_skill_id_by_group(77600, 2) -> 776002;
get_skill_id_by_group(77600, 3) -> 776003;
get_skill_id_by_group(77600, 4) -> 776004;
get_skill_id_by_group(77600, 5) -> 776005;
get_skill_id_by_group(77600, 6) -> 776006;
get_skill_id_by_group(77600, 7) -> 776007;
get_skill_id_by_group(77600, 8) -> 776008;
get_skill_id_by_group(77600, 9) -> 776009;
get_skill_id_by_group(77600, 10) -> 776010;
get_skill_id_by_group(80001, 1) -> 800011;
get_skill_id_by_group(80002, 1) -> 800021;
get_skill_id_by_group(80003, 1) -> 800031;
get_skill_id_by_group(80004, 1) -> 800041;
get_skill_id_by_group(80005, 1) -> 800051;
get_skill_id_by_group(80006, 1) -> 800061;
get_skill_id_by_group(80007, 1) -> 800071;
get_skill_id_by_group(80008, 1) -> 800081;
get_skill_id_by_group(80009, 1) -> 800091;
get_skill_id_by_group(80010, 1) -> 800101;
get_skill_id_by_group(80011, 1) -> 800111;
get_skill_id_by_group(80012, 1) -> 800121;
get_skill_id_by_group(80013, 1) -> 800131;
get_skill_id_by_group(80014, 1) -> 800141;
get_skill_id_by_group(80015, 1) -> 800151;
get_skill_id_by_group(81000, 1) -> 810001;
get_skill_id_by_group(81001, 1) -> 810011;
get_skill_id_by_group(81002, 1) -> 810021;
get_skill_id_by_group(81003, 1) -> 810031;
get_skill_id_by_group(81004, 1) -> 810041;
get_skill_id_by_group(81005, 1) -> 810051;
get_skill_id_by_group(81006, 1) -> 810061;
get_skill_id_by_group(81007, 1) -> 810071;
get_skill_id_by_group(81008, 1) -> 810081;
get_skill_id_by_group(81009, 1) -> 810091;
get_skill_id_by_group(81010, 1) -> 810101;
get_skill_id_by_group(81011, 1) -> 810111;
get_skill_id_by_group(81012, 1) -> 810121;
get_skill_id_by_group(81013, 1) -> 810131;
get_skill_id_by_group(81014, 1) -> 810141;
get_skill_id_by_group(81015, 1) -> 810151;
get_skill_id_by_group(81100, 1) -> 811002;
get_skill_id_by_group(81101, 1) -> 811012;
get_skill_id_by_group(81102, 1) -> 811022;
get_skill_id_by_group(81103, 1) -> 811032;
get_skill_id_by_group(81104, 1) -> 811042;
get_skill_id_by_group(81105, 1) -> 811052;
get_skill_id_by_group(81106, 1) -> 811062;
get_skill_id_by_group(81107, 1) -> 811072;
get_skill_id_by_group(81108, 1) -> 811082;
get_skill_id_by_group(81109, 1) -> 811092;
get_skill_id_by_group(81110, 1) -> 811102;
get_skill_id_by_group(81111, 1) -> 811112;
get_skill_id_by_group(81112, 1) -> 811122;
get_skill_id_by_group(81113, 1) -> 811132;
get_skill_id_by_group(81114, 1) -> 811142;
get_skill_id_by_group(81115, 1) -> 811152;
get_skill_id_by_group(81200, 1) -> 812003;
get_skill_id_by_group(81201, 1) -> 812013;
get_skill_id_by_group(81202, 1) -> 812023;
get_skill_id_by_group(81203, 1) -> 812033;
get_skill_id_by_group(81204, 1) -> 812043;
get_skill_id_by_group(81205, 1) -> 812053;
get_skill_id_by_group(81206, 1) -> 812063;
get_skill_id_by_group(81207, 1) -> 812073;
get_skill_id_by_group(81208, 1) -> 812083;
get_skill_id_by_group(81209, 1) -> 812093;
get_skill_id_by_group(81210, 1) -> 812103;
get_skill_id_by_group(81211, 1) -> 812113;
get_skill_id_by_group(81212, 1) -> 812123;
get_skill_id_by_group(81213, 1) -> 812133;
get_skill_id_by_group(81214, 1) -> 812143;
get_skill_id_by_group(81215, 1) -> 812153;
get_skill_id_by_group(82001, 1) -> 820010;
get_skill_id_by_group(82002, 1) -> 820020;
get_skill_id_by_group(82003, 1) -> 820030;
get_skill_id_by_group(82011, 1) -> 820110;
get_skill_id_by_group(82012, 1) -> 820120;
get_skill_id_by_group(82013, 1) -> 820130;
get_skill_id_by_group(82021, 1) -> 820210;
get_skill_id_by_group(82022, 1) -> 820220;
get_skill_id_by_group(82023, 1) -> 820230;
get_skill_id_by_group(83500, 1) -> 835001;
get_skill_id_by_group(83500, 2) -> 835002;
get_skill_id_by_group(83500, 3) -> 835003;
get_skill_id_by_group(83501, 1) -> 835011;
get_skill_id_by_group(83501, 2) -> 835012;
get_skill_id_by_group(83501, 3) -> 835013;
get_skill_id_by_group(83502, 1) -> 835021;
get_skill_id_by_group(83502, 2) -> 835022;
get_skill_id_by_group(83502, 3) -> 835023;
get_skill_id_by_group(83503, 1) -> 835031;
get_skill_id_by_group(83503, 2) -> 835032;
get_skill_id_by_group(83503, 3) -> 835033;
get_skill_id_by_group(83504, 1) -> 835041;
get_skill_id_by_group(83504, 2) -> 835042;
get_skill_id_by_group(83504, 3) -> 835043;
get_skill_id_by_group(83505, 1) -> 835051;
get_skill_id_by_group(83505, 2) -> 835052;
get_skill_id_by_group(83505, 3) -> 835053;
get_skill_id_by_group(83506, 1) -> 835061;
get_skill_id_by_group(83506, 2) -> 835062;
get_skill_id_by_group(83506, 3) -> 835063;
get_skill_id_by_group(83507, 1) -> 835071;
get_skill_id_by_group(83507, 2) -> 835072;
get_skill_id_by_group(83507, 3) -> 835073;
get_skill_id_by_group(83508, 1) -> 835081;
get_skill_id_by_group(83508, 2) -> 835082;
get_skill_id_by_group(83508, 3) -> 835083;
get_skill_id_by_group(83509, 1) -> 835091;
get_skill_id_by_group(83509, 2) -> 835092;
get_skill_id_by_group(83509, 3) -> 835093;
get_skill_id_by_group(83510, 1) -> 835101;
get_skill_id_by_group(83510, 2) -> 835102;
get_skill_id_by_group(83510, 3) -> 835103;
get_skill_id_by_group(83511, 1) -> 835111;
get_skill_id_by_group(83511, 2) -> 835112;
get_skill_id_by_group(83511, 3) -> 835113;
get_skill_id_by_group(83512, 1) -> 835121;
get_skill_id_by_group(83512, 2) -> 835122;
get_skill_id_by_group(83512, 3) -> 835123;
get_skill_id_by_group(83513, 1) -> 835131;
get_skill_id_by_group(83513, 2) -> 835132;
get_skill_id_by_group(83513, 3) -> 835133;
get_skill_id_by_group(83514, 1) -> 835141;
get_skill_id_by_group(83514, 2) -> 835142;
get_skill_id_by_group(83514, 3) -> 835143;
get_skill_id_by_group(83515, 1) -> 835151;
get_skill_id_by_group(83515, 2) -> 835152;
get_skill_id_by_group(83515, 3) -> 835153;
get_skill_id_by_group(83516, 1) -> 835161;
get_skill_id_by_group(83516, 2) -> 835162;
get_skill_id_by_group(83516, 3) -> 835163;
get_skill_id_by_group(83517, 1) -> 835171;
get_skill_id_by_group(83517, 2) -> 835172;
get_skill_id_by_group(83517, 3) -> 835173;
get_skill_id_by_group(83518, 1) -> 835181;
get_skill_id_by_group(83518, 2) -> 835182;
get_skill_id_by_group(83518, 3) -> 835183;
get_skill_id_by_group(83519, 1) -> 835191;
get_skill_id_by_group(83519, 2) -> 835192;
get_skill_id_by_group(83519, 3) -> 835193;
get_skill_id_by_group(83520, 1) -> 835201;
get_skill_id_by_group(83520, 2) -> 835202;
get_skill_id_by_group(83520, 3) -> 835203;
get_skill_id_by_group(83521, 1) -> 835211;
get_skill_id_by_group(83521, 2) -> 835212;
get_skill_id_by_group(83521, 3) -> 835213;
get_skill_id_by_group(83522, 1) -> 835221;
get_skill_id_by_group(83522, 2) -> 835222;
get_skill_id_by_group(83522, 3) -> 835223;
get_skill_id_by_group(83523, 1) -> 835231;
get_skill_id_by_group(83523, 2) -> 835232;
get_skill_id_by_group(83523, 3) -> 835233;
get_skill_id_by_group(83524, 1) -> 835241;
get_skill_id_by_group(83524, 2) -> 835242;
get_skill_id_by_group(83524, 3) -> 835243;
get_skill_id_by_group(90001, 1) -> 900011;
get_skill_id_by_group(90002, 1) -> 900021;
get_skill_id_by_group(90003, 1) -> 900031;
get_skill_id_by_group(90004, 1) -> 900041;
get_skill_id_by_group(90005, 1) -> 900051;
get_skill_id_by_group(90006, 1) -> 900061;
get_skill_id_by_group(90007, 1) -> 900071;
get_skill_id_by_group(90008, 1) -> 900081;
get_skill_id_by_group(90009, 1) -> 900091;
get_skill_id_by_group(90010, 1) -> 900101;
get_skill_id_by_group(90011, 1) -> 900111;
get_skill_id_by_group(90012, 1) -> 900121;
get_skill_id_by_group(90013, 1) -> 900131;
get_skill_id_by_group(90014, 1) -> 900141;
get_skill_id_by_group(90015, 1) -> 900151;
get_skill_id_by_group(90016, 1) -> 900161;
get_skill_id_by_group(90017, 1) -> 900171;
get_skill_id_by_group(90018, 1) -> 900181;
get_skill_id_by_group(90100, 1) -> 901001;
get_skill_id_by_group(90101, 1) -> 901011;
get_skill_id_by_group(90102, 1) -> 901021;
get_skill_id_by_group(90109, 1) -> 901091;
get_skill_id_by_group(90104, 1) -> 901041;
get_skill_id_by_group(90105, 1) -> 901051;
get_skill_id_by_group(90106, 1) -> 901061;
get_skill_id_by_group(90107, 1) -> 901071;
get_skill_id_by_group(90108, 1) -> 901081;
get_skill_id_by_group(90110, 1) -> 901101;
get_skill_id_by_group(90111, 1) -> 901111;
get_skill_id_by_group(90112, 1) -> 901121;
get_skill_id_by_group(90113, 1) -> 901131;
get_skill_id_by_group(90114, 1) -> 901141;
get_skill_id_by_group(90115, 1) -> 901151;
get_skill_id_by_group(90116, 1) -> 901161;
get_skill_id_by_group(90117, 1) -> 901171;
get_skill_id_by_group(90118, 1) -> 901181;
get_skill_id_by_group(90119, 1) -> 901191;
get_skill_id_by_group(90120, 1) -> 901201;
get_skill_id_by_group(90121, 1) -> 901211;
get_skill_id_by_group(90122, 1) -> 901221;
get_skill_id_by_group(90123, 1) -> 901231;
get_skill_id_by_group(91000, 1) -> 910000;
get_skill_id_by_group(91001, 1) -> 910010;
get_skill_id_by_group(91002, 1) -> 910020;
get_skill_id_by_group(91004, 1) -> 910040;
get_skill_id_by_group(90103, 1) -> 901031;
get_skill_id_by_group(90260, 1) -> 902601;
get_skill_id_by_group(80100, 1) -> 801001;
get_skill_id_by_group(80100, 2) -> 801002;
get_skill_id_by_group(80100, 3) -> 801003;
get_skill_id_by_group(80100, 4) -> 801004;
get_skill_id_by_group(80100, 5) -> 801005;
get_skill_id_by_group(80100, 6) -> 801006;
get_skill_id_by_group(80100, 7) -> 801007;
get_skill_id_by_group(80100, 8) -> 801008;
get_skill_id_by_group(80100, 9) -> 801009;
get_skill_id_by_group(80100, 10) -> 801010;
get_skill_id_by_group(80100, 11) -> 801011;
get_skill_id_by_group(80100, 12) -> 801012;
get_skill_id_by_group(80110, 1) -> 801101;
get_skill_id_by_group(80110, 2) -> 801102;
get_skill_id_by_group(80110, 3) -> 801103;
get_skill_id_by_group(80110, 4) -> 801104;
get_skill_id_by_group(80110, 5) -> 801105;
get_skill_id_by_group(80110, 6) -> 801106;
get_skill_id_by_group(80110, 7) -> 801107;
get_skill_id_by_group(80110, 8) -> 801108;
get_skill_id_by_group(80110, 9) -> 801109;
get_skill_id_by_group(80110, 10) -> 801110;
get_skill_id_by_group(80110, 11) -> 801111;
get_skill_id_by_group(80110, 12) -> 801112;
get_skill_id_by_group(80120, 1) -> 801201;
get_skill_id_by_group(80120, 2) -> 801202;
get_skill_id_by_group(80120, 3) -> 801203;
get_skill_id_by_group(80120, 4) -> 801204;
get_skill_id_by_group(80120, 5) -> 801205;
get_skill_id_by_group(80120, 6) -> 801206;
get_skill_id_by_group(80120, 7) -> 801207;
get_skill_id_by_group(80120, 8) -> 801208;
get_skill_id_by_group(80120, 9) -> 801209;
get_skill_id_by_group(80120, 10) -> 801210;
get_skill_id_by_group(80120, 11) -> 801211;
get_skill_id_by_group(80120, 12) -> 801212;
get_skill_id_by_group(80130, 1) -> 801301;
get_skill_id_by_group(80130, 2) -> 801302;
get_skill_id_by_group(80130, 3) -> 801303;
get_skill_id_by_group(80130, 4) -> 801304;
get_skill_id_by_group(80130, 5) -> 801305;
get_skill_id_by_group(80130, 6) -> 801306;
get_skill_id_by_group(80130, 7) -> 801307;
get_skill_id_by_group(80130, 8) -> 801308;
get_skill_id_by_group(80130, 9) -> 801309;
get_skill_id_by_group(80130, 10) -> 801310;
get_skill_id_by_group(80130, 11) -> 801311;
get_skill_id_by_group(80130, 12) -> 801312;
get_skill_id_by_group(80140, 1) -> 801401;
get_skill_id_by_group(80140, 2) -> 801402;
get_skill_id_by_group(80140, 3) -> 801403;
get_skill_id_by_group(80140, 4) -> 801404;
get_skill_id_by_group(80140, 5) -> 801405;
get_skill_id_by_group(80140, 6) -> 801406;
get_skill_id_by_group(80140, 7) -> 801407;
get_skill_id_by_group(80140, 8) -> 801408;
get_skill_id_by_group(80140, 9) -> 801409;
get_skill_id_by_group(80140, 10) -> 801410;
get_skill_id_by_group(80140, 11) -> 801411;
get_skill_id_by_group(80140, 12) -> 801412;
get_skill_id_by_group(80200, 1) -> 802001;
get_skill_id_by_group(80200, 2) -> 802002;
get_skill_id_by_group(80200, 3) -> 802003;
get_skill_id_by_group(80200, 4) -> 802004;
get_skill_id_by_group(80200, 5) -> 802005;
get_skill_id_by_group(80200, 6) -> 802006;
get_skill_id_by_group(80200, 7) -> 802007;
get_skill_id_by_group(80200, 8) -> 802008;
get_skill_id_by_group(80200, 9) -> 802009;
get_skill_id_by_group(80200, 10) -> 802010;
get_skill_id_by_group(80200, 11) -> 802011;
get_skill_id_by_group(80200, 12) -> 802012;
get_skill_id_by_group(80210, 1) -> 802101;
get_skill_id_by_group(80210, 2) -> 802102;
get_skill_id_by_group(80210, 3) -> 802103;
get_skill_id_by_group(80210, 4) -> 802104;
get_skill_id_by_group(80210, 5) -> 802105;
get_skill_id_by_group(80210, 6) -> 802106;
get_skill_id_by_group(80210, 7) -> 802107;
get_skill_id_by_group(80210, 8) -> 802108;
get_skill_id_by_group(80210, 9) -> 802109;
get_skill_id_by_group(80210, 10) -> 802110;
get_skill_id_by_group(80210, 11) -> 802111;
get_skill_id_by_group(80210, 12) -> 802112;
get_skill_id_by_group(80220, 1) -> 802201;
get_skill_id_by_group(80220, 2) -> 802202;
get_skill_id_by_group(80220, 3) -> 802203;
get_skill_id_by_group(80220, 4) -> 802204;
get_skill_id_by_group(80220, 5) -> 802205;
get_skill_id_by_group(80220, 6) -> 802206;
get_skill_id_by_group(80220, 7) -> 802207;
get_skill_id_by_group(80220, 8) -> 802208;
get_skill_id_by_group(80220, 9) -> 802209;
get_skill_id_by_group(80220, 10) -> 802210;
get_skill_id_by_group(80220, 11) -> 802211;
get_skill_id_by_group(80220, 12) -> 802212;
get_skill_id_by_group(80230, 1) -> 802301;
get_skill_id_by_group(80230, 2) -> 802302;
get_skill_id_by_group(80230, 3) -> 802303;
get_skill_id_by_group(80230, 4) -> 802304;
get_skill_id_by_group(80230, 5) -> 802305;
get_skill_id_by_group(80230, 6) -> 802306;
get_skill_id_by_group(80230, 7) -> 802307;
get_skill_id_by_group(80230, 8) -> 802308;
get_skill_id_by_group(80230, 9) -> 802309;
get_skill_id_by_group(80230, 10) -> 802310;
get_skill_id_by_group(80230, 11) -> 802311;
get_skill_id_by_group(80230, 12) -> 802312;
get_skill_id_by_group(80240, 1) -> 802401;
get_skill_id_by_group(80240, 2) -> 802402;
get_skill_id_by_group(80240, 3) -> 802403;
get_skill_id_by_group(80240, 4) -> 802404;
get_skill_id_by_group(80240, 5) -> 802405;
get_skill_id_by_group(80240, 6) -> 802406;
get_skill_id_by_group(80240, 7) -> 802407;
get_skill_id_by_group(80240, 8) -> 802408;
get_skill_id_by_group(80240, 9) -> 802409;
get_skill_id_by_group(80240, 10) -> 802410;
get_skill_id_by_group(80240, 11) -> 802411;
get_skill_id_by_group(80240, 12) -> 802412;
get_skill_id_by_group(80300, 1) -> 803001;
get_skill_id_by_group(80300, 2) -> 803002;
get_skill_id_by_group(80300, 3) -> 803003;
get_skill_id_by_group(80300, 4) -> 803004;
get_skill_id_by_group(80300, 5) -> 803005;
get_skill_id_by_group(80300, 6) -> 803006;
get_skill_id_by_group(80300, 7) -> 803007;
get_skill_id_by_group(80300, 8) -> 803008;
get_skill_id_by_group(80300, 9) -> 803009;
get_skill_id_by_group(80300, 10) -> 803010;
get_skill_id_by_group(80300, 11) -> 803011;
get_skill_id_by_group(80300, 12) -> 803012;
get_skill_id_by_group(80310, 1) -> 803101;
get_skill_id_by_group(80310, 2) -> 803102;
get_skill_id_by_group(80310, 3) -> 803103;
get_skill_id_by_group(80310, 4) -> 803104;
get_skill_id_by_group(80310, 5) -> 803105;
get_skill_id_by_group(80310, 6) -> 803106;
get_skill_id_by_group(80310, 7) -> 803107;
get_skill_id_by_group(80310, 8) -> 803108;
get_skill_id_by_group(80310, 9) -> 803109;
get_skill_id_by_group(80310, 10) -> 803110;
get_skill_id_by_group(80310, 11) -> 803111;
get_skill_id_by_group(80310, 12) -> 803112;
get_skill_id_by_group(80320, 1) -> 803201;
get_skill_id_by_group(80320, 2) -> 803202;
get_skill_id_by_group(80320, 3) -> 803203;
get_skill_id_by_group(80320, 4) -> 803204;
get_skill_id_by_group(80320, 5) -> 803205;
get_skill_id_by_group(80320, 6) -> 803206;
get_skill_id_by_group(80320, 7) -> 803207;
get_skill_id_by_group(80320, 8) -> 803208;
get_skill_id_by_group(80320, 9) -> 803209;
get_skill_id_by_group(80320, 10) -> 803210;
get_skill_id_by_group(80320, 11) -> 803211;
get_skill_id_by_group(80320, 12) -> 803212;
get_skill_id_by_group(80330, 1) -> 803301;
get_skill_id_by_group(80330, 2) -> 803302;
get_skill_id_by_group(80330, 3) -> 803303;
get_skill_id_by_group(80330, 4) -> 803304;
get_skill_id_by_group(80330, 5) -> 803305;
get_skill_id_by_group(80330, 6) -> 803306;
get_skill_id_by_group(80330, 7) -> 803307;
get_skill_id_by_group(80330, 8) -> 803308;
get_skill_id_by_group(80330, 9) -> 803309;
get_skill_id_by_group(80330, 10) -> 803310;
get_skill_id_by_group(80330, 11) -> 803311;
get_skill_id_by_group(80330, 12) -> 803312;
get_skill_id_by_group(80340, 1) -> 803401;
get_skill_id_by_group(80340, 2) -> 803402;
get_skill_id_by_group(80340, 3) -> 803403;
get_skill_id_by_group(80340, 4) -> 803404;
get_skill_id_by_group(80340, 5) -> 803405;
get_skill_id_by_group(80340, 6) -> 803406;
get_skill_id_by_group(80340, 7) -> 803407;
get_skill_id_by_group(80340, 8) -> 803408;
get_skill_id_by_group(80340, 9) -> 803409;
get_skill_id_by_group(80340, 10) -> 803410;
get_skill_id_by_group(80340, 11) -> 803411;
get_skill_id_by_group(80340, 12) -> 803412;
get_skill_id_by_group(80400, 1) -> 805001;
get_skill_id_by_group(80400, 2) -> 805002;
get_skill_id_by_group(80400, 3) -> 805003;
get_skill_id_by_group(80400, 4) -> 805004;
get_skill_id_by_group(80400, 5) -> 805005;
get_skill_id_by_group(80400, 6) -> 805006;
get_skill_id_by_group(80400, 7) -> 805007;
get_skill_id_by_group(80400, 8) -> 805008;
get_skill_id_by_group(80400, 9) -> 805009;
get_skill_id_by_group(80400, 10) -> 805010;
get_skill_id_by_group(80400, 11) -> 805011;
get_skill_id_by_group(80400, 12) -> 805012;
get_skill_id_by_group(80410, 1) -> 805101;
get_skill_id_by_group(80410, 2) -> 805102;
get_skill_id_by_group(80410, 3) -> 805103;
get_skill_id_by_group(80410, 4) -> 805104;
get_skill_id_by_group(80410, 5) -> 805105;
get_skill_id_by_group(80410, 6) -> 805106;
get_skill_id_by_group(80410, 7) -> 805107;
get_skill_id_by_group(80410, 8) -> 805108;
get_skill_id_by_group(80410, 9) -> 805109;
get_skill_id_by_group(80410, 10) -> 805110;
get_skill_id_by_group(80410, 11) -> 805111;
get_skill_id_by_group(80410, 12) -> 805112;
get_skill_id_by_group(80420, 1) -> 805201;
get_skill_id_by_group(80420, 2) -> 805202;
get_skill_id_by_group(80420, 3) -> 805203;
get_skill_id_by_group(80420, 4) -> 805204;
get_skill_id_by_group(80420, 5) -> 805205;
get_skill_id_by_group(80420, 6) -> 805206;
get_skill_id_by_group(80420, 7) -> 805207;
get_skill_id_by_group(80420, 8) -> 805208;
get_skill_id_by_group(80420, 9) -> 805209;
get_skill_id_by_group(80420, 10) -> 805210;
get_skill_id_by_group(80420, 11) -> 805211;
get_skill_id_by_group(80420, 12) -> 805212;
get_skill_id_by_group(80430, 1) -> 805301;
get_skill_id_by_group(80430, 2) -> 805302;
get_skill_id_by_group(80430, 3) -> 805303;
get_skill_id_by_group(80430, 4) -> 805304;
get_skill_id_by_group(80430, 5) -> 805305;
get_skill_id_by_group(80430, 6) -> 805306;
get_skill_id_by_group(80430, 7) -> 805307;
get_skill_id_by_group(80430, 8) -> 805308;
get_skill_id_by_group(80430, 9) -> 805309;
get_skill_id_by_group(80430, 10) -> 805310;
get_skill_id_by_group(80430, 11) -> 805311;
get_skill_id_by_group(80430, 12) -> 805312;
get_skill_id_by_group(80540, 1) -> 805401;
get_skill_id_by_group(80540, 2) -> 805402;
get_skill_id_by_group(80540, 3) -> 805403;
get_skill_id_by_group(80540, 4) -> 805404;
get_skill_id_by_group(80540, 5) -> 805405;
get_skill_id_by_group(80540, 6) -> 805406;
get_skill_id_by_group(80540, 7) -> 805407;
get_skill_id_by_group(80540, 8) -> 805408;
get_skill_id_by_group(80540, 9) -> 805409;
get_skill_id_by_group(80540, 10) -> 805410;
get_skill_id_by_group(80540, 11) -> 805411;
get_skill_id_by_group(80540, 12) -> 805412;
get_skill_id_by_group(80500, 1) -> 807001;
get_skill_id_by_group(80500, 2) -> 807002;
get_skill_id_by_group(80500, 3) -> 807003;
get_skill_id_by_group(80500, 4) -> 807004;
get_skill_id_by_group(80500, 5) -> 807005;
get_skill_id_by_group(80500, 6) -> 807006;
get_skill_id_by_group(80500, 7) -> 807007;
get_skill_id_by_group(80500, 8) -> 807008;
get_skill_id_by_group(80500, 9) -> 807009;
get_skill_id_by_group(80500, 10) -> 807010;
get_skill_id_by_group(80500, 11) -> 807011;
get_skill_id_by_group(80500, 12) -> 807012;
get_skill_id_by_group(80510, 1) -> 807101;
get_skill_id_by_group(80510, 2) -> 807102;
get_skill_id_by_group(80510, 3) -> 807103;
get_skill_id_by_group(80510, 4) -> 807104;
get_skill_id_by_group(80510, 5) -> 807105;
get_skill_id_by_group(80510, 6) -> 807106;
get_skill_id_by_group(80510, 7) -> 807107;
get_skill_id_by_group(80510, 8) -> 807108;
get_skill_id_by_group(80510, 9) -> 807109;
get_skill_id_by_group(80510, 10) -> 807110;
get_skill_id_by_group(80510, 11) -> 807111;
get_skill_id_by_group(80510, 12) -> 807112;
get_skill_id_by_group(80520, 1) -> 807201;
get_skill_id_by_group(80520, 2) -> 807202;
get_skill_id_by_group(80520, 3) -> 807203;
get_skill_id_by_group(80520, 4) -> 807204;
get_skill_id_by_group(80520, 5) -> 807205;
get_skill_id_by_group(80520, 6) -> 807206;
get_skill_id_by_group(80520, 7) -> 807207;
get_skill_id_by_group(80520, 8) -> 807208;
get_skill_id_by_group(80520, 9) -> 807209;
get_skill_id_by_group(80520, 10) -> 807210;
get_skill_id_by_group(80520, 11) -> 807211;
get_skill_id_by_group(80520, 12) -> 807212;
get_skill_id_by_group(80530, 1) -> 807301;
get_skill_id_by_group(80530, 2) -> 807302;
get_skill_id_by_group(80530, 3) -> 807303;
get_skill_id_by_group(80530, 4) -> 807304;
get_skill_id_by_group(80530, 5) -> 807305;
get_skill_id_by_group(80530, 6) -> 807306;
get_skill_id_by_group(80530, 7) -> 807307;
get_skill_id_by_group(80530, 8) -> 807308;
get_skill_id_by_group(80530, 9) -> 807309;
get_skill_id_by_group(80530, 10) -> 807310;
get_skill_id_by_group(80530, 11) -> 807311;
get_skill_id_by_group(80530, 12) -> 807312;
get_skill_id_by_group(80740, 1) -> 807401;
get_skill_id_by_group(80740, 2) -> 807402;
get_skill_id_by_group(80740, 3) -> 807403;
get_skill_id_by_group(80740, 4) -> 807404;
get_skill_id_by_group(80740, 5) -> 807405;
get_skill_id_by_group(80740, 6) -> 807406;
get_skill_id_by_group(80740, 7) -> 807407;
get_skill_id_by_group(80740, 8) -> 807408;
get_skill_id_by_group(80740, 9) -> 807409;
get_skill_id_by_group(80740, 10) -> 807410;
get_skill_id_by_group(80740, 11) -> 807411;
get_skill_id_by_group(80740, 12) -> 807412;
get_skill_id_by_group(10001, 1) -> 1000101;
get_skill_id_by_group(10001, 2) -> 1000102;
get_skill_id_by_group(10001, 3) -> 1000103;
get_skill_id_by_group(10001, 4) -> 1000104;
get_skill_id_by_group(10001, 5) -> 1000105;
get_skill_id_by_group(10001, 6) -> 1000106;
get_skill_id_by_group(10001, 7) -> 1000107;
get_skill_id_by_group(10001, 8) -> 1000108;
get_skill_id_by_group(10001, 9) -> 1000109;
get_skill_id_by_group(10001, 10) -> 1000110;
get_skill_id_by_group(10001, 11) -> 1000111;
get_skill_id_by_group(10001, 12) -> 1000112;
get_skill_id_by_group(10001, 13) -> 1000113;
get_skill_id_by_group(10001, 14) -> 1000114;
get_skill_id_by_group(10001, 15) -> 1000115;
get_skill_id_by_group(10001, 16) -> 1000116;
get_skill_id_by_group(10001, 17) -> 1000117;
get_skill_id_by_group(10001, 18) -> 1000118;
get_skill_id_by_group(10001, 19) -> 1000119;
get_skill_id_by_group(10001, 20) -> 1000120;
get_skill_id_by_group(10001, 21) -> 1000121;
get_skill_id_by_group(10001, 22) -> 1000122;
get_skill_id_by_group(10001, 23) -> 1000123;
get_skill_id_by_group(10001, 24) -> 1000124;
get_skill_id_by_group(10001, 25) -> 1000125;
get_skill_id_by_group(10001, 26) -> 1000126;
get_skill_id_by_group(10001, 27) -> 1000127;
get_skill_id_by_group(10001, 28) -> 1000128;
get_skill_id_by_group(10001, 29) -> 1000129;
get_skill_id_by_group(10001, 30) -> 1000130;
get_skill_id_by_group(10001, 31) -> 1000131;
get_skill_id_by_group(10001, 32) -> 1000132;
get_skill_id_by_group(10001, 33) -> 1000133;
get_skill_id_by_group(10001, 34) -> 1000134;
get_skill_id_by_group(10001, 35) -> 1000135;
get_skill_id_by_group(10001, 36) -> 1000136;
get_skill_id_by_group(10001, 37) -> 1000137;
get_skill_id_by_group(10001, 38) -> 1000138;
get_skill_id_by_group(10001, 39) -> 1000139;
get_skill_id_by_group(10001, 40) -> 1000140;
get_skill_id_by_group(10002, 1) -> 1000201;
get_skill_id_by_group(10002, 2) -> 1000202;
get_skill_id_by_group(10002, 3) -> 1000203;
get_skill_id_by_group(10002, 4) -> 1000204;
get_skill_id_by_group(10002, 5) -> 1000205;
get_skill_id_by_group(10002, 6) -> 1000206;
get_skill_id_by_group(10002, 7) -> 1000207;
get_skill_id_by_group(10002, 8) -> 1000208;
get_skill_id_by_group(10002, 9) -> 1000209;
get_skill_id_by_group(10002, 10) -> 1000210;
get_skill_id_by_group(10002, 11) -> 1000211;
get_skill_id_by_group(10002, 12) -> 1000212;
get_skill_id_by_group(10002, 13) -> 1000213;
get_skill_id_by_group(10002, 14) -> 1000214;
get_skill_id_by_group(10002, 15) -> 1000215;
get_skill_id_by_group(10002, 16) -> 1000216;
get_skill_id_by_group(10002, 17) -> 1000217;
get_skill_id_by_group(10002, 18) -> 1000218;
get_skill_id_by_group(10002, 19) -> 1000219;
get_skill_id_by_group(10002, 20) -> 1000220;
get_skill_id_by_group(10002, 21) -> 1000221;
get_skill_id_by_group(10002, 22) -> 1000222;
get_skill_id_by_group(10002, 23) -> 1000223;
get_skill_id_by_group(10002, 24) -> 1000224;
get_skill_id_by_group(10002, 25) -> 1000225;
get_skill_id_by_group(10002, 26) -> 1000226;
get_skill_id_by_group(10002, 27) -> 1000227;
get_skill_id_by_group(10002, 28) -> 1000228;
get_skill_id_by_group(10002, 29) -> 1000229;
get_skill_id_by_group(10002, 30) -> 1000230;
get_skill_id_by_group(10002, 31) -> 1000231;
get_skill_id_by_group(10002, 32) -> 1000232;
get_skill_id_by_group(10002, 33) -> 1000233;
get_skill_id_by_group(10002, 34) -> 1000234;
get_skill_id_by_group(10002, 35) -> 1000235;
get_skill_id_by_group(10002, 36) -> 1000236;
get_skill_id_by_group(10002, 37) -> 1000237;
get_skill_id_by_group(10002, 38) -> 1000238;
get_skill_id_by_group(10002, 39) -> 1000239;
get_skill_id_by_group(10002, 40) -> 1000240;
get_skill_id_by_group(10003, 1) -> 1000301;
get_skill_id_by_group(10003, 2) -> 1000302;
get_skill_id_by_group(10003, 3) -> 1000303;
get_skill_id_by_group(10003, 4) -> 1000304;
get_skill_id_by_group(10003, 5) -> 1000305;
get_skill_id_by_group(10003, 6) -> 1000306;
get_skill_id_by_group(10003, 7) -> 1000307;
get_skill_id_by_group(10003, 8) -> 1000308;
get_skill_id_by_group(10003, 9) -> 1000309;
get_skill_id_by_group(10003, 10) -> 1000310;
get_skill_id_by_group(10003, 11) -> 1000311;
get_skill_id_by_group(10003, 12) -> 1000312;
get_skill_id_by_group(10003, 13) -> 1000313;
get_skill_id_by_group(10003, 14) -> 1000314;
get_skill_id_by_group(10003, 15) -> 1000315;
get_skill_id_by_group(10003, 16) -> 1000316;
get_skill_id_by_group(10003, 17) -> 1000317;
get_skill_id_by_group(10003, 18) -> 1000318;
get_skill_id_by_group(10003, 19) -> 1000319;
get_skill_id_by_group(10003, 20) -> 1000320;
get_skill_id_by_group(10003, 21) -> 1000321;
get_skill_id_by_group(10003, 22) -> 1000322;
get_skill_id_by_group(10003, 23) -> 1000323;
get_skill_id_by_group(10003, 24) -> 1000324;
get_skill_id_by_group(10003, 25) -> 1000325;
get_skill_id_by_group(10003, 26) -> 1000326;
get_skill_id_by_group(10003, 27) -> 1000327;
get_skill_id_by_group(10003, 28) -> 1000328;
get_skill_id_by_group(10003, 29) -> 1000329;
get_skill_id_by_group(10003, 30) -> 1000330;
get_skill_id_by_group(10003, 31) -> 1000331;
get_skill_id_by_group(10003, 32) -> 1000332;
get_skill_id_by_group(10003, 33) -> 1000333;
get_skill_id_by_group(10003, 34) -> 1000334;
get_skill_id_by_group(10003, 35) -> 1000335;
get_skill_id_by_group(10003, 36) -> 1000336;
get_skill_id_by_group(10003, 37) -> 1000337;
get_skill_id_by_group(10003, 38) -> 1000338;
get_skill_id_by_group(10003, 39) -> 1000339;
get_skill_id_by_group(10003, 40) -> 1000340;
get_skill_id_by_group(10004, 1) -> 1000401;
get_skill_id_by_group(10004, 2) -> 1000402;
get_skill_id_by_group(10004, 3) -> 1000403;
get_skill_id_by_group(10004, 4) -> 1000404;
get_skill_id_by_group(10004, 5) -> 1000405;
get_skill_id_by_group(10004, 6) -> 1000406;
get_skill_id_by_group(10004, 7) -> 1000407;
get_skill_id_by_group(10004, 8) -> 1000408;
get_skill_id_by_group(10004, 9) -> 1000409;
get_skill_id_by_group(10004, 10) -> 1000410;
get_skill_id_by_group(10004, 11) -> 1000411;
get_skill_id_by_group(10004, 12) -> 1000412;
get_skill_id_by_group(10004, 13) -> 1000413;
get_skill_id_by_group(10004, 14) -> 1000414;
get_skill_id_by_group(10004, 15) -> 1000415;
get_skill_id_by_group(10004, 16) -> 1000416;
get_skill_id_by_group(10004, 17) -> 1000417;
get_skill_id_by_group(10004, 18) -> 1000418;
get_skill_id_by_group(10004, 19) -> 1000419;
get_skill_id_by_group(10004, 20) -> 1000420;
get_skill_id_by_group(10004, 21) -> 1000421;
get_skill_id_by_group(10004, 22) -> 1000422;
get_skill_id_by_group(10004, 23) -> 1000423;
get_skill_id_by_group(10004, 24) -> 1000424;
get_skill_id_by_group(10004, 25) -> 1000425;
get_skill_id_by_group(10004, 26) -> 1000426;
get_skill_id_by_group(10004, 27) -> 1000427;
get_skill_id_by_group(10004, 28) -> 1000428;
get_skill_id_by_group(10004, 29) -> 1000429;
get_skill_id_by_group(10004, 30) -> 1000430;
get_skill_id_by_group(10004, 31) -> 1000431;
get_skill_id_by_group(10004, 32) -> 1000432;
get_skill_id_by_group(10004, 33) -> 1000433;
get_skill_id_by_group(10004, 34) -> 1000434;
get_skill_id_by_group(10004, 35) -> 1000435;
get_skill_id_by_group(10004, 36) -> 1000436;
get_skill_id_by_group(10004, 37) -> 1000437;
get_skill_id_by_group(10004, 38) -> 1000438;
get_skill_id_by_group(10004, 39) -> 1000439;
get_skill_id_by_group(10004, 40) -> 1000440;
get_skill_id_by_group(10011, 1) -> 1001101;
get_skill_id_by_group(10011, 2) -> 1001102;
get_skill_id_by_group(10011, 3) -> 1001103;
get_skill_id_by_group(10011, 4) -> 1001104;
get_skill_id_by_group(10011, 5) -> 1001105;
get_skill_id_by_group(10011, 6) -> 1001106;
get_skill_id_by_group(10011, 7) -> 1001107;
get_skill_id_by_group(10011, 8) -> 1001108;
get_skill_id_by_group(10012, 1) -> 1001201;
get_skill_id_by_group(10012, 2) -> 1001202;
get_skill_id_by_group(10012, 3) -> 1001203;
get_skill_id_by_group(10012, 4) -> 1001204;
get_skill_id_by_group(10012, 5) -> 1001205;
get_skill_id_by_group(10012, 6) -> 1001206;
get_skill_id_by_group(10012, 7) -> 1001207;
get_skill_id_by_group(10012, 8) -> 1001208;
get_skill_id_by_group(10013, 1) -> 1001301;
get_skill_id_by_group(10013, 2) -> 1001302;
get_skill_id_by_group(10013, 3) -> 1001303;
get_skill_id_by_group(10013, 4) -> 1001304;
get_skill_id_by_group(10013, 5) -> 1001305;
get_skill_id_by_group(10013, 6) -> 1001306;
get_skill_id_by_group(10013, 7) -> 1001307;
get_skill_id_by_group(10013, 8) -> 1001308;
get_skill_id_by_group(10014, 1) -> 1001401;
get_skill_id_by_group(10014, 2) -> 1001402;
get_skill_id_by_group(10014, 3) -> 1001403;
get_skill_id_by_group(10014, 4) -> 1001404;
get_skill_id_by_group(10014, 5) -> 1001405;
get_skill_id_by_group(10014, 6) -> 1001406;
get_skill_id_by_group(10014, 7) -> 1001407;
get_skill_id_by_group(10014, 8) -> 1001408;
get_skill_id_by_group(_Id, _Lev) -> undefined.