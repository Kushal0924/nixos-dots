# Steam (Millennium build), GameMode, FreesmLauncher, and the driver support games need.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

{
  # Imported unconditionally so its options exist even on hosts that leave the
  # gaming feature off.
  imports = [ inputs.nix-gaming-edge.nixosModules.mesa-cache-cleanup ];

  config = lib.mkIf config.dotfiles.features.gaming.enable {
    nixpkgs.overlays = [
      inputs.nix-gaming-edge.overlays.proton-cachyos
    ];

    # Purge stale shader caches whenever the Mesa version changes. This tracks
    # config.hardware.graphics.package, i.e. nixpkgs' stable Mesa now.
    services.mesa-cache-cleanup.enable = true;

    programs.steam = {
      enable = true;
      protontricks.enable = true;
      package = pkgs.steamWithMillennium;
      # Proton CachyOS as a selectable Steam compat tool.
      extraCompatPackages = [ pkgs.proton-cachyos ];
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      # Extra packages to make available inside Steam's FHS environment
      extraPackages = with pkgs; [
        gamescope
        mangohud
      ];
    };

    # Enable GameMode for performance optimizations on demand
    programs.gamemode = {
      enable = true;
      settings = {
        general = {
          renice = 10;
        };
        custom = {
          start = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'Optimizations Activated'";
          end = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'Optimizations Deactivated'";
        };
      };
    };

    # Essential drivers and graphics setup (32-bit driver support for games)
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    # FreesmLauncher (Prism Launcher fork) launches games through SDL;
    # force Wayland so they render on the Wayland session.
    environment.sessionVariables.SDL_VIDEO_DRIVER = "wayland";

    # Kernel tuning for performance
    boot.kernel.sysctl = {
      # Increase memory map count for modern memory-heavy games (e.g., Starfield, Hogwarts Legacy)
      "vm.max_map_count" = 1048576;
    };

    environment.systemPackages = with pkgs; [
      # Launchers & Compatibility Layers
      bottles
      protonup-qt
      wineWow64Packages.staging
      winetricks
      antimicrox

      # FreesmLauncher (Prism Launcher fork) from the freesm flake input.
      (inputs.freesm.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher)

      # Emulation (RetroArch with mGBA, melonDS, and Citra 3DS cores)
      (retroarch.withCores (
        cores: with cores; [
          mgba
          # The melonDS libretro core is built with an executable stack, which
          # glibc >= 2.41 refuses to dlopen ("cannot enable executable stack").
          # The core only needs an executable heap for its JIT, not the stack,
          # so clear the flag after the regular fixup.
          (melonds.overrideAttrs (prev: {
            nativeBuildInputs = prev.nativeBuildInputs ++ [ patchelfUnstable ];
            postFixup = (prev.postFixup or "") + ''
              ${patchelfUnstable}/bin/patchelf --clear-execstack \
                $out/lib/retroarch/cores/melonds_libretro.so
            '';
          }))
          citra
        ]
      ))

      # Performance & HUD Tools
      gamescope
      mangohud

      # System Utilities
      gparted
      pciutils
    ];

    # Controller support (Xbox, PlayStation, Nintendo Switch)
    hardware.xpadneo.enable = true; # Enhanced Xbox controller driver
  };
}
