{ config, ... }:

{
    users.users.git = {
        isSystemUser = true;
        group = "git";
        home = config.services.forgejo.stateDir;
        useDefaultShell = true;
    };
    users.groups.git = {};
}

