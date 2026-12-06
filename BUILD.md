# Build KaNaPi 0.13 on Linux Mint 22.3 as root

## Install packages

- flex, gcc, g++, bison, automake, libtool, meson-1.7

## Preparing steps

```
mkdir /kanapi_build
cd /kanapi_build
git clone https://codeberg.org/jdanecki/kanapi
mkdir -p /kanapi_0.13/bin
ln -s /kanapi_build/kanapi/kanapi_system/scripts/pkg_kanapi /kanapi_0.13/bin
mkdir /root/src
```

## Build packages from specific layer

See directory kanapi_system for layer name

```
cd /kanapi_build/kanapi/kanapi_system/<layer_name>/build
./install <layer_name>
```

