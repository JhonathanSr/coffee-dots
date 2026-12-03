#!/usr/bin/env bash
# Coffee-Dots workstation bootstrap
# Deploys the personal setup on CachyOS + Omarchy.
# Run from any clone path: bash install.sh
# Options:
#   --only <a,b,...>   Run only the named modules (without .sh)
#   --skip-upgrade     Do not run `pacman -Syu` in the packages module
#   --help             Show this help

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=install/lib/common.sh
source "$SCRIPT_DIR/install/lib/common.sh"

MODULES=(
  00-preflight
  10-packages
  20-configs
  30-ai
  40-services
  50-omarchy
  90-verify
)

ONLY=""
SKIP_UPGRADE="0"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --only)
      [ "$#" -ge 2 ] || die "--only requires a value"
      ONLY="$2"
      shift 2
      ;;
    --skip-upgrade)
      SKIP_UPGRADE="1"
      shift
      ;;
    --help|-h)
      cat <<'EOF'
Coffee-Dots workstation bootstrap

Usage:
  bash install.sh [options]

Options:
  --only <a,b,...>   Run only the named modules (without .sh)
  --skip-upgrade     Do not run pacman -Syu in the packages module
  --help             Show this help

Modules: 00-preflight, 10-packages, 20-configs, 30-ai,
         40-services, 50-omarchy, 90-verify
EOF
      exit 0
      ;;
    *)
      die "Unknown argument: $1"
      ;;
  esac
done

export COFFEE_SKIP_UPGRADE="$SKIP_UPGRADE"

trap 'die "Bootstrap failed at line $LINENO. Fix the error and re-run."' ERR

printf '%s%s\n' "$BLD" "Coffee-Dots workstation bootstrap"
printf '  repo:  %s\n' "$REPO_ROOT"
printf '  user:  %s (%s)\n' "$REAL_USER" "$REAL_HOME"
printf '  omarchy: %s\n' "$(is_omarchy && echo yes || echo no)"

for mod in "${MODULES[@]}"; do
  if [ -n "$ONLY" ]; then
    case ",$ONLY," in
      *",$mod,"*|*",${mod#*-},"*) ;;
      *) continue ;;
    esac
  fi
  module "$mod"
done

printf '\n%s✓ Bootstrap finished.%s\n' "$CGR" "$CNC"
