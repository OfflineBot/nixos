{
    flake.modules.nixos.host-laptop = {
        networking.networkmanager.wifi.powersave = false;

        services.upower.enable = true;

        boot.extraModprobeConfig = ''
            options rtw89_pci disable_aspm_l1=y disable_aspm_l1ss=y disable_clkreq=y
            options rtw89_core disable_ps_mode=y
        '';
    };
}
