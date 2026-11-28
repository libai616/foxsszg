/*
 * stubs_android.cpp  --  SSZG arm64 / NDK r27 适配用 stub 实现
 *
 * 背景：
 *   原工程依赖 Bugly（崩溃上报）与讯飞语音（libmsc / libbaseapi）的预编译 .so，
 *   而这两个库只有 32 位 armeabi 版本，无法用于 arm64-v8a 构建。
 *
 *   为在不改动任何游戏业务代码的前提下完成 64 位构建，
 *   此处提供同名符号的空实现：链接期满足引用，运行期表现为「功能关闭」。
 *
 *   日后若需恢复崩溃上报 / 语音功能，提供对应 arm64 库并移除本文件的相应实现即可。
 */

#include "cocos2d.h"
#include "CCLuaEngine.h"

#include "CrashReport.h"
#include "lua/BuglyLuaAgent.h"

extern "C" {
#include "speech/include/baseapi.h"
}

USING_NS_CC;

/* ============================ Bugly CrashReport ============================ */

bool CrashReport::initialized = false;
int  CrashReport::crashReporterType = 0;

CrashReport::CrashReport() {}

void CrashReport::initCrashReport(const char* appId)
{
    (void)appId;
}

void CrashReport::initCrashReport(const char* appId, bool debug)
{
    (void)appId; (void)debug;
}

void CrashReport::initCrashReport(const char* appId, bool debug, CrashReport::CRLogLevel level)
{
    (void)appId; (void)debug; (void)level;
}

void CrashReport::setUserId(const char* userId) { (void)userId; }

void CrashReport::reportException(int category, const char* type, const char* msg, const char* traceback)
{
    (void)category; (void)type; (void)msg; (void)traceback;
}

void CrashReport::reportException(int category, const char* type, const char* msg, const char* traceback, bool quit)
{
    (void)category; (void)type; (void)msg; (void)traceback; (void)quit;
}

void CrashReport::setTag(int tag) { (void)tag; }

void CrashReport::addUserValue(const char* key, const char* value) { (void)key; (void)value; }

void CrashReport::removeUserValue(const char* key) { (void)key; }

void CrashReport::setAppChannel(const char* channel) { (void)channel; }

void CrashReport::setAppVersion(const char* version) { (void)version; }

void CrashReport::setCrashReporterType(int type) { (void)type; }

void CrashReport::log(CrashReport::CRLogLevel level, const char* tag, const char* fmt, ...)
{
    (void)level; (void)tag; (void)fmt;
}

/* ============================ Bugly Lua Agent ============================ */

void BuglyLuaAgent::registerLuaExceptionHandler(cocos2d::LuaEngine* engine)
{
    (void)engine;
}

int BuglyLuaAgent::reportLuaException(lua_State* L) { (void)L; return 0; }

int BuglyLuaAgent::setUserId(lua_State* L) { (void)L; return 0; }

int BuglyLuaAgent::setTag(lua_State* L) { (void)L; return 0; }

int BuglyLuaAgent::addUserValue(lua_State* L) { (void)L; return 0; }

int BuglyLuaAgent::removeUserValue(lua_State* L) { (void)L; return 0; }

int BuglyLuaAgent::printLog(lua_State* L) { (void)L; return 0; }

/* ============================ 讯飞 / speex (baseapi) ============================ */

extern "C" {

int baseapi_speex_encode(const char* infile, const char* outfile)
{
    (void)infile; (void)outfile;
    return -1;    /* 非 0 = 失败：语音编码功能关闭 */
}

int baseapi_speex_decode(const char* infile, const char* outfile)
{
    (void)infile; (void)outfile;
    return -1;
}

int baseapi_test_add(int a, int b)
{
    return a + b;
}

const char* baseapi_test_get_string(void)
{
    return "";
}

}  /* extern "C" */
