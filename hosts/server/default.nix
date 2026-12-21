
{ config, pkgs, ... }:

{
    networking.hostName = "server";
    imports =
        [
            # Base
            # ./hardware-configuration.nix
            ../default/default.nix

            # Extra Modules
            ../../modules/server

            # User
            ../../users/offlinebot
            ../../users/git
        ];
}

