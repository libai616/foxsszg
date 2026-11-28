%%----------------------------------------------------
%% 此文件由数据工具生成 mon_ai_data.xml
%% 怪物AI配置
%%----------------------------------------------------
-module(mon_ai_data).
-export([
	get_ai/1
]).
-include("combat.hrl").
-include("common.hrl").

get_ai(93006) ->   [	#mon_ai{
		bid = 93006
		,name = ?T("黑龙攻击气泡")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 52110
		,talk_target = actor
		,talk_content = ?T("无人可挡，摧毁直线全部目标")
	}];
get_ai(93005) ->   [	#mon_ai{
		bid = 93005
		,name = ?T("娜迦公主提升我方攻击气泡")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 97730
		,talk_target = actor
		,talk_content = ?T("感受力量吧，我方攻击提高")
	}];
get_ai(93004) ->   [	#mon_ai{
		bid = 93004
		,name = ?T("冰雪女王减速气泡")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 97010
		,talk_target = actor
		,talk_content = ?T("降速，你将更晚出手")
	}];
get_ai(93003) ->   [	#mon_ai{
		bid = 93003
		,name = ?T("艾蕾莉亚破甲气泡")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 96710
		,talk_target = actor
		,talk_content = ?T("破甲，你将承受更高伤害")
	}];
get_ai(93002) ->   [	#mon_ai{
		bid = 93002
		,name = ?T("耶梦加得冰冻对面时的气泡")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 96530
		,talk_target = actor
		,talk_content = ?T("冰冻，你将无法动弹")
	}];
get_ai(93001) ->   [	#mon_ai{
		bid = 93001
		,name = ?T("风王攻击时的气泡")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 96110
		,talk_target = actor
		,talk_content = ?T("风克水，我能造成更高的伤害")
	}];
get_ai(92004) ->   [	#mon_ai{
		bid = 92004
		,name = ?T("新手剧情第2关潘多拉")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 50510
		,talk_target = actor
		,talk_content = ?T("请重现诸神的荣耀吧")
	}, 	#mon_ai{
		bid = 92004
		,name = ?T("新手剧情第2关潘多拉")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 50500
		,talk_target = actor
	}];
get_ai(91004) ->   [	#mon_ai{
		bid = 91004
		,name = ?T("拉斐尔展示")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 51410
		,talk_target = actor
		,talk_content = ?T("接受光明的洗礼")
	}, 	#mon_ai{
		bid = 91004
		,name = ?T("拉斐尔展示")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 51430
		,talk_target = actor
		,talk_content = ?T("圣光之力会护佑我们")
	}, 	#mon_ai{
		bid = 91004
		,name = ?T("拉斐尔展示")
		,ai = 3
		,is_loop = false
		,condition = [{round,'=',3}]
		,rate = 1000
		,skill_id = 51400
		,talk_target = actor
	}, 	#mon_ai{
		bid = 91004
		,name = ?T("拉斐尔展示")
		,ai = 4
		,is_loop = false
		,condition = [{round,'=',4}]
		,rate = 1000
		,skill_id = 51400
		,talk_target = actor
	}];
get_ai(91003) ->   [	#mon_ai{
		bid = 91003
		,name = ?T("耶梦加得展示")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 15310
		,talk_target = target
		,talk_content = ?T("品尝孤独吧")
	}];
get_ai(91002) ->   [	#mon_ai{
		bid = 91002
		,name = ?T("耶梦加得展示")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 50610
		,talk_target = actor
	}, 	#mon_ai{
		bid = 91002
		,name = ?T("耶梦加得展示")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 50630
		,talk_target = target
		,talk_content = ?T("苍蓝之梦庇佑着我")
	}];
get_ai(91001) ->   [	#mon_ai{
		bid = 91001
		,name = ?T("耶梦加得展示")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 93010
		,talk_target = actor
		,talk_content = ?T("品尝孤独吧")
	}, 	#mon_ai{
		bid = 91001
		,name = ?T("耶梦加得展示")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 93030
		,talk_target = actor
		,talk_content = ?T("感受中庭之蛇的愤怒！")
	}];
get_ai(90011) ->   [	#mon_ai{
		bid = 90011
		,name = ?T("100个人BOSS")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 22220
		,talk_target = actor
		,talk_content = ?T("来吧，地狱的访客们")
	}];
get_ai(90010) ->   [	#mon_ai{
		bid = 90010
		,name = ?T("90个人BOSS")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90010
		,talk_target = actor
		,talk_content = ?T("抽三个幸运对手，获得砸火球一次")
	}, 	#mon_ai{
		bid = 90010
		,name = ?T("90个人BOSS")
		,ai = 2
		,is_loop = true
		,condition = [{self,hp_per,'<',1000},{self,hp_per,'>',500}]
		,rate = 1000
		,skill_id = 90010
		,talk_target = actor
		,talk_content = ?T("来来来，再抽一次")
	}, 	#mon_ai{
		bid = 90010
		,name = ?T("90个人BOSS")
		,ai = 3
		,is_loop = false
		,condition = [{self,hp_per,'<',500},{self,hp_per,'>',150}]
		,rate = 1000
		,skill_id = 90011
		,talk_target = actor
		,talk_content = ?T("转发这团火焰，抽四个幸运对手砸一次")
	}, 	#mon_ai{
		bid = 90010
		,name = ?T("90个人BOSS")
		,ai = 4
		,is_loop = true
		,condition = [{self,hp_per,'<',500},{self,hp_per,'>',150}]
		,rate = 1000
		,skill_id = 90011
		,talk_target = actor
		,talk_content = ?T("来来来，再抽一次")
	}, 	#mon_ai{
		bid = 90010
		,name = ?T("90个人BOSS")
		,ai = 5
		,is_loop = false
		,condition = [{self,hp_per,'<',150},{self,hp_per,'>',0}]
		,rate = 1000
		,skill_id = 90012
		,talk_target = actor
		,talk_content = ?T("不用转发了，全部都砸一次")
	}, 	#mon_ai{
		bid = 90010
		,name = ?T("90个人BOSS")
		,ai = 6
		,is_loop = true
		,condition = [{self,hp_per,'<',150},{self,hp_per,'>',0}]
		,rate = 1000
		,skill_id = 90012
		,talk_target = actor
		,talk_content = ?T("一人一发，永不落空")
	}];
get_ai(90009) ->   [	#mon_ai{
		bid = 90009
		,name = ?T("80个人BOSS梅林")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 24310
		,talk_target = actor
		,talk_content = ?T("前排稳固，法师就是可以肆意输出！")
	}];
get_ai(90008) ->   [	#mon_ai{
		bid = 90008
		,name = ?T("80个人BOSS剑士")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 20910
		,talk_target = actor
		,talk_content = ?T("提尔是坚不可摧的")
	}];
get_ai(90007) ->   [	#mon_ai{
		bid = 90007
		,name = ?T("80个人BOSS提尔")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90017
		,talk_target = actor
		,talk_content = ?T("你能顶着输出打死我就算你赢！")
	}];
