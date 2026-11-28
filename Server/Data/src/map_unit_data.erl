%% ---------------------------------------
%% 地图NPC数据
%% ---------------------------------------
-module(map_unit_data).
-export([
        get/1
        ,get_map/1
    ]
).
-include("common.hrl").


get(_) -> undefined.

get_map(NpcBid) ->
    case ?MODULE:get(NpcBid) of
        {MapBid, _, _} -> MapBid;
        _Else -> 0
    end.
