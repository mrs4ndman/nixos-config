{ pkgs, ... }: {
  home.packages = with pkgs; [
    curl
    fd
    gcc
    git
    gnumake
    gnutar
    neovim
    nodejs
    python3
    ripgrep
    tree-sitter
    unzip
  ];
}
