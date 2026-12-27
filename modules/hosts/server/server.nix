{ config, inputs, ... }:
let
    inherit (config.flake.modules) nixos;
in
{
    flake.nixosConfigurations.server = inputs.nixpkgs.lib.nixosSystem {
        modules = [ nixos.host-server ];
    };

    flake.modules.nixos.host-server = {
        imports = with nixos; [
            ./_hardware-configuration.nix
            base
            server
            offlinebot
        ];

        networking.hostName = "server";
        system.stateVersion = "26.11";
    };
}
