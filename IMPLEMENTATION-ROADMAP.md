# IMPLEMENTATION ROADMAP — NEXUS (Phase 0 output)

**Date:** 2026-12-12 · **Source:** `nexus-production` @ `c23120f`
**Basis:** AGENTS §14 phases, 13 §9 gates, `TECHNICAL-DEPENDENCY-MAP.md` ordering.
**Status convention:** NOT STARTED / IN PROGRESS / BLOCKED. No dates are invented; sequencing only.

---

## 1. Position today

| Item | Status | Evidence |
|---|---|---|
| Phase 0 baseline audit | **Complete (this document set)** | `evidence/phase0-baseline.md` |
| Gate G0 (foundations) | **OPEN** | no CI, no migrate, no compose, no scripts |
| Phase 1 (foundation) | **NOT STARTED** | 0 Go/Dart source |
| Source availability | Available at stable SHA, owner-designated | `c23120f`, 26 tracked files, 0 source |

---

## 2. Decision gate before Phase 1

| Decision | Why it blocks | Owner input needed |
|---|---|---|
| Layout ADR: root `cmd/`+`internal/` vs `backend/…`; `mobile/` vs `apps/mobile/` | Every build/run command and the module path depend on it (C-1/C-2) | Choose one; record in 00-INDEX or ADR |
| Migration numbering: new chain at `001` vs resume at `012` | 02 §7 assumes R1 history (`schema_version = 11`); this repo has no schema | Choose; write into the migration policy |
| D-021 store payments | Blocks G8, not Phase 1 | Keep open |

---

## 3. Phases (ordered)

| Phase | Scope (from AGENTS §14) | Exit gate | Prerequisites | Status |
|---|---|---|---|---|
| **1. Foundation** | Flavors dev/staging/prod; API/GraphQL/WS client skeletons; token storage + refresh; router/theme/l10n; `/healthz` + `/readyz`; migration tracking; CI | G0 | Layout ADR; CI runner; compose | NOT STARTED |
| **2. Identity** | Google/Apple server verification; refresh rotation + reuse burn; device registration/logout/deletion/migration; rate limits; audit | G1 | Phase 1 | NOT STARTED |
| **3. Social** | Cursor feed, post create/upload, likes/comments/follow, profile, notifications, optimistic UI | G2 | Phase 2; media pipeline | NOT STARTED |
| **4. Chat** | WS reconnect/backoff, persistent outbox, idempotency, ACK/delivered/read, offline retry, FCM | G3 | Phase 3 | NOT STARTED |
| **5. Business** | Profile/claim/verification, business post, boost, points ledger, reconciliation, admin approvals | G4 | Phase 4; ledger | NOT STARTED |
| **6. Dating** | 18+ attestation, like/match, block/report/appeal, moderation workflow (flag until staffing) | G6 (flag) | Phase 5; T&S staffing | NOT STARTED |
| **7. Premium Android** | Image cache/thumbnails, skeletons/states, Myanmar font QA, low-end profiling | G7 | Phases 1–6 | NOT STARTED |
| **8. Release** | Full regression, load, security scan, backup restore, signed AAB, staged rollout, rollback rehearsal | G8 | G7; D-021 closed | NOT STARTED |

---

## 4. Critical path

1. Layout ADR + migration numbering decision.
2. G0 scaffolding: `go.work` (if chosen), `backend/` tree or root tree, config package, health
   endpoints, `cmd/migrate` runner, first migration, dev compose, scripts, CI.
3. Identity → Social → Chat → Business → Growth/Dating → Hardening → Launch, each gated by its
   evidence file.

---

## 5. Explicitly out of scope until decided

- GraphQL BFF vs REST contract finalisation (C-1/C-2).
- Any in-app purchase or Stripe code (D-021).
- Dating exposure before moderation staffing.
- iOS (owner directive: Android-only for launch).

---

## 6. Definition of done

Every phase item closes only with: commit SHA, green CI run ID, test output, evidence file in
`evidence/<item-id>.md`, and a rollback note for schema/auth/money/infra changes (AGENTS §12).
