TARGET := iphone:clang:latest:14.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = FFCheatMenu

FFCheatMenu_FILES = Tweak.xm MenuViewController.m
FFCheatMenu_CFLAGS = -fobjc-arc
FFCheatMenu_FRAMEWORKS = UIKit Foundation CoreGraphics

include $(THEOS_MAKE_PATH)/tweak.mk
