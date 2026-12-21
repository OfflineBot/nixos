{
    description = "HomeLab Setup";

    inputs = {
        nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        nix-cachyos-kernel = {
            url = "github:xddxdd/nix-cachyos-kernel/release";
        };
    };

    outputs = { self, nixpkgs, home-manager, nix-cachyos-kernel, ... }: {
        nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";

            modules = [
                ./hosts/laptop
                home-manager.nixosModules.home-manager
                {
                    nixpkgs.overlays = [
                        nix-cachyos-kernel.overlays.pinned
                    ];
                }
                ./modules/nixos/home-manager.nix
            ];
        };
    };
}
