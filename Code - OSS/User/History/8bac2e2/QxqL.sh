#!/bin/fish

WALLDIR="$HOME/Bilder/wallpapers"
RANDOM_WALL=$(find "$WALLDIR" -type f | shuf -n 1)

# Hyprpaper starten
hyprpaper &

# kurz warten, damit hyprpaper läuft
sleep 0.3

# zufälliges Wallpaper setzen
hyprctl hyprpaper wallpaper "eDP-1,$RANDOM_WALL"
