#!/usr/bin/env bash
# Volume / mic / brightness change, shown as a swaync notification with a progress bar.
case $1 in
  up)    wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ ;;
  down)  wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
  mute)  wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
  mic)   wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle ;;
  bup)   brightnessctl -q s 5%+ ;;
  bdown) brightnessctl -q s 5%- ;;
esac

case $1 in
  b*)  v=$(( $(brightnessctl g) * 100 / $(brightnessctl m) )); t="brightness" ;;
  mic) o=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@)
       v=$(awk '{print int($2*100+0.5)}' <<<"$o"); t="microphone"
       [[ $o == *MUTED* ]] && t="microphone muted" ;;
  *)   o=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
       v=$(awk '{print int($2*100+0.5)}' <<<"$o"); t="volume"
       [[ $o == *MUTED* ]] && t="volume muted" ;;
esac

notify-send -a osd -u low -t 1200 \
  -h string:x-canonical-private-synchronous:osd -h int:value:"$v" "$t" "$v%"
