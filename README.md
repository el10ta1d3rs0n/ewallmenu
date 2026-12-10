# EWallMenu

A lightweight POSIX shell script for managing wallpapers on Wayland. EWallMenu uses `swaybg` to display wallpapers and `fuzzel` to provide an interactive image picker and display-mode menu.

## Features

- Set a directory of wallpapers
- Choose a wallpaper interactively
- Change the wallpaper display mode
- Restore the currently selected wallpaper

## Requirements

- POSIX-compatible shell
- `swaybg`
- `fuzzel`
- `awk`, `ls`, and `pkill`

## Installation

Save the script as `ewallmenu`, then make it executable:

```sh
chmod +x ewallmenu
```

Place it somewhere in your `PATH`, or run it from its directory.

## Usage

```sh
ewallmenu set-dir /path/to/wallpapers
ewallmenu change
ewallmenu mode
ewallmenu restore
```

- `set-dir` sets the wallpaper directory and applies its first listed image.
- `change` opens a menu for selecting a wallpaper.
- `mode` opens a menu for choosing the display mode.
- `restore` reapplies the saved wallpaper.

Available display modes are `stretch`, `fit`, `fill`, `center`, `tile`, and `solid_color`.

## Settings

EWallMenu stores its settings and current wallpaper path in:

```text
~/.config/ewallmenu/
```

## POSIX REPLACMENT FOR EWALLCYCLE

People Who want POSIX shell scripting wallpaper menu can use this. This is the direct Replacement of [EWALLCYCLE](https://github.com/el10ta1d3rs0n/EWallCycle). If you find this hard, you can use EWALLCYCLE - Made in C.

## Notes

The script is intended for a simple wallpaper setup. Directory paths containing spaces may not work correctly with the current settings format. If you can make change then update it.
