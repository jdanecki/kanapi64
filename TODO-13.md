# Prepwork for kanapi 0.13

## Chroots/images - to test all new changes
- [ ] Fully switch from dockers to chroots.
- [x] Allow creating chroots from host using selected packages
  - [x] Allow to specify version (or to omit it) ex: `foo bar=5.12 hello cmake cmake=3.smth` would fetch: newest foo, bar-5.12, newest hello, newest cmake and cmake-3.smth (with deps)
  - [x] Nice if it would be in file, not as arguments
  - [x] With deps (./create_chroot neovim => creates a chroot using host-built packages (or compiles them), with all deps (like lua for neovim))
  - [x] Allow using `@cli` tag (example) to fetch all packages from cli + deps
  - [ ] Testsystem with chroots (pulls packages from a pre-defined file, tries to install package, display failures)

## Cross-directory dependencies (package from app will require another package from cli)
- [x] fix warnings (cleanup)
- [x] fix chroot automation to work with dross-directory dependencies (should work, could be simplified significantly)

## Make settings pkg_install functions usable with binary packages
- [x] done
- [x] fix `create_chroot`
- [ ] fix `pkg` ***if not deprecated***
- [x] deprecate rootfs package, add new script

## Movement
- [ ] Move xapps from x11 to apps (or create a new directory with xapps).
- [x] Pull some apps out of cli. Create a cli-base and cli-apps. cli-base (with sbs and bbs) will be distributed as a minimal chroot (and release).
- [x] Fully migrate all packages related to sound to the sound directory.

## Fix ./configure running ./configure on deps instead of ./install (fix weird build system behaviour)
- [ ] ./install would run ./install-deps (a new script) and then install the package (if there's no flag specified like `--no-deps` as an example)
- [ ] ./install-deps would install all dependencies, but it wouldn't install the package
- [x] Call verify on deps before compiling
- [ ] ./configure ./prepare etc wouldn't deal with dependencies

## Add pkg_install_manual (for manpages)
- [x] done

## Create guidelines for how to divide packages into layers (should something go to bbs/cli/cli-apps)

# Actually building of kanapi 0.13, not prepwork

## Remove
- [x] busybox

## Build
- [x] Add python packages directory with pip packages
- [x] java
- [ ] wasi support in clang for firefox (???)
- [ ] gtk+3 with gobject and introspection support.
- [x] iostat
- [x] lsof
- [x] fuser
- [x] man
- [x] mkfs.vfat
- [x] netcat
- [x] openvt
- [x] passwd
- [ ] poweroff
- [ ] reboot
- [ ] telnet
- [x] time
- [ ] traceroute
- [ ] iputils
- [ ] unzip
- [x] which

# not as important, but still cool

## Publishing
- [ ] Release KaNaPi 13 AND KaNaPi 12 as chroot (instead of docker) (sbs/bbs/cli)
  - [ ] + .iso image
- [ ] ***Perhaps*** distribute gui chroot/image.
- [ ] ~Obsolete `pkg` or~ host new binary packages.
- [x] Switch to codeberg (github is getting worse and worse)

## Documentation - in case I get dementia


# not really TODO, just documentation for how to deal with old versions
- do not remove old apps/libs (keep them), just move them to new directories if needed
- [ ] ~archive old apps?~
- [ ] ~create archive directories?~
