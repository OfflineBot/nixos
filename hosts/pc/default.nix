
{ config, pkgs, ... }:

{
    networking.hostName = "pc";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            ./storage.nix
            ./wol.nix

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

