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
    nodejs
    opencode
    ripgrep

    devenv
  ];
}
