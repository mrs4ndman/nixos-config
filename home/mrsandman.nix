{ pkgs, ... }:

{
  imports = [
    ../modules/home/shell.nix
    ../modules/home/git.nix
    ../modules/home/terminal.nix
    ../modules/home/sway.nix
  ];

  home.username = "mrsandman";
  home.homeDirectory = "/home/mrsandman";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    firefox
    neovim
    ripgrep
    fd
    jq
    btop
  ];
}
