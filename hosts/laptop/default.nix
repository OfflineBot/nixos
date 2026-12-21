
{ config, pkgs, ... }:

{
    networking.hostName = "laptop";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            ../default/default.nix

            # Extra Modules
            ../../modules/nixos/fish.nix
            ../../modules/nixos/hyprland.nix
            ../../modules/nixos/gaming.nix

            ../../users/offlinebot
        ];
}

