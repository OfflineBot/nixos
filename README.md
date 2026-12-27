# Home Files

Dendritic NixOS configuration built on flake-parts and import-tree.
Every `.nix` file under `modules/` is a flake-parts module. Paths containing `/_` are skipped.

## Layout

```
modules/
├── flake/      flake-parts setup
├── features/   one feature per file or folder, dotfiles live next to it in _files/
├── bundles/    base, desktop, gaming, server: only imports
├── users/      user accounts
└── hosts/      one folder per machine with its hardware configuration
```

Features are referenced by name through `config.flake.modules.nixos.<name>` and
`config.flake.modules.homeManager.<name>`. A bundle that has a Home Manager side
passes it on through `home-manager.sharedModules`.

| Host | Bundles and features |
|---|---|
| laptop | base, desktop, dev, gaming |
| pc | base, desktop, dev, gaming, dgx-spark |
| server | base, server |

## Rebuild

```sh
sudo nixos-rebuild switch --flake ~/nix#$(hostname)
```

## Setup

```sh
nix shell nixpkgs#age
age-keygen -o key.txt
sudo install -Dm600 key.txt /var/lib/sops-nix/key.txt
rm key.txt
```

Then update the .sops.yaml on a machine that is registered via the `.sops.yaml` file and then:

```sh
sops updatekeys secrets/secrets.yaml
```

then push and pull on the new machine and rebuild

## Special Setup

### Phone

Set `Private DNS` to `off` for opencloud working correctly with tailscale
