# PERPLEXITY PHASE PROMPTS — NEXUS

**Verified:** 2026-12-09. Paste-ready prompts for Perplexity Pro Computer sessions, one per approved phase (`AGENTS.md §14`, Part 13, Upgrade Plan Phases 0–8).
**Companion:** `PERPLEXITY-CONTEXT-PACK.md` (session primer), `MASTER-ENGINEERING-BACKLOG.md` (NX-01…NX-16), `TECHNICAL-DEPENDENCY-MAP.md` (ordering).

## How to use

1. Start every session with the **session preamble** below, then paste exactly one phase prompt.
2. Attach only the files the phase names. Never dump the whole repository.
3. The phase prompt's Stop section overrides any inference the model makes.
4. A phase cannot start before its prerequisites are satisfied — especially **NX-01**, which gates all code work.

### Session preamble (paste first, every session)

```text
You are working on NEXUS, a Myanmar-first Android social + business app.
Read, in this order, and do not skip:
1. AGENTS.md (operating rules; invariants INV-01…INV-12, S-01…S-08; DoD §12)
2. This handoff pack's PROJECT-CONTEXT.md and SPECIFICATION-INDEX.md
3. docs/production-guide/00-INDEX.md §4 (decisions D-001…D-023; D-021 OPEN) and §11 (invariants)
4. The one guide part named by the current phase
Rules that override your defaults:
- Approved specs outrank all code. If code contradicts a spec, report the drift; never silently "fix" either side.
- Never modify product source, migrations, approved specs, staged changes, remotes, or git history in this session unless the phase explicitly authorizes a change and gives you the exact files.
- Never print secrets, tokens, DSNs, or PII. Never run against production. Never run migration 017.
- No completion claim without: commit SHA + executed command output + evidence file per AGENTS.md §12.
- If the source repository is not readable at a stable SHA, stop and answer exactly:
  BLOCKED: source not accessible at a stable SHA.
Do not write code before answering the phase's Goal with a one-paragraph plan and a file list.
```

---

## Phase 0 — Baseline audit (NX-06)

```text
GOAL
Produce the Phase 0 baseline for NEXUS from actual command output, not from documents.

SCOPE IN
- Inventory what exists vs what the guide references.
- Run: backend build + unit tests; flutter pub get/analyze/test; dashboard build if present; fresh-DB migrate; secret scan.
- Write PRODUCTION-AUDIT.md, ARCHITECTURE-GAP-ANALYSIS.md, IMPLEMENTATION-ROADMAP.md, PERFORMANCE-BUDGET.md, RELEASE-GATES.md and evidence/phase0-baseline.md.
SCOPE OUT
- No feature code. No fixes. No refactors. No migration edits. No commits.

CONSTRAINTS
- Read-only on product source. You may create only the Phase 0 documents and evidence file.
- Every number in the audit must come from a command you ran in this session; label anything copied as "document claim, unverified".

READ
AGENTS.md §6, §12, §14; docs/production-guide/02-DEVELOPMENT.md, 13-QA-RELEASE-GATES.md; repository tree; scripts/, Makefile, .github/workflows/.

ACCEPTANCE
- PRODUCTION-AUDIT lists every referenced-but-absent path with the referencing document.
- Baseline evidence contains exact commands, SHA, raw pass/fail counts, and an explicit failure list.
- Gap analysis maps prototype v16 screens → implemented Flutter screens with P0/P1/P2 severity.

EVIDENCE
evidence/phase0-baseline.md in the §12 format (item, SHA, CI run or "none", commands + result, manual verification, rollback "n/a — read-only", docs updated, approver).

STOP
- Source unreadable/uncommitted → reply exactly: BLOCKED: source not accessible at a stable SHA. Do not substitute the public scaffold repo.
- A command cannot run → state why and mark that result unverified. Never fabricate output.
```

## Phase 1 — Foundation (NX-01, NX-05, NX-07 partial, NX-09, NX-11)

