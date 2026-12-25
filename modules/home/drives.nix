{ pkgs, ... }:

{
  services.udiskie = {
    enable = true;
    # Optional: system tray and desktop notifications
    tray = "auto";
  };

  home.packages = with pkgs; [
    nautilus
  ];
}
