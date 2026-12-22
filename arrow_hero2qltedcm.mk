# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from hero2qltedcm device
$(call inherit-product, device/samsung/hero2qltedcm/device.mk)

# ArrowOS-HK build flags (Vanilla, Dolby disabled)
ARROW_GAPPS := false
TARGET_USE_DOLBY := false
DEVICE_MAINTAINER := faryx
DEVICE_MAINTAINER_LINK := https://t.me/labubuwashere

# Inherit some common Arrow stuff.
$(call inherit-product, vendor/arrow/config/common.mk)

# Private release signing keys
-include vendor/arrow-priv/keys/keys.mk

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
