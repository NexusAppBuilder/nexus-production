# MASTER ENGINEERING BACKLOG — NEXUS

**Verified:** 2026-12-09. Ordered by dependency, not preference. Sequence authority: `AGENTS.md §14` (Phase 0 audit before feature code) and `TECHNICAL-DEPENDENCY-MAP.md`.
**Field contract:** every item carries Objective, Spec ref, Files/modules, Current state, Dependencies, Minimal implementation, Acceptance, Tests, Evidence, Stop. An item is closed only when all ten are satisfied and an evidence file exists (`§12`).
**No item in this backlog is authorized by this document** — authorization is the owner's per-item call.

Priority key: **P0** integrity/security, **P1** gate-enabling, **P2** product completion, **P3** optimization.

---

## NX-01 — Source consolidation (P0, gates everything)

| Field | Value |
|---|---|
| **Objective** | Make the real implementation readable at a stable SHA by an external agent. |
| **Spec ref** | `AGENTS.md §10`, §12; `13-QA-RELEASE-GATES.md` G0 |
| **Files/modules** | R1 worktree (135 modified, 25 untracked, 182 staged deletions), R1 `.git/config` (PAT), `.gitignore` |
| **Current state** | GitHub-visible repo = 40 scaffold/report files, **no source**. R1 implementation uncommitted. |
| **Dependencies** | Owner authorization; NX-05 secret scrub first (no `.env*`, no PAT in config/history). |
| **Minimal implementation** | Commit the worktree on a branch excluding `.env*`; push to a repo the agent can read; tag the SHA. |
| **Acceptance** | Agent can `git clone` + read `backend/`, `mobile/`, `migrations/` at a named SHA; no secret in tree or history. |
| **Tests** | `git grep -E 'PAT|SECRET_KEY|eyJ'` on the pushed tree → 0 hits; fresh clone builds. |
| **Evidence** | `evidence/nx-01.md`: remote URL, SHA, file count, secret-scan output, clone log. |
| **Stop** | Any live credential would enter history, or owner has not authorized the push. |

## NX-02 — F-1 device-authentication remediation (P0)

| Field | Value |
|---|---|
| **Objective** | Device login must require proof of possession, not `device_id` + phone. |
| **Spec ref** | `S-03`, INV-10; Round 3 design (options A/B/C, D-1…D-3); `08-SECURITY-PRIVACY.md §3.1` |
| **Files/modules** | `backend/internal/api/auth.go` (161–210, 268–325), `internal/auth/jwt.go`, `mobile/lib/device_identity.dart`, `mobile/lib/state.dart` |
| **Current state** | `handleDeviceLogin` looks up by `device_id` only (177–180); `auto_code_hash` written (`auth.go:347` via register/rebind) but never compared. |
| **Dependencies** | NX-01; owner chooses design option. |
| **Minimal implementation** | Recommended A2: client proves possession of a key, server stores only a hash, nonce + timestamp window, reject replay; rebind invalidates old device. |
| **Acceptance** | `phone`+`device_id` alone → 401; correct proof → 200; stale/replayed nonce → 401; rebind → old device 401. |
| **Tests** | `device_login_test.go` extended: negative matrix (wrong/absent proof, replay, expiry), rebind invalidation; `-count=50` for race. |
| **Evidence** | `evidence/nx-02.md`: design option, diff, test output, SHA, CI run. |
| **Stop** | Would change the auth contract without owner ratification, or requires rotating `DEVICE_AUTH_SECRET` before client rollout is planned. |

## NX-03 — Ledger review and S-01 enforcement (P0)

| Field | Value |
|---|---|
| **Objective** | Every balance change is a balanced, idempotent double-entry posting; no app-layer writes. |
| **Spec ref** | S-01, INV-05/06/07; `11-MONETIZATION-LEDGER.md`; `03-DATABASE.md` |
| **Files/modules** | `migrations/017_ledger_posting.sql` (~1,065 lines, untracked), `migrations/003_market_ledger.sql`, `internal/api/coins.go`, `market.go`, `payments.go` |
| **Current state** | 017 unapplied/untracked; coin handlers reach DB directly; no concurrency test executed; dev top-up endpoint exists (`coins.go:128`). |
| **Dependencies** | NX-01, NX-09 (tracking), D-021 scope. |
| **Minimal implementation** | Review/authorize 017; route all money writes through the posting function; enforce idempotency key; disable dev top-up in prod; reconcile. |
| **Acceptance** | Debits = credits per transaction; double-spend attempt fails; replay returns the original result; negative balance impossible; dev endpoint 404 in prod. |
| **Tests** | Concurrency double-spend (`-count=50`), idempotency replay, balance assertion, `POINTS_INSUFFICIENT` path, pricing table (0.4/0.8/1.5 → 4/8/15). |
| **Evidence** | `evidence/nx-03.md`: migration SHA, EXPLAIN, test output, reconciliation query result. |
| **Stop** | 017 design conflicts with S-01 or requires production data. |