get_ai(90006) ->   [	#mon_ai{
		bid = 90006
		,name = ?T("70个人BOSS开场")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 24210
		,talk_target = actor
		,talk_content = ?T("我来抓你了")
	}];
get_ai(90005) ->   [	#mon_ai{
		bid = 90005
		,name = ?T("60个人BOSS开场")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90013
		,talk_target = actor
		,talk_content = ?T("刺向跑不动的敌人，不是天经地义吗？！")
	}, 	#mon_ai{
		bid = 90005
		,name = ?T("60个人BOSS开场")
		,ai = 2
		,is_loop = false
		,condition = [{round,'>=',2}]
		,rate = 1000
		,skill_id = 90014
		,talk_target = actor
		,talk_content = ?T("折断尖锐的矛带来胜利!")
	}, 	#mon_ai{
		bid = 90005
		,name = ?T("60个人BOSS开场")
		,ai = 3
		,is_loop = false
		,condition = [{round,'>=',3}]
		,rate = 1000
		,skill_id = 90013
		,talk_target = actor
		,talk_content = ?T("脆弱的防守我来击破！")
	}];
get_ai(90004) ->   [	#mon_ai{
		bid = 90004
		,name = ?T("50个人BOSS狂暴")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90009
		,talk_target = actor
		,talk_content = ?T("凡人，耀眼的羽翼是我实力的象征！")
	}, 	#mon_ai{
		bid = 90004
		,name = ?T("50个人BOSS狂暴")
		,ai = 2
		,is_loop = false
		,condition = [{round,'>=',5}]
		,rate = 1000
		,skill_id = 90007
		,talk_target = actor
		,talk_content = ?T("我找到你们的弱点了！")
	}];
get_ai(90003) ->   [	#mon_ai{
		bid = 90003
		,name = ?T("40个人精灵王子")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 20410
		,talk_target = actor
		,talk_content = ?T("这就要实战了吗！？？")
	}];
get_ai(90002) ->   [	#mon_ai{
		bid = 90002
		,name = ?T("40个人月之骑士")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 20720
		,talk_target = actor
		,talk_content = ?T("箭术要身眼合一，懂了吗，王子殿下？")
	}];
get_ai(90001) ->   [	#mon_ai{
		bid = 90001
		,name = ?T("40个人游侠")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 22120
		,talk_target = actor
		,talk_content = ?T("身手敏捷是第一要位，懂了吗，王子殿下？")
	}];
get_ai(90000) ->   [	#mon_ai{
		bid = 90000
		,name = ?T("30级世界BOSS")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90001
		,talk_target = actor
		,talk_content = ?T("你们就是我新的冰雕收藏吗")
	}];
get_ai(30003) ->   [	#mon_ai{
		bid = 30003
		,name = ?T("剧情1章10节-雅典娜")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 15010
		,talk_target = actor
		,talk_content = ?T("区区几个冒险者，我一招就能让你们全部受伤！")
	}, 	#mon_ai{
		bid = 30003
		,name = ?T("剧情1章10节-雅典娜")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 15020
		,talk_target = actor
		,talk_content = ?T("血量太低，受伤会更严重噢！")
	}];
get_ai(30002) ->   [	#mon_ai{
		bid = 30002
		,name = ?T("剧情1章09节-奥丁")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 20310
		,talk_target = actor
		,talk_content = ?T("前面的冒险者，都来攻击我吧！")
	}];
get_ai(30001) ->   [	#mon_ai{
		bid = 30001
		,name = ?T("剧情1章06节-月之祭司")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 24510
		,talk_target = actor
		,talk_content = ?T("接受明月的祝福，生命将得以恢复。")
	}];
get_ai(30000) ->   [	#mon_ai{
		bid = 30000
		,name = ?T("剧情1章03节-剑豪卡赞")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 20910
		,talk_target = actor
		,talk_content = ?T("对面的小子，来和我比比剑如何？")
	}, 	#mon_ai{
		bid = 30000
		,name = ?T("剧情1章03节-剑豪卡赞")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 20920
		,talk_target = actor
		,talk_content = ?T("接下我这全力一剑，下回合我就无法行动了")
	}];
get_ai(20019) ->   [	#mon_ai{
		bid = 20019
		,name = ?T("星命塔-190")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 21810
		,talk_target = actor
		,talk_content = ?T("打了我，似乎你们更伤喔！")
	}];
get_ai(20018) ->   [	#mon_ai{
		bid = 20018
		,name = ?T("星命塔-180")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90123
		,talk_target = actor
		,talk_content = ?T("来到精灵一族的地方，禁止造成高额伤害喔！")
	}, 	#mon_ai{
		bid = 20018
		,name = ?T("星命塔-180")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',5}]
		,rate = 1000
		,skill_id = 90123
		,talk_target = actor
		,talk_content = ?T("啊呀呀，你们还是不听话啊")
	}, 	#mon_ai{
		bid = 20018
		,name = ?T("星命塔-180")
		,ai = 3
		,is_loop = false
		,condition = [{round,'=',9}]
		,rate = 1000
		,skill_id = 90123
		,talk_target = actor
		,talk_content = ?T("你们似乎攻不破我的防守喔")
	}];
get_ai(20017) ->   [	#mon_ai{
		bid = 20017
		,name = ?T("星命塔-170")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90120
		,talk_target = actor
		,talk_content = ?T("我的守护者，出来吧")
	}, 	#mon_ai{
		bid = 20017
		,name = ?T("星命塔-170")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 90121
		,talk_target = actor
		,talk_content = ?T("我的召唤兽，也出来吧！")
	}, 	#mon_ai{
		bid = 20017
		,name = ?T("星命塔-170")
		,ai = 3
		,is_loop = false
		,condition = [{round,'=',3}]
		,rate = 1000
		,skill_id = 90122
		,talk_target = actor
		,talk_content = ?T("分身之术！")
	}];
get_ai(20016) ->   [	#mon_ai{
		bid = 20016
		,name = ?T("星命塔-160")
		,ai = 1
		,is_loop = true
		,condition = [{self,hp_per,'>',500},{self,hp_per,'<',1000}]
		,rate = 1000
		,skill_id = 90119
		,talk_target = actor
		,talk_content = ?T("惹怒我，就要承受我的怒火！")
	}];
get_ai(20015) ->   [	#mon_ai{
		bid = 20015
		,name = ?T("星命塔-140")
		,ai = 1
		,is_loop = true
		,condition = [{ally_dead, 201393}]
		,rate = 1000
		,skill_id = 90118
		,talk_target = actor
		,talk_content = ?T("起来吧，弟弟")
	}, 	#mon_ai{
		bid = 20015
		,name = ?T("星命塔-140")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 15220
		,talk_target = actor
		,talk_content = ?T("兄弟在一起，谁也不怕！")
	}];
