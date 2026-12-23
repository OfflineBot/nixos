{ ... }:
{
    services.openssh.enable = true;
    services.openssh.settings = {
        PasswordAuthentication = true;
        PermitRootLogin = "no";
    };
}
