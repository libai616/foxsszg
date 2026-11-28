#!/bin/bash
# Build libevent from bundled sources for arm64-v8a + armeabi-v7a
set -e

NDK=/opt/android/ndk/27.2.12479018
TC=$NDK/toolchains/llvm/prebuilt/linux-x86_64
F=/opt/sszg_srv/Client/Android/core/frameworks
SRC=$F/game_core/thirdparty/libevent/prebuilt/mac
INC=$F/game_core/thirdparty/libevent/include/android
OUT=$F/game_core/thirdparty/libevent/prebuilt/android
W=/tmp/libevent_build
rm -rf $W && mkdir -p $W

# sources: skip platform-specific ones we don't need
# include: event, evutil, evmap, log, buffer, bufferevent*, evthread*, listener, evdns, http, evrpc, strlcpy, poll, select, signal
SRCS="event.c evutil.c evutil_rand.c evmap.c log.c buffer.c bufferevent.c bufferevent_sock.c bufferevent_pair.c bufferevent_ratelim.c evthread.c evthread_pthread.c listener.c evdns.c event_tagging.c evrpc.c http.c strlcpy.c signal.c poll.c select.c"

build_abi() {
  local ABI=$1 TRIPLE=$2 PLAT=$3
  local OBJ=$W/$ABI
  mkdir -p $OBJ
  echo "===== building $ABI ($TRIPLE) ====="
  local CC=$TC/bin/${TRIPLE}${PLAT}-clang
  local AR=$TC/bin/llvm-ar
  local ok=0 fail=0
  for s in $SRCS; do
    if $CC -c -O2 -fPIC -fexceptions \
        -I$INC -I$SRC \
        -DHAVE_CONFIG_H -DANDROID -D_GNU_SOURCE \
        -o $OBJ/${s%.c}.o $SRC/$s 2> $OBJ/${s%.c}.err; then
      ok=$((ok+1))
    else
      fail=$((fail+1))
      echo "  FAIL $s: $(head -3 $OBJ/${s%.c}.err | tr '\n' ' ')"
    fi
  done
  echo "  compiled ok=$ok fail=$fail"
  local OBJS=$(ls $OBJ/*.o 2>/dev/null)
  if [ -z "$OBJS" ]; then echo "  NO OBJECTS"; return 1; fi
  $AR rcs $OBJ/libevent.a $OBJS
  mkdir -p $OUT/$ABI
  cp -f $OBJ/libevent.a $OUT/$ABI/libevent.a
  echo "  -> $OUT/$ABI/libevent.a $(du -h $OUT/$ABI/libevent.a | cut -f1)"
}

build_abi arm64-v8a   aarch64-linux-android 21
build_abi armeabi-v7a armv7a-linux-androideabi 21

echo
echo "=== result ==="
ls -la $OUT/*/libevent.a
