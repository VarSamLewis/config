#!/usr/bin/env bash
# theme-switch.sh
# Switches the active theme across Hyprland, wofi, waybar, alacritty, tmux, and neovim.
set -euo pipefail

CONFIG_DIR="${HOME}/.config"
THEMES_DIR="${CONFIG_DIR}/themes"
CURRENT_FILE="${CONFIG_DIR}/theme/current"

THEME_NAME="${1:-}"

# If no theme given, cycle to the next one
if [[ -z "${THEME_NAME}" ]]; then
  ORDER=(tokyo-night nord catppuccin gruvbox)
  CURRENT="tokyo-night"
  if [[ -f "${CURRENT_FILE}" ]]; then
    CURRENT=$(cat "${CURRENT_FILE}")
  fi
  NEXT="${ORDER[0]}"
  for i in "${!ORDER[@]}"; do
    if [[ "${ORDER[$i]}" == "${CURRENT}" ]]; then
      NEXT="${ORDER[$(( (i + 1) % ${#ORDER[@]} ))]}"
      break
    fi
  done
  THEME_NAME="${NEXT}"
fi

THEME_JSON="${THEMES_DIR}/${THEME_NAME}.json"
if [[ ! -f "${THEME_JSON}" ]]; then
  echo "Unknown theme: ${THEME_NAME}" >&2
  exit 1
fi

mkdir -p "$(dirname "${CURRENT_FILE}")"
echo "${THEME_NAME}" > "${CURRENT_FILE}"

# Helper to read colors from JSON
jq_color() {
  jq -r ".colors.$1" "${THEME_JSON}"
}

BG=$(jq_color bg)
BG_DARK=$(jq_color bg_dark)
FG=$(jq_color fg)
BLUE=$(jq_color blue)
RED=$(jq_color red)
YELLOW=$(jq_color yellow)
GREEN=$(jq_color green)
MAGENTA=$(jq_color magenta)
CYAN=$(jq_color cyan)

# Apply Hyprland border colors
hyprctl keyword general:col.active_border "rgba(${BLUE:1}ee) rgba(${RED:1}ee) 45deg" >/dev/null 2>&1 || true
hyprctl keyword general:col.inactive_border "rgba(${FG:1}44)" >/dev/null 2>&1 || true

# Apply wallpaper
WALLPAPER=$(jq -r '.wallpaper' "${THEME_JSON}")
if [[ -f "${WALLPAPER}" ]]; then
  hyprctl hyprpaper preload "${WALLPAPER}" >/dev/null 2>&1 || true
  hyprctl hyprpaper wallpaper ",${WALLPAPER}" >/dev/null 2>&1 || true
fi

# Remove Home Manager symlinks before copying, otherwise cp fails because
# source and destination point to the same Nix store path.
rm -f "${CONFIG_DIR}/wofi/style.css"
rm -f "${CONFIG_DIR}/waybar/style.css"
rm -f "${CONFIG_DIR}/alacritty/theme.toml"
rm -f "${CONFIG_DIR}/tmux/theme.conf"

# Copy theme files for apps
cp "${CONFIG_DIR}/wofi/themes/${THEME_NAME}.css" "${CONFIG_DIR}/wofi/style.css"
cp "${CONFIG_DIR}/waybar/themes/${THEME_NAME}.css" "${CONFIG_DIR}/waybar/style.css"
cp "${CONFIG_DIR}/alacritty/themes/${THEME_NAME}.toml" "${CONFIG_DIR}/alacritty/theme.toml"
cp "${CONFIG_DIR}/tmux/themes/${THEME_NAME}.conf" "${CONFIG_DIR}/tmux/theme.conf"

# Update neovim theme file for new nvim instances
echo "${THEME_NAME}" > "${CONFIG_DIR}/nvim/theme.txt"

# Restart waybar
pkill waybar 2>/dev/null || true
waybar &

# Reload tmux
tmux source-file "${CONFIG_DIR}/tmux/tmux.conf" 2>/dev/null || true

# Notify user
hyprctl notify 5 5000 "rgb(${BLUE:1})" "Switched to ${THEME_NAME}" >/dev/null 2>&1 || true

echo "Switched to ${THEME_NAME}"
