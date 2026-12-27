{
    flake.modules.nixos.acme = { config, ... }: {
        sops.secrets.cloudflare-acme-env = { };

        security.acme = {
            acceptTerms = true;
            defaults = {
                email = "flintstonelg@gmail.com";
                dnsProvider = "cloudflare";
                environmentFile = config.sops.secrets.cloudflare-acme-env.path;
                group = "nginx";
            };
        };

        networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 443 ];
    };
}
