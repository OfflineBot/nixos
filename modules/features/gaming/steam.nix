{
    flake.modules.nixos.steam = {
        programs.gamemode.enable = true;

        programs.steam = {
            enable = true;
            gamescopeSession.enable = true;
            remotePlay.openFirewall = true;
            dedicatedServer.openFirewall = true;
        };

        hardware.graphics = {
            enable = true;
            enable32Bit = true;
        };
    };
}
