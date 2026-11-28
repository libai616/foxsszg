-- ============================================================
-- SSZG 自建服配置（全 IP，无需 hosts）
-- 生成时间: 2026-11-24 15:16:49
-- ============================================================
UPDATE_TRY_VERSION_MAX = 0
UPDATE_VERSION_MAX = 0

VerPath = {
}
VerMergePath = {
}

------------------------ 公共函数 ----------
CDN_URL = "http://192.168.26.197"
REG_URL = "http://192.168.26.197"
DOWN_APK_URL = "http://192.168.26.197/index.php/ChannelBag/bag"

function webFunc_urlConfigEnd()
end
function webFunc_initInstanceStart()
end
function webFunc_initInstanceEnd()
end
function webFunc_GameStart()
end

CDN_PATH_BASE = CDN_URL.."/update/update_all/"

URL_PATH_ALL = {}
URL_PATH_ALL.demo = {
    update = CDN_URL.."/update/update_android_demo",
    register = CDN_URL,
    -- SSZG_ARM64_FIX: restore voice key dropped during IP-only config rewrite;
    -- chat_help.lua:6 does string.format("%s/receive_file.php?", URL_PATH.voice)
    -- and crashed with "string expected, got nil", stalling the loading bar.
    voice = CDN_URL.."/voice"
}
URL_PATH_ALL.fox = {
    update = CDN_URL.."/update/update_android_fox",
    register = CDN_URL,
    voice = CDN_URL.."/voice"
}
URL_PATH_ALL.other = URL_PATH_ALL.demo
URL_PATH_ALL.get = function(platform)
    local data = URL_PATH_ALL[platform] or URL_PATH_ALL["other"]
    return data
end

function get_servers_url(account, platform, channelid, srvid, start, num)
    function sdkOnPay(money, buyNum, prodId, productName, productDesc)
        Send(10399, {msg="pay "..prodId})
    end
    -- URL_PATH 由 file_update.lua 在 urlConfig 加载后赋值；
    -- 若此处尚未赋值，退化使用 URL_PATH_ALL 或 REG_URL，避免 nil 报错。
    local reg_base = (URL_PATH and URL_PATH.register)
                     or (URL_PATH_ALL[platform] and URL_PATH_ALL[platform].register)
                     or REG_URL
    return string.format("%s/api/role.php?account=%s&platform=%s&chanleId=%s&srvid=%s",
        reg_base, account, platform, DEF_CHANNEL or 'dev', srvid)
end

function get_notice_url(days, loginData)
    local host = REAL_LOGIN_DATA and REAL_LOGIN_DATA.host or loginData.host
    return string.format("http://%s/api.php/local/local/notice/?%s", host, os.time())
end

require("cli_log")
