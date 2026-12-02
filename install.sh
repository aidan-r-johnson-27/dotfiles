#!/usr/bin/env bash
# Monochrome Hyprland dotfiles installer for Arch Linux. See DESIGN.md.
# Safe to re-run: packages use --needed, existing configs are backed up once.
set -euo pipefail
cd "$(dirname "$0")"
DOT=$PWD

say() { printf '\n\033[1m:: %s\033[0m\n' "$*"; }
[ "$(id -u)" -ne 0 ] || { echo "Run as your user, not root (sudo is used where needed)."; exit 1; }

# ---------------------------------------------------------------- packages
pkgs=(
  # desktop
  hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk hyprpolkitagent
  hyprlock hypridle hyprpicker waybar rofi rofi-emoji swaync libnotify
  qt6-wayland qt6ct breeze-icons gnome-themes-extra xdg-user-dirs xdg-utils
  # login
  sddm xorg-server
  # files
  dolphin archlinux-xdg-menu ffmpegthumbs
  # audio, brightness, media
  pipewire pipewire-pulse wireplumber pavucontrol brightnessctl playerctl
  # screenshots, clipboard
  grim slurp wl-clipboard cliphist jq
  # hardware
  networkmanager network-manager-applet bluez bluez-utils blueman power-profiles-daemon
  # fonts
  ttf-iosevka-nerd ttf-iosevkaterm-nerd noto-fonts noto-fonts-emoji
  # terminal
  kitty zsh zsh-autosuggestions zsh-syntax-highlighting fzf zoxide eza bat
  neovim fastfetch git curl base-devel man-db
  # apps
  firefox obsidian glow
)
aur=( vscodium-bin nordvpn-bin spotify notion-app-electron )

say "Installing packages"
sudo pacman -Syu --noconfirm
ok=()
for p in "${pkgs[@]}"; do
  if pacman -Si "$p" &>/dev/null; then ok+=("$p"); else echo "  skipping (not in repos): $p"; fi
done
sudo pacman -S --needed --noconfirm "${ok[@]}"

# ---------------------------------------------------------------- AUR
if command -v paru >/dev/null; then aurh=paru
elif command -v yay >/dev/null; then aurh=yay
else
  say "Installing paru (AUR helper)"
  tmp=$(mktemp -d)
  git clone --depth 1 https://aur.archlinux.org/paru-bin.git "$tmp/paru-bin"
  (cd "$tmp/paru-bin" && makepkg -si --noconfirm)
  rm -rf "$tmp"
  aurh=paru
fi

say "Installing AUR apps: ${aur[*]}"
for p in "${aur[@]}"; do
  $aurh -S --needed --noconfirm "$p" || echo "  failed: $p (install it later with: $aurh -S $p)"
done

# ---------------------------------------------------------------- Oh My Zsh + Claude Code
if [ ! -d ~/.oh-my-zsh ]; then
  say "Installing Oh My Zsh"
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if ! command -v claude >/dev/null && [ ! -x ~/.local/bin/claude ]; then
  say "Installing Claude Code"
  curl -fsSL https://claude.ai/install.sh | bash || echo "  Claude Code install failed; retry later"
fi

# ---------------------------------------------------------------- theme + links
say "Generating theme"
./theme/generate.sh
chmod +x hypr/scripts/*.sh waybar/scripts/*.sh rofi/scripts/*.sh theme/generate.sh

link() {  # link <repo path> <target>
  local src="$DOT/$1" dst=$2
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%s)"
    echo "  backed up $dst"
  fi
  ln -sfn "$src" "$dst"
}

say "Linking configs"
for d in hypr waybar rofi swaync kitty fastfetch gtk-3.0 gtk-4.0 zsh; do
  link "$d" "$HOME/.config/$d"
done
link zsh/.zshrc "$HOME/.zshrc"

# qt6ct needs an absolute path to the colour scheme, so its config is written, not linked
mkdir -p ~/.config/qt6ct
link qt6ct/colors "$HOME/.config/qt6ct/colors"
[ -L ~/.config/qt6ct/qt6ct.conf ] && rm ~/.config/qt6ct/qt6ct.conf
sed "s|\$HOME|$HOME|" qt6ct/qt6ct.conf > ~/.config/qt6ct/qt6ct.conf

# Old setup started Hyprland from tty1; SDDM does that now
[ -f ~/.bash_profile ] && sed -i '/exec start-hyprland$/d; /exec Hyprland$/d' ~/.bash_profile

# ---------------------------------------------------------------- system
say "Configuring system (sudo)"
sudo mkdir -p /usr/share/sddm/themes /etc/sddm.conf.d
sudo rm -rf /usr/share/sddm/themes/mono
sudo cp -r sddm/mono /usr/share/sddm/themes/mono
sudo cp sddm/sddm.conf /etc/sddm.conf.d/10-mono.conf

sudo cp systemd/battery-charge-limit.service /etc/systemd/system/
sudo systemctl daemon-reload

for s in NetworkManager bluetooth power-profiles-daemon battery-charge-limit; do
  sudo systemctl enable --now "$s.service" || echo "  could not enable $s"
done
sudo systemctl enable sddm.service

if systemctl list-unit-files nordvpnd.service &>/dev/null; then
  sudo systemctl enable --now nordvpnd.service || true
  getent group nordvpn >/dev/null && sudo usermod -aG nordvpn "$USER"
fi

[ "$(getent passwd "$USER" | cut -d: -f7)" = "$(command -v zsh)" ] || sudo chsh -s "$(command -v zsh)" "$USER"

# ---------------------------------------------------------------- user prefs
xdg-user-dirs-update || true
gsettings set org.gnome.desktop.interface color-scheme prefer-dark 2>/dev/null || true
gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark 2>/dev/null || true
XDG_MENU_PREFIX=arch- kbuildsycoca6 --noincremental &>/dev/null || true

say "Done"
cat <<'EOF'
Reboot to reach the SDDM login screen, then pick the Hyprland session.

After first login:
  nordvpn login        sign in to NordVPN (the bar lock icon then connects/disconnects)
  claude               sign in to Claude Code
EOF
