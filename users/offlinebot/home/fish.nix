{ ... }:

{
    programs.fish = {
        enable = true;

        shellAliases = {
            ll = "eza -lah";
            ls = "eza";
            rebuild = "sudo nixos-rebuild switch --flake ~/nix#$(hostname)";
        };

        interactiveShellInit = ''
            set fish_greeting
            '';
    };

    programs.starship.enable = true;
    programs.zoxide.enable = true;
    programs.fzf.enable = true;
}
