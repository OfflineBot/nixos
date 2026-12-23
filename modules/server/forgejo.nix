{ config, lib, ...}: 
let 
    cfg = config.services.forgejo;
in
{

    sops.secrets.forgejo-admin-password.owner = "git";

    services.forgejo = {
        enable = true;
        user = "git";
        group = "git";
        settings.server = {
            DOMAIN = "git.offlinebot.app";
            ROOT_URL = "https://git.offlinebot.app/";
            HTTP_ADDR = "127.0.0.1";
            HTTP_PORT = 3000;
            SSH_DOMAIN = config.networking.hostName;
        };
        settings.service.DISABLE_REGISTRATION = true;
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

    services.nginx.virtualHosts."git.offlinebot.app" = {
        locations."/".proxyPass = "http://127.0.0.1:3000";
    };
}
