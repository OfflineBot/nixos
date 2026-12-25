
# Home Files

Contains: 
- Dotfiles
- Programs
- Users
- Environments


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

