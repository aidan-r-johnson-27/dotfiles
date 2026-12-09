#!/usr/bin/env bash
# NordVPN Chicago indicator, driven by the NetworkManager OpenVPN connection below.
# "vpn.sh toggle" connects or disconnects.
lock_on=$'\U000f033e'  # Nerd Font closed lock, shown when connected.
lock_off=$'\U000f033f'  # Nerd Font open lock, shown when off or connecting.
conn=nord-chicago  # NetworkManager connection imported from ~/nordvpn/chicago.

if ! nmcli -t -f NAME con show | grep -qx "$conn"; then  # Not imported yet, so hide the button.
  echo '{"text":""}'; exit
fi
state=$(nmcli -t -f NAME,STATE con show --active | awk -F: -v name="$conn" '$1 == name {print $2}')  # Empty, activating or activated.

if [ "$1" = toggle ]; then
  if [ -n "$state" ]; then  # Connected or connecting, so take it down.
    nmcli con down "$conn" >/dev/null 2>&1
  else
    pkill -RTMIN+8 waybar  # Show the connecting state while nmcli blocks.
    if ! err=$(nmcli con up "$conn" 2>&1); then  # Bad credentials or no route to the server.
      notify-send "VPN failed" "$err"
    fi
  fi
  pkill -RTMIN+8 waybar; exit
fi

if [ "$state" = activated ]; then
  echo '{"text":"'"$lock_on"'","class":"on","tooltip":"nordvpn: chicago"}'
elif [ "$state" = activating ]; then
  echo '{"text":"'"$lock_off"'","class":"off","tooltip":"nordvpn: connecting…"}'
else
  echo '{"text":"'"$lock_off"'","class":"off","tooltip":"nordvpn: disconnected"}'
fi
