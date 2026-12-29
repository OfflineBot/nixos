{
    flake.modules.homeManager.cli-tools = { pkgs, ... }: {
        home.packages = with pkgs; [
            git
            github-cli
            tmux
            tree
            eza
            btop-cuda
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
