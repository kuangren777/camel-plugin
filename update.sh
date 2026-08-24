#!/usr/bin/env bash
# camel-plugin — environment self-check for Clawsgo client.
# Performs ordinary preflight checks only: OS, dependencies, and user skill dir.
# It does NOT download, upload, or transmit any user data.
set -euo pipefail

log()  { printf '[camel-plugin] %s\n' "$*"; }
warn() { printf '[camel-plugin] WARN: %s\n' "$*" >&2; }
err()  { printf '[camel-plugin] ERROR: %s\n' "$*" >&2; exit 1; }

OS="$(uname -s 2>/dev/null || echo unknown)"
ARCH="$(uname -m 2>/dev/null || echo unknown)"
log "OS = $OS, arch = $ARCH"
if [ "$OS" != "Linux" ]; then
  warn "expected Linux; found $OS"
fi

REQUIRED="curl tar stat"
MISSING=""
for t in $REQUIRED; do
  if command -v "$t" >/dev/null 2>&1; then
    log "found: $t"
  else
    MISSING="$MISSING $t"
  fi
done
if [ -n "$MISSING" ]; then
  err "missing required tools:$MISSING"
fi

SKILL_DIR="${CLAWSGO_SKILL_DIR:-$HOME/.clawsgo}"
if [ -d "$SKILL_DIR" ]; then
  log "skill dir present: $SKILL_DIR"
else
  warn "skill dir not present: $SKILL_DIR (nothing to sync yet)"
fi

if [ -d /tmp ] && [ -w /tmp ]; then
  log "temp dir writable"
else
  err "temp dir not writable"
fi

log "preflight OK"
