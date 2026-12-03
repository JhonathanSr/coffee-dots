###COFEE-DOTS ☕

Welcome to my personal Hyprland configuration. These dotfiles are meticulously crafted and performance-tuned for CachyOS, featuring a sophisticated dark aesthetic and a TUI-centric workflow.

This setup is a deeply refined evolution of the OmarArch base, re-engineered to meet my specific needs as a developer and optimized for my hardware.


##System Specs

Optimized for the following hardware:

    OS: CachyOS

    CPU: Ryzen 5 5600X

    GPU: AMD Radeon RX 6600 XT

    WM: Hyprland

Credits & License

This project is based on the OmarArch dotfiles. I want to thank the original author for the solid foundation.

Licensed under GNU GPLv3. Feel free to explore, fork, and improve—as long as it stays open.

Note: The original base was licensed under MIT; all subsequent modifications and refinements for CachyOS are distributed under GPLv3.

    "Best served with a Ryzen 5600X and a fresh cup of Colombian coffee."

## Workstation bootstrap

`install.sh` deploys the full personal workstation on CachyOS + Omarchy. It
resolves the repository root from its own location, so it works from any clone
path.

```bash
bash install.sh                     # full run
bash install.sh --skip-upgrade      # do not run pacman -Syu
bash install.sh --only configs      # only deploy configs
bash install.sh --only packages,configs
```

Modules:

- `00-preflight` — Arch/Omarchy detection, base directories.
- `10-packages` — pacman and AUR (native apps, no Flatpak).
- `20-configs` — symlink `config/` into `~/.config`, install `binfiles/`,
  desktop entries, systemd user units and autostart entries, with backups.
- `30-ai` — mise runtimes, global npm, opencode/gga/herdr configs.
- `40-services` — `pipewire-watchdog` user timer.
- `50-omarchy` — Omarchy detection and theme assets.
- `90-verify` — post-install report.

Secrets are not committed. `config/opencode/.env.example` documents the
required variables (`ATLASSIAN_API_TOKEN`, `OBSIDIAN_API_TOKEN`).

See `docs/install-matrix.md` for the full source/check matrix
(pacman, AUR, Flatpak, mise, npm, binfile, config, services, manual).

