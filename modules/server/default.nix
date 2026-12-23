{ ... }:
{
    imports = [
        ./firewall.nix
        ./secrets.nix
        ./forgejo.nix
        ./nginx.nix
        ./ssh.nix
    ];
}
