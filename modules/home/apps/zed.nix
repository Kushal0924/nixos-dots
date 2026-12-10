{
  lib,
  osConfig,
  pkgs,
  ...
}:

lib.mkIf osConfig.dotfiles.apps.zed.enable {
  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
    ];
  };
}
