{ ... }:

{
  security.polkit.enable = true;
  programs.sway = {
    enable = true;
    extraOptions = [ "--unsupported-gpu" ];
  };
  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };

  # Enables screen sharing (OBS, Discord, browsers) and file pickers
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };

  services.displayManager = {
    enable = true;
    defaultSession = "sway";
    sddm = {
      enable = true;
      wayland.enable = true;
    };
  };
}
