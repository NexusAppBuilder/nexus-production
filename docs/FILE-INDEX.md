# FILE INDEX — NEXUS (nexus-production)

**Verified:** 2026-12-12, Phase 1 foundation, against the working tree.
**Base commit:** `main` @ `c23120f` — Phase 1 changes are **uncommitted** (commit not yet authorized).
**Scope:** this file indexes **this repository only**; R1 (`C:\Users\KoMaw\Documents\nexus`) is not on
this host and no R1 path is valid here.

**State in one line:** Phase 1 foundation exists and runs — Go backend (`backend/`, module `nexus`,
bff + migrate + seed, config fail-fast, probes, migration 001 applied on a fresh DB), Flutter Android
app (`apps/mobile/`, flavors dev/stg/prod, clients/tokens/router/theme/l10n), dev compose, scripts, CI.

---

## 1. Root files

| Path | State | Responsibility |
|---|---|---|
| `README.md` | minimal | One-line project description |
| `.gitignore` | present | Go, Flutter (`apps/mobile/...`), env/secrets, IDE, OS |
| `go.work` | present | Workspace: `use ./backend` (go 1.27.5) |
| `LICENSE` | present | License text |
| `nexus-social-shell-v16.html` | 315,899 B | UX prototype — reference only; never ship it |
| `PRODUCTION-AUDIT.md` | Phase 0 | Baseline audit of the scaffold |
| `ARCHITECTURE-GAP-ANALYSIS.md` | Phase 0 | Prototype screens vs implementation |
| `IMPLEMENTATION-ROADMAP.md` | Phase 0 | Phases 0–8, decision gates |
| `PERFORMANCE-BUDGET.md` | Phase 0 | Budgets (targets, unmeasured) |
| `RELEASE-GATES.md` | Phase 0 | G0–G8 status (all OPEN) |

---

## 2. Backend — `backend/` (module `nexus`, Go 1.27.5)

| Path | Lines | Responsibility |
|---|---|---|
| `go.mod` / `go.sum` | — | Module `nexus`; only dependency `github.com/jackc/pgx/v5 v5.13.0` |
| `.env.example` | 20 | `NEXUS_*` template; DSN on `:5434`, Redis `:6380`, D-023 `gcpkms`/`playintegrity` vars (BOM) |
| `cmd/bff/main.go` | 79 | GraphQL BFF process: config → pool → HTTP server, graceful shutdown, JSON logs |
| `cmd/migrate/main.go` | 308 | Forward-only runner: `up [-to N]`, `status`, `validate`; tracks `public.schema_migrations` (sha256) |
| `cmd/migrate/main_test.go` | 82 | Loader ordering/duplicate/bad-name tests |
| `cmd/seed/main.go` | 30 | Stub: profile validation, `--reset` refused in production (fixtures land Phase 2) |
| `internal/config/config.go` | 111 | `NEXUS_` env load; required DSN + JWT ≥32 chars; placeholder (`CHANGE_ME`) rejected; all problems reported at once |
| `internal/config/config_test.go` | 139 | Valid/defaults/overrides + 9 rejection cases + multi-problem |
| `internal/platform/server.go` | 88 | `GET /healthz` (liveness), `GET /readyz` (DB ping, 503), server timeouts |
| `internal/platform/db.go` | 33 | pgx pool with boot-time ping |
| `internal/platform/server_test.go` | 80 | Probe codes/bodies, 405, DB-down, nil-DB |
| `migrations/001_bootstrap.sql` | 18 | `identity.schema_version` (singleton row v1). Runner wraps in a transaction; no BEGIN/COMMIT inside |

Entrypoints per ratified layout C-2: `bff`, `migrate`, `seed`. `social`/`dating`/`worker` binaries
arrive with their phases (SPECIFICATION-INDEX C-2).

---

## 3. Mobile app — `apps/mobile/` (Flutter 3.50.1, Dart 3.14.0, Android only)

