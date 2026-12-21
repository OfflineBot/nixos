{ config, pkgs, ...}:
{
	home.username = "offlinebot";
	home.homeDirectory = "/home/offlinebot";

    home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        x11.enable = true;

        package = pkgs.adwaita-icon-theme;
        name = "Adwaita";
        size = 24;
    };

	home.stateVersion = "26.11";
	programs.home-manager.enable = true;
}
