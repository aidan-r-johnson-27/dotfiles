local mod = "SUPER"
local term = "kitty"
local menu = "wofi --show drun"

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.on("hyprland.start", function()
  for _, c in ipairs({
    "waybar", "mako", "hypridle", "hyprsunset",
    "systemctl --user start hyprpolkitagent",
    "wl-paste --watch cliphist store",
  }) do hl.exec_cmd(c) end
end)

hl.config({
  input = { kb_layout = "us", follow_mouse = 1, touchpad = { natural_scroll = true } },
  general = { gaps_in = 4, gaps_out = 8, border_size = 2, layout = "dwindle" },
  decoration = { rounding = 6 },
  animations = { enabled = false },
  misc = { disable_hyprland_logo = true, force_default_wallpaper = 0 },
})

local function bind(keys, cmd, opts) hl.bind(keys, hl.dsp.exec_cmd(cmd), opts) end
local m = mod .. " + "

bind(m .. "Return", term)
bind(m .. "D", menu)
bind(m .. "L", "loginctl lock-session")
bind(m .. "C", "cliphist list | wofi --dmenu | cliphist decode | wl-copy")
bind(m .. "Escape", [[c=$(printf 'lock\nlogout\nreboot\nshutdown' | wofi --dmenu) && case $c in lock) loginctl lock-session;; logout) hyprctl dispatch 'hl.dsp.exit()';; reboot) systemctl reboot;; shutdown) systemctl poweroff;; esac]])
bind("Print", [[grim -g "$(slurp)" - | wl-copy]])
bind("SHIFT + Print", "grim - | wl-copy")

hl.bind(m .. "Q", hl.dsp.window.close())
hl.bind(m .. "SHIFT + E", hl.dsp.exit())
hl.bind(m .. "F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(m .. "V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(m .. "S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(m .. "SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

for _, d in ipairs({ "left", "right", "up", "down" }) do
  hl.bind(m .. d, hl.dsp.focus({ direction = d }))
  hl.bind(m .. "SHIFT + " .. d, hl.dsp.window.move({ direction = d }))
end

for i = 1, 5 do
  hl.bind(m .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(m .. "SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(m .. "mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(m .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

local rep = { locked = true, repeating = true }
bind("XF86AudioRaiseVolume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+", rep)
bind("XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-", rep)
bind("XF86MonBrightnessUp", "brightnessctl s 5%+", rep)
bind("XF86MonBrightnessDown", "brightnessctl s 5%-", rep)
bind("XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle", { locked = true })
bind("XF86AudioPlay", "playerctl play-pause", { locked = true })
bind("XF86AudioNext", "playerctl next", { locked = true })
bind("XF86AudioPrev", "playerctl previous", { locked = true })
