# Support
The support for application icons has been added in kanapi 0.12.
Tt is not a part of the `settings` and the icon directory must be generated manually.

# HowTo
To prepare the icon directory go to the `kanapi_system/scripts` directory and run `./update_hicolor`.
The script will remove the old `/kanapi_VER/icons` directory and will copy all icons from all packages into the new directory.

It is recommended to link the `/kanapi_VER/icons/hicolor` directory into
`~/.icons/hicolor` or `/usr/share/icons/hicolor` for compatibility sake.
```sh
mkdir -p ~/.icons
ln -sf /kanapi_0.13/icons/hicolor ~/.icons
```
Replace `~/.icons` with `/usr/share/icons` to link the icons there.

# Fixes
It is highly recommended to install `librsvg` from `gui` to make `*.svg` icons work.

After installing `librsvg` it is important to refresh the `gdk-pixbuf` cache by running
```sh
gdk-pixbuf-query-loaders --update-cache
```

Sometimes the icon-cache also must be updated, which can be done by running
```sh
gtk-update-icon-cache -f ~/.icons/hicolor
```

To set the proper icon theme for gtk use:
```sh
gsettings set org.gnome.desktop.interface icon-theme 'hicolor'
```
