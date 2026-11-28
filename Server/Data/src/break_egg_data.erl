%%----------------------------------------------------
%% 此文件由数据工具生成 break_egg_data.xml
%% 砸蛋
%%----------------------------------------------------
-module(break_egg_data).
-export([
	get_const/1,
	perfect_rand_list/0,
	ordinary_rand_list/0,
	perfect_rate/1
]).
-include("common.hrl").
-include("break_egg.hrl").

get_const(holiday_rule) -> 1; %% ?T("<div fontcolor=#fca000>玩法说明：</div><div fontcolor=#e7d499>\n1.活动期间，消耗</div><div fontcolor=#00ff00>小金锤</div><div fontcolor=#e7d499>砸金蛋，可获得金蛋内的道具奖励</div><div fontcolor=#e7d499>\n2.每次刷新金蛋，都有概率可刷出</div><div fontcolor=#00ff00>极品蛋</div><div fontcolor=#e7d499>，砸开</div><div fontcolor=#00ff00>极品蛋</div><div fontcolor=#e7d499>必定获得极品奖励</div><div fontcolor=#e7d499>\n3.砸开所有蛋后自动免费刷新</div><div fontcolor=#e7d499>\n4.砸金蛋会获得幸运值,幸运值越高刷新出</div><div fontcolor=#00ff00>极品蛋</div><div fontcolor=#e7d499>的概率也越高</div><div fontcolor=#e7d499>\n5.幸运值满后下次刷新必出</div><div fontcolor=#00ff00>极品蛋</div><div fontcolor=#e7d499>，刷出极品蛋后幸运值清零。</div><div fontcolor=#e7d499>\n6.极品蛋中奖概率</div><div fontcolor=#e7d499>\n5星随机碎片*25：</div><div fontcolor=#15ee5c>15%</div><div fontcolor=#e7d499>\n先知水晶*1：</div><div fontcolor=#15ee5c>15%</div><div fontcolor=#e7d499>\n皮肤碎片*3：</div><div fontcolor=#15ee5c>35%</div><div fontcolor=#e7d499>\n高级召唤券*2：</div><div fontcolor=#15ee5c>35%</div><div fontcolor=#e7d499>\n7.普通蛋中奖概率</div><div fontcolor=#e7d499>\n皮肤碎片*1：</div><div fontcolor=#15ee5c>10%</div><div fontcolor=#e7d499>\n符文精华*100：</div><div fontcolor=#15ee5c>10%</div><div fontcolor=#e7d499>\n其他道具：</div><div fontcolor=#15ee5c>80%</div>")
get_const(lev_limit) -> 10; %% ?T("开放等级")
get_const(item_bid) -> 37004; %% ?T("小金锤")
get_const(item_price) -> 200; %% ?T("单个小金锤价格")
get_const(give_exp) -> 5000; %% ?T("单次购买赠送经验")
get_const(gold_once) -> 200; %% ?T("单次砸蛋消耗钻石")
get_const(free_time) -> 1; %% ?T("免费刷新次数")
get_const(best_egg_max) -> 1; %% ?T("极品蛋出现个数上限")
get_const(lucky_min) -> 0; %% ?T("极品蛋出现所需幸运值下限")
get_const(refresh_gold) -> 50; %% ?T("刷新所需钻石")
get_const(add_lucky) -> 1; %% ?T("砸蛋加幸运值")
get_const(egg_num) -> 6; %% ?T("金蛋数量")
get_const(lucky_max) -> 8; %% ?T("幸运值上限")
get_const(record_len) -> 30; %% ?T("全服记录条数")
get_const(open_lev) -> 10; %% ?T("开放等级")
get_const(_)->undefined.

perfect_rand_list()->[	#break_egg_data{
		id = 2004
		,rewards = [{29905,25}]
		,rate = 150
		,lev_min = 0
		,lev_max = 999
		,time_min = 1
		,time_max = 0
		,hit_must_not_after_m_times = 1
		,is_record = 1
		,is_notice = 1
		,role_max = 5
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 2003
		,rewards = [{10403,2}]
		,rate = 450
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,is_record = 1
		,is_notice = 1
		,role_max = 99
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 2002
		,rewards = [{29,3}]
		,rate = 300
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,is_record = 1
		,is_notice = 1
		,role_max = 10
		,srv_max = 999999
	}, 	#break_egg_data{
		id = 2001
		,rewards = [{14001,1}]
		,rate = 100
		,lev_min = 0
		,lev_max = 999
		,time_min = 1
		,time_max = 0
		,hit_must_not_after_m_times = 2
		,is_record = 1
		,is_notice = 1
		,role_max = 3
		,srv_max = 999999
	}].

ordinary_rand_list()->[	#break_egg_data{
		id = 1007
		,rewards = [{22,100000}]
		,rate = 200
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,role_max = 99
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 1006
		,rewards = [{1,500000}]
		,rate = 200
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,role_max = 99
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 1005
		,rewards = [{37001,1}]
		,rate = 120
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,role_max = 99
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 1004
		,rewards = [{29,1}]
		,rate = 100
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,role_max = 99
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 1003
		,rewards = [{10450,100}]
		,rate = 100
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,role_max = 99
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 1002
		,rewards = [{72001,5}]
		,rate = 120
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,role_max = 99
		,srv_max = 9999999
	}, 	#break_egg_data{
		id = 1001
		,rewards = [{10002,1}]
		,rate = 160
		,lev_min = 0
		,lev_max = 999
		,time_min = 0
		,time_max = 0
		,role_max = 99
		,srv_max = 9999999
	}].

perfect_rate(Lucky) when Lucky >= 0 andalso Lucky =< 0 -> 15;
perfect_rate(Lucky) when Lucky >= 1 andalso Lucky =< 1 -> 16;
perfect_rate(Lucky) when Lucky >= 2 andalso Lucky =< 2 -> 17;
perfect_rate(Lucky) when Lucky >= 3 andalso Lucky =< 3 -> 18;
perfect_rate(Lucky) when Lucky >= 4 andalso Lucky =< 4 -> 19;
perfect_rate(Lucky) when Lucky >= 5 andalso Lucky =< 5 -> 20;
perfect_rate(Lucky) when Lucky >= 6 andalso Lucky =< 6 -> 21;
perfect_rate(Lucky) when Lucky >= 7 andalso Lucky =< 7 -> 22;
perfect_rate(Lucky) when Lucky >= 8 andalso Lucky =< 999 -> 1000;
perfect_rate(_Info)-> ?ERR("perfect_rate_data_not_exist===>~w", [_Info]), undefined.