{
    flake.modules.homeManager.fonts = { pkgs, ... }: {
        home.packages = with pkgs; [
            nerd-fonts.fira-code
            nerd-fonts.meslo-lg
        ];

        fonts.fontconfig.enable = true;
    };
}
