#!/usr/bin/env bash
# Start the dev Postgres + Redis and prepare roles/database.
# Dev-only passwords; never reuse them anywhere real.
set -euo pipefail

cd "$(dirname "$0")/.."

DEV_OWNER_PW=nexus_dev_owner
DEV_APP_PW=nexus_dev_app
DEV_MOD_PW=nexus_dev_mod
DEV_SOCIAL_PW=nexus_dev_social
DEV_DATING_PW=nexus_dev_dating

docker compose -f deploy/docker-compose.dev.yml up -d

printf 'waiting for postgres...'
for _ in $(seq 1 60); do
  # A real query, not pg_isready: the postgis entrypoint starts a temporary
  # server during init that answers pg_isready and then shuts down.
  if docker compose -f deploy/docker-compose.dev.yml exec -T postgres \
      psql -U postgres -d nexus -Atc 'SELECT 1' >/dev/null 2>&1; then
    echo ' ready'
    break
  fi
  printf '.'
  sleep 2
done

docker compose -f deploy/docker-compose.dev.yml exec -T postgres \
  psql -v ON_ERROR_STOP=1 -U postgres -d nexus >/dev/null <<SQL
DO \$\$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nexus_owner') THEN
    CREATE ROLE nexus_owner LOGIN PASSWORD '${DEV_OWNER_PW}';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nexus_app') THEN
    CREATE ROLE nexus_app LOGIN PASSWORD '${DEV_APP_PW}';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nexus_moderator') THEN
    CREATE ROLE nexus_moderator LOGIN PASSWORD '${DEV_MOD_PW}';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nexus_social') THEN
    CREATE ROLE nexus_social LOGIN PASSWORD '${DEV_SOCIAL_PW}';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nexus_dating') THEN
    CREATE ROLE nexus_dating LOGIN PASSWORD '${DEV_DATING_PW}';
  END IF;
END
\$\$;

ALTER DATABASE nexus OWNER TO nexus_owner;

CREATE SCHEMA IF NOT EXISTS identity AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS social   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS dating   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS market   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS ledger   AUTHORIZATION nexus_owner;
CREATE SCHEMA IF NOT EXISTS ops      AUTHORIZATION nexus_owner;

GRANT USAGE ON SCHEMA identity, social, market, ledger, ops TO nexus_app;
GRANT USAGE ON SCHEMA dating TO nexus_dating;
GRANT USAGE ON SCHEMA social TO nexus_social;
GRANT USAGE ON SCHEMA identity, ops TO nexus_moderator;
SQL

echo 'dev database ready on 127.0.0.1:5434 (db=nexus, owner=nexus_owner)'
echo 'run migrations: (cd backend && NEXUS_DB_MIGRATE_DSN="postgres://nexus_owner:<dev-owner-password>@127.0.0.1:5434/nexus?sslmode=disable" go run ./cmd/migrate up)'
