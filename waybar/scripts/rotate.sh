#!/usr/bin/env bash
# Portrait toggle for the pivoting Dell U2422H on aidanSERVER (OptiPlex) only.
# Anywhere else, or with that monitor unplugged, the button hides itself.
# "rotate.sh toggle" flips it; the marker file makes hypr/lua/monitors.lua keep
# the rotation across config reloads.
desc="Dell Inc. DELL U2422H 9JZMF83"
turn=3   # 3 = 90° anticlockwise, 1 = 90° clockwise
mark=${XDG_STATE_HOME:-$HOME/.local/state}/hypr-vertical

[ "$(cat /etc/hostname 2>/dev/null)" = aidanSERVER ] || { echo '{"text":""}'; exit; }
cur=$(hyprctl monitors -j | jq -r --arg d "$desc" '.[] | select(.description == $d) | .transform')
[ -n "$cur" ] || { echo '{"text":""}'; exit; }

if [ "$1" = toggle ]; then
  if [ "$cur" = 0 ]; then t=$turn; mkdir -p "${mark%/*}"; touch "$mark"
  else t=0; rm -f "$mark"; fi
  hyprctl eval "hl.monitor({ output = \"desc:$desc\", mode = \"preferred\", position = \"auto\", scale = 1, transform = $t })" >/dev/null
  pkill -RTMIN+11 waybar; exit
fi

if [ "$cur" = 0 ]; then
  echo '{"text":"󰍹","class":"off","tooltip":"monitor: landscape (click for portrait)"}'
else
  echo '{"text":"󰍹","class":"on","tooltip":"monitor: portrait (click for landscape)"}'
fi
