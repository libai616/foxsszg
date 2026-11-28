%%----------------------------------------------------
%% 此文件由数据工具生成 feat_data.xml
%% 成就数据
%%----------------------------------------------------
-module(feat_data).
-export([
	list/0,
	lev/1,
	suffix_quest/1,
	dungeon_feat/1,
	get/1
]).
-include("common.hrl").
-include("quest.hrl").
-include("gain.hrl").
-include("condition.hrl").

list()->[10010, 10020, 10030, 10040, 10050, 10060, 10070, 10080, 10090, 10100, 10110, 10120, 10130, 10140, 10150, 10160, 10170, 10180, 10190, 11010, 11020, 11030, 11040, 11050, 11060, 11070, 11080, 11090, 11100, 11110, 11120, 12010, 12020, 12030, 12040, 12050, 12060, 12070, 12080, 13010, 14010, 14020, 14030, 14040, 15010, 15020, 15030, 15040, 15050, 15060, 15070, 16010, 16020, 16030, 16040, 16050, 16060, 16070, 17010, 17020, 17030, 17040, 17050, 17060, 17070, 17080, 17090, 18010, 18020, 18030, 18040, 18050, 18060, 18070, 18080, 18090, 18100, 19010, 19020, 19030, 19040, 19050, 19060, 20010, 20020, 20030, 20040, 21010, 21020, 21030, 21040, 21050, 21060, 21070, 22010, 22020, 22030, 22040, 22050, 23010, 23020, 23030, 23040, 23050, 23060, 24010, 24020, 24030, 24040, 24050, 24060, 25010, 25020, 25030, 25040, 25050, 25060, 26010, 26020, 26030, 26040, 26050, 26060, 27010, 27020, 27030, 27040, 27050, 27060, 27070, 28010, 28020, 28030, 29010, 30010, 30020, 30030, 30040, 30050, 31010, 31020, 31030, 31040, 31050, 31060, 31070, 31080, 31090, 31100, 32010, 32020, 33010, 33020, 33030, 33040, 60010, 60020, 60030, 60040, 60050, 61010, 61020, 61030, 61040, 61050, 63010, 63020, 63030, 63040, 63050, 63060, 67010, 67020, 67030, 67040, 68010, 68020, 68030, 69010, 69020, 69030, 70010, 70020, 70030, 70040, 70050, 71010, 71020, 71030, 71040, 71050, 71060, 72010, 72020, 72030, 72040, 72050, 72060, 72070, 73010, 73020, 73030, 73040, 73050, 74010, 74020, 74030, 74040, 74050, 75010, 75020, 75030, 75040, 75050].

lev(70) ->   [73010, 73020, 73030, 73040, 73050, 74010, 74020, 74030, 74040, 74050, 75010, 75020, 75030, 75040, 75050];
lev(10) ->   [72010, 72020, 72030, 72040, 72050, 72060, 72070];
lev(20) ->   [63010, 63020, 63030, 63040, 63050, 63060];
lev(55) ->   [60010, 60020, 60030, 60040, 60050, 61010, 61020, 61030, 61040, 61050, 67010, 67020, 67030, 67040, 68010, 68020, 68030, 69010, 69020, 69030, 70010, 70020, 70030, 70040, 70050, 71010, 71020, 71030, 71040, 71050, 71060];
lev(6) ->   [10020, 10030, 10040, 10050, 10060, 10070, 10080, 10090, 10100, 10110, 10120, 10130, 10140, 10150, 10160, 10170, 10180, 10190, 11010, 11020, 11030, 11040, 11050, 11060, 11070, 11080, 11090, 11100, 11110, 11120, 12010, 12020, 12030, 12040, 12050, 12060, 12070, 12080, 13010, 14010, 14020, 14030, 14040, 15010, 15020, 15030, 15040, 15050, 15060, 15070, 16010, 16020, 16030, 16040, 16050, 16060, 16070, 17010, 17020, 17030, 17040, 17050, 17060, 17070, 17080, 17090, 18010, 18020, 18030, 18040, 18050, 18060, 18070, 18080, 18090, 18100, 19010, 19020, 19030, 19040, 19050, 19060, 20010, 20020, 20030, 20040, 21010, 21020, 21030, 21040, 21050, 21060, 21070, 22010, 22020, 22030, 22040, 22050, 23010, 23020, 23030, 23040, 23050, 23060, 24010, 24020, 24030, 24040, 24050, 24060, 25010, 25020, 25030, 25040, 25050, 25060, 26010, 26020, 26030, 26040, 26050, 26060, 27010, 27020, 27030, 27040, 27050, 27060, 27070, 28010, 28020, 28030, 29010, 30010, 30020, 30030, 30040, 30050, 31010, 31020, 31030, 31040, 31050, 31060, 31070, 31080, 31090, 31100, 32010, 32020, 33010, 33020, 33030, 33040];
lev(1) ->   [10010];
lev(_)->[].

suffix_quest(10010) -> 10020;
suffix_quest(10020) -> 10030;
suffix_quest(10030) -> 10040;
suffix_quest(10040) -> 10050;
suffix_quest(10050) -> 10060;
suffix_quest(10060) -> 10070;
suffix_quest(10070) -> 10080;
suffix_quest(10080) -> 10090;
suffix_quest(10090) -> 10100;
suffix_quest(10100) -> 10110;
suffix_quest(10110) -> 10120;
suffix_quest(10120) -> 10130;
suffix_quest(10130) -> 10140;
suffix_quest(10140) -> 10150;
suffix_quest(10150) -> 10160;
suffix_quest(10160) -> 10170;
suffix_quest(10170) -> 10180;
suffix_quest(10180) -> 10190;
suffix_quest(11010) -> 11020;
suffix_quest(11020) -> 11030;
suffix_quest(11030) -> 11040;
suffix_quest(11040) -> 11050;
suffix_quest(11050) -> 11060;
suffix_quest(11060) -> 11070;
suffix_quest(11070) -> 11080;
suffix_quest(11080) -> 11090;
suffix_quest(11090) -> 11100;
suffix_quest(11100) -> 11110;
suffix_quest(11110) -> 11120;
suffix_quest(12010) -> 12020;
suffix_quest(12020) -> 12030;
suffix_quest(12030) -> 12040;
suffix_quest(12040) -> 12050;
suffix_quest(12050) -> 12060;
suffix_quest(12060) -> 12070;
suffix_quest(12070) -> 12080;
suffix_quest(14010) -> 14020;
suffix_quest(14020) -> 14030;
suffix_quest(14030) -> 14040;
suffix_quest(15010) -> 15020;
suffix_quest(15020) -> 15030;
suffix_quest(15030) -> 15040;
suffix_quest(15040) -> 15050;
suffix_quest(15050) -> 15060;
suffix_quest(15060) -> 15070;
suffix_quest(16010) -> 16020;
suffix_quest(16020) -> 16030;
suffix_quest(16030) -> 16040;
suffix_quest(16040) -> 16050;
suffix_quest(16050) -> 16060;
suffix_quest(16060) -> 16070;
suffix_quest(17010) -> 17020;
suffix_quest(17020) -> 17030;
suffix_quest(17030) -> 17040;
suffix_quest(17040) -> 17050;
suffix_quest(17050) -> 17060;
suffix_quest(17060) -> 17070;
suffix_quest(17070) -> 17080;
suffix_quest(17080) -> 17090;
suffix_quest(18010) -> 18020;
suffix_quest(18020) -> 18030;
suffix_quest(18030) -> 18040;
suffix_quest(18040) -> 18050;
suffix_quest(18050) -> 18060;
suffix_quest(18060) -> 18070;
suffix_quest(18070) -> 18080;
suffix_quest(18080) -> 18090;
suffix_quest(18090) -> 18100;
suffix_quest(19010) -> 19020;
suffix_quest(19020) -> 19030;
suffix_quest(19030) -> 19040;
suffix_quest(19040) -> 19050;
suffix_quest(19050) -> 19060;
suffix_quest(20010) -> 20020;
suffix_quest(20020) -> 20030;
suffix_quest(20030) -> 20040;
suffix_quest(21010) -> 21020;
suffix_quest(21020) -> 21030;
suffix_quest(21030) -> 21040;
suffix_quest(21040) -> 21050;
suffix_quest(21050) -> 21060;
suffix_quest(21060) -> 21070;
suffix_quest(22010) -> 22020;
suffix_quest(22020) -> 22030;
suffix_quest(22030) -> 22040;
suffix_quest(22040) -> 22050;
suffix_quest(23010) -> 23020;
suffix_quest(23020) -> 23030;
suffix_quest(23030) -> 23040;
suffix_quest(23040) -> 23050;
suffix_quest(23050) -> 23060;
suffix_quest(24010) -> 24020;
suffix_quest(24020) -> 24030;
suffix_quest(24030) -> 24040;
suffix_quest(24040) -> 24050;
suffix_quest(24050) -> 24060;
suffix_quest(25010) -> 25020;
suffix_quest(25020) -> 25030;
suffix_quest(25030) -> 25040;
suffix_quest(25040) -> 25050;
suffix_quest(25050) -> 25060;
suffix_quest(26010) -> 26020;
suffix_quest(26020) -> 26030;
suffix_quest(26030) -> 26040;
suffix_quest(26040) -> 26050;
suffix_quest(26050) -> 26060;
suffix_quest(27010) -> 27020;
suffix_quest(27020) -> 27030;
suffix_quest(27030) -> 27040;
suffix_quest(27040) -> 27050;
suffix_quest(27050) -> 27060;
suffix_quest(27060) -> 27070;
suffix_quest(28010) -> 28020;
suffix_quest(28020) -> 28030;
suffix_quest(30010) -> 30020;
suffix_quest(30020) -> 30030;
suffix_quest(30030) -> 30040;
suffix_quest(30040) -> 30050;
suffix_quest(31010) -> 31020;
suffix_quest(31020) -> 31030;
suffix_quest(31030) -> 31040;
suffix_quest(31040) -> 31050;
suffix_quest(31050) -> 31060;
suffix_quest(31060) -> 31070;
suffix_quest(31070) -> 31080;
suffix_quest(31080) -> 31090;
suffix_quest(31090) -> 31100;
suffix_quest(60010) -> 60020;
suffix_quest(60020) -> 60030;
suffix_quest(60030) -> 60040;
suffix_quest(60040) -> 60050;
suffix_quest(61010) -> 61020;
suffix_quest(61020) -> 61030;
suffix_quest(61030) -> 61040;
suffix_quest(61040) -> 61050;
suffix_quest(63010) -> 63020;
suffix_quest(63020) -> 63030;
suffix_quest(63030) -> 63040;
suffix_quest(63040) -> 63050;
suffix_quest(63050) -> 63060;
suffix_quest(67010) -> 67020;
suffix_quest(67020) -> 67030;
suffix_quest(67030) -> 67040;
suffix_quest(68010) -> 68020;
suffix_quest(68020) -> 68030;
suffix_quest(69010) -> 69020;
suffix_quest(69020) -> 69030;
suffix_quest(70010) -> 70020;
suffix_quest(70020) -> 70030;
suffix_quest(70030) -> 70040;
suffix_quest(70040) -> 70050;
suffix_quest(71010) -> 71020;
suffix_quest(71020) -> 71030;
suffix_quest(71030) -> 71040;
suffix_quest(71040) -> 71050;
suffix_quest(71050) -> 71060;
suffix_quest(72010) -> 72020;
suffix_quest(72020) -> 72030;
suffix_quest(72030) -> 72040;
suffix_quest(72040) -> 72050;
suffix_quest(72050) -> 72060;
suffix_quest(72060) -> 72070;
suffix_quest(73010) -> 73020;
suffix_quest(73020) -> 73030;
suffix_quest(73030) -> 73040;
suffix_quest(73040) -> 73050;
suffix_quest(74010) -> 74020;
suffix_quest(74020) -> 74030;
suffix_quest(74030) -> 74040;
suffix_quest(74040) -> 74050;
suffix_quest(75010) -> 75020;
suffix_quest(75020) -> 75030;
suffix_quest(75030) -> 75040;
suffix_quest(75040) -> 75050;
suffix_quest(_)->undefined.

