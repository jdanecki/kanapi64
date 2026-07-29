ifeq (x$(KANAPI_BLUETOOTH_INCLUDED),x)
KANAPI_BLUETOOTH_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

bluetooth: bluez

sbc:
	@$(RUN_TARGET)

bluez: sbc
	@$(RUN_TARGET)

endif