## NX-04 — Store payments decision D-021 (P0, owner)

| Field | Value |
|---|---|
| **Objective** | Reconcile in-app Stripe/coins UI with Google Play Payments + Apple 3.1.1. |
| **Spec ref** | D-021, D-014; `14-APP-STORE-LAUNCH.md §0/§10`; C-6 |
| **Files/modules** | `mobile/lib/paywall.dart`, `internal/api/payments.go`, `subscriptions.go`, `internal/payments/*` |
| **Current state** | Stripe + coin purchase UI inside the app; D-021 open; no store-billing adapter. |
| **Dependencies** | Owner decision (A store billing / B–C outside store). |
| **Minimal implementation** | Chosen option only: adapter with server-side verification + idempotent credit + acknowledge/refund handling, **or** remove purchase CTAs from store builds + counsel sign-off. |
| **Acceptance** | Written decision in the register; code/CTA alignment; review notes ready. |
| **Tests** | Replay of purchase token, refund notification, signature failure → no credit. |
| **Evidence** | `evidence/nx-04.md`: decision entry, diff, test output, counsel note path. |
| **Stop** | No decision recorded; agent must not invent a payment flow. |

## NX-05 — Secret closure and rotation (P0)

| Field | Value |
|---|---|
| **Objective** | No live credential in repo, config, logs, or history; required secrets fail boot. |
| **Spec ref** | S-07, §9; `CREDENTIAL-ROTATION-RUNBOOK.md` |
| **Files/modules** | R1 `.git/config` (embedded PAT), `.env`, `.env.sms-test` (staged for deletion), `internal/config/config.go` (146–264), `deploy/*` |
| **Current state** | PAT revoked (401) but still embedded; `.env*` on disk; `DEVICE_AUTH_SECRET` falls back to `JWT_SECRET` (210–215); unprefixed env names (C-8). |
| **Dependencies** | NX-01, owner rotation window; F-1 decision for correct blast-radius note. |
| **Minimal implementation** | Remove credential from remote config; rotate C-01…C-04; require all secrets (no fallback); prefix `NEXUS_` or amend the guide; fix runbook §4.1 claim. |
| **Acceptance** | Old creds 401; new creds work; grep of tree/history for the secret = 0; boot fails when a required secret is missing. |
| **Tests** | Config unit test: missing secret → error; fallback removed test. |
| **Evidence** | `evidence/nx-05.md`: rotation timestamps, masked verification, scan output. |
| **Stop** | Agent would handle a secret value, or history rewrite would be required. |

## NX-06 — Phase 0 baseline (P1)

| Field | Value |
|---|---|
| **Objective** | Produce the audit + gap analysis + roadmap + budgets + gates from **actual commands**. |
| **Spec ref** | `AGENTS.md §14` P1; `13-QA-RELEASE-GATES.md` G0; Part 02 |
| **Files/modules** | whole repo; `scripts/`, `Makefile`, CI |
| **Current state** | No Phase 0 deliverables; baseline commands never run on this tree in CI. |
| **Dependencies** | NX-01. |
| **Minimal implementation** | Run build/test/analyze/build-appbundle/web build; record failures; write `PRODUCTION-AUDIT.md`, `ARCHITECTURE-GAP-ANALYSIS.md`, `IMPLEMENTATION-ROADMAP.md`, `PERFORMANCE-BUDGET.md`, `RELEASE-GATES.md`. |
| **Acceptance** | `evidence/phase0-baseline.md` with SHA, commands, raw results, failure list. |
| **Tests** | The baseline *is* the test run; no green-claim without output. |
| **Evidence** | `evidence/phase0-baseline.md`. |
| **Stop** | Source unreadable (return BLOCKED) or command cannot run — say why, do not fabricate. |

## NX-07 — Session hardening (P1)

| Field | Value |
|---|---|
| **Objective** | 15-min access, rotating opaque refresh with reuse-burn, server-side revocation, rebind invalidation, 1/30 d + 24 h cancel. |
| **Spec ref** | S-03, INV-10, D-019; `08 §3.1` 60–63 |
| **Files/modules** | `internal/auth/jwt.go:16–18`, `internal/api/auth.go:326/354`, `server.go:309`, `mobile/lib/state.dart` |
| **Current state** | 24 h/30 d HS256; refresh not rotating; no denylist; no logout endpoint; `phone_verified` set without proof. |
| **Dependencies** | NX-02. |
| **Minimal implementation** | Add `sid`, refresh family + reuse detection, denylist/epoch, logout, rebind kills sessions, migration limit in DB, audit rows. |
| **Acceptance** | Reuse burns family; logout 401s refresh; second rebind inside 30 d rejected; cancel inside 24 h works. |
| **Tests** | Positive/negative token matrix, reuse-burn, migration-limit, concurrency. |
| **Evidence** | `evidence/nx-07.md`. |
| **Stop** | Requires client-side coordinated release not scheduled. |