```text
GOAL
Establish a buildable, testable, secret-clean foundation: flavors, clients, token storage/refresh, router/theme/l10n, health endpoints, tracked migrations, CI.

SCOPE IN
- dev/staging/prod flavors; API/GraphQL/WS client skeletons; secure token storage + refresh; router/theme; l10n scaffold; /healthz + /readyz.
- Migration tracking for 001–017 (017 only if NX-03 is approved); CI pipeline that runs on the real repo.
SCOPE OUT
- No product features, no dating, no dashboard, no store billing.

CONSTRAINTS
- Secrets from environment only; required secrets fail boot; no defaults (S-07).
- Migrations forward-only; do not edit applied files (S-06).
- Do not add a third-party SDK that collects location/contacts/ad IDs.

READ
AGENTS.md §6, §7, §9; guide 02, 06, 09; backend/internal/config/config.go, internal/auth/jwt.go, cmd/migrate; mobile/pubspec.yaml; .github/workflows/.

ACCEPTANCE
- App boots in all three flavors against the right API URL.
- Missing required secret aborts boot with a clear message.
- Fresh DB migrates 001→latest exactly once; re-run is a no-op.
- CI produces a run URL for the commit.

EVIDENCE
evidence/phase1-foundation.md with SHA, CI run ID, fresh-migrate output, boot-failure test.

STOP
- Would rotate or handle a credential → stop; owner runs rotation (NX-05).
- Migration 017 not approved → exclude it and say so.
```

## Phase 2 — Identity (NX-02, NX-07)

```text
GOAL
Make identity trustworthy: server-verified Google/Apple, rotating refresh with reuse-burn, device binding with proof of possession (F-1), logout/deletion/migration limits, rate limits, audit.

SCOPE IN
- Device login proof (Round 3 option as ratified), refresh rotation + family burn, revocation/denylist, rebind invalidation, 1 migration/30 d with 24 h cancel, server-side token verification.
SCOPE OUT
- No dating, no social features, no session UI redesign beyond what the flow needs.

CONSTRAINTS
- The client is never the enforcement point; all gates server-side (S-03).
- Access 15 min, refresh opaque + rotating (D-019).
- Do not weaken tests to pass; add negative tests.

READ
AGENTS.md §3 (S-03, INV-10), §9; guide 04 (auth), 08 §3.1; backend/internal/api/auth.go, internal/api/server.go (requireAuth), internal/auth/jwt.go; mobile/lib/device_identity.dart, state.dart; device_login_test.go, email_recovery_test.go.

ACCEPTANCE
- phone + device_id alone → 401; valid proof → 200; replay/expired nonce → 401.
- Refresh reuse burns the family; logout invalidates refresh; rebind invalidates the old device.
- Migration limit and 24 h cancel enforced with audit rows.

EVIDENCE
evidence/phase2-identity.md: negative matrix, concurrency run (-count=50), SHA, CI run.

STOP
- F-1 option not ratified → stop and ask for D-1…D-3.
- Would change the auth contract in a way clients cannot adopt in one release → stop.
```

## Phase 3 — Social core (NX-08, NX-10 partial, NX-13 partial, NX-16)

```text
GOAL
Deliver the social core on the ratified API contract: cursor feed, post create with media upload, like/comment/follow, profile, notifications, optimistic UI with rollback.

SCOPE IN
- Feed (For You / Nearby), posts (Feeling/Photo/Nearby), reactions, comments, follow/profile, notifications, client optimistic updates.
- INV-04 enforcement at query, DB guard, and insert time.
SCOPE OUT
- No business posts/boosts (Phase 5), no chat (Phase 4), no dating (Phase 6).

CONSTRAINTS
- Cursor pagination only, stable (created_at, id); no offset.
- Business posts must never appear in For You (INV-04).
- No lat/lng anywhere (S-02); township string only.

READ
AGENTS.md §3 (INV-01, INV-04, INV-08), §7 (GraphQL, SQL); guide 04 (feeds), 05, 06; backend/internal/api/social.go, profiles.go, migrations/001_social.sql; mobile/lib/screens.dart (SocialScreen).

ACCEPTANCE
- Feed pagination returns no duplicates across pages; business posts excluded from For You.
- Blocked users excluded; post create validates kind against the server allowlist.
- p95 within the Phase 0 baseline budget on the named device.

EVIDENCE
evidence/phase3-social.md: EXPLAIN for feed query, pagination test, INV-04 test, device trace.

STOP
- API contract (C-1/C-2) still undecided → stop before writing client code.
- A requirement needs coordinates → refuse and cite INV-08/S-02.
```