get_ai(20014) ->   [	#mon_ai{
		bid = 20014
		,name = ?T("星命塔-140")
		,ai = 1
		,is_loop = true
		,condition = [{ally_dead, 201394}]
		,rate = 1000
		,skill_id = 90117
		,talk_target = actor
		,talk_content = ?T("动用冥界的力量复活你吧！")
	}, 	#mon_ai{
		bid = 20014
		,name = ?T("星命塔-140")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 21410
		,talk_target = actor
		,talk_content = ?T("光明和黑暗并存，所向披靡")
	}];
get_ai(20013) ->   [	#mon_ai{
		bid = 20013
		,name = ?T("星命塔-130")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90116
		,talk_target = actor
		,talk_content = ?T("海洋的力量保护着后排不受任何伤害")
	}, 	#mon_ai{
		bid = 20013
		,name = ?T("星命塔-130")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',9}]
		,rate = 1000
		,skill_id = 90116
		,talk_target = actor
		,talk_content = ?T("再来一次海洋护盾吧！")
	}];
get_ai(20012) ->   [	#mon_ai{
		bid = 20012
		,name = ?T("星命塔-120")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90115
		,talk_target = actor
		,talk_content = ?T("大自然会保护大家的！")
	}, 	#mon_ai{
		bid = 20012
		,name = ?T("星命塔-120")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',5}]
		,rate = 1000
		,skill_id = 90115
		,talk_target = actor
		,talk_content = ?T("大自然会保护大家的！")
	}, 	#mon_ai{
		bid = 20012
		,name = ?T("星命塔-120")
		,ai = 3
		,is_loop = false
		,condition = [{round,'=',9}]
		,rate = 1000
		,skill_id = 90115
		,talk_target = actor
		,talk_content = ?T("大自然会保护大家的！")
	}];
get_ai(20011) ->   [	#mon_ai{
		bid = 20011
		,name = ?T("星命塔-110")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90113
		,talk_target = actor
		,talk_content = ?T("出来吧，献祭出来的怪物")
	}, 	#mon_ai{
		bid = 20011
		,name = ?T("星命塔-110")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 90114
		,talk_target = actor
		,talk_content = ?T("我的召唤物不止一个")
	}];
get_ai(20010) ->   [	#mon_ai{
		bid = 20010
		,name = ?T("星命塔-100")
		,ai = 1
		,is_loop = true
		,condition = [{self,hp_per,'>',500},{self,hp_per,'<',1000}]
		,rate = 1000
		,skill_id = 90108
		,talk_target = actor
		,talk_content = ?T("毒蛇之吻！")
	}];
get_ai(20009) ->   [	#mon_ai{
		bid = 20009
		,name = ?T("星命塔-90")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90107
		,talk_target = actor
		,talk_content = ?T("伤害都集中在我身上吧！")
	}, 	#mon_ai{
		bid = 20009
		,name = ?T("星命塔-90")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 24100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 20009
		,name = ?T("星命塔-90")
		,ai = 3
		,is_loop = false
		,condition = [{round,'=',3}]
		,rate = 1000
		,skill_id = 24100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 20009
		,name = ?T("星命塔-90")
		,ai = 4
		,is_loop = false
		,condition = [{round,'=',4}]
		,rate = 1000
		,skill_id = 24100
		,talk_target = actor
	}];
get_ai(20008) ->   [	#mon_ai{
		bid = 20008
		,name = ?T("星命塔-80双子")
		,ai = 1
		,is_loop = true
		,condition = [{ally_dead, 200194}]
		,rate = 1000
		,skill_id = 90112
		,talk_target = actor
		,talk_content = ?T("就算进入了冥界,你还是不死的！")
	}, 	#mon_ai{
		bid = 20008
		,name = ?T("星命塔-80双子")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 22220
		,talk_target = actor
		,talk_content = ?T("休想击败我们2个")
	}];
get_ai(20007) ->   [	#mon_ai{
		bid = 20007
		,name = ?T("星命塔-80双子")
		,ai = 1
		,is_loop = true
		,condition = [{ally_dead, 200194}]
		,rate = 1000
		,skill_id = 90111
		,talk_target = actor
		,talk_content = ?T("以智慧女神的名义,复活你！")
	}, 	#mon_ai{
		bid = 20007
		,name = ?T("星命塔-80双子")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 15010
		,talk_target = actor
		,talk_content = ?T("黑暗和光明是相互的")
	}];
get_ai(20006) ->   [	#mon_ai{
		bid = 20006
		,name = ?T("星命塔-70")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 20110
		,talk_target = actor
		,talk_content = ?T("你们打我，自己不疼吗？")
	}];
get_ai(20005) ->   [	#mon_ai{
		bid = 20005
		,name = ?T("星命塔-免伤")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90106
		,talk_target = actor
		,talk_content = ?T("我能守护所有队友！")
	}, 	#mon_ai{
		bid = 20005
		,name = ?T("星命塔-免伤")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',5}]
		,rate = 1000
		,skill_id = 90106
		,talk_target = actor
		,talk_content = ?T("我能守护所有队友！")
	}, 	#mon_ai{
		bid = 20005
		,name = ?T("星命塔-免伤")
		,ai = 3
		,is_loop = false
		,condition = [{round,'=',9}]
		,rate = 1000
		,skill_id = 90106
		,talk_target = actor
		,talk_content = ?T("我能守护所有队友！")
	}];
get_ai(20004) ->   [	#mon_ai{
		bid = 20004
		,name = ?T("星命塔-召唤")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90109
		,talk_target = actor
		,talk_content = ?T("出现吧，我的坐骑")
	}, 	#mon_ai{
		bid = 20004
		,name = ?T("星命塔-召唤")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 90104
		,talk_target = actor
		,talk_content = ?T("出现吧，我的仆从")
	}, 	#mon_ai{
		bid = 20004
		,name = ?T("星命塔-召唤")
		,ai = 3
		,is_loop = false
		,condition = [{self,hp_per,'<',300}]
		,rate = 1000
		,skill_id = 90105
		,talk_target = actor
		,talk_content = ?T("惹怒我就永远在这里沉睡吧")
	}];
get_ai(20003) ->   [	#mon_ai{
		bid = 20003
		,name = ?T("星命塔-群体沉默")
		,ai = 1
		,is_loop = true
		,condition = [{self,hp_per,'>',500},{self,hp_per,'<',1000}]
		,rate = 1000
		,skill_id = 90102
		,talk_target = actor
		,talk_content = ?T("进入冥界的人，都不能释放强力技能")
	}];
get_ai(20002) ->   [	#mon_ai{
		bid = 20002
		,name = ?T("星命塔-30")
		,ai = 1
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 90101
		,talk_target = actor
		,talk_content = ?T("伤害都集中在我身上吧！")
	}, 	#mon_ai{
		bid = 20002
		,name = ?T("星命塔-30")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',2}]
		,rate = 1000
		,skill_id = 20320
		,talk_target = actor
	}, 	#mon_ai{
		bid = 20002
		,name = ?T("星命塔-30")
		,ai = 3
		,is_loop = false
		,condition = [{round,'=',3}]
		,rate = 1000
		,skill_id = 20300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 20002
		,name = ?T("星命塔-30")
		,ai = 4
		,is_loop = false
		,condition = [{round,'=',4}]
		,rate = 1000
		,skill_id = 20300
		,talk_target = actor
	}];
