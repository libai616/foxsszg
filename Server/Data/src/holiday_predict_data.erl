%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_predict_data.xml
%% 配置数据
%%----------------------------------------------------
-module(holiday_predict_data).
-export([
	list/0,
	get_constant/1,
	get_rand_list1/1,
	get_rand_list2/1,
	get_item_must_no_count/1,
	get_award_by_id/1,
	get_expend/1
]).
-include("common.hrl").
-include("dial.hrl").

list()->[1, 2].

get_constant(num_1) -> 3;
get_constant(num_2) -> 3;
get_constant(must_num_1) -> 0;
get_constant(must_num_2) -> 40;
get_constant(refresh) -> [{37008,1}];
get_constant(item1) -> 37008;
get_constant(free_time1) -> 2;
get_constant(free_time2) -> 1;
get_constant(game_rule1) -> 1;
get_constant(game_rule2) -> 2;
get_constant(buy_time1) -> 3;
get_constant(buy_time2) -> 1;
get_constant(show_item1) -> [{29905,1},{14001,1},{10408,1},{10403,1},{200214,1},{200314,1}];
get_constant(show_item2) -> [{29962,1},{29906,1},{29905,1},{14001,1},{10408,1},{10403,1}];
get_constant(item_price) -> [{3,100}];
get_constant(_)->undefined.

get_rand_list1({2, 3}) ->   [{201, 1, 250, 100, 0}, {202, 1, 250, 1800, 0}, {203, 1, 250, 1800, 0}, {204, 1, 250, 1800, 0}, {205, 1, 250, 1500, 0}, {206, 1, 250, 1500, 0}, {207, 1, 250, 1500, 0}, {208, 105, 250, 2000, 0}];
get_rand_list1({2, 2}) ->   [{167, 1, 250, 15, 0}, {168, 1, 250, 15, 0}, {169, 1, 250, 15, 0}, {170, 1, 250, 25, 0}, {171, 1, 250, 25, 0}, {172, 1, 250, 25, 0}, {173, 1, 250, 25, 0}, {174, 1, 250, 15, 0}, {175, 1, 250, 15, 0}, {176, 1, 250, 25, 0}, {177, 1, 250, 15, 0}, {178, 1, 250, 15, 0}, {179, 1, 250, 25, 0}, {180, 1, 250, 15, 0}, {181, 1, 250, 15, 0}, {182, 1, 250, 15, 0}, {183, 1, 250, 25, 0}, {184, 1, 250, 15, 0}, {185, 1, 250, 15, 0}, {186, 1, 250, 15, 0}, {187, 1, 250, 15, 0}, {188, 1, 250, 15, 0}, {189, 1, 250, 10, 0}, {190, 1, 250, 790, 0}, {191, 1, 250, 1000, 0}, {192, 1, 250, 1000, 0}, {193, 1, 250, 1200, 0}, {194, 1, 250, 1000, 0}, {195, 1, 250, 1300, 0}, {196, 1, 250, 1300, 0}, {197, 1, 250, 500, 0}, {198, 1, 250, 500, 0}, {199, 1, 250, 500, 0}, {200, 1, 250, 500, 0}];
get_rand_list1({2, 1}) ->   [{138, 1, 250, 350, 0}, {139, 1, 250, 350, 0}, {140, 1, 250, 350, 0}, {141, 1, 250, 350, 0}, {142, 1, 250, 350, 0}, {143, 1, 250, 350, 0}, {144, 1, 250, 350, 0}, {145, 1, 250, 350, 0}, {146, 1, 250, 350, 0}, {147, 1, 250, 120, 0}, {148, 1, 250, 120, 0}, {149, 1, 250, 120, 0}, {150, 1, 250, 120, 0}, {151, 1, 250, 120, 0}, {152, 1, 250, 120, 0}, {153, 1, 250, 120, 0}, {154, 1, 250, 120, 0}, {155, 1, 250, 50, 0}, {156, 1, 250, 100, 0}, {157, 1, 250, 100, 0}, {158, 1, 250, 100, 0}, {159, 1, 250, 50, 0}, {160, 1, 250, 50, 0}, {161, 1, 250, 100, 0}, {162, 1, 250, 50, 0}, {163, 1, 250, 100, 0}, {164, 1, 250, 50, 0}, {165, 1, 250, 40, 0}, {166, 1, 250, 100, 0}];
get_rand_list1({1, 3}) ->   [{128, 1, 250, 1000, 0}, {129, 1, 250, 1000, 0}, {130, 1, 250, 1000, 0}, {131, 1, 250, 1000, 0}, {132, 1, 250, 1000, 0}, {133, 1, 250, 1000, 0}, {134, 1, 250, 1000, 0}, {135, 1, 250, 1000, 0}, {136, 1, 250, 1000, 0}, {137, 1, 250, 1000, 0}];
get_rand_list1({1, 2}) ->   [{110, 1, 250, 1200, 0}, {111, 1, 250, 1200, 0}, {112, 1, 250, 1600, 0}, {113, 1, 250, 800, 0}, {114, 1, 250, 800, 0}, {115, 1, 250, 800, 0}, {116, 1, 250, 800, 0}, {117, 1, 250, 600, 0}, {118, 1, 250, 100, 0}, {119, 1, 250, 100, 0}, {120, 1, 250, 100, 0}, {121, 1, 250, 100, 0}, {122, 1, 250, 300, 0}, {123, 1, 250, 300, 0}, {124, 1, 250, 300, 0}, {125, 1, 250, 300, 0}, {126, 1, 250, 300, 0}, {127, 1, 250, 300, 0}];
get_rand_list1({1, 1}) ->   [{101, 1, 250, 1800, 0}, {102, 1, 250, 500, 0}, {103, 1, 250, 2800, 0}, {104, 1, 250, 2800, 0}, {105, 1, 250, 200, 50}, {106, 1, 250, 700, 0}, {107, 1, 250, 400, 0}, {108, 1, 250, 400, 0}, {109, 1, 250, 400, 0}];
get_rand_list1(_)->[].

