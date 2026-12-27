{
    flake.modules.nixos.openssh = {
        services.openssh = {
            enable = true;
            openFirewall = false;
            settings = {
                PasswordAuthentication = true;
                PermitRootLogin = "no";
            };
        };

        networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 22 ];
    };
}
