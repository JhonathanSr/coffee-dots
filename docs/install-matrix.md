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

- `[x]` = hoy entra en el script. Desmárcalo para sacarlo.
- `[ ]` = hoy no entra. Márcalo para agregarlo.

Cada línea indica la fuente (`pacman`, `AUR`, `Flatpak`, `mise`, `npm`, `binfile`, `symlink`, `systemd`, `manual`) y el módulo que lo maneja.

---

## 1. pacman (official) — `10-packages`

### Core
- [x] `base-devel` — build toolchain — pacman
- [x] `git` — VCS — pacman
- [x] `curl` — HTTP client — pacman
- [x] `wget` — HTTP downloader — pacman
- [x] `jq` — JSON processor — pacman
- [x] `unzip` — zip extractor — pacman
- [x] `zip` — zip creator — pacman
- [x] `rsync` — file sync — pacman

### Shell / editor / terminals
- [x] `zsh` — shell — pacman
- [x] `neovim` — editor — pacman
- [x] `alacritty` — terminal — pacman
- [x] `ghostty` — terminal — pacman
- [x] `zellij` — terminal multiplexer — pacman

### CLI / TUI
- [x] `fastfetch` — system info — pacman
- [x] `btop` — resource monitor — pacman
- [x] `eza` — `ls` replacement — pacman
- [x] `bat` — `cat` replacement — pacman
- [x] `fzf` — fuzzy finder — pacman
- [x] `ripgrep` — `grep` — pacman
- [x] `fd` — `find` — pacman
- [x] `zoxide` — `cd` — pacman
- [x] `yazi` — file manager — pacman
- [x] `imv` — image viewer — pacman
- [x] `evince` — PDF viewer — pacman

### Clipboard / XDG
- [x] `wl-clipboard` — clipboard — pacman
- [x] `xdg-user-dirs` — XDG directories — pacman

### Build / dev
- [x] `python` — Python — pacman
- [x] `cmake` — build system — pacman
- [x] `gcc` — compiler — pacman
- [x] `make` — build tool — pacman
- [x] `pkgconf` — pkg-config — pacman

### Office / docs
- [x] `libreoffice-fresh` — office suite — pacman
- [x] `hunspell-en_us` — spellcheck — pacman
- [x] `hyphen-en` — hyphenation — pacman
- [x] `mythes-en` — thesaurus — pacman
- [x] `poppler-data` — PDF data — pacman

### Audio
- [x] `pipewire` — audio server — pacman
- [x] `pipewire-pulse` — PulseAudio compatibility — pacman
- [x] `wireplumber` — session manager — pacman
- [x] `pavucontrol` — audio GUI — pacman

### Network / Bluetooth
- [x] `networkmanager` — networking — pacman
- [x] `bluez` — Bluetooth — pacman
- [x] `bluez-utils` — Bluetooth tools — pacman

### Flatpak / firewall
- [x] `flatpak` — Flatpak — pacman
- [x] `ufw` — firewall — pacman

### Git / TUI
- [x] `github-cli` — `gh` — pacman
- [x] `lazygit` — Git TUI — pacman

### Runtime manager
- [x] `mise` — runtime manager — pacman

### Fonts
- [x] `ttf-jetbrains-mono-nerd` — terminal font — pacman
- [x] `noto-fonts` — fonts — pacman
- [x] `noto-fonts-emoji` — emoji — pacman

---

## 2. AUR — `10-packages`

- [x] `ttf-opensans` — Open Sans UI font — AUR

---

## 3. Flatpak — `10-packages`

- [x] `app.zen_browser.zen` — Zen — Flatpak
- [x] `com.bitwarden.desktop` — Bitwarden — Flatpak
- [x] `com.getpostman.Postman` — Postman — Flatpak
- [x] `com.github.IsmaelMartinez.teams_for_linux` — Teams for Linux — Flatpak
- [x] `com.jetbrains.IntelliJ-IDEA-Community` — IntelliJ IDEA OSS — Flatpak
- [x] `com.spotify.Client` — Spotify — Flatpak
- [x] `com.visualstudio.code` — VS Code — Flatpak
- [x] `io.dbeaver.DBeaverCommunity` — DBeaver — Flatpak
- [x] `md.obsidian.Obsidian` — Obsidian — Flatpak
- [x] `org.chromium.Chromium` — Chromium — Flatpak
- [ ] `dev.edfloreshz.CosmicTweaks` — COSMIC-only — Flatpak
- [ ] `dev.edfloreshz.Calculator` — COSMIC-only — Flatpak
- [ ] `io.github.cosmic_utils.camera` — COSMIC-only — Flatpak

---

## 4. mise — `30-ai`

- [x] `fd@10.5.2` — find — mise
- [x] `go@latest` — Go — mise
- [x] `java@21` — JDK 21 — mise
- [x] `java@17` — JDK 17 — mise
- [x] `java@25` — JDK 25 (jdtls wrapper) — mise
- [x] `node@latest` — Node.js — mise
- [x] `python@3.11` — Python — mise
- [x] `ripgrep@16.0.0` — grep — mise

---

## 5. npm global — `30-ai`

