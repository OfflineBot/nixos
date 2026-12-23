
{ config, pkgs, ... }:

{
    networking.hostName = "server";
    imports =
        [
            # Base
            # ./hardware-configuration.nix

            # Extra Modules
            ../../modules/common
            ../../modules/server

            # User
            ../../users/offlinebot
            ../../users/git
        ];
}

