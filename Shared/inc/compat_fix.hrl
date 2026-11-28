%% ============================================================
%% 兼容补充头文件
%% 用途：旧版 Core 用到的宏，新版 common.hrl 已删除
%% 说明：仅用于 Core 还原，不修改原始 Shared/inc
%% ============================================================
-ifndef(COMPAT_FIX_HRL).
-define(COMPAT_FIX_HRL, true).

%% 模块启动回显（旧版日志追踪）
-ifndef(ECHO_MODULE_START).
-define(ECHO_MODULE_START,
        catch game_logger:info("module ~p start", [?MODULE], ?MODULE, ?LINE)).
-endif.

-ifndef(ECHO_MODULE_START_A).
-define(ECHO_MODULE_START(Arg),
        catch game_logger:info("module ~p start ~p", [?MODULE, Arg], ?MODULE, ?LINE)).
-endif.

%% 错误日志
-ifndef(ELOG).
-define(ELOG(F, A),
        catch game_logger:err_log(F, A, ?MODULE, ?LINE)).
-endif.

-endif.
