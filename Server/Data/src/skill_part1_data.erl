%%----------------------------------------------------
%% 此文件由数据工具生成 skill_part1_data.xml
%% skill配置数据
%%----------------------------------------------------
-module(skill_part1_data).
-export([
	list_ids/0,
	get_skill/1,
	get_effect/1,
	get_skill_id_by_group/2
]).
-include("skill.hrl").
-include("common.hrl").

list_ids()->[10001, 10011, 100111, 150001, 150101, 150102, 150103, 150201, 150202, 150203, 150301, 150302, 150303, 150401, 150402, 150403, 150901, 151001, 151101, 151102, 151103, 151201, 151202, 151203, 151301, 151302, 151303, 151401, 151402, 151403, 151011, 151111, 151112, 151113, 151311, 151312, 151313, 151021, 151121, 151122, 151123, 151321, 151322, 151323, 151031, 151131, 151132, 151133, 151331, 151332, 151333, 151901, 152001, 152101, 152102, 152103, 152201, 152202, 152203, 152301, 152302, 152303, 152311, 152312, 152313, 152321, 152322, 152323, 152331, 152332, 152333, 152401, 152402, 152403, 153001, 153101, 153102, 153103, 153201, 153202, 153203, 153301, 153302, 153303, 153401, 153402, 153403, 153901, 153151, 153152, 153153, 157001, 157101, 157102, 157103, 157201, 157202, 157203, 157301, 157302, 157303, 200001, 200101, 200201, 200301, 200901, 201001, 201101, 201201, 201901, 202001, 202101, 202201, 202301, 202901, 203001, 203101, 203102, 203103, 203201, 203202, 203203, 203301, 203302, 203303, 203401, 203402, 203403, 203901, 204001, 204101, 204201, 204301, 204901, 205001, 205101, 205201, 205301, 205901, 208001, 208101, 208102, 208103, 208201, 208202, 208203, 208301, 208302, 208303, 208401, 208402, 208403, 209001, 209101, 209102, 209103, 209201, 209202, 209203, 209301, 209302, 209303, 210001, 210101, 210201, 210301, 210901, 211001, 211101, 211102, 211103, 211201, 211202, 211203, 212001, 212101, 212201, 212301, 213001, 213101, 213102, 213103, 213151, 213152, 213153, 213201, 213202, 213203, 213301, 213302, 213303, 213401, 213402, 213403, 214001, 214101, 214102, 214103, 214151, 214152, 214153, 214201, 214202, 214203, 214301, 214302, 214303, 214401, 214402, 214403, 215001, 215101, 215102, 215103, 215104, 215105, 215106, 215107, 215108, 215109, 215110, 215201, 215202, 215203, 215204, 215205, 215206, 215207, 215208, 215209, 215210, 215301, 216001, 216101, 216102, 216103, 216151, 216152, 216153, 216201, 216202, 216203, 216301, 216302, 216303, 216311, 216312, 216313, 216321, 216322, 216323, 216331, 216332, 216333, 216401, 216402, 216403, 217001, 217101, 217201, 217301, 217901, 218001, 218101, 218102, 218103, 218104, 218105, 218106, 218107, 218108, 218109, 218110, 218201, 218202, 218203, 218204, 218205, 218206, 218207, 218208, 218209, 218210, 218301, 219001, 219101, 219102, 219103, 219201, 219202, 219203, 219301, 220001, 220021, 220031, 220041, 220101, 220102, 220103, 220201, 220202, 220203, 220301, 220302, 220303, 220401, 220402, 220403, 220351, 220352, 220353, 221001, 221101, 221201, 221901, 222001, 222101, 222102, 222103, 222201, 222202, 222203, 222301, 222302, 222303, 223001, 223101, 223102, 223103, 223201, 223202, 223203, 223301, 223302, 223303, 223901, 224001, 224011, 224101, 224102, 224103, 224201, 224202, 224203, 224301, 224302, 224303, 224401, 224402, 224403, 225001, 225101, 225201, 225901, 226001, 226101, 226102, 226103, 226201, 226202, 226203, 226301, 226302, 226303, 226401, 226402, 226403, 226901, 227001, 227101, 227102, 227103, 227201, 227202, 227203, 227301, 227302, 227303, 227901, 228001, 228101, 228201, 228301, 229001, 229101, 229201, 229301, 230001, 230101, 230201, 230301, 240001, 240101, 240102, 240103, 240201, 240202, 240203, 240301, 240302, 240303, 240901, 241001, 241101, 241102, 241103, 241201, 241202, 241203, 241401, 241402, 241403, 242001, 242101, 242102, 242103, 242201, 242202, 242203, 242301, 242302, 242303, 242401, 242402, 242403, 243001, 243101, 243102, 243103, 243111, 243112, 243113, 243121, 243122, 243123, 243131, 243132, 243133, 243201, 243202, 243203, 243301, 243302, 243303, 243311, 243312, 243313, 243321, 243322, 243323, 243331, 243332, 243333, 243401, 243402, 243403, 243901, 244001, 244011, 244101, 244102, 244103, 244201, 244202, 244203, 244301, 244302, 244303, 244401, 244402, 244403, 244901, 245001, 245101, 245201, 245301, 245901, 246001, 246101, 246201, 246301, 247001, 247101, 247102, 247103, 247201, 247202, 247203, 247301, 247302, 247303, 247901, 248001, 248002, 248003, 248004, 248101, 248102, 248103, 248201, 248202, 248203, 248301, 248302, 248303, 248401, 248402, 248403, 248901, 249001, 249011, 249021, 249031, 249101, 249102, 249103, 249201, 249202, 249203, 249301, 249302, 249303, 249401, 249402, 249403, 250001, 250101, 250102, 250103, 250201, 250202, 250203, 250301, 250302, 250303, 250901, 251001, 251011, 251021, 251031, 251101, 251102, 251103, 251201, 251202, 251203, 251301, 251302, 251303, 251401, 251402, 251403, 252001, 252101, 252201, 252301, 252302, 252401, 252901, 253001, 253101, 253102, 253103, 253201, 253202, 253203, 253301, 253302, 253303, 253901, 254001, 254101, 254102, 254103, 254201, 254202, 254203, 254301, 254302, 254303, 255001, 255101, 255201, 255301, 256001, 256101, 256102, 256103, 256111, 256112, 256113, 256121, 256122, 256123, 256131, 256132, 256133, 256201, 256202, 256203, 256301, 256302, 256303, 256401, 256402, 256403, 256901, 257001, 257101, 257201, 257301, 257901, 258001, 258101, 258201, 258901, 259001, 259101, 260001, 260101, 260201, 261001, 261101, 261201, 262001, 262101, 262201, 262301, 262901, 263001, 263101, 263201, 263301, 263901, 264001, 264101, 264201, 264901, 265001, 265101, 265201, 266001, 266101, 266201, 267001, 267101, 267201, 268001, 268101, 268201, 269001, 269101, 269201, 270001, 270101, 270201, 270301, 270901, 271001, 271101, 271201, 271301, 271901, 272001, 272101, 272201, 273001, 273101, 273201, 274001, 274101, 274201, 275001, 275101, 275201, 276001, 276101, 276201, 276901, 277001, 277101, 277201, 277901, 278001, 278101, 278201, 279001, 279101, 279201, 280001, 280101, 280311, 280201, 280301, 280901, 281001, 281101, 281201, 282001, 282101, 282201, 282901, 283001, 283101, 283201, 283301, 283901, 284001, 284101, 284201, 284301, 284901, 285001, 285101, 285201, 285301, 285401, 286001, 286101, 286201, 286301, 310001, 310101, 310201, 310301, 311001, 311101, 311201, 311301, 311901, 312001, 312101, 312102, 312103, 312201, 312202, 312203, 312301, 312302, 312303, 503001, 503101, 503102, 503103, 503201, 503202, 503203, 503301, 503302, 503303, 503401, 503402, 503403, 503901, 503151, 503152, 503153, 504001, 504101, 504102, 504103, 504201, 504202, 504203, 504301, 504302, 504303, 504401, 504402, 504403, 504901, 505001, 505101, 505102, 505103, 505201, 505202, 505203, 505301, 505302, 505303, 505401, 505402, 505403, 505901, 506001, 506101, 506102, 506103, 506201, 506202, 506203, 506301, 506302, 506303, 506401, 506402, 506403, 506901, 506151, 506152, 506153, 507001, 507101, 507102, 507103, 507201, 507202, 507203, 507301, 507302, 507303, 507401, 507402, 507403, 507901, 507151, 507152, 507153, 508001, 508011, 508021, 508031, 508101, 508102, 508103, 508201, 508202, 508203, 508301, 508302, 508303, 508401, 508402, 508403, 508901, 509001, 509011, 509021, 509031, 509101, 509102, 509103, 509201, 509202, 509203, 509301, 509302, 509303, 509401, 509402, 509403, 509901, 510001, 510801, 510101, 510102, 510103, 510201, 510202, 510203, 510301, 510302, 510303, 510311, 510321, 510331, 510401, 510402, 510403, 511001, 511101, 511102, 511103, 511201, 511202, 511203, 511301, 511302, 511303, 511401, 511402, 511403, 511901, 512001, 512101, 512102, 512103, 512201, 512202, 512203, 512301, 512302, 512303, 512311, 512312, 512313, 512321, 512322, 512323, 512331, 512332, 512333, 512401, 512402, 512403, 513001, 513101, 513102, 513103, 513201, 513202, 513203, 513301, 513302, 513303, 513351, 513352, 513353, 513401, 513402, 513403, 513501, 513502, 513503, 514001, 514101, 514102, 514103, 514201, 514202, 514203, 514301, 514302, 514303, 514401, 514402, 514403, 514901, 515001, 515101, 515102, 515103, 515201, 515202, 515203, 515301, 515302, 515303, 515401, 515402, 515403, 515901, 515351, 515352, 515353, 516001, 516101, 516102, 516103, 516201, 516202, 516203, 516301, 516302, 516303, 516401, 516402, 516403, 516901, 516011, 516111, 516112, 516113, 516311, 516312, 516313, 516021, 516121, 516122, 516123, 516321, 516322, 516323, 517001, 517101, 517102, 517103, 517201, 517202, 517203, 517301, 517302, 517303, 517351, 517352, 517353, 517401, 517402, 517403, 517901, 518001, 518101, 518102, 518103, 518201, 518202, 518203, 518301, 518302, 518303, 518401, 518402, 518403, 518901, 519001, 519101, 519102, 519103, 519201, 519202, 519203, 519301, 519302, 519303, 519401, 519402, 519403, 519151, 519152, 519153, 519901, 520001, 520101, 520102, 520103, 520201, 520202, 520203, 520301, 520302, 520303, 520401, 520402, 520403, 520501, 520502, 520503, 520399, 520901, 521001, 521801, 521101, 521102, 521103, 521201, 521202, 521203, 521301, 521302, 521303, 521401, 521402, 521403, 521501, 521502, 521503, 521399, 521901, 522001, 522801, 522101, 522102, 522103, 522111, 522121, 522201, 522202, 522203, 522301, 522302, 522303, 522401, 522402, 522403, 522901, 523001, 523101, 523102, 523103, 523201, 523202, 523203, 523301, 523302, 523303, 523401, 523402, 523403, 523901, 524001, 524101, 524102, 524103, 524201, 524202, 524203, 524301, 524302, 524303, 524401, 524402, 524403, 524901, 525001, 525801, 525101, 525102, 525103, 525201, 525202, 525203, 525301, 525302, 525303, 525401, 525402, 525403, 525901, 526001, 526101, 526102, 526103, 526201, 526202, 526203, 526301, 526302, 526303, 526401, 526402, 526403, 526901, 527001, 527101, 527102, 527103, 527201, 527202, 527203, 527301, 527302, 527303, 527401, 527402, 527403, 528001, 528101, 528102, 528103, 528201, 528202, 528203, 528301, 528302, 528303, 528401, 528402, 528403, 528501, 528502, 528503].

get_skill(10001) -> 
	#skill_data{
		bid = 10001
		,name = ?T("近战攻击")
		,owner = ?T("通用")
		,group = 1000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [100001]
	};
get_skill(10011) -> 
	#skill_data{
		bid = 10011
		,name = ?T("远程攻击")
		,owner = ?T("通用")
		,group = 1001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [100101]
	};
get_skill(100111) -> 
	#skill_data{
		bid = 100111
		,name = ?T("毒液")
		,owner = ?T("史莱姆")
		,group = 10011
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1001101]
	};
get_skill(150001) -> 
	#skill_data{
		bid = 150001
		,name = ?T("普通攻击")
		,owner = ?T("雅典娜")
		,group = 15000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1500001]
	};
get_skill(150101) -> 
	#skill_data{
		bid = 150101
		,name = ?T("神圣审判")
		,owner = ?T("雅典娜")
		,group = 15010
		,next_id = 150102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1501001,1501011]
	};
get_skill(150102) -> 
	#skill_data{
		bid = 150102
		,name = ?T("神圣审判")
		,owner = ?T("雅典娜")
		,group = 15010
		,next_id = 150103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1501002,1501012]
	};
get_skill(150103) -> 
	#skill_data{
		bid = 150103
		,name = ?T("神圣审判")
		,owner = ?T("雅典娜")
		,group = 15010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1501023,1501003,1501013]
	};
get_skill(150201) -> 
	#skill_data{
		bid = 150201
		,name = ?T("胜利荣光")
		,owner = ?T("雅典娜")
		,group = 15020
		,next_id = 150201
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(150202) -> 
	#skill_data{
		bid = 150202
		,name = ?T("胜利荣光")
		,owner = ?T("雅典娜")
		,group = 15020
		,next_id = 150202
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(150203) -> 
	#skill_data{
		bid = 150203
		,name = ?T("胜利荣光")
		,owner = ?T("雅典娜")
		,group = 15020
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
get_skill(150301) -> 
	#skill_data{
		bid = 150301
		,name = ?T("群星坠落")
		,owner = ?T("雅典娜")
		,group = 15030
		,next_id = 150302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1503001,1503011]
	};
get_skill(150302) -> 
	#skill_data{
		bid = 150302
		,name = ?T("群星坠落")
		,owner = ?T("雅典娜")
		,group = 15030
		,next_id = 150303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1503002,1503012]
	};
get_skill(150303) -> 
	#skill_data{
		bid = 150303
		,name = ?T("群星坠落")
		,owner = ?T("雅典娜")
		,group = 15030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1503003,1503013]
	};
get_skill(150401) -> 
	#skill_data{
		bid = 150401
		,name = ?T("光明秩序")
		,owner = ?T("雅典娜")
		,group = 15040
		,next_id = 150401
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [1504001,1504011]
	};
get_skill(150402) -> 
	#skill_data{
		bid = 150402
		,name = ?T("光明秩序")
		,owner = ?T("雅典娜")
		,group = 15040
		,next_id = 150402
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [1504002,1504011]
	};
get_skill(150403) -> 
	#skill_data{
		bid = 150403
		,name = ?T("光明秩序")
		,owner = ?T("雅典娜")
		,group = 15040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [1504003,1504012]
	};
get_skill(150901) -> 
	#skill_data{
		bid = 150901
		,name = ?T("假战斗普攻")
		,owner = ?T("雅典娜")
		,group = 15090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1509001]
	};
get_skill(151001) -> 
	#skill_data{
		bid = 151001
		,name = ?T("普通攻击")
		,owner = ?T("冰雪女王")
		,group = 15100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1510001]
	};
get_skill(151101) -> 
	#skill_data{
		bid = 151101
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15110
		,next_id = 151102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511001]
	};
get_skill(151102) -> 
	#skill_data{
		bid = 151102
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15110
		,next_id = 151103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511002]
	};
get_skill(151103) -> 
	#skill_data{
		bid = 151103
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511003]
	};
get_skill(151201) -> 
	#skill_data{
		bid = 151201
		,name = ?T("魔法智慧")
		,owner = ?T("冰雪女王")
		,group = 15120
		,next_id = 151202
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
get_skill(151202) -> 
	#skill_data{
		bid = 151202
		,name = ?T("魔法智慧")
		,owner = ?T("冰雪女王")
		,group = 15120
		,next_id = 151203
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
get_skill(151203) -> 
	#skill_data{
		bid = 151203
		,name = ?T("魔法智慧")
		,owner = ?T("冰雪女王")
		,group = 15120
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
get_skill(151301) -> 
	#skill_data{
		bid = 151301
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15130
		,next_id = 151302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513001]
	};
get_skill(151302) -> 
	#skill_data{
		bid = 151302
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15130
		,next_id = 151303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513002,1513102,1513202]
	};
get_skill(151303) -> 
	#skill_data{
		bid = 151303
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513003,1513103,1513203]
	};
get_skill(151401) -> 
	#skill_data{
		bid = 151401
		,name = ?T("绝对零度")
		,owner = ?T("冰雪女王")
		,group = 15140
		,next_id = 151402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin_before_order
		,target = alive_enemy
		,count = 1
		,effect_list = [1514101]
		,skill_changed = [{15100,15101},{15110,15111},{15130,15131}]
	};
get_skill(151402) -> 
	#skill_data{
		bid = 151402
		,name = ?T("绝对零度")
		,owner = ?T("冰雪女王")
		,group = 15140
		,next_id = 151403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin_before_order
		,target = alive_enemy
		,count = 1
		,effect_list = [1514101]
		,skill_changed = [{15100,15102},{15110,15112},{15130,15132}]
	};
get_skill(151403) -> 
	#skill_data{
		bid = 151403
		,name = ?T("绝对零度")
		,owner = ?T("冰雪女王")
		,group = 15140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin_before_order
		,target = alive_enemy
		,count = 1
		,effect_list = [1514101]
		,skill_changed = [{15100,15103},{15110,15113},{15130,15133}]
	};
get_skill(151011) -> 
	#skill_data{
		bid = 151011
		,name = ?T("普通攻击")
		,owner = ?T("冰雪女王")
		,group = 15101
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1510001,1514001]
	};
get_skill(151111) -> 
	#skill_data{
		bid = 151111
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15111
		,next_id = 151112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511001,1514001]
	};
get_skill(151112) -> 
	#skill_data{
		bid = 151112
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15111
		,next_id = 151113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511002,1514001]
	};
get_skill(151113) -> 
	#skill_data{
		bid = 151113
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15111
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511003,1514001]
	};
get_skill(151311) -> 
	#skill_data{
		bid = 151311
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15131
		,next_id = 151312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513001,1514001]
	};
get_skill(151312) -> 
	#skill_data{
		bid = 151312
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15131
		,next_id = 151313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513002,1513102,1513202,1514001]
	};
get_skill(151313) -> 
	#skill_data{
		bid = 151313
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15131
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513003,1513103,1513203,1514001]
	};
get_skill(151021) -> 
	#skill_data{
		bid = 151021
		,name = ?T("普通攻击")
		,owner = ?T("冰雪女王")
		,group = 15102
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1510001,1514002]
	};
get_skill(151121) -> 
	#skill_data{
		bid = 151121
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15112
		,next_id = 151122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511001,1514002]
	};
get_skill(151122) -> 
	#skill_data{
		bid = 151122
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15112
		,next_id = 151123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511002,1514002]
	};
get_skill(151123) -> 
	#skill_data{
		bid = 151123
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15112
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511003,1514002]
	};
get_skill(151321) -> 
	#skill_data{
		bid = 151321
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15132
		,next_id = 151322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513001,1514002]
	};
get_skill(151322) -> 
	#skill_data{
		bid = 151322
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15132
		,next_id = 151323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513002,1513102,1513202,1514002]
	};
get_skill(151323) -> 
	#skill_data{
		bid = 151323
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15132
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513003,1513103,1513203,1514002]
	};
get_skill(151031) -> 
	#skill_data{
		bid = 151031
		,name = ?T("普通攻击")
		,owner = ?T("冰雪女王")
		,group = 15103
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1510001,1514003]
	};
get_skill(151131) -> 
	#skill_data{
		bid = 151131
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15113
		,next_id = 151132
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511001,1514003]
	};
get_skill(151132) -> 
	#skill_data{
		bid = 151132
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15113
		,next_id = 151133
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511002,1514003]
	};
get_skill(151133) -> 
	#skill_data{
		bid = 151133
		,name = ?T("女王雪舞")
		,owner = ?T("冰雪女王")
		,group = 15113
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1511003,1514003]
	};
get_skill(151331) -> 
	#skill_data{
		bid = 151331
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15133
		,next_id = 151332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513001,1514003]
	};
get_skill(151332) -> 
	#skill_data{
		bid = 151332
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15133
		,next_id = 151333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513002,1513102,1513202,1514003]
	};
get_skill(151333) -> 
	#skill_data{
		bid = 151333
		,name = ?T("极冰盛宴")
		,owner = ?T("冰雪女王")
		,group = 15133
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1513003,1513103,1513203,1514003]
	};
get_skill(151901) -> 
	#skill_data{
		bid = 151901
		,name = ?T("普通攻击")
		,owner = ?T("冰雪女王")
		,group = 15190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1519001]
	};
get_skill(152001) -> 
	#skill_data{
		bid = 152001
		,name = ?T("普通攻击")
		,owner = ?T("宙斯")
		,group = 15200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1520001]
	};
get_skill(152101) -> 
	#skill_data{
		bid = 152101
		,name = ?T("雷电场")
		,owner = ?T("宙斯")
		,group = 15210
		,next_id = 152102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1521001]
	};
get_skill(152102) -> 
	#skill_data{
		bid = 152102
		,name = ?T("雷电场")
		,owner = ?T("宙斯")
		,group = 15210
		,next_id = 152103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1521002]
	};
get_skill(152103) -> 
	#skill_data{
		bid = 152103
		,name = ?T("雷电场")
		,owner = ?T("宙斯")
		,group = 15210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1521003]
	};
get_skill(152201) -> 
	#skill_data{
		bid = 152201
		,name = ?T("主神意志")
		,owner = ?T("宙斯")
		,group = 15220
		,next_id = 152202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,10}]
	};
get_skill(152202) -> 
	#skill_data{
		bid = 152202
		,name = ?T("主神意志")
		,owner = ?T("宙斯")
		,group = 15220
		,next_id = 152203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,20}]
	};
get_skill(152203) -> 
	#skill_data{
		bid = 152203
		,name = ?T("主神意志")
		,owner = ?T("宙斯")
		,group = 15220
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
get_skill(152301) -> 
	#skill_data{
		bid = 152301
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15230
		,next_id = 152302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523001,1523101]
	};
get_skill(152302) -> 
	#skill_data{
		bid = 152302
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15230
		,next_id = 152303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523002,1523102]
	};
get_skill(152303) -> 
	#skill_data{
		bid = 152303
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523003,1523103,1523203]
	};
get_skill(152311) -> 
	#skill_data{
		bid = 152311
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15231
		,next_id = 152312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523001,1523101,1524001]
	};
get_skill(152312) -> 
	#skill_data{
		bid = 152312
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15231
		,next_id = 152313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523002,1523102,1524001]
	};
get_skill(152313) -> 
	#skill_data{
		bid = 152313
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15231
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523003,1523103,1523203,1524001]
	};
get_skill(152321) -> 
	#skill_data{
		bid = 152321
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15232
		,next_id = 152322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523001,1523101,1524002]
	};
get_skill(152322) -> 
	#skill_data{
		bid = 152322
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15232
		,next_id = 152323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523002,1523102,1524002]
	};
get_skill(152323) -> 
	#skill_data{
		bid = 152323
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15232
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523003,1523103,1523203,1524002]
	};
get_skill(152331) -> 
	#skill_data{
		bid = 152331
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15233
		,next_id = 152332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523001,1523101,1524003]
	};
get_skill(152332) -> 
	#skill_data{
		bid = 152332
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15233
		,next_id = 152333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523002,1523102,1524003]
	};
get_skill(152333) -> 
	#skill_data{
		bid = 152333
		,name = ?T("闪电风暴")
		,owner = ?T("宙斯")
		,group = 15233
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1523003,1523103,1523203,1524003]
	};
get_skill(152401) -> 
	#skill_data{
		bid = 152401
		,name = ?T("神罚之雷")
		,owner = ?T("宙斯")
		,group = 15240
		,next_id = 152402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{15230,15231}]
	};
get_skill(152402) -> 
	#skill_data{
		bid = 152402
		,name = ?T("神罚之雷")
		,owner = ?T("宙斯")
		,group = 15240
		,next_id = 152403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{15230,15232}]
	};
get_skill(152403) -> 
	#skill_data{
		bid = 152403
		,name = ?T("神罚之雷")
		,owner = ?T("宙斯")
		,group = 15240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{15230,15233}]
	};
get_skill(153001) -> 
	#skill_data{
		bid = 153001
		,name = ?T("普通攻击")
		,owner = ?T("黑暗之主")
		,group = 15300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1530001]
	};
get_skill(153101) -> 
	#skill_data{
		bid = 153101
		,name = ?T("湮影暴斩")
		,owner = ?T("黑暗之主")
		,group = 15310
		,next_id = 153102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1531001]
	};
get_skill(153102) -> 
	#skill_data{
		bid = 153102
		,name = ?T("湮影暴斩")
		,owner = ?T("黑暗之主")
		,group = 15310
		,next_id = 153103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1531002]
	};
get_skill(153103) -> 
	#skill_data{
		bid = 153103
		,name = ?T("湮影暴斩")
		,owner = ?T("黑暗之主")
		,group = 15310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1531003]
	};
get_skill(153201) -> 
	#skill_data{
		bid = 153201
		,name = ?T("深渊诅咒")
		,owner = ?T("黑暗之主")
		,group = 15320
		,next_id = 153202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(153202) -> 
	#skill_data{
		bid = 153202
		,name = ?T("深渊诅咒")
		,owner = ?T("黑暗之主")
		,group = 15320
		,next_id = 153203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(153203) -> 
	#skill_data{
		bid = 153203
		,name = ?T("深渊诅咒")
		,owner = ?T("黑暗之主")
		,group = 15320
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
get_skill(153301) -> 
	#skill_data{
		bid = 153301
		,name = ?T("邪能刃舞")
		,owner = ?T("黑暗之主")
		,group = 15330
		,next_id = 153302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_condition = after_kill_enemy
		,target = alive_enemy
		,count = 1
		,effect_list = [1533001,1533101,1533201,1533301,1533401]
	};
get_skill(153302) -> 
	#skill_data{
		bid = 153302
		,name = ?T("邪能刃舞")
		,owner = ?T("黑暗之主")
		,group = 15330
		,next_id = 153303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_condition = after_kill_enemy
		,target = alive_enemy
		,count = 1
		,effect_list = [1533002,1533102,1533202,1533301,1533401]
	};
get_skill(153303) -> 
	#skill_data{
		bid = 153303
		,name = ?T("邪能刃舞")
		,owner = ?T("黑暗之主")
		,group = 15330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_condition = after_kill_enemy
		,target = alive_enemy
		,count = 1
		,effect_list = [1533003,1533103,1533203,1533301,1533403]
	};
get_skill(153401) -> 
	#skill_data{
		bid = 153401
		,name = ?T("杀戮之心")
		,owner = ?T("黑暗之主")
		,group = 15340
		,next_id = 153402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [1534101,1534001]
	};
get_skill(153402) -> 
	#skill_data{
		bid = 153402
		,name = ?T("杀戮之心")
		,owner = ?T("黑暗之主")
		,group = 15340
		,next_id = 153403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [1534102,1534002]
	};
get_skill(153403) -> 
	#skill_data{
		bid = 153403
		,name = ?T("杀戮之心")
		,owner = ?T("黑暗之主")
		,group = 15340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [1534103,1534003]
	};
get_skill(153901) -> 
	#skill_data{
		bid = 153901
		,name = ?T("刀扇")
		,owner = ?T("黑暗之主")
		,group = 15390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1539001]
	};
get_skill(153151) -> 
	#skill_data{
		bid = 153151
		,name = ?T("湮影暴斩")
		,owner = ?T("黑暗之主")
		,group = 15315
		,next_id = 153152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1531501]
	};
get_skill(153152) -> 
	#skill_data{
		bid = 153152
		,name = ?T("湮影暴斩")
		,owner = ?T("黑暗之主")
		,group = 15315
		,next_id = 153153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1531502]
	};
get_skill(153153) -> 
	#skill_data{
		bid = 153153
		,name = ?T("湮影暴斩")
		,owner = ?T("黑暗之主")
		,group = 15315
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1531503]
	};
get_skill(157001) -> 
	#skill_data{
		bid = 157001
		,name = ?T("普通攻击")
		,owner = ?T("亡灵收割者")
		,group = 15700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1570001]
	};
get_skill(157101) -> 
	#skill_data{
		bid = 157101
		,name = ?T("割裂")
		,owner = ?T("亡灵收割者")
		,group = 15710
		,next_id = 157102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1571001,1571101]
	};
get_skill(157102) -> 
	#skill_data{
		bid = 157102
		,name = ?T("割裂")
		,owner = ?T("亡灵收割者")
		,group = 15710
		,next_id = 157103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1571002,1571102]
	};
get_skill(157103) -> 
	#skill_data{
		bid = 157103
		,name = ?T("割裂")
		,owner = ?T("亡灵收割者")
		,group = 15710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1571003,1571103]
	};
get_skill(157201) -> 
	#skill_data{
		bid = 157201
		,name = ?T("亡魂支配者")
		,owner = ?T("亡灵收割者")
		,group = 15720
		,next_id = 157202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,target = alive_enemy
		,count = 1
		,effect_list = [1572001,1572101]
		,add_attr = [{atk_per,100},{crit_rate, 50}]
	};
get_skill(157202) -> 
	#skill_data{
		bid = 157202
		,name = ?T("亡魂支配者")
		,owner = ?T("亡灵收割者")
		,group = 15720
		,next_id = 157203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,target = alive_enemy
		,count = 1
		,effect_list = [1572002,1572102]
		,add_attr = [{atk_per,200},{crit_rate, 100}]
	};
get_skill(157203) -> 
	#skill_data{
		bid = 157203
		,name = ?T("亡魂支配者")
		,owner = ?T("亡灵收割者")
		,group = 15720
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_kill_enemy
		,target = alive_enemy
		,count = 1
		,effect_list = [1572003,1572103]
		,add_attr = [{atk_per,300},{crit_rate, 150}]
	};
get_skill(157301) -> 
	#skill_data{
		bid = 157301
		,name = ?T("刺魂")
		,owner = ?T("亡灵收割者")
		,group = 15730
		,next_id = 157302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1573001,1573101]
	};
get_skill(157302) -> 
	#skill_data{
		bid = 157302
		,name = ?T("刺魂")
		,owner = ?T("亡灵收割者")
		,group = 15730
		,next_id = 157303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1573002,1573101]
	};
get_skill(157303) -> 
	#skill_data{
		bid = 157303
		,name = ?T("刺魂")
		,owner = ?T("亡灵收割者")
		,group = 15730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [1573003,1573101]
	};
get_skill(200001) -> 
	#skill_data{
		bid = 200001
		,name = ?T("普通攻击")
		,owner = ?T("亚瑟")
		,group = 20000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2000001]
	};
get_skill(200101) -> 
	#skill_data{
		bid = 200101
		,name = ?T("裁决之刃")
		,owner = ?T("亚瑟")
		,group = 20010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2001001]
	};
get_skill(200201) -> 
	#skill_data{
		bid = 200201
		,name = ?T("骑士荣耀")
		,owner = ?T("亚瑟")
		,group = 20020
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{def_per,50}]
	};
get_skill(200301) -> 
	#skill_data{
		bid = 200301
		,name = ?T("神圣守护")
		,owner = ?T("亚瑟")
		,group = 20030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2003001,2003101]
	};
get_skill(200901) -> 
	#skill_data{
		bid = 200901
		,name = ?T("普通攻击")
		,owner = ?T("亚瑟")
		,group = 20090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2009001]
	};
get_skill(201001) -> 
	#skill_data{
		bid = 201001
		,name = ?T("普通攻击")
		,owner = ?T("岩灵")
		,group = 20100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2010001]
	};
get_skill(201101) -> 
	#skill_data{
		bid = 201101
		,name = ?T("硬化铁拳")
		,owner = ?T("岩灵")
		,group = 20110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2011001]
	};
get_skill(201201) -> 
	#skill_data{
		bid = 201201
		,name = ?T("岩化")
		,owner = ?T("岩灵")
		,group = 20120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{def_per,50}]
	};
get_skill(201901) -> 
	#skill_data{
		bid = 201901
		,name = ?T("普通攻击")
		,owner = ?T("岩灵")
		,group = 20190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2019001]
	};
get_skill(202001) -> 
	#skill_data{
		bid = 202001
		,name = ?T("普通攻击")
		,owner = ?T("雷霆狮鹫")
		,group = 20200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2020001]
	};
get_skill(202101) -> 
	#skill_data{
		bid = 202101
		,name = ?T("雷电破击")
		,owner = ?T("雷霆狮鹫")
		,group = 20210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2021001]
	};
get_skill(202201) -> 
	#skill_data{
		bid = 202201
		,name = ?T("雷霆护体")
		,owner = ?T("雷霆狮鹫")
		,group = 20220
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{def_per,50}]
	};
get_skill(202301) -> 
	#skill_data{
		bid = 202301
		,name = ?T("天空之盾")
		,owner = ?T("雷霆狮鹫")
		,group = 20230
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [2023001]
	};
get_skill(202901) -> 
	#skill_data{
		bid = 202901
		,name = ?T("假战斗普攻")
		,owner = ?T("雷霆狮鹫")
		,group = 20290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2029001]
	};
get_skill(203001) -> 
	#skill_data{
		bid = 203001
		,name = ?T("普通攻击")
		,owner = ?T("奥丁")
		,group = 20300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2030001]
	};
get_skill(203101) -> 
	#skill_data{
		bid = 203101
		,name = ?T("舞动之刃")
		,owner = ?T("奥丁")
		,group = 20310
		,next_id = 203102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2031001,2031011,2031012]
	};
get_skill(203102) -> 
	#skill_data{
		bid = 203102
		,name = ?T("舞动之刃")
		,owner = ?T("奥丁")
		,group = 20310
		,next_id = 203103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2031002,2031013,2031014]
	};
get_skill(203103) -> 
	#skill_data{
		bid = 203103
		,name = ?T("舞动之刃")
		,owner = ?T("奥丁")
		,group = 20310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2031003,2031015,2031016]
	};
get_skill(203201) -> 
	#skill_data{
		bid = 203201
		,name = ?T("至高御守")
		,owner = ?T("奥丁")
		,group = 20320
		,next_id = 203202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,150},{def_per,50}]
	};
get_skill(203202) -> 
	#skill_data{
		bid = 203202
		,name = ?T("至高御守")
		,owner = ?T("奥丁")
		,group = 20320
		,next_id = 203203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,250},{def_per,100}]
	};
get_skill(203203) -> 
	#skill_data{
		bid = 203203
		,name = ?T("至高御守")
		,owner = ?T("奥丁")
		,group = 20320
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
get_skill(203301) -> 
	#skill_data{
		bid = 203301
		,name = ?T("正义风暴")
		,owner = ?T("奥丁")
		,group = 20330
		,next_id = 203302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2033001,2033011]
	};
get_skill(203302) -> 
	#skill_data{
		bid = 203302
		,name = ?T("正义风暴")
		,owner = ?T("奥丁")
		,group = 20330
		,next_id = 203303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2033002,2033012]
	};
get_skill(203303) -> 
	#skill_data{
		bid = 203303
		,name = ?T("正义风暴")
		,owner = ?T("奥丁")
		,group = 20330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2033003,2033013]
	};
get_skill(203401) -> 
	#skill_data{
		bid = 203401
		,name = ?T("神王领域")
		,owner = ?T("奥丁")
		,group = 20340
		,next_id = 203402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [2034001]
	};
get_skill(203402) -> 
	#skill_data{
		bid = 203402
		,name = ?T("神王领域")
		,owner = ?T("奥丁")
		,group = 20340
		,next_id = 203403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [2034003,2034004]
	};
get_skill(203403) -> 
	#skill_data{
		bid = 203403
		,name = ?T("神王领域")
		,owner = ?T("奥丁")
		,group = 20340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = will_be_hurt
		,target = self
		,count = 1
		,effect_list = [2034005,2034006]
	};
get_skill(203901) -> 
	#skill_data{
		bid = 203901
		,name = ?T("假战斗普攻")
		,owner = ?T("奥丁")
		,group = 20390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2039001]
	};
get_skill(204001) -> 
	#skill_data{
		bid = 204001
		,name = ?T("普通攻击")
		,owner = ?T("精灵王子")
		,group = 20400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2040001]
	};
get_skill(204101) -> 
	#skill_data{
		bid = 204101
		,name = ?T("强力击")
		,owner = ?T("精灵王子")
		,group = 20410
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2041001]
	};
get_skill(204201) -> 
	#skill_data{
		bid = 204201
		,name = ?T("精灵之力")
		,owner = ?T("精灵王子")
		,group = 20420
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{crit_ratio,100}]
	};
get_skill(204301) -> 
	#skill_data{
		bid = 204301
		,name = ?T("多重射击")
		,owner = ?T("精灵王子")
		,group = 20430
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2043001,2043101,2043201,2043301,2043401,2043501]
	};
get_skill(204901) -> 
	#skill_data{
		bid = 204901
		,name = ?T("普通攻击")
		,owner = ?T("精灵王子")
		,group = 20490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2049001]
	};
get_skill(205001) -> 
	#skill_data{
		bid = 205001
		,name = ?T("普通攻击")
		,owner = ?T("火枪艾克")
		,group = 20500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2050001]
	};
get_skill(205101) -> 
	#skill_data{
		bid = 205101
		,name = ?T("爆头一击")
		,owner = ?T("火枪艾克")
		,group = 20510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2051001,2051101]
	};
get_skill(205201) -> 
	#skill_data{
		bid = 205201
		,name = ?T("火力四射")
		,owner = ?T("火枪艾克")
		,group = 20520
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{crit_ratio,100}]
	};
get_skill(205301) -> 
	#skill_data{
		bid = 205301
		,name = ?T("疯狂屠戮")
		,owner = ?T("火枪艾克")
		,group = 20530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2053001]
	};
get_skill(205901) -> 
	#skill_data{
		bid = 205901
		,name = ?T("假战斗普攻")
		,owner = ?T("火枪艾克")
		,group = 20590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2059001]
	};
get_skill(208001) -> 
	#skill_data{
		bid = 208001
		,name = ?T("普通攻击")
		,owner = ?T("炽天使")
		,group = 20800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2080001]
	};
get_skill(208101) -> 
	#skill_data{
		bid = 208101
		,name = ?T("审判之剑")
		,owner = ?T("炽天使")
		,group = 20810
		,next_id = 208102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2081001]
	};
get_skill(208102) -> 
	#skill_data{
		bid = 208102
		,name = ?T("审判之剑")
		,owner = ?T("炽天使")
		,group = 20810
		,next_id = 208103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2081002]
	};
get_skill(208103) -> 
	#skill_data{
		bid = 208103
		,name = ?T("审判之剑")
		,owner = ?T("炽天使")
		,group = 20810
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2081003]
	};
get_skill(208201) -> 
	#skill_data{
		bid = 208201
		,name = ?T("炽之烈阳")
		,owner = ?T("炽天使")
		,group = 20820
		,next_id = 208202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(208202) -> 
	#skill_data{
		bid = 208202
		,name = ?T("炽之烈阳")
		,owner = ?T("炽天使")
		,group = 20820
		,next_id = 208203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(208203) -> 
	#skill_data{
		bid = 208203
		,name = ?T("炽之烈阳")
		,owner = ?T("炽天使")
		,group = 20820
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,350},{hp_max_per,150},{crit_ratio,100}]
	};
get_skill(208301) -> 
	#skill_data{
		bid = 208301
		,name = ?T("正义之怒")
		,owner = ?T("炽天使")
		,group = 20830
		,next_id = 208302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2083001,2083101]
	};
get_skill(208302) -> 
	#skill_data{
		bid = 208302
		,name = ?T("正义之怒")
		,owner = ?T("炽天使")
		,group = 20830
		,next_id = 208303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2083002,2083102]
	};
get_skill(208303) -> 
	#skill_data{
		bid = 208303
		,name = ?T("正义之怒")
		,owner = ?T("炽天使")
		,group = 20830
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2083003,2083103]
	};
get_skill(208401) -> 
	#skill_data{
		bid = 208401
		,name = ?T("炽刃")
		,owner = ?T("炽天使")
		,group = 20840
		,next_id = 208402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [2084001]
	};
get_skill(208402) -> 
	#skill_data{
		bid = 208402
		,name = ?T("炽刃")
		,owner = ?T("炽天使")
		,group = 20840
		,next_id = 208403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [2084002]
	};
get_skill(208403) -> 
	#skill_data{
		bid = 208403
		,name = ?T("炽刃")
		,owner = ?T("炽天使")
		,group = 20840
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [2084003]
	};
get_skill(209001) -> 
	#skill_data{
		bid = 209001
		,name = ?T("普通攻击")
		,owner = ?T("剑豪卡赞")
		,group = 20900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2090001]
	};
get_skill(209101) -> 
	#skill_data{
		bid = 209101
		,name = ?T("剑刃风暴")
		,owner = ?T("剑豪卡赞")
		,group = 20910
		,next_id = 209102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2091001]
	};
get_skill(209102) -> 
	#skill_data{
		bid = 209102
		,name = ?T("剑刃风暴")
		,owner = ?T("剑豪卡赞")
		,group = 20910
		,next_id = 209103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2091002]
	};
get_skill(209103) -> 
	#skill_data{
		bid = 209103
		,name = ?T("剑刃风暴")
		,owner = ?T("剑豪卡赞")
		,group = 20910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2091003]
	};
get_skill(209201) -> 
	#skill_data{
		bid = 209201
		,name = ?T("剑之意志")
		,owner = ?T("剑豪卡赞")
		,group = 20920
		,next_id = 209202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,50}]
	};
get_skill(209202) -> 
	#skill_data{
		bid = 209202
		,name = ?T("剑之意志")
		,owner = ?T("剑豪卡赞")
		,group = 20920
		,next_id = 209203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(209203) -> 
	#skill_data{
		bid = 209203
		,name = ?T("剑之意志")
		,owner = ?T("剑豪卡赞")
		,group = 20920
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150}]
	};
get_skill(209301) -> 
	#skill_data{
		bid = 209301
		,name = ?T("无敌斩")
		,owner = ?T("剑豪卡赞")
		,group = 20930
		,next_id = 209302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2093001,2093401,2093101,2093401,2093201,2093401,2093301]
	};
get_skill(209302) -> 
	#skill_data{
		bid = 209302
		,name = ?T("无敌斩")
		,owner = ?T("剑豪卡赞")
		,group = 20930
		,next_id = 209303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2093002,2093402,2093102,2093402,2093202,2093402,2093302]
	};
get_skill(209303) -> 
	#skill_data{
		bid = 209303
		,name = ?T("无敌斩")
		,owner = ?T("剑豪卡赞")
		,group = 20930
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2093003,2093403,2093103,2093403,2093203,2093403,2093303]
	};
get_skill(210001) -> 
	#skill_data{
		bid = 210001
		,name = ?T("普通攻击")
		,owner = ?T("凯瑟琳")
		,group = 21000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2100001]
	};
get_skill(210101) -> 
	#skill_data{
		bid = 210101
		,name = ?T("炎爆术")
		,owner = ?T("凯瑟琳")
		,group = 21010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2101001,2101101]
	};
get_skill(210201) -> 
	#skill_data{
		bid = 210201
		,name = ?T("焰术精通")
		,owner = ?T("凯瑟琳")
		,group = 21020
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
get_skill(210301) -> 
	#skill_data{
		bid = 210301
		,name = ?T("陨石术")
		,owner = ?T("凯瑟琳")
		,group = 21030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2103001]
	};
get_skill(210901) -> 
	#skill_data{
		bid = 210901
		,name = ?T("普通攻击")
		,owner = ?T("凯瑟琳")
		,group = 21090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2109001]
	};
get_skill(211001) -> 
	#skill_data{
		bid = 211001
		,name = ?T("普通攻击")
		,owner = ?T("死灵巫师")
		,group = 21100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2110001]
	};
get_skill(211101) -> 
	#skill_data{
		bid = 211101
		,name = ?T("死灵巫术")
		,owner = ?T("死灵巫师")
		,group = 21110
		,next_id = 211102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2111001]
	};
get_skill(211102) -> 
	#skill_data{
		bid = 211102
		,name = ?T("死灵巫术")
		,owner = ?T("死灵巫师")
		,group = 21110
		,next_id = 211103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2111002]
	};
get_skill(211103) -> 
	#skill_data{
		bid = 211103
		,name = ?T("死灵巫术")
		,owner = ?T("死灵巫师")
		,group = 21110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2111003]
	};
get_skill(211201) -> 
	#skill_data{
		bid = 211201
		,name = ?T("死灵之力")
		,owner = ?T("死灵巫师")
		,group = 21120
		,next_id = 211202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [2112001]
	};
get_skill(211202) -> 
	#skill_data{
		bid = 211202
		,name = ?T("死灵之力")
		,owner = ?T("死灵巫师")
		,group = 21120
		,next_id = 211203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [2112002]
	};
get_skill(211203) -> 
	#skill_data{
		bid = 211203
		,name = ?T("死灵之力")
		,owner = ?T("死灵巫师")
		,group = 21120
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [2112003]
	};
get_skill(212001) -> 
	#skill_data{
		bid = 212001
		,name = ?T("普通攻击")
		,owner = ?T("翼女")
		,group = 21200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2120001]
	};
get_skill(212101) -> 
	#skill_data{
		bid = 212101
		,name = ?T("火焰冲击")
		,owner = ?T("翼女")
		,group = 21210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2121101,2121001]
	};
get_skill(212201) -> 
	#skill_data{
		bid = 212201
		,name = ?T("火之羽")
		,owner = ?T("翼女")
		,group = 21220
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
get_skill(212301) -> 
	#skill_data{
		bid = 212301
		,name = ?T("火焰风暴")
		,owner = ?T("翼女")
		,group = 21230
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2123001]
	};
get_skill(213001) -> 
	#skill_data{
		bid = 213001
		,name = ?T("普通攻击")
		,owner = ?T("菲尼克斯")
		,group = 21300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2130001]
	};
get_skill(213101) -> 
	#skill_data{
		bid = 213101
		,name = ?T("冰火之焰")
		,owner = ?T("菲尼克斯")
		,group = 21310
		,next_id = 213102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2131001]
	};
get_skill(213102) -> 
	#skill_data{
		bid = 213102
		,name = ?T("冰火之焰")
		,owner = ?T("菲尼克斯")
		,group = 21310
		,next_id = 213103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2131002]
	};
get_skill(213103) -> 
	#skill_data{
		bid = 213103
		,name = ?T("冰火之焰")
		,owner = ?T("菲尼克斯")
		,group = 21310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2131003]
	};
get_skill(213151) -> 
	#skill_data{
		bid = 213151
		,name = ?T("冰火之焰")
		,owner = ?T("菲尼克斯")
		,group = 21315
		,next_id = 213152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2131051]
	};
get_skill(213152) -> 
	#skill_data{
		bid = 213152
		,name = ?T("冰火之焰")
		,owner = ?T("菲尼克斯")
		,group = 21315
		,next_id = 213153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2131052]
	};
get_skill(213153) -> 
	#skill_data{
		bid = 213153
		,name = ?T("冰火之焰")
		,owner = ?T("菲尼克斯")
		,group = 21315
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2131053]
	};
get_skill(213201) -> 
	#skill_data{
		bid = 213201
		,name = ?T("神火护体")
		,owner = ?T("菲尼克斯")
		,group = 21320
		,next_id = 213202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,150}]
	};
get_skill(213202) -> 
	#skill_data{
		bid = 213202
		,name = ?T("神火护体")
		,owner = ?T("菲尼克斯")
		,group = 21320
		,next_id = 213203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,250},{dodge_magic,50}]
	};
get_skill(213203) -> 
	#skill_data{
		bid = 213203
		,name = ?T("神火护体")
		,owner = ?T("菲尼克斯")
		,group = 21320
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
get_skill(213301) -> 
	#skill_data{
		bid = 213301
		,name = ?T("浴火重生")
		,owner = ?T("菲尼克斯")
		,group = 21330
		,next_id = 213302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 15
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [2133001,2133101]
		,priority = 1
	};
get_skill(213302) -> 
	#skill_data{
		bid = 213302
		,name = ?T("浴火重生")
		,owner = ?T("菲尼克斯")
		,group = 21330
		,next_id = 213303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 15
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [2133002,2133102]
		,priority = 1
	};
get_skill(213303) -> 
	#skill_data{
		bid = 213303
		,name = ?T("浴火重生")
		,owner = ?T("菲尼克斯")
		,group = 21330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 15
		,type = passive_skill
		,trigger_condition = when_dead
		,target = self
		,count = 1
		,effect_list = [2133003,2133103]
		,priority = 1
	};
get_skill(213401) -> 
	#skill_data{
		bid = 213401
		,name = ?T("烈焰之躯")
		,owner = ?T("菲尼克斯")
		,group = 21340
		,next_id = 213402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2134001]
	};
get_skill(213402) -> 
	#skill_data{
		bid = 213402
		,name = ?T("烈焰之躯")
		,owner = ?T("菲尼克斯")
		,group = 21340
		,next_id = 213403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2134002]
	};
get_skill(213403) -> 
	#skill_data{
		bid = 213403
		,name = ?T("烈焰之躯")
		,owner = ?T("菲尼克斯")
		,group = 21340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2134003]
	};
get_skill(214001) -> 
	#skill_data{
		bid = 214001
		,name = ?T("普通攻击")
		,owner = ?T("哈迪斯")
		,group = 21400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2140001]
	};
get_skill(214101) -> 
	#skill_data{
		bid = 214101
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 21410
		,next_id = 214102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2141001]
	};
get_skill(214102) -> 
	#skill_data{
		bid = 214102
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 21410
		,next_id = 214103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2141002]
	};
get_skill(214103) -> 
	#skill_data{
		bid = 214103
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 21410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2141003]
	};
get_skill(214151) -> 
	#skill_data{
		bid = 214151
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 21415
		,next_id = 214152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2141501]
	};
get_skill(214152) -> 
	#skill_data{
		bid = 214152
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 21415
		,next_id = 214153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2141502]
	};
get_skill(214153) -> 
	#skill_data{
		bid = 214153
		,name = ?T("冥界制裁")
		,owner = ?T("哈迪斯")
		,group = 21415
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2141503]
	};
get_skill(214201) -> 
	#skill_data{
		bid = 214201
		,name = ?T("冥王意志")
		,owner = ?T("哈迪斯")
		,group = 21420
		,next_id = 214202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{crit_rate,50}]
	};
get_skill(214202) -> 
	#skill_data{
		bid = 214202
		,name = ?T("冥王意志")
		,owner = ?T("哈迪斯")
		,group = 21420
		,next_id = 214203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{crit_rate,100}]
	};
get_skill(214203) -> 
	#skill_data{
		bid = 214203
		,name = ?T("冥王意志")
		,owner = ?T("哈迪斯")
		,group = 21420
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
get_skill(214301) -> 
	#skill_data{
		bid = 214301
		,name = ?T("灵魂挽歌")
		,owner = ?T("哈迪斯")
		,group = 21430
		,next_id = 214302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2143001,2143201]
	};
get_skill(214302) -> 
	#skill_data{
		bid = 214302
		,name = ?T("灵魂挽歌")
		,owner = ?T("哈迪斯")
		,group = 21430
		,next_id = 214303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2143002,2143201]
	};
get_skill(214303) -> 
	#skill_data{
		bid = 214303
		,name = ?T("灵魂挽歌")
		,owner = ?T("哈迪斯")
		,group = 21430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2143003,2143201,2143301]
	};
get_skill(214401) -> 
	#skill_data{
		bid = 214401
		,name = ?T("幽冥主宰")
		,owner = ?T("哈迪斯")
		,group = 21440
		,next_id = 214402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_other_dead_once
		,target = self
		,count = 1
		,effect_list = [2144001,2144101]
		,priority = 1
	};
get_skill(214402) -> 
	#skill_data{
		bid = 214402
		,name = ?T("幽冥主宰")
		,owner = ?T("哈迪斯")
		,group = 21440
		,next_id = 214403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_other_dead_once
		,target = self
		,count = 1
		,effect_list = [2144002,2144102]
		,priority = 1
	};
get_skill(214403) -> 
	#skill_data{
		bid = 214403
		,name = ?T("幽冥主宰")
		,owner = ?T("哈迪斯")
		,group = 21440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_other_dead_once
		,target = self
		,count = 1
		,effect_list = [2144003,2144103]
		,priority = 1
	};
get_skill(215001) -> 
	#skill_data{
		bid = 215001
		,name = ?T("普通攻击")
		,owner = ?T("花精灵")
		,group = 21500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2150001]
	};
get_skill(215101) -> 
	#skill_data{
		bid = 215101
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151001,2151101]
	};
get_skill(215102) -> 
	#skill_data{
		bid = 215102
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151002,2151101]
	};
get_skill(215103) -> 
	#skill_data{
		bid = 215103
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151003,2151101]
	};
get_skill(215104) -> 
	#skill_data{
		bid = 215104
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151004,2151101]
	};
get_skill(215105) -> 
	#skill_data{
		bid = 215105
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151005,2151101]
	};
get_skill(215106) -> 
	#skill_data{
		bid = 215106
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151006,2151101]
	};
get_skill(215107) -> 
	#skill_data{
		bid = 215107
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151007,2151101]
	};
get_skill(215108) -> 
	#skill_data{
		bid = 215108
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151008,2151101]
	};
get_skill(215109) -> 
	#skill_data{
		bid = 215109
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 215110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151009,2151101]
	};
get_skill(215110) -> 
	#skill_data{
		bid = 215110
		,name = ?T("落花祝福")
		,owner = ?T("花精灵")
		,group = 21510
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2151010,2151101]
	};
get_skill(215201) -> 
	#skill_data{
		bid = 215201
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152001]
	};
get_skill(215202) -> 
	#skill_data{
		bid = 215202
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152002]
	};
get_skill(215203) -> 
	#skill_data{
		bid = 215203
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152003]
	};
get_skill(215204) -> 
	#skill_data{
		bid = 215204
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152004]
	};
get_skill(215205) -> 
	#skill_data{
		bid = 215205
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152005]
	};
get_skill(215206) -> 
	#skill_data{
		bid = 215206
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152006]
	};
get_skill(215207) -> 
	#skill_data{
		bid = 215207
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152007]
	};
get_skill(215208) -> 
	#skill_data{
		bid = 215208
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152008]
	};
get_skill(215209) -> 
	#skill_data{
		bid = 215209
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 215210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152009]
	};
get_skill(215210) -> 
	#skill_data{
		bid = 215210
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 21520
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2152010]
	};
get_skill(215301) -> 
	#skill_data{
		bid = 215301
		,name = ?T("普通攻击")
		,owner = ?T("花精灵")
		,group = 21530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2153001]
	};
get_skill(216001) -> 
	#skill_data{
		bid = 216001
		,name = ?T("普通攻击")
		,owner = ?T("娜迦公主")
		,group = 21600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2160001]
	};
get_skill(216101) -> 
	#skill_data{
		bid = 216101
		,name = ?T("深海祝福")
		,owner = ?T("娜迦公主")
		,group = 21610
		,next_id = 216102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2161001]
	};
get_skill(216102) -> 
	#skill_data{
		bid = 216102
		,name = ?T("深海祝福")
		,owner = ?T("娜迦公主")
		,group = 21610
		,next_id = 216103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2161002]
	};
get_skill(216103) -> 
	#skill_data{
		bid = 216103
		,name = ?T("深海祝福")
		,owner = ?T("娜迦公主")
		,group = 21610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2161003]
	};
get_skill(216151) -> 
	#skill_data{
		bid = 216151
		,name = ?T("深海祝福")
		,owner = ?T("娜迦公主")
		,group = 21615
		,next_id = 216152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2161001,2161301,2161401]
	};
get_skill(216152) -> 
	#skill_data{
		bid = 216152
		,name = ?T("深海祝福")
		,owner = ?T("娜迦公主")
		,group = 21615
		,next_id = 216153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2161002,2161302,2161402]
	};
get_skill(216153) -> 
	#skill_data{
		bid = 216153
		,name = ?T("深海祝福")
		,owner = ?T("娜迦公主")
		,group = 21615
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2161003,2161303,2161403]
	};
get_skill(216201) -> 
	#skill_data{
		bid = 216201
		,name = ?T("娜迦血统")
		,owner = ?T("娜迦公主")
		,group = 21620
		,next_id = 216202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,150}]
	};
get_skill(216202) -> 
	#skill_data{
		bid = 216202
		,name = ?T("娜迦血统")
		,owner = ?T("娜迦公主")
		,group = 21620
		,next_id = 216203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,250},{cure,50}]
	};
get_skill(216203) -> 
	#skill_data{
		bid = 216203
		,name = ?T("娜迦血统")
		,owner = ?T("娜迦公主")
		,group = 21620
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,350},{cure,100}]
	};
get_skill(216301) -> 
	#skill_data{
		bid = 216301
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21630
		,next_id = 216302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163101,2163001]
	};
get_skill(216302) -> 
	#skill_data{
		bid = 216302
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21630
		,next_id = 216303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163102,2163002]
	};
get_skill(216303) -> 
	#skill_data{
		bid = 216303
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163103,2163003]
	};
get_skill(216311) -> 
	#skill_data{
		bid = 216311
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21631
		,next_id = 216312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163101,2163001,2162001]
	};
get_skill(216312) -> 
	#skill_data{
		bid = 216312
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21631
		,next_id = 216313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163102,2163002,2162001]
	};
get_skill(216313) -> 
	#skill_data{
		bid = 216313
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21631
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163103,2163003,2162001]
	};
get_skill(216321) -> 
	#skill_data{
		bid = 216321
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21632
		,next_id = 216322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163101,2163001,2162002]
	};
get_skill(216322) -> 
	#skill_data{
		bid = 216322
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21632
		,next_id = 216323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163102,2163002,2162002]
	};
get_skill(216323) -> 
	#skill_data{
		bid = 216323
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21632
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163103,2163003,2162002]
	};
get_skill(216331) -> 
	#skill_data{
		bid = 216331
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21633
		,next_id = 216332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163101,2163001,2162003]
	};
get_skill(216332) -> 
	#skill_data{
		bid = 216332
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21633
		,next_id = 216333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163102,2163002,2162003]
	};
get_skill(216333) -> 
	#skill_data{
		bid = 216333
		,name = ?T("潮汐号角")
		,owner = ?T("娜迦公主")
		,group = 21633
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2163103,2163003,2162003]
	};
get_skill(216401) -> 
	#skill_data{
		bid = 216401
		,name = ?T("海潮回音")
		,owner = ?T("娜迦公主")
		,group = 21640
		,next_id = 216402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{21630,21631}]
	};
get_skill(216402) -> 
	#skill_data{
		bid = 216402
		,name = ?T("海潮回音")
		,owner = ?T("娜迦公主")
		,group = 21640
		,next_id = 216403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{21630,21632}]
	};
get_skill(216403) -> 
	#skill_data{
		bid = 216403
		,name = ?T("海潮回音")
		,owner = ?T("娜迦公主")
		,group = 21640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{21630,21633}]
	};
get_skill(217001) -> 
	#skill_data{
		bid = 217001
		,name = ?T("普通攻击")
		,owner = ?T("德鲁伊")
		,group = 21700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2170001]
	};
get_skill(217101) -> 
	#skill_data{
		bid = 217101
		,name = ?T("宁静")
		,owner = ?T("德鲁伊")
		,group = 21710
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2171001]
	};
get_skill(217201) -> 
	#skill_data{
		bid = 217201
		,name = ?T("森林庇佑")
		,owner = ?T("德鲁伊")
		,group = 21720
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{atk_per,50}]
	};
get_skill(217301) -> 
	#skill_data{
		bid = 217301
		,name = ?T("自然圣杯")
		,owner = ?T("德鲁伊")
		,group = 21730
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2173001,2173002]
	};
get_skill(217901) -> 
	#skill_data{
		bid = 217901
		,name = ?T("普通攻击")
		,owner = ?T("德鲁伊")
		,group = 21790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2179001]
	};
get_skill(218001) -> 
	#skill_data{
		bid = 218001
		,name = ?T("普通攻击")
		,owner = ?T("破坏者")
		,group = 21800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2180001]
	};
get_skill(218101) -> 
	#skill_data{
		bid = 218101
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181001,2181101]
	};
get_skill(218102) -> 
	#skill_data{
		bid = 218102
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181002,2181102]
	};
get_skill(218103) -> 
	#skill_data{
		bid = 218103
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218104
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181003,2181103]
	};
get_skill(218104) -> 
	#skill_data{
		bid = 218104
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218105
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181004,2181104]
	};
get_skill(218105) -> 
	#skill_data{
		bid = 218105
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218106
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181005,2181105]
	};
get_skill(218106) -> 
	#skill_data{
		bid = 218106
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218107
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181006,2181106]
	};
get_skill(218107) -> 
	#skill_data{
		bid = 218107
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218108
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181007,2181107]
	};
get_skill(218108) -> 
	#skill_data{
		bid = 218108
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218109
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181008,2181108]
	};
get_skill(218109) -> 
	#skill_data{
		bid = 218109
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 218110
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181009,2181109]
	};
get_skill(218110) -> 
	#skill_data{
		bid = 218110
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 21810
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2181010,2181110]
	};
get_skill(218201) -> 
	#skill_data{
		bid = 218201
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182001]
	};
get_skill(218202) -> 
	#skill_data{
		bid = 218202
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182002]
	};
get_skill(218203) -> 
	#skill_data{
		bid = 218203
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218204
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182003]
	};
get_skill(218204) -> 
	#skill_data{
		bid = 218204
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218205
		,min_play_time = 800
		,level = 4
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182004]
	};
get_skill(218205) -> 
	#skill_data{
		bid = 218205
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218206
		,min_play_time = 800
		,level = 5
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182005]
	};
get_skill(218206) -> 
	#skill_data{
		bid = 218206
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218207
		,min_play_time = 800
		,level = 6
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182006]
	};
get_skill(218207) -> 
	#skill_data{
		bid = 218207
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218208
		,min_play_time = 800
		,level = 7
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182007]
	};
get_skill(218208) -> 
	#skill_data{
		bid = 218208
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218209
		,min_play_time = 800
		,level = 8
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182008]
	};
get_skill(218209) -> 
	#skill_data{
		bid = 218209
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 218210
		,min_play_time = 800
		,level = 9
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182009]
	};
get_skill(218210) -> 
	#skill_data{
		bid = 218210
		,name = ?T("腐尸毒")
		,owner = ?T("破坏者")
		,group = 21820
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [2182010]
	};
get_skill(218301) -> 
	#skill_data{
		bid = 218301
		,name = ?T("普通攻击")
		,owner = ?T("破坏者")
		,group = 21830
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2183001]
	};
get_skill(219001) -> 
	#skill_data{
		bid = 219001
		,name = ?T("普通攻击")
		,owner = ?T("圣锤提尔")
		,group = 21900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2190001]
	};
get_skill(219101) -> 
	#skill_data{
		bid = 219101
		,name = ?T("野蛮咆哮")
		,owner = ?T("圣锤提尔")
		,group = 21910
		,next_id = 219102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2191001]
	};
get_skill(219102) -> 
	#skill_data{
		bid = 219102
		,name = ?T("野蛮咆哮")
		,owner = ?T("圣锤提尔")
		,group = 21910
		,next_id = 219103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2191002]
	};
get_skill(219103) -> 
	#skill_data{
		bid = 219103
		,name = ?T("野蛮咆哮")
		,owner = ?T("圣锤提尔")
		,group = 21910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2191003]
	};
get_skill(219201) -> 
	#skill_data{
		bid = 219201
		,name = ?T("重锤")
		,owner = ?T("圣锤提尔")
		,group = 21920
		,next_id = 219202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2192001]
	};
get_skill(219202) -> 
	#skill_data{
		bid = 219202
		,name = ?T("重锤")
		,owner = ?T("圣锤提尔")
		,group = 21920
		,next_id = 219203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2192002]
	};
get_skill(219203) -> 
	#skill_data{
		bid = 219203
		,name = ?T("重锤")
		,owner = ?T("圣锤提尔")
		,group = 21920
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2192003]
	};
get_skill(219301) -> 
	#skill_data{
		bid = 219301
		,name = ?T("普通攻击")
		,owner = ?T("圣锤提尔")
		,group = 21930
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2193001]
	};
get_skill(220001) -> 
	#skill_data{
		bid = 220001
		,name = ?T("普通攻击")
		,owner = ?T("波塞冬")
		,group = 22000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2200001]
	};
get_skill(220021) -> 
	#skill_data{
		bid = 220021
		,name = ?T("普通攻击")
		,owner = ?T("波塞冬")
		,group = 22001
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2200001,2204001]
	};
get_skill(220031) -> 
	#skill_data{
		bid = 220031
		,name = ?T("普通攻击")
		,owner = ?T("波塞冬")
		,group = 22002
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2200001,2204002]
	};
get_skill(220041) -> 
	#skill_data{
		bid = 220041
		,name = ?T("普通攻击")
		,owner = ?T("波塞冬")
		,group = 22003
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2200001,2204003]
	};
get_skill(220101) -> 
	#skill_data{
		bid = 220101
		,name = ?T("崩裂戟击")
		,owner = ?T("波塞冬")
		,group = 22010
		,next_id = 220102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2201001,2201101]
	};
get_skill(220102) -> 
	#skill_data{
		bid = 220102
		,name = ?T("崩裂戟击")
		,owner = ?T("波塞冬")
		,group = 22010
		,next_id = 220103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2201002,2201102]
	};
get_skill(220103) -> 
	#skill_data{
		bid = 220103
		,name = ?T("崩裂戟击")
		,owner = ?T("波塞冬")
		,group = 22010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2201003,2201103]
	};
get_skill(220201) -> 
	#skill_data{
		bid = 220201
		,name = ?T("海神之力")
		,owner = ?T("波塞冬")
		,group = 22020
		,next_id = 220202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(220202) -> 
	#skill_data{
		bid = 220202
		,name = ?T("海神之力")
		,owner = ?T("波塞冬")
		,group = 22020
		,next_id = 220203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(220203) -> 
	#skill_data{
		bid = 220203
		,name = ?T("海神之力")
		,owner = ?T("波塞冬")
		,group = 22020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [2202003]
		,add_attr = [{atk_per,400},{hp_max_per,200},{crit_rate,150}]
	};
get_skill(220301) -> 
	#skill_data{
		bid = 220301
		,name = ?T("盛怒巨浪")
		,owner = ?T("波塞冬")
		,group = 22030
		,next_id = 220302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2203001]
	};
get_skill(220302) -> 
	#skill_data{
		bid = 220302
		,name = ?T("盛怒巨浪")
		,owner = ?T("波塞冬")
		,group = 22030
		,next_id = 220303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2203002]
	};
get_skill(220303) -> 
	#skill_data{
		bid = 220303
		,name = ?T("盛怒巨浪")
		,owner = ?T("波塞冬")
		,group = 22030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2203003]
	};
get_skill(220401) -> 
	#skill_data{
		bid = 220401
		,name = ?T("深海战意")
		,owner = ?T("波塞冬")
		,group = 22040
		,next_id = 220402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [2204001]
	};
get_skill(220402) -> 
	#skill_data{
		bid = 220402
		,name = ?T("深海战意")
		,owner = ?T("波塞冬")
		,group = 22040
		,next_id = 220403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [2204002]
	};
get_skill(220403) -> 
	#skill_data{
		bid = 220403
		,name = ?T("深海战意")
		,owner = ?T("波塞冬")
		,group = 22040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [2204003]
	};
get_skill(220351) -> 
	#skill_data{
		bid = 220351
		,name = ?T("盛怒巨浪")
		,owner = ?T("波塞冬")
		,group = 22035
		,next_id = 220352
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2203501]
	};
get_skill(220352) -> 
	#skill_data{
		bid = 220352
		,name = ?T("盛怒巨浪")
		,owner = ?T("波塞冬")
		,group = 22035
		,next_id = 220353
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2203502]
	};
get_skill(220353) -> 
	#skill_data{
		bid = 220353
		,name = ?T("盛怒巨浪")
		,owner = ?T("波塞冬")
		,group = 22035
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2203503]
	};
get_skill(221001) -> 
	#skill_data{
		bid = 221001
		,name = ?T("普通攻击")
		,owner = ?T("游侠射手")
		,group = 22100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2210001]
	};
get_skill(221101) -> 
	#skill_data{
		bid = 221101
		,name = ?T("飓风箭阵")
		,owner = ?T("游侠射手")
		,group = 22110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2211001,2211101]
	};
get_skill(221201) -> 
	#skill_data{
		bid = 221201
		,name = ?T("百发百中")
		,owner = ?T("游侠射手")
		,group = 22120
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
get_skill(221901) -> 
	#skill_data{
		bid = 221901
		,name = ?T("普通攻击")
		,owner = ?T("游侠射手")
		,group = 22190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2219001]
	};
get_skill(222001) -> 
	#skill_data{
		bid = 222001
		,name = ?T("普通攻击")
		,owner = ?T("路西法")
		,group = 22200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2220001]
	};
get_skill(222101) -> 
	#skill_data{
		bid = 222101
		,name = ?T("堕落之剑")
		,owner = ?T("路西法")
		,group = 22210
		,next_id = 222102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2221001]
	};
get_skill(222102) -> 
	#skill_data{
		bid = 222102
		,name = ?T("堕落之剑")
		,owner = ?T("路西法")
		,group = 22210
		,next_id = 222103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2221002]
	};
get_skill(222103) -> 
	#skill_data{
		bid = 222103
		,name = ?T("堕落之剑")
		,owner = ?T("路西法")
		,group = 22210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2221003]
	};
get_skill(222201) -> 
	#skill_data{
		bid = 222201
		,name = ?T("深渊之心")
		,owner = ?T("路西法")
		,group = 22220
		,next_id = 222202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,50}]
	};
get_skill(222202) -> 
	#skill_data{
		bid = 222202
		,name = ?T("深渊之心")
		,owner = ?T("路西法")
		,group = 22220
		,next_id = 222203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(222203) -> 
	#skill_data{
		bid = 222203
		,name = ?T("深渊之心")
		,owner = ?T("路西法")
		,group = 22220
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150}]
	};
get_skill(222301) -> 
	#skill_data{
		bid = 222301
		,name = ?T("堕落斩")
		,owner = ?T("路西法")
		,group = 22230
		,next_id = 222302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2223001]
	};
get_skill(222302) -> 
	#skill_data{
		bid = 222302
		,name = ?T("堕落斩")
		,owner = ?T("路西法")
		,group = 22230
		,next_id = 222303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2223002]
	};
get_skill(222303) -> 
	#skill_data{
		bid = 222303
		,name = ?T("堕落斩")
		,owner = ?T("路西法")
		,group = 22230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2223003,2223101]
	};
get_skill(223001) -> 
	#skill_data{
		bid = 223001
		,name = ?T("普通攻击")
		,owner = ?T("吸血伯爵")
		,group = 22300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2230001]
	};
get_skill(223101) -> 
	#skill_data{
		bid = 223101
		,name = ?T("鲜血之拥")
		,owner = ?T("吸血伯爵")
		,group = 22310
		,next_id = 223102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2231001,2231101,2231301]
	};
get_skill(223102) -> 
	#skill_data{
		bid = 223102
		,name = ?T("鲜血之拥")
		,owner = ?T("吸血伯爵")
		,group = 22310
		,next_id = 223103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2231002,2231102,2231202,2231302]
	};
get_skill(223103) -> 
	#skill_data{
		bid = 223103
		,name = ?T("鲜血之拥")
		,owner = ?T("吸血伯爵")
		,group = 22310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2231003,2231103,2231203,2231303]
	};
get_skill(223201) -> 
	#skill_data{
		bid = 223201
		,name = ?T("血色荣耀")
		,owner = ?T("吸血伯爵")
		,group = 22320
		,next_id = 223202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,50}]
	};
get_skill(223202) -> 
	#skill_data{
		bid = 223202
		,name = ?T("血色荣耀")
		,owner = ?T("吸血伯爵")
		,group = 22320
		,next_id = 223203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(223203) -> 
	#skill_data{
		bid = 223203
		,name = ?T("血色荣耀")
		,owner = ?T("吸血伯爵")
		,group = 22320
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150}]
	};
get_skill(223301) -> 
	#skill_data{
		bid = 223301
		,name = ?T("血族附魂")
		,owner = ?T("吸血伯爵")
		,group = 22330
		,next_id = 223302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2233201,2233001]
	};
get_skill(223302) -> 
	#skill_data{
		bid = 223302
		,name = ?T("血族附魂")
		,owner = ?T("吸血伯爵")
		,group = 22330
		,next_id = 223303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2233201,2233002,2233101]
	};
get_skill(223303) -> 
	#skill_data{
		bid = 223303
		,name = ?T("血族附魂")
		,owner = ?T("吸血伯爵")
		,group = 22330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2233201,2233003,2233101]
	};
get_skill(223901) -> 
	#skill_data{
		bid = 223901
		,name = ?T("假战斗普攻")
		,owner = ?T("吸血伯爵")
		,group = 22390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2239001]
	};
get_skill(224001) -> 
	#skill_data{
		bid = 224001
		,name = ?T("普通攻击")
		,owner = ?T("炎魔之王")
		,group = 22400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2240001]
	};
get_skill(224011) -> 
	#skill_data{
		bid = 224011
		,name = ?T("普通攻击")
		,owner = ?T("炎魔之王")
		,group = 22401
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2240101]
	};
get_skill(224101) -> 
	#skill_data{
		bid = 224101
		,name = ?T("熔岩爆裂")
		,owner = ?T("炎魔之王")
		,group = 22410
		,next_id = 224102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2241001,2241101]
	};
get_skill(224102) -> 
	#skill_data{
		bid = 224102
		,name = ?T("熔岩爆裂")
		,owner = ?T("炎魔之王")
		,group = 22410
		,next_id = 224103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2241002,2241101]
	};
get_skill(224103) -> 
	#skill_data{
		bid = 224103
		,name = ?T("熔岩爆裂")
		,owner = ?T("炎魔之王")
		,group = 22410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2241003,2241101]
	};
get_skill(224201) -> 
	#skill_data{
		bid = 224201
		,name = ?T("暴怒之炎")
		,owner = ?T("炎魔之王")
		,group = 22420
		,next_id = 224202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(224202) -> 
	#skill_data{
		bid = 224202
		,name = ?T("暴怒之炎")
		,owner = ?T("炎魔之王")
		,group = 22420
		,next_id = 224203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(224203) -> 
	#skill_data{
		bid = 224203
		,name = ?T("暴怒之炎")
		,owner = ?T("炎魔之王")
		,group = 22420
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
get_skill(224301) -> 
	#skill_data{
		bid = 224301
		,name = ?T("焚世烈焰")
		,owner = ?T("炎魔之王")
		,group = 22430
		,next_id = 224302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2243001,2241101]
	};
get_skill(224302) -> 
	#skill_data{
		bid = 224302
		,name = ?T("焚世烈焰")
		,owner = ?T("炎魔之王")
		,group = 22430
		,next_id = 224303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2243002,2241101]
	};
get_skill(224303) -> 
	#skill_data{
		bid = 224303
		,name = ?T("焚世烈焰")
		,owner = ?T("炎魔之王")
		,group = 22430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2243003,2241101]
	};
get_skill(224401) -> 
	#skill_data{
		bid = 224401
		,name = ?T("烈焰掌控")
		,owner = ?T("炎魔之王")
		,group = 22440
		,next_id = 224402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [2244001]
	};
get_skill(224402) -> 
	#skill_data{
		bid = 224402
		,name = ?T("烈焰掌控")
		,owner = ?T("炎魔之王")
		,group = 22440
		,next_id = 224403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [2244002]
	};
get_skill(224403) -> 
	#skill_data{
		bid = 224403
		,name = ?T("烈焰掌控")
		,owner = ?T("炎魔之王")
		,group = 22440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [2244003]
		,skill_changed = [{22400,22401}]
	};
get_skill(225001) -> 
	#skill_data{
		bid = 225001
		,name = ?T("普通攻击")
		,owner = ?T("埃恩德隆")
		,group = 22500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2250001]
	};
get_skill(225101) -> 
	#skill_data{
		bid = 225101
		,name = ?T("死灵攻击")
		,owner = ?T("埃恩德隆")
		,group = 22510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2251001,2251101]
	};
get_skill(225201) -> 
	#skill_data{
		bid = 225201
		,name = ?T("死灵附体")
		,owner = ?T("埃恩德隆")
		,group = 22520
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
get_skill(225901) -> 
	#skill_data{
		bid = 225901
		,name = ?T("普通攻击")
		,owner = ?T("埃恩德隆")
		,group = 22590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2259001]
	};
get_skill(226001) -> 
	#skill_data{
		bid = 226001
		,name = ?T("普通攻击")
		,owner = ?T("冰霜巨龙")
		,group = 22600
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
get_skill(226101) -> 
	#skill_data{
		bid = 226101
		,name = ?T("冷锋冲击")
		,owner = ?T("冰霜巨龙")
		,group = 22610
		,next_id = 226102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2261001]
	};
get_skill(226102) -> 
	#skill_data{
		bid = 226102
		,name = ?T("冷锋冲击")
		,owner = ?T("冰霜巨龙")
		,group = 22610
		,next_id = 226103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2261002]
	};
get_skill(226103) -> 
	#skill_data{
		bid = 226103
		,name = ?T("冷锋冲击")
		,owner = ?T("冰霜巨龙")
		,group = 22610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2261003,2261011]
	};
get_skill(226201) -> 
	#skill_data{
		bid = 226201
		,name = ?T("巨龙之躯")
		,owner = ?T("冰霜巨龙")
		,group = 22620
		,next_id = 226202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,150},{speed,10}]
	};
get_skill(226202) -> 
	#skill_data{
		bid = 226202
		,name = ?T("巨龙之躯")
		,owner = ?T("冰霜巨龙")
		,group = 22620
		,next_id = 226203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,250},{speed,15}]
	};
get_skill(226203) -> 
	#skill_data{
		bid = 226203
		,name = ?T("巨龙之躯")
		,owner = ?T("冰霜巨龙")
		,group = 22620
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,350},{speed,20}]
	};
get_skill(226301) -> 
	#skill_data{
		bid = 226301
		,name = ?T("寒霜龙息")
		,owner = ?T("冰霜巨龙")
		,group = 22630
		,next_id = 226302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2263001]
	};
get_skill(226302) -> 
	#skill_data{
		bid = 226302
		,name = ?T("寒霜龙息")
		,owner = ?T("冰霜巨龙")
		,group = 22630
		,next_id = 226303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2263002]
	};
get_skill(226303) -> 
	#skill_data{
		bid = 226303
		,name = ?T("寒霜龙息")
		,owner = ?T("冰霜巨龙")
		,group = 22630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2263003]
	};
get_skill(226401) -> 
	#skill_data{
		bid = 226401
		,name = ?T("极寒气息")
		,owner = ?T("冰霜巨龙")
		,group = 22640
		,next_id = 226402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [2264001]
	};
get_skill(226402) -> 
	#skill_data{
		bid = 226402
		,name = ?T("极寒气息")
		,owner = ?T("冰霜巨龙")
		,group = 22640
		,next_id = 226403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [2264002]
	};
get_skill(226403) -> 
	#skill_data{
		bid = 226403
		,name = ?T("极寒气息")
		,owner = ?T("冰霜巨龙")
		,group = 22640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [2264003]
	};
get_skill(226901) -> 
	#skill_data{
		bid = 226901
		,name = ?T("假战斗普攻")
		,owner = ?T("冰霜巨龙")
		,group = 22690
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2269001]
	};
get_skill(227001) -> 
	#skill_data{
		bid = 227001
		,name = ?T("普通攻击")
		,owner = ?T("蛇女墨莎")
		,group = 22700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2270001]
	};
get_skill(227101) -> 
	#skill_data{
		bid = 227101
		,name = ?T("秘术银蛇")
		,owner = ?T("蛇女墨莎")
		,group = 22710
		,next_id = 227102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [2271001]
	};
get_skill(227102) -> 
	#skill_data{
		bid = 227102
		,name = ?T("秘术银蛇")
		,owner = ?T("蛇女墨莎")
		,group = 22710
		,next_id = 227103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [2271002]
	};
get_skill(227103) -> 
	#skill_data{
		bid = 227103
		,name = ?T("秘术银蛇")
		,owner = ?T("蛇女墨莎")
		,group = 22710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [2271003,2271101]
	};
get_skill(227201) -> 
	#skill_data{
		bid = 227201
		,name = ?T("诅咒蛇蜕")
		,owner = ?T("蛇女墨莎")
		,group = 22720
		,next_id = 227202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,50}]
	};
get_skill(227202) -> 
	#skill_data{
		bid = 227202
		,name = ?T("诅咒蛇蜕")
		,owner = ?T("蛇女墨莎")
		,group = 22720
		,next_id = 227203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(227203) -> 
	#skill_data{
		bid = 227203
		,name = ?T("诅咒蛇蜕")
		,owner = ?T("蛇女墨莎")
		,group = 22720
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150}]
	};
get_skill(227301) -> 
	#skill_data{
		bid = 227301
		,name = ?T("石化凝视")
		,owner = ?T("蛇女墨莎")
		,group = 22730
		,next_id = 227302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2273001,2273101,2273201]
	};
get_skill(227302) -> 
	#skill_data{
		bid = 227302
		,name = ?T("石化凝视")
		,owner = ?T("蛇女墨莎")
		,group = 22730
		,next_id = 227303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2273002,2273102,2273202]
	};
get_skill(227303) -> 
	#skill_data{
		bid = 227303
		,name = ?T("石化凝视")
		,owner = ?T("蛇女墨莎")
		,group = 22730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2273003,2273103,2273203]
	};
get_skill(227901) -> 
	#skill_data{
		bid = 227901
		,name = ?T("普通攻击")
		,owner = ?T("蛇女墨莎")
		,group = 22790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2279001]
	};
get_skill(228001) -> 
	#skill_data{
		bid = 228001
		,name = ?T("普通攻击")
		,owner = ?T("光明牧师")
		,group = 22800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2280001]
	};
get_skill(228101) -> 
	#skill_data{
		bid = 228101
		,name = ?T("光之印记")
		,owner = ?T("光明牧师")
		,group = 22810
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_ally
		,count = 1
		,effect_list = [2281001,2281101]
	};
get_skill(228201) -> 
	#skill_data{
		bid = 228201
		,name = ?T("圣光之道")
		,owner = ?T("光明牧师")
		,group = 22820
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,100}]
	};
get_skill(228301) -> 
	#skill_data{
		bid = 228301
		,name = ?T("神圣乐章")
		,owner = ?T("光明牧师")
		,group = 22830
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2283001]
	};
get_skill(229001) -> 
	#skill_data{
		bid = 229001
		,name = ?T("普通攻击")
		,owner = ?T("吟游诗人（弃用）")
		,group = 22900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2290001]
	};
get_skill(229101) -> 
	#skill_data{
		bid = 229101
		,name = ?T("镇魂神曲")
		,owner = ?T("吟游诗人（弃用）")
		,group = 22910
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2291001]
	};
get_skill(229201) -> 
	#skill_data{
		bid = 229201
		,name = ?T("鼓舞")
		,owner = ?T("吟游诗人（弃用）")
		,group = 22920
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_speed
		,target = alive_ally
		,count = 1
		,effect_list = [2292001,2292002]
	};
get_skill(229301) -> 
	#skill_data{
		bid = 229301
		,name = ?T("完美旋律")
		,owner = ?T("吟游诗人（弃用）")
		,group = 22930
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{speed,10},{hp_max_per,100}]
	};
get_skill(230001) -> 
	#skill_data{
		bid = 230001
		,name = ?T("普通攻击")
		,owner = ?T("水元素")
		,group = 23000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2300001]
	};
get_skill(230101) -> 
	#skill_data{
		bid = 230101
		,name = ?T("浪击")
		,owner = ?T("水元素")
		,group = 23010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2301001]
	};
get_skill(230201) -> 
	#skill_data{
		bid = 230201
		,name = ?T("水元")
		,owner = ?T("水元素")
		,group = 23020
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,50},{crit_ratio,100}]
	};
get_skill(230301) -> 
	#skill_data{
		bid = 230301
		,name = ?T("千里冰封")
		,owner = ?T("水元素")
		,group = 23030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2303001,2303201,2303101]
	};
get_skill(240001) -> 
	#skill_data{
		bid = 240001
		,name = ?T("普通攻击")
		,owner = ?T("阿瑞斯")
		,group = 24000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2400001]
	};
get_skill(240101) -> 
	#skill_data{
		bid = 240101
		,name = ?T("战争之矛")
		,owner = ?T("阿瑞斯")
		,group = 24010
		,next_id = 240102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2401001]
	};
get_skill(240102) -> 
	#skill_data{
		bid = 240102
		,name = ?T("战争之矛")
		,owner = ?T("阿瑞斯")
		,group = 24010
		,next_id = 240103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2401002,2401102]
	};
get_skill(240103) -> 
	#skill_data{
		bid = 240103
		,name = ?T("战争之矛")
		,owner = ?T("阿瑞斯")
		,group = 24010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2401003,2401103]
	};
get_skill(240201) -> 
	#skill_data{
		bid = 240201
		,name = ?T("战意")
		,owner = ?T("阿瑞斯")
		,group = 24020
		,next_id = 240202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{hp_max_per,100},{def_per,50}]
	};
get_skill(240202) -> 
	#skill_data{
		bid = 240202
		,name = ?T("战意")
		,owner = ?T("阿瑞斯")
		,group = 24020
		,next_id = 240203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{hp_max_per,200},{def_per,100}]
	};
get_skill(240203) -> 
	#skill_data{
		bid = 240203
		,name = ?T("战意")
		,owner = ?T("阿瑞斯")
		,group = 24020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{hp_max_per,300},{def_per,150}]
	};
get_skill(240301) -> 
	#skill_data{
		bid = 240301
		,name = ?T("战神降临")
		,owner = ?T("阿瑞斯")
		,group = 24030
		,next_id = 240302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2403001]
	};
get_skill(240302) -> 
	#skill_data{
		bid = 240302
		,name = ?T("战神降临")
		,owner = ?T("阿瑞斯")
		,group = 24030
		,next_id = 240303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2403002]
	};
get_skill(240303) -> 
	#skill_data{
		bid = 240303
		,name = ?T("战神降临")
		,owner = ?T("阿瑞斯")
		,group = 24030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2403003]
	};
get_skill(240901) -> 
	#skill_data{
		bid = 240901
		,name = ?T("普通攻击")
		,owner = ?T("阿瑞斯")
		,group = 24090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2409001]
	};
get_skill(241001) -> 
	#skill_data{
		bid = 241001
		,name = ?T("普通攻击")
		,owner = ?T("盖亚")
		,group = 24100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2410001]
	};
get_skill(241101) -> 
	#skill_data{
		bid = 241101
		,name = ?T("大地神击")
		,owner = ?T("盖亚")
		,group = 24110
		,next_id = 241102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2411001]
	};
get_skill(241102) -> 
	#skill_data{
		bid = 241102
		,name = ?T("大地神击")
		,owner = ?T("盖亚")
		,group = 24110
		,next_id = 241103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2411002]
	};
get_skill(241103) -> 
	#skill_data{
		bid = 241103
		,name = ?T("大地神击")
		,owner = ?T("盖亚")
		,group = 24110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2411003,2411101]
	};
get_skill(241201) -> 
	#skill_data{
		bid = 241201
		,name = ?T("地神之力")
		,owner = ?T("盖亚")
		,group = 24120
		,next_id = 241202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{def_per,100}]
	};
get_skill(241202) -> 
	#skill_data{
		bid = 241202
		,name = ?T("地神之力")
		,owner = ?T("盖亚")
		,group = 24120
		,next_id = 241203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{def_per,150}]
	};
get_skill(241203) -> 
	#skill_data{
		bid = 241203
		,name = ?T("地神之力")
		,owner = ?T("盖亚")
		,group = 24120
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{def_per,200}]
	};
get_skill(241401) -> 
	#skill_data{
		bid = 241401
		,name = ?T("秩序守护")
		,owner = ?T("盖亚")
		,group = 24140
		,next_id = 241402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,best_target = min_hp_per
		,trigger_condition = when_round_end
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [2414001]
	};
get_skill(241402) -> 
	#skill_data{
		bid = 241402
		,name = ?T("秩序守护")
		,owner = ?T("盖亚")
		,group = 24140
		,next_id = 241403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,best_target = min_hp_per
		,trigger_condition = when_round_end
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [2414002]
	};
get_skill(241403) -> 
	#skill_data{
		bid = 241403
		,name = ?T("秩序守护")
		,owner = ?T("盖亚")
		,group = 24140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,best_target = min_hp_per
		,trigger_condition = when_round_end
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [2414003]
	};
get_skill(242001) -> 
	#skill_data{
		bid = 242001
		,name = ?T("普通攻击")
		,owner = ?T("魅魔女王")
		,group = 24200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2420001]
	};
get_skill(242101) -> 
	#skill_data{
		bid = 242101
		,name = ?T("切割")
		,owner = ?T("魅魔女王")
		,group = 24210
		,next_id = 242102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2421001,2421101,2421201]
	};
get_skill(242102) -> 
	#skill_data{
		bid = 242102
		,name = ?T("切割")
		,owner = ?T("魅魔女王")
		,group = 24210
		,next_id = 242103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2421002,2421102,2421202]
	};
get_skill(242103) -> 
	#skill_data{
		bid = 242103
		,name = ?T("切割")
		,owner = ?T("魅魔女王")
		,group = 24210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2421003,2421103,2421203]
	};
get_skill(242201) -> 
	#skill_data{
		bid = 242201
		,name = ?T("暗夜魅影")
		,owner = ?T("魅魔女王")
		,group = 24220
		,next_id = 242202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{crit_rate,50}]
	};
get_skill(242202) -> 
	#skill_data{
		bid = 242202
		,name = ?T("暗夜魅影")
		,owner = ?T("魅魔女王")
		,group = 24220
		,next_id = 242203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{crit_rate,100}]
	};
get_skill(242203) -> 
	#skill_data{
		bid = 242203
		,name = ?T("暗夜魅影")
		,owner = ?T("魅魔女王")
		,group = 24220
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,350},{crit_rate,150},{speed,10}]
	};
get_skill(242301) -> 
	#skill_data{
		bid = 242301
		,name = ?T("魅影利刃")
		,owner = ?T("魅魔女王")
		,group = 24230
		,next_id = 242302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2423101,2423201]
	};
get_skill(242302) -> 
	#skill_data{
		bid = 242302
		,name = ?T("魅影利刃")
		,owner = ?T("魅魔女王")
		,group = 24230
		,next_id = 242303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2423001,2423102,2423202]
	};
get_skill(242303) -> 
	#skill_data{
		bid = 242303
		,name = ?T("魅影利刃")
		,owner = ?T("魅魔女王")
		,group = 24230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2423001,2423103,2423203]
	};
get_skill(242401) -> 
	#skill_data{
		bid = 242401
		,name = ?T("致命一击")
		,owner = ?T("魅魔女王")
		,group = 24240
		,next_id = 242402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{crit_ratio,300}]
	};
get_skill(242402) -> 
	#skill_data{
		bid = 242402
		,name = ?T("致命一击")
		,owner = ?T("魅魔女王")
		,group = 24240
		,next_id = 242403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{crit_ratio,400}]
	};
get_skill(242403) -> 
	#skill_data{
		bid = 242403
		,name = ?T("致命一击")
		,owner = ?T("魅魔女王")
		,group = 24240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{crit_ratio,500}]
	};
get_skill(243001) -> 
	#skill_data{
		bid = 243001
		,name = ?T("普通攻击")
		,owner = ?T("少年梅林")
		,group = 24300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2430001]
	};
get_skill(243101) -> 
	#skill_data{
		bid = 243101
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24310
		,next_id = 243102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431001]
	};
get_skill(243102) -> 
	#skill_data{
		bid = 243102
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24310
		,next_id = 243103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431002]
	};
get_skill(243103) -> 
	#skill_data{
		bid = 243103
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431003]
	};
get_skill(243111) -> 
	#skill_data{
		bid = 243111
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24311
		,next_id = 243112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431101]
	};
get_skill(243112) -> 
	#skill_data{
		bid = 243112
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24311
		,next_id = 243113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431102]
	};
get_skill(243113) -> 
	#skill_data{
		bid = 243113
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24311
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431103]
	};
get_skill(243121) -> 
	#skill_data{
		bid = 243121
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24312
		,next_id = 243122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431201]
	};
get_skill(243122) -> 
	#skill_data{
		bid = 243122
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24312
		,next_id = 243123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431202]
	};
get_skill(243123) -> 
	#skill_data{
		bid = 243123
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24312
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431203]
	};
get_skill(243131) -> 
	#skill_data{
		bid = 243131
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24313
		,next_id = 243132
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431301]
	};
get_skill(243132) -> 
	#skill_data{
		bid = 243132
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24313
		,next_id = 243133
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431302]
	};
get_skill(243133) -> 
	#skill_data{
		bid = 243133
		,name = ?T("高压水柱")
		,owner = ?T("少年梅林")
		,group = 24313
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type3
		,target = alive_enemy
		,count = 1
		,effect_list = [2431303]
	};
get_skill(243201) -> 
	#skill_data{
		bid = 243201
		,name = ?T("魔力领域")
		,owner = ?T("少年梅林")
		,group = 24320
		,next_id = 243202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50},{speed,10}]
	};
get_skill(243202) -> 
	#skill_data{
		bid = 243202
		,name = ?T("魔力领域")
		,owner = ?T("少年梅林")
		,group = 24320
		,next_id = 243203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100},{speed,15}]
	};
get_skill(243203) -> 
	#skill_data{
		bid = 243203
		,name = ?T("魔力领域")
		,owner = ?T("少年梅林")
		,group = 24320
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
get_skill(243301) -> 
	#skill_data{
		bid = 243301
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24330
		,next_id = 243302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433001]
	};
get_skill(243302) -> 
	#skill_data{
		bid = 243302
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24330
		,next_id = 243303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433002,2433501]
	};
get_skill(243303) -> 
	#skill_data{
		bid = 243303
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433003,2433501]
	};
get_skill(243311) -> 
	#skill_data{
		bid = 243311
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24331
		,next_id = 243312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433101]
	};
get_skill(243312) -> 
	#skill_data{
		bid = 243312
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24331
		,next_id = 243313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433102,2433501]
	};
get_skill(243313) -> 
	#skill_data{
		bid = 243313
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24331
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433103,2433501]
	};
get_skill(243321) -> 
	#skill_data{
		bid = 243321
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24332
		,next_id = 243322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433201]
	};
get_skill(243322) -> 
	#skill_data{
		bid = 243322
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24332
		,next_id = 243323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433202,2433501]
	};
get_skill(243323) -> 
	#skill_data{
		bid = 243323
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24332
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433203,2433501]
	};
get_skill(243331) -> 
	#skill_data{
		bid = 243331
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24333
		,next_id = 243332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433301]
	};
get_skill(243332) -> 
	#skill_data{
		bid = 243332
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24333
		,next_id = 243333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433302,2433501]
	};
get_skill(243333) -> 
	#skill_data{
		bid = 243333
		,name = ?T("狂风")
		,owner = ?T("少年梅林")
		,group = 24333
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2433303,2433501]
	};
get_skill(243401) -> 
	#skill_data{
		bid = 243401
		,name = ?T("反噬强化")
		,owner = ?T("少年梅林")
		,group = 24340
		,next_id = 243402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{24310,24311},{24330,24331}]
	};
get_skill(243402) -> 
	#skill_data{
		bid = 243402
		,name = ?T("反噬强化")
		,owner = ?T("少年梅林")
		,group = 24340
		,next_id = 243403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{24310,24312},{24330,24332}]
	};
get_skill(243403) -> 
	#skill_data{
		bid = 243403
		,name = ?T("反噬强化")
		,owner = ?T("少年梅林")
		,group = 24340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{24310,24313},{24330,24333}]
	};
get_skill(243901) -> 
	#skill_data{
		bid = 243901
		,name = ?T("假战斗普攻")
		,owner = ?T("少年梅林")
		,group = 24390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2439001]
	};
get_skill(244001) -> 
	#skill_data{
		bid = 244001
		,name = ?T("普通攻击")
		,owner = ?T("阿波罗")
		,group = 24400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2440001]
	};
get_skill(244011) -> 
	#skill_data{
		bid = 244011
		,name = ?T("普通攻击")
		,owner = ?T("阿波罗")
		,group = 24401
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2440101]
	};
get_skill(244101) -> 
	#skill_data{
		bid = 244101
		,name = ?T("烈焰流火")
		,owner = ?T("阿波罗")
		,group = 24410
		,next_id = 244102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2441001]
	};
get_skill(244102) -> 
	#skill_data{
		bid = 244102
		,name = ?T("烈焰流火")
		,owner = ?T("阿波罗")
		,group = 24410
		,next_id = 244103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2441002]
	};
get_skill(244103) -> 
	#skill_data{
		bid = 244103
		,name = ?T("烈焰流火")
		,owner = ?T("阿波罗")
		,group = 24410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2441003]
	};
get_skill(244201) -> 
	#skill_data{
		bid = 244201
		,name = ?T("曜日之主")
		,owner = ?T("阿波罗")
		,group = 24420
		,next_id = 244202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(244202) -> 
	#skill_data{
		bid = 244202
		,name = ?T("曜日之主")
		,owner = ?T("阿波罗")
		,group = 24420
		,next_id = 244203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(244203) -> 
	#skill_data{
		bid = 244203
		,name = ?T("曜日之主")
		,owner = ?T("阿波罗")
		,group = 24420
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
get_skill(244301) -> 
	#skill_data{
		bid = 244301
		,name = ?T("炽热火轮")
		,owner = ?T("阿波罗")
		,group = 24430
		,next_id = 244302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2443001]
	};
get_skill(244302) -> 
	#skill_data{
		bid = 244302
		,name = ?T("炽热火轮")
		,owner = ?T("阿波罗")
		,group = 24430
		,next_id = 244303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2443002]
	};
get_skill(244303) -> 
	#skill_data{
		bid = 244303
		,name = ?T("炽热火轮")
		,owner = ?T("阿波罗")
		,group = 24430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2443003]
	};
get_skill(244401) -> 
	#skill_data{
		bid = 244401
		,name = ?T("烈焰掌控")
		,owner = ?T("阿波罗")
		,group = 24440
		,next_id = 244402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [2444001]
		,skill_changed = [{24400,24401}]
	};
get_skill(244402) -> 
	#skill_data{
		bid = 244402
		,name = ?T("烈焰掌控")
		,owner = ?T("阿波罗")
		,group = 24440
		,next_id = 244403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [2444002]
		,skill_changed = [{24400,24401}]
	};
get_skill(244403) -> 
	#skill_data{
		bid = 244403
		,name = ?T("烈焰掌控")
		,owner = ?T("阿波罗")
		,group = 24440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [2444003]
		,skill_changed = [{24400,24401}]
	};
get_skill(244901) -> 
	#skill_data{
		bid = 244901
		,name = ?T("假战斗普攻")
		,owner = ?T("阿波罗")
		,group = 24490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2449001]
	};
get_skill(245001) -> 
	#skill_data{
		bid = 245001
		,name = ?T("普通攻击")
		,owner = ?T("月之祭司")
		,group = 24500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2450001]
	};
get_skill(245101) -> 
	#skill_data{
		bid = 245101
		,name = ?T("月神祭")
		,owner = ?T("月之祭司")
		,group = 24510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2451001]
	};
get_skill(245201) -> 
	#skill_data{
		bid = 245201
		,name = ?T("大祭司精通")
		,owner = ?T("月之祭司")
		,group = 24520
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,add_attr = [{hp_max_per,100},{cure,50}]
	};
get_skill(245301) -> 
	#skill_data{
		bid = 245301
		,name = ?T("明月祝福")
		,owner = ?T("月之祭司")
		,group = 24530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2453001,2453101]
	};
get_skill(245901) -> 
	#skill_data{
		bid = 245901
		,name = ?T("普通攻击")
		,owner = ?T("月之祭司")
		,group = 24590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2459001]
	};
get_skill(246001) -> 
	#skill_data{
		bid = 246001
		,name = ?T("普通攻击")
		,owner = ?T("竖琴海妖")
		,group = 24600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2460001]
	};
get_skill(246101) -> 
	#skill_data{
		bid = 246101
		,name = ?T("海妖之歌")
		,owner = ?T("竖琴海妖")
		,group = 24610
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2461001,2461101]
	};
get_skill(246201) -> 
	#skill_data{
		bid = 246201
		,name = ?T("海之音")
		,owner = ?T("竖琴海妖")
		,group = 24620
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,add_attr = [{atk_per,100},{cure,50}]
	};
get_skill(246301) -> 
	#skill_data{
		bid = 246301
		,name = ?T("潮汐外壳")
		,owner = ?T("竖琴海妖")
		,group = 24630
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2463001,2463101]
	};
get_skill(247001) -> 
	#skill_data{
		bid = 247001
		,name = ?T("普通攻击")
		,owner = ?T("凯兰崔尔")
		,group = 24700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2470001]
	};
get_skill(247101) -> 
	#skill_data{
		bid = 247101
		,name = ?T("森林治愈")
		,owner = ?T("凯兰崔尔")
		,group = 24710
		,next_id = 247102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2471001,2471101]
	};
get_skill(247102) -> 
	#skill_data{
		bid = 247102
		,name = ?T("森林治愈")
		,owner = ?T("凯兰崔尔")
		,group = 24710
		,next_id = 247103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2471002,2471102]
	};
get_skill(247103) -> 
	#skill_data{
		bid = 247103
		,name = ?T("森林治愈")
		,owner = ?T("凯兰崔尔")
		,group = 24710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2471004,2471003,2471103]
	};
get_skill(247201) -> 
	#skill_data{
		bid = 247201
		,name = ?T("生命庇护")
		,owner = ?T("凯兰崔尔")
		,group = 24720
		,next_id = 247202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{atk_per,50}]
	};
get_skill(247202) -> 
	#skill_data{
		bid = 247202
		,name = ?T("生命庇护")
		,owner = ?T("凯兰崔尔")
		,group = 24720
		,next_id = 247203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100}]
	};
get_skill(247203) -> 
	#skill_data{
		bid = 247203
		,name = ?T("生命庇护")
		,owner = ?T("凯兰崔尔")
		,group = 24720
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150}]
	};
get_skill(247301) -> 
	#skill_data{
		bid = 247301
		,name = ?T("精灵祝福")
		,owner = ?T("凯兰崔尔")
		,group = 24730
		,next_id = 247302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2473001]
	};
get_skill(247302) -> 
	#skill_data{
		bid = 247302
		,name = ?T("精灵祝福")
		,owner = ?T("凯兰崔尔")
		,group = 24730
		,next_id = 247303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2473002]
	};
get_skill(247303) -> 
	#skill_data{
		bid = 247303
		,name = ?T("精灵祝福")
		,owner = ?T("凯兰崔尔")
		,group = 24730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2473003]
	};
get_skill(247901) -> 
	#skill_data{
		bid = 247901
		,name = ?T("假战斗普攻")
		,owner = ?T("凯兰崔尔")
		,group = 24790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2479001]
	};
get_skill(248001) -> 
	#skill_data{
		bid = 248001
		,name = ?T("普通攻击")
		,owner = ?T("影刹")
		,group = 24800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2480004]
	};
get_skill(248002) -> 
	#skill_data{
		bid = 248002
		,name = ?T("普通攻击")
		,owner = ?T("影刹")
		,group = 24801
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2480101,2480201,2480301,2484001]
	};
get_skill(248003) -> 
	#skill_data{
		bid = 248003
		,name = ?T("普通攻击")
		,owner = ?T("影刹")
		,group = 24802
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2480102,2480202,2480302,2484002]
	};
get_skill(248004) -> 
	#skill_data{
		bid = 248004
		,name = ?T("普通攻击")
		,owner = ?T("影刹")
		,group = 24803
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2480103,2480203,2480303,2484003]
	};
get_skill(248101) -> 
	#skill_data{
		bid = 248101
		,name = ?T("密林护法")
		,owner = ?T("影刹")
		,group = 24810
		,next_id = 248102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [2481001,2481101]
	};
get_skill(248102) -> 
	#skill_data{
		bid = 248102
		,name = ?T("密林护法")
		,owner = ?T("影刹")
		,group = 24810
		,next_id = 248103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [2481002,2481102]
	};
get_skill(248103) -> 
	#skill_data{
		bid = 248103
		,name = ?T("密林护法")
		,owner = ?T("影刹")
		,group = 24810
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [2481003,2481103]
	};
get_skill(248201) -> 
	#skill_data{
		bid = 248201
		,name = ?T("强健体魄")
		,owner = ?T("影刹")
		,group = 24820
		,next_id = 248202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{def_per,100}]
	};
get_skill(248202) -> 
	#skill_data{
		bid = 248202
		,name = ?T("强健体魄")
		,owner = ?T("影刹")
		,group = 24820
		,next_id = 248203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{def_per,150},{res,50}]
	};
get_skill(248203) -> 
	#skill_data{
		bid = 248203
		,name = ?T("强健体魄")
		,owner = ?T("影刹")
		,group = 24820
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
get_skill(248301) -> 
	#skill_data{
		bid = 248301
		,name = ?T("壮胆酒")
		,owner = ?T("影刹")
		,group = 24830
		,next_id = 248302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2483101,2483011]
	};
get_skill(248302) -> 
	#skill_data{
		bid = 248302
		,name = ?T("壮胆酒")
		,owner = ?T("影刹")
		,group = 24830
		,next_id = 248303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2483101,2483012]
	};
get_skill(248303) -> 
	#skill_data{
		bid = 248303
		,name = ?T("壮胆酒")
		,owner = ?T("影刹")
		,group = 24830
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2483101,2483013]
	};
get_skill(248401) -> 
	#skill_data{
		bid = 248401
		,name = ?T("体术精通")
		,owner = ?T("影刹")
		,group = 24840
		,next_id = 248402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [2484101]
		,add_attr = [{res,50}]
		,skill_changed = [{24800,24801}]
	};
get_skill(248402) -> 
	#skill_data{
		bid = 248402
		,name = ?T("体术精通")
		,owner = ?T("影刹")
		,group = 24840
		,next_id = 248403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [2484102]
		,add_attr = [{res,100}]
		,skill_changed = [{24800,24802}]
	};
get_skill(248403) -> 
	#skill_data{
		bid = 248403
		,name = ?T("体术精通")
		,owner = ?T("影刹")
		,group = 24840
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [2484103]
		,add_attr = [{res,150}]
		,skill_changed = [{24800,24803}]
	};
get_skill(248901) -> 
	#skill_data{
		bid = 248901
		,name = ?T("假战斗普攻")
		,owner = ?T("影刹")
		,group = 24890
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2489001]
	};
get_skill(249001) -> 
	#skill_data{
		bid = 249001
		,name = ?T("普通攻击")
		,owner = ?T("艾蕾莉亚")
		,group = 24900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2490001]
	};
get_skill(249011) -> 
	#skill_data{
		bid = 249011
		,name = ?T("普通攻击")
		,owner = ?T("艾蕾莉亚")
		,group = 24901
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2490001,2494001]
	};
get_skill(249021) -> 
	#skill_data{
		bid = 249021
		,name = ?T("普通攻击")
		,owner = ?T("艾蕾莉亚")
		,group = 24902
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2490001,2494002]
	};
get_skill(249031) -> 
	#skill_data{
		bid = 249031
		,name = ?T("普通攻击")
		,owner = ?T("艾蕾莉亚")
		,group = 24903
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2490001,2494003]
	};
get_skill(249101) -> 
	#skill_data{
		bid = 249101
		,name = ?T("幻光轰击")
		,owner = ?T("艾蕾莉亚")
		,group = 24910
		,next_id = 249102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2491001]
	};
get_skill(249102) -> 
	#skill_data{
		bid = 249102
		,name = ?T("幻光轰击")
		,owner = ?T("艾蕾莉亚")
		,group = 24910
		,next_id = 249103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2491002]
	};
get_skill(249103) -> 
	#skill_data{
		bid = 249103
		,name = ?T("幻光轰击")
		,owner = ?T("艾蕾莉亚")
		,group = 24910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2491003]
	};
get_skill(249201) -> 
	#skill_data{
		bid = 249201
		,name = ?T("戒律之力")
		,owner = ?T("艾蕾莉亚")
		,group = 24920
		,next_id = 249202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,150},{atk_per,50},{speed,10}]
	};
get_skill(249202) -> 
	#skill_data{
		bid = 249202
		,name = ?T("戒律之力")
		,owner = ?T("艾蕾莉亚")
		,group = 24920
		,next_id = 249203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,250},{atk_per,100},{speed,20}]
	};
get_skill(249203) -> 
	#skill_data{
		bid = 249203
		,name = ?T("戒律之力")
		,owner = ?T("艾蕾莉亚")
		,group = 24920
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
get_skill(249301) -> 
	#skill_data{
		bid = 249301
		,name = ?T("鼓舞")
		,owner = ?T("艾蕾莉亚")
		,group = 24930
		,next_id = 249302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2493001,2493101]
	};
get_skill(249302) -> 
	#skill_data{
		bid = 249302
		,name = ?T("鼓舞")
		,owner = ?T("艾蕾莉亚")
		,group = 24930
		,next_id = 249303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2493002,2493102]
	};
get_skill(249303) -> 
	#skill_data{
		bid = 249303
		,name = ?T("鼓舞")
		,owner = ?T("艾蕾莉亚")
		,group = 24930
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2493003,2493103]
	};
get_skill(249401) -> 
	#skill_data{
		bid = 249401
		,name = ?T("惩击")
		,owner = ?T("艾蕾莉亚")
		,group = 24940
		,next_id = 249402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{24900,24901}]
	};
get_skill(249402) -> 
	#skill_data{
		bid = 249402
		,name = ?T("惩击")
		,owner = ?T("艾蕾莉亚")
		,group = 24940
		,next_id = 249403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{24900,24902}]
	};
get_skill(249403) -> 
	#skill_data{
		bid = 249403
		,name = ?T("惩击")
		,owner = ?T("艾蕾莉亚")
		,group = 24940
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{24900,24903}]
	};
get_skill(250001) -> 
	#skill_data{
		bid = 250001
		,name = ?T("普通攻击")
		,owner = ?T("伊西斯")
		,group = 25000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2500001]
	};
get_skill(250101) -> 
	#skill_data{
		bid = 250101
		,name = ?T("幻影银蛇")
		,owner = ?T("伊西斯")
		,group = 25010
		,next_id = 250102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2501501,2501001,2501101,2501201,2501301,2501401]
	};
get_skill(250102) -> 
	#skill_data{
		bid = 250102
		,name = ?T("幻影银蛇")
		,owner = ?T("伊西斯")
		,group = 25010
		,next_id = 250103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2501501,2501002,2501102,2501202,2501302,2501402]
	};
get_skill(250103) -> 
	#skill_data{
		bid = 250103
		,name = ?T("幻影银蛇")
		,owner = ?T("伊西斯")
		,group = 25010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2501501,2501601,2501003,2501103,2501203,2501303,2501403]
	};
get_skill(250201) -> 
	#skill_data{
		bid = 250201
		,name = ?T("电光之鞭")
		,owner = ?T("伊西斯")
		,group = 25020
		,next_id = 250202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{crit_rate, 50}]
	};
get_skill(250202) -> 
	#skill_data{
		bid = 250202
		,name = ?T("电光之鞭")
		,owner = ?T("伊西斯")
		,group = 25020
		,next_id = 250203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate, 100}]
	};
get_skill(250203) -> 
	#skill_data{
		bid = 250203
		,name = ?T("电光之鞭")
		,owner = ?T("伊西斯")
		,group = 25020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{crit_rate, 150}]
	};
get_skill(250301) -> 
	#skill_data{
		bid = 250301
		,name = ?T("银光幻舞")
		,owner = ?T("伊西斯")
		,group = 25030
		,next_id = 250302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2503001,2503101,2503201,2503301,2503401]
	};
get_skill(250302) -> 
	#skill_data{
		bid = 250302
		,name = ?T("银光幻舞")
		,owner = ?T("伊西斯")
		,group = 25030
		,next_id = 250303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2503002,2503102,2503202,2503302,2503402]
	};
get_skill(250303) -> 
	#skill_data{
		bid = 250303
		,name = ?T("银光幻舞")
		,owner = ?T("伊西斯")
		,group = 25030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2503003,2503103,2503203,2503303,2503403,2503501]
	};
get_skill(250901) -> 
	#skill_data{
		bid = 250901
		,name = ?T("普通攻击")
		,owner = ?T("伊西斯")
		,group = 25090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2509001]
	};
get_skill(251001) -> 
	#skill_data{
		bid = 251001
		,name = ?T("普通攻击")
		,owner = ?T("阿努比斯")
		,group = 25100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2510001]
	};
get_skill(251011) -> 
	#skill_data{
		bid = 251011
		,name = ?T("普通攻击")
		,owner = ?T("阿努比斯")
		,group = 25101
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2510011]
	};
get_skill(251021) -> 
	#skill_data{
		bid = 251021
		,name = ?T("普通攻击")
		,owner = ?T("阿努比斯")
		,group = 25102
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2510021]
	};
get_skill(251031) -> 
	#skill_data{
		bid = 251031
		,name = ?T("普通攻击")
		,owner = ?T("阿努比斯")
		,group = 25103
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2510031]
	};
get_skill(251101) -> 
	#skill_data{
		bid = 251101
		,name = ?T("死神之吻")
		,owner = ?T("阿努比斯")
		,group = 25110
		,next_id = 251102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2511001]
	};
get_skill(251102) -> 
	#skill_data{
		bid = 251102
		,name = ?T("死神之吻")
		,owner = ?T("阿努比斯")
		,group = 25110
		,next_id = 251103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2511002]
	};
get_skill(251103) -> 
	#skill_data{
		bid = 251103
		,name = ?T("死神之吻")
		,owner = ?T("阿努比斯")
		,group = 25110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2511003,2511101,2511102]
	};
get_skill(251201) -> 
	#skill_data{
		bid = 251201
		,name = ?T("亡魂加持")
		,owner = ?T("阿努比斯")
		,group = 25120
		,next_id = 251202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,50}]
	};
get_skill(251202) -> 
	#skill_data{
		bid = 251202
		,name = ?T("亡魂加持")
		,owner = ?T("阿努比斯")
		,group = 25120
		,next_id = 251203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per,250},{hp_max_per,100}]
	};
get_skill(251203) -> 
	#skill_data{
		bid = 251203
		,name = ?T("亡魂加持")
		,owner = ?T("阿努比斯")
		,group = 25120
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
get_skill(251301) -> 
	#skill_data{
		bid = 251301
		,name = ?T("破灭之咒")
		,owner = ?T("阿努比斯")
		,group = 25130
		,next_id = 251302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2513001,2513101]
	};
get_skill(251302) -> 
	#skill_data{
		bid = 251302
		,name = ?T("破灭之咒")
		,owner = ?T("阿努比斯")
		,group = 25130
		,next_id = 251303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2513002,2513101]
	};
get_skill(251303) -> 
	#skill_data{
		bid = 251303
		,name = ?T("破灭之咒")
		,owner = ?T("阿努比斯")
		,group = 25130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2513003,2513101]
	};
get_skill(251401) -> 
	#skill_data{
		bid = 251401
		,name = ?T("死神咒印")
		,owner = ?T("阿努比斯")
		,group = 25140
		,next_id = 251402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{25100,25101}]
	};
get_skill(251402) -> 
	#skill_data{
		bid = 251402
		,name = ?T("死神咒印")
		,owner = ?T("阿努比斯")
		,group = 25140
		,next_id = 251403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{25100,25102}]
	};
get_skill(251403) -> 
	#skill_data{
		bid = 251403
		,name = ?T("死神咒印")
		,owner = ?T("阿努比斯")
		,group = 25140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,skill_changed = [{25100,25103}]
	};
get_skill(252001) -> 
	#skill_data{
		bid = 252001
		,name = ?T("普通攻击")
		,owner = ?T("死亡骑士")
		,group = 25200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2520001]
	};
get_skill(252101) -> 
	#skill_data{
		bid = 252101
		,name = ?T("霜之哀伤")
		,owner = ?T("死亡骑士")
		,group = 25210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 3
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2521001,2521201]
	};
get_skill(252201) -> 
	#skill_data{
		bid = 252201
		,name = ?T("无心之躯")
		,owner = ?T("死亡骑士")
		,group = 25220
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per, 100},{crit_rate, 60}]
	};
get_skill(252301) -> 
	#skill_data{
		bid = 252301
		,name = ?T("寒霜护盾")
		,owner = ?T("死亡骑士")
		,group = 25230
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [2523001]
	};
get_skill(252302) -> 
	#skill_data{
		bid = 252302
		,name = ?T("寒霜护盾（吸血效果）")
		,owner = ?T("死亡骑士")
		,group = 25231
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,trigger_param = physical
		,target = self
		,count = 1
		,effect_list = [2523101]
	};
get_skill(252401) -> 
	#skill_data{
		bid = 252401
		,name = ?T("冰霜之心")
		,owner = ?T("死亡骑士")
		,group = 25240
		,next_id = 252402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [2524001]
		,add_attr = [{res_p,150}]
	};
get_skill(252901) -> 
	#skill_data{
		bid = 252901
		,name = ?T("普通攻击")
		,owner = ?T("死亡骑士")
		,group = 25290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2529001]
	};
get_skill(253001) -> 
	#skill_data{
		bid = 253001
		,name = ?T("普通攻击")
		,owner = ?T("海宁芙")
		,group = 25300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2530001]
	};
get_skill(253101) -> 
	#skill_data{
		bid = 253101
		,name = ?T("怒涛")
		,owner = ?T("海宁芙")
		,group = 25310
		,next_id = 253102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2531001]
	};
get_skill(253102) -> 
	#skill_data{
		bid = 253102
		,name = ?T("怒涛")
		,owner = ?T("海宁芙")
		,group = 25310
		,next_id = 253103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2531002]
	};
get_skill(253103) -> 
	#skill_data{
		bid = 253103
		,name = ?T("怒涛")
		,owner = ?T("海宁芙")
		,group = 25310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2531003]
	};
get_skill(253201) -> 
	#skill_data{
		bid = 253201
		,name = ?T("海之精灵")
		,owner = ?T("海宁芙")
		,group = 25320
		,next_id = 253202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,100}]
	};
get_skill(253202) -> 
	#skill_data{
		bid = 253202
		,name = ?T("海之精灵")
		,owner = ?T("海宁芙")
		,group = 25320
		,next_id = 253203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,200}]
	};
get_skill(253203) -> 
	#skill_data{
		bid = 253203
		,name = ?T("海之精灵")
		,owner = ?T("海宁芙")
		,group = 25320
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,300}]
	};
get_skill(253301) -> 
	#skill_data{
		bid = 253301
		,name = ?T("寒冰突袭")
		,owner = ?T("海宁芙")
		,group = 25330
		,next_id = 253302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2533001]
	};
get_skill(253302) -> 
	#skill_data{
		bid = 253302
		,name = ?T("寒冰突袭")
		,owner = ?T("海宁芙")
		,group = 25330
		,next_id = 253303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2533002,2533101]
	};
get_skill(253303) -> 
	#skill_data{
		bid = 253303
		,name = ?T("寒冰突袭")
		,owner = ?T("海宁芙")
		,group = 25330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2533003,2533101]
	};
get_skill(253901) -> 
	#skill_data{
		bid = 253901
		,name = ?T("普通攻击")
		,owner = ?T("海宁芙")
		,group = 25390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2539001]
	};
get_skill(254001) -> 
	#skill_data{
		bid = 254001
		,name = ?T("普通攻击")
		,owner = ?T("派西斯")
		,group = 25400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2540001]
	};
get_skill(254101) -> 
	#skill_data{
		bid = 254101
		,name = ?T("海之音")
		,owner = ?T("派西斯")
		,group = 25410
		,next_id = 254102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2541001,2541101]
	};
get_skill(254102) -> 
	#skill_data{
		bid = 254102
		,name = ?T("海之音")
		,owner = ?T("派西斯")
		,group = 25410
		,next_id = 254103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2541002,2541102]
	};
get_skill(254103) -> 
	#skill_data{
		bid = 254103
		,name = ?T("海之音")
		,owner = ?T("派西斯")
		,group = 25410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2541003,2541103]
	};
get_skill(254201) -> 
	#skill_data{
		bid = 254201
		,name = ?T("海之意志")
		,owner = ?T("派西斯")
		,group = 25420
		,next_id = 254202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,50},{hp_max_per,100}]
	};
get_skill(254202) -> 
	#skill_data{
		bid = 254202
		,name = ?T("海之意志")
		,owner = ?T("派西斯")
		,group = 25420
		,next_id = 254203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,200}]
	};
get_skill(254203) -> 
	#skill_data{
		bid = 254203
		,name = ?T("海之意志")
		,owner = ?T("派西斯")
		,group = 25420
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,300},{cure,50}]
	};
get_skill(254301) -> 
	#skill_data{
		bid = 254301
		,name = ?T("海之守护")
		,owner = ?T("派西斯")
		,group = 25430
		,next_id = 254302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2543001,2543101]
	};
get_skill(254302) -> 
	#skill_data{
		bid = 254302
		,name = ?T("海之守护")
		,owner = ?T("派西斯")
		,group = 25430
		,next_id = 254303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2543002,2543102]
	};
get_skill(254303) -> 
	#skill_data{
		bid = 254303
		,name = ?T("海之守护")
		,owner = ?T("派西斯")
		,group = 25430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2543003,2543103]
	};
get_skill(255001) -> 
	#skill_data{
		bid = 255001
		,name = ?T("普通攻击")
		,owner = ?T("娜迦侍女")
		,group = 25500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2550001]
	};
get_skill(255101) -> 
	#skill_data{
		bid = 255101
		,name = ?T("海潮音击")
		,owner = ?T("娜迦侍女")
		,group = 25510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2551001,2551101]
	};
get_skill(255201) -> 
	#skill_data{
		bid = 255201
		,name = ?T("海族赐福")
		,owner = ?T("娜迦侍女")
		,group = 25520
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
get_skill(255301) -> 
	#skill_data{
		bid = 255301
		,name = ?T("润物")
		,owner = ?T("娜迦侍女")
		,group = 25530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2553001,2553101]
	};
get_skill(256001) -> 
	#skill_data{
		bid = 256001
		,name = ?T("普通攻击")
		,owner = ?T("赫拉")
		,group = 25600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2560001]
	};
get_skill(256101) -> 
	#skill_data{
		bid = 256101
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25610
		,next_id = 256102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561001]
	};
get_skill(256102) -> 
	#skill_data{
		bid = 256102
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25610
		,next_id = 256103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561002]
	};
get_skill(256103) -> 
	#skill_data{
		bid = 256103
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561003]
	};
get_skill(256111) -> 
	#skill_data{
		bid = 256111
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25611
		,next_id = 256112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561001,2561111]
	};
get_skill(256112) -> 
	#skill_data{
		bid = 256112
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25611
		,next_id = 256113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561002,2561111]
	};
get_skill(256113) -> 
	#skill_data{
		bid = 256113
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25611
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561003,2561111]
	};
get_skill(256121) -> 
	#skill_data{
		bid = 256121
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25612
		,next_id = 256122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561001,2561112]
	};
get_skill(256122) -> 
	#skill_data{
		bid = 256122
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25612
		,next_id = 256123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561002,2561112]
	};
get_skill(256123) -> 
	#skill_data{
		bid = 256123
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25612
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561003,2561112]
	};
get_skill(256131) -> 
	#skill_data{
		bid = 256131
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25613
		,next_id = 256132
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561001,2561113]
	};
get_skill(256132) -> 
	#skill_data{
		bid = 256132
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25613
		,next_id = 256133
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561002,2561113]
	};
get_skill(256133) -> 
	#skill_data{
		bid = 256133
		,name = ?T("雷罚")
		,owner = ?T("赫拉")
		,group = 25613
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [2561003,2561113]
	};
get_skill(256201) -> 
	#skill_data{
		bid = 256201
		,name = ?T("天后神魂")
		,owner = ?T("赫拉")
		,group = 25620
		,next_id = 256202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,100},{atk_per,150}]
	};
get_skill(256202) -> 
	#skill_data{
		bid = 256202
		,name = ?T("天后神魂")
		,owner = ?T("赫拉")
		,group = 25620
		,next_id = 256203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,150},{atk_per,250},{speed,10}]
	};
get_skill(256203) -> 
	#skill_data{
		bid = 256203
		,name = ?T("天后神魂")
		,owner = ?T("赫拉")
		,group = 25620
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
get_skill(256301) -> 
	#skill_data{
		bid = 256301
		,name = ?T("泯灭之光")
		,owner = ?T("赫拉")
		,group = 25630
		,next_id = 256302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2563001,2563011]
	};
get_skill(256302) -> 
	#skill_data{
		bid = 256302
		,name = ?T("泯灭之光")
		,owner = ?T("赫拉")
		,group = 25630
		,next_id = 256303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2563002,2563012]
	};
get_skill(256303) -> 
	#skill_data{
		bid = 256303
		,name = ?T("泯灭之光")
		,owner = ?T("赫拉")
		,group = 25630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2563003,2563013]
	};
get_skill(256401) -> 
	#skill_data{
		bid = 256401
		,name = ?T("真·雷罚")
		,owner = ?T("赫拉")
		,group = 25640
		,next_id = 256402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,skill_changed = [{25610,25611}]
	};
get_skill(256402) -> 
	#skill_data{
		bid = 256402
		,name = ?T("真·雷罚")
		,owner = ?T("赫拉")
		,group = 25640
		,next_id = 256403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,skill_changed = [{25610,25612}]
	};
get_skill(256403) -> 
	#skill_data{
		bid = 256403
		,name = ?T("真·雷罚")
		,owner = ?T("赫拉")
		,group = 25640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_ally
		,count = 1
		,skill_changed = [{25610,25613}]
	};
get_skill(256901) -> 
	#skill_data{
		bid = 256901
		,name = ?T("普通攻击")
		,owner = ?T("赫拉")
		,group = 25690
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2569001]
	};
get_skill(257001) -> 
	#skill_data{
		bid = 257001
		,name = ?T("普通攻击")
		,owner = ?T("丘比特")
		,group = 25700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2570001]
	};
get_skill(257101) -> 
	#skill_data{
		bid = 257101
		,name = ?T("疾风连矢")
		,owner = ?T("丘比特")
		,group = 25710
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2571001,2571101,2571201]
	};
get_skill(257201) -> 
	#skill_data{
		bid = 257201
		,name = ?T("爱神之祝")
		,owner = ?T("丘比特")
		,group = 25720
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,add_attr = [{atk_per, 100},{crit_rate, 60}]
	};
get_skill(257301) -> 
	#skill_data{
		bid = 257301
		,name = ?T("情迷意乱")
		,owner = ?T("丘比特")
		,group = 25730
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2573001]
	};
get_skill(257901) -> 
	#skill_data{
		bid = 257901
		,name = ?T("普通攻击")
		,owner = ?T("丘比特")
		,group = 25790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2579001]
	};
get_skill(258001) -> 
	#skill_data{
		bid = 258001
		,name = ?T("普通攻击")
		,owner = ?T("巫女")
		,group = 25800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2580001]
	};
get_skill(258101) -> 
	#skill_data{
		bid = 258101
		,name = ?T("冰封之咒")
		,owner = ?T("巫女")
		,group = 25810
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2581001]
	};
get_skill(258201) -> 
	#skill_data{
		bid = 258201
		,name = ?T("秘巫术")
		,owner = ?T("巫女")
		,group = 25820
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 100},{crit_rate, 60}]
	};
get_skill(258901) -> 
	#skill_data{
		bid = 258901
		,name = ?T("普通攻击")
		,owner = ?T("巫女")
		,group = 25890
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2589001]
	};
get_skill(259001) -> 
	#skill_data{
		bid = 259001
		,name = ?T("普通攻击")
		,owner = ?T("莉莉丝")
		,group = 25900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2590001]
	};
get_skill(259101) -> 
	#skill_data{
		bid = 259101
		,name = ?T("魔恸")
		,owner = ?T("莉莉丝")
		,group = 25910
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2591001]
	};
get_skill(260001) -> 
	#skill_data{
		bid = 260001
		,name = ?T("普通攻击")
		,owner = ?T("兽族步兵")
		,group = 26000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2600001]
	};
get_skill(260101) -> 
	#skill_data{
		bid = 260101
		,name = ?T("野蛮冲锋")
		,owner = ?T("兽族步兵")
		,group = 26010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2601001]
	};
get_skill(260201) -> 
	#skill_data{
		bid = 260201
		,name = ?T("兽族蛮体")
		,owner = ?T("兽族步兵")
		,group = 26020
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 100},{hp_max_per, 50}]
	};
get_skill(261001) -> 
	#skill_data{
		bid = 261001
		,name = ?T("普通攻击")
		,owner = ?T("魔法女学徒")
		,group = 26100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2610001]
	};
get_skill(261101) -> 
	#skill_data{
		bid = 261101
		,name = ?T("冰灵术")
		,owner = ?T("魔法女学徒")
		,group = 26110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2611001]
	};
get_skill(261201) -> 
	#skill_data{
		bid = 261201
		,name = ?T("水元")
		,owner = ?T("魔法女学徒")
		,group = 26120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 100},{crit_rate, 60}]
	};
get_skill(262001) -> 
	#skill_data{
		bid = 262001
		,name = ?T("普通攻击")
		,owner = ?T("美狄亚")
		,group = 26200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2620001]
	};
get_skill(262101) -> 
	#skill_data{
		bid = 262101
		,name = ?T("魔灵术")
		,owner = ?T("美狄亚")
		,group = 26210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2621001,2621101]
	};
get_skill(262201) -> 
	#skill_data{
		bid = 262201
		,name = ?T("魔灵体")
		,owner = ?T("美狄亚")
		,group = 26220
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 100},{crit_rate, 60}]
	};
get_skill(262301) -> 
	#skill_data{
		bid = 262301
		,name = ?T("魔灵冲击")
		,owner = ?T("美狄亚")
		,group = 26230
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2623001,2623101]
	};
get_skill(262901) -> 
	#skill_data{
		bid = 262901
		,name = ?T("跑打动作")
		,owner = ?T("美狄亚")
		,group = 26290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2629001]
	};
get_skill(263001) -> 
	#skill_data{
		bid = 263001
		,name = ?T("普通攻击")
		,owner = ?T("月之骑士")
		,group = 26300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2630001]
	};
get_skill(263101) -> 
	#skill_data{
		bid = 263101
		,name = ?T("月神箭")
		,owner = ?T("月之骑士")
		,group = 26310
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2631001,2631101]
	};
get_skill(263201) -> 
	#skill_data{
		bid = 263201
		,name = ?T("骑士荣耀")
		,owner = ?T("月之骑士")
		,group = 26320
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per, 100},{crit_rate, 60}]
	};
get_skill(263301) -> 
	#skill_data{
		bid = 263301
		,name = ?T("箭雨")
		,owner = ?T("月之骑士")
		,group = 26330
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2633001,2633101]
	};
get_skill(263901) -> 
	#skill_data{
		bid = 263901
		,name = ?T("假战斗普攻")
		,owner = ?T("月之骑士")
		,group = 26390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2639001]
	};
get_skill(264001) -> 
	#skill_data{
		bid = 264001
		,name = ?T("普通攻击")
		,owner = ?T("破坏者")
		,group = 26400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2640001]
	};
get_skill(264101) -> 
	#skill_data{
		bid = 264101
		,name = ?T("邪恶")
		,owner = ?T("破坏者")
		,group = 26410
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2641001,2641101]
	};
get_skill(264201) -> 
	#skill_data{
		bid = 264201
		,name = ?T("腐尸")
		,owner = ?T("破坏者")
		,group = 26420
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(264901) -> 
	#skill_data{
		bid = 264901
		,name = ?T("假战斗普攻")
		,owner = ?T("破坏者")
		,group = 26490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2649001]
	};
get_skill(265001) -> 
	#skill_data{
		bid = 265001
		,name = ?T("花瓣")
		,owner = ?T("树精灵")
		,group = 26500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2650001]
	};
get_skill(265101) -> 
	#skill_data{
		bid = 265101
		,name = ?T("宁静之抚")
		,owner = ?T("树精灵")
		,group = 26510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2651001]
	};
get_skill(265201) -> 
	#skill_data{
		bid = 265201
		,name = ?T("树之荫")
		,owner = ?T("树精灵")
		,group = 26520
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
get_skill(266001) -> 
	#skill_data{
		bid = 266001
		,name = ?T("普通攻击")
		,owner = ?T("花精灵")
		,group = 26600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2660001]
	};
get_skill(266101) -> 
	#skill_data{
		bid = 266101
		,name = ?T("精灵之语")
		,owner = ?T("花精灵")
		,group = 26610
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2661001]
	};
get_skill(266201) -> 
	#skill_data{
		bid = 266201
		,name = ?T("花之祝")
		,owner = ?T("花精灵")
		,group = 26620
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
get_skill(267001) -> 
	#skill_data{
		bid = 267001
		,name = ?T("普通攻击")
		,owner = ?T("精灵射手")
		,group = 26700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2670001]
	};
get_skill(267101) -> 
	#skill_data{
		bid = 267101
		,name = ?T("精灵连矢")
		,owner = ?T("精灵射手")
		,group = 26710
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2671001,2671101]
	};
get_skill(267201) -> 
	#skill_data{
		bid = 267201
		,name = ?T("天生射手")
		,owner = ?T("精灵射手")
		,group = 26720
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
get_skill(268001) -> 
	#skill_data{
		bid = 268001
		,name = ?T("普通攻击")
		,owner = ?T("树界守卫")
		,group = 26800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2680001]
	};
get_skill(268101) -> 
	#skill_data{
		bid = 268101
		,name = ?T("生生不息")
		,owner = ?T("树界守卫")
		,group = 26810
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2681001,2681101]
	};
get_skill(268201) -> 
	#skill_data{
		bid = 268201
		,name = ?T("自然之力")
		,owner = ?T("树界守卫")
		,group = 26820
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(269001) -> 
	#skill_data{
		bid = 269001
		,name = ?T("普通攻击")
		,owner = ?T("风暴猎手")
		,group = 26900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2690001]
	};
get_skill(269101) -> 
	#skill_data{
		bid = 269101
		,name = ?T("风暴突袭")
		,owner = ?T("风暴猎手")
		,group = 26910
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2691001,2691101]
	};
get_skill(269201) -> 
	#skill_data{
		bid = 269201
		,name = ?T("狂风之灵")
		,owner = ?T("风暴猎手")
		,group = 26920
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
get_skill(270001) -> 
	#skill_data{
		bid = 270001
		,name = ?T("普通攻击")
		,owner = ?T("冰晶魔法师")
		,group = 27000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2700001]
	};
get_skill(270101) -> 
	#skill_data{
		bid = 270101
		,name = ?T("冰晶冲击")
		,owner = ?T("冰晶魔法师")
		,group = 27010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2701001]
	};
get_skill(270201) -> 
	#skill_data{
		bid = 270201
		,name = ?T("寒冰之体")
		,owner = ?T("冰晶魔法师")
		,group = 27020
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
get_skill(270301) -> 
	#skill_data{
		bid = 270301
		,name = ?T("寒冰掌控")
		,owner = ?T("冰晶魔法师")
		,group = 27030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [2703001]
	};
get_skill(270901) -> 
	#skill_data{
		bid = 270901
		,name = ?T("普通攻击")
		,owner = ?T("冰晶魔法师")
		,group = 27090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2709001]
	};
get_skill(271001) -> 
	#skill_data{
		bid = 271001
		,name = ?T("普通攻击")
		,owner = ?T("吟游诗人")
		,group = 27100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2710001]
	};
get_skill(271101) -> 
	#skill_data{
		bid = 271101
		,name = ?T("自然乐章")
		,owner = ?T("吟游诗人")
		,group = 27110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2711001,2711101]
	};
get_skill(271201) -> 
	#skill_data{
		bid = 271201
		,name = ?T("弦音")
		,owner = ?T("吟游诗人")
		,group = 27120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(271301) -> 
	#skill_data{
		bid = 271301
		,name = ?T("振奋乐曲")
		,owner = ?T("吟游诗人")
		,group = 27130
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [2713001]
	};
get_skill(271901) -> 
	#skill_data{
		bid = 271901
		,name = ?T("普通攻击")
		,owner = ?T("吟游诗人")
		,group = 27190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2719001]
	};
get_skill(272001) -> 
	#skill_data{
		bid = 272001
		,name = ?T("普通攻击")
		,owner = ?T("地狱犬")
		,group = 27200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2720001]
	};
get_skill(272101) -> 
	#skill_data{
		bid = 272101
		,name = ?T("凶猛猎杀")
		,owner = ?T("地狱犬")
		,group = 27210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2721001]
	};
get_skill(272201) -> 
	#skill_data{
		bid = 272201
		,name = ?T("兽躯")
		,owner = ?T("地狱犬")
		,group = 27220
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
get_skill(273001) -> 
	#skill_data{
		bid = 273001
		,name = ?T("普通攻击")
		,owner = ?T("死灵巫师")
		,group = 27300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2730001]
	};
get_skill(273101) -> 
	#skill_data{
		bid = 273101
		,name = ?T("死灵巫术")
		,owner = ?T("死灵巫师")
		,group = 27310
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2731001]
	};
get_skill(273201) -> 
	#skill_data{
		bid = 273201
		,name = ?T("死灵之力")
		,owner = ?T("死灵巫师")
		,group = 27320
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
get_skill(274001) -> 
	#skill_data{
		bid = 274001
		,name = ?T("普通攻击")
		,owner = ?T("精灵希尔")
		,group = 27400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2740001]
	};
get_skill(274101) -> 
	#skill_data{
		bid = 274101
		,name = ?T("自然低吟")
		,owner = ?T("精灵希尔")
		,group = 27410
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2741001]
	};
get_skill(274201) -> 
	#skill_data{
		bid = 274201
		,name = ?T("自然精灵")
		,owner = ?T("精灵希尔")
		,group = 27420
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
get_skill(275001) -> 
	#skill_data{
		bid = 275001
		,name = ?T("普通攻击")
		,owner = ?T("加鲁鲁")
		,group = 27500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2750001]
	};
get_skill(275101) -> 
	#skill_data{
		bid = 275101
		,name = ?T("狂暴连爪")
		,owner = ?T("加鲁鲁")
		,group = 27510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2751001,2751101,2751201]
	};
get_skill(275201) -> 
	#skill_data{
		bid = 275201
		,name = ?T("兽躯")
		,owner = ?T("加鲁鲁")
		,group = 27520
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
get_skill(276001) -> 
	#skill_data{
		bid = 276001
		,name = ?T("普通攻击")
		,owner = ?T("矮人守卫")
		,group = 27600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2760001]
	};
get_skill(276101) -> 
	#skill_data{
		bid = 276101
		,name = ?T("重锤火花")
		,owner = ?T("矮人守卫")
		,group = 27610
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2761001]
	};
get_skill(276201) -> 
	#skill_data{
		bid = 276201
		,name = ?T("铁血")
		,owner = ?T("矮人守卫")
		,group = 27620
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(276901) -> 
	#skill_data{
		bid = 276901
		,name = ?T("假战斗普攻")
		,owner = ?T("矮人守卫")
		,group = 27690
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2769001]
	};
get_skill(277001) -> 
	#skill_data{
		bid = 277001
		,name = ?T("普通攻击")
		,owner = ?T("维京海盗")
		,group = 27700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2770001]
	};
get_skill(277101) -> 
	#skill_data{
		bid = 277101
		,name = ?T("海盗剑击")
		,owner = ?T("维京海盗")
		,group = 27710
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2771001,2771101]
	};
get_skill(277201) -> 
	#skill_data{
		bid = 277201
		,name = ?T("维京战士")
		,owner = ?T("维京海盗")
		,group = 27720
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(277901) -> 
	#skill_data{
		bid = 277901
		,name = ?T("维京战士")
		,owner = ?T("维京海盗")
		,group = 27790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2779001]
	};
get_skill(278001) -> 
	#skill_data{
		bid = 278001
		,name = ?T("普通攻击")
		,owner = ?T("地狱火")
		,group = 27800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2780001]
	};
get_skill(278101) -> 
	#skill_data{
		bid = 278101
		,name = ?T("地狱烈焰")
		,owner = ?T("地狱火")
		,group = 27810
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2781001]
	};
get_skill(278201) -> 
	#skill_data{
		bid = 278201
		,name = ?T("不灭之火")
		,owner = ?T("地狱火")
		,group = 27820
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
get_skill(279001) -> 
	#skill_data{
		bid = 279001
		,name = ?T("普通攻击")
		,owner = ?T("奥杜尔·铜须")
		,group = 27900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2790001]
	};
get_skill(279101) -> 
	#skill_data{
		bid = 279101
		,name = ?T("雷火")
		,owner = ?T("奥杜尔·铜须")
		,group = 27910
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2791001,2791101]
	};
get_skill(279201) -> 
	#skill_data{
		bid = 279201
		,name = ?T("枪炮精通")
		,owner = ?T("奥杜尔·铜须")
		,group = 27920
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
get_skill(280001) -> 
	#skill_data{
		bid = 280001
		,name = ?T("普通攻击")
		,owner = ?T("雷诺·蛮锤")
		,group = 28000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2800001]
	};
get_skill(280101) -> 
	#skill_data{
		bid = 280101
		,name = ?T("风暴之锤")
		,owner = ?T("雷诺·蛮锤")
		,group = 28010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2801001]
	};
get_skill(280311) -> 
	#skill_data{
		bid = 280311
		,name = ?T("风暴之锤")
		,owner = ?T("雷诺·蛮锤")
		,group = 28031
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2803101,2803111]
	};
get_skill(280201) -> 
	#skill_data{
		bid = 280201
		,name = ?T("斧锤精通")
		,owner = ?T("雷诺·蛮锤")
		,group = 28020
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
get_skill(280301) -> 
	#skill_data{
		bid = 280301
		,name = ?T("溅射")
		,owner = ?T("雷诺·蛮锤")
		,group = 28030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,skill_changed = [{28010,28031}]
	};
get_skill(280901) -> 
	#skill_data{
		bid = 280901
		,name = ?T("普通攻击")
		,owner = ?T("雷诺·蛮锤")
		,group = 28090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2809001]
	};
get_skill(281001) -> 
	#skill_data{
		bid = 281001
		,name = ?T("普通攻击")
		,owner = ?T("光之苏尔")
		,group = 28100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2810001]
	};
get_skill(281101) -> 
	#skill_data{
		bid = 281101
		,name = ?T("光辉之惩")
		,owner = ?T("光之苏尔")
		,group = 28110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2811001,2811101]
	};
get_skill(281201) -> 
	#skill_data{
		bid = 281201
		,name = ?T("无限光明")
		,owner = ?T("光之苏尔")
		,group = 28120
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
get_skill(282001) -> 
	#skill_data{
		bid = 282001
		,name = ?T("普通攻击")
		,owner = ?T("暗影剑士")
		,group = 28200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2820001]
	};
get_skill(282101) -> 
	#skill_data{
		bid = 282101
		,name = ?T("漆黑剑击")
		,owner = ?T("暗影剑士")
		,group = 28210
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [2821001,2821101]
	};
get_skill(282201) -> 
	#skill_data{
		bid = 282201
		,name = ?T("漆黑力量")
		,owner = ?T("暗影剑士")
		,group = 28220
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
get_skill(282901) -> 
	#skill_data{
		bid = 282901
		,name = ?T("普通攻击")
		,owner = ?T("暗影剑士")
		,group = 28290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2829001]
	};
get_skill(283001) -> 
	#skill_data{
		bid = 283001
		,name = ?T("普通攻击")
		,owner = ?T("毒咒女巫")
		,group = 28300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2830001]
	};
get_skill(283101) -> 
	#skill_data{
		bid = 283101
		,name = ?T("剧毒巫术")
		,owner = ?T("毒咒女巫")
		,group = 28310
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2831001]
	};
get_skill(283201) -> 
	#skill_data{
		bid = 283201
		,name = ?T("剧毒体")
		,owner = ?T("毒咒女巫")
		,group = 28320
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
get_skill(283301) -> 
	#skill_data{
		bid = 283301
		,name = ?T("巫毒")
		,owner = ?T("毒咒女巫")
		,group = 28330
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [2833001]
	};
get_skill(283901) -> 
	#skill_data{
		bid = 283901
		,name = ?T("假战斗普攻")
		,owner = ?T("毒咒女巫")
		,group = 28390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2839001]
	};
get_skill(284001) -> 
	#skill_data{
		bid = 284001
		,name = ?T("普通攻击")
		,owner = ?T("阿伽门农")
		,group = 28400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2840001]
	};
get_skill(284101) -> 
	#skill_data{
		bid = 284101
		,name = ?T("烈焰惩戒")
		,owner = ?T("阿伽门农")
		,group = 28410
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2841001,2841002]
	};
get_skill(284201) -> 
	#skill_data{
		bid = 284201
		,name = ?T("骑士之炎")
		,owner = ?T("阿伽门农")
		,group = 28420
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(284301) -> 
	#skill_data{
		bid = 284301
		,name = ?T("烈焰护身")
		,owner = ?T("阿伽门农")
		,group = 28430
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2843001]
	};
get_skill(284901) -> 
	#skill_data{
		bid = 284901
		,name = ?T("假战斗普攻")
		,owner = ?T("阿伽门农")
		,group = 28490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2849001]
	};
get_skill(285001) -> 
	#skill_data{
		bid = 285001
		,name = ?T("重锤")
		,owner = ?T("阿喀琉斯")
		,group = 28500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2850001]
	};
get_skill(285101) -> 
	#skill_data{
		bid = 285101
		,name = ?T("盾击")
		,owner = ?T("阿喀琉斯")
		,group = 28510
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2851001,2851101]
	};
get_skill(285201) -> 
	#skill_data{
		bid = 285201
		,name = ?T("盾锤精通")
		,owner = ?T("阿喀琉斯")
		,group = 28520
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(285301) -> 
	#skill_data{
		bid = 285301
		,name = ?T("绝对防御")
		,owner = ?T("阿喀琉斯")
		,group = 28530
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [2853001]
	};
get_skill(285401) -> 
	#skill_data{
		bid = 285401
		,name = ?T("战斗怒火")
		,owner = ?T("阿喀琉斯")
		,group = 28540
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_create_hurt
		,target = self
		,count = 1
		,effect_list = [2854001]
	};
get_skill(286001) -> 
	#skill_data{
		bid = 286001
		,name = ?T("暗影箭")
		,owner = ?T("黑精灵秘言")
		,group = 28600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2860001]
	};
get_skill(286101) -> 
	#skill_data{
		bid = 286101
		,name = ?T("暗言术")
		,owner = ?T("黑精灵秘言")
		,group = 28610
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2861001]
	};
get_skill(286201) -> 
	#skill_data{
		bid = 286201
		,name = ?T("暗之精灵")
		,owner = ?T("黑精灵秘言")
		,group = 28620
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
get_skill(286301) -> 
	#skill_data{
		bid = 286301
		,name = ?T("枯萎之精")
		,owner = ?T("黑精灵秘言")
		,group = 28630
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [2863001,2863101]
	};
get_skill(310001) -> 
	#skill_data{
		bid = 310001
		,name = ?T("普通攻击")
		,owner = ?T("甘道夫")
		,group = 31000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3100001]
	};
get_skill(310101) -> 
	#skill_data{
		bid = 310101
		,name = ?T("狂风")
		,owner = ?T("甘道夫")
		,group = 31010
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3101001,3101011]
	};
get_skill(310201) -> 
	#skill_data{
		bid = 310201
		,name = ?T("先行者")
		,owner = ?T("甘道夫")
		,group = 31020
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{speed,15}]
	};
get_skill(310301) -> 
	#skill_data{
		bid = 310301
		,name = ?T("暴风雪")
		,owner = ?T("甘道夫")
		,group = 31030
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3103001,3103011]
	};
get_skill(311001) -> 
	#skill_data{
		bid = 311001
		,name = ?T("普通攻击")
		,owner = ?T("圣锤提尔")
		,group = 31100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3110001]
	};
get_skill(311101) -> 
	#skill_data{
		bid = 311101
		,name = ?T("战争怒吼")
		,owner = ?T("圣锤提尔")
		,group = 31110
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3111001,3111011]
	};
get_skill(311201) -> 
	#skill_data{
		bid = 311201
		,name = ?T("守护")
		,owner = ?T("圣锤提尔")
		,group = 31120
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,50},{hp_max_per,100}]
	};
get_skill(311301) -> 
	#skill_data{
		bid = 311301
		,name = ?T("铁匠之心")
		,owner = ?T("圣锤提尔")
		,group = 31130
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_ally
		,count = 1
		,effect_list = [3113001,3113011]
	};
get_skill(311901) -> 
	#skill_data{
		bid = 311901
		,name = ?T("假战斗普攻")
		,owner = ?T("圣锤提尔")
		,group = 31190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3119001]
	};
get_skill(312001) -> 
	#skill_data{
		bid = 312001
		,name = ?T("普通攻击")
		,owner = ?T("美杜莎")
		,group = 31200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3120001]
	};
get_skill(312101) -> 
	#skill_data{
		bid = 312101
		,name = ?T("石化射线")
		,owner = ?T("美杜莎")
		,group = 31210
		,next_id = 312102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [3121001,3121011]
	};
get_skill(312102) -> 
	#skill_data{
		bid = 312102
		,name = ?T("石化射线")
		,owner = ?T("美杜莎")
		,group = 31210
		,next_id = 312103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [3121002,3121012]
	};
get_skill(312103) -> 
	#skill_data{
		bid = 312103
		,name = ?T("石化射线")
		,owner = ?T("美杜莎")
		,group = 31210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [3121003,3121013,3121023]
	};
get_skill(312201) -> 
	#skill_data{
		bid = 312201
		,name = ?T("群蛇乱舞")
		,owner = ?T("美杜莎")
		,group = 31220
		,next_id = 312202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,50}]
	};
get_skill(312202) -> 
	#skill_data{
		bid = 312202
		,name = ?T("群蛇乱舞")
		,owner = ?T("美杜莎")
		,group = 31220
		,next_id = 312203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(312203) -> 
	#skill_data{
		bid = 312203
		,name = ?T("群蛇乱舞")
		,owner = ?T("美杜莎")
		,group = 31220
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150}]
	};
get_skill(312301) -> 
	#skill_data{
		bid = 312301
		,name = ?T("蛇之信")
		,owner = ?T("美杜莎")
		,group = 31230
		,next_id = 312302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3123001,3123011]
	};
get_skill(312302) -> 
	#skill_data{
		bid = 312302
		,name = ?T("蛇之信")
		,owner = ?T("美杜莎")
		,group = 31230
		,next_id = 312303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3123002,3123012,3123022]
	};
get_skill(312303) -> 
	#skill_data{
		bid = 312303
		,name = ?T("蛇之信")
		,owner = ?T("美杜莎")
		,group = 31230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [3123003,3123013,3123023]
	};
get_skill(503001) -> 
	#skill_data{
		bid = 503001
		,name = ?T("普通攻击")
		,owner = ?T("斯芬克斯")
		,group = 50300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5030001]
	};
get_skill(503101) -> 
	#skill_data{
		bid = 503101
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 50310
		,next_id = 503102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5031001,5031011,5031021]
	};
get_skill(503102) -> 
	#skill_data{
		bid = 503102
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 50310
		,next_id = 503103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5031002,5031012,5031021]
	};
get_skill(503103) -> 
	#skill_data{
		bid = 503103
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 50310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5031003,5031013,5031021]
	};
get_skill(503201) -> 
	#skill_data{
		bid = 503201
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯")
		,group = 50320
		,next_id = 503202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,100}]
	};
get_skill(503202) -> 
	#skill_data{
		bid = 503202
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯")
		,group = 50320
		,next_id = 503203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{crit_rate,150}]
	};
get_skill(503203) -> 
	#skill_data{
		bid = 503203
		,name = ?T("风暴巨翼")
		,owner = ?T("斯芬克斯")
		,group = 50320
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
get_skill(503301) -> 
	#skill_data{
		bid = 503301
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯")
		,group = 50330
		,next_id = 503302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5033001,5033011,5033021]
	};
get_skill(503302) -> 
	#skill_data{
		bid = 503302
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯")
		,group = 50330
		,next_id = 503303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5033002,5033012,5033022]
	};
get_skill(503303) -> 
	#skill_data{
		bid = 503303
		,name = ?T("致命审判")
		,owner = ?T("斯芬克斯")
		,group = 50330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5033003,5033013,5033023]
	};
get_skill(503401) -> 
	#skill_data{
		bid = 503401
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯")
		,group = 50340
		,next_id = 503402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [5034001,5034011]
	};
get_skill(503402) -> 
	#skill_data{
		bid = 503402
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯")
		,group = 50340
		,next_id = 503403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [5034002,5034012]
	};
get_skill(503403) -> 
	#skill_data{
		bid = 503403
		,name = ?T("风王领域")
		,owner = ?T("斯芬克斯")
		,group = 50340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [5034003,5034013]
	};
get_skill(503901) -> 
	#skill_data{
		bid = 503901
		,name = ?T("假战斗普攻")
		,owner = ?T("斯芬克斯")
		,group = 50390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5039001]
	};
get_skill(503151) -> 
	#skill_data{
		bid = 503151
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 50315
		,next_id = 503152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5031501,5031511,5031521]
	};
get_skill(503152) -> 
	#skill_data{
		bid = 503152
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 50315
		,next_id = 503153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5031502,5031512,5031521]
	};
get_skill(503153) -> 
	#skill_data{
		bid = 503153
		,name = ?T("狂乱突袭")
		,owner = ?T("斯芬克斯")
		,group = 50315
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5031503,5031513,5031521]
	};
get_skill(504001) -> 
	#skill_data{
		bid = 504001
		,name = ?T("普通攻击")
		,owner = ?T("潘")
		,group = 50400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5040001]
	};
get_skill(504101) -> 
	#skill_data{
		bid = 504101
		,name = ?T("风之乐章")
		,owner = ?T("潘")
		,group = 50410
		,next_id = 504102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5041001,5041011]
	};
get_skill(504102) -> 
	#skill_data{
		bid = 504102
		,name = ?T("风之乐章")
		,owner = ?T("潘")
		,group = 50410
		,next_id = 504103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5041002,5041012,5041022]
	};
get_skill(504103) -> 
	#skill_data{
		bid = 504103
		,name = ?T("风之乐章")
		,owner = ?T("潘")
		,group = 50410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5041003,5041013,5041023]
	};
get_skill(504201) -> 
	#skill_data{
		bid = 504201
		,name = ?T("自然祝福")
		,owner = ?T("潘")
		,group = 50420
		,next_id = 504202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100}]
	};
get_skill(504202) -> 
	#skill_data{
		bid = 504202
		,name = ?T("自然祝福")
		,owner = ?T("潘")
		,group = 50420
		,next_id = 504203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{dodge_rate,50}]
	};
get_skill(504203) -> 
	#skill_data{
		bid = 504203
		,name = ?T("自然祝福")
		,owner = ?T("潘")
		,group = 50420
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
get_skill(504301) -> 
	#skill_data{
		bid = 504301
		,name = ?T("自然赞歌")
		,owner = ?T("潘")
		,group = 50430
		,next_id = 504302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5043001,5043011]
	};
get_skill(504302) -> 
	#skill_data{
		bid = 504302
		,name = ?T("自然赞歌")
		,owner = ?T("潘")
		,group = 50430
		,next_id = 504303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5043002,5043012]
	};
get_skill(504303) -> 
	#skill_data{
		bid = 504303
		,name = ?T("自然赞歌")
		,owner = ?T("潘")
		,group = 50430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5043003,5043013]
	};
get_skill(504401) -> 
	#skill_data{
		bid = 504401
		,name = ?T("森林印记")
		,owner = ?T("潘")
		,group = 50440
		,next_id = 504402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [5044001]
	};
get_skill(504402) -> 
	#skill_data{
		bid = 504402
		,name = ?T("森林印记")
		,owner = ?T("潘")
		,group = 50440
		,next_id = 504403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [5044002]
	};
get_skill(504403) -> 
	#skill_data{
		bid = 504403
		,name = ?T("森林印记")
		,owner = ?T("潘")
		,group = 50440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = self
		,count = 1
		,effect_list = [5044003]
	};
get_skill(504901) -> 
	#skill_data{
		bid = 504901
		,name = ?T("假战斗普攻")
		,owner = ?T("潘")
		,group = 50490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5049001]
	};
get_skill(505001) -> 
	#skill_data{
		bid = 505001
		,name = ?T("普通攻击")
		,owner = ?T("潘多拉")
		,group = 50500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5050001]
	};
get_skill(505101) -> 
	#skill_data{
		bid = 505101
		,name = ?T("幽冥渡鸦")
		,owner = ?T("潘多拉")
		,group = 50510
		,next_id = 505102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5051001,5051101]
	};
get_skill(505102) -> 
	#skill_data{
		bid = 505102
		,name = ?T("幽冥渡鸦")
		,owner = ?T("潘多拉")
		,group = 50510
		,next_id = 505103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5051002,5051102]
	};
get_skill(505103) -> 
	#skill_data{
		bid = 505103
		,name = ?T("幽冥渡鸦")
		,owner = ?T("潘多拉")
		,group = 50510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5051003,5051103]
	};
get_skill(505201) -> 
	#skill_data{
		bid = 505201
		,name = ?T("灾厄化身")
		,owner = ?T("潘多拉")
		,group = 50520
		,next_id = 505202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,5}]
	};
get_skill(505202) -> 
	#skill_data{
		bid = 505202
		,name = ?T("灾厄化身")
		,owner = ?T("潘多拉")
		,group = 50520
		,next_id = 505203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{speed,10}]
	};
get_skill(505203) -> 
	#skill_data{
		bid = 505203
		,name = ?T("灾厄化身")
		,owner = ?T("潘多拉")
		,group = 50520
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
get_skill(505301) -> 
	#skill_data{
		bid = 505301
		,name = ?T("潘多拉魔盒")
		,owner = ?T("潘多拉")
		,group = 50530
		,next_id = 505302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5053001]
	};
get_skill(505302) -> 
	#skill_data{
		bid = 505302
		,name = ?T("潘多拉魔盒")
		,owner = ?T("潘多拉")
		,group = 50530
		,next_id = 505303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5053002]
	};
get_skill(505303) -> 
	#skill_data{
		bid = 505303
		,name = ?T("潘多拉魔盒")
		,owner = ?T("潘多拉")
		,group = 50530
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5053003]
	};
get_skill(505401) -> 
	#skill_data{
		bid = 505401
		,name = ?T("梦魇")
		,owner = ?T("潘多拉")
		,group = 50540
		,next_id = 505402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [5054001]
	};
get_skill(505402) -> 
	#skill_data{
		bid = 505402
		,name = ?T("梦魇")
		,owner = ?T("潘多拉")
		,group = 50540
		,next_id = 505403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [5054002]
	};
get_skill(505403) -> 
	#skill_data{
		bid = 505403
		,name = ?T("梦魇")
		,owner = ?T("潘多拉")
		,group = 50540
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = alive_enemy
		,count = 1
		,effect_list = [5054003]
	};
get_skill(505901) -> 
	#skill_data{
		bid = 505901
		,name = ?T("普通攻击")
		,owner = ?T("潘多拉")
		,group = 50590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5059001]
	};
get_skill(506001) -> 
	#skill_data{
		bid = 506001
		,name = ?T("普通攻击")
		,owner = ?T("瓦尔基里")
		,group = 50600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5060001]
	};
get_skill(506101) -> 
	#skill_data{
		bid = 506101
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 50610
		,next_id = 506102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5061001]
	};
get_skill(506102) -> 
	#skill_data{
		bid = 506102
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 50610
		,next_id = 506103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5061002]
	};
get_skill(506103) -> 
	#skill_data{
		bid = 506103
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 50610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5061003]
	};
get_skill(506201) -> 
	#skill_data{
		bid = 506201
		,name = ?T("武神决意")
		,owner = ?T("瓦尔基里")
		,group = 50620
		,next_id = 506202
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
get_skill(506202) -> 
	#skill_data{
		bid = 506202
		,name = ?T("武神决意")
		,owner = ?T("瓦尔基里")
		,group = 50620
		,next_id = 506203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5062002]
		,add_attr = [{hp_max_per,300},{atk_per,150},{speed,10}]
	};
get_skill(506203) -> 
	#skill_data{
		bid = 506203
		,name = ?T("武神决意")
		,owner = ?T("瓦尔基里")
		,group = 50620
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5062003]
		,add_attr = [{hp_max_per,400},{atk_per,200},{speed,15}]
	};
get_skill(506301) -> 
	#skill_data{
		bid = 506301
		,name = ?T("英灵斩")
		,owner = ?T("瓦尔基里")
		,group = 50630
		,next_id = 506302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_enemy
		,count = 1
		,effect_list = [5063001,5063301,5063101]
	};
get_skill(506302) -> 
	#skill_data{
		bid = 506302
		,name = ?T("英灵斩")
		,owner = ?T("瓦尔基里")
		,group = 50630
		,next_id = 506303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_enemy
		,count = 1
		,effect_list = [5063002,5063302,5063102]
	};
get_skill(506303) -> 
	#skill_data{
		bid = 506303
		,name = ?T("英灵斩")
		,owner = ?T("瓦尔基里")
		,group = 50630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_enemy
		,count = 1
		,effect_list = [5063003,5063203,5063303,5063203,5063103]
	};
get_skill(506401) -> 
	#skill_data{
		bid = 506401
		,name = ?T("炎魂")
		,owner = ?T("瓦尔基里")
		,group = 50640
		,next_id = 506402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [5064001]
	};
get_skill(506402) -> 
	#skill_data{
		bid = 506402
		,name = ?T("炎魂")
		,owner = ?T("瓦尔基里")
		,group = 50640
		,next_id = 506403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [5064002]
	};
get_skill(506403) -> 
	#skill_data{
		bid = 506403
		,name = ?T("炎魂")
		,owner = ?T("瓦尔基里")
		,group = 50640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [5064003]
	};
get_skill(506901) -> 
	#skill_data{
		bid = 506901
		,name = ?T("普通攻击")
		,owner = ?T("瓦尔基里")
		,group = 50690
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5069001]
	};
get_skill(506151) -> 
	#skill_data{
		bid = 506151
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 50615
		,next_id = 506152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5061501]
	};
get_skill(506152) -> 
	#skill_data{
		bid = 506152
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 50615
		,next_id = 506153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5061502]
	};
get_skill(506153) -> 
	#skill_data{
		bid = 506153
		,name = ?T("武神剑制")
		,owner = ?T("瓦尔基里")
		,group = 50615
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5061503]
	};
get_skill(507001) -> 
	#skill_data{
		bid = 507001
		,name = ?T("普通攻击")
		,owner = ?T("普罗米修斯")
		,group = 50700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5070001]
	};
get_skill(507101) -> 
	#skill_data{
		bid = 507101
		,name = ?T("赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 50710
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5071001]
	};
get_skill(507102) -> 
	#skill_data{
		bid = 507102
		,name = ?T("赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 50710
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5071002]
	};
get_skill(507103) -> 
	#skill_data{
		bid = 507103
		,name = ?T("赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 50710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5071003,5071103]
	};
get_skill(507201) -> 
	#skill_data{
		bid = 507201
		,name = ?T("不屈意志")
		,owner = ?T("普罗米修斯")
		,group = 50720
		,next_id = 507202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,5}]
	};
get_skill(507202) -> 
	#skill_data{
		bid = 507202
		,name = ?T("不屈意志")
		,owner = ?T("普罗米修斯")
		,group = 50720
		,next_id = 507203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{speed,10}]
	};
get_skill(507203) -> 
	#skill_data{
		bid = 507203
		,name = ?T("不屈意志")
		,owner = ?T("普罗米修斯")
		,group = 50720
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
get_skill(507301) -> 
	#skill_data{
		bid = 507301
		,name = ?T("圣炎盾")
		,owner = ?T("普罗米修斯")
		,group = 50730
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5073001]
	};
get_skill(507302) -> 
	#skill_data{
		bid = 507302
		,name = ?T("圣炎盾")
		,owner = ?T("普罗米修斯")
		,group = 50730
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5073002]
	};
get_skill(507303) -> 
	#skill_data{
		bid = 507303
		,name = ?T("圣炎盾")
		,owner = ?T("普罗米修斯")
		,group = 50730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5073003]
	};
get_skill(507401) -> 
	#skill_data{
		bid = 507401
		,name = ?T("生命火种")
		,owner = ?T("普罗米修斯")
		,group = 50740
		,next_id = 507402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_ally_crit
		,target = alive_ally
		,count = 1
		,effect_list = [5074001]
	};
get_skill(507402) -> 
	#skill_data{
		bid = 507402
		,name = ?T("生命火种")
		,owner = ?T("普罗米修斯")
		,group = 50740
		,next_id = 507403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_ally_crit
		,target = alive_ally
		,count = 1
		,effect_list = [5074002]
	};
get_skill(507403) -> 
	#skill_data{
		bid = 507403
		,name = ?T("生命火种")
		,owner = ?T("普罗米修斯")
		,group = 50740
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_ally_crit
		,target = alive_ally
		,count = 1
		,effect_list = [5074003]
	};
get_skill(507901) -> 
	#skill_data{
		bid = 507901
		,name = ?T("普通攻击")
		,owner = ?T("普罗米修斯")
		,group = 50790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5079001]
	};
get_skill(507151) -> 
	#skill_data{
		bid = 507151
		,name = ?T("赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 50715
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5071501]
	};
get_skill(507152) -> 
	#skill_data{
		bid = 507152
		,name = ?T("赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 50715
		,next_id = 0
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5071502]
	};
get_skill(507153) -> 
	#skill_data{
		bid = 507153
		,name = ?T("赤炎漩涡")
		,owner = ?T("普罗米修斯")
		,group = 50715
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5071503,5071103]
	};
get_skill(508001) -> 
	#skill_data{
		bid = 508001
		,name = ?T("普通攻击")
		,owner = ?T("神灵大祭司")
		,group = 50800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5080001]
	};
get_skill(508011) -> 
	#skill_data{
		bid = 508011
		,name = ?T("普通攻击")
		,owner = ?T("神灵大祭司")
		,group = 50801
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5080001,5084001]
	};
get_skill(508021) -> 
	#skill_data{
		bid = 508021
		,name = ?T("普通攻击")
		,owner = ?T("神灵大祭司")
		,group = 50802
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5080001,5084002]
	};
get_skill(508031) -> 
	#skill_data{
		bid = 508031
		,name = ?T("普通攻击")
		,owner = ?T("神灵大祭司")
		,group = 50803
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5080001,5084003]
	};
get_skill(508101) -> 
	#skill_data{
		bid = 508101
		,name = ?T("灵魂颂歌")
		,owner = ?T("神灵大祭司")
		,group = 50810
		,next_id = 508102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5081001,5081101]
	};
get_skill(508102) -> 
	#skill_data{
		bid = 508102
		,name = ?T("灵魂颂歌")
		,owner = ?T("神灵大祭司")
		,group = 50810
		,next_id = 508103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5081002,5081102]
	};
get_skill(508103) -> 
	#skill_data{
		bid = 508103
		,name = ?T("灵魂颂歌")
		,owner = ?T("神灵大祭司")
		,group = 50810
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5081003,5081103]
	};
get_skill(508201) -> 
	#skill_data{
		bid = 508201
		,name = ?T("神灵护佑")
		,owner = ?T("神灵大祭司")
		,group = 50820
		,next_id = 508202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,add_attr = [{atk_per,100},{hp_max_per,200}]
	};
get_skill(508202) -> 
	#skill_data{
		bid = 508202
		,name = ?T("神灵护佑")
		,owner = ?T("神灵大祭司")
		,group = 50820
		,next_id = 508203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,add_attr = [{atk_per,150},{hp_max_per,300}]
	};
get_skill(508203) -> 
	#skill_data{
		bid = 508203
		,name = ?T("神灵护佑")
		,owner = ?T("神灵大祭司")
		,group = 50820
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,400},{cure,100}]
	};
get_skill(508301) -> 
	#skill_data{
		bid = 508301
		,name = ?T("神圣复活")
		,owner = ?T("神灵大祭司")
		,group = 50830
		,next_id = 508302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5083001]
	};
get_skill(508302) -> 
	#skill_data{
		bid = 508302
		,name = ?T("神圣复活")
		,owner = ?T("神灵大祭司")
		,group = 50830
		,next_id = 508303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5083002]
	};
get_skill(508303) -> 
	#skill_data{
		bid = 508303
		,name = ?T("神圣复活")
		,owner = ?T("神灵大祭司")
		,group = 50830
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5083003]
	};
get_skill(508401) -> 
	#skill_data{
		bid = 508401
		,name = ?T("神之仁")
		,owner = ?T("神灵大祭司")
		,group = 50840
		,next_id = 508402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{50800,50801}]
	};
get_skill(508402) -> 
	#skill_data{
		bid = 508402
		,name = ?T("神之仁")
		,owner = ?T("神灵大祭司")
		,group = 50840
		,next_id = 508403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{50800,50802}]
	};
get_skill(508403) -> 
	#skill_data{
		bid = 508403
		,name = ?T("神之仁")
		,owner = ?T("神灵大祭司")
		,group = 50840
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,count = 1
		,skill_changed = [{50800,50803}]
	};
get_skill(508901) -> 
	#skill_data{
		bid = 508901
		,name = ?T("假战斗普攻")
		,owner = ?T("神灵大祭司")
		,group = 50890
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5089001]
	};
get_skill(509001) -> 
	#skill_data{
		bid = 509001
		,name = ?T("普通攻击")
		,owner = ?T("泰坦")
		,group = 50900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5090001]
	};
get_skill(509011) -> 
	#skill_data{
		bid = 509011
		,name = ?T("反击")
		,owner = ?T("泰坦")
		,group = 50901
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5094201,5090101]
	};
get_skill(509021) -> 
	#skill_data{
		bid = 509021
		,name = ?T("反击")
		,owner = ?T("泰坦")
		,group = 50902
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5094201,5090201]
	};
get_skill(509031) -> 
	#skill_data{
		bid = 509031
		,name = ?T("反击")
		,owner = ?T("泰坦")
		,group = 50903
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5094201,5090301,5094101]
	};
get_skill(509101) -> 
	#skill_data{
		bid = 509101
		,name = ?T("泰坦陨击")
		,owner = ?T("泰坦")
		,group = 50910
		,next_id = 509102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type2
		,target = alive_enemy
		,count = 1
		,effect_list = [5091001,5091101,5091201]
	};
get_skill(509102) -> 
	#skill_data{
		bid = 509102
		,name = ?T("泰坦陨击")
		,owner = ?T("泰坦")
		,group = 50910
		,next_id = 509103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type2
		,target = alive_enemy
		,count = 1
		,effect_list = [5091002,5091102,5091202]
	};
get_skill(509103) -> 
	#skill_data{
		bid = 509103
		,name = ?T("泰坦陨击")
		,owner = ?T("泰坦")
		,group = 50910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type2
		,target = alive_enemy
		,count = 1
		,effect_list = [5091003,5091103,5091203]
	};
get_skill(509201) -> 
	#skill_data{
		bid = 509201
		,name = ?T("巨神之躯")
		,owner = ?T("泰坦")
		,group = 50920
		,next_id = 509202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,200},{hp_max_per,100},{res,100}]
	};
get_skill(509202) -> 
	#skill_data{
		bid = 509202
		,name = ?T("巨神之躯")
		,owner = ?T("泰坦")
		,group = 50920
		,next_id = 509203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{def_per,300},{hp_max_per,150},{res,150}]
	};
get_skill(509203) -> 
	#skill_data{
		bid = 509203
		,name = ?T("巨神之躯")
		,owner = ?T("泰坦")
		,group = 50920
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
get_skill(509301) -> 
	#skill_data{
		bid = 509301
		,name = ?T("远古守护")
		,owner = ?T("泰坦")
		,group = 50930
		,next_id = 509302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5093001,5093101]
	};
get_skill(509302) -> 
	#skill_data{
		bid = 509302
		,name = ?T("远古守护")
		,owner = ?T("泰坦")
		,group = 50930
		,next_id = 509303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5093002,5093101,5093202]
	};
get_skill(509303) -> 
	#skill_data{
		bid = 509303
		,name = ?T("远古守护")
		,owner = ?T("泰坦")
		,group = 50930
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5093003,5093101,5093203]
	};
get_skill(509401) -> 
	#skill_data{
		bid = 509401
		,name = ?T("巨神反击")
		,owner = ?T("泰坦")
		,group = 50940
		,next_id = 509402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5094011,5094001]
	};
get_skill(509402) -> 
	#skill_data{
		bid = 509402
		,name = ?T("巨神反击")
		,owner = ?T("泰坦")
		,group = 50940
		,next_id = 509403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5094011,5094002]
	};
get_skill(509403) -> 
	#skill_data{
		bid = 509403
		,name = ?T("巨神反击")
		,owner = ?T("泰坦")
		,group = 50940
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5094011,5094003]
	};
get_skill(509901) -> 
	#skill_data{
		bid = 509901
		,name = ?T("普通攻击")
		,owner = ?T("泰坦")
		,group = 50990
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5099001]
	};
get_skill(510001) -> 
	#skill_data{
		bid = 510001
		,name = ?T("普通攻击")
		,owner = ?T("雷神")
		,group = 51000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5100001]
	};
get_skill(510801) -> 
	#skill_data{
		bid = 510801
		,name = ?T("普通攻击")
		,owner = ?T("雷神")
		,group = 51080
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5108001]
	};
get_skill(510101) -> 
	#skill_data{
		bid = 510101
		,name = ?T("雷神之锤")
		,owner = ?T("雷神")
		,group = 51010
		,next_id = 510102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5101301,5101001]
	};
get_skill(510102) -> 
	#skill_data{
		bid = 510102
		,name = ?T("雷神之锤")
		,owner = ?T("雷神")
		,group = 51010
		,next_id = 510103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5101302,5101002]
	};
get_skill(510103) -> 
	#skill_data{
		bid = 510103
		,name = ?T("雷神之锤")
		,owner = ?T("雷神")
		,group = 51010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5101303,5101003,5101201]
	};
get_skill(510201) -> 
	#skill_data{
		bid = 510201
		,name = ?T("狂雷之影")
		,owner = ?T("雷神")
		,group = 51020
		,next_id = 510202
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
get_skill(510202) -> 
	#skill_data{
		bid = 510202
		,name = ?T("狂雷之影")
		,owner = ?T("雷神")
		,group = 51020
		,next_id = 510203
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
get_skill(510203) -> 
	#skill_data{
		bid = 510203
		,name = ?T("狂雷之影")
		,owner = ?T("雷神")
		,group = 51020
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_be_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [5104101]
		,add_attr = [{atk_per,350},{crit_ratio,200},{crit_rate,100}]
	};
get_skill(510301) -> 
	#skill_data{
		bid = 510301
		,name = ?T("雷霆追击")
		,owner = ?T("雷神")
		,group = 51030
		,next_id = 510302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5103001]
	};
get_skill(510302) -> 
	#skill_data{
		bid = 510302
		,name = ?T("雷霆追击")
		,owner = ?T("雷神")
		,group = 51030
		,next_id = 510303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5103002]
	};
get_skill(510303) -> 
	#skill_data{
		bid = 510303
		,name = ?T("雷霆追击")
		,owner = ?T("雷神")
		,group = 51030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_use_hurt_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5103003]
	};
get_skill(510311) -> 
	#skill_data{
		bid = 510311
		,name = ?T("雷霆追击")
		,owner = ?T("雷神")
		,group = 51031
		,next_id = 510321
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5103101]
	};
get_skill(510321) -> 
	#skill_data{
		bid = 510321
		,name = ?T("雷霆追击")
		,owner = ?T("雷神")
		,group = 51032
		,next_id = 510331
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5103201]
	};
get_skill(510331) -> 
	#skill_data{
		bid = 510331
		,name = ?T("雷霆追击")
		,owner = ?T("雷神")
		,group = 51033
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5103301]
	};
get_skill(510401) -> 
	#skill_data{
		bid = 510401
		,name = ?T("天怒反击")
		,owner = ?T("雷神")
		,group = 51040
		,next_id = 510402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5104001]
	};
get_skill(510402) -> 
	#skill_data{
		bid = 510402
		,name = ?T("天怒反击")
		,owner = ?T("雷神")
		,group = 51040
		,next_id = 510403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5104002]
	};
get_skill(510403) -> 
	#skill_data{
		bid = 510403
		,name = ?T("天怒反击")
		,owner = ?T("雷神")
		,group = 51040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5104003]
	};
get_skill(511001) -> 
	#skill_data{
		bid = 511001
		,name = ?T("普通攻击")
		,owner = ?T("亚巴顿")
		,group = 51100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5110001]
	};
get_skill(511101) -> 
	#skill_data{
		bid = 511101
		,name = ?T("亡灵斩")
		,owner = ?T("亚巴顿")
		,group = 51110
		,next_id = 511102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5111001]
	};
get_skill(511102) -> 
	#skill_data{
		bid = 511102
		,name = ?T("亡灵斩")
		,owner = ?T("亚巴顿")
		,group = 51110
		,next_id = 511103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5111002]
	};
get_skill(511103) -> 
	#skill_data{
		bid = 511103
		,name = ?T("亡灵斩")
		,owner = ?T("亚巴顿")
		,group = 51110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5111003,5111101]
	};
get_skill(511201) -> 
	#skill_data{
		bid = 511201
		,name = ?T("亡灵邪躯")
		,owner = ?T("亚巴顿")
		,group = 51120
		,next_id = 511202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{def_per,100},{res,100}]
	};
get_skill(511202) -> 
	#skill_data{
		bid = 511202
		,name = ?T("亡灵邪躯")
		,owner = ?T("亚巴顿")
		,group = 51120
		,next_id = 511203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{def_per,150},{res,150}]
	};
get_skill(511203) -> 
	#skill_data{
		bid = 511203
		,name = ?T("亡灵邪躯")
		,owner = ?T("亚巴顿")
		,group = 51120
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
get_skill(511301) -> 
	#skill_data{
		bid = 511301
		,name = ?T("亡灵冲击")
		,owner = ?T("亚巴顿")
		,group = 51130
		,next_id = 511302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5113001]
	};
get_skill(511302) -> 
	#skill_data{
		bid = 511302
		,name = ?T("亡灵冲击")
		,owner = ?T("亚巴顿")
		,group = 51130
		,next_id = 511303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5113002,5113011]
	};
get_skill(511303) -> 
	#skill_data{
		bid = 511303
		,name = ?T("亡灵冲击")
		,owner = ?T("亚巴顿")
		,group = 51130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5113003,5113012]
	};
get_skill(511401) -> 
	#skill_data{
		bid = 511401
		,name = ?T("诅咒之身")
		,owner = ?T("亚巴顿")
		,group = 51140
		,next_id = 511402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5114001]
	};
get_skill(511402) -> 
	#skill_data{
		bid = 511402
		,name = ?T("诅咒之身")
		,owner = ?T("亚巴顿")
		,group = 51140
		,next_id = 511403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5114002]
	};
get_skill(511403) -> 
	#skill_data{
		bid = 511403
		,name = ?T("诅咒之身")
		,owner = ?T("亚巴顿")
		,group = 51140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5114003]
	};
get_skill(511901) -> 
	#skill_data{
		bid = 511901
		,name = ?T("普通攻击")
		,owner = ?T("亚巴顿")
		,group = 51190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5119001]
	};
get_skill(512001) -> 
	#skill_data{
		bid = 512001
		,name = ?T("普通攻击")
		,owner = ?T("洛基")
		,group = 51200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5120001]
	};
get_skill(512101) -> 
	#skill_data{
		bid = 512101
		,name = ?T("诡诈暗杀")
		,owner = ?T("洛基")
		,group = 51210
		,next_id = 512102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5121001,5121011]
	};
get_skill(512102) -> 
	#skill_data{
		bid = 512102
		,name = ?T("诡诈暗杀")
		,owner = ?T("洛基")
		,group = 51210
		,next_id = 512103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5121002,5121012]
	};
get_skill(512103) -> 
	#skill_data{
		bid = 512103
		,name = ?T("诡诈暗杀")
		,owner = ?T("洛基")
		,group = 51210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5121003,5121013]
	};
get_skill(512201) -> 
	#skill_data{
		bid = 512201
		,name = ?T("神祗天赋")
		,owner = ?T("洛基")
		,group = 51220
		,next_id = 512202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{crit_rate,50},{speed,5}]
	};
get_skill(512202) -> 
	#skill_data{
		bid = 512202
		,name = ?T("神祗天赋")
		,owner = ?T("洛基")
		,group = 51220
		,next_id = 512203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{crit_rate,100},{speed,10}]
	};
get_skill(512203) -> 
	#skill_data{
		bid = 512203
		,name = ?T("神祗天赋")
		,owner = ?T("洛基")
		,group = 51220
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
get_skill(512301) -> 
	#skill_data{
		bid = 512301
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51230
		,next_id = 512302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123001]
	};
get_skill(512302) -> 
	#skill_data{
		bid = 512302
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51230
		,next_id = 512303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123002,5123012]
	};
get_skill(512303) -> 
	#skill_data{
		bid = 512303
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123003,5123013]
	};
get_skill(512311) -> 
	#skill_data{
		bid = 512311
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51231
		,next_id = 512312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123001,5124001,5124011]
	};
get_skill(512312) -> 
	#skill_data{
		bid = 512312
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51231
		,next_id = 512313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123002,5123012,5124001,5124011]
	};
get_skill(512313) -> 
	#skill_data{
		bid = 512313
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51231
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123003,5123013,5124001,5124011]
	};
get_skill(512321) -> 
	#skill_data{
		bid = 512321
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51232
		,next_id = 512322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123001,5124002,5124012]
	};
get_skill(512322) -> 
	#skill_data{
		bid = 512322
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51232
		,next_id = 512323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123002,5123012,5124002,5124012]
	};
get_skill(512323) -> 
	#skill_data{
		bid = 512323
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51232
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123003,5123013,5124002,5124012]
	};
get_skill(512331) -> 
	#skill_data{
		bid = 512331
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51233
		,next_id = 512332
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123001,5124003,5124013]
	};
get_skill(512332) -> 
	#skill_data{
		bid = 512332
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51233
		,next_id = 512333
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123002,5123012,5124003,5124013]
	};
get_skill(512333) -> 
	#skill_data{
		bid = 512333
		,name = ?T("邪焰飞刃")
		,owner = ?T("洛基")
		,group = 51233
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5123003,5123013,5124003,5124013]
	};
get_skill(512401) -> 
	#skill_data{
		bid = 512401
		,name = ?T("不忠邪念")
		,owner = ?T("洛基")
		,group = 51240
		,next_id = 512402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [5124021]
		,skill_changed = [{51230,51231}]
	};
get_skill(512402) -> 
	#skill_data{
		bid = 512402
		,name = ?T("不忠邪念")
		,owner = ?T("洛基")
		,group = 51240
		,next_id = 512403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [5124022]
		,skill_changed = [{51230,51232}]
	};
get_skill(512403) -> 
	#skill_data{
		bid = 512403
		,name = ?T("不忠邪念")
		,owner = ?T("洛基")
		,group = 51240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = alive_enemy
		,count = 1
		,effect_list = [5124023]
		,skill_changed = [{51230,51233}]
	};
get_skill(513001) -> 
	#skill_data{
		bid = 513001
		,name = ?T("普通攻击")
		,owner = ?T("耶梦加得")
		,group = 51300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5130001]
	};
get_skill(513101) -> 
	#skill_data{
		bid = 513101
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得")
		,group = 51310
		,next_id = 513102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5131001,5131011,5131021]
	};
get_skill(513102) -> 
	#skill_data{
		bid = 513102
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得")
		,group = 51310
		,next_id = 513103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5131002,5131012,5131022]
	};
get_skill(513103) -> 
	#skill_data{
		bid = 513103
		,name = ?T("狂蟒怒击")
		,owner = ?T("耶梦加得")
		,group = 51310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5131003,5131013,5131023]
	};
get_skill(513201) -> 
	#skill_data{
		bid = 513201
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得")
		,group = 51320
		,next_id = 513202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,5}]
	};
get_skill(513202) -> 
	#skill_data{
		bid = 513202
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得")
		,group = 51320
		,next_id = 513203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,10}]
	};
get_skill(513203) -> 
	#skill_data{
		bid = 513203
		,name = ?T("深海守护")
		,owner = ?T("耶梦加得")
		,group = 51320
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
get_skill(513301) -> 
	#skill_data{
		bid = 513301
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 51330
		,next_id = 513302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5133001,5133021]
	};
get_skill(513302) -> 
	#skill_data{
		bid = 513302
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 51330
		,next_id = 513303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5133002,5133022]
	};
get_skill(513303) -> 
	#skill_data{
		bid = 513303
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 51330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5133003,5133023]
	};
get_skill(513351) -> 
	#skill_data{
		bid = 513351
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 51335
		,next_id = 513352
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5133501,5133521]
	};
get_skill(513352) -> 
	#skill_data{
		bid = 513352
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 51335
		,next_id = 513353
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5133502,5133522]
	};
get_skill(513353) -> 
	#skill_data{
		bid = 513353
		,name = ?T("海蛇之拥")
		,owner = ?T("耶梦加得")
		,group = 51335
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5133503,5133523]
	};
get_skill(513401) -> 
	#skill_data{
		bid = 513401
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得")
		,group = 51340
		,next_id = 513402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [5134001,5134011]
	};
get_skill(513402) -> 
	#skill_data{
		bid = 513402
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得")
		,group = 51340
		,next_id = 513403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [5134002,5134012]
	};
get_skill(513403) -> 
	#skill_data{
		bid = 513403
		,name = ?T("苍蓝之心")
		,owner = ?T("耶梦加得")
		,group = 51340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [5134003,5134013]
	};
get_skill(513501) -> 
	#skill_data{
		bid = 513501
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得")
		,group = 51350
		,next_id = 513502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5135001]
	};
get_skill(513502) -> 
	#skill_data{
		bid = 513502
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得")
		,group = 51350
		,next_id = 513503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5135002]
	};
get_skill(513503) -> 
	#skill_data{
		bid = 513503
		,name = ?T("海蛇庇护")
		,owner = ?T("耶梦加得")
		,group = 51350
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_physical_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5135003]
	};
get_skill(514001) -> 
	#skill_data{
		bid = 514001
		,name = ?T("普通攻击")
		,owner = ?T("拉斐尔")
		,group = 51400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5140001]
	};
get_skill(514101) -> 
	#skill_data{
		bid = 514101
		,name = ?T("神愈洗礼")
		,owner = ?T("拉斐尔")
		,group = 51410
		,next_id = 514102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [5141011,5141001]
	};
get_skill(514102) -> 
	#skill_data{
		bid = 514102
		,name = ?T("神愈洗礼")
		,owner = ?T("拉斐尔")
		,group = 51410
		,next_id = 514103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [5141012,5141002,5141022,5141032]
	};
get_skill(514103) -> 
	#skill_data{
		bid = 514103
		,name = ?T("神愈洗礼")
		,owner = ?T("拉斐尔")
		,group = 51410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [5141013,5141003,5141023,5141033]
	};
get_skill(514201) -> 
	#skill_data{
		bid = 514201
		,name = ?T("圣洁之心")
		,owner = ?T("拉斐尔")
		,group = 51420
		,next_id = 514202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,10}]
	};
get_skill(514202) -> 
	#skill_data{
		bid = 514202
		,name = ?T("圣洁之心")
		,owner = ?T("拉斐尔")
		,group = 51420
		,next_id = 514203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,20}]
	};
get_skill(514203) -> 
	#skill_data{
		bid = 514203
		,name = ?T("圣洁之心")
		,owner = ?T("拉斐尔")
		,group = 51420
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
get_skill(514301) -> 
	#skill_data{
		bid = 514301
		,name = ?T("圣光结界")
		,owner = ?T("拉斐尔")
		,group = 51430
		,next_id = 514302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5143001]
	};
get_skill(514302) -> 
	#skill_data{
		bid = 514302
		,name = ?T("圣光结界")
		,owner = ?T("拉斐尔")
		,group = 51430
		,next_id = 514303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5143002]
	};
get_skill(514303) -> 
	#skill_data{
		bid = 514303
		,name = ?T("圣光结界")
		,owner = ?T("拉斐尔")
		,group = 51430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5143003]
	};
get_skill(514401) -> 
	#skill_data{
		bid = 514401
		,name = ?T("荣辉之赐")
		,owner = ?T("拉斐尔")
		,group = 51440
		,next_id = 514402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5144001]
	};
get_skill(514402) -> 
	#skill_data{
		bid = 514402
		,name = ?T("荣辉之赐")
		,owner = ?T("拉斐尔")
		,group = 51440
		,next_id = 514403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5144002]
	};
get_skill(514403) -> 
	#skill_data{
		bid = 514403
		,name = ?T("荣辉之赐")
		,owner = ?T("拉斐尔")
		,group = 51440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 99
		,type = passive_skill
		,trigger_condition = when_dead
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5144003]
	};
get_skill(514901) -> 
	#skill_data{
		bid = 514901
		,name = ?T("跑打动作")
		,owner = ?T("拉斐尔")
		,group = 51490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5149001]
	};
get_skill(515001) -> 
	#skill_data{
		bid = 515001
		,name = ?T("普通攻击")
		,owner = ?T("芬尼尔")
		,group = 51500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5150001]
	};
get_skill(515101) -> 
	#skill_data{
		bid = 515101
		,name = ?T("狼魂觉醒")
		,owner = ?T("芬尼尔")
		,group = 51510
		,next_id = 515102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = all_use
		,target = self
		,count = 1
		,effect_list = [5151011,5151001,5151021]
		,priority = 1
	};
get_skill(515102) -> 
	#skill_data{
		bid = 515102
		,name = ?T("狼魂觉醒")
		,owner = ?T("芬尼尔")
		,group = 51510
		,next_id = 515103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = all_use
		,target = self
		,count = 1
		,effect_list = [5151012,5151002,5151021]
		,priority = 1
	};
get_skill(515103) -> 
	#skill_data{
		bid = 515103
		,name = ?T("狼魂觉醒")
		,owner = ?T("芬尼尔")
		,group = 51510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = all_use
		,target = self
		,count = 1
		,effect_list = [5151013,5151003,5151021]
		,priority = 1
	};
get_skill(515201) -> 
	#skill_data{
		bid = 515201
		,name = ?T("狼神天赋")
		,owner = ?T("芬尼尔")
		,group = 51520
		,next_id = 515202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(515202) -> 
	#skill_data{
		bid = 515202
		,name = ?T("狼神天赋")
		,owner = ?T("芬尼尔")
		,group = 51520
		,next_id = 515203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(515203) -> 
	#skill_data{
		bid = 515203
		,name = ?T("狼神天赋")
		,owner = ?T("芬尼尔")
		,group = 51520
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
get_skill(515301) -> 
	#skill_data{
		bid = 515301
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 51530
		,next_id = 515302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [5153001]
	};
get_skill(515302) -> 
	#skill_data{
		bid = 515302
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 51530
		,next_id = 515303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [5153501,5153002]
	};
get_skill(515303) -> 
	#skill_data{
		bid = 515303
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 51530
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [5153501,5153003]
	};
get_skill(515401) -> 
	#skill_data{
		bid = 515401
		,name = ?T("狼神之怒")
		,owner = ?T("芬尼尔")
		,group = 51540
		,next_id = 515402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [5154001]
	};
get_skill(515402) -> 
	#skill_data{
		bid = 515402
		,name = ?T("狼神之怒")
		,owner = ?T("芬尼尔")
		,group = 51540
		,next_id = 515403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [5154002]
	};
get_skill(515403) -> 
	#skill_data{
		bid = 515403
		,name = ?T("狼神之怒")
		,owner = ?T("芬尼尔")
		,group = 51540
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = self
		,count = 1
		,effect_list = [5154003]
	};
get_skill(515901) -> 
	#skill_data{
		bid = 515901
		,name = ?T("跑打动作")
		,owner = ?T("芬尼尔")
		,group = 51590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5159001]
	};
get_skill(515351) -> 
	#skill_data{
		bid = 515351
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 51535
		,next_id = 515352
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [5159901]
	};
get_skill(515352) -> 
	#skill_data{
		bid = 515352
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 51535
		,next_id = 515353
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [5153501,5159902]
	};
get_skill(515353) -> 
	#skill_data{
		bid = 515353
		,name = ?T("风暴剑舞")
		,owner = ?T("芬尼尔")
		,group = 51535
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,trigger_param = {select_target, enemy_default}
		,target = alive_enemy
		,count = 1
		,effect_list = [5153501,5159903]
	};
get_skill(516001) -> 
	#skill_data{
		bid = 516001
		,name = ?T("普通攻击")
		,owner = ?T("海拉")
		,group = 51600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5160001]
	};
get_skill(516101) -> 
	#skill_data{
		bid = 516101
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51610
		,next_id = 516102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161001,5161011]
	};
get_skill(516102) -> 
	#skill_data{
		bid = 516102
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51610
		,next_id = 516103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161002,5161012]
	};
get_skill(516103) -> 
	#skill_data{
		bid = 516103
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161003,5161013]
	};
get_skill(516201) -> 
	#skill_data{
		bid = 516201
		,name = ?T("冥国死神")
		,owner = ?T("海拉")
		,group = 51620
		,next_id = 516202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(516202) -> 
	#skill_data{
		bid = 516202
		,name = ?T("冥国死神")
		,owner = ?T("海拉")
		,group = 51620
		,next_id = 516203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(516203) -> 
	#skill_data{
		bid = 516203
		,name = ?T("冥国死神")
		,owner = ?T("海拉")
		,group = 51620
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
get_skill(516301) -> 
	#skill_data{
		bid = 516301
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 51630
		,next_id = 516302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163001,5163011]
	};
get_skill(516302) -> 
	#skill_data{
		bid = 516302
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 51630
		,next_id = 516303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163002,5163012]
	};
get_skill(516303) -> 
	#skill_data{
		bid = 516303
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 51630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163003,5163013]
	};
get_skill(516401) -> 
	#skill_data{
		bid = 516401
		,name = ?T("亡魂转化")
		,owner = ?T("海拉")
		,group = 51640
		,next_id = 516402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_all_ally_kill_enemy
		,target = alive_ally
		,count = 1
		,effect_list = [5164011]
	};
get_skill(516402) -> 
	#skill_data{
		bid = 516402
		,name = ?T("亡魂转化")
		,owner = ?T("海拉")
		,group = 51640
		,next_id = 516403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_all_ally_kill_enemy
		,target = alive_ally
		,count = 1
		,effect_list = [5164012]
		,skill_changed = [{51600,51601},{51610,51611},{51630,51631}]
	};
get_skill(516403) -> 
	#skill_data{
		bid = 516403
		,name = ?T("亡魂转化")
		,owner = ?T("海拉")
		,group = 51640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_all_ally_kill_enemy
		,target = alive_ally
		,count = 1
		,effect_list = [5164013]
		,skill_changed = [{51600,51602},{51610,51612},{51630,51632}]
	};
get_skill(516901) -> 
	#skill_data{
		bid = 516901
		,name = ?T("跑打动作")
		,owner = ?T("海拉")
		,group = 51690
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,count = 1
		,effect_list = [5169001]
	};
get_skill(516011) -> 
	#skill_data{
		bid = 516011
		,name = ?T("普通攻击")
		,owner = ?T("海拉")
		,group = 51601
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5160001,5164002]
	};
get_skill(516111) -> 
	#skill_data{
		bid = 516111
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51611
		,next_id = 516112
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161001,5161011,5164002]
	};
get_skill(516112) -> 
	#skill_data{
		bid = 516112
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51611
		,next_id = 516113
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161002,5161012,5164002]
	};
get_skill(516113) -> 
	#skill_data{
		bid = 516113
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51611
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161003,5161013,5164002]
	};
get_skill(516311) -> 
	#skill_data{
		bid = 516311
		,name = ?T("冥灭巨镰")
		,owner = ?T("海拉")
		,group = 51631
		,next_id = 516312
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163001,5163011,5164002]
	};
get_skill(516312) -> 
	#skill_data{
		bid = 516312
		,name = ?T("冥灭巨镰")
		,owner = ?T("海拉")
		,group = 51631
		,next_id = 516313
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163002,5163012,5164002]
	};
get_skill(516313) -> 
	#skill_data{
		bid = 516313
		,name = ?T("冥灭巨镰")
		,owner = ?T("海拉")
		,group = 51631
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163003,5163013,5164002]
	};
get_skill(516021) -> 
	#skill_data{
		bid = 516021
		,name = ?T("普通攻击")
		,owner = ?T("海拉")
		,group = 51602
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5160001,5164003]
	};
get_skill(516121) -> 
	#skill_data{
		bid = 516121
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51612
		,next_id = 516122
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161001,5161011,5164003]
	};
get_skill(516122) -> 
	#skill_data{
		bid = 516122
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51612
		,next_id = 516123
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161002,5161012,5164003]
	};
get_skill(516123) -> 
	#skill_data{
		bid = 516123
		,name = ?T("噩魂风暴")
		,owner = ?T("海拉")
		,group = 51612
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5161003,5161013,5164003]
	};
get_skill(516321) -> 
	#skill_data{
		bid = 516321
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 51632
		,next_id = 516322
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163001,5163011,5164003]
	};
get_skill(516322) -> 
	#skill_data{
		bid = 516322
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 51632
		,next_id = 516323
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163002,5163012,5164003]
	};
get_skill(516323) -> 
	#skill_data{
		bid = 516323
		,name = ?T("湮灭巨镰")
		,owner = ?T("海拉")
		,group = 51632
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5163003,5163013,5164003]
	};
get_skill(517001) -> 
	#skill_data{
		bid = 517001
		,name = ?T("普通攻击")
		,owner = ?T("拉塔托斯克")
		,group = 51700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5170001]
	};
get_skill(517101) -> 
	#skill_data{
		bid = 517101
		,name = ?T("魔法松果")
		,owner = ?T("拉塔托斯克")
		,group = 51710
		,next_id = 517102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type4
		,target = alive_enemy
		,count = 1
		,effect_list = [5171001]
	};
get_skill(517102) -> 
	#skill_data{
		bid = 517102
		,name = ?T("魔法松果")
		,owner = ?T("拉塔托斯克")
		,group = 51710
		,next_id = 517103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type4
		,target = alive_enemy
		,count = 1
		,effect_list = [5171002]
	};
get_skill(517103) -> 
	#skill_data{
		bid = 517103
		,name = ?T("魔法松果")
		,owner = ?T("拉塔托斯克")
		,group = 51710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = career_type4
		,target = alive_enemy
		,count = 1
		,effect_list = [5171003]
	};
get_skill(517201) -> 
	#skill_data{
		bid = 517201
		,name = ?T("古树居民")
		,owner = ?T("拉塔托斯克")
		,group = 51720
		,next_id = 517202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100}]
	};
get_skill(517202) -> 
	#skill_data{
		bid = 517202
		,name = ?T("古树居民")
		,owner = ?T("拉塔托斯克")
		,group = 51720
		,next_id = 517203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{hit_magic,50}]
	};
get_skill(517203) -> 
	#skill_data{
		bid = 517203
		,name = ?T("古树居民")
		,owner = ?T("拉塔托斯克")
		,group = 51720
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,400},{hp_max_per,200},{hit_magic,100}]
	};
get_skill(517301) -> 
	#skill_data{
		bid = 517301
		,name = ?T("松鼠轰击")
		,owner = ?T("拉塔托斯克")
		,group = 51730
		,next_id = 517302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5173001]
	};
get_skill(517302) -> 
	#skill_data{
		bid = 517302
		,name = ?T("松鼠轰击")
		,owner = ?T("拉塔托斯克")
		,group = 51730
		,next_id = 517303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5173002]
	};
get_skill(517303) -> 
	#skill_data{
		bid = 517303
		,name = ?T("松鼠轰击")
		,owner = ?T("拉塔托斯克")
		,group = 51730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5173003]
	};
get_skill(517351) -> 
	#skill_data{
		bid = 517351
		,name = ?T("松鼠轰击")
		,owner = ?T("拉塔托斯克")
		,group = 51735
		,next_id = 517352
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5173501]
	};
get_skill(517352) -> 
	#skill_data{
		bid = 517352
		,name = ?T("松鼠轰击")
		,owner = ?T("拉塔托斯克")
		,group = 51735
		,next_id = 517353
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5173502]
	};
get_skill(517353) -> 
	#skill_data{
		bid = 517353
		,name = ?T("松鼠轰击")
		,owner = ?T("拉塔托斯克")
		,group = 51735
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5173503]
	};
get_skill(517401) -> 
	#skill_data{
		bid = 517401
		,name = ?T("疾风灵动")
		,owner = ?T("拉塔托斯克")
		,group = 51740
		,next_id = 517402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [5174011,5174021]
	};
get_skill(517402) -> 
	#skill_data{
		bid = 517402
		,name = ?T("疾风灵动")
		,owner = ?T("拉塔托斯克")
		,group = 51740
		,next_id = 517403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [5174012,5174022]
	};
get_skill(517403) -> 
	#skill_data{
		bid = 517403
		,name = ?T("疾风灵动")
		,owner = ?T("拉塔托斯克")
		,group = 51740
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = self
		,count = 1
		,effect_list = [5174013,5174023]
	};
get_skill(517901) -> 
	#skill_data{
		bid = 517901
		,name = ?T("跑打动作")
		,owner = ?T("拉塔托斯克")
		,group = 51790
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5179001]
	};
get_skill(518001) -> 
	#skill_data{
		bid = 518001
		,name = ?T("普通攻击")
		,owner = ?T("酒神")
		,group = 51800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5180001]
	};
get_skill(518101) -> 
	#skill_data{
		bid = 518101
		,name = ?T("沉醉醇酒")
		,owner = ?T("酒神")
		,group = 51810
		,next_id = 518102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [5181001,5181011,5181021]
	};
get_skill(518102) -> 
	#skill_data{
		bid = 518102
		,name = ?T("沉醉醇酒")
		,owner = ?T("酒神")
		,group = 51810
		,next_id = 518103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [5181002,5181012,5181022]
	};
get_skill(518103) -> 
	#skill_data{
		bid = 518103
		,name = ?T("沉醉醇酒")
		,owner = ?T("酒神")
		,group = 51810
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_speed
		,target = alive_enemy
		,count = 1
		,effect_list = [5181003,5181013,5181023]
	};
get_skill(518201) -> 
	#skill_data{
		bid = 518201
		,name = ?T("酒神")
		,owner = ?T("酒神")
		,group = 51820
		,next_id = 518202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100}]
	};
get_skill(518202) -> 
	#skill_data{
		bid = 518202
		,name = ?T("酒神")
		,owner = ?T("酒神")
		,group = 51820
		,next_id = 518203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{cure,50}]
	};
get_skill(518203) -> 
	#skill_data{
		bid = 518203
		,name = ?T("酒神")
		,owner = ?T("酒神")
		,group = 51820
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
get_skill(518301) -> 
	#skill_data{
		bid = 518301
		,name = ?T("圣酿恩赐")
		,owner = ?T("酒神")
		,group = 51830
		,next_id = 518302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5183001,5183011]
	};
get_skill(518302) -> 
	#skill_data{
		bid = 518302
		,name = ?T("圣酿恩赐")
		,owner = ?T("酒神")
		,group = 51830
		,next_id = 518303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5183002,5183012]
	};
get_skill(518303) -> 
	#skill_data{
		bid = 518303
		,name = ?T("圣酿恩赐")
		,owner = ?T("酒神")
		,group = 51830
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5183003,5183013]
	};
get_skill(518401) -> 
	#skill_data{
		bid = 518401
		,name = ?T("秘酒涟漪")
		,owner = ?T("酒神")
		,group = 51840
		,next_id = 518402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_ally
		,count = 1
		,effect_list = [5184011,5184001]
	};
get_skill(518402) -> 
	#skill_data{
		bid = 518402
		,name = ?T("秘酒涟漪")
		,owner = ?T("酒神")
		,group = 51840
		,next_id = 518403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_ally
		,count = 1
		,effect_list = [5184012,5184002]
	};
get_skill(518403) -> 
	#skill_data{
		bid = 518403
		,name = ?T("秘酒涟漪")
		,owner = ?T("酒神")
		,group = 51840
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_ally
		,count = 1
		,effect_list = [5184013,5184003]
	};
get_skill(518901) -> 
	#skill_data{
		bid = 518901
		,name = ?T("跑打动作")
		,owner = ?T("酒神")
		,group = 51890
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5189001]
	};
get_skill(519001) -> 
	#skill_data{
		bid = 519001
		,name = ?T("普通攻击")
		,owner = ?T("维纳斯")
		,group = 51900
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5190001]
	};
get_skill(519101) -> 
	#skill_data{
		bid = 519101
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯")
		,group = 51910
		,next_id = 519102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5191001,5191011]
	};
get_skill(519102) -> 
	#skill_data{
		bid = 519102
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯")
		,group = 51910
		,next_id = 519103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5191002,5191012,5191022]
	};
get_skill(519103) -> 
	#skill_data{
		bid = 519103
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯")
		,group = 51910
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5191003,5191013,5191023]
	};
get_skill(519201) -> 
	#skill_data{
		bid = 519201
		,name = ?T("圣赐女神")
		,owner = ?T("维纳斯")
		,group = 51920
		,next_id = 519202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(519202) -> 
	#skill_data{
		bid = 519202
		,name = ?T("圣赐女神")
		,owner = ?T("维纳斯")
		,group = 51920
		,next_id = 519203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(519203) -> 
	#skill_data{
		bid = 519203
		,name = ?T("圣赐女神")
		,owner = ?T("维纳斯")
		,group = 51920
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
get_skill(519301) -> 
	#skill_data{
		bid = 519301
		,name = ?T("绚蝶天籁")
		,owner = ?T("维纳斯")
		,group = 51930
		,next_id = 519302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5193011,5193021]
	};
get_skill(519302) -> 
	#skill_data{
		bid = 519302
		,name = ?T("绚蝶天籁")
		,owner = ?T("维纳斯")
		,group = 51930
		,next_id = 519303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5193012,5193022]
	};
get_skill(519303) -> 
	#skill_data{
		bid = 519303
		,name = ?T("绚蝶天籁")
		,owner = ?T("维纳斯")
		,group = 51930
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5193013,5193023]
	};
get_skill(519401) -> 
	#skill_data{
		bid = 519401
		,name = ?T("光之和弦")
		,owner = ?T("维纳斯")
		,group = 51940
		,next_id = 519402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [5194011,5194031]
	};
get_skill(519402) -> 
	#skill_data{
		bid = 519402
		,name = ?T("光之和弦")
		,owner = ?T("维纳斯")
		,group = 51940
		,next_id = 519403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [5194012,5194032]
	};
get_skill(519403) -> 
	#skill_data{
		bid = 519403
		,name = ?T("光之和弦")
		,owner = ?T("维纳斯")
		,group = 51940
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_combat_begin
		,target = self
		,count = 1
		,effect_list = [5194013,5194033]
	};
get_skill(519151) -> 
	#skill_data{
		bid = 519151
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯")
		,group = 51915
		,next_id = 519152
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5191501,5191511]
	};
get_skill(519152) -> 
	#skill_data{
		bid = 519152
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯")
		,group = 51915
		,next_id = 519153
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5191502,5191512,5191522]
	};
get_skill(519153) -> 
	#skill_data{
		bid = 519153
		,name = ?T("魔力音符")
		,owner = ?T("维纳斯")
		,group = 51915
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_enemy
		,count = 1
		,effect_list = [5191503,5191513,5191523]
	};
get_skill(519901) -> 
	#skill_data{
		bid = 519901
		,name = ?T("跑打动作")
		,owner = ?T("维纳斯")
		,group = 51990
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(520001) -> 
	#skill_data{
		bid = 520001
		,name = ?T("普通攻击")
		,owner = ?T("哪吒")
		,group = 52000
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5200001]
	};
get_skill(520101) -> 
	#skill_data{
		bid = 520101
		,name = ?T("神枪连击")
		,owner = ?T("哪吒")
		,group = 52010
		,next_id = 520102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5201011,5201021,5201031,5201041,5201051]
	};
get_skill(520102) -> 
	#skill_data{
		bid = 520102
		,name = ?T("神枪连击")
		,owner = ?T("哪吒")
		,group = 52010
		,next_id = 520103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5201012,5201022,5201032,5201042,5201052]
	};
get_skill(520103) -> 
	#skill_data{
		bid = 520103
		,name = ?T("神枪连击")
		,owner = ?T("哪吒")
		,group = 52010
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5201013,5201023,5201033,5201043,5201053,5201063]
	};
get_skill(520201) -> 
	#skill_data{
		bid = 520201
		,name = ?T("红绫护体")
		,owner = ?T("哪吒")
		,group = 52020
		,next_id = 520202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(520202) -> 
	#skill_data{
		bid = 520202
		,name = ?T("红绫护体")
		,owner = ?T("哪吒")
		,group = 52020
		,next_id = 520203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(520203) -> 
	#skill_data{
		bid = 520203
		,name = ?T("红绫护体")
		,owner = ?T("哪吒")
		,group = 52020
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
get_skill(520301) -> 
	#skill_data{
		bid = 520301
		,name = ?T("魔化")
		,owner = ?T("哪吒")
		,group = 52030
		,next_id = 520302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [5203001,5203011]
	};
get_skill(520302) -> 
	#skill_data{
		bid = 520302
		,name = ?T("魔化")
		,owner = ?T("哪吒")
		,group = 52030
		,next_id = 520303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [5203002,5203012]
	};
get_skill(520303) -> 
	#skill_data{
		bid = 520303
		,name = ?T("魔化")
		,owner = ?T("哪吒")
		,group = 52030
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [5203003,5203013]
	};
get_skill(520401) -> 
	#skill_data{
		bid = 520401
		,name = ?T("三昧真火")
		,owner = ?T("哪吒")
		,group = 52040
		,next_id = 520402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [5204011]
	};
get_skill(520402) -> 
	#skill_data{
		bid = 520402
		,name = ?T("三昧真火")
		,owner = ?T("哪吒")
		,group = 52040
		,next_id = 520403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [5204012]
	};
get_skill(520403) -> 
	#skill_data{
		bid = 520403
		,name = ?T("三昧真火")
		,owner = ?T("哪吒")
		,group = 52040
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [5204013]
	};
get_skill(520501) -> 
	#skill_data{
		bid = 520501
		,name = ?T("神枪连击")
		,owner = ?T("哪吒")
		,group = 52050
		,next_id = 520502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5205011,5205021,5205031,5205041,5205051]
	};
get_skill(520502) -> 
	#skill_data{
		bid = 520502
		,name = ?T("神枪连击")
		,owner = ?T("哪吒")
		,group = 52050
		,next_id = 520503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5205012,5205022,5205032,5205042,5205052]
	};
get_skill(520503) -> 
	#skill_data{
		bid = 520503
		,name = ?T("神枪连击")
		,owner = ?T("哪吒")
		,group = 52050
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5205013,5205023,5205033,5205043,5205053,5201063]
	};
get_skill(520399) -> 
	#skill_data{
		bid = 520399
		,name = ?T("魔化还原")
		,owner = ?T("哪吒")
		,group = 52039
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5205011,5205021,5205031,5205041,5205051]
	};
get_skill(520901) -> 
	#skill_data{
		bid = 520901
		,name = ?T("跑打动作")
		,owner = ?T("哪吒")
		,group = 52090
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5209001]
	};
get_skill(521001) -> 
	#skill_data{
		bid = 521001
		,name = ?T("普通攻击")
		,owner = ?T("尼德霍格")
		,group = 52100
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5210001]
	};
get_skill(521801) -> 
	#skill_data{
		bid = 521801
		,name = ?T("普通攻击（龙）")
		,owner = ?T("尼德霍格")
		,group = 52180
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5218001]
	};
get_skill(521101) -> 
	#skill_data{
		bid = 521101
		,name = ?T("暗影利爪")
		,owner = ?T("尼德霍格")
		,group = 52110
		,next_id = 521102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5211001]
	};
get_skill(521102) -> 
	#skill_data{
		bid = 521102
		,name = ?T("暗影利爪")
		,owner = ?T("尼德霍格")
		,group = 52110
		,next_id = 521103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5211002]
	};
get_skill(521103) -> 
	#skill_data{
		bid = 521103
		,name = ?T("暗影利爪")
		,owner = ?T("尼德霍格")
		,group = 52110
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5211003]
	};
get_skill(521201) -> 
	#skill_data{
		bid = 521201
		,name = ?T("诅咒龙躯")
		,owner = ?T("尼德霍格")
		,group = 52120
		,next_id = 521202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(521202) -> 
	#skill_data{
		bid = 521202
		,name = ?T("诅咒龙躯")
		,owner = ?T("尼德霍格")
		,group = 52120
		,next_id = 521203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(521203) -> 
	#skill_data{
		bid = 521203
		,name = ?T("诅咒龙躯")
		,owner = ?T("尼德霍格")
		,group = 52120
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
get_skill(521301) -> 
	#skill_data{
		bid = 521301
		,name = ?T("黯龙形态")
		,owner = ?T("尼德霍格")
		,group = 52130
		,next_id = 521302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [5213001,5213011,5213041,5213021]
	};
get_skill(521302) -> 
	#skill_data{
		bid = 521302
		,name = ?T("黯龙形态")
		,owner = ?T("尼德霍格")
		,group = 52130
		,next_id = 521303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [5213002,5213012,5213042,5213022]
	};
get_skill(521303) -> 
	#skill_data{
		bid = 521303
		,name = ?T("黯龙形态")
		,owner = ?T("尼德霍格")
		,group = 52130
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = self
		,count = 1
		,effect_list = [5213003,5213013,5213043,5213023]
	};
get_skill(521401) -> 
	#skill_data{
		bid = 521401
		,name = ?T("诅咒侵袭")
		,owner = ?T("尼德霍格")
		,group = 52140
		,next_id = 521402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [5214001]
	};
get_skill(521402) -> 
	#skill_data{
		bid = 521402
		,name = ?T("诅咒侵袭")
		,owner = ?T("尼德霍格")
		,group = 52140
		,next_id = 521403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [5214012,5214002]
	};
get_skill(521403) -> 
	#skill_data{
		bid = 521403
		,name = ?T("诅咒侵袭")
		,owner = ?T("尼德霍格")
		,group = 52140
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_hurt
		,target = self
		,count = 1
		,effect_list = [5214013,5214003]
	};
get_skill(521501) -> 
	#skill_data{
		bid = 521501
		,name = ?T("湮灭冲击")
		,owner = ?T("尼德霍格")
		,group = 52150
		,next_id = 521502
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5215001]
	};
get_skill(521502) -> 
	#skill_data{
		bid = 521502
		,name = ?T("湮灭冲击")
		,owner = ?T("尼德霍格")
		,group = 52150
		,next_id = 521503
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5215002]
	};
get_skill(521503) -> 
	#skill_data{
		bid = 521503
		,name = ?T("湮灭冲击")
		,owner = ?T("尼德霍格")
		,group = 52150
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5215003]
	};
get_skill(521399) -> 
	#skill_data{
		bid = 521399
		,name = ?T("形态还原")
		,owner = ?T("尼德霍格")
		,group = 52139
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = alive_enemy
		,count = 1
	};
get_skill(521901) -> 
	#skill_data{
		bid = 521901
		,name = ?T("跑打动作")
		,owner = ?T("尼德霍格")
		,group = 52190
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5219001]
	};
get_skill(522001) -> 
	#skill_data{
		bid = 522001
		,name = ?T("普通攻击")
		,owner = ?T("辛西娅")
		,group = 52200
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5220001]
	};
get_skill(522801) -> 
	#skill_data{
		bid = 522801
		,name = ?T("普通攻击_狩猎印记")
		,owner = ?T("辛西娅")
		,group = 52280
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5228001]
	};
get_skill(522101) -> 
	#skill_data{
		bid = 522101
		,name = ?T("圣鹿庇护")
		,owner = ?T("辛西娅")
		,group = 52210
		,next_id = 522102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [5221001,5221021]
	};
get_skill(522102) -> 
	#skill_data{
		bid = 522102
		,name = ?T("圣鹿庇护")
		,owner = ?T("辛西娅")
		,group = 52210
		,next_id = 522103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [5221002,5221012,5221021]
	};
get_skill(522103) -> 
	#skill_data{
		bid = 522103
		,name = ?T("圣鹿庇护")
		,owner = ?T("辛西娅")
		,group = 52210
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,best_target = max_atk
		,target = alive_ally
		,count = 1
		,effect_list = [5221003,5221013,5221021]
	};
get_skill(522111) -> 
	#skill_data{
		bid = 522111
		,name = ?T("复活")
		,owner = ?T("辛西娅")
		,group = 52211
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_dead
		,trigger_param = [{round_limit, 3},{wave_limit, 3}]
		,target = alive_enemy
		,count = 1
		,effect_list = [5221101]
		,priority = -2
	};
get_skill(522121) -> 
	#skill_data{
		bid = 522121
		,name = ?T("加血")
		,owner = ?T("辛西娅")
		,group = 52212
		,next_id = 0
		,min_play_time = 800
		,level = 10
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_play_all
		,target = alive_enemy
		,count = 1
		,effect_list = [5221201]
	};
get_skill(522201) -> 
	#skill_data{
		bid = 522201
		,name = ?T("狩猎之神")
		,owner = ?T("辛西娅")
		,group = 52220
		,next_id = 522202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,10}]
	};
get_skill(522202) -> 
	#skill_data{
		bid = 522202
		,name = ?T("狩猎之神")
		,owner = ?T("辛西娅")
		,group = 52220
		,next_id = 522203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,20}]
	};
get_skill(522203) -> 
	#skill_data{
		bid = 522203
		,name = ?T("狩猎之神")
		,owner = ?T("辛西娅")
		,group = 52220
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
get_skill(522301) -> 
	#skill_data{
		bid = 522301
		,name = ?T("辉月之矢")
		,owner = ?T("辛西娅")
		,group = 52230
		,next_id = 522302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5223001]
	};
get_skill(522302) -> 
	#skill_data{
		bid = 522302
		,name = ?T("辉月之矢")
		,owner = ?T("辛西娅")
		,group = 52230
		,next_id = 522303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5223002,5223012]
	};
get_skill(522303) -> 
	#skill_data{
		bid = 522303
		,name = ?T("辉月之矢")
		,owner = ?T("辛西娅")
		,group = 52230
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5223003,5223013]
	};
get_skill(522401) -> 
	#skill_data{
		bid = 522401
		,name = ?T("疾风狩猎")
		,owner = ?T("辛西娅")
		,group = 52240
		,next_id = 522402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_enemy_use_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5224001]
		,add_attr = []
		,skill_changed = [{52200,52280}]
	};
get_skill(522402) -> 
	#skill_data{
		bid = 522402
		,name = ?T("疾风狩猎")
		,owner = ?T("辛西娅")
		,group = 52240
		,next_id = 522403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_enemy_use_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5224002]
		,skill_changed = [{52200,52280}]
	};
get_skill(522403) -> 
	#skill_data{
		bid = 522403
		,name = ?T("疾风狩猎")
		,owner = ?T("辛西娅")
		,group = 52240
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_enemy_use_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5224003]
		,skill_changed = [{52200,52280}]
	};
get_skill(522901) -> 
	#skill_data{
		bid = 522901
		,name = ?T("跑打动作")
		,owner = ?T("辛西娅")
		,group = 52290
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5229001]
	};
get_skill(523001) -> 
	#skill_data{
		bid = 523001
		,name = ?T("普通攻击")
		,owner = ?T("海姆达尔")
		,group = 52300
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5230001]
	};
get_skill(523101) -> 
	#skill_data{
		bid = 523101
		,name = ?T("天卫之躯")
		,owner = ?T("海姆达尔")
		,group = 52310
		,next_id = 523102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [5231001,5231011,5231021]
	};
get_skill(523102) -> 
	#skill_data{
		bid = 523102
		,name = ?T("天卫之躯")
		,owner = ?T("海姆达尔")
		,group = 52310
		,next_id = 523103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [5231002,5231012,5231022]
	};
get_skill(523103) -> 
	#skill_data{
		bid = 523103
		,name = ?T("天卫之躯")
		,owner = ?T("海姆达尔")
		,group = 52310
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [5231033,5231003,5231013,5231023]
	};
get_skill(523201) -> 
	#skill_data{
		bid = 523201
		,name = ?T("不屈守护神")
		,owner = ?T("海姆达尔")
		,group = 52320
		,next_id = 523202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [5232001]
		,add_attr = [{hp_max_per,200},{def_per,100}]
	};
get_skill(523202) -> 
	#skill_data{
		bid = 523202
		,name = ?T("不屈守护神")
		,owner = ?T("海姆达尔")
		,group = 52320
		,next_id = 523203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [5232002]
		,add_attr = [{hp_max_per,300},{def_per,150},{res,50}]
	};
get_skill(523203) -> 
	#skill_data{
		bid = 523203
		,name = ?T("不屈守护神")
		,owner = ?T("海姆达尔")
		,group = 52320
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,effect_list = [5232003]
		,add_attr = [{hp_max_per,400},{def_per,200},{res,100}]
	};
get_skill(523301) -> 
	#skill_data{
		bid = 523301
		,name = ?T("烈焰重斩")
		,owner = ?T("海姆达尔")
		,group = 52330
		,next_id = 523302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5233001,5233011]
	};
get_skill(523302) -> 
	#skill_data{
		bid = 523302
		,name = ?T("烈焰重斩")
		,owner = ?T("海姆达尔")
		,group = 52330
		,next_id = 523303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5233002,5233012,5233022]
	};
get_skill(523303) -> 
	#skill_data{
		bid = 523303
		,name = ?T("烈焰重斩")
		,owner = ?T("海姆达尔")
		,group = 52330
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5233003,5233013,5233023]
	};
get_skill(523401) -> 
	#skill_data{
		bid = 523401
		,name = ?T("破晓守护")
		,owner = ?T("海姆达尔")
		,group = 52340
		,next_id = 523402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5234001]
	};
get_skill(523402) -> 
	#skill_data{
		bid = 523402
		,name = ?T("破晓守护")
		,owner = ?T("海姆达尔")
		,group = 52340
		,next_id = 523403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5234002]
	};
get_skill(523403) -> 
	#skill_data{
		bid = 523403
		,name = ?T("破晓守护")
		,owner = ?T("海姆达尔")
		,group = 52340
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_round_begin
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5234003]
	};
get_skill(523901) -> 
	#skill_data{
		bid = 523901
		,name = ?T("跑打动作")
		,owner = ?T("海姆达尔")
		,group = 52390
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5239001]
	};
get_skill(524001) -> 
	#skill_data{
		bid = 524001
		,name = ?T("普通攻击")
		,owner = ?T("阿蒙")
		,group = 52400
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5240001]
	};
get_skill(524101) -> 
	#skill_data{
		bid = 524101
		,name = ?T("正位支配")
		,owner = ?T("阿蒙")
		,group = 52410
		,next_id = 524102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5241001,5241101]
	};
get_skill(524102) -> 
	#skill_data{
		bid = 524102
		,name = ?T("正位支配")
		,owner = ?T("阿蒙")
		,group = 52410
		,next_id = 524103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5241002,5241102]
	};
get_skill(524103) -> 
	#skill_data{
		bid = 524103
		,name = ?T("正位支配")
		,owner = ?T("阿蒙")
		,group = 52410
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_ally
		,count = 1
		,effect_list = [5241003,5241103,5241203]
	};
get_skill(524201) -> 
	#skill_data{
		bid = 524201
		,name = ?T("魔神血统")
		,owner = ?T("阿蒙")
		,group = 52420
		,next_id = 524202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed,5}]
	};
get_skill(524202) -> 
	#skill_data{
		bid = 524202
		,name = ?T("魔神血统")
		,owner = ?T("阿蒙")
		,group = 52420
		,next_id = 524203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed,10}]
	};
get_skill(524203) -> 
	#skill_data{
		bid = 524203
		,name = ?T("魔神血统")
		,owner = ?T("阿蒙")
		,group = 52420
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
get_skill(524301) -> 
	#skill_data{
		bid = 524301
		,name = ?T("噩梦翻牌")
		,owner = ?T("阿蒙")
		,group = 52430
		,next_id = 524302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5243001]
	};
get_skill(524302) -> 
	#skill_data{
		bid = 524302
		,name = ?T("噩梦翻牌")
		,owner = ?T("阿蒙")
		,group = 52430
		,next_id = 524303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5243002]
	};
get_skill(524303) -> 
	#skill_data{
		bid = 524303
		,name = ?T("噩梦翻牌")
		,owner = ?T("阿蒙")
		,group = 52430
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5243003]
	};
get_skill(524401) -> 
	#skill_data{
		bid = 524401
		,name = ?T("因果逆转")
		,owner = ?T("阿蒙")
		,group = 52440
		,next_id = 524402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_use_active_skill
		,trigger_param = {round_limit, 1}
		,target = alive_ally
		,count = 1
		,effect_list = [5244001]
	};
get_skill(524402) -> 
	#skill_data{
		bid = 524402
		,name = ?T("因果逆转")
		,owner = ?T("阿蒙")
		,group = 52440
		,next_id = 524403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_use_active_skill
		,trigger_param = {round_limit, 1}
		,target = alive_ally
		,count = 1
		,effect_list = [5244002]
	};
get_skill(524403) -> 
	#skill_data{
		bid = 524403
		,name = ?T("因果逆转")
		,owner = ?T("阿蒙")
		,group = 52440
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 1
		,type = passive_skill
		,trigger_condition = after_use_active_skill
		,trigger_param = {round_limit, 1}
		,target = alive_ally
		,count = 1
		,effect_list = [5244003,5244103]
	};
get_skill(524901) -> 
	#skill_data{
		bid = 524901
		,name = ?T("跑打动作")
		,owner = ?T("阿蒙")
		,group = 52490
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5249001]
	};
get_skill(525001) -> 
	#skill_data{
		bid = 525001
		,name = ?T("普通攻击")
		,owner = ?T("加百列")
		,group = 52500
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5250001]
	};
get_skill(525801) -> 
	#skill_data{
		bid = 525801
		,name = ?T("普通攻击")
		,owner = ?T("加百列")
		,group = 52580
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5258001]
	};
get_skill(525101) -> 
	#skill_data{
		bid = 525101
		,name = ?T("落羽枪舞")
		,owner = ?T("加百列")
		,group = 52510
		,next_id = 525102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [5251001]
	};
get_skill(525102) -> 
	#skill_data{
		bid = 525102
		,name = ?T("落羽枪舞")
		,owner = ?T("加百列")
		,group = 52510
		,next_id = 525103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [5251002]
	};
get_skill(525103) -> 
	#skill_data{
		bid = 525103
		,name = ?T("落羽枪舞")
		,owner = ?T("加百列")
		,group = 52510
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = self
		,count = 1
		,effect_list = [5251003]
	};
get_skill(525201) -> 
	#skill_data{
		bid = 525201
		,name = ?T("羽翼之盾")
		,owner = ?T("加百列")
		,group = 52520
		,next_id = 525202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{tenacity,100}]
	};
get_skill(525202) -> 
	#skill_data{
		bid = 525202
		,name = ?T("羽翼之盾")
		,owner = ?T("加百列")
		,group = 52520
		,next_id = 525203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{tenacity,200}]
	};
get_skill(525203) -> 
	#skill_data{
		bid = 525203
		,name = ?T("羽翼之盾")
		,owner = ?T("加百列")
		,group = 52520
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{atk_per,200},{tenacity,300}]
	};
get_skill(525301) -> 
	#skill_data{
		bid = 525301
		,name = ?T("圣洁长枪")
		,owner = ?T("加百列")
		,group = 52530
		,next_id = 525302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5253001]
	};
get_skill(525302) -> 
	#skill_data{
		bid = 525302
		,name = ?T("圣洁长枪")
		,owner = ?T("加百列")
		,group = 52530
		,next_id = 525303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5253002]
	};
get_skill(525303) -> 
	#skill_data{
		bid = 525303
		,name = ?T("圣洁长枪")
		,owner = ?T("加百列")
		,group = 52530
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_after_hurt
		,target = alive_ally_except_self
		,count = 1
		,effect_list = [5253003]
		,skill_changed = [{52500,52580}]
	};
get_skill(525401) -> 
	#skill_data{
		bid = 525401
		,name = ?T("天使铠装")
		,owner = ?T("加百列")
		,group = 52540
		,next_id = 525402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5254001]
	};
get_skill(525402) -> 
	#skill_data{
		bid = 525402
		,name = ?T("天使铠装")
		,owner = ?T("加百列")
		,group = 52540
		,next_id = 525403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5254002]
	};
get_skill(525403) -> 
	#skill_data{
		bid = 525403
		,name = ?T("天使铠装")
		,owner = ?T("加百列")
		,group = 52540
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_be_hurt_once
		,target = alive_enemy
		,count = 1
		,effect_list = [5254003,5254013,5254023,5254033,5254043]
	};
get_skill(525901) -> 
	#skill_data{
		bid = 525901
		,name = ?T("跑打动作")
		,owner = ?T("加百列")
		,group = 52590
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5259001]
	};
get_skill(526001) -> 
	#skill_data{
		bid = 526001
		,name = ?T("普通攻击")
		,owner = ?T("利维坦")
		,group = 52600
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5260001,5263012]
	};
get_skill(526101) -> 
	#skill_data{
		bid = 526101
		,name = ?T("鲛刺谍影")
		,owner = ?T("利维坦")
		,group = 52610
		,next_id = 526102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5261001,5261011,5263012]
	};
get_skill(526102) -> 
	#skill_data{
		bid = 526102
		,name = ?T("鲛刺谍影")
		,owner = ?T("利维坦")
		,group = 52610
		,next_id = 526103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5261002,5261012,5263012]
	};
get_skill(526103) -> 
	#skill_data{
		bid = 526103
		,name = ?T("鲛刺谍影")
		,owner = ?T("利维坦")
		,group = 52610
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5261003,5261013,5263012]
	};
get_skill(526201) -> 
	#skill_data{
		bid = 526201
		,name = ?T("复仇之刃")
		,owner = ?T("利维坦")
		,group = 52620
		,next_id = 526202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{atk_per,200},{hp_max_per,100},{crit_rate,50}]
	};
get_skill(526202) -> 
	#skill_data{
		bid = 526202
		,name = ?T("复仇之刃")
		,owner = ?T("利维坦")
		,group = 52620
		,next_id = 526203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [5262012]
		,add_attr = [{atk_per,300},{hp_max_per,150},{crit_rate,100}]
	};
get_skill(526203) -> 
	#skill_data{
		bid = 526203
		,name = ?T("复仇之刃")
		,owner = ?T("利维坦")
		,group = 52620
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = temp_be_hurt
		,target = self
		,count = 1
		,effect_list = [5262003,5262013]
		,add_attr = [{atk_per,400},{hp_max_per,200},{crit_rate,150}]
	};
get_skill(526301) -> 
	#skill_data{
		bid = 526301
		,name = ?T("深海突袭")
		,owner = ?T("利维坦")
		,group = 52630
		,next_id = 526302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5263001,5263013]
	};
get_skill(526302) -> 
	#skill_data{
		bid = 526302
		,name = ?T("深海突袭")
		,owner = ?T("利维坦")
		,group = 52630
		,next_id = 526303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5263002,5263013,5263023]
	};
get_skill(526303) -> 
	#skill_data{
		bid = 526303
		,name = ?T("深海突袭")
		,owner = ?T("利维坦")
		,group = 52630
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5263003,5263013,5263023]
	};
get_skill(526401) -> 
	#skill_data{
		bid = 526401
		,name = ?T("活性之肤")
		,owner = ?T("利维坦")
		,group = 52640
		,next_id = 526402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [5264001]
	};
get_skill(526402) -> 
	#skill_data{
		bid = 526402
		,name = ?T("活性之肤")
		,owner = ?T("利维坦")
		,group = 52640
		,next_id = 526403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [5264002]
	};
get_skill(526403) -> 
	#skill_data{
		bid = 526403
		,name = ?T("活性之肤")
		,owner = ?T("利维坦")
		,group = 52640
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = before_use_skill
		,target = self
		,count = 1
		,effect_list = [5264003,5264013]
	};
get_skill(526901) -> 
	#skill_data{
		bid = 526901
		,name = ?T("普通攻击")
		,owner = ?T("利维坦")
		,group = 52690
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5269001]
	};
get_skill(527001) -> 
	#skill_data{
		bid = 527001
		,name = ?T("普通攻击")
		,owner = ?T("塞莎特")
		,group = 52700
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5270001]
	};
get_skill(527101) -> 
	#skill_data{
		bid = 527101
		,name = ?T("暴风冲击")
		,owner = ?T("塞莎特")
		,group = 52710
		,next_id = 527102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5271001,5271011]
	};
get_skill(527102) -> 
	#skill_data{
		bid = 527102
		,name = ?T("暴风冲击")
		,owner = ?T("塞莎特")
		,group = 52710
		,next_id = 527103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5271002,5271012]
	};
get_skill(527103) -> 
	#skill_data{
		bid = 527103
		,name = ?T("暴风冲击")
		,owner = ?T("塞莎特")
		,group = 52710
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5271003,5271013]
	};
get_skill(527201) -> 
	#skill_data{
		bid = 527201
		,name = ?T("风能支配")
		,owner = ?T("塞莎特")
		,group = 52720
		,next_id = 527202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_ally_get_speed
		,target = self
		,count = 1
		,effect_list = [5272001]
		,add_attr = [{atk_per,200},{hp_max_per,100},{speed, 10}]
	};
get_skill(527202) -> 
	#skill_data{
		bid = 527202
		,name = ?T("风能支配")
		,owner = ?T("塞莎特")
		,group = 52720
		,next_id = 527203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_ally_get_speed
		,target = self
		,count = 1
		,effect_list = [5272002]
		,add_attr = [{atk_per,300},{hp_max_per,150},{speed, 20}]
	};
get_skill(527203) -> 
	#skill_data{
		bid = 527203
		,name = ?T("风能支配")
		,owner = ?T("塞莎特")
		,group = 52720
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_ally_get_speed
		,target = self
		,count = 1
		,effect_list = [5272003]
		,add_attr = [{atk_per,400},{hp_max_per,200},{speed, 30}]
	};
get_skill(527301) -> 
	#skill_data{
		bid = 527301
		,name = ?T("风灵爆裂")
		,owner = ?T("塞莎特")
		,group = 52730
		,next_id = 527302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5273001,5273011]
	};
get_skill(527302) -> 
	#skill_data{
		bid = 527302
		,name = ?T("风灵爆裂")
		,owner = ?T("塞莎特")
		,group = 52730
		,next_id = 527303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5273002,5273012]
	};
get_skill(527303) -> 
	#skill_data{
		bid = 527303
		,name = ?T("风灵爆裂")
		,owner = ?T("塞莎特")
		,group = 52730
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5273003,5273013]
	};
get_skill(527401) -> 
	#skill_data{
		bid = 527401
		,name = ?T("风灵侵袭")
		,owner = ?T("塞莎特")
		,group = 52740
		,next_id = 527402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_hurt_effect
		,target = alive_enemy
		,count = 1
		,effect_list = [5274001]
	};
get_skill(527402) -> 
	#skill_data{
		bid = 527402
		,name = ?T("风灵侵袭")
		,owner = ?T("塞莎特")
		,group = 52740
		,next_id = 527403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_hurt_effect
		,target = alive_enemy
		,count = 1
		,effect_list = [5274002]
	};
get_skill(527403) -> 
	#skill_data{
		bid = 527403
		,name = ?T("风灵侵袭")
		,owner = ?T("塞莎特")
		,group = 52740
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = after_hurt_effect
		,target = alive_enemy
		,count = 1
		,effect_list = [5274003]
	};
get_skill(528001) -> 
	#skill_data{
		bid = 528001
		,name = ?T("普通攻击")
		,owner = ?T("阿奇丽")
		,group = 52800
		,next_id = 0
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 1
		,cd = 0
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5280001]
	};
get_skill(528101) -> 
	#skill_data{
		bid = 528101
		,name = ?T("火灵加护")
		,owner = ?T("阿奇丽")
		,group = 52810
		,next_id = 528102
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_ally
		,count = 1
		,effect_list = [5281001,5281011]
	};
get_skill(528102) -> 
	#skill_data{
		bid = 528102
		,name = ?T("火灵加护")
		,owner = ?T("阿奇丽")
		,group = 52810
		,next_id = 528103
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_ally
		,count = 1
		,effect_list = [5281002,5281012]
	};
get_skill(528103) -> 
	#skill_data{
		bid = 528103
		,name = ?T("火灵加护")
		,owner = ?T("阿奇丽")
		,group = 52810
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 2
		,type = active_skill
		,best_target = min_hp_per
		,target = alive_ally
		,count = 1
		,effect_list = [5281003,5281023,5281013]
	};
get_skill(528201) -> 
	#skill_data{
		bid = 528201
		,name = ?T("炎龙血统")
		,owner = ?T("阿奇丽")
		,group = 52820
		,next_id = 528202
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,200},{atk_per,100},{speed,10}]
	};
get_skill(528202) -> 
	#skill_data{
		bid = 528202
		,name = ?T("炎龙血统")
		,owner = ?T("阿奇丽")
		,group = 52820
		,next_id = 528203
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,300},{atk_per,150},{speed,20}]
	};
get_skill(528203) -> 
	#skill_data{
		bid = 528203
		,name = ?T("炎龙血统")
		,owner = ?T("阿奇丽")
		,group = 52820
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,target = self
		,count = 1
		,add_attr = [{hp_max_per,400},{atk_per,200},{speed,30}]
	};
get_skill(528301) -> 
	#skill_data{
		bid = 528301
		,name = ?T("炎煌冲击")
		,owner = ?T("阿奇丽")
		,group = 52830
		,next_id = 528302
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5283001,5283011]
	};
get_skill(528302) -> 
	#skill_data{
		bid = 528302
		,name = ?T("炎煌冲击")
		,owner = ?T("阿奇丽")
		,group = 52830
		,next_id = 528303
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5283002,5283012]
	};
get_skill(528303) -> 
	#skill_data{
		bid = 528303
		,name = ?T("炎煌冲击")
		,owner = ?T("阿奇丽")
		,group = 52830
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 4
		,type = active_skill
		,target = alive_enemy
		,count = 1
		,effect_list = [5283003,5283013]
	};
get_skill(528401) -> 
	#skill_data{
		bid = 528401
		,name = ?T("异能萃集")
		,owner = ?T("阿奇丽")
		,group = 52840
		,next_id = 528402
		,min_play_time = 800
		,level = 1
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_rand_begin_buff_dps
		,target = alive_ally
		,count = 1
		,effect_list = [5284001]
	};
get_skill(528402) -> 
	#skill_data{
		bid = 528402
		,name = ?T("异能萃集")
		,owner = ?T("阿奇丽")
		,group = 52840
		,next_id = 528403
		,min_play_time = 800
		,level = 2
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_rand_begin_buff_dps
		,target = alive_ally
		,count = 1
		,effect_list = [5284002]
	};
get_skill(528403) -> 
	#skill_data{
		bid = 528403
		,name = ?T("异能萃集")
		,owner = ?T("阿奇丽")
		,group = 52840
		,next_id = 0
		,min_play_time = 800
		,level = 3
		,is_normal_skill = 0
		,cd = 0
		,type = passive_skill
		,trigger_condition = when_rand_begin_buff_dps
		,target = alive_ally
		,count = 1
		,effect_list = [5284003]
	};
get_skill(528501) -> 
	#skill_data{
		bid = 528501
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
		,effect_list = [5285001]
	};
get_skill(528502) -> 
	#skill_data{
		bid = 528502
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
		,effect_list = [5285002]
	};
get_skill(528503) -> 
	#skill_data{
		bid = 528503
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
		,effect_list = [5285003]
	};
get_skill(_)->undefined.

get_effect(100001) -> 
	#effect_data{
		bid = 100001
		,group = 1000
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(100101) -> 
	#effect_data{
		bid = 100101
		,group = 1001
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1001101) -> 
	#effect_data{
		bid = 1001101
		,group = 10011
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1500001) -> 
	#effect_data{
		bid = 1500001
		,group = 15000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1501001) -> 
	#effect_data{
		bid = 1501001
		,group = 15010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1710}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1501002) -> 
	#effect_data{
		bid = 1501002
		,group = 15010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1501003) -> 
	#effect_data{
		bid = 1501003
		,group = 15010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2460}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1501011) -> 
	#effect_data{
		bid = 1501011
		,group = 15010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(1501012) -> 
	#effect_data{
		bid = 1501012
		,group = 15010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(1501013) -> 
	#effect_data{
		bid = 1501013
		,group = 15010
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1501023) -> 
	#effect_data{
		bid = 1501023
		,group = 15010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10521]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1503001) -> 
	#effect_data{
		bid = 1503001
		,group = 15030
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1503002) -> 
	#effect_data{
		bid = 1503002
		,group = 15030
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1360}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1503003) -> 
	#effect_data{
		bid = 1503003
		,group = 15030
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1630}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1503011) -> 
	#effect_data{
		bid = 1503011
		,group = 15030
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
get_effect(1503012) -> 
	#effect_data{
		bid = 1503012
		,group = 15030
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
get_effect(1503013) -> 
	#effect_data{
		bid = 1503013
		,group = 15030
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
get_effect(1504001) -> 
	#effect_data{
		bid = 1504001
		,group = 15040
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
get_effect(1504002) -> 
	#effect_data{
		bid = 1504002
		,group = 15040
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
get_effect(1504003) -> 
	#effect_data{
		bid = 1504003
		,group = 15040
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
get_effect(1504011) -> 
	#effect_data{
		bid = 1504011
		,group = 15040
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
get_effect(1504012) -> 
	#effect_data{
		bid = 1504012
		,group = 15040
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
get_effect(1509001) -> 
	#effect_data{
		bid = 1509001
		,group = 15090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1510001) -> 
	#effect_data{
		bid = 1510001
		,group = 15100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1511001) -> 
	#effect_data{
		bid = 1511001
		,group = 15110
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,720},{buff, [23001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(1511002) -> 
	#effect_data{
		bid = 1511002
		,group = 15110
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860},{buff, [23002]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(1511003) -> 
	#effect_data{
		bid = 1511003
		,group = 15110
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1030},{buff, [23002,23202]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(1513001) -> 
	#effect_data{
		bid = 1513001
		,group = 15130
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,990},{buff, [28001]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(1513002) -> 
	#effect_data{
		bid = 1513002
		,group = 15130
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1513003) -> 
	#effect_data{
		bid = 1513003
		,group = 15130
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1320}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1513102) -> 
	#effect_data{
		bid = 1513102
		,group = 15130
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 530
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(1513103) -> 
	#effect_data{
		bid = 1513103
		,group = 15130
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(1513202) -> 
	#effect_data{
		bid = 1513202
		,group = 15130
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 330
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(1513203) -> 
	#effect_data{
		bid = 1513203
		,group = 15130
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(1514001) -> 
	#effect_data{
		bid = 1514001
		,group = 15140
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
get_effect(1514002) -> 
	#effect_data{
		bid = 1514002
		,group = 15140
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
get_effect(1514003) -> 
	#effect_data{
		bid = 1514003
		,group = 15140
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
get_effect(1514101) -> 
	#effect_data{
		bid = 1514101
		,group = 15140
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1519001) -> 
	#effect_data{
		bid = 1519001
		,group = 15190
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1520001) -> 
	#effect_data{
		bid = 1520001
		,group = 15200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1521001) -> 
	#effect_data{
		bid = 1521001
		,group = 15210
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,880},{buff, [20901]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(1521002) -> 
	#effect_data{
		bid = 1521002
		,group = 15210
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1060},{buff, [20901]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(1521003) -> 
	#effect_data{
		bid = 1521003
		,group = 15210
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1270},{buff, [20901]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,900},{2,800},{3,700},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(1523001) -> 
	#effect_data{
		bid = 1523001
		,group = 15230
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1523002) -> 
	#effect_data{
		bid = 1523002
		,group = 15230
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1523003) -> 
	#effect_data{
		bid = 1523003
		,group = 15230
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1523101) -> 
	#effect_data{
		bid = 1523101
		,group = 15130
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
get_effect(1523102) -> 
	#effect_data{
		bid = 1523102
		,group = 15130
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
get_effect(1523103) -> 
	#effect_data{
		bid = 1523103
		,group = 15130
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
get_effect(1523203) -> 
	#effect_data{
		bid = 1523203
		,group = 15130
		,target_type = last_target
		,target_num = 100
		,condition = target_state
		,condition_param = {no_buff, 209}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28101]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(1524001) -> 
	#effect_data{
		bid = 1524001
		,group = 15240
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22001]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(1524002) -> 
	#effect_data{
		bid = 1524002
		,group = 15240
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22001]}]
		,base_hit = 350
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(1524003) -> 
	#effect_data{
		bid = 1524003
		,group = 15240
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22001]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(1530001) -> 
	#effect_data{
		bid = 1530001
		,group = 15300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1531001) -> 
	#effect_data{
		bid = 1531001
		,group = 15310
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1700}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1531002) -> 
	#effect_data{
		bid = 1531002
		,group = 15310
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1531003) -> 
	#effect_data{
		bid = 1531003
		,group = 15310
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2450},{buff, [21301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533001) -> 
	#effect_data{
		bid = 1533001
		,group = 15330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533002) -> 
	#effect_data{
		bid = 1533002
		,group = 15330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533003) -> 
	#effect_data{
		bid = 1533003
		,group = 15330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533101) -> 
	#effect_data{
		bid = 1533101
		,group = 15330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533102) -> 
	#effect_data{
		bid = 1533102
		,group = 15330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533103) -> 
	#effect_data{
		bid = 1533103
		,group = 15330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533201) -> 
	#effect_data{
		bid = 1533201
		,group = 15330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533202) -> 
	#effect_data{
		bid = 1533202
		,group = 15330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533203) -> 
	#effect_data{
		bid = 1533203
		,group = 15330
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533301) -> 
	#effect_data{
		bid = 1533301
		,group = 15330
		,target_type = enemy_default
		,target_num = 1
		,passive_effect = after_kill_enemy_back
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 15330},{per,500},{def_dizzy,1},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(1533401) -> 
	#effect_data{
		bid = 1533401
		,group = 15330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1533403) -> 
	#effect_data{
		bid = 1533403
		,group = 15330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(1534001) -> 
	#effect_data{
		bid = 1534001
		,group = 15340
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,condition_param = {hp_per,'<',300}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1534002) -> 
	#effect_data{
		bid = 1534002
		,group = 15340
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,condition_param = {hp_per,'<',350}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1534003) -> 
	#effect_data{
		bid = 1534003
		,group = 15340
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,condition_param = {hp_per,'<',400}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1534101) -> 
	#effect_data{
		bid = 1534101
		,group = 15340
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
get_effect(1534102) -> 
	#effect_data{
		bid = 1534102
		,group = 15340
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
get_effect(1534103) -> 
	#effect_data{
		bid = 1534103
		,group = 15340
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
get_effect(1539001) -> 
	#effect_data{
		bid = 1539001
		,group = 15340
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1164}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1531501) -> 
	#effect_data{
		bid = 1531501
		,group = 15315
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1700},{buff, [21301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1531502) -> 
	#effect_data{
		bid = 1531502
		,group = 15315
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2040},{buff, [21301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1531503) -> 
	#effect_data{
		bid = 1531503
		,group = 15315
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2450},{buff, [21301,21301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1570001) -> 
	#effect_data{
		bid = 1570001
		,group = 15700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1571001) -> 
	#effect_data{
		bid = 1571001
		,group = 15710
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 765},{buff,[21301]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(1571002) -> 
	#effect_data{
		bid = 1571002
		,group = 15710
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 920},{buff,[21301]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(1571003) -> 
	#effect_data{
		bid = 1571003
		,group = 15710
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1100},{buff,[21301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1571101) -> 
	#effect_data{
		bid = 1571101
		,group = 15711
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 765}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(1571102) -> 
	#effect_data{
		bid = 1571102
		,group = 15711
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 920}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(1571103) -> 
	#effect_data{
		bid = 1571103
		,group = 15711
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1572001) -> 
	#effect_data{
		bid = 1572001
		,group = 15720
		,target_type = self
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1572002) -> 
	#effect_data{
		bid = 1572002
		,group = 15720
		,target_type = self
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1572003) -> 
	#effect_data{
		bid = 1572003
		,group = 15720
		,target_type = self
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10305]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1572101) -> 
	#effect_data{
		bid = 1572101
		,group = 15721
		,target_type = enemy_minimal_hp
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 15700},{per,500},{def_dizzy,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1572102) -> 
	#effect_data{
		bid = 1572102
		,group = 15721
		,target_type = enemy_minimal_hp
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 15700},{per,800},{def_dizzy,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1572103) -> 
	#effect_data{
		bid = 1572103
		,group = 15721
		,target_type = enemy_minimal_hp
		,target_num = 1
		,passive_effect = when_kill_enemy
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 15700},{per,1000},{def_dizzy,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1573001) -> 
	#effect_data{
		bid = 1573001
		,group = 15730
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2210}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1573002) -> 
	#effect_data{
		bid = 1573002
		,group = 15730
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2650},{target_attr, [{hp_max, 50}]},{max_hurt,10000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1573003) -> 
	#effect_data{
		bid = 1573003
		,group = 15730
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3180},{target_attr, [{hp_max, 80}]},{max_hurt,10000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(1573101) -> 
	#effect_data{
		bid = 1573101
		,group = 15730
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2000001) -> 
	#effect_data{
		bid = 2000001
		,group = 20000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2001001) -> 
	#effect_data{
		bid = 2001001
		,group = 20010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1390},{buff, [28201]}]
		,base_hit = 700
		,hit_type = effect_hit
	};
get_effect(2003001) -> 
	#effect_data{
		bid = 2003001
		,group = 20030
		,target_type = ally_front_row
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2003101) -> 
	#effect_data{
		bid = 2003101
		,group = 20030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10812]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2009001) -> 
	#effect_data{
		bid = 2009001
		,group = 20090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2010001) -> 
	#effect_data{
		bid = 2010001
		,group = 20100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2011001) -> 
	#effect_data{
		bid = 2011001
		,group = 20110
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1980},{buff, [28201]}]
		,base_hit = 400
		,hit_type = effect_hit
	};
get_effect(2019001) -> 
	#effect_data{
		bid = 2019001
		,group = 20190
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2020001) -> 
	#effect_data{
		bid = 2020001
		,group = 20200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2021001) -> 
	#effect_data{
		bid = 2021001
		,group = 20210
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [23302]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2023001) -> 
	#effect_data{
		bid = 2023001
		,group = 20230
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2029001) -> 
	#effect_data{
		bid = 2029001
		,group = 20290
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2030001) -> 
	#effect_data{
		bid = 2030001
		,group = 20300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2031001) -> 
	#effect_data{
		bid = 2031001
		,group = 20310
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2031002) -> 
	#effect_data{
		bid = 2031002
		,group = 20310
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2031003) -> 
	#effect_data{
		bid = 2031003
		,group = 20310
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1420}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2031011) -> 
	#effect_data{
		bid = 2031011
		,group = 20310
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2031012) -> 
	#effect_data{
		bid = 2031012
		,group = 20310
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
get_effect(2031013) -> 
	#effect_data{
		bid = 2031013
		,group = 20310
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24002]}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2031014) -> 
	#effect_data{
		bid = 2031014
		,group = 20310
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
get_effect(2031015) -> 
	#effect_data{
		bid = 2031015
		,group = 20310
		,target_type = last_target
		,target_num = 6
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24003]}]
		,base_hit = 700
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2031016) -> 
	#effect_data{
		bid = 2031016
		,group = 20310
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
get_effect(2033001) -> 
	#effect_data{
		bid = 2033001
		,group = 20330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1890}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2033002) -> 
	#effect_data{
		bid = 2033002
		,group = 20330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2270}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2033003) -> 
	#effect_data{
		bid = 2033003
		,group = 20330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2033011) -> 
	#effect_data{
		bid = 2033011
		,group = 20330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10891]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2033012) -> 
	#effect_data{
		bid = 2033012
		,group = 20330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10892]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2033013) -> 
	#effect_data{
		bid = 2033013
		,group = 20330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10893]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2034001) -> 
	#effect_data{
		bid = 2034001
		,group = 20340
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
get_effect(2034002) -> 
	#effect_data{
		bid = 2034002
		,group = 20340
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
get_effect(2034003) -> 
	#effect_data{
		bid = 2034003
		,group = 20340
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
get_effect(2034004) -> 
	#effect_data{
		bid = 2034004
		,group = 20340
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
get_effect(2034005) -> 
	#effect_data{
		bid = 2034005
		,group = 20340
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
get_effect(2034006) -> 
	#effect_data{
		bid = 2034006
		,group = 20340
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
get_effect(2039001) -> 
	#effect_data{
		bid = 2039001
		,group = 20390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2040001) -> 
	#effect_data{
		bid = 2040001
		,group = 20400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2041001) -> 
	#effect_data{
		bid = 2041001
		,group = 20410
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1630}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2043001) -> 
	#effect_data{
		bid = 2043001
		,group = 20430
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,640}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2043101) -> 
	#effect_data{
		bid = 2043101
		,group = 20430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,640}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2043201) -> 
	#effect_data{
		bid = 2043201
		,group = 20430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,640}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2043301) -> 
	#effect_data{
		bid = 2043301
		,group = 20430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,640}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2043401) -> 
	#effect_data{
		bid = 2043401
		,group = 20430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,640}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2043501) -> 
	#effect_data{
		bid = 2043501
		,group = 20430
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2049001) -> 
	#effect_data{
		bid = 2049001
		,group = 20490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2050001) -> 
	#effect_data{
		bid = 2050001
		,group = 20500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2051001) -> 
	#effect_data{
		bid = 2051001
		,group = 20510
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1710}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2051101) -> 
	#effect_data{
		bid = 2051101
		,group = 20510
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2053001) -> 
	#effect_data{
		bid = 2053001
		,group = 20530
		,target_type = enemy_1_2_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1240},{buff, [21001]}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(2059001) -> 
	#effect_data{
		bid = 2059001
		,group = 20590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2070001) -> 
	#effect_data{
		bid = 2070001
		,group = 20700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2071001) -> 
	#effect_data{
		bid = 2071001
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1089}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2071002) -> 
	#effect_data{
		bid = 2071002
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1114}]
		,base_hit = 550
		,hit_type = normal_hit
	};
get_effect(2071003) -> 
	#effect_data{
		bid = 2071003
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1139}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071004) -> 
	#effect_data{
		bid = 2071004
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1163}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071005) -> 
	#effect_data{
		bid = 2071005
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1188}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071006) -> 
	#effect_data{
		bid = 2071006
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1213}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071007) -> 
	#effect_data{
		bid = 2071007
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1238}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071008) -> 
	#effect_data{
		bid = 2071008
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1262}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071009) -> 
	#effect_data{
		bid = 2071009
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1287}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071010) -> 
	#effect_data{
		bid = 2071010
		,group = 20710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1312}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2071101) -> 
	#effect_data{
		bid = 2071101
		,group = 20710
		,target_type = last_target
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id,20710}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("月神之力")
	};
get_effect(2071201) -> 
	#effect_data{
		bid = 2071201
		,group = 20710
		,target_type = last_target
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '<'}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [22101]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("月神之力")
	};
get_effect(2072101) -> 
	#effect_data{
		bid = 2072101
		,group = 20720
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [50900]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072001) -> 
	#effect_data{
		bid = 2072001
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1051}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072002) -> 
	#effect_data{
		bid = 2072002
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1075}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072003) -> 
	#effect_data{
		bid = 2072003
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1099}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072004) -> 
	#effect_data{
		bid = 2072004
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1123}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072005) -> 
	#effect_data{
		bid = 2072005
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1147}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072006) -> 
	#effect_data{
		bid = 2072006
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1171}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072007) -> 
	#effect_data{
		bid = 2072007
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1195}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072008) -> 
	#effect_data{
		bid = 2072008
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1219}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072009) -> 
	#effect_data{
		bid = 2072009
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1243}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2072010) -> 
	#effect_data{
		bid = 2072010
		,group = 20720
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1266}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2073001) -> 
	#effect_data{
		bid = 2073001
		,group = 20730
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2080001) -> 
	#effect_data{
		bid = 2080001
		,group = 20800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2081001) -> 
	#effect_data{
		bid = 2081001
		,group = 20810
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1710},{buff, [24501]}]
		,base_hit = 300
		,hit_type = effect_hit
	};
get_effect(2081002) -> 
	#effect_data{
		bid = 2081002
		,group = 20810
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2050},{buff, [24501]}]
		,base_hit = 400
		,hit_type = effect_hit
	};
get_effect(2081003) -> 
	#effect_data{
		bid = 2081003
		,group = 20810
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2460},{buff, [24501]}]
		,base_hit = 500
		,hit_type = effect_hit
	};
get_effect(2083001) -> 
	#effect_data{
		bid = 2083001
		,group = 20830
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2470}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2083002) -> 
	#effect_data{
		bid = 2083002
		,group = 20830
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2960}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2083003) -> 
	#effect_data{
		bid = 2083003
		,group = 20830
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3740}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2083101) -> 
	#effect_data{
		bid = 2083101
		,group = 20830
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2083102) -> 
	#effect_data{
		bid = 2083102
		,group = 20830
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2083103) -> 
	#effect_data{
		bid = 2083103
		,group = 20830
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 500},{crit_ratio,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2084001) -> 
	#effect_data{
		bid = 2084001
		,group = 20840
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2084002) -> 
	#effect_data{
		bid = 2084002
		,group = 20840
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2084003) -> 
	#effect_data{
		bid = 2084003
		,group = 20840
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2090001) -> 
	#effect_data{
		bid = 2090001
		,group = 20900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2091001) -> 
	#effect_data{
		bid = 2091001
		,group = 20910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1100},{buff,[21301]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2091002) -> 
	#effect_data{
		bid = 2091002
		,group = 20910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1330},{buff,[21301]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2091003) -> 
	#effect_data{
		bid = 2091003
		,group = 20910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1590},{buff,[21301]}]
		,base_hit = 720
		,hit_type = normal_hit
	};
get_effect(2093001) -> 
	#effect_data{
		bid = 2093001
		,group = 20930
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093002) -> 
	#effect_data{
		bid = 2093002
		,group = 20930
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093003) -> 
	#effect_data{
		bid = 2093003
		,group = 20930
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1710}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093101) -> 
	#effect_data{
		bid = 2093101
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093102) -> 
	#effect_data{
		bid = 2093102
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093103) -> 
	#effect_data{
		bid = 2093103
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1710}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093201) -> 
	#effect_data{
		bid = 2093201
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093202) -> 
	#effect_data{
		bid = 2093202
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093203) -> 
	#effect_data{
		bid = 2093203
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1710}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093301) -> 
	#effect_data{
		bid = 2093301
		,group = 20930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093302) -> 
	#effect_data{
		bid = 2093302
		,group = 20930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093303) -> 
	#effect_data{
		bid = 2093303
		,group = 20930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2093401) -> 
	#effect_data{
		bid = 2093401
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 213}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093402) -> 
	#effect_data{
		bid = 2093402
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 213}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2093403) -> 
	#effect_data{
		bid = 2093403
		,group = 20930
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 213}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2100001) -> 
	#effect_data{
		bid = 2100001
		,group = 21000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2101001) -> 
	#effect_data{
		bid = 2101001
		,group = 21010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2101101) -> 
	#effect_data{
		bid = 2101101
		,group = 21010
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2103001) -> 
	#effect_data{
		bid = 2103001
		,group = 21030
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1240},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2109001) -> 
	#effect_data{
		bid = 2109001
		,group = 21090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2110001) -> 
	#effect_data{
		bid = 2110001
		,group = 21100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2111001) -> 
	#effect_data{
		bid = 2111001
		,group = 21110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,729},{buff, [21313]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2111002) -> 
	#effect_data{
		bid = 2111002
		,group = 21110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,786},{buff, [21313]}]
		,base_hit = 320
		,hit_type = normal_hit
	};
get_effect(2111003) -> 
	#effect_data{
		bid = 2111003
		,group = 21110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,846},{buff, [21313]}]
		,base_hit = 380
		,hit_type = normal_hit
	};
get_effect(2112001) -> 
	#effect_data{
		bid = 2112001
		,group = 21120
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, {all_dead_num, 50}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2112002) -> 
	#effect_data{
		bid = 2112002
		,group = 21120
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, {all_dead_num, 75}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2112003) -> 
	#effect_data{
		bid = 2112003
		,group = 21120
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, {all_dead_num, 100}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2120001) -> 
	#effect_data{
		bid = 2120001
		,group = 21200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2121101) -> 
	#effect_data{
		bid = 2121101
		,group = 21210
		,target_type = self
		,target_num = 1
		,passive_effect = when_hurt
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2121001) -> 
	#effect_data{
		bid = 2121001
		,group = 21210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1070}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2123001) -> 
	#effect_data{
		bid = 2123001
		,group = 21230
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1700},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2130001) -> 
	#effect_data{
		bid = 2130001
		,group = 21300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131001) -> 
	#effect_data{
		bid = 2131001
		,group = 21310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[2131101,2131201],[2131301,2131401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131002) -> 
	#effect_data{
		bid = 2131002
		,group = 21310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[2131102,2131202],[2131302,2131402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131003) -> 
	#effect_data{
		bid = 2131003
		,group = 21310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[2131103,2131203],[2131303,2131403]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131101) -> 
	#effect_data{
		bid = 2131101
		,group = 21310
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2131102) -> 
	#effect_data{
		bid = 2131102
		,group = 21310
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2131103) -> 
	#effect_data{
		bid = 2131103
		,group = 21310
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1550}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(2131201) -> 
	#effect_data{
		bid = 2131201
		,group = 21310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2131202) -> 
	#effect_data{
		bid = 2131202
		,group = 21310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21001]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2131203) -> 
	#effect_data{
		bid = 2131203
		,group = 21310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21001]}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(2131301) -> 
	#effect_data{
		bid = 2131301
		,group = 21310
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131302) -> 
	#effect_data{
		bid = 2131302
		,group = 21310
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131303) -> 
	#effect_data{
		bid = 2131303
		,group = 21310
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1030}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131401) -> 
	#effect_data{
		bid = 2131401
		,group = 21310
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,600}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(2131402) -> 
	#effect_data{
		bid = 2131402
		,group = 21310
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,800}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(2131403) -> 
	#effect_data{
		bid = 2131403
		,group = 21310
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(2131051) -> 
	#effect_data{
		bid = 2131051
		,group = 21315
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[2131151,2131251],[2131301,2131451]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131052) -> 
	#effect_data{
		bid = 2131052
		,group = 21315
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[2131152,2131252],[2131302,2131452]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131053) -> 
	#effect_data{
		bid = 2131053
		,group = 21315
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{rand_effect,500,[2131153,2131253],[2131303,2131453]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131151) -> 
	#effect_data{
		bid = 2131151
		,group = 21315
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2131152) -> 
	#effect_data{
		bid = 2131152
		,group = 21315
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2131153) -> 
	#effect_data{
		bid = 2131153
		,group = 21315
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1550}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(2131251) -> 
	#effect_data{
		bid = 2131251
		,group = 21315
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21101]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2131252) -> 
	#effect_data{
		bid = 2131252
		,group = 21315
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21101]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2131253) -> 
	#effect_data{
		bid = 2131253
		,group = 21315
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21101]}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(2131351) -> 
	#effect_data{
		bid = 2131351
		,group = 21315
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131352) -> 
	#effect_data{
		bid = 2131352
		,group = 21315
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131353) -> 
	#effect_data{
		bid = 2131353
		,group = 21315
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1030}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2131451) -> 
	#effect_data{
		bid = 2131451
		,group = 21315
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(2131452) -> 
	#effect_data{
		bid = 2131452
		,group = 21315
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1600}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(2131453) -> 
	#effect_data{
		bid = 2131453
		,group = 21315
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2000}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(2133001) -> 
	#effect_data{
		bid = 2133001
		,group = 21330
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2133002) -> 
	#effect_data{
		bid = 2133002
		,group = 21330
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max,350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2133003) -> 
	#effect_data{
		bid = 2133003
		,group = 21330
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{target_hp_max,550}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2133101) -> 
	#effect_data{
		bid = 2133101
		,group = 21330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10851]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2133102) -> 
	#effect_data{
		bid = 2133102
		,group = 21330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10852]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2133103) -> 
	#effect_data{
		bid = 2133103
		,group = 21330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10853]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2134001) -> 
	#effect_data{
		bid = 2134001
		,group = 21340
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2134002) -> 
	#effect_data{
		bid = 2134002
		,group = 21340
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(2134003) -> 
	#effect_data{
		bid = 2134003
		,group = 21340
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2140001) -> 
	#effect_data{
		bid = 2140001
		,group = 21400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2141001) -> 
	#effect_data{
		bid = 2141001
		,group = 21410
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1480},{buff, [28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,0},{2,0},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(2141002) -> 
	#effect_data{
		bid = 2141002
		,group = 21410
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1770},{buff, [28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,0},{2,0},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(2141003) -> 
	#effect_data{
		bid = 2141003
		,group = 21410
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2100},{buff, [28201]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,0},{2,0},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(2141501) -> 
	#effect_data{
		bid = 2141501
		,group = 21415
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1480},{buff, [28201]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,0},{2,0},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(2141502) -> 
	#effect_data{
		bid = 2141502
		,group = 21415
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1770},{buff, [28201]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,0},{2,0},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(2141503) -> 
	#effect_data{
		bid = 2141503
		,group = 21415
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2100},{buff, [28201]}]
		,base_hit = 1000
		,extra_param = [{add_buff_target_hit,[{1,0},{2,0},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(2143001) -> 
	#effect_data{
		bid = 2143001
		,group = 21430
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2143002) -> 
	#effect_data{
		bid = 2143002
		,group = 21430
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2143003) -> 
	#effect_data{
		bid = 2143003
		,group = 21430
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3740}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2143101) -> 
	#effect_data{
		bid = 2143101
		,group = 21430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2143102) -> 
	#effect_data{
		bid = 2143102
		,group = 21430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1560}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2143103) -> 
	#effect_data{
		bid = 2143103
		,group = 21430
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2143201) -> 
	#effect_data{
		bid = 2143201
		,group = 21430
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 282}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2143301) -> 
	#effect_data{
		bid = 2143301
		,group = 21430
		,target_type = last_target
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [20699]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2144001) -> 
	#effect_data{
		bid = 2144001
		,group = 21440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2144002) -> 
	#effect_data{
		bid = 2144002
		,group = 21440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2144003) -> 
	#effect_data{
		bid = 2144003
		,group = 21440
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2144101) -> 
	#effect_data{
		bid = 2144101
		,group = 21440
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2144102) -> 
	#effect_data{
		bid = 2144102
		,group = 21440
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2144103) -> 
	#effect_data{
		bid = 2144103
		,group = 21440
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2150001) -> 
	#effect_data{
		bid = 2150001
		,group = 21500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151001) -> 
	#effect_data{
		bid = 2151001
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,994},{extra, 30}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151002) -> 
	#effect_data{
		bid = 2151002
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1014},{extra, 35}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151003) -> 
	#effect_data{
		bid = 2151003
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1034},{extra, 40}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151004) -> 
	#effect_data{
		bid = 2151004
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1054},{extra, 45}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151005) -> 
	#effect_data{
		bid = 2151005
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1074},{extra, 50}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151006) -> 
	#effect_data{
		bid = 2151006
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1094},{extra, 55}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151007) -> 
	#effect_data{
		bid = 2151007
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1114},{extra, 60}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151008) -> 
	#effect_data{
		bid = 2151008
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1134},{extra, 65}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151009) -> 
	#effect_data{
		bid = 2151009
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1154},{extra, 70}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151010) -> 
	#effect_data{
		bid = 2151010
		,group = 21510
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1174},{extra, 78}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2151101) -> 
	#effect_data{
		bid = 2151101
		,group = 21510
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [51000]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152001) -> 
	#effect_data{
		bid = 2152001
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,648},{extra,24}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152002) -> 
	#effect_data{
		bid = 2152002
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,650},{extra,28}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152003) -> 
	#effect_data{
		bid = 2152003
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,662},{extra,32}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152004) -> 
	#effect_data{
		bid = 2152004
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,674},{extra,36}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152005) -> 
	#effect_data{
		bid = 2152005
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,686},{extra,40}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152006) -> 
	#effect_data{
		bid = 2152006
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,698},{extra,44}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152007) -> 
	#effect_data{
		bid = 2152007
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,710},{extra,48}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152008) -> 
	#effect_data{
		bid = 2152008
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,722},{extra,52}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152009) -> 
	#effect_data{
		bid = 2152009
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,734},{extra,56}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2152010) -> 
	#effect_data{
		bid = 2152010
		,group = 21520
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,756},{extra,65}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2153001) -> 
	#effect_data{
		bid = 2153001
		,group = 21530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2160001) -> 
	#effect_data{
		bid = 2160001
		,group = 21600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161001) -> 
	#effect_data{
		bid = 2161001
		,group = 21610
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[2161101],[2161201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161002) -> 
	#effect_data{
		bid = 2161002
		,group = 21610
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[2161102],[2161202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161003) -> 
	#effect_data{
		bid = 2161003
		,group = 21610
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[2161103],[2161203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161101) -> 
	#effect_data{
		bid = 2161101
		,group = 21610
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1710}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161102) -> 
	#effect_data{
		bid = 2161102
		,group = 21610
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,2050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161103) -> 
	#effect_data{
		bid = 2161103
		,group = 21610
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,2460}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161201) -> 
	#effect_data{
		bid = 2161201
		,group = 21610
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2470}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161202) -> 
	#effect_data{
		bid = 2161202
		,group = 21610
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2960}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161203) -> 
	#effect_data{
		bid = 2161203
		,group = 21610
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,3560}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161301) -> 
	#effect_data{
		bid = 2161301
		,group = 21610
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161302) -> 
	#effect_data{
		bid = 2161302
		,group = 21610
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161303) -> 
	#effect_data{
		bid = 2161303
		,group = 21610
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161401) -> 
	#effect_data{
		bid = 2161401
		,group = 21610
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161402) -> 
	#effect_data{
		bid = 2161402
		,group = 21610
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2161403) -> 
	#effect_data{
		bid = 2161403
		,group = 21610
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2162001) -> 
	#effect_data{
		bid = 2162001
		,group = 21610
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10404]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2162002) -> 
	#effect_data{
		bid = 2162002
		,group = 21610
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2162003) -> 
	#effect_data{
		bid = 2162003
		,group = 21610
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2163001) -> 
	#effect_data{
		bid = 2163001
		,group = 21630
		,target_type = last_target
		,target_num = 2
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2163002) -> 
	#effect_data{
		bid = 2163002
		,group = 21630
		,target_type = last_target
		,target_num = 2
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 2}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2163003) -> 
	#effect_data{
		bid = 2163003
		,group = 21630
		,target_type = last_target
		,target_num = 3
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2163101) -> 
	#effect_data{
		bid = 2163101
		,group = 21630
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10230]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2163102) -> 
	#effect_data{
		bid = 2163102
		,group = 21630
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10231]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2163103) -> 
	#effect_data{
		bid = 2163103
		,group = 21630
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10232]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2170001) -> 
	#effect_data{
		bid = 2170001
		,group = 21700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2171001) -> 
	#effect_data{
		bid = 2171001
		,group = 21710
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2173001) -> 
	#effect_data{
		bid = 2173001
		,group = 21730
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2640}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2173002) -> 
	#effect_data{
		bid = 2173002
		,group = 21730
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2179001) -> 
	#effect_data{
		bid = 2179001
		,group = 21700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2180001) -> 
	#effect_data{
		bid = 2180001
		,group = 21800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181001) -> 
	#effect_data{
		bid = 2181001
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1607}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181002) -> 
	#effect_data{
		bid = 2181002
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1486}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181003) -> 
	#effect_data{
		bid = 2181003
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1518}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181004) -> 
	#effect_data{
		bid = 2181004
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1550}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181005) -> 
	#effect_data{
		bid = 2181005
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1583}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181006) -> 
	#effect_data{
		bid = 2181006
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1615}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181007) -> 
	#effect_data{
		bid = 2181007
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1647}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181008) -> 
	#effect_data{
		bid = 2181008
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1680}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181009) -> 
	#effect_data{
		bid = 2181009
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1712}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181010) -> 
	#effect_data{
		bid = 2181010
		,group = 21810
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1744}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181101) -> 
	#effect_data{
		bid = 2181101
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46030]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181102) -> 
	#effect_data{
		bid = 2181102
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46031]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181103) -> 
	#effect_data{
		bid = 2181103
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46032]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181104) -> 
	#effect_data{
		bid = 2181104
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46033]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181105) -> 
	#effect_data{
		bid = 2181105
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46034]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181106) -> 
	#effect_data{
		bid = 2181106
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46035]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181107) -> 
	#effect_data{
		bid = 2181107
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46036]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181108) -> 
	#effect_data{
		bid = 2181108
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46037]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181109) -> 
	#effect_data{
		bid = 2181109
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46038]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2181110) -> 
	#effect_data{
		bid = 2181110
		,group = 21810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [46039]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182001) -> 
	#effect_data{
		bid = 2182001
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,30}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182002) -> 
	#effect_data{
		bid = 2182002
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,34}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182003) -> 
	#effect_data{
		bid = 2182003
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,38}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182004) -> 
	#effect_data{
		bid = 2182004
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,42}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182005) -> 
	#effect_data{
		bid = 2182005
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,46}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182006) -> 
	#effect_data{
		bid = 2182006
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,50}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182007) -> 
	#effect_data{
		bid = 2182007
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,54}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182008) -> 
	#effect_data{
		bid = 2182008
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,58}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182009) -> 
	#effect_data{
		bid = 2182009
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,62}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2182010) -> 
	#effect_data{
		bid = 2182010
		,group = 21820
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{attr,[{hp_max,66}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2183001) -> 
	#effect_data{
		bid = 2183001
		,group = 21830
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2190001) -> 
	#effect_data{
		bid = 2190001
		,group = 21900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2191001) -> 
	#effect_data{
		bid = 2191001
		,group = 21910
		,target_type = enemy_1_2_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,799},{buff, [24003]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2191002) -> 
	#effect_data{
		bid = 2191002
		,group = 21910
		,target_type = enemy_1_2_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,865},{buff, [24003]}]
		,base_hit = 420
		,hit_type = normal_hit
	};
get_effect(2191003) -> 
	#effect_data{
		bid = 2191003
		,group = 21910
		,target_type = enemy_1_2_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,927},{buff, [24003]}]
		,base_hit = 450
		,hit_type = normal_hit
	};
get_effect(2192001) -> 
	#effect_data{
		bid = 2192001
		,group = 21920
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1421},{buff, [28210]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2192002) -> 
	#effect_data{
		bid = 2192002
		,group = 21920
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1537},{buff, [28210]}]
		,base_hit = 650
		,hit_type = normal_hit
	};
get_effect(2192003) -> 
	#effect_data{
		bid = 2192003
		,group = 21920
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1647},{buff, [28210]}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(2193001) -> 
	#effect_data{
		bid = 2193001
		,group = 21930
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2200001) -> 
	#effect_data{
		bid = 2200001
		,group = 22000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2201001) -> 
	#effect_data{
		bid = 2201001
		,group = 22010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1800},{ignore_def,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2201002) -> 
	#effect_data{
		bid = 2201002
		,group = 22010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2160},{ignore_def,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2201003) -> 
	#effect_data{
		bid = 2201003
		,group = 22010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2590},{ignore_def,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2201101) -> 
	#effect_data{
		bid = 2201101
		,group = 22010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10121]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2201102) -> 
	#effect_data{
		bid = 2201102
		,group = 22010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10122]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2201103) -> 
	#effect_data{
		bid = 2201103
		,group = 22010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10123,10511]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2202003) -> 
	#effect_data{
		bid = 2202003
		,group = 22020
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2203001) -> 
	#effect_data{
		bid = 2203001
		,group = 22030
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1300},{buff, [23302]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2203002) -> 
	#effect_data{
		bid = 2203002
		,group = 22030
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1560},{buff, [23303]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2203003) -> 
	#effect_data{
		bid = 2203003
		,group = 22030
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1870},{buff, [23304]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(2204001) -> 
	#effect_data{
		bid = 2204001
		,group = 22040
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2204002) -> 
	#effect_data{
		bid = 2204002
		,group = 22040
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2204003) -> 
	#effect_data{
		bid = 2204003
		,group = 22040
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2203501) -> 
	#effect_data{
		bid = 2203501
		,group = 22035
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500},{buff, [23302]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2203502) -> 
	#effect_data{
		bid = 2203502
		,group = 22035
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1760},{buff, [23303]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2203503) -> 
	#effect_data{
		bid = 2203503
		,group = 22035
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2070},{buff, [23304]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(2210001) -> 
	#effect_data{
		bid = 2210001
		,group = 22100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2211001) -> 
	#effect_data{
		bid = 2211001
		,group = 22110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1240}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2211101) -> 
	#effect_data{
		bid = 2211101
		,group = 22110
		,target_type = attack
		,target_num = 6
		,condition = compare_attr
		,passive_effect = when_hurt
		,condition_param = {speed, '>'}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2219001) -> 
	#effect_data{
		bid = 2219001
		,group = 22190
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2220001) -> 
	#effect_data{
		bid = 2220001
		,group = 22200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2221001) -> 
	#effect_data{
		bid = 2221001
		,group = 22210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,960},{buff, [21304]}]
		,base_hit = 630
		,hit_type = normal_hit
	};
get_effect(2221002) -> 
	#effect_data{
		bid = 2221002
		,group = 22210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1150},{buff, [21304]}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(2221003) -> 
	#effect_data{
		bid = 2221003
		,group = 22210
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1380},{enhance_by_buff, {213, 200,0}},{buff, [21304]}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(2223001) -> 
	#effect_data{
		bid = 2223001
		,group = 22230
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2470},{buff, [24502]}]
		,base_hit = 550
		,hit_type = effect_hit
	};
get_effect(2223002) -> 
	#effect_data{
		bid = 2223002
		,group = 22230
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2960},{buff, [24502]}]
		,base_hit = 650
		,hit_type = effect_hit
	};
get_effect(2223003) -> 
	#effect_data{
		bid = 2223003
		,group = 22230
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3560},{buff, [24502]}]
		,base_hit = 750
		,hit_type = effect_hit
	};
get_effect(2223101) -> 
	#effect_data{
		bid = 2223101
		,group = 22230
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
get_effect(2230001) -> 
	#effect_data{
		bid = 2230001
		,group = 22300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231001) -> 
	#effect_data{
		bid = 2231001
		,group = 22310
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1530}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231002) -> 
	#effect_data{
		bid = 2231002
		,group = 22310
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1840}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231003) -> 
	#effect_data{
		bid = 2231003
		,group = 22310
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231101) -> 
	#effect_data{
		bid = 2231101
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231102) -> 
	#effect_data{
		bid = 2231102
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {no_buff, 213}
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231103) -> 
	#effect_data{
		bid = 2231103
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {no_buff, 213}
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231202) -> 
	#effect_data{
		bid = 2231202
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 213}
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231203) -> 
	#effect_data{
		bid = 2231203
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 213}
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2231301) -> 
	#effect_data{
		bid = 2231301
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21310]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2231302) -> 
	#effect_data{
		bid = 2231302
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21310]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(2231303) -> 
	#effect_data{
		bid = 2231303
		,group = 22310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21310]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2232002) -> 
	#effect_data{
		bid = 2232002
		,group = 22320
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {buff,213}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2232003) -> 
	#effect_data{
		bid = 2232003
		,group = 22320
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {buff,213}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2233001) -> 
	#effect_data{
		bid = 2233001
		,group = 22330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2200},{enhance_by_buff, {213, 200,0}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2233002) -> 
	#effect_data{
		bid = 2233002
		,group = 22330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2650},{enhance_by_buff, {213, 200,0}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2233003) -> 
	#effect_data{
		bid = 2233003
		,group = 22330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3180},{enhance_by_buff, {213, 300,0}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2233101) -> 
	#effect_data{
		bid = 2233101
		,group = 22330
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {no_buff, 213}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21310]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2233201) -> 
	#effect_data{
		bid = 2233201
		,group = 22330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10931]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2239001) -> 
	#effect_data{
		bid = 2239001
		,group = 22390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2240001) -> 
	#effect_data{
		bid = 2240001
		,group = 22400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2240101) -> 
	#effect_data{
		bid = 2240101
		,group = 22400
		,target_type = enemy_firing_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2241001) -> 
	#effect_data{
		bid = 2241001
		,group = 22410
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2241002) -> 
	#effect_data{
		bid = 2241002
		,group = 22410
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [21001]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(2241003) -> 
	#effect_data{
		bid = 2241003
		,group = 22410
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [21001]}]
		,base_hit = 580
		,hit_type = normal_hit
	};
get_effect(2243001) -> 
	#effect_data{
		bid = 2243001
		,group = 22430
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,880}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2243002) -> 
	#effect_data{
		bid = 2243002
		,group = 22430
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1060}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2243003) -> 
	#effect_data{
		bid = 2243003
		,group = 22430
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1270}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2241101) -> 
	#effect_data{
		bid = 2241101
		,group = 22430
		,target_type = attack
		,target_num = 100
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2244001) -> 
	#effect_data{
		bid = 2244001
		,group = 22440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2244002) -> 
	#effect_data{
		bid = 2244002
		,group = 22440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2244003) -> 
	#effect_data{
		bid = 2244003
		,group = 22440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2250001) -> 
	#effect_data{
		bid = 2250001
		,group = 22500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2251001) -> 
	#effect_data{
		bid = 2251001
		,group = 22510
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2470}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2251101) -> 
	#effect_data{
		bid = 2251101
		,group = 22510
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, negative}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2259001) -> 
	#effect_data{
		bid = 2259001
		,group = 22590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2260001) -> 
	#effect_data{
		bid = 2260001
		,group = 22600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2261001) -> 
	#effect_data{
		bid = 2261001
		,group = 22610
		,target_type = enemy_face_col_max_num
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1130},{buff, [20602]}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(2261002) -> 
	#effect_data{
		bid = 2261002
		,group = 22610
		,target_type = enemy_face_col_max_num
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1350},{buff, [20602]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2261003) -> 
	#effect_data{
		bid = 2261003
		,group = 22610
		,target_type = enemy_face_col_max_num
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1620},{buff, [20602]}]
		,base_hit = 650
		,hit_type = normal_hit
	};
get_effect(2261011) -> 
	#effect_data{
		bid = 2261011
		,group = 22610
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
get_effect(2263001) -> 
	#effect_data{
		bid = 2263001
		,group = 22630
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [28001]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2263002) -> 
	#effect_data{
		bid = 2263002
		,group = 22630
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1090},{buff, [28001]}]
		,base_hit = 330
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2263003) -> 
	#effect_data{
		bid = 2263003
		,group = 22630
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1200},{buff, [28001]}]
		,base_hit = 370
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2264001) -> 
	#effect_data{
		bid = 2264001
		,group = 22640
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20805]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2264002) -> 
	#effect_data{
		bid = 2264002
		,group = 22640
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20806]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2264003) -> 
	#effect_data{
		bid = 2264003
		,group = 22640
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [20807]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2269001) -> 
	#effect_data{
		bid = 2269001
		,group = 22690
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2270001) -> 
	#effect_data{
		bid = 2270001
		,group = 22700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2271001) -> 
	#effect_data{
		bid = 2271001
		,group = 22710
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [21304]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2271002) -> 
	#effect_data{
		bid = 2271002
		,group = 22710
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [21304]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2271003) -> 
	#effect_data{
		bid = 2271003
		,group = 22710
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [21304]}]
		,base_hit = 720
		,hit_type = normal_hit
	};
get_effect(2271101) -> 
	#effect_data{
		bid = 2271101
		,group = 22710
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2273001) -> 
	#effect_data{
		bid = 2273001
		,group = 22730
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2273002) -> 
	#effect_data{
		bid = 2273002
		,group = 22730
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2273003) -> 
	#effect_data{
		bid = 2273003
		,group = 22730
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2273101) -> 
	#effect_data{
		bid = 2273101
		,group = 22730
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,condition_param = {no_buff, 213}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2273102) -> 
	#effect_data{
		bid = 2273102
		,group = 22730
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,condition_param = {no_buff, 213}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 230
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2273103) -> 
	#effect_data{
		bid = 2273103
		,group = 22730
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,condition_param = {no_buff, 213}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 280
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2273201) -> 
	#effect_data{
		bid = 2273201
		,group = 22730
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,condition_param = {buff, 213}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 430
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2273202) -> 
	#effect_data{
		bid = 2273202
		,group = 22730
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,condition_param = {buff, 213}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 530
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2273203) -> 
	#effect_data{
		bid = 2273203
		,group = 22730
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,condition_param = {buff, 213}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 630
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2279001) -> 
	#effect_data{
		bid = 2279001
		,group = 22790
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2280001) -> 
	#effect_data{
		bid = 2280001
		,group = 22800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2281001) -> 
	#effect_data{
		bid = 2281001
		,group = 22810
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1170}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2281101) -> 
	#effect_data{
		bid = 2281101
		,group = 22810
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2283001) -> 
	#effect_data{
		bid = 2283001
		,group = 22830
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2290001) -> 
	#effect_data{
		bid = 2290001
		,group = 22900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2291001) -> 
	#effect_data{
		bid = 2291001
		,group = 22910
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [31011,31030]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2292001) -> 
	#effect_data{
		bid = 2292001
		,group = 22920
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2292002) -> 
	#effect_data{
		bid = 2292002
		,group = 22920
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [31012]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2300001) -> 
	#effect_data{
		bid = 2300001
		,group = 23000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2301001) -> 
	#effect_data{
		bid = 2301001
		,group = 23010
		,target_type = enemy_default
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [23001]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2303001) -> 
	#effect_data{
		bid = 2303001
		,group = 23030
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2303101) -> 
	#effect_data{
		bid = 2303101
		,group = 23030
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,condition_param = {buff, 230}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(2303201) -> 
	#effect_data{
		bid = 2303201
		,group = 23030
		,target_type = attack
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2400001) -> 
	#effect_data{
		bid = 2400001
		,group = 24000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2401001) -> 
	#effect_data{
		bid = 2401001
		,group = 24010
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1440},{buff, [24001]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2401002) -> 
	#effect_data{
		bid = 2401002
		,group = 24010
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1700},{buff, [24001]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2401003) -> 
	#effect_data{
		bid = 2401003
		,group = 24010
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2050},{buff, [24001]}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2401102) -> 
	#effect_data{
		bid = 2401102
		,group = 24010
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2401103) -> 
	#effect_data{
		bid = 2401103
		,group = 24010
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2403001) -> 
	#effect_data{
		bid = 2403001
		,group = 24030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10881]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2403002) -> 
	#effect_data{
		bid = 2403002
		,group = 24030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10882,10921]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2403003) -> 
	#effect_data{
		bid = 2403003
		,group = 24030
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10883,10922]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2409001) -> 
	#effect_data{
		bid = 2409001
		,group = 24090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2410001) -> 
	#effect_data{
		bid = 2410001
		,group = 24100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2411001) -> 
	#effect_data{
		bid = 2411001
		,group = 24110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,680},{buff, [24001]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2411002) -> 
	#effect_data{
		bid = 2411002
		,group = 24110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,820},{buff, [24001]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2411003) -> 
	#effect_data{
		bid = 2411003
		,group = 24110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,980},{buff, [24001]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2411101) -> 
	#effect_data{
		bid = 2411101
		,group = 24110
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10861]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2414001) -> 
	#effect_data{
		bid = 2414001
		,group = 24140
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2414002) -> 
	#effect_data{
		bid = 2414002
		,group = 24140
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2414003) -> 
	#effect_data{
		bid = 2414003
		,group = 24140
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12003]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2420001) -> 
	#effect_data{
		bid = 2420001
		,group = 24200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2421001) -> 
	#effect_data{
		bid = 2421001
		,group = 24210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2421002) -> 
	#effect_data{
		bid = 2421002
		,group = 24210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1080}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2421003) -> 
	#effect_data{
		bid = 2421003
		,group = 24210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2421101) -> 
	#effect_data{
		bid = 2421101
		,group = 24210
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2421102) -> 
	#effect_data{
		bid = 2421102
		,group = 24210
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1080}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2421103) -> 
	#effect_data{
		bid = 2421103
		,group = 24210
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2421201) -> 
	#effect_data{
		bid = 2421201
		,group = 24210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [22103]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2421202) -> 
	#effect_data{
		bid = 2421202
		,group = 24210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [22103]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2421203) -> 
	#effect_data{
		bid = 2421203
		,group = 24210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [22103,20501]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2423001) -> 
	#effect_data{
		bid = 2423001
		,group = 24230
		,target_type = self
		,target_num = 1
		,passive_effect = when_hurt
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2423101) -> 
	#effect_data{
		bid = 2423101
		,group = 24230
		,target_type = enemy_2_3_row_acc
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2423102) -> 
	#effect_data{
		bid = 2423102
		,group = 24230
		,target_type = enemy_2_3_row_acc
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 3120}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2423103) -> 
	#effect_data{
		bid = 2423103
		,group = 24230
		,target_type = enemy_2_3_row_acc
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 3740}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2423201) -> 
	#effect_data{
		bid = 2423201
		,group = 24230
		,target_type = last_target
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20699]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2423202) -> 
	#effect_data{
		bid = 2423202
		,group = 24230
		,target_type = last_target
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20699]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(2423203) -> 
	#effect_data{
		bid = 2423203
		,group = 24230
		,target_type = last_target
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20699]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2424001) -> 
	#effect_data{
		bid = 2424001
		,group = 24240
		,target_type = self
		,target_num = 1
		,passive_effect = when_crit
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2424002) -> 
	#effect_data{
		bid = 2424002
		,group = 24240
		,target_type = self
		,target_num = 1
		,passive_effect = when_crit
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2424003) -> 
	#effect_data{
		bid = 2424003
		,group = 24240
		,target_type = self
		,target_num = 1
		,passive_effect = when_crit
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2430001) -> 
	#effect_data{
		bid = 2430001
		,group = 24300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2431001) -> 
	#effect_data{
		bid = 2431001
		,group = 24310
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20401]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2431002) -> 
	#effect_data{
		bid = 2431002
		,group = 24310
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [20401]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2431003) -> 
	#effect_data{
		bid = 2431003
		,group = 24310
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20401]}]
		,base_hit = 720
		,hit_type = normal_hit
	};
get_effect(2431101) -> 
	#effect_data{
		bid = 2431101
		,group = 24311
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20402]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2431102) -> 
	#effect_data{
		bid = 2431102
		,group = 24311
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [20402]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2431103) -> 
	#effect_data{
		bid = 2431103
		,group = 24311
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20402]}]
		,base_hit = 720
		,hit_type = normal_hit
	};
get_effect(2431201) -> 
	#effect_data{
		bid = 2431201
		,group = 24312
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20403]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2431202) -> 
	#effect_data{
		bid = 2431202
		,group = 24312
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [20403]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2431203) -> 
	#effect_data{
		bid = 2431203
		,group = 24312
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20403]}]
		,base_hit = 720
		,hit_type = normal_hit
	};
get_effect(2431301) -> 
	#effect_data{
		bid = 2431301
		,group = 24313
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [20404]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2431302) -> 
	#effect_data{
		bid = 2431302
		,group = 24313
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [20404]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2431303) -> 
	#effect_data{
		bid = 2431303
		,group = 24313
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [20404]}]
		,base_hit = 720
		,hit_type = normal_hit
	};
get_effect(2433001) -> 
	#effect_data{
		bid = 2433001
		,group = 24330
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20401]}]
		,base_hit = 430
		,hit_type = normal_hit
	};
get_effect(2433002) -> 
	#effect_data{
		bid = 2433002
		,group = 24330
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20401]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(2433003) -> 
	#effect_data{
		bid = 2433003
		,group = 24330
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20401]}]
		,base_hit = 630
		,hit_type = normal_hit
	};
get_effect(2433101) -> 
	#effect_data{
		bid = 2433101
		,group = 24331
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20402]}]
		,base_hit = 430
		,hit_type = normal_hit
	};
get_effect(2433102) -> 
	#effect_data{
		bid = 2433102
		,group = 24331
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20402]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(2433103) -> 
	#effect_data{
		bid = 2433103
		,group = 24331
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20402]}]
		,base_hit = 630
		,hit_type = normal_hit
	};
get_effect(2433201) -> 
	#effect_data{
		bid = 2433201
		,group = 24332
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20403]}]
		,base_hit = 430
		,hit_type = normal_hit
	};
get_effect(2433202) -> 
	#effect_data{
		bid = 2433202
		,group = 24332
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20403]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(2433203) -> 
	#effect_data{
		bid = 2433203
		,group = 24332
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20403]}]
		,base_hit = 630
		,hit_type = normal_hit
	};
get_effect(2433301) -> 
	#effect_data{
		bid = 2433301
		,group = 24333
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,900},{buff, [20404]}]
		,base_hit = 430
		,hit_type = normal_hit
	};
get_effect(2433302) -> 
	#effect_data{
		bid = 2433302
		,group = 24333
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [20404]}]
		,base_hit = 520
		,hit_type = normal_hit
	};
get_effect(2433303) -> 
	#effect_data{
		bid = 2433303
		,group = 24333
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1290},{buff, [20404]}]
		,base_hit = 630
		,hit_type = normal_hit
	};
get_effect(2433501) -> 
	#effect_data{
		bid = 2433501
		,group = 24330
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
get_effect(2439001) -> 
	#effect_data{
		bid = 2439001
		,group = 24390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2440001) -> 
	#effect_data{
		bid = 2440001
		,group = 24400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2440101) -> 
	#effect_data{
		bid = 2440101
		,group = 24400
		,target_type = enemy_firing_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2441001) -> 
	#effect_data{
		bid = 2441001
		,group = 24410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [21001]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2441002) -> 
	#effect_data{
		bid = 2441002
		,group = 24410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,920},{buff, [21001]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2441003) -> 
	#effect_data{
		bid = 2441003
		,group = 24410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1100},{buff, [21001]}]
		,base_hit = 720
		,hit_type = normal_hit
	};
get_effect(2443001) -> 
	#effect_data{
		bid = 2443001
		,group = 24430
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1340},{buff, [25001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2443002) -> 
	#effect_data{
		bid = 2443002
		,group = 24430
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1580},{buff, [25001]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2443003) -> 
	#effect_data{
		bid = 2443003
		,group = 24430
		,target_type = enemy_firing_target
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1880},{buff, [25001]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2444001) -> 
	#effect_data{
		bid = 2444001
		,group = 24440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,100},{crit_rate,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2444002) -> 
	#effect_data{
		bid = 2444002
		,group = 24440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200},{crit_rate,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2444003) -> 
	#effect_data{
		bid = 2444003
		,group = 24440
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,300},{crit_rate,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2449001) -> 
	#effect_data{
		bid = 2449001
		,group = 24490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2450001) -> 
	#effect_data{
		bid = 2450001
		,group = 24500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2451001) -> 
	#effect_data{
		bid = 2451001
		,group = 24510
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1010},{buff,[23203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2453001) -> 
	#effect_data{
		bid = 2453001
		,group = 24530
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1460}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2453101) -> 
	#effect_data{
		bid = 2453101
		,group = 24530
		,target_type = last_target
		,target_num = 3
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2459001) -> 
	#effect_data{
		bid = 2459001
		,group = 24590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2460001) -> 
	#effect_data{
		bid = 2460001
		,group = 24600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2461001) -> 
	#effect_data{
		bid = 2461001
		,group = 24610
		,target_type = enemy_default
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2461101) -> 
	#effect_data{
		bid = 2461101
		,group = 24610
		,target_type = last_target
		,target_num = 100
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [24801]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,700},{2,450},{3,150},{4,50}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2463001) -> 
	#effect_data{
		bid = 2463001
		,group = 24630
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2463101) -> 
	#effect_data{
		bid = 2463101
		,group = 24630
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2470001) -> 
	#effect_data{
		bid = 2470001
		,group = 24700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2471001) -> 
	#effect_data{
		bid = 2471001
		,group = 24710
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,570},{extra,82}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2471002) -> 
	#effect_data{
		bid = 2471002
		,group = 24710
		,target_type = ally_minimal_hp
		,target_num = 4
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,650},{extra,95}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2471003) -> 
	#effect_data{
		bid = 2471003
		,group = 24710
		,target_type = ally_minimal_hp
		,target_num = 4
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,800},{extra,108}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2471004) -> 
	#effect_data{
		bid = 2471004
		,group = 24710
		,target_type = self
		,target_num = 1
		,condition = self_state
		,passive_effect = when_before_cure
		,condition_param = {hp_per,'=<',350}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{cure, 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2471101) -> 
	#effect_data{
		bid = 2471101
		,group = 24710
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [51011]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2471102) -> 
	#effect_data{
		bid = 2471102
		,group = 24710
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [51012]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2471103) -> 
	#effect_data{
		bid = 2471103
		,group = 24710
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [51013]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473001) -> 
	#effect_data{
		bid = 2473001
		,group = 24730
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[2473101],[2473201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473002) -> 
	#effect_data{
		bid = 2473002
		,group = 24730
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[2473102],[2473202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473003) -> 
	#effect_data{
		bid = 2473003
		,group = 24730
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[2473103],[2473203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473101) -> 
	#effect_data{
		bid = 2473101
		,group = 24730
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1090}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473102) -> 
	#effect_data{
		bid = 2473102
		,group = 24730
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473103) -> 
	#effect_data{
		bid = 2473103
		,group = 24730
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1570}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473201) -> 
	#effect_data{
		bid = 2473201
		,group = 24730
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1850},{extra,110}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473202) -> 
	#effect_data{
		bid = 2473202
		,group = 24730
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2070},{extra,128}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2473203) -> 
	#effect_data{
		bid = 2473203
		,group = 24730
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2300},{extra,146}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2479001) -> 
	#effect_data{
		bid = 2479001
		,group = 24790
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480101) -> 
	#effect_data{
		bid = 2480101
		,group = 24801
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 367}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480201) -> 
	#effect_data{
		bid = 2480201
		,group = 24801
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 367}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480301) -> 
	#effect_data{
		bid = 2480301
		,group = 24801
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 366}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480004) -> 
	#effect_data{
		bid = 2480004
		,group = 24800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480102) -> 
	#effect_data{
		bid = 2480102
		,group = 24802
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 383}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480202) -> 
	#effect_data{
		bid = 2480202
		,group = 24802
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 383}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480302) -> 
	#effect_data{
		bid = 2480302
		,group = 24802
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 384}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480103) -> 
	#effect_data{
		bid = 2480103
		,group = 24803
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480203) -> 
	#effect_data{
		bid = 2480203
		,group = 24803
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2480303) -> 
	#effect_data{
		bid = 2480303
		,group = 24803
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2481001) -> 
	#effect_data{
		bid = 2481001
		,group = 24810
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12802,10806,10905]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2481002) -> 
	#effect_data{
		bid = 2481002
		,group = 24810
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12802,10807,10901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2481003) -> 
	#effect_data{
		bid = 2481003
		,group = 24810
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12803,10801,10902]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2481101) -> 
	#effect_data{
		bid = 2481101
		,group = 24810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10871,10931]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2481102) -> 
	#effect_data{
		bid = 2481102
		,group = 24810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10872,10932]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2481103) -> 
	#effect_data{
		bid = 2481103
		,group = 24810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10873,10933]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2483001) -> 
	#effect_data{
		bid = 2483001
		,group = 24830
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31080]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2483002) -> 
	#effect_data{
		bid = 2483002
		,group = 24830
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31081]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2483003) -> 
	#effect_data{
		bid = 2483003
		,group = 24830
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [31082]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2483011) -> 
	#effect_data{
		bid = 2483011
		,group = 24830
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2483012) -> 
	#effect_data{
		bid = 2483012
		,group = 24830
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2483013) -> 
	#effect_data{
		bid = 2483013
		,group = 24830
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{actor_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2483101) -> 
	#effect_data{
		bid = 2483101
		,group = 24830
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2484001) -> 
	#effect_data{
		bid = 2484001
		,group = 24840
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37160]}]
		,base_hit = 150
		,hit_type = normal_hit
	};
get_effect(2484002) -> 
	#effect_data{
		bid = 2484002
		,group = 24840
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37161]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(2484003) -> 
	#effect_data{
		bid = 2484003
		,group = 24840
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [37162]}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(2484101) -> 
	#effect_data{
		bid = 2484101
		,group = 24840
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 24801}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(2484102) -> 
	#effect_data{
		bid = 2484102
		,group = 24840
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 24802}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2484103) -> 
	#effect_data{
		bid = 2484103
		,group = 24840
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 24803}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2489001) -> 
	#effect_data{
		bid = 2489001
		,group = 24890
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2490001) -> 
	#effect_data{
		bid = 2490001
		,group = 24900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2491001) -> 
	#effect_data{
		bid = 2491001
		,group = 24910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,810},{buff, [22103]}]
		,base_hit = 700
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2491002) -> 
	#effect_data{
		bid = 2491002
		,group = 24910
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,970},{buff, [22103]}]
		,base_hit = 732
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2491003) -> 
	#effect_data{
		bid = 2491003
		,group = 24910
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1170},{buff, [22104]}]
		,base_hit = 764
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2494001) -> 
	#effect_data{
		bid = 2494001
		,group = 24940
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22103]}]
		,base_hit = 500
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2494002) -> 
	#effect_data{
		bid = 2494002
		,group = 24940
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22103]}]
		,base_hit = 600
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2494003) -> 
	#effect_data{
		bid = 2494003
		,group = 24940
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22106]}]
		,base_hit = 600
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2493001) -> 
	#effect_data{
		bid = 2493001
		,group = 24930
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2493002) -> 
	#effect_data{
		bid = 2493002
		,group = 24930
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1180}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2493003) -> 
	#effect_data{
		bid = 2493003
		,group = 24930
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1420}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2493101) -> 
	#effect_data{
		bid = 2493101
		,group = 24931
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10200]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2493102) -> 
	#effect_data{
		bid = 2493102
		,group = 24931
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10201]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2493103) -> 
	#effect_data{
		bid = 2493103
		,group = 24931
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10202]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(2500001) -> 
	#effect_data{
		bid = 2500001
		,group = 25000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501001) -> 
	#effect_data{
		bid = 2501001
		,group = 25010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,718}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501002) -> 
	#effect_data{
		bid = 2501002
		,group = 25010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,862}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501003) -> 
	#effect_data{
		bid = 2501003
		,group = 25010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1034}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501101) -> 
	#effect_data{
		bid = 2501101
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,718}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501102) -> 
	#effect_data{
		bid = 2501102
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,862}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501103) -> 
	#effect_data{
		bid = 2501103
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1034}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501201) -> 
	#effect_data{
		bid = 2501201
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,718}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501202) -> 
	#effect_data{
		bid = 2501202
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,862}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501203) -> 
	#effect_data{
		bid = 2501203
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1034}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501301) -> 
	#effect_data{
		bid = 2501301
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,718}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501302) -> 
	#effect_data{
		bid = 2501302
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,862}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501303) -> 
	#effect_data{
		bid = 2501303
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1034}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501401) -> 
	#effect_data{
		bid = 2501401
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,718}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501402) -> 
	#effect_data{
		bid = 2501402
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,862}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501403) -> 
	#effect_data{
		bid = 2501403
		,group = 25010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1034}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501501) -> 
	#effect_data{
		bid = 2501501
		,group = 25010
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2501601) -> 
	#effect_data{
		bid = 2501601
		,group = 25010
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503001) -> 
	#effect_data{
		bid = 2503001
		,group = 25030
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,260}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503002) -> 
	#effect_data{
		bid = 2503002
		,group = 25030
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,312}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503003) -> 
	#effect_data{
		bid = 2503003
		,group = 25030
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,374}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503101) -> 
	#effect_data{
		bid = 2503101
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,260}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503102) -> 
	#effect_data{
		bid = 2503102
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,312}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503103) -> 
	#effect_data{
		bid = 2503103
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,374}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503201) -> 
	#effect_data{
		bid = 2503201
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,260}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503202) -> 
	#effect_data{
		bid = 2503202
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,312}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503203) -> 
	#effect_data{
		bid = 2503203
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,374}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503301) -> 
	#effect_data{
		bid = 2503301
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,260}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503302) -> 
	#effect_data{
		bid = 2503302
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,312}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503303) -> 
	#effect_data{
		bid = 2503303
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,374}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503401) -> 
	#effect_data{
		bid = 2503401
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,260}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503402) -> 
	#effect_data{
		bid = 2503402
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,312}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503403) -> 
	#effect_data{
		bid = 2503403
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,374}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2503501) -> 
	#effect_data{
		bid = 2503501
		,group = 25030
		,target_type = last_target
		,target_num = 6
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [20804]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2509001) -> 
	#effect_data{
		bid = 2509001
		,group = 25090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2510001) -> 
	#effect_data{
		bid = 2510001
		,group = 25100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2510011) -> 
	#effect_data{
		bid = 2510011
		,group = 25101
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000},{buff, [21401]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2510021) -> 
	#effect_data{
		bid = 2510021
		,group = 25102
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1100},{buff, [21401]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2510031) -> 
	#effect_data{
		bid = 2510031
		,group = 25103
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1200},{buff, [21401]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2511001) -> 
	#effect_data{
		bid = 2511001
		,group = 25110
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,770},{buff, [21401]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2511002) -> 
	#effect_data{
		bid = 2511002
		,group = 25110
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,820},{buff, [21401]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(2511003) -> 
	#effect_data{
		bid = 2511003
		,group = 25110
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,880},{buff, [21401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2511101) -> 
	#effect_data{
		bid = 2511101
		,group = 25110
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2511102) -> 
	#effect_data{
		bid = 2511102
		,group = 25110
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21401]}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(2513001) -> 
	#effect_data{
		bid = 2513001
		,group = 25130
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2513002) -> 
	#effect_data{
		bid = 2513002
		,group = 25130
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2513003) -> 
	#effect_data{
		bid = 2513003
		,group = 25130
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{buff, [28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2513101) -> 
	#effect_data{
		bid = 2513101
		,group = 25130
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = effect_curse
		,hurt_type = spells
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2520001) -> 
	#effect_data{
		bid = 2520001
		,group = 25200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2521001) -> 
	#effect_data{
		bid = 2521001
		,group = 25210
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1660},{buff, [28001]}]
		,base_hit = 450
		,hit_type = effect_hit
	};
get_effect(2521201) -> 
	#effect_data{
		bid = 2521201
		,group = 25210
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 230}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28001]}]
		,base_hit = 750
		,hit_type = effect_hit
	};
get_effect(2523001) -> 
	#effect_data{
		bid = 2523001
		,group = 25230
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10811,19001]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,5}]
		,hit_type = normal_hit
	};
get_effect(2523101) -> 
	#effect_data{
		bid = 2523101
		,group = 25231
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2524001) -> 
	#effect_data{
		bid = 2524001
		,group = 25240
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [19901]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,5}]
		,hit_type = normal_hit
	};
get_effect(2529001) -> 
	#effect_data{
		bid = 2529001
		,group = 25290
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2530001) -> 
	#effect_data{
		bid = 2530001
		,group = 25300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2531001) -> 
	#effect_data{
		bid = 2531001
		,group = 25310
		,target_type = enemy_1_2_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,810},{buff, [20802,23001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2531002) -> 
	#effect_data{
		bid = 2531002
		,group = 25310
		,target_type = enemy_1_2_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,970},{buff, [20803,23001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2531003) -> 
	#effect_data{
		bid = 2531003
		,group = 25310
		,target_type = enemy_1_2_row
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1170},{buff, [20804,23002]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2533001) -> 
	#effect_data{
		bid = 2533001
		,group = 25330
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,940},{buff, [28001]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2533002) -> 
	#effect_data{
		bid = 2533002
		,group = 25330
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1120},{buff, [28001]}]
		,base_hit = 500
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2533003) -> 
	#effect_data{
		bid = 2533003
		,group = 25330
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1350},{buff, [28001]}]
		,base_hit = 600
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(2533101) -> 
	#effect_data{
		bid = 2533101
		,group = 25330
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 280}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2539001) -> 
	#effect_data{
		bid = 2539001
		,group = 25330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2540001) -> 
	#effect_data{
		bid = 2540001
		,group = 25400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2541001) -> 
	#effect_data{
		bid = 2541001
		,group = 25410
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1890}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2541002) -> 
	#effect_data{
		bid = 2541002
		,group = 25410
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2270}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2541003) -> 
	#effect_data{
		bid = 2541003
		,group = 25410
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2541101) -> 
	#effect_data{
		bid = 2541101
		,group = 25410
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2541102) -> 
	#effect_data{
		bid = 2541102
		,group = 25410
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2541103) -> 
	#effect_data{
		bid = 2541103
		,group = 25410
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2543001) -> 
	#effect_data{
		bid = 2543001
		,group = 25430
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1090}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2543002) -> 
	#effect_data{
		bid = 2543002
		,group = 25430
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1310}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2543003) -> 
	#effect_data{
		bid = 2543003
		,group = 25430
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1570}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2543101) -> 
	#effect_data{
		bid = 2543101
		,group = 25431
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2543102) -> 
	#effect_data{
		bid = 2543102
		,group = 25431
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501,10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2543103) -> 
	#effect_data{
		bid = 2543103
		,group = 25431
		,target_type = last_target
		,target_num = 99
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501,10203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2549001) -> 
	#effect_data{
		bid = 2549001
		,group = 25490
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2550001) -> 
	#effect_data{
		bid = 2550001
		,group = 25500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2551001) -> 
	#effect_data{
		bid = 2551001
		,group = 25520
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1620},{buff,[22102]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2551101) -> 
	#effect_data{
		bid = 2551101
		,group = 25521
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2553001) -> 
	#effect_data{
		bid = 2553001
		,group = 25530
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2460}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2553101) -> 
	#effect_data{
		bid = 2553101
		,group = 25330
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[10203,10404]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2560001) -> 
	#effect_data{
		bid = 2560001
		,group = 25600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2561001) -> 
	#effect_data{
		bid = 2561001
		,group = 25610
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1800},{buff,[23203]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2561002) -> 
	#effect_data{
		bid = 2561002
		,group = 25610
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2160},{buff,[23204]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(2561003) -> 
	#effect_data{
		bid = 2561003
		,group = 25610
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2590},{buff,[23205]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2561111) -> 
	#effect_data{
		bid = 2561111
		,group = 25611
		,target_type = enemy_except_skill_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{skill_id, 25610},{per, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2561112) -> 
	#effect_data{
		bid = 2561112
		,group = 25611
		,target_type = enemy_except_skill_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{skill_id, 25610},{per, 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2561113) -> 
	#effect_data{
		bid = 2561113
		,group = 25611
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{skill_id, 25610},{per, 600}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2563001) -> 
	#effect_data{
		bid = 2563001
		,group = 25630
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{1, all}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2563002) -> 
	#effect_data{
		bid = 2563002
		,group = 25630
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{1, all}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2563003) -> 
	#effect_data{
		bid = 2563003
		,group = 25630
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{1, all}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(2563011) -> 
	#effect_data{
		bid = 2563011
		,group = 25630
		,target_type = last_target
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2563012) -> 
	#effect_data{
		bid = 2563012
		,group = 25630
		,target_type = last_target
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2563013) -> 
	#effect_data{
		bid = 2563013
		,group = 25630
		,target_type = last_target
		,target_num = 100
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500},{target_attr, [{hp_max, {reduce_buff, 50}}]},{max_hurt,3500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2569001) -> 
	#effect_data{
		bid = 2569001
		,group = 25600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2570001) -> 
	#effect_data{
		bid = 2570001
		,group = 25700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2571001) -> 
	#effect_data{
		bid = 2571001
		,group = 25710
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,600},{buff, [22102]}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(2571101) -> 
	#effect_data{
		bid = 2571101
		,group = 25710
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,600},{buff, [22102]}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(2571201) -> 
	#effect_data{
		bid = 2571201
		,group = 25710
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,600},{buff, [22102]}]
		,base_hit = 350
		,hit_type = normal_hit
	};
get_effect(2573001) -> 
	#effect_data{
		bid = 2573001
		,group = 25730
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1280},{buff, [28501]}]
		,base_hit = 300
		,hit_type = effect_hit
	};
get_effect(2579001) -> 
	#effect_data{
		bid = 2579001
		,group = 25790
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2580001) -> 
	#effect_data{
		bid = 2580001
		,group = 25800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2581001) -> 
	#effect_data{
		bid = 2581001
		,group = 25810
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040},{buff, [28011]}]
		,base_hit = 250
		,hit_type = effect_hit
	};
get_effect(2589001) -> 
	#effect_data{
		bid = 2589001
		,group = 25890
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2590001) -> 
	#effect_data{
		bid = 2590001
		,group = 25900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2591001) -> 
	#effect_data{
		bid = 2591001
		,group = 25910
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2060}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2600001) -> 
	#effect_data{
		bid = 2600001
		,group = 26000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2601001) -> 
	#effect_data{
		bid = 2601001
		,group = 26010
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2210},{buff, [21301]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(2610001) -> 
	#effect_data{
		bid = 2610001
		,group = 26100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2611001) -> 
	#effect_data{
		bid = 2611001
		,group = 26110
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1170},{buff, [28011]}]
		,base_hit = 300
		,hit_type = effect_hit
	};
get_effect(2620001) -> 
	#effect_data{
		bid = 2620001
		,group = 26200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2621001) -> 
	#effect_data{
		bid = 2621001
		,group = 26210
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2621101) -> 
	#effect_data{
		bid = 2621101
		,group = 26210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22102]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2623001) -> 
	#effect_data{
		bid = 2623001
		,group = 26230
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1020},{buff, [23001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2623101) -> 
	#effect_data{
		bid = 2623101
		,group = 26230
		,target_type = attack
		,target_num = 4
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 230}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2629001) -> 
	#effect_data{
		bid = 2629001
		,group = 26290
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2630001) -> 
	#effect_data{
		bid = 2630001
		,group = 26300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2631001) -> 
	#effect_data{
		bid = 2631001
		,group = 26310
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1620}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2631101) -> 
	#effect_data{
		bid = 2631101
		,group = 26310
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 230}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2633001) -> 
	#effect_data{
		bid = 2633001
		,group = 26330
		,target_type = enemy_and_random
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2633101) -> 
	#effect_data{
		bid = 2633101
		,group = 26330
		,target_type = attack
		,target_num = 2
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, 230}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2639001) -> 
	#effect_data{
		bid = 2639001
		,group = 26390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2640001) -> 
	#effect_data{
		bid = 2640001
		,group = 26400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2641001) -> 
	#effect_data{
		bid = 2641001
		,group = 26410
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2641101) -> 
	#effect_data{
		bid = 2641101
		,group = 26410
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10831]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2649001) -> 
	#effect_data{
		bid = 2649001
		,group = 26490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2650001) -> 
	#effect_data{
		bid = 2650001
		,group = 26500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2651001) -> 
	#effect_data{
		bid = 2651001
		,group = 26510
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1390}]
		,base_hit = 250
		,hit_type = normal_hit
	};
get_effect(2660001) -> 
	#effect_data{
		bid = 2660001
		,group = 26600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2661001) -> 
	#effect_data{
		bid = 2661001
		,group = 26610
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2670001) -> 
	#effect_data{
		bid = 2670001
		,group = 26700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2671001) -> 
	#effect_data{
		bid = 2671001
		,group = 26710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2460}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2671101) -> 
	#effect_data{
		bid = 2671101
		,group = 26710
		,target_type = last_target
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 26700}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(2680001) -> 
	#effect_data{
		bid = 2680001
		,group = 26800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2681001) -> 
	#effect_data{
		bid = 2681001
		,group = 26810
		,target_type = ally_front_row
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2681101) -> 
	#effect_data{
		bid = 2681101
		,group = 26810
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10821]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2690001) -> 
	#effect_data{
		bid = 2690001
		,group = 26900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2691001) -> 
	#effect_data{
		bid = 2691001
		,group = 26910
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1170},{buff, [21301]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2691101) -> 
	#effect_data{
		bid = 2691101
		,group = 26910
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1170},{buff, [21301]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2700001) -> 
	#effect_data{
		bid = 2700001
		,group = 27000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2701001) -> 
	#effect_data{
		bid = 2701001
		,group = 27010
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1070},{buff, [28001]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,600},{2,300},{3,100},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = normal_hit
	};
get_effect(2703001) -> 
	#effect_data{
		bid = 2703001
		,group = 27030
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
get_effect(2709001) -> 
	#effect_data{
		bid = 2709001
		,group = 27090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2710001) -> 
	#effect_data{
		bid = 2710001
		,group = 27100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2711001) -> 
	#effect_data{
		bid = 2711001
		,group = 27110
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2711101) -> 
	#effect_data{
		bid = 2711101
		,group = 27110
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11503]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2713001) -> 
	#effect_data{
		bid = 2713001
		,group = 27130
		,target_type = skill
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2719001) -> 
	#effect_data{
		bid = 2719001
		,group = 27190
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2720001) -> 
	#effect_data{
		bid = 2720001
		,group = 27200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2721001) -> 
	#effect_data{
		bid = 2721001
		,group = 27210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2730001) -> 
	#effect_data{
		bid = 2730001
		,group = 27300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2731001) -> 
	#effect_data{
		bid = 2731001
		,group = 27310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,111}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2740001) -> 
	#effect_data{
		bid = 2740001
		,group = 27400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2741001) -> 
	#effect_data{
		bid = 2741001
		,group = 27410
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10202,10506]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2750001) -> 
	#effect_data{
		bid = 2750001
		,group = 27500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2751001) -> 
	#effect_data{
		bid = 2751001
		,group = 27510
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 780},{buff, [21301]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2751101) -> 
	#effect_data{
		bid = 2751101
		,group = 27510
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 780}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2751201) -> 
	#effect_data{
		bid = 2751201
		,group = 27510
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 780}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2760001) -> 
	#effect_data{
		bid = 2760001
		,group = 27600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2761001) -> 
	#effect_data{
		bid = 2761001
		,group = 27610
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2300},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2769001) -> 
	#effect_data{
		bid = 2769001
		,group = 27690
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2770001) -> 
	#effect_data{
		bid = 2770001
		,group = 27700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2771001) -> 
	#effect_data{
		bid = 2771001
		,group = 27710
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2771101) -> 
	#effect_data{
		bid = 2771101
		,group = 27710
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2779001) -> 
	#effect_data{
		bid = 2779001
		,group = 27790
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2780001) -> 
	#effect_data{
		bid = 2780001
		,group = 27800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2781001) -> 
	#effect_data{
		bid = 2781001
		,group = 27810
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1210},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(2790001) -> 
	#effect_data{
		bid = 2790001
		,group = 27900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1540}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2791001) -> 
	#effect_data{
		bid = 2791001
		,group = 27910
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2791101) -> 
	#effect_data{
		bid = 2791101
		,group = 27910
		,target_type = targets_be_crit
		,target_num = 3
		,passive_effect = when_crit
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2800001) -> 
	#effect_data{
		bid = 2800001
		,group = 28000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2801001) -> 
	#effect_data{
		bid = 2801001
		,group = 28010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2010},{buff,[28201]}]
		,base_hit = 300
		,hit_type = effect_hit
	};
get_effect(2803101) -> 
	#effect_data{
		bid = 2803101
		,group = 28031
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2010},{buff,[28201]}]
		,base_hit = 300
		,hit_type = effect_hit
	};
get_effect(2803111) -> 
	#effect_data{
		bid = 2803111
		,group = 28031
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1005},{buff,[28201]}]
		,base_hit = 300
		,hit_type = effect_hit
	};
get_effect(2809001) -> 
	#effect_data{
		bid = 2809001
		,group = 28090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2810001) -> 
	#effect_data{
		bid = 2810001
		,group = 28100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2811001) -> 
	#effect_data{
		bid = 2811001
		,group = 28110
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2811101) -> 
	#effect_data{
		bid = 2811101
		,group = 28110
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {hp_per, '<', 200}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2820001) -> 
	#effect_data{
		bid = 2820001
		,group = 28200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2821001) -> 
	#effect_data{
		bid = 2821001
		,group = 28210
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2821101) -> 
	#effect_data{
		bid = 2821101
		,group = 28210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [23206]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(2829001) -> 
	#effect_data{
		bid = 2829001
		,group = 28290
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2830001) -> 
	#effect_data{
		bid = 2830001
		,group = 28300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2831001) -> 
	#effect_data{
		bid = 2831001
		,group = 28310
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1110},{buff, [21502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2833001) -> 
	#effect_data{
		bid = 2833001
		,group = 28330
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21502]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2839001) -> 
	#effect_data{
		bid = 2839001
		,group = 28390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2840001) -> 
	#effect_data{
		bid = 2840001
		,group = 28400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2841001) -> 
	#effect_data{
		bid = 2841001
		,group = 28410
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450},{buff, [21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(2841002) -> 
	#effect_data{
		bid = 2841002
		,group = 28410
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 400
		,hit_type = effect_hit
	};
get_effect(2843001) -> 
	#effect_data{
		bid = 2843001
		,group = 28430
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10862,15503]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2849001) -> 
	#effect_data{
		bid = 2849001
		,group = 28490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2850001) -> 
	#effect_data{
		bid = 2850001
		,group = 28500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2851001) -> 
	#effect_data{
		bid = 2851001
		,group = 28510
		,target_type = enemy_front_row_acc
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1400},{buff, [28210]}]
		,base_hit = 500
		,hit_type = effect_hit
	};
get_effect(2851101) -> 
	#effect_data{
		bid = 2851101
		,group = 28510
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2853001) -> 
	#effect_data{
		bid = 2853001
		,group = 28530
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12510]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2854001) -> 
	#effect_data{
		bid = 2854001
		,group = 28540
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24001]}]
		,base_hit = 200
		,hit_type = effect_hit
	};
get_effect(2860001) -> 
	#effect_data{
		bid = 2860001
		,group = 28600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2861001) -> 
	#effect_data{
		bid = 2861001
		,group = 28610
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1800},{buff, [21001,21890]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(2863001) -> 
	#effect_data{
		bid = 2863001
		,group = 28630
		,target_type = enemy_front_row_acc
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2590},{target_attr, [{hp_max,70}]},{max_hurt,20000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(2863101) -> 
	#effect_data{
		bid = 2863101
		,group = 28630
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("吸血")
	};
get_effect(3100001) -> 
	#effect_data{
		bid = 3100001
		,group = 31000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3101001) -> 
	#effect_data{
		bid = 3101001
		,group = 31010
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3101011) -> 
	#effect_data{
		bid = 3101011
		,group = 31010
		,target_type = attack
		,target_num = 3
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3103001) -> 
	#effect_data{
		bid = 3103001
		,group = 31030
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1580},{buff, [20401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3103011) -> 
	#effect_data{
		bid = 3103011
		,group = 31030
		,target_type = last_target
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 250
		,hit_type = effect_hit
	};
get_effect(3110001) -> 
	#effect_data{
		bid = 3110001
		,group = 31100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3111001) -> 
	#effect_data{
		bid = 3111001
		,group = 31110
		,target_type = enemy_front_row_acc
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3111011) -> 
	#effect_data{
		bid = 3111011
		,group = 31110
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28210]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(3113001) -> 
	#effect_data{
		bid = 3113001
		,group = 31130
		,target_type = ally_except_self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3113011) -> 
	#effect_data{
		bid = 3113011
		,group = 31130
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3119001) -> 
	#effect_data{
		bid = 3119001
		,group = 31190
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3120001) -> 
	#effect_data{
		bid = 3120001
		,group = 31200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3121001) -> 
	#effect_data{
		bid = 3121001
		,group = 31210
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,850}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3121002) -> 
	#effect_data{
		bid = 3121002
		,group = 31210
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1020}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3121003) -> 
	#effect_data{
		bid = 3121003
		,group = 31210
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1220}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3121011) -> 
	#effect_data{
		bid = 3121011
		,group = 31210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(3121012) -> 
	#effect_data{
		bid = 3121012
		,group = 31210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 400
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(3121013) -> 
	#effect_data{
		bid = 3121013
		,group = 31210
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28301]}]
		,base_hit = 450
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(3121023) -> 
	#effect_data{
		bid = 3121023
		,group = 31210
		,target_type = attack
		,target_num = 2
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37162]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123001) -> 
	#effect_data{
		bid = 3123001
		,group = 31230
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123002) -> 
	#effect_data{
		bid = 3123002
		,group = 31230
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1560}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123003) -> 
	#effect_data{
		bid = 3123003
		,group = 31230
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123011) -> 
	#effect_data{
		bid = 3123011
		,group = 31230
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff,283}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123012) -> 
	#effect_data{
		bid = 3123012
		,group = 31230
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff,283}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123013) -> 
	#effect_data{
		bid = 3123013
		,group = 31230
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff,283}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{crit_rate, 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123022) -> 
	#effect_data{
		bid = 3123022
		,group = 31230
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff,213}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(3123023) -> 
	#effect_data{
		bid = 3123023
		,group = 31230
		,target_type = last_target
		,target_num = 6
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff,213}
		,effect_type = temporary_add_attr
		,hurt_type = spells
		,effect_param = [{dam,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5030001) -> 
	#effect_data{
		bid = 5030001
		,group = 50300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5031001) -> 
	#effect_data{
		bid = 5031001
		,group = 50310
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5031002) -> 
	#effect_data{
		bid = 5031002
		,group = 50310
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5031003) -> 
	#effect_data{
		bid = 5031003
		,group = 50310
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2090}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5031011) -> 
	#effect_data{
		bid = 5031011
		,group = 50310
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 350
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5031012) -> 
	#effect_data{
		bid = 5031012
		,group = 50310
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 470
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5031013) -> 
	#effect_data{
		bid = 5031013
		,group = 50310
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 590
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5031021) -> 
	#effect_data{
		bid = 5031021
		,group = 50310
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
get_effect(5033001) -> 
	#effect_data{
		bid = 5033001
		,group = 50330
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2600}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5033002) -> 
	#effect_data{
		bid = 5033002
		,group = 50330
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3120}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5033003) -> 
	#effect_data{
		bid = 5033003
		,group = 50330
		,target_type = enemy_minimal_hp
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5033011) -> 
	#effect_data{
		bid = 5033011
		,group = 50330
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
get_effect(5033012) -> 
	#effect_data{
		bid = 5033012
		,group = 50330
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
get_effect(5033013) -> 
	#effect_data{
		bid = 5033013
		,group = 50330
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
get_effect(5033021) -> 
	#effect_data{
		bid = 5033021
		,group = 50330
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5033022) -> 
	#effect_data{
		bid = 5033022
		,group = 50330
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5033023) -> 
	#effect_data{
		bid = 5033023
		,group = 50330
		,target_type = self
		,target_num = 1
		,passive_effect = after_kill_enemy
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max,250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5034001) -> 
	#effect_data{
		bid = 5034001
		,group = 50340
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
get_effect(5034002) -> 
	#effect_data{
		bid = 5034002
		,group = 50340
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
get_effect(5034003) -> 
	#effect_data{
		bid = 5034003
		,group = 50340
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
get_effect(5034011) -> 
	#effect_data{
		bid = 5034011
		,group = 50340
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
get_effect(5034012) -> 
	#effect_data{
		bid = 5034012
		,group = 50340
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
get_effect(5034013) -> 
	#effect_data{
		bid = 5034013
		,group = 50340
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
get_effect(5039001) -> 
	#effect_data{
		bid = 5039001
		,group = 50390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5031501) -> 
	#effect_data{
		bid = 5031501
		,group = 50315
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5031502) -> 
	#effect_data{
		bid = 5031502
		,group = 50315
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1740}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5031503) -> 
	#effect_data{
		bid = 5031503
		,group = 50315
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2090}]
		,base_hit = 1000
		,extra_param = [{target_num_by_buff,3720,1, 800}]
		,hit_type = normal_hit
	};
get_effect(5031511) -> 
	#effect_data{
		bid = 5031511
		,group = 50315
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 550
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5031512) -> 
	#effect_data{
		bid = 5031512
		,group = 50315
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 670
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5031513) -> 
	#effect_data{
		bid = 5031513
		,group = 50315
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24501]}]
		,base_hit = 790
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5031521) -> 
	#effect_data{
		bid = 5031521
		,group = 50315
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
get_effect(5040001) -> 
	#effect_data{
		bid = 5040001
		,group = 50400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5041001) -> 
	#effect_data{
		bid = 5041001
		,group = 50410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1030}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5041002) -> 
	#effect_data{
		bid = 5041002
		,group = 50410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1240}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5041003) -> 
	#effect_data{
		bid = 5041003
		,group = 50410
		,target_type = enemy_and_random
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1480}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5041011) -> 
	#effect_data{
		bid = 5041011
		,group = 50410
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1870},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5041012) -> 
	#effect_data{
		bid = 5041012
		,group = 50410
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 2240},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5041013) -> 
	#effect_data{
		bid = 5041013
		,group = 50410
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 2700},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5041022) -> 
	#effect_data{
		bid = 5041022
		,group = 50410
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10701]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5041023) -> 
	#effect_data{
		bid = 5041023
		,group = 50410
		,target_type = ally_except_self
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10702,10212]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5043001) -> 
	#effect_data{
		bid = 5043001
		,group = 50430
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5043002) -> 
	#effect_data{
		bid = 5043002
		,group = 50430
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1180}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5043003) -> 
	#effect_data{
		bid = 5043003
		,group = 50430
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1420}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5043011) -> 
	#effect_data{
		bid = 5043011
		,group = 50430
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10211]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5043012) -> 
	#effect_data{
		bid = 5043012
		,group = 50430
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10211,10701]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5043013) -> 
	#effect_data{
		bid = 5043013
		,group = 50430
		,target_type = ally_except_self
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10212,10702]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5044001) -> 
	#effect_data{
		bid = 5044001
		,group = 50440
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37210]},{self_buff, [10111]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5044002) -> 
	#effect_data{
		bid = 5044002
		,group = 50440
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37220]},{self_buff, [10112]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5044003) -> 
	#effect_data{
		bid = 5044003
		,group = 50440
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [37170]},{self_buff, [10112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5044004) -> 
	#effect_data{
		bid = 5044004
		,group = 50430
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5044005) -> 
	#effect_data{
		bid = 5044005
		,group = 50430
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10113]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5049001) -> 
	#effect_data{
		bid = 5049001
		,group = 50490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5050001) -> 
	#effect_data{
		bid = 5050001
		,group = 50500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5051001) -> 
	#effect_data{
		bid = 5051001
		,group = 50510
		,target_type = enemy_back_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5051002) -> 
	#effect_data{
		bid = 5051002
		,group = 50510
		,target_type = enemy_back_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5051003) -> 
	#effect_data{
		bid = 5051003
		,group = 50510
		,target_type = enemy_back_row
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1790}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5051101) -> 
	#effect_data{
		bid = 5051101
		,group = 50510
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5051102) -> 
	#effect_data{
		bid = 5051102
		,group = 50510
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5051103) -> 
	#effect_data{
		bid = 5051103
		,group = 50510
		,target_type = ally_minimal_hp
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12303]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053001) -> 
	#effect_data{
		bid = 5053001
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5053101], 125},{[5053102], 125}, {[5053103], 125}, {[5053104], 125}, {[5053201,5053211], 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053002) -> 
	#effect_data{
		bid = 5053002
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5053105], 125},{[5053106], 125}, {[5053107], 125}, {[5053108], 125}, {[5053201,5053212], 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053003) -> 
	#effect_data{
		bid = 5053003
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5053105], 125},{[5053106], 125}, {[5053107], 125}, {[5053108], 125}, {[5053202,5053213], 500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053101) -> 
	#effect_data{
		bid = 5053101
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23207]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053102) -> 
	#effect_data{
		bid = 5053102
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23501]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053103) -> 
	#effect_data{
		bid = 5053103
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21803]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053104) -> 
	#effect_data{
		bid = 5053104
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21501]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053105) -> 
	#effect_data{
		bid = 5053105
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23207,23501]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053106) -> 
	#effect_data{
		bid = 5053106
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [23501,21803]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053107) -> 
	#effect_data{
		bid = 5053107
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21803,21501]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053108) -> 
	#effect_data{
		bid = 5053108
		,group = 50530
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,300},{buff, [21501,23207]}]
		,base_hit = 1000
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5053201) -> 
	#effect_data{
		bid = 5053201
		,group = 50530
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053202) -> 
	#effect_data{
		bid = 5053202
		,group = 50530
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{target_hp_max,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053211) -> 
	#effect_data{
		bid = 5053211
		,group = 50530
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10204]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053212) -> 
	#effect_data{
		bid = 5053212
		,group = 50530
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5053213) -> 
	#effect_data{
		bid = 5053213
		,group = 50530
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5054001) -> 
	#effect_data{
		bid = 5054001
		,group = 50540
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5054002) -> 
	#effect_data{
		bid = 5054002
		,group = 50540
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5054003) -> 
	#effect_data{
		bid = 5054003
		,group = 50540
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5059001) -> 
	#effect_data{
		bid = 5059001
		,group = 50590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5060001) -> 
	#effect_data{
		bid = 5060001
		,group = 50600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5061001) -> 
	#effect_data{
		bid = 5061001
		,group = 50610
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,880},{buff, [21010]},{target_attr_by_career, [{4, [{hp_max, 70}]}]},{max_hurt,10000}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5061002) -> 
	#effect_data{
		bid = 5061002
		,group = 50610
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{buff, [21010]},{target_attr_by_career, [{4, [{hp_max, 100}]}]},{max_hurt,10000}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(5061003) -> 
	#effect_data{
		bid = 5061003
		,group = 50610
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1280},{buff, [21010]},{target_attr_by_career, [{4, [{hp_max, 100}]}]},{max_hurt,10000}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(5062001) -> 
	#effect_data{
		bid = 5062001
		,group = 50620
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21011]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5062002) -> 
	#effect_data{
		bid = 5062002
		,group = 50620
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21011]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5062003) -> 
	#effect_data{
		bid = 5062003
		,group = 50620
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21011]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5063001) -> 
	#effect_data{
		bid = 5063001
		,group = 50630
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1235}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5063002) -> 
	#effect_data{
		bid = 5063002
		,group = 50630
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1480}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5063003) -> 
	#effect_data{
		bid = 5063003
		,group = 50630
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5063301) -> 
	#effect_data{
		bid = 5063301
		,group = 50630
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1235}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5063302) -> 
	#effect_data{
		bid = 5063302
		,group = 50630
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1480}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5063303) -> 
	#effect_data{
		bid = 5063303
		,group = 50630
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5063101) -> 
	#effect_data{
		bid = 5063101
		,group = 50630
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
get_effect(5063102) -> 
	#effect_data{
		bid = 5063102
		,group = 50630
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
get_effect(5063103) -> 
	#effect_data{
		bid = 5063103
		,group = 50630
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
get_effect(5063203) -> 
	#effect_data{
		bid = 5063203
		,group = 50630
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,500}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5064001) -> 
	#effect_data{
		bid = 5064001
		,group = 50640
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
get_effect(5064002) -> 
	#effect_data{
		bid = 5064002
		,group = 50640
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5064003) -> 
	#effect_data{
		bid = 5064003
		,group = 50640
		,target_type = last_target
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5069001) -> 
	#effect_data{
		bid = 5069001
		,group = 50690
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5061501) -> 
	#effect_data{
		bid = 5061501
		,group = 50615
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,880},{buff, [21010,21010]},{target_attr_by_career, [{4, [{hp_max, 70}]}]},{max_hurt,10000}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5061502) -> 
	#effect_data{
		bid = 5061502
		,group = 50615
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{buff, [21010,21010]},{target_attr_by_career, [{4, [{hp_max, 100}]}]},{max_hurt,10000}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(5061503) -> 
	#effect_data{
		bid = 5061503
		,group = 50615
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1280},{buff, [21010,21010]},{target_attr_by_career, [{4, [{hp_max, 100}]}]},{max_hurt,10000}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(5070001) -> 
	#effect_data{
		bid = 5070001
		,group = 50700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5071001) -> 
	#effect_data{
		bid = 5071001
		,group = 50710
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860},{buff, [21202]}]
		,base_hit = 500
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5071002) -> 
	#effect_data{
		bid = 5071002
		,group = 50710
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1030},{buff, [21204]}]
		,base_hit = 650
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5071003) -> 
	#effect_data{
		bid = 5071003
		,group = 50710
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1230},{buff, [21204]}]
		,base_hit = 800
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5071103) -> 
	#effect_data{
		bid = 5071103
		,group = 50710
		,target_type = last_target
		,target_num = 6
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[1], 1}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5073001) -> 
	#effect_data{
		bid = 5073001
		,group = 50730
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5073002) -> 
	#effect_data{
		bid = 5073002
		,group = 50730
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15502]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5073003) -> 
	#effect_data{
		bid = 5073003
		,group = 50730
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15503]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5074001) -> 
	#effect_data{
		bid = 5074001
		,group = 50740
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{crit_hurt,70},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5074002) -> 
	#effect_data{
		bid = 5074002
		,group = 50740
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{crit_hurt,100},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5074003) -> 
	#effect_data{
		bid = 5074003
		,group = 50740
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{crit_hurt,150},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5079001) -> 
	#effect_data{
		bid = 5079001
		,group = 50790
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5071501) -> 
	#effect_data{
		bid = 5071501
		,group = 50715
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,860},{buff, [21202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5071502) -> 
	#effect_data{
		bid = 5071502
		,group = 50715
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1030},{buff, [21204]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5071503) -> 
	#effect_data{
		bid = 5071503
		,group = 50715
		,target_type = enemy_and_random
		,target_num = 6
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1230},{buff, [21204]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5080001) -> 
	#effect_data{
		bid = 5080001
		,group = 50800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5081001) -> 
	#effect_data{
		bid = 5081001
		,group = 50810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 680}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5081002) -> 
	#effect_data{
		bid = 5081002
		,group = 50810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 820}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5081003) -> 
	#effect_data{
		bid = 5081003
		,group = 50810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5081101) -> 
	#effect_data{
		bid = 5081101
		,group = 50810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5081102) -> 
	#effect_data{
		bid = 5081102
		,group = 50810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5081103) -> 
	#effect_data{
		bid = 5081103
		,group = 50810
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [15012]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083001) -> 
	#effect_data{
		bid = 5083001
		,group = 50830
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[5083101],[5083201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083002) -> 
	#effect_data{
		bid = 5083002
		,group = 50830
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[5083102],[5083202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083003) -> 
	#effect_data{
		bid = 5083003
		,group = 50830
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = spells
		,effect_param = [{ally_has_die,[5083103],[5083203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083101) -> 
	#effect_data{
		bid = 5083101
		,group = 50830
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083102) -> 
	#effect_data{
		bid = 5083102
		,group = 50830
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,1730}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083103) -> 
	#effect_data{
		bid = 5083103
		,group = 50830
		,target_type = dead_ally
		,target_num = 1
		,effect_type = revive
		,hurt_type = spells
		,effect_param = [{per,2080}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083201) -> 
	#effect_data{
		bid = 5083201
		,group = 50830
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1870}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083202) -> 
	#effect_data{
		bid = 5083202
		,group = 50830
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2240}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5083203) -> 
	#effect_data{
		bid = 5083203
		,group = 50830
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2700}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5084001) -> 
	#effect_data{
		bid = 5084001
		,group = 50840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5084002) -> 
	#effect_data{
		bid = 5084002
		,group = 50840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5084003) -> 
	#effect_data{
		bid = 5084003
		,group = 50840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5089001) -> 
	#effect_data{
		bid = 5089001
		,group = 50890
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5090001) -> 
	#effect_data{
		bid = 5090001
		,group = 50900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5090101) -> 
	#effect_data{
		bid = 5090101
		,group = 50901
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5090201) -> 
	#effect_data{
		bid = 5090201
		,group = 50902
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5090301) -> 
	#effect_data{
		bid = 5090301
		,group = 50903
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5091001) -> 
	#effect_data{
		bid = 5091001
		,group = 50910
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1440}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5091002) -> 
	#effect_data{
		bid = 5091002
		,group = 50910
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1730}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5091003) -> 
	#effect_data{
		bid = 5091003
		,group = 50910
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2070}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5091101) -> 
	#effect_data{
		bid = 5091101
		,group = 50910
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
get_effect(5091102) -> 
	#effect_data{
		bid = 5091102
		,group = 50910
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
get_effect(5091103) -> 
	#effect_data{
		bid = 5091103
		,group = 50910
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
get_effect(5091201) -> 
	#effect_data{
		bid = 5091201
		,group = 50910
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
get_effect(5091202) -> 
	#effect_data{
		bid = 5091202
		,group = 50910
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
get_effect(5091203) -> 
	#effect_data{
		bid = 5091203
		,group = 50910
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[28210]}]
		,base_hit = 1000
		,hit_type = effect_hit
	};
get_effect(5093001) -> 
	#effect_data{
		bid = 5093001
		,group = 50930
		,target_type = ally_except_self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12801,10802,10902]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5093002) -> 
	#effect_data{
		bid = 5093002
		,group = 50930
		,target_type = ally_except_self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12801,10802,10902]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5093003) -> 
	#effect_data{
		bid = 5093003
		,group = 50930
		,target_type = ally_except_self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[12801,10804,10903]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5093101) -> 
	#effect_data{
		bid = 5093101
		,group = 50930
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3],all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5093202) -> 
	#effect_data{
		bid = 5093202
		,group = 50930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10841,10911]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5093203) -> 
	#effect_data{
		bid = 5093203
		,group = 50930
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[10843,10912]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5094001) -> 
	#effect_data{
		bid = 5094001
		,group = 50940
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 50901}]
		,base_hit = 800
		,hit_type = normal_hit
		,effect_desc = ?T("巨神反击")
	};
get_effect(5094002) -> 
	#effect_data{
		bid = 5094002
		,group = 50940
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 50902}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨神反击")
	};
get_effect(5094003) -> 
	#effect_data{
		bid = 5094003
		,group = 50940
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 50903}]
		,base_hit = 1000
		,hit_type = normal_hit
		,effect_desc = ?T("巨神反击")
	};
get_effect(5094011) -> 
	#effect_data{
		bid = 5094011
		,group = 50940
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10731]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5094101) -> 
	#effect_data{
		bid = 5094101
		,group = 50940
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 3}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 9999}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5094201) -> 
	#effect_data{
		bid = 5094201
		,group = 50940
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_hit
		,hurt_type = physical
		,effect_param = [{hit_rate, 9999}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5099001) -> 
	#effect_data{
		bid = 5099001
		,group = 50990
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5100001) -> 
	#effect_data{
		bid = 5100001
		,group = 51000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5108001) -> 
	#effect_data{
		bid = 5108001
		,group = 51080
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5101001) -> 
	#effect_data{
		bid = 5101001
		,group = 51010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1600},{ignore_def,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5101002) -> 
	#effect_data{
		bid = 5101002
		,group = 51010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1920},{ignore_def,400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5101003) -> 
	#effect_data{
		bid = 5101003
		,group = 51010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 2300},{ignore_def,400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5101301) -> 
	#effect_data{
		bid = 5101301
		,group = 51010
		,target_type = enemy_default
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
get_effect(5101302) -> 
	#effect_data{
		bid = 5101302
		,group = 51010
		,target_type = enemy_default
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
get_effect(5101303) -> 
	#effect_data{
		bid = 5101303
		,group = 51010
		,target_type = enemy_default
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
get_effect(5101101) -> 
	#effect_data{
		bid = 5101101
		,group = 51010
		,target_type = last_target
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,300},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5101102) -> 
	#effect_data{
		bid = 5101102
		,group = 51010
		,target_type = last_target
		,target_num = 1
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{ignore_def,400},{desc_target, target}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5101201) -> 
	#effect_data{
		bid = 5101201
		,group = 51010
		,target_type = last_target
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5103001) -> 
	#effect_data{
		bid = 5103001
		,group = 51030
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 51031},{max_trigger_count, 2}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5103002) -> 
	#effect_data{
		bid = 5103002
		,group = 51030
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 51032},{max_trigger_count, 2}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5103003) -> 
	#effect_data{
		bid = 5103003
		,group = 51030
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 51033},{max_trigger_count, 2}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5103101) -> 
	#effect_data{
		bid = 5103101
		,group = 51031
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
get_effect(5103201) -> 
	#effect_data{
		bid = 5103201
		,group = 51032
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
get_effect(5103301) -> 
	#effect_data{
		bid = 5103301
		,group = 51033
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
get_effect(5104001) -> 
	#effect_data{
		bid = 5104001
		,group = 51040
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 51000},{max_trigger_count, 1}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5104002) -> 
	#effect_data{
		bid = 5104002
		,group = 51040
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 51000},{max_trigger_count, 1}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5104003) -> 
	#effect_data{
		bid = 5104003
		,group = 51040
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {enemy, 1}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 51080},{max_trigger_count, 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5104101) -> 
	#effect_data{
		bid = 5104101
		,group = 51040
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = patience
		,hurt_type = physical
		,effect_param = [{per,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5110001) -> 
	#effect_data{
		bid = 5110001
		,group = 51100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5111001) -> 
	#effect_data{
		bid = 5111001
		,group = 51110
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1220},{buff, [21401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5111002) -> 
	#effect_data{
		bid = 5111002
		,group = 51110
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1470},{buff, [21401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5111003) -> 
	#effect_data{
		bid = 5111003
		,group = 51110
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1760},{buff, [21401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5111101) -> 
	#effect_data{
		bid = 5111101
		,group = 51110
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10861]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5113001) -> 
	#effect_data{
		bid = 5113001
		,group = 51130
		,target_type = enemy_1_2_row
		,target_num = 6
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 710},{buff, [21401]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5113002) -> 
	#effect_data{
		bid = 5113002
		,group = 51130
		,target_type = enemy_1_2_row
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 850},{buff, [21401]}]
		,base_hit = 480
		,hit_type = normal_hit
	};
get_effect(5113003) -> 
	#effect_data{
		bid = 5113003
		,group = 51130
		,target_type = enemy_and_random
		,target_num = 100
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1020},{buff, [21401]}]
		,base_hit = 580
		,hit_type = normal_hit
	};
get_effect(5113011) -> 
	#effect_data{
		bid = 5113011
		,group = 51130
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28201]}]
		,base_hit = 200
		,extra_param = [{add_buff_target_hit,[{1,900},{2,700},{3,300},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = attr_hit
	};
get_effect(5113012) -> 
	#effect_data{
		bid = 5113012
		,group = 51130
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28201]}]
		,base_hit = 300
		,extra_param = [{add_buff_target_hit,[{1,900},{2,700},{3,300},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = attr_hit
	};
get_effect(5114001) -> 
	#effect_data{
		bid = 5114001
		,group = 51140
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21401]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5114002) -> 
	#effect_data{
		bid = 5114002
		,group = 51140
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21401]}]
		,base_hit = 650
		,hit_type = normal_hit
	};
get_effect(5114003) -> 
	#effect_data{
		bid = 5114003
		,group = 51140
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21401]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5119001) -> 
	#effect_data{
		bid = 5119001
		,group = 51190
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5120001) -> 
	#effect_data{
		bid = 5120001
		,group = 51200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5121001) -> 
	#effect_data{
		bid = 5121001
		,group = 51210
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5121002) -> 
	#effect_data{
		bid = 5121002
		,group = 51210
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2160}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5121003) -> 
	#effect_data{
		bid = 5121003
		,group = 51210
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2590}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5121011) -> 
	#effect_data{
		bid = 5121011
		,group = 51210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{target_to_self_buff,[30101]},{buff, [30102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5121012) -> 
	#effect_data{
		bid = 5121012
		,group = 51210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{target_to_self_buff,[30111]},{buff, [30112]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5121013) -> 
	#effect_data{
		bid = 5121013
		,group = 51210
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{target_to_self_buff,[30121]},{buff, [30122]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5123001) -> 
	#effect_data{
		bid = 5123001
		,group = 51230
		,target_type = enemy_face_col_max_num
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1430},{buff, [21011]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5123002) -> 
	#effect_data{
		bid = 5123002
		,group = 51230
		,target_type = enemy_face_col_max_num
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1720},{buff, [21011]}]
		,base_hit = 750
		,hit_type = normal_hit
	};
get_effect(5123003) -> 
	#effect_data{
		bid = 5123003
		,group = 51230
		,target_type = enemy_face_col_max_num
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2060},{buff, [21011]}]
		,base_hit = 900
		,hit_type = normal_hit
	};
get_effect(5123012) -> 
	#effect_data{
		bid = 5123012
		,group = 51230
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28501]}]
		,base_hit = 180
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5123013) -> 
	#effect_data{
		bid = 5123013
		,group = 51230
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [28501]}]
		,base_hit = 250
		,extra_param = [{add_buff_target_hit,[{1,800},{2,600},{3,0},{4,0}]},{base_hit_by_buff,control_per}]
		,hit_type = effect_hit
	};
get_effect(5124001) -> 
	#effect_data{
		bid = 5124001
		,group = 51240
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
get_effect(5124002) -> 
	#effect_data{
		bid = 5124002
		,group = 51240
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5124003) -> 
	#effect_data{
		bid = 5124003
		,group = 51240
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5124011) -> 
	#effect_data{
		bid = 5124011
		,group = 51240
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
get_effect(5124012) -> 
	#effect_data{
		bid = 5124012
		,group = 51240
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
get_effect(5124013) -> 
	#effect_data{
		bid = 5124013
		,group = 51240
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
get_effect(5124021) -> 
	#effect_data{
		bid = 5124021
		,group = 51240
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
get_effect(5124022) -> 
	#effect_data{
		bid = 5124022
		,group = 51240
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5124023) -> 
	#effect_data{
		bid = 5124023
		,group = 51240
		,target_type = attack
		,target_num = 1
		,condition = target_state
		,condition_param = {buff, 210}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{crit_rate, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5130001) -> 
	#effect_data{
		bid = 5130001
		,group = 51300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5131001) -> 
	#effect_data{
		bid = 5131001
		,group = 51310
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5131002) -> 
	#effect_data{
		bid = 5131002
		,group = 51310
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5131003) -> 
	#effect_data{
		bid = 5131003
		,group = 51310
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5131011) -> 
	#effect_data{
		bid = 5131011
		,group = 51310
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5131012) -> 
	#effect_data{
		bid = 5131012
		,group = 51310
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5131013) -> 
	#effect_data{
		bid = 5131013
		,group = 51310
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23311]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5131021) -> 
	#effect_data{
		bid = 5131021
		,group = 51310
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
get_effect(5131022) -> 
	#effect_data{
		bid = 5131022
		,group = 51310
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
get_effect(5131023) -> 
	#effect_data{
		bid = 5131023
		,group = 51310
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
get_effect(5133001) -> 
	#effect_data{
		bid = 5133001
		,group = 51330
		,target_type = enemy_default
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1530},{buff, [28001]}]
		,base_hit = 350
		,hit_type = effect_hit
	};
get_effect(5133002) -> 
	#effect_data{
		bid = 5133002
		,group = 51330
		,target_type = enemy_default
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1840},{buff, [28001]}]
		,base_hit = 450
		,hit_type = effect_hit
	};
get_effect(5133003) -> 
	#effect_data{
		bid = 5133003
		,group = 51330
		,target_type = enemy_default
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2200},{buff, [28001]}]
		,base_hit = 550
		,hit_type = effect_hit
	};
get_effect(5133021) -> 
	#effect_data{
		bid = 5133021
		,group = 51330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5133022) -> 
	#effect_data{
		bid = 5133022
		,group = 51330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5133023) -> 
	#effect_data{
		bid = 5133023
		,group = 51330
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12104]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5133501) -> 
	#effect_data{
		bid = 5133501
		,group = 51335
		,target_type = enemy_default
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1530},{buff, [28001]}]
		,base_hit = 550
		,hit_type = effect_hit
	};
get_effect(5133502) -> 
	#effect_data{
		bid = 5133502
		,group = 51335
		,target_type = enemy_default
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1840},{buff, [28001]}]
		,base_hit = 650
		,hit_type = effect_hit
	};
get_effect(5133503) -> 
	#effect_data{
		bid = 5133503
		,group = 51335
		,target_type = enemy_default
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,2200},{buff, [28001]}]
		,base_hit = 750
		,hit_type = effect_hit
	};
get_effect(5133521) -> 
	#effect_data{
		bid = 5133521
		,group = 51335
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5133522) -> 
	#effect_data{
		bid = 5133522
		,group = 51335
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5133523) -> 
	#effect_data{
		bid = 5133523
		,group = 51335
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12104]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5134001) -> 
	#effect_data{
		bid = 5134001
		,group = 51340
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
get_effect(5134002) -> 
	#effect_data{
		bid = 5134002
		,group = 51340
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
get_effect(5134003) -> 
	#effect_data{
		bid = 5134003
		,group = 51340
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
get_effect(5134011) -> 
	#effect_data{
		bid = 5134011
		,group = 51340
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
get_effect(5134012) -> 
	#effect_data{
		bid = 5134012
		,group = 51340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10162]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5134013) -> 
	#effect_data{
		bid = 5134013
		,group = 51340
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per, '<', 300}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10163]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5135001) -> 
	#effect_data{
		bid = 5135001
		,group = 51350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 400
		,hit_type = effect_hit
	};
get_effect(5135002) -> 
	#effect_data{
		bid = 5135002
		,group = 51350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 500
		,hit_type = effect_hit
	};
get_effect(5135003) -> 
	#effect_data{
		bid = 5135003
		,group = 51350
		,target_type = attack
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [28001]}]
		,base_hit = 600
		,hit_type = effect_hit
	};
get_effect(5140001) -> 
	#effect_data{
		bid = 5140001
		,group = 51400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5141001) -> 
	#effect_data{
		bid = 5141001
		,group = 51410
		,target_type = last_target
		,target_num = 99
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5141002) -> 
	#effect_data{
		bid = 5141002
		,group = 51410
		,target_type = last_target
		,target_num = 99
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], 2}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5141003) -> 
	#effect_data{
		bid = 5141003
		,group = 51410
		,target_type = last_target
		,target_num = 99
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5141011) -> 
	#effect_data{
		bid = 5141011
		,group = 51410
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10230]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5141012) -> 
	#effect_data{
		bid = 5141012
		,group = 51410
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10231]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5141013) -> 
	#effect_data{
		bid = 5141013
		,group = 51410
		,target_type = skill
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10232]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5141022) -> 
	#effect_data{
		bid = 5141022
		,group = 51410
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
get_effect(5141023) -> 
	#effect_data{
		bid = 5141023
		,group = 51410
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
get_effect(5141032) -> 
	#effect_data{
		bid = 5141032
		,group = 51410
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
get_effect(5141033) -> 
	#effect_data{
		bid = 5141033
		,group = 51410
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
get_effect(5143001) -> 
	#effect_data{
		bid = 5143001
		,group = 51430
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19101,11001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5143002) -> 
	#effect_data{
		bid = 5143002
		,group = 51430
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19102,11001]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5143003) -> 
	#effect_data{
		bid = 5143003
		,group = 51430
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [19103,11002]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5144001) -> 
	#effect_data{
		bid = 5144001
		,group = 51440
		,target_type = skill
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1600}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5144002) -> 
	#effect_data{
		bid = 5144002
		,group = 51440
		,target_type = skill
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2000}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5144003) -> 
	#effect_data{
		bid = 5144003
		,group = 51440
		,target_type = skill
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,2400}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5149001) -> 
	#effect_data{
		bid = 5149001
		,group = 51490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5150001) -> 
	#effect_data{
		bid = 5150001
		,group = 51500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5151001) -> 
	#effect_data{
		bid = 5151001
		,group = 51510
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5151002) -> 
	#effect_data{
		bid = 5151002
		,group = 51510
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5151003) -> 
	#effect_data{
		bid = 5151003
		,group = 51510
		,target_type = last_target
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5151011) -> 
	#effect_data{
		bid = 5151011
		,group = 51510
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5151012) -> 
	#effect_data{
		bid = 5151012
		,group = 51510
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5151013) -> 
	#effect_data{
		bid = 5151013
		,group = 51510
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5151021) -> 
	#effect_data{
		bid = 5151021
		,group = 51510
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [19801,19851]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153001) -> 
	#effect_data{
		bid = 5153001
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [5153101,5153111,5153121]}, {3, [5153201,5153211,5153221,5153231,5153801]}, {6, [5153301,5153311,5153321,5153331,5153341,5153801]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153002) -> 
	#effect_data{
		bid = 5153002
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [5153102,5153112,5153122]}, {3, [5153202,5153212,5153222,5153232,5153802]}, {6, [5153302,5153312,5153322,5153332,5153342,5153802]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153003) -> 
	#effect_data{
		bid = 5153003
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [5153103,5153113,5153123]}, {3, [5153203,5153213,5153223,5153233,5153803]}, {6, [5153303,5153313,5153323,5153333,5153343,5153803]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159901) -> 
	#effect_data{
		bid = 5159901
		,group = 51599
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [5153101,5153111,5153121]}, {3, [5153201,5153211,5153221,5153231,5159801]}, {6, [5153301,5153311,5153321,5153331,5153341,5159801]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159902) -> 
	#effect_data{
		bid = 5159902
		,group = 51599
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [5153102,5153112,5153122]}, {3, [5153202,5153212,5153222,5153232,5159802]}, {6, [5153302,5153312,5153322,5153332,5153342,5159802]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159903) -> 
	#effect_data{
		bid = 5159903
		,group = 51599
		,target_type = enemy_default
		,target_num = 1
		,effect_type = cond_effect_id
		,hurt_type = physical
		,effect_param = [{by_buff_num, 152, [{0, [5153103,5153113,5153123]}, {3, [5153203,5153213,5153223,5153233,5159803]}, {6, [5153303,5153313,5153323,5153333,5153343,5159803]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153101) -> 
	#effect_data{
		bid = 5153101
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153102) -> 
	#effect_data{
		bid = 5153102
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153103) -> 
	#effect_data{
		bid = 5153103
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153111) -> 
	#effect_data{
		bid = 5153111
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153112) -> 
	#effect_data{
		bid = 5153112
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153113) -> 
	#effect_data{
		bid = 5153113
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153121) -> 
	#effect_data{
		bid = 5153121
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153122) -> 
	#effect_data{
		bid = 5153122
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153123) -> 
	#effect_data{
		bid = 5153123
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153201) -> 
	#effect_data{
		bid = 5153201
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153202) -> 
	#effect_data{
		bid = 5153202
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153203) -> 
	#effect_data{
		bid = 5153203
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153211) -> 
	#effect_data{
		bid = 5153211
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153212) -> 
	#effect_data{
		bid = 5153212
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153213) -> 
	#effect_data{
		bid = 5153213
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153221) -> 
	#effect_data{
		bid = 5153221
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153222) -> 
	#effect_data{
		bid = 5153222
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153223) -> 
	#effect_data{
		bid = 5153223
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153231) -> 
	#effect_data{
		bid = 5153231
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153232) -> 
	#effect_data{
		bid = 5153232
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153233) -> 
	#effect_data{
		bid = 5153233
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153301) -> 
	#effect_data{
		bid = 5153301
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153302) -> 
	#effect_data{
		bid = 5153302
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153303) -> 
	#effect_data{
		bid = 5153303
		,group = 51530
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153311) -> 
	#effect_data{
		bid = 5153311
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153312) -> 
	#effect_data{
		bid = 5153312
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153313) -> 
	#effect_data{
		bid = 5153313
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153321) -> 
	#effect_data{
		bid = 5153321
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153322) -> 
	#effect_data{
		bid = 5153322
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153323) -> 
	#effect_data{
		bid = 5153323
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153331) -> 
	#effect_data{
		bid = 5153331
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153332) -> 
	#effect_data{
		bid = 5153332
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153333) -> 
	#effect_data{
		bid = 5153333
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153341) -> 
	#effect_data{
		bid = 5153341
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153342) -> 
	#effect_data{
		bid = 5153342
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153343) -> 
	#effect_data{
		bid = 5153343
		,group = 51530
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500},{del_all_group_buff, [152]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153801) -> 
	#effect_data{
		bid = 5153801
		,group = 51530
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 51551},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153802) -> 
	#effect_data{
		bid = 5153802
		,group = 51530
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 51552},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153803) -> 
	#effect_data{
		bid = 5153803
		,group = 51530
		,target_type = enemy_except_skill_target
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 51553},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159801) -> 
	#effect_data{
		bid = 5159801
		,group = 51598
		,target_type = enemy_except_skill_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 51591},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159802) -> 
	#effect_data{
		bid = 5159802
		,group = 51598
		,target_type = enemy_except_skill_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 51592},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159803) -> 
	#effect_data{
		bid = 5159803
		,group = 51598
		,target_type = enemy_except_skill_target
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{skill_id, 51593},{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5155101) -> 
	#effect_data{
		bid = 5155101
		,group = 51551
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1050}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5155201) -> 
	#effect_data{
		bid = 5155201
		,group = 51552
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5155301) -> 
	#effect_data{
		bid = 5155301
		,group = 51553
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159101) -> 
	#effect_data{
		bid = 5159101
		,group = 51591
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159201) -> 
	#effect_data{
		bid = 5159201
		,group = 51592
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1450}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5159301) -> 
	#effect_data{
		bid = 5159301
		,group = 51593
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1700}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153501) -> 
	#effect_data{
		bid = 5153501
		,group = 51530
		,target_type = self
		,target_num = 1
		,effect_type = temporary_add_hit
		,hurt_type = physical
		,effect_param = [{hit_rate, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153601) -> 
	#effect_data{
		bid = 5153601
		,group = 51530
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5153701) -> 
	#effect_data{
		bid = 5153701
		,group = 51530
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [24201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5154001) -> 
	#effect_data{
		bid = 5154001
		,group = 51540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [15201]}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(5154002) -> 
	#effect_data{
		bid = 5154002
		,group = 51540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [15202]}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(5154003) -> 
	#effect_data{
		bid = 5154003
		,group = 51540
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [15203]}]
		,base_hit = 1000
		,extra_param = [[{now_save_target, true}]]
		,hit_type = normal_hit
	};
get_effect(5159001) -> 
	#effect_data{
		bid = 5159001
		,group = 51590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5160001) -> 
	#effect_data{
		bid = 5160001
		,group = 51600
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5161001) -> 
	#effect_data{
		bid = 5161001
		,group = 51610
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 720}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5161002) -> 
	#effect_data{
		bid = 5161002
		,group = 51610
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 860},{enhance_by_buff_style, {[2,3] , 30, 1}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5161003) -> 
	#effect_data{
		bid = 5161003
		,group = 51610
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1040},{enhance_by_buff_style, {[2,3] , 50, 1}}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5161011) -> 
	#effect_data{
		bid = 5161011
		,group = 51610
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5161012) -> 
	#effect_data{
		bid = 5161012
		,group = 51610
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5161013) -> 
	#effect_data{
		bid = 5161013
		,group = 51610
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5163001) -> 
	#effect_data{
		bid = 5163001
		,group = 51630
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1610},{target_hp_per, -500}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5163002) -> 
	#effect_data{
		bid = 5163002
		,group = 51630
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1940},{target_hp_per, -600}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5163003) -> 
	#effect_data{
		bid = 5163003
		,group = 51630
		,target_type = enemy_back_row
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,2330},{target_hp_per, -730}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5163011) -> 
	#effect_data{
		bid = 5163011
		,group = 51630
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1610},{target_hp_per, -500}]},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5163012) -> 
	#effect_data{
		bid = 5163012
		,group = 51630
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,1940},{target_hp_per, -600}]},{kill_target, {hp_per, 200},{max_hurt,4000}},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5163013) -> 
	#effect_data{
		bid = 5163013
		,group = 51630
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,[{base,2330},{target_hp_per, -730}]},{kill_target, {hp_per, 300},{max_hurt,4000}},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5164001) -> 
	#effect_data{
		bid = 5164001
		,group = 51640
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5164002) -> 
	#effect_data{
		bid = 5164002
		,group = 51640
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5164003) -> 
	#effect_data{
		bid = 5164003
		,group = 51640
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5164011) -> 
	#effect_data{
		bid = 5164011
		,group = 51640
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 800}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5164012) -> 
	#effect_data{
		bid = 5164012
		,group = 51640
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5164013) -> 
	#effect_data{
		bid = 5164013
		,group = 51640
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 1200}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5169001) -> 
	#effect_data{
		bid = 5169001
		,group = 51690
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5170001) -> 
	#effect_data{
		bid = 5170001
		,group = 51700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5171001) -> 
	#effect_data{
		bid = 5171001
		,group = 51710
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5171021,5171051,5171081],500},{[5171031,5171051,5171061,5171081],300},{[5171041,5171051,5171061,5171071,5171081],200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5171002) -> 
	#effect_data{
		bid = 5171002
		,group = 51710
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5171022,5171052,5171082],500},{[5171032,5171052,5171062,5171082],300},{[5171042,5171052,5171062,5171072,5171082],200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5171003) -> 
	#effect_data{
		bid = 5171003
		,group = 51710
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5171023,5171053,5171083],500},{[5171033,5171053,5171063,5171083],300},{[5171043,5171053,5171063,5171073,5171083],200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5171011) -> 
	#effect_data{
		bid = 5171011
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 150
		,hit_type = effect_hit
	};
get_effect(5171012) -> 
	#effect_data{
		bid = 5171012
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 220
		,hit_type = effect_hit
	};
get_effect(5171013) -> 
	#effect_data{
		bid = 5171013
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 280
		,hit_type = effect_hit
	};
get_effect(5171021) -> 
	#effect_data{
		bid = 5171021
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 150
		,hit_type = effect_hit
	};
get_effect(5171022) -> 
	#effect_data{
		bid = 5171022
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 220
		,hit_type = effect_hit
	};
get_effect(5171023) -> 
	#effect_data{
		bid = 5171023
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 280
		,hit_type = effect_hit
	};
get_effect(5171031) -> 
	#effect_data{
		bid = 5171031
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 150
		,hit_type = effect_hit
	};
get_effect(5171032) -> 
	#effect_data{
		bid = 5171032
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 220
		,hit_type = effect_hit
	};
get_effect(5171033) -> 
	#effect_data{
		bid = 5171033
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 280
		,hit_type = effect_hit
	};
get_effect(5171041) -> 
	#effect_data{
		bid = 5171041
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 150
		,hit_type = effect_hit
	};
get_effect(5171042) -> 
	#effect_data{
		bid = 5171042
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 220
		,hit_type = effect_hit
	};
get_effect(5171043) -> 
	#effect_data{
		bid = 5171043
		,group = 51710
		,target_type = skill
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 280
		,hit_type = effect_hit
	};
get_effect(5171051) -> 
	#effect_data{
		bid = 5171051
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 133
		,hit_type = effect_hit
	};
get_effect(5171052) -> 
	#effect_data{
		bid = 5171052
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 196
		,hit_type = effect_hit
	};
get_effect(5171053) -> 
	#effect_data{
		bid = 5171053
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 250
		,hit_type = effect_hit
	};
get_effect(5171061) -> 
	#effect_data{
		bid = 5171061
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 107
		,hit_type = effect_hit
	};
get_effect(5171062) -> 
	#effect_data{
		bid = 5171062
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 157
		,hit_type = effect_hit
	};
get_effect(5171063) -> 
	#effect_data{
		bid = 5171063
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 200
		,hit_type = effect_hit
	};
get_effect(5171071) -> 
	#effect_data{
		bid = 5171071
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 80
		,hit_type = effect_hit
	};
get_effect(5171072) -> 
	#effect_data{
		bid = 5171072
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 117
		,hit_type = effect_hit
	};
get_effect(5171073) -> 
	#effect_data{
		bid = 5171073
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 150
		,hit_type = effect_hit
	};
get_effect(5171081) -> 
	#effect_data{
		bid = 5171081
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,740},{buff, [28601]}]
		,base_hit = 53
		,hit_type = effect_hit
	};
get_effect(5171082) -> 
	#effect_data{
		bid = 5171082
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,890},{buff, [28601]}]
		,base_hit = 78
		,hit_type = effect_hit
	};
get_effect(5171083) -> 
	#effect_data{
		bid = 5171083
		,group = 51710
		,target_type = not_selected
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1080},{buff, [28601]}]
		,base_hit = 100
		,hit_type = effect_hit
	};
get_effect(5173001) -> 
	#effect_data{
		bid = 5173001
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5173011,5173031],1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173002) -> 
	#effect_data{
		bid = 5173002
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5173012,5173032],800},{[5173022,5173032],200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173003) -> 
	#effect_data{
		bid = 5173003
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5173013,5173033],700},{[5173023,5173033],300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173011) -> 
	#effect_data{
		bid = 5173011
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173012) -> 
	#effect_data{
		bid = 5173012
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173013) -> 
	#effect_data{
		bid = 5173013
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173021) -> 
	#effect_data{
		bid = 5173021
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1352}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173022) -> 
	#effect_data{
		bid = 5173022
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1625}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173023) -> 
	#effect_data{
		bid = 5173023
		,group = 51730
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1950}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173031) -> 
	#effect_data{
		bid = 5173031
		,group = 51730
		,target_type = buff_can_fetch
		,target_num = 3
		,effect_type = fetch_buff
		,hurt_type = spells
		,effect_param = [{num,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173032) -> 
	#effect_data{
		bid = 5173032
		,group = 51730
		,target_type = buff_can_fetch
		,target_num = 3
		,effect_type = fetch_buff
		,hurt_type = spells
		,effect_param = [{num,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173033) -> 
	#effect_data{
		bid = 5173033
		,group = 51730
		,target_type = buff_can_fetch
		,target_num = 3
		,effect_type = fetch_buff
		,hurt_type = spells
		,effect_param = [{num,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173501) -> 
	#effect_data{
		bid = 5173501
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5173521,5173531],1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173502) -> 
	#effect_data{
		bid = 5173502
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5173522,5173532],1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173503) -> 
	#effect_data{
		bid = 5173503
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5173523,5173533],1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173511) -> 
	#effect_data{
		bid = 5173511
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1040}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173512) -> 
	#effect_data{
		bid = 5173512
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1250}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173513) -> 
	#effect_data{
		bid = 5173513
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173521) -> 
	#effect_data{
		bid = 5173521
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1552}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173522) -> 
	#effect_data{
		bid = 5173522
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1825}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173523) -> 
	#effect_data{
		bid = 5173523
		,group = 51735
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173531) -> 
	#effect_data{
		bid = 5173531
		,group = 51735
		,target_type = buff_can_fetch
		,target_num = 3
		,effect_type = fetch_buff
		,hurt_type = spells
		,effect_param = [{num,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173532) -> 
	#effect_data{
		bid = 5173532
		,group = 51735
		,target_type = buff_can_fetch
		,target_num = 3
		,effect_type = fetch_buff
		,hurt_type = spells
		,effect_param = [{num,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5173533) -> 
	#effect_data{
		bid = 5173533
		,group = 51735
		,target_type = buff_can_fetch
		,target_num = 3
		,effect_type = fetch_buff
		,hurt_type = spells
		,effect_param = [{num,1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174001) -> 
	#effect_data{
		bid = 5174001
		,group = 51710
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5174011],500},{[5174021],500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174002) -> 
	#effect_data{
		bid = 5174002
		,group = 51710
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5174012],500},{[5174022],500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174003) -> 
	#effect_data{
		bid = 5174003
		,group = 51710
		,target_type = self
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5174013],500},{[5174023],500}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174011) -> 
	#effect_data{
		bid = 5174011
		,group = 51740
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {camp_alive_enemy_max_val, speed, '>='}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11401]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174012) -> 
	#effect_data{
		bid = 5174012
		,group = 51740
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {camp_alive_enemy_max_val, speed, '>='}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11402]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174013) -> 
	#effect_data{
		bid = 5174013
		,group = 51740
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {camp_alive_enemy_max_val, speed, '>='}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11403]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174021) -> 
	#effect_data{
		bid = 5174021
		,group = 51740
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {camp_alive_enemy_max_val, speed, '<'}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10721]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174022) -> 
	#effect_data{
		bid = 5174022
		,group = 51740
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {camp_alive_enemy_max_val, speed, '<'}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10722]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5174023) -> 
	#effect_data{
		bid = 5174023
		,group = 51740
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {camp_alive_enemy_max_val, speed, '<'}
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10723]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5179001) -> 
	#effect_data{
		bid = 5179001
		,group = 51790
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5180001) -> 
	#effect_data{
		bid = 5180001
		,group = 51800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5181001) -> 
	#effect_data{
		bid = 5181001
		,group = 51810
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [24802]}]
		,base_hit = 600
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = effect_hit
	};
get_effect(5181002) -> 
	#effect_data{
		bid = 5181002
		,group = 51810
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [24802]}]
		,base_hit = 700
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = effect_hit
	};
get_effect(5181003) -> 
	#effect_data{
		bid = 5181003
		,group = 51810
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1000},{buff, [24802]}]
		,base_hit = 800
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = effect_hit
	};
get_effect(5181011) -> 
	#effect_data{
		bid = 5181011
		,group = 51810
		,target_type = ally_minimal_hp
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10230]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5181012) -> 
	#effect_data{
		bid = 5181012
		,group = 51810
		,target_type = ally_minimal_hp
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10231]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5181013) -> 
	#effect_data{
		bid = 5181013
		,group = 51810
		,target_type = ally_minimal_hp
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10232]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5181021) -> 
	#effect_data{
		bid = 5181021
		,group = 51810
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12502]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5181022) -> 
	#effect_data{
		bid = 5181022
		,group = 51810
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12502]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5181023) -> 
	#effect_data{
		bid = 5181023
		,group = 51810
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12502]}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5183001) -> 
	#effect_data{
		bid = 5183001
		,group = 51830
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 900},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5183002) -> 
	#effect_data{
		bid = 5183002
		,group = 51830
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1080},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5183003) -> 
	#effect_data{
		bid = 5183003
		,group = 51830
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1300},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5183011) -> 
	#effect_data{
		bid = 5183011
		,group = 51830
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5183012) -> 
	#effect_data{
		bid = 5183012
		,group = 51830
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11501,16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5183013) -> 
	#effect_data{
		bid = 5183013
		,group = 51830
		,target_type = last_target
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11502,16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5184001) -> 
	#effect_data{
		bid = 5184001
		,group = 51840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 770}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5184002) -> 
	#effect_data{
		bid = 5184002
		,group = 51840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 920}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5184003) -> 
	#effect_data{
		bid = 5184003
		,group = 51840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 1100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5184011) -> 
	#effect_data{
		bid = 5184011
		,group = 51840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11711]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5184012) -> 
	#effect_data{
		bid = 5184012
		,group = 51840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11711]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(5184013) -> 
	#effect_data{
		bid = 5184013
		,group = 51840
		,target_type = ally_minimal_hp
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [11711]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5189001) -> 
	#effect_data{
		bid = 5189001
		,group = 51890
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5190001) -> 
	#effect_data{
		bid = 5190001
		,group = 51900
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191001) -> 
	#effect_data{
		bid = 5191001
		,group = 51910
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1370}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191002) -> 
	#effect_data{
		bid = 5191002
		,group = 51910
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1650}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191003) -> 
	#effect_data{
		bid = 5191003
		,group = 51910
		,target_type = skill
		,target_num = 2
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191011) -> 
	#effect_data{
		bid = 5191011
		,group = 51910
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191012) -> 
	#effect_data{
		bid = 5191012
		,group = 51910
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191013) -> 
	#effect_data{
		bid = 5191013
		,group = 51910
		,target_type = last_target
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191021) -> 
	#effect_data{
		bid = 5191021
		,group = 51910
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191022) -> 
	#effect_data{
		bid = 5191022
		,group = 51910
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191023) -> 
	#effect_data{
		bid = 5191023
		,group = 51910
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5193011) -> 
	#effect_data{
		bid = 5193011
		,group = 51930
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,5210},{hurt_by_target_num,true},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5193012) -> 
	#effect_data{
		bid = 5193012
		,group = 51930
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,6260},{hurt_by_target_num,true},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5193013) -> 
	#effect_data{
		bid = 5193013
		,group = 51930
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,7510},{hurt_by_target_num,true},{max_hurt,4000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5193021) -> 
	#effect_data{
		bid = 5193021
		,group = 51930
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [25001]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(5193022) -> 
	#effect_data{
		bid = 5193022
		,group = 51930
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [25001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5193023) -> 
	#effect_data{
		bid = 5193023
		,group = 51930
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [25001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5194011) -> 
	#effect_data{
		bid = 5194011
		,group = 51940
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10531,10131]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194012) -> 
	#effect_data{
		bid = 5194012
		,group = 51940
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10532,10132]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194013) -> 
	#effect_data{
		bid = 5194013
		,group = 51940
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10533,10133]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194021) -> 
	#effect_data{
		bid = 5194021
		,group = 51940
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,4,[{1,[10131]},{2,[10131,10131]},{3,[10131,10131,10131]},{4,[10131,10131,10131,10131]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194022) -> 
	#effect_data{
		bid = 5194022
		,group = 51940
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,4,[{1,[10132]},{2,[10132,10132]},{3,[10132,10132,10132]},{4,[10132,10132,10132,10132]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194023) -> 
	#effect_data{
		bid = 5194023
		,group = 51940
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,4,[{1,[10133]},{2,[10133,10133]},{3,[10133,10133,10133]},{4,[10133,10133,10133,10133]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194031) -> 
	#effect_data{
		bid = 5194031
		,group = 51940
		,target_type = ally_except_self
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type, [{4, [10171]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194032) -> 
	#effect_data{
		bid = 5194032
		,group = 51940
		,target_type = ally_except_self
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type, [{4, [10172]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5194033) -> 
	#effect_data{
		bid = 5194033
		,group = 51940
		,target_type = ally_except_self
		,target_num = 5
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type, [{4, [10173]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191501) -> 
	#effect_data{
		bid = 5191501
		,group = 51915
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1670}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191502) -> 
	#effect_data{
		bid = 5191502
		,group = 51915
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1950}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191503) -> 
	#effect_data{
		bid = 5191503
		,group = 51915
		,target_type = skill
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 2280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191511) -> 
	#effect_data{
		bid = 5191511
		,group = 51915
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191512) -> 
	#effect_data{
		bid = 5191512
		,group = 51915
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191513) -> 
	#effect_data{
		bid = 5191513
		,group = 51915
		,target_type = last_target
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191521) -> 
	#effect_data{
		bid = 5191521
		,group = 51915
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191522) -> 
	#effect_data{
		bid = 5191522
		,group = 51915
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5191523) -> 
	#effect_data{
		bid = 5191523
		,group = 51915
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [13101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5200001) -> 
	#effect_data{
		bid = 5200001
		,group = 52000
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5201011) -> 
	#effect_data{
		bid = 5201011
		,group = 52010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,250},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5201012) -> 
	#effect_data{
		bid = 5201012
		,group = 52010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,320},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5201013) -> 
	#effect_data{
		bid = 5201013
		,group = 52010
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,380},{buff, [21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5201021) -> 
	#effect_data{
		bid = 5201021
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,250},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5201022) -> 
	#effect_data{
		bid = 5201022
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,320},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5201023) -> 
	#effect_data{
		bid = 5201023
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,380},{buff, [21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5201031) -> 
	#effect_data{
		bid = 5201031
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,250},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5201032) -> 
	#effect_data{
		bid = 5201032
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,320},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5201033) -> 
	#effect_data{
		bid = 5201033
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,380},{buff, [21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5201041) -> 
	#effect_data{
		bid = 5201041
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,250},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5201042) -> 
	#effect_data{
		bid = 5201042
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,320},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5201043) -> 
	#effect_data{
		bid = 5201043
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,380},{buff, [21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5201051) -> 
	#effect_data{
		bid = 5201051
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,500},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5201052) -> 
	#effect_data{
		bid = 5201052
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,630},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5201053) -> 
	#effect_data{
		bid = 5201053
		,group = 52010
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,790},{buff, [21001]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5201063) -> 
	#effect_data{
		bid = 5201063
		,group = 52010
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {career_type, 5}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5203001) -> 
	#effect_data{
		bid = 5203001
		,group = 52030
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',600}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(5203002) -> 
	#effect_data{
		bid = 5203002
		,group = 52030
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',600}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(5203003) -> 
	#effect_data{
		bid = 5203003
		,group = 52030
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',600}
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99}]
		,hit_type = normal_hit
	};
get_effect(5203011) -> 
	#effect_data{
		bid = 5203011
		,group = 52030
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',600}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16401,19802]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(5203012) -> 
	#effect_data{
		bid = 5203012
		,group = 52030
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',600}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16402,19802]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(5203013) -> 
	#effect_data{
		bid = 5203013
		,group = 52030
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',600}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16403,19802]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(5203099) -> 
	#effect_data{
		bid = 5203099
		,group = 52039
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(5204011) -> 
	#effect_data{
		bid = 5204011
		,group = 52040
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_add_hurt, [{atk, 50}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5204012) -> 
	#effect_data{
		bid = 5204012
		,group = 52040
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_add_hurt, [{atk, 100}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5204013) -> 
	#effect_data{
		bid = 5204013
		,group = 52040
		,target_type = ally_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_add_hurt, [{atk, 150}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5205011) -> 
	#effect_data{
		bid = 5205011
		,group = 52050
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,300},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5205012) -> 
	#effect_data{
		bid = 5205012
		,group = 52050
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,385},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5205013) -> 
	#effect_data{
		bid = 5205013
		,group = 52050
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,468},{buff, [21001]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(5205021) -> 
	#effect_data{
		bid = 5205021
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,300},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5205022) -> 
	#effect_data{
		bid = 5205022
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,385},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5205023) -> 
	#effect_data{
		bid = 5205023
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,468},{buff, [21001]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(5205031) -> 
	#effect_data{
		bid = 5205031
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,300},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5205032) -> 
	#effect_data{
		bid = 5205032
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,385},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5205033) -> 
	#effect_data{
		bid = 5205033
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,468},{buff, [21001]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(5205041) -> 
	#effect_data{
		bid = 5205041
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,300},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5205042) -> 
	#effect_data{
		bid = 5205042
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,385},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5205043) -> 
	#effect_data{
		bid = 5205043
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,468},{buff, [21001]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(5205051) -> 
	#effect_data{
		bid = 5205051
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,600},{buff, [21001]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5205052) -> 
	#effect_data{
		bid = 5205052
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,770},{buff, [21001]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5205053) -> 
	#effect_data{
		bid = 5205053
		,group = 52050
		,target_type = last_target
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,938},{buff, [21001]}]
		,base_hit = 360
		,hit_type = normal_hit
	};
get_effect(5209001) -> 
	#effect_data{
		bid = 5209001
		,group = 52090
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5210001) -> 
	#effect_data{
		bid = 5210001
		,group = 52100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5218001) -> 
	#effect_data{
		bid = 5218001
		,group = 52180
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5211001) -> 
	#effect_data{
		bid = 5211001
		,group = 52110
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2140}], 3210}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 200
		,hit_type = normal_hit
	};
get_effect(5211002) -> 
	#effect_data{
		bid = 5211002
		,group = 52110
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2560}], 3840}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5211003) -> 
	#effect_data{
		bid = 5211003
		,group = 52110
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 3000}], 4500}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5213001) -> 
	#effect_data{
		bid = 5213001
		,group = 52130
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
get_effect(5213002) -> 
	#effect_data{
		bid = 5213002
		,group = 52130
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
get_effect(5213003) -> 
	#effect_data{
		bid = 5213003
		,group = 52130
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
get_effect(5213011) -> 
	#effect_data{
		bid = 5213011
		,group = 52130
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
get_effect(5213012) -> 
	#effect_data{
		bid = 5213012
		,group = 52130
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16502,19803]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(5213013) -> 
	#effect_data{
		bid = 5213013
		,group = 52130
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16503,19803]}]
		,base_hit = 1000
		,extra_param = [{skill_cd,99},{make_eff_play, 1}]
		,hit_type = normal_hit
	};
get_effect(5213021) -> 
	#effect_data{
		bid = 5213021
		,group = 52130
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
get_effect(5213022) -> 
	#effect_data{
		bid = 5213022
		,group = 52130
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
get_effect(5213023) -> 
	#effect_data{
		bid = 5213023
		,group = 52130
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
get_effect(5213031) -> 
	#effect_data{
		bid = 5213031
		,group = 52130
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
get_effect(5213041) -> 
	#effect_data{
		bid = 5213041
		,group = 52130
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
get_effect(5213042) -> 
	#effect_data{
		bid = 5213042
		,group = 52130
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
get_effect(5213043) -> 
	#effect_data{
		bid = 5213043
		,group = 52130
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
get_effect(5213099) -> 
	#effect_data{
		bid = 5213099
		,group = 52139
		,target_type = self
		,target_num = 1
		,hit_type = normal_hit
	};
get_effect(5214001) -> 
	#effect_data{
		bid = 5214001
		,group = 52140
		,target_type = attack
		,target_num = 5
		,effect_type = convert_buff
		,hurt_type = physical
		,effect_param = [{convert_info, [1], {1,1}, 21401}]
		,base_hit = 500
		,hit_type = normal_hit
		,effect_desc = ?T("诅咒转化")
	};
get_effect(5214002) -> 
	#effect_data{
		bid = 5214002
		,group = 52140
		,target_type = attack
		,target_num = 5
		,effect_type = convert_buff
		,hurt_type = physical
		,effect_param = [{convert_info, [1], {1,1}, 21401}]
		,base_hit = 500
		,hit_type = normal_hit
		,effect_desc = ?T("诅咒转化")
	};
get_effect(5214003) -> 
	#effect_data{
		bid = 5214003
		,group = 52140
		,target_type = attack
		,target_num = 5
		,effect_type = convert_buff
		,hurt_type = physical
		,effect_param = [{convert_info, [1], {1,1}, 21401}]
		,base_hit = 700
		,hit_type = normal_hit
		,effect_desc = ?T("诅咒转化")
	};
get_effect(5214011) -> 
	#effect_data{
		bid = 5214011
		,group = 52140
		,target_type = attack
		,target_num = 5
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{by_buff_group_num, 1, [214], [{dam, 10}],[{max_buff_num, 2}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5214012) -> 
	#effect_data{
		bid = 5214012
		,group = 52140
		,target_type = attack
		,target_num = 5
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{by_buff_group_num, 1, [214], [{dam, 30}],[{max_buff_num, 5}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5214013) -> 
	#effect_data{
		bid = 5214013
		,group = 52140
		,target_type = attack
		,target_num = 5
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{by_buff_group_num, 1, [214], [{dam, 50}],[{max_buff_num, 5}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5215001) -> 
	#effect_data{
		bid = 5215001
		,group = 52150
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2140}], 3210}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5215002) -> 
	#effect_data{
		bid = 5215002
		,group = 52150
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 2560}], 3840}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5215003) -> 
	#effect_data{
		bid = 5215003
		,group = 52150
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, {by_target_num, [{1, 3000}], 4500}},{hurt_by_target_num,true},{buff, [21401]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5219001) -> 
	#effect_data{
		bid = 5219001
		,group = 52100
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5220001) -> 
	#effect_data{
		bid = 5220001
		,group = 52200
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5228001) -> 
	#effect_data{
		bid = 5228001
		,group = 52280
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}, {buff, [20101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5221001) -> 
	#effect_data{
		bid = 5221001
		,group = 52210
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5221002) -> 
	#effect_data{
		bid = 5221002
		,group = 52210
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5221003) -> 
	#effect_data{
		bid = 5221003
		,group = 52210
		,target_type = skill
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5221012) -> 
	#effect_data{
		bid = 5221012
		,group = 52210
		,target_type = skill
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_by_camp_type, [{3, [11822]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5221013) -> 
	#effect_data{
		bid = 5221013
		,group = 52210
		,target_type = skill
		,target_num = 4
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff_by_camp_type, [{3, [11822]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5221021) -> 
	#effect_data{
		bid = 5221021
		,group = 52210
		,target_type = skill
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5223001) -> 
	#effect_data{
		bid = 5223001
		,group = 52230
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 940}, {buff, [20101]}]
		,base_hit = 500
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5223002) -> 
	#effect_data{
		bid = 5223002
		,group = 52230
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1120}, {buff, [20101]}]
		,base_hit = 600
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5223003) -> 
	#effect_data{
		bid = 5223003
		,group = 52230
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1350}, {buff, [20101]}]
		,base_hit = 700
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5223012) -> 
	#effect_data{
		bid = 5223012
		,group = 52230
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 1060}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5223013) -> 
	#effect_data{
		bid = 5223013
		,group = 52230
		,target_type = ally_minimal_hp
		,target_num = 2
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{per, 1280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5221101) -> 
	#effect_data{
		bid = 5221101
		,group = 52211
		,target_type = self
		,target_num = 1
		,effect_type = revive
		,hurt_type = physical
		,effect_param = [{target_hp_max, 250}, {remove_buff, [16601]}]
		,base_hit = 1000
		,extra_param = [{base_hit_by_round_skill,[{2,0},{3,0},{4,0},{5,0}]}]
		,hit_type = normal_hit
	};
get_effect(5221201) -> 
	#effect_data{
		bid = 5221201
		,group = 52212
		,target_type = self
		,target_num = 1
		,condition = self_state
		,condition_param = {hp_per,'<',400}
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 400}, {remove_buff, [16601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5224001) -> 
	#effect_data{
		bid = 5224001
		,group = 52240
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 52280}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5224002) -> 
	#effect_data{
		bid = 5224002
		,group = 52240
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 52280}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5224003) -> 
	#effect_data{
		bid = 5224003
		,group = 52240
		,target_type = attack
		,target_num = 1
		,condition = compare_attr
		,condition_param = {speed, '>'}
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 52280}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5229001) -> 
	#effect_data{
		bid = 5229001
		,group = 52290
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5230001) -> 
	#effect_data{
		bid = 5230001
		,group = 52300
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231001) -> 
	#effect_data{
		bid = 5231001
		,group = 52310
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 140},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231002) -> 
	#effect_data{
		bid = 5231002
		,group = 52310
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 170},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231003) -> 
	#effect_data{
		bid = 5231003
		,group = 52310
		,target_type = self
		,target_num = 1
		,effect_type = add_hp
		,hurt_type = physical
		,effect_param = [{target_hp_max, 200},{over_hp_to_shield,true}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231011) -> 
	#effect_data{
		bid = 5231011
		,group = 52310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231012) -> 
	#effect_data{
		bid = 5231012
		,group = 52310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231013) -> 
	#effect_data{
		bid = 5231013
		,group = 52310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [16301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231021) -> 
	#effect_data{
		bid = 5231021
		,group = 52310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11511]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231022) -> 
	#effect_data{
		bid = 5231022
		,group = 52310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11512]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231023) -> 
	#effect_data{
		bid = 5231023
		,group = 52310
		,target_type = last_target
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [11513]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231031) -> 
	#effect_data{
		bid = 5231031
		,group = 52310
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231032) -> 
	#effect_data{
		bid = 5231032
		,group = 52310
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5231033) -> 
	#effect_data{
		bid = 5231033
		,group = 52310
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2,3], all}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5232001) -> 
	#effect_data{
		bid = 5232001
		,group = 52320
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 50},{res, 10}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5232002) -> 
	#effect_data{
		bid = 5232002
		,group = 52320
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 40},{res, 10}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5232003) -> 
	#effect_data{
		bid = 5232003
		,group = 52320
		,target_type = self
		,target_num = 1
		,effect_type = dynamic_add_attr
		,hurt_type = physical
		,effect_param = [{hp_per, 30},{res, 10}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5233001) -> 
	#effect_data{
		bid = 5233001
		,group = 52330
		,target_type = enemy_1_2_row
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr2,[{hp_max, 140}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5233002) -> 
	#effect_data{
		bid = 5233002
		,group = 52330
		,target_type = enemy_1_2_row
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr2,[{hp_max, 170}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5233003) -> 
	#effect_data{
		bid = 5233003
		,group = 52330
		,target_type = enemy_1_2_row
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{real_attr2,[{hp_max, 200}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5233011) -> 
	#effect_data{
		bid = 5233011
		,group = 52330
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21011]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5233012) -> 
	#effect_data{
		bid = 5233012
		,group = 52330
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21011]}]
		,base_hit = 550
		,hit_type = normal_hit
	};
get_effect(5233013) -> 
	#effect_data{
		bid = 5233013
		,group = 52330
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [21011]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(5233021) -> 
	#effect_data{
		bid = 5233021
		,group = 52330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29301]}]
		,base_hit = 0
		,hit_type = normal_hit
	};
get_effect(5233022) -> 
	#effect_data{
		bid = 5233022
		,group = 52330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29301]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5233023) -> 
	#effect_data{
		bid = 5233023
		,group = 52330
		,target_type = enemy_default
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [29302]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5234001) -> 
	#effect_data{
		bid = 5234001
		,group = 52340
		,target_type = enemy_back_row_acc_with_hp_per_exit_self
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12851]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5234002) -> 
	#effect_data{
		bid = 5234002
		,group = 52340
		,target_type = enemy_back_row_acc_with_hp_per_exit_self
		,target_num = 1
		,condition = target_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12851,10808]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5234003) -> 
	#effect_data{
		bid = 5234003
		,group = 52340
		,target_type = enemy_back_row_acc_with_hp_per_exit_self
		,target_num = 2
		,condition = target_state
		,condition_param = {hp_per,'<',500}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [12852,10809]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5239001) -> 
	#effect_data{
		bid = 5239001
		,group = 52390
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5240001) -> 
	#effect_data{
		bid = 5240001
		,group = 52400
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241001) -> 
	#effect_data{
		bid = 5241001
		,group = 52410
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 680}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241002) -> 
	#effect_data{
		bid = 5241002
		,group = 52410
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 820}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241003) -> 
	#effect_data{
		bid = 5241003
		,group = 52410
		,target_type = ally_and_random
		,target_num = 99
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per, 980}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241101) -> 
	#effect_data{
		bid = 5241101
		,group = 52410
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10200]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241102) -> 
	#effect_data{
		bid = 5241102
		,group = 52410
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241103) -> 
	#effect_data{
		bid = 5241103
		,group = 52410
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241201) -> 
	#effect_data{
		bid = 5241201
		,group = 52410
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,5,[{0,[10405]},{1,[10406]},{2,[10407]},{3,[10408]},{4,[10409]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241202) -> 
	#effect_data{
		bid = 5241202
		,group = 52410
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,5,[{0,[10405]},{1,[10406]},{2,[10407]},{3,[10408]},{4,[10409]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5241203) -> 
	#effect_data{
		bid = 5241203
		,group = 52410
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff_by_camp_type,5,[{0,[10405]},{1,[10406]},{2,[10407]},{3,[10408]},{4,[10409]}]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243001) -> 
	#effect_data{
		bid = 5243001
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5243101,5243106], 300},{[5243201,5243206], 300}, {[5243301,5243306], 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243002) -> 
	#effect_data{
		bid = 5243002
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5243102,5243107], 300},{[5243202,5243207], 300}, {[5243302,5243307], 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243003) -> 
	#effect_data{
		bid = 5243003
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = change_effect_id
		,hurt_type = spells
		,effect_param = [{[5243103,5243108], 300},{[5243203,5243208], 300}, {[5243303,5243308], 400}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243101) -> 
	#effect_data{
		bid = 5243101
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243102) -> 
	#effect_data{
		bid = 5243102
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243103) -> 
	#effect_data{
		bid = 5243103
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243106) -> 
	#effect_data{
		bid = 5243106
		,group = 52430
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243107) -> 
	#effect_data{
		bid = 5243107
		,group = 52430
		,target_type = enemy_2_3_row_acc
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23202]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243108) -> 
	#effect_data{
		bid = 5243108
		,group = 52430
		,target_type = enemy_2_3_row_acc
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23203]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243201) -> 
	#effect_data{
		bid = 5243201
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243202) -> 
	#effect_data{
		bid = 5243202
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243203) -> 
	#effect_data{
		bid = 5243203
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243206) -> 
	#effect_data{
		bid = 5243206
		,group = 52430
		,target_type = enemy_default
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243207) -> 
	#effect_data{
		bid = 5243207
		,group = 52430
		,target_type = enemy_default
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243208) -> 
	#effect_data{
		bid = 5243208
		,group = 52430
		,target_type = enemy_default
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21890]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243301) -> 
	#effect_data{
		bid = 5243301
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243302) -> 
	#effect_data{
		bid = 5243302
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243303) -> 
	#effect_data{
		bid = 5243303
		,group = 52430
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5243306) -> 
	#effect_data{
		bid = 5243306
		,group = 52430
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22102]}]
		,base_hit = 450
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5243307) -> 
	#effect_data{
		bid = 5243307
		,group = 52430
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22103]}]
		,base_hit = 550
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5243308) -> 
	#effect_data{
		bid = 5243308
		,group = 52430
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [22104]}]
		,base_hit = 700
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5244001) -> 
	#effect_data{
		bid = 5244001
		,group = 52440
		,target_type = ally_and_random
		,target_num = 3
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5244002) -> 
	#effect_data{
		bid = 5244002
		,group = 52440
		,target_type = ally_and_random
		,target_num = 4
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{[2], 1}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5244003) -> 
	#effect_data{
		bid = 5244003
		,group = 52440
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = reduce_buff
		,hurt_type = spells
		,effect_param = [{impute_buff_style, 1, [2]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5244101) -> 
	#effect_data{
		bid = 5244101
		,group = 52440
		,target_type = enemy_back_row_acc_with_no_immune
		,target_num = 1
		,effect_type = add_impute_buff
		,hurt_type = spells
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5244102) -> 
	#effect_data{
		bid = 5244102
		,group = 52440
		,target_type = enemy_back_row_acc_with_no_immune
		,target_num = 1
		,effect_type = add_impute_buff
		,hurt_type = spells
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5244103) -> 
	#effect_data{
		bid = 5244103
		,group = 52440
		,target_type = enemy_back_row_acc_with_no_immune
		,target_num = 1
		,effect_type = add_impute_buff
		,hurt_type = spells
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5249001) -> 
	#effect_data{
		bid = 5249001
		,group = 52490
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5250001) -> 
	#effect_data{
		bid = 5250001
		,group = 52500
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5258001) -> 
	#effect_data{
		bid = 5258001
		,group = 52580
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5251001) -> 
	#effect_data{
		bid = 5251001
		,group = 52510
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,900},{buff, [22102]}]
		,base_hit = 300
		,hit_type = normal_hit
	};
get_effect(5251002) -> 
	#effect_data{
		bid = 5251002
		,group = 52510
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1100},{buff, [22103]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5251003) -> 
	#effect_data{
		bid = 5251003
		,group = 52510
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,1350},{buff, [22104]}]
		,base_hit = 700
		,hit_type = normal_hit
	};
get_effect(5253001) -> 
	#effect_data{
		bid = 5253001
		,group = 52530
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [20201]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5253002) -> 
	#effect_data{
		bid = 5253002
		,group = 52530
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [20201]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5253003) -> 
	#effect_data{
		bid = 5253003
		,group = 52530
		,target_type = attack
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [20201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5254001) -> 
	#effect_data{
		bid = 5254001
		,group = 52540
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20201]}]
		,base_hit = 400
		,hit_type = normal_hit
	};
get_effect(5254002) -> 
	#effect_data{
		bid = 5254002
		,group = 52540
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20201]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5254003) -> 
	#effect_data{
		bid = 5254003
		,group = 52540
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 1}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5254013) -> 
	#effect_data{
		bid = 5254013
		,group = 52540
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 2}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5254023) -> 
	#effect_data{
		bid = 5254023
		,group = 52540
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 3}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5254033) -> 
	#effect_data{
		bid = 5254033
		,group = 52540
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 4}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20201]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5254043) -> 
	#effect_data{
		bid = 5254043
		,group = 52540
		,target_type = enemy_and_random
		,target_num = 1
		,condition = target_state
		,condition_param = {career_type, 5}
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[20201]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5259001) -> 
	#effect_data{
		bid = 5259001
		,group = 52590
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5260001) -> 
	#effect_data{
		bid = 5260001
		,group = 52600
		,target_type = enemy_default_by_revanche_buff
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,extra_param = [{combat_target_by_buff_group, 294}]
		,hit_type = normal_hit
	};
get_effect(5261001) -> 
	#effect_data{
		bid = 5261001
		,group = 52610
		,target_type = enemy_2_3_row_acc_by_revanche_buff
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1210}]
		,base_hit = 1000
		,extra_param = [{combat_target_by_buff_group, 294}]
		,hit_type = normal_hit
	};
get_effect(5261002) -> 
	#effect_data{
		bid = 5261002
		,group = 52610
		,target_type = enemy_2_3_row_acc_by_revanche_buff
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1460}]
		,base_hit = 1000
		,extra_param = [{combat_target_by_buff_group, 294}]
		,hit_type = normal_hit
	};
get_effect(5261003) -> 
	#effect_data{
		bid = 5261003
		,group = 52610
		,target_type = enemy_2_3_row_acc_by_revanche_buff
		,target_num = 2
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1710}]
		,base_hit = 1000
		,extra_param = [{combat_target_by_buff_group, 294}]
		,hit_type = normal_hit
	};
get_effect(5261011) -> 
	#effect_data{
		bid = 5261011
		,group = 52610
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,150}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5261012) -> 
	#effect_data{
		bid = 5261012
		,group = 52610
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,200}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5261013) -> 
	#effect_data{
		bid = 5261013
		,group = 52610
		,target_type = self
		,target_num = 1
		,effect_type = absort_hp
		,hurt_type = physical
		,effect_param = [{hurt,300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5262002) -> 
	#effect_data{
		bid = 5262002
		,group = 52620
		,target_type = attack
		,target_num = 1
		,condition = when_temp_be_hurt_more_than
		,condition_param = 300
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{res, 0}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5262003) -> 
	#effect_data{
		bid = 5262003
		,group = 52620
		,target_type = attack
		,target_num = 1
		,condition = when_temp_be_hurt_more_than
		,condition_param = 300
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{temp_be_hurt, 800}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5262012) -> 
	#effect_data{
		bid = 5262012
		,group = 52620
		,target_type = attack
		,target_num = 1
		,condition = when_temp_be_hurt_more_than
		,condition_param = 300
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29401]}]
		,base_hit = 1000
		,extra_param = [{make_eff_play, merge}]
		,hit_type = normal_hit
	};
get_effect(5262013) -> 
	#effect_data{
		bid = 5262013
		,group = 52620
		,target_type = attack
		,target_num = 1
		,condition = when_temp_be_hurt_more_than
		,condition_param = 300
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff,[29401]}]
		,base_hit = 1000
		,extra_param = [{make_eff_play, merge}]
		,hit_type = normal_hit
	};
get_effect(5263001) -> 
	#effect_data{
		bid = 5263001
		,group = 52630
		,target_type = enemy_minimal_hp_by_revanche_buff
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2470}]
		,base_hit = 1000
		,extra_param = [{combat_target_by_buff_group, 294}]
		,hit_type = normal_hit
	};
get_effect(5263002) -> 
	#effect_data{
		bid = 5263002
		,group = 52630
		,target_type = enemy_minimal_hp_by_revanche_buff
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,2960}]
		,base_hit = 1000
		,extra_param = [{combat_target_by_buff_group, 294}]
		,hit_type = normal_hit
	};
get_effect(5263003) -> 
	#effect_data{
		bid = 5263003
		,group = 52630
		,target_type = enemy_minimal_hp_by_revanche_buff
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per,3740}]
		,base_hit = 1000
		,extra_param = [{combat_target_by_buff_group, 294}]
		,hit_type = normal_hit
	};
get_effect(5263011) -> 
	#effect_data{
		bid = 5263011
		,group = 52630
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, [294,280]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 100}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5263012) -> 
	#effect_data{
		bid = 5263012
		,group = 52630
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, [294]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5263013) -> 
	#effect_data{
		bid = 5263013
		,group = 52630
		,target_type = attack
		,target_num = 99
		,condition = target_state
		,passive_effect = when_hurt
		,condition_param = {buff, [294,280]}
		,effect_type = temporary_add_attr
		,hurt_type = physical
		,effect_param = [{dam, 300}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5263022) -> 
	#effect_data{
		bid = 5263022
		,group = 52630
		,target_type = enemy_and_random_by_revanche_buff
		,target_num = 1
		,passive_effect = after_kill_enemy_back
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 52610},{per,600},{def_dizzy,1},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5263023) -> 
	#effect_data{
		bid = 5263023
		,group = 52630
		,target_type = enemy_and_random_by_revanche_buff
		,target_num = 1
		,passive_effect = after_kill_enemy_back
		,effect_type = use_skill
		,hurt_type = physical
		,effect_param = [{skill_id, 52610},{per,1000},{def_dizzy,1},{eff_play,sub_effect}]
		,base_hit = 1000
		,extra_param = [{all_enemy_die_continue, true}]
		,hit_type = normal_hit
	};
get_effect(5264001) -> 
	#effect_data{
		bid = 5264001
		,group = 52640
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2], all}]
		,base_hit = 400
		,hit_type = normal_hit
		,effect_desc = ?T("自我净化")
	};
get_effect(5264002) -> 
	#effect_data{
		bid = 5264002
		,group = 52640
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2], all}]
		,base_hit = 600
		,hit_type = normal_hit
		,effect_desc = ?T("自我净化")
	};
get_effect(5264003) -> 
	#effect_data{
		bid = 5264003
		,group = 52640
		,target_type = self
		,target_num = 1
		,effect_type = reduce_buff
		,hurt_type = physical
		,effect_param = [{[2], all}]
		,base_hit = 800
		,hit_type = normal_hit
		,effect_desc = ?T("自我净化")
	};
get_effect(5264013) -> 
	#effect_data{
		bid = 5264013
		,group = 52640
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = physical
		,effect_param = [{buff, [10451]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5269001) -> 
	#effect_data{
		bid = 5269001
		,group = 52690
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = physical
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5270001) -> 
	#effect_data{
		bid = 5270001
		,group = 52700
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5271001) -> 
	#effect_data{
		bid = 5271001
		,group = 52710
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1130}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5271002) -> 
	#effect_data{
		bid = 5271002
		,group = 52710
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1350}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5271003) -> 
	#effect_data{
		bid = 5271003
		,group = 52710
		,target_type = enemy_face_col
		,target_num = 3
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1620}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5271011) -> 
	#effect_data{
		bid = 5271011
		,group = 52710
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [29501,22103]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5271012) -> 
	#effect_data{
		bid = 5271012
		,group = 52710
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [29502,22103]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5271013) -> 
	#effect_data{
		bid = 5271013
		,group = 52710
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [29503,22104]}]
		,base_hit = 700
		,extra_param = [{speed_compare_addhit, {'>', 300}}]
		,hit_type = normal_hit
	};
get_effect(5272001) -> 
	#effect_data{
		bid = 5272001
		,group = 52720
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[16101]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5272002) -> 
	#effect_data{
		bid = 5272002
		,group = 52720
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[16102]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5272003) -> 
	#effect_data{
		bid = 5272003
		,group = 52720
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[16103]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5273001) -> 
	#effect_data{
		bid = 5273001
		,group = 52730
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1050},{buff, [29601]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5273002) -> 
	#effect_data{
		bid = 5273002
		,group = 52730
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1270},{buff, [29602]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5273003) -> 
	#effect_data{
		bid = 5273003
		,group = 52730
		,target_type = enemy_and_random
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1530},{buff, [29603]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5273011) -> 
	#effect_data{
		bid = 5273011
		,group = 52730
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23412]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5273012) -> 
	#effect_data{
		bid = 5273012
		,group = 52730
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23412]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5273013) -> 
	#effect_data{
		bid = 5273013
		,group = 52730
		,target_type = last_target_select_num
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [23413]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5273021) -> 
	#effect_data{
		bid = 5273021
		,group = 52730
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 600
		,hit_type = normal_hit
	};
get_effect(5273022) -> 
	#effect_data{
		bid = 5273022
		,group = 52730
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(5273023) -> 
	#effect_data{
		bid = 5273023
		,group = 52730
		,target_type = self
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [12501]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5274001) -> 
	#effect_data{
		bid = 5274001
		,group = 52740
		,target_type = acc_hurt_target
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{attr,[{speed_per_lev_control , 40}]},{max_hurt,3000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5274002) -> 
	#effect_data{
		bid = 5274002
		,group = 52740
		,target_type = acc_hurt_target
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{attr,[{speed_per_lev_control , 50}]},{max_hurt,3000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5274003) -> 
	#effect_data{
		bid = 5274003
		,group = 52740
		,target_type = acc_hurt_target
		,target_num = 99
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{attr,[{speed_per_lev_control , 67}]},{max_hurt,3000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5280001) -> 
	#effect_data{
		bid = 5280001
		,group = 52800
		,target_type = enemy_default
		,target_num = 1
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per, 1000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5281001) -> 
	#effect_data{
		bid = 5281001
		,group = 52810
		,target_type = skill
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,760}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5281002) -> 
	#effect_data{
		bid = 5281002
		,group = 52810
		,target_type = skill
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,900}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5281003) -> 
	#effect_data{
		bid = 5281003
		,group = 52810
		,target_type = skill
		,target_num = 3
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{per,1080}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5281011) -> 
	#effect_data{
		bid = 5281011
		,group = 52810
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [16901]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5281012) -> 
	#effect_data{
		bid = 5281012
		,group = 52810
		,target_type = last_target_select_num
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [16902]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5281013) -> 
	#effect_data{
		bid = 5281013
		,group = 52810
		,target_type = last_target_select_num
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [16903]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5281023) -> 
	#effect_data{
		bid = 5281023
		,group = 52810
		,target_type = last_target
		,target_num = 99
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [10505]}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5283001) -> 
	#effect_data{
		bid = 5283001
		,group = 52830
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,820}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5283002) -> 
	#effect_data{
		bid = 5283002
		,group = 52830
		,target_type = enemy_and_random
		,target_num = 4
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,990}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5283003) -> 
	#effect_data{
		bid = 5283003
		,group = 52830
		,target_type = enemy_and_random
		,target_num = 5
		,effect_type = hurt
		,hurt_type = spells
		,effect_param = [{per,1190}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5283011) -> 
	#effect_data{
		bid = 5283011
		,group = 52830
		,target_type = last_target_select_num
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21001]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5283012) -> 
	#effect_data{
		bid = 5283012
		,group = 52830
		,target_type = last_target_select_num
		,target_num = 2
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21204,21001]}]
		,base_hit = 600
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5283013) -> 
	#effect_data{
		bid = 5283013
		,group = 52830
		,target_type = last_target_select_num
		,target_num = 3
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff, [21204,21001]}]
		,base_hit = 700
		,extra_param = [{add_hit_by_skill, 70106}]
		,hit_type = normal_hit
	};
get_effect(5284001) -> 
	#effect_data{
		bid = 5284001
		,group = 52840
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{rand_begin_buff_dps_by_num, 150},{max_cure, 2000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5284002) -> 
	#effect_data{
		bid = 5284002
		,group = 52840
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{rand_begin_buff_dps_by_num, 200},{max_cure, 2000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5284003) -> 
	#effect_data{
		bid = 5284003
		,group = 52840
		,target_type = ally_and_random
		,target_num = 5
		,effect_type = add_hp
		,hurt_type = spells
		,effect_param = [{rand_begin_buff_dps_by_num, 300},{max_cure, 2000}]
		,base_hit = 1000
		,hit_type = normal_hit
	};
get_effect(5285001) -> 
	#effect_data{
		bid = 5285001
		,group = 52850
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 500
		,hit_type = normal_hit
	};
get_effect(5285002) -> 
	#effect_data{
		bid = 5285002
		,group = 52850
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 650
		,hit_type = normal_hit
	};
get_effect(5285003) -> 
	#effect_data{
		bid = 5285003
		,group = 52850
		,target_type = enemy_and_random
		,target_num = 1
		,effect_type = add_buff
		,hurt_type = spells
		,effect_param = [{buff,[21009]}]
		,base_hit = 800
		,hit_type = normal_hit
	};
get_effect(_)->undefined.

get_skill_id_by_group(1000, 1) -> 10001;
get_skill_id_by_group(1001, 1) -> 10011;
get_skill_id_by_group(10011, 1) -> 100111;
get_skill_id_by_group(15000, 1) -> 150001;
get_skill_id_by_group(15010, 1) -> 150101;
get_skill_id_by_group(15010, 2) -> 150102;
get_skill_id_by_group(15010, 3) -> 150103;
get_skill_id_by_group(15020, 1) -> 150201;
get_skill_id_by_group(15020, 2) -> 150202;
get_skill_id_by_group(15020, 3) -> 150203;
get_skill_id_by_group(15030, 1) -> 150301;
get_skill_id_by_group(15030, 2) -> 150302;
get_skill_id_by_group(15030, 3) -> 150303;
get_skill_id_by_group(15040, 1) -> 150401;
get_skill_id_by_group(15040, 2) -> 150402;
get_skill_id_by_group(15040, 3) -> 150403;
get_skill_id_by_group(15090, 1) -> 150901;
get_skill_id_by_group(15100, 1) -> 151001;
get_skill_id_by_group(15110, 1) -> 151101;
get_skill_id_by_group(15110, 2) -> 151102;
get_skill_id_by_group(15110, 3) -> 151103;
get_skill_id_by_group(15120, 1) -> 151201;
get_skill_id_by_group(15120, 2) -> 151202;
get_skill_id_by_group(15120, 3) -> 151203;
get_skill_id_by_group(15130, 1) -> 151301;
get_skill_id_by_group(15130, 2) -> 151302;
get_skill_id_by_group(15130, 3) -> 151303;
get_skill_id_by_group(15140, 1) -> 151401;
get_skill_id_by_group(15140, 2) -> 151402;
get_skill_id_by_group(15140, 3) -> 151403;
get_skill_id_by_group(15101, 1) -> 151011;
get_skill_id_by_group(15111, 1) -> 151111;
get_skill_id_by_group(15111, 2) -> 151112;
get_skill_id_by_group(15111, 3) -> 151113;
get_skill_id_by_group(15131, 1) -> 151311;
get_skill_id_by_group(15131, 2) -> 151312;
get_skill_id_by_group(15131, 3) -> 151313;
get_skill_id_by_group(15102, 1) -> 151021;
get_skill_id_by_group(15112, 1) -> 151121;
get_skill_id_by_group(15112, 2) -> 151122;
get_skill_id_by_group(15112, 3) -> 151123;
get_skill_id_by_group(15132, 1) -> 151321;
get_skill_id_by_group(15132, 2) -> 151322;
get_skill_id_by_group(15132, 3) -> 151323;
get_skill_id_by_group(15103, 1) -> 151031;
get_skill_id_by_group(15113, 1) -> 151131;
get_skill_id_by_group(15113, 2) -> 151132;
get_skill_id_by_group(15113, 3) -> 151133;
get_skill_id_by_group(15133, 1) -> 151331;
get_skill_id_by_group(15133, 2) -> 151332;
get_skill_id_by_group(15133, 3) -> 151333;
get_skill_id_by_group(15190, 1) -> 151901;
get_skill_id_by_group(15200, 1) -> 152001;
get_skill_id_by_group(15210, 1) -> 152101;
get_skill_id_by_group(15210, 2) -> 152102;
get_skill_id_by_group(15210, 3) -> 152103;
get_skill_id_by_group(15220, 1) -> 152201;
get_skill_id_by_group(15220, 2) -> 152202;
get_skill_id_by_group(15220, 3) -> 152203;
get_skill_id_by_group(15230, 1) -> 152301;
get_skill_id_by_group(15230, 2) -> 152302;
get_skill_id_by_group(15230, 3) -> 152303;
get_skill_id_by_group(15231, 1) -> 152311;
get_skill_id_by_group(15231, 2) -> 152312;
get_skill_id_by_group(15231, 3) -> 152313;
get_skill_id_by_group(15232, 1) -> 152321;
get_skill_id_by_group(15232, 2) -> 152322;
get_skill_id_by_group(15232, 3) -> 152323;
get_skill_id_by_group(15233, 1) -> 152331;
get_skill_id_by_group(15233, 2) -> 152332;
get_skill_id_by_group(15233, 3) -> 152333;
get_skill_id_by_group(15240, 1) -> 152401;
get_skill_id_by_group(15240, 2) -> 152402;
get_skill_id_by_group(15240, 3) -> 152403;
get_skill_id_by_group(15300, 1) -> 153001;
get_skill_id_by_group(15310, 1) -> 153101;
get_skill_id_by_group(15310, 2) -> 153102;
get_skill_id_by_group(15310, 3) -> 153103;
get_skill_id_by_group(15320, 1) -> 153201;
get_skill_id_by_group(15320, 2) -> 153202;
get_skill_id_by_group(15320, 3) -> 153203;
get_skill_id_by_group(15330, 1) -> 153301;
get_skill_id_by_group(15330, 2) -> 153302;
get_skill_id_by_group(15330, 3) -> 153303;
get_skill_id_by_group(15340, 1) -> 153401;
get_skill_id_by_group(15340, 2) -> 153402;
get_skill_id_by_group(15340, 3) -> 153403;
get_skill_id_by_group(15390, 1) -> 153901;
get_skill_id_by_group(15315, 1) -> 153151;
get_skill_id_by_group(15315, 2) -> 153152;
get_skill_id_by_group(15315, 3) -> 153153;
get_skill_id_by_group(15700, 1) -> 157001;
get_skill_id_by_group(15710, 1) -> 157101;
get_skill_id_by_group(15710, 2) -> 157102;
get_skill_id_by_group(15710, 3) -> 157103;
get_skill_id_by_group(15720, 1) -> 157201;
get_skill_id_by_group(15720, 2) -> 157202;
get_skill_id_by_group(15720, 3) -> 157203;
get_skill_id_by_group(15730, 1) -> 157301;
get_skill_id_by_group(15730, 2) -> 157302;
get_skill_id_by_group(15730, 3) -> 157303;
get_skill_id_by_group(20000, 1) -> 200001;
get_skill_id_by_group(20010, 1) -> 200101;
get_skill_id_by_group(20020, 1) -> 200201;
get_skill_id_by_group(20030, 1) -> 200301;
get_skill_id_by_group(20090, 1) -> 200901;
get_skill_id_by_group(20100, 1) -> 201001;
get_skill_id_by_group(20110, 1) -> 201101;
get_skill_id_by_group(20120, 1) -> 201201;
get_skill_id_by_group(20190, 1) -> 201901;
get_skill_id_by_group(20200, 1) -> 202001;
get_skill_id_by_group(20210, 1) -> 202101;
get_skill_id_by_group(20220, 1) -> 202201;
get_skill_id_by_group(20230, 1) -> 202301;
get_skill_id_by_group(20290, 1) -> 202901;
get_skill_id_by_group(20300, 1) -> 203001;
get_skill_id_by_group(20310, 1) -> 203101;
get_skill_id_by_group(20310, 2) -> 203102;
get_skill_id_by_group(20310, 3) -> 203103;
get_skill_id_by_group(20320, 1) -> 203201;
get_skill_id_by_group(20320, 2) -> 203202;
get_skill_id_by_group(20320, 3) -> 203203;
get_skill_id_by_group(20330, 1) -> 203301;
get_skill_id_by_group(20330, 2) -> 203302;
get_skill_id_by_group(20330, 3) -> 203303;
get_skill_id_by_group(20340, 1) -> 203401;
get_skill_id_by_group(20340, 2) -> 203402;
get_skill_id_by_group(20340, 3) -> 203403;
get_skill_id_by_group(20390, 1) -> 203901;
get_skill_id_by_group(20400, 1) -> 204001;
get_skill_id_by_group(20410, 1) -> 204101;
get_skill_id_by_group(20420, 1) -> 204201;
get_skill_id_by_group(20430, 1) -> 204301;
get_skill_id_by_group(20490, 1) -> 204901;
get_skill_id_by_group(20500, 1) -> 205001;
get_skill_id_by_group(20510, 1) -> 205101;
get_skill_id_by_group(20520, 1) -> 205201;
get_skill_id_by_group(20530, 1) -> 205301;
get_skill_id_by_group(20590, 1) -> 205901;
get_skill_id_by_group(20800, 1) -> 208001;
get_skill_id_by_group(20810, 1) -> 208101;
get_skill_id_by_group(20810, 2) -> 208102;
get_skill_id_by_group(20810, 3) -> 208103;
get_skill_id_by_group(20820, 1) -> 208201;
get_skill_id_by_group(20820, 2) -> 208202;
get_skill_id_by_group(20820, 3) -> 208203;
get_skill_id_by_group(20830, 1) -> 208301;
get_skill_id_by_group(20830, 2) -> 208302;
get_skill_id_by_group(20830, 3) -> 208303;
get_skill_id_by_group(20840, 1) -> 208401;
get_skill_id_by_group(20840, 2) -> 208402;
get_skill_id_by_group(20840, 3) -> 208403;
get_skill_id_by_group(20900, 1) -> 209001;
get_skill_id_by_group(20910, 1) -> 209101;
get_skill_id_by_group(20910, 2) -> 209102;
get_skill_id_by_group(20910, 3) -> 209103;
get_skill_id_by_group(20920, 1) -> 209201;
get_skill_id_by_group(20920, 2) -> 209202;
get_skill_id_by_group(20920, 3) -> 209203;
get_skill_id_by_group(20930, 1) -> 209301;
get_skill_id_by_group(20930, 2) -> 209302;
get_skill_id_by_group(20930, 3) -> 209303;
get_skill_id_by_group(21000, 1) -> 210001;
get_skill_id_by_group(21010, 1) -> 210101;
get_skill_id_by_group(21020, 1) -> 210201;
get_skill_id_by_group(21030, 1) -> 210301;
get_skill_id_by_group(21090, 1) -> 210901;
get_skill_id_by_group(21100, 1) -> 211001;
get_skill_id_by_group(21110, 1) -> 211101;
get_skill_id_by_group(21110, 2) -> 211102;
get_skill_id_by_group(21110, 3) -> 211103;
get_skill_id_by_group(21120, 1) -> 211201;
get_skill_id_by_group(21120, 2) -> 211202;
get_skill_id_by_group(21120, 3) -> 211203;
get_skill_id_by_group(21200, 1) -> 212001;
get_skill_id_by_group(21210, 1) -> 212101;
get_skill_id_by_group(21220, 1) -> 212201;
get_skill_id_by_group(21230, 1) -> 212301;
get_skill_id_by_group(21300, 1) -> 213001;
get_skill_id_by_group(21310, 1) -> 213101;
get_skill_id_by_group(21310, 2) -> 213102;
get_skill_id_by_group(21310, 3) -> 213103;
get_skill_id_by_group(21315, 1) -> 213151;
get_skill_id_by_group(21315, 2) -> 213152;
get_skill_id_by_group(21315, 3) -> 213153;
get_skill_id_by_group(21320, 1) -> 213201;
get_skill_id_by_group(21320, 2) -> 213202;
get_skill_id_by_group(21320, 3) -> 213203;
get_skill_id_by_group(21330, 1) -> 213301;
get_skill_id_by_group(21330, 2) -> 213302;
get_skill_id_by_group(21330, 3) -> 213303;
get_skill_id_by_group(21340, 1) -> 213401;
get_skill_id_by_group(21340, 2) -> 213402;
get_skill_id_by_group(21340, 3) -> 213403;
get_skill_id_by_group(21400, 1) -> 214001;
get_skill_id_by_group(21410, 1) -> 214101;
get_skill_id_by_group(21410, 2) -> 214102;
get_skill_id_by_group(21410, 3) -> 214103;
get_skill_id_by_group(21415, 1) -> 214151;
get_skill_id_by_group(21415, 2) -> 214152;
get_skill_id_by_group(21415, 3) -> 214153;
get_skill_id_by_group(21420, 1) -> 214201;
get_skill_id_by_group(21420, 2) -> 214202;
get_skill_id_by_group(21420, 3) -> 214203;
get_skill_id_by_group(21430, 1) -> 214301;
get_skill_id_by_group(21430, 2) -> 214302;
get_skill_id_by_group(21430, 3) -> 214303;
get_skill_id_by_group(21440, 1) -> 214401;
get_skill_id_by_group(21440, 2) -> 214402;
get_skill_id_by_group(21440, 3) -> 214403;
get_skill_id_by_group(21500, 1) -> 215001;
get_skill_id_by_group(21510, 1) -> 215101;
get_skill_id_by_group(21510, 2) -> 215102;
get_skill_id_by_group(21510, 3) -> 215103;
get_skill_id_by_group(21510, 4) -> 215104;
get_skill_id_by_group(21510, 5) -> 215105;
get_skill_id_by_group(21510, 6) -> 215106;
get_skill_id_by_group(21510, 7) -> 215107;
get_skill_id_by_group(21510, 8) -> 215108;
get_skill_id_by_group(21510, 9) -> 215109;
get_skill_id_by_group(21510, 10) -> 215110;
get_skill_id_by_group(21520, 1) -> 215201;
get_skill_id_by_group(21520, 2) -> 215202;
get_skill_id_by_group(21520, 3) -> 215203;
get_skill_id_by_group(21520, 4) -> 215204;
get_skill_id_by_group(21520, 5) -> 215205;
get_skill_id_by_group(21520, 6) -> 215206;
get_skill_id_by_group(21520, 7) -> 215207;
get_skill_id_by_group(21520, 8) -> 215208;
get_skill_id_by_group(21520, 9) -> 215209;
get_skill_id_by_group(21520, 10) -> 215210;
get_skill_id_by_group(21530, 1) -> 215301;
get_skill_id_by_group(21600, 1) -> 216001;
get_skill_id_by_group(21610, 1) -> 216101;
get_skill_id_by_group(21610, 2) -> 216102;
get_skill_id_by_group(21610, 3) -> 216103;
get_skill_id_by_group(21615, 1) -> 216151;
get_skill_id_by_group(21615, 2) -> 216152;
get_skill_id_by_group(21615, 3) -> 216153;
get_skill_id_by_group(21620, 1) -> 216201;
get_skill_id_by_group(21620, 2) -> 216202;
get_skill_id_by_group(21620, 3) -> 216203;
get_skill_id_by_group(21630, 1) -> 216301;
get_skill_id_by_group(21630, 2) -> 216302;
get_skill_id_by_group(21630, 3) -> 216303;
get_skill_id_by_group(21631, 1) -> 216311;
get_skill_id_by_group(21631, 2) -> 216312;
get_skill_id_by_group(21631, 3) -> 216313;
get_skill_id_by_group(21632, 1) -> 216321;
get_skill_id_by_group(21632, 2) -> 216322;
get_skill_id_by_group(21632, 3) -> 216323;
get_skill_id_by_group(21633, 1) -> 216331;
get_skill_id_by_group(21633, 2) -> 216332;
get_skill_id_by_group(21633, 3) -> 216333;
get_skill_id_by_group(21640, 1) -> 216401;
get_skill_id_by_group(21640, 2) -> 216402;
get_skill_id_by_group(21640, 3) -> 216403;
get_skill_id_by_group(21700, 1) -> 217001;
get_skill_id_by_group(21710, 1) -> 217101;
get_skill_id_by_group(21720, 1) -> 217201;
get_skill_id_by_group(21730, 1) -> 217301;
get_skill_id_by_group(21790, 1) -> 217901;
get_skill_id_by_group(21800, 1) -> 218001;
get_skill_id_by_group(21810, 1) -> 218101;
get_skill_id_by_group(21810, 2) -> 218102;
get_skill_id_by_group(21810, 3) -> 218103;
get_skill_id_by_group(21810, 4) -> 218104;
get_skill_id_by_group(21810, 5) -> 218105;
get_skill_id_by_group(21810, 6) -> 218106;
get_skill_id_by_group(21810, 7) -> 218107;
get_skill_id_by_group(21810, 8) -> 218108;
get_skill_id_by_group(21810, 9) -> 218109;
get_skill_id_by_group(21810, 10) -> 218110;
get_skill_id_by_group(21820, 1) -> 218201;
get_skill_id_by_group(21820, 2) -> 218202;
get_skill_id_by_group(21820, 3) -> 218203;
get_skill_id_by_group(21820, 4) -> 218204;
get_skill_id_by_group(21820, 5) -> 218205;
get_skill_id_by_group(21820, 6) -> 218206;
get_skill_id_by_group(21820, 7) -> 218207;
get_skill_id_by_group(21820, 8) -> 218208;
get_skill_id_by_group(21820, 9) -> 218209;
get_skill_id_by_group(21820, 10) -> 218210;
get_skill_id_by_group(21830, 1) -> 218301;
get_skill_id_by_group(21900, 1) -> 219001;
get_skill_id_by_group(21910, 1) -> 219101;
get_skill_id_by_group(21910, 2) -> 219102;
get_skill_id_by_group(21910, 3) -> 219103;
get_skill_id_by_group(21920, 1) -> 219201;
get_skill_id_by_group(21920, 2) -> 219202;
get_skill_id_by_group(21920, 3) -> 219203;
get_skill_id_by_group(21930, 1) -> 219301;
get_skill_id_by_group(22000, 1) -> 220001;
get_skill_id_by_group(22001, 1) -> 220021;
get_skill_id_by_group(22002, 1) -> 220031;
get_skill_id_by_group(22003, 1) -> 220041;
get_skill_id_by_group(22010, 1) -> 220101;
get_skill_id_by_group(22010, 2) -> 220102;
get_skill_id_by_group(22010, 3) -> 220103;
get_skill_id_by_group(22020, 1) -> 220201;
get_skill_id_by_group(22020, 2) -> 220202;
get_skill_id_by_group(22020, 3) -> 220203;
get_skill_id_by_group(22030, 1) -> 220301;
get_skill_id_by_group(22030, 2) -> 220302;
get_skill_id_by_group(22030, 3) -> 220303;
get_skill_id_by_group(22040, 1) -> 220401;
get_skill_id_by_group(22040, 2) -> 220402;
get_skill_id_by_group(22040, 3) -> 220403;
get_skill_id_by_group(22035, 1) -> 220351;
get_skill_id_by_group(22035, 2) -> 220352;
get_skill_id_by_group(22035, 3) -> 220353;
get_skill_id_by_group(22100, 1) -> 221001;
get_skill_id_by_group(22110, 1) -> 221101;
get_skill_id_by_group(22120, 1) -> 221201;
get_skill_id_by_group(22190, 1) -> 221901;
get_skill_id_by_group(22200, 1) -> 222001;
get_skill_id_by_group(22210, 1) -> 222101;
get_skill_id_by_group(22210, 2) -> 222102;
get_skill_id_by_group(22210, 3) -> 222103;
get_skill_id_by_group(22220, 1) -> 222201;
get_skill_id_by_group(22220, 2) -> 222202;
get_skill_id_by_group(22220, 3) -> 222203;
get_skill_id_by_group(22230, 1) -> 222301;
get_skill_id_by_group(22230, 2) -> 222302;
get_skill_id_by_group(22230, 3) -> 222303;
get_skill_id_by_group(22300, 1) -> 223001;
get_skill_id_by_group(22310, 1) -> 223101;
get_skill_id_by_group(22310, 2) -> 223102;
get_skill_id_by_group(22310, 3) -> 223103;
get_skill_id_by_group(22320, 1) -> 223201;
get_skill_id_by_group(22320, 2) -> 223202;
get_skill_id_by_group(22320, 3) -> 223203;
get_skill_id_by_group(22330, 1) -> 223301;
get_skill_id_by_group(22330, 2) -> 223302;
get_skill_id_by_group(22330, 3) -> 223303;
get_skill_id_by_group(22390, 1) -> 223901;
get_skill_id_by_group(22400, 1) -> 224001;
get_skill_id_by_group(22401, 1) -> 224011;
get_skill_id_by_group(22410, 1) -> 224101;
get_skill_id_by_group(22410, 2) -> 224102;
get_skill_id_by_group(22410, 3) -> 224103;
get_skill_id_by_group(22420, 1) -> 224201;
get_skill_id_by_group(22420, 2) -> 224202;
get_skill_id_by_group(22420, 3) -> 224203;
get_skill_id_by_group(22430, 1) -> 224301;
get_skill_id_by_group(22430, 2) -> 224302;
get_skill_id_by_group(22430, 3) -> 224303;
get_skill_id_by_group(22440, 1) -> 224401;
get_skill_id_by_group(22440, 2) -> 224402;
get_skill_id_by_group(22440, 3) -> 224403;
get_skill_id_by_group(22500, 1) -> 225001;
get_skill_id_by_group(22510, 1) -> 225101;
get_skill_id_by_group(22520, 1) -> 225201;
get_skill_id_by_group(22590, 1) -> 225901;
get_skill_id_by_group(22600, 1) -> 226001;
get_skill_id_by_group(22610, 1) -> 226101;
get_skill_id_by_group(22610, 2) -> 226102;
get_skill_id_by_group(22610, 3) -> 226103;
get_skill_id_by_group(22620, 1) -> 226201;
get_skill_id_by_group(22620, 2) -> 226202;
get_skill_id_by_group(22620, 3) -> 226203;
get_skill_id_by_group(22630, 1) -> 226301;
get_skill_id_by_group(22630, 2) -> 226302;
get_skill_id_by_group(22630, 3) -> 226303;
get_skill_id_by_group(22640, 1) -> 226401;
get_skill_id_by_group(22640, 2) -> 226402;
get_skill_id_by_group(22640, 3) -> 226403;
get_skill_id_by_group(22690, 1) -> 226901;
get_skill_id_by_group(22700, 1) -> 227001;
get_skill_id_by_group(22710, 1) -> 227101;
get_skill_id_by_group(22710, 2) -> 227102;
get_skill_id_by_group(22710, 3) -> 227103;
get_skill_id_by_group(22720, 1) -> 227201;
get_skill_id_by_group(22720, 2) -> 227202;
get_skill_id_by_group(22720, 3) -> 227203;
get_skill_id_by_group(22730, 1) -> 227301;
get_skill_id_by_group(22730, 2) -> 227302;
get_skill_id_by_group(22730, 3) -> 227303;
get_skill_id_by_group(22790, 1) -> 227901;
get_skill_id_by_group(22800, 1) -> 228001;
get_skill_id_by_group(22810, 1) -> 228101;
get_skill_id_by_group(22820, 1) -> 228201;
get_skill_id_by_group(22830, 1) -> 228301;
get_skill_id_by_group(22900, 1) -> 229001;
get_skill_id_by_group(22910, 1) -> 229101;
get_skill_id_by_group(22920, 1) -> 229201;
get_skill_id_by_group(22930, 1) -> 229301;
get_skill_id_by_group(23000, 1) -> 230001;
get_skill_id_by_group(23010, 1) -> 230101;
get_skill_id_by_group(23020, 1) -> 230201;
get_skill_id_by_group(23030, 1) -> 230301;
get_skill_id_by_group(24000, 1) -> 240001;
get_skill_id_by_group(24010, 1) -> 240101;
get_skill_id_by_group(24010, 2) -> 240102;
get_skill_id_by_group(24010, 3) -> 240103;
get_skill_id_by_group(24020, 1) -> 240201;
get_skill_id_by_group(24020, 2) -> 240202;
get_skill_id_by_group(24020, 3) -> 240203;
get_skill_id_by_group(24030, 1) -> 240301;
get_skill_id_by_group(24030, 2) -> 240302;
get_skill_id_by_group(24030, 3) -> 240303;
get_skill_id_by_group(24090, 1) -> 240901;
get_skill_id_by_group(24100, 1) -> 241001;
get_skill_id_by_group(24110, 1) -> 241101;
get_skill_id_by_group(24110, 2) -> 241102;
get_skill_id_by_group(24110, 3) -> 241103;
get_skill_id_by_group(24120, 1) -> 241201;
get_skill_id_by_group(24120, 2) -> 241202;
get_skill_id_by_group(24120, 3) -> 241203;
get_skill_id_by_group(24140, 1) -> 241401;
get_skill_id_by_group(24140, 2) -> 241402;
get_skill_id_by_group(24140, 3) -> 241403;
get_skill_id_by_group(24200, 1) -> 242001;
get_skill_id_by_group(24210, 1) -> 242101;
get_skill_id_by_group(24210, 2) -> 242102;
get_skill_id_by_group(24210, 3) -> 242103;
get_skill_id_by_group(24220, 1) -> 242201;
get_skill_id_by_group(24220, 2) -> 242202;
get_skill_id_by_group(24220, 3) -> 242203;
get_skill_id_by_group(24230, 1) -> 242301;
get_skill_id_by_group(24230, 2) -> 242302;
get_skill_id_by_group(24230, 3) -> 242303;
get_skill_id_by_group(24240, 1) -> 242401;
get_skill_id_by_group(24240, 2) -> 242402;
get_skill_id_by_group(24240, 3) -> 242403;
get_skill_id_by_group(24300, 1) -> 243001;
get_skill_id_by_group(24310, 1) -> 243101;
get_skill_id_by_group(24310, 2) -> 243102;
get_skill_id_by_group(24310, 3) -> 243103;
get_skill_id_by_group(24311, 1) -> 243111;
get_skill_id_by_group(24311, 2) -> 243112;
get_skill_id_by_group(24311, 3) -> 243113;
get_skill_id_by_group(24312, 1) -> 243121;
get_skill_id_by_group(24312, 2) -> 243122;
get_skill_id_by_group(24312, 3) -> 243123;
get_skill_id_by_group(24313, 1) -> 243131;
get_skill_id_by_group(24313, 2) -> 243132;
get_skill_id_by_group(24313, 3) -> 243133;
get_skill_id_by_group(24320, 1) -> 243201;
get_skill_id_by_group(24320, 2) -> 243202;
get_skill_id_by_group(24320, 3) -> 243203;
get_skill_id_by_group(24330, 1) -> 243301;
get_skill_id_by_group(24330, 2) -> 243302;
get_skill_id_by_group(24330, 3) -> 243303;
get_skill_id_by_group(24331, 1) -> 243311;
get_skill_id_by_group(24331, 2) -> 243312;
get_skill_id_by_group(24331, 3) -> 243313;
get_skill_id_by_group(24332, 1) -> 243321;
get_skill_id_by_group(24332, 2) -> 243322;
get_skill_id_by_group(24332, 3) -> 243323;
get_skill_id_by_group(24333, 1) -> 243331;
get_skill_id_by_group(24333, 2) -> 243332;
get_skill_id_by_group(24333, 3) -> 243333;
get_skill_id_by_group(24340, 1) -> 243401;
get_skill_id_by_group(24340, 2) -> 243402;
get_skill_id_by_group(24340, 3) -> 243403;
get_skill_id_by_group(24390, 1) -> 243901;
get_skill_id_by_group(24400, 1) -> 244001;
get_skill_id_by_group(24401, 1) -> 244011;
get_skill_id_by_group(24410, 1) -> 244101;
get_skill_id_by_group(24410, 2) -> 244102;
get_skill_id_by_group(24410, 3) -> 244103;
get_skill_id_by_group(24420, 1) -> 244201;
get_skill_id_by_group(24420, 2) -> 244202;
get_skill_id_by_group(24420, 3) -> 244203;
get_skill_id_by_group(24430, 1) -> 244301;
get_skill_id_by_group(24430, 2) -> 244302;
get_skill_id_by_group(24430, 3) -> 244303;
get_skill_id_by_group(24440, 1) -> 244401;
get_skill_id_by_group(24440, 2) -> 244402;
get_skill_id_by_group(24440, 3) -> 244403;
get_skill_id_by_group(24490, 1) -> 244901;
get_skill_id_by_group(24500, 1) -> 245001;
get_skill_id_by_group(24510, 1) -> 245101;
get_skill_id_by_group(24520, 1) -> 245201;
get_skill_id_by_group(24530, 1) -> 245301;
get_skill_id_by_group(24590, 1) -> 245901;
get_skill_id_by_group(24600, 1) -> 246001;
get_skill_id_by_group(24610, 1) -> 246101;
get_skill_id_by_group(24620, 1) -> 246201;
get_skill_id_by_group(24630, 1) -> 246301;
get_skill_id_by_group(24700, 1) -> 247001;
get_skill_id_by_group(24710, 1) -> 247101;
get_skill_id_by_group(24710, 2) -> 247102;
get_skill_id_by_group(24710, 3) -> 247103;
get_skill_id_by_group(24720, 1) -> 247201;
get_skill_id_by_group(24720, 2) -> 247202;
get_skill_id_by_group(24720, 3) -> 247203;
get_skill_id_by_group(24730, 1) -> 247301;
get_skill_id_by_group(24730, 2) -> 247302;
get_skill_id_by_group(24730, 3) -> 247303;
get_skill_id_by_group(24790, 1) -> 247901;
get_skill_id_by_group(24800, 1) -> 248001;
get_skill_id_by_group(24801, 1) -> 248002;
get_skill_id_by_group(24802, 1) -> 248003;
get_skill_id_by_group(24803, 1) -> 248004;
get_skill_id_by_group(24810, 1) -> 248101;
get_skill_id_by_group(24810, 2) -> 248102;
get_skill_id_by_group(24810, 3) -> 248103;
get_skill_id_by_group(24820, 1) -> 248201;
get_skill_id_by_group(24820, 2) -> 248202;
get_skill_id_by_group(24820, 3) -> 248203;
get_skill_id_by_group(24830, 1) -> 248301;
get_skill_id_by_group(24830, 2) -> 248302;
get_skill_id_by_group(24830, 3) -> 248303;
get_skill_id_by_group(24840, 1) -> 248401;
get_skill_id_by_group(24840, 2) -> 248402;
get_skill_id_by_group(24840, 3) -> 248403;
get_skill_id_by_group(24890, 1) -> 248901;
get_skill_id_by_group(24900, 1) -> 249001;
get_skill_id_by_group(24901, 1) -> 249011;
get_skill_id_by_group(24902, 1) -> 249021;
get_skill_id_by_group(24903, 1) -> 249031;
get_skill_id_by_group(24910, 1) -> 249101;
get_skill_id_by_group(24910, 2) -> 249102;
get_skill_id_by_group(24910, 3) -> 249103;
get_skill_id_by_group(24920, 1) -> 249201;
get_skill_id_by_group(24920, 2) -> 249202;
get_skill_id_by_group(24920, 3) -> 249203;
get_skill_id_by_group(24930, 1) -> 249301;
get_skill_id_by_group(24930, 2) -> 249302;
get_skill_id_by_group(24930, 3) -> 249303;
get_skill_id_by_group(24940, 1) -> 249401;
get_skill_id_by_group(24940, 2) -> 249402;
get_skill_id_by_group(24940, 3) -> 249403;
get_skill_id_by_group(25000, 1) -> 250001;
get_skill_id_by_group(25010, 1) -> 250101;
get_skill_id_by_group(25010, 2) -> 250102;
get_skill_id_by_group(25010, 3) -> 250103;
get_skill_id_by_group(25020, 1) -> 250201;
get_skill_id_by_group(25020, 2) -> 250202;
get_skill_id_by_group(25020, 3) -> 250203;
get_skill_id_by_group(25030, 1) -> 250301;
get_skill_id_by_group(25030, 2) -> 250302;
get_skill_id_by_group(25030, 3) -> 250303;
get_skill_id_by_group(25090, 1) -> 250901;
get_skill_id_by_group(25100, 1) -> 251001;
get_skill_id_by_group(25101, 1) -> 251011;
get_skill_id_by_group(25102, 1) -> 251021;
get_skill_id_by_group(25103, 1) -> 251031;
get_skill_id_by_group(25110, 1) -> 251101;
get_skill_id_by_group(25110, 2) -> 251102;
get_skill_id_by_group(25110, 3) -> 251103;
get_skill_id_by_group(25120, 1) -> 251201;
get_skill_id_by_group(25120, 2) -> 251202;
get_skill_id_by_group(25120, 3) -> 251203;
get_skill_id_by_group(25130, 1) -> 251301;
get_skill_id_by_group(25130, 2) -> 251302;
get_skill_id_by_group(25130, 3) -> 251303;
get_skill_id_by_group(25140, 1) -> 251401;
get_skill_id_by_group(25140, 2) -> 251402;
get_skill_id_by_group(25140, 3) -> 251403;
get_skill_id_by_group(25200, 1) -> 252001;
get_skill_id_by_group(25210, 1) -> 252101;
get_skill_id_by_group(25220, 1) -> 252201;
get_skill_id_by_group(25230, 1) -> 252301;
get_skill_id_by_group(25231, 1) -> 252302;
get_skill_id_by_group(25240, 1) -> 252401;
get_skill_id_by_group(25290, 1) -> 252901;
get_skill_id_by_group(25300, 1) -> 253001;
get_skill_id_by_group(25310, 1) -> 253101;
get_skill_id_by_group(25310, 2) -> 253102;
get_skill_id_by_group(25310, 3) -> 253103;
get_skill_id_by_group(25320, 1) -> 253201;
get_skill_id_by_group(25320, 2) -> 253202;
get_skill_id_by_group(25320, 3) -> 253203;
get_skill_id_by_group(25330, 1) -> 253301;
get_skill_id_by_group(25330, 2) -> 253302;
get_skill_id_by_group(25330, 3) -> 253303;
get_skill_id_by_group(25390, 1) -> 253901;
get_skill_id_by_group(25400, 1) -> 254001;
get_skill_id_by_group(25410, 1) -> 254101;
get_skill_id_by_group(25410, 2) -> 254102;
get_skill_id_by_group(25410, 3) -> 254103;
get_skill_id_by_group(25420, 1) -> 254201;
get_skill_id_by_group(25420, 2) -> 254202;
get_skill_id_by_group(25420, 3) -> 254203;
get_skill_id_by_group(25430, 1) -> 254301;
get_skill_id_by_group(25430, 2) -> 254302;
get_skill_id_by_group(25430, 3) -> 254303;
get_skill_id_by_group(25500, 1) -> 255001;
get_skill_id_by_group(25510, 1) -> 255101;
get_skill_id_by_group(25520, 1) -> 255201;
get_skill_id_by_group(25530, 1) -> 255301;
get_skill_id_by_group(25600, 1) -> 256001;
get_skill_id_by_group(25610, 1) -> 256101;
get_skill_id_by_group(25610, 2) -> 256102;
get_skill_id_by_group(25610, 3) -> 256103;
get_skill_id_by_group(25611, 1) -> 256111;
get_skill_id_by_group(25611, 2) -> 256112;
get_skill_id_by_group(25611, 3) -> 256113;
get_skill_id_by_group(25612, 1) -> 256121;
get_skill_id_by_group(25612, 2) -> 256122;
get_skill_id_by_group(25612, 3) -> 256123;
get_skill_id_by_group(25613, 1) -> 256131;
get_skill_id_by_group(25613, 2) -> 256132;
get_skill_id_by_group(25613, 3) -> 256133;
get_skill_id_by_group(25620, 1) -> 256201;
get_skill_id_by_group(25620, 2) -> 256202;
get_skill_id_by_group(25620, 3) -> 256203;
get_skill_id_by_group(25630, 1) -> 256301;
get_skill_id_by_group(25630, 2) -> 256302;
get_skill_id_by_group(25630, 3) -> 256303;
get_skill_id_by_group(25640, 1) -> 256401;
get_skill_id_by_group(25640, 2) -> 256402;
get_skill_id_by_group(25640, 3) -> 256403;
get_skill_id_by_group(25690, 1) -> 256901;
get_skill_id_by_group(25700, 1) -> 257001;
get_skill_id_by_group(25710, 1) -> 257101;
get_skill_id_by_group(25720, 1) -> 257201;
get_skill_id_by_group(25730, 1) -> 257301;
get_skill_id_by_group(25790, 1) -> 257901;
get_skill_id_by_group(25800, 1) -> 258001;
get_skill_id_by_group(25810, 1) -> 258101;
get_skill_id_by_group(25820, 1) -> 258201;
get_skill_id_by_group(25890, 1) -> 258901;
get_skill_id_by_group(25900, 1) -> 259001;
get_skill_id_by_group(25910, 1) -> 259101;
get_skill_id_by_group(26000, 1) -> 260001;
get_skill_id_by_group(26010, 1) -> 260101;
get_skill_id_by_group(26020, 1) -> 260201;
get_skill_id_by_group(26100, 1) -> 261001;
get_skill_id_by_group(26110, 1) -> 261101;
get_skill_id_by_group(26120, 1) -> 261201;
get_skill_id_by_group(26200, 1) -> 262001;
get_skill_id_by_group(26210, 1) -> 262101;
get_skill_id_by_group(26220, 1) -> 262201;
get_skill_id_by_group(26230, 1) -> 262301;
get_skill_id_by_group(26290, 1) -> 262901;
get_skill_id_by_group(26300, 1) -> 263001;
get_skill_id_by_group(26310, 1) -> 263101;
get_skill_id_by_group(26320, 1) -> 263201;
get_skill_id_by_group(26330, 1) -> 263301;
get_skill_id_by_group(26390, 1) -> 263901;
get_skill_id_by_group(26400, 1) -> 264001;
get_skill_id_by_group(26410, 1) -> 264101;
get_skill_id_by_group(26420, 1) -> 264201;
get_skill_id_by_group(26490, 1) -> 264901;
get_skill_id_by_group(26500, 1) -> 265001;
get_skill_id_by_group(26510, 1) -> 265101;
get_skill_id_by_group(26520, 1) -> 265201;
get_skill_id_by_group(26600, 1) -> 266001;
get_skill_id_by_group(26610, 1) -> 266101;
get_skill_id_by_group(26620, 1) -> 266201;
get_skill_id_by_group(26700, 1) -> 267001;
get_skill_id_by_group(26710, 1) -> 267101;
get_skill_id_by_group(26720, 1) -> 267201;
get_skill_id_by_group(26800, 1) -> 268001;
get_skill_id_by_group(26810, 1) -> 268101;
get_skill_id_by_group(26820, 1) -> 268201;
get_skill_id_by_group(26900, 1) -> 269001;
get_skill_id_by_group(26910, 1) -> 269101;
get_skill_id_by_group(26920, 1) -> 269201;
get_skill_id_by_group(27000, 1) -> 270001;
get_skill_id_by_group(27010, 1) -> 270101;
get_skill_id_by_group(27020, 1) -> 270201;
get_skill_id_by_group(27030, 1) -> 270301;
get_skill_id_by_group(27090, 1) -> 270901;
get_skill_id_by_group(27100, 1) -> 271001;
get_skill_id_by_group(27110, 1) -> 271101;
get_skill_id_by_group(27120, 1) -> 271201;
get_skill_id_by_group(27130, 1) -> 271301;
get_skill_id_by_group(27190, 1) -> 271901;
get_skill_id_by_group(27200, 1) -> 272001;
get_skill_id_by_group(27210, 1) -> 272101;
get_skill_id_by_group(27220, 1) -> 272201;
get_skill_id_by_group(27300, 1) -> 273001;
get_skill_id_by_group(27310, 1) -> 273101;
get_skill_id_by_group(27320, 1) -> 273201;
get_skill_id_by_group(27400, 1) -> 274001;
get_skill_id_by_group(27410, 1) -> 274101;
get_skill_id_by_group(27420, 1) -> 274201;
get_skill_id_by_group(27500, 1) -> 275001;
get_skill_id_by_group(27510, 1) -> 275101;
get_skill_id_by_group(27520, 1) -> 275201;
get_skill_id_by_group(27600, 1) -> 276001;
get_skill_id_by_group(27610, 1) -> 276101;
get_skill_id_by_group(27620, 1) -> 276201;
get_skill_id_by_group(27690, 1) -> 276901;
get_skill_id_by_group(27700, 1) -> 277001;
get_skill_id_by_group(27710, 1) -> 277101;
get_skill_id_by_group(27720, 1) -> 277201;
get_skill_id_by_group(27790, 1) -> 277901;
get_skill_id_by_group(27800, 1) -> 278001;
get_skill_id_by_group(27810, 1) -> 278101;
get_skill_id_by_group(27820, 1) -> 278201;
get_skill_id_by_group(27900, 1) -> 279001;
get_skill_id_by_group(27910, 1) -> 279101;
get_skill_id_by_group(27920, 1) -> 279201;
get_skill_id_by_group(28000, 1) -> 280001;
get_skill_id_by_group(28010, 1) -> 280101;
get_skill_id_by_group(28031, 1) -> 280311;
get_skill_id_by_group(28020, 1) -> 280201;
get_skill_id_by_group(28030, 1) -> 280301;
get_skill_id_by_group(28090, 1) -> 280901;
get_skill_id_by_group(28100, 1) -> 281001;
get_skill_id_by_group(28110, 1) -> 281101;
get_skill_id_by_group(28120, 1) -> 281201;
get_skill_id_by_group(28200, 1) -> 282001;
get_skill_id_by_group(28210, 1) -> 282101;
get_skill_id_by_group(28220, 1) -> 282201;
get_skill_id_by_group(28290, 1) -> 282901;
get_skill_id_by_group(28300, 1) -> 283001;
get_skill_id_by_group(28310, 1) -> 283101;
get_skill_id_by_group(28320, 1) -> 283201;
get_skill_id_by_group(28330, 1) -> 283301;
get_skill_id_by_group(28390, 1) -> 283901;
get_skill_id_by_group(28400, 1) -> 284001;
get_skill_id_by_group(28410, 1) -> 284101;
get_skill_id_by_group(28420, 1) -> 284201;
get_skill_id_by_group(28430, 1) -> 284301;
get_skill_id_by_group(28490, 1) -> 284901;
get_skill_id_by_group(28500, 1) -> 285001;
get_skill_id_by_group(28510, 1) -> 285101;
get_skill_id_by_group(28520, 1) -> 285201;
get_skill_id_by_group(28530, 1) -> 285301;
get_skill_id_by_group(28540, 1) -> 285401;
get_skill_id_by_group(28600, 1) -> 286001;
get_skill_id_by_group(28610, 1) -> 286101;
get_skill_id_by_group(28620, 1) -> 286201;
get_skill_id_by_group(28630, 1) -> 286301;
get_skill_id_by_group(31000, 1) -> 310001;
get_skill_id_by_group(31010, 1) -> 310101;
get_skill_id_by_group(31020, 1) -> 310201;
get_skill_id_by_group(31030, 1) -> 310301;
get_skill_id_by_group(31100, 1) -> 311001;
get_skill_id_by_group(31110, 1) -> 311101;
get_skill_id_by_group(31120, 1) -> 311201;
get_skill_id_by_group(31130, 1) -> 311301;
get_skill_id_by_group(31190, 1) -> 311901;
get_skill_id_by_group(31200, 1) -> 312001;
get_skill_id_by_group(31210, 1) -> 312101;
get_skill_id_by_group(31210, 2) -> 312102;
get_skill_id_by_group(31210, 3) -> 312103;
get_skill_id_by_group(31220, 1) -> 312201;
get_skill_id_by_group(31220, 2) -> 312202;
get_skill_id_by_group(31220, 3) -> 312203;
get_skill_id_by_group(31230, 1) -> 312301;
get_skill_id_by_group(31230, 2) -> 312302;
get_skill_id_by_group(31230, 3) -> 312303;
get_skill_id_by_group(50300, 1) -> 503001;
get_skill_id_by_group(50310, 1) -> 503101;
get_skill_id_by_group(50310, 2) -> 503102;
get_skill_id_by_group(50310, 3) -> 503103;
get_skill_id_by_group(50320, 1) -> 503201;
get_skill_id_by_group(50320, 2) -> 503202;
get_skill_id_by_group(50320, 3) -> 503203;
get_skill_id_by_group(50330, 1) -> 503301;
get_skill_id_by_group(50330, 2) -> 503302;
get_skill_id_by_group(50330, 3) -> 503303;
get_skill_id_by_group(50340, 1) -> 503401;
get_skill_id_by_group(50340, 2) -> 503402;
get_skill_id_by_group(50340, 3) -> 503403;
get_skill_id_by_group(50390, 1) -> 503901;
get_skill_id_by_group(50315, 1) -> 503151;
get_skill_id_by_group(50315, 2) -> 503152;
get_skill_id_by_group(50315, 3) -> 503153;
get_skill_id_by_group(50400, 1) -> 504001;
get_skill_id_by_group(50410, 1) -> 504101;
get_skill_id_by_group(50410, 2) -> 504102;
get_skill_id_by_group(50410, 3) -> 504103;
get_skill_id_by_group(50420, 1) -> 504201;
get_skill_id_by_group(50420, 2) -> 504202;
get_skill_id_by_group(50420, 3) -> 504203;
get_skill_id_by_group(50430, 1) -> 504301;
get_skill_id_by_group(50430, 2) -> 504302;
get_skill_id_by_group(50430, 3) -> 504303;
get_skill_id_by_group(50440, 1) -> 504401;
get_skill_id_by_group(50440, 2) -> 504402;
get_skill_id_by_group(50440, 3) -> 504403;
get_skill_id_by_group(50490, 1) -> 504901;
get_skill_id_by_group(50500, 1) -> 505001;
get_skill_id_by_group(50510, 1) -> 505101;
get_skill_id_by_group(50510, 2) -> 505102;
get_skill_id_by_group(50510, 3) -> 505103;
get_skill_id_by_group(50520, 1) -> 505201;
get_skill_id_by_group(50520, 2) -> 505202;
get_skill_id_by_group(50520, 3) -> 505203;
get_skill_id_by_group(50530, 1) -> 505301;
get_skill_id_by_group(50530, 2) -> 505302;
get_skill_id_by_group(50530, 3) -> 505303;
get_skill_id_by_group(50540, 1) -> 505401;
get_skill_id_by_group(50540, 2) -> 505402;
get_skill_id_by_group(50540, 3) -> 505403;
get_skill_id_by_group(50590, 1) -> 505901;
get_skill_id_by_group(50600, 1) -> 506001;
get_skill_id_by_group(50610, 1) -> 506101;
get_skill_id_by_group(50610, 2) -> 506102;
get_skill_id_by_group(50610, 3) -> 506103;
get_skill_id_by_group(50620, 1) -> 506201;
get_skill_id_by_group(50620, 2) -> 506202;
get_skill_id_by_group(50620, 3) -> 506203;
get_skill_id_by_group(50630, 1) -> 506301;
get_skill_id_by_group(50630, 2) -> 506302;
get_skill_id_by_group(50630, 3) -> 506303;
get_skill_id_by_group(50640, 1) -> 506401;
get_skill_id_by_group(50640, 2) -> 506402;
get_skill_id_by_group(50640, 3) -> 506403;
get_skill_id_by_group(50690, 1) -> 506901;
get_skill_id_by_group(50615, 1) -> 506151;
get_skill_id_by_group(50615, 2) -> 506152;
get_skill_id_by_group(50615, 3) -> 506153;
get_skill_id_by_group(50700, 1) -> 507001;
get_skill_id_by_group(50710, 1) -> 507101;
get_skill_id_by_group(50710, 2) -> 507102;
get_skill_id_by_group(50710, 3) -> 507103;
get_skill_id_by_group(50720, 1) -> 507201;
get_skill_id_by_group(50720, 2) -> 507202;
get_skill_id_by_group(50720, 3) -> 507203;
get_skill_id_by_group(50730, 1) -> 507301;
get_skill_id_by_group(50730, 2) -> 507302;
get_skill_id_by_group(50730, 3) -> 507303;
get_skill_id_by_group(50740, 1) -> 507401;
get_skill_id_by_group(50740, 2) -> 507402;
get_skill_id_by_group(50740, 3) -> 507403;
get_skill_id_by_group(50790, 1) -> 507901;
get_skill_id_by_group(50715, 1) -> 507151;
get_skill_id_by_group(50715, 2) -> 507152;
get_skill_id_by_group(50715, 3) -> 507153;
get_skill_id_by_group(50800, 1) -> 508001;
get_skill_id_by_group(50801, 1) -> 508011;
get_skill_id_by_group(50802, 1) -> 508021;
get_skill_id_by_group(50803, 1) -> 508031;
get_skill_id_by_group(50810, 1) -> 508101;
get_skill_id_by_group(50810, 2) -> 508102;
get_skill_id_by_group(50810, 3) -> 508103;
get_skill_id_by_group(50820, 1) -> 508201;
get_skill_id_by_group(50820, 2) -> 508202;
get_skill_id_by_group(50820, 3) -> 508203;
get_skill_id_by_group(50830, 1) -> 508301;
get_skill_id_by_group(50830, 2) -> 508302;
get_skill_id_by_group(50830, 3) -> 508303;
get_skill_id_by_group(50840, 1) -> 508401;
get_skill_id_by_group(50840, 2) -> 508402;
get_skill_id_by_group(50840, 3) -> 508403;
get_skill_id_by_group(50890, 1) -> 508901;
get_skill_id_by_group(50900, 1) -> 509001;
get_skill_id_by_group(50901, 1) -> 509011;
get_skill_id_by_group(50902, 1) -> 509021;
get_skill_id_by_group(50903, 1) -> 509031;
get_skill_id_by_group(50910, 1) -> 509101;
get_skill_id_by_group(50910, 2) -> 509102;
get_skill_id_by_group(50910, 3) -> 509103;
get_skill_id_by_group(50920, 1) -> 509201;
get_skill_id_by_group(50920, 2) -> 509202;
get_skill_id_by_group(50920, 3) -> 509203;
get_skill_id_by_group(50930, 1) -> 509301;
get_skill_id_by_group(50930, 2) -> 509302;
get_skill_id_by_group(50930, 3) -> 509303;
get_skill_id_by_group(50940, 1) -> 509401;
get_skill_id_by_group(50940, 2) -> 509402;
get_skill_id_by_group(50940, 3) -> 509403;
get_skill_id_by_group(50990, 1) -> 509901;
get_skill_id_by_group(51000, 1) -> 510001;
get_skill_id_by_group(51080, 1) -> 510801;
get_skill_id_by_group(51010, 1) -> 510101;
get_skill_id_by_group(51010, 2) -> 510102;
get_skill_id_by_group(51010, 3) -> 510103;
get_skill_id_by_group(51020, 1) -> 510201;
get_skill_id_by_group(51020, 2) -> 510202;
get_skill_id_by_group(51020, 3) -> 510203;
get_skill_id_by_group(51030, 1) -> 510301;
get_skill_id_by_group(51030, 2) -> 510302;
get_skill_id_by_group(51030, 3) -> 510303;
get_skill_id_by_group(51031, 1) -> 510311;
get_skill_id_by_group(51032, 2) -> 510321;
get_skill_id_by_group(51033, 3) -> 510331;
get_skill_id_by_group(51040, 1) -> 510401;
get_skill_id_by_group(51040, 2) -> 510402;
get_skill_id_by_group(51040, 3) -> 510403;
get_skill_id_by_group(51100, 1) -> 511001;
get_skill_id_by_group(51110, 1) -> 511101;
get_skill_id_by_group(51110, 2) -> 511102;
get_skill_id_by_group(51110, 3) -> 511103;
get_skill_id_by_group(51120, 1) -> 511201;
get_skill_id_by_group(51120, 2) -> 511202;
get_skill_id_by_group(51120, 3) -> 511203;
get_skill_id_by_group(51130, 1) -> 511301;
get_skill_id_by_group(51130, 2) -> 511302;
get_skill_id_by_group(51130, 3) -> 511303;
get_skill_id_by_group(51140, 1) -> 511401;
get_skill_id_by_group(51140, 2) -> 511402;
get_skill_id_by_group(51140, 3) -> 511403;
get_skill_id_by_group(51190, 1) -> 511901;
get_skill_id_by_group(51200, 1) -> 512001;
get_skill_id_by_group(51210, 1) -> 512101;
get_skill_id_by_group(51210, 2) -> 512102;
get_skill_id_by_group(51210, 3) -> 512103;
get_skill_id_by_group(51220, 1) -> 512201;
get_skill_id_by_group(51220, 2) -> 512202;
get_skill_id_by_group(51220, 3) -> 512203;
get_skill_id_by_group(51230, 1) -> 512301;
get_skill_id_by_group(51230, 2) -> 512302;
get_skill_id_by_group(51230, 3) -> 512303;
get_skill_id_by_group(51231, 1) -> 512311;
get_skill_id_by_group(51231, 2) -> 512312;
get_skill_id_by_group(51231, 3) -> 512313;
get_skill_id_by_group(51232, 1) -> 512321;
get_skill_id_by_group(51232, 2) -> 512322;
get_skill_id_by_group(51232, 3) -> 512323;
get_skill_id_by_group(51233, 1) -> 512331;
get_skill_id_by_group(51233, 2) -> 512332;
get_skill_id_by_group(51233, 3) -> 512333;
get_skill_id_by_group(51240, 1) -> 512401;
get_skill_id_by_group(51240, 2) -> 512402;
get_skill_id_by_group(51240, 3) -> 512403;
get_skill_id_by_group(51300, 1) -> 513001;
get_skill_id_by_group(51310, 1) -> 513101;
get_skill_id_by_group(51310, 2) -> 513102;
get_skill_id_by_group(51310, 3) -> 513103;
get_skill_id_by_group(51320, 1) -> 513201;
get_skill_id_by_group(51320, 2) -> 513202;
get_skill_id_by_group(51320, 3) -> 513203;
get_skill_id_by_group(51330, 1) -> 513301;
get_skill_id_by_group(51330, 2) -> 513302;
get_skill_id_by_group(51330, 3) -> 513303;
get_skill_id_by_group(51335, 1) -> 513351;
get_skill_id_by_group(51335, 2) -> 513352;
get_skill_id_by_group(51335, 3) -> 513353;
get_skill_id_by_group(51340, 1) -> 513401;
get_skill_id_by_group(51340, 2) -> 513402;
get_skill_id_by_group(51340, 3) -> 513403;
get_skill_id_by_group(51350, 1) -> 513501;
get_skill_id_by_group(51350, 2) -> 513502;
get_skill_id_by_group(51350, 3) -> 513503;
get_skill_id_by_group(51400, 1) -> 514001;
get_skill_id_by_group(51410, 1) -> 514101;
get_skill_id_by_group(51410, 2) -> 514102;
get_skill_id_by_group(51410, 3) -> 514103;
get_skill_id_by_group(51420, 1) -> 514201;
get_skill_id_by_group(51420, 2) -> 514202;
get_skill_id_by_group(51420, 3) -> 514203;
get_skill_id_by_group(51430, 1) -> 514301;
get_skill_id_by_group(51430, 2) -> 514302;
get_skill_id_by_group(51430, 3) -> 514303;
get_skill_id_by_group(51440, 1) -> 514401;
get_skill_id_by_group(51440, 2) -> 514402;
get_skill_id_by_group(51440, 3) -> 514403;
get_skill_id_by_group(51490, 1) -> 514901;
get_skill_id_by_group(51500, 1) -> 515001;
get_skill_id_by_group(51510, 1) -> 515101;
get_skill_id_by_group(51510, 2) -> 515102;
get_skill_id_by_group(51510, 3) -> 515103;
get_skill_id_by_group(51520, 1) -> 515201;
get_skill_id_by_group(51520, 2) -> 515202;
get_skill_id_by_group(51520, 3) -> 515203;
get_skill_id_by_group(51530, 1) -> 515301;
get_skill_id_by_group(51530, 2) -> 515302;
get_skill_id_by_group(51530, 3) -> 515303;
get_skill_id_by_group(51540, 1) -> 515401;
get_skill_id_by_group(51540, 2) -> 515402;
get_skill_id_by_group(51540, 3) -> 515403;
get_skill_id_by_group(51590, 1) -> 515901;
get_skill_id_by_group(51535, 1) -> 515351;
get_skill_id_by_group(51535, 2) -> 515352;
get_skill_id_by_group(51535, 3) -> 515353;
get_skill_id_by_group(51600, 1) -> 516001;
get_skill_id_by_group(51610, 1) -> 516101;
get_skill_id_by_group(51610, 2) -> 516102;
get_skill_id_by_group(51610, 3) -> 516103;
get_skill_id_by_group(51620, 1) -> 516201;
get_skill_id_by_group(51620, 2) -> 516202;
get_skill_id_by_group(51620, 3) -> 516203;
get_skill_id_by_group(51630, 1) -> 516301;
get_skill_id_by_group(51630, 2) -> 516302;
get_skill_id_by_group(51630, 3) -> 516303;
get_skill_id_by_group(51640, 1) -> 516401;
get_skill_id_by_group(51640, 2) -> 516402;
get_skill_id_by_group(51640, 3) -> 516403;
get_skill_id_by_group(51690, 1) -> 516901;
get_skill_id_by_group(51601, 1) -> 516011;
get_skill_id_by_group(51611, 1) -> 516111;
get_skill_id_by_group(51611, 2) -> 516112;
get_skill_id_by_group(51611, 3) -> 516113;
get_skill_id_by_group(51631, 1) -> 516311;
get_skill_id_by_group(51631, 2) -> 516312;
get_skill_id_by_group(51631, 3) -> 516313;
get_skill_id_by_group(51602, 1) -> 516021;
get_skill_id_by_group(51612, 1) -> 516121;
get_skill_id_by_group(51612, 2) -> 516122;
get_skill_id_by_group(51612, 3) -> 516123;
get_skill_id_by_group(51632, 1) -> 516321;
get_skill_id_by_group(51632, 2) -> 516322;
get_skill_id_by_group(51632, 3) -> 516323;
get_skill_id_by_group(51700, 1) -> 517001;
get_skill_id_by_group(51710, 1) -> 517101;
get_skill_id_by_group(51710, 2) -> 517102;
get_skill_id_by_group(51710, 3) -> 517103;
get_skill_id_by_group(51720, 1) -> 517201;
get_skill_id_by_group(51720, 2) -> 517202;
get_skill_id_by_group(51720, 3) -> 517203;
get_skill_id_by_group(51730, 1) -> 517301;
get_skill_id_by_group(51730, 2) -> 517302;
get_skill_id_by_group(51730, 3) -> 517303;
get_skill_id_by_group(51735, 1) -> 517351;
get_skill_id_by_group(51735, 2) -> 517352;
get_skill_id_by_group(51735, 3) -> 517353;
get_skill_id_by_group(51740, 1) -> 517401;
get_skill_id_by_group(51740, 2) -> 517402;
get_skill_id_by_group(51740, 3) -> 517403;
get_skill_id_by_group(51790, 1) -> 517901;
get_skill_id_by_group(51800, 1) -> 518001;
get_skill_id_by_group(51810, 1) -> 518101;
get_skill_id_by_group(51810, 2) -> 518102;
get_skill_id_by_group(51810, 3) -> 518103;
get_skill_id_by_group(51820, 1) -> 518201;
get_skill_id_by_group(51820, 2) -> 518202;
get_skill_id_by_group(51820, 3) -> 518203;
get_skill_id_by_group(51830, 1) -> 518301;
get_skill_id_by_group(51830, 2) -> 518302;
get_skill_id_by_group(51830, 3) -> 518303;
get_skill_id_by_group(51840, 1) -> 518401;
get_skill_id_by_group(51840, 2) -> 518402;
get_skill_id_by_group(51840, 3) -> 518403;
get_skill_id_by_group(51890, 1) -> 518901;
get_skill_id_by_group(51900, 1) -> 519001;
get_skill_id_by_group(51910, 1) -> 519101;
get_skill_id_by_group(51910, 2) -> 519102;
get_skill_id_by_group(51910, 3) -> 519103;
get_skill_id_by_group(51920, 1) -> 519201;
get_skill_id_by_group(51920, 2) -> 519202;
get_skill_id_by_group(51920, 3) -> 519203;
get_skill_id_by_group(51930, 1) -> 519301;
get_skill_id_by_group(51930, 2) -> 519302;
get_skill_id_by_group(51930, 3) -> 519303;
get_skill_id_by_group(51940, 1) -> 519401;
get_skill_id_by_group(51940, 2) -> 519402;
get_skill_id_by_group(51940, 3) -> 519403;
get_skill_id_by_group(51915, 1) -> 519151;
get_skill_id_by_group(51915, 2) -> 519152;
get_skill_id_by_group(51915, 3) -> 519153;
get_skill_id_by_group(51990, 1) -> 519901;
get_skill_id_by_group(52000, 1) -> 520001;
get_skill_id_by_group(52010, 1) -> 520101;
get_skill_id_by_group(52010, 2) -> 520102;
get_skill_id_by_group(52010, 3) -> 520103;
get_skill_id_by_group(52020, 1) -> 520201;
get_skill_id_by_group(52020, 2) -> 520202;
get_skill_id_by_group(52020, 3) -> 520203;
get_skill_id_by_group(52030, 1) -> 520301;
get_skill_id_by_group(52030, 2) -> 520302;
get_skill_id_by_group(52030, 3) -> 520303;
get_skill_id_by_group(52040, 1) -> 520401;
get_skill_id_by_group(52040, 2) -> 520402;
get_skill_id_by_group(52040, 3) -> 520403;
get_skill_id_by_group(52050, 1) -> 520501;
get_skill_id_by_group(52050, 2) -> 520502;
get_skill_id_by_group(52050, 3) -> 520503;
get_skill_id_by_group(52039, 1) -> 520399;
get_skill_id_by_group(52090, 1) -> 520901;
get_skill_id_by_group(52100, 1) -> 521001;
get_skill_id_by_group(52180, 1) -> 521801;
get_skill_id_by_group(52110, 1) -> 521101;
get_skill_id_by_group(52110, 2) -> 521102;
get_skill_id_by_group(52110, 3) -> 521103;
get_skill_id_by_group(52120, 1) -> 521201;
get_skill_id_by_group(52120, 2) -> 521202;
get_skill_id_by_group(52120, 3) -> 521203;
get_skill_id_by_group(52130, 1) -> 521301;
get_skill_id_by_group(52130, 2) -> 521302;
get_skill_id_by_group(52130, 3) -> 521303;
get_skill_id_by_group(52140, 1) -> 521401;
get_skill_id_by_group(52140, 2) -> 521402;
get_skill_id_by_group(52140, 3) -> 521403;
get_skill_id_by_group(52150, 1) -> 521501;
get_skill_id_by_group(52150, 2) -> 521502;
get_skill_id_by_group(52150, 3) -> 521503;
get_skill_id_by_group(52139, 1) -> 521399;
get_skill_id_by_group(52190, 1) -> 521901;
get_skill_id_by_group(52200, 1) -> 522001;
get_skill_id_by_group(52280, 1) -> 522801;
get_skill_id_by_group(52210, 1) -> 522101;
get_skill_id_by_group(52210, 2) -> 522102;
get_skill_id_by_group(52210, 3) -> 522103;
get_skill_id_by_group(52211, 10) -> 522111;
get_skill_id_by_group(52212, 10) -> 522121;
get_skill_id_by_group(52220, 1) -> 522201;
get_skill_id_by_group(52220, 2) -> 522202;
get_skill_id_by_group(52220, 3) -> 522203;
get_skill_id_by_group(52230, 1) -> 522301;
get_skill_id_by_group(52230, 2) -> 522302;
get_skill_id_by_group(52230, 3) -> 522303;
get_skill_id_by_group(52240, 1) -> 522401;
get_skill_id_by_group(52240, 2) -> 522402;
get_skill_id_by_group(52240, 3) -> 522403;
get_skill_id_by_group(52290, 1) -> 522901;
get_skill_id_by_group(52300, 1) -> 523001;
get_skill_id_by_group(52310, 1) -> 523101;
get_skill_id_by_group(52310, 2) -> 523102;
get_skill_id_by_group(52310, 3) -> 523103;
get_skill_id_by_group(52320, 1) -> 523201;
get_skill_id_by_group(52320, 2) -> 523202;
get_skill_id_by_group(52320, 3) -> 523203;
get_skill_id_by_group(52330, 1) -> 523301;
get_skill_id_by_group(52330, 2) -> 523302;
get_skill_id_by_group(52330, 3) -> 523303;
get_skill_id_by_group(52340, 1) -> 523401;
get_skill_id_by_group(52340, 2) -> 523402;
get_skill_id_by_group(52340, 3) -> 523403;
get_skill_id_by_group(52390, 1) -> 523901;
get_skill_id_by_group(52400, 1) -> 524001;
get_skill_id_by_group(52410, 1) -> 524101;
get_skill_id_by_group(52410, 2) -> 524102;
get_skill_id_by_group(52410, 3) -> 524103;
get_skill_id_by_group(52420, 1) -> 524201;
get_skill_id_by_group(52420, 2) -> 524202;
get_skill_id_by_group(52420, 3) -> 524203;
get_skill_id_by_group(52430, 1) -> 524301;
get_skill_id_by_group(52430, 2) -> 524302;
get_skill_id_by_group(52430, 3) -> 524303;
get_skill_id_by_group(52440, 1) -> 524401;
get_skill_id_by_group(52440, 2) -> 524402;
get_skill_id_by_group(52440, 3) -> 524403;
get_skill_id_by_group(52490, 1) -> 524901;
get_skill_id_by_group(52500, 1) -> 525001;
get_skill_id_by_group(52580, 1) -> 525801;
get_skill_id_by_group(52510, 1) -> 525101;
get_skill_id_by_group(52510, 2) -> 525102;
get_skill_id_by_group(52510, 3) -> 525103;
get_skill_id_by_group(52520, 1) -> 525201;
get_skill_id_by_group(52520, 2) -> 525202;
get_skill_id_by_group(52520, 3) -> 525203;
get_skill_id_by_group(52530, 1) -> 525301;
get_skill_id_by_group(52530, 2) -> 525302;
get_skill_id_by_group(52530, 3) -> 525303;
get_skill_id_by_group(52540, 1) -> 525401;
get_skill_id_by_group(52540, 2) -> 525402;
get_skill_id_by_group(52540, 3) -> 525403;
get_skill_id_by_group(52590, 1) -> 525901;
get_skill_id_by_group(52600, 1) -> 526001;
get_skill_id_by_group(52610, 1) -> 526101;
get_skill_id_by_group(52610, 2) -> 526102;
get_skill_id_by_group(52610, 3) -> 526103;
get_skill_id_by_group(52620, 1) -> 526201;
get_skill_id_by_group(52620, 2) -> 526202;
get_skill_id_by_group(52620, 3) -> 526203;
get_skill_id_by_group(52630, 1) -> 526301;
get_skill_id_by_group(52630, 2) -> 526302;
get_skill_id_by_group(52630, 3) -> 526303;
get_skill_id_by_group(52640, 1) -> 526401;
get_skill_id_by_group(52640, 2) -> 526402;
get_skill_id_by_group(52640, 3) -> 526403;
get_skill_id_by_group(52690, 1) -> 526901;
get_skill_id_by_group(52700, 1) -> 527001;
get_skill_id_by_group(52710, 1) -> 527101;
get_skill_id_by_group(52710, 2) -> 527102;
get_skill_id_by_group(52710, 3) -> 527103;
get_skill_id_by_group(52720, 1) -> 527201;
get_skill_id_by_group(52720, 2) -> 527202;
get_skill_id_by_group(52720, 3) -> 527203;
get_skill_id_by_group(52730, 1) -> 527301;
get_skill_id_by_group(52730, 2) -> 527302;
get_skill_id_by_group(52730, 3) -> 527303;
get_skill_id_by_group(52740, 1) -> 527401;
get_skill_id_by_group(52740, 2) -> 527402;
get_skill_id_by_group(52740, 3) -> 527403;
get_skill_id_by_group(52800, 1) -> 528001;
get_skill_id_by_group(52810, 1) -> 528101;
get_skill_id_by_group(52810, 2) -> 528102;
get_skill_id_by_group(52810, 3) -> 528103;
get_skill_id_by_group(52820, 1) -> 528201;
get_skill_id_by_group(52820, 2) -> 528202;
get_skill_id_by_group(52820, 3) -> 528203;
get_skill_id_by_group(52830, 1) -> 528301;
get_skill_id_by_group(52830, 2) -> 528302;
get_skill_id_by_group(52830, 3) -> 528303;
get_skill_id_by_group(52840, 1) -> 528401;
get_skill_id_by_group(52840, 2) -> 528402;
get_skill_id_by_group(52840, 3) -> 528403;
get_skill_id_by_group(52850, 1) -> 528501;
get_skill_id_by_group(52850, 1) -> 528502;
get_skill_id_by_group(52850, 1) -> 528503;
get_skill_id_by_group(_Id, _Lev) -> undefined.