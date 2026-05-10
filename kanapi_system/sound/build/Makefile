#Text only sound apps, libs 
#CLI is required to compile below targets
ifeq (x$(KANAPI_SOUND_INCLUDED),x)
KANAPI_SOUND_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

sound: alsa  pulseaudio opusfile
#	jack2 alsa-plugins alsa-oss

rplay:
	@$(RUN_TARGET)

alsa-ucm-conf:
	@$(RUN_TARGET)

alsa-lib: alsa-ucm-conf
	@$(RUN_TARGET)

alsa-utils: alsa-lib
	@$(RUN_TARGET)

alsa: alsa-utils

audiofile:
	@$(RUN_TARGET)

esound: audiofile
	@$(RUN_TARGET)

libunwind:
	@$(RUN_TARGET)

gstreamer: libunwind
	@$(RUN_TARGET)

jack2: libsndfile libsamplerate
	@$(RUN_TARGET)

XML-Parser:
	@$(RUN_TARGET)

expat:
	@$(RUN_TARGET)

intltool: xml
	@$(RUN_TARGET)

pulseaudio: libsndfile pavucontrol
	@$(RUN_TARGET)
#speexdsp intltool speex

libvorbis: libogg
	@$(RUN_TARGET)

libogg:
	@$(RUN_TARGET)

lame:
	@$(RUN_TARGET)

libsndfile: libvorbis flac opus libmpeg2 lame mpg123
	@$(RUN_TARGET)

speex: speexdsp
	@$(RUN_TARGET)

speexdsp:
	@$(RUN_TARGET)

alsa-plugins:
	@$(RUN_TARGET)

sndio:
	@$(RUN_TARGET)

fluidsynth:
	@$(RUN_TARGET)

libmodplug:
	@$(RUN_TARGET)

flac:
	@$(RUN_TARGET)

portaudio:
	@$(RUN_TARGET)

xml: XML-Simple libxml2

XML-NamespaceSupport:
	@$(RUN_TARGET)

XML-SAX-Base:
	@$(RUN_TARGET)

XML-SAX: XML-NamespaceSupport XML-SAX-Base
	@$(RUN_TARGET)

XML-SAX-Expat: XML-SAX
	@$(RUN_TARGET)

XML-Simple: expat XML-Parser XML-SAX-Expat
	@$(RUN_TARGET)

libxml2:
	@$(RUN_TARGET)

alsa-oss:
	@$(RUN_TARGET)

sox:
	@$(RUN_TARGET)

libsamplerate: fftw
	@$(RUN_TARGET)

fftw:
	@$(RUN_TARGET)

opus:
	@$(RUN_TARGET)

libmpeg2:
	@$(RUN_TARGET)

mpg123:
	@$(RUN_TARGET)

pavucontrol:
#gtkmm(gui) libcanberra-gtk2(apps) json-glib(apps)
	@$(RUN_TARGET)

opusfile:
	@$(RUN_TARGET)

endif
