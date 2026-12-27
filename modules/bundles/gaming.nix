{ config, ... }:
let
    inherit (config.flake.modules) nixos;
in
{
    flake.modules.nixos.gaming = {
        imports = with nixos; [
            cachyos-kernel
            steam
        ];
    };
}
