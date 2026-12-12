# REPOSITORY INVENTORY — NEXUS (v2)

**Verified:** 2026-12-09. Re-walk only on a new verified commit; otherwise update by diff (see `TOKEN-CONTROL.md`).
**Scope:** all three repositories. R1 is the implementation; R2 is specs; R3 is reports + this package.

---

## 1. Repositories

| Ref | Root | Remote | Branch / HEAD | Working tree |
|---|---|---|---|---|
| R1 source | `C:\Users\KoMaw\Documents\nexus` | NexusHub HTTPS (embedded PAT, value withheld, returns 401; unchanged) | `main` @ `85539970ce84cd1518910bf54ac7f2d98432a148` | 344 porcelain: 182 staged deletions, 135 modified, 2 deleted, 25 untracked |
| R2 specs | `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab` | `git@github.com:NexusAppBuilder/Nexus-Platform-9a304783.git` | `main` @ `691f456927cfcf053e17352fbf242494a878f455` | 14 modified guide files; `NEXUS-AGENT-EXECUTION/` untracked |
| R3 reports | `R2/NEXUS-AGENT-EXECUTION/` | `https://github.com/cmasoftwarecom-cell/Nexus.git` (public) | `main` @ `c7d79fa8b92d3e962472bf6a885b26e2e29b4a47` | 4 modified + 20 untracked (before this package) |
| Public mirror | same as R3 | — | c7d79fa | **40 files: `.gitkeep` scaffolds + reports; no source** |

Nested git repos inside R1 (untouched): `NexusHub/`, `Nexus-SuperApp-/`, `.github/NexusHub/`.

Staged deletions in R1 (do not unstage): `.env`, `.env.sms-test`, 180 `mobile/.dart_tool/chrome-device/*` files. Local `.env` and `.env.sms-test` still exist on disk and are untracked.

## 2. R1 top-level

| Path | Kind | Contents |
|---|---|---|
| `backend/` | Go module `nexus/backend` | `cmd/`, `internal/`, `go.mod` (go 1.26.0) |
| `mobile/` | Flutter app | `lib/` (17 Dart), `test/` (5), `android/`, `ios/`, `web/`, `assets/`, `pubspec.yaml` (SDK ≥3.5.0) |
| `migrations/` | SQL | 001–017 + `009_*.bak` |
| `deploy/` | Ops | `Caddyfile`, `init-roles.sh`, `init-roles.sql`, `grafana/`, `prometheus/` |
| `infra/` | Ops | provisioning assets |
| `e2e/k6/` | Load tests | k6 scripts |
| `evidence/` | Historical | `coverage.out`, `logs/*.log`, `grafana/*.json`, `dr-drill-result.json`, `kms-setup.md` |
| `scripts/` | Tooling | `bootstrap.sh`, `migrate.sh`, `backup.sh`, `dr_drill.sh`, `collect_evidence.py`, `generate_assets.py`, `seed_ui_demo.sql` |
| `docs/` | As-built records | `ARCHITECTURE.md`, `READINESS.md`, `MASTER_PLAN_STATUS.md`, `STORE_COMPLIANCE.md`, `PAYMENT_CERT.md`, `DSR_DESIGN.md`, `PENTEST_SCOPE.md`, `PHASE_D_RECON.md` |
| `.github/workflows/` | CI | `ci.yml`, `release.yml` (+ duplicate root `ci.yml`) |
| root | Build/deploy | `Dockerfile.api`, `Dockerfile.web`, `docker-compose.yml`, `docker-compose.prod.yml`, `compose.yaml`, `Makefile`, `build_zip.sh`, `README.md`, `AGENTS`-level docs absent here |

Counts (verified): 448 working files (excluding `.git`, `mobile/.dart_tool`, `mobile/build`); 88 Go files; 41 Go test files; 17 migrations; 17 Dart lib files; 5 Dart tests; 78 routes.

## 3. R1 backend

`cmd/`: `api/main.go` (HTTP server), `migrate/main.go` (env `MIGRATIONS_URL`, `MIGRATIONS_DIR`; applies all).

`internal/` packages:

