#!/bin/bash

WALLDIR="$HOME/.config/hypr/wallpaper"

# zufällige Datei auswählen
RANDOM_WALL=$(find "$WALLDIR" -type f \( -name "*.png" -o -name "*.jpg" \) | shuf -n 1)

# kurz warten, damit hyprpaper sicher läuft
sleep 0.5

# zufälliges Wallpaper auf beide Monitore setzen
hyprctl hyprpaper wallpaper "HDMI-A-1,$RANDOM_WALL"
hyprctl hyprpaper wallpaper "eDP-1,$RANDOM_WALL"
