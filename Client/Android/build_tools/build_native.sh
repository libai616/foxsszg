#!/bin/bash
# SSZG arm64 build attempt (ndk-build stage)
export ANDROID_HOME=/opt/android
export ANDROID_SDK_ROOT=/opt/android
export ANDROID_NDK_HOME=/opt/android/ndk/27.2.12479018
export NDK_ROOT=$ANDROID_NDK_HOME
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64

F=/opt/sszg_srv/Client/Android/core/frameworks
PROJ=$F/runtime-src/proj.android
export NDK_MODULE_PATH="$F/cocos2d-x:$F/cocos2d-x/cocos:$F/cocos2d-x/external:$F/cocos2d-x/cocos/scripting:$F"

cd "$PROJ" || exit 1
rm -rf obj libs
echo "=== ndk-build start ($(date +%H:%M:%S)) ==="
"$NDK_ROOT/ndk-build" \
    NDK_PROJECT_PATH=. \
    APP_BUILD_SCRIPT=./jni/Android.mk \
    NDK_APPLICATION_MK=./jni/Application.mk \
    -j8 2>&1 | tail -60
echo "=== exit=$? ==="
echo
echo "=== artifacts ==="
find libs -name "*.so" 2>/dev/null | while read f; do ls -la "$f"; done
