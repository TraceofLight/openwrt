# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

BOARD:=msm89xx
BOARDNAME:=Qualcomm Snapdragon 410 (MSM8916)
FEATURES:=ext4 usb usbgadget gpio fpu rootfs-part boot-part squashfs
SUBTARGETS:=msm8916

KERNEL_PATCHVER:=6.18

define Target/Description
	Build firmware images for Qualcomm Snapdragon 410 (MSM8916) devices.
endef

include $(INCLUDE_DIR)/target.mk

DEFAULT_PACKAGES += partx-utils e2fsprogs
DEFAULT_PACKAGES += kmod-usb-chipidea kmod-fs-configfs kmod-usb-gadget kmod-usb-lib-composite kmod-usb-gadget-eth kmod-usb-gadget-ncm
DEFAULT_PACKAGES += kmod-wcn36xx kmod-qcom-rproc-wcnss
DEFAULT_PACKAGES += kmod-rpmsg-wwan-ctrl kmod-bam-dmux kmod-qcom-rproc-modem
DEFAULT_PACKAGES += rmtfs

KERNELNAME:=Image

$(eval $(call BuildTarget))
