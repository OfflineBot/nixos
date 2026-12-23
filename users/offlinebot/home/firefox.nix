{ pkgs, ... }:
{
    programs.firefox = {
        enable = true;

        preferences = {
            "browser.search.defaultenginename" = "DuckDuckGo";
            "browser.urlbar.placeholderName" = "DuckDuckGo";

            "ui.key.menuAccessKey" = 0;
            "sidebar.verticalTabs" = true;
        };
    };
}
