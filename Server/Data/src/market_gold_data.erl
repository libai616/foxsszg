%%----------------------------------------------------
%% 此文件由数据工具生成 market_gold_data.xml
%% 金币仙市数据
%%----------------------------------------------------
-module(market_gold_data).
-export([
	get/1,
	get_all_items/0,
	get_catalg_items/1,
	get_const/1,
	get_invisible_price/1,
	get_const_price/1,
	get_invisible_open_lev/1,
	get_const_open_lev/1,
	get_exchange_item/1,
	get_exchange_open_lev/1
]).
-include("common.hrl").
-include("market_gold.hrl").

get(10500) -> 
	#market_gold_item_data{
		id = 1
		,base_id = 10500
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	};
get(10501) -> 
	#market_gold_item_data{
		id = 2
		,base_id = 10501
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	};
get(10502) -> 
	#market_gold_item_data{
		id = 3
		,base_id = 10502
		,catalg = 1
		,init_price = 5250
		,init_stock = 300
		,open_lev = 1
		,max_price = 15750
		,min_price = 4200
		,limit_type = 0
	};
get(10503) -> 
	#market_gold_item_data{
		id = 4
		,base_id = 10503
		,catalg = 1
		,init_price = 5250
		,init_stock = 300
		,open_lev = 1
		,max_price = 15750
		,min_price = 4200
		,limit_type = 0
	};
get(10504) -> 
	#market_gold_item_data{
		id = 5
		,base_id = 10504
		,catalg = 1
		,init_price = 7500
		,init_stock = 300
		,open_lev = 1
		,max_price = 22500
		,min_price = 6000
		,limit_type = 0
	};
get(10505) -> 
	#market_gold_item_data{
		id = 6
		,base_id = 10505
		,catalg = 1
		,init_price = 7500
		,init_stock = 300
		,open_lev = 1
		,max_price = 22500
		,min_price = 6000
		,limit_type = 0
	};
get(10506) -> 
	#market_gold_item_data{
		id = 7
		,base_id = 10506
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	};
get(10507) -> 
	#market_gold_item_data{
		id = 8
		,base_id = 10507
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	};
get(10508) -> 
	#market_gold_item_data{
		id = 9
		,base_id = 10508
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	};
get(10509) -> 
	#market_gold_item_data{
		id = 10
		,base_id = 10509
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	};
get(10510) -> 
	#market_gold_item_data{
		id = 11
		,base_id = 10510
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	};
get(10511) -> 
	#market_gold_item_data{
		id = 12
		,base_id = 10511
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	};
get(10512) -> 
	#market_gold_item_data{
		id = 13
		,base_id = 10512
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	};
get(10513) -> 
	#market_gold_item_data{
		id = 14
		,base_id = 10513
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	};
get(10514) -> 
	#market_gold_item_data{
		id = 15
		,base_id = 10514
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	};
get(10515) -> 
	#market_gold_item_data{
		id = 16
		,base_id = 10515
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	};
get(10516) -> 
	#market_gold_item_data{
		id = 17
		,base_id = 10516
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	};
get(10517) -> 
	#market_gold_item_data{
		id = 18
		,base_id = 10517
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	};
get(10518) -> 
	#market_gold_item_data{
		id = 19
		,base_id = 10518
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	};
get(10519) -> 
	#market_gold_item_data{
		id = 20
		,base_id = 10519
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	};
get(10520) -> 
	#market_gold_item_data{
		id = 21
		,base_id = 10520
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	};
get(10521) -> 
	#market_gold_item_data{
		id = 22
		,base_id = 10521
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	};
get(10522) -> 
	#market_gold_item_data{
		id = 23
		,base_id = 10522
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	};
get(10523) -> 
	#market_gold_item_data{
		id = 24
		,base_id = 10523
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	};
get(10524) -> 
	#market_gold_item_data{
		id = 25
		,base_id = 10524
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	};
get(10525) -> 
	#market_gold_item_data{
		id = 26
		,base_id = 10525
		,catalg = 1
		,init_price = 3750
		,init_stock = 300
		,open_lev = 1
		,max_price = 11250
		,min_price = 3000
		,limit_type = 0
	};
