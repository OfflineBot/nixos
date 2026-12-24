{ ... }:
{
    networking.interfaces.eno1.wakeOnLan = {
        enable = true;
        policy = [ "magic" ];
    };
}
