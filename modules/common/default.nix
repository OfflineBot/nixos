
{ ... }:
{
    imports = [
        ./initial.nix
        ./home-manager.nix
        ./terminal.nix
        ./ssh.nix
        ./tailscale.nix
        ../secrets
    ];
}

