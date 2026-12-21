-- Catppuccin Mocha. lua/theme.lua points here when this scheme is active.
local M = {}

M.name = "cat_mocha"

-- the accents `accent` can cycle through in this scheme (hypr/colors)
M.accents = { "#cba6f7", "#f38ba8", "#fab387", "#f9e2af", "#a6e3a1", "#94e2d5", "#89b4fa", "#f5c2e7" }

function M.accent()
    return require("accent")(M.accents, "#cba6f7")
end

local function setup()
    require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = true,
        compile = { enabled = false },
        integrations = {
            treesitter = true,
            neotree = true,
        },
        custom_highlights = function(c)
            local acc = M.accent()
            -- untracked files default to mauve, which is also the default
            -- accent and blends in. use teal, unless teal is the accent.
            local untracked = (acc:lower() == c.teal:lower()) and c.green or c.teal
            return {
                NeoTreeGitUntracked  = { fg = untracked },
                Directory            = { fg = acc },
                NeoTreeDirectoryIcon = { fg = acc },
                NeoTreeDirectoryName = { fg = acc },
                NeoTreeRootName      = { fg = acc, bold = true },
                Title                = { fg = acc, bold = true },
                CursorLineNr         = { fg = acc },

                FloatBorder             = { fg = acc },
                WinSeparator            = { fg = acc },
                TelescopeBorder         = { fg = acc },
                TelescopePromptPrefix   = { fg = acc },
                TelescopeSelectionCaret = { fg = acc },
                TelescopeMatching       = { fg = acc, bold = true },
                CurSearch               = { fg = c.base, bg = acc },
                IncSearch               = { fg = c.base, bg = acc },
                AlphaHeader             = { fg = acc },
                IblScope                = { fg = acc },

                PmenuSel          = { fg = c.base, bg = acc, bold = true },
                PmenuThumb        = { bg = acc },
                CmpItemAbbrMatch      = { fg = acc, bold = true },
                CmpItemAbbrMatchFuzzy = { fg = acc, bold = true },
                CmpItemMenu           = { fg = c.overlay0, italic = true },

                -- completion + docs: give the popups a solid surface and
                -- keep the border on the same background, so the rounded
                -- corners have no square frame bleeding around them
                Pmenu        = { bg = c.mantle },
                CmpBorder    = { fg = acc, bg = c.mantle },
                CmpDoc       = { bg = c.mantle },
                CmpDocBorder = { fg = acc, bg = c.mantle },
            }
        end,
    })
end

function M.load()
    setup()
    vim.cmd.colorscheme("catppuccin")
end

function M.lualine()
    setup()
    local theme = vim.deepcopy(require("lualine.themes.catppuccin-mocha"))
    local acc = M.accent()
    theme.normal.a.bg = acc
    theme.normal.b.fg = acc
    return theme
end

return M