get(10526) -> 
	#market_gold_item_data{
		id = 27
		,base_id = 10526
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	};
get(10527) -> 
	#market_gold_item_data{
		id = 28
		,base_id = 10527
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	};
get(10528) -> 
	#market_gold_item_data{
		id = 29
		,base_id = 10528
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	};
get(10529) -> 
	#market_gold_item_data{
		id = 30
		,base_id = 10529
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	};
get(10530) -> 
	#market_gold_item_data{
		id = 31
		,base_id = 10530
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	};
get(10531) -> 
	#market_gold_item_data{
		id = 32
		,base_id = 10531
		,catalg = 1
		,init_price = 7500
		,init_stock = 300
		,open_lev = 1
		,max_price = 22500
		,min_price = 6000
		,limit_type = 0
	};
get(10532) -> 
	#market_gold_item_data{
		id = 33
		,base_id = 10532
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	};
get(10533) -> 
	#market_gold_item_data{
		id = 34
		,base_id = 10533
		,catalg = 1
		,init_price = 5000
		,init_stock = 301
		,open_lev = 1
		,max_price = 15000
		,min_price = 4000
		,limit_type = 0
	};
get(10534) -> 
	#market_gold_item_data{
		id = 35
		,base_id = 10534
		,catalg = 1
		,init_price = 5000
		,init_stock = 302
		,open_lev = 1
		,max_price = 15000
		,min_price = 4000
		,limit_type = 0
	};
get(10535) -> 
	#market_gold_item_data{
		id = 36
		,base_id = 10535
		,catalg = 1
		,init_price = 5000
		,init_stock = 303
		,open_lev = 1
		,max_price = 15000
		,min_price = 4000
		,limit_type = 0
	};
get(10110) -> 
	#market_gold_item_data{
		id = 1
		,base_id = 10110
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	};
get(10111) -> 
	#market_gold_item_data{
		id = 2
		,base_id = 10111
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	};
get(10112) -> 
	#market_gold_item_data{
		id = 3
		,base_id = 10112
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	};
get(10113) -> 
	#market_gold_item_data{
		id = 4
		,base_id = 10113
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	};
get(10114) -> 
	#market_gold_item_data{
		id = 5
		,base_id = 10114
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	};
get(10115) -> 
	#market_gold_item_data{
		id = 6
		,base_id = 10115
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	};
get(10116) -> 
	#market_gold_item_data{
		id = 6
		,base_id = 10116
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	};
get(10040) -> 
	#market_gold_item_data{
		id = 1
		,base_id = 10040
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	};
get(10041) -> 
	#market_gold_item_data{
		id = 2
		,base_id = 10041
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 800
		,limit_type = 0
	};
get(10042) -> 
	#market_gold_item_data{
		id = 3
		,base_id = 10042
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	};
get(10043) -> 
	#market_gold_item_data{
		id = 4
		,base_id = 10043
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	};
get(10050) -> 
	#market_gold_item_data{
		id = 5
		,base_id = 10050
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	};
get(10051) -> 
	#market_gold_item_data{
		id = 6
		,base_id = 10051
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 1000
		,limit_type = 0
	};
get(10052) -> 
	#market_gold_item_data{
		id = 7
		,base_id = 10052
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	};
get(10053) -> 
	#market_gold_item_data{
		id = 8
		,base_id = 10053
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	};
get(10060) -> 
	#market_gold_item_data{
		id = 9
		,base_id = 10060
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	};
get(10061) -> 
	#market_gold_item_data{
		id = 10
		,base_id = 10061
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 1000
		,limit_type = 0
	};
