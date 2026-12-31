# LearnHarness ships only as an AppImage. Keep the file outside the Nix store
# and launch it through appimage-run so it shows up in the desktop launcher.
{
  config,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  appImage = "${config.home.homeDirectory}/Applications/LearnHarness-0.9.3-x86_64.AppImage";

  learnharness = pkgs.writeShellScriptBin "learnharness" ''
    exec ${lib.getExe pkgs.appimage-run} ${lib.escapeShellArg appImage} "$@"
  '';
in

lib.mkIf osConfig.dotfiles.apps.learnharness.enable {
  home.packages = [ learnharness ];

  xdg.dataFile."icons/hicolor/512x512/apps/learnharness.png".source = ./learnharness.png;

  xdg.desktopEntries.learnharness = {
    name = "LearnHarness";
    comment = "An agent harness for learning: adaptive teaching, practice, and a persistent knowledge graph.";
    exec = "learnharness --no-sandbox %U";
    icon = "learnharness";
    categories = [ "Education" ];
    terminal = false;
    settings.StartupWMClass = "learnharness";
  };
}
