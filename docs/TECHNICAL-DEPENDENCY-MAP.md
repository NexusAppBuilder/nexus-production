# TECHNICAL DEPENDENCY MAP — NEXUS

**Verified:** 2026-12-09 against R1 `8553997` (dirty), R2 `691f456` (+14 uncommitted edits), R3 `c7d79fa`.
**Purpose:** the correct build order. Two rules dominate everything below:

1. **NX-01 gates all code work.** Perplexity (or any external agent) cannot audit, fix, or extend source it cannot read at a named SHA. Until NX-01, every code task must return `BLOCKED: source not accessible at a stable SHA`.
2. **No feature work before NX-06 (Phase 0 baseline).** `AGENTS.md §14` forbids writing feature code before the baseline audit exists.

This map records dependencies; it reorders nothing in the approved Phase 0→8 sequence.

---

## 1. Runtime stack (as built)

```text
Flutter Android app (mobile/lib, 17 files)
   │  HTTP/JSON + Bearer (NexusApi._send 233)
   ▼
cmd/api  (stdlib net/http, 78 routes, server.go:102)
   ├── internal/api         handlers (20 files)
   ├── internal/auth        HS256 JWT (jwt.go)
   ├── internal/config      env (config.go)
   ├── internal/store       pgx pools (store.go:75)
   ├── internal/payments    Stripe (3 files)
   ├── internal/attest, covergate, crypto, email, gauth,
   │   observability, ratelimit, socialprov      (support)
   ▼
PostgreSQL 16 (schemas social, dating, market, ledger, identity; 001–017)
Redis 7 (OTP, rate limits, caches)
Local disk media (uploads.go)  ── R2/CDN: absent
```

Absent layers (approved target): GraphQL BFF + SDL, `social`/`dating`/`worker`/`admin`/`seed` services, WebSocket, Flutter Web dashboard, ledger package, `ops` schema, R2 presign pipeline.

## 2. Layer dependency chain

| Layer | Depends on | Delivers | State |
|---|---|---|---|
| L0 Specs | — | invariants, decisions, contracts | approved (D-021 open) |
| L1 Repo integrity | L0 | readable source at a SHA | **broken (NX-01)** |
| L2 Database | L1 | schema, migrations, roles, RLS | 001–017, 012–017 untracked (NX-09) |
| L3 Auth/session | L2 | identity, tokens, recovery, device binding | implemented, F-1 broken (NX-02) |
| L4 Ledger/money | L2, L3 | double-entry, coins, payments | 017 unapplied (NX-03) |
| L5 Backend domains | L3, L4 | social, chat, whisper, dating, market, moderation, DSR, uploads | implemented, mostly unexecuted |
| L6 API contract | L5 | one public API | REST today; GraphQL required (C-1/C-2) |
| L7 Mobile | L6 | UI, offline, l10n, push | UI only (NX-13) |
| L8 Dashboard | L6 | admin + RBAC + audit | absent (NX-10) |
| L9 Infra/CI | L2, L5 | deploy, secrets, pipelines | Caddy/compose; CI unproven (NX-11/NX-14) |
| L10 QA/gates | all | G0–G8 evidence | none for current SHA |
| L11 Store/launch/ops | L7, L9, L10 | D-021 resolution, rollout, SLOs | blocked by D-021 |

Rule of thumb: a change in Ln cannot be validated until L(n-1) is verified. Testing a ledger invariant (L4) before the schema is tracked (L2) produces evidence that cannot be reproduced by CI.

## 3. Task DAG (NX-01…NX-16)

```text
                         ┌──────────────┐
                         │ NX-01 source │  (owner: commit+push R1, no .env*)
                         └──────┬───────┘
        ┌───────────┬───────────┼───────────┬───────────┬───────────┐
        ▼           ▼           ▼           ▼           ▼           ▼
     NX-02       NX-03       NX-05       NX-06       NX-09       NX-11
   F-1 device   ledger 017  secrets      Phase 0     migrations  CI for
   auth proof   + S-01      + PAT scrub  baseline    track/run   real repo
        │           │           │           │           │           │
        ▼           ▼           │           ▼           │           │
     NX-07       NX-04         │        NX-08        NX-12        NX-14
   sessions    D-021 payments  │        API contract privacy      ops/alerts
        │           │           │           │           │           │
        ▼           ▼           ▼           ▼           ▼           ▼
     NX-13 ◀──── NX-04       (closed)    NX-10       NX-15       NX-16
     mobile                      dashboard  media      perf
```

