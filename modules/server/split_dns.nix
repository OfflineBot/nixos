{ ... }:
let
    v4 = "100.121.49.124";
    v6 = "fd7a:115c:a1e0::7234:317d";
    hosts = [ "cloud" "office" "wopi" "immich" "auth" "vault" "notes"];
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
            address = builtins.concatMap (h: [
                "/${h}.offlinebot.app/${v4}"
                "/${h}.offlinebot.app/${v6}"
            ]) hosts;
        };
    };

    networking.firewall.interfaces.tailscale0 = {
        allowedUDPPorts = [ 53 ];
        allowedTCPPorts = [ 53 ];
    };
}
