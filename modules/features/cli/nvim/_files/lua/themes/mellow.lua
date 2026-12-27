-- Mellow (mellow-theme/mellow.nvim). lua/theme.lua points here when this
-- scheme is active.
local M = {}

M.name = "mellow"

-- the accents `accent` can cycle through in this scheme (hypr/colors)
M.accents = { "#ea83a5", "#e29eca", "#f5a191", "#e6b99d", "#90b99f", "#aca1cf", "#c1c0d4" }

function M.accent()
    return require("accent")(M.accents, "#ea83a5")
end

-- mellow reads its vim.g options once, the first time mellow.config is
-- required (lualine's theme does that before load() runs), so every entry
-- point sets them first
-- the surfaces a bit lighter than upstream, the same values as the other
-- mellow files in the dotfiles; the background stays upstream (#161617)
local lifted = {
    bg_dark = "#19191a", black = "#2b2b2e", bright_black = "#37373b",
    gray00 = "#1f1f21", gray01 = "#212123", gray02 = "#2e2e31",
}

-- mellow and catppuccin put their colours on different groups: mellow leaves
-- functions in the foreground colour and paints numbers magenta. take
-- catppuccin's syntax groups and swap its palette for mellow's, so the groups
-- keep the roles catppuccin gives them in mellow's colours. the pairs are the
-- ones the other mellow files use (btop, firefox, quickshell); mellow has
-- seven hues against catppuccin's fourteen, so sky shares teal's and flamingo
-- shares rosewater's.
local function catppuccin_roles(c)
    local pair = {
        base = c.bg, mantle = c.bg_dark, crust = "#151516",
        surface0 = c.gray02, surface1 = c.gray03, surface2 = c.gray04,
        overlay0 = c.gray05, overlay1 = "#878694", overlay2 = c.gray06,
        subtext0 = c.gray06, subtext1 = c.gray07, text = c.fg,
        red = c.red, maroon = c.cyan, peach = c.bright_red,
        rosewater = c.bright_yellow, flamingo = c.bright_yellow, yellow = c.yellow,
        green = c.green, teal = c.bright_green, sky = c.bright_green,
        sapphire = c.blue, blue = c.blue, lavender = c.bright_blue,
        mauve = c.magenta, pink = c.bright_magenta,
    }
    local swap = {}
    for role, hex in pairs(require("catppuccin.palettes").get_palette("mocha")) do
        if pair[role] then
            swap[hex:lower()] = pair[role]
        end
    end

    -- catppuccin writes style = { "bold" } where mellow wants bold = true.
    -- some of its colours are computed (darkened diff backgrounds) and have no
    -- mellow pair: drop those groups and keep mellow's own
    local function translate(spec)
        local out = {}
        for k, v in pairs(spec) do
            if k == "style" then
                if type(v) == "table" then
                    for _, style in ipairs(v) do
                        out[style] = true
                    end
                end
            elseif k == "fg" or k == "bg" or k == "sp" then
                if v == "NONE" then
                    out[k] = v
                elseif swap[tostring(v):lower()] then
                    out[k] = swap[tostring(v):lower()]
                else
                    return nil
                end
            else
                out[k] = v
            end
        end
        return out
    end

    local groups = {}
    local ok, mapper = pcall(require, "catppuccin.lib.mapper")
    if not ok then
        return groups
    end
    for group, spec in pairs(mapper.apply("mocha").syntax) do
        groups[group] = translate(spec)
    end
    return groups
end

-- markdown: catppuccin's roles don't survive the swap there (h1 and h2 end up
-- two near-identical salmons, bold and italic text in h1's colour, quotes and
-- rules louder than the headings). one bold colour per heading level, h1 the
-- bat theme's heading colour; the rest like the bat theme too: plain bold and
-- italic, grey quotes, green code, blue links
local function markdown(c)
    local md = {
        ["@markup.strong"]                = { bold = true },
        ["@markup.italic"]                = { italic = true },
        ["@markup.quote"]                 = { fg = c.gray06, italic = true },
        ["@markup.raw"]                   = { fg = c.green },
        ["@markup.raw.block"]             = { fg = c.gray07 },
        ["@markup.link"]                  = { fg = c.blue },
        ["@markup.link.label"]            = { fg = c.blue },
        ["@markup.link.url"]              = { fg = c.blue, underline = true },
        ["@punctuation.special.markdown"] = { fg = c.gray05 },
    }
    local levels = { c.cyan, c.yellow, c.green, c.blue, c.magenta, c.gray07 }
    for i, fg in ipairs(levels) do
        md["@markup.heading." .. i .. ".markdown"] = { fg = fg, bold = true }
        md["markdownH" .. i] = { fg = fg, bold = true }
    end
    return md
end

local function setup()
    local c = require("mellow.colors").dark
    for k, v in pairs(lifted) do
        c[k] = v
    end
    local acc = M.accent()
    -- untracked files are green unless green is the accent
    local untracked = (acc:lower() == c.green:lower()) and c.blue or c.green

    vim.g.mellow_transparent = true
    vim.g.mellow_highlight_overrides = vim.tbl_extend("force", catppuccin_roles(c), {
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
        TelescopePromptBorder   = { fg = acc },
        TelescopePromptPrefix   = { fg = acc },
        TelescopeSelectionCaret = { fg = acc },
        TelescopeMatching       = { fg = acc, bold = true },
        CurSearch               = { fg = c.bg, bg = acc },
        IncSearch               = { fg = c.bg, bg = acc },
        AlphaHeader             = { fg = acc },
        IblScope                = { fg = acc },

        PmenuSel          = { fg = c.bg, bg = acc, bold = true },
        PmenuThumb        = { bg = acc },
        CmpItemAbbrMatch      = { fg = acc, bold = true },
        CmpItemAbbrMatchFuzzy = { fg = acc, bold = true },
        CmpItemMenu           = { fg = c.gray05, italic = true },

        -- completion + docs: solid surface, border on the same background
        Pmenu        = { fg = c.fg, bg = c.gray01 },
        CmpBorder    = { fg = acc, bg = c.gray01 },
        CmpDoc       = { bg = c.gray01 },
        CmpDocBorder = { fg = acc, bg = c.gray01 },
    }, markdown(c))
end

-- before lazy has downloaded mellow.nvim (first start, offline) fall back to
-- a built-in scheme instead of erroring
function M.load()
    if not pcall(setup) then
        vim.cmd.colorscheme("habamax")
        return
    end
    vim.cmd.colorscheme("mellow")
end

function M.lualine()
    if not pcall(setup) then
        return "auto"
    end
    local theme = vim.deepcopy(require("lualine.themes.mellow"))
    local acc = M.accent()
    theme.normal.a.bg = acc
    theme.normal.b.fg = acc
    return theme
end

return M
