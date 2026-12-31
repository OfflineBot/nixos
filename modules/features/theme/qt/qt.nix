{
    flake.modules.homeManager.qt = { pkgs, ... }: {
        qt = {
            enable = true;
            platformTheme.name = "kde";
            style.name = "breeze";
        };

        home.packages = [
            pkgs.kdePackages.breeze-icons
            pkgs.kdePackages.qqc2-desktop-style
        ];

        xdg.dataFile."color-schemes/Mellow.colors".source = ./_files/Mellow.colors;
        xdg.configFile."kdeglobals".source = ./_files/Mellow.colors;
    };
}
