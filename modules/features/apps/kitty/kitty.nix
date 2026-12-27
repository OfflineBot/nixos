{
    flake.modules.homeManager.kitty = { pkgs, ... }: {
        home.packages = [ pkgs.kitty ];

        xdg.configFile."kitty" = {
            source = ./_files;
            recursive = true;
        };
    };
}
