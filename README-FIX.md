# TWRP fix - XT2613 utah / nevada MT6835
BACK UP vendor_boot_a BEFORE flashing any new build. Keep current working TWRP img.

## Diagnosis (verified from tree files)
1. system_root Invalid argument: alpha/stock recovery.fstab puts
   avb=vbmeta_system,avb_keys=...,first_stage_mount on system. With unsigned
   GSI / resized empty system_a / vbmeta flags 0x3, AVB verify or empty fs
   mount fails. TWRP shows SAR system as /system_root. Fix: slotselect,logical,
   nofail, no avb, no first_stage_mount (kansas pattern, plus erofs lines).
   NOTE: empty/resized system_a still will not mount until a GSI is flashed -
   that part is expected, not a bug.
2. dd mapper Operation not permitted: logical partitions mapped read-only via
   first_stage_mount/avb; alpha twrp.flags has no separate _image raw entries
   and no lptools. Fix: _image emmc entries + TW_INCLUDE_LPTOOLS/LPDUMP.
   Even then, fastbootd flash is the reliable write path (proven: 6.5GB resize OK).
3. Garbled text: alpha README says RECOVERY_GRAPHICS_USE_LINELENGTH fixed it,
   but grep shows it is ABSENT from all three BoardConfig.mk files. Added.
   RGBX_8888 already present in all three. README also warns removing
   linelength broke touch in their test - test touch immediately after boot.
4. product_a deleted: product entries now nofail so missing product does not
   stall/fail mount-all.
5. Super: nevada 9126805504 (alpha/stock agree); kansas 8355053568 is wrong
   for this phone - do not use kansas BoardConfig wholesale.
6. Alpha partition list missing system_ext/vendor_dlkm/system_dlkm - fixed.

## Labels
- Verified: file contents/greps above, super size agreement, vendor_boot 64MB.
- Probable: fstab/lptools/linelength fixes (standard TWRP practice, kansas pattern).
- Unverified: boot/touch/mount on XT2613 - no build was made or flashed.
  Build infeasible in this VM: 7.8GB RAM nearly fully used, TWRP source+link
  needs far more; disk 71GB free borderline.

## Build (on a real Linux box / his Ubuntu container if RAM allows)
repo init -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
repo sync -c -j$(nproc)
git clone https://github.com/crabcakes97/TWRP-Nevada-.git device/motorola/nevada
# copy patched recovery.fstab + twrp.flags into device/motorola/nevada/recovery/root/system/etc/
# append BoardConfig-additions.mk to device/motorola/nevada/BoardConfig.mk
. build/envsetup.sh
lunch twrp_nevada-eng
mka vendorbootimage -j$(nproc)
# output: out/target/product/nevada/vendor_boot.img  (must be <= 67108864)
# BACK UP current vendor_boot_a first, then: fastboot flash vendor_boot_a vendor_boot.img
