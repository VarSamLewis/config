# System-wide packages.
#
# Everything listed here is installed into the system profile and becomes
# available in $PATH for all users. Packages are grouped by purpose so the list
# is easier to maintain as it grows.
{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [

    # ---------------------------- Terminals / clipboard ----------------------------
    kitty         # GPU-accelerated terminal emulator.
    alacritty     # Another fast GPU terminal emulator.
    wl-clipboard  # Wayland copy/paste utilities (`wl-copy`, `wl-paste`).

    # ---------------------------- Web / editors ----------------------------
    firefox  # Web browser.
    # Zen browser flake provides 'default', 'beta', and 'twilight' variants.
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    zed      # Modern multiplayer code editor.
    neovim      # Vim-based modal editor.
    vim         # Fallback editor.

    # ---------------------------- Wayland desktop utilities ----------------------------
    grim          # Screenshot utility.
    slurp         # Screen region selector; often piped into grim.
    wofi          # Application launcher for Wayland.
    waybar        # Status bar for Wayland compositors.
    hyprpaper     # Wallpaper daemon for Hyprland.
    mako          # Lightweight Wayland notification daemon.
    brightnessctl # Laptop screen brightness control.
    pavucontrol   # PulseAudio volume control GUI (used by waybar click).

    # ---------------------------- Shell / CLI quality-of-life ----------------------------
    starship         # Fast, customisable shell prompt.
    zoxide           # Smarter `cd` command.
    eza              # Modern `ls` replacement.
    fd               # User-friendly `find` replacement.
    bat              # `cat` clone with syntax highlighting.
    ripgrep          # Fast code-searching tool (`rg`).
    jq               # Command-line JSON processor.
    xdg-utils        # Open files/URLs with the default app (`xdg-open`).

    # ---------------------------- Development tools ----------------------------
    git           # Version control.
    tmux          # Terminal multiplexer.
    wget          # Download files over HTTP/FTP.
    curl          # Transfer data and test APIs.
    python3       # Python interpreter.
    uv            # Fast Python package/project manager.
    rustup        # Rust toolchain installer.
    rust-analyzer # Rust language server.
    go            # Go compiler.
    gopls         # Go language server.
    pyright       # Python language server.

    # ---------------------------- Security / passwords ----------------------------
    seahorse     # GNOME keyring and SSH key GUI.
    keepassxc    # Password manager.

    # ---------------------------- Misc ----------------------------
  ];
}
