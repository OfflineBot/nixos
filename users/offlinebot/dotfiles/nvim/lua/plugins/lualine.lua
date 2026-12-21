return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons', 'catppuccin', 'mellow' },
    config = function()
        local theme = require('theme').lualine()

        require('lualine').setup({
            options = {
                theme = theme
            },
            sections = {
                lualine_a = {'mode'},
                lualine_b = {'branch', 'diff', 'diagnostics'},
                lualine_c = {'filename'},
                lualine_x = {'encoding', 'fileformat', 'filetype'},
                lualine_y = {'progress'},
                lualine_z = {'location', {
                    function()
                        return os.date("%H:%M")
                    end,
                    icon = '󰥔'
                }}
            },
        })
    end
}
