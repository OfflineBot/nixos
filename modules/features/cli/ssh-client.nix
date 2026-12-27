{
    flake.modules.homeManager.ssh-client = {
        programs.ssh = {
            enable = true;
            enableDefaultConfig = false;
            settings = {
                "student" = {
                    HostName = "141.68.100.65";
                    User = "student";
                    Port = 2222;
                    IdentityFile = "~/.ssh/id_student";
                };

                "dgx-spark" = {
                    HostName = "192.168.50.140";
                    User = "cosmic-lilac-maple";
                    IdentityFile = "~/.ssh/id_ed25519_dgx-spark";
                    IdentitiesOnly = "yes";
                };

                "server" = {
                    HostName = "server";
                    IdentityFile = [ "~/.ssh/id_forgejo" "~/.ssh/id_ed25519" ];
                    IdentitiesOnly = "yes";
                };
            };
        };
    };
}
