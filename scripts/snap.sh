#!/usr/bin/env bash

mkdir -p "$HOME/Pictures"

FILE="$HOME/Pictures/Screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

xfce4-screenshooter --region --save "$FILE"

if [ -f "$FILE" ]; then
    xclip -selection clipboard -t image/png -i "$FILE"
    ristretto "$FILE" &
else
    notify-send "Screenshot" "Screenshot was not saved."
fi
