{ config, ...}: 
{
    services.forgejo = {
        enable = true;
        user = "git";
        group = "git";
        settings.server = {
            DOMAIN = "git.offlinebot.app";
            ROOT_URL = "https://git.offlinebot.app/";
            HTTP_PORT = 3000;
            SSH_DOMAIN = "git.offlinebot.app";
        };
    };

    services.nginx.virtualHosts."git.offlinebot.app" = {
        forceSSL = true;
        enableACME = true;
        locations."/".proxyPass = "http://localhost:3000";
    };

    settings.server.HTTP_ADDR = "127.0.0.1";
    settings.service.DISABLE_REGISTRATION = true;
}
