ifeq (x$(KANAPI_XAPP_INCLUDED),x)
KANAPI_XAPP_INCLUDED=1
REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

xapp: xcalc xeyes

xcalc:
	@$(RUN_TARGET)

xeyes:
	@$(RUN_TARGET)

oneko:
	@$(RUN_TARGET)

endif
