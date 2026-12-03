---
title: Coffee-Dots Bootstrap - Installation Matrix
tags:
  - cachyos
  - omarchy
  - coffee-dots
  - bootstrap
  - install
created: 2026-12-03
repo: JhonathanSr/coffee-dots
branch: feat/workstation-bootstrap
---

# Coffee-Dots Bootstrap — Installation Matrix

**El check es tuyo.** Marca o desmarca cada ítem para decirme qué entra y qué no.

- `[x]` = Coffee-Dots lo instala o despliega.
- `[ ]` = Coffee-Dots **no** lo hace: lo trae Omarchy o es manual. Márcalo si quieres que Coffee-Dots lo fuerce.

Cada línea indica la fuente (`pacman`, `AUR`, `Flatpak`, `mise`, `npm`, `binfile`, `symlink`, `systemd`, `manual`) y el módulo que lo maneja.

---

## Flujo objetivo

1. Instalar **CachyOS mínimo** (BTRFS + Snapper, sin escritorio).
2. Ejecutar **`omarchy-on-cachyos`** → Omarchy instala Hyprland, Waybar/Quickshell, terminales, Neovim, `herdr`, `mise-bin`, Node, Docker, UFW, LibreOffice, Noto, JetBrainsMono NF básica, `yay`, temas y keybinds.
3. Ejecutar **Coffee-Dots** → solo la capa personal que Omarchy no trae.

---

## 1. Omarchy ya lo instala — Coffee-Dots no lo reinstala

### Desktop / Hyprland
- [ ] `hyprland`, `hyprland-guiutils`, `hyprpicker`, `hyprsunset`, `hyprland-preview-share-picker`, `grim`, `slurp`, `quickshell`, `uwsm` — Omarchy
- [ ] `wl-clipboard`, `xdg-desktop-portal-hyprland`, `xdg-user-dirs` — Omarchy
- [ ] `omarchy-*` (launcher, status, themes, screensaver) — Omarchy

### Editor / terminal / CLI
- [ ] `nvim` + `omarchy-nvim` — Omarchy (Coffee-Dots reemplaza solo `~/.config/nvim`)
- [ ] `herdr` — Omarchy (Coffee-Dots no toca su config)
- [ ] `btop`, `fastfetch`, `eza`, `bat`, `fzf`, `ripgrep`, `fd`, `zoxide` — Omarchy
- [ ] `lazygit`, `tmux`, `starship`, `foot` — Omarchy

### Runtime / dev
- [ ] `mise-bin` — Omarchy (Coffee-Dots solo agrega `~/.config/mise/config.toml`)
- [ ] `nodejs` — Omarchy
- [ ] `base-devel`, `cmake`, `git`, `jq`, `unzip` — Omarchy
- [ ] `docker`, `docker-buildx`, `docker-compose` — Omarchy
- [ ] `yay` — Omarchy

### Apps / fonts / system
- [ ] `libreoffice-fresh` — Omarchy
- [ ] `obsidian` — Omarchy (paquete pacman; no Flatpak duplicado)
- [ ] `localsend`, `google-chrome` — Omarchy
- [ ] `noto-fonts`, `noto-fonts-cjk-vf`, `noto-fonts-emoji` — Omarchy
- [ ] `ttf-jetbrains-mono-nerd-basic` — Omarchy
- [ ] `ufw` — Omarchy

### Configs owned by Omarchy (no se pisan)
- [ ] `~/.config/hypr`, `~/.config/alacritty`, `~/.config/btop`, `~/.config/ghostty` — Omarchy
- [ ] `~/.config/git`, `~/.config/herdr`, `~/.config/lazygit` — Omarchy
- [ ] `~/.config/starship.toml`, `~/.config/tmux`, `~/.config/wireplumber`, `~/.config/xdg-desktop-portal` — Omarchy
- [ ] `~/.config/autostart` — Omarchy (Coffee-Dots solo agrega Teams)
- [ ] `~/.config/opencode` — Omarchy trae un default; Coffee-Dots lo reemplaza con backup si marcas el ítem de abajo

---

## 2. Coffee-Dots — capa personal

### pacman extras
- [x] `zsh` — shell — pacman
- [x] `alacritty` — terminal (se conserva el config de Omarchy) — pacman
- [x] `zellij` — multiplexor — pacman
- [x] `imv` — visor de imágenes — pacman
- [x] `evince` — visor PDF — pacman
- [x] `python` — Python — pacman
- [x] `pavucontrol` — audio GUI — pacman
- [x] `github-cli` — `gh` — pacman
- [x] `flatpak` — Flatpak — pacman
- [x] `zip`, `rsync`, `curl`, `wget` — utilidades — pacman
- [x] `hunspell-en_us`, `hyphen-en`, `mythes-en`, `poppler-data` — docs — pacman
- [x] `pipewire`, `pipewire-pulse` — audio (no-op si ya están) — pacman
- [x] `ttf-jetbrains-mono-nerd` — solo si no hay Nerd Font — pacman

### AUR
- [x] `ttf-opensans` — fuente UI — AUR

### Flatpak
- [x] `app.zen_browser.zen` — Zen — Flatpak
- [x] `com.bitwarden.desktop` — Bitwarden — Flatpak
- [x] `com.getpostman.Postman` — Postman — Flatpak
- [x] `com.github.IsmaelMartinez.teams_for_linux` — Teams — Flatpak
- [x] `com.jetbrains.IntelliJ-IDEA-Community` — IntelliJ IDEA OSS — Flatpak
- [x] `com.spotify.Client` — Spotify — Flatpak
- [x] `com.visualstudio.code` — VS Code — Flatpak
- [x] `io.dbeaver.DBeaverCommunity` — DBeaver — Flatpak
- [x] `org.chromium.Chromium` — Chromium — Flatpak
- [ ] `md.obsidian.Obsidian` — Omarchy ya instala `obsidian`; no duplicar
- [ ] `dev.edfloreshz.CosmicTweaks`, `dev.edfloreshz.Calculator`, `io.github.cosmic_utils.camera` — COSMIC-only

