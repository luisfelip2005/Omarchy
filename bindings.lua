-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- ---------------------------------------------------------------------------
-- Adapted from bindings.conf (section "# Adapar para o .lua" — "Adapt to .lua")
-- ---------------------------------------------------------------------------

-- Brightness (decrease / increase)
o.bind("SUPER + SHIFT + CTRL + F5", "Decrease brightness", os.getenv("HOME") .. "/.config/hypr/controllers/decrease_brightness.sh")
o.bind("SUPER + SHIFT + CTRL + F6", "Increase brightness", os.getenv("HOME") .. "/.config/hypr/controllers/increase_brightness.sh")

-- Night light (hyprsunset): toggle on/off (restored from the old bindings.conf)
o.bind("SUPER + ALT + N", "LumaShift: toggle", "lumashiftctl toggle")

-- Night light (hyprsunset): more orange = lower temperature
o.bind("SUPER + CTRL + SHIFT + N", "LumaShift: warmer", "lumashiftctl adjust-temperature -100")
o.bind("SUPER + CTRL + ALT + N", "LumaShift: cooler", "lumashiftctl adjust-temperature 100")

-- Close windows on SUPER + Q only (unbind the extra default on SUPER + W)
hl.unbind("SUPER + W")

-- Close all windows with confirmation pop-up (replace default CTRL + ALT + DELETE)
hl.unbind("CTRL + ALT + DELETE")
o.bind("CTRL + ALT + DELETE", "Close all windows (confirm)", os.getenv("HOME") .. "/.config/hypr/controllers/confirm_close_all.sh")

-- Switch to previous/next workspace (navigates all workspaces, including empty)
o.rebind("SUPER + CTRL + LEFT", "Previous workspace", hl.dsp.focus({ workspace = "-1" }))
o.rebind("SUPER + CTRL + RIGHT", "Next workspace", hl.dsp.focus({ workspace = "+1" }))

-- Move active window to previous/next workspace
o.bind("SUPER + CTRL + ALT + LEFT", "Move window to previous workspace", hl.dsp.window.move({ workspace = "-1" }))
o.bind("SUPER + CTRL + ALT + RIGHT", "Move window to next workspace", hl.dsp.window.move({ workspace = "+1" }))

-- Steam (replaces default SUPER + SHIFT + T: Activity/btop)
o.rebind("SUPER + SHIFT + T", "Steam", { launch = "steam" })

-- System monitor (btop TUI; the default SUPER + SHIFT + T now launches Steam)
o.bind("SUPER + SHIFT + ALT + T", "btop", { tui = "btop" })

-- VSCode
o.bind("SUPER + SHIFT + V", "VSCode", { launch = "code" })

-- Mission Center
o.bind("SUPER + SHIFT + R", "Mission Center", { launch = "flatpak run io.missioncenter.MissionCenter" })

-- Stremio
o.bind("SUPER + SHIFT + U", "Stremio", { launch = "stremio" })

-- Winboat
o.bind("SUPER + SHIFT + K", "Winboat", { launch = "/opt/winboat/winboat" })

-- Changing the app menu
-- hl.unbind("SUPER + ALT + SPACE")
-- o.bind("SUPER + ALT + SPACE", "Apps", "omarchy-menu toggle apps")

-- LumaShift hotkeys (generated; review and keep only what you want).
o.bind("SUPER + ALT + End", "LumaShift: toggle", "lumashiftctl toggle")
o.bind("SUPER + ALT + Page_Up", "LumaShift: temperature up", "lumashiftctl adjust-temperature 100")
o.bind("SUPER + ALT + Page_Down", "LumaShift: temperature down", "lumashiftctl adjust-temperature -100")
o.bind("SUPER + CTRL + Page_Up", "LumaShift: gamma up", "lumashiftctl adjust-gamma 5")
o.bind("SUPER + CTRL + Page_Down", "LumaShift: gamma down", "lumashiftctl adjust-gamma -5")
o.bind("SUPER + ALT + Pause", "LumaShift: pause one hour", "lumashiftctl pause 60")
o.bind("SUPER + ALT + R", "LumaShift: resume", "lumashiftctl resume")
o.bind("SUPER + ALT + M", "LumaShift: movie approximation", "lumashiftctl effect movie")
o.bind("SUPER + ALT + D", "LumaShift: darkroom approximation", "lumashiftctl effect darkroom")
