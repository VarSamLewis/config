# Hardware enablement.
#
# Graphics drivers and Bluetooth. For machine-specific settings (disks,
# filesystems, kernel modules) see hosts/nixos/hardware-configuration.nix.
{ ... }:

{
  hardware.graphics.enable = true;       # Enable Mesa/graphics drivers.
  hardware.bluetooth.enable = true;      # Enable the Bluetooth stack.
  hardware.bluetooth.powerOnBoot = true; # Turn Bluetooth on automatically.
}
