%%----------------------------------------------------
%% 此文件由数据工具生成 partner_field_data.xml
%% 伙伴装备配置数据
%%----------------------------------------------------
-module(partner_field_data).
-export([
	get_constant/1,
	get_pos/1,
	get_lev_add_attr/1,
	get_lev_expend/1
]).
-include("partner.hrl").
-include("common.hrl").
-include("attr.hrl").

get_constant(open_level) -> 30160;
get_constant(_)->undefined.

get_pos(1) -> {atk, 84, 1, val_not_exist};
get_pos(2) -> {hp_max, 420, 40, [{2,100000}]};
get_pos(3) -> {def, 63, 50, [{2,200000}]};
get_pos(4) -> {atk, 84, 60, [{2,300000}]};
get_pos(5) -> {hp_max, 420, 70, [{2,400000}]};
get_pos(6) -> {def, 63, 80, [{2,500000}]};
get_pos(_Info)-> ?ERR("get_pos_data_not_exist===>~w", [_Info]), undefined.

get_lev_add_attr(1) -> 0;
get_lev_add_attr(2) -> 20;
get_lev_add_attr(3) -> 40;
get_lev_add_attr(4) -> 60;
get_lev_add_attr(5) -> 80;
get_lev_add_attr(6) -> 100;
get_lev_add_attr(7) -> 120;
get_lev_add_attr(8) -> 140;
get_lev_add_attr(9) -> 160;
get_lev_add_attr(10) -> 180;
get_lev_add_attr(11) -> 200;
get_lev_add_attr(12) -> 220;
get_lev_add_attr(13) -> 240;
get_lev_add_attr(14) -> 260;
get_lev_add_attr(15) -> 280;
get_lev_add_attr(16) -> 300;
get_lev_add_attr(17) -> 320;
get_lev_add_attr(18) -> 340;
get_lev_add_attr(19) -> 360;
get_lev_add_attr(20) -> 380;
get_lev_add_attr(21) -> 400;
get_lev_add_attr(_Info)-> ?ERR("get_lev_add_attr_data_not_exist===>~w", [_Info]), undefined.

get_lev_expend(1) -> [{10120,1},{2,10000}];
get_lev_expend(2) -> [{10120,2},{2,20000}];
get_lev_expend(3) -> [{10120,3},{2,30000}];
get_lev_expend(4) -> [{10120,4},{2,40000}];
get_lev_expend(5) -> [{10120,5},{2,50000}];
get_lev_expend(6) -> [{10120,6},{2,60000}];
get_lev_expend(7) -> [{10120,7},{2,70000}];
get_lev_expend(8) -> [{10120,8},{2,80000}];
get_lev_expend(9) -> [{10120,9},{2,90000}];
get_lev_expend(10) -> [{10120,10},{2,100000}];
get_lev_expend(11) -> [{10120,11},{2,110000}];
get_lev_expend(12) -> [{10120,12},{2,120000}];
get_lev_expend(13) -> [{10120,13},{2,130000}];
get_lev_expend(14) -> [{10120,14},{2,140000}];
get_lev_expend(15) -> [{10120,15},{2,150000}];
get_lev_expend(16) -> [{10120,16},{2,160000}];
get_lev_expend(17) -> [{10120,17},{2,170000}];
get_lev_expend(18) -> [{10120,18},{2,180000}];
get_lev_expend(19) -> [{10120,19},{2,190000}];
get_lev_expend(20) -> [{10120,20},{2,200000}];
get_lev_expend(_Info)-> ?ERR("get_lev_expend_data_not_exist===>~w", [_Info]), undefined.