dungeon_feat(val_not_exist) ->   [10010, 10020, 10030, 10040, 10050, 10060, 10070, 10080, 10090, 10100, 10110, 10120, 10130, 10140, 10150, 10160, 10170, 10180, 10190, 11010, 11020, 11030, 11040, 11050, 11060, 11070, 11080, 11090, 11100, 11110, 11120, 12010, 12020, 12030, 12040, 12050, 12060, 12070, 12080, 13010, 14010, 14020, 14030, 14040, 15010, 15020, 15030, 15040, 15050, 15060, 15070, 16010, 16020, 16030, 16040, 16050, 16060, 16070, 17010, 17020, 17030, 17040, 17050, 17060, 17070, 17080, 17090, 18010, 18020, 18030, 18040, 18050, 18060, 18070, 18080, 18090, 18100, 19010, 19020, 19030, 19040, 19050, 19060, 20010, 20020, 20030, 20040, 21010, 21020, 21030, 21040, 21050, 21060, 21070, 22010, 22020, 22030, 22040, 22050, 23010, 23020, 23030, 23040, 23050, 23060, 24010, 24020, 24030, 24040, 24050, 24060, 25010, 25020, 25030, 25040, 25050, 25060, 26010, 26020, 26030, 26040, 26050, 26060, 27010, 27020, 27030, 27040, 27050, 27060, 27070, 28010, 28020, 28030, 29010, 30010, 30020, 30030, 30040, 30050, 31010, 31020, 31030, 31040, 31050, 31060, 31070, 31080, 31090, 31100, 32010, 32020, 33010, 33020, 33030, 33040, 60010, 60020, 60030, 60040, 60050, 61010, 61020, 61030, 61040, 61050, 63010, 63020, 63030, 63040, 63050, 63060, 67010, 67020, 67030, 67040, 68010, 68020, 68030, 69010, 69020, 69030, 70010, 70020, 70030, 70040, 70050, 71010, 71020, 71030, 71040, 71050, 71060, 72010, 72020, 72030, 72040, 72050, 72060, 72070, 73010, 73020, 73030, 73040, 73050, 74010, 74020, 74030, 74040, 74050, 75010, 75020, 75030, 75040, 75050];
dungeon_feat(_)->[].

get(10010) -> 
	#quest_data{
		id = 10010
		,name = ?T("角色等级")
		,type = 0
		,lev = 1
		,pre_quest = 0
		,suffix_quest = 10020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 10, param = []}]
		,desc = ?T("冒险者等级达到10级")
		,commit_rewards = [{3,500}]
	};
get(10020) -> 
	#quest_data{
		id = 10020
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10010]
		,suffix_quest = 10030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 15, param = []}]
		,desc = ?T("冒险者等级达到15级")
		,commit_rewards = [{3,500}]
	};
get(10030) -> 
	#quest_data{
		id = 10030
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10020]
		,suffix_quest = 10040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 20, param = []}]
		,desc = ?T("冒险者等级达到20级")
		,commit_rewards = [{3,500}]
	};
get(10040) -> 
	#quest_data{
		id = 10040
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10030]
		,suffix_quest = 10050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 25, param = []}]
		,desc = ?T("冒险者等级达到25级")
		,commit_rewards = [{3,500}]
	};
get(10050) -> 
	#quest_data{
		id = 10050
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10040]
		,suffix_quest = 10060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 30, param = []}]
		,desc = ?T("冒险者等级达到30级")
		,commit_rewards = [{3,500}]
	};
get(10060) -> 
	#quest_data{
		id = 10060
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10050]
		,suffix_quest = 10070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 35, param = []}]
		,desc = ?T("冒险者等级达到35级")
		,commit_rewards = [{3,500}]
	};
get(10070) -> 
	#quest_data{
		id = 10070
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10060]
		,suffix_quest = 10080
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 40, param = []}]
		,desc = ?T("冒险者等级达到40级")
		,commit_rewards = [{3,500}]
	};
get(10080) -> 
	#quest_data{
		id = 10080
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10070]
		,suffix_quest = 10090
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 45, param = []}]
		,desc = ?T("冒险者等级达到45级")
		,commit_rewards = [{3,500}]
	};
get(10090) -> 
	#quest_data{
		id = 10090
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10080]
		,suffix_quest = 10100
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 50, param = []}]
		,desc = ?T("冒险者等级达到50级")
		,commit_rewards = [{3,500}]
	};
get(10100) -> 
	#quest_data{
		id = 10100
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10090]
		,suffix_quest = 10110
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 55, param = []}]
		,desc = ?T("冒险者等级达到55级")
		,commit_rewards = [{3,500}]
	};
get(10110) -> 
	#quest_data{
		id = 10110
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10100]
		,suffix_quest = 10120
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 60, param = []}]
		,desc = ?T("冒险者等级达到60级")
		,commit_rewards = [{3,500}]
	};
get(10120) -> 
	#quest_data{
		id = 10120
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10110]
		,suffix_quest = 10130
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 65, param = []}]
		,desc = ?T("冒险者等级达到65级")
		,commit_rewards = [{3,500}]
	};
get(10130) -> 
	#quest_data{
		id = 10130
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10120]
		,suffix_quest = 10140
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 70, param = []}]
		,desc = ?T("冒险者等级达到70级")
		,commit_rewards = [{3,500}]
	};
get(10140) -> 
	#quest_data{
		id = 10140
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10130]
		,suffix_quest = 10150
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 75, param = []}]
		,desc = ?T("冒险者等级达到75级")
		,commit_rewards = [{3,500}]
	};
get(10150) -> 
	#quest_data{
		id = 10150
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10140]
		,suffix_quest = 10160
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 80, param = []}]
		,desc = ?T("冒险者等级达到80级")
		,commit_rewards = [{3,500}]
	};
get(10160) -> 
	#quest_data{
		id = 10160
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10150]
		,suffix_quest = 10170
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 85, param = []}]
		,desc = ?T("冒险者等级达到85级")
		,commit_rewards = [{3,500}]
	};
get(10170) -> 
	#quest_data{
		id = 10170
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10160]
		,suffix_quest = 10180
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 90, param = []}]
		,desc = ?T("冒险者等级达到90级")
		,commit_rewards = [{3,500}]
	};
get(10180) -> 
	#quest_data{
		id = 10180
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10170]
		,suffix_quest = 10190
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 95, param = []}]
		,desc = ?T("冒险者等级达到95级")
		,commit_rewards = [{3,500}]
	};
