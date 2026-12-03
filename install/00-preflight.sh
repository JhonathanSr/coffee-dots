#!/usr/bin/env bash
# Preflight checks and base directories.

set -euo pipefail
# shellcheck source=install/lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

step "Preflight"

is_arch || die "This bootstrap targets Arch-based systems (CachyOS). pacman not found."

for cmd in sudo git curl; do
  require_cmd "$cmd"
done

if [ "$(id -u)" -eq 0 ]; then
  warn "Running as root. Files will still be owned by $REAL_USER."
fi

ensure_user_dirs
mkdir -p "$REAL_HOME/Work/Repositorios"
# ~/Work can be a symlink to another mount; do not recurse into it.
chown "$REAL_USER:$REAL_USER" "$REAL_HOME/Work" 2>/dev/null || true

ok "Arch-based system detected"
ok "User: $REAL_USER ($REAL_HOME)"
if is_omarchy; then
  ok "Omarchy detected"
else
  warn "Omarchy not detected; desktop integration will be skipped"
fi
