{ inputs, pkgs, ... }:

{
  imports = [
    ../modules/home/bash.nix
    ../modules/home/btop.nix
    ../modules/home/cava.nix
    ../modules/home/development/go.nix
    ../modules/home/development/rust.nix
    ../modules/home/development/tools.nix
    ../modules/home/drives.nix
    ../modules/home/git.nix
    ../modules/home/kitty.nix
    ../modules/home/misc.nix
    ../modules/home/networking.nix
    ../modules/home/neovim.nix
    ../modules/home/rog.nix
    ../modules/home/ssh.nix
    ../modules/home/starship.nix
    ../modules/home/sway.nix
    ../modules/home/tmux.nix
    ../modules/home/tools.nix
    ../modules/home/waybar.nix
    ../modules/home/wofi.nix
  ];

  home.username = "mrsandman";
  home.homeDirectory = "/home/mrsandman";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    bluetui
    firefox
    jq
    lua-language-server
    nerd-fonts.jetbrains-mono
    openssl
    stylua
  ];

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Original-Classic";
    size = 24;
    sway.enable = true;
    gtk.enable = true;
    x11.enable = true;
  };
}
