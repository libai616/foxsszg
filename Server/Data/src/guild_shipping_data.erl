%%----------------------------------------------------
%% 此文件由数据工具生成 guild_shipping_data.xml
%% 联盟远航配置数据
%%----------------------------------------------------
-module(guild_shipping_data).
-export([
	get_const/1,
	sail_loss/1,
	loss_list/1,
	donate_reward/1,
	get_cond/1,
	line_list/1,
	group_orders/1,
	finish_loss/1,
	get/1,
	double_cost/1,
	ref_num/1,
	refresh_cost/1,
	running_order/1,
	free_order/1
]).
-include("common.hrl").

get_const(guild_lev) -> 3; %% ?T("帮会达到3级开启")
get_const(running_limit) -> 3; %% ?T("同时进行的订单数上限")
get_const(success_cost) -> 30; %% ?T("成功率变为100%消耗的红蓝钻")
get_const(double_cost) -> 100; %% ?T("2倍奖励消耗的红蓝钻")
get_const(skip_unitprice) -> 1; %% ?T("秒时间单价（每分钟x红蓝钻）")
get_const(help_limit) -> 8; %% ?T("每日互助他人次数上限")
get_const(oto_limit) -> 4; %% ?T("每日同一个人只能被另外一个人互助加速次数限制")
get_const(beg_coldtime) -> 3; %% ?T("盟内求助cd（秒）")
get_const(itemhelp_limit) -> 3; %% ?T("每日帮助他人次数上限")
get_const(timehelp_reward) -> [{2,1000},{10,50}]; %% ?T("帮助加速获得奖励")
get_const(ref_time) -> [{0,0,0},{12,0,0}]; %% ?T("订单补充时间")
get_const(receive_limit) -> 6; %% ?T("每日接取订单上限")
get_const(sendhelp_limit) -> 5; %% ?T("每日道具求助次数上限")
get_const(_)->undefined.

sail_loss(10101) -> [{11006,2}];
sail_loss(10102) -> [{11007,2}];
sail_loss(10103) -> [{11008,2}];
sail_loss(10104) -> [{11009,2}];
sail_loss(10201) -> [{11002,1}];
sail_loss(10202) -> [{11003,1}];
sail_loss(10203) -> [{11004,1}];
sail_loss(10204) -> [{11005,1}];
sail_loss(10301) -> [{11004,1},{11008,1}];
sail_loss(10302) -> [{11005,1},{11009,1}];
sail_loss(10303) -> [{11000,1}];
sail_loss(10304) -> [{11001,1}];
sail_loss(20101) -> [{11006,2}];
sail_loss(20102) -> [{11007,2}];
sail_loss(20103) -> [{11008,2}];
sail_loss(20104) -> [{11009,2}];
sail_loss(20201) -> [{11002,1}];
sail_loss(20202) -> [{11003,1}];
sail_loss(20203) -> [{11004,1}];
sail_loss(20204) -> [{11005,1}];
sail_loss(20301) -> [{11004,1},{11008,2}];
sail_loss(20302) -> [{11005,1},{11009,2}];
sail_loss(20303) -> [{11000,1}];
sail_loss(20304) -> [{11001,1}];
sail_loss(20401) -> [{11000,1},{11006,2}];
sail_loss(20402) -> [{11001,1},{11007,2}];
sail_loss(20403) -> [{11000,1},{11008,2}];
sail_loss(20404) -> [{11001,1},{11009,2}];
sail_loss(20405) -> [{11002,2}];
sail_loss(20406) -> [{11003,2}];
sail_loss(30101) -> [{11006,2},{11008,1}];
sail_loss(30102) -> [{11007,2},{11009,1}];
sail_loss(30103) -> [{11008,2},{11006,1}];
sail_loss(30104) -> [{11009,2},{11007,1}];
sail_loss(30201) -> [{11002,1}];
sail_loss(30202) -> [{11003,1}];
sail_loss(30203) -> [{11004,1}];
sail_loss(30204) -> [{11005,1}];
sail_loss(30301) -> [{11004,1},{11008,2}];
sail_loss(30302) -> [{11005,1},{11009,2}];
sail_loss(30303) -> [{11000,1}];
sail_loss(30304) -> [{11001,1}];
sail_loss(30401) -> [{11000,1},{11006,2}];
sail_loss(30402) -> [{11001,1},{11007,2}];
sail_loss(30403) -> [{11000,1},{11008,2}];
sail_loss(30404) -> [{11001,1},{11009,2}];
sail_loss(30405) -> [{11002,2}];
sail_loss(30406) -> [{11003,2}];
sail_loss(40101) -> [{11006,2},{11008,1}];
sail_loss(40102) -> [{11007,2},{11009,1}];
sail_loss(40201) -> [{11002,1}];
sail_loss(40202) -> [{11003,1}];
sail_loss(40203) -> [{11004,1}];
sail_loss(40204) -> [{11005,1}];
sail_loss(40301) -> [{11004,1},{11008,2}];
sail_loss(40302) -> [{11005,1},{11009,2}];
sail_loss(40303) -> [{11000,1}];
sail_loss(40304) -> [{11001,1}];
sail_loss(40401) -> [{11000,1},{11006,2}];
sail_loss(40402) -> [{11001,1},{11007,2}];
sail_loss(40403) -> [{11000,1},{11008,2}];
sail_loss(40404) -> [{11001,1},{11009,2}];
sail_loss(40405) -> [{11002,2}];
sail_loss(40406) -> [{11003,2}];
sail_loss(50101) -> [{11006,2},{11008,1}];
sail_loss(50102) -> [{11007,2},{11009,1}];
sail_loss(50201) -> [{11002,1}];
sail_loss(50202) -> [{11003,1}];
sail_loss(50203) -> [{11004,1}];
sail_loss(50204) -> [{11005,1}];
sail_loss(50301) -> [{11004,1},{11008,2}];
sail_loss(50302) -> [{11005,1},{11009,2}];
sail_loss(50303) -> [{11000,1}];
sail_loss(50304) -> [{11001,1}];
sail_loss(50401) -> [{11000,1},{11006,3}];
sail_loss(50402) -> [{11001,1},{11007,3}];
sail_loss(50403) -> [{11000,1},{11008,3}];
sail_loss(50404) -> [{11001,1},{11009,3}];
sail_loss(50405) -> [{11002,2},{11008,1}];
sail_loss(50406) -> [{11003,2},{11009,1}];
sail_loss(60101) -> [{11006,2},{11008,1}];
sail_loss(60102) -> [{11007,2},{11009,1}];
sail_loss(60201) -> [{11002,1},{11006,1}];
sail_loss(60202) -> [{11003,1},{11007,1}];
sail_loss(60203) -> [{11004,1},{11006,1}];
sail_loss(60204) -> [{11005,1},{11007,1}];
sail_loss(60301) -> [{11004,1},{11008,2}];
sail_loss(60302) -> [{11005,1},{11009,2}];
sail_loss(60303) -> [{11000,1}];
sail_loss(60304) -> [{11001,1}];
sail_loss(60401) -> [{11000,1},{11006,3}];
sail_loss(60402) -> [{11001,1},{11007,3}];
sail_loss(60403) -> [{11000,1},{11008,3}];
sail_loss(60404) -> [{11001,1},{11009,3}];
sail_loss(60405) -> [{11002,2},{11008,1}];
sail_loss(60406) -> [{11003,2},{11009,1}];
sail_loss(70101) -> [{11006,2},{11008,1}];
sail_loss(70102) -> [{11007,2},{11009,1}];
sail_loss(70201) -> [{11002,1},{11006,1}];
sail_loss(70202) -> [{11003,1},{11007,1}];
sail_loss(70203) -> [{11004,1},{11006,1}];
sail_loss(70204) -> [{11005,1},{11007,1}];
sail_loss(70301) -> [{11004,1},{11008,2}];
sail_loss(70302) -> [{11005,1},{11009,2}];
sail_loss(70303) -> [{11000,1}];
sail_loss(70304) -> [{11001,1}];
sail_loss(70401) -> [{11000,1},{11006,3}];
sail_loss(70402) -> [{11001,1},{11007,3}];
sail_loss(70403) -> [{11000,1},{11008,3}];
sail_loss(70404) -> [{11001,1},{11009,3}];
sail_loss(70405) -> [{11002,2},{11008,1}];
sail_loss(70406) -> [{11003,2},{11009,1}];
sail_loss(_Info)-> ?DATA_ERR("sail_loss_data_not_exist===>~w", [_Info]), undefined.

