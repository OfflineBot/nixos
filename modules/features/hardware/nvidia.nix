{
    flake.modules.nixos.nvidia = { config, ... }: {
        services.xserver.videoDrivers = [ "nvidia" ];

        hardware.nvidia = {
            open = true;
            modesetting.enable = true;
            nvidiaSettings = true;
            package = config.boot.kernelPackages.nvidiaPackages.stable;
        };
    };
}