get(10062) -> 
	#market_gold_item_data{
		id = 11
		,base_id = 10062
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	};
get(10063) -> 
	#market_gold_item_data{
		id = 12
		,base_id = 10063
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	};
get(10070) -> 
	#market_gold_item_data{
		id = 13
		,base_id = 10070
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	};
get(10071) -> 
	#market_gold_item_data{
		id = 14
		,base_id = 10071
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 1000
		,limit_type = 0
	};
get(10072) -> 
	#market_gold_item_data{
		id = 15
		,base_id = 10072
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	};
get(10073) -> 
	#market_gold_item_data{
		id = 16
		,base_id = 10073
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	};
get(10700) -> 
	#market_gold_item_data{
		id = 1
		,base_id = 10700
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	};
get(10701) -> 
	#market_gold_item_data{
		id = 2
		,base_id = 10701
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	};
get(10702) -> 
	#market_gold_item_data{
		id = 3
		,base_id = 10702
		,catalg = 2
		,init_price = 36750
		,init_stock = 300
		,open_lev = 1
		,max_price = 110250
		,min_price = 29400
		,limit_type = 0
	};
get(10703) -> 
	#market_gold_item_data{
		id = 4
		,base_id = 10703
		,catalg = 2
		,init_price = 36750
		,init_stock = 300
		,open_lev = 1
		,max_price = 110250
		,min_price = 29400
		,limit_type = 0
	};
get(10704) -> 
	#market_gold_item_data{
		id = 5
		,base_id = 10704
		,catalg = 2
		,init_price = 52500
		,init_stock = 300
		,open_lev = 1
		,max_price = 157500
		,min_price = 42000
		,limit_type = 0
	};
get(10705) -> 
	#market_gold_item_data{
		id = 6
		,base_id = 10705
		,catalg = 2
		,init_price = 52500
		,init_stock = 300
		,open_lev = 1
		,max_price = 157500
		,min_price = 42000
		,limit_type = 0
	};
get(10706) -> 
	#market_gold_item_data{
		id = 7
		,base_id = 10706
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	};
get(10707) -> 
	#market_gold_item_data{
		id = 8
		,base_id = 10707
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	};
get(10708) -> 
	#market_gold_item_data{
		id = 9
		,base_id = 10708
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	};
get(10709) -> 
	#market_gold_item_data{
		id = 10
		,base_id = 10709
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	};
get(10710) -> 
	#market_gold_item_data{
		id = 11
		,base_id = 10710
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	};
get(10711) -> 
	#market_gold_item_data{
		id = 12
		,base_id = 10711
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	};
get(10712) -> 
	#market_gold_item_data{
		id = 13
		,base_id = 10712
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	};
get(10713) -> 
	#market_gold_item_data{
		id = 14
		,base_id = 10713
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	};
get(10714) -> 
	#market_gold_item_data{
		id = 15
		,base_id = 10714
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	};
get(10715) -> 
	#market_gold_item_data{
		id = 16
		,base_id = 10715
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	};
get(10716) -> 
	#market_gold_item_data{
		id = 17
		,base_id = 10716
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	};
get(10717) -> 
	#market_gold_item_data{
		id = 18
		,base_id = 10717
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	};
get(10718) -> 
	#market_gold_item_data{
		id = 19
		,base_id = 10718
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	};
get(10719) -> 
	#market_gold_item_data{
		id = 20
		,base_id = 10719
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	};
get(10720) -> 
	#market_gold_item_data{
		id = 21
		,base_id = 10720
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	};
get(10721) -> 
	#market_gold_item_data{
		id = 22
		,base_id = 10721
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	};
get(10722) -> 
	#market_gold_item_data{
		id = 23
		,base_id = 10722
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	};
get(10723) -> 
	#market_gold_item_data{
		id = 24
		,base_id = 10723
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	};
get(10724) -> 
	#market_gold_item_data{
		id = 25
		,base_id = 10724
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	};
get(10725) -> 
	#market_gold_item_data{
		id = 26
		,base_id = 10725
		,catalg = 2
		,init_price = 26250
		,init_stock = 300
		,open_lev = 1
		,max_price = 78750
		,min_price = 21000
		,limit_type = 0
	};
