{ config, ... }:
{
    sops.secrets.cloudflared-creds = { };

    services.cloudflared = {
        enable = true;
        tunnels."02520b2e-f31a-450a-93c2-e822dba38925" = {
            credentialsFile = config.sops.secrets.cloudflared-creds.path;
            ingress."*.offlinebot.app" = "http://localhost:80";
            ingress."piano.offlinebot.xyz" = "http://localhost:80";
            default = "http_status:404";
        };
    };
}
