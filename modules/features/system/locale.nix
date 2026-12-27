{
    flake.modules.nixos.locale =
        let
            german = "de_DE.UTF-8";
        in
        {
            time.timeZone = "Europe/Berlin";

            i18n.defaultLocale = "en_US.UTF-8";
            i18n.extraLocaleSettings = {
                LC_ADDRESS = german;
                LC_IDENTIFICATION = german;
                LC_MEASUREMENT = german;
                LC_MONETARY = german;
                LC_NAME = german;
                LC_NUMERIC = german;
                LC_PAPER = german;
                LC_TELEPHONE = german;
                LC_TIME = german;
            };

            services.xserver.xkb = {
                layout = "us";
                variant = "";
            };
        };
}
