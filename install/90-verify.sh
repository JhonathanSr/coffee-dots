#!/usr/bin/env bash
# Post-install verification. Prints a report; does not fail the bootstrap.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

FAIL=0
check_path() {
  if [ -e "$1" ]; then ok "$2"; else warn "missing: $2"; FAIL=$((FAIL + 1)); fi
}
check_cmd() {
  if has_cmd "$1"; then ok "$2"; else warn "not in PATH: $1"; FAIL=$((FAIL + 1)); fi
}

step "Verification"

check_path "$CONFIG_DIR/nvim/init.lua" "Neovim config"
check_path "$CONFIG_DIR/zsh/.zshrc" "Zsh config"
check_path "$CONFIG_DIR/alacritty/alacritty.toml" "Alacritty config"
check_path "$CONFIG_DIR/mise/config.toml" "mise config"
check_path "$LOCAL_BIN/pipewire-watchdog" "pipewire-watchdog"
check_path "$CONFIG_DIR/systemd/user/pipewire-watchdog.timer" "watchdog timer unit"

check_cmd nvim "Neovim"
check_cmd mise "mise"
check_cmd flatpak "Flatpak"
check_cmd zsh "Zsh"

if has_cmd systemctl && [ -d "/run/user/$(id -u "$REAL_USER")" ]; then
  if sudo -u "$REAL_USER" env XDG_RUNTIME_DIR="/run/user/$(id -u "$REAL_USER")" \
      systemctl --user is-enabled pipewire-watchdog.timer >/dev/null 2>&1; then
    ok "pipewire-watchdog.timer enabled"
  else
    warn "pipewire-watchdog.timer not enabled"
    FAIL=$((FAIL + 1))
  fi
fi

if has_cmd opencode; then ok "opencode"; else warn "opencode not installed"; fi
if [ -f "$CONFIG_DIR/opencode/opencode.json" ]; then ok "opencode config"; else warn "opencode config missing"; fi

printf '\n'
if [ "$FAIL" -eq 0 ]; then
  ok "All checks passed"
else
  warn "$FAIL check(s) need attention"
fi
