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
        };
    };
}

