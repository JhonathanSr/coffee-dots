#!/usr/bin/env bash
# Omarchy desktop layer.
# Omarchy owns Hyprland/Waybar. This module only installs the personal theme
# assets and prints the remaining manual steps instead of overwriting the
# compositor configuration.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

step "Omarchy"

if ! is_omarchy; then
  ok "Omarchy not detected; skipping desktop layer"
  exit 0
fi

OMARCHY_CONFIG="$REAL_HOME/.config/omarchy"
ok "Omarchy detected at $OMARCHY_CONFIG"

if [ -d "$REPO_ROOT/config/hypr/backgrounds" ]; then
  mkdir -p "$OMARCHY_CONFIG/backgrounds"
  cp -an "$REPO_ROOT/config/hypr/backgrounds/." "$OMARCHY_CONFIG/backgrounds/" 2>/dev/null || true
  chown -R "$REAL_USER:$REAL_USER" "$OMARCHY_CONFIG/backgrounds" 2>/dev/null || true
  ok "Wallpapers copied to Omarchy backgrounds"
fi

warn "Theme is not installed: Omarchy manages its own themes. Only wallpapers are copied."
warn "Desktop keybinds and fonts remain manual; see the installation matrix in Obsidian."
