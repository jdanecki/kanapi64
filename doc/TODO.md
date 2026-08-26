## Movement
- [ ] Move xapps from x11 to apps (or create a new directory with xapps).

## Fix ./configure running ./configure on deps instead of ./install (fix weird build system behaviour)
- [ ] ./install would run ./install-deps (a new script) and then install the package (if there's no flag specified like `--no-deps` as an example)
- [ ] ./install-deps would install all dependencies, but it wouldn't install the package
- [ ] ./configure ./prepare etc wouldn't deal with dependencies

## Build
- [ ] wasi support in clang for firefox (???)
- [-] gtk+3 with gobject and introspection support.

## Publishing
- [ ] Release KaNaPi 13 AND KaNaPi 12 as chroot (instead of docker) (sbs/bbs/cli)
  - [ ] + .iso image
- [ ] ***Perhaps*** distribute gui chroot/image.
- [ ] ~Obsolete `pkg` or~ host new binary packages & fix `pkg`.

## Documentation - in case I get dementia

## New issues
- [ ] Check if `update_include` or `pkg_kanapi` is missing: alert the user and abort compilation.
- [ ] /init script seems to be broken: missing /dev mount, wrong version, home missing /.
- [ ] Add wifi scripts
