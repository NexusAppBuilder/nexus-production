# FILE INDEX — NEXUS (nexus-production)

**Verified:** 2026-12-12, Phase 1 foundation + D-024 scope record and acceptance, against the working tree.
**Git state at acceptance:** `main` @ `c2e6c61`, pushed and in sync with `origin/main`
(`git rev-list --left-right --count origin/main...HEAD` → `0 0`); CI run `49003347712` green for that
SHA; acceptance record at `dda8a68` (CI run `49005160962` green). This file was revised in follow-up
record commits — re-run `git log --oneline -3` for the current HEAD. Code audit baseline: `79d6808`. **Uncommitted worktree drift** (not authored by this session):
four `docs/ATTACHMENTS/` files deleted, `docs/README.md` modified,
`NEXUS-Production-Upgrade-Plan-Complete-Both-Global.md` untracked; `review/` is a local review package
and is not committed.
**Scope:** this file indexes **this repository only**; R1 (`C:\Users\KoMaw\Documents\nexus`) is not on
this host and no R1 path is valid here.

**State in one line:** Android Phase 1 foundation exists, runs, and is CI-verified; the objective is
now **Global Premium Social & Business Platform — Android + iOS, Myanmar-first/global-ready**
([D-024](decisions/D-024-global-cross-platform.md)), with a six-part code-grounded audit in
[`audit/`](audit/) and **iOS still absent from the source tree**.

---

## 1. Root files

| Path | State | Responsibility |
|---|---|---|
| `README.md` | minimal | One-line project description |
| `.gitignore` | present | Go, Flutter (`apps/mobile/...`), env/secrets, IDE, OS |
| `go.work` | present | Workspace: `use ./backend` (go 1.27.5) |
| `LICENSE` | present | License text |
| `nexus-social-shell-v16.html` | 315,899 B | UX prototype — reference only; never ship it |
| `PRODUCTION-AUDIT.md` | Phase 0 snapshot @ `c23120f` | Baseline audit of the then-empty scaffold |
| `ARCHITECTURE-GAP-ANALYSIS.md` | Phase 0 snapshot @ `c23120f` | Prototype screens vs implementation at that SHA |
| `IMPLEMENTATION-ROADMAP.md` | Phase 0 snapshot @ `c23120f` | Phases 0–8; §5 Android-only line is **superseded by D-024** |
| `PERFORMANCE-BUDGET.md` | Phase 0 snapshot @ `c23120f` | Budgets (targets, unmeasured; Android-framed) |
| `RELEASE-GATES.md` | Phase 0 snapshot @ `c23120f` | G0–G8 status at that SHA; stale where Phase 1 added CI/migrate/compose |
| `NEXUS-Production-Upgrade-Plan-Complete-Both-Global.md` | **untracked proposal** | Global 12-phase plan; self-declares that Go/Flutter/dashboard were not audited; not ratified |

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

## 3. Mobile app — `apps/mobile/` (Flutter 3.50.1, Dart 3.14.0, **Android only**)

**No `ios/` directory exists** — see `evidence/cross-platform-readiness.md`. Flavours are implemented
only in Gradle; iOS needs Xcode schemes/configurations before any build. Everything below is Android.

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
| `ci.yml` | `verify` on PR/main/nightly: backend (postgis+redis services, Go 1.27.5, gofmt/vet/staticcheck 2026.2.2/govulncheck, init roles, migrate up + no-op + validate, `go test -race`, build), mobile (Flutter 3.50.1: pub get/gen-l10n/analyze --fatal-infos/format/test, dev APK), security (gitleaks CLI v8.30.1 full history, dependency-review on PR). Dashboard job omitted until `apps/dashboard` exists (C-10). **No macOS/iOS job.** Green runs: 48992174636 (`dc96f3d`), 48993017002 (`79d6808`) |

---

## 7. `evidence/`

| Path | Contents |
|---|---|
| `phase0-baseline.md` | SHA `c23120f…`, toolchain probes, absence table, failures F0-01…F0-10 |
| `phase1-foundation.md` | Phase 1 evidence: commands + outputs, acceptance status; push + CI now VERIFIED |
| `cross-platform-readiness.md` | D-024 audit: measured Android baseline, iOS gap matrix, Apple prerequisites, proposed I1–I5 (no iOS build run); D-024 accepted and closed (`c2e6c61`, record `dda8a68`) |

---

## 8. Docs (`docs/`)

