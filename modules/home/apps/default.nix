# Home Manager applications, one module per app. Each is gated by its
# `dotfiles.apps.<name>.enable` switch (see ../../options.nix).
{
  inputs,
  ...
}:

{
  imports = [
    inputs.luciole.homeModules.default
    inputs.startpage.homeManagerModules.default
    ./bonfire-module.nix
    ./bonfire.nix
    ./startpage.nix
    ./fastfetch.nix
    ./lazyvim
    ./learnharness.nix
    ./luciole.nix
    ./microfetch.nix
    ./mime.nix
    ./zed.nix
  ];
}
