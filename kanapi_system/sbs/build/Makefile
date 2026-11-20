#targets to prepare SBS image
ifeq (x$(KANAPI_SBS_INCLUDED),x)
KANAPI_SBS_INCLUDED=1

REPO_BASE=$(shell git rev-parse --show-toplevel)
SCRIPTS_DIR:=$(REPO_BASE)/kanapi_system/scripts

include $(SCRIPTS_DIR)/Makefile.common

sbs: gcc file bash make openssl curl pkg-config

linux-headers:
	@$(RUN_TARGET)

glibc: linux-headers
	@$(RUN_TARGET)

gmp:
	@$(RUN_TARGET)

mpfr: gmp
	@$(RUN_TARGET)

mpc: mpfr
	@$(RUN_TARGET)

binutils: mpc
	@$(RUN_TARGET)

gcc: glibc binutils zstd
	@$(RUN_TARGET)

zlib:
	@$(RUN_TARGET)

libffi:
	@$(RUN_TARGET)

glib: libffi pcre2
	@$(RUN_TARGET)

pkg-config: glib
	@$(RUN_TARGET)

xz:
	@$(RUN_TARGET)

file: xz zlib
	@$(RUN_TARGET)

busybox:
	@$(RUN_TARGET)

bash:
	@$(RUN_TARGET)

make:
	@$(RUN_TARGET)

openssl: 
	@$(RUN_TARGET)

libassuan: libgpg-error
	@$(RUN_TARGET)

libgpg-error:
	@$(RUN_TARGET)

libgcrypt: libassuan
	@$(RUN_TARGET)

libssh2: libgcrypt
	@$(RUN_TARGET)

libpsl: pkg-config # unused in sbs?
	@$(RUN_TARGET)

curl: libssh2 zlib # libpsl disabled with --without-libpsl
	@$(RUN_TARGET)

pcre2:
	@$(RUN_TARGET)

zstd:
	@$(RUN_TARGET)

endif
