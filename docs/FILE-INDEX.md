# FILE INDEX — NEXUS

**Verified:** 2026-12-09. Source paths are relative to R1 `C:\Users\KoMaw\Documents\nexus`. Spec paths are relative to R2.
Use `SYMBOL-INDEX.md` for exact line numbers; use this file to decide *which* file to open. Do not read a file twice.

## 1. Backend entrypoints

| Path | Type | Module | Responsibility | Spec | Tests |
|---|---|---|---|---|---|
| `backend/cmd/api/main.go` | Go | cmd/api | HTTP server bootstrap; config `FromEnv`, store, routes | 02 | — |
| `backend/cmd/migrate/main.go` | Go | cmd/migrate | One-shot migration runner; env `MIGRATIONS_URL`, `MIGRATIONS_DIR` | 02/03 | — |
| `backend/go.mod` | Go mod | — | Module `nexus/backend`, `go 1.26.0` | 02 (drift C-9) | — |

## 2. `backend/internal/api` — 20 source files

Every handler is a method on `*Server`; routes are registered in `server.go:102–173`. Public routes: register, device-login, recover, recover/confirm, email-verify aliases, refresh, social start/callback/telegram, health. All others require Bearer auth.

| Path | Responsibility | Key routes | Spec | Related tests |
|---|---|---|---|---|
| `auth.go` | Register, device login, email recovery/rebind, refresh, `/me`, session issue, Auto-Code | `/auth/*`, `/me` | 04 auth; 08 §3 | `device_login_test`, `email_recovery_test`, `integration_test` |
| `server.go` | Routes, CORS (dev), IP/user rate limit, auth middleware, request log, health/ready | all | 05, 09 | `cors_test`, `sentry_test`, `security_pentest_prep_test` |
| `social.go` | Posts create/list/get, friends, reactions, comments | `/posts*`, `/friends` | 04/05 | scaffold/unit/integration suites |
| `chat.go` | Threads create/list, messages post/list | `/chat/*` | 04/05 | scaffold/unit/integration suites |
| `whisper.go` | Whisper requests, channels, accept/decline, TTL messages | `/whisper*` | 04 chat; prototype | `whisper_channels_test`, unit suites |
| `dating.go` | Dating profile, radar, swipe, whisper send/read | `/dating/*`, `/radar` | 04/05, 08 (18+) | integration suites |
| `market.go` | Products, orders, seller info, ratings | `/market/*` | 04/05 | scaffold/unit suites |
| `coins.go` | Balance, signed top-up, ledger view, dev top-up (OTP_DEBUG only, 404 otherwise) | `/coins/*` | 11 | payments/unit suites |
| `payments.go` | Payment intents create/get, payment webhook | `/payment*` | 11, 14, D-021 | `payments_test` |
| `subscriptions.go` | Plans, current subscription, create/cancel, feature check, Stripe webhook dispatch | `/subscriptions*`, `/webhooks/stripe` | 11 (conflict C-6) | `payments_test` |
| `notifications.go` | List, mark read, mark all read | `/notifications*` | 04/12 | unit suites |
| `moderation.go` | Birth date, reports, blocks list/create/delete | `/me/birthdate`, `/reports`, `/blocks*` | 08, 13 | `moderation_test` |
| `dsr.go` | Data-subject export request/status/download, delete request/confirm | `/dsr/*` | 08 privacy | `dsr_test` |
| `uploads.go` | Local image upload and file serving | `/uploads`, `/uploads/{file}` | 04 media, 08 | `uploads_test` |
| `attest.go` | Attestation nonce and verification | `/auth/attest*` | 08, D-023 | `attest_test` |
| `social_login.go` | OAuth start/callback (provider), Telegram callback, links list/unlink | `/auth/social/*` | 04 | `social_login_test` |
| `profiles.go` | Profile get/update | `/profile` | 04/06 | `profile_tabs_test` |
| `phone.go` | Phone helpers/validation | (used by auth) | 04 | `phone_test` |
| `errors.go` | JSON error envelope helpers | all | 05 errors | coverage suites |
| `helpers.go` | Request/response + normalization helpers (`readJSON`, `trimLimit`, `normalizePhone`) | all | 05 | coverage suites |

Test files in this package: 23 (see `TEST-EVIDENCE-INDEX.md`).

## 3. Other `backend/internal` packages (25 source files)

| Path | Responsibility | Spec | Tests |
|---|---|---|---|
| `attest/attest.go`, `attest/devcheck.go` | Play Integrity / DeviceCheck verifiers | 08, D-023 | `attest_test`, `devcheck_test` |
| `auth/jwt.go` | HS256 sign/verify, TTLs, claims, subject parse | 08 §3.1 | `jwt_test` |
| `config/config.go` | Env load/validate; device-secret fallback to JWT | 02, 08 | `config_test` |
| `covergate/` | 80% coverage gate | 13 | `gate_test` |
| `crypto/crypto.go`, `masterkey.go`, `awskms.go`, `gcpkms.go`, `http.go` | AEAD Encrypt/Decrypt/Rewrap providers | 08, D-023 | `crypto_test` |
| `email/email.go` | Outbound email (recovery codes) | 04 | `email_test` |
| `gauth/token.go` | Google ID-token verification | 04 | `token_test` |
| `observability/` (7 files) | Prometheus metrics, Sentry, OTel tracing, pgx/redis hooks | 09/10 | 4 test files |
| `payments/payments.go`, `stripe.go`, `subscription.go` | Intents, Stripe types/webhooks, subscriptions | 11 | 3 test files |
| `ratelimit/ratelimit.go` | Fixed-window limiter | 05/08 | `ratelimit_test` |
| `socialprov/socialprov.go` | Social provider registry | 04 | `socialprov_test` |
| `store/store.go`, `notifications.go`, `subscriptions.go` | pgx pools (social/dating), `Migrate`, stores | 02/03 | `store_test` |

