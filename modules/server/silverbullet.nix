{ ... }:
let host = "notes.offlinebot.app"; in
{
    services.silverbullet = {
        enable = true;
        listenPort = 3001;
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
            proxyPass = "http://127.0.0.1:3001";
            proxyWebsockets = true;
        };
    };
}
