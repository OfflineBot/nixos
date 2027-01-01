{
    flake.modules.nixos.forgejo = { config, lib, ... }:
        let
            cfg = config.services.forgejo;
            host = "git.${config.homelab.domain}";
        in
        {
            users.users.git = {
                isSystemUser = true;
                group = "git";
                home = cfg.stateDir;
                useDefaultShell = true;
            };
            users.groups.git = { };

            sops.secrets.forgejo-admin-password.owner = "git";

            services.forgejo = {
                enable = true;
                user = "git";
                group = "git";
                settings.server = {
                    DOMAIN = host;
                    ROOT_URL = "https://${host}/";
                    HTTP_ADDR = "127.0.0.1";
                    HTTP_PORT = 3000;
                    SSH_DOMAIN = config.networking.hostName;
                };
                settings.service.DISABLE_REGISTRATION = true;
                settings.session = {
                    PROVIDER = "db";                # Sessions in der DB -> überleben Neustarts
                    SESSION_LIFE_TIME = 2592000;    # 30 Tage in Sekunden
                    COOKIE_SECURE = true;           # Cookie nur über HTTPS
                };
                settings.security.LOGIN_REMEMBER_DAYS = 30;
            };

            systemd.services.forgejo.preStart = lib.mkAfter ''
                ${lib.getExe cfg.package} admin user create \
                    --admin \
                    --username offlinebot \
                    --email flintstonelg@mail.de \
                    --password "$(tr -d '\n' < ${config.sops.secrets.forgejo-admin-password.path})" \
                    --must-change-password=false \
                    || true
            '';

            services.nginx.virtualHosts.${host} = {
                locations."/".proxyPass = "http://127.0.0.1:3000";
            };
        };
}