`decisions/D-024-global-cross-platform.md` is the current scope decision (Android + iOS,
Myanmar-first/global-ready). **Status: ACCEPTED AND CLOSED 2026-12-12 — owner sign-off recorded; nine
documentation paths committed and pushed at `c2e6c61` (CI run `49003347712` green), closure record
`dda8a68` (CI `49005160962` green).** `ATTACHMENTS/00-INDEX.md` is the
master guide index (no `docs/00-INDEX.md` exists) —
**deleted in the working tree**, still present at local `HEAD`. R1-oriented files (`SYMBOL-INDEX.md`,
`TEST-EVIDENCE-INDEX.md`, `REPOSITORY-INVENTORY.md`, …) remain invalid for this repository.

`audit/` — code-grounded audit set (statuses VERIFIED / PARTIALLY VERIFIED / NOT VERIFIED /
BLOCKED / PROPOSED). **The code baseline is `79d6808` (112 tracked files). The six files were
committed at `d23dd8f` and revised at `c2e6c61` (pushed); they are not contained in `79d6808`.**

| Path | Contents |
|---|---|
| `audit/NEXUS-CODE-AUDIT.md` | inventory, build/test evidence, backend/mobile/CI findings A/B/C |
| `audit/NEXUS-ARCHITECTURE-GAP-ANALYSIS.md` | target layers vs repo, adapter gap, 0/21 production screens |
| `audit/NEXUS-GLOBAL-PRODUCTION-ROADMAP.md` | phases 0–7, critical path, first ten changes |
| `audit/NEXUS-ANDROID-IOS-PERFORMANCE-PLAN.md` | targets, measurement protocol, no measurements yet |
| `audit/NEXUS-SECURITY-AND-COMPLIANCE.md` | verified controls, gaps, MASVS mapping, payments/tax |
| `audit/NEXUS-PRODUCTION-RELEASE-GATES.md` | per-platform gate status, evidence and rollback rules |

---

## 9. Not in this repository (verified absent)

- `apps/mobile/ios/` — no iOS target, Info.plist, Xcode project, or schemes (D-024, proposed I1).
- macOS CI / Xcode job — CI is Ubuntu-only; no Apple signing or TestFlight pipeline.
- `apps/dashboard/` — no Flutter Web project yet (C-10 unresolved).
- `contracts/` — GraphQL schema/codegen arrives with the first schema (Phase 2).
- `docs/production-guide/` — the spec lives outside this repo (R2, read-only); `02-DEVELOPMENT.md`
  is absent here.
- `nexus-social-shell-v16.min.html` — the full prototype exists; the min variant does not.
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
- **D-024 owner-ratified, accepted and closed (2026-12-12; `c2e6c61`, record `dda8a68`):** objective is Android + iOS,
  Myanmar-first/global-ready. The Android-only launch line in `IMPLEMENTATION-ROADMAP.md` §5 is
  superseded; the roadmap file itself is not edited yet. iOS is proposed until a build exists.
  D-021/D-022/D-023 unchanged.

---

## 11. Git state (verify before citing)

- Branch: `main`.
- Acceptance closed: 2026-12-12 — sign-off SHA `c2e6c61` (CI run `49003347712`), closure record
  `dda8a68` (CI run `49005160962`).
- CI for `c2e6c61`: run `49003347712` — success (security, backend, mobile).
- Earlier runs 48992174636 (`dc96f3d`) and 48993017002 (`79d6808`) are also green.
- A follow-up documentation commit recording this acceptance may be HEAD after this file was
  written; re-run `git log --oneline -3` rather than assuming a SHA.

**Uncommitted worktree drift — not authored by the Phase 1 session:** four `docs/ATTACHMENTS/`
files deleted (`00-INDEX.md`, `AGENTS.md`, `16-PERPLEXITY-GUIDE.md`, the old Android upgrade plan),
`docs/README.md` modified, and `NEXUS-Production-Upgrade-Plan-Complete-Both-Global.md` untracked.

**Document status vs code SHA:** `79d6808` contains 112 tracked files and **none** of the D-024
ADR, the six `docs/audit/` files, or `evidence/cross-platform-readiness.md`. Those nine paths were
committed at `d23dd8f` and revised at `c2e6c61` (pushed, CI green). The code audit proves the source
at `79d6808`, not the presence of these files in it, and not any later source change.
Re-run `git status --short` / `git log --oneline -3` before relying on this section.

---

## 12. Maintenance rules

- Update this file in the same commit as any structural change.
- Keep paths relative to the repository root; never reintroduce R1 absolute paths.
- When migrations grow, add a file → purpose table; when Go packages grow, rebuild `SYMBOL-INDEX.md`
  for this repo instead of pointing at R1.
