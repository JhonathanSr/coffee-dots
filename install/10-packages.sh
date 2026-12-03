#!/usr/bin/env bash
# Package installation: official repos and AUR.
# Omarchy already provides the desktop and most CLI tools. Entries that Omarchy
# installs are no-ops thanks to `--needed`; the lists below are only the
# personal layer that Coffee-Dots adds on top.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

# Personal tools and native apps. Omarchy already ships the desktop, Neovim,
# herdr, mise-bin, Node, Docker, LibreOffice, Noto, JetBrainsMono NF basic.
OFFICIAL_PACKAGES=(
  zsh
  alacritty
  github-cli
  intellij-idea-oss
  spotify-launcher
  dbeaver
  chromium
  ttf-opensans
)

# Apps that are only in the AUR.
AUR_PACKAGES=(
  zen-browser-bin
  bitwarden-bin
  postman-bin
  teams-for-linux-bin
  visual-studio-code-bin
)

install_official() {
  if [ "${COFFEE_SKIP_UPGRADE:-0}" = "1" ]; then
    warn "Skipping system upgrade (--skip-upgrade)"
    sudo pacman -S --needed --noconfirm "${OFFICIAL_PACKAGES[@]}"
  else
    sudo pacman -Syu --noconfirm
    sudo pacman -S --needed --noconfirm "${OFFICIAL_PACKAGES[@]}"
  fi
  # Omarchy installs ttf-jetbrains-mono-nerd-basic. Installing the full
  # package on top can conflict, so only add it when no Nerd Font is present.
  if ! fc-list 2>/dev/null | grep -qi 'JetBrainsMono Nerd'; then
    sudo pacman -S --needed --noconfirm ttf-jetbrains-mono-nerd
  fi
  ok "Official packages installed"
}

ensure_aur_helper() {
  if has_cmd paru || has_cmd yay; then
    return 0
  fi
  step "No AUR helper found; building paru-bin"
  local tmp
  tmp="$(mktemp -d)"
  chown "$REAL_USER:$REAL_USER" "$tmp"
  as_user bash -c "cd '$tmp' && git clone https://aur.archlinux.org/paru-bin.git && cd paru-bin && makepkg -si --noconfirm"
  rm -rf "$tmp"
  has_cmd paru || die "paru installation failed"
}

install_aur() {
  ensure_aur_helper
  local helper="paru"
  has_cmd paru || helper="yay"
  local pkg
  for pkg in "${AUR_PACKAGES[@]}"; do
    if as_user "$helper" -S --needed --noconfirm "$pkg"; then
      ok "AUR package installed: $pkg"
    else
      warn "AUR package failed: $pkg"
    fi
  done
}

step "Packages"
install_official
install_aur
