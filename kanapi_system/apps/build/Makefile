ifeq (x$(KANAPI_APP_INCLUDED),x)
KANAPI_APP_INCLUDED=1
REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

apps: gvim vlc libva-utils feh
#	apps-gtk apps-qt apps-x11 apps-gui

apps-libs: libmikmod libmad libva-intel-driver ffmpeg ogl sdl openal-soft fltk glew

apps-gtk: apps-libs apps-gtk-libs gimp gvim evince pavucontrol Blue qiv allegro dia patchage

apps-gtk-libs: libcanberra

apps-gtk1: apps-libs apps-gtk-libs gimp gvim evince
   
apps-gtk2: apps-libs apps-gtk-libs pavucontrol Blue qiv allegro dia

apps-gtk3: apps-gtk-libs patchage

apps-qt: apps-libs apps_qt

apps-x11: apps-libs mpv ClanLib bullet3 feh ogre rakarrack xfig

apps-gui: apps-libs vlc Audacity

apps-manual: tests webkitgtk demo midori

sdl: sdl-support sdl2-support

sdl-support: SDL_image SDL_gfx SDL_ttf SDL_mixer GUIlib SDL-widgets SDL_sound

SDL-fb:
	@$(RUN_TARGET)

SDL: 
	@$(RUN_TARGET)

SDL_image: SDL
	@$(RUN_TARGET)

SDL_gfx:
	@$(RUN_TARGET)

SDL_ttf:
	@$(RUN_TARGET)

SDL_mixer:
	@$(RUN_TARGET)

SDL_sound: physfs_2
	@$(RUN_TARGET)

physfs_2:
	@$(RUN_TARGET_VER)

GUIlib:
	@$(RUN_TARGET)

SDL-widgets:
	@$(RUN_TARGET)

tests: xflame water xclipboard intel-gpu-tools ltp-full hello phoronix-test-suite qemu

xclipboard:
	@$(RUN_TARGET)

intel-gpu-tools: 
	@$(RUN_TARGET)

ltp-full:
	@$(RUN_TARGET)

hello:
	@$(RUN_TARGET)

php:
	@$(RUN_TARGET)

phoronix-test-suite: php
	@$(RUN_TARGET)

demo: cairo-demos mesa-demos

cairo-demos: 
	@$(RUN_TARGET)

glew: glu
	@$(RUN_TARGET)

mesa-demos: glew
	@$(RUN_TARGET)

json-glib:
	@$(RUN_TARGET)

gegl: json-glib 
	@$(RUN_TARGET)

gimp: gegl
	@$(RUN_TARGET)

gvim:
	@$(RUN_TARGET)

poppler:
	@$(RUN_TARGET)

evince: libhandy poppler desktop-file-utils
	@$(RUN_TARGET)

cairomm:
	@$(RUN_TARGET)

pangomm: cairomm
	@$(RUN_TARGET)

glibmm:
	@$(RUN_TARGET)

atkmm: glibmm
	@$(RUN_TARGET)

libcanberra:
	@$(RUN_TARGET)

pavucontrol:
	@$(RUN_TARGET)

sdl2-support: SDL2_image SDL2_gfx SDL2_ttf SDL2_net SDL2_mixer

SDL2:
	@$(RUN_TARGET)

SDL2_image: 
#	libwebp SDL2
	@$(RUN_TARGET)

SDL2_ttf:
	@$(RUN_TARGET)

SDL2_gfx:
	@$(RUN_TARGET)

SDL2_mixer:
	@$(RUN_TARGET)

SDL2_net:
	@$(RUN_TARGET)

MPlayer:
	@$(RUN_TARGET)

Blue: MPlayer
	@$(RUN_TARGET)

x264: 
# nasm (cli)
	@$(RUN_TARGET)

ffmpeg: x264 x265 libaom dav1d
	@$(RUN_TARGET)

libva-intel-driver: libva
	@$(RUN_TARGET)

libva:
	@$(RUN_TARGET)

mpv:
	@$(RUN_TARGET)

libmad:
	@$(RUN_TARGET)

qiv:
	@$(RUN_TARGET)

opencv: ffmpeg libva
	@$(RUN_TARGET)

glu:
	@$(RUN_TARGET)

freeglut: glu
	@$(RUN_TARGET)

ogl: freeglut

ClanLib:
	@$(RUN_TARGET)

