# Version control configuration.
{ ... }:

{
  programs.git = {
    enable = true;
    lfs.enable = true;                 # Git Large File Storage support.
    settings = {
      init.defaultBranch = "main";     # New repositories start on `main`.
    };
  };
}
