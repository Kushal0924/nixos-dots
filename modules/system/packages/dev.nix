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
    nil
    nixfmt
    nodejs
    opencode
    ripgrep
    statix

    devenv
  ];
}
