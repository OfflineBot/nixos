{ config, ... }:
let host = "auth.offlinebot.app"; in
{
    sops.secrets.pocket-id-encryption-key.owner = "pocket-id";

    services.pocket-id = {
        enable = true;
        settings = {
            APP_URL = "https://${host}";
            HOST = "127.0.0.1";
            PORT = 1411;
            TRUST_PROXY = true;
            ANALYTICS_DISABLED = true;
        };
        credentials.ENCRYPTION_KEY = config.sops.secrets.pocket-id-encryption-key.path;
    };

    networking.hosts."100.121.49.124" = [ host ];

    networking.firewall.interfaces."br-+".allowedTCPPorts = [ 443 ];

    security.acme.certs.${host} = { };

    services.nginx.virtualHosts.${host} = {
        onlySSL = true;
        useACMEHost = host;
        extraConfig = ''
            allow 100.64.0.0/10;
            allow fd7a:115c:a1e0::/48;
            allow 172.16.0.0/12;
            deny all;
        '';
        locations."/" = {
            proxyPass = "http://127.0.0.1:1411";
            proxyWebsockets = true;
        };
    };
}