get_rand_list2({2, 3}) ->   [{201, 1, 250, 0, 0}, {202, 1, 250, 1800, 0}, {203, 1, 250, 1800, 0}, {204, 1, 250, 1800, 0}, {205, 1, 250, 1500, 0}, {206, 1, 250, 1500, 0}, {207, 1, 250, 1500, 0}, {208, 105, 250, 2000, 0}];
get_rand_list2({2, 2}) ->   [{167, 1, 250, 100, 0}, {168, 1, 250, 100, 0}, {169, 1, 250, 100, 0}, {170, 1, 250, 100, 0}, {171, 1, 250, 100, 0}, {172, 1, 250, 100, 0}, {173, 1, 250, 100, 0}, {174, 1, 250, 100, 0}, {175, 1, 250, 100, 0}, {176, 1, 250, 100, 0}, {177, 1, 250, 100, 0}, {178, 1, 250, 100, 0}, {179, 1, 250, 100, 0}, {180, 1, 250, 100, 0}, {181, 1, 250, 100, 0}, {182, 1, 250, 100, 0}, {183, 1, 250, 100, 0}, {184, 1, 250, 100, 0}, {185, 1, 250, 100, 0}, {186, 1, 250, 100, 0}, {187, 1, 250, 100, 0}, {188, 1, 250, 100, 0}, {189, 1, 250, 100, 0}, {190, 1, 250, 0, 0}, {191, 1, 250, 0, 0}, {192, 1, 250, 0, 0}, {193, 1, 250, 0, 0}, {194, 1, 250, 0, 0}, {195, 1, 250, 0, 0}, {196, 1, 250, 0, 0}, {197, 1, 250, 0, 0}, {198, 1, 250, 0, 0}, {199, 1, 250, 0, 0}, {200, 1, 250, 0, 0}];
get_rand_list2({2, 1}) ->   [{138, 1, 250, 100, 0}, {139, 1, 250, 100, 0}, {140, 1, 250, 100, 0}, {141, 1, 250, 100, 0}, {142, 1, 250, 100, 0}, {143, 1, 250, 100, 0}, {144, 1, 250, 100, 0}, {145, 1, 250, 100, 0}, {146, 1, 250, 100, 0}, {147, 1, 250, 100, 0}, {148, 1, 250, 100, 0}, {149, 1, 250, 100, 0}, {150, 1, 250, 100, 0}, {151, 1, 250, 100, 0}, {152, 1, 250, 100, 0}, {153, 1, 250, 100, 0}, {154, 1, 250, 100, 0}, {155, 1, 250, 100, 0}, {156, 1, 250, 100, 0}, {157, 1, 250, 100, 0}, {158, 1, 250, 100, 0}, {159, 1, 250, 100, 0}, {160, 1, 250, 100, 0}, {161, 1, 250, 100, 0}, {162, 1, 250, 100, 0}, {163, 1, 250, 100, 0}, {164, 1, 250, 100, 0}, {165, 1, 250, 100, 0}, {166, 1, 250, 100, 0}];
get_rand_list2({1, 3}) ->   [{128, 1, 250, 0, 0}, {129, 1, 250, 0, 0}, {130, 1, 250, 0, 0}, {131, 1, 250, 0, 0}, {132, 1, 250, 0, 0}, {133, 1, 250, 0, 0}, {134, 1, 250, 0, 0}, {135, 1, 250, 0, 0}, {136, 1, 250, 0, 0}, {137, 1, 250, 0, 0}];
get_rand_list2({1, 2}) ->   [{110, 1, 250, 0, 0}, {111, 1, 250, 0, 0}, {112, 1, 250, 0, 0}, {113, 1, 250, 0, 0}, {114, 1, 250, 0, 0}, {115, 1, 250, 0, 0}, {116, 1, 250, 0, 0}, {117, 1, 250, 0, 0}, {118, 1, 250, 0, 0}, {119, 1, 250, 0, 0}, {120, 1, 250, 0, 0}, {121, 1, 250, 0, 0}, {122, 1, 250, 0, 0}, {123, 1, 250, 0, 0}, {124, 1, 250, 0, 0}, {125, 1, 250, 0, 0}, {126, 1, 250, 0, 0}, {127, 1, 250, 0, 0}];
get_rand_list2({1, 1}) ->   [{101, 1, 250, 0, 0}, {102, 1, 250, 0, 0}, {103, 1, 250, 0, 0}, {104, 1, 250, 0, 0}, {105, 1, 250, 0, 50}, {106, 1, 250, 0, 0}, {107, 1, 250, 0, 0}, {108, 1, 250, 0, 0}, {109, 1, 250, 0, 0}];
get_rand_list2(_)->[].

