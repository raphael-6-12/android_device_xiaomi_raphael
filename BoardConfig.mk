#
# Copyright (C) 2021-2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm8150-common
# A microG build keeps no room for GApps: without this, the 1.96 GB that
# vendor/lineage's BoardConfigReservedSize.mk reserves in product for a later
# GApps flash pushes the dynamic partitions past the 6 GiB super partition.
ifeq ($(WITH_MICROG),true)
WITHOUT_RESERVED_SIZE := true
endif

include device/xiaomi/sm8150-common/BoardConfigCommon.mk

DEVICE_PATH := device/xiaomi/raphael

# Assert
TARGET_OTA_ASSERT_DEVICE := raphael,raphaelin

# Audio
AUDIO_FEATURE_ENABLED_EXT_AMPLIFIER := true
AUDIO_FEATURE_ENABLED_A2DP_OFFLOAD := true
AUDIO_FEATURE_ENABLED_PCM_OFFLOAD := true
AUDIO_FEATURE_ENABLED_PCM_OFFLOAD_24 := true

# Display
TARGET_SCREEN_DENSITY := 440

# Kernel
# Test builds with the Linux 7.3 kernel: RAPHAEL_KERNEL_73_PREBUILT=<dir> in
# the environment names a directory with Image.gz and
# sm8150-xiaomi-raphael.dtb of a separately built raphael-7.3 kernel. Only
# the boot image takes them (mkbootimg uses the last --kernel, --dtb and
# --cmdline it is given); the kernel headers, dtbo.img and the recovery image
# still come from the 6.12 source, which is how 7.3 has been tested (its
# kernel and dtb in the boot partition of a 6.12 ROM). Unset, nothing changes.
ifneq ($(RAPHAEL_KERNEL_73_PREBUILT),)
ifeq ($(and $(wildcard $(RAPHAEL_KERNEL_73_PREBUILT)/Image.gz),$(wildcard $(RAPHAEL_KERNEL_73_PREBUILT)/sm8150-xiaomi-raphael.dtb)),)
$(error RAPHAEL_KERNEL_73_PREBUILT=$(RAPHAEL_KERNEL_73_PREBUILT): no Image.gz and sm8150-xiaomi-raphael.dtb there)
endif
# The ROM's boot command line plus the two options the flashed 7.3 kernel
# was tested with. The bootloader keeps 511 bytes of it.
BOARD_MKBOOTIMG_ARGS += --cmdline "$(BOARD_KERNEL_CMDLINE) androidboot.super_partition=system raphael.ro_parts=fsg,fsc reboot=warm qcom_tz_diag.arm_hyp=1"
BOARD_MKBOOTIMG_ARGS += --kernel $(RAPHAEL_KERNEL_73_PREBUILT)/Image.gz
BOARD_MKBOOTIMG_ARGS += --dtb $(RAPHAEL_KERNEL_73_PREBUILT)/sm8150-xiaomi-raphael.dtb
endif

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Inherit from the proprietary version
include vendor/xiaomi/raphael/BoardConfigVendor.mk

# MIUI Camera board settings (sepolicy, props), if present
ifneq ($(wildcard device/xiaomi/miuicamera/BoardConfig.mk),)
include device/xiaomi/miuicamera/BoardConfig.mk
endif
