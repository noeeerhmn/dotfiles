#!/bin/sh

case "$1" in
next)
  mpc next
  ;;
pause)
  mpc toggle
  ;;
back)
  mpc prev
  ;;
esac

song=$(mpc current)
covertmp="/tmp/mpd-cover-$$.png"

if [ -n "$song" ]; then
  songfile=$(mpc --format '%file%' current)

  mpc readpicture "$songfile" >"$covertmp" 2>/dev/null

  if [ -s "$covertmp" ]; then
    icon="$covertmp"
  else
    icon="audio-x-generic"
  fi

  dunstify -a "mpd" -u low -i "$icon" -h string:x-dunst-stack-tag:mpd \
    "Now Playing" "$song"

  # bersihin file lama biar /tmp nggak numpuk, tunggu dikit biar dunst sempat baca dulu
  (sleep 5 && rm -f "$covertmp") &
else
  dunstify -a "mpd" -u low -i "audio-x-generic" -h string:x-dunst-stack-tag:mpd \
    "MPD" "Stopped / No track"
fi
