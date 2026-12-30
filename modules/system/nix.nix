# Nix itself: flakes, unfree packages, binary caches, and direnv for per-project
# shells.
_: {
  nix.settings = {
    # Nix flakes and the `nix` CLI's modern commands.
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Noctalia's cachix binary cache. The noctalia and luciole inputs pin the
    # cachix branch and do not follow nixpkgs, so builds can hit this cache.
    # The lantian cache serves the CachyOS kernels from nix-cachyos-kernel;
    # freesmlauncher serves the FreesmLauncher (Prism Launcher fork) packages.
    # The tokidoki cache for nix-gaming-edge is deliberately omitted: it
    # serves proton-cachyos too slowly and truncates the stream, causing
    # switch failures; the package builds cheaply from its GitHub source.
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://cache.lantian.pub/lantian"
      "https://freesmlauncher.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "freesmlauncher.cachix.org-1:Jcp5Q9wiLL+EDv8Mh7c6L9xGk+lXr7/otpKxMOuBuDs="
    ];

    # If a substituter fails mid-download, fall back to building locally
    # instead of aborting the whole switch.
    fallback = true;
  };

  # Steam, VS Code, ...
  nixpkgs.config.allowUnfree = true;

  programs.direnv = {
    enable = true;
    loadInNixShell = true;
    nix-direnv.enable = true;
  };
}
