# Hyprland Dotfiles — Design

Status: **implemented** (first build). This file is the spec the config follows. Target: **Arch Linux**.

## 1. Principles

- **Monochrome minimal.** Only greys on the desktop, and no coloured icons anywhere (the terminal is the one exception, see below): Waybar uses Nerd Font glyphs, rofi shows no app icons, and the fetch logo is plain white. Contrast and weight do the work an accent colour normally would.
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
| Login | SDDM with a monochrome theme (solid black, JetBrains Mono, clock + password field matching hyprlock) |
| File manager | Dolphin (Qt, themed dark via qt6ct) |
| Wallpaper | none: solid black from Hyprland's background colour |
| Font | JetBrains Mono Nerd Font (UI and terminal) |

Supporting tools: wpctl and brightnessctl for the OSD, grim + slurp for screenshots, cliphist, hyprpicker, hyprpolkitagent, nm-applet, blueman, power-profiles-daemon, qt6ct.

Not included: night light (no hyprsunset), wallpaper daemon.

## 3. Palette

There are nine greys, plus two status shades that are still greys: warnings use weight, and critical states use inverted colours.

| Token | Hex | Use |
|---|---|---|
| `bg0` | `#000000` | Desktop background, lock background (solid black) |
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

**Terminal colours.** kitty keeps the grey base (background, foreground, black/white) but gets soft, slightly desaturated ANSI colours (`term_*` in `theme/palette.sh`) so tools can signal meaning:

| Colour | Normal / bright | Used for |
|---|---|---|
| red | `#d98a8a` / `#e8a3a3` | unknown command, failed exit code |
| green | `#9cc48a` / `#b2d6a1` | valid command, success arrow, executables |
| yellow | `#d9c08a` / `#e6d1a3` | strings, git dirty mark |
| blue | `#8aa8d9` / `#a3bde6` | prompt path, directories |
| magenta | `#b89ad9` / `#cab0e6` | git branch, keywords, separators |
| cyan | `#8ac4c4` / `#a3d6d6` | flags/options, symlinks |

## 4. Typography and geometry

- **Fonts:** JetBrains Mono Nerd Font everywhere: 12px in the bar and swaync, 10.5pt in rofi, GTK/Qt and kitty; large for the hyprlock clock.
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
- **No auto-maximize:** maximize requests from apps (kitty sends one) are ignored, so every new window tiles with dwindle.
- **Window swallowing:** kitty swallows GUI apps launched from it.
- **Special workspace:** `magic`, a scratchpad.

## 6. Keybindings

`Super` is the main modifier. The left-hand bindings are kept from the old config.

