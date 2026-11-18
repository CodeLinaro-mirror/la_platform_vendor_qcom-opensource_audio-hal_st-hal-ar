ifeq ($(TARGET_BOARD_PLATFORM), monaco)
ifneq ($(AUDIO_USE_STUB_HAL), true)

LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE               := libsoundtriggerhal.qti
LOCAL_VENDOR_MODULE        := true
LOCAL_MODULE_RELATIVE_PATH := hw

LOCAL_C_INCLUDES            := $(LOCAL_PATH)/inc

LOCAL_VINTF_FRAGMENTS      := configs/soundtrigger.qti.xml

LOCAL_SRC_FILES := \
    src/soundtriggerhw/Service.cpp \
    src/soundtriggerhw/SoundTriggerHw.cpp \
    src/soundtriggerhw/SoundTriggerSession.cpp \
    src/utils/AidlToPalConverter.cpp \
    src/utils/PalToAidlConverter.cpp \
    src/utils/CoreUtils.cpp \
    src/utils/SharedMemoryWrapper.cpp

LOCAL_SHARED_LIBRARIES := \
    $(LATEST_ANDROID_MEDIA_AUDIO_COMMON_TYPES) \
    $(LATEST_ANDROID_HARDWARE_SOUNDTRIGGER) \
    libbase \
    liblog \
    libutils \
    libcutils \
    libbinder_ndk \
    libar-pal

include $(BUILD_SHARED_LIBRARY)
endif #AUDIO_USE_STUB_HAL
endif
