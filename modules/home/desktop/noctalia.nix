# Noctalia is the session shell: bar, launcher, notifications, control centre.
# Every setting here is declared in Nix and rendered to
# ~/.config/noctalia/config.toml by the Home Manager module.
{
  config,
  inputs,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;
  readest-theme = inputs.noctalia-readest-theme.packages.${system}.default;
  webapp-theme = inputs.noctalia-webapp-theme.packages.${system}.default;
in
lib.mkIf osConfig.dotfiles.desktop.enable {
  programs.noctalia = {
    enable = true;

    settings = {
      config_version = 20;

      bar = {
        order = [ "default" ];
        default = {
          background_opacity = 1.0;
          border = "primary";
          capsule = true;
          capsule_group = [
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "primary";
              foreground = "surface";
              id = "g2";
              members = [
                "tray"
                "notifications"
              ];
              opacity = 1.0;
              padding = 6.0;
            }
          ];
          capsule_radius = 2;
          capsule_thickness = 0.73;
          end = [
            "group:g2"
            "spacer_2"
            "network"
            "spacer_3"
            "volume"
            "spacer_4"
            "battery"
          ];
          margin_ends = 0;
          position = "top";
          radius_bottom_left = 0;
          radius_bottom_right = 0;
          radius_top_left = 0;
          radius_top_right = 0;
          shadow = false;
          start = [
            "control-center"
            "spacer_15"
            "workspaces"
            "spacer_5"
            "media"
          ];
          thickness = 34;
        };
      };

      desktop_widgets = {
        grid = {
          cell_size = 24;
          major_interval = 4;
          visible = true;
        };
        schema_version = 2;
        widget = { };
        widget_order = [ ];
      };

      dock = {
        auto_hide = true;
        background_opacity = 1.0;
        border = "primary";
        enabled = true;
        icon_size = 40;
        launcher_custom_image = "";
        launcher_custom_image_colorize = false;
        launcher_position = "end";
        margin_edge = 8;
        pinned = [
          "kitty"
          "zen-beta"
          "dev.noctalia.luciole"
          "io.github.tobagin.karere"
          "dev.zed.Zed"
        ];
        reserve_space = false;
        shadow = false;
        show_dots = true;
        smart_auto_hide = false;
      };

      hot_corners.top_left = {
        action = "command";
        command = "umbriel msg overview-toggle";
      };

      idle = {
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 600.0;
          };
          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = true;
            timeout = 900.0;
          };
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 660.0;
          };
        };
        behavior_order = [
          "lock"
          "screen-off"
          "lock-and-suspend"
        ];
      };

      lockscreen_widgets = {
        enabled = true;
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        schema_version = 2;
        widget = {
          "lockscreen-login-box@DVI-I-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 960.0;
            cy = 898.0;
            output = "DVI-I-1";
            placement_height = 1080.0;
            placement_width = 1920.0;
            rotation = 0.0;
            settings = {
              background_color = "surface_container";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_media_controls = true;
              show_password_reveal = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
            type = "login_box";
          };
          "lockscreen-login-box@HDMI-A-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 680.0;
            cy = 586.0;
            output = "HDMI-A-1";
            placement_height = 768.0;
            placement_width = 1360.0;
            rotation = 0.0;
            settings = {
              background_color = "surface_container";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_media_controls = true;
              show_password_reveal = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
            type = "login_box";
          };
          "lockscreen-login-box@eDP-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 835.0;
            cy = 742.0;
            output = "eDP-1";
            placement_height = 939.0;
            placement_width = 1669.0;
            rotation = 0.0;
            settings = {
              background_color = "surface";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_media_controls = true;
              show_password_reveal = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
            type = "login_box";
          };
        };
        widget_order = [
          "lockscreen-login-box@eDP-1"
          "lockscreen-login-box@DVI-I-1"
          "lockscreen-login-box@HDMI-A-1"
        ];
      };

      plugin_settings."vn1k/icons" = {
        manager_placement = "floating";
        manager_position = "center";
      };

      plugins.enabled = [
        "alexander/game-launcher"
        "0lucasmatheus/awwwall"
        "tylorismusic/gamepad-display"
        "vn1k/icons"
        "dmopp/settings-to-nix"
        "noctalia/screen_recorder"
      ];

      shell = {
        app_icon_color = "primary";
        avatar_path = "${../../../assets/profile.jpg}";
        font_family = "Annotation Mono";
        launcher.track_usage = false;
        panel = {
          control_center_placement = "floating";
          control_center_position = "auto";
          launcher_position = "center";
          open_near_click_control_center = true;
          open_near_click_launcher = true;
          shadow = false;
          transparency_mode = "solid";
          wallpaper_placement = "floating";
          wallpaper_position = "center";
        };
        screenshot.directory = "${config.home.homeDirectory}/Pictures/Screenshots";
        shadow = {
          alpha = 0.0;
          direction = "down_left";
        };
        show_close_buttons = false;
        window_switcher.mru = true;
      };

      theme = {
        builtin = "Gruvbox";
        community_palette = "Gruvbox Material Hard";
        custom_palette = "Bocchi";
        mode = "dark";
        source = "community";
        templates = {
          builtin_ids = [
            "btop"
            "gtk3"
            "gtk4"
            "kcolorscheme"
            "kitty"
            "luciole"
          ];
          community_ids = [
            "opencode"
            "spicetify-noctalia"
            "zen-browser"
            "discord"
            "karere"
            "lazyvim"
            "obsidian"
            "zed"
            "prismlauncher"
            "steam"
            "fastfetch"
            "papirus-icons"
            "bat"
            "eza"
            "fzf"
            "lazygit"
            "starship"
            "zellij"
          ];
          user = {
            noctalia-webapp-theme = {
              enabled = true;
              hook_async = false;
              input_path = "${webapp-theme}/theme.json";
              output_path = [ "$XDG_CACHE_HOME/noctalia/webapp-theme/theme.json" ];
              post_hook = "PATH=${
                lib.makeBinPath [
                  pkgs.bash
                  pkgs.coreutils
                ]
              }:$PATH bash '${webapp-theme}/apply.sh' notify";
            };
            readest = {
              enabled = true;
              hook_async = false;
              input_path = "${readest-theme}/theme.json";
              output_path = [ "$XDG_CACHE_HOME/noctalia/readest-theme/theme.json" ];
              post_hook = "PATH=${
                lib.makeBinPath [
                  pkgs.bash
                  pkgs.python3
                ]
              }:$PATH bash '${readest-theme}/apply.sh'";
            };
            umbriel-v2 = {
              enabled = true;
              hook_async = false;
              input_path = "${./umbriel/umbriel-v2/umbriel.toml}";
              output_path = [ "$XDG_CONFIG_HOME/umbriel/noctalia.toml" ];
              post_hook = "bash '${./umbriel/umbriel-v2/apply.sh}'";
            };
          };
        };
        wallpaper_scheme = "vibrant";
      };

      wallpaper = {
        default.path = "${config.home.homeDirectory}/Pictures/Wallpapers/personal/wallhaven-vp3lw5-gruvbox-material-dark.png";
        directory = "~/Pictures/Wallpapers";
        enabled = true;
        last.path = "${config.home.homeDirectory}/Pictures/Wallpapers/personal/wallhaven-vp3lw5-gruvbox-material-dark.png";
        monitors = {
          "HDMI-A-1".path = "${config.home.homeDirectory}/Pictures/Wallpapers/personal/lil_raven-rosepine.png";
          "eDP-1".path = "${config.home.homeDirectory}/Pictures/Wallpapers/personal/wallhaven-vp3lw5-gruvbox-material-dark.png";
        };
      };

      widget = {
        battery = {
          capsule_fill = "hover";
          color = "surface";
          custom_label = "Battery:";
          display_mode = "none";
          glyph_position = "after";
          hide_when_full = true;
          scale = 1.2;
          show_label = true;
        };
        bluetooth.scale = 1.2;
        brightness.show_label = false;
        clock = {
          anchor = true;
          capsule_fill = "tertiary";
          color = "surface";
          scale = 1.2;
          tooltip_format = "{:%A, %d  %B  %Y}";
        };
        control-center = {
          capsule = false;
          custom_image = "${../../../assets/nixos-gruvbox-transparent.svg}";
          scale = 2.0;
        };
        launcher = {
          capsule = false;
          color = "primary";
          custom_image = "${../../../assets/nixos-gruvbox-transparent.svg}";
          custom_image_colorize = true;
          glyph = "searc";
          scale = 1.9;
        };
        media = {
          capsule = true;
          capsule_fill = "error";
          capsule_foreground = "surface";
          color = "surface";
          hide_when_no_media = true;
          icon_color = "surface";
          max_length = 305;
          min_length = 173;
          scale = 1.2;
          title_scroll = "always";
        };
        network = {
          capsule_fill = "on_secondary_container";
          color = "surface";
          glyph_position = "after";
          show_label = true;
        };
        notifications.scale = 1.2;
        spacer_2.type = "spacer";
        spacer_3.type = "spacer";
        spacer_4.type = "spacer";
        spacer_5 = {
          length = 45;
          type = "spacer";
        };
        spacer_6.type = "spacer";
        spacer_7.type = "spacer";
        spacer_8.type = "spacer";
        spacer_9.type = "spacer";
        spacer_10.type = "spacer";
        spacer_11.type = "spacer";
        spacer_12.type = "spacer";
        spacer_13.type = "spacer";
        spacer_14.type = "spacer";
        spacer_15 = {
          length = 30;
          type = "spacer";
        };
        taskbar = {
          icon_scale = 1.5;
          item_spacing = 8;
          pinned = [
            "kitty"
            "zen-beta"
            "io.github.tobagin.karere"
            "dev.noctalia.luciole"
          ];
          pinned_opacity = 0.7;
        };
        tray = {
          detached_panel = true;
          drawer = true;
          scale = 1.2;
        };
        volume = {
          capsule_fill = "error";
          color = "surface";
          custom_label = "Volume:";
          scale = 1.2;
          show_glyph = false;
          show_label = true;
        };
        workspaces = {
          active_pill_size = 1.0;
          capsule = true;
          capsule_fill = "#D3869B";
          capsule_radius = 2;
          empty_color = "surface_container_highest";
          focused_color = "shadow";
          occupied_color = "surface";
          scale = 1.45;
          separator_color = "on_primary_container";
          show_labels = true;
          style = "minimal";
        };
      };
    };
  };

  # Noctalia resolves custom_palette against ~/.config/noctalia/palettes/<name>.json
  # (its own palette files are named by display name, e.g. "Monokai Octagon.json").
  # Install the declarative palette so it survives a fresh build.
  xdg.configFile = {
    "noctalia/palettes/Bocchi.json".source = ./palettes/bocchi.json;
    "noctalia/palettes/Matcha Latte.json".source = ./palettes/matcha-latte.json;
    "noctalia/palettes/Monokai Ristretto.json".source = ./palettes/monokai-ristretto.json;
  };
}
