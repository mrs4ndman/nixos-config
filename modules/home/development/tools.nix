{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nil # Nix LSP
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.vscode = {
    enable = true;
    package = pkgs.vscode.fhsWithPackages (
      ps: with ps; [
        openssl
        openssl.dev
        pkg-config
        zlib
      ]
    );
  };
}
