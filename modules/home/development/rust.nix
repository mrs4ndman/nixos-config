{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    rustup
    gcc
  ];

  home.sessionPath = [
    "${config.home.homeDirectory}/.cargo/bin"
  ];
}
