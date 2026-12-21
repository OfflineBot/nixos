-- the active colour scheme is lua/theme.lua, a symlink into lua/themes/
-- (cat_mocha.lua, mellow.lua); init.lua calls its load(). both plugins stay
-- installed, so switching is just: ln -sf themes/cat_mocha.lua lua/theme.lua
return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = true,
    },
    {
        "mellow-theme/mellow.nvim",
        name = "mellow",
        lazy = true,
    },
    {
        "serenity",
        name = "serenity",
        dir = vim.fn.stdpath("config"),
        lazy = false,
        priority = 999,
        config = function() end,
    },
}
