# dotfiles

Minimal, monochrome Hyprland (0.55+, Lua config) for Arch after an `archinstall` minimal profile.

```sh
git clone <repo> ~/dotfiles && ~/dotfiles/install.sh && sudo reboot
```
Log in on tty1 and Hyprland starts. Existing configs are moved to `*.bak.<time>`.

## Keys (Super = ⊞)

| Key | Action |
|---|---|
| Super+Q / Super+C | terminal / close window |
| Super+D / Super+E | app launcher / file manager (yazi) |
| Super+F / Super+M | fullscreen / maximize |
| Super+V / Super+P / Super+T | float / pin / toggle split |
| Super+arrows | focus (Shift: move, Ctrl: resize) |
| Super+1–9 | workspace (Shift: move window); same key again goes back |
| Super+Tab / Alt+Tab | previous workspace / cycle windows |
| Super+scroll, 3-finger swipe | switch workspace |
| Super+S / Super+Shift+S | scratchpad / send to scratchpad |
| Super+Shift+V | clipboard history |
| Super+Shift+C | colour picker |
| Super+N / Super+Shift+N | dismiss / restore notifications |
| Super+Shift+B | toggle bar |
| Print / Shift+Print | screenshot area / screen (saved + copied) |
| Super+L / Super+Esc | lock / power menu |
| Super+Shift+R / Super+Shift+E | reload config / exit Hyprland |

## Terminal
kitty + fish + starship, with `eza` (ls), `bat` (cat), `zoxide` (cd), `fzf` (Ctrl+R/Ctrl+T), `yazi`, `nvim`, `btop`.
Abbreviations: `up` (update), `in` (install), `y` (yazi).
