{ config, pkgs, ...}:
{
	home.username = "offlinebot";
	home.homeDirectory = "/home/offlinebot";

	home.stateVersion = "26.11";
	programs.home-manager.enable = true;
}
