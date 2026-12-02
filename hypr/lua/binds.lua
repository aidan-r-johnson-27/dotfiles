-- Keybindings. Super is the main modifier; Super+Q terminal and Super+C close are kept.
local S = "~/.config/hypr/scripts/"
local R = "~/.config/rofi/scripts/"
local m = "SUPER + "
local function run(keys, cmd, opts) hl.bind(keys, hl.dsp.exec_cmd(cmd), opts) end

-- Apps and menus
run(m .. "Q", "kitty")
run(m .. "D", "rofi -show drun")
run(m .. "E", "dolphin")
run(m .. "L", "loginctl lock-session")
run(m .. "Escape", R .. "power.sh")
run(m .. "SHIFT + V", R .. "clipboard.sh")
run(m .. "period", "rofi -modi emoji -show emoji")
run(m .. "SHIFT + C", "hyprpicker -a")
run(m .. "N", "swaync-client -t -sw")
run(m .. "SHIFT + N", "swaync-client -d -sw")
run(m .. "SHIFT + B", "pkill -SIGUSR1 waybar")
run("Print", S .. "screenshot.sh area")
run("SHIFT + Print", S .. "screenshot.sh full")

-- Windows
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

-- Workspaces 1-10 (0 key is workspace 10)
for i = 1, 10 do
  local key = tostring(i % 10)
  hl.bind(m .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(m .. "SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(m .. "mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(m .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Hardware keys (work on the lock screen too)
local rep, lck = { locked = true, repeating = true }, { locked = true }
run("XF86AudioRaiseVolume",  S .. "osd.sh up", rep)
run("XF86AudioLowerVolume",  S .. "osd.sh down", rep)
run("XF86AudioMute",         S .. "osd.sh mute", lck)
run("XF86AudioMicMute",      S .. "osd.sh mic", lck)
run("XF86MonBrightnessUp",   S .. "osd.sh bup", rep)
run("XF86MonBrightnessDown", S .. "osd.sh bdown", rep)
run("XF86AudioPlay", "playerctl play-pause", lck)
run("XF86AudioPause", "playerctl play-pause", lck)
run("XF86AudioNext", "playerctl next", lck)
run("XF86AudioPrev", "playerctl previous", lck)

-- Lid: suspend is handled by logind; when docked, just turn the panel off/on
run("switch:on:Lid Switch",  S .. "lid.sh close", lck)
run("switch:off:Lid Switch", S .. "lid.sh open", lck)