get(10190) -> 
	#quest_data{
		id = 10190
		,name = ?T("角色等级")
		,type = 0
		,lev = 6
		,pre_quest = [10180]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 100, param = []}]
		,desc = ?T("冒险者等级达到100级")
		,commit_rewards = [{3,500}]
	};
get(11010) -> 
	#quest_data{
		id = 11010
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 11020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{lev,30}]}]
		,extra = {lev,30}
		,desc = ?T("1个英雄到达30级")
		,commit_rewards = [{72001,2},{1,50000}]
	};
get(11020) -> 
	#quest_data{
		id = 11020
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11010]
		,suffix_quest = 11030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 3, param = [{lev,30}]}]
		,extra = {lev,30}
		,desc = ?T("3个英雄到达30级")
		,commit_rewards = [{72001,2},{1,50000}]
	};
get(11030) -> 
	#quest_data{
		id = 11030
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11020]
		,suffix_quest = 11040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 5, param = [{lev,30}]}]
		,extra = {lev,30}
		,desc = ?T("5个英雄到达30级")
		,commit_rewards = [{72001,2},{1,50000}]
	};
get(11040) -> 
	#quest_data{
		id = 11040
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11030]
		,suffix_quest = 11050
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{lev,60}]}]
		,extra = {lev,60}
		,desc = ?T("1个英雄到达60级")
		,commit_rewards = [{72001,3},{1,80000}]
	};
get(11050) -> 
	#quest_data{
		id = 11050
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11040]
		,suffix_quest = 11060
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 3, param = [{lev,60}]}]
		,extra = {lev,60}
		,desc = ?T("3个英雄到达60级")
		,commit_rewards = [{72001,3},{1,80000}]
	};
get(11060) -> 
	#quest_data{
		id = 11060
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11050]
		,suffix_quest = 11070
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 5, param = [{lev,60}]}]
		,extra = {lev,60}
		,desc = ?T("5个英雄到达60级")
		,commit_rewards = [{72001,3},{1,80000}]
	};
get(11070) -> 
	#quest_data{
		id = 11070
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11060]
		,suffix_quest = 11080
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{lev,100}]}]
		,extra = {lev,100}
		,desc = ?T("1个英雄到达100级")
		,commit_rewards = [{72001,5},{1,100000}]
	};
get(11080) -> 
	#quest_data{
		id = 11080
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11070]
		,suffix_quest = 11090
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 3, param = [{lev,100}]}]
		,extra = {lev,100}
		,desc = ?T("3个英雄到达100级")
		,commit_rewards = [{72001,5},{1,100000}]
	};
get(11090) -> 
	#quest_data{
		id = 11090
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [11080]
		,suffix_quest = 11100
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 5, param = [{lev,100}]}]
		,extra = {lev,100}
		,desc = ?T("5个英雄到达100级")
		,commit_rewards = [{72001,5},{1,100000}]
	};
get(11100) -> 
	#quest_data{
		id = 11100
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [32018]
		,suffix_quest = 11110
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{lev,145}]}]
		,extra = {lev,145}
		,desc = ?T("1个英雄到达145级")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(11110) -> 
	#quest_data{
		id = 11110
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [32019]
		,suffix_quest = 11120
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 3, param = [{lev,145}]}]
		,extra = {lev,145}
		,desc = ?T("3个英雄到达145级")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(11120) -> 
	#quest_data{
		id = 11120
		,name = ?T("英雄培养")
		,type = 0
		,lev = 6
		,pre_quest = [32020]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 5, param = [{lev,145}]}]
		,extra = {lev,145}
		,desc = ?T("5个英雄到达145级")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(12010) -> 
	#quest_data{
		id = 12010
		,name = ?T("不亦乐乎")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 12020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_friend, target = 0, target_val = 1, param = [num]}]
		,desc = ?T("拥有第1个好友")
		,commit_rewards = [{1,50000}]
	};
get(12020) -> 
	#quest_data{
		id = 12020
		,name = ?T("不亦乐乎")
		,type = 0
		,lev = 6
		,pre_quest = [12010]
		,suffix_quest = 12030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_friend, target = 0, target_val = 5, param = [num]}]
		,desc = ?T("拥有5个好友")
		,commit_rewards = [{1,100000}]
	};
get(12030) -> 
	#quest_data{
		id = 12030
		,name = ?T("胜友如云 ")
		,type = 0
		,lev = 6
		,pre_quest = [12020]
		,suffix_quest = 12040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_friend_present, target = 0, target_val = 10, param = []}]
		,desc = ?T("赠送10次友情点")
		,commit_rewards = [{1,50000}]
	};
get(12040) -> 
	#quest_data{
		id = 12040
		,name = ?T("胜友如云 ")
		,type = 0
		,lev = 6
		,pre_quest = [12030]
		,suffix_quest = 12050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_friend_present, target = 0, target_val = 50, param = []}]
		,desc = ?T("赠送50次友情点")
		,commit_rewards = [{1,100000}]
	};
get(12050) -> 
	#quest_data{
		id = 12050
		,name = ?T("胜友如云 ")
		,type = 0
		,lev = 6
		,pre_quest = [12040]
		,suffix_quest = 12060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_friend_present, target = 0, target_val = 100, param = []}]
		,desc = ?T("赠送100次友情点")
		,commit_rewards = [{1,200000}]
	};
get(12060) -> 
	#quest_data{
		id = 12060
		,name = ?T("胜友如云 ")
		,type = 0
		,lev = 6
		,pre_quest = [12050]
		,suffix_quest = 12070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_friend_present, target = 0, target_val = 200, param = []}]
		,desc = ?T("赠送200次友情点")
		,commit_rewards = [{1,300000}]
	};
get(12070) -> 
	#quest_data{
		id = 12070
		,name = ?T("胜友如云 ")
		,type = 0
		,lev = 6
		,pre_quest = [12060]
		,suffix_quest = 12080
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_friend_present, target = 0, target_val = 500, param = []}]
		,desc = ?T("赠送500次友情点")
		,commit_rewards = [{1,500000}]
	};
get(12080) -> 
	#quest_data{
		id = 12080
		,name = ?T("胜友如云 ")
		,type = 0
		,lev = 6
		,pre_quest = [12070]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_friend_present, target = 0, target_val = 1000, param = []}]
		,desc = ?T("赠送1000次友情点")
		,commit_rewards = [{1,500000}]
	};
get(13010) -> 
	#quest_data{
		id = 13010
		,name = ?T("加入帮会")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_guild_join, target = 0, target_val = 1, param = []}]
		,desc = ?T("冒险者集合！")
		,commit_rewards = [{72001,2},{1,50000}]
	};
get(14010) -> 
	#quest_data{
		id = 14010
		,name = ?T("位面征战")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 14020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 10, param = []}]
		,desc = ?T("位面探险中击杀10个守卫")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(14020) -> 
	#quest_data{
		id = 14020
		,name = ?T("位面征战")
		,type = 0
		,lev = 6
		,pre_quest = [14010]
		,suffix_quest = 14030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 20, param = []}]
		,desc = ?T("位面探险中击杀20个守卫")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(14030) -> 
	#quest_data{
		id = 14030
		,name = ?T("位面征战")
		,type = 0
		,lev = 6
		,pre_quest = [14020]
		,suffix_quest = 14040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 50, param = []}]
		,desc = ?T("位面探险中击杀50个守卫")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(14040) -> 
	#quest_data{
		id = 14040
		,name = ?T("位面征战")
		,type = 0
		,lev = 6
		,pre_quest = [14030]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_planes_kill_guard, target = 0, target_val = 100, param = []}]
		,desc = ?T("位面探险中击杀100个守卫")
		,commit_rewards = [{72002,10},{1,100000}]
	};
get(15010) -> 
	#quest_data{
		id = 15010
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 15020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 5, param = [{eqm_quality,3}]}]
		,extra = {eqm_quality,3}
		,desc = ?T("获得5件紫色装备")
		,commit_rewards = [{72001,2},{1,100000}]
	};
get(15020) -> 
	#quest_data{
		id = 15020
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [15010]
		,suffix_quest = 15030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 10, param = [{eqm_quality,3}]}]
		,extra = {eqm_quality,3}
		,desc = ?T("获得10件紫色装备")
		,commit_rewards = [{72001,4},{1,100000}]
	};
get(15030) -> 
	#quest_data{
		id = 15030
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [15020]
		,suffix_quest = 15040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 25, param = [{eqm_quality,3}]}]
		,extra = {eqm_quality,3}
		,desc = ?T("获得25件紫色装备")
		,commit_rewards = [{72001,6},{1,100000}]
	};
get(15040) -> 
	#quest_data{
		id = 15040
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [15030]
		,suffix_quest = 15050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 50, param = [{eqm_quality,3}]}]
		,extra = {eqm_quality,3}
		,desc = ?T("获得50件紫色装备")
		,commit_rewards = [{72001,8},{1,100000}]
	};
get(15050) -> 
	#quest_data{
		id = 15050
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [15040]
		,suffix_quest = 15060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 100, param = [{eqm_quality,3}]}]
		,extra = {eqm_quality,3}
		,desc = ?T("获得100件紫色装备")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(15060) -> 
	#quest_data{
		id = 15060
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [15050]
		,suffix_quest = 15070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 200, param = [{eqm_quality,3}]}]
		,extra = {eqm_quality,3}
		,desc = ?T("获得200件紫色装备")
		,commit_rewards = [{72001,15},{1,100000}]
	};
