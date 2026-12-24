#!/bin/bash
# Links these configs into the home folder. Programs must be installed separately.
set -euo pipefail
repo="$HOME/.dotfiles"
command -v git >/dev/null && command -v stow >/dev/null || { echo "Install git and stow first"; exit 1; }
[ -d "$repo" ] || git clone https://github.com/Ser1-1y/dotfiles.git "$repo"
cd "$repo"
# Stops on a conflict instead of overwriting an existing config
# --no-folding: link single files, so new files in ~/.local or ~/.config never land in the repo
stow -v --no-folding -t "$HOME" btop environment fastfetch fish fontconfig git honor-perf hypr kitty mpv noctalia starship tofi wget
# Files that programs rewrite are copied, never over an existing file
mkdir -p "$HOME/.config/qt6ct" "$HOME/.local/share/noctalia/plugins/honor-perf"
cp -n copies/mimeapps.list "$HOME/.config/"
cp -n copies/qt6ct.conf "$HOME/.config/qt6ct/"
cp -rnT copies/noctalia-honor-perf "$HOME/.local/share/noctalia/plugins/honor-perf"
if command -v hyprpm >/dev/null; then
  { hyprpm update && { hyprpm list | grep -q dynamic-cursors || hyprpm add https://github.com/virtcode/hypr-dynamic-cursors; } && hyprpm enable dynamic-cursors; } \
    || echo "Cursor plugin not set up. Run this script again inside Hyprland."
fi
