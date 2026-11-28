%%----------------------------------------------------
%% 此文件由数据工具生成 holiday_make_data.xml
%% 材料制作活动
%%----------------------------------------------------
-module(holiday_make_data).
-export([
	get_const/1,
	make/1,
	reward_group/1,
	reward/1,
	lev_list/1,
	lev_exp/1,
	lev_reward/1,
	unit_reward/1,
	combat_num/1,
	buy_limit/1,
	get_unit/1
]).
-include("common.hrl").


get_const(_)->undefined.

make({13004, 1001}) -> {1, 10, [{80211,20}], 100};
make({13004, 1002}) -> {1, 10, [{80211,20},{80210,45}], 150};
make({13004, 1003}) -> {2, 10, [{80211,20},{80210,45},{80209,30}], 150};
make({13004, 1004}) -> {3, 10, [{1,88888},{80211,20},{80209,40}], 200};
make({13004, 1005}) -> {5, 4, [{10401,1},{80211,20},{80209,40}], 500};
make({13004, 1006}) -> {7, 1, [{10403,1},{80211,20},{80209,40}], 1000};
make({13004, 1007}) -> {8, 999, [{80211,45},{80210,45},{80209,45}], 100};
make(_Info)-> ?ERR("make_data_not_exist===>~w", [_Info]), undefined.

reward_group({13004, OpenDay}) when OpenDay >= 8 andalso OpenDay =< 9999 -> 10001;
reward_group(_Info)-> ?ERR("reward_group_data_not_exist===>~w", [_Info]), undefined.

reward({10001, 1001}) -> [{80202,1}];
reward({10001, 1002}) -> [{80203,1}];
reward({10001, 1003}) -> [{80204,1}];
reward({10001, 1004}) -> [{80205,1}];
reward({10001, 1005}) -> [{80206,1}];
reward({10001, 1006}) -> [{80207,1}];
reward({10001, 1007}) -> [{80208,1}];
reward(_Info)-> ?ERR("reward_data_not_exist===>~w", [_Info]), undefined.

lev_list(13004) ->   [{1001, 1}, {1002, 1}, {1003, 2}, {1004, 3}, {1005, 5}, {1006, 7}, {1007, 8}];
lev_list(_)->[].

lev_exp({13004, 1}) -> 0;
lev_exp({13004, 2}) -> 1000;
lev_exp({13004, 3}) -> 2000;
lev_exp({13004, 4}) -> 3000;
lev_exp({13004, 5}) -> 4000;
lev_exp({13004, 6}) -> 5000;
lev_exp({13004, 7}) -> 6000;
lev_exp({13004, 8}) -> 8000;
lev_exp(_Info)-> ?ERR("lev_exp_data_not_exist===>~w", [_Info]), undefined.

lev_reward({13004, 1}) -> [{25900,5},{3,50}];
lev_reward({13004, 2}) -> [{25900,5},{3,50}];
lev_reward({13004, 3}) -> [{25900,5},{3,50}];
lev_reward({13004, 4}) -> [{25900,5},{3,50}];
lev_reward({13004, 5}) -> [{25900,5},{3,50}];
lev_reward({13004, 6}) -> [{25900,5},{3,50}];
lev_reward({13004, 7}) -> [{25900,10},{3,100}];
lev_reward({13004, 8}) -> [{25900,10},{3,200}];
lev_reward(_Info)-> ?ERR("lev_reward_data_not_exist===>~w", [_Info]), undefined.

unit_reward(13004) -> {[{80209,30},{80210,30},{80211,30}], []};
unit_reward(_Info)-> ?ERR("unit_reward_data_not_exist===>~w", [_Info]), undefined.

combat_num(13004) -> 3;
combat_num(_Info)-> ?ERR("combat_num_data_not_exist===>~w", [_Info]), undefined.

buy_limit(13004) -> {2, [{3,50}]};
buy_limit(_Info)-> ?ERR("buy_limit_data_not_exist===>~w", [_Info]), undefined.

