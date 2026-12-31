{ config, ... }:
let
    inherit (config.flake.modules) nixos homeManager;
in
{
    flake.modules.nixos.desktop = {
        imports = with nixos; [
            hyprland
            gdm
            gtk
            audio
            printing
        ];

        home-manager.sharedModules = [ homeManager.desktop ];
    };

    flake.modules.homeManager.desktop = {
        imports = with homeManager; [
            hyprland
            quickshell
            kitty
            gtk
            qt
            wallpapers
            fonts
            firefox
            desktop-apps
        ];
    };
}
