# System services and hardware: networking, Bluetooth and firmware, power
# management, and the polkit authentication agent the session needs.
{
  pkgs,
  ...
}:

{
  networking.networkmanager.enable = true;

  # Nothing on this host needs a network-blocking boot dependency (remote
  # mounts, etc.), so waiting for NetworkManager only adds ~4s to startup.
  systemd.services.NetworkManager-wait-online.enable = false;

  hardware = {
    enableRedistributableFirmware = true;
    bluetooth.enable = true;

    # VA-API hardware video decode on Tiger Lake.
    graphics.extraPackages = [ pkgs.intel-media-driver ];
  };

  # In-memory compressed swap. The CachyOS kernel enables zswap by default, so
  # turn it off explicitly to avoid double compression with zram.
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  };
  boot.kernelParams = [ "zswap.enabled=0" ];
  boot.kernel.sysctl."vm.swappiness" = 150;

  services = {
    power-profiles-daemon.enable = true;
    thermald.enable = true;
    upower.enable = true;

    # Trash and remote folders for file managers such as Luciole.
    gvfs.enable = true;

    # The power button is handled by the session shell's menu instead of logind.
    logind.settings.Login.HandlePowerKey = "ignore";
  };

  security.polkit.enable = true;

  # Polkit needs a graphical agent, and the session shell does not provide one.
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "GNOME Polkit Authentication Agent";

    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };
}
