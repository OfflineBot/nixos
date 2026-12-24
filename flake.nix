{
    description = "HomeLab Setup";

    nixConfig = {
        extra-substituters = [ "https://cache.lantian.pub/lantian" ];
        extra-trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];
    };

    inputs = {
        nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        nix-cachyos-kernel = {
            url = "github:xddxdd/nix-cachyos-kernel/release";
        };

        sops-nix = {
            url = "github:Mic92/sops-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        noodle = { url = "github:offlinebot/noodle"; flake = false; };
        afro = { url = "github:offlinebot/afro_site"; flake = false; };
        home-v4 = { url = "github:offlinebot/home-v4"; flake = false; };
        piano = { url = "github:offlinebot/piano"; flake = false; };
        wled = { url = "github:offlinebot/wled_home_server"; flake = false; };
    };

    outputs = { nixpkgs, home-manager, ... }@inputs: {
        nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = { inherit inputs; };

            modules = [
                ./hosts/laptop
                home-manager.nixosModules.home-manager
            ];
        };

        nixosConfigurations.pc = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = { inherit inputs; };

            modules = [
                ./hosts/pc
                home-manager.nixosModules.home-manager
            ];
        };

        nixosConfigurations.server = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = { inherit inputs; };

            modules = [
                ./hosts/server
                home-manager.nixosModules.home-manager
            ];
        };
    };
}
