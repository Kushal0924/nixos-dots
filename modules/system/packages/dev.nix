{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    fd
    gcc
    git
    lazygit
    # nix CLI helper: `nh os switch`, `nh home build`, ...
    nh
    neovim
    # Nix LSP shared by LazyVim and VS Code's nix-ide.
    nixd
    nixfmt
    nodejs
    opencode
    ripgrep
    statix
  ];
}
