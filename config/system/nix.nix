# Core Nix settings.
#
# This module enables the modern Nix command-line interface and Flakes support,
# plus a few quality-of-life options for the Nix store.
{ ... }:

{
  nix.settings = {
    # Enable `nix` subcommands (e.g. `nix flake check`) and Flakes. Both are
    # required for this configuration to evaluate.
    experimental-features = [ "nix-command" "flakes" ];

    # Deduplicate identical store paths automatically, saving disk space.
    auto-optimise-store = true;
  };

  # Allow installation of packages with unfree licenses (e.g. firmware, drivers,
  # some fonts and some applications).
  nixpkgs.config.allowUnfree = true;
}
