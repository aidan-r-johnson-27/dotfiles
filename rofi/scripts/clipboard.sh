#!/usr/bin/env bash
# Clipboard history (text and images) via cliphist.
sel=$(cliphist list | rofi -dmenu -i -display-columns 2) || exit 0
cliphist decode <<<"$sel" | wl-copy
