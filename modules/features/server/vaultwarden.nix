{
    flake.modules.nixos.vaultwarden = { config, ... }:
        let
            host = "vault.${config.homelab.domain}";
        in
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
                extraConfig = config.homelab.allowOnly [ ];
                locations."/" = {
                    proxyPass = "http://127.0.0.1:8222";
                    proxyWebsockets = true;
                };
            };
        };
}
