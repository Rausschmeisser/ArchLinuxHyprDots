#!/bin/bash

# Workspace für das Dashboard
hyprctl dispatch workspace 5

sleep 0.2

# 1. FASTFETCH (oben links)
kitty --override font_size=12 -e fastfetch &
sleep 0.3

# 2. BTOP (oben rechts)
kitty --override font_size=9 -e btop &
sleep 0.3
hyprctl dispatch layoutmsg splitright

# 3. CMATRIX (unten links)
kitty --override font_size=12 -e cmatrix &
sleep 0.3
hyprctl dispatch layoutmsg splitdown

# 4. CAVA (unten rechts)
kitty --override font_size=12 -e cava &
sleep 0.3
hyprctl dispatch layoutmsg splitright

# 5. pipes.sh (unten links – kleiner Bereich)
kitty --override font_size=1 -e pipes.sh &
sleep 0.3
hyprctl dispatch layoutmsg splitright
hyprctl dispatch layoutmsg splitdown

# 6. tty-clock (unter pipes.sh)
kitty --override font_size=12 -e tty-clock -c -C 2 &
sleep 0.3
hyprctl dispatch layoutmsg splitdown
