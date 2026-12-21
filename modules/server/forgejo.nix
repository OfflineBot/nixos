{ config, ...}: 
{
    services.forgejo = {
        enable = true;
        user = "git";
        group = "git";
        settings.server = {
            DOMAIN = "offlinebot.app";
            ROOT_URL = "https://offlinebot.app/";
            HTTP_PORT = 3000;
        };
    };

    services.nginx.virtualHosts."offlinebot.app" = {
        forceSSL = true;
        enableACME = true;
        locations."/".proxyPass = "http://localhost:3000";
    };
}
