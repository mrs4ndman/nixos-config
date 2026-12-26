{ pkgs, ... }: {
  home.packages = with pkgs; [
    curl
    fd
    gcc
    git
    gnumake
    gnutar
    neovim
    ripgrep
    tree-sitter
    unzip

    ## LSP Installation / Tooling
    nodejs
    python3
    marksman
  ];
}
