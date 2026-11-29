#
# Device configuration for Redmi 12 4G (fire)
# Base tree: HyperOS 2.0.208.0.VMXMIXM
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/fire
ALLOW_MISSING_DEPENDENCIES := true

# A/B device; recovery is carried by a dedicated vendor_boot v4 fragment.
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    vendor_boot \
    vbmeta_vendor \
    vbmeta_system \
    system \
    system_ext \
    product \
    vendor \
    system_dlkm \
    vendor_dlkm \
    odm_dlkm

TARGET_NO_RECOVERY := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

# APEX
OVERRIDE_TARGET_FLATTEN_APEX := true

# Bootloader / platform
TARGET_BOOTLOADER_BOARD_NAME := fire
TARGET_NO_BOOTLOADER := true
TARGET_BOARD_PLATFORM := mt6768

# Display
TARGET_SCREEN_DENSITY := 440
TARGET_USES_VULKAN := true
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888

# Stock boot_b uses a v3 boot header and is 128 MiB.
# The recovery build target is vendorbootimage, not bootimage.
BOARD_BOOTIMAGE_PARTITION_SIZE := 134217728

# Stock vendor_boot_b is v4, 4096-byte pages, and 64 MiB.
BOARD_BOOT_HEADER_VERSION := 4
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_KERNEL_BASE := 0x40078000
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_OFFSET := 0x07c08000
BOARD_KERNEL_TAGS_OFFSET := 0x0bc08000
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)

# The stock recovery ramdisk resides in vendor_boot's "recovery" fragment.
# Do not combine these with BOARD_USES_RECOVERY_AS_BOOT.
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true

# Use the DTB extracted from the supplied stock vendor_boot image.
# AOSP concatenates *.dtb from this directory to create dtb.img.
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt/dtb

# Stock ramdisk fragments use legacy LZ4 compression.
BOARD_RAMDISK_USE_LZ4 := true

# Prebuilt kernel extracted from the supplied stock boot_b image.
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
BOARD_KERNEL_IMAGE_NAME := Image

# Partition/filesystem settings
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Recovery-specific inputs
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TW_THEME := portrait_hdpi
TW_EXTRA_LANGUAGES := true
TW_SCREEN_BLANK_ON_BOOT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := true
TW_HAS_DYNAMIC_PARTITIONS := true
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 2047

# Fastbootd
TW_INCLUDE_FASTBOOTD := true
TW_HAS_FASTBOOTD := true

# Logs
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true

# ADB & MTP
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_USE_NEW_MINADBD := true
TW_HAS_MTP := true

# Maintainer Name
TW_DEVICE_VERSION := akro7

# Do not add AVB footers with an unknown signing key. The bootloader is
# confirmed unlocked; inspect the output image and AVB behavior before any test.
BOARD_AVB_ENABLE := false
