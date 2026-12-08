#
# Copyright (C) 2018 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from kebab device
$(call inherit-product, device/oneplus/kebab/device.mk)

PRODUCT_PRODUCT_PROPERTIES += \
    persist.sys.hbmservice_support=true

# Inherit some common rr stuff.
$(call inherit-product, vendor/rr/config/common_full_phone.mk)

# ViPER4Android
$(call inherit-product, vendor/viper/viper.mk)

PRODUCT_NAME := rr_kebab
PRODUCT_DEVICE := kebab
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := KB2001

TARGET_OPTIMIZED_DEXOPT := true
TARGET_CUSTOM_UDFPS := true
TARGET_SUPPORTED_REFRESH_RATES := 60,90,120
SURFACE_FLINGER_BOOST := true
TARGET_NEEDS_VULKAN_MEDIA_FIX := true

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="OnePlus8T-user 14 UKQ1.230924.001 R.1a46c89-1_1 release-keys" \
    BuildFingerprint=OnePlus/OnePlus8T/OnePlus8T:14/UKQ1.230924.001/R.1a46c89-1_1:user/release-keys \
    DeviceName=OnePlus8T \
    DeviceProduct=OnePlus8T \
    SystemDevice=OnePlus8T \
    SystemName=OnePlus8T

# Device Flags

RR_MAINTAINER := ❥Rahul
TARGET_INCLUDE_LIVE_WALLPAPERS := true
TARGET_BOOTANIMATION_HALF_RES := false
TARGET_UNOFFICIAL_BUILD_ID := Stable

# BLur
TARGET_SUPPORTS_BLUR := true

WITH_GMS := true

#UDFPS
EXTRA_UDFPS_ANIMATIONS := true
TARGET_HAS_UDFPS := true
TARGET_EXCLUDES_AUDIOFX := true
