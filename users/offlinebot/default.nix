{ pkgs, ... }:

{

    users.users.offlinebot = {
        isNormalUser = true;
        description = "OfflineBot";
        extraGroups = [ "networkmanager" "wheel" ];
        shell = pkgs.fish;
    };

    home-manager.users.offlinebot = import ./home;
}

