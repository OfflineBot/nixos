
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
        users.users.offlinebot = {
            hashedPasswordFile = lib.mkForce null;
            initialPassword = "test";
        };

        environment.systemPackages = [ pkgs.age ];

        virtualisation.forwardPorts = [
            { from = "host"; host.port = 8080; guest.port = 80; }
            { from = "host"; host.port = 2222; guest.port = 22; }
        ];

        services.nginx.virtualHosts."git.offlinebot.app" = {
            enableACME = lib.mkForce false;
            forceSSL = lib.mkForce false;
        };

        networking.firewall.allowedTCPPorts = [ 22 ];
        services.tailscale.enable = lib.mkForce false;
    };
}

