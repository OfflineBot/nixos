{ ... }:
{
    networking.interfaces.enp3s0.wakeOnLan = {
        enable = true;
        policy = [ "magic" ];
    };
}
