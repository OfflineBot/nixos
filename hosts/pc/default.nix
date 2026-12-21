
{ config, pkgs, ... }:

{
    networking.hostName = "pc";
    imports =
        [
            # Base
            # ./hardware-configuration.nix
            ../default/default.nix

            # Extra Modules
            ../../modules/desktop
            ../../modules/gaming

            # User
            ../../users/offlinebot
        ];
}

