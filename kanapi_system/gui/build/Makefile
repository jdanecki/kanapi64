ifeq (x$(KANAPI_GUI_INCLUDED),x)
KANAPI_GUI_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

gui: gtk3+ gtk3-libs qt
	#gtk qt wxWidgets

gtk: gtk+ dconf gtk3+ dbus-glib

qt: qt-everywhere-src qt-everywhere-opensource-src

atk:
	@$(RUN_TARGET)

gdk-pixbuf: shared-mime-info gobject-introspection glib-introspection
	@$(RUN_TARGET)

librsvg: libcroco
# needs cargo-c
	@$(RUN_TARGET)

libcroco:
	@$(RUN_TARGET)

adwaita-icon-theme: 
#	librsvg
	@$(RUN_TARGET)

gtk+: atk gdk-pixbuf adwaita-icon-theme
	@$(RUN_TARGET)

dconf:
	@$(RUN_TARGET)

gsettings-desktop-schemas:
	@$(RUN_TARGET)

gtk3+: gdk-pixbuf at-spi2-core adwaita-icon-theme gsettings-desktop-schemas pango-introspection
# shared-mime-info (apps)
	@$(RUN_TARGET)

dbus:
	@$(RUN_TARGET)

qt-everywhere-opensource-src: dbus
	@$(RUN_TARGET)

qt-everywhere-src:
	@$(RUN_TARGET)

dbus-glib: dbus
	@$(RUN_TARGET)

wxWidgets:
	@$(RUN_TARGET)

# requires rustc
glycin:
	@$(RUN_TARGET)

at-spi2-core: dbus
	@$(RUN_TARGET)

gtkmm:
#XML-Parser(cli)	
	@$(RUN_TARGET)

gtk3-libs: gtkmm


gtk4: SDL2
#needs xcursor from x11
	@$(RUN_TARGET)

xdg-desktop-portal: pipewire bubblewrap
	@$(RUN_TARGET)

bubblewrap:
	@$(RUN_TARGET)

xdg-desktop-portal-gtk: xdg-desktop-portal
	@$(RUN_TARGET)

shared-mime-info:
	@$(RUN_TARGET)

gobject-introspection:
	@$(RUN_TARGET)

glib-introspection:
	@$(RUN_TARGET)

pango-introspection: harfbuzz-introspection
# needs cairo
	@$(RUN_TARGET)

harfbuzz-introspection:
	@$(RUN_TARGET)

endif