loss_list(704) ->   [	#{
		loss_id => 70401
		,group_id => 704
		,weight => 100
		,loss => [{11000,1},{11006,3}]
	}, 	#{
		loss_id => 70402
		,group_id => 704
		,weight => 100
		,loss => [{11001,1},{11007,3}]
	}, 	#{
		loss_id => 70403
		,group_id => 704
		,weight => 100
		,loss => [{11000,1},{11008,3}]
	}, 	#{
		loss_id => 70404
		,group_id => 704
		,weight => 100
		,loss => [{11001,1},{11009,3}]
	}, 	#{
		loss_id => 70405
		,group_id => 704
		,weight => 100
		,loss => [{11002,2},{11008,1}]
	}, 	#{
		loss_id => 70406
		,group_id => 704
		,weight => 100
		,loss => [{11003,2},{11009,1}]
	}];
loss_list(703) ->   [	#{
		loss_id => 70301
		,group_id => 703
		,weight => 100
		,loss => [{11004,1},{11008,2}]
	}, 	#{
		loss_id => 70302
		,group_id => 703
		,weight => 100
		,loss => [{11005,1},{11009,2}]
	}, 	#{
		loss_id => 70303
		,group_id => 703
		,weight => 100
		,loss => [{11000,1}]
	}, 	#{
		loss_id => 70304
		,group_id => 703
		,weight => 100
		,loss => [{11001,1}]
	}];
loss_list(702) ->   [	#{
		loss_id => 70201
		,group_id => 702
		,weight => 100
		,loss => [{11002,1},{11006,1}]
	}, 	#{
		loss_id => 70202
		,group_id => 702
		,weight => 100
		,loss => [{11003,1},{11007,1}]
	}, 	#{
		loss_id => 70203
		,group_id => 702
		,weight => 100
		,loss => [{11004,1},{11006,1}]
	}, 	#{
		loss_id => 70204
		,group_id => 702
		,weight => 100
		,loss => [{11005,1},{11007,1}]
	}];
loss_list(701) ->   [	#{
		loss_id => 70101
		,group_id => 701
		,weight => 100
		,loss => [{11006,2},{11008,1}]
	}, 	#{
		loss_id => 70102
		,group_id => 701
		,weight => 100
		,loss => [{11007,2},{11009,1}]
	}];
loss_list(604) ->   [	#{
		loss_id => 60401
		,group_id => 604
		,weight => 100
		,loss => [{11000,1},{11006,3}]
	}, 	#{
		loss_id => 60402
		,group_id => 604
		,weight => 100
		,loss => [{11001,1},{11007,3}]
	}, 	#{
		loss_id => 60403
		,group_id => 604
		,weight => 100
		,loss => [{11000,1},{11008,3}]
	}, 	#{
		loss_id => 60404
		,group_id => 604
		,weight => 100
		,loss => [{11001,1},{11009,3}]
	}, 	#{
		loss_id => 60405
		,group_id => 604
		,weight => 100
		,loss => [{11002,2},{11008,1}]
	}, 	#{
		loss_id => 60406
		,group_id => 604
		,weight => 100
		,loss => [{11003,2},{11009,1}]
	}];
loss_list(603) ->   [	#{
		loss_id => 60301
		,group_id => 603
		,weight => 100
		,loss => [{11004,1},{11008,2}]
	}, 	#{
		loss_id => 60302
		,group_id => 603
		,weight => 100
		,loss => [{11005,1},{11009,2}]
	}, 	#{
		loss_id => 60303
		,group_id => 603
		,weight => 100
		,loss => [{11000,1}]
	}, 	#{
		loss_id => 60304
		,group_id => 603
		,weight => 100
		,loss => [{11001,1}]
	}];
loss_list(602) ->   [	#{
		loss_id => 60201
		,group_id => 602
		,weight => 100
		,loss => [{11002,1},{11006,1}]
	}, 	#{
		loss_id => 60202
		,group_id => 602
		,weight => 100
		,loss => [{11003,1},{11007,1}]
	}, 	#{
		loss_id => 60203
		,group_id => 602
		,weight => 100
		,loss => [{11004,1},{11006,1}]
	}, 	#{
		loss_id => 60204
		,group_id => 602
		,weight => 100
		,loss => [{11005,1},{11007,1}]
	}];
loss_list(601) ->   [	#{
		loss_id => 60101
		,group_id => 601
		,weight => 100
		,loss => [{11006,2},{11008,1}]
	}, 	#{
		loss_id => 60102
		,group_id => 601
		,weight => 100
		,loss => [{11007,2},{11009,1}]
	}];
loss_list(504) ->   [	#{
		loss_id => 50401
		,group_id => 504
		,weight => 100
		,loss => [{11000,1},{11006,3}]
	}, 	#{
		loss_id => 50402
		,group_id => 504
		,weight => 100
		,loss => [{11001,1},{11007,3}]
	}, 	#{
		loss_id => 50403
		,group_id => 504
		,weight => 100
		,loss => [{11000,1},{11008,3}]
	}, 	#{
		loss_id => 50404
		,group_id => 504
		,weight => 100
		,loss => [{11001,1},{11009,3}]
	}, 	#{
		loss_id => 50405
		,group_id => 504
		,weight => 100
		,loss => [{11002,2},{11008,1}]
	}, 	#{
		loss_id => 50406
		,group_id => 504
		,weight => 100
		,loss => [{11003,2},{11009,1}]
	}];
loss_list(503) ->   [	#{
		loss_id => 50301
		,group_id => 503
		,weight => 100
		,loss => [{11004,1},{11008,2}]
	}, 	#{
		loss_id => 50302
		,group_id => 503
		,weight => 100
		,loss => [{11005,1},{11009,2}]
	}, 	#{
		loss_id => 50303
		,group_id => 503
		,weight => 100
		,loss => [{11000,1}]
	}, 	#{
		loss_id => 50304
		,group_id => 503
		,weight => 100
		,loss => [{11001,1}]
	}];
loss_list(502) ->   [	#{
		loss_id => 50201
		,group_id => 502
		,weight => 100
		,loss => [{11002,1}]
	}, 	#{
		loss_id => 50202
		,group_id => 502
		,weight => 100
		,loss => [{11003,1}]
	}, 	#{
		loss_id => 50203
		,group_id => 502
		,weight => 100
		,loss => [{11004,1}]
	}, 	#{
		loss_id => 50204
		,group_id => 502
		,weight => 100
		,loss => [{11005,1}]
	}];
loss_list(501) ->   [	#{
		loss_id => 50101
		,group_id => 501
		,weight => 100
		,loss => [{11006,2},{11008,1}]
	}, 	#{
		loss_id => 50102
		,group_id => 501
		,weight => 100
		,loss => [{11007,2},{11009,1}]
	}];
loss_list(404) ->   [	#{
		loss_id => 40401
		,group_id => 404
		,weight => 100
		,loss => [{11000,1},{11006,2}]
	}, 	#{
		loss_id => 40402
		,group_id => 404
		,weight => 100
		,loss => [{11001,1},{11007,2}]
	}, 	#{
		loss_id => 40403
		,group_id => 404
		,weight => 100
		,loss => [{11000,1},{11008,2}]
	}, 	#{
		loss_id => 40404
		,group_id => 404
		,weight => 100
		,loss => [{11001,1},{11009,2}]
	}, 	#{
		loss_id => 40405
		,group_id => 404
		,weight => 100
		,loss => [{11002,2}]
	}, 	#{
		loss_id => 40406
		,group_id => 404
		,weight => 100
		,loss => [{11003,2}]
	}];
loss_list(403) ->   [	#{
		loss_id => 40301
		,group_id => 403
		,weight => 100
		,loss => [{11004,1},{11008,2}]
	}, 	#{
		loss_id => 40302
		,group_id => 403
		,weight => 100
		,loss => [{11005,1},{11009,2}]
	}, 	#{
		loss_id => 40303
		,group_id => 403
		,weight => 100
		,loss => [{11000,1}]
	}, 	#{
		loss_id => 40304
		,group_id => 403
		,weight => 100
		,loss => [{11001,1}]
	}];
