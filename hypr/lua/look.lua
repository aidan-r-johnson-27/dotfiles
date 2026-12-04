-- Geometry, colours and motion.
return function(c)
  local function rgba(hex) return "rgba(" .. hex .. "ff)" end

  hl.config({
    general = {
      gaps_in = 4,
      gaps_out = 8,
      border_size = 1,
      layout = "dwindle",
      resize_on_border = true,
      col = { active_border = rgba(c.fg0), inactive_border = rgba(c.line) },
    },
    decoration = {
      rounding = 6,
      dim_inactive = true,
      dim_strength = 0.08,
      shadow = { enabled = false },
      blur = { enabled = false },
    },
    animations = { enabled = true },
    dwindle = { preserve_split = true, smart_split = false },
    binds = { workspace_back_and_forth = true },
    cursor = { hide_on_key_press = true },
    misc = {
      disable_hyprland_logo = true,
      disable_splash_rendering = true,
      force_default_wallpaper = 0,
      background_color = tonumber("0xff" .. c.bg0),   -- solid black desktop
      focus_on_activate = true,
      key_press_enables_dpms = true,
      mouse_move_enables_dpms = true,
      enable_swallow = true,
      swallow_regex = "^(kitty)$",
    },
  })

  -- Quiet motion: 120-180ms, ease-out. Speed is in units of 100ms.
  hl.curve("out", { type = "bezier", points = { {0.22, 1}, {0.36, 1} } })
  hl.animation({ leaf = "global",      enabled = true, speed = 1.5, bezier = "out" })
  hl.animation({ leaf = "windowsIn",   enabled = true, speed = 1.5, bezier = "out", style = "popin 96%" })
  hl.animation({ leaf = "windowsOut",  enabled = true, speed = 1.2, bezier = "out", style = "popin 96%" })
  hl.animation({ leaf = "windowsMove", enabled = true, speed = 1.5, bezier = "out" })
  hl.animation({ leaf = "fade",        enabled = true, speed = 1.5, bezier = "out" })
  hl.animation({ leaf = "border",      enabled = true, speed = 1.5, bezier = "out" })
  hl.animation({ leaf = "workspaces",  enabled = true, speed = 1.8, bezier = "out", style = "slide" })
  hl.animation({ leaf = "layers",      enabled = true, speed = 1.2, bezier = "out", style = "fade" })
end
