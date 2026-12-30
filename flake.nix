{
  description = "NixOS system and Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    umbriel.url = "github:noctalia-dev/umbriel/cachix";

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole.url = "github:noctalia-dev/luciole/cachix";

    bonfire = {
      url = "github:honklam/bonfire";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    startpage = {
      url = "github:Kushal0924/startpage";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia user templates. Each flake's default package bundles the
    # template input, post-hook and helper scripts as a read-only store path.
    noctalia-readest-theme = {
      url = "github:Kushal0924/noctalia-readest-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-webapp-theme = {
      url = "github:Kushal0924/noctalia-webapp-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Not a flake: provides Noctalia's lazyvim theme template files.
    community-templates = {
      url = "github:noctalia-dev/community-templates";
      flake = false;
    };

    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    # No nixpkgs.follows: its pinned nixpkgs is what the tokidoki cache builds
    # against, so following ours would compile proton-cachyos locally.
    nix-gaming-edge.url = "github:powerofthe69/nix-gaming-edge";

    freesm.url = "github:FreesmTeam/FreesmLauncher";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;

      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      hostNames = lib.attrNames (
        lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./hosts)
      );

      lintTools = with pkgs; [
        deadnix
        nixfmt
        statix
      ];
    in
    {
      nixosConfigurations = lib.genAttrs hostNames (
        host:
        lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./modules/options.nix
            ./hosts/${host}
          ];
        }
      );

      formatter.${system} = inputs.treefmt-nix.lib.mkWrapper pkgs {
        projectRootFile = "flake.nix";
        programs.nixfmt.enable = true;
      };

      checks.${system}.lint =
        pkgs.runCommand "lint"
          {
            nativeBuildInputs = lintTools;
            src = ./.;
          }
          ''
            nixfmt --check .
            statix check .
            find . -name '*.nix' ! -name 'hardware-configuration.nix' -print0 \
              | xargs -0 deadnix --fail
            touch $out
          '';

      devShells.${system}.default = pkgs.mkShell {
        packages = lintTools;
      };
    };
}
