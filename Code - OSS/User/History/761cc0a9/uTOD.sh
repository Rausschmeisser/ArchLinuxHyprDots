#!/bin/bash

# Bildschirmauflösung anpassen!
SCREEN_W=1920
SCREEN_H=1080

# Terminalgröße
HALF_W=$((SCREEN_W / 2))
HALF_H=$((SCREEN_H / 2))

########################################
# OBERES LINKES TERMINAL – fastfetch
########################################
kitty --config <(echo "font_size 16") -e fastfetch &
sleep 0.2
hyprctl dispatch movewindowpixel exact 0 0
hyprctl dispatch resizeactive exact $HALF_W $HALF_H

########################################
# OBERES RECHTES TERMINAL – btop
########################################
kitty --config <(echo "font_size 16") -e btop &
sleep 0.2
hyprctl dispatch movewindowpixel exact $HALF_W 0
hyprctl dispatch resizeactive exact $HALF_W $HALF_H

########################################
# UNTERES RECHTES TERMINAL – cava
########################################
kitty --config <(echo "font_size 14") -e cava &
sleep 0.2
hyprctl dispatch movewindowpixel exact $HALF_W $HALF_H
hyprctl dispatch resizeactive exact $HALF_W $HALF_H

########################################
# UNTERES LINKES TERMINAL – cmatrix
########################################
kitty --config <(echo "font_size 14") -e cmatrix &
sleep 0.2
hyprctl dispatch movewindowpixel exact 0 $HALF_H
hyprctl dispatch resizeactive exact $HALF_W $HALF_H

########################################
# ZWEI TERMINALS RECHTS NEBEN CMATRIX
########################################

# pipes.sh oben
kitty --config <(echo "font_size 14") -e bash -c "pipes.sh" &
sleep 0.2
hyprctl dispatch movewindowpixel exact $((HALF_W - 300)) $HALF_H
hyprctl dispatch resizeactive exact 300 $((HALF_H / 2))

# tty-clock unten
kitty --config <(echo "font_size 14") -e tty-clock -c -C 2 &
sleep 0.2
hyprctl dispatch movewindowpixel exact $((HALF_W - 300)) $((HALF_H + HALF_H / 2))
hyprctl dispatch resizeactive exact 300 $((HALF_H / 2))
