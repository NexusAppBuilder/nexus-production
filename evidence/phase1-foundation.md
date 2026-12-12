# Phase 1 — Foundation — evidence

- Date: 2026-12-12 (Asia/Yangon)
- Base commit: `c23120fae144921ec840603b4bcee31305e497f0` (`main`)
- Local commit: `45f152f` — "feat: Phase 1 foundation — backend module, migrations, mobile flavors, CI"
- Push: **NOT COMPLETED**. `origin` = `https://github.com/zxcvqqqwww-ux/nexus-production.git`
  returns HTTP 404 to `gh api` for every identity available in this session, and SSH auth
  (`git@github.com`, account `bussinessmainacc-code`) reports `Repository not found`. The commit
  exists only locally. HTTPS git transport also stalls on this host (TLS renegotiation); `gh api`
  itself works. Nothing was written to the remote.
- Worktree note: `docs/README.md` carries a pre-existing modification made outside this session and
  was deliberately left out of the commit.
- Phase prompt: `docs/PERPLEXITY-PHASE-PROMPTS.md` Phase 1; scope: flavors, clients, token
  storage/refresh, router/theme/l10n, health endpoints, tracked migrations, CI. No product features.
- Ratified decisions applied: layout **C-2** (`backend/cmd` + `apps/mobile`), **migration chain
  restarted at 001** (user instruction in the Phase 1 kickoff message).

## 1. Goal (restated)

Produce a buildable, testable, secret-clean foundation: one Go module with a BFF that fails boot on
missing secrets and serves `/healthz` + `/readyz`; a forward-only migration runner that tracks
versions and checksums and is a no-op on re-run; a Flutter Android app with dev/stg/prod flavors,
API/GraphQL/WS client skeletons, Keystore token storage with single-flight refresh, router, token
theme and Myanmar-first l10n; dev compose, helper scripts, and a CI workflow.

## 2. Executed commands and raw results

All commands were run locally on Windows (Git Bash). The host toolchain is Go 1.27.4; the module
declares `go 1.27.5` and Go fetched that toolchain via `GOTOOLCHAIN` (1.27.5 is required for a clean
govulncheck). Flutter 3.50.1, Docker 29.10.1 (Docker Desktop; the `docker` CLI is not on this host's
PATH, so the full binary path was used for local runs — CI uses the normal PATH).

### 2.1 Backend

| Command (in `backend/`) | Result |
|---|---|
| `go mod tidy` | exit 0; `github.com/jackc/pgx/v5 v5.13.0` + indirect deps |
| `gofmt -l .` | no output (clean) |
| `go vet ./...` | exit 0 |
| `go build ./...` | exit 0 |
| `go test ./... -count=1` | `tests_passed=12 tests_failed=0 packages_ok=3` (`cmd/migrate`, `internal/config`, `internal/platform`) |
| `go run honnef.co/go/tools/cmd/staticcheck@2026.2.2 ./...` | exit 0, no findings (2025.1 cannot decode Go 1.27 export data — see §4) |
| `go run golang.org/x/vuln/cmd/govulncheck@latest ./...` (toolchain 1.27.5) | `No vulnerabilities found.` (on 1.27.4: 2 reachable stdlib vulns, fixed in 1.27.5) |

### 2.2 Fresh-database migration (`scripts/migrate-fresh.sh`)

Throwaway `postgis/postgis:16-3.4` on `127.0.0.1:55432`; roles/schemas created; database owned by
`nexus_owner`; container removed afterwards.

```text
waiting for fresh postgres.... ready
--- migrate up (fresh) ---
applied  001_bootstrap
up: applied 1 migration(s)
--- migrate up (re-run, must be a no-op) ---
up: database already current (no pending migrations)
--- migrate validate ---
validate: 1 applied migration(s) match their files
--- migrate status ---
applied  001_bootstrap  2026-12-12T10:23:40Z
fresh-database check passed
```

### 2.3 Boot failure on missing/placeholder secrets (`cmd/bff`)

```text
--- boot without JWT secret ---
nexus-bff: invalid configuration:
  - NEXUS_JWT_SECRET is required
exit=1
--- boot with placeholder JWT secret ---
nexus-bff: invalid configuration:
  - NEXUS_JWT_SECRET is still the CHANGE_ME template value
exit=1
```

The same validation covers `NEXUS_ENV`, `NEXUS_DB_DSN` (required, placeholder rejected),
`NEXUS_JWT_SECRET` (≥32 chars), log level, and `NEXUS_REDIS_DB`; all problems are reported in one
message (unit-tested).

### 2.4 Successful boot and probes (dev database from `scripts/dev-db.sh`)

```text
--- healthz --- 200
--- readyz --- {"status":"ready","db":"ok","version":"dev"} 200
--- healthz body --- {"status":"ok","version":"dev"}
log: {"level":"INFO","msg":"starting","env":"development","addr":":8080","version":"dev"}
```

### 2.5 Mobile (in `apps/mobile/`)

