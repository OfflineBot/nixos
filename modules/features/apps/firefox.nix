{
    flake.modules.homeManager.firefox = {
        programs.firefox = {
            enable = true;

            profiles.default = {
                id = 0;
                isDefault = true;
                path = "gq6je2r2.default";

                settings = {
                    "sidebar.revamp" = true;
                    "sidebar.verticalTabs" = true;
                    "ui.key.menuAccessKeyFocuses" = false;
                };

                search = {
                    force = true;
                    default = "ddg";
                    privateDefault = "ddg";
                };
            };
        };
    };
}
