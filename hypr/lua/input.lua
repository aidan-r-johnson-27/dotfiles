hl.config({
  input = {
    kb_layout = "us",
    repeat_delay = 250,
    repeat_rate = 40,
    follow_mouse = 1,
    touchpad = {
      natural_scroll = true,          -- tap-to-click is on by default
      disable_while_typing = true,
    },
  },
})

-- 3-finger horizontal swipe switches workspaces
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
