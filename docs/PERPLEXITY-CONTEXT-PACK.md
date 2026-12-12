# PERPLEXITY CONTEXT PACK — NEXUS

Compact, repository-grounded context for Perplexity Pro Computer sessions.
Generated 2026-12-09. Read once per session; then open only the files the task names.
Internal handoff remains `SESSION-STATE.md`; this pack adds external-agent context and does not replace approved specs.

Read order: this pack → `AGENTS.md` §3 (invariants) and §14 (priorities) → `docs/production-guide/00-INDEX.md` §4 (decisions) → the single task-specific guide part → only the source files listed for that task.

---

## 0. Repository map (do not conflate)

| Ref | Path | Identity | State |
|---|---|---|---|
| **R1 source** | `C:\Users\KoMaw\Documents\nexus` | `main` @ `85539970ce84cd1518910bf54ac7f2d98432a148` (NexusHub remote; inaccessible/unverified) | 182 staged deletions (.env, .env.sms-test, 180 Chrome files), 135 modified, 25 untracked. Implementation lives in this worktree, not in GitHub |
| **R2 specs** | `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab` | `main` @ `691f456927cfcf053e17352fbf242494a878f455` (SSH `NexusAppBuilder/Nexus-Platform-9a304783`) | 14 guide files modified-but-uncommitted; `NEXUS-AGENT-EXECUTION/` untracked (nested repo) |
| **R3 reports** | `R2/NEXUS-AGENT-EXECUTION/` | own repo, `main` @ `c7d79fa8b92d3e962472bf6a885b26e2e29b4a47` (public `cmasoftwarecom-cell/Nexus`) | dirty; context-package files untracked/uncommitted |
| **Public GitHub** | `github.com/cmasoftwarecom-cell/Nexus` | same as R3 | **40 files: `.gitkeep` scaffolds + reports. NO source code.** Do not audit it as the codebase |

**Handoff blocker B-1:** the only GitHub-visible repo contains no implementation; R1's implementation is uncommitted (135 modified / 25 untracked). Perplexity cannot read the real code from GitHub until the owner commits and pushes R1 (owner action; not authorized in this round).

Nested git repos inside R1 (untouched, out of scope): `NexusHub/`, `Nexus-SuperApp-/`, `.github/NexusHub/`.

**Context package (read one level deeper only when needed):** `PROJECT-CONTEXT.md` (entry point) · `SPECIFICATION-INDEX.md` (which doc governs what; C-1…C-15) · `REPOSITORY-INVENTORY.md` (what exists) · `FILE-INDEX.md` (path → responsibility) · `SYMBOL-INDEX.md` (verified file:line) · `REQUIREMENT-IMPLEMENTATION-MATRIX.md` (requirement → status) · `TECHNICAL-DEPENDENCY-MAP.md` (build order) · `MASTER-ENGINEERING-BACKLOG.md` (NX-01…NX-16) · `TEST-EVIDENCE-INDEX.md` (executed vs unverified) · `PERPLEXITY-PHASE-PROMPTS.md` (Phase 0–8 prompts) · `SESSION-STATE.md` (handoff).

---

## 1. Project identity

Nexus is a Myanmar-first social + local-business super-app with four surfaces: social feed, chat/whisper, dating (18+), and market/business tools. Android is the launch platform; iOS is out of scope. UI is Myanmar-first with English fallback.

- **Mobile:** Flutter/Dart (Riverpod, `http`, Sentry, `device_info_plus`, `shared_preferences`, `image_picker`).
- **Backend (as built):** one Go binary `cmd/api`, stdlib `net/http`, REST/JSON, pgx v5, Redis. JWT HS256.
- **Data:** PostgreSQL 16 + PostGIS; schemas `social`, `dating`, `market`, `ledger`, `identity`; Redis for OTP/whisper TTL; local disk uploads.
- **Target (approved, not built):** GraphQL BFF + social/dating/worker services, Flutter Web admin dashboard, R2 object storage, Nginx/Caddy edge, FCM. See `01-PRODUCT-ARCHITECTURE.md`, `04-BACKEND.md`, `05-API-CONTRACT.md`.
- **Toolchain actual:** `go.mod` `go 1.26.0`; Flutter SDK `>=3.5.0 <4.0.0` (owner local 3.50.1); Go 1.27.x is the guide's CI pin (drift C-9).

