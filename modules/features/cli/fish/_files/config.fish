



# --- tty colors ---------------------------------------------
if status is-interactive
    eval (dircolors -c ~/.dircolors | string replace 'LS_COLORS=' 'set -x LS_COLORS ' | string replace ';$' '' )
end

set -gx TERMINAL kitty
set -gx EDITOR nvim
set -gx VISUAL nvim
set -x GOPROXY direct
set -x XCOMPOSEFILE $HOME/.XCompose
set fish_greeting ""

fish_add_path $HOME/.local/bin


function fish_command_not_found
    cowsay "Command not found: $argv[1]"
end

function rebuild
    sudo nixos-rebuild switch --flake ~/nix#$(hostname)
end

function home-server 
    ssh offlinebot@100.67.28.61
end

function cff
    clear
    fastfetch
end

# Prompt liegt jetzt in functions/fish_prompt.fish (+ fish_right_prompt.fish)

if status is-interactive
    zoxide init --cmd cd fish | source

    # eza statt ls
    alias ls "eza --icons --group-directories-first"
    alias ll "eza --icons --group-directories-first -la"
    alias la "eza --icons --group-directories-first -a"
    alias lt "eza --icons --group-directories-first --tree --level=2"

    # fzf: Ctrl+R fuzzy History, Ctrl+T Dateien (fd + bat-Preview), Alt+C Verzeichnisse
    if command -q fzf
        fzf --fish | source
        set -gx FZF_DEFAULT_COMMAND "fd --type f --hidden --follow --exclude .git"
        set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
        set -gx FZF_CTRL_T_OPTS "--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
        set -gx FZF_ALT_C_COMMAND "fd --type d --hidden --follow --exclude .git"
        # colours come from the active theme (themes/theme.fish)
        set -gx FZF_DEFAULT_OPTS "--height 40% --layout=reverse --border=rounded $__theme_fzf_colors"
    end
end


# --- wayland env for ssh/tmux shells ------------------------
if not set -q WAYLAND_DISPLAY
    set -l _rt /run/user/(id -u)
    if test -d $_rt
        set -l _wl (command ls $_rt 2>/dev/null | string match -r '^wayland-[0-9]+$' | head -n1)
        if test -n "$_wl"
            set -gx XDG_RUNTIME_DIR $_rt
            set -gx WAYLAND_DISPLAY $_wl
            set -l _sock (command ls $_rt 2>/dev/null | string match -r '^niri\..*\.sock$' | head -n1)
            if test -n "$_sock"
                set -gx NIRI_SOCKET $_rt/$_sock
            end
        end
    end
end
