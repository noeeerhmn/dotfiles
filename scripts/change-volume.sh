#!/bin/sh

get_vol() {
  pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | head -1
}

case "$1" in
up)
  vol=$(get_vol)
  if [ "$vol" -ge 100 ]; then
    pactl set-sink-volume @DEFAULT_SINK@ 100%
  else
    pactl set-sink-volume @DEFAULT_SINK@ +1%
  fi
  ;;
down)
  pactl set-sink-volume @DEFAULT_SINK@ -1%
  ;;
mute)
  pactl set-sink-mute @DEFAULT_SINK@ toggle
  ;;
esac

vol=$(get_vol)
ismuted=$(pactl get-sink-mute @DEFAULT_SINK@ | grep -oP '(?<=Mute: )\w+')

if [ "$ismuted" = "yes" ]; then
  icon="audio-volume-muted"
  text="Muted"
else
  if [ "$vol" -ge 100 ]; then
    icon="audio-volume-overamplified"
  elif [ "$vol" -ge 50 ]; then
    icon="audio-volume-high"
  elif [ "$vol" -ge 1 ]; then
    icon="audio-volume-low"
  else
    icon="audio-volume-muted"
  fi
  text="Volume: ${vol}%"
fi

dunstify -a "changevolume" -u low -i "$icon" \
  -h int:value:"$vol" \
  -h string:x-dunst-stack-tag:volume \
  "$text"
