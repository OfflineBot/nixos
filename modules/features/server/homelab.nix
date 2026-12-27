{
    flake.modules.nixos.homelab = { lib, ... }:
        let
            inherit (lib) mkOption types;
            tailnetRanges = [ "100.64.0.0/10" "fd7a:115c:a1e0::/48" ];
        in
        {
            options.homelab = {
                domain = mkOption {
                    type = types.str;
                    default = "offlinebot.app";
                };

                address = {
                    ipv4 = mkOption {
                        type = types.str;
                        default = "100.121.49.124";
                    };
                    ipv6 = mkOption {
                        type = types.str;
                        default = "fd7a:115c:a1e0::7234:317d";
                    };
                };

                allowOnly = mkOption {
                    type = types.functionTo types.lines;
                    readOnly = true;
                    default = extra:
                        lib.concatMapStrings (range: "allow ${range};\n") (tailnetRanges ++ extra)
                        + "deny all;\n";
                };
            };
        };
}
