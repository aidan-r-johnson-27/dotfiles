#!/usr/bin/env bash
# Monochrome Hyprland setup for a "minimal" archinstall profile.
set -euo pipefail
cd "$(dirname "$0")"

pkgs=(
  # desktop
  hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk hyprpolkitagent
  hyprlock hypridle hyprsunset hyprpicker waybar wofi mako libnotify
  qt6-wayland gnome-themes-extra xdg-user-dirs xdg-utils
  # audio, brightness, media
  pipewire pipewire-pulse wireplumber pavucontrol brightnessctl playerctl
  # screenshots, clipboard
  grim slurp wl-clipboard cliphist
  # hardware
  bluez bluez-utils blueman power-profiles-daemon udiskie
  # fonts
  ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji
  # terminal
  kitty fish starship fzf zoxide eza bat yazi neovim btop fastfetch ripgrep fd man-db
)
systemctl is-enabled -q NetworkManager 2>/dev/null && pkgs+=(network-manager-applet)

sudo pacman -Sy
ok=(); for p in "${pkgs[@]}"; do
  if pacman -Si "$p" &>/dev/null; then ok+=("$p"); else echo "skipping missing package: $p"; fi
done
sudo pacman -S --needed --noconfirm "${ok[@]}"

sudo systemctl enable --now bluetooth.service power-profiles-daemon.service || true
xdg-user-dirs-update || true

mkdir -p ~/.config
for d in hypr mako waybar kitty wofi fish gtk-3.0 gtk-4.0 starship.toml; do
  t=~/.config/$d
  [ -e "$t" ] && [ ! -L "$t" ] && mv "$t" "$t.bak.$(date +%s)"
  ln -sfn "$PWD/$d" "$t"
done

# Auto-start Hyprland on login at tty1 (start-hyprland is the supported launcher)
line='[ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = /dev/tty1 ] && exec start-hyprland'
touch ~/.bash_profile
sed -i '/exec Hyprland$/d' ~/.bash_profile
grep -qF "$line" ~/.bash_profile || echo "$line" >> ~/.bash_profile

echo "Done. Reboot, then log in on tty1."
