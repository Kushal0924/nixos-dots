{
  config,
  lib,
  osConfig,
  ...
}:

lib.mkIf osConfig.dotfiles.desktop.enable {
  programs.umbriel.settings = {
    general = {
      show_cheatsheet = false;
      focus_on_activate = true;
    };

    # Noctalia's Umbriel template keeps noctalia.toml last so it overrides
    # earlier includes; match that order so its apply hook leaves our
    # read-only config untouched.
    include.optional.files = [
      "noctalia-shaders.toml"
      "noctalia.toml"
    ];

    # Noctalia owns the palette in noctalia.toml; the main file is applied
    # last, so only the shadow stays pinned here. All border colors (focused,
    # unfocused, outer) are left to Noctalia so they follow the theme.
    colors = {
      shadow = "#000000FF";
    };

    output."eDP-1" = {
      mode = "1920x1080@60";
      scale = 1.15;
      workspace_axis = "horizontal";
      workspaces = [
        "一"
        "二"
        "三"
        "四"
        "五"
      ];
    };

    # TV on the HDMI port, left of the laptop panel. Only the scale is pinned;
    # the mode stays on the display's preferred one, so at 1920x1080 x = -1920
    # puts its right edge against eDP-1's left edge at 0.
    output."HDMI-A-1" = {
      scale = 1.0;
      position = [
        (-1920)
        0
      ];
      workspace_axis = "horizontal";
    };

    appearance = {
      prefer_no_csd = true;

      # Rounded 3px border with an outer ring twice the inner width, no
      # shadow. Keeps the curves from the neobrutalist frame.
      border_width = 3;
      outer_border_width = 6;

      corner_radius = 12;

      shadow.enabled = false;
      drag_opacity = 1;

      title_bar = {
        mode = "forced";
        buttons = [
          "maximize"
          "minimize"
          "close"
        ];
        title_align = "center";
        button_position = "left";
        button_corner_radius = -1;
        font = "Annotation Mono Bold 11";
      };

      blur = {
        enabled = true;
        optimized = true;
        passes = 1;
        radius = 5;
        noise = 0.0;
        brightness = 0.9;
        contrast = 0.9;
        saturation = 1.1;
      };
    };

    layout = {
      mode = "stacking";
      gap = 14;

      struts = {
        left = 0;
        right = 0;
        top = 0;
        bottom = 0;
      };

      extent_presets = [
        0.33333
        0.95
        0.66667
      ];

      scrolling = {
        default_extent_fraction = 0.95;
        center_focused = "always";
        center_underfull_strip = true;
      };
    };

    input = {
      keyboard = {
        layout = "us";
        variant = "";
        repeat_delay = 600;
        repeat_rate = 25;
        track_layout = "global";
      };

      touchpad = {
        disable_while_typing = true;
        tap = true;
        natural_scroll = true;
      };

      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
      };
    };

    environment = {
      ELECTRON_OZONE_PLATFORM_HINT = "auto";
      QT_PLUGIN_PATH = "${config.home.profileDirectory}/lib/qt-6/plugins";
      QT_QPA_PLATFORM = "wayland";
      QT_QPA_PLATFORMTHEME = "qtengine";
      QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
      XCURSOR_THEME = "Bibata-Modern-Ice";
      XCURSOR_SIZE = "24";
    };
  };
}