get_item_must_no_count({1, 101}) -> 0;
get_item_must_no_count({1, 102}) -> 0;
get_item_must_no_count({1, 103}) -> 0;
get_item_must_no_count({1, 104}) -> 0;
get_item_must_no_count({1, 105}) -> 50;
get_item_must_no_count({1, 106}) -> 0;
get_item_must_no_count({1, 107}) -> 0;
get_item_must_no_count({1, 108}) -> 0;
get_item_must_no_count({1, 109}) -> 0;
get_item_must_no_count({1, 110}) -> 0;
get_item_must_no_count({1, 111}) -> 0;
get_item_must_no_count({1, 112}) -> 0;
get_item_must_no_count({1, 113}) -> 0;
get_item_must_no_count({1, 114}) -> 0;
get_item_must_no_count({1, 115}) -> 0;
get_item_must_no_count({1, 116}) -> 0;
get_item_must_no_count({1, 117}) -> 0;
get_item_must_no_count({1, 118}) -> 0;
get_item_must_no_count({1, 119}) -> 0;
get_item_must_no_count({1, 120}) -> 0;
get_item_must_no_count({1, 121}) -> 0;
get_item_must_no_count({1, 122}) -> 0;
get_item_must_no_count({1, 123}) -> 0;
get_item_must_no_count({1, 124}) -> 0;
get_item_must_no_count({1, 125}) -> 0;
get_item_must_no_count({1, 126}) -> 0;
get_item_must_no_count({1, 127}) -> 0;
get_item_must_no_count({1, 128}) -> 0;
get_item_must_no_count({1, 129}) -> 0;
get_item_must_no_count({1, 130}) -> 0;
get_item_must_no_count({1, 131}) -> 0;
get_item_must_no_count({1, 132}) -> 0;
get_item_must_no_count({1, 133}) -> 0;
get_item_must_no_count({1, 134}) -> 0;
get_item_must_no_count({1, 135}) -> 0;
get_item_must_no_count({1, 136}) -> 0;
get_item_must_no_count({1, 137}) -> 0;
get_item_must_no_count({2, 138}) -> 0;
get_item_must_no_count({2, 139}) -> 0;
get_item_must_no_count({2, 140}) -> 0;
get_item_must_no_count({2, 141}) -> 0;
get_item_must_no_count({2, 142}) -> 0;
get_item_must_no_count({2, 143}) -> 0;
get_item_must_no_count({2, 144}) -> 0;
get_item_must_no_count({2, 145}) -> 0;
get_item_must_no_count({2, 146}) -> 0;
get_item_must_no_count({2, 147}) -> 0;
get_item_must_no_count({2, 148}) -> 0;
get_item_must_no_count({2, 149}) -> 0;
get_item_must_no_count({2, 150}) -> 0;
get_item_must_no_count({2, 151}) -> 0;
get_item_must_no_count({2, 152}) -> 0;
get_item_must_no_count({2, 153}) -> 0;
get_item_must_no_count({2, 154}) -> 0;
get_item_must_no_count({2, 155}) -> 0;
get_item_must_no_count({2, 156}) -> 0;
get_item_must_no_count({2, 157}) -> 0;
get_item_must_no_count({2, 158}) -> 0;
get_item_must_no_count({2, 159}) -> 0;
get_item_must_no_count({2, 160}) -> 0;
get_item_must_no_count({2, 161}) -> 0;
get_item_must_no_count({2, 162}) -> 0;
get_item_must_no_count({2, 163}) -> 0;
get_item_must_no_count({2, 164}) -> 0;
get_item_must_no_count({2, 165}) -> 0;
get_item_must_no_count({2, 166}) -> 0;
get_item_must_no_count({2, 167}) -> 0;
get_item_must_no_count({2, 168}) -> 0;
get_item_must_no_count({2, 169}) -> 0;
get_item_must_no_count({2, 170}) -> 0;
get_item_must_no_count({2, 171}) -> 0;
get_item_must_no_count({2, 172}) -> 0;
get_item_must_no_count({2, 173}) -> 0;
get_item_must_no_count({2, 174}) -> 0;
get_item_must_no_count({2, 175}) -> 0;
get_item_must_no_count({2, 176}) -> 0;
get_item_must_no_count({2, 177}) -> 0;
get_item_must_no_count({2, 178}) -> 0;
get_item_must_no_count({2, 179}) -> 0;
get_item_must_no_count({2, 180}) -> 0;
get_item_must_no_count({2, 181}) -> 0;
get_item_must_no_count({2, 182}) -> 0;
get_item_must_no_count({2, 183}) -> 0;
get_item_must_no_count({2, 184}) -> 0;
get_item_must_no_count({2, 185}) -> 0;
get_item_must_no_count({2, 186}) -> 0;
get_item_must_no_count({2, 187}) -> 0;
get_item_must_no_count({2, 188}) -> 0;
get_item_must_no_count({2, 189}) -> 0;
get_item_must_no_count({2, 190}) -> 0;
get_item_must_no_count({2, 191}) -> 0;
get_item_must_no_count({2, 192}) -> 0;
get_item_must_no_count({2, 193}) -> 0;
get_item_must_no_count({2, 194}) -> 0;
get_item_must_no_count({2, 195}) -> 0;
get_item_must_no_count({2, 196}) -> 0;
get_item_must_no_count({2, 197}) -> 0;
get_item_must_no_count({2, 198}) -> 0;
get_item_must_no_count({2, 199}) -> 0;
get_item_must_no_count({2, 200}) -> 0;
get_item_must_no_count({2, 201}) -> 0;
get_item_must_no_count({2, 202}) -> 0;
get_item_must_no_count({2, 203}) -> 0;
get_item_must_no_count({2, 204}) -> 0;
get_item_must_no_count({2, 205}) -> 0;
get_item_must_no_count({2, 206}) -> 0;
get_item_must_no_count({2, 207}) -> 0;
get_item_must_no_count({2, 208}) -> 0;
get_item_must_no_count(_Info)-> ?ERR("get_item_must_no_count_data_not_exist===>~w", [_Info]), undefined.