get(15070) -> 
	#quest_data{
		id = 15070
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [15060]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 500, param = [{eqm_quality,3}]}]
		,extra = {eqm_quality,3}
		,desc = ?T("获得500件紫色装备")
		,commit_rewards = [{72001,20},{1,100000}]
	};
get(16010) -> 
	#quest_data{
		id = 16010
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 16020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 5, param = [{eqm_quality,4}]}]
		,extra = {eqm_quality,4}
		,desc = ?T("获得5件橙色装备")
		,commit_rewards = [{72001,4},{1,100000}]
	};
get(16020) -> 
	#quest_data{
		id = 16020
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [16010]
		,suffix_quest = 16030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 10, param = [{eqm_quality,4}]}]
		,extra = {eqm_quality,4}
		,desc = ?T("获得10件橙色装备")
		,commit_rewards = [{72001,6},{1,100000}]
	};
get(16030) -> 
	#quest_data{
		id = 16030
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [16020]
		,suffix_quest = 16040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 25, param = [{eqm_quality,4}]}]
		,extra = {eqm_quality,4}
		,desc = ?T("获得25件橙色装备")
		,commit_rewards = [{72001,8},{1,100000}]
	};
get(16040) -> 
	#quest_data{
		id = 16040
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [16030]
		,suffix_quest = 16050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 50, param = [{eqm_quality,4}]}]
		,extra = {eqm_quality,4}
		,desc = ?T("获得50件橙色装备")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(16050) -> 
	#quest_data{
		id = 16050
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [16040]
		,suffix_quest = 16060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 100, param = [{eqm_quality,4}]}]
		,extra = {eqm_quality,4}
		,desc = ?T("获得100件橙色装备")
		,commit_rewards = [{72001,15},{1,100000}]
	};
get(16060) -> 
	#quest_data{
		id = 16060
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [16050]
		,suffix_quest = 16070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 200, param = [{eqm_quality,4}]}]
		,extra = {eqm_quality,4}
		,desc = ?T("获得200件橙色装备")
		,commit_rewards = [{72001,20},{1,100000}]
	};
get(16070) -> 
	#quest_data{
		id = 16070
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [16060]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 500, param = [{eqm_quality,4}]}]
		,extra = {eqm_quality,4}
		,desc = ?T("获得500件橙色装备")
		,commit_rewards = [{72001,30},{1,100000}]
	};
get(17010) -> 
	#quest_data{
		id = 17010
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 17020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 10, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得10个4星英雄")
		,commit_rewards = [{72001,5},{1,100000}]
	};
get(17020) -> 
	#quest_data{
		id = 17020
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17010]
		,suffix_quest = 17030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 20, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得20个4星英雄")
		,commit_rewards = [{72001,5},{1,100000}]
	};
get(17030) -> 
	#quest_data{
		id = 17030
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17020]
		,suffix_quest = 17040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 40, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得40个4星英雄")
		,commit_rewards = [{72001,8},{1,100000}]
	};
get(17040) -> 
	#quest_data{
		id = 17040
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17030]
		,suffix_quest = 17050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 70, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得70个4星英雄")
		,commit_rewards = [{72001,8},{1,100000}]
	};
get(17050) -> 
	#quest_data{
		id = 17050
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17040]
		,suffix_quest = 17060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 100, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得100个4星英雄")
		,commit_rewards = [{72001,8},{1,100000}]
	};
get(17060) -> 
	#quest_data{
		id = 17060
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17050]
		,suffix_quest = 17070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 150, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得150个4星英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(17070) -> 
	#quest_data{
		id = 17070
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17060]
		,suffix_quest = 17080
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 200, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得200个4星英雄")
		,commit_rewards = [{72001,15},{1,100000}]
	};
get(17080) -> 
	#quest_data{
		id = 17080
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17070]
		,suffix_quest = 17090
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 300, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得300个4星英雄")
		,commit_rewards = [{72001,20},{1,100000}]
	};
get(17090) -> 
	#quest_data{
		id = 17090
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [17080]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 500, param = [{bind_star,4}]}]
		,extra = {bind_star,4}
		,desc = ?T("获得500个4星英雄")
		,commit_rewards = [{72001,30},{1,100000}]
	};
get(18010) -> 
	#quest_data{
		id = 18010
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 18020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 5, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得5个5星英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(18020) -> 
	#quest_data{
		id = 18020
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18010]
		,suffix_quest = 18030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 10, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得10个5星英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(18030) -> 
	#quest_data{
		id = 18030
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18020]
		,suffix_quest = 18040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 20, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得20个5星英雄")
		,commit_rewards = [{72001,12},{1,100000}]
	};
get(18040) -> 
	#quest_data{
		id = 18040
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18030]
		,suffix_quest = 18050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 35, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得35个5星英雄")
		,commit_rewards = [{72001,12},{1,100000}]
	};
get(18050) -> 
	#quest_data{
		id = 18050
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18040]
		,suffix_quest = 18060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 55, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得55个5星英雄")
		,commit_rewards = [{72001,12},{1,100000}]
	};
get(18060) -> 
	#quest_data{
		id = 18060
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18050]
		,suffix_quest = 18070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 80, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得80个5星英雄")
		,commit_rewards = [{72001,12},{1,100000}]
	};
get(18070) -> 
	#quest_data{
		id = 18070
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18060]
		,suffix_quest = 18080
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 110, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得110个5星英雄")
		,commit_rewards = [{72001,15},{1,100000}]
	};
get(18080) -> 
	#quest_data{
		id = 18080
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18070]
		,suffix_quest = 18090
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 150, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得150个5星英雄")
		,commit_rewards = [{72001,20},{1,100000}]
	};
get(18090) -> 
	#quest_data{
		id = 18090
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18080]
		,suffix_quest = 18100
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 200, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得200个5星英雄")
		,commit_rewards = [{72001,30},{1,100000}]
	};
get(18100) -> 
	#quest_data{
		id = 18100
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [18090]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 500, param = [{bind_star,5}]}]
		,extra = {bind_star,5}
		,desc = ?T("获得500个5星英雄")
		,commit_rewards = [{72001,50},{1,100000}]
	};
get(19010) -> 
	#quest_data{
		id = 19010
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 19020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,6}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得1个6星英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(19020) -> 
	#quest_data{
		id = 19020
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [19010]
		,suffix_quest = 19030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 5, param = [{bind_star,6}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得5个6星英雄")
		,commit_rewards = [{72001,12},{1,100000}]
	};
get(19030) -> 
	#quest_data{
		id = 19030
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [19020]
		,suffix_quest = 19040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 10, param = [{bind_star,6}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得10个6星英雄")
		,commit_rewards = [{72001,20},{1,100000}]
	};
get(19040) -> 
	#quest_data{
		id = 19040
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [19030]
		,suffix_quest = 19050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 20, param = [{bind_star,6}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得20个6星英雄")
		,commit_rewards = [{72001,30},{1,100000}]
	};
get(19050) -> 
	#quest_data{
		id = 19050
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [19040]
		,suffix_quest = 19060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 50, param = [{bind_star,6}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得50个6星英雄")
		,commit_rewards = [{72001,40},{1,100000}]
	};
get(19060) -> 
	#quest_data{
		id = 19060
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = [19050]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 100, param = [{bind_star,6}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得100个6星英雄")
		,commit_rewards = [{72001,50},{1,100000}]
	};
get(20010) -> 
	#quest_data{
		id = 20010
		,name = ?T("竞技选手")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 20020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_score, target = 1500, target_val = 1, param = []}]
		,desc = ?T("竞技场达到1500分")
		,commit_rewards = [{72002,5},{1,100000}]
	};
get(20020) -> 
	#quest_data{
		id = 20020
		,name = ?T("竞技选手")
		,type = 0
		,lev = 6
		,pre_quest = [20010]
		,suffix_quest = 20030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_score, target = 2000, target_val = 1, param = []}]
		,desc = ?T("竞技场达到2000分")
		,commit_rewards = [{72002,5},{1,200000}]
	};
get(20030) -> 
	#quest_data{
		id = 20030
		,name = ?T("竞技选手")
		,type = 0
		,lev = 6
		,pre_quest = [20020]
		,suffix_quest = 20040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_score, target = 2500, target_val = 1, param = []}]
		,desc = ?T("竞技场达到2500分")
		,commit_rewards = [{72002,8},{1,300000}]
	};
get(20040) -> 
	#quest_data{
		id = 20040
		,name = ?T("竞技选手")
		,type = 0
		,lev = 6
		,pre_quest = [20030]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_score, target = 3000, target_val = 1, param = []}]
		,desc = ?T("竞技场达到3000分")
		,commit_rewards = [{72002,8},{1,500000}]
	};
get(21010) -> 
	#quest_data{
		id = 21010
		,name = ?T("符文进阶")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 21020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_artifact_compose, target = 0, target_val = 1, param = []}]
		,desc = ?T("参与1次符文合成")
		,commit_rewards = [{72001,2},{1,50000}]
	};
