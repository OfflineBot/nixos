{
    flake.modules.nixos.gtk = {
        programs.dconf.enable = true;
    };

    flake.modules.homeManager.gtk = { pkgs, ... }: {
        xdg.dataFile."themes/mellow" = {
            source = ./_files;
            recursive = true;
        };

        gtk = {
            enable = true;
            theme.name = "mellow";
        };

        home.pointerCursor = {
            enable = true;
            gtk.enable = true;
            x11.enable = true;
            package = pkgs.catppuccin-cursors.mochaDark;
            name = "catppuccin-mocha-dark-cursors";
            size = 24;
        };
    };
}
