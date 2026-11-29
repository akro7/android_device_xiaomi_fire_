#
# Product configuration for Redmi 12 4G (fire)
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)

$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/xiaomi/fire/device.mk)
$(call inherit-product-if-exists, device/xiaomi/fire/fox_fire.mk)

PRODUCT_DEVICE := fire
PRODUCT_NAME := twrp_fire
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi 12
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_SHIPPING_API_LEVEL := 32
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
