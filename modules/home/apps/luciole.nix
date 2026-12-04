# Luciole file manager, from the luciole flake input.
{
  lib,
  osConfig,
  ...
}:

lib.mkIf osConfig.dotfiles.apps.luciole.enable {
  programs.luciole.enable = true;

  # Installing Luciole does not make it the default file manager by itself.
  xdg.mimeApps = {
    enable = true;
    defaultApplications."inode/directory" = [ "dev.noctalia.luciole.desktop" ];
  };
}
