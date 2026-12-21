# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/image.mk

define Build/ext2-boot-img
	rm -rf $@.bootdir $@.ext2
	mkdir -p $@.bootdir/extlinux
	cp $@ $@.bootdir/$(KERNEL_NAME)
	cp $(KDIR)/image-$(firstword $(DEVICE_DTS)).dtb $@.bootdir/$(firstword $(DEVICE_DTS)).dtb
	printf "default openwrt\nlabel openwrt\n  kernel /%s\n  fdt /%s.dtb\n  append %s\n" \
		"$(KERNEL_NAME)" "$(firstword $(DEVICE_DTS))" $(CMDLINE) > $@.bootdir/extlinux/extlinux.conf
	mkfs.ext2 -d $@.bootdir -L openwrt_boot -b 4096 -m 0 $@.ext2 64M
	mv $@.ext2 $@
	rm -rf $@.bootdir
endef

define Device/Default
	PROFILES := Default
	KERNEL := kernel-bin | ext2-boot-img
	IMAGES := boot.ext2 system.img sysupgrade.bin
	IMAGE/boot.ext2 := append-kernel
	IMAGE/system.img := append-rootfs | append-metadata
	IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
	DEVICE_DTS_DIR := $(DTS_DIR)/qcom
	DEVICE_DTS = $$(SOC)-$(lastword $(subst _, ,$(1)))
	CMDLINE := "earlycon console=ttyMSM0,115200 root=PARTLABEL=system rootfstype=squashfs rootwait lk2nd.pass-ramoops"
endef

include $(SUBTARGET).mk

$(eval $(call BuildImage))
