# Qt apps follow the same Noctalia palette as the GTK apps.
#
# Noctalia's built-in `kcolorscheme` template renders the current palette to
# ~/.local/share/color-schemes/noctalia.colors (and merges it into
# ~/.config/kdeglobals). qtengine is the Qt platform theme that turns that
# KColorScheme file into a QPalette; it also supplies the icon theme, font and
# widget style. The matching environment (QT_QPA_PLATFORMTHEME and
# QT_PLUGIN_PATH) lives in ./umbriel/settings.nix because Umbriel pins the
# environment for every app it launches.
{
  config,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  qtengineConfig = (pkgs.formats.json { }).generate "qtengine-config.json" {
    theme = {
      colorScheme = "${config.xdg.dataHome}/color-schemes/noctalia.colors";
      iconTheme = "Papirus";
      style = "Fusion";
      font = {
        family = "Annotations Mono";
        size = 11;
        weight = -1;
      };
      fontFixed = {
        family = "Annotations Mono";
        size = 11;
        weight = -1;
      };
    };
  };
in
lib.mkIf osConfig.dotfiles.desktop.enable {
  # Qt6-only: that is what Krita and the rest of the session use. qtengine
  # registers the "qtengine" platform theme and style plugin keys.
  qt = {
    enable = true;
    platformTheme = {
      name = "qtengine";
      package = pkgs.qtengine;
    };
  };

  xdg.configFile."qtengine/config.json".source = qtengineConfig;

  # Krita ignores the Qt platform palette for its own UI: its ThemeManager
  # always loads a KColorScheme file and defaults to "Krita dark". Noctalia's
  # noctalia.colors is already under ~/.local/share/color-schemes (which Krita
  # scans via GenericDataLocation), so point kritarc at that scheme instead of
  # replacing Krita's live config file with a read-only HM symlink.
  home.activation.kritaNoctaliaTheme = lib.mkIf osConfig.dotfiles.apps.krita.enable (
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p "$HOME/.config"
      ${
        lib.getExe' pkgs.kdePackages.kconfig "kwriteconfig6"
      } --file "$HOME/.config/kritarc" --group theme --key Theme noctalia
    ''
  );
}
