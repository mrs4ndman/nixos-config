{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wev
    spotify
    # Silly stuff
    cmatrix
    lolcat
    nyancat
    toilet
  ];
}
