#Text only sound apps, libs 
#CLI is required to compile below targets
ifeq (x$(KANAPI_SOUND_INCLUDED),x)
KANAPI_SOUND_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

sound: alsa pulseaudio opusfile libsamplerate alsa-plugins alsa-oss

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

gstreamer: libunwind
	@$(RUN_TARGET)

jack2: libsndfile libsamplerate # Does not compile due to a dependence of long-deprecated python modules
	@$(RUN_TARGET)

pulseaudio: libsndfile intltool
	#needs dbus from gui
	@$(RUN_TARGET)

libvorbis: libogg
	@$(RUN_TARGET)

libogg:
	@$(RUN_TARGET)

lame:
	@$(RUN_TARGET)

libsndfile: libvorbis flac opus libmpeg2 mpg123 lame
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

opusfile:
	@$(RUN_TARGET)

pipewire:
	@$(RUN_TARGET)

libaom:
	@$(RUN_TARGET)

dav1d:
	@$(RUN_TARGET)

endif