## 4. Migrations (`migrations/`)

Applied order is lexical. Tracked state matters: 012–017 are untracked in R1; 001 and 009 are modified.

| File | Purpose | Tracked | Spec |
|---|---|---|---|
| `001_social.sql` | `social` schema, users, posts, chat base | modified | 03 |
| `002_dating.sql` | `dating` schema; PostGIS `geography(Point,4326)`; RLS | yes | 03 |
| `003_market_ledger.sql` | `market` + `ledger` schemas | yes | 03/11 |
| `004_chat.sql` | Chat tables | yes | 03 |
| `005_social_logins.sql` | `identity` schema, social logins | yes | 03 |
| `006_moderation.sql` | Reports/blocks | yes | 03 |
| `007_payments.sql` | Payments tables | yes | 03/11 |
| `008_subscriptions.sql` | Subscriptions | yes | 03/11 |
| `009_seed_demo_data.sql` (+ `.bak`) | Demo seed | modified | 09 |
| `010_notifications.sql` | Notifications | yes | 03 |
| `011_market_categories.sql` | Categories | yes | 03 |
| `012_whisper_channels.sql` | Whisper channels | **untracked** | 03 |
| `013_tachilek_seed.sql` | Township seed | **untracked** | 03 |
| `014_tachilek_radar_seed.sql` | Radar seed | **untracked** | 03 |
| `015_device_auth.sql` | `device_id`, `auto_code_hash`, unique device index | **untracked** | 03/08 |
| `016_email_recovery.sql` | `email` + unique lower(email) | **untracked** | 03/08 |
| `017_ledger_posting.sql` | Ledger posting design (~1,065 lines) | **untracked** | 03/11; S-01 |

## 5. Mobile (`mobile/`)

| Path | Responsibility | Spec | Tests |
|---|---|---|---|
| `lib/main.dart` | `NexusApp`, `AuthGate` → shell | 06 | `widget_test` |
| `lib/shell.dart` | `NexusShell` tabs (IndexedStack + NavigationBar), notifications | 06 | `widget_test` |
| `lib/screens.dart` | Social, Dating (radar/cards/whisper/age gate), Market, Chat screens | 06/21 | `widget_test` |
| `lib/login.dart`, `lib/auth_screens.dart` | Login, recovery, signup | 06 | `login_test` |
| `lib/state.dart` | `AuthController` (login/register/recovery), `MarketFilters`; in-memory access token | 06 | `api_test` |
| `lib/api.dart` | `NexusApi` REST client + models + `ApiError` | 06 | `api_test` |
| `lib/api/attest.dart` | Attestation client | 06/08 | — |
| `lib/device_identity.dart` | Device id generation/persistence (`nx-<slug>-<144-bit>`) | 06/08 | — |
| `lib/social_login.dart`, `lib/phone.dart`, `lib/paywall.dart`, `lib/profile_page.dart`, `lib/profile_settings.dart`, `lib/dating_ui.dart`, `lib/theme.dart`, `lib/widgets.dart` | UI pieces, theme tokens, states | 06/21 | `social_login_test`, `phone_test`, `widget_test` |
| `pubspec.yaml` | Deps: riverpod, http, sentry, device_info_plus, shared_preferences, image_picker; SDK ≥3.5 | 06 | — |
| `android/app/src/main/AndroidManifest.xml` | No `allowBackup`/`dataExtractionRules` | 06/08 | — |
| `test/*.dart` | 5 test files | 13 | — |

## 6. Infra, CI, tooling

| Path | Responsibility | Spec |
|---|---|---|
| `Dockerfile.api`, `Dockerfile.web` | Images | 09 |
| `docker-compose.yml`, `docker-compose.prod.yml`, `compose.yaml` | Dev/prod stacks: db, redis, migrate, api, web, prometheus, alertmanager, grafana, exporters, caddy | 09 |
| `deploy/Caddyfile` | Edge (conflict C-14) | 09 |
| `deploy/init-roles.sql`, `init-roles.sh` | DB roles/grants | 03 |
| `deploy/grafana/`, `deploy/prometheus/` | Dashboards/scrape | 10 |
| `.github/workflows/ci.yml`, `release.yml` | CI + release | 09/13 |
| root `ci.yml` | Duplicate (C-12) | — |
| `Makefile` | bootstrap/migrate/run/test/gate/test-flutter/build | 02 |
| `scripts/bootstrap.sh`, `migrate.sh`, `backup.sh`, `dr_drill.sh` | Setup/migrate/backup/DR | 02/09/10 |
| `scripts/collect_evidence.py`, `generate_assets.py`, `seed_ui_demo.sql` | Evidence/assets/demo | 13 |
| `e2e/k6/` | Load tests | 13 |
| `evidence/` | Historical outputs (not re-verified) | 13 |
| `docs/ARCHITECTURE.md`, `READINESS.md`, `MASTER_PLAN_STATUS.md`, `STORE_COMPLIANCE.md`, `PAYMENT_CERT.md`, `DSR_DESIGN.md`, `PENTEST_SCOPE.md`, `PHASE_D_RECON.md` | As-built records | — |

## 7. Specs (`R2`)

`AGENTS.md`, `docs/production-guide/00…16`, prototype `nexus-social-shell-v16.html` (and v6–v15 history), v7 gap report, upgrade plan, v15 blueprint, usability sheet. Full table: `SPECIFICATION-INDEX.md`.
