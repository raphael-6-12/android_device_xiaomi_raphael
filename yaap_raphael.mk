#
# Copyright (C) 2021-2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# YAAP: GApps with TARGET_BUILD_GAPPS=true (vendor/google/gms), microG
# otherwise; yaap-17.sh sets it per build.
TARGET_ENABLE_BLUR := true

# LineageOS HALs YAAP's tree lacks (health, livedisplay AIDL; imported into
# our hardware/lineage/interfaces yaap-17 branch) need framework matrix
# entries; YAAP's own matrix only has HIDL livedisplay and unversioned health.
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += device/xiaomi/raphael/yaap_lineage_matrix.xml

# YAAP's hardware/qcom-caf/common already puts telephony-ext in the boot jars.
TARGET_SKIP_TELEPHONY_EXT_BOOT_JAR := true

# Inherit some common YAAP stuff.
$(call inherit-product, vendor/yaap/config/common_full_phone.mk)

# Inherit from raphael device
$(call inherit-product, device/xiaomi/raphael/device.mk)

PRODUCT_NAME := yaap_raphael
PRODUCT_DEVICE := raphael
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Mi 9T Pro

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="raphael-user 11 RKQ1.200826.002 V12.5.2.0.RFKMIXM release-keys" \
    BuildFingerprint=Xiaomi/raphael/raphael:11/RKQ1.200826.002/V12.5.2.0.RFKMIXM:user/release-keys
