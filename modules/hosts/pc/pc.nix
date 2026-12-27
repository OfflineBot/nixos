{ config, inputs, ... }:
let
    inherit (config.flake.modules) nixos;
in
{
    flake.nixosConfigurations.pc = inputs.nixpkgs.lib.nixosSystem {
        modules = [ nixos.host-pc ];
    };

    flake.modules.nixos.host-pc = {
        imports = with nixos; [
            ./_hardware-configuration.nix
            base
            desktop
            dev
            gaming
            nvidia
            dgx-spark
            offlinebot
        ];

        networking.hostName = "pc";

        services.displayManager = {
            autoLogin = {
                enable = true;
                user = "offlinebot";
            };
            defaultSession = "hyprland";
        };

        system.stateVersion = "26.11";
    };
}
