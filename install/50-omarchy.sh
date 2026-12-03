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

if [ -d "$OMARCHY_CONFIG/themes" ] && [ -d "$REPO_ROOT/theme/retro-82" ]; then
  if [ ! -e "$OMARCHY_CONFIG/themes/retro-82" ]; then
    cp -a "$REPO_ROOT/theme/retro-82" "$OMARCHY_CONFIG/themes/retro-82"
    chown -R "$REAL_USER:$REAL_USER" "$OMARCHY_CONFIG/themes/retro-82"
    ok "Installed retro-82 theme assets"
  else
    ok "retro-82 theme already present"
  fi
fi

if [ -d "$REPO_ROOT/config/hypr/backgrounds" ]; then
  mkdir -p "$OMARCHY_CONFIG/backgrounds"
  cp -an "$REPO_ROOT/config/hypr/backgrounds/." "$OMARCHY_CONFIG/backgrounds/" 2>/dev/null || true
  chown -R "$REAL_USER:$REAL_USER" "$OMARCHY_CONFIG/backgrounds" 2>/dev/null || true
  ok "Wallpapers copied to Omarchy backgrounds"
fi

warn "Desktop personalization is manual: set the Kanagawa palette, fonts and keybinds from the Omarchy menu."
warn "Reference: CachyOS + Omarchy checklist in Obsidian."
