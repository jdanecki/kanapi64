ifeq (x$(KANAPI_WAYLAND_INCLUDED),x)
KANAPI_WAYLAND_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common


wayland:
	@$(RUN_TARGET)

wlroots: wayland wayland-protocols xserver-xwayland seatd
	@$(RUN_TARGET)

wayland-protocols:
	@$(RUN_TARGET)

xwayland: xserver-xwayland

xserver-xwayland: pixman
	@$(RUN_TARGET)

seatd:
	@$(RUN_TARGET)

sway: wlroots json-c
	@$(RUN_TARGET)

swayfx: wlroots scenefx json-c
	@$(RUN_TARGET)

scenefx:
	@$(RUN_TARGET)

foot:
	@$(RUN_TARGET)

swaybg:
	@$(RUN_TARGET)

mangowc: wlroots scenefx
	@$(RUN_TARGET)

wl-clipboard:
	@$(RUN_TARGET)

endif
