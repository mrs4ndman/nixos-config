# NixOS Declarative configuration from Scratch
- Laptop Hybrid-GPU setup
- AMD + NVidia Drivers
- Encrypted base install

## Rebuilding

```bash
sudo nixos-rebuild switch \
    --flake ~/clone-dir/nixos-config#mixed-endian
```

## Updating dependencies

```bash
nix flake update
```
<!---->
<!-- ```bash -->
<!---->
<!-- ``` -->