loss_list(402) ->   [	#{
		loss_id => 40201
		,group_id => 402
		,weight => 100
		,loss => [{11002,1}]
	}, 	#{
		loss_id => 40202
		,group_id => 402
		,weight => 100
		,loss => [{11003,1}]
	}, 	#{
		loss_id => 40203
		,group_id => 402
		,weight => 100
		,loss => [{11004,1}]
	}, 	#{
		loss_id => 40204
		,group_id => 402
		,weight => 100
		,loss => [{11005,1}]
	}];
loss_list(401) ->   [	#{
		loss_id => 40101
		,group_id => 401
		,weight => 100
		,loss => [{11006,2},{11008,1}]
	}, 	#{
		loss_id => 40102
		,group_id => 401
		,weight => 100
		,loss => [{11007,2},{11009,1}]
	}];
loss_list(304) ->   [	#{
		loss_id => 30401
		,group_id => 304
		,weight => 100
		,loss => [{11000,1},{11006,2}]
	}, 	#{
		loss_id => 30402
		,group_id => 304
		,weight => 100
		,loss => [{11001,1},{11007,2}]
	}, 	#{
		loss_id => 30403
		,group_id => 304
		,weight => 100
		,loss => [{11000,1},{11008,2}]
	}, 	#{
		loss_id => 30404
		,group_id => 304
		,weight => 100
		,loss => [{11001,1},{11009,2}]
	}, 	#{
		loss_id => 30405
		,group_id => 304
		,weight => 100
		,loss => [{11002,2}]
	}, 	#{
		loss_id => 30406
		,group_id => 304
		,weight => 100
		,loss => [{11003,2}]
	}];
loss_list(303) ->   [	#{
		loss_id => 30301
		,group_id => 303
		,weight => 100
		,loss => [{11004,1},{11008,2}]
	}, 	#{
		loss_id => 30302
		,group_id => 303
		,weight => 100
		,loss => [{11005,1},{11009,2}]
	}, 	#{
		loss_id => 30303
		,group_id => 303
		,weight => 100
		,loss => [{11000,1}]
	}, 	#{
		loss_id => 30304
		,group_id => 303
		,weight => 100
		,loss => [{11001,1}]
	}];
loss_list(302) ->   [	#{
		loss_id => 30201
		,group_id => 302
		,weight => 100
		,loss => [{11002,1}]
	}, 	#{
		loss_id => 30202
		,group_id => 302
		,weight => 100
		,loss => [{11003,1}]
	}, 	#{
		loss_id => 30203
		,group_id => 302
		,weight => 100
		,loss => [{11004,1}]
	}, 	#{
		loss_id => 30204
		,group_id => 302
		,weight => 100
		,loss => [{11005,1}]
	}];
loss_list(301) ->   [	#{
		loss_id => 30101
		,group_id => 301
		,weight => 100
		,loss => [{11006,2},{11008,1}]
	}, 	#{
		loss_id => 30102
		,group_id => 301
		,weight => 100
		,loss => [{11007,2},{11009,1}]
	}, 	#{
		loss_id => 30103
		,group_id => 301
		,weight => 100
		,loss => [{11008,2},{11006,1}]
	}, 	#{
		loss_id => 30104
		,group_id => 301
		,weight => 100
		,loss => [{11009,2},{11007,1}]
	}];
loss_list(204) ->   [	#{
		loss_id => 20401
		,group_id => 204
		,weight => 100
		,loss => [{11000,1},{11006,2}]
	}, 	#{
		loss_id => 20402
		,group_id => 204
		,weight => 100
		,loss => [{11001,1},{11007,2}]
	}, 	#{
		loss_id => 20403
		,group_id => 204
		,weight => 100
		,loss => [{11000,1},{11008,2}]
	}, 	#{
		loss_id => 20404
		,group_id => 204
		,weight => 100
		,loss => [{11001,1},{11009,2}]
	}, 	#{
		loss_id => 20405
		,group_id => 204
		,weight => 100
		,loss => [{11002,2}]
	}, 	#{
		loss_id => 20406
		,group_id => 204
		,weight => 100
		,loss => [{11003,2}]
	}];
loss_list(203) ->   [	#{
		loss_id => 20301
		,group_id => 203
		,weight => 100
		,loss => [{11004,1},{11008,2}]
	}, 	#{
		loss_id => 20302
		,group_id => 203
		,weight => 100
		,loss => [{11005,1},{11009,2}]
	}, 	#{
		loss_id => 20303
		,group_id => 203
		,weight => 100
		,loss => [{11000,1}]
	}, 	#{
		loss_id => 20304
		,group_id => 203
		,weight => 100
		,loss => [{11001,1}]
	}];
loss_list(202) ->   [	#{
		loss_id => 20201
		,group_id => 202
		,weight => 100
		,loss => [{11002,1}]
	}, 	#{
		loss_id => 20202
		,group_id => 202
		,weight => 100
		,loss => [{11003,1}]
	}, 	#{
		loss_id => 20203
		,group_id => 202
		,weight => 100
		,loss => [{11004,1}]
	}, 	#{
		loss_id => 20204
		,group_id => 202
		,weight => 100
		,loss => [{11005,1}]
	}];
loss_list(201) ->   [	#{
		loss_id => 20101
		,group_id => 201
		,weight => 100
		,loss => [{11006,2}]
	}, 	#{
		loss_id => 20102
		,group_id => 201
		,weight => 100
		,loss => [{11007,2}]
	}, 	#{
		loss_id => 20103
		,group_id => 201
		,weight => 100
		,loss => [{11008,2}]
	}, 	#{
		loss_id => 20104
		,group_id => 201
		,weight => 100
		,loss => [{11009,2}]
	}];
loss_list(103) ->   [	#{
		loss_id => 10301
		,group_id => 103
		,weight => 100
		,loss => [{11004,1},{11008,1}]
	}, 	#{
		loss_id => 10302
		,group_id => 103
		,weight => 100
		,loss => [{11005,1},{11009,1}]
	}, 	#{
		loss_id => 10303
		,group_id => 103
		,weight => 100
		,loss => [{11000,1}]
	}, 	#{
		loss_id => 10304
		,group_id => 103
		,weight => 100
		,loss => [{11001,1}]
	}];
loss_list(102) ->   [	#{
		loss_id => 10201
		,group_id => 102
		,weight => 100
		,loss => [{11002,1}]
	}, 	#{
		loss_id => 10202
		,group_id => 102
		,weight => 100
		,loss => [{11003,1}]
	}, 	#{
		loss_id => 10203
		,group_id => 102
		,weight => 100
		,loss => [{11004,1}]
	}, 	#{
		loss_id => 10204
		,group_id => 102
		,weight => 100
		,loss => [{11005,1}]
	}];
loss_list(101) ->   [	#{
		loss_id => 10101
		,group_id => 101
		,weight => 100
		,loss => [{11006,2}]
	}, 	#{
		loss_id => 10102
		,group_id => 101
		,weight => 100
		,loss => [{11007,2}]
	}, 	#{
		loss_id => 10103
		,group_id => 101
		,weight => 100
		,loss => [{11008,2}]
	}, 	#{
		loss_id => 10104
		,group_id => 101
		,weight => 100
		,loss => [{11009,2}]
	}];
loss_list(_)->[].

donate_reward(11000) -> [{10,500}];
donate_reward(11001) -> [{10,500}];
donate_reward(11002) -> [{10,200}];
donate_reward(11003) -> [{10,200}];
donate_reward(11004) -> [{10,200}];
donate_reward(11005) -> [{10,200}];
donate_reward(11006) -> [{10,100}];
donate_reward(11007) -> [{10,100}];
donate_reward(11008) -> [{10,100}];
donate_reward(11009) -> [{10,100}];
donate_reward(_Info)-> ?DATA_ERR("donate_reward_data_not_exist===>~w", [_Info]), undefined.

