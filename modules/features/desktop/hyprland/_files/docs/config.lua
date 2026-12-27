-- Spickzettel: oft gebrauchte Snippets. Wird NICHT geladen.
-- Zum Nutzen in die passende Datei unter config/ kopieren.
-- Namen: hyprctl monitors  ·  Alle Felder: /usr/share/hypr/stubs/hl.meta.lua

---- monitor (config/monitors.lua) ---------------------------------------

-- neuer Monitor (Position = oben links, in px)
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "0x0", scale = 1 })

-- automatisch: beste Auflösung, rechts daneben
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto-right", scale = 1 })

-- spiegeln: HDMI-A-1 zeigt dasselbe wie eDP-1
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })

-- ausschalten
-- hl.monitor({ output = "eDP-1", disabled = true })

-- drehen (0 normal, 1 = 90°, 2 = 180°, 3 = 270°)
-- hl.monitor({ output = "DP-3", mode = "preferred", position = "auto", scale = 1, transform = 1 })

-- HiDPI / 10 bit / VRR (0 aus, 1 an, 2 nur Vollbild)
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1.5, bitdepth = 10, vrr = 2 })

---- monitor-reihenfolge (ALT+1..n, config/monitors.lua) -----------------

-- M.order = { "DP-1", "DP-2", "DP-3" }

---- workspaces (config/workspaces.lua) ----------------------------------

-- Reihenfolge = Workspace-Blöcke 1-10, 11-20, 21-30
-- M.monitors = { "DP-2", "DP-1", "DP-3" }

-- einzelnen Workspace fest an einen Monitor
-- hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1", default = true })

---- layout (config/layout.lua) ------------------------------------------

-- dwindle (Standard) oder master
-- hl.config({ general = { layout = "master" } })
-- hl.config({ master = { new_status = "master", mfact = 0.55 } })

-- Abstände
-- hl.config({ general = { gaps_in = 5, gaps_out = 8 } })

---- tastatur (config/input.lua) -----------------------------------------

-- hl.config({ input = { kb_layout = "de", kb_variant = "" } })

---- autostart (config/autostart.lua) ------------------------------------

-- hl.on("hyprland.start", function() hl.exec_cmd("programm") end)

---- keybind (binds/*.lua) -----------------------------------------------

-- hl.bind("SUPER + T", hl.dsp.exec_cmd("kitty"), { description = "Terminal" })

---- fensterregel (config/rules.lua) -------------------------------------

-- hl.window_rule({ name = "x-float", match = { class = "^pavucontrol$" }, float = true })
