#!/bin/sh
c=$(printf 'lock\nsuspend\nlogout\nreboot\nshutdown' | wofi --dmenu -p power -L 6) || exit 0
case $c in
  lock)     loginctl lock-session ;;
  suspend)  systemctl suspend ;;
  logout)   hyprctl dispatch 'hl.dsp.exit()' ;;
  reboot)   systemctl reboot ;;
  shutdown) systemctl poweroff ;;
esac
