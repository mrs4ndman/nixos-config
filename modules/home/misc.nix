{ pkgs, ... }:

{
  home.packages = with pkgs; [
    duf
    wev
    spotify
    # Silly stuff
    cmatrix
    lolcat
    nyancat
    toilet
  ];
}
