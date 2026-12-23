
{...}: 
{
    services.nginx = {
        enable = true;
        recommendedProxySettings = true;
        recommendedTlsSettings = true;
        recommendedGzipSettings = true;
        recommendedOptimisation = true;
    };

    security.acme = {
        acceptTerms = true;
        defaults.email = "flintstonelg@gmail.com";
    };
}

