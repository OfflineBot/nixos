{
    flake.modules.nixos.immich = { config, ... }:
        let
            host = "immich.${config.homelab.domain}";
        in
        {
            services.immich = {
                enable = true;
                host = "127.0.0.1";
                port = 2283;
            };

            security.acme.certs.${host} = { };

            services.nginx.virtualHosts.${host} = {
                onlySSL = true;
                useACMEHost = host;
                extraConfig = config.homelab.allowOnly [ ];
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
        };
}
