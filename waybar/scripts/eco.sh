#!/usr/bin/env bash
# Eco mode: power-profiles-daemon "power-saver". "eco.sh toggle" switches it on/off;
# turning it off returns to whatever profile was active before (default balanced).
state=${XDG_STATE_HOME:-$HOME/.local/state}/eco-prev
command -v powerprofilesctl >/dev/null || { echo '{"text":""}'; exit; }
cur=$(powerprofilesctl get 2>/dev/null)

if [ "$1" = toggle ]; then
  if [ "$cur" = power-saver ]; then
    powerprofilesctl set "$(cat "$state" 2>/dev/null || echo balanced)"
  else
    mkdir -p "${state%/*}"; echo "$cur" > "$state"
    powerprofilesctl set power-saver
  fi
  pkill -RTMIN+9 waybar; exit
fi

if [ "$cur" = power-saver ]; then
  echo '{"text":"󰌪","class":"on","tooltip":"eco mode: on"}'
else
  echo "{\"text\":\"󰌪\",\"class\":\"off\",\"tooltip\":\"eco mode: off ($cur)\"}"
fi
