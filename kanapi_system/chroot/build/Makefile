ifeq (x$(KANAPI_CHROOT_INCLUDED),x)
KANAPI_CHROOT_INCLUDED=1
REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

endif
