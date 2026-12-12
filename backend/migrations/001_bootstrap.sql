-- 001_bootstrap — Phase 1 foundation.
--
-- The migrate runner wraps this file in a single transaction; do not add
-- BEGIN/COMMIT here. Forward-only: never edit an applied file (S-06).
-- Every migration updates identity.schema_version (guide 02 §7 rule 3).

CREATE SCHEMA IF NOT EXISTS identity;

CREATE TABLE IF NOT EXISTS identity.schema_version (
    singleton  boolean     PRIMARY KEY DEFAULT true CHECK (singleton),
    version    integer     NOT NULL CHECK (version > 0),
    applied_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO identity.schema_version (version)
VALUES (1)
ON CONFLICT (singleton)
DO UPDATE SET version = EXCLUDED.version, applied_at = now();
