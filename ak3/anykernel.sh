# AnyKernel3 Ramdisk Mod Script
# Stock Kernel for OnePlus 7T Pro (hotdog), OxygenOS 12.1 F.22
# Built from the clean stock kernel source
# (rajlabrepo/android_kernel_oneplus_sm8150, branch release/f22-stock)

properties() { '
kernel.string=Stock Kernel for OnePlus 7T Pro (hotdog) - OxygenOS 12.1 F.22
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=hotdog
device.name2=OnePlus7TPro
device.name3=HD1910
device.name4=HD1911
device.name5=HD1913
supported.versions=12
supported.patchlevels=
supported.vendorpatchlevels=
'; }

BLOCK=boot
IS_SLOT_DEVICE=1
RAMDISK_COMPRESSION=auto
PATCH_VBMETA_FLAG=auto

. tools/ak3-core.sh

ui_print " "
ui_print "Stock Kernel"
ui_print " "
ui_print " "
ui_print "          OnePlus 7T Pro (hotdog)"
ui_print "          OxygenOS 12.1 F.22"
ui_print " "

# ROM assert: OxygenOS 12.1 F.22 only - never flash on crDroid/custom ROM.
# F.22 verified 2026-12-24: no vendor_dlkm, vendor/odm are EROFS read-only.
# NOTE: read the ROM's build.prop FILE, never getprop. In TWRP, getprop
# returns the RECOVERY's own properties (fingerprint oplus/ossi/...,
# release 99.87.36), not the ROM's - that false reading aborted the flash.
# AK3's own version check already reads /system/build.prop the same way.
if [ -f /system/build.prop ]; then
  ROM_PROP=/system/build.prop
elif [ -f /system_root/system/build.prop ]; then
  ROM_PROP=/system_root/system/build.prop
else
  ui_print "ABORT: /system/build.prop not found - cannot verify ROM"
  abort
fi
ROM_FP=$(file_getprop $ROM_PROP ro.system.build.fingerprint)
[ -z "$ROM_FP" ] && ROM_FP=$(file_getprop $ROM_PROP ro.build.fingerprint)
ROM_REL=$(file_getprop $ROM_PROP ro.build.version.release)
case "$ROM_FP" in
  *OnePlus*|*oneplus*|*OxygenOS*|*oxygenos*|*oplus*|*ossi*) : ;;
  *) ui_print "ABORT: not OxygenOS ROM ($ROM_FP) - wrong zip for this ROM"; abort ;;
esac
if [ "$ROM_REL" != "12" ]; then
  ui_print "ABORT: Android release is '$ROM_REL', need 12 (OxygenOS 12.1 F.22) - wrong zip"
  abort
fi
ui_print "ROM assert OK: $ROM_FP (Android $ROM_REL)"
dump_boot
write_boot

# Kernel zip flashes the kernel Image ONLY. Stock vendor modules are
# untouched - the device keeps its own stock Wi-Fi/audio modules.
ui_print " "
ui_print "Stock kernel flashed."
## end install