get(21020) -> 
	#quest_data{
		id = 21020
		,name = ?T("符文进阶")
		,type = 0
		,lev = 6
		,pre_quest = [21010]
		,suffix_quest = 21030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_artifact_compose, target = 0, target_val = 10, param = []}]
		,desc = ?T("参与10次符文合成")
		,commit_rewards = [{72001,5},{1,80000}]
	};
get(21030) -> 
	#quest_data{
		id = 21030
		,name = ?T("符文进阶")
		,type = 0
		,lev = 6
		,pre_quest = [21020]
		,suffix_quest = 21040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_artifact_compose, target = 0, target_val = 25, param = []}]
		,desc = ?T("参与25次符文合成")
		,commit_rewards = [{72001,8},{1,100000}]
	};
get(21040) -> 
	#quest_data{
		id = 21040
		,name = ?T("符文进阶")
		,type = 0
		,lev = 6
		,pre_quest = [21030]
		,suffix_quest = 21050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_artifact_compose, target = 0, target_val = 50, param = []}]
		,desc = ?T("参与50次符文合成")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(21050) -> 
	#quest_data{
		id = 21050
		,name = ?T("符文进阶")
		,type = 0
		,lev = 6
		,pre_quest = [21040]
		,suffix_quest = 21060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_artifact_compose, target = 0, target_val = 100, param = []}]
		,desc = ?T("参与100次符文合成")
		,commit_rewards = [{72001,12},{1,100000}]
	};
get(21060) -> 
	#quest_data{
		id = 21060
		,name = ?T("符文进阶")
		,type = 0
		,lev = 6
		,pre_quest = [21050]
		,suffix_quest = 21070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_artifact_compose, target = 0, target_val = 200, param = []}]
		,desc = ?T("参与200次符文合成")
		,commit_rewards = [{72001,20},{1,100000}]
	};
get(21070) -> 
	#quest_data{
		id = 21070
		,name = ?T("符文进阶")
		,type = 0
		,lev = 6
		,pre_quest = [21060]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_artifact_compose, target = 0, target_val = 500, param = []}]
		,desc = ?T("参与500次符文合成")
		,commit_rewards = [{72001,30},{1,100000}]
	};
get(22010) -> 
	#quest_data{
		id = 22010
		,name = ?T("历练达人")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 22020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 20, param = []}]
		,desc = ?T("完成20次日常副本")
		,commit_rewards = [{72001,5},{1,50000}]
	};
get(22020) -> 
	#quest_data{
		id = 22020
		,name = ?T("历练达人")
		,type = 0
		,lev = 6
		,pre_quest = [22010]
		,suffix_quest = 22030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 50, param = []}]
		,desc = ?T("完成50次日常副本")
		,commit_rewards = [{72001,8},{1,80000}]
	};
get(22030) -> 
	#quest_data{
		id = 22030
		,name = ?T("历练达人")
		,type = 0
		,lev = 6
		,pre_quest = [22020]
		,suffix_quest = 22040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 100, param = []}]
		,desc = ?T("完成100次日常副本")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(22040) -> 
	#quest_data{
		id = 22040
		,name = ?T("历练达人")
		,type = 0
		,lev = 6
		,pre_quest = [22030]
		,suffix_quest = 22050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 200, param = []}]
		,desc = ?T("完成200次日常副本")
		,commit_rewards = [{72001,15},{1,150000}]
	};
get(22050) -> 
	#quest_data{
		id = 22050
		,name = ?T("历练达人")
		,type = 0
		,lev = 6
		,pre_quest = [22040]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_dungeon_stone_fight, target = 0, target_val = 500, param = []}]
		,desc = ?T("完成500次日常副本")
		,commit_rewards = [{72001,20},{1,200000}]
	};
get(23010) -> 
	#quest_data{
		id = 23010
		,name = ?T("先知呼唤")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 23020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 5, param = []}]
		,desc = ?T("先知圣殿召唤5次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(23020) -> 
	#quest_data{
		id = 23020
		,name = ?T("先知呼唤")
		,type = 0
		,lev = 6
		,pre_quest = [23010]
		,suffix_quest = 23030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 10, param = []}]
		,desc = ?T("先知圣殿召唤10次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(23030) -> 
	#quest_data{
		id = 23030
		,name = ?T("先知呼唤")
		,type = 0
		,lev = 6
		,pre_quest = [23020]
		,suffix_quest = 23040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 20, param = []}]
		,desc = ?T("先知圣殿召唤20次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(23040) -> 
	#quest_data{
		id = 23040
		,name = ?T("先知呼唤")
		,type = 0
		,lev = 6
		,pre_quest = [23030]
		,suffix_quest = 23050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 50, param = []}]
		,desc = ?T("先知圣殿召唤50次")
		,commit_rewards = [{72001,15},{1,150000}]
	};
get(23050) -> 
	#quest_data{
		id = 23050
		,name = ?T("先知呼唤")
		,type = 0
		,lev = 6
		,pre_quest = [23040]
		,suffix_quest = 23060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 100, param = []}]
		,desc = ?T("先知圣殿召唤100次")
		,commit_rewards = [{72001,20},{1,200000}]
	};
get(23060) -> 
	#quest_data{
		id = 23060
		,name = ?T("先知呼唤")
		,type = 0
		,lev = 6
		,pre_quest = [23050]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_recruit_high, target = 0, target_val = 200, param = []}]
		,desc = ?T("先知圣殿召唤200次")
		,commit_rewards = [{72001,30},{1,300000}]
	};
get(24010) -> 
	#quest_data{
		id = 24010
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 24020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [4]}]
		,desc = ?T("接取1次橙色远航订单")
		,commit_rewards = [{72001,5},{1,50000}]
	};
get(24020) -> 
	#quest_data{
		id = 24020
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [24010]
		,suffix_quest = 24030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 10, param = [4]}]
		,desc = ?T("接取10次橙色远航订单")
		,commit_rewards = [{72001,8},{1,100000}]
	};
get(24030) -> 
	#quest_data{
		id = 24030
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [24020]
		,suffix_quest = 24040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 50, param = [4]}]
		,desc = ?T("接取50次橙色远航订单")
		,commit_rewards = [{72001,10},{1,200000}]
	};
get(24040) -> 
	#quest_data{
		id = 24040
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [24030]
		,suffix_quest = 24050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 100, param = [4]}]
		,desc = ?T("接取100次橙色远航订单")
		,commit_rewards = [{72001,12},{1,300000}]
	};
get(24050) -> 
	#quest_data{
		id = 24050
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [24040]
		,suffix_quest = 24060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 200, param = [4]}]
		,desc = ?T("接取200次橙色远航订单")
		,commit_rewards = [{72001,15},{1,500000}]
	};
get(24060) -> 
	#quest_data{
		id = 24060
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [24050]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 500, param = [4]}]
		,desc = ?T("接取500次橙色远航订单")
		,commit_rewards = [{72001,30},{1,1000000}]
	};
get(25010) -> 
	#quest_data{
		id = 25010
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 25020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 1, param = [5]}]
		,desc = ?T("接取1次红色远航订单")
		,commit_rewards = [{72002,5},{1,100000}]
	};
get(25020) -> 
	#quest_data{
		id = 25020
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [25010]
		,suffix_quest = 25030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 10, param = [5]}]
		,desc = ?T("接取10次红色远航订单")
		,commit_rewards = [{72002,5},{1,200000}]
	};
get(25030) -> 
	#quest_data{
		id = 25030
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [25020]
		,suffix_quest = 25040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 50, param = [5]}]
		,desc = ?T("接取50次红色远航订单")
		,commit_rewards = [{72002,8},{1,300000}]
	};
get(25040) -> 
	#quest_data{
		id = 25040
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [25030]
		,suffix_quest = 25050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 100, param = [5]}]
		,desc = ?T("接取100次红色远航订单")
		,commit_rewards = [{72002,8},{1,500000}]
	};
get(25050) -> 
	#quest_data{
		id = 25050
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [25040]
		,suffix_quest = 25060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 200, param = [5]}]
		,desc = ?T("接取200次红色远航订单")
		,commit_rewards = [{72002,12},{1,500000}]
	};
get(25060) -> 
	#quest_data{
		id = 25060
		,name = ?T("远航订单")
		,type = 0
		,lev = 6
		,pre_quest = [25050]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_shipping, target = 0, target_val = 500, param = [5]}]
		,desc = ?T("接取500次红色远航订单")
		,commit_rewards = [{72002,12},{1,500000}]
	};
get(26010) -> 
	#quest_data{
		id = 26010
		,name = ?T("祭祀小屋")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 26020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner_decompose, target = 0, target_val = 10, param = []}]
		,desc = ?T("献祭10个英雄")
		,commit_rewards = [{72001,5},{1,50000}]
	};
