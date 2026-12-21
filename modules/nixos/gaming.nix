
{ pkgs, ... }:

{

    # Cachy Kernel
    nix.settings = {
        substituters = [
            "https://cache.nixos.org/"
                "https://cache.lantian.pub/lantian"
        ];

        trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
                "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        ];
    };
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore;

    # Steam
    programs.gamemode.enable = true;
    programs.steam = {
        enable = true;
        gamescopeSession.enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
    };

    hardware.graphics = {
        enable = true;
        enable32Bit = true;
    };
}
