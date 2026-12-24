{ pkgs, ... }:

{
  imports = [
    ../modules/home/shell.nix
    ../modules/home/git.nix
    ../modules/home/terminal.nix
    ../modules/home/sway.nix
    ../modules/home/waybar.nix
    ../modules/home/tmux.nix
  ];

  home.username = "mrsandman";
  home.homeDirectory = "/home/mrsandman";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    bluetui
    btop
    fd
    firefox
    jq
    neovim
    nerd-fonts.jetbrains-mono
    ripgrep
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
