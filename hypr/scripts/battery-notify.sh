#!/usr/bin/env bash
# Warn once at 20%, 10% and 5% while discharging.
bat=$(ls -d /sys/class/power_supply/BAT* 2>/dev/null | head -n1)
[ -n "$bat" ] || exit 0
pidof -o $$ -x battery-notify.sh >/dev/null && exit 0

last=101
while sleep 60; do
  cap=$(<"$bat/capacity"); st=$(<"$bat/status")
  if [ "$st" != Discharging ]; then last=101; continue; fi
  for lvl in 5 10 20; do
    if [ "$cap" -le "$lvl" ] && [ "$last" -gt "$lvl" ]; then
      urg=normal; [ "$lvl" -le 10 ] && urg=critical
      notify-send -a battery -u "$urg" "battery ${cap}%" "plug in soon"
      last=$lvl
      break
    fi
  done
done
