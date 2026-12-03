# Golden Era

The dots to recreate my rice for the Hyprland space ricing competition.
This is a theme to recreate the look and not my actual dotfiles.

If I missed something, feel free to open an issue :)

Media files are not included.

[Video Link](https://mega.nz/embed/gTRjXJTa#UEVumpCyvSEbVBdZ1CItJqbUKCU6_VPlpMXM3C0-Bxc!1a)

[![Watch the video](./golden%20era%20screenshot.png)](https://mega.nz/embed/gTRjXJTa#UEVumpCyvSEbVBdZ1CItJqbUKCU6_VPlpMXM3C0-Bxc!1a)

## Install the Hyprland theme

Use this with an existing Hyprland Lua configuration (0.55 or later). It
installs the Golden Era borders, gaps, rounded corners, shadows, blur, and
animations. Wallpaper, Waybar, and other application themes are installed
separately.

Clone the repository and run the installer from the checkout.

```sh
git clone https://github.com/vdawg-git/space_dots.git
cd space_dots
bash install.sh
```

The installer copies the theme to `${XDG_CONFIG_HOME:-$HOME/.config}/hypr`
and refuses to overwrite a different file. If your Hyprland config is in a
custom location, pass the directory containing your Lua config as the first
argument to `install.sh`.

Add this line at the end of your active `hyprland.lua` so the theme takes
precedence over earlier appearance settings.

```lua
require("golden-era")
```

Run `hyprctl reload` and check `hyprctl configerrors`. To disable the theme,
remove the `require` line and reload again.
