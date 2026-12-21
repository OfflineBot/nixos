
{ config, pkgs, ... }:

{
    networking.hostName = "pc";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            ../default/default.nix

            # Extra Modules
            ../../modules/nixos/desktop
            ../../modules/nixos/gaming

            # User
            ../../users/offlinebot
        ];
}