## Phase 4 — Chat (NX-13 partial)

```text
GOAL
Chat with reliable delivery: WS reconnect/backoff, persistent outbox, idempotency key, ACK/delivered/read, offline retry, FCM.

SCOPE IN
- Threads/messages, realtime transport, local outbox, dedupe, push notifications, dormancy-safe delivery.
SCOPE OUT
- No whisper/dating messaging beyond what the schema already isolates; no group chat unless specified.

CONSTRAINTS
- Duplicate messages after retry must be 0.
- Chat content never logged (S-02/§9); no request-body logging on chat endpoints.
- WS auth uses the same verified token path; offline queue persists securely.

READ
AGENTS.md §8 (chat tests), §9; guide 04 (chat), 06 (offline); backend/internal/api/chat.go; mobile/lib/api.dart, state.dart.

ACCEPTANCE
- Send feedback ≤100 ms locally; retry after network loss yields exactly one message.
- Reconnect with backoff; ACK/delivered/read states persist.
- Push delivered with app killed; no token/PII in logs.

EVIDENCE
evidence/phase4-chat.md: offline journey on a named device, duplicate count, WS reconnect log.

STOP
- No device/emulator for the journey → report the feature unverified, do not claim success.
```

## Phase 5 — Business (NX-03, NX-04, NX-09, NX-10)

```text
GOAL
Business tier on a correct ledger: page/claim/verification, business post, boost, points wallet, reconciliation, admin approvals, dashboard.

SCOPE IN
- Server-priced business posts (round(reach_km×10); 0.4/0.8/1.5 km → 4/8/15), DOUBLE-ENTRY postings with idempotency, verification 10,000 MMK one-time, boost 50 points, admin approval + audit, Flutter Web dashboard modules.
SCOPE OUT
- No store billing until D-021 is decided; no dating.

CONSTRAINTS
- S-01: only the ledger posting path writes ledger.balances; balanced per transaction; no negative balance; idempotency key on every money mutation.
- S-05: every admin write audited (actor, before/after, reason, request ID); RBAC server-side.
- Business posts only in Nearby (INV-04). No points UI for free tier (INV-03).

READ
AGENTS.md §3 (INV-02…INV-07, S-01, S-04, S-05), §9; guide 03, 04 (ledger), 07, 11; migrations/003, 017; internal/api/coins.go, market.go, payments.go, subscriptions.go; apps/dashboard (Flutter Web).

ACCEPTANCE
- Concurrency double-spend test fails to overdraw; replayed idempotency key returns the original result.
- Pricing table matches INV-05 exactly; POINTS_INSUFFICIENT blocks posting and the UI reflects it.
- Dashboard widget + integration test on Chrome + RBAC denial via API; dev top-up 404 in prod.

EVIDENCE
evidence/phase5-business.md: ledger assertions, concurrency run, reconciliation query, dashboard screenshots + SHA.

STOP
- D-021 unresolved and the task touches purchasing → stop; build ledger/vouchers independent of store billing only.
- 017 not approved → do not apply it; report the dependency.
```

## Phase 6 — Dating (NX-12 geo fix)

```text
GOAL
Dating with 18+ gate, isolated data, match rules, openers/dormancy, moderation coverage — but not public exposure until staffing is proven.

SCOPE IN
- Opt-in + 18+ attestation, like/match, whisper openers (3), 7-day dormancy via remote config, block/report/appeal, moderation workflow.
- Remove geo coordinates (C-15) before any dating exposure.
SCOPE OUT
- No public dating launch. No social↔dating data joins in analytics/reports.

CONSTRAINTS
- INV-12: server-side attestation record, gate before every dating mutation.
- INV-11: limits from remote config, never hardcoded in the app.
- D-005/S-04: dating data must not appear in social feeds or exports.
- S-02/INV-08: no coordinates; township only.

READ
AGENTS.md §3 (INV-11, INV-12, S-02, S-04), §9; guide 03 (dating schema), 04 (dating), 08; migrations/002_dating.sql; internal/api/dating.go, whisper.go, attest.go, moderation.go.

ACCEPTANCE
- Under-18 / un-attested user blocked before any dating mutation.
- Opener count and dormancy change via remote config without an app release.
- No dating record readable from social schema paths; geo columns gone.
- Moderation coverage test for report → action → appeal.

EVIDENCE
evidence/phase6-dating.md: gate tests, remote-config change test, isolation query, moderation workflow.

STOP
- Moderation staffing/SLA not proven → keep dating disabled and say so.
- Geo removal would break existing rows without a plan → stop and propose expand/contract.
```