---

## 2. Authoritative sources

Spec root: `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab\`

| Document | Status | Scope | Key sections |
|---|---|---|---|
| `AGENTS.md` (615 lines) | **Normative** (owner-controlled, 2026-12-06) | Precedence, invariants, commands, security rules, DoD, priorities | §0, §3, §6, §9, §12, §14 |
| `docs/production-guide/00-INDEX.md` (349) | Approved | Decision register D-001…D-023, invariants, env matrix, DoD | §4 (98–120), §5 (147–176), §10 (284–297), §11 (298–317) |
| `01-PRODUCT-ARCHITECTURE.md` (478) | Approved | Tiers, topology, ADRs, NFRs | — |
| `02-DEVELOPMENT.md` (587) | Approved | Layout, local setup, migrations | — |
| `03-DATABASE.md` (1621) | Approved | DDL 012–019 target, roles, RLS, triggers | — |
| `04-BACKEND.md` (1119) | Approved | Auth, feeds, chat, media, ledger, outbox | — |
| `05-API-CONTRACT.md` (983) | Approved | GraphQL SDL, errors, pagination, rate limits | — |
| `06-FLUTTER-APP.md` (706) | Approved | App architecture, offline, tier gating, signing | — |
| `07-SUPER-DASHBOARD.md` (765) | Approved; **stack superseded by D-022** (Flutter Web) | Modules, RBAC, audit | — |
| `08-SECURITY-PRIVACY.md` (536) | Approved | Threat model, token model, privacy, CSAM | §3.1 (60–63), §3.3 (79), §3.4 (86) |
| `09-INFRASTRUCTURE-CICD.md` (1152) | Approved | Nginx, systemd, CI, blue/green | — |
| `10-OPERATIONS-RUNBOOKS.md` (1231) | Approved | SLOs, alerts, runbooks | — |
| `11-MONETIZATION-LEDGER.md` (670) | Approved | Points, vouchers, boosts, reconciliation | — |
| `12-ANALYTICS-GROWTH.md` (580) | Approved | Events, KPIs, privacy thresholds | — |
| `13-QA-RELEASE-GATES.md` (471) | Approved | G0–G8, test matrix, evidence | — |
| `14-APP-STORE-LAUNCH.md` (413) | Approved | Play/App Store procedure, D-021 adapter | §0, §10 |
| `15-LAUNCH-POSTLAUNCH.md` (421) | Approved | T−21→T+30, go/no-go | — |
| `16-PERPLEXITY-GUIDE.md` (1251) | Operational (Myanmar) | How to run Perplexity sessions; Phase 0–8 prompts | §4–§12 |
| `NEXUS-v7-PRODUCTION-SPEC-GAPS.md` | Partially superseded | B1–B5 decisions; **B3 void (D-004)** | B1, B2, B4, B5 |
| `Nexus Production Upgrade Plan — Premium Android.md` | Approved plan | Phases 0–8, performance targets | — |
| `nexus-social-shell-v16.html` | **Frozen UX reference** | Screens/copy/states; never ship as code | — |
| R1 `docs/ARCHITECTURE.md`, `READINESS.md`, `MASTER_PLAN_STATUS.md`, `STORE_COMPLIANCE.md`, `PAYMENT_CERT.md`, `DSR_DESIGN.md`, `PENTEST_SCOPE.md`, `PHASE_D_RECON.md` | As-built records (not specs) | Current architecture and historical gate claims | — |

Ratified decisions that constrain all work: D-001 (Go/PG), D-002 (schemas), D-003 (GraphQL BFF only public API), D-004 (Firebase void), D-005 (dating isolation/18+), D-006 (no lat/lng), D-007 (double-entry points), D-010 (1 phone/account, 1 migration/30d), D-013 (ARB l10n), D-019 (15-min access + rotating refresh), D-020, D-022 (dashboard = Flutter Web), D-023 (GCP KMS + Play Integrity). **D-021 (store payments) is open and blocks launch.**

---

## 3. Approved product scope

Free tier: feed (For You/Nearby), posts (Feeling/Photo/Nearby), chat, profile, groups, events, referrals, 18+ dating. Business tier adds: business composer, points wallet, paid business posts, boosts, page verification, business page tools.

Contractual invariants (INV-01…INV-12, `AGENTS.md §3` / `00-INDEX §11`): exactly 3 free composer kinds; business tab always present for business tier; no points UI on free; business posts Nearby-only; price = `round(reach_km × 10)` with 0.4/0.8/1.5 km → 4/8/15; insufficient balance blocks posting; verification 10,000 MMK / boost 50 points; township-level location only; growth features tier-free; one phone ↔ one account with 30-day migration limit and 24h cancel; dating = 3 openers / 7-day dormancy / remote-configurable; dating 18+ server-enforced. System invariants S-01…S-08 (`AGENTS.md §3`): ledger double-entry, no coordinates, server-verified auth with rotating refresh, schema isolation, audited admin, forward-only migrations, no secrets, commit SHA + CI evidence for "done".

---

## 4. Prototype reference

`nexus-social-shell-v16.html` (R2 root). Approved UX floor, not production code. Verified top-level screen ids (22): `auth`, `register`, `device-blocked`, `home` (+`feedScroll`), `chats`, `chat`, `profile`, `discover`, `discover-nearby`, `business`, `business-page`, `business-claim`, `group`, `settings`, `privacy`, `dating`, `dating-config`, `device-migration`, `infra-panel`, `localization`, `moderation`.

Flutter mapping (R1 `mobile/lib`): `login.dart` (LoginScreen), `auth_screens.dart` (RecoveryScreen, SignupScreen), `main.dart` (AuthGate → NexusShell), `shell.dart` (IndexedStack + NavigationBar; NotificationsScreen), `screens.dart` (SocialScreen, DatingScreen + radar/cards/whisper/age-gate, MarketScreen, ChatScreen), `profile_page.dart`, `profile_settings.dart`, `paywall.dart`, `dating_ui.dart`, `social_login.dart`, `phone.dart`, `theme.dart`, `widgets.dart`, `state.dart`, `api.dart`, `api/attest.dart`, `device_identity.dart` (17 files).

---

## 5. Actual vs target architecture

| Concern | Target (approved) | Actual (R1 worktree) |
|---|---|---|
| Public API | GraphQL BFF only; REST for auth/media/health (D-003) | **REST only**, 78 routes, stdlib `net/http`; no GraphQL, no `/graphql` |
| Services | one module → `bff`, `social`, `dating`, `worker`, `admin`, `seed` | one binary `cmd/api` + `cmd/migrate`; domain logic in `internal/api` |
| Realtime | WebSocket subscriptions | **none** (no websocket code; chat is REST) |
| Dashboard | Flutter Web `apps/dashboard` (D-022) | **absent** in R1; `.gitkeep` only in public repo |
| Data layer | schemas identity/social/dating/market/ledger/ops + RLS + triggers | schemas social/dating/market/ledger/identity exist in migrations; **no `ops` schema**; dating RLS present |
| Media | presign → R2 → worker re-encode/scan | local disk upload + `/uploads/{file}` |
| Edge | Nginx + Cloudflare | **Caddy** (+ Prometheus/Alertmanager/Grafana) in `docker-compose.prod.yml` |
| Mobile | Flutter Android-first, offline queue, FCM, ARB | Flutter UI present; **no offline queue, no FCM, no ARB** |
| Ledger | dedicated double-entry package + `ops` | no ledger package; coins logic in `internal/api/coins.go`; migration `017_ledger_posting.sql` untracked/unapplied |

---

## 6. Implementation reality

Labels: I = implemented (static), P = partial, M = missing; verification: S = static only, R = runtime-verified this engagement, C = CI-verified (none confirmed for current SHA).

| Area | Status | Evidence |
|---|---|---|
| Register / device login / refresh | I, R (7/7 auth tests, Round 2) | `internal/api/auth.go`; **F-1 critical flaw** |
| Email recovery + rebind | I, R (Round 2) | `auth.go` recover/confirm; rebind does not kill sessions |
| Google/Telegram social login | I, S | `social_login.go`, `internal/gauth`, `internal/socialprov` |
| Profile / me / birthdate / adult flag | I, S | `profiles.go`, `auth.go handleMe` |
| Posts / feed / reactions / comments | I, S | `social.go`; no cursor-pagination proof |
| Chat threads/messages | I, S | `chat.go`; REST only, no WS |
| Whisper (TTL self-destruct) | I, S | `whisper.go`; Redis TTL |
| Dating radar/swipe/age gate | I, S | `dating.go`, `screens.dart` age gate; 18+ server attestation needs proof |
| Market products/orders/ratings | I, S | `market.go` |
| Coins/top-up/ledger view | I, S | `coins.go`; dev top-up gated by `OTPDebug` (404 in prod) |
| Payments (Stripe/generic webhook) | I, S | `payments.go`, `internal/payments`; **D-021 open** |
| Subscriptions/entitlements | I, S | `subscriptions.go`; D-014 says manual settlement at launch (conflict) |
| Notifications | I, S | `notifications.go`, `store/notifications.go`; no FCM worker |
| Moderation/reports/blocks | I, S | `moderation.go` |
| DSR export/delete | I, S | `dsr.go` + tests |
| Uploads | P | local disk, no EXIF strip/R2/scan |
| Attestation (Play Integrity/DeviceCheck) | P | `attest.go`; dating gate only; needs D-023 credentials |
| Rate limiting | P | one 120/min per-IP bucket; guide wants 10/min + 60/h |
| Ledger double-entry (S-01) | P/missing | migration 017 untracked; no ledger package; unverified |
| Super Dashboard | M | absent |
| Flutter app UI | P | 17 lib files, 5 test files; no device/emulator build this engagement |
| Localization (ARB) | M | no `.arb`, no `AppLocalizations` |
| Offline/FCM/media pipeline | M | no queue, no FCM, no presign |
| Infra | I, S | Dockerfile.api/.web, compose dev+prod, Caddy, Grafana stack, init-roles, backup/DR scripts |
| CI | I, S | `.github/workflows/ci.yml` + `release.yml`; duplicate root `ci.yml`; no run verified for current SHA |
| Migrations | P | 001–017 files; 012–017 **untracked**, 001/009 **modified**; two runners with different semantics |

Test inventory: 41 Go test files, 5 Dart test files. Executed evidence this engagement: `go test ./internal/api -run 'TestEmailRecovery|TestDeviceLogin'` → 7 passed (disposable PG16+Redis, R1 worktree, Round 2). Historical claims (`READINESS.md`, 2026-11-07: 85.7% coverage, 24 Flutter tests) are **not re-verified**.

---

## 7. Critical risks (active, evidence-backed)

- **P0-A Handoff impossible:** public GitHub repo has no source; R1 has 135 modified + 25 untracked files. No Perplexity code session can start from GitHub.
- **P0-B F-1 device auth:** device login authenticates on `device_id` alone (`auth.go:177–192`); `auto_code_hash` is written (134, 304) and never compared. `(device_id, phone)` = full account takeover; 144-bit id stored in `SharedPreferences` eligible for Android backup; no revocation (`jwt.go`, `auth.go`).
- **P0-C Money integrity:** migration `017_ledger_posting.sql` untracked/unapplied; no ledger package; S-01 double-entry unverified; Stripe + coins UI live in-app while **D-021 is open** (Play Payments/Apple 3.1.1).
- **P0-D Secrets:** local `.env` and `.env.sms-test` still exist on disk (untracked); R1 `origin` URL still embeds a GitHub PAT that returns 401 (revoked but present); C-01 JWT, C-02 payment, C-03/C-04 DB rotations open; runbook §4.1/§4.4 factually wrong about device rebinding.
- **P1-E Sessions:** access 24 h, refresh 30 d JWT, no rotation/reuse-burn/denylist (`jwt.go:16`, `auth.go:353`); rebind leaves old tokens valid.
- **P1-F Contract drift:** REST monolith vs D-003 GraphQL BFF and service topology; dashboard absent vs D-022; `ops` schema absent.
- **P1-G Privacy:** plaintext email with unique lower(email) index (`016:4–7`) vs S-02 hashed email; local uploads (no EXIF strip/scan); device id in backup-eligible prefs; no ARB l10n vs D-013.
- **P1-H Migration governance:** 012–017 untracked; 001/009 modified; `cmd/migrate` (env-only, records applied filenames) vs `scripts/migrate.sh` (psql, re-applies all) disagree; AGENTS §6.3 subcommands (`version/up/down`) do not exist.
- **P1-I Rate limits / XFF:** single 120/min bucket (`server.go:285`), trusts first `X-Forwarded-For`; guide 10/min + 60/h.
- **P1-J CI evidence:** workflows exist but no green run for `8553997` or the worktree; root `ci.yml` duplicate may confuse.
- **P2-K** Environment drift: env vars unprefixed (`DATABASE_URL`, `JWT_SECRET`, `DEVICE_AUTH_SECRET`) vs AGENTS §9 `NEXUS_` prefix; Go 1.26 vs 1.27; Flutter 3.47 vs ≥3.5.

---

## 8. Database and security state

Migrations (R1 `migrations/`): `001_social` (tracked, **modified**), `002_dating`, `003_market_ledger`, `004_chat`, `005_social_logins`, `006_moderation`, `007_payments`, `008_subscriptions`, `009_seed_demo_data` (tracked, **modified**, `.bak`), `010_notifications`, `011_market_categories`, `012_whisper_channels` (untracked), `013_tachilek_seed` (untracked), `014_tachilek_radar_seed` (untracked), `015_device_auth` (untracked), `016_email_recovery` (untracked), `017_ledger_posting` (untracked). Applied state is **unknown** for any shared DB; Round 2 applied 001–016 to a disposable DB only.

Key DDL facts: `015` adds `device_id text`, `auto_code_hash text NOT NULL DEFAULT ''`, partial unique `uniq_users_device_id`; `016` adds plaintext `email` + `uniq_users_email` (S-02 conflict); `002` requires PostGIS (`geography(Point,4326)`); dating RLS via `app.dating_access`; `deploy/init-roles.sql` creates `nexus_social`/`nexus_dating`.

Auth/session state: HS256, issuer `nexus`, `sub`+`typ` only, no `sid/jti/kid`; access 24 h, refresh 30 d; no rotation/denylist; recovery OTP 6 digits/10 min/single-use/constant-time; `phone_verified=true` at registration with no phone proof; `DEVICE_AUTH_SECRET` falls back to `JWT_SECRET` (`config.go:210–215`).

---

## 9. Engineering task queue (dependency order)

| ID | Pri | Task | Depends on | Acceptance |
|---|---|---|---|---|
| NX-01 | P0 | Source consolidation: owner commits/uploads R1 (135 M, 25 ??), excludes `.env*`, pushes to an accessible repo | owner authorization | Perplexity can read code at a named SHA; no secrets in history |
| NX-02 | P0 | F-1 remediation per Stage 1 Round 3 design (proof-of-possession + nonce + revocation) | NX-01; owner options D-1…D-3 | phone+device_id alone rejected; replay/expiry/revocation tests green |
| NX-03 | P0 | Ledger review: authorize/inspect 017, double-entry + idempotency + no-negative tests, disable dev top-up in prod | NX-01; D-021 | S-01 concurrency test green; balances reconciled |
| NX-04 | P0 | Payments/store decision D-021; reconcile Stripe/coins UI with Play policy | owner decision | written decision + code/CTA alignment |
| NX-05 | P0 | Secret closure: scrub embedded PAT from R1 `.git/config`, remove local `.env*` after rotation, rotate C-01/C-02/C-03/C-04, correct runbook | owner | old creds 401; new creds work; runbook matches code |
| NX-06 | P1 | Phase 0 baseline: PRODUCTION-AUDIT, gap analysis, roadmap, budgets, gates from **actual commands** | NX-01 | evidence/phase0-baseline.md with SHA + outputs |
| NX-07 | P1 | Session hardening: 15-min access, sid/epoch denylist, opaque rotating refresh, rebind invalidation, 1/30d + 24h cancel + audit | NX-02 | negative matrix + concurrency tests |
| NX-08 | P1 | API contract decision: ratify REST or build GraphQL BFF (D-003) | owner | decision recorded; client contract matches |
| NX-09 | P1 | Migration governance: track 012–017, reconcile 001/009, one runner, fresh-migrate evidence | NX-01 | fresh DB 001→latest applies clean |
| NX-10 | P1 | Dashboard (Flutter Web, D-022) with RBAC via admin API | NX-06 | widget + integration + RBAC denial test |
| NX-11 | P1 | CI: ensure GitHub runs workflows for the real repo; evidence per commit; remove root `ci.yml` duplicate | NX-01 | green run URL tied to SHA |
| NX-12 | P1 | Privacy: hash email (S-02), no lat/lng audit, EXIF strip/R2 presign, analytics <20 suppression | NX-06 | grep + integration proofs |
| NX-13 | P2 | Flutter: secure storage, offline queue, FCM, ARB l10n, `allowBackup=false`, paywall compliance | NX-02, NX-04 | device journey + tests |
| NX-14 | P2 | Ops: rate limits 10/min+60/h, XFF trust behind Caddy, alerts, backup/restore + DR drill evidence | NX-11 | load + restore evidence |
| NX-15 | P2 | Media pipeline: presign, re-encode, scan, thumbnails | NX-12 | byte-path + EXIF tests |
| NX-16 | P3 | Performance budgets: feed p95, startup, FPS, thumbnails on named device | NX-06 | measured evidence per §13 |

Phase mapping: NX-01…NX-05 are integrity/security prerequisites (allowed before Phase 0); NX-06 = Phase 0; NX-07/NX-09/NX-11/NX-12 = Phase 1–4; NX-10/NX-13 = Phase 3; NX-14/NX-15 = Phase 5–7; NX-16 = Phase 3/7. Preserve the approved Phase 0→8 order after NX-06.

---

## 10. Verification commands (actual syntax)

Prerequisites: Go with `go.mod` 1.26; Flutter SDK ≥3.5; PostgreSQL 16 + PostGIS; Redis 7. Owner Windows host has **no** docker/psql/make/python on PATH; PG16 binaries at `C:\Program Files\PostgreSQL\16\bin`; a WSL Redis can be used on a non-dev port.

```bash
# backend build + unit tests
cd backend && go build ./... && go test ./... -count=1

