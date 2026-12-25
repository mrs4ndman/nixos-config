{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    rustc
    cargo
    cargo
  ];
  
  home.sessionPath = {
    "${config.home.homeDirectory}/.cargo/bin"
  };
}
