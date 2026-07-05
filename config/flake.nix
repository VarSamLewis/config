# Flake entry point for the modular NixOS configuration.
#
# This file declares every external dependency (input) and wires them together
# into a buildable NixOS system. The actual system options are split across the
# `system/` and `home/` modules so the configuration stays easy to navigate as
# it grows.
{
  description = "Modular NixOS configuration with home-manager";

  # ===========================================================================
  # INPUTS: external dependencies pinned by flake.lock
  # ===========================================================================
  inputs = {
    # The main Nix package collection. Tracking unstable gives the newest
    # packages; the exact revision is locked.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # home-manager manages user-level state such as dotfiles, shells and
    # user services. Following `nixpkgs` keeps system and user packages in sync.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Community-maintained hardware quirks and power-saving profiles for common
    # laptops and motherboards.
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
    };

    # Official Hyprland flake. We use its package instead of the one in nixpkgs
    # to get the latest upstream features and fixes.
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zen browser flake. Zen is a Firefox-based browser with a focus on
    # minimalism and customization.
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # ===========================================================================
  # OUTPUTS: buildable systems produced by this flake
  # ===========================================================================
  outputs = inputs@{ self, nixpkgs, home-manager, nixos-hardware, hyprland, zen-browser, ... }:
    let
      # Target architecture. Change to "aarch64-linux" for ARM machines.
      system = "x86_64-linux";

      # The account that owns the home-manager configuration. Defined once here
      # and passed into every module via specialArgs.
      username = "saml";

      # Network hostname and the name used to select this system with
      # `nixos-rebuild switch --flake .#<hostname>`.
      hostname = "nixos";
    in {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;

        # specialArgs injects extra variables into every module. `username` is
        # used by system/users.nix and home/*.nix; `inputs` lets modules reach
        # external flakes (e.g. the upstream Hyprland package).
        specialArgs = { inherit username inputs; };

        modules = [
          # Host-specific module: imports hardware scan and wires the system modules.
          ./hosts/nixos

          # Generic hardware quality-of-life modules.
          nixos-hardware.nixosModules.common-pc
          nixos-hardware.nixosModules.common-pc-ssd

          # home-manager as a NixOS module. The user configuration lives under
          # `home/` and is rebuilt together with the system.
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.${username} = import ./home;
            home-manager.extraSpecialArgs = { inherit username inputs; };
          }
        ];
      };
    };
}
