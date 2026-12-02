#!/usr/bin/env bash
# Lid handling. On its own, logind suspends (and hypridle locks before sleep).
# With an external monitor attached, logind ignores the lid (HandleLidSwitchDocked=ignore),
# so here we just turn the built-in panel off and back on.
panel=$(hyprctl monitors -j | jq -r '.[] | select(.name | test("^eDP")) | .name' | head -n1)
count=$(hyprctl monitors -j | jq length)
[ -n "$panel" ] && [ "$count" -gt 1 ] || exit 0

case $1 in
  close) hyprctl dispatch "hl.dsp.dpms({ action = \"off\", monitor = \"$panel\" })" ;;
  open)  hyprctl dispatch "hl.dsp.dpms({ action = \"on\", monitor = \"$panel\" })" ;;
esac
