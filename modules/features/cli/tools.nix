{
    flake.modules.homeManager.cli-tools = { pkgs, ... }: {
        home.packages = with pkgs; [
            git
            github-cli
            tmux
            tree
            eza
            btop
            killall
            fastfetch
            jq
            zip
            unzip
            ethtool
            sops
            cowsay
        ];
    };
}
