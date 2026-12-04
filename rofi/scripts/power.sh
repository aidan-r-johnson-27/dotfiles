#!/usr/bin/env bash
# Power menu.
c=$(printf 'lock\nsuspend\nlogout\nreboot\nshutdown\n' | rofi -dmenu -i -l 5) || exit 0
case $c in
  lock)     loginctl lock-session ;;
  suspend)  systemctl suspend ;;
  logout)   hyprctl dispatch 'hl.dsp.exit()' ;;
  reboot)   systemctl reboot ;;
  shutdown) systemctl poweroff ;;
esac
