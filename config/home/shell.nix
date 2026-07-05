# Shell configuration.
#
# Sets up Zsh with completion, autosuggestions and syntax highlighting, plus
# the Starship prompt and zoxide directory jumper.
{ username, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;           # Tab completion for commands and arguments.
    autosuggestion.enable = true;      # Greyed-out command suggestions as you type.
    syntaxHighlighting.enable = true;  # Colour valid/invalid commands in real time.

    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza -lah --icons --group-directories-first";
      tree = "eza --tree --icons";
      cat = "bat";
      find = "fd";
      grep = "rg";
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git log --oneline --graph --decorate";
      t = "tmux";
      ta = "tmux attach";
      tn = "tmux new";
      tls = "tmux list-sessions";
      tk = "tmux kill-session";
    };

    # Commands run for every interactive Zsh shell.
    initContent = ''
      eval "$(starship init zsh)"
      eval "$(zoxide init zsh)"
    '';
  };

  # Extra directories prepended to PATH for the user session.
  home.sessionPath = [ "$HOME/.opencode/bin" ];

  # Enable the home-manager command-line tool in the user environment.
  programs.home-manager.enable = true;

  # Ensure standard XDG environment variables are set.
  xdg.enable = true;
}
