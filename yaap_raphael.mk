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

# YAAP's hardware/lineage/interfaces has no health or LiveDisplay AIDL HAL;
# DisplayFeatures below covers DC dimming and HBM instead.
TARGET_EXCLUDE_LINEAGE_HALS := true

# YAAP's hardware/qcom-caf/common already ships the CLO telephony jars.
TARGET_PROVIDES_QTI_TELEPHONY_JARS := true

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common YAAP stuff.
$(call inherit-product, vendor/yaap/config/common_full_phone.mk)

# Inherit from raphael device
$(call inherit-product, device/xiaomi/raphael/device.mk)

# DisplayFeatures: DC dimming, HBM and FPS overlay toggles
PRODUCT_PACKAGES += \
    DisplayFeatures \
    DisplayFeaturesRaphael

PRODUCT_COPY_FILES += \
    device/xiaomi/raphael/yaap/init.yaap.raphael.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.yaap.raphael.rc

PRODUCT_NAME := yaap_raphael
PRODUCT_DEVICE := raphael
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Mi 9T Pro

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="raphael-user 11 RKQ1.200826.002 V12.5.2.0.RFKMIXM release-keys" \
    BuildFingerprint=Xiaomi/raphael/raphael:11/RKQ1.200826.002/V12.5.2.0.RFKMIXM:user/release-keys
