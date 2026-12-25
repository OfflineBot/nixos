{ ... }:
let host = "photos.offlinebot.app"; in
{
    services.immich = {
        enable = true;
        host = "127.0.0.1";
        port = 2283;
        # mediaLocation = "/var/lib/immich";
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
            proxyPass = "http://127.0.0.1:2283";
            proxyWebsockets = true;
            extraConfig = ''
                client_max_body_size 0;
                proxy_read_timeout 600s;
                proxy_send_timeout 600s;
            '';
        };
    };
}
