# Audio for this particular machine: an Intel SOF (Sunny/Elkhart Lake) codec
# paired with an ES8326 amplifier.
{
  config,
  lib,
  pkgs,
  ...
}:

let
  # UCM2 profiles that actually know about the ES8326. Without them the
  # internal microphone never shows up in PipeWire. See ./ucm.nix.
  alsaUcm = pkgs.callPackage ./ucm.nix { inherit (pkgs) alsa-ucm-conf; };

  # Snapshot of the mixer settings tuned for this laptop. Regenerate with
  # `alsactl -f hosts/infinix/audio/asound.state store 0` after changing them
  # in alsamixer.
  mixerState = ./asound.state;

  # UCM is applied asynchronously by WirePlumber while it builds the device
  # nodes. Wait for the card's PipeWire node so the restore below runs after
  # UCM rather than being overwritten by it.
  waitForCard = pkgs.writeShellScript "wait-for-infinix-card" ''
    i=0
    while [ "$i" -lt 100 ]; do
      if ${pkgs.pipewire}/bin/pw-dump 2>/dev/null \
        | ${pkgs.gnugrep}/bin/grep -q 'alsa_output.*sof-essx8336'; then
        exit 0
      fi
      ${pkgs.coreutils}/bin/sleep 0.1
      i=$((i + 1))
    done
  '';

  # alsa-lib resolves UCM2 profiles through ALSA_CONFIG_UCM2 when it is set.
  # PipeWire and WirePlumber are the processes that open the card, so they
  # need to see the patched profile tree.
  ucmEnvironment = lib.mkIf config.services.pipewire.enable {
    ALSA_CONFIG_UCM2 = "${alsaUcm}/share/alsa/ucm2";
  };
in
{
  boot = {
    # The in-tree ES8336 machine driver drives the headphone GPIO inverted
    # on recent kernels. Build the patched module out of tree; it selects
    # the non-inverted quirk from DMI, so no modprobe override is needed
    # (and a leftover quirk= would turn the inversion back on and break the
    # speaker). Leave its hdmi_num parameter alone: the shipped tplg has
    # three HDMI backend links.
    extraModulePackages = [
      (config.boot.kernelPackages.callPackage ./es8336-fix.nix { })
    ];

    kernelModules = [ "snd-soc-sof_es8336" ];
  };

  systemd.user.services = {
    pipewire.environment = ucmEnvironment;
    pipewire-pulse.environment = ucmEnvironment;
    wireplumber.environment = ucmEnvironment;

    # WirePlumber reapplies the UCM profile on every restart, so restore the
    # declarative mixer snapshot after it whenever it (re)starts.
    alsa-restore = {
      description = "Restore Infinix ALSA mixer settings";
      wantedBy = [ "wireplumber.service" ];
      after = [ "wireplumber.service" ];
      partOf = [ "wireplumber.service" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStartPre = waitForCard;
        ExecStart = "${pkgs.alsa-utils}/bin/alsactl -f ${mixerState} restore -gU";
      };
    };
  };

  # Also restore as soon as the card is registered, before any user session
  # exists, and independently of PipeWire/WirePlumber.
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="sound", KERNEL=="controlC*", KERNELS!="card*", RUN+="${pkgs.alsa-utils}/bin/alsactl -f ${mixerState} restore -gU $attr{device/number}"
  '';

  environment = {
    systemPackages = with pkgs; [
      alsa-ucm-conf
      alsa-utils
      sof-firmware
    ];

    # Keep `alsaucm` in an interactive shell consistent with the sound stack
    # so the profile can be inspected without exporting the variable by hand.
    sessionVariables = lib.mkIf config.services.pipewire.enable {
      ALSA_CONFIG_UCM2 = "${alsaUcm}/share/alsa/ucm2";
    };
  };
}
