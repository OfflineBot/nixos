{ ... }:
{
    imports = [
        ./acme.nix
        ./cloudflared.nix
        ./forgejo.nix
        ./docker.nix
        ./nginx.nix
        ./opencloud.nix
        ./onlyoffice.nix
        ./sites.nix
        ./websites.nix
    ];
}
