#!/bin/bash

WALLDIR="$HOME/.config/hypr/wallpaper"
RANDOM_WALL=$(find "$WALLDIR" -type f \( -name "*.png" -o -name "*.jpg" \) | shuf -n 1)

sleep 0.5

hyprctl hyprpaper wallpaper "HDMI-A-1,$RANDOM_WALL"
hyprctl hyprpaper wallpaper "eDP-1,$RANDOM_WALL"
