# Graphical desktop environment.
#
# This module sets up Hyprland as the Wayland compositor, a login greeter via
# greetd, and the supporting services that desktop applications expect
# (polkit, D-Bus, XDG portal).
{ inputs, pkgs, ... }:

{
  # Hyprland dynamic tiling compositor. We use the package from the upstream
  # Hyprland flake rather than the one bundled in nixpkgs to stay closer to
  # upstream releases.
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    xwayland.enable = true;  # Compatibility for X11-only applications.
  };

  # Minimal display manager. tuigreet provides a text-based login screen that
  # launches Hyprland automatically.
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd Hyprland";
        user = "greeter";
      };
    };
  };

  # polkit lets unprivileged users perform privileged actions after auth.
  # Required by Hyprland and many desktop apps.
  security.polkit.enable = true;

  # D-Bus is the inter-process message bus used by desktop applications.
  services.dbus.enable = true;

  # XDG desktop portal allows sandboxed apps and screen sharing to interact
  # with the host. The GTK portal provides native file dialogs.
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*";
  };

  # Install the chosen nerd font system-wide for terminals and status bars.
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
