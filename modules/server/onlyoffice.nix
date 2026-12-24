{ config, lib, pkgs, ... }:
let
    office = "office.offlinebot.app";
    wopi   = "wopi.offlinebot.app";
    cloud  = "cloud.offlinebot.app";

    tailnetOnly = ''
        allow 100.64.0.0/10;
        deny all;
    '';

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
    sops.secrets.onlyoffice-jwt   = { owner = "onlyoffice"; };
    sops.secrets.onlyoffice-nonce = { owner = "onlyoffice"; group = "onlyoffice"; mode = "0440"; };

    services.onlyoffice = {
        enable = true;
        hostname = office;
        wopi = true;
        jwtSecretFile = config.sops.secrets.onlyoffice-jwt.path;
        securityNonceFile = config.sops.secrets.onlyoffice-nonce.path;
        allowLocalConnections = true;
    };

    services.nginx.virtualHosts.${office} = {
        onlySSL = true;
        useACMEHost = office;
        extraConfig = tailnetOnly;
    };

    services.nginx.virtualHosts.${wopi} = {
        onlySSL = true;
        useACMEHost = wopi;
        extraConfig = tailnetOnly;
        locations."/" = {
            proxyPass = "http://127.0.0.1:9300";
            extraConfig = "client_max_body_size 0;";
        };
    };

    security.acme.certs.${office} = { };
    security.acme.certs.${wopi} = { };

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
}