## NX-08 — API contract decision (P1)

| Field | Value |
|---|---|
| **Objective** | Ratify REST or build the GraphQL BFF; one public API thereafter. |
| **Spec ref** | D-003, C-1/C-2; Part 05 |
| **Files/modules** | `backend/internal/api/server.go:102–173`, `contracts/` (absent), clients |
| **Current state** | 78 REST routes; no SDL/gqlgen; guide and code disagree. |
| **Dependencies** | NX-01, owner decision. |
| **Minimal implementation** | If GraphQL: SDL in `contracts/`, generated bindings, resolvers over existing handlers. If REST: amend Part 05 and freeze the REST contract. |
| **Acceptance** | Decision recorded; client contract matches; schema diff test exists. |
| **Tests** | Contract diff, persisted-query validation (GraphQL path) or OpenAPI-style route tests (REST path). |
| **Evidence** | `evidence/nx-08.md`. |
| **Stop** | Owner has not chosen; do not build both. |

## NX-09 — Migration governance (P1)

| Field | Value |
|---|---|
| **Objective** | Track 012–017, reconcile 001/009 edits, one runner with applied-tracking, fresh-migrate evidence. |
| **Spec ref** | S-06; `03-DATABASE.md`; C-7 |
| **Files/modules** | `backend/migrations/001…017`, `.bak`, `cmd/migrate/main.go`, `scripts/migrate.sh` |
| **Current state** | 012–017 untracked; 001/009 modified; script re-applies every `.sql`; binary has no `version/up/down`. |
| **Dependencies** | NX-01. |
| **Minimal implementation** | Commit tracked copies; add `schema_version` tracking or use the documented runner; document 001/009 diffs; fresh-DB apply. |
| **Acceptance** | Fresh DB: 001→latest applies clean once; re-run is a no-op; 017 included only after NX-03 approval. |
| **Tests** | Fresh-migrate CI job; schema-invariant queries; rollback note. |
| **Evidence** | `evidence/nx-09.md`: command output, version table dump. |
| **Stop** | Would require editing an applied migration on a shared DB. |

## NX-10 — Super Dashboard (P1)

| Field | Value |
|---|---|
| **Objective** | Flutter Web admin with RBAC, audit, and the Part 07 modules. |
| **Spec ref** | D-022, D-015; Part 07 (stack superseded), Part 05 |
| **Files/modules** | `apps/dashboard/` (absent; `apps/mobile` layout also differs — see C-10) |
| **Current state** | Nothing; public repo has `.gitkeep`. |
| **Dependencies** | NX-06, NX-08. |
| **Minimal implementation** | Admin API (loopback) + Flutter Web app; server-side RBAC; audit on every write. |
| **Acceptance** | Widget + `integration_test` on Chrome; RBAC denial test via API; no admin logic client-side. |
| **Tests** | Widget, integration, RBAC-denial, audit assertions. |
| **Evidence** | `evidence/nx-10.md` incl. screenshots + SHA + CI. |
| **Stop** | API contract still unsettled (C-1). |

## NX-11 — CI for the real repository (P1)

| Field | Value |
|---|---|
| **Objective** | Every commit gets a green/red run tied to its SHA; remove duplicate `ci.yml`. |
| **Spec ref** | S-08; Part 09; C-12 |
| **Files/modules** | `.github/workflows/{ci,release}.yml`, root `ci.yml` |
| **Current state** | Workflows exist; no run for the current tree; duplicate root file. |
| **Dependencies** | NX-01, NX-05 (secrets), NX-09 (migrate job). |
| **Minimal implementation** | Point workflows at the real repo; add Go build/test, Flutter analyze/test, fresh-migrate, secret scan; delete root duplicate. |
| **Acceptance** | CI run URL for a SHA; failing test fails the run; no secrets in logs. |
| **Tests** | The pipeline itself; a deliberately failing branch proves red. |
| **Evidence** | `evidence/nx-11.md`: run IDs, SHA, job list. |
| **Stop** | Cannot add repo secrets without owner. |

## NX-12 — Privacy fixes (P1)

