-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
-- No tracked monitors.lua: add ~/.config/hypr/monitors.lua on this laptop if
-- the Omarchy default layout is not wanted.
pcall(require, "hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- ROG Deck opens floating and centred. It is a Quickshell FloatingWindow, so
-- Hyprland treats it as an ordinary toplevel and would otherwise tile it into
-- the current workspace; matching on the title as well as the class keeps this
-- off the shell's own surfaces.
o.window(
  { class = "^org\\.quickshell$", title = "^ROG Deck$" },
  { float = true, center = true, size = "1180 780" }
)