get_unit({13004, Power}) when Power >= 1 andalso Power =< 3425 -> {89000, 3425};
get_unit({13004, Power}) when Power >= 3426 andalso Power =< 3670 -> {89001, 3670};
get_unit({13004, Power}) when Power >= 3671 andalso Power =< 3925 -> {89002, 3925};
get_unit({13004, Power}) when Power >= 3926 andalso Power =< 4185 -> {89003, 4185};
get_unit({13004, Power}) when Power >= 4186 andalso Power =< 4445 -> {89004, 4445};
get_unit({13004, Power}) when Power >= 4446 andalso Power =< 4740 -> {89005, 4740};
get_unit({13004, Power}) when Power >= 4741 andalso Power =< 4990 -> {89006, 4990};
get_unit({13004, Power}) when Power >= 4991 andalso Power =< 5245 -> {89007, 5245};
get_unit({13004, Power}) when Power >= 5246 andalso Power =< 5505 -> {89008, 5505};
get_unit({13004, Power}) when Power >= 5506 andalso Power =< 5760 -> {89009, 5760};
get_unit({13004, Power}) when Power >= 5761 andalso Power =< 6220 -> {89010, 6220};
get_unit({13004, Power}) when Power >= 6221 andalso Power =< 6720 -> {89011, 6720};
get_unit({13004, Power}) when Power >= 6721 andalso Power =< 7185 -> {89012, 7185};
get_unit({13004, Power}) when Power >= 7186 andalso Power =< 7715 -> {89013, 7715};
get_unit({13004, Power}) when Power >= 7716 andalso Power =< 8245 -> {89014, 8245};
get_unit({13004, Power}) when Power >= 8246 andalso Power =< 8820 -> {89015, 8820};
get_unit({13004, Power}) when Power >= 8821 andalso Power =< 9360 -> {89016, 9360};
get_unit({13004, Power}) when Power >= 9361 andalso Power =< 9960 -> {89017, 9960};
get_unit({13004, Power}) when Power >= 9961 andalso Power =< 10565 -> {89018, 10565};
get_unit({13004, Power}) when Power >= 10566 andalso Power =< 11185 -> {89019, 11185};
get_unit({13004, Power}) when Power >= 11186 andalso Power =< 13635 -> {89020, 13635};
get_unit({13004, Power}) when Power >= 13636 andalso Power =< 14360 -> {89021, 14360};
get_unit({13004, Power}) when Power >= 14361 andalso Power =< 15055 -> {89022, 15055};
get_unit({13004, Power}) when Power >= 15056 andalso Power =< 15790 -> {89023, 15790};
get_unit({13004, Power}) when Power >= 15791 andalso Power =< 16520 -> {89024, 16520};
get_unit({13004, Power}) when Power >= 16521 andalso Power =< 17325 -> {89025, 17325};
get_unit({13004, Power}) when Power >= 17326 andalso Power =< 18090 -> {89026, 18090};
get_unit({13004, Power}) when Power >= 18091 andalso Power =< 18900 -> {89027, 18900};
get_unit({13004, Power}) when Power >= 18901 andalso Power =< 19730 -> {89028, 19730};
get_unit({13004, Power}) when Power >= 19731 andalso Power =< 20550 -> {89029, 20550};
get_unit({13004, Power}) when Power >= 20551 andalso Power =< 23830 -> {89030, 23830};
get_unit({13004, Power}) when Power >= 23831 andalso Power =< 24280 -> {89031, 24280};
get_unit({13004, Power}) when Power >= 24281 andalso Power =< 24760 -> {89032, 24760};
get_unit({13004, Power}) when Power >= 24761 andalso Power =< 25235 -> {89033, 25235};
get_unit({13004, Power}) when Power >= 25236 andalso Power =< 25695 -> {89034, 25695};
get_unit({13004, Power}) when Power >= 25696 andalso Power =< 26165 -> {89035, 26165};
get_unit({13004, Power}) when Power >= 26166 andalso Power =< 26615 -> {89036, 26615};
get_unit({13004, Power}) when Power >= 26616 andalso Power =< 27070 -> {89037, 27070};
get_unit({13004, Power}) when Power >= 27071 andalso Power =< 27570 -> {89038, 27570};
get_unit({13004, Power}) when Power >= 27571 andalso Power =< 28020 -> {89039, 28020};
get_unit({13004, Power}) when Power >= 28021 andalso Power =< 33215 -> {89040, 33215};
get_unit({13004, Power}) when Power >= 33216 andalso Power =< 33730 -> {89041, 33730};
get_unit({13004, Power}) when Power >= 33731 andalso Power =< 34215 -> {89042, 34215};
get_unit({13004, Power}) when Power >= 34216 andalso Power =< 34720 -> {89043, 34720};
get_unit({13004, Power}) when Power >= 34721 andalso Power =< 35205 -> {89044, 35205};
get_unit({13004, Power}) when Power >= 35206 andalso Power =< 35700 -> {89045, 35700};
get_unit({13004, Power}) when Power >= 35701 andalso Power =< 36230 -> {89046, 36230};
get_unit({13004, Power}) when Power >= 36231 andalso Power =< 36725 -> {89047, 36725};
get_unit({13004, Power}) when Power >= 36726 andalso Power =< 37210 -> {89048, 37210};
get_unit({13004, Power}) when Power >= 37211 andalso Power =< 37705 -> {89049, 37705};
get_unit({13004, Power}) when Power >= 37706 andalso Power =< 41730 -> {89050, 41730};
get_unit({13004, Power}) when Power >= 41731 andalso Power =< 42260 -> {89051, 42260};
get_unit({13004, Power}) when Power >= 42261 andalso Power =< 42790 -> {89052, 42790};
get_unit({13004, Power}) when Power >= 42791 andalso Power =< 43320 -> {89053, 43320};
get_unit({13004, Power}) when Power >= 43321 andalso Power =< 43895 -> {89054, 43895};
get_unit({13004, Power}) when Power >= 43896 andalso Power =< 44420 -> {89055, 44420};
get_unit({13004, Power}) when Power >= 44421 andalso Power =< 44950 -> {89056, 44950};
get_unit({13004, Power}) when Power >= 44951 andalso Power =< 45480 -> {89057, 45480};
get_unit({13004, Power}) when Power >= 45481 andalso Power =< 46015 -> {89058, 46015};
get_unit({13004, Power}) when Power >= 46016 andalso Power =< 46585 -> {89059, 46585};
get_unit({13004, Power}) when Power >= 46586 andalso Power =< 52595 -> {89060, 52595};
get_unit({13004, Power}) when Power >= 52596 andalso Power =< 53170 -> {89061, 53170};
get_unit({13004, Power}) when Power >= 53171 andalso Power =< 53785 -> {89062, 53785};
get_unit({13004, Power}) when Power >= 53786 andalso Power =< 54360 -> {89063, 54360};
get_unit({13004, Power}) when Power >= 54361 andalso Power =< 54930 -> {89064, 54930};
get_unit({13004, Power}) when Power >= 54931 andalso Power =< 55505 -> {89065, 55505};
get_unit({13004, Power}) when Power >= 55506 andalso Power =< 56095 -> {89066, 56095};
get_unit({13004, Power}) when Power >= 56096 andalso Power =< 56705 -> {89067, 56705};
get_unit({13004, Power}) when Power >= 56706 andalso Power =< 57285 -> {89068, 57285};
get_unit({13004, Power}) when Power >= 57286 andalso Power =< 57870 -> {89069, 57870};
get_unit({13004, Power}) when Power >= 57871 andalso Power =< 58445 -> {89070, 58445};
get_unit({13004, Power}) when Power >= 58446 andalso Power =< 59010 -> {89071, 59010};
get_unit({13004, Power}) when Power >= 59011 andalso Power =< 59635 -> {89072, 59635};
get_unit({13004, Power}) when Power >= 59636 andalso Power =< 60210 -> {89073, 60210};
get_unit({13004, Power}) when Power >= 60211 andalso Power =< 60780 -> {89074, 60780};
get_unit({13004, Power}) when Power >= 60781 andalso Power =< 61355 -> {89075, 61355};
get_unit({13004, Power}) when Power >= 61356 andalso Power =< 61940 -> {89076, 61940};
get_unit({13004, Power}) when Power >= 61941 andalso Power =< 62550 -> {89077, 62550};
get_unit({13004, Power}) when Power >= 62551 andalso Power =< 63130 -> {89078, 63130};
get_unit({13004, Power}) when Power >= 63131 andalso Power =< 63715 -> {89079, 63715};
get_unit({13004, Power}) when Power >= 63716 andalso Power =< 70110 -> {89080, 70110};
get_unit({13004, Power}) when Power >= 70111 andalso Power =< 76335 -> {89081, 76335};
get_unit({13004, Power}) when Power >= 76336 andalso Power =< 76970 -> {89082, 76970};
get_unit({13004, Power}) when Power >= 76971 andalso Power =< 77590 -> {89083, 77590};
get_unit({13004, Power}) when Power >= 77591 andalso Power =< 78235 -> {89084, 78235};
get_unit({13004, Power}) when Power >= 78236 andalso Power =< 78895 -> {89085, 78895};
get_unit({13004, Power}) when Power >= 78896 andalso Power =< 79530 -> {89086, 79530};
get_unit({13004, Power}) when Power >= 79531 andalso Power =< 80165 -> {89087, 80165};
get_unit({13004, Power}) when Power >= 80166 andalso Power =< 80795 -> {89088, 80795};
get_unit({13004, Power}) when Power >= 80796 andalso Power =< 81425 -> {89089, 81425};
get_unit({13004, Power}) when Power >= 81426 andalso Power =< 82090 -> {89090, 82090};
get_unit({13004, Power}) when Power >= 82091 andalso Power =< 82720 -> {89091, 82720};
get_unit({13004, Power}) when Power >= 82721 andalso Power =< 83350 -> {89092, 83350};
get_unit({13004, Power}) when Power >= 83351 andalso Power =< 83975 -> {89093, 83975};
get_unit({13004, Power}) when Power >= 83976 andalso Power =< 84620 -> {89094, 84620};
get_unit({13004, Power}) when Power >= 84621 andalso Power =< 85280 -> {89095, 85280};
get_unit({13004, Power}) when Power >= 85281 andalso Power =< 85910 -> {89096, 85910};
get_unit({13004, Power}) when Power >= 85911 andalso Power =< 86545 -> {89097, 86545};
get_unit({13004, Power}) when Power >= 86546 andalso Power =< 87180 -> {89098, 87180};
get_unit({13004, Power}) when Power >= 87181 andalso Power =< 96600 -> {89099, 96600};
get_unit({13004, Power}) when Power >= 96601 andalso Power =< 132360 -> {89100, 132360};
get_unit({13004, Power}) when Power >= 132361 andalso Power =< 133330 -> {89101, 133330};
get_unit({13004, Power}) when Power >= 133331 andalso Power =< 134340 -> {89102, 134340};
get_unit({13004, Power}) when Power >= 134341 andalso Power =< 135345 -> {89103, 135345};
get_unit({13004, Power}) when Power >= 135346 andalso Power =< 136320 -> {89104, 136320};
get_unit({13004, Power}) when Power >= 136321 andalso Power =< 137335 -> {89105, 137335};
get_unit({13004, Power}) when Power >= 137336 andalso Power =< 138345 -> {89106, 138345};
get_unit({13004, Power}) when Power >= 138346 andalso Power =< 139350 -> {89107, 139350};
get_unit({13004, Power}) when Power >= 139351 andalso Power =< 140325 -> {89108, 140325};
get_unit({13004, Power}) when Power >= 140326 andalso Power =< 141330 -> {89109, 141330};
get_unit({13004, Power}) when Power >= 141331 andalso Power =< 142340 -> {89110, 142340};
get_unit({13004, Power}) when Power >= 142341 andalso Power =< 143325 -> {89111, 143325};
get_unit({13004, Power}) when Power >= 143326 andalso Power =< 144330 -> {89112, 144330};
get_unit({13004, Power}) when Power >= 144331 andalso Power =< 145345 -> {89113, 145345};
get_unit({13004, Power}) when Power >= 145346 andalso Power =< 146340 -> {89114, 146340};
get_unit({13004, Power}) when Power >= 146341 andalso Power =< 147315 -> {89115, 147315};
get_unit({13004, Power}) when Power >= 147316 andalso Power =< 148325 -> {89116, 148325};
get_unit({13004, Power}) when Power >= 148326 andalso Power =< 149330 -> {89117, 149330};
get_unit({13004, Power}) when Power >= 149331 andalso Power =< 150345 -> {89118, 150345};
get_unit({13004, Power}) when Power >= 150346 andalso Power =< 151320 -> {89119, 151320};
get_unit({13004, Power}) when Power >= 151321 andalso Power =< 159375 -> {89120, 159375};
get_unit({13004, Power}) when Power >= 159376 andalso Power =< 160400 -> {89121, 160400};
get_unit({13004, Power}) when Power >= 160401 andalso Power =< 161400 -> {89122, 161400};
get_unit({13004, Power}) when Power >= 161401 andalso Power =< 162430 -> {89123, 162430};
get_unit({13004, Power}) when Power >= 162431 andalso Power =< 163460 -> {89124, 163460};
get_unit({13004, Power}) when Power >= 163461 andalso Power =< 164490 -> {89125, 164490};
get_unit({13004, Power}) when Power >= 164491 andalso Power =< 165490 -> {89126, 165490};
get_unit({13004, Power}) when Power >= 165491 andalso Power =< 166520 -> {89127, 166520};
get_unit({13004, Power}) when Power >= 166521 andalso Power =< 167550 -> {89128, 167550};
get_unit({13004, Power}) when Power >= 167551 andalso Power =< 168535 -> {89129, 168535};
get_unit({13004, Power}) when Power >= 168536 andalso Power =< 169575 -> {89130, 169575};
get_unit({13004, Power}) when Power >= 169576 andalso Power =< 170610 -> {89131, 170610};
get_unit({13004, Power}) when Power >= 170611 andalso Power =< 171640 -> {89132, 171640};
get_unit({13004, Power}) when Power >= 171641 andalso Power =< 172635 -> {89133, 172635};
get_unit({13004, Power}) when Power >= 172636 andalso Power =< 173670 -> {89134, 173670};
get_unit({13004, Power}) when Power >= 173671 andalso Power =< 174700 -> {89135, 174700};
get_unit({13004, Power}) when Power >= 174701 andalso Power =< 175695 -> {89136, 175695};
get_unit({13004, Power}) when Power >= 175696 andalso Power =< 176730 -> {89137, 176730};
get_unit({13004, Power}) when Power >= 176731 andalso Power =< 177760 -> {89138, 177760};
get_unit({13004, Power}) when Power >= 177761 andalso Power =< 178790 -> {89139, 178790};
get_unit({13004, Power}) when Power >= 178791 andalso Power =< 194455 -> {89140, 194455};
get_unit({13004, Power}) when Power >= 194456 andalso Power =< 195510 -> {89141, 195510};
get_unit({13004, Power}) when Power >= 195511 andalso Power =< 196555 -> {89142, 196555};
get_unit({13004, Power}) when Power >= 196556 andalso Power =< 197595 -> {89143, 197595};
get_unit({13004, Power}) when Power >= 197596 andalso Power =< 198610 -> {89144, 198610};
get_unit({13004, Power}) when Power >= 198611 andalso Power =< 251110 -> {89145, 251110};
get_unit({13004, Power}) when Power >= 251111 andalso Power =< 252520 -> {89146, 252520};
get_unit({13004, Power}) when Power >= 252521 andalso Power =< 253885 -> {89147, 253885};
get_unit({13004, Power}) when Power >= 253886 andalso Power =< 255295 -> {89148, 255295};
get_unit({13004, Power}) when Power >= 255296 andalso Power =< 256705 -> {89149, 256705};
get_unit({13004, Power}) when Power >= 256706 andalso Power =< 269825 -> {89150, 269825};
get_unit({13004, Power}) when Power >= 269826 andalso Power =< 271290 -> {89151, 271290};
get_unit({13004, Power}) when Power >= 271291 andalso Power =< 272745 -> {89152, 272745};
get_unit({13004, Power}) when Power >= 272746 andalso Power =< 274210 -> {89153, 274210};
get_unit({13004, Power}) when Power >= 274211 andalso Power =< 275660 -> {89154, 275660};
get_unit({13004, Power}) when Power >= 275661 andalso Power =< 277125 -> {89155, 277125};
get_unit({13004, Power}) when Power >= 277126 andalso Power =< 278590 -> {89156, 278590};
get_unit({13004, Power}) when Power >= 278591 andalso Power =< 280030 -> {89157, 280030};
get_unit({13004, Power}) when Power >= 280031 andalso Power =< 281490 -> {89158, 281490};
get_unit({13004, Power}) when Power >= 281491 andalso Power =< 282970 -> {89159, 282970};
get_unit({13004, Power}) when Power >= 282971 andalso Power =< 297670 -> {89160, 297670};
get_unit({13004, Power}) when Power >= 297671 andalso Power =< 299150 -> {89161, 299150};
get_unit({13004, Power}) when Power >= 299151 andalso Power =< 300635 -> {89162, 300635};
get_unit({13004, Power}) when Power >= 300636 andalso Power =< 302130 -> {89163, 302130};
get_unit({13004, Power}) when Power >= 302131 andalso Power =< 303615 -> {89164, 303615};
get_unit({13004, Power}) when Power >= 303616 andalso Power =< 397310 -> {89165, 397310};
get_unit({13004, Power}) when Power >= 397311 andalso Power =< 399360 -> {89166, 399360};
get_unit({13004, Power}) when Power >= 399361 andalso Power =< 401415 -> {89167, 401415};
get_unit({13004, Power}) when Power >= 401416 andalso Power =< 403465 -> {89168, 403465};
get_unit({13004, Power}) when Power >= 403466 andalso Power =< 405470 -> {89169, 405470};
get_unit({13004, Power}) when Power >= 405471 andalso Power =< 407515 -> {89170, 407515};
get_unit({13004, Power}) when Power >= 407516 andalso Power =< 409570 -> {89171, 409570};
get_unit({13004, Power}) when Power >= 409571 andalso Power =< 411620 -> {89172, 411620};
get_unit({13004, Power}) when Power >= 411621 andalso Power =< 413655 -> {89173, 413655};
get_unit({13004, Power}) when Power >= 413656 andalso Power =< 415710 -> {89174, 415710};
get_unit({13004, Power}) when Power >= 415711 andalso Power =< 417760 -> {89175, 417760};
get_unit({13004, Power}) when Power >= 417761 andalso Power =< 419805 -> {89176, 419805};
get_unit({13004, Power}) when Power >= 419806 andalso Power =< 421845 -> {89177, 421845};
get_unit({13004, Power}) when Power >= 421846 andalso Power =< 423895 -> {89178, 423895};
get_unit({13004, Power}) when Power >= 423896 andalso Power =< 425935 -> {89179, 425935};
get_unit({13004, Power}) when Power >= 425936 andalso Power =< 442365 -> {89180, 442365};
get_unit({13004, Power}) when Power >= 442366 andalso Power =< 444430 -> {89181, 444430};
get_unit({13004, Power}) when Power >= 444431 andalso Power =< 446505 -> {89182, 446505};
get_unit({13004, Power}) when Power >= 446506 andalso Power =< 448585 -> {89183, 448585};
get_unit({13004, Power}) when Power >= 448586 andalso Power =< 450680 -> {89184, 450680};
get_unit({13004, Power}) when Power >= 450681 andalso Power =< 607545 -> {89185, 607545};
get_unit({13004, Power}) when Power >= 607546 andalso Power =< 610460 -> {89186, 610460};
get_unit({13004, Power}) when Power >= 610461 andalso Power =< 613375 -> {89187, 613375};
get_unit({13004, Power}) when Power >= 613376 andalso Power =< 616290 -> {89188, 616290};
get_unit({13004, Power}) when Power >= 616291 andalso Power =< 619210 -> {89189, 619210};
get_unit({13004, Power}) when Power >= 619211 andalso Power =< 622115 -> {89190, 622115};
get_unit({13004, Power}) when Power >= 622116 andalso Power =< 625035 -> {89191, 625035};
get_unit({13004, Power}) when Power >= 625036 andalso Power =< 627965 -> {89192, 627965};
get_unit({13004, Power}) when Power >= 627966 andalso Power =< 630875 -> {89193, 630875};
get_unit({13004, Power}) when Power >= 630876 andalso Power =< 633790 -> {89194, 633790};
get_unit({13004, Power}) when Power >= 633791 andalso Power =< 636700 -> {89195, 636700};
get_unit({13004, Power}) when Power >= 636701 andalso Power =< 639630 -> {89196, 639630};
get_unit({13004, Power}) when Power >= 639631 andalso Power =< 642545 -> {89197, 642545};
get_unit({13004, Power}) when Power >= 642546 andalso Power =< 645455 -> {89198, 645455};
get_unit({13004, Power}) when Power >= 645456 andalso Power =< 648360 -> {89199, 648360};
get_unit({13004, Power}) when Power >= 648361 andalso Power =< 698315 -> {89200, 698315};
get_unit({13004, Power}) when Power >= 698316 andalso Power =< 701395 -> {89201, 701395};
get_unit({13004, Power}) when Power >= 701396 andalso Power =< 704520 -> {89202, 704520};
get_unit({13004, Power}) when Power >= 704521 andalso Power =< 707600 -> {89203, 707600};
get_unit({13004, Power}) when Power >= 707601 andalso Power =< 710685 -> {89204, 710685};
get_unit({13004, Power}) when Power >= 710686 andalso Power =< 982060 -> {89205, 982060};
get_unit({13004, Power}) when Power >= 982061 andalso Power =< 986475 -> {89206, 986475};
get_unit({13004, Power}) when Power >= 986476 andalso Power =< 990875 -> {89207, 990875};
get_unit({13004, Power}) when Power >= 990876 andalso Power =< 995255 -> {89208, 995255};
get_unit({13004, Power}) when Power >= 995256 andalso Power =< 999660 -> {89209, 999660};
get_unit({13004, Power}) when Power >= 999661 andalso Power =< 1004080 -> {89210, 1004080};
get_unit({13004, Power}) when Power >= 1004081 andalso Power =< 1008480 -> {89211, 1008480};
get_unit({13004, Power}) when Power >= 1008481 andalso Power =< 1012880 -> {89212, 1012880};
get_unit({13004, Power}) when Power >= 1012881 andalso Power =< 1017265 -> {89213, 1017265};
get_unit({13004, Power}) when Power >= 1017266 andalso Power =< 1021685 -> {89214, 1021685};
get_unit({13004, Power}) when Power >= 1021686 andalso Power =< 1026070 -> {89215, 1026070};
get_unit({13004, Power}) when Power >= 1026071 andalso Power =< 1030480 -> {89216, 1030480};
get_unit({13004, Power}) when Power >= 1030481 andalso Power =< 1034870 -> {89217, 1034870};
get_unit({13004, Power}) when Power >= 1034871 andalso Power =< 1039295 -> {89218, 1039295};
get_unit({13004, Power}) when Power >= 1039296 andalso Power =< 1043685 -> {89219, 1043685};
get_unit({13004, Power}) when Power >= 1043686 andalso Power =< 1086890 -> {89220, 1086890};
get_unit({13004, Power}) when Power >= 1086891 andalso Power =< 1091370 -> {89221, 1091370};
get_unit({13004, Power}) when Power >= 1091371 andalso Power =< 1095825 -> {89222, 1095825};
get_unit({13004, Power}) when Power >= 1095826 andalso Power =< 1100330 -> {89223, 1100330};
get_unit({13004, Power}) when Power >= 1100331 andalso Power =< 1104795 -> {89224, 1104795};
get_unit({13004, Power}) when Power >= 1104796 andalso Power =< 1109255 -> {89225, 1109255};
get_unit({13004, Power}) when Power >= 1109256 andalso Power =< 1113720 -> {89226, 1113720};
get_unit({13004, Power}) when Power >= 1113721 andalso Power =< 1118225 -> {89227, 1118225};
get_unit({13004, Power}) when Power >= 1118226 andalso Power =< 1122690 -> {89228, 1122690};
get_unit({13004, Power}) when Power >= 1122691 andalso Power =< 1127160 -> {89229, 1127160};
get_unit({13004, Power}) when Power >= 1127161 andalso Power =< 1131630 -> {89230, 1131630};
get_unit({13004, Power}) when Power >= 1131631 andalso Power =< 1136110 -> {89231, 1136110};
get_unit({13004, Power}) when Power >= 1136111 andalso Power =< 1140590 -> {89232, 1140590};
get_unit({13004, Power}) when Power >= 1140591 andalso Power =< 1145050 -> {89233, 1145050};
get_unit({13004, Power}) when Power >= 1145051 andalso Power =< 1149515 -> {89234, 1149515};
get_unit({13004, Power}) when Power >= 1149516 andalso Power =< 1154015 -> {89235, 1154015};
get_unit({13004, Power}) when Power >= 1154016 andalso Power =< 1158475 -> {89236, 1158475};
get_unit({13004, Power}) when Power >= 1158476 andalso Power =< 1162950 -> {89237, 1162950};
get_unit({13004, Power}) when Power >= 1162951 andalso Power =< 1167410 -> {89238, 1167410};
get_unit({13004, Power}) when Power >= 1167411 andalso Power =< 1171915 -> {89239, 1171915};
get_unit({13004, Power}) when Power >= 1171916 andalso Power =< 1214555 -> {89240, 1214555};
get_unit({13004, Power}) when Power >= 1214556 andalso Power =< 1219105 -> {89241, 1219105};
get_unit({13004, Power}) when Power >= 1219106 andalso Power =< 1223635 -> {89242, 1223635};
get_unit({13004, Power}) when Power >= 1223636 andalso Power =< 1228210 -> {89243, 1228210};
get_unit({13004, Power}) when Power >= 1228211 andalso Power =< 1232745 -> {89244, 1232745};
get_unit({13004, Power}) when Power >= 1232746 andalso Power =< 1237285 -> {89245, 1237285};
get_unit({13004, Power}) when Power >= 1237286 andalso Power =< 1241840 -> {89246, 1241840};
get_unit({13004, Power}) when Power >= 1241841 andalso Power =< 1246365 -> {89247, 1246365};
get_unit({13004, Power}) when Power >= 1246366 andalso Power =< 1250935 -> {89248, 1250935};
get_unit({13004, Power}) when Power >= 1250936 andalso Power =< 1255465 -> {89249, 1255465};
get_unit({13004, Power}) when Power >= 1255466 andalso Power =< 1260020 -> {89250, 1260020};
get_unit({13004, Power}) when Power >= 1260021 andalso Power =< 1264555 -> {89251, 1264555};
get_unit({13004, Power}) when Power >= 1264556 andalso Power =< 1269130 -> {89252, 1269130};
get_unit({13004, Power}) when Power >= 1269131 andalso Power =< 1273670 -> {89253, 1273670};
get_unit({13004, Power}) when Power >= 1273671 andalso Power =< 99999999 -> {89254, 1278195};
get_unit(_Info)-> ?ERR("get_unit_data_not_exist===>~w", [_Info]), undefined.