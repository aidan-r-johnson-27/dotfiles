#!/usr/bin/env bash
# Power-saving mode for an always-on machine: locks, blanks the screen and holds the power-saver
# profile until you unlock. Suspend is blocked meanwhile, so downloads, SSH and the like keep running.
pidof hyprlock >/dev/null && exit 0  # Already locked, so there is nothing to enter.

(
  sleep 2  # Seconds for the lock to draw and the mouse to settle, since any movement wakes the screen.
  pidof hyprlock >/dev/null && hyprctl dispatch 'hl.dsp.dpms({ action = "off" })'  # Never blank an unlocked session.
) >/dev/null 2>&1 &

run=(systemd-inhibit --what=sleep --who="Power saving" --why="Always-on machine" hyprlock)  # Blocks suspend, but not hypridle's screen-off.
if command -v powerprofilesctl >/dev/null; then  # Without the daemon, still lock and blank.
  run=(powerprofilesctl launch -p power-saver -- "${run[@]}")  # The previous profile returns when hyprlock exits.
fi
"${run[@]}"
