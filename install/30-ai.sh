#!/usr/bin/env bash
# Runtimes and AI tooling: mise, global npm, opencode, gga, herdr.
# Config files are deployed only when they exist in the repo, so this module is
# safe to run before the AI configs are ported.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

install_mise_tools() {
  if ! has_cmd mise; then
    warn "mise not found; skipping runtime installation"
    return 0
  fi
  if [ -f "$CONFIG_DIR/mise/config.toml" ]; then
    as_user zsh -lc 'mise install' || warn "mise install reported errors"
    # Neovim's Java config registers JDK 17/21/25 and runs jdtls with 25.
    as_user zsh -lc 'mise install java@17 java@25' || warn "mise JDK 17/25 install reported errors"
    ok "mise tools installed"
  else
    warn "No ~/.config/mise/config.toml; skipping mise install"
  fi
}

install_global_node_tools() {
  if ! as_user zsh -lc 'command -v npm >/dev/null 2>&1'; then
    warn "npm not available; skipping global Node packages"
    return 0
  fi
  as_user zsh -lc 'npm i -g @colbymchenry/codegraph' || warn "global npm install reported errors"
  ok "Global Node packages installed"
}

deploy_opencode() {
  local src="$REPO_ROOT/config/opencode"
  [ -d "$src" ] || { warn "No config/opencode yet; skipping"; return 0; }
  local target="$CONFIG_DIR/opencode"
  mkdir -p "$target"
  local name
  for name in opencode.json AGENTS.md tui.jsonc cli.json .gentle-ai-default-agent.json skills commands plugins bin; do
    [ -e "$src/$name" ] || continue
    link_path "$src/$name" "$target/$name"
    ok "linked opencode/$name"
  done
  [ -f "$src/.env.example" ] && copy_path "$src/.env.example" "$target/.env.example"
  if ! has_cmd opencode; then
    warn "opencode not installed; install it from https://opencode.ai/docs/"
  fi
}

deploy_gga() {
  local src="$REPO_ROOT/config/gga"
  [ -d "$src" ] || return 0
  link_path "$src" "$CONFIG_DIR/gga"
  if [ -d "$src/lib" ]; then
    mkdir -p "$REAL_HOME/.local/share/gga"
    link_path "$src/lib" "$REAL_HOME/.local/share/gga/lib"
    ok "linked gga libraries"
  fi
  ok "linked gga config"
  has_cmd gga || warn "gga binary not found in PATH"
}

deploy_herdr() {
  local src="$REPO_ROOT/config/herdr/config.toml"
  [ -f "$src" ] || return 0
  link_path "$src" "$CONFIG_DIR/herdr/config.toml"
  ok "linked herdr config"
  has_cmd herdr || warn "herdr binary not found in PATH"
}

check_ai_binaries() {
  local bin
  for bin in engram herdr gga; do
    if has_cmd "$bin"; then
      ok "$bin available"
    else
      warn "$bin not found; add it to binfiles/ or install it manually"
    fi
  done
}

step "AI tooling"
install_mise_tools
install_global_node_tools
deploy_opencode
deploy_gga
deploy_herdr
check_ai_binaries
