
%% ---------------------------------------
%% 地图数据
%% @author cayleung@gmail.com
%% @end
%% ---------------------------------------
-module(map_data).
-export([
        ids/1, get/1
    ]
).
-include("common.hrl").
-include("map.hrl").

ids(all) -> [60009,101,102,201,202,10101,10201,20101,20201,30101,30201,40101,40201,50101,50201,100001];
ids(start) -> [];
ids({type,0}) -> [60009,101,102,201,202,10101,10201,20101,20201,30101,30201,40101,40201,50101,50201,100001];
ids(_) -> [].


get(60009) ->
#map_data{
    bid = 60009
    ,type = 0
    ,name = ?T("家园场景")
    ,width = 1344
    ,height = 976
    ,def_xy = {627,407}
    ,grid_x = 32
    ,grid_y = 16
    ,min_lev = 1
    ,max_lev = 200
    ,max_pre_layer = 20
    ,is_single = 0
    ,start_type = 0
    ,relive = [{627,407}]
    ,unit_list = []
    ,tile_res_list = []
};
get(101) ->
#map_data{
    bid = 101
    ,type = 0
    ,name = ?T("位面探索1_1 首次")
    ,width = 5000
    ,height = 2100
    ,def_xy = {466,438}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,438},{466,513}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10101]},#{id=>102,evtid=>0,list=>[10101,10102]},#{id=>901,evtid=>9011,list=>[10101]},#{id=>902,evtid=>9012,list=>[10101]},#{id=>11,evtid=>1001,list=>[10101,10102]},#{id=>12,evtid=>10112,list=>[10101]},#{id=>13,evtid=>10113,list=>[10101]},#{id=>15,evtid=>10115,list=>[10101]},#{id=>16,evtid=>10116,list=>[10101]},#{id=>17,evtid=>3001,list=>[10101]},#{id=>18,evtid=>3002,list=>[10101]},#{id=>21,evtid=>2001,list=>[10101]},#{id=>22,evtid=>2002,list=>[10101]},#{id=>23,evtid=>2003,list=>[10101]},#{id=>24,evtid=>2004,list=>[10101]},#{id=>25,evtid=>2005,list=>[10101]},#{id=>26,evtid=>2006,list=>[10101]},#{id=>27,evtid=>2007,list=>[10101]},#{id=>28,evtid=>2008,list=>[10101]},#{id=>29,evtid=>2011,list=>[10101]},#{id=>30,evtid=>2012,list=>[10101]},#{id=>31,evtid=>3021,list=>[10101]},#{id=>32,evtid=>3022,list=>[10101]},#{id=>35,evtid=>3011,list=>[10101]},#{id=>41,evtid=>10141,list=>[101]},#{id=>42,evtid=>10142,list=>[101]},#{id=>43,evtid=>10143,list=>[101]},#{id=>44,evtid=>10144,list=>[101]},#{id=>51,evtid=>10151,list=>[10101]},#{id=>52,evtid=>10152,list=>[10101]},#{id=>53,evtid=>10153,list=>[10101]},#{id=>55,evtid=>10155,list=>[10101]},#{id=>56,evtid=>10156,list=>[10101]},#{id=>57,evtid=>10157,list=>[10101]},#{id=>61,evtid=>5001,list=>[10101]},#{id=>62,evtid=>5002,list=>[10101]},#{id=>63,evtid=>5003,list=>[10101]},#{id=>64,evtid=>5004,list=>[10101]},#{id=>65,evtid=>5005,list=>[10101]},#{id=>66,evtid=>5006,list=>[10101]},#{id=>67,evtid=>5007,list=>[10101]},#{id=>68,evtid=>5008,list=>[10101]},#{id=>81,evtid=>10181,list=>[10101]},#{id=>82,evtid=>10182,list=>[10101]},#{id=>85,evtid=>10185,list=>[10101]},#{id=>86,evtid=>10186,list=>[10101]}]
};
get(102) ->
#map_data{
    bid = 102
    ,type = 0
    ,name = ?T("位面探索1_2 首次")
    ,width = 5000
    ,height = 2100
    ,def_xy = {466,513}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,513},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10101]},#{id=>102,evtid=>0,list=>[10101,10102]},#{id=>901,evtid=>9011,list=>[10101]},#{id=>902,evtid=>9012,list=>[10101]},#{id=>11,evtid=>1001,list=>[10101,10102]},#{id=>12,evtid=>10212,list=>[10101]},#{id=>13,evtid=>10213,list=>[10101]},#{id=>15,evtid=>10215,list=>[10101]},#{id=>16,evtid=>10216,list=>[10101]},#{id=>17,evtid=>3001,list=>[10101]},#{id=>18,evtid=>3002,list=>[10101]},#{id=>21,evtid=>2001,list=>[10101]},#{id=>22,evtid=>2002,list=>[10101]},#{id=>23,evtid=>2003,list=>[10101]},#{id=>24,evtid=>2004,list=>[10101]},#{id=>25,evtid=>2005,list=>[10101]},#{id=>26,evtid=>2006,list=>[10101]},#{id=>27,evtid=>2007,list=>[10101]},#{id=>28,evtid=>2008,list=>[10101]},#{id=>29,evtid=>2011,list=>[10101]},#{id=>30,evtid=>2012,list=>[10101]},#{id=>31,evtid=>3021,list=>[10101]},#{id=>32,evtid=>3022,list=>[10101]},#{id=>35,evtid=>3011,list=>[10101]},#{id=>41,evtid=>10241,list=>[101]},#{id=>42,evtid=>10242,list=>[101]},#{id=>43,evtid=>10243,list=>[101]},#{id=>44,evtid=>10244,list=>[101]},#{id=>51,evtid=>10251,list=>[10101]},#{id=>52,evtid=>10252,list=>[10101]},#{id=>53,evtid=>10253,list=>[10101]},#{id=>55,evtid=>10255,list=>[10101]},#{id=>56,evtid=>10256,list=>[10101]},#{id=>57,evtid=>10257,list=>[10101]},#{id=>61,evtid=>5001,list=>[10101]},#{id=>62,evtid=>5002,list=>[10101]},#{id=>63,evtid=>5003,list=>[10101]},#{id=>64,evtid=>5004,list=>[10101]},#{id=>65,evtid=>5005,list=>[10101]},#{id=>66,evtid=>5006,list=>[10101]},#{id=>67,evtid=>5007,list=>[10101]},#{id=>68,evtid=>5008,list=>[10101]},#{id=>81,evtid=>10281,list=>[10101]},#{id=>82,evtid=>10282,list=>[10101]},#{id=>85,evtid=>10285,list=>[10101]},#{id=>86,evtid=>10286,list=>[10101]}]
};
get(201) ->
#map_data{
    bid = 201
    ,type = 0
    ,name = ?T("位面探索2_1 首次")
    ,width = 5000
    ,height = 2100
    ,def_xy = {466,513}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,513},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10201]},#{id=>102,evtid=>0,list=>[10201,10202]},#{id=>901,evtid=>9021,list=>[10201]},#{id=>902,evtid=>9023,list=>[10201]},#{id=>903,evtid=>9022,list=>[10201]},#{id=>904,evtid=>9024,list=>[10201]},#{id=>11,evtid=>1001,list=>[10201,10202]},#{id=>12,evtid=>20112,list=>[10201]},#{id=>13,evtid=>20113,list=>[10201]},#{id=>15,evtid=>20115,list=>[10201]},#{id=>16,evtid=>20116,list=>[10201]},#{id=>17,evtid=>3001,list=>[10201]},#{id=>18,evtid=>3002,list=>[10201]},#{id=>21,evtid=>2001,list=>[10201]},#{id=>22,evtid=>2002,list=>[10201]},#{id=>23,evtid=>2003,list=>[10201]},#{id=>24,evtid=>2004,list=>[10201]},#{id=>25,evtid=>2005,list=>[10201]},#{id=>26,evtid=>2006,list=>[10201]},#{id=>27,evtid=>2007,list=>[10201]},#{id=>28,evtid=>2008,list=>[10201]},#{id=>29,evtid=>2011,list=>[10201]},#{id=>30,evtid=>2012,list=>[10201]},#{id=>31,evtid=>3021,list=>[10201]},#{id=>32,evtid=>3022,list=>[10201]},#{id=>35,evtid=>3011,list=>[10201]},#{id=>41,evtid=>20141,list=>[101]},#{id=>42,evtid=>20142,list=>[101]},#{id=>43,evtid=>20143,list=>[101]},#{id=>44,evtid=>20144,list=>[101]},#{id=>51,evtid=>20151,list=>[10201]},#{id=>52,evtid=>20152,list=>[10201]},#{id=>53,evtid=>20153,list=>[10201]},#{id=>55,evtid=>20155,list=>[10201]},#{id=>56,evtid=>20156,list=>[10201]},#{id=>57,evtid=>20157,list=>[10201]},#{id=>61,evtid=>5001,list=>[10201]},#{id=>62,evtid=>5002,list=>[10201]},#{id=>63,evtid=>5003,list=>[10201]},#{id=>64,evtid=>5004,list=>[10201]},#{id=>65,evtid=>5005,list=>[10201]},#{id=>66,evtid=>5006,list=>[10201]},#{id=>67,evtid=>5007,list=>[10201]},#{id=>68,evtid=>5008,list=>[10201]},#{id=>81,evtid=>20181,list=>[10201]},#{id=>82,evtid=>20182,list=>[10201]},#{id=>85,evtid=>20185,list=>[10201]},#{id=>86,evtid=>20186,list=>[10201]}]
};
get(202) ->
#map_data{
    bid = 202
    ,type = 0
    ,name = ?T("位面探索2_2 首次")
    ,width = 5000
    ,height = 2100
    ,def_xy = {466,438}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,438},{466,513}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10201]},#{id=>102,evtid=>0,list=>[10201,10202]},#{id=>901,evtid=>9021,list=>[10201]},#{id=>902,evtid=>9023,list=>[10201]},#{id=>903,evtid=>9022,list=>[10201]},#{id=>904,evtid=>9024,list=>[10201]},#{id=>11,evtid=>1001,list=>[10201,10202]},#{id=>12,evtid=>20212,list=>[10201]},#{id=>13,evtid=>20213,list=>[10201]},#{id=>15,evtid=>20215,list=>[10201]},#{id=>16,evtid=>20216,list=>[10201]},#{id=>17,evtid=>3001,list=>[10201]},#{id=>18,evtid=>3002,list=>[10201]},#{id=>21,evtid=>2001,list=>[10201]},#{id=>22,evtid=>2002,list=>[10201]},#{id=>23,evtid=>2003,list=>[10201]},#{id=>24,evtid=>2004,list=>[10201]},#{id=>25,evtid=>2005,list=>[10201]},#{id=>26,evtid=>2006,list=>[10201]},#{id=>27,evtid=>2007,list=>[10201]},#{id=>28,evtid=>2008,list=>[10201]},#{id=>29,evtid=>2011,list=>[10201]},#{id=>30,evtid=>2012,list=>[10201]},#{id=>31,evtid=>3021,list=>[10201]},#{id=>32,evtid=>3022,list=>[10201]},#{id=>35,evtid=>3011,list=>[10201]},#{id=>41,evtid=>20241,list=>[101]},#{id=>42,evtid=>20242,list=>[101]},#{id=>43,evtid=>20243,list=>[101]},#{id=>44,evtid=>20244,list=>[101]},#{id=>51,evtid=>20251,list=>[10201]},#{id=>52,evtid=>20252,list=>[10201]},#{id=>53,evtid=>20253,list=>[10201]},#{id=>55,evtid=>20255,list=>[10201]},#{id=>56,evtid=>20256,list=>[10201]},#{id=>57,evtid=>20257,list=>[10201]},#{id=>61,evtid=>5001,list=>[10201]},#{id=>62,evtid=>5002,list=>[10201]},#{id=>63,evtid=>5003,list=>[10201]},#{id=>64,evtid=>5004,list=>[10201]},#{id=>65,evtid=>5005,list=>[10201]},#{id=>66,evtid=>5006,list=>[10201]},#{id=>67,evtid=>5007,list=>[10201]},#{id=>68,evtid=>5008,list=>[10201]},#{id=>81,evtid=>20281,list=>[10201]},#{id=>82,evtid=>20282,list=>[10201]},#{id=>85,evtid=>20285,list=>[10201]},#{id=>86,evtid=>20286,list=>[10201]}]
};
get(10101) ->
#map_data{
    bid = 10101
    ,type = 0
    ,name = ?T("位面探索1_1")
    ,width = 5000
    ,height = 2100
    ,def_xy = {466,513}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,513},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10101]},#{id=>102,evtid=>0,list=>[10101,10102]},#{id=>901,evtid=>9011,list=>[10101]},#{id=>902,evtid=>9012,list=>[10101]},#{id=>11,evtid=>1001,list=>[10101,10102]},#{id=>12,evtid=>10112,list=>[10101]},#{id=>13,evtid=>10113,list=>[10101]},#{id=>3011,evtid=>3011,list=>[10101]},#{id=>15,evtid=>10115,list=>[10101]},#{id=>16,evtid=>10116,list=>[10101]},#{id=>7001,evtid=>7001,list=>[10101]},#{id=>57,evtid=>10157,list=>[10101]},#{id=>81,evtid=>10181,list=>[10101]},#{id=>82,evtid=>10182,list=>[10101]},#{id=>85,evtid=>10185,list=>[10101]},#{id=>86,evtid=>10186,list=>[10101]},#{id=>411,evtid=>6011,list=>[101]},#{id=>421,evtid=>6021,list=>[101]},#{id=>422,evtid=>6022,list=>[101]},#{id=>423,evtid=>6023,list=>[101]},#{id=>431,evtid=>6031,list=>[101]},#{id=>432,evtid=>6032,list=>[101]},#{id=>433,evtid=>6033,list=>[101]},#{id=>441,evtid=>6041,list=>[101]},#{id=>442,evtid=>6042,list=>[101]},#{id=>443,evtid=>6043,list=>[101]},#{id=>451,evtid=>6051,list=>[101]},#{id=>461,evtid=>6061,list=>[101]},#{id=>471,evtid=>6071,list=>[101]},#{id=>472,evtid=>6072,list=>[101]},#{id=>473,evtid=>6073,list=>[101]},#{id=>481,evtid=>6081,list=>[101]},#{id=>482,evtid=>6082,list=>[101]},#{id=>483,evtid=>6083,list=>[101]},#{id=>491,evtid=>6091,list=>[101]},#{id=>492,evtid=>6092,list=>[101]},#{id=>493,evtid=>6093,list=>[101]},#{id=>500,evtid=>6101,list=>[101]}]
};
get(10201) ->
#map_data{
    bid = 10201
    ,type = 0
    ,name = ?T("位面探索1_2")
    ,width = 5000
    ,height = 2100
    ,def_xy = {466,438}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,438},{466,513}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10101]},#{id=>102,evtid=>0,list=>[10101,10102]},#{id=>901,evtid=>9011,list=>[10101]},#{id=>902,evtid=>9012,list=>[10101]},#{id=>11,evtid=>1001,list=>[10101,10102]},#{id=>12,evtid=>10212,list=>[10101]},#{id=>13,evtid=>10213,list=>[10101]},#{id=>3011,evtid=>3011,list=>[10101]},#{id=>15,evtid=>10215,list=>[10101]},#{id=>16,evtid=>10216,list=>[10101]},#{id=>7001,evtid=>7001,list=>[10101]},#{id=>57,evtid=>10257,list=>[10101]},#{id=>81,evtid=>10281,list=>[10101]},#{id=>82,evtid=>10282,list=>[10101]},#{id=>85,evtid=>10285,list=>[10101]},#{id=>86,evtid=>10286,list=>[10101]},#{id=>411,evtid=>6011,list=>[101]},#{id=>421,evtid=>6021,list=>[101]},#{id=>422,evtid=>6022,list=>[101]},#{id=>423,evtid=>6023,list=>[101]},#{id=>431,evtid=>6031,list=>[101]},#{id=>432,evtid=>6032,list=>[101]},#{id=>433,evtid=>6033,list=>[101]},#{id=>441,evtid=>6041,list=>[101]},#{id=>442,evtid=>6042,list=>[101]},#{id=>443,evtid=>6043,list=>[101]},#{id=>451,evtid=>6051,list=>[101]},#{id=>461,evtid=>6061,list=>[101]},#{id=>471,evtid=>6071,list=>[101]},#{id=>472,evtid=>6072,list=>[101]},#{id=>473,evtid=>6073,list=>[101]},#{id=>481,evtid=>6081,list=>[101]},#{id=>482,evtid=>6082,list=>[101]},#{id=>483,evtid=>6083,list=>[101]},#{id=>491,evtid=>6091,list=>[101]},#{id=>492,evtid=>6092,list=>[101]},#{id=>493,evtid=>6093,list=>[101]},#{id=>500,evtid=>6101,list=>[101]}]
};
get(20101) ->
#map_data{
    bid = 20101
    ,type = 0
    ,name = ?T("位面探索2_1")
    ,width = 5000
    ,height = 2100
    ,def_xy = {492,508}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{492,508},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10201]},#{id=>102,evtid=>0,list=>[10201,10202]},#{id=>901,evtid=>9021,list=>[10201]},#{id=>902,evtid=>9022,list=>[10201]},#{id=>11,evtid=>1001,list=>[10201,10202]},#{id=>12,evtid=>20112,list=>[10201]},#{id=>13,evtid=>20113,list=>[10201]},#{id=>15,evtid=>20115,list=>[10201]},#{id=>16,evtid=>20116,list=>[10201]},#{id=>57,evtid=>20157,list=>[10201]},#{id=>81,evtid=>20181,list=>[10201]},#{id=>82,evtid=>20182,list=>[10201]},#{id=>85,evtid=>20185,list=>[10201]},#{id=>86,evtid=>20186,list=>[10201]},#{id=>411,evtid=>6011,list=>[101]},#{id=>421,evtid=>6021,list=>[101]},#{id=>422,evtid=>6022,list=>[101]},#{id=>423,evtid=>6023,list=>[101]},#{id=>431,evtid=>6031,list=>[101]},#{id=>432,evtid=>6032,list=>[101]},#{id=>433,evtid=>6033,list=>[101]},#{id=>441,evtid=>6041,list=>[101]},#{id=>442,evtid=>6042,list=>[101]},#{id=>443,evtid=>6043,list=>[101]},#{id=>451,evtid=>6051,list=>[101]},#{id=>461,evtid=>6061,list=>[101]},#{id=>471,evtid=>6071,list=>[101]},#{id=>472,evtid=>6072,list=>[101]},#{id=>473,evtid=>6073,list=>[101]},#{id=>481,evtid=>6081,list=>[101]},#{id=>482,evtid=>6082,list=>[101]},#{id=>483,evtid=>6083,list=>[101]},#{id=>491,evtid=>6091,list=>[101]},#{id=>492,evtid=>6092,list=>[101]},#{id=>493,evtid=>6093,list=>[101]},#{id=>500,evtid=>6101,list=>[101]},#{id=>700,evtid=>7001,list=>[10201]},#{id=>17,evtid=>3011,list=>[10201]}]
};
get(20201) ->
#map_data{
    bid = 20201
    ,type = 0
    ,name = ?T("位面探索2_2")
    ,width = 5000
    ,height = 2100
    ,def_xy = {492,508}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{492,508},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10201]},#{id=>102,evtid=>0,list=>[10201,10202]},#{id=>901,evtid=>9021,list=>[10201]},#{id=>902,evtid=>9022,list=>[10201]},#{id=>11,evtid=>1001,list=>[10201,10202]},#{id=>12,evtid=>20212,list=>[10201]},#{id=>13,evtid=>20213,list=>[10201]},#{id=>15,evtid=>20215,list=>[10201]},#{id=>16,evtid=>20216,list=>[10201]},#{id=>57,evtid=>20257,list=>[10201]},#{id=>81,evtid=>20281,list=>[10201]},#{id=>82,evtid=>20282,list=>[10201]},#{id=>85,evtid=>20285,list=>[10201]},#{id=>86,evtid=>20286,list=>[10201]},#{id=>411,evtid=>6011,list=>[101]},#{id=>421,evtid=>6021,list=>[101]},#{id=>422,evtid=>6022,list=>[101]},#{id=>423,evtid=>6023,list=>[101]},#{id=>431,evtid=>6031,list=>[101]},#{id=>432,evtid=>6032,list=>[101]},#{id=>433,evtid=>6033,list=>[101]},#{id=>441,evtid=>6041,list=>[101]},#{id=>442,evtid=>6042,list=>[101]},#{id=>443,evtid=>6043,list=>[101]},#{id=>451,evtid=>6051,list=>[101]},#{id=>461,evtid=>6061,list=>[101]},#{id=>471,evtid=>6071,list=>[101]},#{id=>472,evtid=>6072,list=>[101]},#{id=>473,evtid=>6073,list=>[101]},#{id=>481,evtid=>6081,list=>[101]},#{id=>482,evtid=>6082,list=>[101]},#{id=>483,evtid=>6083,list=>[101]},#{id=>491,evtid=>6091,list=>[101]},#{id=>492,evtid=>6092,list=>[101]},#{id=>493,evtid=>6093,list=>[101]},#{id=>500,evtid=>6101,list=>[101]},#{id=>700,evtid=>7001,list=>[10201]},#{id=>17,evtid=>3011,list=>[10201]}]
};
get(30101) ->
#map_data{
    bid = 30101
    ,type = 0
    ,name = ?T("位面探索3_1")
    ,width = 3000
    ,height = 1800
    ,def_xy = {466,438}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,438},{466,513}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10301]},#{id=>102,evtid=>0,list=>[10301,10302,10303]},#{id=>901,evtid=>9031,list=>[10301]},#{id=>902,evtid=>9032,list=>[10301]},#{id=>903,evtid=>9033,list=>[10301]},#{id=>11,evtid=>1001,list=>[10301,10302,10303]},#{id=>12,evtid=>30112,list=>[10301]},#{id=>13,evtid=>30117,list=>[10301]},#{id=>15,evtid=>30121,list=>[10301]},#{id=>16,evtid=>30122,list=>[10301]},#{id=>17,evtid=>3001,list=>[10301]},#{id=>18,evtid=>3002,list=>[10301]},#{id=>29,evtid=>2011,list=>[10301]},#{id=>30,evtid=>2012,list=>[10301]},#{id=>32,evtid=>3022,list=>[10301]},#{id=>35,evtid=>3011,list=>[10301]},#{id=>53,evtid=>30153,list=>[10301]},#{id=>57,evtid=>30157,list=>[10301]},#{id=>81,evtid=>30181,list=>[10301]},#{id=>82,evtid=>30182,list=>[10301]},#{id=>85,evtid=>30185,list=>[10301]},#{id=>86,evtid=>30186,list=>[10301]},#{id=>41,evtid=>6011,list=>[101]},#{id=>42,evtid=>6021,list=>[101]},#{id=>43,evtid=>6022,list=>[101]},#{id=>44,evtid=>6031,list=>[101]},#{id=>45,evtid=>6032,list=>[101]},#{id=>46,evtid=>6041,list=>[101]},#{id=>47,evtid=>6042,list=>[101]},#{id=>48,evtid=>6043,list=>[101]},#{id=>49,evtid=>6051,list=>[101]},#{id=>66,evtid=>7001,list=>[10301]}]
};
get(30201) ->
#map_data{
    bid = 30201
    ,type = 0
    ,name = ?T("位面探索3_2")
    ,width = 3000
    ,height = 1700
    ,def_xy = {466,513}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,513},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10301]},#{id=>102,evtid=>0,list=>[10301,10302,10303]},#{id=>901,evtid=>9031,list=>[10301]},#{id=>902,evtid=>9032,list=>[10301]},#{id=>903,evtid=>9033,list=>[10301]},#{id=>11,evtid=>1001,list=>[10301,10302,10303]},#{id=>12,evtid=>30212,list=>[10301]},#{id=>13,evtid=>30217,list=>[10301]},#{id=>15,evtid=>30221,list=>[10301]},#{id=>16,evtid=>30222,list=>[10301]},#{id=>17,evtid=>3001,list=>[10301]},#{id=>18,evtid=>3002,list=>[10301]},#{id=>29,evtid=>2011,list=>[10301]},#{id=>30,evtid=>2012,list=>[10301]},#{id=>32,evtid=>3022,list=>[10301]},#{id=>35,evtid=>3011,list=>[10301]},#{id=>53,evtid=>30153,list=>[10301]},#{id=>57,evtid=>30257,list=>[10301]},#{id=>81,evtid=>30281,list=>[10301]},#{id=>82,evtid=>30282,list=>[10301]},#{id=>85,evtid=>30185,list=>[10301]},#{id=>86,evtid=>30186,list=>[10301]},#{id=>41,evtid=>6061,list=>[101]},#{id=>42,evtid=>6071,list=>[101]},#{id=>43,evtid=>6072,list=>[101]},#{id=>44,evtid=>6081,list=>[101]},#{id=>45,evtid=>6082,list=>[101]},#{id=>46,evtid=>6091,list=>[101]},#{id=>47,evtid=>6092,list=>[101]},#{id=>48,evtid=>6093,list=>[101]},#{id=>49,evtid=>6101,list=>[101]}]
};
get(40101) ->
#map_data{
    bid = 40101
    ,type = 0
    ,name = ?T("位面探索1_1")
    ,width = 3000
    ,height = 1800
    ,def_xy = {466,513}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,513},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10401]},#{id=>102,evtid=>0,list=>[10401,10402]},#{id=>901,evtid=>9041,list=>[10401]},#{id=>902,evtid=>9042,list=>[10401]},#{id=>903,evtid=>9043,list=>[10401]},#{id=>11,evtid=>1001,list=>[10402]},#{id=>12,evtid=>40112,list=>[10401]},#{id=>13,evtid=>40117,list=>[10402]},#{id=>15,evtid=>40121,list=>[10401]},#{id=>16,evtid=>40122,list=>[10401]},#{id=>17,evtid=>3001,list=>[10401]},#{id=>18,evtid=>3002,list=>[10401]},#{id=>32,evtid=>3022,list=>[10401]},#{id=>35,evtid=>3011,list=>[10401]},#{id=>53,evtid=>30153,list=>[10301]},#{id=>57,evtid=>40157,list=>[10401]},#{id=>81,evtid=>40181,list=>[10401]},#{id=>82,evtid=>40182,list=>[10401]},#{id=>85,evtid=>40185,list=>[10401]},#{id=>86,evtid=>40186,list=>[10401]},#{id=>41,evtid=>6011,list=>[101]},#{id=>42,evtid=>6021,list=>[101]},#{id=>43,evtid=>6022,list=>[101]},#{id=>44,evtid=>6031,list=>[101]},#{id=>45,evtid=>6032,list=>[101]},#{id=>46,evtid=>6041,list=>[101]},#{id=>47,evtid=>6042,list=>[101]},#{id=>48,evtid=>6043,list=>[101]},#{id=>49,evtid=>6051,list=>[101]},#{id=>66,evtid=>7001,list=>[10401]},#{id=>904,evtid=>9044,list=>[10401]}]
};
get(40201) ->
#map_data{
    bid = 40201
    ,type = 0
    ,name = ?T("位面探索1_2")
    ,width = 3000
    ,height = 1800
    ,def_xy = {466,438}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,438},{466,513}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10401]},#{id=>102,evtid=>0,list=>[10401,10402]},#{id=>901,evtid=>9041,list=>[10401]},#{id=>902,evtid=>9042,list=>[10401]},#{id=>903,evtid=>9043,list=>[10401]},#{id=>11,evtid=>1001,list=>[10402]},#{id=>12,evtid=>40212,list=>[10401]},#{id=>13,evtid=>40217,list=>[10402]},#{id=>15,evtid=>40221,list=>[10401]},#{id=>16,evtid=>40222,list=>[10401]},#{id=>17,evtid=>3001,list=>[10401]},#{id=>18,evtid=>3002,list=>[10401]},#{id=>32,evtid=>3022,list=>[10401]},#{id=>35,evtid=>3011,list=>[10401]},#{id=>53,evtid=>30153,list=>[10301]},#{id=>57,evtid=>40257,list=>[10401]},#{id=>81,evtid=>40281,list=>[10401]},#{id=>82,evtid=>40282,list=>[10401]},#{id=>85,evtid=>40285,list=>[10401]},#{id=>86,evtid=>40286,list=>[10401]},#{id=>41,evtid=>6061,list=>[101]},#{id=>42,evtid=>6071,list=>[101]},#{id=>43,evtid=>6072,list=>[101]},#{id=>44,evtid=>6081,list=>[101]},#{id=>45,evtid=>6082,list=>[101]},#{id=>46,evtid=>6091,list=>[101]},#{id=>47,evtid=>6092,list=>[101]},#{id=>48,evtid=>6093,list=>[101]},#{id=>49,evtid=>6101,list=>[101]},#{id=>66,evtid=>7001,list=>[10401]},#{id=>904,evtid=>9044,list=>[10401]}]
};
get(50101) ->
#map_data{
    bid = 50101
    ,type = 0
    ,name = ?T("位面探索1_1")
    ,width = 3000
    ,height = 2100
    ,def_xy = {466,513}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,513},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10501]},#{id=>102,evtid=>0,list=>[10501,10502]},#{id=>901,evtid=>9051,list=>[10501]},#{id=>903,evtid=>9052,list=>[10501]},#{id=>11,evtid=>1001,list=>[10502]},#{id=>12,evtid=>50112,list=>[10501]},#{id=>13,evtid=>50117,list=>[10502]},#{id=>15,evtid=>50121,list=>[10501]},#{id=>16,evtid=>50122,list=>[10501]},#{id=>17,evtid=>3001,list=>[10501]},#{id=>18,evtid=>3002,list=>[10501]},#{id=>32,evtid=>3022,list=>[10501]},#{id=>35,evtid=>3011,list=>[10501]},#{id=>53,evtid=>30153,list=>[10301]},#{id=>57,evtid=>50157,list=>[10501]},#{id=>81,evtid=>50181,list=>[10501]},#{id=>82,evtid=>50182,list=>[10501]},#{id=>85,evtid=>50185,list=>[10501]},#{id=>86,evtid=>50186,list=>[10501]},#{id=>41,evtid=>6011,list=>[101]},#{id=>42,evtid=>6021,list=>[101]},#{id=>43,evtid=>6022,list=>[101]},#{id=>44,evtid=>6031,list=>[101]},#{id=>45,evtid=>6032,list=>[101]},#{id=>46,evtid=>6041,list=>[101]},#{id=>47,evtid=>6042,list=>[101]},#{id=>48,evtid=>6043,list=>[101]},#{id=>49,evtid=>6051,list=>[101]},#{id=>66,evtid=>7001,list=>[10501]},#{id=>904,evtid=>9053,list=>[10501]}]
};
get(50201) ->
#map_data{
    bid = 50201
    ,type = 0
    ,name = ?T("位面探索1_2")
    ,width = 3000
    ,height = 1800
    ,def_xy = {466,513}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{466,513},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[10501]},#{id=>102,evtid=>0,list=>[10501,10502]},#{id=>901,evtid=>9051,list=>[10501]},#{id=>903,evtid=>9052,list=>[10501]},#{id=>11,evtid=>1001,list=>[10502]},#{id=>12,evtid=>50212,list=>[10501]},#{id=>13,evtid=>50217,list=>[10502]},#{id=>15,evtid=>50221,list=>[10501]},#{id=>16,evtid=>50222,list=>[10501]},#{id=>17,evtid=>3001,list=>[10501]},#{id=>18,evtid=>3002,list=>[10501]},#{id=>32,evtid=>3022,list=>[10501]},#{id=>35,evtid=>3011,list=>[10501]},#{id=>53,evtid=>30153,list=>[10301]},#{id=>57,evtid=>50257,list=>[10501]},#{id=>81,evtid=>50281,list=>[10501]},#{id=>82,evtid=>50282,list=>[10501]},#{id=>85,evtid=>50285,list=>[10501]},#{id=>86,evtid=>50286,list=>[10501]},#{id=>41,evtid=>6061,list=>[101]},#{id=>42,evtid=>6071,list=>[101]},#{id=>43,evtid=>6072,list=>[101]},#{id=>44,evtid=>6081,list=>[101]},#{id=>45,evtid=>6082,list=>[101]},#{id=>46,evtid=>6091,list=>[101]},#{id=>47,evtid=>6092,list=>[101]},#{id=>48,evtid=>6093,list=>[101]},#{id=>49,evtid=>6101,list=>[101]},#{id=>66,evtid=>7001,list=>[10501]},#{id=>904,evtid=>9053,list=>[10501]}]
};
get(100001) ->
#map_data{
    bid = 100001
    ,type = 0
    ,name = ?T("打年兽地图_1")
    ,width = 5000
    ,height = 2100
    ,def_xy = {492,508}
    ,grid_x = 96
    ,grid_y = 48
    ,min_lev = 1
    ,max_lev = 999
    ,max_pre_layer = 20
    ,is_single = 1
    ,start_type = 0
    ,relive = [{492,508},{466,438}]
    ,unit_list = []
    ,tile_res_list = [#{id=>nil,evtid=>0,list=>[]},#{id=>101,evtid=>0,list=>[90101,90102,90103,90104,90105]},#{id=>102,evtid=>0,list=>[90101,90102,90103,90104,90105]},#{id=>90111,evtid=>90111,list=>[90101,90102,90103,90104,90105]},#{id=>90121,evtid=>90121,list=>[90101,90102,90103,90104,90105]},#{id=>90131,evtid=>90131,list=>[90101,90102,90103,90104,90105]},#{id=>90211,evtid=>90211,list=>[90101,90102,90103,90104,90105]},#{id=>90221,evtid=>90221,list=>[90101,90102,90103,90104,90105]},#{id=>90231,evtid=>90231,list=>[90101,90102,90103,90104,90105]},#{id=>11,evtid=>10001,list=>[90101,90102,90103,90104,90105]},#{id=>12,evtid=>10101,list=>[90101,90102,90103,90104,90105]},#{id=>15,evtid=>10201,list=>[90101,90102,90103,90104,90105]},#{id=>16,evtid=>10202,list=>[90101,90102,90103,90104,90105]},#{id=>10300,evtid=>10300,list=>[90101,90102,90103,90104,90105]},#{id=>10501,evtid=>10501,list=>[90101,90102,90103,90104,90105]},#{id=>10601,evtid=>10601,list=>[90101,90102,90103,90104,90105]},#{id=>10401,evtid=>10401,list=>[90101,90102,90103,90104,90105]},#{id=>10701,evtid=>10701,list=>[90101,90102,90103,90104,90105]},#{id=>10801,evtid=>10801,list=>[90101,90102,90103,90104,90105]},#{id=>19001,evtid=>19001,list=>[90101,90102,90103,90104,90105]},#{id=>19051,evtid=>19051,list=>[90101,90102,90103,90104,90105]},#{id=>19002,evtid=>19002,list=>[90101,90102,90103,90104,90105]},#{id=>19052,evtid=>19052,list=>[90101,90102,90103,90104,90105]},#{id=>nil,evtid=>nil,list=>[]}]
};
get(_) -> undefined.
