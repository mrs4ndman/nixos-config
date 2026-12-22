{ pkgs, ... }:

{
  programs.bash = {
    enable = true;

    enableCompletion = true;

    shellAliases = {
      ll = "ls -lah";
      la = "ls -A";
      mixed-endian = "sudo nixos-rebuild switch --flake ~/Gitchub/nixos-config#mixed-endian";
      update = "nix flake update ~/Gitchub/nixos-config";
    };

    bashrcExtra = ''
    export EDITOR="nvim"
    export VISUAL="nvim"
    HISTSIZE=20000
    HISTFILESIZE=40000
    HISTCONTROL=ignoreboth:erasedups

    shopt -s autocd
    shopt -s checkwinsize
    shopt -s histappend
    '';
  };
}