get_cond(101) -> {sum_partner_lev,10};
get_cond(102) -> {sum_partner_lev,20};
get_cond(103) -> {sum_partner_lev,30};
get_cond(104) -> {sum_partner_lev,50};
get_cond(105) -> {sum_partner_lev,70};
get_cond(106) -> {sum_partner_lev,100};
get_cond(107) -> {sum_partner_lev,150};
get_cond(108) -> {sum_partner_lev,200};
get_cond(109) -> {sum_partner_lev,250};
get_cond(201) -> {sum_partner_power,5000};
get_cond(202) -> {sum_partner_power,10000};
get_cond(203) -> {sum_partner_power,20000};
get_cond(204) -> {sum_partner_power,30000};
get_cond(205) -> {sum_partner_power,50000};
get_cond(206) -> {sum_partner_power,80000};
get_cond(207) -> {sum_partner_power,100000};
get_cond(208) -> {sum_partner_power,150000};
get_cond(209) -> {sum_partner_power,200000};
get_cond(210) -> {sum_partner_power,300000};
get_cond(301) -> {partner_star,1,1};
get_cond(302) -> {partner_star,2,1};
get_cond(303) -> {partner_star,3,1};
get_cond(304) -> {partner_star,4,1};
get_cond(305) -> {partner_star,5,1};
get_cond(306) -> {partner_star,6,1};
get_cond(307) -> {partner_star,1,2};
get_cond(308) -> {partner_star,2,2};
get_cond(309) -> {partner_star,3,2};
get_cond(310) -> {partner_star,4,2};
get_cond(311) -> {partner_star,5,2};
get_cond(312) -> {partner_star,6,2};
get_cond(401) -> {partner_quality,1,1};
get_cond(402) -> {partner_quality,2,1};
get_cond(403) -> {partner_quality,3,1};
get_cond(404) -> {partner_quality,1,2};
get_cond(405) -> {partner_quality,2,2};
get_cond(406) -> {partner_quality,3,2};
get_cond(501) -> {partner_career,2,1};
get_cond(502) -> {partner_career,3,1};
get_cond(503) -> {partner_career,4,1};
get_cond(504) -> {partner_career,5,1};
get_cond(505) -> {partner_career,2,2};
get_cond(506) -> {partner_career,3,2};
get_cond(507) -> {partner_career,4,2};
get_cond(508) -> {partner_career,5,2};
get_cond(_Info)-> ?DATA_ERR("get_cond_data_not_exist===>~w", [_Info]), undefined.

line_list(2) ->   [7, 8, 9, 10, 11, 12];
line_list(1) ->   [1, 2, 3, 4, 5, 6];
line_list(_)->[].

group_orders(1) ->   [	#{
		order_bid => 10107
		,name => ?T("秘密交易")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{302,200},{501,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10021,1},{10102,100}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{30150,10021}]
	}, 	#{
		order_bid => 10108
		,name => ?T("贵族的委托")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{302,200},{502,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10022,1},{10007,10}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10109
		,name => ?T("灾后重建")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{104,160},{503,190}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{10102,100}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{30150,10023}]
	}, 	#{
		order_bid => 10110
		,name => ?T("冒险者的储备")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{205,160},{504,190}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,10}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10207
		,name => ?T("秘密交易")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{503,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10021,1},{10102,150}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{30150,10021}]
	}, 	#{
		order_bid => 10208
		,name => ?T("贵族的委托")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{504,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10209
		,name => ?T("灾后重建")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{105,170},{503,180}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{10102,150}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{30150,10023}]
	}, 	#{
		order_bid => 10210
		,name => ?T("冒险者的储备")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{205,120},{504,110}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10211
		,name => ?T("建国日")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{405,180},{503,180}]
		,rewards => [{16,12},{10,300}]
		,rand_rewards => [{10412,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10212
		,name => ?T("不明的财产")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{405,180},{504,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10412,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10213
		,name => ?T("王子地下恋情")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{104,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10021,1},{72001,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	}, 	#{
		order_bid => 10214
		,name => ?T("士兵的遗产")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{205,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10022,1},{72001,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	}, 	#{
		order_bid => 10215
		,name => ?T("祭奠英雄")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{402,180},{501,180}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10023,1},{10102,100},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	}, 	#{
		order_bid => 10216
		,name => ?T("暴雨后的重建")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{403,180},{502,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10024,1},{10102,150},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,30153}]
	}, 	#{
		order_bid => 10407
		,name => ?T("秘密交易")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10021,1},{10102,150}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{30150,10021}]
	}, 	#{
		order_bid => 10408
		,name => ?T("贵族的委托")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10409
		,name => ?T("灾后重建")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{105,200},{503,150}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{10102,150}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{30150,10023}]
	}, 	#{
		order_bid => 10410
		,name => ?T("冒险者的储备")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{206,200},{504,150}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10411
		,name => ?T("建国日")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{405,180},{503,180}]
		,rewards => [{16,12},{10,300}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10412
		,name => ?T("不明的财产")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{405,180},{504,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10413
		,name => ?T("王子地下恋情")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{104,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10021,1},{72001,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	}, 	#{
		order_bid => 10414
		,name => ?T("士兵的遗产")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{205,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10022,1},{72001,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	}, 	#{
		order_bid => 10415
		,name => ?T("祭奠英雄")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{402,180},{501,180}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10023,1},{10102,150},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	}, 	#{
		order_bid => 10416
		,name => ?T("暴雨后的重建")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{403,180},{502,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10024,1},{10102,150},{13,8}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,30153}]
	}, 	#{
		order_bid => 10507
		,name => ?T("秘密交易")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{304,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,150}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{30150,10021}]
	}, 	#{
		order_bid => 10508
		,name => ?T("贵族的委托")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10509
		,name => ?T("灾后重建")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{106,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,150}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{30150,10023}]
	}, 	#{
		order_bid => 10510
		,name => ?T("冒险者的储备")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{208,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10511
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{405,180},{503,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10512
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{405,180},{504,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10513
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,1000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	}, 	#{
		order_bid => 10514
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	}, 	#{
		order_bid => 10515
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{402,180},{501,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,15}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	}, 	#{
		order_bid => 10516
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{403,180},{502,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10102,200},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,30153}]
	}, 	#{
		order_bid => 10607
		,name => ?T("秘密交易")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,30}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{10021,30155}]
	}, 	#{
		order_bid => 10608
		,name => ?T("贵族的委托")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{10022,13}]
	}, 	#{
		order_bid => 10609
		,name => ?T("灾后重建")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{107,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,30}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{10023,30155}]
	}, 	#{
		order_bid => 10610
		,name => ?T("冒险者的储备")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{209,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{10024,13}]
	}, 	#{
		order_bid => 10611
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{405,180},{505,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10612
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{405,180},{506,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10613
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,2000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	}, 	#{
		order_bid => 10614
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	}, 	#{
		order_bid => 10615
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{402,180},{507,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	}, 	#{
		order_bid => 10616
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{403,180},{508,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10412,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,10412}]
	}, 	#{
		order_bid => 10707
		,name => ?T("秘密交易")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,200}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10021,30155}]
	}, 	#{
		order_bid => 10708
		,name => ?T("贵族的委托")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,8}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10022,13}]
	}, 	#{
		order_bid => 10709
		,name => ?T("灾后重建")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{107,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,200}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10023,30155}]
	}, 	#{
		order_bid => 10710
		,name => ?T("冒险者的储备")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{209,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,8}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10024,13}]
	}, 	#{
		order_bid => 10711
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{107,180},{405,180},{505,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10712
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{208,200},{405,180},{506,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10713
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,2000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	}, 	#{
		order_bid => 10714
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	}, 	#{
		order_bid => 10715
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{107,180},{402,180},{507,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	}, 	#{
		order_bid => 10716
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{208,200},{403,180},{508,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10412,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,10412}]
	}, 	#{
		order_bid => 10807
		,name => ?T("秘密交易")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,200}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10021,30155}]
	}, 	#{
		order_bid => 10808
		,name => ?T("贵族的委托")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,8}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10022,13}]
	}, 	#{
		order_bid => 10809
		,name => ?T("灾后重建")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{108,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,200}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10023,30155}]
	}, 	#{
		order_bid => 10810
		,name => ?T("冒险者的储备")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{210,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,8}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10024,13}]
	}, 	#{
		order_bid => 10811
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{108,180},{405,180},{505,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,8}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10812
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{209,200},{405,180},{506,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,8}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	}, 	#{
		order_bid => 10813
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{107,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,3000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	}, 	#{
		order_bid => 10814
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{208,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	}, 	#{
		order_bid => 10815
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{108,180},{402,180},{507,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,25}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	}, 	#{
		order_bid => 10816
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{209,200},{403,180},{508,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10412,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,10412}]
	}];
