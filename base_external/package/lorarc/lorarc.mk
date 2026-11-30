LORARC_VERSION = ac76480
LORARC_SITE = https://github.com/DysonTheSphere/final-project-assignment-LoRa-RC.git
LORARC_SITE_METHOD = git

LORARC_DEPENDENCIES = linux libgpiod
#LORARC_MODULE_SUBDIRS = driver

define LORARC_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D)/daemon
endef

define LORARC_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/daemon/lorad $(TARGET_DIR)/usr/bin/lorad
	$(INSTALL) -D -m 0755 $(@D)/transceiver/lorarc $(TARGET_DIR)/usr/bin/lorarc
endef

#$(eval $(kernel-module))
$(eval $(generic-package))
