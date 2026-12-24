{ ... }: 
{
    programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings = {
            "server" = {
                hostname = "100.67.28.61";
                user = "offlinebot";
                port = 22;
            };

            "dgx-spark" = {
                HostName = "192.168.50.140";
                User = "cosmic-lilac-maple";
                IdentityFile = "~/.ssh/id_ed25519_dgx-spark";
                IdentitiesOnly = "yes";
            };
        };
    };
}

