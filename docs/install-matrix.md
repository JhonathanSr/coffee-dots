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

What the bootstrap installs, with which source, and whether it is included.

Legend: ✅ installed by the bootstrap · ⚠️ conditional/manual follow-up · ❌ not included · ⏭️ intentionally skipped.

## Summary by source

| Source | Items | In bootstrap? | Module |
|---|---|---|---|
| pacman (official) | 51 packages | ✅ | `10-packages` |
| AUR | 1 package | ✅ | `10-packages` |
| Flatpak | 10 apps | ✅ | `10-packages` |
| mise | 8 tools/versions | ✅ | `30-ai` |
| npm global | 1 package | ✅ | `30-ai` |
| Local binfile | 6 scripts | ✅ | `20-configs` |
| Config symlinks | 9 directories | ✅ | `20-configs` |
| opencode files | 9 entries | ✅ | `30-ai` |
| systemd / autostart | 3 files | ✅ | `20-configs` / `40-services` |
| Manual / external | 18+ items | ❌ | — |

---

## 1. pacman (official) — `install/10-packages.sh`

| Group | Packages | In bootstrap? |
|---|---|---|
| Core tooling | `base-devel git curl wget jq unzip zip rsync` | ✅ |
| Shell / editor / terminals | `zsh neovim alacritty ghostty zellij` | ✅ |
| CLI / TUI | `fastfetch btop eza bat fzf ripgrep fd zoxide yazi imv evince` | ✅ |
| Clipboard / XDG | `wl-clipboard xdg-user-dirs` | ✅ |
| Build / dev | `python cmake gcc make pkgconf` | ✅ |
| Office / docs | `libreoffice-fresh hunspell-en_us hyphen-en mythes-en poppler-data` | ✅ |
| Audio | `pipewire pipewire-pulse wireplumber pavucontrol` | ✅ |
| Network / Bluetooth | `networkmanager bluez bluez-utils` | ✅ |
| Flatpak / firewall | `flatpak ufw` | ✅ |
| Git / TUI | `github-cli lazygit` | ✅ |
| Runtime manager | `mise` | ✅ |
| Fonts | `ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji` | ✅ |

## 2. AUR — `install/10-packages.sh`

| Package | Purpose | In bootstrap? |
|---|---|---|
| `ttf-opensans` | Open Sans UI font | ✅ |

## 3. Flatpak — `install/10-packages.sh`

| App ID | Name | In bootstrap? |
|---|---|---|
| `app.zen_browser.zen` | Zen | ✅ |
| `com.bitwarden.desktop` | Bitwarden | ✅ |
| `com.getpostman.Postman` | Postman | ✅ |
| `com.github.IsmaelMartinez.teams_for_linux` | Teams for Linux | ✅ |
| `com.jetbrains.IntelliJ-IDEA-Community` | IntelliJ IDEA OSS | ✅ |
| `com.spotify.Client` | Spotify | ✅ |
| `com.visualstudio.code` | VS Code | ✅ |
| `io.dbeaver.DBeaverCommunity` | DBeaver | ✅ |
| `md.obsidian.Obsidian` | Obsidian | ✅ |
| `org.chromium.Chromium` | Chromium | ✅ |
| `dev.edfloreshz.CosmicTweaks` | COSMIC Tweaks | ❌ COSMIC-only |
| `dev.edfloreshz.Calculator` | COSMIC Calculator | ❌ COSMIC-only |
| `io.github.cosmic_utils.camera` | COSMIC Camera | ❌ COSMIC-only |

## 4. mise — `install/30-ai.sh`

| Tool | Version | In bootstrap? |
|---|---|---|
| `fd` | 10.5.2 | ✅ |
| `go` | latest | ✅ |
| `java` | 21 | ✅ |
| `java` | 17 (extra) | ✅ |
| `java` | 25 (extra, required by jdtls wrapper) | ✅ |
| `node` | latest | ✅ |
| `python` | 3.11 | ✅ |
| `ripgrep` | 16.0.0 | ✅ |

## 5. npm global — `install/30-ai.sh`

| Package | Purpose | In bootstrap? |
|---|---|---|
| `@colbymchenry/codegraph` | CodeGraph MCP/index | ✅ |

## 6. Local binaries — `install/20-configs.sh` + `install/40-services.sh`

