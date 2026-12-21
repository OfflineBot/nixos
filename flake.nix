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

    outputs = { nixpkgs, home-manager, ... }@inputs: {
        nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = { inherit inputs; };

            modules = [
                ./hosts/laptop
                home-manager.nixosModules.home-manager
                {
                    nixpkgs.overlays = [
                        inputs.nix-cachyos-kernel.overlays.pinned
                    ];
                }
            ];
        };
    };
}
