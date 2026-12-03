#!/usr/bin/env bash
# Shared helpers for the Coffee-Dots workstation bootstrap.
# Source this file from modules: it resolves REPO_ROOT from its own location.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")/../.." && pwd)"
export REPO_ROOT

if command -v tput >/dev/null 2>&1 && [ -t 1 ]; then
  CRE="$(tput setaf 1)"
  CYE="$(tput setaf 3)"
  CGR="$(tput setaf 2)"
  CBL="$(tput setaf 4)"
  BLD="$(tput bold)"
  CNC="$(tput sgr0)"
else
  CRE="" CYE="" CGR="" CBL="" BLD="" CNC=""
fi
export CRE CYE CGR CBL BLD CNC

log()  { printf '%s\n' "$*"; }
step() { printf '\n%s%s==>%s %s%s\n' "$BLD" "$CBL" "$CNC" "$BLD" "$*$CNC"; }
ok()   { printf '%s✓%s %s\n' "$CGR" "$CNC" "$*"; }
warn() { printf '%s⚠%s  %s\n' "$CYE" "$CNC" "$*" >&2; }
die()  { printf '%s✗%s %s\n' "$CRE" "$CNC" "$*" >&2; exit 1; }

# The user who will own the deployed files. Works when the script is run with sudo.
if [ -n "${SUDO_USER:-}" ] && [ "$SUDO_USER" != "root" ]; then
  REAL_USER="$SUDO_USER"
else
  REAL_USER="$(logname 2>/dev/null || id -un)"
fi
REAL_HOME="$(getent passwd "$REAL_USER" | cut -d: -f6 || true)"
[ -n "${REAL_HOME:-}" ] || REAL_HOME="$(eval echo "~$REAL_USER")"
export REAL_USER REAL_HOME

CONFIG_DIR="$REAL_HOME/.config"
LOCAL_BIN="$REAL_HOME/.local/bin"

as_user() {
  if [ "$(id -un)" = "$REAL_USER" ]; then
    "$@"
  else
    sudo -u "$REAL_USER" env HOME="$REAL_HOME" "$@"
  fi
}

has_cmd() { command -v "$1" >/dev/null 2>&1; }

require_cmd() {
  has_cmd "$1" || die "Required command not found: $1"
}

is_arch() { has_cmd pacman; }

is_omarchy() {
  [ -d "$REAL_HOME/.config/omarchy" ] || has_cmd omarchy
}

backup_path() {
  local target="$1"
  if [ -e "$target" ] || [ -L "$target" ]; then
    local backup="${target}.bak.$(date +%Y%m%d-%H%M%S)"
    mv "$target" "$backup"
    warn "Backed up $target -> $backup"
  fi
}

link_path() {
  local src="$1" dst="$2"
  [ -e "$src" ] || die "Link source does not exist: $src"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
    return 0
  fi
  backup_path "$dst"
  ln -s "$src" "$dst"
}

copy_path() {
  local src="$1" dst="$2"
  [ -e "$src" ] || die "Copy source does not exist: $src"
  mkdir -p "$(dirname "$dst")"
  backup_path "$dst"
  cp -a "$src" "$dst"
}

ensure_user_dirs() {
  mkdir -p "$CONFIG_DIR" "$LOCAL_BIN" "$REAL_HOME/.local/share/applications"
  # Non-recursive on purpose: ~/.local can be large, and ~/Work may be a
  # symlink to another mount. Only the directories we create are touched.
  chown "$REAL_USER:$REAL_USER" \
    "$CONFIG_DIR" "$LOCAL_BIN" "$REAL_HOME/.local" \
    "$REAL_HOME/.local/share" "$REAL_HOME/.local/share/applications" 2>/dev/null || true
}

module() {
  local name="$1"
  local file="$REPO_ROOT/install/${name}.sh"
  [ -f "$file" ] || die "Module not found: $file"
  step "Running module: $name"
  bash "$file"
}
