#!/usr/bin/env bash
# Minimal Hyprland setup for a "minimal" archinstall profile.
set -euo pipefail
cd "$(dirname "$0")"

sudo pacman -S --needed --noconfirm \
  hyprland xdg-desktop-portal-hyprland hyprpolkitagent \
  kitty wofi waybar ttf-jetbrains-mono noto-fonts noto-fonts-emoji \
  pipewire pipewire-pulse wireplumber brightnessctl \
  mako libnotify grim slurp wl-clipboard cliphist hyprlock hypridle \
  playerctl pavucontrol hyprsunset gnome-themes-extra

mkdir -p ~/.config
for d in hypr mako waybar kitty wofi gtk-3.0 gtk-4.0; do
  t=~/.config/$d
  [ -e "$t" ] && [ ! -L "$t" ] && mv "$t" "$t.bak.$(date +%s)"
  ln -sfn "$PWD/$d" "$t"
done

# Auto-start Hyprland on login at tty1 (start-hyprland is the supported launcher)
line='[ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = /dev/tty1 ] && exec start-hyprland'
touch ~/.bash_profile
sed -i '/exec Hyprland$/d' ~/.bash_profile
grep -qF "$line" ~/.bash_profile || echo "$line" >> ~/.bash_profile

echo "Done. Log out and back in on tty1."
