-- Latency settings that only matter for games: VRR follows the game's frame
-- rate, direct scanout hands a fullscreen window straight to the display,
-- and tearing is allowed for windows that ask for it.

hl.config({
    misc = {
        vrr = 3,
    },

    render = {
        direct_scanout = 1,
    },

    general = {
        allow_tearing = true,
    },
})

-- video runs at a fixed frame rate, where VRR only adds judder
hl.window_rule({
    name  = "video-no-vrr",
    match = { content = "video" },

    no_vrr = true,
})
