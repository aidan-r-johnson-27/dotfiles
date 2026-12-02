-- Monochrome Hyprland config (Lua, Hyprland 0.55+). See DESIGN.md.
local dir = os.getenv("HOME") .. "/.config/hypr/lua/"
local function load(name) return dofile(dir .. name .. ".lua") end

local c = load("colors")
load("monitors")
load("env")
load("autostart")
load("look")(c)
load("input")
load("rules")
load("binds")
