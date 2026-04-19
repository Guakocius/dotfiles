#!/usr/bin/env bash

MAIN="DP-3"
DIR="$HOME/Pictures/wallpapers/wallpaper-rotation"
#STATE="$HOME/.cache/hyprpaper_last_wallpaper"

#mapfile -t WALLS < <(find "$DIR" -type f \( \
#    -iname "*.png" -o \
#    -iname "*.jpg" -o \
#    -iname "*.jpeg" -o \
#    -iname "*.webp" \
#\))

# if none are found, exit
#[[ ${#WALLS[@]} -eq 0 ]] && exit 1

# read last wallpaper
#LAST=""
#[[ -f "$STATE" ]] && LAST=$(cat "$STATE")

# pick a different wallpaper
#while :; do
#    WALL="${WALLS[RANDOM % ${#WALLS[@]}]}"
#    [[ "$WALL" != "$LAST" ]] && break
#done

WALL=$(find "$DIR" -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \) | shuf -n 1)
#preload = ~/Pictures/wallpapers/astolfo
hyprctl hyprpaper wallpaper "$MAIN,$WALL,cover"

# remember wallpaper
#echo "$WALL" > "$STATE"

sleep 600
exec "$0"
