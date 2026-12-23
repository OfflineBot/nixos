{ ... }:
{
    imports = [
        ./firewall.nix
        ./forgejo.nix
        ./nginx.nix
        ./ssh.nix
    ];
}