| Binary | Source | In bootstrap? |
|---|---|---|
| `gga` | `binfiles/gga` | ✅ |
| `gga` libraries | `config/gga/lib` | ✅ |
| `pipewire-watchdog` | `binfiles/pipewire-watchdog` | ✅ |
| `omarchy-games-retro-cores` | `binfiles/` | ✅ |
| `omarchy-games-retro-install` | `binfiles/` | ✅ |
| `omarchy-install-docker-dbs` | `binfiles/` | ✅ |
| `omarchy-install-vscode` | `binfiles/` | ✅ |
| `opencode` | external binary | ❌ install manually |
| `engram` | external binary | ❌ install manually |
| `herdr` | external binary | ❌ install manually |

## 7. Config directories (symlinked) — `install/20-configs.sh`

| Config | Target | In bootstrap? |
|---|---|---|
| `config/alacritty` | `~/.config/alacritty` | ✅ |
| `config/btop` | `~/.config/btop` | ✅ |
| `config/fastfetch` | `~/.config/fastfetch` | ✅ |
| `config/gga` | `~/.config/gga` | ✅ |
| `config/imv` | `~/.config/imv` | ✅ |
| `config/mise` | `~/.config/mise` | ✅ |
| `config/nvim` | `~/.config/nvim` | ✅ |
| `config/zellij` | `~/.config/zellij` | ✅ |
| `config/zsh` | `~/.config/zsh` (`ZDOTDIR`) | ✅ |
| `config/hypr` | `~/.config/hypr` | ⏭️ skipped — Omarchy owns it |
| `config/rofi` | `~/.config/rofi` | ⏭️ skipped — Omarchy owns it |
| `config/ghostty` | `~/.config/ghostty` | ⏭️ skipped — Omarchy owns it |
| `config/hypr/backgrounds` | `~/.config/omarchy/backgrounds` | ✅ wallpapers copied |
| `theme/` | `~/.config/omarchy/themes` | ⏭️ omitted — Omarchy owns themes |

## 8. opencode files — `install/30-ai.sh`

| File / directory | In bootstrap? |
|---|---|
| `opencode.json` (normalized to `mcp.servers`) | ✅ |
| `AGENTS.md` | ✅ |
| `tui.jsonc` | ✅ |
| `cli.json` | ✅ |
| `.gentle-ai-default-agent.json` | ✅ |
| `skills/` | ✅ |
| `commands/` | ✅ |
| `plugins/` | ✅ |
| `bin/engram-obsidian-export` | ✅ |
| `.env.example` | ✅ copied |
| `.env` | ❌ create manually |
| `service.json`, `.jira-token`, `*.bak`, logs | ❌ never versioned |

MCP servers configured: `context7`, `engram`, `jira`, `obsidian`, `codegraph` ✅. Jira and Obsidian credentials are env-only.

## 9. Services and autostart — `install/20-configs.sh` + `install/40-services.sh`

| Unit / entry | In bootstrap? |
|---|---|
| `pipewire-watchdog.service` | ✅ linked |
| `pipewire-watchdog.timer` | ✅ enabled |
| Teams for Linux autostart | ✅ linked |

## 10. Not included / manual

| Item | Why | Action |
|---|---|---|
| `opencode` binary | Not versioned | Install from opencode.ai |
| `engram` binary | Not versioned | Install manually |
| `herdr` binary | Not versioned | Install manually |
| `ATLASSIAN_API_TOKEN` | Secret | Export env var |
| `OBSIDIAN_API_TOKEN` | Secret | Export env var |
| SSH / GPG keys | Secret | Copy from backup |
| VS Code extensions | App state | `code --list-extensions` then install |
| IntelliJ plugins/settings | App state | Export/import |
| Browser profiles (Zen/Chromium) | App state | Sync or copy |
| Obsidian vault | Data | Copy `~/Datos/Obsidian` |
| Postman collections | App state | Export/import |
| Bitwarden vault | Secret | Log in |
| NVIDIA drivers | Hardware-specific | CachyOS/Omarchy installer |
| Docker | Not in package list | Install manually if used |
| `localsend`, `steam`, `spotify-launcher`, `pritunl-client-bin` | Old list, not ported | Install manually if needed |
| COSMIC Apps (Tweaks/Calculator/Camera) | COSMIC-only | ❌ |
| Theme (Kanagawa/retro-82) | User decision | ⏭️ Omarchy themes |
| Keybinds / fonts | Omarchy-owned | Manual |
| Google Chrome for Testing | Test dependency | Install/refresh if Angular tests need it |
| `~/Work/Repositorios` | Repos | Clone from remotes |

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