| Path | Responsibility |
|---|---|
| `pubspec.yaml` | `nexus_mobile` 0.1.0+1; `material_ui`, `flutter_riverpod 3.5`, `go_router 18`, `flutter_secure_storage 11`, `http`, `web_socket_channel`, `intl`; `generate: true` |
| `l10n.yaml` | ARB → `lib/l10n/gen/`, template `app_my.arb`, non-null getter |
| `lib/main_dev.dart` / `main_stg.dart` / `main_prod.dart` | Flavor entrypoints (`-t lib/main_<flavor>.dart`) |
| `lib/app/bootstrap.dart` | ProviderScope + overrides; config errors throw before `runApp` |
| `lib/app/app.dart` | `MaterialApp.router`, theme, localization delegates |
| `lib/app/router.dart` | go_router: `/` home, `/login` placeholder |
| `lib/app/theme/tokens.dart` | Prototype palette (primary `#FD013E`, surfaces, text, semantic) + Myanmar font stack |
| `lib/app/theme/theme.dart` | Material 3 light theme from tokens |
| `lib/core/env.dart` | `AppEnv.fromDefines`; dev/stg default `http://10.0.2.2:8080`; **prod requires `API_BASE`** or throws; WS derived ws/wss |
| `lib/core/token_store.dart` | `TokenPair` + `TokenStore` + in-memory store (tests) |
| `lib/core/secure_store.dart` | Android Keystore storage (flutter_secure_storage v11 defaults: AES-GCM + RSA wrap) |
| `lib/core/token_refresher.dart` | Single-flight refresh for concurrent expiry |
| `lib/core/api_client.dart` / `graphql_client.dart` / `ws_client.dart` | Client skeletons: bearer header, `ApiError` mapping, `POST /graphql`, WS connect |
| `lib/core/api_error.dart` | `ApiError(statusCode, code, message)` |
| `lib/features/providers.dart` | Riverpod providers for env/clients/refresher (refresh call stubbed until Phase 2) |
| `lib/features/home/home_screen.dart` / `login/login_screen.dart` | Phase 1 screens (flavor + API base) |
| `lib/l10n/app_my.arb` / `app_en.arb` | Myanmar source + English; key parity |
| `lib/l10n/gen/*` | Generated `AppLocalizations` (committed; regenerate with `flutter gen-l10n`) |
| `test/env_test.dart` | API/WS resolution incl. prod-missing throws |
| `test/token_refresher_test.dart` | Fresh pass-through; 3-way single-flight; later refresh |
| `test/tokens_test.dart` | Palette hex values |
| `test/l10n_keys_test.dart` | ARB key parity |
| `test/app_test.dart` | Boot smoke: home renders env |
| `android/app/build.gradle.kts` | namespace/applicationId `mm.nexus.app`; minSdk 24, targetSdk 35; flavors dev/stg/prod with `.dev`/`.stg` suffixes; `resValues` enabled |
| `android/app/src/main/AndroidManifest.xml` | INTERNET only; label `@string/app_name` per flavor |

Flavor display names: Nexus Dev / Nexus Stg / Nexus. Release signing is still the debug key
(Phase 14); `flutter build apk` needs `--flavor <f> -t lib/main_<f>.dart`.

---

## 4. `deploy/`

| Path | State | Notes |
|---|---|---|
| `init-roles.sql` | present, 18 lines | Roles + 6 schemas (`identity/social/dating/market/ledger/ops`), USAGE grants, `CHANGE_ME_*` passwords (BOM) |
| `docker-compose.dev.yml` | present | `postgis/postgis:16-3.4` → `127.0.0.1:5434`, `redis:7-alpine` → `127.0.0.1:6380`, healthchecks, named volumes |
| `nginx/`, `systemd/` | empty (`.gitkeep`) | vhost/TLS and units arrive with deployment phases |

---

## 5. `scripts/`

