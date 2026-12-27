{
    flake.modules.nixos.dgx-spark = {
        networking.wg-quick.interfaces.dgx-spark = {
            configFile = "/etc/wireguard/dgx-spark.conf";
            autostart = false;
        };
    };
}
