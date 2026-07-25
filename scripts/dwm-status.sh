#!/bin/sh

# Statusbar script buat DWM - tanpa status2d
# Format: VOL | TEMP | DATE

# Volume (pakai pamixer, sesuai stack audio yang udah kamu pilih)
get_vol() {
  vol=$(pamixer --get-volume 2>/dev/null)
  muted=$(pamixer --get-mute 2>/dev/null)
  if [ "$muted" = "true" ]; then
    echo "MUTE"
  elif [ -n "$vol" ]; then
    echo "${vol}%"
  else
    echo "N/A"
  fi
}

# Suhu CPU (baca langsung dari /sys, nggak butuh lm-sensors)
# Cari path hwmon k10temp sekali di awal biar nggak nyari ulang tiap loop
K10TEMP_PATH=""
for hwmon in /sys/class/hwmon/hwmon*; do
  if [ -f "$hwmon/name" ] && [ "$(cat "$hwmon/name")" = "k10temp" ]; then
    K10TEMP_PATH="$hwmon/temp1_input"
    break
  fi
done

get_temp() {
  if [ -n "$K10TEMP_PATH" ] && [ -r "$K10TEMP_PATH" ]; then
    raw=$(cat "$K10TEMP_PATH")
    temp=$((raw / 1000))
    echo "${temp}°C"
  else
    echo "N/A"
  fi
}

# Tanggal + jam
get_date() {
  date "+%a %d %b %H:%M"
}

while true; do
  VOL=$(get_vol)
  TEMP=$(get_temp)
  DATE=$(get_date)

  xsetroot -name " Vol $VOL  +$TEMP  $DATE "

  sleep 2
done
