# Host-specific configuration for the machine named `nixos`.
#
# This module imports the auto-generated hardware scan and then pulls in every
# system-level module from `system/`. Keeping host-specific settings here makes
# it easy to add more machines later (e.g. `hosts/laptop`, `hosts/desktop`).
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../system
  ];
}
