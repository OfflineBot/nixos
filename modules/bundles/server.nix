{ config, ... }:
let
    inherit (config.flake.modules) nixos;
in
{
    flake.modules.nixos.server = {
        imports = with nixos; [
            homelab
            sites
            nginx
            acme
            cloudflared
            split-dns
            docker
            pocket-id
            forgejo
            immich
            opencloud
            onlyoffice
            vaultwarden
            websites
        ];
    };
}