get_ai(20001) ->   [	#mon_ai{
		bid = 20001
		,name = ?T("星命塔-双子")
		,ai = 1
		,is_loop = true
		,condition = [{ally_dead, 200192}]
		,rate = 1000
		,skill_id = 90100
		,talk_target = actor
		,talk_content = ?T("精灵一族的庇佑")
	}];
get_ai(20000) ->   [	#mon_ai{
		bid = 20000
		,name = ?T("星命塔-双子")
		,ai = 1
		,is_loop = true
		,condition = [{ally_dead, 200194}]
		,rate = 1000
		,skill_id = 90100
		,talk_target = actor
		,talk_content = ?T("复活吧，精灵女王保佑着你")
	}, 	#mon_ai{
		bid = 20000
		,name = ?T("星命塔-双子")
		,ai = 2
		,is_loop = false
		,condition = [{round,'=',1}]
		,rate = 1000
		,skill_id = 20420
		,talk_target = actor
		,talk_content = ?T("精灵一族不可侵犯")
	}];
get_ai(10041) ->   [	#mon_ai{
		bid = 10041
		,name = ?T("炎魔之王")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 22410
		,talk_target = actor
		,talk_content = ?T("让这片大陆，化为熔岩！")
	}, 	#mon_ai{
		bid = 10041
		,name = ?T("炎魔之王")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 22420
		,talk_target = actor
		,talk_content = ?T("人类，准备好接受我倾泻的怒火了吗？！")
	}, 	#mon_ai{
		bid = 10041
		,name = ?T("炎魔之王")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 22410
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10041
		,name = ?T("炎魔之王")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 22420
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10041
		,name = ?T("炎魔之王")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 22400
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10041
		,name = ?T("炎魔之王")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 22400
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10041
		,name = ?T("炎魔之王")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,25420}]
		,rate = 1000
		,skill_id = 22400
		,talk_target = actor
	}];
get_ai(10040) ->   [	#mon_ai{
		bid = 10040
		,name = ?T("伊西斯")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 25010
		,talk_target = actor
		,talk_content = ?T("睡不着的时候，数银蛇就好了。")
	}, 	#mon_ai{
		bid = 10040
		,name = ?T("伊西斯")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 25020
		,talk_target = actor
		,talk_content = ?T("抽你是为了你好。")
	}, 	#mon_ai{
		bid = 10040
		,name = ?T("伊西斯")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 25010
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10040
		,name = ?T("伊西斯")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 25020
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10040
		,name = ?T("伊西斯")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 25000
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10040
		,name = ?T("伊西斯")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 25000
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10040
		,name = ?T("伊西斯")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,25020}]
		,rate = 1000
		,skill_id = 25000
		,talk_target = actor
	}];
get_ai(10039) ->   [	#mon_ai{
		bid = 10039
		,name = ?T("死亡骑士")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod3,1}]
		,rate = 100
		,skill_id = 25210
		,talk_target = actor
		,talk_content = ?T("六月飞霜，是你不懂的哀伤~")
	}, 	#mon_ai{
		bid = 10039
		,name = ?T("死亡骑士")
		,ai = 2
		,is_loop = true
		,condition = [{round,mod3,2}]
		,rate = 1000
		,skill_id = 25200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10039
		,name = ?T("死亡骑士")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod3,3}]
		,rate = 1000
		,skill_id = 25200
		,talk_target = actor
	}];
get_ai(10038) ->   [	#mon_ai{
		bid = 10038
		,name = ?T("阿努比斯")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 25110
		,talk_target = actor
		,talk_content = ?T("这可是很正经的一吻，别想歪了啊！")
	}, 	#mon_ai{
		bid = 10038
		,name = ?T("阿努比斯")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 25120
		,talk_target = actor
		,talk_content = ?T("破败的一切，不如由我来终结~")
	}, 	#mon_ai{
		bid = 10038
		,name = ?T("阿努比斯")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 25110
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10038
		,name = ?T("阿努比斯")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 25120
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10038
		,name = ?T("阿努比斯")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 25100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10038
		,name = ?T("阿努比斯")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,1},{no_skill_group,25120}]
		,rate = 1000
		,skill_id = 25100
		,talk_target = actor
	}];
get_ai(10037) ->   [	#mon_ai{
		bid = 10037
		,name = ?T("魅魔女王")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 24210
		,talk_target = actor
		,talk_content = ?T("如果一刀不行，那就再来一刀~")
	}, 	#mon_ai{
		bid = 10037
		,name = ?T("魅魔女王")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 24220
		,talk_target = actor
		,talk_content = ?T("没有什么事情是一刀解决不了的！")
	}, 	#mon_ai{
		bid = 10037
		,name = ?T("魅魔女王")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 24210
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10037
		,name = ?T("魅魔女王")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 24220
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10037
		,name = ?T("魅魔女王")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 24200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10037
		,name = ?T("魅魔女王")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,1},{no_skill_group,24220}]
		,rate = 1000
		,skill_id = 24200
		,talk_target = actor
	}];
get_ai(10036) ->   [	#mon_ai{
		bid = 10036
		,name = ?T("艾蕾莉亚")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 24910
		,talk_target = actor
		,talk_content = ?T("我族不容任何人侵犯！")
	}, 	#mon_ai{
		bid = 10036
		,name = ?T("艾蕾莉亚")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 24920
		,talk_target = actor
		,talk_content = ?T("Ta说要找个天使来爱你，所以我来了~")
	}, 	#mon_ai{
		bid = 10036
		,name = ?T("艾蕾莉亚")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 24910
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10036
		,name = ?T("艾蕾莉亚")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 24920
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10036
		,name = ?T("艾蕾莉亚")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 24900
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10036
		,name = ?T("艾蕾莉亚")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,24920}]
		,rate = 1000
		,skill_id = 24900
		,talk_target = actor
	}];
get_ai(10035) ->   [	#mon_ai{
		bid = 10035
		,name = ?T("影刹")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 24810
		,talk_target = actor
		,talk_content = ?T("安心地站在我的身后吧！")
	}, 	#mon_ai{
		bid = 10035
		,name = ?T("影刹")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 24820
		,talk_target = actor
		,talk_content = ?T("嗝~好酒！")
	}, 	#mon_ai{
		bid = 10035
		,name = ?T("影刹")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 24810
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10035
		,name = ?T("影刹")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 24810
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10035
		,name = ?T("影刹")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 24800
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10035
		,name = ?T("影刹")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 24800
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10035
		,name = ?T("影刹")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,24820}]
		,rate = 1000
		,skill_id = 24800
		,talk_target = actor
	}];
