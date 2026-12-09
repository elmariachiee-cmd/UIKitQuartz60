ARCHS = arm64
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = UIKitQuartz60
UIKitQuartz60_FILES = Tweak.xm
UIKitQuartz60_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
UIKitQuartz60_FRAMEWORKS = UIKit QuartzCore
UIKitQuartz60_PRIVATE_FRAMEWORKS =

include $(THEOS_MAKE_PATH)/tweak.mk
