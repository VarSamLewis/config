# Network configuration.
#
# Sets the machine hostname and enables NetworkManager, which handles Wi-Fi,
# Ethernet and VPN connections through a single service.
{ ... }:

{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
}
