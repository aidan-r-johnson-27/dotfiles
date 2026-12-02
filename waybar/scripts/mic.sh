#!/usr/bin/env bash
# Mic indicator: dim when muted, bright when live; click toggles mute.
o=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null) || { echo '{"text":""}'; exit; }
if [[ $o == *MUTED* ]]; then
  echo '{"text":"","class":"muted","tooltip":"mic muted"}'
else
  echo '{"text":"","class":"live","tooltip":"mic live"}'
fi
