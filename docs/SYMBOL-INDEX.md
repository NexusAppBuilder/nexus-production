# SYMBOL INDEX — NEXUS

**Verified:** 2026-12-09. Every line number below was read from the R1 worktree at HEAD `8553997` + uncommitted changes. Unlisted symbols are intentionally omitted rather than guessed; open the file if a task needs them.
Paths are relative to R1 unless prefixed `R2:`.

## 1. HTTP server and middleware (`backend/internal/api/server.go`)

| Symbol | Line | Callers / dependencies |
|---|---|---|
| `New` | 50 | `cmd/api/main.go`; builds `Server` from store, JWT, config |
| `Routes` | 102 | `main.go`; registers all 78 routes at 115–173 |
| `devCORS` | 248 | `Routes` (dev only) |
| `isLocalOrigin` | 267 | `devCORS` |
| `ipLimited` | 283 | wraps every public route; key `"ip:"+clientIP` |
| `clientIP` | 293 | `ipLimited`; uses `X-Forwarded-For` |
| `requireAuth` | 309 | wraps authed routes; `JWT.Verify` → `auth.UserID` → per-user limiter |
| `logMiddleware` | 335 | `Routes`; method/path only |
| `handleHealth` / `handleHealthz` / `handleReady` | 404 / 409 / 415 | public health routes |
| `pathInt64` | 442 | handlers parsing `{id}` |

Public routes (registered 115–122): `POST /auth/register`, `/auth/device-login`, `/auth/recover`, `/auth/recover/confirm`, `/auth/email-verify` (alias of recover), `/auth/email-verify/confirm` (alias), `/auth/refresh`, `/auth/social/{provider}/start|callback`, `/auth/social/telegram/callback`. All other routes pass `requireAuth`.

## 2. Authentication (`backend/internal/api/auth.go`)

| Symbol | Line | Calls / called by |
|---|---|---|
| `normalizeEmail` | 85 | register/recover |
| `emailOTPKey` | 89 | issueEmailOTP / recover confirm |
| `issueEmailOTP` | 93 | `handleRecover`; Redis `emailotp:<phone>`, TTL 10 min |
| `handleRegister` | 108 | `autoCode`, `issueSession`; INSERT users |
| `handleDeviceLogin` | 161 | `touchDeviceLogin`, `issueSession`; lookup `WHERE device_id=$1` at 177–180; **no `auto_code_hash` check** |
| `touchDeviceLogin` | 202 | updates `last_login_at`, `phone_verified` |
| `handleRecover` | 213 | `issueEmailOTP`, `Email.Send`; 404/403 branches |
| `handleRecoverConfirm` | 268 | `GetDel` + constant-time compare; rebind UPDATE at 302–308; `autoCode`, `issueSession` |
| `issueSession` | 326 | `JWT.Sign` access + refresh |
| `autoCode` | 347 | HMAC-SHA256(`DEVICE_AUTH_SECRET`, `"nexus-device:"+id`) |
| `handleRefresh` | 354 | `JWT.Verify(refresh)`; signs access only; no rotation |
| `handleMe` | 378 | join `social.users` + `social.user_profiles` |
| `isDigits` | 407 | code validation |

## 3. JWT / config / store

| Symbol | File:line | Dependencies |
|---|---|---|
| `AccessTTL = 24h`, `RefreshTTL = 30d` | `internal/auth/jwt.go:16–18` | used by `issueSession` |
| `Cert`/`Claims` | `jwt.go` (struct near top; no verified line) | `Sign`/`Verify` |
| `New` | `jwt.go:32` | `cmd/api`, tests |
| `JWT.Sign` | `jwt.go:37` | `issueSession`, `handleRefresh`; issuer `nexus`, sub/typ |
| `JWT.Verify` | `jwt.go:52` | `requireAuth`, `handleRefresh`; HS256 only |
| `UserID` | `jwt.go:76` | `requireAuth` |
| `getenv` / `firstEnv` / `atoiDefault` / `rateDefault` | `internal/config/config.go:109/117/126/135` | `FromEnv` |
| `FromEnv` | `config.go:146` | `cmd/api`; device-secret fallback at ~210–215 |
| `IsProduction` | `config.go:244` | validation branches |
| `looksLikeDevSecret` | `config.go:250` | `Validate` |
| `Validate` | `config.go:264` | `FromEnv`; min secret lengths |
| `New` / `DatingConn` / `Migrate` / `Close` | `internal/store/store.go:75/137/167/128` | `cmd/api`, `cmd/migrate`; `DatingConn` sets RLS flag |

