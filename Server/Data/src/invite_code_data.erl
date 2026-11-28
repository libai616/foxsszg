%%----------------------------------------------------
%% 此文件由数据工具生成 invite_code_data.xml
%% 配置数据
%%----------------------------------------------------
-module(invite_code_data).
-export([
	get_const/1,
	list/0,
	get/1,
	list_return/0,
	get_return/1
]).
-include("common.hrl").

get_const(bind_num) -> 20; %% ?T("绑定数量上限")
get_const(tips) -> 1; %% ?T("1.每个角色拥有唯一的分享邀请码\n2.只有首次创角的账号，才可以填写邀请码\n3.当填写邀请码的角色达到指定要求时，发出邀请码的用户，可以获得奖励，每个档次最多可领取20次\n4.每个用户发出的邀请码数量不限制，但每个账号可绑定用户量为20个，每个受邀请的用户仅能填写一个邀请码\n5.发出邀请的用户可以在「已邀请好友」查看受邀角色的情况\n6.「先行体验服」的邀请码在版本更新期间可能存在数据延时和不可用的情况，如有问题，请在全服维护后再进行尝试")
get_const(_)->undefined.

list()->[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14].

get(1) -> 
	#{
		id => 1
		,num => 20
		,conds => [{power,50000}]
		,items => [{10001,50},{10002,5}]
	};
get(2) -> 
	#{
		id => 2
		,num => 20
		,conds => [{power,100000}]
		,items => [{10450,100},{10403,1}]
	};
get(3) -> 
	#{
		id => 3
		,num => 20
		,conds => [{power,150000}]
		,items => [{10450,200},{10403,1}]
	};
get(4) -> 
	#{
		id => 4
		,num => 20
		,conds => [{power,200000}]
		,items => [{3,200},{10403,1}]
	};
get(5) -> 
	#{
		id => 5
		,num => 20
		,conds => [{power,300000}]
		,items => [{3,300},{10403,2}]
	};
get(6) -> 
	#{
		id => 6
		,num => 20
		,conds => [{power,500000}]
		,items => [{3,400},{14001,1}]
	};
get(7) -> 
	#{
		id => 7
		,num => 20
		,conds => [{power,1000000}]
		,items => [{3,500},{10453,1}]
	};
get(8) -> 
	#{
		id => 8
		,num => 20
		,conds => [{vip,1}]
		,items => [{3,100},{10403,1}]
	};
get(9) -> 
	#{
		id => 9
		,num => 20
		,conds => [{vip,2}]
		,items => [{3,200},{10403,2}]
	};
get(10) -> 
	#{
		id => 10
		,num => 20
		,conds => [{vip,3}]
		,items => [{3,300},{10403,3}]
	};
get(11) -> 
	#{
		id => 11
		,num => 20
		,conds => [{vip,5}]
		,items => [{3,500},{10403,5}]
	};
get(12) -> 
	#{
		id => 12
		,num => 20
		,conds => [{vip,8}]
		,items => [{3,800},{14001,1}]
	};
get(13) -> 
	#{
		id => 13
		,num => 20
		,conds => [{vip,10}]
		,items => [{3,1200},{14001,2}]
	};
get(14) -> 
	#{
		id => 14
		,num => 20
		,conds => [{vip,12}]
		,items => [{3,1500},{29905,50}]
	};
get(_Info)-> ?ERR("get_data_not_exist===>~w", [_Info]), undefined.

list_return()->[1, 2, 3, 4, 5, 6, 7].

get_return(1) -> 
	#{
		id => 1
		,num => 20
		,conds => [{power,50000}]
		,items => [{10001,50},{10002,5}]
	};
get_return(2) -> 
	#{
		id => 2
		,num => 20
		,conds => [{power,100000}]
		,items => [{10450,100},{10403,1}]
	};
get_return(3) -> 
	#{
		id => 3
		,num => 20
		,conds => [{power,150000}]
		,items => [{10450,200},{10403,1}]
	};
get_return(4) -> 
	#{
		id => 4
		,num => 20
		,conds => [{power,200000}]
		,items => [{3,200},{10403,1}]
	};
get_return(5) -> 
	#{
		id => 5
		,num => 20
		,conds => [{power,300000}]
		,items => [{3,300},{10403,2}]
	};
get_return(6) -> 
	#{
		id => 6
		,num => 20
		,conds => [{power,500000}]
		,items => [{3,400},{14001,1}]
	};
get_return(7) -> 
	#{
		id => 7
		,num => 20
		,conds => [{power,1000000}]
		,items => [{3,500},{10453,1}]
	};
get_return(_Info)-> ?ERR("get_return_data_not_exist===>~w", [_Info]), undefined.