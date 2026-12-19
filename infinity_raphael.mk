#
# Copyright (C) 2021-2022 The LineageOS Project
# Copyright (C) 2026 Project Infinity X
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

# Project Infinity X build flags
INFINITY_MAINTAINER := ergdevops
TARGET_HAS_UDFPS := true
WITH_GAPPS ?= true
TARGET_SUPPORTS_BLUR := true
TARGET_FACE_UNLOCK_SUPPORTED := true

# Sign with our release keys when the shared certs dir is present
# (certs/ is a symlink to the keys dir, kept outside the source tree).
# Falls back to test-keys when absent, so the branch still builds anywhere.
ifneq ($(wildcard certs/releasekey.pk8),)
PRODUCT_DEFAULT_DEV_CERTIFICATE := certs/releasekey
PRODUCT_OTA_PUBLIC_KEYS := certs/releasekey
PRODUCT_EXTRA_RECOVERY_KEYS := certs/releasekey
endif

# OTA uncrypt (block map in /cache); recovery can't mount /data when encrypted.
PRODUCT_SYSTEM_PROPERTIES += \
    persist.sys.recovery_update=true

# Inherit some common Infinity stuff.
$(call inherit-product, vendor/infinity/config/common_full_phone.mk)

# Inherit from raphael device
$(call inherit-product, device/xiaomi/raphael/device.mk)

PRODUCT_NAME := infinity_raphael
PRODUCT_DEVICE := raphael
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Mi 9T Pro

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="raphael-user 11 RKQ1.200826.002 V12.5.2.0.RFKMIXM release-keys" \
    BuildFingerprint=Xiaomi/raphael/raphael:11/RKQ1.200826.002/V12.5.2.0.RFKMIXM:user/release-keys
