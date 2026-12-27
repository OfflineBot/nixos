{
    flake.modules.nixos.nvim = { pkgs, ... }: {
        environment.systemPackages = with pkgs; [ vim neovim ];
    };

    flake.modules.homeManager.nvim = { pkgs, ... }: {
        home.packages = with pkgs; [ neovim vim tree-sitter ];

        xdg.configFile."nvim" = {
            source = ./_files;
            recursive = true;
        };
    };
}
