{ ... }:
let host = "vault.offlinebot.app"; in
{
    services.vaultwarden = {
        enable = true;
        backupDir = "/var/backup/vaultwarden";
        config = {
            DOMAIN = "https://${host}";
            SIGNUPS_ALLOWED = false;
            ROCKET_ADDRESS = "127.0.0.1";
            ROCKET_PORT = 8222;
        };
    };

    security.acme.certs.${host} = { };

    services.nginx.virtualHosts.${host} = {
        onlySSL = true;
        useACMEHost = host;
        extraConfig = ''
            allow 100.64.0.0/10;
            allow fd7a:115c:a1e0::/48;
            deny all;
        '';
        locations."/" = {
            proxyPass = "http://127.0.0.1:8222";
            proxyWebsockets = true;
        };
    };
}
