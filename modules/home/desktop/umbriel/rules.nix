# Window and layer rules: rounding lives in `settings.nix` (umbriel has no
# per-rule equivalent needed for it), this file carries blur and Noctalia's
# own surfaces.
{
  lib,
  osConfig,
  ...
}:

lib.mkIf osConfig.dotfiles.desktop.enable {
  programs.umbriel.settings = {
    window_rule = [
      # Backdrop blur behind every window. `blur_optimized = true` reuses the
      # cached wallpaper blur instead of live-sampling the content behind each
      # window, which is much cheaper on the iGPU. Windows are opaque at
      # opacity 1.00, so the blur only shows through apps that draw their own
      # transparency.
      {
        blur = true;
        opacity = 1.00;
        blur_optimized = true;
      }

      # Floating Noctalia settings window.
      {
        match.app_id = "^dev.noctalia.Noctalia$";
        default_floating = true;
        default_floating_size_px = {
          width = 600;
          height = 400;
        };
      }

      # Zen Browser opens at a fixed 910x620 logical pixel size.
      {
        match.app_id = "^zen-beta$";
        default_floating = true;
        default_floating_size_px = {
          width = 910;
          height = 620;
        };
      }

      # Kitty opens at a fixed 1010x680 logical pixel size.
      {
        match.app_id = "^kitty$";
        default_floating = true;
        default_floating_size_px = {
          width = 1010;
          height = 680;
        };
      }
    ];

    layer_rule = [
      # Noctalia's panels blur the live content behind them: `blur_optimized =
      # false` is the umbriel form of niri's `xray false`, and
      # `blur_ignore_alpha` keeps fully transparent pixels unblurred. Popups
      # stay unblurred to avoid extra live backdrop sampling.
      {
        match.namespace = ''^noctalia-(bar-[^"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^"]*)$'';
        blur = true;
        blur_ignore_alpha = 0.5;
        blur_popups = false;
        blur_optimized = false;
      }

      # The bar sits on the wallpaper, so it can use the cheaper cached
      # wallpaper blur instead of sampling live content behind it.
      {
        match.namespace = "^noctalia-bar";
        blur = true;
        blur_optimized = true;
      }
    ];
  };
}
