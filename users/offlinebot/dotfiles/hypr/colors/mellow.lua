---- Mellow ----------------------------------------------------------------
-- colors/theme.lua points here when this scheme is active.

return {
    name = "mellow",

    -- accents the `accent` script cycles through: name, head, gradient tail.
    -- keep one entry per line, the script reads these lines. the first one
    -- is the default.
    accents = {
        { "pink",    "ea83a5", "e29eca" },
        { "orchid",  "e29eca", "aca1cf" },
        { "salmon",  "f5a191", "e6b99d" },
        { "sand",    "e6b99d", "f5a191" },
        { "sage",    "90b99f", "9dc6ac" },
        { "lavender", "aca1cf", "b9aeda" },
        { "mist",    "c1c0d4", "9998a8" },
    },

    inactive = "rgba(3e3e43ff)",
    urgent   = "rgb(f5a191)",
    bright   = "rgb(c9c7cd)",
    bg       = "rgb(161617)",

    shadow     = 0xee151516,
    glass_tint = 0x16161710,
}