get(26020) -> 
	#quest_data{
		id = 26020
		,name = ?T("祭祀小屋")
		,type = 0
		,lev = 6
		,pre_quest = [26010]
		,suffix_quest = 26030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner_decompose, target = 0, target_val = 50, param = []}]
		,desc = ?T("献祭50个英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(26030) -> 
	#quest_data{
		id = 26030
		,name = ?T("祭祀小屋")
		,type = 0
		,lev = 6
		,pre_quest = [26020]
		,suffix_quest = 26040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner_decompose, target = 0, target_val = 100, param = []}]
		,desc = ?T("献祭100个英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(26040) -> 
	#quest_data{
		id = 26040
		,name = ?T("祭祀小屋")
		,type = 0
		,lev = 6
		,pre_quest = [26030]
		,suffix_quest = 26050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner_decompose, target = 0, target_val = 200, param = []}]
		,desc = ?T("献祭200个英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(26050) -> 
	#quest_data{
		id = 26050
		,name = ?T("祭祀小屋")
		,type = 0
		,lev = 6
		,pre_quest = [26040]
		,suffix_quest = 26060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner_decompose, target = 0, target_val = 500, param = []}]
		,desc = ?T("献祭500个英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(26060) -> 
	#quest_data{
		id = 26060
		,name = ?T("祭祀小屋")
		,type = 0
		,lev = 6
		,pre_quest = [26050]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_partner_decompose, target = 0, target_val = 1000, param = []}]
		,desc = ?T("献祭1000个英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(27010) -> 
	#quest_data{
		id = 27010
		,name = ?T("为了公会")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 27020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 5, param = []}]
		,desc = ?T("挑战5次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(27020) -> 
	#quest_data{
		id = 27020
		,name = ?T("为了公会")
		,type = 0
		,lev = 6
		,pre_quest = [27010]
		,suffix_quest = 27030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 10, param = []}]
		,desc = ?T("挑战10次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(27030) -> 
	#quest_data{
		id = 27030
		,name = ?T("为了公会")
		,type = 0
		,lev = 6
		,pre_quest = [27020]
		,suffix_quest = 27040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 20, param = []}]
		,desc = ?T("挑战20次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(27040) -> 
	#quest_data{
		id = 27040
		,name = ?T("为了公会")
		,type = 0
		,lev = 6
		,pre_quest = [27030]
		,suffix_quest = 27050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 40, param = []}]
		,desc = ?T("挑战40次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(27050) -> 
	#quest_data{
		id = 27050
		,name = ?T("为了公会")
		,type = 0
		,lev = 6
		,pre_quest = [27040]
		,suffix_quest = 27060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 70, param = []}]
		,desc = ?T("挑战70次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(27060) -> 
	#quest_data{
		id = 27060
		,name = ?T("为了公会")
		,type = 0
		,lev = 6
		,pre_quest = [27050]
		,suffix_quest = 27070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 100, param = []}]
		,desc = ?T("挑战100次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(27070) -> 
	#quest_data{
		id = 27070
		,name = ?T("为了公会")
		,type = 0
		,lev = 6
		,pre_quest = [27060]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight, target = 0, target_val = 150, param = []}]
		,desc = ?T("挑战150次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(28010) -> 
	#quest_data{
		id = 28010
		,name = ?T("致命一击")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 28020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight_ko, target = 0, target_val = 1, param = []}]
		,desc = ?T("成功击杀1次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(28020) -> 
	#quest_data{
		id = 28020
		,name = ?T("致命一击")
		,type = 0
		,lev = 6
		,pre_quest = [28010]
		,suffix_quest = 28030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight_ko, target = 0, target_val = 10, param = []}]
		,desc = ?T("成功击杀10次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(28030) -> 
	#quest_data{
		id = 28030
		,name = ?T("致命一击")
		,type = 0
		,lev = 6
		,pre_quest = [28020]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_guild_dun_fight_ko, target = 0, target_val = 20, param = []}]
		,desc = ?T("成功击杀20次公会Boss")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(29010) -> 
	#quest_data{
		id = 29010
		,name = ?T("星河神殿")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_primus_fight, target = 0, target_val = 1, param = []}]
		,desc = ?T("参与一次星河神殿")
		,commit_rewards = [{10,100},{1,100000}]
	};
get(30010) -> 
	#quest_data{
		id = 30010
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 30020
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 5, param = [{eqm_quality,5}]}]
		,extra = {eqm_quality,5}
		,desc = ?T("获得5件红色装备")
		,commit_rewards = [{72002,5},{1,300000}]
	};
get(30020) -> 
	#quest_data{
		id = 30020
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [30010]
		,suffix_quest = 30030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 10, param = [{eqm_quality,5}]}]
		,extra = {eqm_quality,5}
		,desc = ?T("获得10件红色装备")
		,commit_rewards = [{72002,8},{1,300000}]
	};
get(30030) -> 
	#quest_data{
		id = 30030
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [30020]
		,suffix_quest = 30040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 25, param = [{eqm_quality,5}]}]
		,extra = {eqm_quality,5}
		,desc = ?T("获得25件红色装备")
		,commit_rewards = [{72002,8},{1,300000}]
	};
get(30040) -> 
	#quest_data{
		id = 30040
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [30030]
		,suffix_quest = 30050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 50, param = [{eqm_quality,5}]}]
		,extra = {eqm_quality,5}
		,desc = ?T("获得50件红色装备")
		,commit_rewards = [{72002,12},{1,300000}]
	};
get(30050) -> 
	#quest_data{
		id = 30050
		,name = ?T("装备收集")
		,type = 0
		,lev = 6
		,pre_quest = [30040]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_item, target = 0, target_val = 100, param = [{eqm_quality,5}]}]
		,extra = {eqm_quality,5}
		,desc = ?T("获得100件红色装备")
		,commit_rewards = [{72002,15},{1,300000}]
	};
get(31010) -> 
	#quest_data{
		id = 31010
		,name = ?T("战力小成")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,suffix_quest = 31020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 50000, param = []}]
		,desc = ?T("总战力达到5万")
		,commit_rewards = [{72001,5},{1,100000}]
	};
get(31020) -> 
	#quest_data{
		id = 31020
		,name = ?T("战力小成")
		,type = 0
		,lev = 6
		,pre_quest = [31010]
		,suffix_quest = 31030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 100000, param = []}]
		,desc = ?T("总战力达到10万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31030) -> 
	#quest_data{
		id = 31030
		,name = ?T("战力小成")
		,type = 0
		,lev = 6
		,pre_quest = [31020]
		,suffix_quest = 31040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 150000, param = []}]
		,desc = ?T("总战力达到15万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31040) -> 
	#quest_data{
		id = 31040
		,name = ?T("战力大成")
		,type = 0
		,lev = 6
		,pre_quest = [31030]
		,suffix_quest = 31050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 200000, param = []}]
		,desc = ?T("总战力达到20万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31050) -> 
	#quest_data{
		id = 31050
		,name = ?T("战力大成")
		,type = 0
		,lev = 6
		,pre_quest = [31040]
		,suffix_quest = 31060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 250000, param = []}]
		,desc = ?T("总战力达到25万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31060) -> 
	#quest_data{
		id = 31060
		,name = ?T("战力大成")
		,type = 0
		,lev = 6
		,pre_quest = [31050]
		,suffix_quest = 31070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 300000, param = []}]
		,desc = ?T("总战力达到30万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31070) -> 
	#quest_data{
		id = 31070
		,name = ?T("战力大成")
		,type = 0
		,lev = 6
		,pre_quest = [31060]
		,suffix_quest = 31080
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 350000, param = []}]
		,desc = ?T("总战力达到35万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31080) -> 
	#quest_data{
		id = 31080
		,name = ?T("战力大成")
		,type = 0
		,lev = 6
		,pre_quest = [31070]
		,suffix_quest = 31090
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 400000, param = []}]
		,desc = ?T("总战力达到40万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31090) -> 
	#quest_data{
		id = 31090
		,name = ?T("战力大成")
		,type = 0
		,lev = 6
		,pre_quest = [31080]
		,suffix_quest = 31100
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 450000, param = []}]
		,desc = ?T("总战力达到45万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(31100) -> 
	#quest_data{
		id = 31100
		,name = ?T("战力大成")
		,type = 0
		,lev = 6
		,pre_quest = [31090]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 500000, param = []}]
		,desc = ?T("总战力达到50万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(32010) -> 
	#quest_data{
		id = 32010
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,9}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得1个9星英雄")
		,commit_rewards = [{40416,1},{40316,1}]
	};
get(32020) -> 
	#quest_data{
		id = 32020
		,name = ?T("伙伴召集")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,10}]}]
		,extra = {bind_star,6}
		,desc = ?T("获得1个10星英雄")
		,commit_rewards = [{40216,1},{40116,1}]
	};
get(33010) -> 
	#quest_data{
		id = 33010
		,name = ?T("竞技高手")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_rank, target = 10, target_val = 1, param = []}]
		,desc = ?T("竞技场排行达到前10名")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(33020) -> 
	#quest_data{
		id = 33020
		,name = ?T("竞技宗师")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_rank, target = 3, target_val = 1, param = []}]
		,desc = ?T("竞技场排行达到前3名")
		,commit_rewards = [{72002,5},{1,100000}]
	};
get(33030) -> 
	#quest_data{
		id = 33030
		,name = ?T("竞技宗师")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_rank, target = 2, target_val = 1, param = []}]
		,desc = ?T("竞技场排行达到第2名")
		,commit_rewards = [{72002,5},{1,100000}]
	};
get(33040) -> 
	#quest_data{
		id = 33040
		,name = ?T("竞技天王")
		,type = 0
		,lev = 6
		,pre_quest = 0
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_arena_rank, target = 1, target_val = 1, param = []}]
		,desc = ?T("竞技场排行达到第1名")
		,commit_rewards = [{72002,5},{1,100000}]
	};