get(10726) -> 
	#market_gold_item_data{
		id = 27
		,base_id = 10726
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	};
get(10727) -> 
	#market_gold_item_data{
		id = 28
		,base_id = 10727
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	};
get(10728) -> 
	#market_gold_item_data{
		id = 29
		,base_id = 10728
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	};
get(10729) -> 
	#market_gold_item_data{
		id = 30
		,base_id = 10729
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	};
get(10730) -> 
	#market_gold_item_data{
		id = 31
		,base_id = 10730
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	};
get(10731) -> 
	#market_gold_item_data{
		id = 32
		,base_id = 10731
		,catalg = 2
		,init_price = 52500
		,init_stock = 300
		,open_lev = 1
		,max_price = 157500
		,min_price = 42000
		,limit_type = 0
	};
get(10732) -> 
	#market_gold_item_data{
		id = 33
		,base_id = 10732
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	};
get(10733) -> 
	#market_gold_item_data{
		id = 34
		,base_id = 10733
		,catalg = 2
		,init_price = 35000
		,init_stock = 301
		,open_lev = 1
		,max_price = 105000
		,min_price = 28000
		,limit_type = 0
	};
get(10734) -> 
	#market_gold_item_data{
		id = 35
		,base_id = 10734
		,catalg = 2
		,init_price = 35000
		,init_stock = 302
		,open_lev = 1
		,max_price = 105000
		,min_price = 28000
		,limit_type = 0
	};
get(10735) -> 
	#market_gold_item_data{
		id = 36
		,base_id = 10735
		,catalg = 2
		,init_price = 35000
		,init_stock = 303
		,open_lev = 1
		,max_price = 105000
		,min_price = 28000
		,limit_type = 0
	};
get(10151) -> 
	#market_gold_item_data{
		id = 1
		,base_id = 10151
		,catalg = 4
		,init_price = 8000
		,init_stock = 3000
		,open_lev = 1
		,max_price = 24000
		,min_price = 6400
		,limit_type = 2
		,limit_num = 5
	};
get(10152) -> 
	#market_gold_item_data{
		id = 2
		,base_id = 10152
		,catalg = 4
		,init_price = 20000
		,init_stock = 3000
		,open_lev = 1
		,max_price = 60000
		,min_price = 16000
		,limit_type = 2
		,limit_num = 2
	};
get(10430) -> 
	#market_gold_item_data{
		id = 3
		,base_id = 10430
		,catalg = 4
		,init_price = 18000
		,init_stock = 300
		,open_lev = 1
		,max_price = 54000
		,min_price = 14400
		,limit_type = 0
	};
get(10431) -> 
	#market_gold_item_data{
		id = 4
		,base_id = 10431
		,catalg = 4
		,init_price = 30000
		,init_stock = 300
		,open_lev = 1
		,max_price = 90000
		,min_price = 24000
		,limit_type = 0
	};
get(14000) -> 
	#market_gold_item_data{
		id = 5
		,base_id = 14000
		,catalg = 4
		,init_price = 21000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 21000
		,min_price = 21000
		,limit_type = 0
	};
get(_)->undefined.