| Path | Purpose |
|---|---|
| `preflight.sh` | Checks go/flutter/docker(+daemon) |
| `dev-db.sh` | Starts compose, waits on a real query, creates roles/nexus DB owner + schemas (dev passwords in script) |
| `migrate-fresh.sh` | Throwaway `nexus-fresh` container on 55432: migrate up → re-run (no-op) → validate → status; always cleans up |

---

## 6. `.github/workflows/`

| Path | Notes |
|---|---|
| `ci.yml` | `verify` on PR/main/nightly: backend (postgis+redis services, Go 1.27.5, gofmt/vet/staticcheck 2026.2.2/govulncheck, init roles, migrate up + no-op + validate, `go test -race`, build), mobile (Flutter 3.50.1: pub get/gen-l10n/analyze --fatal-infos/format/test, dev APK), security (gitleaks, dependency-review on PR). Dashboard job omitted until `apps/dashboard` exists (C-10). Not yet executed — no run URL |

---

## 7. `evidence/`

| Path | Contents |
|---|---|
| `phase0-baseline.md` | SHA `c23120f…`, toolchain probes, absence table, failures F0-01…F0-10 |
| `phase1-foundation.md` | Phase 1 evidence: commands + outputs, acceptance status, NOT VERIFIED items |

---

## 8. Docs (`docs/`)

Unchanged from the Phase 0 index except `FILE-INDEX.md` (this file). `ATTACHMENTS/00-INDEX.md` is the
master guide index (no `docs/00-INDEX.md` exists). R1-oriented files (`SYMBOL-INDEX.md`,
`TEST-EVIDENCE-INDEX.md`, `REPOSITORY-INVENTORY.md`, …) remain invalid for this repository.

---

## 9. Not in this repository (verified absent)

- `apps/dashboard/` — no Flutter Web project yet (C-10 unresolved).
- `contracts/` — GraphQL schema/codegen arrives with the first schema (Phase 2).
- `docs/production-guide/` — the spec lives outside this repo (R2, read-only).
- `backend/cmd/{social,dating,worker}` — later phases.
- No `Dockerfile*`, `Makefile`, `deploy/nginx/*`, `deploy/systemd/*`.

---

## 10. Layout decisions recorded

- **C-2 ratified (2026-12-12):** single Go module `backend/` with `cmd/{bff,migrate,seed}` now and
  modular binaries later; mobile at `apps/mobile`. Root `cmd/`, `internal/`, `migrations/`, `mobile/`
  placeholders and the root `go.mod` were removed; `.env.example` moved to `backend/`.
- **Migration chain restarted at 001** for this repository (AGENTS §6.3 "start at 012" assumed R1
  history). `001_bootstrap.sql` sets `identity.schema_version = 1`.
- **Flutter pin drift (C-9):** guide 06/09 pin 3.47.9; this repo builds and is verified with 3.50.1.
  Go is pinned at 1.27.5 (guide: 1.27.1) for a clean govulncheck, and staticcheck at 2026.2.2
  (guide: 2025.1, which cannot read Go 1.27 export data).

---

## 11. Git state (verify before citing)

`main` @ `c23120f` tracks 26 files (docs, prototype, LICENSE, .gitignore, README). Phase 0–1 work is
committed locally as `45f152f` (plus the status update commit that contains this line). The push to
`origin` did **not** complete: `https://github.com/zxcvqqqwww-ux/nexus-production.git` returns 404 to
`gh api` for all session identities and SSH reports "Repository not found"; HTTPS git transport also
stalls on this host. `docs/README.md` (pre-existing drift) remains modified and uncommitted.
Re-run `git status --short` / `git log --oneline -3` before relying on this section.

---

## 12. Maintenance rules

- Update this file in the same commit as any structural change.
- Keep paths relative to the repository root; never reintroduce R1 absolute paths.
- When migrations grow, add a file → purpose table; when Go packages grow, rebuild `SYMBOL-INDEX.md`
  for this repo instead of pointing at R1.
