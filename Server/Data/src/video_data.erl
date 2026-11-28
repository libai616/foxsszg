%%----------------------------------------------------
%% 此文件由数据工具生成 video_data.xml
%% 录像馆配置数据
%%----------------------------------------------------
-module(video_data).
-export([
	get_const/1
]).
-include("common.hrl").

get_const(likes_limit) -> 3; %% ?T("每天点赞上限")
get_const(likes_reward) -> [{1,30000}]; %% ?T("点赞奖励")
get_const(self_video_limit) -> 30; %% ?T("个人录像上限")
get_const(self_collection_limit) -> 30; %% ?T("个人收藏上限")
get_const(area_video_condition) -> 500; %% ?T("竞技场录像录入条件（其中方满足前x名，包含x）")
get_const(public_round_condition) -> 6; %% ?T("所有录像满足录入的回合数条件")
get_const(lev_interval_uplimit) -> 5; %% ?T("竞技场录像筛选中区间的浮动值（上）")
get_const(lev_interval_lowlimit) -> 5; %% ?T("竞技场录像筛选中区间的浮动值（下）")
get_const(hot_round_condition) -> 8; %% ?T("所有录像满足录入的回合数条件")
get_const(video_base_weight) -> 100; %% ?T("录像基础权重——热门录像")
get_const(play_weight_condition) -> 100; %% ?T("播放数加成权重条件（需要播放超过x次）——热门录像")
get_const(play_weight_increase) -> 80; %% ?T("播放数加成权重值——热门录像")
get_const(battlenum_weight_condition) -> 10; %% ?T("战力相差范围在x%内——热门录像")
get_const(battlenum_weight_increase) -> 80; %% ?T("战力相近加成权重值——热门录像")
get_const(elite_lev_float_section) -> {10,10}; %% ?T("精英段位赛录像筛选的玩家等级上下浮动区间")
get_const(elite_battlenum_conditon) -> 70; %% ?T("段位精英赛战力差条件（单位：千分比）")
get_const(elitelev_conditon) -> 1; %% ?T("段位精英赛录像筛选段位等级条件，达到该等级则满足")
get_const(fresh_hero_id) -> 20512; %% ?T("新英雄ID")
get_const(nh_video_base_weight) -> 100; %% ?T("录像基础权重——新英雄集锦")
get_const(nh_play_weight_condition) -> 100; %% ?T("播放数加成权重条件（需要播放超过x次）——新英雄集锦")
get_const(nh_play_weight_increase) -> 80; %% ?T("播放数加成权重值——新英雄集锦")
get_const(nh_battlenum_weight_condition) -> 100; %% ?T("战力相差范围在x%内——新英雄集锦")
get_const(nh_battlenum_weight_increase) -> 0; %% ?T("战力相近加成权重值——新英雄集锦")
get_const(nh_hot_round_condition) -> 1; %% ?T("所有录像满足录入的回合数条件——新英雄集锦")
get_const(hero_add_weight) -> 200; %% ?T("胜利方拥有英雄ID则加成权重——热门录像")
get_const(hero_add_weight_condition) -> [10510,10512,30508]; %% ?T("满足加成的英雄ID——热门录像")
get_const(open_time) -> 7; %% ?T("只在开服7天内走该权重加成规则——热门录像")
get_const(_)->undefined.