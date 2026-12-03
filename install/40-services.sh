#!/usr/bin/env bash
# User services and automation.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

ensure_pipewire_watchdog() {
  local script="$REPO_ROOT/binfiles/pipewire-watchdog"
  [ -f "$script" ] || { warn "No binfiles/pipewire-watchdog; skipping"; return 0; }
  if [ -f "$LOCAL_BIN/pipewire-watchdog" ] && cmp -s "$script" "$LOCAL_BIN/pipewire-watchdog"; then
    ok "pipewire-watchdog already up to date"
  else
    copy_path "$script" "$LOCAL_BIN/pipewire-watchdog"
    ok "pipewire-watchdog installed"
  fi
  chmod +x "$LOCAL_BIN/pipewire-watchdog"
}

enable_user_timer() {
  local uid
  uid="$(id -u "$REAL_USER")"
  if [ ! -d "/run/user/$uid" ]; then
    warn "No user runtime dir for $REAL_USER; enable the timer after logging in"
    return 0
  fi
  sudo -u "$REAL_USER" env XDG_RUNTIME_DIR="/run/user/$uid" systemctl --user daemon-reload || true
  if sudo -u "$REAL_USER" env XDG_RUNTIME_DIR="/run/user/$uid" systemctl --user enable --now pipewire-watchdog.timer; then
    ok "pipewire-watchdog.timer enabled"
  else
    warn "Could not enable pipewire-watchdog.timer; run it after logging in"
  fi
}

step "Services"
ensure_pipewire_watchdog
enable_user_timer
