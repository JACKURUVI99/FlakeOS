-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- FlakeOS's bootstrap keeps path setup out of this user config.
dofile((os.getenv("FLAKEOS_PATH") or "/usr/share/flakeos") .. "/default/hypr/bootstrap.lua")

-- Disable all FlakeOS default bindings. Add your own in hypr/bindings.lua.
-- flakeos_default_bindings = false
--
-- Or disable only bindings for FlakeOS's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- flakeos_preinstalled_bindings = false
--
-- Disable FlakeOS's default touchpad gestures. Add your own in hypr/input.lua.
-- flakeos_default_gestures = false

-- Load FlakeOS defaults.
require("default.hypr.flakeos")

-- Put your personal overrides in these files. They're loaded after FlakeOS's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })
