{ pkgs, ... }:

{
  programs.bash = {
    enable = true;

    enableCompletion = true;

    shellAliases = {
      ll = "ls -lah";
      la = "ls -A";
      nrl = "sudo nixos-rebuild switch --flake ~/Gitchub/nixos-config#laptop";
      update = "nix flake update ~/Gitchub/nixos-config";
    };

    bashrcExtra = ''
    export EDITOR="nvim"
    export VISUAL="nvim"
    HISTSIZE=20000
    HISTFILESIZE=40000
    HISTCONTROL=ignorebhot:erasedups

    shopt -s histappend
    shopt -s autocd
    shopt -s checkwinsize
    shopt -s histappend
    '';
  };
}

