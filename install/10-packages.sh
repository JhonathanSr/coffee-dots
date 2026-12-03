#!/usr/bin/env bash
# Package installation: official repos, AUR, Flatpak.
# Runtimes (mise/npm) are installed later, after configs are deployed.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

OFFICIAL_PACKAGES=(
  base-devel git curl wget jq unzip zip rsync
  zsh neovim alacritty zellij
  fastfetch btop eza bat fzf ripgrep fd zoxide yazi imv evince
  wl-clipboard xdg-user-dirs
  python cmake gcc make pkgconf
  libreoffice-fresh hunspell-en_us hyphen-en mythes-en poppler-data
  pipewire pipewire-pulse wireplumber pavucontrol
  networkmanager bluez bluez-utils
  flatpak ufw
  github-cli lazygit
  noto-fonts noto-fonts-emoji
)

AUR_PACKAGES=(
  ttf-opensans
)

FLATPAK_APPS=(
  app.zen_browser.zen
  com.bitwarden.desktop
  com.getpostman.Postman
  com.github.IsmaelMartinez.teams_for_linux
  com.jetbrains.IntelliJ-IDEA-Community
  com.spotify.Client
  com.visualstudio.code
  io.dbeaver.DBeaverCommunity
  md.obsidian.Obsidian
  org.chromium.Chromium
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
  # ttf-jetbrains-mono-nerd package on top can conflict, so only add it when
  # no Nerd Font variant is present.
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

install_flatpaks() {
  sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
  sudo flatpak install -y flathub "${FLATPAK_APPS[@]}"
  ok "Flatpak apps installed"
}

step "Packages"
install_official
install_aur
install_flatpaks
