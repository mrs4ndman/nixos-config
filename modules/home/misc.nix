{ pkgs, ... }:

{
  home.packages = with pkgs; [
    duf
    ncdu
    spotify
    wev
    # Silly stuff
    cmatrix
    lolcat
    nyancat
    toilet
  ];
}
