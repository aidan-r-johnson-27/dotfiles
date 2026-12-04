#!/usr/bin/env bash
# Screenshot to ~/Pictures/Screenshots and the clipboard. Usage: screenshot.sh area|full
d="$(xdg-user-dir PICTURES 2>/dev/null || echo ~/Pictures)/Screenshots"
mkdir -p "$d"
f="$d/$(date +%Y%m%d-%H%M%S).png"
if [ "$1" = area ]; then
  g=$(slurp -b 00000066 -c f2f2f2ff -w 1) || exit 0
  grim -g "$g" "$f"
else
  grim "$f"
fi
wl-copy < "$f" && notify-send -a screenshot -i "$f" "screenshot" "saved and copied"
