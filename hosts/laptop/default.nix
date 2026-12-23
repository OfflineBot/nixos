
{ config, pkgs, ... }:

{
    networking.hostName = "laptop";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            #../default/default.nix

            # Extra Modules
            ../../modules/common
            ../../modules/desktop
            ../../modules/gaming

            # User
            ../../users/offlinebot
        ];
}

