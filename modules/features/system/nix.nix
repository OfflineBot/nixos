{
    flake.modules.nixos.nix = { pkgs, ... }: {
        nix.package = pkgs.lixPackageSets.stable.lix;
        nixpkgs.overlays = [
            (final: prev: {
                inherit (prev.lixPackageSets.stable) nixpkgs-review nix-eval-jobs nix-fast-build colmena;
            })
        ];
        nix.settings = {
            experimental-features = [ "nix-command" "flakes" ];
            trusted-users = [ "@wheel" ];
        };
        nixpkgs.config.allowUnfree = true;
    };
}
