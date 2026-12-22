# SPDX-License-Identifier: GPL-2.0-only

ifeq ($(SUBTARGET),msm8916_32)

define Device/generic_mf800-v2
  SOC := msm8916
  DEVICE_VENDOR := Generic
  DEVICE_MODEL := MF800 v2 (ALK, 32-bit TZ)
  SUPPORTED_DEVICES := generic,mf800-v2
  DEVICE_DTS := qcom-msm8916-mf800-v2
  KERNEL_NAME := zImage
  FILESYSTEMS := squashfs
  CMDLINE := "earlycon console=ttyMSM0,115200 root=PARTLABEL=system rootfstype=squashfs rootwait lk2nd.pass-ramoops"
  DEVICE_PACKAGES := kmod-button-hotplug reboot-fastboot wpad-basic-mbedtls rmtfs block-mount modemmanager luci-proto-modemmanager
endef
TARGET_DEVICES += generic_mf800-v2

endif
