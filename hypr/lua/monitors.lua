-- 1080p laptop panel at scale 1; any other monitor gets its preferred mode.
hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- aidanSERVER's Dell U2422H pivots: waybar's rotate button (waybar/scripts/rotate.sh)
-- leaves this marker while it is in portrait, so a config reload keeps it rotated.
local state = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")
local vertical = io.open(state .. "/hypr-vertical")
if vertical then
  vertical:close()
  hl.monitor({ output = "desc:Dell Inc. DELL U2422H 9JZMF83", mode = "preferred", position = "auto", scale = 1, transform = 3 })
end
