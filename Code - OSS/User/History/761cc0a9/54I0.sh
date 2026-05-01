#!/bin/bash

# Bildschirmauflösung anpassen!
W=1920
H=1080

HALF_W=$((W / 2))
HALF_H=$((H / 2))

# Funktion zum Starten eines Fensters
start_win() {
    kitty --override font_size=$1 -e bash -c "$2" &
    sleep 0.25
    hyprctl dispatch togglefloating
    hyprctl dispatch movewindowpixel exact $3 $4
    hyprctl dispatch resizeactive exact $5 $6
}

########################################
# OBERES LINKES TERMINAL – fastfetch
########################################
start_win 16 "fastfetch" \
    0 0 \
    $HALF_W $HALF_H

########################################
# OBERES RECHTES TERMINAL – btop
########################################
start_win 16 "btop" \
    $HALF_W 0 \
    $HALF_W $HALF_H

########################################
# UNTERES RECHTES TERMINAL – cava
########################################
start_win 14 "cava" \
    $HALF_W $HALF_H \
    $HALF_W $HALF_H

########################################
# UNTERES LINKES TERMINAL – cmatrix
########################################
start_win 14 "cmatrix" \
    0 $HALF_H \
    $HALF_W $HALF_H

########################################
# pipes.sh oben (links unten daneben)
########################################
start_win 14 "pipes.sh" \
    $((HALF_W - 300)) $HALF_H \
    300 $((HALF_H / 2))

########################################
# tty-clock unten
########################################
start_win 14 "tty-clock -c -C 2" \
    $((HALF_W - 300)) $((HALF_H + HALF_H / 2)) \
    300 $((HALF_H / 2))
