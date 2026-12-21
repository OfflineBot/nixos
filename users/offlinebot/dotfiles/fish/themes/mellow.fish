# Mellow: fish syntax colours, fzf and bat.
# themes/theme.fish points here when this scheme is active.
set --global fish_color_autosuggestion 757581
set --global fish_color_cancel f5a191
set --global fish_color_command aca1cf
set --global fish_color_comment 878694
set --global fish_color_cwd e6b99d
set --global fish_color_cwd_root f5a191
set --global fish_color_end ffae9f
set --global fish_color_error f5a191
set --global fish_color_escape ea83a5
set --global fish_color_history_current --bold
set --global fish_color_host aca1cf
set --global fish_color_host_remote 90b99f
set --global fish_color_keyword f5a191
set --global fish_color_normal c9c7cd
set --global fish_color_operator ecaad6
set --global fish_color_option 90b99f
set --global fish_color_param f591b2
set --global fish_color_quote 90b99f
set --global fish_color_redirection ecaad6 --bold
set --global fish_color_search_match --background=2e2e31
set --global fish_color_selection c9c7cd --bold --background=2e2e31
set --global fish_color_status f5a191
set --global fish_color_user 9dc6ac
set --global fish_color_valid_path --underline
set --global fish_pager_color_completion c9c7cd
set --global fish_pager_color_description 757581 -i
set --global fish_pager_color_prefix ecaad6 --bold --underline
set --global fish_pager_color_progress 757581
set --global fish_pager_color_selected_background --background=2e2e31

# fzf colours, picked up by FZF_DEFAULT_OPTS in config.fish
set --global __theme_fzf_colors "--color=bg+:#2e2e31,bg:-1,gutter:-1,spinner:#f0c5a9,hl:#ea83a5 --color=fg:#c9c7cd,header:#90b99f,info:#f5a191,pointer:#aca1cf --color=marker:#f0c5a9,fg+:#c9c7cd,prompt:#e29eca,hl+:#ea83a5 --color=selected-bg:#3e3e43,border:#57575f,label:#c9c7cd,query:#aca1cf"

# bat theme (bat/config sets none, so this wins)
set --global --export BAT_THEME "mellow"
