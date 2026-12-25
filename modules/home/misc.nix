{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wev
    # Silly stuff
    cmatrix
    lolcat
    nyancat
    toilet
  ];
}
