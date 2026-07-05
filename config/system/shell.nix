# System-level shell configuration.
#
# Enables Zsh at the system level so that user accounts with `shell = pkgs.zsh`
# have the required Nix integration and can log in successfully. User-facing
# Zsh settings (prompt, completions, etc.) live in home/shell.nix.
{ ... }:

{
  programs.zsh.enable = true;
}