## 4. Domain handlers (verified lines)

| Domain | Symbols (file:line) |
|---|---|
| Coins | `handleCoinBalance` coins.go:16, `handleCoinTopup` :36, `handleCoinLedger` :93, `handleCoinTopupDev` :128 (404 unless `OTPDebug`) |
| Social | `handleCreatePost` social.go:54, `handleListPosts` :96, `handleListFriends` :150, `handleGetPost` :185, `handleReact` :204, `handleAddComment` :285, `handleListComments` :342 |
| Chat | `handleCreateThread` chat.go:87, `handleListThreads` :181, `handlePostMessage` :232, `handleListMessages` :281 |
| Whisper | `handleWhisperRequest` whisper.go:162, `handleListWhispers` :237, `handleGetWhisper` :315, `handlePostWhisper` :351, `handleAcceptWhisper` :452, `handleDeclineWhisper` :489 |
| Dating | `handleGetDatingProfile` dating.go:63, `handlePutDatingProfile` :87, `handleRadar` :142, `handleRadarStop` :278, `handleSwipe` :296, `handleWhisperSend` :420, `handleWhisperRead` :485 |
| Market | `handleListProducts` market.go:39, `handleCreateProduct` :112, `handleCreateOrder` :168, `handleGetSellerInfo` :271, `handleCreateSellerRating` :307 |
| Payments | `handleCreatePaymentIntent` payments.go:49, `handleGetPaymentIntent` :108, `handlePaymentWebhook` :146 |
| Subscriptions | `handleListPlans` subscriptions.go:51, `handleGetSubscription` :74, `handleCreateSubscription` :93, `handleCancelSubscription` :199, `handleCheckFeature` :213, `handleStripeWebhook` :247, `handleStripePaymentSucceeded` :276, `handleStripeSubscriptionUpdated` :290, `handleStripeSubscriptionDeleted` :303, `handleStripeDispute` :315, `handleStripeRefund` :326 |
| Notifications | `handleListNotifications` notifications.go:23, `handleMarkNotificationRead` :51, `handleMarkAllNotificationsRead` :68 |
| Moderation | `handlePutBirthDate` moderation.go:72, `handleCreateReport` :124, `handleBlock` :233, `handleListBlocks` :285, `handleUnblock` :315 |
| DSR | `handleDSRExportRequest` dsr.go:127, `handleDSRExportDownload` :360, `handleDSRStatus` :400, `handleDSRDeleteRequest` :435, `handleDSRDeleteConfirm` :483 |
| Uploads | `handleUpload` uploads.go:29, `handleServeUpload` :97 |
| Attestation | `handleAttestNonce` attest.go:32, `handleAttest` :63 |
| Social login | `handleSocialStart` social_login.go:74, `handleSocialCallback` :128, `handleTelegramLogin` :181, `handleSocialLinks` :317, `handleSocialUnlink` :350 |
| Profile | `handleGetProfile` profiles.go:16 (`Put` follows; no verified line) |

## 5. Flutter symbols

