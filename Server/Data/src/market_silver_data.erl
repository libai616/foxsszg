%%----------------------------------------------------
%% 此文件由数据工具生成 market_silver_data.xml
%% 银币市场数据
%%----------------------------------------------------
-module(market_silver_data).
-export([
	get_item_by_type/1,
	get/1,
	get_all_items/0,
	get_cell_loss/1,
	get_recover_upprice/1,
	get_const/1
]).
-include("common.hrl").
-include("market_silver.hrl").
-include("gain.hrl").

get_item_by_type(1) ->   [	#market_silver_item_data{
		base_id = 11000
		,type = 1
		,group = 1
		,group_id = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 600000
		,min_price = 570000
		,max_price = 630000
		,update_time = {2018,9,7}
		,make_pcnt = 400
		,rand_num = {1,2}
	}, 	#market_silver_item_data{
		base_id = 11001
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 600000
		,min_price = 570000
		,max_price = 630000
		,update_time = {2018,9,7}
		,make_pcnt = 400
		,rand_num = {1,2}
	}, 	#market_silver_item_data{
		base_id = 11002
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11003
		,type = 1
		,group = 1
		,group_id = 2
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,pre_base_id = 10209
		,chain_type = 1
		,pre_pcnt = 110
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11004
		,type = 1
		,group = 2
		,group_id = 2
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,pre_base_id = 10228
		,chain_type = 0
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11005
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11006
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}, 	#market_silver_item_data{
		base_id = 11007
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}, 	#market_silver_item_data{
		base_id = 11008
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}, 	#market_silver_item_data{
		base_id = 11009
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}];
get_item_by_type(_)->[].

get(11000) -> 
	#market_silver_item_data{
		base_id = 11000
		,type = 1
		,group = 1
		,group_id = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 600000
		,min_price = 570000
		,max_price = 630000
		,update_time = {2018,9,7}
		,make_pcnt = 400
		,rand_num = {1,2}
	};
get(11001) -> 
	#market_silver_item_data{
		base_id = 11001
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 600000
		,min_price = 570000
		,max_price = 630000
		,update_time = {2018,9,7}
		,make_pcnt = 400
		,rand_num = {1,2}
	};
get(11002) -> 
	#market_silver_item_data{
		base_id = 11002
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	};
get(11003) -> 
	#market_silver_item_data{
		base_id = 11003
		,type = 1
		,group = 1
		,group_id = 2
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,pre_base_id = 10209
		,chain_type = 1
		,pre_pcnt = 110
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	};
get(11004) -> 
	#market_silver_item_data{
		base_id = 11004
		,type = 1
		,group = 2
		,group_id = 2
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,pre_base_id = 10228
		,chain_type = 0
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	};
get(11005) -> 
	#market_silver_item_data{
		base_id = 11005
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	};
get(11006) -> 
	#market_silver_item_data{
		base_id = 11006
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	};
get(11007) -> 
	#market_silver_item_data{
		base_id = 11007
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	};
get(11008) -> 
	#market_silver_item_data{
		base_id = 11008
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	};
get(11009) -> 
	#market_silver_item_data{
		base_id = 11009
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	};
get(_)->undefined.

get_all_items()->[	#market_silver_item_data{
		base_id = 11009
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}, 	#market_silver_item_data{
		base_id = 11008
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}, 	#market_silver_item_data{
		base_id = 11007
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}, 	#market_silver_item_data{
		base_id = 11006
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 100000
		,min_price = 95000
		,max_price = 105000
		,update_time = {2018,9,7}
		,make_pcnt = 1000
		,rand_num = {1,4}
	}, 	#market_silver_item_data{
		base_id = 11005
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11004
		,type = 1
		,group = 2
		,group_id = 2
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,pre_base_id = 10228
		,chain_type = 0
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11003
		,type = 1
		,group = 1
		,group_id = 2
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,pre_base_id = 10209
		,chain_type = 1
		,pre_pcnt = 110
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11002
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 300000
		,min_price = 285000
		,max_price = 315000
		,update_time = {2018,9,7}
		,make_pcnt = 600
		,rand_num = {1,3}
	}, 	#market_silver_item_data{
		base_id = 11001
		,type = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 600000
		,min_price = 570000
		,max_price = 630000
		,update_time = {2018,9,7}
		,make_pcnt = 400
		,rand_num = {1,2}
	}, 	#market_silver_item_data{
		base_id = 11000
		,type = 1
		,group = 1
		,group_id = 1
		,is_system = 1
		,open_lev = 1
		,gain_label = silver_coin
		,def_price = 600000
		,min_price = 570000
		,max_price = 630000
		,update_time = {2018,9,7}
		,make_pcnt = 400
		,rand_num = {1,2}
	}].

get_cell_loss(7) -> [{2,100000}];
get_cell_loss(8) -> [{2,200000}];
get_cell_loss(9) -> [{2,300000}];
get_cell_loss(10) -> [{2,400000}];
get_cell_loss(11) -> [{3,100}];
get_cell_loss(12) -> [{3,200}];
get_cell_loss(_)->[].

get_recover_upprice(11000) -> {100, 115};
get_recover_upprice(11001) -> {100, 115};
get_recover_upprice(11002) -> {100, 115};
get_recover_upprice(11003) -> {100, 115};
get_recover_upprice(11004) -> {100, 115};
get_recover_upprice(11005) -> {100, 115};
get_recover_upprice(11006) -> {100, 115};
get_recover_upprice(11007) -> {100, 115};
get_recover_upprice(11008) -> {100, 115};
get_recover_upprice(11009) -> {100, 115};
get_recover_upprice(_)->{124, 105}.

get_const(silvermarket_time) -> 180; %% ?T("银币市场刷新时间")
get_const(silvermarket_cost) -> 3000; %% ?T("银币市场刷新消耗银币")
get_const(silvermarket_tax) -> 0.05; %% ?T("银币市场税率")
get_const(silvermarket_type) -> {1}; %% ?T("银币市场类型显示")
get_const(silvermarket_booth) -> 6; %% ?T("初始摊位开放数")
get_const(silvermarket_boothnum) -> 8; %% ?T("摊位总数")
get_const(silvermarket_saleplus) -> 95; %% ?T("摆摊价格调整下限")
get_const(silvermarket_salereduce) -> 105; %% ?T("摆摊价格调整上限")
get_const(silvermarket_salechange) -> 5; %% ?T("摆摊价格调整幅度")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.