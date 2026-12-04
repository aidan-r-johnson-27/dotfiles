hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")      -- Dolphin and other Qt apps use the mono palette
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("XDG_MENU_PREFIX", "arch-")            -- lets Dolphin's "Open with" find apps outside Plasma
hl.env("GTK_THEME", "Adwaita:dark")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto") -- VSCodium, Obsidian, Notion, Spotify on Wayland
hl.env("MOZ_ENABLE_WAYLAND", "1")
