{
    flake.modules.nixos.onlyoffice = { config, pkgs, ... }:
        let
            domain = config.homelab.domain;
            office = "office.${domain}";
            wopi = "wopi.${domain}";

            cspFile = pkgs.writeText "opencloud-csp.yaml" ''
                directives:
                child-src: ["'self'"]
                connect-src: ["'self'", "blob:", "https://${office}/", "https://raw.githubusercontent.com/opencloud-eu/awesome-apps/", "https://update.opencloud.eu/"]
                default-src: ["'none'"]
                font-src: ["'self'"]
                frame-ancestors: ["'self'"]
                frame-src: ["'self'", "blob:", "https://${office}/", "https://embed.diagrams.net/"]
                img-src: ["'self'", "data:", "blob:", "https://${office}/", "https://raw.githubusercontent.com/opencloud-eu/awesome-apps/"]
                manifest-src: ["'self'"]
                media-src: ["'self'"]
                object-src: ["'self'", "blob:"]
                script-src: ["'self'", "'unsafe-inline'", "https://${office}/"]
                style-src: ["'self'", "'unsafe-inline'"]
            '';
        in
        {
            sops.secrets.onlyoffice-jwt = { owner = "onlyoffice"; };
            sops.secrets.onlyoffice-nonce = { owner = "onlyoffice"; group = "onlyoffice"; mode = "0440"; };

            services.onlyoffice = {
                enable = true;
                hostname = office;
                wopi = true;
                jwtSecretFile = config.sops.secrets.onlyoffice-jwt.path;
                securityNonceFile = config.sops.secrets.onlyoffice-nonce.path;
                allowLocalConnections = true;
            };

            security.acme.certs.${office} = { };
            security.acme.certs.${wopi} = { };

            services.nginx.virtualHosts.${office} = {
                addSSL = true;
                useACMEHost = office;
            };

            services.nginx.virtualHosts.${wopi} = {
                onlySSL = true;
                useACMEHost = wopi;
                extraConfig = config.homelab.allowOnly [ ];
                locations."/" = {
                    proxyPass = "http://127.0.0.1:9300";
                    extraConfig = "client_max_body_size 0;";
                };
            };

            services.opencloud.environment = {
                OC_ADD_RUN_SERVICES = "collaboration,auth-app";
                COLLABORATION_APP_NAME = "OnlyOffice";
                COLLABORATION_APP_PRODUCT = "OnlyOffice";
                COLLABORATION_APP_ADDR = "https://${office}";
                COLLABORATION_APP_INSECURE = "false";
                COLLABORATION_WOPI_SRC = "https://${wopi}";
                COLLABORATION_HTTP_ADDR = "127.0.0.1:9300";
                PROXY_CSP_CONFIG_FILE_LOCATION = "${cspFile}";
                COLLABORATION_APP_PROOF_DISABLE = "true";
            };
        };
}