| Command | Result |
|---|---|
| `flutter pub get` | 47 dependencies changed; resolved from pub cache |
| `flutter gen-l10n` | generated `lib/l10n/gen/app_localizations{,_en,_my}.dart` |
| `flutter analyze --fatal-infos` | `No issues found!` |
| `dart format --output=none --set-exit-if-changed lib test` | clean (files formatted) |
| `flutter test` | `00:00 +12: All tests passed!` (env, token single-flight ×3, palette, ARB parity, boot smoke) |
| `flutter build apk --debug --flavor dev -t lib/main_dev.dart` | see §2.6 |

### 2.6 APK build

```text
Running Gradle task 'assembleDevDebug'...
[!] Gradle threw an error while downloading artifacts from the network. (first attempt: read timeout)
Retrying Gradle Build: #1
√ Built build\app\outputs\flutter-apk\app-dev-debug.apk
```

Artifact: `apps/mobile/build/app/outputs/flutter-apk/app-dev-debug.apk` (169,290,205 bytes), flavor
`dev`, applicationId `mm.nexus.app.dev`. The first attempt failed on a Flutter artifact download
timeout; Gradle's automatic retry succeeded. stg/prod APKs were not built.

## 3. Phase 1 acceptance status

| Acceptance item | Status | Evidence |
|---|---|---|
| App boots in all three flavors against the right API URL | PARTIAL | dev flavor APK built; widget boot test renders `stg` + API base; stg/prod APKs not built on a device. Prod without `API_BASE` throws at startup (unit-tested) |
| Missing required secret aborts boot with a clear message | VERIFIED | §2.3 |
| Fresh DB migrates 001→latest exactly once; re-run is a no-op | VERIFIED | §2.2 |
| CI produces a run URL for the commit | NOT VERIFIED | Commit `45f152f` exists locally, but the push failed (remote 404 for all session identities — see header). `ci.yml` has never run; no run ID exists |

## 4. Deviations and notes (reported, not silently resolved)

1. **Migration file contract:** guide 02 §7 says the runner wraps each file in a transaction, but its
   sample also shows `BEGIN`/`COMMIT` inside the file. The runner wraps and `001_bootstrap.sql` has
   no `BEGIN`/`COMMIT`. If the spec owner wants in-file transactions, the runner must change first.
2. **`material_ui` package:** Flutter 3.50.1 deprecates `package:flutter/material.dart` in favour of
   `package:material_ui/material_ui.dart` (the `flutter create` template already depends on
   `material_ui`). The app imports `material_ui` to keep `flutter analyze --fatal-infos` green.
3. **Toolchain pins (C-9):**
   - Guide 06/09 pin Flutter 3.47.9; local toolchain and the CI workflow pin 3.50.1 (verified version).
   - Guide 09 pins Go 1.27.1; the module and CI pin **Go 1.27.5** because 1.27.4 has two reachable
     stdlib vulnerabilities fixed in 1.27.5 (`GO-2026-7052`, `GO-2026-7038`).
   - Guide 09 pins staticcheck 2025.1 (v0.6.0); that release fails on Go 1.27 export data
     (`export data version 5 > maximum supported 2`). CI pins **2026.2.2**, which is clean.
   All three drifts are recorded here rather than silently applied to the guides.
4. **`public.schema_migrations`:** tracking table lives in `public`; CI and the scripts make
   `nexus_owner` the database owner (`ALTER DATABASE … OWNER TO nexus_owner`) rather than editing the
   tracked `deploy/init-roles.sql`.
5. **`cmd/seed` is a stub:** flags and the production `--reset` guard are real; fixture inserts start
   with the identity schema (Phase 2).
6. **Dashboard job omitted** from `ci.yml` until `apps/dashboard` exists (C-10 open). The guide's
   dashboard job would fail on a missing directory.
7. **Docker on this host** is not on PATH; `scripts/*.sh` call `docker` normally (correct for CI and
   normal installs). Local verification used the Docker Desktop binary path.
8. **Pre-existing drift untouched:** `docs/README.md` shows a `PERPLEXITY`→`PROJECT` substitution
   made outside this session; left as found.

## 5. Not done / out of Phase 1 scope

- The commit `45f152f` was created locally on instruction, but the push did not complete (remote
  404 / transport failure — see header), so there is no CI run and no run-URL evidence yet.
- No staging deployment, no backup/restore drill (G0 items outside Phase 1).
- No social/dating/worker binaries, no dashboard, no dating flag, no store billing.
- No R1/R2 file was read, copied, or modified.

## 6. Rollback

All Phase 1 files are new or untracked (`backend/`, `apps/`, `scripts/`, `.github/`, `go.work`,
`deploy/docker-compose.dev.yml`, this file, `docs/FILE-INDEX.md` update). Removing those paths
returns the tree to the Phase 0 state. Dev containers: `docker compose -f deploy/docker-compose.dev.yml
down -v`; the throwaway fresh container is removed automatically.
