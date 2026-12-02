-- Desktop services only; no apps start at login.
local S = "~/.config/hypr/scripts/"

hl.on("hyprland.start", function()
  for _, cmd in ipairs({
    "waybar",
    "swaync",
    "hypridle",
    "systemctl --user start hyprpolkitagent",
    "wl-paste --type text --watch cliphist store",
    "wl-paste --type image --watch cliphist store",
    "command -v nm-applet && nm-applet --indicator",
    "command -v blueman-applet && blueman-applet",
    S .. "battery-notify.sh",
  }) do hl.exec_cmd(cmd) end
end)
