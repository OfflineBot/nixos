{ pkgs, ... }:
{
    programs.fish.enable = true;
    users.users.offlinebot.shell = pkgs.fish;
}