- [x] `@colbymchenry/codegraph` — CodeGraph MCP/index — npm

---

## 6. Local binaries — `20-configs` / `40-services`

- [x] `gga` — code review CLI — binfile
- [x] `gga` libraries — providers/cache/pr_mode — binfile (`config/gga/lib`)
- [x] `pipewire-watchdog` — audio watchdog — binfile
- [x] `omarchy-games-retro-cores` — Omarchy helper — binfile
- [x] `omarchy-games-retro-install` — Omarchy helper — binfile
- [x] `omarchy-install-docker-dbs` — Omarchy helper — binfile
- [x] `omarchy-install-vscode` — Omarchy helper — binfile
- [ ] `opencode` — AI CLI — manual binary
- [ ] `engram` — memory MCP — manual binary
- [ ] `herdr` — terminal/agent tool — manual binary

---

## 7. Configs (symlink) — `20-configs`

- [x] `config/alacritty` → `~/.config/alacritty` — symlink
- [x] `config/btop` → `~/.config/btop` — symlink
- [x] `config/fastfetch` → `~/.config/fastfetch` — symlink
- [x] `config/gga` → `~/.config/gga` — symlink
- [x] `config/imv` → `~/.config/imv` — symlink
- [x] `config/mise` → `~/.config/mise` — symlink
- [x] `config/nvim` → `~/.config/nvim` — symlink
- [x] `config/zellij` → `~/.config/zellij` — symlink
- [x] `config/zsh` → `~/.config/zsh` (`ZDOTDIR`) — symlink
- [ ] `config/hypr` → `~/.config/hypr` — skipped, Omarchy owns it
- [ ] `config/rofi` → `~/.config/rofi` — skipped, Omarchy owns it
- [ ] `config/ghostty` → `~/.config/ghostty` — skipped, Omarchy owns it
- [x] `config/hypr/backgrounds` → `~/.config/omarchy/backgrounds` — copy
- [ ] `theme/` → `~/.config/omarchy/themes` — omitted, Omarchy owns themes

---

## 8. opencode files — `30-ai`

- [x] `opencode.json` — normalized to `mcp.servers` — symlink
- [x] `AGENTS.md` — agent rules — symlink
- [x] `tui.jsonc` — TUI config — symlink
- [x] `cli.json` — CLI config — symlink
- [x] `.gentle-ai-default-agent.json` — default agent — symlink
- [x] `skills/` — 9 skills — symlink
- [x] `commands/` — 3 commands — symlink
- [x] `plugins/` — 6 plugins — symlink
- [x] `bin/engram-obsidian-export` — export script — symlink
- [x] `.env.example` — secrets template — copy
- [ ] `.env` — real tokens — manual
- [ ] `service.json`, `.jira-token`, `*.bak`, logs — runtime — never versioned

---

## 9. Services / autostart — `20-configs` / `40-services`

- [x] `pipewire-watchdog.service` — systemd user unit — link
- [x] `pipewire-watchdog.timer` — every 60 s — enable
- [x] Teams for Linux autostart — `.desktop` — link

---

## 10. Manual / not included

- [ ] `opencode` binary — install from opencode.ai
- [ ] `engram` binary — install manually
- [ ] `herdr` binary — install manually
- [ ] `ATLASSIAN_API_TOKEN` — Jira secret — env
- [ ] `OBSIDIAN_API_TOKEN` — Obsidian secret — env
- [ ] SSH / GPG keys — secrets — copy
- [ ] VS Code extensions — app state — reinstall
- [ ] IntelliJ plugins/settings — app state — export/import
- [ ] Browser profiles (Zen/Chromium) — app state — sync/copy
- [ ] Obsidian vault — data — copy `~/Datos/Obsidian`
- [ ] Postman collections — app state — export/import
- [ ] Bitwarden vault — secret — login
- [ ] NVIDIA drivers — hardware — CachyOS/Omarchy installer
- [ ] Docker — not in package list — install if used
- [ ] `localsend`, `steam`, `spotify-launcher`, `pritunl-client-bin` — old list — manual
- [ ] Google Chrome for Testing — test dependency — install if Angular tests need it
- [ ] `~/Work/Repositorios` — repos — clone from remotes
- [ ] Theme (Kanagawa/retro-82) — omitted — Omarchy themes
- [ ] Keybinds / fonts — Omarchy-owned — manual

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
| `10-packages` | pacman, AUR, Flatpak | ✅ |
| `20-configs` | symlinks, binfiles, desktop entries, systemd, autostart | ✅ |
| `30-ai` | mise, npm, opencode/gga/herdr configs | ✅ |
| `40-services` | pipewire-watchdog timer | ✅ |
| `50-omarchy` | Omarchy detection, wallpapers only (no theme) | ✅ |
| `90-verify` | post-install report | ✅ |

## Known gaps

- `opencode`, `engram`, `herdr` binaries are not in the repo; the script warns and continues.
- Jira/Obsidian tokens must be exported; `opencode.json` uses `{env:...}`.
- Theme is intentionally omitted: Omarchy manages its own themes.
- The installer has not been run end-to-end on a real CachyOS machine yet.
