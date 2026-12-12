#!/usr/bin/env bash
# Throwaway-database check (guide 02 §7.1): migrate from empty, re-run as a
# no-op, then validate checksums. Uses a disposable container on port 55432 and
# always removes it, even on failure.
set -euo pipefail

cd "$(dirname "$0")/.."

CONTAINER=nexus-fresh
PORT=55432
DSN="postgres://nexus_owner:fresh_owner@127.0.0.1:${PORT}/nexus_fresh?sslmode=disable"

cleanup() { docker rm -f "$CONTAINER" >/dev/null 2>&1 || true; }
trap cleanup EXIT

docker rm -f "$CONTAINER" >/dev/null 2>&1 || true
docker run -d --name "$CONTAINER" \
  -e POSTGRES_PASSWORD=fresh \
  -e POSTGRES_DB=nexus_fresh \
  -p "127.0.0.1:${PORT}:5432" \
  postgis/postgis:16-3.4 >/dev/null

printf 'waiting for fresh postgres...'
for _ in $(seq 1 60); do
  # A real query, not pg_isready: the postgis entrypoint starts a temporary
  # server during init that answers pg_isready and then shuts down.
  if docker exec "$CONTAINER" psql -U postgres -d nexus_fresh -Atc 'SELECT 1' >/dev/null 2>&1; then
    echo ' ready'
    break
  fi
  printf '.'
  sleep 2
done

docker exec -i "$CONTAINER" psql -v ON_ERROR_STOP=1 -U postgres -d nexus_fresh >/dev/null <<'SQL'
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nexus_owner') THEN
    CREATE ROLE nexus_owner LOGIN PASSWORD 'fresh_owner';
  END IF;
END
$$;
ALTER DATABASE nexus_fresh OWNER TO nexus_owner;
CREATE SCHEMA IF NOT EXISTS identity AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS social   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS dating   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS market   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS ledger   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS ops      AUTHORIZATION nexus_owner;
SQL

cd backend
echo '--- migrate up (fresh) ---'
NEXUS_DB_MIGRATE_DSN="$DSN" go run ./cmd/migrate up
echo '--- migrate up (re-run, must be a no-op) ---'
NEXUS_DB_MIGRATE_DSN="$DSN" go run ./cmd/migrate up
echo '--- migrate validate ---'
NEXUS_DB_MIGRATE_DSN="$DSN" go run ./cmd/migrate validate
echo '--- migrate status ---'
NEXUS_DB_MIGRATE_DSN="$DSN" go run ./cmd/migrate status
echo 'fresh-database check passed'