get_ai(10034) ->   [	#mon_ai{
		bid = 10034
		,name = ?T("黑暗之主")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 15310
		,talk_target = actor
		,talk_content = ?T("传说中的一刀切！")
	}, 	#mon_ai{
		bid = 10034
		,name = ?T("黑暗之主")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 15320
		,talk_target = actor
		,talk_content = ?T("很快就会有另一个人为你陪葬了~")
	}, 	#mon_ai{
		bid = 10034
		,name = ?T("黑暗之主")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 15310
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10034
		,name = ?T("黑暗之主")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 15320
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10034
		,name = ?T("黑暗之主")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 15300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10034
		,name = ?T("黑暗之主")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 15300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10034
		,name = ?T("黑暗之主")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,15320}]
		,rate = 1000
		,skill_id = 15300
		,talk_target = actor
	}];
get_ai(10033) ->   [	#mon_ai{
		bid = 10033
		,name = ?T("冰雪女王")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 15120
		,talk_target = actor
		,talk_content = ?T("体验过-273.15℃吗？")
	}, 	#mon_ai{
		bid = 10033
		,name = ?T("冰雪女王")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 15110
		,talk_target = actor
		,talk_content = ?T("知道怎样做冰雕最快吗？")
	}, 	#mon_ai{
		bid = 10033
		,name = ?T("冰雪女王")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 15120
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10033
		,name = ?T("冰雪女王")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 15110
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10033
		,name = ?T("冰雪女王")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 15100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10033
		,name = ?T("冰雪女王")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,1},{no_skill_group,15120}]
		,rate = 1000
		,skill_id = 15100
		,talk_target = actor
	}];
get_ai(10032) ->   [	#mon_ai{
		bid = 10032
		,name = ?T("雅典娜")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 15010
		,talk_target = actor
		,talk_content = ?T("如群星般坠落！")
	}, 	#mon_ai{
		bid = 10032
		,name = ?T("雅典娜")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 15020
		,talk_target = actor
		,talk_content = ?T("以圣光之名，审判你的命运！")
	}, 	#mon_ai{
		bid = 10032
		,name = ?T("雅典娜")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 15010
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10032
		,name = ?T("雅典娜")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 15020
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10032
		,name = ?T("雅典娜")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 15000
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10032
		,name = ?T("雅典娜")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0},{no_skill_group,15020}]
		,rate = 1000
		,skill_id = 15000
		,talk_target = actor
	}];
get_ai(10031) ->   [	#mon_ai{
		bid = 10031
		,name = ?T("宙斯")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 15220
		,talk_target = actor
		,talk_content = ?T("免费烫发，了解一下？")
	}, 	#mon_ai{
		bid = 10031
		,name = ?T("宙斯")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 15210
		,talk_target = actor
		,talk_content = ?T("疾风之意！迅雷之厉！")
	}, 	#mon_ai{
		bid = 10031
		,name = ?T("宙斯")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 15220
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10031
		,name = ?T("宙斯")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 15210
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10031
		,name = ?T("宙斯")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 15200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10031
		,name = ?T("宙斯")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 15200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10031
		,name = ?T("宙斯")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,15220}]
		,rate = 1000
		,skill_id = 15200
		,talk_target = actor
	}];
get_ai(10030) ->   [	#mon_ai{
		bid = 10030
		,name = ?T("凯兰崔尔")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 24710
		,talk_target = actor
		,talk_content = ?T("让我来抚平你的伤口~")
	}, 	#mon_ai{
		bid = 10030
		,name = ?T("凯兰崔尔")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 24720
		,talk_target = actor
		,talk_content = ?T("赐予你森林女神的庇佑~")
	}, 	#mon_ai{
		bid = 10030
		,name = ?T("凯兰崔尔")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 24710
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10030
		,name = ?T("凯兰崔尔")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 24720
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10030
		,name = ?T("凯兰崔尔")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 24700
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10030
		,name = ?T("凯兰崔尔")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,24720}]
		,rate = 1000
		,skill_id = 24700
		,talk_target = actor
	}];
get_ai(10029) ->   [	#mon_ai{
		bid = 10029
		,name = ?T("阿瑞斯")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 24010
		,talk_target = actor
		,talk_content = ?T("只为战争而生！")
	}, 	#mon_ai{
		bid = 10029
		,name = ?T("阿瑞斯")
		,ai = 2
		,is_loop = true
		,condition = [{round,mod2,2}]
		,rate = 1000
		,skill_id = 24000
		,talk_target = actor
	}];
get_ai(10028) ->   [	#mon_ai{
		bid = 10028
		,name = ?T("吸血伯爵")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 22320
		,talk_target = actor
		,talk_content = ?T("以我之魂，侵蚀你的身躯~")
	}, 	#mon_ai{
		bid = 10028
		,name = ?T("吸血伯爵")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 22310
		,talk_target = actor
		,talk_content = ?T("人类，接受我尊贵的初拥~")
	}, 	#mon_ai{
		bid = 10028
		,name = ?T("吸血伯爵")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 22320
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10028
		,name = ?T("吸血伯爵")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 22310
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10028
		,name = ?T("吸血伯爵")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 22300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10028
		,name = ?T("吸血伯爵")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,1},{no_skill_group,22320}]
		,rate = 1000
		,skill_id = 22300
		,talk_target = actor
	}];
get_ai(10027) ->   [	#mon_ai{
		bid = 10027
		,name = ?T("盖亚")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 24110
		,talk_target = actor
		,talk_content = ?T("接受大地的愤怒吧！")
	}, 	#mon_ai{
		bid = 10027
		,name = ?T("盖亚")
		,ai = 2
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 24100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10027
		,name = ?T("盖亚")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 24100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10027
		,name = ?T("盖亚")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 24100
		,talk_target = actor
	}];
get_ai(10026) ->   [	#mon_ai{
		bid = 10026
		,name = ?T("路西法")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 22220
		,talk_target = actor
		,talk_content = ?T("堕落是力量的升华~")
	}, 	#mon_ai{
		bid = 10026
		,name = ?T("路西法")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 22210
		,talk_target = actor
		,talk_content = ?T("堕落，有何不可？")
	}, 	#mon_ai{
		bid = 10026
		,name = ?T("路西法")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 22220
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10026
		,name = ?T("路西法")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 22210
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10026
		,name = ?T("路西法")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 22200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10026
		,name = ?T("路西法")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,22220}]
		,rate = 1000
		,skill_id = 22200
		,talk_target = actor
	}];
get_ai(10025) ->   [	#mon_ai{
		bid = 10025
		,name = ?T("竖琴海妖")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod6,1}]
		,rate = 100
		,skill_id = 24610
		,talk_target = actor
		,talk_content = ?T("听，海妖的声音~")
	}, 	#mon_ai{
		bid = 10025
		,name = ?T("竖琴海妖")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod3,2}]
		,rate = 100
		,skill_id = 24620
		,talk_target = actor
		,talk_content = ?T("潮汐之力会治愈你~")
	}, 	#mon_ai{
		bid = 10025
		,name = ?T("竖琴海妖")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod6,1}]
		,rate = 1000
		,skill_id = 24610
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10025
		,name = ?T("竖琴海妖")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod3,2}]
		,rate = 1000
		,skill_id = 24620
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10025
		,name = ?T("竖琴海妖")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod3,0}]
		,rate = 1000
		,skill_id = 24600
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10025
		,name = ?T("竖琴海妖")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod3,1}]
		,rate = 1000
		,skill_id = 24600
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10025
		,name = ?T("竖琴海妖")
		,ai = 8
		,is_loop = true
		,condition = [{round,mod3,2},{no_skill_group,24620}]
		,rate = 1000
		,skill_id = 24600
		,talk_target = actor
	}];
