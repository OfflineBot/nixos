{ config, inputs, ... }:
{
    imports = [ inputs.sops-nix.nixosModules.sops ];

    users.users.offlinebot.hashedPasswordFile = config.sops.secrets.offlinebot-password.path;

    sops = {
        defaultSopsFile = ../../secrets/secrets.yaml;
        age.keyFile = "/var/lib/sops-nix/key.txt";

        secrets.offlinebot-password.neededForUsers = true;
    };
}