| Package | Files | Role |
|---|---|---|
| `api` | 43 Go (20 source + 23 test) | All HTTP handlers, routing, middleware, smoke/integration tests |
| `attest` | `attest.go`, `devcheck.go` | Play Integrity / DeviceCheck verification |
| `auth` | `jwt.go` | HS256 sign/verify, TTLs, claims |
| `config` | `config.go` | Env loading, validation, device-secret fallback |
| `covergate` | 1 | 80% coverage gate |
| `crypto` | 5 (`crypto`, `masterkey`, `awskms`, `gcpkms`, `http`) | AEAD encrypt/decrypt/rewrap providers |
| `email` | 1 | Email sender |
| `gauth` | `token.go` | Google ID-token verification |
| `observability` | 7 | Prometheus, Sentry, tracing, pgx/redis hooks |
| `payments` | 3 (`payments`, `stripe`, `subscription`) | Intents, Stripe webhooks, subscriptions |
| `ratelimit` | 1 | Fixed-window limiter |
| `socialprov` | 1 | Social provider registry |
| `store` | 3 (`store`, `notifications`, `subscriptions`) | pgx pools, migrations, stores |

## 4. Database

Migrations: `001_social` (modified), `002_dating` (requires PostGIS; RLS), `003_market_ledger`, `004_chat`, `005_social_logins` (creates `identity`), `006_moderation`, `007_payments`, `008_subscriptions`, `009_seed_demo_data` (modified, `.bak`), `010_notifications`, `011_market_categories`, `012_whisper_channels` (untracked), `013_tachilek_seed` (untracked), `014_tachilek_radar_seed` (untracked), `015_device_auth` (untracked), `016_email_recovery` (untracked), `017_ledger_posting` (untracked, ~1,065 lines).

Schemas present in migrations: `social`, `dating`, `market`, `ledger`, `identity`. **No `ops` schema.** Roles: `deploy/init-roles.sql` (`nexus_social`, `nexus_dating`). Applied state in any shared database is **unknown**; only a disposable DB was migrated (001–016) in Round 2.

## 5. Mobile

`lib/`: `main.dart`, `shell.dart`, `screens.dart`, `login.dart`, `auth_screens.dart`, `profile_page.dart`, `profile_settings.dart`, `paywall.dart`, `dating_ui.dart`, `social_login.dart`, `phone.dart`, `theme.dart`, `widgets.dart`, `state.dart`, `api.dart`, `api/attest.dart`, `device_identity.dart`.
`test/`: `api_test.dart`, `login_test.dart`, `phone_test.dart`, `social_login_test.dart`, `widget_test.dart`.
Android manifest: no `allowBackup` / `dataExtractionRules`. No `.arb` files, no secure storage, no FCM.

## 6. R2 (specs) contents

`AGENTS.md` (615 lines), `docs/production-guide/00…16` (13,948 lines), prototype `nexus-social-shell-v6…v16` (22 HTML files), `NEXUS-v7-PRODUCTION-SPEC-GAPS.md`, `NEXUS-v1-USABILITY-TEST.md`, `nexus-v15-production-blueprint.md`, `Nexus Production Upgrade Plan — Premium Android.md`, `Guide က Developer .txt`, `logo.png`, `docs.zip` (ignored). Full index: `SPECIFICATION-INDEX.md`.

## 7. R3 (reports) contents

Existing: `MASTER-INSTRUCTIONS.md`, `PROJECT-CONTEXT.md`, `SESSION-STATE.md`, `AUDIT-RULES.md`, `AUDIT-REPORT.md`, `EXECUTION-PLAN.md`, `TOKEN-CONTROL.md`, `ACCEPTANCE-CRITERIA.md`, `GITHUB-PR-RULES.md`, `CHANGELOG.md`, `REPOSITORY-INVENTORY.md`, security/rotation/Stage-1 reports, `CREDENTIAL-ROTATION-RUNBOOK.md`, plus the 12-file context package (this set) and `docker-compose.prod.yml` (untracked copy).

## 8. Expected-but-absent (do not assume)

`apps/` (mobile/dashboard), `contracts/` (GraphQL SDL), `backend/internal/{feed,posts,chat,media,ledger,market,dating,moderation,outbox}` packages (logic lives in `internal/api`), `ops` schema, worker, admin API, GraphQL endpoint, WebSocket, FCM, ARB, R2/presign media, `docs/production-guide/evidence/` in R2, CI run for the current source SHA.
