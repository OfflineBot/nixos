{
    flake.modules.nixos.host-pc = {
        networking.interfaces.eno1.wakeOnLan = {
            enable = true;
            policy = [ "magic" ];
        };
    };
}
