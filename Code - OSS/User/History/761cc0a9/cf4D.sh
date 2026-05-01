#!/bin/bash

# Workspace für das Dashboard
hyprctl dispatch workspace 5

# 1. Maus-basiertes Tiling TEMPORÄR ausschalten
hyprctl keyword input:follow_mouse 0
hyprctl keyword misc:disable_autosplit true
hyprctl keyword dwindle:preserve_split true

sleep 0.2

# 2. Fenster in richtiger Reihenfolge öffnen

kitty --override font_size=12 -e fastfetch &
sleep 0.3

kitty --override font_size=9 -e btop &
sleep 0.3
hyprctl dispatch layoutmsg splitright

kitty --override font_size=12 -e cmatrix &
sleep 0.3
hyprctl dispatch layoutmsg splitdown

kitty --override font_size=12 -e cava &
sleep 0.3
hyprctl dispatch layoutmsg splitright

kitty --override font_size=1 -e pipes.sh &
sleep 0.3
hyprctl dispatch layoutmsg splitright
hyprctl dispatch layoutmsg splitdown

kitty --override font_size=12 -e tty-clock -c -C 2 &
sleep 0.3
hyprctl dispatch layoutmsg splitdown

# 3. Maus-basiertes Tiling wieder AKTIVIEREN
hyprctl keyword input:follow_mouse 1
hyprctl keyword misc:disable_autosplit false
hyprctl keyword dwindle:preserve_split false
