{
    flake.modules.nixos.fish = {
        programs.fish.enable = true;
    };

    flake.modules.homeManager.fish = {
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

        programs.starship = {
            enable = true;
            settings = {
                format = "$nix_shell$all";
                nix_shell = {
                    format = "[(env) ]($style)";
                };
            };
        };
        programs.zoxide.enable = true;
        programs.fzf.enable = true;
        programs.direnv = {
            enable = true;
            nix-direnv.enable = true;
        };

        xdg.configFile."fish" = {
            source = ./_files;
            recursive = true;
        };
    };
}
