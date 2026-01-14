#!/usr/bin/bash
set -euo pipefail

export niedziela=$(curl -s "https://jakitydzien.pl/api/?type=json&api_key=cb01cde96fa2e2ddd437656a92c2da98&include_sunday_type=true" | jq -r .niedziela)

if [[ "$niedziela" == "handlowa" ]]; then
  printf '{"text":"","class":"green","tooltip":"Niedziela handlowa! :)"}\n'
else
  printf '{"text":"","class":"red", "tooltip":"Niedziela niehandlowa... :("}\n'
fi