#!/usr/bin/env bash
# Stay awake: holds a systemd idle+sleep inhibitor, which hypridle respects
# (no lock, screen-off or idle suspend). "awake.sh toggle" switches it on/off.
pidf=${XDG_RUNTIME_DIR:-/tmp}/stay-awake.pid
running() { [ -f "$pidf" ] && kill -0 "$(cat "$pidf")" 2>/dev/null; }

if [ "$1" = toggle ]; then
  if running; then
    kill "$(cat "$pidf")"; rm -f "$pidf"
  else
    setsid systemd-inhibit --what=idle:sleep --who="Stay awake" --why="Waybar toggle" \
      sleep infinity >/dev/null 2>&1 &
    echo $! > "$pidf"
  fi
  pkill -RTMIN+10 waybar; exit
fi

if running; then
  echo '{"text":"󰅶","class":"on","tooltip":"stay awake: on"}'
else
  echo '{"text":"󰛊","class":"off","tooltip":"stay awake: off"}'
fi
