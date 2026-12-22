{ ... }:

{
  imports = [
    # ../../modules/nixos/boot.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/users.nix
    # ../../modules/nixos/audio.nix
    # ../../modules/nixos/bluetooth.nix
    # ../../modules/nixos/graphics.nix
    # ../../modules/nixos/sway.nix
  ];

  networking.hostName = "mixed-endian";
}
