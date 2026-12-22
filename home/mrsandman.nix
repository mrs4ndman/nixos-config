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
    git
    wget
    curl
    tree
    firefox
    vim
    neovim
    ripgrep
    fd
    jq
    unzip
    zip
    pciutils
    usbutils
    htop
    btop
  ];
}
