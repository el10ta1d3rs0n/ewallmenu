#!/bin/sh

mainfolder="$HOME/.config/ewallmenu"

if [ "$1" = "set-dir" ]; then
	dir="${2%/}"
	mkdir -p "$mainfolder"
	echo "$dir fill" > "$mainfolder/wallpaper.setting"
	first_wall=$(ls -1 "$dir" | head -1)
	mode=$(awk '{ print $2; exit }' "$mainfolder/wallpaper.setting")
	echo "$dir/$first_wall" > "$mainfolder/wallpaper.current"
	wcw=$(cat "$mainfolder/wallpaper.current")
	pkill -x swaybg 2>/dev/null
	swaybg -o '*' -i "$wcw" -m "$mode" >/dev/null 2>&1 &

elif [ "$1" = "change" ]; then
	dir=$(awk '{print $1; exit}' "$mainfolder/wallpaper.setting")
	dir="${dir%/}"
	mrc=$(awk '{print $2; exit}' "$mainfolder/wallpaper.setting")
	wallpapers=$(ls -1 "$dir" | fuzzel --dmenu)
	[ -z "$wallpapers" ] && exit 0
	echo "$dir/$wallpapers" > "$mainfolder/wallpaper.current"
	wcw=$(cat "$mainfolder/wallpaper.current")
	pkill -x swaybg 2>/dev/null
	swaybg -o '*' -i "$wcw" -m "$mrc" >/dev/null 2>&1 &

elif [ "$1" = "mode" ]; then
	modeoption=$(printf "stretch\nfit\nfill\ncenter\ntile\nsolid_color" | fuzzel --dmenu)
	[ -z "$modeoption" ] && exit 0
	currentdir=$(awk '{ print $1; exit }' "$mainfolder/wallpaper.setting")
	currentdir="${currentdir%/}"
	echo "$currentdir $modeoption" > "$mainfolder/wallpaper.setting"
	pkill -x swaybg 2>/dev/null
	wcw=$(cat "$mainfolder/wallpaper.current")
	swaybg -o '*' -i "$wcw" -m "$modeoption" >/dev/null 2>&1 &

elif [ "$1" = "restore" ]; then
	rmd=$(awk '{print $2; exit}' "$mainfolder/wallpaper.setting")
	wallpaperpath=$(cat "$mainfolder/wallpaper.current")
	[ -z "$wallpaperpath" ] || [ ! -f "$wallpaperpath" ] && exit 1
	pkill -x swaybg 2>/dev/null
	swaybg -o '*' -i "$wallpaperpath" -m "$rmd" >/dev/null 2>&1 &

else
	echo "$0 <set-dir|change|mode|restore>"
	echo "set-dir: Set the wallpaper folder"
	echo "change: Change the wallpaper"
	echo "mode: change the wallpaper mode"
	echo "restore: Set the Restore Wallaper "
fi
