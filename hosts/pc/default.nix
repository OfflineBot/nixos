
{ config, pkgs, ... }:

{
    networking.hostName = "pc";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            ./storage.nix

            # Extra Modules
            ../../modules/common
            ../../modules/desktop
            ../../modules/gaming

            # User
            ../../users/offlinebot
        ];
}

