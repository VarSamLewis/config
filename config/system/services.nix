# Miscellaneous system services.
{ ... }:

{
  # GNOME keyring provides secret storage and can act as an SSH agent.
  services.gnome.gnome-keyring.enable = true;

  # Disable the GCR SSH agent so it does not conflict with the standard SSH agent.
  services.gnome.gcr-ssh-agent.enable = false;

  # Start the standard SSH agent so private keys only need unlocking once.
  programs.ssh.startAgent = true;

  # Allow greetd to unlock the GNOME keyring at login.
  security.pam.services.greetd.enableGnomeKeyring = true;

  # direnv automatically loads per-project environment variables; nix-direnv
  # caches Nix shells for instant activation.
  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;

  # Enable Flatpak for sandboxed third-party applications.
  services.flatpak.enable = true;

  # NixOS release marker. Controls defaults for stateful paths and migrations.
  system.stateVersion = "26.05";
}
