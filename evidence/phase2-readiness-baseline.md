# Phase 2 — Production readiness baseline — evidence

- **Date:** 2026-12-12 (Asia/Yangon)
- **Item:** production readiness check (repository evidence only) — requested by the owner after
  D-024 documentation acceptance was closed.
- **Candidate:** `c337aa922529655f8f6718133649fa414376b596` (`main`; equals `origin/main` at the time
  of the check).
- **Code baseline:** `79d6808da27e33450274ab20b6ba860f7938ef95`. `git diff --name-only 79d6808..HEAD`
  lists only `docs/` and `evidence/` paths, so the audited code still equals the current code.
  Working tree: 120 tracked files.
- **CI evidence:** `c2e6c61` — run `49003347712`, success (security, backend, mobile). `c337aa9` —
  run `49006069638`, **completed — success** (security, backend, and mobile jobs all successful),
  verified via `gh run view 49006069638`.
- **Method:** read-only source inspection and `git` queries. No production or staging access, no
  builds or tests re-run, no secret printed, no remote touched. Build/test counts cited below are
  carried from `evidence/phase1-foundation.md` and the CI jobs, not re-measured here.
- **Verdict:** **NOT PRODUCTION-READY.** No release gate is closed; G7 is **BLOCKED**.
- **Nature of this record:** a repository-evidence assessment. It is not a production audit and not a
  go/no-go decision.

---

## 1. Gate status

Statuses follow the vocabulary in `docs/audit/NEXUS-PRODUCTION-RELEASE-GATES.md`.

| Gate | Status | Evidence established at this SHA | Missing |
|---|---|---|---|
| **G0** Source integrity & baseline | PARTIALLY VERIFIED | Pushed SHA; green CI for `c2e6c61`; gitleaks full history clean (CI, `dc96f3d`); fail-fast config | Backup/restore drill; staging environment; `02-DEVELOPMENT.md` or waiver |
| **G1** Build & code quality | PARTIALLY VERIFIED | gofmt/vet/staticcheck 2026.2.2/govulncheck; `go test -race`; Flutter analyze/format/test; dev APK smoke build | Actions pinned by tag; gitleaks tarball has no checksum; no coverage/SAST; no iOS build |
| **G2** Database & contracts | PARTIALLY VERIFIED | `001_bootstrap`; SHA-256 checksums; forward-only; re-run no-op; per-file transaction | Advisory lock for concurrent runners (B-01); contract schema/codegen |
| **G3** Functional & cross-platform | NOT VERIFIED | Router has 2 routes; login screen is a "coming soon" placeholder | All product flows; Android + iOS parity; regression suite |
| **G4** Security & privacy | PARTIALLY VERIFIED | Env-only secrets, JWT ≥32 chars, `CHANGE_ME` rejection; INTERNET-only manifest; Keystore store code present | **No authentication/authorization implementation**; TLS enforcement; rate limiting; headers/CORS; RLS; retention/DSAR |
| **G5** Performance & resilience | NOT VERIFIED | — | Any measurement on either platform; load; DR drill |
| **G6** Store-ready binaries | NOT VERIFIED | `release` build uses the **debug signing key** | Release keystore; signed AAB/IPA; D-021 payments; store metadata |
| **G7** Production acceptance | **BLOCKED** | — | All of the above; rollback rehearsal; on-call/runbooks; owner go/no-go |

No gate is closed; a gate with one missing row stays open.

## 2. Code-level findings (verified in source this pass)

1. **Backend surface is probes only.** `backend/internal/platform/server.go:39-70` registers only
   `GET /healthz` and `GET /readyz`. No GraphQL schema, resolvers, auth middleware, or token
   endpoint exists in `backend/`.
2. **Fail-fast configuration.** `backend/internal/config/config.go:44-100` collects all problems,
   requires `NEXUS_ENV`/`NEXUS_DB_DSN`/`NEXUS_JWT_SECRET`, rejects `CHANGE_ME` values, and enforces
   a 32-character JWT minimum. The JWT secret is validated but not yet consumed anywhere.
3. **HTTP server timeouts.** `server.go:75-82` sets `ReadHeaderTimeout` 5 s and `IdleTimeout` 120 s;
   `ReadTimeout`/`WriteTimeout` are unset (comment: deferred until WebSockets).
