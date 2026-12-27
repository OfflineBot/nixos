---- hyprglass (Liquid Glass) --------------------------------------------

local M = {}

local plugin_so = (os.getenv("HOME") or "") .. "/.local/src/hyprglass/hyprglass.so"

-- hyprctl exits 0 even when the plugin is refused, so reload only on a real
-- "ok" — an unconditional reload re-runs this file and never stops
local function load_plugin()
    hl.exec_cmd("hyprctl plugin load " .. plugin_so .. " | grep -qx ok && hyprctl reload")
end

function M.setup(enabled)
    local loaded = hl.plugin.hyprglass ~= nil

    if not enabled then
        if loaded then hl.exec_cmd("hyprctl plugin unload " .. plugin_so) end
        return
    end

    hl.on("hyprland.start", load_plugin)

    -- switched on in a running session; a second load at startup is refused
    if not loaded then pcall(load_plugin) end

    if loaded then
        hl.plugin.hyprglass.config({
            default_theme  = "dark",
            default_preset = "default",

            refraction_strength  = 0.9,
            chromatic_aberration = 0.9,
            lens_distortion      = 0.8,
            edge_thickness       = 0.10,

            blur_strength     = 1.0,
            blur_iterations   = 2,
            specular_strength = 0.70,
            fresnel_strength  = 0.50,
            tint_color        = require("colors.theme").glass_tint,

            saturation   = 1.0,
            vibrancy     = 0.90,
            contrast     = 1.2,
            brightness   = 0.85,
            adaptive_dim = 0.4,
        })
    end

    -- glass is drawn behind the window, so only translucent ones show it:
    -- kitty and empty firefox windows; everything else is opaque via theme.lua

    -- no glass in fullscreen; kitty is exempt, its alpha would show flat grey
    hl.window_rule({
        name  = "fullscreen-no-glass",
        match = { fullscreen = true, class = "negative:^kitty$" },

        tag     = "+hyprglass_disabled",
        opacity = 1.0,
    })

    -- "+" tags stick once the rule stops matching, so strip it again
    hl.window_rule({
        name  = "restore-glass-after-fullscreen",
        match = { fullscreen = false },

        tag = "-hyprglass_disabled",
    })
end

return M
