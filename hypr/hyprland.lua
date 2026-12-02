-- Monochrome Hyprland config (Lua, Hyprland 0.55+)
local term  = "kitty"
local files = "kitty -e yazi"
local menu  = "wofi --show drun"
local S     = "~/.config/hypr/scripts/"

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.env("XCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("GTK_THEME", "Adwaita:dark")

-- Autostart (missing programs are skipped)
hl.on("hyprland.start", function()
  for _, c in ipairs({
    "waybar", "mako", "hypridle", "hyprsunset",
    "systemctl --user start hyprpolkitagent",
    "wl-paste --type text --watch cliphist store",
    "wl-paste --type image --watch cliphist store",
    "command -v udiskie && udiskie -t",
    "command -v blueman-applet && blueman-applet",
    "command -v nm-applet && nm-applet --indicator",
  }) do hl.exec_cmd(c) end
end)

hl.config({
  input = {
    kb_layout = "us",
    follow_mouse = 1,
    repeat_rate = 40,
    repeat_delay = 300,
    touchpad = { natural_scroll = true, ["tap-to-click"] = true, disable_while_typing = true },
  },
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 1,
    layout = "dwindle",
    resize_on_border = true,
    col = { active_border = "rgba(e6e6e6ff)", inactive_border = "rgba(2a2a2aff)" },
  },
  decoration = {
    rounding = 8,
    shadow = { enabled = true, range = 12, render_power = 3, color = 0x99000000 },
    blur = { enabled = true, size = 4, passes = 2 },
  },
  animations = { enabled = true },
  dwindle = { preserve_split = true },
  binds = { workspace_back_and_forth = true },
  cursor = { hide_on_key_press = true },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    force_default_wallpaper = 0,
    background_color = 0xff0a0a0a,
    focus_on_activate = true,
    key_press_enables_dpms = true,
    mouse_move_enables_dpms = true,
    enable_swallow = true,
    swallow_regex = "^(kitty)$",
  },
})

-- Short, subtle animations
hl.curve("out", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.animation({ leaf = "global",     enabled = true, speed = 4, bezier = "out" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 3, bezier = "out", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "out", style = "popin 90%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "out", style = "slide" })

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Float small utility windows
hl.window_rule({
  name  = "float-utils",
  match = { class = "^(org.pulseaudio.pavucontrol|pavucontrol|blueman-manager|nm-connection-editor)$" },
  float = true, center = true, size = "800 550",
})
hl.layer_rule({ name = "blur-bar",  match = { namespace = "^(waybar|wofi|notifications)$" }, blur = true, ignore_alpha = 0.3 })

-- Binds
local m = "SUPER + "
local function run(keys, cmd, opts) hl.bind(keys, hl.dsp.exec_cmd(cmd), opts) end

run(m .. "Q", term)
run(m .. "D", menu)
run(m .. "E", files)
run(m .. "L", "loginctl lock-session")
run(m .. "Escape", S .. "powermenu.sh")
run(m .. "SHIFT + V", "cliphist list | wofi --dmenu -p clipboard | cliphist decode | wl-copy")
run(m .. "SHIFT + C", "hyprpicker -a")
run(m .. "N", "makoctl dismiss -a")
run(m .. "SHIFT + N", "makoctl restore")
run(m .. "SHIFT + B", "pkill -SIGUSR1 waybar")
run("Print", S .. "screenshot.sh area")
run("SHIFT + Print", S .. "screenshot.sh full")

hl.bind(m .. "C", hl.dsp.window.close())
hl.bind(m .. "SHIFT + E", hl.dsp.exit())
hl.bind(m .. "SHIFT + R", hl.dsp.reload_config())
hl.bind(m .. "F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(m .. "M", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(m .. "V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(m .. "P", hl.dsp.window.pin())
hl.bind(m .. "T", hl.dsp.layout("togglesplit"))
hl.bind(m .. "S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(m .. "SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(m .. "Tab", hl.dsp.focus({ workspace = "previous" }))
hl.bind("ALT + Tab", hl.dsp.window.cycle_next({}))
hl.bind(m .. "mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(m .. "mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

local step = { left = { -40, 0 }, right = { 40, 0 }, up = { 0, -40 }, down = { 0, 40 } }
for d, v in pairs(step) do
  hl.bind(m .. d, hl.dsp.focus({ direction = d }))
  hl.bind(m .. "SHIFT + " .. d, hl.dsp.window.move({ direction = d }))
  hl.bind(m .. "CTRL + " .. d, hl.dsp.window.resize({ x = v[1], y = v[2], relative = true }), { repeating = true })
end

for i = 1, 9 do
  hl.bind(m .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(m .. "SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(m .. "mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(m .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

local rep, lck = { locked = true, repeating = true }, { locked = true }
run("XF86AudioRaiseVolume",  S .. "osd.sh up", rep)
run("XF86AudioLowerVolume",  S .. "osd.sh down", rep)
run("XF86AudioMute",         S .. "osd.sh mute", lck)
run("XF86AudioMicMute",      "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", lck)
run("XF86MonBrightnessUp",   S .. "osd.sh bup", rep)
run("XF86MonBrightnessDown", S .. "osd.sh bdown", rep)
run("XF86AudioPlay", "playerctl play-pause", lck)
run("XF86AudioNext", "playerctl next", lck)
run("XF86AudioPrev", "playerctl previous", lck)