get_ai(10024) ->   [	#mon_ai{
		bid = 10024
		,name = ?T("蛇女墨莎")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 22710
		,talk_target = actor
		,talk_content = ?T("去吧我的孩儿们~")
	}, 	#mon_ai{
		bid = 10024
		,name = ?T("蛇女墨莎")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 22720
		,talk_target = actor
		,talk_content = ?T("我的眼睛好看吗？")
	}, 	#mon_ai{
		bid = 10024
		,name = ?T("蛇女墨莎")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 22710
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10024
		,name = ?T("蛇女墨莎")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 22720
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10024
		,name = ?T("蛇女墨莎")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 22700
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10024
		,name = ?T("蛇女墨莎")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 22700
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10024
		,name = ?T("蛇女墨莎")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,22720}]
		,rate = 1000
		,skill_id = 22700
		,talk_target = actor
	}];
get_ai(10023) ->   [	#mon_ai{
		bid = 10023
		,name = ?T("咒法师")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 22510
		,talk_target = actor
		,talk_content = ?T("画个圈圈诅咒你~")
	}, 	#mon_ai{
		bid = 10023
		,name = ?T("咒法师")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 22520
		,talk_target = actor
		,talk_content = ?T("死去的亡灵，遵从我的命令~")
	}, 	#mon_ai{
		bid = 10023
		,name = ?T("咒法师")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 22510
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10023
		,name = ?T("咒法师")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 22520
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10023
		,name = ?T("咒法师")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 22500
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10023
		,name = ?T("咒法师")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0},{no_skill_group,22520}]
		,rate = 1000
		,skill_id = 22500
		,talk_target = actor
	}];
get_ai(10022) ->   [	#mon_ai{
		bid = 10022
		,name = ?T("少年梅林")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 24310
		,talk_target = actor
		,talk_content = ?T("新的风暴已经出现，怎么能够停滞不前~")
	}, 	#mon_ai{
		bid = 10022
		,name = ?T("少年梅林")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 24320
		,talk_target = actor
		,talk_content = ?T("还记得那个风雪交加的夜晚吗？")
	}, 	#mon_ai{
		bid = 10022
		,name = ?T("少年梅林")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 24310
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10022
		,name = ?T("少年梅林")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 24320
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10022
		,name = ?T("少年梅林")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 24300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10022
		,name = ?T("少年梅林")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 24300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10022
		,name = ?T("少年梅林")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,24320}]
		,rate = 1000
		,skill_id = 24300
		,talk_target = actor
	}];
get_ai(10021) ->   [	#mon_ai{
		bid = 10021
		,name = ?T("破坏者")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod3,1}]
		,rate = 100
		,skill_id = 21810
		,talk_target = actor
		,talk_content = ?T("邪恶什么的，我最喜欢了！")
	}, 	#mon_ai{
		bid = 10021
		,name = ?T("破坏者")
		,ai = 2
		,is_loop = true
		,condition = [{round,mod3,2}]
		,rate = 1000
		,skill_id = 21800
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10021
		,name = ?T("破坏者")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod3,3}]
		,rate = 1000
		,skill_id = 21800
		,talk_target = actor
	}];
get_ai(10020) ->   [	#mon_ai{
		bid = 10020
		,name = ?T("雷霆狮鹫")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20210
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10020
		,name = ?T("雷霆狮鹫")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 20220
		,talk_target = actor
		,talk_content = ?T("闪电可以打破一切~")
	}, 	#mon_ai{
		bid = 10020
		,name = ?T("雷霆狮鹫")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 20210
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10020
		,name = ?T("雷霆狮鹫")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 20220
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10020
		,name = ?T("雷霆狮鹫")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 20200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10020
		,name = ?T("雷霆狮鹫")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 20200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10020
		,name = ?T("雷霆狮鹫")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,20220}]
		,rate = 1000
		,skill_id = 20200
		,talk_target = actor
	}];
get_ai(10019) ->   [	#mon_ai{
		bid = 10019
		,name = ?T("水元素")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 23010
		,talk_target = actor
		,talk_content = ?T("冰封万里之地~")
	}, 	#mon_ai{
		bid = 10019
		,name = ?T("水元素")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 23020
		,talk_target = actor
		,talk_content = ?T("水结成冰，是自然的物理反应~")
	}, 	#mon_ai{
		bid = 10019
		,name = ?T("水元素")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 23010
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10019
		,name = ?T("水元素")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 23020
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10019
		,name = ?T("水元素")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 23000
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10019
		,name = ?T("水元素")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0},{no_skill_group,23020}]
		,rate = 1000
		,skill_id = 23000
		,talk_target = actor
	}];
get_ai(10018) ->   [	#mon_ai{
		bid = 10018
		,name = ?T("冰霜巨龙")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 22620
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10018
		,name = ?T("冰霜巨龙")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 22610
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10018
		,name = ?T("冰霜巨龙")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 22620
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10018
		,name = ?T("冰霜巨龙")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 22610
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10018
		,name = ?T("冰霜巨龙")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 22600
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10018
		,name = ?T("冰霜巨龙")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,1},{no_skill_group,22620}]
		,rate = 1000
		,skill_id = 22600
		,talk_target = actor
	}];
get_ai(10017) ->   [	#mon_ai{
		bid = 10017
		,name = ?T("娜迦公主")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 21620
		,talk_target = actor
		,talk_content = ?T("听，海哭的声音~")
	}, 	#mon_ai{
		bid = 10017
		,name = ?T("娜迦公主")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 21610
		,talk_target = actor
		,talk_content = ?T("惊涛拍岸的滋味，你懂吗？")
	}, 	#mon_ai{
		bid = 10017
		,name = ?T("娜迦公主")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 21620
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10017
		,name = ?T("娜迦公主")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 21610
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10017
		,name = ?T("娜迦公主")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 21600
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10017
		,name = ?T("娜迦公主")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 21600
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10017
		,name = ?T("娜迦公主")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,21620}]
		,rate = 1000
		,skill_id = 21600
		,talk_target = actor
	}];
get_ai(10016) ->   [	#mon_ai{
		bid = 10016
		,name = ?T("德鲁伊")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 21710
		,talk_target = actor
		,talk_content = ?T("嘘！自然需要倾听~")
	}, 	#mon_ai{
		bid = 10016
		,name = ?T("德鲁伊")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 21720
		,talk_target = actor
		,talk_content = ?T("葡萄美酒夜光杯~")
	}, 	#mon_ai{
		bid = 10016
		,name = ?T("德鲁伊")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 21710
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10016
		,name = ?T("德鲁伊")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 21720
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10016
		,name = ?T("德鲁伊")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 21700
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10016
		,name = ?T("德鲁伊")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,21720}]
		,rate = 1000
		,skill_id = 21700
		,talk_target = actor
	}];