group_orders(0) ->   [	#{
		order_bid => 10101
		,name => ?T("援助岛民")
		,weight => 250
		,quality => 1
		,lev => {1,3}
		,loss_group_id => 101
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{101,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{1,1500},{10007,7}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,1}]
	}, 	#{
		order_bid => 10102
		,name => ?T("邻岛交易")
		,weight => 250
		,quality => 1
		,lev => {1,3}
		,loss_group_id => 101
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{202,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{10007,15}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,10007}]
	}, 	#{
		order_bid => 10103
		,name => ?T("渔民的感恩")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{103,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10021,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10021}]
	}, 	#{
		order_bid => 10104
		,name => ?T("狂欢水手节")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{202,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10022,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10105
		,name => ?T("护送古董")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{501,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10023,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10023}]
	}, 	#{
		order_bid => 10106
		,name => ?T("贵族的委托")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{502,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10024,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10201
		,name => ?T("援助岛民")
		,weight => 240
		,quality => 1
		,lev => {4,4}
		,loss_group_id => 201
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{103,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{1,1500},{10007,7}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,1}]
	}, 	#{
		order_bid => 10202
		,name => ?T("邻岛交易")
		,weight => 240
		,quality => 1
		,lev => {4,4}
		,loss_group_id => 201
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{202,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{10007,15}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,10007}]
	}, 	#{
		order_bid => 10203
		,name => ?T("渔民的感恩")
		,weight => 80
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{303,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10021,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10021}]
	}, 	#{
		order_bid => 10204
		,name => ?T("狂欢水手节")
		,weight => 105
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10022,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10205
		,name => ?T("护送古董")
		,weight => 105
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{206,60},{501,90}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10023,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10023}]
	}, 	#{
		order_bid => 10206
		,name => ?T("贵族的委托")
		,weight => 105
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{105,60},{502,90}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10024,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10401
		,name => ?T("援助岛民")
		,weight => 240
		,quality => 1
		,lev => {5,6}
		,loss_group_id => 301
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{102,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{1,1500},{10007,10}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,1}]
	}, 	#{
		order_bid => 10402
		,name => ?T("邻岛交易")
		,weight => 240
		,quality => 1
		,lev => {5,6}
		,loss_group_id => 301
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{202,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{10007,18}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,10007}]
	}, 	#{
		order_bid => 10403
		,name => ?T("渔民的感恩")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{303,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10021,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10021}]
	}, 	#{
		order_bid => 10404
		,name => ?T("狂欢水手节")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10022,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10405
		,name => ?T("护送古董")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{206,100},{501,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10023,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10023}]
	}, 	#{
		order_bid => 10406
		,name => ?T("贵族的委托")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{105,100},{502,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10024,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10501
		,name => ?T("援助岛民")
		,weight => 170
		,quality => 1
		,lev => {7,8}
		,loss_group_id => 401
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{104,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 20
		,show_rewards => [{10,1}]
	}, 	#{
		order_bid => 10502
		,name => ?T("邻岛交易")
		,weight => 170
		,quality => 1
		,lev => {7,8}
		,loss_group_id => 401
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{204,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 20
		,show_rewards => [{10,10007}]
	}, 	#{
		order_bid => 10503
		,name => ?T("渔民的感恩")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{303,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10021}]
	}, 	#{
		order_bid => 10504
		,name => ?T("狂欢水手节")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10505
		,name => ?T("护送古董")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{207,70},{501,80}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10023}]
	}, 	#{
		order_bid => 10506
		,name => ?T("贵族的委托")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{106,70},{502,80}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10601
		,name => ?T("援助岛民")
		,weight => 170
		,quality => 1
		,lev => {9,9}
		,loss_group_id => 501
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{104,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,1}]
	}, 	#{
		order_bid => 10602
		,name => ?T("邻岛交易")
		,weight => 170
		,quality => 1
		,lev => {9,9}
		,loss_group_id => 501
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{204,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,10007}]
	}, 	#{
		order_bid => 10603
		,name => ?T("渔民的感恩")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{302,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10021}]
	}, 	#{
		order_bid => 10604
		,name => ?T("狂欢水手节")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{304,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10605
		,name => ?T("护送古董")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{208,80},{501,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10023}]
	}, 	#{
		order_bid => 10606
		,name => ?T("贵族的委托")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{107,80},{502,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10701
		,name => ?T("援助岛民")
		,weight => 165
		,quality => 1
		,lev => {10,10}
		,loss_group_id => 601
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{105,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,1}]
	}, 	#{
		order_bid => 10702
		,name => ?T("邻岛交易")
		,weight => 165
		,quality => 1
		,lev => {10,10}
		,loss_group_id => 601
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{205,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,10007}]
	}, 	#{
		order_bid => 10703
		,name => ?T("渔民的感恩")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{304,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,4}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10021}]
	}, 	#{
		order_bid => 10704
		,name => ?T("狂欢水手节")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10705
		,name => ?T("护送古董")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{209,80},{501,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,4}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10023}]
	}, 	#{
		order_bid => 10706
		,name => ?T("贵族的委托")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{107,80},{502,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10024}]
	}, 	#{
		order_bid => 10801
		,name => ?T("援助岛民")
		,weight => 165
		,quality => 1
		,lev => {11,11}
		,loss_group_id => 701
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{105,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,1}]
	}, 	#{
		order_bid => 10802
		,name => ?T("邻岛交易")
		,weight => 165
		,quality => 1
		,lev => {11,11}
		,loss_group_id => 701
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{205,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,10007}]
	}, 	#{
		order_bid => 10803
		,name => ?T("渔民的感恩")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{304,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,4}]
		,rate => 850
		,double_cost => 100
		,show_rewards => [{10,10021}]
	}, 	#{
		order_bid => 10804
		,name => ?T("狂欢水手节")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10022}]
	}, 	#{
		order_bid => 10805
		,name => ?T("护送古董")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{209,80},{501,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,4}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10023}]
	}, 	#{
		order_bid => 10806
		,name => ?T("贵族的委托")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{108,80},{502,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10024}]
	}];
group_orders(_)->[].

finish_loss(Sec) when Sec =< 1800 -> 20;
finish_loss(Sec) when Sec =< 7200 -> 30;
finish_loss(Sec) when Sec =< 14400 -> 50;
finish_loss(Sec) when Sec =< 25200 -> 80;
finish_loss(Sec) when Sec =< 36000 -> 120;
finish_loss(Sec) when Sec =< 999999 -> 180;
finish_loss(_Info)-> ?DATA_ERR("finish_loss_data_not_exist===>~w", [_Info]), undefined.

get(10101) -> 
	#{
		order_bid => 10101
		,name => ?T("援助岛民")
		,weight => 250
		,quality => 1
		,lev => {1,3}
		,loss_group_id => 101
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{101,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{1,1500},{10007,7}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,1}]
	};
get(10102) -> 
	#{
		order_bid => 10102
		,name => ?T("邻岛交易")
		,weight => 250
		,quality => 1
		,lev => {1,3}
		,loss_group_id => 101
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{202,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{10007,15}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,10007}]
	};
get(10103) -> 
	#{
		order_bid => 10103
		,name => ?T("渔民的感恩")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{103,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10021,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10021}]
	};
get(10104) -> 
	#{
		order_bid => 10104
		,name => ?T("狂欢水手节")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{202,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10022,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10022}]
	};
get(10105) -> 
	#{
		order_bid => 10105
		,name => ?T("护送古董")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{501,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10023,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10023}]
	};
get(10106) -> 
	#{
		order_bid => 10106
		,name => ?T("贵族的委托")
		,weight => 105
		,quality => 2
		,lev => {1,3}
		,loss_group_id => 102
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{502,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10024,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10024}]
	};
get(10107) -> 
	#{
		order_bid => 10107
		,name => ?T("秘密交易")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{302,200},{501,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10021,1},{10102,100}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{30150,10021}]
	};
