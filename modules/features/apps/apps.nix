{
    flake.modules.homeManager.desktop-apps = { pkgs, ... }: {
        home.packages = with pkgs; [
            vesktop
            obsidian
            opencloud-desktop
            pavucontrol
            openvpn
        ];

        services.easyeffects.enable = true;
    };
}
