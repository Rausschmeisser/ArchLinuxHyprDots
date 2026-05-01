#!/bin/bash

# Dashboard Workspace
hyprctl dispatch workspace 5
sleep 0.2

# Maus-Tiling temporär deaktivieren
hyprctl keyword input:follow_mouse 0
hyprctl keyword misc:disable_autosplit true
hyprctl keyword dwindle:preserve_split true

sleep 0.2

########################################
# 1. BTOP (links oben)
########################################
kitty --override font_size=9 -e btop &
sleep 0.4

########################################
# 2. FASTFETCH (rechts oben)
########################################
kitty --override font_size=12 -e bash -c "/usr/bin/fastfetch; exec bash" &
sleep 0.4
hyprctl dispatch focuswindow "fastfetch"
hyprctl dispatch layoutmsg splitright

########################################
# 3. MATRIX (links unten)
########################################
kitty --override font_size=12 -e cmatrix &
sleep 0.4
hyprctl dispatch focuswindow "cmatrix"
hyprctl dispatch layoutmsg splitdown

########################################
# 4. CAVA (rechts unten)
########################################
kitty --override font_size=12 -e cava &
sleep 0.4
hyprctl dispatch focuswindow "cava"
hyprctl dispatch layoutmsg splitright

########################################
# 5. pipes.sh (klein links unten)
########################################
kitty --override font_size=1 -e pipes.sh &
sleep 0.4
hyprctl dispatch focuswindow "pipes.sh"
hyprctl dispatch layoutmsg splitright
hyprctl dispatch layoutmsg splitdown

########################################
# 6. tty-clock (unter pipes.sh)
########################################
kitty --override font_size=12 -e tty-clock -c -C 2 &
sleep 0.4
hyprctl dispatch focuswindow "tty-clock"
hyprctl dispatch layoutmsg splitdown

# Maus-Tiling wieder aktivieren
hyprctl keyword input:follow_mouse 1
hyprctl keyword misc:disable_autosplit false
hyprctl keyword dwindle:preserve_split false
