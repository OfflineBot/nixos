{
    flake.modules.nixos.split-dns = { config, ... }:
        let
            inherit (config.homelab) domain address;
            hosts = [ "cloud" "office" "wopi" "immich" "auth" "vault" ];
        in
        {
            services.dnsmasq = {
                enable = true;
                resolveLocalQueries = false;
                settings = {
                    interface = "tailscale0";
                    bind-dynamic = true;
                    no-resolv = true;
                    filter-rr = "HTTPS";
                    server = [ "1.1.1.1" "1.0.0.1" ];
                    address = builtins.concatMap (host: [
                        "/${host}.${domain}/${address.ipv4}"
                        "/${host}.${domain}/${address.ipv6}"
                    ]) hosts;
                };
            };

            networking.firewall.interfaces.tailscale0 = {
                allowedUDPPorts = [ 53 ];
                allowedTCPPorts = [ 53 ];
            };
        };
}