# integration (dedicated DB + Redis; test reset calls FlushDB — never point at dev Redis)
# env: TEST_SOCIAL_URL, TEST_DATING_URL, TEST_REDIS_ADDR
go test -tags=integration ./... -count=1

# migrations: the binary takes env only (no version/up/down subcommands)
MIGRATIONS_URL=postgres://... MIGRATIONS_DIR=../migrations go run ./cmd/migrate
bash scripts/migrate.sh        # psql runner; re-applies every *.sql (no applied-tracking)

# mobile
cd mobile && flutter pub get && flutter analyze && flutter test

# repo sanity (if scripts exist in the checked-out snapshot)
bash scripts/bootstrap.sh
```

Do not run with `OTP_DEBUG=1` outside development (dev top-up endpoint returns 404 when off). Never print env values or tokens.

---

## 11. Evidence references

- R1 HEAD `8553997` "fix(deploy): wire device and email secrets into the prod stack"; R2 HEAD `691f456`; R3 HEAD `c7d79fa`.
- Runtime: Round 2 auth suite 7/7 on disposable PG16.15 + Redis (`STAGE1-ROUND2-REPORT.md`); environment destroyed afterwards.
- Static (historical, not re-verified): `evidence/logs/go-tests-final.log`, `evidence/coverage.out`, `READINESS.md` (2026-11-07), `docs/MASTER_PLAN_STATUS.md` (2026-11-08).
- F-1 analysis: Stage 1 Round 3 report (chat, 2026-12-09); runbook discrepancy at `CREDENTIAL-ROTATION-RUNBOOK.md:98,150–151`.
- No CI run ID is associated with the current source state.

---

## 12. Current session handoff

- Stage 1 credential work is in progress; Round 2 closed C-06 revocation (401) and the C-01 recovery→rebind runtime test; Round 3 delivered the F-1 design (awaiting owner decisions D-1…D-3).
- This round (context preparation) is read-only except this pack; no source, spec, index, remote, or migration was modified.
- Authorized next work: owner decisions on F-1 (A2 recommended), source consolidation (NX-01), D-021, and Phase 0 baseline.
- Not authorized: commits/pushes, migration execution (incl. 017), credential rotation by the agent, production DB access, Parts C/D/E.
- First Perplexity session must be **Phase 0 only**, and only after NX-01 gives it readable source; otherwise it must return `BLOCKED: source not accessible at a stable SHA`.

---

## Appendix A — Read targets (compact index)

- Auth: `backend/internal/api/auth.go`, `internal/auth/jwt.go`, `internal/config/config.go`, `internal/api/server.go`, `internal/api/device_login_test.go`, `internal/api/email_recovery_test.go`, `internal/api/integration_test.go`.
- Mobile identity: `mobile/lib/device_identity.dart`, `mobile/lib/api.dart`, `mobile/lib/state.dart`, `mobile/lib/main.dart`, `mobile/lib/shell.dart`.
- Money: `internal/api/coins.go`, `internal/api/payments.go`, `internal/payments/{payments,stripe,subscription}.go`, `migrations/003_market_ledger.sql`, `migrations/017_ledger_posting.sql`.
- Social/chat/dating: `internal/api/{social,chat,whisper,dating,market,moderation,notifications,dsr,uploads,attest}.go`.
- Schema: `migrations/001…017`, `deploy/init-roles.sql`.
- Infra: `Dockerfile.api`, `Dockerfile.web`, `docker-compose.yml`, `docker-compose.prod.yml`, `deploy/`, `.github/workflows/{ci,release}.yml`, `scripts/`.
- Specs: `docs/production-guide/00…16`, `AGENTS.md`, prototype v16.

## Appendix B — Phase 0–8 prompt skeleton

Every session prompt carries: Goal, Scope in/out, Constraints, Acceptance tests, Evidence, Stop conditions; attaches this pack + one guide part + the named source files; forbids full-repo dumps. Phase-specific text lives in `PERPLEXITY-PHASE-PROMPTS.md`; `16-PERPLEXITY-GUIDE.md` §4–§12 is the workflow reference.