get_ai(10015) ->   [	#mon_ai{
		bid = 10015
		,name = ?T("波塞冬")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 22010
		,talk_target = actor
		,talk_content = ?T("我的守护，只为最强的力量而存在！")
	}, 	#mon_ai{
		bid = 10015
		,name = ?T("波塞冬")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 22020
		,talk_target = actor
		,talk_content = ?T("那就让我的怒涛湮灭一切！")
	}, 	#mon_ai{
		bid = 10015
		,name = ?T("波塞冬")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 22010
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10015
		,name = ?T("波塞冬")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 22020
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10015
		,name = ?T("波塞冬")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 22000
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10015
		,name = ?T("波塞冬")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0},{no_skill_group,20820}]
		,rate = 1000
		,skill_id = 22000
		,talk_target = actor
	}];
get_ai(10014) ->   [	#mon_ai{
		bid = 10014
		,name = ?T("游侠射手")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 22120
		,talk_target = actor
		,talk_content = ?T("被飓风撕裂的伤口，将难以治愈~")
	}, 	#mon_ai{
		bid = 10014
		,name = ?T("游侠射手")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 22110
		,talk_target = actor
		,talk_content = ?T("寒霜之下，寸步难行~")
	}, 	#mon_ai{
		bid = 10014
		,name = ?T("游侠射手")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 22120
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10014
		,name = ?T("游侠射手")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 22110
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10014
		,name = ?T("游侠射手")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 22100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10014
		,name = ?T("游侠射手")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 22100
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10014
		,name = ?T("游侠射手")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,22120}]
		,rate = 1000
		,skill_id = 22100
		,talk_target = actor
	}];
get_ai(10013) ->   [	#mon_ai{
		bid = 10013
		,name = ?T("菲尼克斯")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 50
		,skill_id = 20810
		,talk_target = actor
		,talk_content = ?T("来感受一下冰火两重天的威力吗？")
	}, 	#mon_ai{
		bid = 10013
		,name = ?T("菲尼克斯")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 50
		,skill_id = 20810
		,talk_target = actor
		,talk_content = ?T("来感受一下冰火两重天的威力吗？")
	}];
get_ai(10012) ->   [	#mon_ai{
		bid = 10012
		,name = ?T("炽天使")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20810
		,talk_target = actor
		,talk_content = ?T("以手中之剑，以审判之名！")
	}, 	#mon_ai{
		bid = 10012
		,name = ?T("炽天使")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 20820
		,talk_target = actor
		,talk_content = ?T("我生气起来连我自己都害怕！")
	}, 	#mon_ai{
		bid = 10012
		,name = ?T("炽天使")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 20810
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10012
		,name = ?T("炽天使")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 20820
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10012
		,name = ?T("炽天使")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 20800
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10012
		,name = ?T("炽天使")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0},{no_skill_group,20820}]
		,rate = 1000
		,skill_id = 20800
		,talk_target = actor
	}];
get_ai(10011) ->   [	#mon_ai{
		bid = 10011
		,name = ?T("亡灵收割者")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20610
		,talk_target = actor
		,talk_content = ?T("不经一番刺骨寒，是这样说的没错吧？")
	}, 	#mon_ai{
		bid = 10011
		,name = ?T("亡灵收割者")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 20620
		,talk_target = actor
		,talk_content = ?T("要先在哪里来一刀呢？")
	}, 	#mon_ai{
		bid = 10011
		,name = ?T("亡灵收割者")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 20610
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10011
		,name = ?T("亡灵收割者")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 20620
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10011
		,name = ?T("亡灵收割者")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 20600
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10011
		,name = ?T("亡灵收割者")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 20600
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10011
		,name = ?T("亡灵收割者")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,20620}]
		,rate = 1000
		,skill_id = 20600
		,talk_target = actor
	}];
get_ai(10010) ->   [	#mon_ai{
		bid = 10010
		,name = ?T("月之祭司")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 24520
		,talk_target = actor
		,talk_content = ?T("瞻仰这盛大的祭典~")
	}, 	#mon_ai{
		bid = 10010
		,name = ?T("月之祭司")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 24510
		,talk_target = actor
		,talk_content = ?T("月神会护佑着你们~")
	}, 	#mon_ai{
		bid = 10010
		,name = ?T("月之祭司")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 24520
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10010
		,name = ?T("月之祭司")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 24510
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10010
		,name = ?T("月之祭司")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 24500
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10010
		,name = ?T("月之祭司")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,24520}]
		,rate = 1000
		,skill_id = 24500
		,talk_target = actor
	}];
get_ai(10009) ->   [	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 24420
		,talk_target = actor
		,talk_content = ?T("今晚烤点什么好呢~")
	}, 	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 24410
		,talk_target = actor
		,talk_content = ?T("如烈日般炙热！")
	}, 	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 3
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 24410
		,talk_target = actor
		,talk_content = ?T("如流星般闪耀！")
	}, 	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 24420
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 24410
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 24400
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 24400
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10009
		,name = ?T("阿波罗")
		,ai = 8
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,24420}]
		,rate = 1000
		,skill_id = 24400
		,talk_target = actor
	}];
get_ai(10008) ->   [	#mon_ai{
		bid = 10008
		,name = ?T("哈迪斯")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 21410
		,talk_target = actor
		,talk_content = ?T("遵从我主的意志！")
	}, 	#mon_ai{
		bid = 10008
		,name = ?T("哈迪斯")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 21420
		,talk_target = actor
		,talk_content = ?T("冥河之上，我为摆渡人~")
	}, 	#mon_ai{
		bid = 10008
		,name = ?T("哈迪斯")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 21410
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10008
		,name = ?T("哈迪斯")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 21420
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10008
		,name = ?T("哈迪斯")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 21400
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10008
		,name = ?T("哈迪斯")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 21400
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10008
		,name = ?T("哈迪斯")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,21420}]
		,rate = 1000
		,skill_id = 21400
		,talk_target = actor
	}];
get_ai(10007) ->   [	#mon_ai{
		bid = 10007
		,name = ?T("剑豪")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20910
		,talk_target = actor
		,talk_content = ?T("提剑转圈圈~")
	}, 	#mon_ai{
		bid = 10007
		,name = ?T("剑豪")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 20920
		,talk_target = actor
		,talk_content = ?T("砍完这剑我就去睡觉~")
	}, 	#mon_ai{
		bid = 10007
		,name = ?T("剑豪")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 20910
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10007
		,name = ?T("剑豪")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 20920
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10007
		,name = ?T("剑豪")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 20900
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10007
		,name = ?T("剑豪")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 20900
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10007
		,name = ?T("剑豪")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,20920}]
		,rate = 1000
		,skill_id = 20900
		,talk_target = actor
	}];
