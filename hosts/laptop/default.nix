
{ config, pkgs, ... }:

{
    networking.hostName = "laptop";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            #./powersave.nix

            # Extra Modules
            ../../modules/common
            ../../modules/desktop
            ../../modules/gaming

            # User
            ../../users/offlinebot
        ];
}

