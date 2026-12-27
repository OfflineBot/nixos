{ config, inputs, ... }:
let
    inherit (config.flake.modules) nixos;
in
{
    flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
        modules = [ nixos.host-laptop ];
    };

    flake.modules.nixos.host-laptop = {
        imports = with nixos; [
            ./_hardware-configuration.nix
            base
            desktop
            dev
            gaming
            offlinebot
        ];

        networking.hostName = "laptop";
        system.stateVersion = "26.11";
    };
}