allegro: physfs
	@$(RUN_TARGET)

physfs:
	@$(RUN_TARGET)

bullet3:
	@$(RUN_TARGET)

ogre: sdl
	@$(RUN_TARGET)

webkitgtk: libwebp  glib-networking libsoup
	#cli: ruby, libtasn1
	#x11: icu4c, harfbuzz
	@$(RUN_TARGET)

apps_qt: qt-creator vym qjackctl csoundqt musescore qsynth vmpk hydrogen

dtc:
	@$(RUN_TARGET)

qemu:
	@$(RUN_TARGET)

xflame: SDL
	@$(RUN_TARGET)

water: SDL
	@$(RUN_TARGET)

qt-creator:
	@$(RUN_TARGET)

vym:
	@$(RUN_TARGET)

qjackctl:
	@$(RUN_TARGET)

fltk:
	@$(RUN_TARGET)

csound:
	@$(RUN_TARGET)

csoundqt: csound
	@$(RUN_TARGET)

musescore: # requires lame from sound
	@$(RUN_TARGET)

test-sbs: hello

procps:
	@$(RUN_TARGET)

libsoup:
	@$(RUN_TARGET)

glib-networking:
	@$(RUN_TARGET)

libwebp:
	@$(RUN_TARGET)

gcr:
	@$(RUN_TARGET)

midori: gcr
	@$(RUN_TARGET)

#lxml:
#	@$(RUN_TARGET)

autoconf213:
	DIR_NAME=autoconf-2.13; if [ ! -d  $${DIR_NAME} ]; then mkdir -p $${DIR_NAME} ; ln -svf ../../packages/$${DIR_NAME}/autoconf.kanapi $${DIR_NAME}; fi
	make -f ../Makefile -C autoconf-2.13 kanapi_$(ACTION) PKG=autoconf KANAPI_TOP=$(PWD) V=$(V)

libmikmod:
	@$(RUN_TARGET)

vlc: ffmpeg libva
#	opencv - old version
# qt-everywhere-src (gui)
# libva-intel-driver? (apps)
	@$(RUN_TARGET)

feh:
# imlib2 (x11)
	@$(RUN_TARGET)

openal-soft:
	@$(RUN_TARGET)

dia:
	@$(RUN_TARGET)

Audacity:
	@$(RUN_TARGET)

qsynth:
	@$(RUN_TARGET)

vmpk: drumstick
	@$(RUN_TARGET)

drumstick:
	@$(RUN_TARGET)

ganv: gtkmm_2
	@$(RUN_TARGET)

gtkmm_2:
	@$(RUN_TARGET_VER)

patchage: ganv boost
	@$(RUN_TARGET)

boost:
	@$(RUN_TARGET)

rakarrack:
	@$(RUN_TARGET)

hydrogen:
	@$(RUN_TARGET)

libXaw3dXft:
	@$(RUN_TARGET)

libXaw3d:
	@$(RUN_TARGET)

xfig: libXaw3d
	@$(RUN_TARGET)

dosbox:
	@$(RUN_TARGET)

fuse:
	@$(RUN_TARGET)

pi-sswd-mngr:
	@$(RUN_TARGET)

luanti: openal-soft libzip
# pango (x11)
	@$(RUN_TARGET)

supertux2: physfs fmt glm SDL2_image # glew is broken
	@$(RUN_TARGET)

fmt:
	@$(RUN_TARGET)

glm:
	@$(RUN_TARGET)

SuperTuxKart: 
	@$(RUN_TARGET)

qt6ct:
	@$(RUN_TARGET)

x265:
# nasm (cli)
	@$(RUN_TARGET)

libva-utils: libva 
#	intel-media-driver	
	@$(RUN_TARGET)

media-driver:
#gmmlib (cli)	
	@$(RUN_TARGET)

xsel:
	@$(RUN_TARGET)

SDL3:
	@$(RUN_TARGET)

SDL3_ttf:
	@$(RUN_TARGET)

raylib:
	@$(RUN_TARGET)

icewm:
	@$(RUN_TARGET)

fvwm3:
	@$(RUN_TARGET)

emacs: giflib libgccjit # emacs-git additionally requires texinfo
	@$(RUN_TARGET)

irssi:
	@$(RUN_TARGET)

libhandy:
	@$(RUN_TARGET)

desktop-file-utils:
	@$(RUN_TARGET)