get_all_items()->[	#market_gold_item_data{
		id = 5
		,base_id = 14000
		,catalg = 4
		,init_price = 21000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 21000
		,min_price = 21000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 4
		,base_id = 10431
		,catalg = 4
		,init_price = 30000
		,init_stock = 300
		,open_lev = 1
		,max_price = 90000
		,min_price = 24000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 3
		,base_id = 10430
		,catalg = 4
		,init_price = 18000
		,init_stock = 300
		,open_lev = 1
		,max_price = 54000
		,min_price = 14400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 2
		,base_id = 10152
		,catalg = 4
		,init_price = 20000
		,init_stock = 3000
		,open_lev = 1
		,max_price = 60000
		,min_price = 16000
		,limit_type = 2
		,limit_num = 2
	}, 	#market_gold_item_data{
		id = 1
		,base_id = 10151
		,catalg = 4
		,init_price = 8000
		,init_stock = 3000
		,open_lev = 1
		,max_price = 24000
		,min_price = 6400
		,limit_type = 2
		,limit_num = 5
	}, 	#market_gold_item_data{
		id = 36
		,base_id = 10735
		,catalg = 2
		,init_price = 35000
		,init_stock = 303
		,open_lev = 1
		,max_price = 105000
		,min_price = 28000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 35
		,base_id = 10734
		,catalg = 2
		,init_price = 35000
		,init_stock = 302
		,open_lev = 1
		,max_price = 105000
		,min_price = 28000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 34
		,base_id = 10733
		,catalg = 2
		,init_price = 35000
		,init_stock = 301
		,open_lev = 1
		,max_price = 105000
		,min_price = 28000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 33
		,base_id = 10732
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 32
		,base_id = 10731
		,catalg = 2
		,init_price = 52500
		,init_stock = 300
		,open_lev = 1
		,max_price = 157500
		,min_price = 42000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 31
		,base_id = 10730
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 30
		,base_id = 10729
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 29
		,base_id = 10728
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 28
		,base_id = 10727
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 27
		,base_id = 10726
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 26
		,base_id = 10725
		,catalg = 2
		,init_price = 26250
		,init_stock = 300
		,open_lev = 1
		,max_price = 78750
		,min_price = 21000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 25
		,base_id = 10724
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 24
		,base_id = 10723
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 23
		,base_id = 10722
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 22
		,base_id = 10721
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 21
		,base_id = 10720
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 20
		,base_id = 10719
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 19
		,base_id = 10718
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 18
		,base_id = 10717
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 17
		,base_id = 10716
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 16
		,base_id = 10715
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 15
		,base_id = 10714
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 14
		,base_id = 10713
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 13
		,base_id = 10712
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 12
		,base_id = 10711
		,catalg = 2
		,init_price = 15750
		,init_stock = 300
		,open_lev = 1
		,max_price = 47250
		,min_price = 12600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 11
		,base_id = 10710
		,catalg = 2
		,init_price = 16800
		,init_stock = 300
		,open_lev = 1
		,max_price = 50400
		,min_price = 13440
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 10
		,base_id = 10709
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 9
		,base_id = 10708
		,catalg = 2
		,init_price = 21000
		,init_stock = 300
		,open_lev = 1
		,max_price = 63000
		,min_price = 16800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 8
		,base_id = 10707
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 7
		,base_id = 10706
		,catalg = 2
		,init_price = 31500
		,init_stock = 300
		,open_lev = 1
		,max_price = 94500
		,min_price = 25200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 6
		,base_id = 10705
		,catalg = 2
		,init_price = 52500
		,init_stock = 300
		,open_lev = 1
		,max_price = 157500
		,min_price = 42000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 5
		,base_id = 10704
		,catalg = 2
		,init_price = 52500
		,init_stock = 300
		,open_lev = 1
		,max_price = 157500
		,min_price = 42000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 4
		,base_id = 10703
		,catalg = 2
		,init_price = 36750
		,init_stock = 300
		,open_lev = 1
		,max_price = 110250
		,min_price = 29400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 3
		,base_id = 10702
		,catalg = 2
		,init_price = 36750
		,init_stock = 300
		,open_lev = 1
		,max_price = 110250
		,min_price = 29400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 2
		,base_id = 10701
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 1
		,base_id = 10700
		,catalg = 2
		,init_price = 42000
		,init_stock = 300
		,open_lev = 1
		,max_price = 126000
		,min_price = 33600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 16
		,base_id = 10073
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 15
		,base_id = 10072
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 14
		,base_id = 10071
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 1000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 13
		,base_id = 10070
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 12
		,base_id = 10063
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 11
		,base_id = 10062
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 10
		,base_id = 10061
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 1000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 9
		,base_id = 10060
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 8
		,base_id = 10053
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 7
		,base_id = 10052
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 6
		,base_id = 10051
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 1000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 5
		,base_id = 10050
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 4
		,base_id = 10043
		,catalg = 3
		,init_price = 40000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 40000
		,min_price = 40000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 3
		,base_id = 10042
		,catalg = 3
		,init_price = 8000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 8000
		,min_price = 8000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 2
		,base_id = 10041
		,catalg = 3
		,init_price = 1000
		,init_stock = 10000
		,open_lev = 1
		,max_price = 1000
		,min_price = 800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 1
		,base_id = 10040
		,catalg = 3
		,init_price = 200
		,init_stock = 10000
		,open_lev = 1
		,max_price = 200
		,min_price = 200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 6
		,base_id = 10116
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 6
		,base_id = 10115
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 5
		,base_id = 10114
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 4
		,base_id = 10113
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 3
		,base_id = 10112
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 2
		,base_id = 10111
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 1
		,base_id = 10110
		,catalg = 5
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 4500
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 36
		,base_id = 10535
		,catalg = 1
		,init_price = 5000
		,init_stock = 303
		,open_lev = 1
		,max_price = 15000
		,min_price = 4000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 35
		,base_id = 10534
		,catalg = 1
		,init_price = 5000
		,init_stock = 302
		,open_lev = 1
		,max_price = 15000
		,min_price = 4000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 34
		,base_id = 10533
		,catalg = 1
		,init_price = 5000
		,init_stock = 301
		,open_lev = 1
		,max_price = 15000
		,min_price = 4000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 33
		,base_id = 10532
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 32
		,base_id = 10531
		,catalg = 1
		,init_price = 7500
		,init_stock = 300
		,open_lev = 1
		,max_price = 22500
		,min_price = 6000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 31
		,base_id = 10530
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 30
		,base_id = 10529
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 29
		,base_id = 10528
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 28
		,base_id = 10527
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 27
		,base_id = 10526
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 26
		,base_id = 10525
		,catalg = 1
		,init_price = 3750
		,init_stock = 300
		,open_lev = 1
		,max_price = 11250
		,min_price = 3000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 25
		,base_id = 10524
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 24
		,base_id = 10523
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 23
		,base_id = 10522
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 22
		,base_id = 10521
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 21
		,base_id = 10520
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 20
		,base_id = 10519
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 19
		,base_id = 10518
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 18
		,base_id = 10517
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 17
		,base_id = 10516
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 16
		,base_id = 10515
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 15
		,base_id = 10514
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 14
		,base_id = 10513
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 13
		,base_id = 10512
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 12
		,base_id = 10511
		,catalg = 1
		,init_price = 2250
		,init_stock = 300
		,open_lev = 1
		,max_price = 6750
		,min_price = 1800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 11
		,base_id = 10510
		,catalg = 1
		,init_price = 2400
		,init_stock = 300
		,open_lev = 1
		,max_price = 7200
		,min_price = 1920
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 10
		,base_id = 10509
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 9
		,base_id = 10508
		,catalg = 1
		,init_price = 3000
		,init_stock = 300
		,open_lev = 1
		,max_price = 9000
		,min_price = 2400
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 8
		,base_id = 10507
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 7
		,base_id = 10506
		,catalg = 1
		,init_price = 4500
		,init_stock = 300
		,open_lev = 1
		,max_price = 13500
		,min_price = 3600
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 6
		,base_id = 10505
		,catalg = 1
		,init_price = 7500
		,init_stock = 300
		,open_lev = 1
		,max_price = 22500
		,min_price = 6000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 5
		,base_id = 10504
		,catalg = 1
		,init_price = 7500
		,init_stock = 300
		,open_lev = 1
		,max_price = 22500
		,min_price = 6000
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 4
		,base_id = 10503
		,catalg = 1
		,init_price = 5250
		,init_stock = 300
		,open_lev = 1
		,max_price = 15750
		,min_price = 4200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 3
		,base_id = 10502
		,catalg = 1
		,init_price = 5250
		,init_stock = 300
		,open_lev = 1
		,max_price = 15750
		,min_price = 4200
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 2
		,base_id = 10501
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	}, 	#market_gold_item_data{
		id = 1
		,base_id = 10500
		,catalg = 1
		,init_price = 6000
		,init_stock = 300
		,open_lev = 1
		,max_price = 18000
		,min_price = 4800
		,limit_type = 0
	}].

