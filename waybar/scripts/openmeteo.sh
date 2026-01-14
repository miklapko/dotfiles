#!/usr/bin/env bash
set -euo pipefail

LAT="0"
LON="0"

json="$(curl -fsS "https://api.open-meteo.com/v1/forecast?latitude=${LAT}&longitude=${LON}&current_weather=true&timezone=auto")"

temp="$(jq -r '.current_weather.temperature // empty' <<<"$json" | xargs)"
code="$(jq -r '.current_weather.weathercode // empty' <<<"$json" | xargs)"

[[ -z "$temp" ]] && temp="?"
[[ -z "$code" ]] && code="-1"

# Day/Night by system time: 07-19 = day, otherwise night
hour="$(date +%H)"
is_day=0
if (( 10#$hour >= 7 && 10#$hour < 19 )); then
  is_day=1
fi

icon="$(
  case "$code" in
    0) # clear
      if (( is_day )); then echo "󰖙"; else echo "󰖔"; fi
      ;;
    1|2|3) # partly cloudy
      if (( is_day )); then echo "󰖕"; else echo "󰼱"; fi
      ;;
    45|48) echo "󰖑" ;;                     # fog
    51|53|55|56|57) echo "󰖗" ;;            # drizzle
    61|63|65|66|67|80|81|82) echo "󰖖" ;;   # rain / showers
    71|73|75|77|85|86) echo "󰖘" ;;         # snow
    95|96|99) echo "󰖓" ;;                  # thunderstorm
    *) echo "󰼯" ;;                          # unknown
  esac
)"

case "${1:-}" in
  temp) printf "%s\n" "$temp" ;;
  desc) printf "%s\n" "$icon" ;;
  *)    printf "%s°C  %s\n" "$temp" "$icon" ;;
esac