get(10108) -> 
	#{
		order_bid => 10108
		,name => ?T("贵族的委托")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{302,200},{502,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10022,1},{10007,10}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{10,10022}]
	};
get(10109) -> 
	#{
		order_bid => 10109
		,name => ?T("灾后重建")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{104,160},{503,190}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{10102,100}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{30150,10023}]
	};
get(10110) -> 
	#{
		order_bid => 10110
		,name => ?T("冒险者的储备")
		,weight => 20
		,quality => 3
		,lev => {1,3}
		,loss_group_id => 103
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{205,160},{504,190}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,10}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{10,10024}]
	};
get(10201) -> 
	#{
		order_bid => 10201
		,name => ?T("援助岛民")
		,weight => 240
		,quality => 1
		,lev => {4,4}
		,loss_group_id => 201
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{103,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{1,1500},{10007,7}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,1}]
	};
get(10202) -> 
	#{
		order_bid => 10202
		,name => ?T("邻岛交易")
		,weight => 240
		,quality => 1
		,lev => {4,4}
		,loss_group_id => 201
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{202,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{10007,15}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,10007}]
	};
get(10203) -> 
	#{
		order_bid => 10203
		,name => ?T("渔民的感恩")
		,weight => 80
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{303,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10021,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10021}]
	};
get(10204) -> 
	#{
		order_bid => 10204
		,name => ?T("狂欢水手节")
		,weight => 105
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10022,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10022}]
	};
get(10205) -> 
	#{
		order_bid => 10205
		,name => ?T("护送古董")
		,weight => 105
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{206,60},{501,90}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10023,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10023}]
	};
get(10206) -> 
	#{
		order_bid => 10206
		,name => ?T("贵族的委托")
		,weight => 105
		,quality => 2
		,lev => {4,4}
		,loss_group_id => 202
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{105,60},{502,90}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10024,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10024}]
	};
get(10207) -> 
	#{
		order_bid => 10207
		,name => ?T("秘密交易")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{503,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10021,1},{10102,150}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{30150,10021}]
	};
get(10208) -> 
	#{
		order_bid => 10208
		,name => ?T("贵族的委托")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{504,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{10,10022}]
	};
get(10209) -> 
	#{
		order_bid => 10209
		,name => ?T("灾后重建")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{105,170},{503,180}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{10102,150}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{30150,10023}]
	};
get(10210) -> 
	#{
		order_bid => 10210
		,name => ?T("冒险者的储备")
		,weight => 20
		,quality => 3
		,lev => {4,4}
		,loss_group_id => 203
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{205,120},{504,110}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{10,10024}]
	};
get(10211) -> 
	#{
		order_bid => 10211
		,name => ?T("建国日")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{405,180},{503,180}]
		,rewards => [{16,12},{10,300}]
		,rand_rewards => [{10412,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10212) -> 
	#{
		order_bid => 10212
		,name => ?T("不明的财产")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{405,180},{504,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10412,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10213) -> 
	#{
		order_bid => 10213
		,name => ?T("王子地下恋情")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{104,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10021,1},{72001,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	};
get(10214) -> 
	#{
		order_bid => 10214
		,name => ?T("士兵的遗产")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{205,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10022,1},{72001,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	};
get(10215) -> 
	#{
		order_bid => 10215
		,name => ?T("祭奠英雄")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{402,180},{501,180}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10023,1},{10102,100},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	};
get(10216) -> 
	#{
		order_bid => 10216
		,name => ?T("暴雨后的重建")
		,weight => 13
		,quality => 4
		,lev => {4,4}
		,loss_group_id => 204
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{403,180},{502,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10024,1},{10102,150},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,30153}]
	};
get(10401) -> 
	#{
		order_bid => 10401
		,name => ?T("援助岛民")
		,weight => 240
		,quality => 1
		,lev => {5,6}
		,loss_group_id => 301
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{102,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{1,1500},{10007,10}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,1}]
	};
get(10402) -> 
	#{
		order_bid => 10402
		,name => ?T("邻岛交易")
		,weight => 240
		,quality => 1
		,lev => {5,6}
		,loss_group_id => 301
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{202,100}]
		,rewards => [{16,5},{10,200}]
		,rand_rewards => [{10007,18}]
		,rate => 900
		,double_cost => 15
		,show_rewards => [{10,10007}]
	};
get(10403) -> 
	#{
		order_bid => 10403
		,name => ?T("渔民的感恩")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{303,150}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10021,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10021}]
	};
get(10404) -> 
	#{
		order_bid => 10404
		,name => ?T("狂欢水手节")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10022,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10022}]
	};
get(10405) -> 
	#{
		order_bid => 10405
		,name => ?T("护送古董")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{206,100},{501,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10023,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10023}]
	};
get(10406) -> 
	#{
		order_bid => 10406
		,name => ?T("贵族的委托")
		,weight => 80
		,quality => 2
		,lev => {5,6}
		,loss_group_id => 302
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{105,100},{502,100}]
		,rewards => [{16,7},{10,200}]
		,rand_rewards => [{10024,1}]
		,rate => 850
		,double_cost => 35
		,show_rewards => [{10,10024}]
	};
get(10407) -> 
	#{
		order_bid => 10407
		,name => ?T("秘密交易")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10021,1},{10102,150}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{30150,10021}]
	};
get(10408) -> 
	#{
		order_bid => 10408
		,name => ?T("贵族的委托")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 55
		,show_rewards => [{10,10022}]
	};
get(10409) -> 
	#{
		order_bid => 10409
		,name => ?T("灾后重建")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{105,200},{503,150}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{10102,150}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{30150,10023}]
	};
get(10410) -> 
	#{
		order_bid => 10410
		,name => ?T("冒险者的储备")
		,weight => 40
		,quality => 3
		,lev => {5,6}
		,loss_group_id => 303
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{206,200},{504,150}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 55
		,show_rewards => [{10,10024}]
	};
get(10411) -> 
	#{
		order_bid => 10411
		,name => ?T("建国日")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{405,180},{503,180}]
		,rewards => [{16,12},{10,300}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10412) -> 
	#{
		order_bid => 10412
		,name => ?T("不明的财产")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{405,180},{504,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10413) -> 
	#{
		order_bid => 10413
		,name => ?T("王子地下恋情")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{104,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10021,1},{72001,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	};
get(10414) -> 
	#{
		order_bid => 10414
		,name => ?T("士兵的遗产")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{205,270},{403,270}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10022,1},{72001,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	};
get(10415) -> 
	#{
		order_bid => 10415
		,name => ?T("祭奠英雄")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,180},{402,180},{501,180}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10023,1},{10102,150},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	};
get(10416) -> 
	#{
		order_bid => 10416
		,name => ?T("暴雨后的重建")
		,weight => 12
		,quality => 4
		,lev => {5,6}
		,loss_group_id => 304
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,200},{403,180},{502,160}]
		,rewards => [{16,12},{10,400}]
		,rand_rewards => [{10024,1},{10102,150},{13,8}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,30153}]
	};
get(10501) -> 
	#{
		order_bid => 10501
		,name => ?T("援助岛民")
		,weight => 170
		,quality => 1
		,lev => {7,8}
		,loss_group_id => 401
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{104,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 20
		,show_rewards => [{10,1}]
	};
get(10502) -> 
	#{
		order_bid => 10502
		,name => ?T("邻岛交易")
		,weight => 170
		,quality => 1
		,lev => {7,8}
		,loss_group_id => 401
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{204,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 20
		,show_rewards => [{10,10007}]
	};
get(10503) -> 
	#{
		order_bid => 10503
		,name => ?T("渔民的感恩")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{303,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10021}]
	};
get(10504) -> 
	#{
		order_bid => 10504
		,name => ?T("狂欢水手节")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10022}]
	};
get(10505) -> 
	#{
		order_bid => 10505
		,name => ?T("护送古董")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{207,70},{501,80}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10023}]
	};
get(10506) -> 
	#{
		order_bid => 10506
		,name => ?T("贵族的委托")
		,weight => 100
		,quality => 2
		,lev => {7,8}
		,loss_group_id => 402
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{106,70},{502,80}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10024}]
	};
get(10507) -> 
	#{
		order_bid => 10507
		,name => ?T("秘密交易")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{304,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,150}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{30150,10021}]
	};