get_catalg_items(4) ->   [{10151, 1}, {10152, 1}, {10430, 1}, {10431, 1}, {14000, 1}];
get_catalg_items(2) ->   [{10700, 1}, {10701, 1}, {10702, 1}, {10703, 1}, {10704, 1}, {10705, 1}, {10706, 1}, {10707, 1}, {10708, 1}, {10709, 1}, {10710, 1}, {10711, 1}, {10712, 1}, {10713, 1}, {10714, 1}, {10715, 1}, {10716, 1}, {10717, 1}, {10718, 1}, {10719, 1}, {10720, 1}, {10721, 1}, {10722, 1}, {10723, 1}, {10724, 1}, {10725, 1}, {10726, 1}, {10727, 1}, {10728, 1}, {10729, 1}, {10730, 1}, {10731, 1}, {10732, 1}, {10733, 1}, {10734, 1}, {10735, 1}];
get_catalg_items(3) ->   [{10040, 1}, {10041, 1}, {10042, 1}, {10043, 1}, {10050, 1}, {10051, 1}, {10052, 1}, {10053, 1}, {10060, 1}, {10061, 1}, {10062, 1}, {10063, 1}, {10070, 1}, {10071, 1}, {10072, 1}, {10073, 1}];
get_catalg_items(5) ->   [{10110, 1}, {10111, 1}, {10112, 1}, {10113, 1}, {10114, 1}, {10115, 1}, {10116, 1}];
get_catalg_items(1) ->   [{10500, 1}, {10501, 1}, {10502, 1}, {10503, 1}, {10504, 1}, {10505, 1}, {10506, 1}, {10507, 1}, {10508, 1}, {10509, 1}, {10510, 1}, {10511, 1}, {10512, 1}, {10513, 1}, {10514, 1}, {10515, 1}, {10516, 1}, {10517, 1}, {10518, 1}, {10519, 1}, {10520, 1}, {10521, 1}, {10522, 1}, {10523, 1}, {10524, 1}, {10525, 1}, {10526, 1}, {10527, 1}, {10528, 1}, {10529, 1}, {10530, 1}, {10531, 1}, {10532, 1}, {10533, 1}, {10534, 1}, {10535, 1}];
get_catalg_items(_)->[].

