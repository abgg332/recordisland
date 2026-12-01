TARGET := iphone:clang:16.5:15.0
ARCHS ?= arm64 arm64e

include $(THEOS_MAKE_PATH)/common.mk

TWEAK_NAME = Luyingdao
Luyingdao_FILES = Tweak.xm LuyingdaoAnimationView.m LuyingdaoConfig.m
Luyingdao_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
Luyingdao_LDFLAGS = -fuse-ld=lld
Luyingdao_FRAMEWORKS = UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += prefs
include $(THEOS_MAKE_PATH)/aggregate.mk
