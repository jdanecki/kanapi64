ifeq (x$(KANAPI_CLI_APPS_INCLUDED),x)
KANAPI_CLI_APPS_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

neovim: libiconv luv
	@$(RUN_TARGET)

sysstat:
	@$(RUN_TARGET)

lsof:
	@$(RUN_TARGET)

psmisc:
	@$(RUN_TARGET)

dosfstools:
	@$(RUN_TARGET)

time:
	@$(RUN_TARGET)

netcat:
	@$(RUN_TARGET)

inetutils:
	@$(RUN_TARGET)

sixel:
	@$(RUN_TARGET)

igt-gpu-tools:
	@$(RUN_TARGET)

vifm:
	@$(RUN_TARGET)

chrony:
	@$(RUN_TARGET)

nginx:
	@$(RUN_TARGET)

pinentry:
	@$(RUN_TARGET)

endif
