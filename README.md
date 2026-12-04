# dotfiles

Monochrome, minimal Hyprland setup for an Arch Linux laptop.

Hyprland (Lua config) · kitty · zsh + Oh My Zsh · Waybar · rofi · swaync · hyprlock · hypridle · SDDM · JetBrains Mono

## Install

```sh
git clone https://github.com/aidan-r-johnson-27/dotfiles ~/dotfiles
cd ~/dotfiles && ./install.sh
```

The installer installs packages (pacman + AUR via paru), Oh My Zsh and Claude Code, links every config into `~/.config`
(backing up anything already there), installs the SDDM theme and the 80% charge-limit service, and enables the services.
Reboot afterwards and pick the Hyprland session in SDDM. Then run `nordvpn login` and `claude` once to sign in.

## Change the colours

Edit `theme/palette.sh`, then run `./theme/generate.sh` and reload (`Super+Shift+R`).
SDDM's copy lives in `/usr/share/sddm/themes/mono`, so re-run `./install.sh` to update the login screen.

## Keys

| Keys | Action |
|---|---|
| `Super+Q` / `Super+C` | Terminal / close window |
| `Super+R` | App launcher |
| `Super+E` | Dolphin |
| `Super+L` / `Super+Esc` | Lock / power menu |
| `Super+Shift+V` / `Super+.` | Clipboard history / emoji |
| `Super+N` / `Super+Shift+N` | Notification panel / do not disturb |
| `Print` / `Shift+Print` | Screenshot area / full screen |

The full list is in [DESIGN.md](DESIGN.md#6-keybindings).
