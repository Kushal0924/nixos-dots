# Zen Browser is the system-wide browser, installed from the community flake
# (it is not in nixpkgs). The flake's default package is `beta`, which installs
# the `zen-beta` binary, `zen-beta.desktop` entry and `zen-beta` command.
#
# No Home Manager `programs.firefox` wrapper is used: Zen's unwrapped package
# owns its own `distribution/policies.json`, and a wrapFirefox wrapper placed
# around it is never read by Gecko. Baked-in policies would mean rebuilding the
# unwrapped derivation, so Zen's shipped defaults are used as-is.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

lib.mkIf config.dotfiles.features.browser.enable {
  environment.systemPackages = [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
