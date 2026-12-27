---- Catppuccin Mocha ------------------------------------------------------
-- colors/theme.lua points here when this scheme is active.

return {
    name = "cat_mocha",

    -- accents the `accent` script cycles through: name, head, gradient tail.
    -- keep one entry per line, the script reads these lines. the first one
    -- is the default.
    accents = {
        { "mauve",  "cba6f7", "eba0ac" },
        { "red",    "f38ba8", "eba0ac" },
        { "peach",  "fab387", "f9e2af" },
        { "yellow", "f9e2af", "fab387" },
        { "green",  "a6e3a1", "94e2d5" },
        { "teal",   "94e2d5", "89dceb" },
        { "blue",   "89b4fa", "b4befe" },
        { "pink",   "f5c2e7", "cba6f7" },
    },

    inactive = "rgba(3f3f4fff)",
    urgent   = "rgb(f38ba8)",
    bright   = "rgb(cdd6f4)",
    bg       = "rgb(1e1e2e)",

    shadow     = 0xee11111b,
    glass_tint = 0x1e1e2e10,
}
