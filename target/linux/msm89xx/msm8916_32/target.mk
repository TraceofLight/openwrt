SUBTARGET:=msm8916_32
BOARDNAME:=Snapdragon 410 (MSM8916, 32-bit TZ)
ARCH:=arm
CPU_TYPE:=cortex-a7
CPU_SUBTYPE:=neon-vfpv4
KERNELNAME:=zImage dtbs

define Target/Description
	Build 32-bit ARMv7 OpenWrt images for Qualcomm MSM8916 devices with 32-bit TrustZone (e.g. TZ.BF.2.2).
endef
