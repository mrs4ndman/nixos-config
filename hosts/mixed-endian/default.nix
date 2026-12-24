{ ... }:

{
  imports = [
    ../../modules/nixos/networking.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/sway.nix
    ../../modules/nixos/virtualbox.nix
    ../../modules/nixos/audio.nix
    ../../modules/nixos/bluetooth.nix
    ../../modules/nixos/drives.nix
    # ../../modules/nixos/boot.nix
    # ../../modules/nixos/graphics.nix
  ];

  networking.hostName = "mixed-endian";
}
