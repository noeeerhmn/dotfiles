#!/bin/sh

case "$1" in
up)
  brightnessctl set 1%+
  ;;
down)
  brightnessctl set 1%-
  ;;
esac

max=$(brightnessctl max)
cur=$(brightnessctl get)
pct=$((cur * 100 / max))

if [ "$pct" -lt 30 ]; then
  icon="display-brightness-low"
elif [ "$pct" -lt 70 ]; then
  icon="display-brightness-medium"
else
  icon="display-brightness-high"
fi

dunstify -a "changebrightness" -u low -i "$icon" \
  -h int:value:"$pct" \
  -h string:x-dunst-stack-tag:brightness \
  "Brightness: ${pct}%"
