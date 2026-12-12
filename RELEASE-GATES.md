# RELEASE GATES — NEXUS (Phase 0 output)

**Date:** 2026-12-12 · **Source:** `nexus-production` @ `c23120f`
**Basis:** 13 §9.1 gate definitions. Status is assessed only from evidence that exists in this repo
today. No gate can pass without a green CI run for the candidate SHA.

| Gate | Theme | Exit evidence (abridged) | Status | Missing |
|---|---|---|---|---|
| **G0** | Foundations | CI lint/vet/test; fresh-DB migrate; dev compose boots; backup+restore drill; secrets scan clean; staging exists | **OPEN** | CI absent; migrate absent; compose absent; drill not run; staging absent (secret scan: clean this run) |
| **G1** | Identity | Google/Apple verification tests; refresh rotation + reuse burn; device bind + 1/30-day migration + 24 h cancel; auth rate limits; onboarding on 2 devices | **OPEN** | no identity code |
| **G2** | Social core | 3 post kinds; media EXIF strip; For You excludes business posts; Nearby township; likes/comments; block/mute; report intake; feed SLO; IDOR/upload tests | **OPEN** | no social code, no schema |
| **G3** | Chat | Idempotent send; offline queue + reconnect exactly-once; WS auth; block enforcement; push on 2 platforms; dormancy job; 1,000-socket load | **OPEN** | no chat code |
| **G4** | Business & money | Tier gating; ledger invariants; pricing 4/8/15; double-spend; vouchers; boost; verification; receipts; reconciliation; dashboard money screens + RBAC/audit | **OPEN** | no ledger, no dashboard |
| **G5** | Growth | Server-side referral attribution; groups; event interest; growth events; no PII; k≥20 suppression | **OPEN** | no growth code |
| **G6** | Dating (flag) | 18+ gate; profile/photos; like/match; 3 openers / 7 days config; isolation from social reports; moderation coverage; staffing confirmed | **OPEN** | no dating code; staffing not evidenced |
| **G7** | Hardening | Pentest complete and high/critical fixed; 2× peak load within SLO; DR drill RTO 2 h / RPO 15 m; a11y/localization pass; dashboards/alerts; on-call; runbooks drilled | **OPEN** | external pentest not scheduled |
| **G8** | Launch | Store listings approved; staged rollout; status page; support macros; privacy policy; go/no-go; rollback rehearsed | **OPEN** | D-021 (store payments) unresolved |

---

## 1. Current gate position

- G0 entry criteria are not met: no CI pipeline exists, no migration runner, no compose stack.
- The only G0-adjacent positive result today: high-signal secret scan found **0** hits (one run,
  working tree + tracked files).
- No gate evidence files exist; the expected location (`docs/production-guide/evidence/Gx.md`) is not
  present in this repository.

---

## 2. External gates that cannot be waived

- Independent penetration test before G7 exit.
- Moderation staffing with a P1 SLA before Dating is user-reachable and before G8.
- Store payments policy (D-021) closed before any store submission.
- Owner-signed go/no-go for G8.

---

## 3. Rule for advancing a gate

1. Candidate SHA fixed and pushed to a readable repository.
2. CI green for that SHA (run ID recorded).
3. Evidence file filled with commands and raw output; secrets masked.
4. Approver signs; any missing row keeps the gate open.

A local run, a chat statement, or a document claim is not gate evidence.
