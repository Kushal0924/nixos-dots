{
  pkgs,
  ...
}:

{
  # Phone and camera access over MTP/PTP.
  services.gvfs.enable = true;

  environment.systemPackages = with pkgs; [
    celluloid
    ffmpegthumbnailer
    file
    imagemagick
    intel-gpu-tools
    libva-utils
    loupe
    pavucontrol
    poppler
    sushi
    unzip
    evince
  ];
}