### mise personal (se suma a `/etc/mise/conf.d` de Omarchy)
- [x] `fd@10.5.2` — find — mise
- [x] `go@latest` — Go — mise
- [x] `java@21` — JDK 21 — mise
- [x] `java@17` — JDK 17 — mise
- [x] `java@25` — JDK 25 (jdtls wrapper) — mise
- [x] `node@latest` — Node.js — mise
- [x] `python@3.11` — Python — mise
- [x] `ripgrep@16.0.0` — grep — mise

### npm global
- [x] `@colbymchenry/codegraph` — CodeGraph MCP/index — npm

### Binarios locales
- [x] `gga` + `config/gga/lib` — code review CLI — binfile
- [x] `pipewire-watchdog` — audio watchdog — binfile
- [x] `omarchy-games-retro-cores`, `omarchy-games-retro-install`, `omarchy-install-docker-dbs`, `omarchy-install-vscode` — helpers — binfile
- [ ] `opencode` — binario externo — manual
- [ ] `engram` — binario externo — manual
- [ ] `herdr` — Omarchy ya lo instala

### Configs personales
- [x] `config/zsh` → `~/.config/zsh` (`ZDOTDIR`) — symlink
- [x] `config/nvim` → `~/.config/nvim` — symlink (reemplaza el config de `omarchy-nvim`)
- [x] `config/mise` → `~/.config/mise` — symlink (user-level; se mergea con `/etc/mise/conf.d`)
- [x] `config/fastfetch` → `~/.config/fastfetch` — symlink
- [x] `config/zellij` → `~/.config/zellij` — symlink
- [x] `config/imv` → `~/.config/imv` — symlink
- [x] `config/gga` → `~/.config/gga` — symlink
- [x] `config/opencode/opencode.json`, `AGENTS.md`, `tui.jsonc`, `cli.json`, `.gentle-ai-default-agent.json`, `skills/`, `commands/`, `plugins/`, `bin/` — symlink (reemplaza el config de Omarchy con backup)
- [x] `config/systemd/user/pipewire-watchdog.*` — file-by-file
- [x] `config/autostart/Teams` — file-by-file
- [x] wallpapers → `~/.config/omarchy/backgrounds` — copy
- [ ] `config/alacritty`, `config/btop`, `config/git`, `config/herdr`, `config/hypr`, `config/rofi`, `config/ghostty` — Omarchy owns
- [ ] `theme/` — Omarchy owns its themes

### Login shell
- [x] `chsh -s zsh` — Coffee-Dots pone zsh como shell de login (Omarchy-on-CachyOS conserva Fish por defecto) — `20-configs`
- [ ] mantener `fish` — marcar si prefieres el default de Omarchy-on-CachyOS

### Servicios
- [x] `pipewire-watchdog.service` — systemd user unit
- [x] `pipewire-watchdog.timer` — cada 60 s
- [x] Teams for Linux autostart — `.desktop`

---

## 3. Manual / no incluido

- [ ] `opencode` binary — instalar desde opencode.ai
- [ ] `engram` binary — instalar manualmente
- [ ] `ATLASSIAN_API_TOKEN` — secreto Jira — env
- [ ] `OBSIDIAN_API_TOKEN` — secreto Obsidian — env
- [ ] SSH / GPG keys — secretos — copiar
- [ ] VS Code extensions — reinstall
- [ ] IntelliJ plugins/settings — export/import
- [ ] Browser profiles (Zen/Chromium) — sync/copy
- [ ] Obsidian vault — copiar `~/Datos/Obsidian`
- [ ] Postman collections — export/import
- [ ] Bitwarden vault — login
- [ ] NVIDIA drivers — Omarchy-on-CachyOS los maneja (580xx)
- [ ] Docker — Omarchy lo instala
- [ ] `localsend`, `google-chrome` — Omarchy
- [ ] Google Chrome for Testing — dependencia de tests Angular — instalar si hace falta
- [ ] `~/Work/Repositorios` — repos — clonar
- [ ] Theme / keybinds / fonts — Omarchy

---

## Run order

```bash
bash install.sh                     # full
bash install.sh --skip-upgrade      # no pacman -Syu
bash install.sh --only configs      # only deploy configs
bash install.sh --only packages,configs
```

| Module | What it does | Check |
|---|---|---|
| `00-preflight` | Arch/Omarchy detection, directories | ✅ |
| `10-packages` | pacman/AUR/Flatpak (Omarchy ya instalado = no-op) | ✅ |
| `20-configs` | symlinks, binfiles, systemd, autostart, zsh login | ✅ |
| `30-ai` | mise, npm, opencode/gga/herdr | ✅ |
| `40-services` | pipewire-watchdog timer | ✅ |
| `50-omarchy` | Omarchy detection, wallpapers only (no theme) | ✅ |
| `90-verify` | post-install report | ✅ |

## Known gaps

- `opencode` and `engram` binaries are not in the repo; the script warns.
- `herdr` is provided by Omarchy; Coffee-Dots skips its config.
- Omarchy ships an `opencode.json`; Coffee-Dots overrides it and keeps a `.bak`.
- Omarchy owns `alacritty`, `btop`, `git`, `ghostty`, `herdr`, `hypr`, `rofi` configs; Coffee-Dots skips them.
- Theme is omitted: Omarchy manages its own themes.
- The installer has not been run end-to-end on a real CachyOS + Omarchy machine yet.
