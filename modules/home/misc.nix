{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Silly stuff
    cmatrix
    lolcat
    nyancat
    toilet
  ];
}
