{ ... }:
{
    imports = [
        ./acme.nix
        ./cloudflared.nix
        ./immich.nix
        ./forgejo.nix
        ./split_dns.nix
        ./docker.nix
        ./pocketid.nix
        ./nginx.nix
        ./opencloud.nix
        ./onlyoffice.nix
        ./sites.nix
        ./vaulwarden.nix
        ./websites.nix
        ./silverbullet.nix
    ];
}