## Phase 7 — Premium Android (NX-13, NX-15, NX-16)

```text
GOAL
Production-quality Android experience: image cache/thumbnails, skeleton/empty/error/offline states, Myanmar font QA, low-end profiling, media pipeline.

SCOPE IN
- R2 presign → direct upload → re-encode/scan → thumbnails; EXIF strip; skeletons/states; font QA; FPS/startup/thumbnail budgets on a named device.
SCOPE OUT
- No iOS. No feature additions beyond polish and media.

CONSTRAINTS
- Media bytes never proxy through the API; validate MIME/size; scan before public (S-02).
- Fonts bundled; golden tests only in CI on Linux (never regenerate on Windows).
- Performance targets from AGENTS.md §13, measured on a named device/network/dataset.

READ
AGENTS.md §13; guide 06, 09 (media), 13; internal/api/uploads.go; mobile/lib/theme.dart, widgets.dart, screens.dart; e2e/k6.

ACCEPTANCE
- Cold start ≤2.5 s, warm ≤1.2 s, 60 FPS target on low-end Android, thumbnail ≤1 s.
- Upload of an EXIF-GPS photo yields a stripped public asset; unsafe MIME rejected.
- All UI states present (skeleton/empty/error/offline).

EVIDENCE
evidence/phase7-premium.md: device model + OS, trace/k6 output, EXIF fixture result, screenshots.

STOP
- No physical device → mark performance unverified; do not estimate.
```

## Phase 8 — Release (NX-11, NX-14, D-021, G7/G8)

```text
GOAL
Ship: full regression, load at 2× peak, security scan, backup restore, signed AAB, staged rollout, rollback rehearsal, on-call.

SCOPE IN
- Regression + load + scans, backup/restore and DR drill, signed AAB, Play listing, staged rollout, rollback rehearsal, status page, on-call.
SCOPE OUT
- No new features. No iOS. No unreviewed dependency upgrades.

CONSTRAINTS
- D-021 must be decided and implemented before any store submission (blocking).
- Verify upload certificate SHA-256 matches the recorded value before release; keystore never committed.
- Roll back code, not applied migrations (S-06). No force-push, no history rewrite.

READ
AGENTS.md §3, §9, §10, §13, §14; guide 09, 13, 14, 15; CREDENTIAL-ROTATION-RUNBOOK.md; .github/workflows/release.yml.

ACCEPTANCE
- G0–G8 evidence complete for the final SHA; load 2× peak within budget; restore drill RTO/RPO recorded.
- Signed AAB verified; staged rollout plan approved; rollback rehearsed.
- Store submission consistent with D-021 (no conflicting purchase flow).

EVIDENCE
evidence/phase8-release.md + per-gate files: SHA, CI run IDs, load report, store review status, rollback rehearsal.

STOP
- D-021 unresolved → refuse submission and state the blocking decision.
- Any live credential in the build/config → stop (NX-05 not closed).
```

---

## Phase → task → gate cross-reference

| Phase | Backlog items | Gate |
|---|---|---|
| 0 | NX-06 | G0 |
| 1 | NX-01, NX-05, NX-09, NX-11 | G0 |
| 2 | NX-02, NX-07 | G1 |
| 3 | NX-08, NX-16 | G2 |
| 4 | NX-13 (chat) | G3 |
| 5 | NX-03, NX-04, NX-10 | G4 |
| 6 | NX-12 | G6 |
| 7 | NX-15, NX-16 | G5/G7 |
| 8 | NX-14, release | G7/G8 |

Phase order is fixed by `AGENTS.md §14`. Only the integrity track (NX-01…NX-05) may run before Phase 0, because Phase 0 cannot be executed against an unreadable or leaking repository.
