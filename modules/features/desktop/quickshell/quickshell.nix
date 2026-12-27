{
    flake.modules.homeManager.quickshell = { pkgs, ... }: {
        home.packages = [ pkgs.quickshell ];

        xdg.configFile."quickshell" = {
            source = ./_files;
            recursive = true;
        };
    };
}
