// SPDX-License-Identifier: GPL-2.0-only
/* BusyBox reboot drops the argument, so pass it to the kernel directly. */
#include <linux/reboot.h>
#include <stdio.h>
#include <sys/syscall.h>
#include <unistd.h>

int main(void)
{
	sync();
	syscall(SYS_reboot, LINUX_REBOOT_MAGIC1, LINUX_REBOOT_MAGIC2,
		LINUX_REBOOT_CMD_RESTART2, "bootloader");
	perror("reboot-fastboot");
	return 1;
}
