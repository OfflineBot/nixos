{ inputs, ... }:
{
    sops.secrets.noodle-env = { };
    systemd.tmpfiles.rules = [
        "d /var/lib/noodle 0750 10001 10001 -"
        "d /var/lib/afro 0750 root root -"
        "d /var/lib/afro/data 0750 65532 65532 -"
        "d /var/lib/home-v4 0750 root root -"
        "d /var/lib/home-v4/storage 0750 root root -"
        "d /var/lib/home-v4/git 0750 root root -"
    ];

    homelab.sites.noodle = {
        src = inputs.noodle;
        port = 19080;
        composeFile = "compose.server.yml";
        domain = "noodle2.offlinebot.app";
    };

    sops.secrets.afro-env = { };
    homelab.sites.afro = {
        src = inputs.afro;
        port = 8764;
        composeFile = "compose.server.yml";
        domain = "afro.offlinebot.app";
    };

    sops.secrets.home-v4-env = { };
    homelab.sites.home = {
        src = inputs.home-v4;
        port = 19180;
        composeFile = "compose.server.yml";
        domain = "offlinebot.app";
    };

    sops.secrets.piano-env = { };
    homelab.sites.piano = {
        src = inputs.piano;
        port = 19280;
        composeFile = "compose.server.yml";
        domain = "piano.offlinebot.app";
    };

    homelab.sites.wled = {
        src = inputs.wled;
        port = 3333;
        composeFile = "compose.server.yml";
    };
}