get(10508) -> 
	#{
		order_bid => 10508
		,name => ?T("贵族的委托")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{10,10022}]
	};
get(10509) -> 
	#{
		order_bid => 10509
		,name => ?T("灾后重建")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{106,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,150}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{30150,10023}]
	};
get(10510) -> 
	#{
		order_bid => 10510
		,name => ?T("冒险者的储备")
		,weight => 40
		,quality => 3
		,lev => {7,8}
		,loss_group_id => 403
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{208,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{10,10024}]
	};
get(10511) -> 
	#{
		order_bid => 10511
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{405,180},{503,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10512) -> 
	#{
		order_bid => 10512
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{405,180},{504,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10513) -> 
	#{
		order_bid => 10513
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,1000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	};
get(10514) -> 
	#{
		order_bid => 10514
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,2}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	};
get(10515) -> 
	#{
		order_bid => 10515
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{402,180},{501,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,15}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	};
get(10516) -> 
	#{
		order_bid => 10516
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {7,8}
		,loss_group_id => 404
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{403,180},{502,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10102,200},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,30153}]
	};
get(10601) -> 
	#{
		order_bid => 10601
		,name => ?T("援助岛民")
		,weight => 170
		,quality => 1
		,lev => {9,9}
		,loss_group_id => 501
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{104,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,1}]
	};
get(10602) -> 
	#{
		order_bid => 10602
		,name => ?T("邻岛交易")
		,weight => 170
		,quality => 1
		,lev => {9,9}
		,loss_group_id => 501
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{204,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,10007}]
	};
get(10603) -> 
	#{
		order_bid => 10603
		,name => ?T("渔民的感恩")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{302,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10021}]
	};
get(10604) -> 
	#{
		order_bid => 10604
		,name => ?T("狂欢水手节")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{304,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10022}]
	};
get(10605) -> 
	#{
		order_bid => 10605
		,name => ?T("护送古董")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{208,80},{501,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,2}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10023}]
	};
get(10606) -> 
	#{
		order_bid => 10606
		,name => ?T("贵族的委托")
		,weight => 100
		,quality => 2
		,lev => {9,9}
		,loss_group_id => 502
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{107,80},{502,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,5}]
		,rate => 850
		,double_cost => 45
		,show_rewards => [{10,10024}]
	};
get(10607) -> 
	#{
		order_bid => 10607
		,name => ?T("秘密交易")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,30}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{10021,30155}]
	};
get(10608) -> 
	#{
		order_bid => 10608
		,name => ?T("贵族的委托")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,6}]
		,rate => 600
		,double_cost => 60
		,show_rewards => [{10022,13}]
	};
get(10609) -> 
	#{
		order_bid => 10609
		,name => ?T("灾后重建")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{107,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,30}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{10023,30155}]
	};
get(10610) -> 
	#{
		order_bid => 10610
		,name => ?T("冒险者的储备")
		,weight => 40
		,quality => 3
		,lev => {9,9}
		,loss_group_id => 503
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{209,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,6}]
		,rate => 650
		,double_cost => 60
		,show_rewards => [{10024,13}]
	};
get(10611) -> 
	#{
		order_bid => 10611
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{405,180},{505,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10612) -> 
	#{
		order_bid => 10612
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{405,180},{506,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10613) -> 
	#{
		order_bid => 10613
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{105,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,2000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	};
get(10614) -> 
	#{
		order_bid => 10614
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{206,270},{403,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	};
get(10615) -> 
	#{
		order_bid => 10615
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,180},{402,180},{507,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	};
get(10616) -> 
	#{
		order_bid => 10616
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {9,9}
		,loss_group_id => 504
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,200},{403,180},{508,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10412,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,10412}]
	};
get(10701) -> 
	#{
		order_bid => 10701
		,name => ?T("援助岛民")
		,weight => 165
		,quality => 1
		,lev => {10,10}
		,loss_group_id => 601
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{105,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,1}]
	};
get(10702) -> 
	#{
		order_bid => 10702
		,name => ?T("邻岛交易")
		,weight => 165
		,quality => 1
		,lev => {10,10}
		,loss_group_id => 601
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{205,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,10007}]
	};
get(10703) -> 
	#{
		order_bid => 10703
		,name => ?T("渔民的感恩")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{304,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,4}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10021}]
	};
get(10704) -> 
	#{
		order_bid => 10704
		,name => ?T("狂欢水手节")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10022}]
	};
get(10705) -> 
	#{
		order_bid => 10705
		,name => ?T("护送古董")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{209,80},{501,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,4}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10023}]
	};
get(10706) -> 
	#{
		order_bid => 10706
		,name => ?T("贵族的委托")
		,weight => 95
		,quality => 2
		,lev => {10,10}
		,loss_group_id => 602
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{107,80},{502,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10024}]
	};
get(10707) -> 
	#{
		order_bid => 10707
		,name => ?T("秘密交易")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,200}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10021,30155}]
	};
get(10708) -> 
	#{
		order_bid => 10708
		,name => ?T("贵族的委托")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,8}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10022,13}]
	};
get(10709) -> 
	#{
		order_bid => 10709
		,name => ?T("灾后重建")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{107,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,200}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10023,30155}]
	};
get(10710) -> 
	#{
		order_bid => 10710
		,name => ?T("冒险者的储备")
		,weight => 50
		,quality => 3
		,lev => {10,10}
		,loss_group_id => 603
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{209,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,8}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10024,13}]
	};
get(10711) -> 
	#{
		order_bid => 10711
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{107,180},{405,180},{505,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10712) -> 
	#{
		order_bid => 10712
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{208,200},{405,180},{506,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10713) -> 
	#{
		order_bid => 10713
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{106,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,2000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	};
get(10714) -> 
	#{
		order_bid => 10714
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{207,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,4}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	};
get(10715) -> 
	#{
		order_bid => 10715
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{107,180},{402,180},{507,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,20}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	};
get(10716) -> 
	#{
		order_bid => 10716
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {10,10}
		,loss_group_id => 604
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{208,200},{403,180},{508,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10412,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,10412}]
	};
get(10801) -> 
	#{
		order_bid => 10801
		,name => ?T("援助岛民")
		,weight => 165
		,quality => 1
		,lev => {11,11}
		,loss_group_id => 701
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{105,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{1,1500},{10007,15}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,1}]
	};
get(10802) -> 
	#{
		order_bid => 10802
		,name => ?T("邻岛交易")
		,weight => 165
		,quality => 1
		,lev => {11,11}
		,loss_group_id => 701
		,is_buy => 0
		,partner_num => 1
		,time => 7200
		,assist_time => 144
		,cond_ids => [{205,100}]
		,rewards => [{16,5},{10,300}]
		,rand_rewards => [{10007,23}]
		,rate => 900
		,double_cost => 25
		,show_rewards => [{10,10007}]
	};
get(10803) -> 
	#{
		order_bid => 10803
		,name => ?T("渔民的感恩")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{304,150}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10021,1},{13,4}]
		,rate => 850
		,double_cost => 100
		,show_rewards => [{10,10021}]
	};
get(10804) -> 
	#{
		order_bid => 10804
		,name => ?T("狂欢水手节")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 1
		,time => 18000
		,assist_time => 360
		,cond_ids => [{403,100}]
		,rewards => [{16,7},{10,300}]
		,rand_rewards => [{10022,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10022}]
	};
get(10805) -> 
	#{
		order_bid => 10805
		,name => ?T("护送古董")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{209,80},{501,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10023,1},{13,4}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10023}]
	};
get(10806) -> 
	#{
		order_bid => 10806
		,name => ?T("贵族的委托")
		,weight => 95
		,quality => 2
		,lev => {11,11}
		,loss_group_id => 702
		,is_buy => 0
		,partner_num => 2
		,time => 19800
		,assist_time => 396
		,cond_ids => [{108,80},{502,70}]
		,rewards => [{16,10},{10,300}]
		,rand_rewards => [{10024,1},{10007,10}]
		,rate => 850
		,double_cost => 50
		,show_rewards => [{10,10024}]
	};
get(10807) -> 
	#{
		order_bid => 10807
		,name => ?T("秘密交易")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{501,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10021,1},{10102,200}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10021,30155}]
	};
