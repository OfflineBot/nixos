{ config, ... }:
let
    homeManager = config.flake.modules.homeManager;
in
{
    flake.modules.nixos.dev = {
        home-manager.sharedModules = [ homeManager.dev ];
    };

    flake.modules.homeManager.dev = { pkgs, ... }: {
        home.packages = with pkgs; [
            gcc
            gnumake
            mold
            cargo
            go
            nodejs
            python3
            pyright
            basedpyright
            marksman
            claude-code
        ];
    };
}
