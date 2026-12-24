{ pkgs, ... }:

{
  security.polkit.enable = true;
  programs.sway.enable = true;
  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };	
  services.displayManager = {
    enable = true;
    sddm = {
      enable = true;
      wayland.enable = true;
    };
  };
}