get(10808) -> 
	#{
		order_bid => 10808
		,name => ?T("贵族的委托")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{303,200},{502,200}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10022,1},{13,8}]
		,rate => 600
		,double_cost => 65
		,show_rewards => [{10022,13}]
	};
get(10809) -> 
	#{
		order_bid => 10809
		,name => ?T("灾后重建")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{108,200},{503,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10023,1},{10102,200}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10023,30155}]
	};
get(10810) -> 
	#{
		order_bid => 10810
		,name => ?T("冒险者的储备")
		,weight => 50
		,quality => 3
		,lev => {11,11}
		,loss_group_id => 703
		,is_buy => 1
		,partner_num => 2
		,time => 30600
		,assist_time => 612
		,cond_ids => [{210,200},{504,150}]
		,rewards => [{16,10},{10,400}]
		,rand_rewards => [{10024,1},{13,8}]
		,rate => 650
		,double_cost => 65
		,show_rewards => [{10024,13}]
	};
get(10811) -> 
	#{
		order_bid => 10811
		,name => ?T("建国日")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{108,180},{405,180},{505,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,8}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10812) -> 
	#{
		order_bid => 10812
		,name => ?T("不明的财产")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{209,200},{405,180},{506,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10412,1},{13,8}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10412,13}]
	};
get(10813) -> 
	#{
		order_bid => 10813
		,name => ?T("王子地下恋情")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{107,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10021,1},{72001,1},{1,3000}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10021,72001}]
	};
get(10814) -> 
	#{
		order_bid => 10814
		,name => ?T("士兵的遗产")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{208,270},{406,270}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10022,1},{72001,1},{13,6}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10022,72001}]
	};
get(10815) -> 
	#{
		order_bid => 10815
		,name => ?T("祭奠英雄")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{108,180},{402,180},{507,180}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10023,1},{10102,200},{10007,25}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10023,30153}]
	};
get(10816) -> 
	#{
		order_bid => 10816
		,name => ?T("暴雨后的重建")
		,weight => 18
		,quality => 4
		,lev => {11,11}
		,loss_group_id => 704
		,is_buy => 1
		,partner_num => 3
		,time => 41400
		,assist_time => 828
		,cond_ids => [{209,200},{403,180},{508,160}]
		,rewards => [{16,12},{10,500}]
		,rand_rewards => [{10024,1},{10412,1}]
		,rate => 460
		,double_cost => 100
		,show_rewards => [{10024,10412}]
	};
get(_Info)-> ?DATA_ERR("get_data_not_exist===>~w", [_Info]), undefined.

double_cost(10101) -> 15;
double_cost(10102) -> 15;
double_cost(10103) -> 35;
double_cost(10104) -> 35;
double_cost(10105) -> 35;
double_cost(10106) -> 35;
double_cost(10107) -> 55;
double_cost(10108) -> 55;
double_cost(10109) -> 55;
double_cost(10110) -> 55;
double_cost(10201) -> 15;
double_cost(10202) -> 15;
double_cost(10203) -> 35;
double_cost(10204) -> 35;
double_cost(10205) -> 35;
double_cost(10206) -> 35;
double_cost(10207) -> 55;
double_cost(10208) -> 55;
double_cost(10209) -> 55;
double_cost(10210) -> 55;
double_cost(10211) -> 100;
double_cost(10212) -> 100;
double_cost(10213) -> 100;
double_cost(10214) -> 100;
double_cost(10215) -> 100;
double_cost(10216) -> 100;
double_cost(10401) -> 15;
double_cost(10402) -> 15;
double_cost(10403) -> 35;
double_cost(10404) -> 35;
double_cost(10405) -> 35;
double_cost(10406) -> 35;
double_cost(10407) -> 55;
double_cost(10408) -> 55;
double_cost(10409) -> 55;
double_cost(10410) -> 55;
double_cost(10411) -> 100;
double_cost(10412) -> 100;
double_cost(10413) -> 100;
double_cost(10414) -> 100;
double_cost(10415) -> 100;
double_cost(10416) -> 100;
double_cost(10501) -> 20;
double_cost(10502) -> 20;
double_cost(10503) -> 45;
double_cost(10504) -> 45;
double_cost(10505) -> 45;
double_cost(10506) -> 45;
double_cost(10507) -> 60;
double_cost(10508) -> 60;
double_cost(10509) -> 60;
double_cost(10510) -> 60;
double_cost(10511) -> 100;
double_cost(10512) -> 100;
double_cost(10513) -> 100;
double_cost(10514) -> 100;
double_cost(10515) -> 100;
double_cost(10516) -> 100;
double_cost(10601) -> 25;
double_cost(10602) -> 25;
double_cost(10603) -> 45;
double_cost(10604) -> 45;
double_cost(10605) -> 45;
double_cost(10606) -> 45;
double_cost(10607) -> 60;
double_cost(10608) -> 60;
double_cost(10609) -> 60;
double_cost(10610) -> 60;
double_cost(10611) -> 100;
double_cost(10612) -> 100;
double_cost(10613) -> 100;
double_cost(10614) -> 100;
double_cost(10615) -> 100;
double_cost(10616) -> 100;
double_cost(10701) -> 25;
double_cost(10702) -> 25;
double_cost(10703) -> 50;
double_cost(10704) -> 50;
double_cost(10705) -> 50;
double_cost(10706) -> 50;
double_cost(10707) -> 65;
double_cost(10708) -> 65;
double_cost(10709) -> 65;
double_cost(10710) -> 65;
double_cost(10711) -> 100;
double_cost(10712) -> 100;
double_cost(10713) -> 100;
double_cost(10714) -> 100;
double_cost(10715) -> 100;
double_cost(10716) -> 100;
double_cost(10801) -> 25;
double_cost(10802) -> 25;
double_cost(10803) -> 100;
double_cost(10804) -> 50;
double_cost(10805) -> 50;
double_cost(10806) -> 50;
double_cost(10807) -> 65;
double_cost(10808) -> 65;
double_cost(10809) -> 65;
double_cost(10810) -> 65;
double_cost(10811) -> 100;
double_cost(10812) -> 100;
double_cost(10813) -> 100;
double_cost(10814) -> 100;
double_cost(10815) -> 100;
double_cost(10816) -> 100;
double_cost(_Info)-> ?DATA_ERR("double_cost_data_not_exist===>~w", [_Info]), undefined.

ref_num(VipLev) when VipLev >= 15 -> 8;
ref_num(VipLev) when VipLev >= 12 -> 7;
ref_num(VipLev) when VipLev >= 10 -> 6;
ref_num(VipLev) when VipLev >= 8 -> 5;
ref_num(VipLev) when VipLev >= 6 -> 4;
ref_num(VipLev) when VipLev >= 4 -> 3;
ref_num(VipLev) when VipLev >= 2 -> 2;
ref_num(VipLev) when VipLev >= 0 -> 1;
ref_num(_)->-1.

refresh_cost(Count) when Count >= 8 -> [{15,30}];
refresh_cost(Count) when Count >= 7 -> [{15,30}];
refresh_cost(Count) when Count >= 6 -> [{15,30}];
refresh_cost(Count) when Count >= 5 -> [{15,30}];
refresh_cost(Count) when Count >= 4 -> [{15,30}];
refresh_cost(Count) when Count >= 3 -> [{15,30}];
refresh_cost(Count) when Count >= 2 -> [{15,30}];
refresh_cost(Count) when Count >= 1 -> [{15,30}];
refresh_cost(_Info)-> ?DATA_ERR("refresh_cost_data_not_exist===>~w", [_Info]), undefined.

running_order(Num) when Num >= 7 -> 6;
running_order(Num) when Num >= 5 -> 5;
running_order(Num) when Num >= 3 -> 4;
running_order(Num) when Num >= 0 -> 3;
running_order(_Info)-> ?DATA_ERR("running_order_data_not_exist===>~w", [_Info]), undefined.

free_order(Num) when Num >= 9 -> 3;
free_order(Num) when Num >= 6 -> 3;
free_order(Num) when Num >= 3 -> 3;
free_order(Num) when Num >= 1 -> 3;
free_order(_Info)-> ?DATA_ERR("free_order_data_not_exist===>~w", [_Info]), undefined.