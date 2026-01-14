#!/usr/bin/env bash
set -euo pipefail

out="$(rivalcfg --battery-level 2>/dev/null || true)"

pct="$(printf "%s" "$out" | grep -Eo '[0-9]{1,3}' | head -n1 || true)"

if [[ -z "${pct:-}" ]] || (( pct < 0 )) || (( pct > 100 )); then
  printf '{"text":"󰍽 ?%%","tooltip":"Prime Wireless: battery not available (check connection)","class":"unknown"}\n'
  exit 0
fi

cls="high"
if (( pct <= 15 )); then cls="critical"
elif (( pct <= 30 )); then cls="low"
elif (( pct <= 60 )); then cls="medium"
fi

printf '{"text":"󰍽  %d%%","tooltip":"SteelSeries Prime Wireless\\nBattery: %d%%","class":"%s","percentage":%d}\n' \
  "$pct" "$pct" "$cls" "$pct"
