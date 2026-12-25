{ pkgs, ... }:

{
  home.packages = with pkgs; [
    go # General go tooling
  ];

}
