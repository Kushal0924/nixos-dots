# Kernel and bootloader.
{
  inputs,
  pkgs,
  ...
}:

{
  # The pinned overlay exposes kernels built against the exact nixpkgs revision
  # in nix-cachyos-kernel, so the cached binaries can be used. It only adds
  # `pkgs.cachyosKernels.*`; the rest of the system still uses our nixpkgs.
  nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];

  # CachyOS patches and tunings on the latest kernel.
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
    };
  };
}