get_ai(10006) ->   [	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20310
		,talk_target = actor
		,talk_content = ?T("单挑？你们一起上吧！")
	}, 	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20310
		,talk_target = actor
		,talk_content = ?T("Come on，baby！")
	}, 	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 3
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 20320
		,talk_target = actor
		,talk_content = ?T("它如风暴般来袭")
	}, 	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 20310
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 20320
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 20300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,4}]
		,rate = 1000
		,skill_id = 20300
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10006
		,name = ?T("奥丁")
		,ai = 8
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,20320}]
		,rate = 1000
		,skill_id = 20300
		,talk_target = actor
	}];
get_ai(10005) ->   [	#mon_ai{
		bid = 10005
		,name = ?T("翼女")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 21210
		,talk_target = actor
		,talk_content = ?T("新的风暴已经出现~")
	}, 	#mon_ai{
		bid = 10005
		,name = ?T("翼女")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 21210
		,talk_target = actor
		,talk_content = ?T("怎么能够停滞不前~")
	}, 	#mon_ai{
		bid = 10005
		,name = ?T("翼女")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 21210
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10005
		,name = ?T("翼女")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 21220
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10005
		,name = ?T("翼女")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 21200
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10005
		,name = ?T("翼女")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0},{no_skill_group,21220}]
		,rate = 1000
		,skill_id = 21200
		,talk_target = actor
	}];
get_ai(10004) ->   [	#mon_ai{
		bid = 10004
		,name = ?T("花精灵")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 21510
		,talk_target = actor
		,talk_content = ?T("来自花的祝福~")
	}, 	#mon_ai{
		bid = 10004
		,name = ?T("花精灵")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 21520
		,talk_target = actor
		,talk_content = ?T("精灵的呢喃")
	}, 	#mon_ai{
		bid = 10004
		,name = ?T("花精灵")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 21510
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10004
		,name = ?T("花精灵")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 21520
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10004
		,name = ?T("花精灵")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 21500
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10004
		,name = ?T("花精灵")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 21500
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10004
		,name = ?T("花精灵")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,21520}]
		,rate = 1000
		,skill_id = 21500
		,talk_target = actor
	}];
get_ai(10003) ->   [	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20520
		,talk_target = actor
		,talk_content = ?T("火枪也疯狂！")
	}, 	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 20520
		,talk_target = actor
		,talk_content = ?T("看我一顿乱轰~")
	}, 	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 3
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 20510
		,talk_target = actor
		,talk_content = ?T("出门记得带头盔~")
	}, 	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 4
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 20510
		,talk_target = actor
		,talk_content = ?T("目标，锁定喽~")
	}, 	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 20520
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 20510
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 20500
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10003
		,name = ?T("火枪艾克")
		,ai = 8
		,is_loop = true
		,condition = [{round,mod4,1},{no_skill_group,20520}]
		,rate = 1000
		,skill_id = 20500
		,talk_target = actor
	}];
get_ai(10002) ->   [	#mon_ai{
		bid = 10002
		,name = ?T("凯瑟琳")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod4,1}]
		,rate = 100
		,skill_id = 21010
		,talk_target = actor
		,talk_content = ?T("燃烧一切喽~")
	}, 	#mon_ai{
		bid = 10002
		,name = ?T("凯瑟琳")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,0}]
		,rate = 100
		,skill_id = 21020
		,talk_target = actor
		,talk_content = ?T("火上浇油，了解一下吗？")
	}, 	#mon_ai{
		bid = 10002
		,name = ?T("凯瑟琳")
		,ai = 3
		,is_loop = true
		,condition = [{round,mod4,1}]
		,rate = 1000
		,skill_id = 21010
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10002
		,name = ?T("凯瑟琳")
		,ai = 4
		,is_loop = true
		,condition = [{round,mod2,0}]
		,rate = 1000
		,skill_id = 21020
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10002
		,name = ?T("凯瑟琳")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod4,3}]
		,rate = 1000
		,skill_id = 21000
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10002
		,name = ?T("凯瑟琳")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod2,0},{no_skill_group,21020}]
		,rate = 1000
		,skill_id = 21000
	}];
get_ai(10001) ->   [	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 1
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 20010
		,talk_target = actor
		,talk_content = ?T("吃我亚瑟一剑！")
	}, 	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 2
		,is_loop = false
		,condition = [{round,mod2,1}]
		,rate = 100
		,skill_id = 20010
		,talk_target = actor
		,talk_content = ?T("我这剑下去，你可能会晕！")
	}, 	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 3
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 20020
		,talk_target = actor
		,talk_content = ?T("我的伙伴，就由我来守护！")
	}, 	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 4
		,is_loop = false
		,condition = [{round,mod4,2}]
		,rate = 100
		,skill_id = 20020
		,talk_target = actor
		,talk_content = ?T("我的守护，无人能破！")
	}, 	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 5
		,is_loop = true
		,condition = [{round,mod2,1}]
		,rate = 1000
		,skill_id = 20010
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 6
		,is_loop = true
		,condition = [{round,mod4,2}]
		,rate = 1000
		,skill_id = 20020
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 7
		,is_loop = true
		,condition = [{round,mod4,0}]
		,rate = 1000
		,skill_id = 20000
		,talk_target = actor
	}, 	#mon_ai{
		bid = 10001
		,name = ?T("亚瑟")
		,ai = 8
		,is_loop = true
		,condition = [{round,mod4,2},{no_skill_group,20520}]
		,rate = 1000
		,skill_id = 20000
		,talk_target = actor
	}];
get_ai(1000) ->   [	#mon_ai{
		bid = 1000
		,name = ?T("测试AI")
		,ai = 1
		,is_loop = true
		,condition = [{2,1,hp_per,'<', 800}]
		,rate = 1000
		,skill_id = 100021
		,talk_target = actor
		,talk_content = ?T("#name#，受死！")
	}, 	#mon_ai{
		bid = 1000
		,name = ?T("测试AI")
		,ai = 2
		,is_loop = true
		,condition = [{2,2,hp_per,'<', 800}]
		,rate = 1000
		,skill_id = 100021
		,talk_target = actor
		,talk_content = ?T("#name#，受死！")
	}];
get_ai(99951) ->   [	#mon_ai{
		bid = 99951
		,name = ?T("测试ai沙包1")
		,ai = 1
		,is_loop = false
		,rate = 1000
		,skill_id = 33200
		,talk_target = target
		,talk_content = ?T("#name#，你好！")
	}, 	#mon_ai{
		bid = 99951
		,name = ?T("测试ai沙包1")
		,ai = 2
		,is_loop = false
		,rate = 1000
		,skill_id = 33300
		,talk_target = actor
		,talk_content = ?T("我是#name#！")
	}, 	#mon_ai{
		bid = 99951
		,name = ?T("测试ai沙包1")
		,ai = 3
		,is_loop = false
		,rate = 1000
		,skill_id = 33400
	}, 	#mon_ai{
		bid = 99951
		,name = ?T("测试ai沙包1")
		,ai = 4
		,is_loop = true
		,rate = 1000
		,skill_id = 33200
	}, 	#mon_ai{
		bid = 99951
		,name = ?T("测试ai沙包1")
		,ai = 5
		,is_loop = true
		,rate = 1000
		,skill_id = 33100
	}];
get_ai(_)->[].