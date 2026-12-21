{ pkgs, ... }:

{
    users.users.offlinebot = {
        isNormalUser = true;
        description = "OfflineBot";
        extraGroups = [ "networkmanager" "wheel" ];
        shell = pkgs.fish;
    };


    home-manager.users.offlinebot = {
        imports = [
            ./home
        ];

        home.stateVersion = "26.11";
        programs.home-manager.enable = true;
    };
}