get(60010) -> 
	#quest_data{
		id = 60010
		,name = ?T("以弱胜强")
		,type = 0
		,lev = 55
		,pre_quest = 0
		,suffix_quest = 60020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 10, param = [{power_less,100000}]}]
		,desc = ?T("PVP中跨10万战力战胜对手10次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(60020) -> 
	#quest_data{
		id = 60020
		,name = ?T("以弱胜强")
		,type = 0
		,lev = 55
		,pre_quest = [60010]
		,suffix_quest = 60030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 10, param = [{power_less,200000}]}]
		,desc = ?T("PVP中跨20万战力战胜对手10次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(60030) -> 
	#quest_data{
		id = 60030
		,name = ?T("以弱胜强")
		,type = 0
		,lev = 55
		,pre_quest = [60020]
		,suffix_quest = 60040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 10, param = [{power_less,300000}]}]
		,desc = ?T("PVP中跨30万战力战胜对手10次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(60040) -> 
	#quest_data{
		id = 60040
		,name = ?T("以弱胜强")
		,type = 0
		,lev = 55
		,pre_quest = [60030]
		,suffix_quest = 60050
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 5, param = [{power_less,400000}]}]
		,desc = ?T("PVP中跨40万战力战胜对手5次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(60050) -> 
	#quest_data{
		id = 60050
		,name = ?T("以弱胜强")
		,type = 0
		,lev = 55
		,pre_quest = [60040]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 5, param = [{power_less,500000}]}]
		,desc = ?T("PVP中跨50万战力战胜对手5次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(61010) -> 
	#quest_data{
		id = 61010
		,name = ?T("大获全胜")
		,type = 0
		,lev = 55
		,pre_quest = 0
		,suffix_quest = 61020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 1, param = [{power_hpmax_less,0}]}]
		,desc = ?T("PVP满血战胜战力高于自身的玩家1次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(61020) -> 
	#quest_data{
		id = 61020
		,name = ?T("大获全胜")
		,type = 0
		,lev = 55
		,pre_quest = [61010]
		,suffix_quest = 61030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 10, param = [{power_hpmax_less,0}]}]
		,desc = ?T("PVP满血战胜战力高于自身的玩家10次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(61030) -> 
	#quest_data{
		id = 61030
		,name = ?T("大获全胜")
		,type = 0
		,lev = 55
		,pre_quest = [61020]
		,suffix_quest = 61040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 50, param = [{power_hpmax_less,0}]}]
		,desc = ?T("PVP满血战胜战力高于自身的玩家50次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(61040) -> 
	#quest_data{
		id = 61040
		,name = ?T("大获全胜")
		,type = 0
		,lev = 55
		,pre_quest = [61030]
		,suffix_quest = 61050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 100, param = [{power_hpmax_less,0}]}]
		,desc = ?T("PVP满血战胜战力高于自身的玩家100次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(61050) -> 
	#quest_data{
		id = 61050
		,name = ?T("大获全胜")
		,type = 0
		,lev = 55
		,pre_quest = [61040]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 200, param = [{power_hpmax_less,0}]}]
		,desc = ?T("PVP满血战胜战力高于自身的玩家200次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(63010) -> 
	#quest_data{
		id = 63010
		,name = ?T("眩晕之锤")
		,type = 0
		,lev = 20
		,pre_quest = 0
		,suffix_quest = 63020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 50, param = [{hallows_hammer,0}]}]
		,desc = ?T("PVP中累计用[魔神之锤]眩晕敌人50次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(63020) -> 
	#quest_data{
		id = 63020
		,name = ?T("眩晕之锤")
		,type = 0
		,lev = 20
		,pre_quest = [63010]
		,suffix_quest = 63030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 100, param = [{hallows_hammer,0}]}]
		,desc = ?T("PVP中累计用[魔神之锤]眩晕敌人100次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(63030) -> 
	#quest_data{
		id = 63030
		,name = ?T("眩晕之锤")
		,type = 0
		,lev = 20
		,pre_quest = [63020]
		,suffix_quest = 63040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 200, param = [{hallows_hammer,0}]}]
		,desc = ?T("PVP中累计用[魔神之锤]眩晕敌人200次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(63040) -> 
	#quest_data{
		id = 63040
		,name = ?T("眩晕之锤")
		,type = 0
		,lev = 20
		,pre_quest = [63030]
		,suffix_quest = 63050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 500, param = [{hallows_hammer,0}]}]
		,desc = ?T("PVP中累计用[魔神之锤]眩晕敌人500次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(63050) -> 
	#quest_data{
		id = 63050
		,name = ?T("眩晕之锤")
		,type = 0
		,lev = 20
		,pre_quest = [63040]
		,suffix_quest = 63060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 1000, param = [{hallows_hammer,0}]}]
		,desc = ?T("PVP中累计用[魔神之锤]眩晕敌人1000次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(63060) -> 
	#quest_data{
		id = 63060
		,name = ?T("眩晕之锤")
		,type = 0
		,lev = 20
		,pre_quest = [63050]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_pvp_over, target = 0, target_val = 2000, param = [{hallows_hammer,0}]}]
		,desc = ?T("PVP中累计用[魔神之锤]眩晕敌人2000次")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(67010) -> 
	#quest_data{
		id = 67010
		,name = ?T("英雄不朽")
		,type = 0
		,lev = 55
		,pre_quest = 0
		,suffix_quest = 67020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{revive_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],1,5}]}]
		,desc = ?T("PVP单场战斗触发5次保命/神佑")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(67020) -> 
	#quest_data{
		id = 67020
		,name = ?T("英雄不朽")
		,type = 0
		,lev = 55
		,pre_quest = [67010]
		,suffix_quest = 67030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{revive_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],1,10}]}]
		,desc = ?T("PVP单场战斗触发10次保命/神佑")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(67030) -> 
	#quest_data{
		id = 67030
		,name = ?T("英雄不朽")
		,type = 0
		,lev = 55
		,pre_quest = [67020]
		,suffix_quest = 67040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{revive_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],1,15}]}]
		,desc = ?T("PVP单场战斗触发15次保命/神佑")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(67040) -> 
	#quest_data{
		id = 67040
		,name = ?T("英雄不朽")
		,type = 0
		,lev = 55
		,pre_quest = [67030]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{revive_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],1,20}]}]
		,desc = ?T("PVP单场战斗触发20次保命/神佑")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(68010) -> 
	#quest_data{
		id = 68010
		,name = ?T("不朽之力")
		,type = 0
		,lev = 55
		,pre_quest = 0
		,suffix_quest = 68020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{revive_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],2,5}]}]
		,desc = ?T("PVP单场战斗使用技能复活5位英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(68020) -> 
	#quest_data{
		id = 68020
		,name = ?T("不朽之力")
		,type = 0
		,lev = 55
		,pre_quest = [68010]
		,suffix_quest = 68030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{revive_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],2,7}]}]
		,desc = ?T("PVP单场战斗使用技能复活7位英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(68030) -> 
	#quest_data{
		id = 68030
		,name = ?T("不朽之力")
		,type = 0
		,lev = 55
		,pre_quest = [68020]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{revive_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],2,10}]}]
		,desc = ?T("PVP单场战斗使用技能复活10位英雄")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(69010) -> 
	#quest_data{
		id = 69010
		,name = ?T("闪避流")
		,type = 0
		,lev = 55
		,pre_quest = 0
		,suffix_quest = 69020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{dodge_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],10}]}]
		,desc = ?T("PVP单场战斗累计触发10次闪避")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(69020) -> 
	#quest_data{
		id = 69020
		,name = ?T("闪避流")
		,type = 0
		,lev = 55
		,pre_quest = [69010]
		,suffix_quest = 69030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{dodge_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],20}]}]
		,desc = ?T("PVP单场战斗累计触发20次闪避")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(69030) -> 
	#quest_data{
		id = 69030
		,name = ?T("闪避流")
		,type = 0
		,lev = 55
		,pre_quest = [69020]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{dodge_count,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],30}]}]
		,desc = ?T("PVP单场战斗累计触发30次闪避")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(70010) -> 
	#quest_data{
		id = 70010
		,name = ?T("输出爆炸")
		,type = 0
		,lev = 55
		,pre_quest = 0
		,suffix_quest = 70020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{hurt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],2000000}]}]
		,desc = ?T("PVP中任意英雄单场伤害量达到200万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(70020) -> 
	#quest_data{
		id = 70020
		,name = ?T("输出爆炸")
		,type = 0
		,lev = 55
		,pre_quest = [70010]
		,suffix_quest = 70030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{hurt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],3000000}]}]
		,desc = ?T("PVP中任意英雄单场伤害量达到300万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(70030) -> 
	#quest_data{
		id = 70030
		,name = ?T("输出爆炸")
		,type = 0
		,lev = 55
		,pre_quest = [70020]
		,suffix_quest = 70040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{hurt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],4000000}]}]
		,desc = ?T("PVP中任意英雄单场伤害量达到400万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(70040) -> 
	#quest_data{
		id = 70040
		,name = ?T("输出爆炸")
		,type = 0
		,lev = 55
		,pre_quest = [70030]
		,suffix_quest = 70050
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{hurt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],5000000}]}]
		,desc = ?T("PVP中任意英雄单场伤害量达到500万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(70050) -> 
	#quest_data{
		id = 70050
		,name = ?T("输出爆炸")
		,type = 0
		,lev = 55
		,pre_quest = [70040]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{hurt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],6000000}]}]
		,desc = ?T("PVP中任意英雄单场伤害量达到600万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(71010) -> 
	#quest_data{
		id = 71010
		,name = ?T("治疗之神")
		,type = 0
		,lev = 55
		,pre_quest = 0
		,suffix_quest = 71020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{curt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],1000000}]}]
		,desc = ?T("PVP中任意英雄单场治疗量达到100万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(71020) -> 
	#quest_data{
		id = 71020
		,name = ?T("治疗之神")
		,type = 0
		,lev = 55
		,pre_quest = [71010]
		,suffix_quest = 71030
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{curt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],2000000}]}]
		,desc = ?T("PVP中任意英雄单场治疗量达到200万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(71030) -> 
	#quest_data{
		id = 71030
		,name = ?T("治疗之神")
		,type = 0
		,lev = 55
		,pre_quest = [71020]
		,suffix_quest = 71040
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{curt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],3000000}]}]
		,desc = ?T("PVP中任意英雄单场治疗量达到300万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(71040) -> 
	#quest_data{
		id = 71040
		,name = ?T("治疗之神")
		,type = 0
		,lev = 55
		,pre_quest = [71030]
		,suffix_quest = 71050
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{curt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],4000000}]}]
		,desc = ?T("PVP中任意英雄单场治疗量达到400万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(71050) -> 
	#quest_data{
		id = 71050
		,name = ?T("治疗之神")
		,type = 0
		,lev = 55
		,pre_quest = [71040]
		,suffix_quest = 71060
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{curt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],5000000}]}]
		,desc = ?T("PVP中任意英雄单场治疗量达到500万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(71060) -> 
	#quest_data{
		id = 71060
		,name = ?T("治疗之神")
		,type = 0
		,lev = 55
		,pre_quest = [71050]
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1, param = [{curt,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105],6000000}]}]
		,desc = ?T("PVP中任意英雄单场治疗量达到600万")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(72010) -> 
	#quest_data{
		id = 72010
		,name = ?T("神器之力")
		,type = 0
		,lev = 10
		,pre_quest = 0
		,suffix_quest = 72020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 100, param = [{halo_kill_num,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105]}]}]
		,desc = ?T("PVP中使用神器累计造成100次击杀")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(72020) -> 
	#quest_data{
		id = 72020
		,name = ?T("神器之力")
		,type = 0
		,lev = 10
		,pre_quest = [72010]
		,suffix_quest = 72030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 200, param = [{halo_kill_num,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105]}]}]
		,desc = ?T("PVP中使用神器累计造成200次击杀")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(72030) -> 
	#quest_data{
		id = 72030
		,name = ?T("神器之力")
		,type = 0
		,lev = 10
		,pre_quest = [72020]
		,suffix_quest = 72040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 500, param = [{halo_kill_num,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105]}]}]
		,desc = ?T("PVP中使用神器累计造成500次击杀")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(72040) -> 
	#quest_data{
		id = 72040
		,name = ?T("神器之力")
		,type = 0
		,lev = 10
		,pre_quest = [72030]
		,suffix_quest = 72050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 1000, param = [{halo_kill_num,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105]}]}]
		,desc = ?T("PVP中使用神器累计造成1000次击杀")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(72050) -> 
	#quest_data{
		id = 72050
		,name = ?T("神器之力")
		,type = 0
		,lev = 10
		,pre_quest = [72040]
		,suffix_quest = 72060
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 2000, param = [{halo_kill_num,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105]}]}]
		,desc = ?T("PVP中使用神器累计造成2000次击杀")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(72060) -> 
	#quest_data{
		id = 72060
		,name = ?T("神器之力")
		,type = 0
		,lev = 10
		,pre_quest = [72050]
		,suffix_quest = 72070
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 5000, param = [{halo_kill_num,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105]}]}]
		,desc = ?T("PVP中使用神器累计造成5000次击杀")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(72070) -> 
	#quest_data{
		id = 72070
		,name = ?T("神器之力")
		,type = 0
		,lev = 10
		,pre_quest = [72060]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_combat_over, target = 0, target_val = 10000, param = [{halo_kill_num,[3,4,5,6,7,9,11,12,13,14,15,16,17,19,20,21,22,25,26,27,29,32,33,34,105]}]}]
		,desc = ?T("PVP中使用神器累计造成10000次击杀")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(73010) -> 
	#quest_data{
		id = 73010
		,name = ?T("琳琅满目")
		,type = 0
		,lev = 70
		,pre_quest = 0
		,suffix_quest = 73020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_get_speciality, target = 0, target_val = 4, param = []}]
		,desc = ?T("萌宠收藏中不同的珍品数达到4个")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(73020) -> 
	#quest_data{
		id = 73020
		,name = ?T("琳琅满目")
		,type = 0
		,lev = 70
		,pre_quest = [73010]
		,suffix_quest = 73030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_speciality, target = 0, target_val = 6, param = []}]
		,desc = ?T("萌宠收藏中不同的珍品数达到6个")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(73030) -> 
	#quest_data{
		id = 73030
		,name = ?T("琳琅满目")
		,type = 0
		,lev = 70
		,pre_quest = [73020]
		,suffix_quest = 73040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_speciality, target = 0, target_val = 8, param = []}]
		,desc = ?T("萌宠收藏中不同的珍品数达到8个")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(73040) -> 
	#quest_data{
		id = 73040
		,name = ?T("琳琅满目")
		,type = 0
		,lev = 70
		,pre_quest = [73030]
		,suffix_quest = 73050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_speciality, target = 0, target_val = 10, param = []}]
		,desc = ?T("萌宠收藏中不同的珍品数达到10个")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(73050) -> 
	#quest_data{
		id = 73050
		,name = ?T("琳琅满目")
		,type = 0
		,lev = 70
		,pre_quest = [73040]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_speciality, target = 0, target_val = 12, param = []}]
		,desc = ?T("萌宠收藏中不同的珍品数达到12个")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(74010) -> 
	#quest_data{
		id = 74010
		,name = ?T("探险家")
		,type = 0
		,lev = 70
		,pre_quest = 0
		,suffix_quest = 74020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_travel_time, target = 0, target_val = 100, param = []}]
		,desc = ?T("萌宠出行时长累计达100小时")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(74020) -> 
	#quest_data{
		id = 74020
		,name = ?T("探险家")
		,type = 0
		,lev = 70
		,pre_quest = [74010]
		,suffix_quest = 74030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_travel_time, target = 0, target_val = 200, param = []}]
		,desc = ?T("萌宠出行时长累计达200小时")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(74030) -> 
	#quest_data{
		id = 74030
		,name = ?T("探险家")
		,type = 0
		,lev = 70
		,pre_quest = [74020]
		,suffix_quest = 74040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_travel_time, target = 0, target_val = 400, param = []}]
		,desc = ?T("萌宠出行时长累计达400小时")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(74040) -> 
	#quest_data{
		id = 74040
		,name = ?T("探险家")
		,type = 0
		,lev = 70
		,pre_quest = [74030]
		,suffix_quest = 74050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_travel_time, target = 0, target_val = 800, param = []}]
		,desc = ?T("萌宠出行时长累计达800小时")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(74050) -> 
	#quest_data{
		id = 74050
		,name = ?T("探险家")
		,type = 0
		,lev = 70
		,pre_quest = [74040]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_travel_time, target = 0, target_val = 1600, param = []}]
		,desc = ?T("萌宠出行时长累计达1600小时")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(75010) -> 
	#quest_data{
		id = 75010
		,name = ?T("金碧辉煌")
		,type = 0
		,lev = 70
		,pre_quest = 0
		,suffix_quest = 75020
		,val_from_prev = 0
		,progress = [#quest_progress{label = evt_get_furniture, target = 0, target_val = 1, param = []}]
		,desc = ?T("萌宠出行累计带回红色家具1件")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(75020) -> 
	#quest_data{
		id = 75020
		,name = ?T("金碧辉煌")
		,type = 0
		,lev = 70
		,pre_quest = [75010]
		,suffix_quest = 75030
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_furniture, target = 0, target_val = 2, param = []}]
		,desc = ?T("萌宠出行累计带回红色家具2件")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(75030) -> 
	#quest_data{
		id = 75030
		,name = ?T("金碧辉煌")
		,type = 0
		,lev = 70
		,pre_quest = [75020]
		,suffix_quest = 75040
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_furniture, target = 0, target_val = 3, param = []}]
		,desc = ?T("萌宠出行累计带回红色家具3件")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(75040) -> 
	#quest_data{
		id = 75040
		,name = ?T("金碧辉煌")
		,type = 0
		,lev = 70
		,pre_quest = [75030]
		,suffix_quest = 75050
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_furniture, target = 0, target_val = 4, param = []}]
		,desc = ?T("萌宠出行累计带回红色家具4件")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(75050) -> 
	#quest_data{
		id = 75050
		,name = ?T("金碧辉煌")
		,type = 0
		,lev = 70
		,pre_quest = [75040]
		,val_from_prev = 1
		,progress = [#quest_progress{label = evt_get_furniture, target = 0, target_val = 5, param = []}]
		,desc = ?T("萌宠出行累计带回红色家具5件")
		,commit_rewards = [{72001,10},{1,100000}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.