#!/usr/bin/env bash
# Deploy configs and dotfiles with backup and idempotency.
# Whole directories are symlinked into ~/.config, except the ones with runtime
# state (opencode, herdr) and the ones that must not replace a directory
# (systemd, autostart), which are handled file by file.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

REPO_CONFIG="$REPO_ROOT/config"

# Directories deployed file by file, or skipped here and handled elsewhere.
SKIP_TOP=(
  systemd
  autostart
  opencode
  herdr
  # Omarchy owns the compositor, launcher and terminal configs.
  hypr
  rofi
  ghostty
)

# Omarchy already ships and themes these configs; do not replace them.
if is_omarchy; then
  SKIP_TOP+=(alacritty btop git)
fi

is_skipped() {
  local name="$1" skip
  for skip in "${SKIP_TOP[@]}"; do
    [ "$name" = "$skip" ] && return 0
  done
  return 1
}

setup_zdotdir() {
  local zshenv="$REAL_HOME/.zshenv"
  local line='export ZDOTDIR="$HOME/.config/zsh"'
  if [ -f "$zshenv" ] && grep -Fxq "$line" "$zshenv"; then
    return 0
  fi
  printf '\n# Added by coffee-dots\n%s\n' "$line" >>"$zshenv"
  chown "$REAL_USER:$REAL_USER" "$zshenv" 2>/dev/null || true
  ok "ZDOTDIR configured in ~/.zshenv"
}

install_zap() {
  if [ -f "$REAL_HOME/.local/share/zap/zap.zsh" ]; then
    ok "zap already installed"
    return 0
  fi
  step "Installing zap"
  # -f: do not source .zshenv/.zshrc. When this runs, ~/.config/zsh may not
  # exist yet, and a regular zsh startup aborts on the missing .zshrc.
  as_user bash -c 'zsh -f <(curl -s https://raw.githubusercontent.com/zap-zsh/zap/master/install.zsh) --keep'
  ok "zap installed"
}

ensure_zsh_login_shell() {
  local zsh_path current
  zsh_path="$(command -v zsh || true)"
  [ -n "$zsh_path" ] || return 0
  current="$(getent passwd "$REAL_USER" | cut -d: -f7)"
  if [ "$current" != "$zsh_path" ]; then
    sudo chsh -s "$zsh_path" "$REAL_USER"
    ok "Login shell set to zsh (takes effect on next login)"
  fi
}

deploy_config_dirs() {
  [ -d "$REPO_CONFIG" ] || die "No config directory at $REPO_CONFIG"
  local item name target
  while IFS= read -r item; do
    [ -d "$item" ] || continue
    name="$(basename "$item")"
    is_skipped "$name" && continue
    target="$CONFIG_DIR/$name"
    link_path "$item" "$target"
    ok "linked ~/.config/$name"
  done < <(find "$REPO_CONFIG" -mindepth 1 -maxdepth 1 | sort)
}

deploy_binfiles() {
  local dir="$REPO_ROOT/binfiles"
  [ -d "$dir" ] || return 0
  local file name
  while IFS= read -r file; do
    name="$(basename "$file")"
    copy_path "$file" "$LOCAL_BIN/$name"
    chmod +x "$LOCAL_BIN/$name"
    ok "installed ~/.local/bin/$name"
  done < <(find "$dir" -maxdepth 1 -type f | sort)
}

deploy_desktop_entries() {
  local dir="$REPO_ROOT/applications"
  [ -d "$dir" ] || return 0
  local file name
  while IFS= read -r file; do
    name="$(basename "$file")"
    copy_path "$file" "$REAL_HOME/.local/share/applications/$name"
    ok "installed desktop entry $name"
  done < <(find "$dir" -maxdepth 1 -type f -name '*.desktop' | sort)
}

deploy_systemd_units() {
  local dir="$REPO_CONFIG/systemd/user"
  [ -d "$dir" ] || return 0
  local file name
  while IFS= read -r file; do
    name="$(basename "$file")"
    link_path "$file" "$CONFIG_DIR/systemd/user/$name"
    ok "linked systemd user unit $name"
  done < <(find "$dir" -maxdepth 1 -type f | sort)
}

deploy_autostart() {
  local dir="$REPO_CONFIG/autostart"
  [ -d "$dir" ] || return 0
  local file name
  while IFS= read -r file; do
    name="$(basename "$file")"
    link_path "$file" "$CONFIG_DIR/autostart/$name"
    ok "linked autostart entry $name"
  done < <(find "$dir" -maxdepth 1 -type f | sort)
}

setup_mimetypes() {
  has_cmd xdg-mime || return 0
  as_user xdg-mime default org.gregorykoehler.ghostty.desktop inode/directory || true
  as_user xdg-mime default org.gnome.Evince.desktop application/pdf || true
  local type
  for type in image/png image/jpeg image/gif image/webp image/bmp image/tiff; do
    as_user xdg-mime default imv.desktop "$type" || true
  done
  for type in text/plain application/x-shellscript application/xml text/xml; do
    as_user xdg-mime default nvim.desktop "$type" || true
  done
  ok "MIME associations updated"
}

step "Configs"
ensure_user_dirs
setup_zdotdir
install_zap
ensure_zsh_login_shell
deploy_config_dirs
deploy_binfiles
deploy_desktop_entries
deploy_systemd_units
deploy_autostart
setup_mimetypes
as_user update-desktop-database "$REAL_HOME/.local/share/applications" >/dev/null 2>&1 || true
chown -R "$REAL_USER:$REAL_USER" "$CONFIG_DIR" "$LOCAL_BIN" 2>/dev/null || true
ok "Configs deployed"
