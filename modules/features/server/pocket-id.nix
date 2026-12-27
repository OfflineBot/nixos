{
    flake.modules.nixos.pocket-id = { config, ... }:
        let
            host = "auth.${config.homelab.domain}";
        in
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

            networking.hosts.${config.homelab.address.ipv4} = [ host ];
            networking.firewall.interfaces."br-+".allowedTCPPorts = [ 443 ];

            security.acme.certs.${host} = { };

            services.nginx.virtualHosts.${host} = {
                onlySSL = true;
                useACMEHost = host;
                extraConfig = config.homelab.allowOnly [ "172.16.0.0/12" ];
                locations."/" = {
                    proxyPass = "http://127.0.0.1:1411";
                    proxyWebsockets = true;
                };
            };
        };
}
