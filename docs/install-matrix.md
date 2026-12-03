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

Cada línea indica la fuente (`pacman`, `AUR`, `mise`, `npm`, `binfile`, `symlink`, `systemd`, `manual`) y el módulo que lo maneja.

**Sin Flatpak.** Las apps van nativas por pacman o AUR/yay.

---

## Flujo objetivo

1. Instalar **CachyOS mínimo** (BTRFS + Snapper, sin escritorio).
2. Ejecutar **`omarchy-on-cachyos`** → Omarchy instala Hyprland, Waybar/Quickshell, terminales, Neovim, `herdr`, `mise-bin`, Node, Docker, UFW, LibreOffice, **Obsidian**, **Google Chrome**, Noto, JetBrainsMono NF básica, `yay`, temas y keybinds.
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
- [ ] `obsidian` — Omarchy (paquete pacman; no Flatpak)
- [ ] `localsend`, `google-chrome` — Omarchy
- [ ] `noto-fonts`, `noto-fonts-cjk-vf`, `noto-fonts-emoji` — Omarchy
- [ ] `ttf-jetbrains-mono-nerd-basic` — Omarchy
- [ ] `ufw` — Omarchy

### Configs owned by Omarchy (no se pisan)
- [ ] `~/.config/hypr`, `~/.config/alacritty`, `~/.config/btop`, `~/.config/ghostty` — Omarchy
- [ ] `~/.config/git`, `~/.config/herdr`, `~/.config/lazygit` — Omarchy
- [ ] `~/.config/starship.toml`, `~/.config/tmux`, `~/.config/wireplumber`, `~/.config/xdg-desktop-portal` — Omarchy
- [ ] `~/.config/autostart` — Omarchy (Coffee-Dots solo agrega Teams)
- [ ] `~/.config/opencode` — Omarchy trae un default; Coffee-Dots lo reemplaza con backup

---

## 2. Coffee-Dots — capa personal

### Extras: utilidades
- [x] `zsh` — shell — pacman
- [x] `alacritty` — terminal (se conserva el config de Omarchy) — pacman
- [x] `github-cli` — `gh` — pacman

### Extras: lenguajes y runtimes
- [x] `mise` tools — **Java 17/21/25, Node, Python 3.11, Go, fd, ripgrep** — mise
- [ ] `python` del sistema — no se instala; mise Python 3.11 cubre desarrollo
- [ ] `nodejs` del sistema — Omarchy ya lo trae
- [ ] otros lenguajes (Ruby, .NET, Rust, etc.) — no se instalan

### Extras: apps nativas (pacman)
- [x] `chromium` — navegador — pacman
- [x] `dbeaver` — DB client — pacman
- [x] `intellij-idea-oss` — IDE Java — pacman
- [x] `spotify-launcher` — Spotify — pacman

### Extras: apps AUR (yay)
- [x] `zen-browser-bin` — Zen — AUR
- [x] `bitwarden-bin` — Bitwarden — AUR
- [x] `postman-bin` — Postman — AUR
- [x] `teams-for-linux-bin` — Teams — AUR
- [x] `visual-studio-code-bin` — VS Code — AUR

### Extras: fuentes
- [x] `ttf-opensans` — fuente UI — pacman
- [x] `ttf-jetbrains-mono-nerd` — solo si no hay Nerd Font — pacman

### Extras: npm
- [x] `@colbymchenry/codegraph` — CodeGraph MCP/index — npm

### Extras: binarios
- [x] `gga` + `config/gga/lib` — code review CLI — binfile
- [x] `pipewire-watchdog` — audio watchdog — binfile
- [x] `omarchy-games-retro-cores`, `omarchy-games-retro-install`, `omarchy-install-docker-dbs`, `omarchy-install-vscode` — helpers — binfile
- [ ] `opencode` — binario externo — manual
- [ ] `engram` — binario externo — manual
- [ ] `herdr` — Omarchy ya lo instala

### Extras: configs personales
- [x] `config/zsh` → `~/.config/zsh` (`ZDOTDIR`) — symlink
- [x] `config/nvim` → `~/.config/nvim` — symlink (reemplaza el config de `omarchy-nvim`)
- [x] `config/mise` → `~/.config/mise` — symlink (user-level; se mergea con `/etc/mise/conf.d`)
- [x] `config/fastfetch` → `~/.config/fastfetch` — symlink
- [x] `config/zellij` → `~/.config/zellij` — symlink *(opcional: no se instala zellij)*
- [x] `config/imv` → `~/.config/imv` — symlink *(opcional: no se instala imv)*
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
- [ ] Flatpak — **no se usa**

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
| `10-packages` | pacman/AUR native apps (Omarchy ya instalado = no-op) | ✅ |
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
- No Flatpak: every app is pacman or AUR.
- The installer has not been run end-to-end on a real CachyOS + Omarchy machine yet.
