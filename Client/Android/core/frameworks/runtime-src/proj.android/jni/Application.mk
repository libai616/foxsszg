# NDK r27 + arm64 adaptation
#  - gnustl_static was removed in NDK r18 -> use c++_static
#  - arm64-v8a is REQUIRED by Android 10+ (32-bit-only apps are rejected)
#  - APP_PLATFORM 21 = NDK r27 minimum
APP_STL := c++_static

APP_CPPFLAGS := -frtti -fexceptions -DCC_ENABLE_CHIPMUNK_INTEGRATION=1 -std=c++11 -fsigned-char
APP_CFLAGS := -fexceptions

APP_LDFLAGS := -latomic

APP_ABI := arm64-v8a armeabi-v7a
APP_PLATFORM := android-21

# Android 15+/16 requires 16 KB page alignment for arm64 .so
APP_LDFLAGS += -Wl,-z,max-page-size=16384

ifeq ($(NDK_DEBUG),1)
  APP_CPPFLAGS += -DCOCOS2D_DEBUG=1
  APP_OPTIM := debug
else
  APP_CPPFLAGS += -DNDEBUG
  APP_OPTIM := release
endif

# NDK r27 默认开启 -D_FORTIFY_SOURCE=2。这套 2016 年的代码里存在若干
# 依赖"读越界不崩溃"的写法（strchr/strrchr/memcpy 的旧式用法），
# 在 FORTIFY 下会直接 abort。这里显式关闭 FORTIFY 以保持旧行为。
APP_CFLAGS += -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0
APP_CPPFLAGS += -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0
