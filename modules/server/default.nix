{ ... }:
{
    imports = [
        ./cloudflared.nix
        ./forgejo.nix
        ./docker.nix
        ./nginx.nix
        ./sites.nix
        ./websites.nix
    ];
}
