include $(TOPDIR)/rules.mk

PKG_NAME:=reboot-fastboot
PKG_RELEASE:=1
PKG_LICENSE:=GPL-2.0-only

include $(INCLUDE_DIR)/package.mk

define Package/reboot-fastboot
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Reboot into the bootloader's fastboot mode
endef

define Build/Compile
	$(TARGET_CC) $(TARGET_CFLAGS) $(TARGET_LDFLAGS) -o $(PKG_BUILD_DIR)/reboot-fastboot $(PKG_BUILD_DIR)/reboot-fastboot.c
endef

define Package/reboot-fastboot/install
	$(INSTALL_DIR) $(1)/sbin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/reboot-fastboot $(1)/sbin/
endef

$(eval $(call BuildPackage,reboot-fastboot))
