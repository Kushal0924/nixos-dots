# Host entry point: this machine's hardware-specific modules plus the shared
# system and feature bundles.
#
# A host opts in to everything optional through the `dotfiles.*` switches
# declared in ../../modules/options.nix; whatever is not listed here stays off.
{
  _module.args.userName = "mordred";

  imports = [
    ./audio
    ./hardware-configuration.nix

    ../../modules/system
    ../../modules/features
  ];

  dotfiles = {
    desktop = {
      enable = true;
    };

    features = {
      browser = {
        enable = true;
      };
      flatpak = {
        enable = true;
      };
      gaming = {
        enable = true;
      };
      jupyter = {
        enable = true;
      };
      python = {
        enable = true;
      };
      virtualization = {
        enable = true;
      };
    };

    apps = {
      bonfire = {
        enable = false;
      };
      startpage = {
        enable = true;
      };
      fastfetch = {
        enable = true;
      };
      readest = {
        enable = true;
      };
      krita = {
        enable = true;
      };
      lazyvim = {
        enable = true;
      };
      learnharness = {
        enable = true;
      };
      libreoffice = {
        enable = true;
      };
      luciole = {
        enable = true;
      };
      microfetch = {
        enable = true;
      };
      mime = {
        enable = true;
      };
      obsidian = {
        enable = true;
      };
      vesktop = {
        enable = true;
      };
      zed = {
        enable = true;
      };
    };
  };

  networking.hostName = "arrodes";

  time.timeZone = "Asia/Kolkata";
}
