{ inputs, ... }:
{
    sops.secrets.noodle-env = { };
    systemd.tmpfiles.rules = [
        "d /var/lib/noodle 0750 10001 10001 -"
        "d /var/lib/afro 0750 root root -"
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
}
