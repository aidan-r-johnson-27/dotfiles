# Hyprland Dotfiles — Design

Status: **draft, under discussion**. Nothing is implemented yet; this file is the spec we build from.

## 1. Principles

- **Monochrome minimal.** Only greys. Contrast and weight do the work an accent colour normally would.
- **One source of truth.** Colours, font and sizes are defined once and shared by every component.
- **Laptop-first.** Battery, brightness, lid, touchpad and power are treated as first-class.
- **Quiet motion.** Short, subtle animations that confirm an action, never decorate it.
- **Keep muscle memory.** `Super+Q` opens the terminal and `Super+C` closes a window.

## 2. Stack

| Role | Tool |
|---|---|
| Compositor | Hyprland, Lua config (0.55+) |
| Terminal | kitty |
| Shell | zsh + Oh My Zsh |
| Bar | Waybar |
| Launcher / menus | rofi (Wayland) |
| Notifications | swaync |
| Lock | hyprlock |
| Idle | hypridle |
| Font | Iosevka (UI), Iosevka Term (terminal), Nerd Font symbols |

Supporting tools (to confirm, §9): wpctl or brightnessctl for the OSD, grim + slurp for screenshots, cliphist, hyprpolkitagent, nm-applet, blueman.

## 3. Palette

There are nine greys, plus two status shades that are still greys: warnings use weight, and critical states use inverted colours.

| Token | Hex | Use |
|---|---|---|
| `bg0` | `#0a0a0a` | Wallpaper, lock background |
| `bg1` | `#121212` | Bar, terminal background |
| `bg2` | `#1a1a1a` | Menus, notifications, popups |
| `bg3` | `#242424` | Hover, selected row |
| `line` | `#2e2e2e` | Inactive border, separators |
| `mute` | `#5c5c5c` | Inactive text, empty workspaces |
| `fg2` | `#a0a0a0` | Secondary text |
| `fg1` | `#d4d4d4` | Primary text |
| `fg0` | `#f2f2f2` | Active border, focused workspace, emphasis |

- **Critical** (battery ≤10%, recording, mic live): inverted `fg0` on `bg0`, with a slow blink in Waybar only.
- **Warning** (battery ≤20%): `fg0` in bold.

These tokens live in `theme/` and are generated into each tool's format (§7).

## 4. Typography and geometry

- **Fonts:** Iosevka at 11pt for the bar, rofi and swaync; Iosevka Term at 11pt in kitty; Iosevka at 48pt for the hyprlock clock.
- **Gaps:** 4px inner, 8px outer.
- **Borders:** 1px; `fg0` when active, `line` when inactive.
- **Corner radius:** 6px on windows, rofi, swaync and the lock input field. The bar is square because it runs edge to edge.
- **Shadows and blur:** none. Popups get a 1px `line` border for depth instead.

## 5. Window behaviour

- **Layout:** dwindle with `preserve_split` and smart splits off, so splits are predictable.
- **Animations:** 120–180ms with an ease-out bezier.
  - Windows slide and fade from 96% scale (`popin`).
  - Workspaces slide horizontally.
  - Borders and the fade-in of new windows run at 150ms.
- **Dimming:** a slight dim on inactive windows (0.08).
- **Floating by default:** pavucontrol, blueman, nm-connection-editor, file pickers, the polkit agent and picture-in-picture windows.
- **Window swallowing:** kitty swallows GUI apps launched from it.
- **Special workspace:** `magic`, a scratchpad.

## 6. Keybindings

`Super` is the main modifier. The left-hand bindings are kept from the old config.

| Keys | Action |
|---|---|
| `Super+Q` | Terminal (kitty) |
| `Super+C` | Close window |
| `Super+D` | rofi app launcher |
| `Super+E` | File manager |
| `Super+L` | Lock |
| `Super+Esc` | Power menu (rofi) |
| `Super+F` / `Super+M` | Fullscreen / maximize |
| `Super+V` | Toggle floating |
| `Super+P` | Pin |
| `Super+T` | Toggle split |
| `Super+S` / `Super+Shift+S` | Show scratchpad / send window to scratchpad |
| `Super+Shift+V` | Clipboard history (rofi + cliphist) |
| `Super+Shift+C` | Colour picker |
| `Super+N` | Toggle the swaync panel |
| `Super+Shift+N` | Toggle do-not-disturb |
| `Super+Shift+B` | Toggle Waybar |
| `Super+.` | Emoji picker (rofi) |
| `Super+arrows` | Focus |
| `Super+Shift+arrows` | Move window |
| `Super+Ctrl+arrows` | Resize (repeats while held) |
| `Super+1–0` / `Super+Shift+1–0` | Go to workspace / move window to workspace |
| `Super+Tab`, `Alt+Tab` | Previous workspace, cycle windows |
| `Print` / `Shift+Print` | Screenshot an area / the full screen (saved and copied) |
| `Super+Shift+R` / `Super+Shift+E` | Reload / exit Hyprland |
| Media, volume, brightness, and mic-mute keys | Work as labelled, with an OSD |