get_award_by_id(101) -> {14001, 1, 1};
get_award_by_id(102) -> {14001, 2, 1};
get_award_by_id(103) -> {10408, 8, 1};
get_award_by_id(104) -> {10403, 8, 1};
get_award_by_id(105) -> {29905, 50, 1};
get_award_by_id(106) -> {29905, 25, 1};
get_award_by_id(107) -> {29105, 25, 1};
get_award_by_id(108) -> {29205, 25, 1};
get_award_by_id(109) -> {29305, 25, 1};
get_award_by_id(110) -> {14002, 20, 1};
get_award_by_id(111) -> {10450, 500, 1};
get_award_by_id(112) -> {10450, 800, 1};
get_award_by_id(113) -> {10450, 1000, 1};
get_award_by_id(114) -> {17005, 50, 1};
get_award_by_id(115) -> {10408, 5, 1};
get_award_by_id(116) -> {10403, 5, 1};
get_award_by_id(117) -> {29905, 20, 1};
get_award_by_id(118) -> {200313, 1, 1};
get_award_by_id(119) -> {200314, 1, 1};
get_award_by_id(120) -> {200213, 1, 1};
get_award_by_id(121) -> {200214, 1, 1};
get_award_by_id(122) -> {200206, 1, 0};
get_award_by_id(123) -> {200207, 1, 0};
get_award_by_id(124) -> {200113, 1, 0};
get_award_by_id(125) -> {200312, 1, 0};
get_award_by_id(126) -> {200307, 1, 0};
get_award_by_id(127) -> {200308, 1, 0};
get_award_by_id(128) -> {10408, 1, 0};
get_award_by_id(129) -> {10403, 1, 0};
get_award_by_id(130) -> {37001, 5, 0};
get_award_by_id(131) -> {10002, 6, 0};
get_award_by_id(132) -> {10450, 200, 0};
get_award_by_id(133) -> {72001, 15, 0};
get_award_by_id(134) -> {17005, 10, 0};
get_award_by_id(135) -> {10001, 200, 0};
get_award_by_id(136) -> {10103, 10, 0};
get_award_by_id(137) -> {10, 500, 0};
get_award_by_id(138) -> {24900, 50, 1};
get_award_by_id(139) -> {24902, 50, 1};
get_award_by_id(140) -> {24903, 50, 1};
get_award_by_id(141) -> {25900, 50, 1};
get_award_by_id(142) -> {25903, 50, 1};
get_award_by_id(143) -> {25904, 50, 1};
get_award_by_id(144) -> {26900, 50, 1};
get_award_by_id(145) -> {26903, 50, 1};
get_award_by_id(146) -> {26905, 50, 1};
get_award_by_id(147) -> {24901, 50, 1};
get_award_by_id(148) -> {24904, 50, 1};
get_award_by_id(149) -> {24910, 50, 1};
get_award_by_id(150) -> {25906, 50, 1};
get_award_by_id(151) -> {25907, 50, 1};
get_award_by_id(152) -> {26901, 50, 1};
get_award_by_id(153) -> {26906, 50, 1};
get_award_by_id(154) -> {26907, 50, 1};
get_award_by_id(155) -> {27901, 50, 1};
get_award_by_id(156) -> {27902, 50, 1};
get_award_by_id(157) -> {27903, 50, 1};
get_award_by_id(158) -> {27905, 50, 1};
get_award_by_id(159) -> {27906, 50, 1};
get_award_by_id(160) -> {27907, 50, 1};
get_award_by_id(161) -> {28901, 50, 1};
get_award_by_id(162) -> {28903, 50, 1};
get_award_by_id(163) -> {28904, 50, 1};
get_award_by_id(164) -> {28906, 50, 1};
get_award_by_id(165) -> {28907, 50, 1};
get_award_by_id(166) -> {29906, 50, 1};
get_award_by_id(167) -> {24900, 50, 1};
get_award_by_id(168) -> {24902, 50, 1};
get_award_by_id(169) -> {24903, 50, 1};
get_award_by_id(170) -> {24905, 50, 1};
get_award_by_id(171) -> {24906, 50, 1};
get_award_by_id(172) -> {24907, 50, 1};
get_award_by_id(173) -> {24908, 50, 1};
get_award_by_id(174) -> {25900, 50, 1};
get_award_by_id(175) -> {25901, 50, 1};
get_award_by_id(176) -> {25902, 50, 1};
get_award_by_id(177) -> {25903, 50, 1};
get_award_by_id(178) -> {25904, 50, 1};
get_award_by_id(179) -> {25905, 50, 1};
get_award_by_id(180) -> {26900, 50, 1};
get_award_by_id(181) -> {26902, 50, 1};
get_award_by_id(182) -> {26903, 50, 1};
get_award_by_id(183) -> {26904, 50, 1};
get_award_by_id(184) -> {26905, 50, 1};
get_award_by_id(185) -> {27900, 50, 1};
get_award_by_id(186) -> {27904, 50, 1};
get_award_by_id(187) -> {28900, 50, 1};
get_award_by_id(188) -> {28902, 50, 1};
get_award_by_id(189) -> {29906, 50, 1};
get_award_by_id(190) -> {14001, 1, 1};
get_award_by_id(191) -> {37002, 2, 0};
get_award_by_id(192) -> {10450, 1000, 0};
get_award_by_id(193) -> {72001, 50, 0};
get_award_by_id(194) -> {17009, 50, 0};
get_award_by_id(195) -> {10408, 6, 0};
get_award_by_id(196) -> {10403, 6, 0};
get_award_by_id(197) -> {200313, 1, 1};
get_award_by_id(198) -> {200314, 1, 1};
get_award_by_id(199) -> {200213, 1, 1};
get_award_by_id(200) -> {200214, 1, 1};
get_award_by_id(201) -> {29905, 50, 1};
get_award_by_id(202) -> {10408, 2, 0};
get_award_by_id(203) -> {10403, 2, 0};
get_award_by_id(204) -> {10450, 300, 0};
get_award_by_id(205) -> {10, 500, 0};
get_award_by_id(206) -> {29, 3, 0};
get_award_by_id(207) -> {10001, 500, 0};
get_award_by_id(208) -> {28, 50, 0};
get_award_by_id(_Info)-> ?ERR("get_award_by_id_data_not_exist===>~w", [_Info]), undefined.

get_expend(1) -> {[{37008,20}], [{3,2000}]};
get_expend(2) -> {[{37008,60}], [{3,6000}]};
get_expend(_Info)-> ?ERR("get_expend_data_not_exist===>~w", [_Info]), undefined.