{ pkgs, ... }:

{
  security.polkit.enable = true;
  programs.sway.enable = true;
  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };	

}
