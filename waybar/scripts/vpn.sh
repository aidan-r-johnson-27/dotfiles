#!/usr/bin/env bash
# NordVPN indicator. "vpn.sh toggle" connects or disconnects.
command -v nordvpn >/dev/null || { echo '{"text":""}'; exit; }
s=$(nordvpn status 2>/dev/null)
if [ "$1" = toggle ]; then
  if grep -q "Status: Connected" <<<"$s"; then nordvpn disconnect; else nordvpn connect; fi >/dev/null
  pkill -RTMIN+8 waybar; exit
fi
if grep -q "Status: Connected" <<<"$s"; then
  srv=$(awk -F': ' '/Hostname|Server/ {print $2; exit}' <<<"$s")
  city=$(awk -F': ' '/City/ {print $2}' <<<"$s")
  echo "{\"text\":\"\",\"class\":\"on\",\"tooltip\":\"nordvpn: $city\\n$srv\"}"
else
  echo '{"text":"","class":"off","tooltip":"nordvpn: disconnected"}'
fi
