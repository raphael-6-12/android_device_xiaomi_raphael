#
# Copyright (C) 2021-2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Video runs on Codec2 only and android.hardware.media.omx is not in the
# VINTF manifest, so the OMX service base_vendor.mk adds for shipping API
# <= 33 can't register and only idles. Set here, not in device.mk: the
# product config includes this file's body before any inherited makefile,
# and base_vendor.mk (via full_base_telephony.mk) reads it.
TARGET_SUPPORTS_OMX_SERVICE := false

# CAS: base_vendor.mk adds the 32-bit HIDL cas@1.2 service for shipping API
# <= 33, and it overrides the 64-bit AIDL CAS apex (com.android.hardware.cas)
# that base_vendor.mk installs for every device. Drop the HIDL one so the apex
# installs. Same placement reason as above.
TARGET_REQUIRES_HIDL_CAS_HAL := false

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit keys only if they are not included before.
ifndef ANDROID_PRIV_KEYS_MK_INCLUDED
$(call inherit-product, vendor/lineage-priv/keys/keys.mk)
endif

# AxionOS
TARGET_DISABLE_EPPE := true
AXION_MAINTAINER := NumaanMushtaq
AXION_PROCESSOR := Snapdragon_855
AXION_CAMERA_REAR_INFO := 48,13,8
AXION_CAMERA_FRONT_INFO := 20
TARGET_ENABLE_BLUR := true
TARGET_INCLUDE_AXFX := true

# Keep our libperfmgr power HAL (the touch/launch boosts are tuned for it)
# instead of Axion bypassing it, and don't load Axion's kernel modules: the
# 6.12 kernel doesn't build them.
TARGET_DISABLES_LIBPERF := false
TARGET_SHIPS_AXION_KERNEL_MODULES := false

# Axion's per-device configs (ax_kernel_manager.xml, ax_perf_thermal.xml,
# ax_init_raphael.rc) are looked up in $(DEVICE_PATH) during product config,
# before BoardConfig sets it.
DEVICE_PATH := device/xiaomi/raphael
AXION_SOC := msmnile

# GMS variant comes from the environment: "axion raphael user gms" sets
# WITH_GMS=true, "axion raphael user va" sets WITH_GMS=false.
WITH_GMS ?= true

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
