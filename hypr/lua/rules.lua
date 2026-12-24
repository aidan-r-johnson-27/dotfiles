-- Small utility windows float, centred.
hl.window_rule({
  name  = "float-utils",
  match = { class = "^(org.pulseaudio.pavucontrol|pavucontrol|blueman-manager|nm-connection-editor|qt6ct|hyprpolkitagent)$" },
  float = true, center = true, size = "800 550",
})

-- File pickers and other portal dialogs
hl.window_rule({
  name  = "float-dialogs",
  match = { title = "^(Open File|Open Files|Save File|Save As|Open Folder|Select a File|Choose Files|File Upload)(.*)$" },
  float = true, center = true,
})

-- Picture-in-picture: float, pin, keep small
hl.window_rule({
  name  = "pip",
  match = { title = "^(Picture-in-Picture|Picture in picture)$" },
  float = true, pin = true, size = "480 270",
})

-- Ignore apps asking to start maximized (kitty does), so new windows tile with dwindle.
hl.window_rule({
  name  = "suppress-maximize",
  match = { class = ".*" },
  suppress_event = "maximize",
})

-- Story (game): standalone floating window, centred with room above and below.
hl.window_rule({
  name  = "float-story",
  match = { class = "^story$" },
  float = true, center = true, size = "1280 900",
})
