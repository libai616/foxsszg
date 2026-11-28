LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := game_core_cocos_static

LOCAL_MODULE_FILENAME := libgamecore

LOCAL_ARM_MODE := arm

define walk
    $(wildcard $(1)) $(foreach e, $(wildcard $(1)/*), $(call walk, $(e)))
endef
FILE_LIST :=$(filter %.cpp, $(call walk, ../../game_core/thirdparty/Common))
FILE_LIST +=$(filter %.cpp, $(call walk, ../../game_core/thirdparty/Libnetwork))
FILE_LIST +=$(filter %.cpp, $(call walk, ../../game_core/ccapi))
FILE_LIST +=$(filter %.cpp, $(call walk, ../../game_core/net))
FILE_LIST +=$(filter %.cpp, $(call walk, ../../game_core/platform/android))
FILE_LIST +=$(filter %.cpp, $(call walk, ../../game_core/lua-bindings))

# Exclude bugly sources: replaced by stubs_android.cpp (no arm64 libs available)
FILE_LIST := $(filter-out %/thirdparty/bugly/%,$(FILE_LIST))

FILE_LIST := $(FILE_LIST:$(LOCAL_PATH)/%=%)
LOCAL_SRC_FILES := $(subst game_core/,,$(FILE_LIST))
LOCAL_SRC_FILES += ../../../cocos2d-x/cocos/editor-support/spine/SkeletonBinary.c
# NOTE: stubs_android.cpp is already picked up by the walk above.
#       Do not add it again with a different relative path.

$(warning $(LOCAL_PATH))
$(warning $(LOCAL_SRC_FILES))

LOCAL_GAME_C_INCLUDES = $(LOCAL_PATH)/../.. \
					$(LOCAL_PATH)/../../ccapi \
					$(LOCAL_PATH)/../../net \
					$(LOCAL_PATH)/../../thirdparty \
					$(LOCAL_PATH)/../../platform \
					$(LOCAL_PATH)/../../thirdparty/libevent/include/android \
					$(LOCAL_PATH)/../../thirdparty/curl/include/android \
					$(LOCAL_PATH)/../../thirdparty/speech/include \
					$(LOCAL_PATH)/../../thirdparty/bugly/android \

LOCAL_EXPORT_C_INCLUDES += $(LOCAL_GAME_C_INCLUDES)

LOCAL_C_INCLUDES += $(LOCAL_PATH)\
$(LOCAL_PATH)/../ \
$(LOCAL_PATH)/../../../cocos2d-x/ \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/base \
$(LOCAL_PATH)/../../../cocos2d-x/cocos \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/editor-support \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/2d \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/2d/platform/android \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/platform/android \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/math/kazmath \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/physics \
$(LOCAL_PATH)/../../../cocos2d-x/cocos2dx \
$(LOCAL_PATH)/../../../cocos2d-x/cocos2dx/include \
$(LOCAL_PATH)/../../../cocos2d-x/cocos2dx/platform/android \
$(LOCAL_PATH)/../../../cocos2d-x/cocos2dx/kazmath/include \
$(LOCAL_PATH)/../../../cocos2d-x/external \
$(LOCAL_PATH)/../../../cocos2d-x/external/lua/lua \
$(LOCAL_PATH)/../../../cocos2d-x/external/lua/tolua \
$(LOCAL_PATH)/../../../cocos2d-x/cocos/scripting/lua-bindings/manual \

LOCAL_C_INCLUDES += $(LOCAL_GAME_C_INCLUDES)

LOCAL_STATIC_LIBRARIES := libevent_static
LOCAL_STATIC_LIBRARIES += cocos_curl_static
# baseapi / bugly_* replaced by stubs_android.cpp (no arm64 builds exist)

LOCAL_EXPORT_LDLIBS := -lGLESv1_CM \
                       -lGLESv2 \
                       -lEGL \
                       -llog \
                       -landroid

LOCAL_CFLAGS   :=  -DUSE_FILE32API
LOCAL_CFLAGS   +=  -fexceptions

LOCAL_CPPFLAGS := -Wno-deprecated-declarations
LOCAL_EXPORT_CFLAGS   := -DUSE_FILE32API
LOCAL_EXPORT_CPPFLAGS := -Wno-deprecated-declarations

include $(BUILD_STATIC_LIBRARY)

# curl now points at cocos2d-x bundled version (has arm64-v8a prebuilt)
$(call import-module,../../cocos2d-x/external/curl/prebuilt/android)
$(call import-module,../../game_core/thirdparty/libevent/prebuilt/android)
