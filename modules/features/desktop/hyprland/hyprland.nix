{
    flake.modules.nixos.hyprland = { pkgs, ... }: {
        programs.hyprland = {
            enable = true;
            withUWSM = true;
        };

        xdg.portal = {
            enable = true;
            extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        };
    };

    flake.modules.homeManager.hyprland = { pkgs, ... }: {
        home.packages = with pkgs; [
            hyprlock
            awww
            wl-clipboard
            brightnessctl
            grim
            slurp
            libnotify
        ];

        xdg.configFile."hypr" = {
            source = ./_files;
            recursive = true;
        };
    };
}
