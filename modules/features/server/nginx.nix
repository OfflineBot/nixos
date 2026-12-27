{
    flake.modules.nixos.nginx = {
        services.nginx = {
            enable = true;
            recommendedProxySettings = true;
            recommendedTlsSettings = true;
            recommendedGzipSettings = true;
            recommendedOptimisation = true;

            virtualHosts."_" = {
                default = true;
                locations."/".return = "404";
            };
        };
    };
}
