ifeq (x$(KANAPI_PYTHON_INCLUDED),x)
KANAPI_PYTHON_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

meson:
	@$(RUN_TARGET)

endif