**Touchpad:** 3-finger horizontal swipe switches workspaces. Tap-to-click and natural scrolling are on.

## 7. Repository layout

```
theme/          palette.lua + generator → colors for every tool
hypr/
  hyprland.lua  entry; requires the modules below
  lua/          monitors, input, look, rules, binds, autostart, laptop
  hyprlock.conf
  hypridle.conf
  scripts/      osd, screenshot, powermenu, lid
waybar/         config.jsonc, style.css
rofi/           config.rasi, theme.rasi, launchers (power, clip, emoji)
swaync/         config.json, style.css
kitty/          kitty.conf, theme.conf (generated)
zsh/            .zshrc, custom/ (OMZ custom dir: aliases, theme)
gtk-3.0/ gtk-4.0/  dark theme settings
install.sh      dependency check, backup, symlinks, theme generation
```

`theme/` produces the colour files for kitty, rofi, waybar, swaync, hyprlock and Hyprland, so changing a grey is a one-line edit.

## 8. Components

### Waybar
A thin full-width bar along the top, 26px high, on `bg1`.
- **Left:** workspaces (numbers only, 1–5 always shown, active = `fg0` underline, occupied = `fg2`, empty = `mute`), then the submap indicator.
- **Center:** clock (`HH:MM`); hover shows the date, and click opens a calendar.
- **Right:** media (only while playing), mic and recording indicators, network, bluetooth, volume, brightness, power profile, battery, and the swaync bell.

### rofi
A centred box 560px wide with a single column of 8 rows and a `bg2` background.
- **Prompt:** a glyph only, no prompt text.
- **Modes:** drun, window, power, clipboard and emoji.

### swaync
- **Toasts:** appear at the top right and close after 5s.
- **Panel:** slides in from the right and holds the toggles (do-not-disturb, Wi-Fi, Bluetooth, night light) and the history.

### hyprlock
A solid `bg0` background with an optional blurred screenshot (§9).
- **Clock:** a large clock in the centre, with the date in `fg2` below it.
- **Password field:** a thin input with a `line` border that turns `fg0` while you type and is shown inverted on a wrong password.

### hypridle
| Idle time | Action |
|---|---|
| 2:30 | Dim to 20% brightness |
| 5:00 | Lock |
| 5:30 | Screen off (DPMS) |
| 15:00 | Suspend, when on battery only |

The system also locks before sleep.

### kitty + zsh
- **kitty:** no title bar, 8px padding, generated monochrome colours, the cursor trail off, and the `beam` cursor.
- **zsh:** Oh My Zsh with the `git`, `fzf`, `zsh-autosuggestions`, `zsh-syntax-highlighting` and `sudo` plugins.
- **Prompt:** a custom monochrome OMZ theme showing the path, the git branch and the exit status.
- **Tools:** eza, bat and zoxide aliases.

### Laptop
- **Lid:** closing the lid on its own locks and suspends. With an external monitor attached, the built-in panel turns off instead.
- **Battery:** notifications at 20%, 10% and 5%.
- **Power profiles:** power-profiles-daemon, toggled from Waybar.
- **Charge limit:** optional, see §9.

## 9. Open questions

1. **Night light:** you dropped hyprsunset. Should we keep a night light, or skip it?
2. **Wallpaper:** a solid `bg0`, a monochrome image (via hyprpaper or swww), or nothing?
3. **Lock background:** a solid colour, or a blurred screenshot of the desktop?
4. **Distro:** Arch? This decides the package names in `install.sh`.
5. **Battery charge limit:** enable it (for example 80%), if your laptop supports one?
6. **File manager:** keep yazi in kitty, or use a GUI one?
