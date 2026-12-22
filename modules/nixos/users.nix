{ pkgs, ... }:

{
  users.defaultUserShell = pkgs.bash;

  users.users."mrsandman" = {
    isNormalUser = true;
    description = "MrSandman";
    extraGroups = [ "networkmanager" "wheel" ];
  };
}
