#!/bin/sh

dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"

file="$dir/screenshot-$(date +%Y%m%d-%H%M%S).png"

scrot "$file"

if [ -f "$file" ]; then
  dunstify -a "screenshot" -u low -i "$file" \
    "Screenshot saved" "$(basename "$file")"
else
  dunstify -a "screenshot" -u critical "Screenshot failed"
fi
