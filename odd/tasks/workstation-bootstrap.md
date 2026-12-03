# Workstation bootstrap on CachyOS + Omarchy

Branch: `feat/workstation-bootstrap`
Delivery: work-unit commits on this branch; push/PR is a later human decision.
Test runner: `bash -n` for shell syntax, `shellcheck` when available, `bats` optional.

## Specs

- **S1** — The script must run from any clone path. No hardcoded `~/Projects/coffee-dots` or `~/coffee-dots` paths. It resolves the repository root from its own location.
- **S2** — One idempotent entrypoint installs the full personal setup on CachyOS + Omarchy: packages, configs, AI tooling, services, and desktop integration. Re-running it must not destroy existing files: every replaced file is backed up.
- **S3** — Package installation covers the audited stack with native packages only: pacman official packages, AUR packages (yay or paru), mise runtimes, global npm packages, and local binaries. Flatpak is not used.
- **S4** — Config deployment links the repository `config/` tree into `~/.config` and deploys home dotfiles. Directories that must not be replaced wholesale (`systemd`, `autostart`) are handled with per-file links or copies.
- **S5** — The current workstation configs are ported into the repo: Neovim (LazyVim, 80 plugins, Java/Python/TS/Angular/DAP), Alacritty, Fastfetch, gga, herdr, pipewire-watchdog and its systemd user units, and the Teams autostart entry. The zsh config is fixed (shebang, `~/.config/zsh`, stale paths, stale AMD env).
- **S6** — The script detects Omarchy and applies the personal desktop layer (Kanagawa theme, fonts, keybinds, terminal) through Omarchy tooling where possible. It must not blindly overwrite Omarchy's Hyprland/Waybar core.
- **S7** — Secrets are never committed: Jira and Obsidian tokens are referenced through environment variables (`{env:...}`), with a documented `.env.example`. Existing plaintext tokens are not copied.
- **S8** — Verification: a `verify` module checks packages, symlinks, Neovim health, MCP configuration, and services, and prints a report.
- **S9** — Omarchy layer separation: when Omarchy is present, Coffee-Dots must not reinstall Omarchy-provided packages (`pacman --needed`) and must not overwrite Omarchy-owned configs (`hypr`, `rofi`, `ghostty`, `alacritty`, `btop`, `git`, `herdr`, theme/keybinds). It installs only the personal layer.

## Tasks

- [x] **T1** — Branch, common library, dynamic entrypoint skeleton (S1, S2).
- [x] **T2** — Packages module: pacman, AUR, mise, npm, local binaries (S3).
- [x] **T3** — Configs module: idempotent link/copy with backup, special handling for `systemd`/`autostart` (S2, S4).
- [x] **T4** — Port Neovim config from the current workstation (S5).
- [x] **T5** — Port AI tooling: sanitized opencode config, gga, herdr, secrets template (S5, S7).
- [x] **T6** — Services: pipewire-watchdog, systemd user units, Teams autostart (S5).
- [x] **T7** — Omarchy integration: detection and wallpaper copy only. Theme is omitted by user decision: Omarchy manages its own themes. Keybinds/fonts remain manual.
- [x] **T8** — Verification module and README/docs (S8).
- [x] **T9** — Split into reviewable commits and record evidence.

## Log

- **L1** (user, verbatim): "no, vamos a montar en una nueva rama de coffee-dots un script que nos monte toda la config nuestra ademas de ir pasando los archivos de config necesarios"
- **L2** (evidence): current workstation audit and the Obsidian checklist `CachyOS-Omarchy-Migration-Checklist.md` are the source of the required app/config list.
- **L3** (implementation): dynamic entrypoint with modules `00-preflight`, `10-packages`, `20-configs`, `30-ai`, `40-services`, `50-omarchy`, `90-verify`; backups, symlink/copy helpers, special handling for `systemd`/`autostart`/`opencode`/`herdr`.
- **L4** (port): Neovim config replaced with the current LazyVim setup; opencode config copied with `{env:...}` secrets; gga, herdr, mise, Alacritty, pipewire-watchdog, systemd units and Teams autostart added; zsh fixed (shebang, paths, stale AMD env, `ZDOTDIR`).

- **L5** (evidence): commits `0d7ae21` (installer), `661dd39` (nvim), `8706f1f` (configs), `2df9282` (gga/packages), `f2122c6` (fixes), `299fc49` (Omarchy safety). `bash -n` passes on all shell files; `zsh -n config/zsh/.zshrc` passes; `opencode.json` is valid JSON with no plaintext tokens.
- **L6** (user, verbatim): "el tema se omite omarchy tiene sus propios temas, necesito una lista en obsidian que me muestre que se instala y conque se instala y un check de si entra o no"
- **L7** (deliverable): installation matrix created in Obsidian as `Coffee-Dots-Bootstrap-Install-Matrix.md` and mirrored in `docs/install-matrix.md`; theme is explicitly omitted because Omarchy owns its themes.
- **L8** (evidence): `omacom/omarchy` (branch `quattro`) installs Hyprland/Quickshell, `nvim` + `omarchy-nvim`, `herdr`, `mise-bin`, `nodejs`, Docker, UFW, LibreOffice, Noto fonts, JetBrainsMono NF basic, `yay`, and owns `config/{hypr,alacritty,btop,ghostty,git,herdr,opencode,starship.toml,tmux,wireplumber,xdg-desktop-portal}`. `mroboff/omarchy-on-cachyos` handles NVIDIA 580xx, uses `yay`, and keeps Fish as the default shell.
- **L9** (decision): Coffee-Dots becomes a thin personal overlay: `pacman --needed` no-ops on Omarchy packages; Omarchy-owned configs are skipped; `mise` and `herdr` come from Omarchy; Flatpak Obsidian is skipped because Omarchy installs `obsidian`; theme/keybinds are Omarchy's. Coffee-Dots intentionally sets zsh as the login shell and overrides `~/.config/opencode` with a backup.
- **L10** (user, verbatim): "las cosas de flatpack creo que todos estan en aur y yay ademas que los extras no son necesarios, no se que utilidades y lenguajes hay en los extras"
- **L11** (decision): Flatpak removed. Native apps: official `chromium`, `dbeaver`, `intellij-idea-oss`, `spotify-launcher`, `github-cli`, `alacritty`, `zsh`, `ttf-opensans`; AUR `zen-browser-bin`, `bitwarden-bin`, `postman-bin`, `teams-for-linux-bin`, `visual-studio-code-bin`. The rest of the previous pacman list was Omarchy-provided and was removed.
- **L12** (user, verbatim): "creo que no son necearios ya que omarchy trae ghostty y no se para que usariamos la cli"
- **L13** (decision): removed `alacritty` and `github-cli` from Coffee-Dots. The terminal is Omarchy's Ghostty; no `gh` usage. Remaining personal extras: `zsh`, fonts, native apps, mise tools, AI tooling and services.
- **L14** (user, verbatim): "creo que las letras y eso dejemoselo a omarchy"
- **L15** (decision): removed `ttf-opensans` and the conditional `ttf-jetbrains-mono-nerd` check. Omarchy owns fonts and UI typography.
- **L16** (user, verbatim): "listo con eso quedo contento omite la matriz de obsidian y quedemos con lo que tenemos hasta aca"
- **L17** (decision): installation matrix removed from the repo and Obsidian; branch frozen with the current scope.
