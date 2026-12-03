# config/

Deployment rules used by `install/20-configs.sh`:

- Every top-level directory here is symlinked into `~/.config/<name>`.
- `systemd/` and `autostart/` are linked file by file, never as a whole
  directory.
- `hypr/`, `rofi/` and `ghostty/` are skipped: Omarchy owns the compositor,
  launcher and terminal configuration. Their wallpapers are copied by
  `install/50-omarchy.sh`.
- `opencode/` and `herdr/` are handled by `install/30-ai.sh` because their live
  directories contain runtime state (sessions, sockets, logs) that must not be
  versioned.
- `zsh/` is the `ZDOTDIR` target: `~/.zshenv` exports
  `ZDOTDIR="$HOME/.config/zsh"`, so `.zshrc`, history and cache live there.
  History and cache files are git-ignored.
