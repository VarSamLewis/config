# Managed dotfiles.
#
# This module links individual files from the `dotfiles/` directory into
# `~/.config` using `xdg.configFile`. Home Manager symlinks them into the Nix
# store by default; the theme switcher removes these symlinks at runtime so
# apps can update their theme files.
{ ... }:

{
  xdg.configFile = {
    "alacritty/alacritty.toml".source = ../dotfiles/alacritty/alacritty.toml;
    "alacritty/themes/tokyo-night.toml".source = ../dotfiles/alacritty/themes/tokyo-night.toml;
    "alacritty/themes/nord.toml".source = ../dotfiles/alacritty/themes/nord.toml;
    "alacritty/themes/catppuccin.toml".source = ../dotfiles/alacritty/themes/catppuccin.toml;
    "alacritty/themes/gruvbox.toml".source = ../dotfiles/alacritty/themes/gruvbox.toml;
    "hypr/hyprland.lua".source = ../dotfiles/hypr/hyprland.lua;
    "hypr/hyprpaper.conf".source = ../dotfiles/hypr/hyprpaper.conf;
    "nvim/init.lua".source = ../dotfiles/nvim/init.lua;
    "nvim/.gitignore".source = ../dotfiles/nvim/.gitignore;
    "nvim/lazy-lock.json".source = ../dotfiles/nvim/lazy-lock.json;
    "opencode/opencode.jsonc".source = ../dotfiles/opencode/opencode.jsonc;
    "opencode/.gitignore".source = ../dotfiles/opencode/.gitignore;
    "opencode/package.json".source = ../dotfiles/opencode/package.json;
    "opencode/package-lock.json".source = ../dotfiles/opencode/package-lock.json;
    "tmux/tmux.conf".source = ../dotfiles/tmux/tmux.conf;
    "tmux/theme.conf".source = ../dotfiles/tmux/theme.conf;
    "tmux/themes/tokyo-night.conf".source = ../dotfiles/tmux/themes/tokyo-night.conf;
    "tmux/themes/nord.conf".source = ../dotfiles/tmux/themes/nord.conf;
    "tmux/themes/catppuccin.conf".source = ../dotfiles/tmux/themes/catppuccin.conf;
    "tmux/themes/gruvbox.conf".source = ../dotfiles/tmux/themes/gruvbox.conf;
    "wofi/style.css".source = ../dotfiles/wofi/style.css;
    "wofi/themes/tokyo-night.css".source = ../dotfiles/wofi/themes/tokyo-night.css;
    "wofi/themes/nord.css".source = ../dotfiles/wofi/themes/nord.css;
    "wofi/themes/catppuccin.css".source = ../dotfiles/wofi/themes/catppuccin.css;
    "wofi/themes/gruvbox.css".source = ../dotfiles/wofi/themes/gruvbox.css;
    "waybar/config".source = ../dotfiles/waybar/config;
    "waybar/style.css".source = ../dotfiles/waybar/style.css;
    "waybar/themes/tokyo-night.css".source = ../dotfiles/waybar/themes/tokyo-night.css;
    "waybar/themes/nord.css".source = ../dotfiles/waybar/themes/nord.css;
    "waybar/themes/catppuccin.css".source = ../dotfiles/waybar/themes/catppuccin.css;
    "waybar/themes/gruvbox.css".source = ../dotfiles/waybar/themes/gruvbox.css;
    "themes/tokyo-night.json".source = ../dotfiles/themes/tokyo-night.json;
    "themes/nord.json".source = ../dotfiles/themes/nord.json;
    "themes/catppuccin.json".source = ../dotfiles/themes/catppuccin.json;
    "themes/gruvbox.json".source = ../dotfiles/themes/gruvbox.json;
    "wallpapers/.gitkeep".source = ../dotfiles/wallpapers/.gitkeep;
    "scripts/theme-switch.sh".source = ../dotfiles/scripts/theme-switch.sh;
  };
}