4. **DB pool.** `backend/internal/platform/db.go:13-33` pings at boot and fails startup on an
   unreachable database; idle 5 min and lifetime 1 h. No explicit `MaxConns`.
5. **Migration runner.** `backend/cmd/migrate/main.go:230-247` applies each file in one transaction
   and records a SHA-256 checksum; the file contains **no advisory lock**, so concurrent `up` runs
   can race (B-01 remains open).
6. **DB roles.** `deploy/init-roles.sql:2-6` creates five roles with `CHANGE_ME_*` passwords and
   schema-level `USAGE` grants only. No RLS or table-level privileges.
7. **Android release signing.** `apps/mobile/android/app/build.gradle.kts:57-63` assigns
   `signingConfigs.getByName("debug")` to `release`. This cannot produce a distributable binary.
8. **Production API URL.** `apps/mobile/lib/core/env.dart:52-63` requires `API_BASE` for the prod
   flavor but accepts any scheme; `http://` is not rejected. Dev/stg default to
   `http://10.0.2.2:8080` (loopback).
9. **Manifest permissions.** `AndroidManifest.xml:4` declares only `INTERNET`; no location, contacts,
   or ad ID.
10. **Mobile scope.** `lib/app/router.dart` exposes two routes; `login_screen.dart` renders
    "coming soon". `pubspec.yaml` has no FCM, Play Integrity, App Attest, or Sentry dependency;
    `env.dart` declares `sentryDsn` but nothing consumes it.
11. **Infrastructure absent.** No `Dockerfile*` in the repository; `deploy/nginx/` and
    `deploy/systemd/` contain only `.gitkeep`. No staging, IaC, backup automation, monitoring, or
    alerting.
12. **CI scope.** `.github/workflows/ci.yml` runs on `ubuntu-24.04` only (no macOS/iOS job). Actions
    are referenced by tag (`checkout@v4`, `setup-go@v5`, `flutter-action@v2`,
    `dependency-review-action@v4`); the gitleaks CLI version is pinned but the download has no
    checksum. `dependency-review` runs on PRs only. No coverage or SAST gate.

## 3. Evidence limits

- **Not assessed (no access or no artifact):** staging/production deployment state, TLS/edge
  configuration, live backup/restore behaviour, store accounts and signing, live performance,
  moderation staffing, incident/on-call readiness.
- **Not re-run this pass:** builds, tests, vulnerability scan, secret scan. Those statuses are
  carried from CI and `evidence/phase1-foundation.md`; the secret scan was last executed in CI for
  `dc96f3d` and `79d6808`.
- `c337aa9` CI run `49006069638` completed with conclusion `success` (security, backend, and mobile
  jobs all successful), verified after the initial draft. That result covers `c337aa9` only and does
  not extend to this later record commit.

## 4. Gate-evidence format check

Against `NEXUS-PRODUCTION-RELEASE-GATES.md` §2, this record supplies: candidate SHA and remote
(no credentials), CI run IDs, and commands/observations. It does **not** supply: fresh command
output from this pass, per-platform test totals re-measured here, a rollback rehearsal note for
schema/auth/money/infra, or an approver signature. It is therefore a baseline, not a gate record.

## 5. Recommended order

1. **G0:** run a backup/restore drill with row counts; define a staging environment; resolve the
   `02-DEVELOPMENT.md` input (upload or waive).
2. **G4:** implement authentication/authorization before any network exposure — currently the
   highest-risk gap. The BFF is deployable but unauthenticated.
3. Enforce `https://` for the prod `API_BASE`; add a debug-only cleartext configuration (A-01/A-02).
4. Provision a release keystore and remove debug signing from `release` (G6).
5. Pin CI actions by SHA, checksum the gitleaks download, and add coverage/SAST gates (G1).
6. Start I1–I2 (iOS target + macOS CI, no Apple account required) to open G1's iOS half.

## 6. Rollback

This file is new and untracked at the time of writing. Deleting it restores the previous tree; no
source, migration, CI, remote, or production state was changed by this check.

## 7. Approval

- Approver: **pending** — owner review of this baseline.
- Date: 2026-12-12.
