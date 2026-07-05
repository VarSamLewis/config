# Bootloader configuration.
#
# systemd-boot is the UEFI boot manager recommended for most desktops and
# laptops. `canTouchEfiVariables` allows NixOS to register and update EFI boot
# entries.
{ ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
