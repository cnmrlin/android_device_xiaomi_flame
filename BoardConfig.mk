#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/flame

# Kernel
BOARD_WLAN_CHIP := adrastea

# Inherit from common
include device/xiaomi/sm7435-common/BoardConfigCommon.mk


# Display
TARGET_SCREEN_DENSITY := 320

# Kernel modules
BOARD_VENDOR_KERNEL_MODULES_LOAD += \
    fpc1020_platform_tee.ko \
    goodix_fp.ko \
    silead_fp.ko \
    xiaomi_fingerprint.ko \
    lct_tp.ko \
    xiaomi_tp.ko \
    focaltech_spi.ko \
    nt36xxx_spi.ko

BOOT_KERNEL_MODULES += \
    lct_tp.ko \
    xiaomi_tp.ko \
    focaltech_spi.ko \
    nt36xxx_spi.ko

BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD += \
    lct_tp.ko \
    xiaomi_tp.ko \
    focaltech_spi.ko \
    nt36xxx_spi.ko

# OTA
TARGET_OTA_ASSERT_DEVICE := flame

# Partitions
BOARD_SUPER_PARTITION_SIZE := 7725907968
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 7721713664 # (BOARD_SUPER_PARTITION_SIZE - 4 MiB)

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/configs/properties/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/configs/properties/vendor.prop

# VINTF
DEVICE_MANIFEST_SKUS := ravelin
DEVICE_MANIFEST_RAVELIN_FILES := \
    $(DEVICE_PATH)/configs/vintf/manifest_ravelin.xml \
    hardware/qcom-caf/sm8450-6.6/audio/primary-hal/configs/parrot/manifest_audio_qti_services.xml

# Inherit from the proprietary version
include vendor/xiaomi/flame/BoardConfigVendor.mk
