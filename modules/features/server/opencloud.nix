{
    flake.modules.nixos.opencloud = { config, pkgs, ... }:
        let
            host = "cloud.${config.homelab.domain}";

            webApps = pkgs.linkFarm "opencloud-web-apps" [
                {
                    name = "excalidraw";
                    path = pkgs.fetchzip {
                        url = "https://github.com/opencloud-eu/web-extensions/releases/download/excalidraw-v1.3.0/excalidraw-1.3.0.zip";
                        hash = "sha256-YBE7avVBmicaaY7CdH7NVjbWcR+ap6cBsej63Pt2GL8=";
                    };
                }
            ];

            proxy = {
                proxyPass = "http://127.0.0.1:9200";
                proxyWebsockets = true;
                extraConfig = ''
                    client_max_body_size 0;
                    proxy_buffering off;
                    proxy_request_buffering off;
                '';
            };

            publicProxy = proxy // {
                recommendedProxySettings = false;
                extraConfig = proxy.extraConfig + ''
                    proxy_set_header Host $host;
                    proxy_set_header X-Real-IP $remote_addr;
                    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                    proxy_set_header X-Forwarded-Proto https;
                    proxy_set_header X-Forwarded-Host $host;
                '';
            };
        in
        {
            security.acme.certs.${host} = { };

            services.opencloud = {
                enable = true;
                package = pkgs.opencloud-production;
                url = "https://${host}";
                address = "127.0.0.1";
                port = 9200;
                environment = {
                    OC_OIDC_ISSUER = "https://auth.${config.homelab.domain}";
                    OC_EXCLUDE_RUN_SERVICES = "idp";
                    PROXY_OIDC_REWRITE_WELLKNOWN = "true";
                    PROXY_USER_OIDC_CLAIM = "preferred_username";
                    PROXY_USER_CS3_CLAIM = "username";
                    PROXY_AUTOPROVISION_ACCOUNTS = "true";
                    WEB_OIDC_CLIENT_ID = "web";
                    WEB_OIDC_SCOPE = "openid profile email groups";
                    OC_INSECURE = "true";
                    PROXY_TLS = "false";
                    WEB_ASSET_APPS_PATH = "${webApps}";
                };
            };

            services.nginx.virtualHosts.${host} = {
                onlySSL = true;
                useACMEHost = host;
                extraConfig = config.homelab.allowOnly [ ];
                locations."/" = proxy;
            };

            services.nginx.virtualHosts."cloud-public" = {
                serverName = host;
                locations."/".return = "404";
                locations."= /" = publicProxy;
                locations."~ ^/(js|css|fonts|icons|img|assets|themes)/" = publicProxy;
                locations."~ ^/(config\\.json|manifest\\.json|index\\.html|oidc-[a-z-]+\\.html)$" = publicProxy;
                locations."~ ^/\\.well-known/(openid-configuration|webfinger)$" = publicProxy;
                locations."~ ^/(s/|dav/public-files/|remote\\.php/dav/public-files/|ocs/v[12]\\.php/(cloud/capabilities|cloud/user/signing-key|apps/files_sharing/api/v1/tokeninfo/)|app/|data|archiver|thumbnails)" = publicProxy;
                locations."~ ^/(files|preview|pdf-viewer|text-editor|epub-reader|external(-[a-z-]+)?)/".extraConfig = ''
                    rewrite ^ /index.html last;
                '';
            };
        };
}
