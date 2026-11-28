%%----------------------------------------------------
%% 此文件由数据工具生成 ios_mark_data.xml
%% 配置数据
%%----------------------------------------------------
-module(ios_mark_data).
-export([
	get_const/1,
	get_quest/1,
	get_quest_list/0
]).
-include("common.hrl").
-include("ios_mark.hrl").
-include("gain.hrl").
-include("quest.hrl").


get_const(_)->undefined.

get_quest(1) -> 
	#ios_mark_data{
		id = 1
		,quest_type = 9
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 30, param = [{open_day,1}]}]
	};
get_quest(2) -> 
	#ios_mark_data{
		id = 2
		,quest_type = 9
		,progress = [#quest_progress{label = evt_skin, target = 0, target_val = 1, param = []}]
	};
get_quest(3) -> 
	#ios_mark_data{
		id = 3
		,quest_type = 9
		,progress = [#quest_progress{label = evt_arena_elite_rank, target = 0, target_val = 22, param = []}]
	};
get_quest(4) -> 
	#ios_mark_data{
		id = 4
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,9}]}]
	};
get_quest(5) -> 
	#ios_mark_data{
		id = 5
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,10}]}]
	};
get_quest(6) -> 
	#ios_mark_data{
		id = 6
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,11}]}]
	};
get_quest(7) -> 
	#ios_mark_data{
		id = 7
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,12}]}]
	};
get_quest(8) -> 
	#ios_mark_data{
		id = 8
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,13}]}]
	};
get_quest(9) -> 
	#ios_mark_data{
		id = 9
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 500000, param = []}]
	};
get_quest(10) -> 
	#ios_mark_data{
		id = 10
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 1000000, param = []}]
	};
get_quest(11) -> 
	#ios_mark_data{
		id = 11
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 2000000, param = []}]
	};
get_quest(12) -> 
	#ios_mark_data{
		id = 12
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 4000000, param = []}]
	};
get_quest(13) -> 
	#ios_mark_data{
		id = 13
		,quest_type = 9
		,progress = [#quest_progress{label = evt_recruit, target = 1001, target_val = 3, param = [{one_bind_star,5}]}]
	};
get_quest(14) -> 
	#ios_mark_data{
		id = 14
		,quest_type = 9
		,progress = [#quest_progress{label = evt_elite_recruit_info, target = 0, target_val = 3, param = [{one_bind_star,5}]}]
	};
get_quest(15) -> 
	#ios_mark_data{
		id = 15
		,quest_type = 9
		,progress = [#quest_progress{label = evt_login_days_reward, target = 8, target_val = 1, param = []}]
	};
get_quest(_)->undefined.

get_quest_list()->[	#ios_mark_data{
		id = 15
		,quest_type = 9
		,progress = [#quest_progress{label = evt_login_days_reward, target = 8, target_val = 1, param = []}]
	}, 	#ios_mark_data{
		id = 14
		,quest_type = 9
		,progress = [#quest_progress{label = evt_elite_recruit_info, target = 0, target_val = 3, param = [{one_bind_star,5}]}]
	}, 	#ios_mark_data{
		id = 13
		,quest_type = 9
		,progress = [#quest_progress{label = evt_recruit, target = 1001, target_val = 3, param = [{one_bind_star,5}]}]
	}, 	#ios_mark_data{
		id = 12
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 4000000, param = []}]
	}, 	#ios_mark_data{
		id = 11
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 2000000, param = []}]
	}, 	#ios_mark_data{
		id = 10
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 1000000, param = []}]
	}, 	#ios_mark_data{
		id = 9
		,quest_type = 9
		,progress = [#quest_progress{label = evt_power, target = 0, target_val = 500000, param = []}]
	}, 	#ios_mark_data{
		id = 8
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,13}]}]
	}, 	#ios_mark_data{
		id = 7
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,12}]}]
	}, 	#ios_mark_data{
		id = 6
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,11}]}]
	}, 	#ios_mark_data{
		id = 5
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,10}]}]
	}, 	#ios_mark_data{
		id = 4
		,quest_type = 9
		,progress = [#quest_progress{label = evt_partner, target = 0, target_val = 1, param = [{bind_star,9}]}]
	}, 	#ios_mark_data{
		id = 3
		,quest_type = 9
		,progress = [#quest_progress{label = evt_arena_elite_rank, target = 0, target_val = 22, param = []}]
	}, 	#ios_mark_data{
		id = 2
		,quest_type = 9
		,progress = [#quest_progress{label = evt_skin, target = 0, target_val = 1, param = []}]
	}, 	#ios_mark_data{
		id = 1
		,quest_type = 9
		,progress = [#quest_progress{label = evt_levup, target = 0, target_val = 30, param = [{open_day,1}]}]
	}].