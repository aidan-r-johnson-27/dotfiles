#!/bin/sh
# Volume/brightness change + notification with progress bar
case $1 in
  up)    wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ ;;
  down)  wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
  mute)  wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
  bup)   brightnessctl -q s 5%+ ;;
  bdown) brightnessctl -q s 5%- ;;
esac
case $1 in
  b*) v=$(( $(brightnessctl g) * 100 / $(brightnessctl m) )); t=brightness ;;
  *)  o=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
      v=$(echo "$o" | awk '{print int($2*100+0.5)}'); t=volume
      case $o in *MUTED*) t="volume (muted)" ;; esac ;;
esac
notify-send -a osd -t 1200 -h string:x-canonical-private-synchronous:osd -h int:value:"$v" "$t" "$v%"
