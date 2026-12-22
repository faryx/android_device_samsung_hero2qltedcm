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

# Inherit from common msm8996-common
-include device/samsung/msm8996-common/BoardConfigCommon.mk

DEVICE_PATH := device/samsung/hero2qltedcm

# Assert
TARGET_OTA_ASSERT_DEVICE := hero2qltedcm,SC-02H,SC02H,hero2qlte

# HIDL
DEVICE_FRAMEWORK_MANIFEST_FILE := $(DEVICE_PATH)/framework_manifest.xml
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Kernel
TARGET_KERNEL_CONFIG := hero2qltedcm_defconfig

# Partitions (verified from SC-02H HERO2QLTE_JPN_DCM.pit)
BOARD_BOOTIMAGE_PARTITION_SIZE := 79691776
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 79691776
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 5452595200
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_PARTITION_SIZE := 209715200
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PERSISTIMAGE_PARTITION_SIZE := 33554432
BOARD_USERDATAIMAGE_PARTITION_SIZE := 26131365888
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USES_MKE2FS := true

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/vendor.prop

# RIL
BOARD_PROVIDES_LIBRIL := true
ENABLE_VENDOR_RIL_SERVICE := true

# Inherit from the proprietary version
-include vendor/samsung/hero2qltedcm/BoardConfigVendor.mk

TARGET_SYSTEM_PROP += device/samsung/hero2qltedcm/system.prop
