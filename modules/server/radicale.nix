{ ... }:
let
    route = endpoint: script: {
        inherit endpoint;
        backend = "http://127.0.0.1:5232";
        remote_user_header = "X-Remote-User";
        skip_x_access_token = true;
        additional_headers = [ { "X-Script-Name" = script; } ];
    };
in
{
    services.radicale = {
        enable = true;
        settings = {
            server = {
                hosts = [ "127.0.0.1:5232" ];
                ssl = false;
            };
            auth.type = "http_x_remote_user";
            rights.type = "owner_only";
            web.type = "none";
            storage = {
                filesystem_folder = "/var/lib/radicale/collections";
                predefined_collections = builtins.toJSON {
                    def-addressbook = {
                        "D:displayname" = "Kontakte";
                        tag = "VADDRESSBOOK";
                    };
                    def-calendar = {
                        "C:supported-calendar-component-set" = "VEVENT,VJOURNAL,VTODO";
                        "D:displayname" = "Kalender";
                        tag = "VCALENDAR";
                    };
                };
            };
        };
    };

    services.opencloud.settings.proxy.additional_policies = [{
        name = "default";
        routes = [
            (route "/caldav/"             "/caldav")
                (route "/.well-known/caldav"  "/caldav")
                (route "/carddav/"            "/carddav")
                (route "/.well-known/carddav" "/carddav")
        ];
    }];

    services.opencloud.environment.PROXY_ENABLE_APP_AUTH = "true";
}
