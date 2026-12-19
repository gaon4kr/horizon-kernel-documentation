
### AnyKernel3 - Redmi 6 (cereus)

properties() { '
kernel.string=Horizon Kernel by gaon4kr
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=cereus
device.name2=cactus
device.name3=certus
device.name4=certus
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; }

BLOCK=/dev/block/mmcblk0p28;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

. tools/ak3-core.sh;

split_boot;

flash_boot;

