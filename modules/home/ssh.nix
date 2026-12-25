{ config, ... }:

{
  services.ssh-agent = {
    enable = true;
  };

  programs.keychain = {
    enable = true;
    enableBashIntegration = true;
    keys = [
      "${config.home.homeDirectory}/.ssh/keys/gh-mrs4ndman"
      "${config.home.homeDirectory}/.ssh/keys/lil-guy"
      "29CC3FC239C43F13"
    ];
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*" = {
      addKeysToAgent = "confirm";
    };
  };
}
