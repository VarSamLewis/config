# User-level module aggregator.
#
# Importing this file pulls in every home-manager module under `home/`. Each
# module handles one concern (shell, dotfiles, etc.) for the main user account.
{ username, ... }:

{
  imports = [
    ./shell.nix
    ./git.nix
    ./dotfiles.nix
  ];

  # home-manager core settings for this user.
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.05";
}