get_const(market_level) -> 1; %% ?T("市场界面进入等级")
get_const(item_sale) -> 0.9; %% ?T("物品折扣")
get_const(market_type) -> {0,1,-1,3,2}; %% ?T("金币市场类型显示")
get_const(_Info)-> ?ERR("get_const_data_not_exist===>~w", [_Info]), undefined.

get_invisible_price(10202) -> 3000;
get_invisible_price(10422) -> 2700;
get_invisible_price(10423) -> 10000;
get_invisible_price(70001) -> 5000;
get_invisible_price(10003) -> 1000;
get_invisible_price(10150) -> 2000;
get_invisible_price(_)->undefined.

get_const_price(10207) -> 800;
get_const_price(_)->undefined.

get_invisible_open_lev(10202) -> 10;
get_invisible_open_lev(10422) -> 1;
get_invisible_open_lev(10423) -> 1;
get_invisible_open_lev(70001) -> 1;
get_invisible_open_lev(10003) -> 1;
get_invisible_open_lev(10150) -> 1;
get_invisible_open_lev(_)->undefined.

get_const_open_lev(10207) -> 10;
get_const_open_lev(_)->undefined.

get_exchange_item(10208) -> {10207, 3};
get_exchange_item(_)->undefined.

get_exchange_open_lev(10208) -> 20;
get_exchange_open_lev(_)->undefined.