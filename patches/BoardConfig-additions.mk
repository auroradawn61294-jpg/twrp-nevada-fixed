# Append / override in device/motorola/nevada/BoardConfig.mk
# 1. Garbled text: alpha README claims this, BoardConfig does NOT contain it (verified by grep)
RECOVERY_GRAPHICS_USE_LINELENGTH := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
# 2. Mapper write / logical partition tools (kansas tree has these, alpha/stock do not)
TW_INCLUDE_LPTOOLS := true
TW_INCLUDE_LPDUMP := true
TW_INCLUDE_FASTBOOTD := true
# 3. twrp.flags must actually be read
TW_SKIP_ADDITIONAL_FSTAB := false
# 4. Correct super + full dynamic list (alpha list = system vendor product only;
#    kansas super 8355053568 is wrong for nevada)
BOARD_SUPER_PARTITION_SIZE := 9126805504
BOARD_SUPER_PARTITION_GROUPS := motorola_dynamic_partitions
BOARD_MOTOROLA_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext vendor product vendor_dlkm system_dlkm
BOARD_MOTOROLA_DYNAMIC_PARTITIONS_SIZE := 9122611200
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab
