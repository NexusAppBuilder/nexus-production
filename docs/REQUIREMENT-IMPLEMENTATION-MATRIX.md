# REQUIREMENT → IMPLEMENTATION MATRIX — NEXUS

**Verified:** 2026-12-09 against R1 worktree (HEAD `8553997` + uncommitted changes), R2 specs, R3 reports.
**Rule:** a requirement is "done" only with commit SHA + executed test/CI evidence (`AGENTS.md §12`). Nothing in this table is "done" — no CI run exists for this tree.
**Status legend**

| Status | Meaning |
|---|---|
| `RV` | Runtime-verified in this engagement (executed against a disposable DB/Redis) |
| `IS` | Implemented, statically verified by reading code; not executed here |
| `P` | Partial — some code exists but the requirement is not fully met |
| `M` | Missing — no implementation found |
| `V` | Violated — implementation contradicts a normative rule |
| `U` | Unverified — code path exists but the enforcement point could not be confirmed |

Evidence paths are relative to R1 (`C:\Users\KoMaw\Documents\nexus`) unless prefixed `R2:`. Line numbers are from `SYMBOL-INDEX.md` (verified).

---

## 1. Product invariants (`AGENTS.md §3`, `R2:docs/production-guide/00-INDEX.md §11` 298–317)

| ID | Requirement | Enforcement point required | Implementation evidence | Test evidence | Status | Gap / task |
|---|---|---|---|---|---|---|
| INV-01 | Free-tier composer = Feeling, Photo, Nearby only | Client tier state + server `kind` allowlist | Composer UI in `mobile/lib/screens.dart` (`SocialScreen` 18); server post create `social.go:54` | none executed | `U` | No verified server `kind` allowlist; no tier state model. → NX-13 |
| INV-02 | Business tier always exposes Business composer | Explicit tier state | No business-tier model; market/subscription code separate (`market.go`, `subscriptions.go`) | none | `M` | Tier entitlement model absent. → NX-13/NX-03 |
| INV-03 | No points UI on free tier | Server `tier` drives UI | Coin UI exists (`coins.go`, `paywall.dart`); no tier-gated hiding verified | none | `P` | Points UI not tier-gated; `paywall.dart` sells coins in-app (also C-6). → NX-04 |
| INV-04 | Business posts only in Nearby | Query filter + DB guard + insert check | `social.go:96` list posts; no verified `is_business` filter | none | `U` | Post model lacks verified business flag/filter. → NX-03 |
| INV-05 | Business post cost = `round(reach_km×10)`; 0.4/0.8/1.5 km → 4/8/15 | Server pricing function only | Boosts/pricing not found in handlers; `017_ledger_posting.sql` untracked | none | `M` | No pricing function verified. → NX-03 |
| INV-06 | Insufficient balance → disable + `POINTS_INSUFFICIENT` | Server reject + UI reflect | Coin handlers `coins.go:16/36/93`; error codes in `errors.go` (not verified for this code) | none | `U` | Error code not verified. → NX-03 |
| INV-07 | Verification 10,000 MMK one-time; boost 50 pts | Server-configured entitlements | `payments.go`, `subscriptions.go` (Stripe), no verification SKU verified | none | `P` | Entitlements not server-configured from spec values. → NX-03/NX-04 |
| INV-08 | Township-level location only; no geo columns | Township FK/string; API validation | Dating uses `geography(Point,4326)` (`migrations/002_dating.sql`); `internal/api/dating.go:142` radar | none | `V` | **Contradicts S-02/INV-08.** Geo coordinates stored. → C-15, NX-12 |
| INV-09 | Groups, referrals, events free for both tiers | No tier check | No groups/events/referrals handlers found | none | `M` | Features absent. → backlog (post-NX-06) |
| INV-10 | One phone ↔ one account; 1 migration/30 d, 24 h cancel | Device binding + DB constraints | Phone unique in `001_social.sql`; rebind on recover `auth.go:302–308` | recovery/rebind path `RV` (7/7) | `P` | No 30-day/24-hour enforcement; rebind does not invalidate old sessions. → NX-07 |
| INV-11 | Dating: 3 openers, 7-day dormancy, remote-configurable | `ops.remote_config` + server logic | Whisper/dating logic `whisper.go`, `dating.go`; no `ops` schema exists (`migrations/`) | none | `P` | Limits not verified as remote-config; no `ops` schema. → NX-03/NX-06 |
| INV-12 | Dating requires 18+ | Server attestation record + gate | `attest.go:32/63`, `moderation.go:72` birth date; attestation verification not verified | none | `P` | No verified gate before every dating mutation. → NX-06 |

## 2. System invariants (`AGENTS.md §3` S-01…S-08)

| ID | Requirement | Implementation evidence | Test evidence | Status | Gap / task |
|---|---|---|---|---|---|
| S-01 | Ledger: balanced double-entry in one transaction; only ledger path writes `ledger.balances`; idempotent; no negative balances | `migrations/003_market_ledger.sql` (schema); `017_ledger_posting.sql` ~1,065 lines **untracked, unapplied**; coin handlers in `api` package reach the DB directly | none; no concurrency test executed | `P` | Posting function not applied or verified; app-layer writes possible. → NX-03 |
| S-02 | No lat/lng/geography; email hashed; analytics <20 suppression | `002_dating.sql` has `geography(Point,4326)`; `016_email_recovery.sql:4` plaintext `email` + unique `lower(email)` | none | `V` | Two direct contradictions (C-5, C-15). → NX-12 |
| S-03 | Tokens verified every request; refresh rotates; reuse burns family; device-key hash binds session | `requireAuth` `server.go:309` verifies HS256; `handleRefresh` `auth.go:354` signs access only, no rotation; `auto_code_hash` written but never read | auth paths `RV` (7/7) | `P` | No rotation/reuse-burn; F-1: device login has no proof. → NX-02/NX-07 |
| S-04 | Services own schemas; social never writes `ledger`/`market` | Single `cmd/api` binary; `internal/api/coins.go` mixes coin/ledger concerns | none | `U` | No service boundary exists to enforce. → NX-08 (depends on C-1/C-2) |
| S-05 | Every admin write audited (actor, before/after, reason, request ID); RBAC server-side | No admin API or dashboard found | none | `M` | Dashboard absent (C-10). → NX-10 |
| S-06 | Migrations forward-only; applied files immutable; expand→contract | 012–017 untracked; 001/009 modified; `scripts/migrate.sh` re-applies all `.sql` with no applied-tracking; `cmd/migrate` takes env only | none | `V` | Immutability and tracking both broken. → NX-09 (C-7) |
| S-07 | No secret in repo/logs/errors; required secrets fail boot; no defaults | `.env`/`.env.sms-test` present locally (staged for deletion); unprefixed env names; `DEVICE_AUTH_SECRET` falls back to `JWT_SECRET` (`config.go:210–215`) | none | `P` | Fallback defeats "no defaults"; C-8. → NX-05 |
| S-08 | No task done without SHA + CI run + test output | No CI run for this tree; historical logs only | — | `M` | → NX-06/NX-11 |

## 3. Functional requirements

| ID | Requirement (spec) | Implementation evidence | Test evidence | Status | Gap / task |
|---|---|---|---|---|---|
| FR-AUTH-01 | Phone registration; one phone per account (`04`/`05`) | `handleRegister` `auth.go:108`; `001_social.sql` unique phone | `email_recovery_test.go` register step `RV` | `P` | `phone_verified=true` set with no phone proof (`auth.go:202`). → NX-07 |
| FR-AUTH-02 | Device login (F-1 subject) | `handleDeviceLogin` `auth.go:161`; lookup by `device_id` 177–180, no hash check | `device_login_test.go` `RV` (passes *because* no proof required) | `V` | Account takeover with `device_id`+phone. → NX-02 |
| FR-AUTH-03 | Email/OTP recovery → rebind | `handleRecover` 213 → `handleRecoverConfirm` 268; Redis OTP 10 min, `GetDel`, constant-time | `email_recovery_test.go` `RV` (7/7) | `RV` | 30-day/24-hour limits absent. → NX-07 |
| FR-AUTH-04 | Google/Apple sign-in verified server-side (`08 §3`) | `social_login.go:74/128` (start/callback); Google token verification in `gauth`; Apple not verified | `social_login_test.go` not executed | `P` | Apple path unverified; no server-side audience check verified. → NX-07 |
| FR-AUTH-05 | Telegram/social linking | `social_login.go:181/317/350` | `social_login_test.go` (7) not executed | `IS` | — |
| FR-AUTH-06 | 15-min access + rotating refresh (D-019) | `jwt.go:16–18` 24 h / 30 d; `handleRefresh` no rotation | — | `V` | C-3. → NX-07 |
| FR-AUTH-07 | Logout / account deletion / migration | `state.dart:152` logout (client-only); deletion via DSR `dsr.go:435` | — | `P` | No server logout/revocation. → NX-07 |
| FR-SOC-01 | Post create (photo/feeling/nearby), feed cursor pagination | `social.go:54/96`, `185`; no cursor param verified | `integration_test.go` not executed | `P` | Offset-style pagination; INV-04 unverified. → NX-06 |
| FR-SOC-02 | Reactions and comments | `social.go:204/285/342` | not executed | `IS` | — |
| FR-SOC-03 | Friends/follow | `social.go:150` | not executed | `IS` | — |
| FR-SOC-04 | Profile | `profiles.go:16`; `handleMe` `auth.go:378` | `profile_tabs_test.dart` (1) | `IS` | — |
| FR-CHAT-01 | Threads, messages, auth on WS/HTTP | `chat.go:87/181/232/281`; no WebSocket found | `integration_test.go` not executed | `P` | No realtime transport; offline queue absent. → NX-13 |
| FR-WHIS-01 | Whisper request/list/get/post/accept/decline | `whisper.go:162/237/315/351/452/489` | `whisper_channels_test.go` (2) not executed | `IS` | Dating isolation from social feeds unverified (S-04/D-005). |
| FR-DATE-01 | Dating profile, radar, swipe, whisper | `dating.go:63/87/142/278/296/420/485` | `integration_test.go` not executed | `IS` | 18+ gate and geo violation unresolved (INV-08/12). |
| FR-DATE-02 | 3 openers / 7-day dormancy | whisper/dating code; no scheduler/worker | — | `P` | No `nexus-worker`; dormancy job absent. → backlog |
| FR-MKT-01 | Products, orders, seller info, ratings | `market.go:39/112/168/271/307` | `integration_test.go` not executed | `IS` | Writes may touch ledger outside S-01 path. → NX-03 |
| FR-MON-01 | Coins balance/topup/ledger | `coins.go:16/36/93/128`; dev top-up returns 404 unless `OTPDebug` | `payments_test.go` not executed | `IS` | S-01 path unverified; dev endpoint must be prod-disabled (NX-03). |
| FR-MON-02 | Payments intent + webhook | `payments.go:49/108/146` | `payments_test.go` (7) not executed | `IS` | Stripe in-app vs D-021 (C-6). → NX-04 |
| FR-MON-03 | Subscriptions + Stripe lifecycle | `subscriptions.go:51…326` (11 handlers) | `payments_test.go` not executed | `IS` | Webhook signature verification unverified. → NX-04 |
| FR-NOTIF-01 | Notifications list/read/read-all | `notifications.go:23/51/68` | none | `IS` | FCM delivery absent (`pubspec.yaml`). → NX-13 |
| FR-MOD-01 | Birth-date gate, report, block, unblock | `moderation.go:72/124/233/285/315` | `moderation_test.go` (6) not executed | `IS` | 18+ enforcement unverified. → NX-06 |
| FR-DSR-01 | Data export + delete (confirm) | `dsr.go:127/360/400/435/483` | `dsr_test.go` (2) not executed | `IS` | Deletion propagation unverified. |
| FR-MEDIA-01 | Presign → R2 → re-encode/scan | `uploads.go:29/97` local disk; `Dockerfile.web`; no R2 client verified | `uploads_test.go` (5) not executed | `P` | No R2/EXIF-strip pipeline (C-13). → NX-15 |
| FR-ATT-01 | Play Integrity / device attestation | `attest.go:32/63` nonce + verify | `attest_test.go` (4) not executed | `IS` | D-023 KMS unverified. |
| FR-API-01 | GraphQL BFF, single public API (D-003) | 78 REST routes (`server.go:102–173`), no SDL, no gqlgen | schema tests absent | `V` | C-1/C-2. → NX-08 |
| FR-API-02 | Cursor pagination, stable `(created_at,id)` | Handler pagination not verified | — | `U` | → NX-08 |
| FR-API-03 | Rate limits 10/min + 60/h | `ipLimited` `server.go:283`, `rateDefault` `config.go:135` | `cors_test.go` (3) not executed | `P` | Per-route limits unverified. → NX-14 |
| FR-DASH-01 | Flutter Web dashboard + RBAC (D-022) | absent; public repo has `.gitkeep` only | — | `M` | C-10. → NX-10 |
| FR-L10N-01 | Myanmar-first ARB (`D-013`) | no `.arb` in `mobile/lib`; hardcoded strings | — | `V` | C-4. → NX-13 |
| FR-MOB-01 | Secure token storage | token in memory only (`state.dart:38`); `shared_preferences` for device id; no `flutter_secure_storage` | — | `M` | C-13. → NX-13 |
| FR-MOB-02 | Offline queue / FCM / `allowBackup=false` | not present; manifest lacks `allowBackup` | — | `M` | C-13. → NX-13 |
| FR-OPS-01 | Nginx + Cloudflare + systemd (Part 09) | `deploy/Caddyfile`, docker-compose, Prometheus/Grafana | — | `P` | C-14 (Caddy vs Nginx). → NX-14 or guide amendment |
| FR-OPS-02 | Blue/green deploy | compose prod + Dockerfiles only; no blue/green config verified | — | `P` | → NX-14 |
| FR-CI-01 | CI: build, test, scans, evidence per SHA | `.github/workflows/{ci,release}.yml` exist; root `ci.yml` duplicate; no run for this tree | — | `P` | C-12. → NX-11 |
| FR-DB-01 | Migrations 012–019 applied forward-only (Part 03) | 001–017 only; 012–017 untracked; 017 unapplied | fresh-migrate not run this engagement | `P` | → NX-09 |
| FR-SEED-01 | `cmd/seed`, `cmd/vouchers` | absent (`backend/cmd` = api, migrate) | — | `M` | Part 02/05 drift. |
| FR-OBS-01 | Structured logs, Sentry, metrics | `internal/observability` (7 files); Sentry in mobile | `sentry_test.go` (3) not executed | `IS` | — |

## 4. Roll-up

| Bucket | Count |
|---|---|
| Runtime-verified (`RV`) | 3 (auth register/recovery/rebind path only) |
| Implemented-static (`IS`) | 14 |
| Partial (`P`) | 17 |
| Unverified (`U`) | 4 |
| Missing (`M`) | 9 |
| Violated (`V`) | 7 |

Violations requiring owner action: INV-08/S-02 geo (C-15), S-02 email (C-5), S-06 migrations, S-03/F-1, FR-AUTH-02, FR-AUTH-06/C-3, FR-API-01/C-1–C-2, FR-L10N-01/C-4. Every violation maps to NX-02, NX-07, NX-08, NX-09, NX-12, or NX-13.

> This matrix records state, not blame: the implementation predates the approved target architecture and the guide's D-022 stack change.
