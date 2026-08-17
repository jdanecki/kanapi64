# Support
The support for xfce4 panel plugins is not present as of kanapi 0.13.
It has to be installed manually.

# HowTo
After installing any of the xfce4 plugins avaible in `xfce`, it must be linked to the xfce4-panel prefix.
The usual path for panel plugin libraries is `PLUGIN PREFIX/lib/xfce4/panel/plugins` or `PLUGIN PREFIX/lib64/xfce4/panel/plugins`.
The usual path for the plugin installation directory is `xfce4-panel PREFIX/lib/xfce4/panel/plugins`

After linking the `.so` located at the panel plugin library directory into the plugin installation directory,
the plugin should be avaible and usable with xfce4-panel. 

## Example
After installing xfce4-pulseaudio-plugin-0.5.1 with `./install xfce4-pulseaudio-plugin`:
```sh
ln -sf /kanapi_VER/packages/xfce4-pulseaudio-plugin-0.5.1/lib/xfce4/panel/plugins/libpulseaudio-plugin.so /kanapi_0.13/packages/xfce4-panel-4.20.8/lib/xfce4/panel/plugins/libpulseaudio-plugin.so
```
