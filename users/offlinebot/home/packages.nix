{ pkgs, ...}:
{
    home.packages = with pkgs; [
        kitty
        git
        neovim vim tree-sitter
        zoxide
        tree
        cowsay eza
        btop
        killall
        go
        awww
        hyprlock
        pyright
        basedpyright
        python3
        quickshell
        wl-clipboard
        vesktop
        fastfetch
        zip unzip
        openvpn
        pavucontrol

        gcc gnumake nodejs
        github-cli
        claude-code
        brightnessctl
        mold
        cargo
        sops
        ethtool
        tmux
        jq
        marksman
        obsidian
        opencloud-desktop
    ];
}
