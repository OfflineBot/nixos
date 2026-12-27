{
    flake.modules.nixos.cloudflared = { config, ... }:
        let
            domain = config.homelab.domain;
        in
        {
            sops.secrets.cloudflared-creds = { };

            services.cloudflared = {
                enable = true;
                tunnels."02520b2e-f31a-450a-93c2-e822dba38925" = {
                    credentialsFile = config.sops.secrets.cloudflared-creds.path;
                    ingress = {
                        "office.${domain}" = {
                            service = "https://localhost:443";
                            originRequest.originServerName = "office.${domain}";
                        };
                        "*.${domain}" = "http://localhost:80";
                        ${domain} = "http://localhost:80";
                    };
                    default = "http_status:404";
                };
            };
        };
}