| Symbol | File:line | Dependencies / callers |
|---|---|---|
| `DeviceIdentity` | `mobile/lib/device_identity.dart:14` | used by `AuthController` |
| `DeviceIdentity.id` | :20 | reads `SharedPreferences` key `nexus.device_id` |
| `_generate` | :34 | format `nx-<slug>-<base64url(18 bytes)>` |
| `_hardwareSeed` | :43 | `device_info_plus` per platform |
| `NexusApp` | `mobile/lib/main.dart:44` | `runApp` |
| `AuthGate` | `main.dart:60` | shows login vs `NexusShell` |
| `NexusShell` | `mobile/lib/shell.dart:13` | IndexedStack + NavigationBar (:182, :192) |
| `AuthController` | `mobile/lib/state.dart:21` | `NexusApi`, `DeviceIdentity` |
| `loginWithDevice` | :47 | `NexusApi.deviceLogin` |
| `register` | :76 | `NexusApi.register` |
| `requestRecoveryCode` | :105 | `NexusApi.recover` |
| `confirmRecovery` | :117 | `NexusApi.recoverConfirm` |
| `_applySession` (token in memory) | :38 | sets `_api.accessToken`; logout clears at :152 |
| `NexusApi` | `mobile/lib/api.dart:220` | all HTTP |
| `_send` | :233 | attaches Bearer when token present |
| `deviceLogin` / `register` / `recover` / `recoverConfirm` | :260 / :269 / :282 / :293 | `/auth/*` |
| `me` | :314 | `/api/v1/me` |
| `radar` / `swipe` | :413 / :415 | dating |
| `whisperSend` / `whisperRead` | :419 / :421 | whisper |
| `coinBalance` / `topupDev` / `ledger` | :425 / :430 / :433 | coins |
| `LoginScreen` | `mobile/lib/login.dart:9` | login UI |
| `RecoveryScreen` / `SignupScreen` | `mobile/lib/auth_screens.dart:14 / 256` | recovery/signup |
| `SocialScreen` | `mobile/lib/screens.dart:18` | feed |
| `DatingScreen` | `screens.dart:331` | radar/cards/whisper/age gate |
| `MarketScreen` / `ChatScreen` | `screens.dart:2063 / 2293` | market/chat |

## 6. Database symbols

| Symbol | Location | Notes |
|---|---|---|
| `social.users` | `migrations/001_social.sql` | id bigserial, phone unique, display_name, phone_verified |
| `device_id`, `auto_code_hash` columns | `migrations/015_device_auth.sql:5–6` | untracked file |
| `uniq_users_device_id` | `015:11–13` | partial unique `WHERE device_id IS NOT NULL AND device_id <> ''` |
| `email` column | `migrations/016_email_recovery.sql:4` | untracked; plaintext (C-5) |
| `uniq_users_email` | `016:6–7` | unique on `lower(email)` |
| Dating geo + RLS | `migrations/002_dating.sql` | `geography(Point,4326)`; `app.dating_access` policy |
| `market`, `ledger` schemas | `migrations/003_market_ledger.sql` | double-entry target |
| `identity` schema | `migrations/005_social_logins.sql` | social identities |
| Ledger posting design | `migrations/017_ledger_posting.sql` (~1,065 lines) | **untracked, unapplied** |
| Roles/grants | `deploy/init-roles.sql`, `init-roles.sh` | `nexus_social`, `nexus_dating` |

## 7. Tests and CI

- Test functions: 98 `func Test*` across 23 files in `internal/api`, plus 18 files in other internal packages, plus 5 Dart test files. Names/counts by file: `TEST-EVIDENCE-INDEX.md`. Only `TestDeviceLogin` and the `TestEmailRecovery*` family were executed in this engagement (Round 2, 7/7).
- CI entrypoints: `.github/workflows/ci.yml`, `.github/workflows/release.yml` (root `ci.yml` is a duplicate).
- Build entrypoints: `Makefile` (`bootstrap`, `migrate`, `run`, `test`, `gate`, `test-flutter`, `build`), `scripts/bootstrap.sh`, `scripts/migrate.sh`.

## 8. Verified call chains (use these instead of re-tracing)

- Register: `POST /auth/register` → `handleRegister` (108) → `autoCode` (347) → INSERT users → `issueSession` (326) → `JWT.Sign` (37).
- Device login: `POST /auth/device-login` → `handleDeviceLogin` (161) → SELECT by `device_id` (177) → `touchDeviceLogin` (202) → `issueSession`.
- Rebind: `POST /auth/recover/confirm` → `handleRecoverConfirm` (268) → Redis `GetDel` → UPDATE (302) → `issueSession`.
- Authenticated call: Bearer → `requireAuth` (309) → `JWT.Verify` (52) → `UserID` (76) → per-user limiter → handler.
- Flutter login: `LoginScreen` → `AuthController.loginWithDevice` (47) → `DeviceIdentity.id` (20) → `NexusApi.deviceLogin` (260) → `_send` (233).