| Field | Value |
|---|---|
| **Objective** | Hash email, remove geo coordinates, strip EXIF, suppress analytics <20. |
| **Spec ref** | S-02, INV-08; C-5, C-15 |
| **Files/modules** | `migrations/002_dating.sql`, `016_email_recovery.sql`, `internal/api/auth.go` (email paths), `uploads.go`, `internal/observability` |
| **Current state** | Plaintext `email` + unique `lower(email)`; `geography(Point,4326)`; local disk media. |
| **Dependencies** | NX-06. |
| **Minimal implementation** | Add `email_hash` (expand/contract), remove geo columns + radar distance, EXIF strip on upload, suppression guard in analytics. |
| **Acceptance** | `grep -ri 'latitude\|longitude\|geography(' backend` → 0; recovery still works via hash; EXIF removed in test image. |
| **Tests** | Recovery flow post-hash, EXIF-strip fixture, analytics suppression unit. |
| **Evidence** | `evidence/nx-12.md`. |
| **Stop** | Would break existing users' recovery without a migration plan. |

## NX-13 — Flutter completion (P2)

| Field | Value |
|---|---|
| **Objective** | Secure storage, offline queue, FCM, ARB l10n, `allowBackup=false`, compliant paywall. |
| **Spec ref** | D-013, Part 06; C-4, C-13, C-6 |
| **Files/modules** | `mobile/lib/*`, `mobile/pubspec.yaml`, `android/` manifest |
| **Current state** | Token in memory; `shared_preferences` device id; no `.arb`, FCM, offline queue, `allowBackup`. |
| **Dependencies** | NX-02, NX-04. |
| **Minimal implementation** | Add `flutter_secure_storage`, `l10n` ARB (Myanmar first), FCM, outbox queue, manifest flag; gate paywall per D-021. |
| **Acceptance** | Device journey: login persists across restart; offline message retries with 0 duplicates; strings localized. |
| **Tests** | Widget + integration on device; duplicate-message = 0. |
| **Evidence** | `evidence/nx-13.md`: device model, screen recording path, test output. |
| **Stop** | Paywall compliance undecided (NX-04). |

## NX-14 — Operations (P2)

| Field | Value |
|---|---|
| **Objective** | Rate limits 10/min + 60/h, trusted XFF behind the edge, alerts, backup/restore + DR drill. |
| **Spec ref** | Part 09/10; C-14 |
| **Files/modules** | `server.go:283–307`, `deploy/Caddyfile`, `docker-compose.prod.yml`, `scripts/{backup,dr_drill}.sh`, prometheus/grafana |
| **Current state** | IP limiter exists; XFF trusted unconditionally; Caddy not Nginx; DR script unexecuted. |
| **Dependencies** | NX-11. |
| **Minimal implementation** | Per-route limits, trusted-proxy allowlist, alert rules, executed restore drill; amend guide or move to Nginx. |
| **Acceptance** | 429 at threshold; spoofed XFF ignored; restore drill RTO/RPO recorded. |
| **Tests** | Load test at 2× peak; restore drill evidence. |
| **Evidence** | `evidence/nx-14.md`. |
| **Stop** | Would touch production infra without owner authorization. |

## NX-15 — Media pipeline (P2)

| Field | Value |
|---|---|
| **Objective** | Presign → R2 → re-encode/scan → thumbnails; bytes never proxy through the API. |
| **Spec ref** | Part 04 media, S-02; Part 06 thumbnails |
| **Files/modules** | `internal/api/uploads.go`, `Dockerfile.web`, worker (absent) |
| **Current state** | Local disk (`uploads.go:29/97`); no R2 client, scan, or thumbnails. |
| **Dependencies** | NX-12. |
| **Minimal implementation** | Presign endpoint, direct PUT, server-complete, worker re-encode + scan, thumbnail variant. |
| **Acceptance** | Large upload bypasses API; EXIF stripped; unsafe MIME rejected; thumbnail ≤1 s. |
| **Tests** | Byte-path test, MIME/size validation, EXIF fixture, thumbnail timing. |
| **Evidence** | `evidence/nx-15.md`. |
| **Stop** | No R2 credentials/owner approval. |

## NX-16 — Performance budgets (P3)

| Field | Value |
|---|---|
| **Objective** | Meet Part 13 targets on a named device/network/dataset. |
| **Spec ref** | `AGENTS.md §13`; Part 13 |
| **Files/modules** | feed query path, image cache, app startup, `e2e/k6` |
| **Current state** | No measured budgets for this tree. |
| **Dependencies** | NX-06. |
| **Minimal implementation** | Instrument and measure: feed p95, cold/warm start, FPS, thumbnails, chat send latency. |
| **Acceptance** | Each metric recorded with device + dataset; regressions flagged. |
| **Tests** | k6 profile; device trace. |
| **Evidence** | `evidence/nx-16.md`. |
| **Stop** | No physical device available — report unverified rather than estimate. |

---

## Backlog not yet itemized (post-NX-06, per Phase 1–8)

Groups/events/referrals (INV-09), whisper dormancy worker (INV-11), seed/vouchers CLIs, GraphQL subscriptions/WebSocket, analytics events, store assets and rollout (G8), SLOs/runbooks (Part 10). These are deliberately **not** scheduled: they depend on the baseline and on decisions above.
