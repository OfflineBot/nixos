{
    flake.modules.nixos.nvim = { pkgs, ... }: {
        environment.systemPackages = with pkgs; [ vim neovim ];
    };

    flake.modules.homeManager.nvim = { pkgs, ... }: {
        home.packages = with pkgs; [ neovim vim tree-sitter fd ripgrep prettierd ];

        xdg.configFile."nvim" = {
            source = ./_files;
            recursive = true;
        };

        xdg.dataFile."nvim/site/spell/de.utf-8.spl".source = pkgs.fetchurl {
            url = "https://ftp.nluug.nl/pub/vim/runtime/spell/de.utf-8.spl";
            sha256 = "1ld3hgv1kpdrl4fjc1wwxgk4v74k8lmbkpi1x7dnr19rldz11ivk";
        };

        xdg.dataFile."nvim/site/spell/de.utf-8.sug".source = pkgs.fetchurl {
            url = "https://ftp.nluug.nl/pub/vim/runtime/spell/de.utf-8.sug";
            sha256 = "0j592ibsias7prm1r3dsz7la04ss5bmsba6l1kv9xn3353wyrl0k";
        };
    };
}