| Keys | Action |
|---|---|
| `Super+Q` | Terminal (kitty) |
| `Super+C` | Close window |
| `Super+R` | rofi app launcher |
| `Super+E` | Dolphin |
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
qt6ct/          dark Qt theme so Dolphin matches
systemd/        battery charge-limit unit
sddm/           monochrome SDDM theme + config (installed to /usr/share and /etc)
install.sh      pacman/AUR packages, backup, symlinks, theme generation
```

`theme/` produces the colour files for kitty, rofi, waybar, swaync, hyprlock and Hyprland, so changing a grey is a one-line edit.

## 8. Components

### Waybar
A thin full-width bar along the top, 26px high, on `bg1`.
- **Left:** workspaces (numbers only, 1–5 always shown, active = `fg0` underline, occupied = `fg2`, empty = `mute`), then the submap indicator.
- **Center:** clock (`HH:MM`); hover shows the date, and click opens a calendar.
- **Right:** media (only while playing), mic and recording indicators, NordVPN (lock glyph; click to connect or disconnect, hover for the server), network, bluetooth, volume, brightness, stay-awake toggle, eco-mode toggle, power-saving button, battery, and the swaync bell.
- **Stay awake:** click to hold a systemd idle+sleep inhibitor, so hypridle never locks, blanks or suspends. Lit (`fg0`) when on.
- **Eco mode:** click to switch power-profiles-daemon to `power-saver`; click again to return to the previous profile. Lit when on.
- **Power saving:** click to lock, turn the screen off and hold `power-saver` until you unlock. Suspend is blocked meanwhile, so an always-on machine keeps running.

### rofi
A centred box 560px wide with a single column of 8 rows and a `bg2` background.
- **Prompt:** a glyph only, no prompt text.
- **Modes:** drun, window, power, clipboard and emoji.

### swaync
- **Toasts:** appear at the top right and close after 5s.
- **Panel:** slides in from the right and holds the toggles (do-not-disturb, Wi-Fi, Bluetooth) and the history.

### hyprlock
A solid black (`bg0`) background; no screenshot, no blur.
- **Clock:** a large clock in the centre, with the date in `fg2` below it.
- **Password field:** a thin input with a `line` border that turns `fg0` while you type and is shown inverted on a wrong password.

### hypridle
| Idle time | Action |
|---|---|
| 5:00 | Lock |
| 5:30 | Screen off (DPMS) |
| 15:00 | Suspend, when on battery only |

The system also locks before sleep.

### kitty + zsh
- **kitty:** no title bar, 8px padding, generated monochrome colours, and the `beam` cursor with **cursor trail on**: a short smear follows the cursor as it moves.
- **Fetch on open:** every new terminal runs fastfetch: a block-letter **ARCH** banner (white face, grey shadow) on top, then a short stat list (kernel, uptime, packages, WM, CPU, memory, battery). No colour anywhere.
- **zsh:** Oh My Zsh with the `git`, `fzf`, `zsh-autosuggestions`, `zsh-syntax-highlighting` and `sudo` plugins.
- **Prompt:** a custom OMZ theme: path (blue, bold), git branch (magenta, yellow `*` when dirty), and a `›` that is green after success or red with the exit code after a failure.
- **Syntax highlighting:** commands turn green as you type when they exist, red when they don't; strings yellow, flags cyan, paths underlined.
- **Colour in tools:** eza/ls, bat, fzf and git all use the ANSI palette.
- **Tools:** eza, bat and zoxide aliases.

### Hardware
- **GPU:** Intel or AMD integrated graphics, so no NVIDIA packages or environment variables.
- **Display:** 1080p at scale 1.
- **Keyboard:** US layout; key repeat starts after 250ms, then 40 characters a second.

### Apps
| App | Source |
|---|---|
| Firefox | pacman |
| VSCodium | AUR `vscodium-bin` |
| Claude Code | Anthropic's official installer |
| NordVPN | AUR `nordvpn-bin`; enables `nordvpnd` and adds you to the `nordvpn` group |
| Spotify | AUR `spotify` |
| Obsidian | pacman |
| Notion | AUR `notion-app-electron` (unofficial) |
| glow | pacman |
| Dolphin | pacman |

There are no window rules or autostart for apps; they open wherever you are.

### Laptop
- **Lid:** closing the lid on its own locks and suspends. With an external monitor attached, the built-in panel turns off instead.
- **Battery:** notifications at 20%, 10% and 5%.
- **Power profiles:** power-profiles-daemon; the Waybar eco toggle switches power-saver on and off.
- **Brightness:** manual only. Nothing dims or adjusts it automatically.
- **Charge limit:** charging stops at 80%, set by a small systemd unit that writes `charge_control_end_threshold` at boot. The step is skipped if the laptop doesn't expose that file.

## 9. Decisions log

| Question | Decision |
|---|---|
| Night light | Skipped |
| Wallpaper | Solid black |
| Lock background | Solid black |
| Distro | Arch Linux |
| Battery charge limit | Yes, 80% |
| File manager | Dolphin |
| Fetch | fastfetch on every new terminal, monochrome |
| Terminal colours | Soft ANSI palette in kitty only; desktop stays grey |
| Terminal animation | kitty cursor trail |
| Claude | Claude Code CLI |
| Extra apps | Spotify, Obsidian, Notion (AUR, unofficial), glow |
| NordVPN | CLI + Waybar indicator |
| App workspaces / autostart | None |
| GPU | Intel/AMD integrated |
| Login | SDDM, monochrome theme |
| Display | 1080p, scale 1 |
| Keyboard | US, 250ms delay, 40/s repeat |
| Auto brightness / idle dim | Off |
| Font | JetBrains Mono Nerd Font |
