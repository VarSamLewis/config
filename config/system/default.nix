# System-wide module aggregator.
#
# Importing this file pulls in every module under `system/`. Each module handles
# one concern (boot, networking, audio, etc.) so the configuration stays
# readable and easy to toggle.
{ ... }:

{
  imports = [
    ./nix.nix
    ./boot.nix
    ./networking.nix
    ./locale.nix
    ./users.nix
    ./packages.nix
    ./desktop.nix
    ./audio.nix
    ./hardware.nix
    ./services.nix
    ./shell.nix
  ];
}
