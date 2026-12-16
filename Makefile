TARGET := iphone:clang:latest:16.0
ARCHS := arm64
THEOS_PACKAGE_SCHEME := rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := TikTok-iPhone-UI
TikTok-iPhone-UI_FILES := Tweak.x
TikTok-iPhone-UI_CFLAGS := -fobjc-arc -Wno-deprecated-declarations
TikTok-iPhone-UI_FRAMEWORKS := UIKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
