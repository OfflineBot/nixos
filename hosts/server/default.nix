
{ config, pkgs, lib, ... }:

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

    virtualisation.vmVariant = {
        virtualisation.forwardPorts = [
            { from = "host"; host.port = 8080; guest.port = 80; }
            { from = "host"; host.port = 2222; guest.port = 22; }
        ];

        services.nginx.virtualHosts."git.offlinebot.app" = {
            enableACME = lib.mkForce false;
            forceSSL = lib.mkForce false;
        };

        users.users.offlinebot.initialPassword = "test";
    };
}

