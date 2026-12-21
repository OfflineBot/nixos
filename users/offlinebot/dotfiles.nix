{ config, ... }:
{

	xdg.configFile."fish" = {
	  source = ./dotfiles/fish;
	  recursive = true;
	};

	xdg.configFile."hypr" = {
	  source = ./dotfiles/hypr;
	  recursive = true;
	};

	xdg.configFile."kitty" = {
	  source = ./dotfiles/kitty;
	  recursive = true;
	};

	xdg.configFile."nvim" = {
	  source = ./dotfiles/nvim;
	  recursive = true;
	};

	xdg.configFile."quickshell" = {
	  source = ./dotfiles/quickshell;
	  recursive = true;
	};

    home.file.".wallpapers".source = ./dotfiles/wallpapers;
}
