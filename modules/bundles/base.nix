{ config, ... }:
let
    inherit (config.flake.modules) nixos homeManager;
in
{
    flake.modules.nixos.base = {
        imports = with nixos; [
            nix
            boot
            locale
            networking
            home-manager
            sops
            openssh
            tailscale
            fish
            nvim
        ];

        home-manager.sharedModules = [ homeManager.base ];
    };

    flake.modules.homeManager.base = {
        imports = with homeManager; [
            fish
            nvim
            cli-tools
            ssh-client
        ];
    };
}
