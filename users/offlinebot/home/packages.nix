{ config, pkgs, ...}:
{
    home.packages = with pkgs; [
        kitty
        fish
        git
        neovim vim tree-sitter
        zoxide
        tree
        git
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
        firefox

        gcc gnumake nodejs
        github-cli
	];
}