Edges (each item lists only its hard prerequisites):

| Task | Hard prerequisites | Why |
|---|---|---|
| NX-01 | owner authorization | only GitHub-visible repo lacks source |
| NX-02 | NX-01 | cannot patch `auth.go` unreadable repo |
| NX-03 | NX-01, D-021 decision scope | 017 is untracked; money rules depend on store option |
| NX-04 | owner (D-021) | policy decision, not engineering |
| NX-05 | NX-01, owner rotation window | needs repo to scrub config; rotation is owner-run |
| NX-06 | NX-01 | baseline commands require the real tree |
| NX-07 | NX-02 | session revocation depends on device-proof model |
| NX-08 | NX-01, owner (C-1/C-2) | ratify REST vs build GraphQL |
| NX-09 | NX-01 | 012–017 must be in a commit before tracking |
| NX-10 | NX-06, NX-08 | dashboard needs baseline + stable API contract |
| NX-11 | NX-01 | workflows must run on the real repo |
| NX-12 | NX-06 | privacy fixes need regression baseline |
| NX-13 | NX-02, NX-04 | secure storage needs session model; paywall needs D-021 |
| NX-14 | NX-11 | alerts/deploy evidence needs CI |
| NX-15 | NX-12 | media pipeline needs privacy rules (EXIF) |
| NX-16 | NX-06 | budgets measured against baseline |

Cycle check: none. Longest critical path = NX-01 → NX-06 → NX-12 → NX-15 → NX-16 (privacy/media/perf), or NX-01 → NX-02 → NX-07 → NX-13 for the app track.

## 4. Gate mapping (Part 13, G0–G8)

| Gate | Theme | Blocking dependencies |
|---|---|---|
| G0 | Foundations | NX-01, NX-06, NX-09, NX-11 (CI + fresh migrate + secret scan) |
| G1 | Identity | NX-02, NX-07, NX-05 |
| G2 | Social core | NX-06, NX-08, NX-12 (feed SLO, IDOR) |
| G3 | Chat | NX-13 (offline queue, FCM), NX-07 (WS auth) |
| G4 | Business | NX-03, NX-04, NX-09 |
| G5 | Growth | NX-12 (analytics privacy); groups/events/referrals missing |
| G6 | Dating | INV-08/C-15 geo fix (NX-12), 18+ gate, moderation staffing |
| G7 | Hardening | NX-14, NX-15, NX-16 |
| G8 | Launch | D-021, store assets, on-call |

`D-021` is the only gate-blocking decision with no engineering substitute. `D-022` is already decided (Flutter Web).

## 5. Cross-cutting dependency notes

- **Secrets (NX-05) block CI (NX-11):** workflows cannot be green while `JWT_SECRET`/`DEVICE_AUTH_SECRET` defaults and `.env*` handling are unresolved; and `.env` files must never enter history.
- **Migrations (NX-09) block every DB test:** integration tests call `resetDB` → `FlushDB`, so they need a dedicated Redis; and `017` changes coin/ledger behavior that `payments_test.go` assumes.
- **API contract (NX-08) blocks dashboard and mobile refactors:** building GraphQL first, then discarding it for REST, wastes both client tracks. Decide before NX-10/NX-13.
- **F-1 (NX-02) blocks session work and any rotation plan:** rotating `DEVICE_AUTH_SECRET` today has **no device impact** because the hash is never compared (`auth.go:177–180`); the runbook's "all devices re-bind" is false until NX-02 lands.
- **C-15 geo (NX-12) blocks G6:** dating cannot pass privacy review while `geography(Point,4326)` exists.

## 6. What must not be parallelized

- Do not write feature code while NX-01…NX-05 are open (§14).
- Do not build the dashboard before NX-08 fixes the API contract (avoids double implementation).
- Do not apply migration 017 before NX-03 review and NX-09 tracking (S-06).
- Do not rotate credentials before F-1's decision, or the rotation will be documented with a false blast radius.
