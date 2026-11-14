#
# Copyright (C) 2021-2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# RisingOS
RISING_MAINTAINER := ergdevops
PRODUCT_BUILD_PROP_OVERRIDES += \
    RisingChipset="Snapdragon 855" \
    RisingMaintainer="ergdevops"
TARGET_ENABLE_BLUR := true

# RisingOS's non-A/B OTA script prints ro.build.product in its install banner
# and stops ("couldn't find ro.build.product in build.prop") without it, but
# AOSP 17 no longer writes it.
PRODUCT_SYSTEM_PROPERTIES += \
    ro.build.product=raphael

# GMS variant, set from the environment (rising-17.sh):
#   GApps:   WITH_GMS=true (default)
#   Vanilla: WITH_GMS=false
#   microG:  WITH_GMS=false WITH_MICROG=true
WITH_GMS ?= true
WITH_MICROG ?= false

# Release keys, created by rising-17.sh (or gk) in vendor/lineage-priv/keys.
-include vendor/lineage-priv/keys/keys.mk

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from raphael device
$(call inherit-product, device/xiaomi/raphael/device.mk)

PRODUCT_NAME := lineage_raphael
PRODUCT_DEVICE := raphael
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Mi 9T Pro

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="raphael-user 11 RKQ1.200826.002 V12.5.2.0.RFKMIXM release-keys" \
    BuildFingerprint=Xiaomi/raphael/raphael:11/RKQ1.200826.002/V12.5.2.0.RFKMIXM:user/release-keys
