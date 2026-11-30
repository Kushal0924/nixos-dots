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
    # tokidoki serves proton-cachyos from nix-gaming-edge.
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://cache.lantian.pub/lantian"
      "https://nix-cache.tokidoki.dev/tokidoki"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "tokidoki:MD4VWt3kK8Fmz3jkiGoNRJIW31/QAm7l1Dcgz2Xa4hk="
    ];
  };

  # Steam, VS Code, ...
  nixpkgs.config.allowUnfree = true;

  programs.direnv = {
    enable = true;
    loadInNixShell = true;
    nix-direnv.enable = true;
  };
}
