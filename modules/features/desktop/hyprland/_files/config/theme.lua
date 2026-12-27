---- colours ---------------------------------------------------------------

-- colors/theme.lua is a symlink to the active scheme (colors/cat_mocha.lua,
-- colors/mellow.lua). switch: ln -sf cat_mocha.lua colors/theme.lua
local scheme = require("colors.theme")

-- accent color, shared with quickshell and neovim via ~/.config/theme/accent
-- (two lines: gradient head and tail). the `accent` script cycles it live.
-- an accent the active scheme does not offer (left over from another scheme)
-- falls back to the scheme's first accent.
local function read_accent()
    local head, tail = scheme.accents[1][2], scheme.accents[1][3]
    local f = io.open(os.getenv("HOME") .. "/.config/theme/accent", "r")
    if f then
        local a, b = f:read("l"), f:read("l")
        f:close()
        a = a and a:gsub("[^%x]", ""):lower()
        b = b and b:gsub("[^%x]", ""):lower()
        for _, acc in ipairs(scheme.accents) do
            if acc[2] == a then
                head = a
                tail = (b and #b == 6) and b or acc[3]
                break
            end
        end
    end
    return head, tail
end

local accent_head, accent_tail = read_accent()

local colors = {
    active   = { colors = { "rgb(" .. accent_head .. ")", "rgb(" .. accent_tail .. ")" }, angle = 45 },
    inactive = scheme.inactive,
    urgent   = scheme.urgent,
    bright   = scheme.bright,
    bg       = scheme.bg,
}

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 8,

        border_size = 2,

        col = {
            active_border   = colors.active,
            inactive_border = colors.inactive,
        },

        resize_on_border = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 6,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = scheme.shadow,
        },

        blur = {
            enabled    = true,
            size       = 2,
            passes     = 3,
            noise      = 0.05,
            vibrancy   = 0.1696,
            xray       = false,
            popups     = true,
        },
    },

    animations = {
        enabled = true,
    },

    misc = {
        disable_hyprland_logo   = true,
        disable_splash_rendering = true,
        background_color        = colors.bg,
        force_default_wallpaper = 0,

        allow_session_lock_restore = true,
    },
})

return colors