vte:
	@$(RUN_TARGET)

fastfetch:
	@$(RUN_TARGET)

tzdb:
	@$(RUN_TARGET)

DDNet: libnotify
	@$(RUN_TARGET)

libnotify:
	@$(RUN_TARGET)

cmatrix:
	@$(RUN_TARGET)

valgrind:
	@$(RUN_TARGET)

acpi:
	@$(RUN_TARGET)

libreoffice: krb5 nss xmlsec1 jdk ant
	@$(RUN_TARGET)

krb5:
	@$(RUN_TARGET)

nss: nspr gyp
	@$(RUN_TARGET)

nspr:
	@$(RUN_TARGET)

gyp:
	@$(RUN_TARGET)

xmlsec1:
	@$(RUN_TARGET)

firefox: # requires nodejs and rust
	@$(RUN_TARGET)

flatpak: libcap fuse libostree gpgme AppStream json-glib
	@$(RUN_TARGET)

libostree:
	@$(RUN_TARGET)

AppStream: itstool libfyaml snowball librsvg
	@$(RUN_TARGET)

itstool:
	@$(RUN_TARGET)

gpgme: gnupg # needs libgpg-error from sbs
	@$(RUN_TARGET)

gnupg: libksba npth
	@$(RUN_TARGET)

libksba:
	@$(RUN_TARGET)

npth:
	@$(RUN_TARGET)

dosbox-staging: SDL2_net libmt32emu # needs `fluidsynth` from cli
	@$(RUN_TARGET)

libmt32emu:
	@$(RUN_TARGET)

wine:
	@$(RUN_TARGET)

atari800:
	@$(RUN_TARGET)

sox_ng:
	@$(RUN_TARGET)

picom: libconfig uthash
	@$(RUN_TARGET)

libconfig:
	@$(RUN_TARGET)

uthash:
	@$(RUN_TARGET)

cups:
	@$(RUN_TARGET)

xmessage:
	@$(RUN_TARGET)

xbill:
	@$(RUN_TARGET)

libfyaml:
	@$(RUN_TARGET)

snowball:
	@$(RUN_TARGET)

texinfo:
	@$(RUN_TARGET)

git-gui:
	@$(RUN_TARGET)

btop:
	@$(RUN_TARGET)

i3lock: Linux-PAM
	@$(RUN_TARGET)

flatpak-builder: libyaml
	@$(RUN_TARGET)

libyaml:
	@$(RUN_TARGET)

tcpdump: libpcap
	@$(RUN_TARGET)

libpcap:
	@$(RUN_TARGET)

wireshark:
	@$(RUN_TARGET)

sshfs:
	@$(RUN_TARGET)

SDL3_mixer:
	@$(RUN_TARGET)

profanity: libstrophe
	@$(RUN_TARGET)

libstrophe:
	@$(RUN_TARGET)

weechat:
	@$(RUN_TARGET)

subversion: apr apr-util
	@$(RUN_TARGET)

apr-util: apr
	@$(RUN_TARGET)

apr:
	@$(RUN_TARGET)

libdeflate:
	@$(RUN_TARGET)

tig:
	@$(RUN_TARGET)

glow: go
	@$(RUN_TARGET)

arandr:
# pip3 install PyGObject
	@$(RUN_TARGET)

qt5ct:
	@$(RUN_TARGET)

The-Powder-Toy: jsoncpp
	@$(RUN_TARGET)

jsoncpp:
	@$(RUN_TARGET)

rofi:
	@$(RUN_TARGET)

wireguard-tools:
	@$(RUN_TARGET)

avahi: libdaemon
	@$(RUN_TARGET)

libdaemon:
	@$(RUN_TARGET)

sane-backends:
	@$(RUN_TARGET)

json-c:
	@$(RUN_TARGET)

libsecret:
	@$(RUN_TARGET)

libzip:
	@$(RUN_TARGET)

# build after cups to make it actually function
cups-filters: libcupsfilters libppd
	@$(RUN_TARGET)

libcupsfilters: lcms2 qpdf poppler
	@$(RUN_TARGET)

lcms2:
	@$(RUN_TARGET)

pdfio:
	@$(RUN_TARGET)

libppd:
	@$(RUN_TARGET)

qpdf:
	@$(RUN_TARGET)

nvtop:
	@$(RUN_TARGET)

endif
