#!/usr/bin/env bash
# sync-dotfiles.sh
#
# Helper script for the transition period while some apps are still configured
# via raw files in ~/.config instead of pure Nix options.
#
# It copies selected config folders from your live ~/.config into the flake's
# dotfiles/ directory so they can be tracked and deployed by home-manager.
#
# Usage:
#   ./scripts/sync-dotfiles.sh [folder ...]
#
# Examples:
#   ./scripts/sync-dotfiles.sh                    # sync the default set
#   ./scripts/sync-dotfiles.sh hypr nvim          # sync only hypr and nvim

set -euo pipefail

# Directory where this script lives.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DOTFILES_DIR="${REPO_ROOT}/dotfiles"
CONFIG_DIR="${HOME}/.config"

# Default set of folders to sync. These are actual configuration folders;
# secrets and runtime state (pulse, mozilla profiles, go telemetry) are excluded.
DEFAULT_FOLDERS=(
  alacritty
  hypr
  nvim
  opencode
)

# Use command-line arguments if provided, otherwise sync the default set.
FOLDERS=("${@:-${DEFAULT_FOLDERS[@]}}")

echo "Syncing dotfiles from ${CONFIG_DIR} -> ${DOTFILES_DIR}"

for folder in "${FOLDERS[@]}"; do
  src="${CONFIG_DIR}/${folder}"
  dest="${DOTFILES_DIR}/${folder}"

  if [[ ! -e "${src}" ]]; then
    echo "  SKIP: ${src} does not exist"
    continue
  fi

  echo "  ${folder}"
  mkdir -p "$(dirname "${dest}")"
  rsync -a --delete "${src}/" "${dest}/"
done

echo "Done. Run 'nixos-rebuild switch --flake ${REPO_ROOT}#nixos' to apply."
