---- window rules --------------------------------------------------------

-- apps that maximize themselves would fight the tiling layout
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- empty unnamed xwayland surfaces are drag icons; focusing one cancels the drag
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_initial_focus = true,
})

-- xray blurs the wallpaper through the window instead of the windows behind it
hl.window_rule({
    name  = "kitty-xray-blur",
    match = { class = "^kitty$" },

    xray = true,
})

-- same for firefox, but not for the PiP window
hl.window_rule({
    name  = "firefox-xray-blur",
    match = { class = "firefox$", title = "negative:^Picture-in-Picture$" },

    xray = true,
})


-- keep the video overlay floating on top
hl.window_rule({
    name  = "firefox-pip-float",
    match = { class = "firefox$", title = "^Picture-in-Picture$" },

    float = true,
    pin   = true,
})

-- web pages must not be translucent, no matter what the glass rules say
hl.window_rule({
    name  = "firefox-opaque",
    match = { class = "firefox$" },

    opacity = "1.0 override 1.0 override",
})

-- glass only on empty windows; any loaded page changes the title and goes opaque
hl.window_rule({
    name  = "firefox-glass-when-empty",
    match = { class = "firefox$", title = "^(Mozilla Firefox|Neuer Tab.*|New Tab.*)$" },

    opacity = "0.92 override 0.85 override",
})


-- screen-sharing helper; it must never steal focus
hl.window_rule({
    name  = "xwaylandvideobridge",
    match = { class = "^xwaylandvideobridge$" },

    float            = true,
    no_initial_focus = true,
})


-- the hyprland-run prompt belongs in the bottom left corner
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    float = true,
    move  = { 20, "monitor_h-120" },
})

-- starts hidden on the scratchpad; Mod+Ctrl+A brings it up
hl.window_rule({
    name  = "spotify-scratchpad",
    match = { class = "^Spotify$" },

    workspace = "special:scratch silent",
})

-- the fzf pickers (vpn, clipboard, screenshot) run in a floating kitty
hl.window_rule({
    name  = "menu-float",
    match = { class = "^menu-float$" },

    float  = true,
    size   = { 640, 400 },
    center = true,
})

-- zoom's annotation toolbars are separate windows; park them out of sight
for i, t in ipairs({ "^annotate_toolbar$", "^Annotation - Zoom$" }) do
    hl.window_rule({
        name  = "zoom-annotation-hide-" .. i,
        match = { class = "^zoom$", title = t },

        workspace        = "special:zoomhide silent",
        no_initial_focus = true,
    })
end

---- layer rules ---------------------------------------------------------

-- quickshell and notification surfaces blur what is behind them;
-- ignore_alpha keeps their fully transparent areas untouched

hl.layer_rule({
    name  = "blur-quickshell-bar",
    match = { namespace = "^quickshell-bar$" },
    blur         = true,
    ignore_alpha = 0.1,
})

for _, ns in ipairs({ "quickshell-clockpopup", "quickshell-network", "quickshell-launcher", "quickshell-wslabel" }) do
    hl.layer_rule({
        name  = "blur-" .. ns,
        match = { namespace = "^" .. ns .. "$" },
        blur         = true,
        ignore_alpha = 0.1,
    })
end

hl.layer_rule({
    name  = "blur-quickshell-overview",
    match = { namespace = "^quickshell-overview$" },
    blur         = true,
    ignore_alpha = 0.1,
})

hl.layer_rule({
    name  = "blur-quickshell-tip",
    match = { namespace = "^quickshell-tip$" },
    blur         = true,
    ignore_alpha = 0.1,
})

hl.layer_rule({
    name  = "blur-quickshell-logout",
    match = { namespace = "^quickshell-logout$" },
    blur         = true,
    ignore_alpha = 0.1,
})

hl.layer_rule({
    name  = "blur-notifications",
    match = { namespace = "^notifications$" },
    blur         = true,
    ignore_alpha = 0.1,
})

hl.layer_rule({
    name  = "blur-launcher",
    match = { namespace = "^launcher$" },
    blur         = true,
    ignore_alpha = 0.1,
})
