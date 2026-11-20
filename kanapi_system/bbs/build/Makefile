#Basic Build System built with SBS
ifeq (x$(KANAPI_BBS_INCLUDED),x)
KANAPI_BBS_INCLUDED=1

SCRIPTS_DIR=/kanapi_build/kanapi/kanapi_system/scripts
include $(SCRIPTS_DIR)/Makefile.common

bbs: bash-completion m4 perl autoconf automake libtool bison sed gettext ncurses readline gawk cmake ccache \
	flex attr acl libarchive e2fsprogs git coreutils diffutils util-linux Python ninja tar findutils patch slang \
	less openssh mtools which unzip meson

ccache:
	#xxhash from cli
	@$(RUN_TARGET)

bash-completion:
	@$(RUN_TARGET)

m4:
	@$(RUN_TARGET)

perl: libxcrypt
	@$(RUN_TARGET)

autoconf:
	@$(RUN_TARGET)

automake:
	@$(RUN_TARGET)

grep:
	@$(RUN_TARGET)

libtool: grep
	@$(RUN_TARGET)

bison: gettext
	@$(RUN_TARGET)

sed: attr
	@$(RUN_TARGET)

gettext:
	@$(RUN_TARGET)

ncurses:
	@$(RUN_TARGET)

readline:
	@$(RUN_TARGET)

gawk:
	@$(RUN_TARGET)

cmake:
	@$(RUN_TARGET)

flex:
	@$(RUN_TARGET)

attr:
	@$(RUN_TARGET)

acl:
	@$(RUN_TARGET)

libarchive:
	#lz4 from cli
	@$(RUN_TARGET)

e2fsprogs:
	@$(RUN_TARGET)

rust: # Is a binary package
	@$(RUN_TARGET)

git: rust
	@$(RUN_TARGET)

coreutils:
	@$(RUN_TARGET)

diffutils:
	@$(RUN_TARGET)

sqlite-autoconf:
	@$(RUN_TARGET)

bzip2:
	@$(RUN_TARGET)

libxcrypt:
	@$(RUN_TARGET)

Python: sqlite-autoconf bzip2 libxcrypt
	#gdbm from cli
	@$(RUN_TARGET)

re2c:
	@$(RUN_TARGET)

ninja: re2c
	@$(RUN_TARGET)

tar:
	@$(RUN_TARGET)

findutils:
	@$(RUN_TARGET)

patch:
	@$(RUN_TARGET)

#ncurses5:
#	@$(RUN_TARGET)

slang:
	@$(RUN_TARGET)

util-linux:
	@$(RUN_TARGET)

less:
	@$(RUN_TARGET)

openssh:
	@$(RUN_TARGET)

mtools:
	@$(RUN_TARGET)

which:
	@$(RUN_TARGET)

unzip:
	@$(RUN_TARGET)

endif
