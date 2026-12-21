{ pkgs, ... }:

{
    programs.hyprland = {
        enable = true;
        withUWSM = true;
    };

    services.displayManager.gdm.enable = true;

    xdg.portal = {
        enable = true;
        extraPortals = [
            pkgs.xdg-desktop-portal-gtk
        ];
    };
}
