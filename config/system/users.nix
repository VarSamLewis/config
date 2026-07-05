# User account configuration.
#
# `username` is passed in from flake.nix via specialArgs, so the account name is
# defined in a single place.
{ username, pkgs, ... }:

{
  users.users.${username} = {
    isNormalUser = true;
    description = "Main User";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"  # Manage Wi-Fi and network connections.
      "wheel"           # Permission to use sudo.
      "video"           # Useful for brightness and graphics tools.
    ];
    packages = []; # User packages are managed by home-manager instead.
  };
}
