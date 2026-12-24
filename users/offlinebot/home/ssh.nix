{ ... }: 
{
    programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings = {
            "dgx-spark" = {
                HostName = "192.168.50.140";
                User = "cosmic-lilac-maple";
                IdentityFile = "~/.ssh/id_ed25519_dgx-spark";
                IdentitiesOnly = "yes";
            };
        };
    };
}

