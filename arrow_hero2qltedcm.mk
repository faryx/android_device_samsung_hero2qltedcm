#
# Copyright (C) 2020-2021 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from hero2qltedcm device
$(call inherit-product, device/samsung/hero2qltedcm/device.mk)

# Inherit some common Arrow stuff.
$(call inherit-product, vendor/arrow/config/common.mk)

# Shipping API level / APEX / VINTF
PRODUCT_SHIPPING_API_LEVEL := 23
PRODUCT_COMPRESSED_APEX := false
PRODUCT_ENFORCE_VINTF_MANIFEST_OVERRIDE := true

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := arrow_hero2qltedcm
PRODUCT_DEVICE := hero2qltedcm
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SC-02H
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung

# SC-02H Oreo (SC02HOMU1CSI1) build identifiers
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME=hero2qltedcm \
    PRIVATE_BUILD_DESC="hero2qltedcm-user 8.0.0 R16NW SC02HOMU1CSI1 release-keys"

# Set BUILD_FINGERPRINT variable to be picked up by both system and vendor build.prop
BUILD_FINGERPRINT := "samsung/SC-02H/SC-02H:8.0.0/R16NW/SC02HOMU1CSI1:user/release-keys"
