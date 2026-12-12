#!/usr/bin/env bash
# Preflight: fail early if the required toolchains are missing.
# Read-only; never touches the database or the repository.
set -euo pipefail

cd "$(dirname "$0")/.."

status=0
check() {
  local name=$1 cmd=$2
  if command -v "$cmd" >/dev/null 2>&1; then
    printf 'ok   %-8s %s\n' "$name" "$($cmd version 2>/dev/null | head -1 || true)"
  else
    printf 'MISS %-8s (%s not on PATH)\n' "$name" "$cmd"
    status=1
  fi
}

check go go
check flutter flutter

if command -v docker >/dev/null 2>&1; then
  if docker info >/dev/null 2>&1; then
    printf 'ok   %-8s daemon reachable\n' docker
  else
    printf 'MISS %-8s daemon not running\n' docker
    status=1
  fi
else
  printf 'MISS %-8s (docker not on PATH; used only for local Postgres/Redis)\n' docker
fi

printf '\nGo module: '; (cd backend && go version)
exit "$status"
