{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Git neofetch
    onefetch
    # Bluetooth manager
    bluetui
    # Fast screenshots
    flameshot
    # Git TUI
    lazygit
    networkmanagerapplet
    # Fetching system info
    fastfetch
    # Knowledge vault
    obsidian
    # Social Media™
    discord
  ];
}
