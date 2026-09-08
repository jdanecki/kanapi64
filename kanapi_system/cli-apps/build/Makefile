ifeq (x$(KANAPI_CLI_APPS_INCLUDED),x)
KANAPI_CLI_APPS_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

luarocks:
	@$(RUN_TARGET)

libiconv:
	@$(RUN_TARGET)

libuv:
	@$(RUN_TARGET)

LuaJIT:
	@$(RUN_TARGET)

luv: libuv LuaJIT
	@$(RUN_TARGET)

neovim: libiconv luv
	@$(RUN_TARGET)

sysstat:
	@$(RUN_TARGET)

lsof:
	@$(RUN_TARGET)

psmisc:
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

jdk:
	@$(RUN_TARGET)

apache-ant:
	@$(RUN_TARGET)

mold:
	@$(RUN_TARGET)

libgccjit:
	@$(RUN_TARGET)

doxygen:
	@$(RUN_TARGET)

htop:
	@$(RUN_TARGET)

chrony:
	@$(RUN_TARGET)

nginx:
	@$(RUN_TARGET)

pinentry:
	@$(RUN_TARGET)

parallel:
	@$(RUN_TARGET)

muon:
	@$(RUN_TARGET)

samurai:
	@$(RUN_TARGET)

endif
