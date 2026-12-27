# Catppuccin Mocha: fish syntax colours, fzf and bat.
# themes/theme.fish points here when this scheme is active.
set --global fish_color_autosuggestion 6c7086
set --global fish_color_cancel f38ba8
set --global fish_color_command 89b4fa
set --global fish_color_comment 7f849c
set --global fish_color_cwd f9e2af
set --global fish_color_cwd_root f38ba8
set --global fish_color_end fab387
set --global fish_color_error f38ba8
set --global fish_color_escape eba0ac
set --global fish_color_history_current --bold
set --global fish_color_host 89b4fa
set --global fish_color_host_remote a6e3a1
set --global fish_color_keyword f38ba8
set --global fish_color_normal cdd6f4
set --global fish_color_operator f5c2e7
set --global fish_color_option a6e3a1
set --global fish_color_param f2cdcd
set --global fish_color_quote a6e3a1
set --global fish_color_redirection f5c2e7 --bold
set --global fish_color_search_match --background=313244
set --global fish_color_selection cdd6f4 --bold --background=313244
set --global fish_color_status f38ba8
set --global fish_color_user 94e2d5
set --global fish_color_valid_path --underline
set --global fish_pager_color_completion cdd6f4
set --global fish_pager_color_description 6c7086 -i
set --global fish_pager_color_prefix f5c2e7 --bold --underline
set --global fish_pager_color_progress 6c7086
set --global fish_pager_color_selected_background --background=313244

# fzf colours, picked up by FZF_DEFAULT_OPTS in config.fish
set --global __theme_fzf_colors "--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc --color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 --color=selected-bg:#45475a,border:#585b70,label:#cdd6f4"

# bat theme (bat/config sets none, so this wins)
set --global --export BAT_THEME "Catppuccin Mocha"
