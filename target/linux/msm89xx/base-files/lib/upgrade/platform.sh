#!/bin/sh
# MSM8916 MF800 eMMC sysupgrade: writes ext2 /boot to cache (p25) and squashfs to system (p23)

PART_NAME=firmware
REQUIRE_IMAGE_METADATA=1
RAMFS_COPY_DATA="/lib/functions.sh /lib/upgrade/common.sh /lib/upgrade/fwtool.sh /lib/upgrade/luci-add-conffiles.sh /lib/upgrade/platform.sh /lib/upgrade/tar.sh"

platform_check_image() {
	local fw_image="$1"
	local boardname
	read boardname </tmp/sysinfo/board_name
	boardname=${boardname//,/_}
	local control_len
	control_len=$( (tar xf "$fw_image" "sysupgrade-$boardname/CONTROL" -O | wc -c) 2>/dev/null )
	[ "$control_len" != "0" ] || { echo "Invalid sysupgrade archive: $fw_image"; return 1; }
	return 0
}

platform_do_upgrade() {
	local tar_file="$1"
	local board_dir
	board_dir=$(tar tf "$tar_file" | grep -m 1 "^sysupgrade-.*/$")
	board_dir=${board_dir%/}

	local boot_part rootfs_part
	boot_part=$(find_mmc_part "cache")
	rootfs_part=$(find_mmc_part "system")
	[ -n "$boot_part" ] || { echo "sysupgrade: cannot find cache partition"; return 1; }
	[ -n "$rootfs_part" ] || { echo "sysupgrade: cannot find system partition"; return 1; }

	echo "sysupgrade: writing boot.ext2 to $boot_part"
	tar -xOf "$tar_file" "${board_dir}/kernel" 2>/dev/null | dd of="$boot_part" bs=4096 conv=fsync
	echo "sysupgrade: writing squashfs rootfs to $rootfs_part"
	tar -xOf "$tar_file" "${board_dir}/root" 2>/dev/null | dd of="$rootfs_part" bs=4096 conv=fsync
	sync
}
