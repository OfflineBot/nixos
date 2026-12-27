{
    flake.modules.nixos.offlinebot = { config, pkgs, ... }: {
        sops.secrets.offlinebot-password.neededForUsers = true;

        users.users.offlinebot = {
            isNormalUser = true;
            description = "OfflineBot";
            extraGroups = [ "networkmanager" "wheel" ];
            shell = pkgs.fish;
            hashedPasswordFile = config.sops.secrets.offlinebot-password.path;
        };

        home-manager.users.offlinebot = {
            home.stateVersion = "26.11";
            programs.home-manager.enable = true;
        };
    };
}
