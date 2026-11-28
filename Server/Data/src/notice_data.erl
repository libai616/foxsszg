%%----------------------------------------------------
%% 此文件由数据工具生成 notice_data.xml
%% 公告配置数据
%%----------------------------------------------------
-module(notice_data).
-export([
	get_type/1
]).
-include("common.hrl").

get_type(mail) -> 1;
get_type(add_friend) -> 2;
get_type(join_guild) -> 4;
get_type(challenge) -> 6;
get_type(private_chat) -> 8;
get_type(invite_join_guild) -> 9;
get_type(guild_mass) -> 10;
get_type(guild_merge) -> 11;
get_type(team) -> 12;
get_type(give) -> 13;
get_type(world_boss) -> 14;
get_type(mention) -> 15;
get_type(endless) -> 16;
get_type(escort) -> 17;
get_type(guild_dun) -> 18;
get_type(guild) -> 19;
get_type(guild_war) -> 20;
get_type(guild_voyage) -> 21;
get_type(bbs_message) -> 22;
get_type(bbs_message_reply) -> 23;
get_type(bbs_message_reply_self) -> 24;
get_type(mine_defeat) -> 25;
get_type(Peak_champion_arena_tips) -> 26;
get_type(Corss_arena_tips) -> 27;
get_type(Year_Monster_tips) -> 28;
get_type(Artifact_Count_tips) -> 29;
get_type(team_battle_tips) -> 30;
get_type(_)->0.