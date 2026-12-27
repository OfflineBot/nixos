
{ config, pkgs, ... }:

{
    networking.hostName = "pc";

    services.displayManager.autoLogin = {
        enable = true;
        user = "offlinebot";
    };
    services.displayManager.defaultSession = "hyprland";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            ./storage.nix
            ./wol.nix
            ./nvidia.nix

            # Extra Modules
            ../../modules/common
            ../../modules/desktop
            ../../modules/gaming
            #../../modules/server
            ../../modules/afro_bench

            # User
            ../../users/offlinebot
            ../../users/git
        ];
}

