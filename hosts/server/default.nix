
{ config, pkgs, lib, ... }:

{
    networking.hostName = "server";
    programs.dconf.enable = true;
    imports =
        [
            # Base
            ./hardware-configuration.nix

            # Extra Modules
            ../../modules/common
            ../../modules/server

            # User
            ../../users/offlinebot
            ../../users/git
        ];

    # virtualisation.vmVariant = {
    #     users.users.offlinebot = {
    #         hashedPasswordFile = lib.mkForce null;
    #         initialPassword = "test";
    #     };
    #
    #     environment.systemPackages = [ pkgs.age ];
    #
    #     virtualisation.forwardPorts = [
    #         { from = "host"; host.port = 8080; guest.port = 80; }
    #         { from = "host"; host.port = 2222; guest.port = 22; }
    #     ];
    #
    #     networking.firewall.allowedTCPPorts = [ 22 80 ];
    #
    #     services.tailscale.enable = lib.mkForce false;
    #     services.cloudflared.enable = lib.mkForce false;
    # };
}

