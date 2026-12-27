{
    flake.modules.nixos.nix = {
        nix.settings = {
            experimental-features = [ "nix-command" "flakes" ];
            trusted-users = [ "@wheel" ];
        };
        nixpkgs.config.allowUnfree = true;
    };
}
