{
    flake.modules.nixos.sites = { config, lib, pkgs, ... }:
        let
            inherit (lib) mkOption types;
            compose = "${pkgs.docker-compose}/bin/docker-compose";
        in
        {
            options.homelab.sites = mkOption {
                default = { };
                type = types.attrsOf (types.submodule ({ name, ... }: {
                    options = {
                        domain = mkOption { type = types.str; default = "${name}.${config.homelab.domain}"; };
                        src = mkOption { type = types.path; };
                        port = mkOption { type = types.port; };
                        composeFile = mkOption { type = types.str; default = "compose.yml"; };
                    };
                }));
            };

            config = {
                systemd.services = lib.mapAttrs' (name: site: lib.nameValuePair "site-${name}" {
                    description = "Website ${name}";
                    after = [ "docker.service" "network-online.target" ];
                    wants = [ "network-online.target" ];
                    requires = [ "docker.service" ];
                    wantedBy = [ "multi-user.target" ];
                    path = [ config.virtualisation.docker.package ];
                    restartTriggers = [ site.src ];
                    serviceConfig = {
                        Type = "oneshot";
                        RemainAfterExit = true;
                        WorkingDirectory = site.src;
                        ExecStart = "${compose} -f ${site.composeFile} -p ${name} up -d --build --remove-orphans";
                        ExecStop = "${compose} -f ${site.composeFile} -p ${name} down";
                        TimeoutStartSec = "15min";
                    };
                }) config.homelab.sites;

                services.nginx.virtualHosts = lib.mapAttrs' (name: site: lib.nameValuePair site.domain {
                    locations."/" = {
                        proxyPass = "http://127.0.0.1:${toString site.port}";
                        proxyWebsockets = true;
                        extraConfig = "client_max_body_size 4g;";
                    };
                }) config.homelab.sites;
            };
        };
}
