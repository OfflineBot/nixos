
{ config, pkgs, ... }:

{
    networking.hostName = "server";
    imports =
        [
            # Base
            ./hardware-configuration.nix
            ../default/default.nix

            # Extra Modules
            ../../modules/nixos/fish.nix
        ];
}

