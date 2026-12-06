# KaNaPi project for x86_64 architecture

The main goal of this project is to create a functioning operating system based on Linux kernel
and free software for use at home.

Current phase: Beta

Versions: 

* development - v0.13

License: GPL v.3

## KaNaPi components

* Sbs - small build system.
* Bbs - base build system, built on top of Sbs.
* Cli - command line tools built on top of Bbs.
* Sound - sound support for cli built on top of Cli.
### These components are released and versioned.
---
* Cbs - container build system, built on top of Cli. (deprecated)
* X11 - X11 support, libs, apps, built on top of Cli.
* Gui - Gtk2/3 and Qt support, libs built on top of X11.
* Apps - Applications and libs built on top of Gui.
* X Apps - (wip) Simple applications with no dependency on GTK/Qt. 
* Bluetooth - (wip) packages related to bluetooth.
### These components are rolling-release.

### You can mix the order of these components.
### Dependencies are not yet fully set up for all packages. Therefore there may be errors of missing dependencies.
### This can be fixed by building and installing the required packages (usually listed in the errors of the build process).

## Chroot rootfs tarball
A chroot rootfs tarball with CLI will be published soon.

## Docker images
#### This section is deprecated and only goes up to version 0.12!

The simplest way to try KaNaPi is to use docker images from docker hub.

* SBS image  - https://hub.docker.com/r/kanapi/kanapi-sbs
* BBS image  - https://hub.docker.com/r/kanapi/kanapi-bbs
* CLI image  - https://hub.docker.com/r/kanapi/kanapi-cli
* X11 image  - https://hub.docker.com/r/kanapi/kanapi-x11
* GUI image  - https://hub.docker.com/r/kanapi/kanapi-gui
* APPS image - https://hub.docker.com/r/kanapi/kanapi-apps

Docker image versions are described [here](doc/old/docker-images.md)

## Authors 

- Jacek Danecki
- Kamil Danecki
- Piotr Danecki

[Changelog](doc/changelog)

## Adding a new package to KaNaPi (for example to the apps component)

* In the git repository go to kanapi\_system/apps/packages
* Create directory for new package by running command

```
./create_directory <package_name> <package_version>
```

* Add URL to package repository by modifying <package_name>.kanapi file in
kanapi\_system/apps/packages/<package\_name>-<package\_version> directory

* Update EXT variable if needed in <package_name>.kanapi file. 

* Set BUILDTYPE variable to:
    * "autoconf" - package doesn't contain `./configure` but has autoconf files
    * "meson" - package has `meson.build`
    * "cmake" - package has `CMakeLists.txt`
    * "pip" - package is a pip package downloadable by `pip3`
    * "" (leave empty) - packages contains `./configure`

* Download package by calling command
```
cd kanapi_system/apps/build
./download <package_name>
```

* Prepare package sources by calling command

```
cd kanapi_system/apps/build
./prepare <package_name>
```

* Configure package  by calling command

```
cd kanapi_system/apps/build
./configure <package_name>
```

* Build package  by calling command

```
cd kanapi_system/apps/build
./build <package_name>
```

* Install package  by calling command

```
cd kanapi_system/apps/build
./install <package_name>
```

* Verify package installation by calling command

```
cd kanapi_system/apps/build
./verify <package_name>
```

* To get more info about other commands run

```
cd kanapi_system/apps/build
./help
```

* You can also build and install a package by only calling the commands below. The order of downloading, preparing, configuring, building, installing and verifying will be taken care of for you.
```
cd kanapi_system/apps/build
./install <package_name>
```


### Note: this can be done in different components than `apps`.
