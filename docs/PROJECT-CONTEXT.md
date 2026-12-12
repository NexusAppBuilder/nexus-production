# PROJECT CONTEXT — NEXUS (v2)

**Verified:** 2026-12-09 against R1 `85539970ce84cd1518910bf54ac7f2d98432a148` (dirty worktree), R2 `691f456` (+14 uncommitted doc edits), R3 `c7d79fa`.
**Purpose:** entry point for a new engineer or agent. Source code and approved specs outrank this file; when they diverge, report the drift.
**Read order:** this file → `SPECIFICATION-INDEX.md` → `REPOSITORY-INVENTORY.md` → the task's row in `REQUIREMENT-IMPLEMENTATION-MATRIX.md` → only the files named by `SYMBOL-INDEX.md` / `FILE-INDEX.md`.

---

## 1. What Nexus is (approved, frozen)

Myanmar-first social + local-business super-app; Android launch platform; iOS out of scope.

- **Tier 1 (free):** feed (For You / Nearby), posts (Feeling, Photo, Nearby), chat, profile, groups, events, referrals, 18+ dating.
- **Tier 2 (business):** everything above plus business composer, points wallet, paid business posts, boosts, page verification, page tools.
- **Contractual invariants:** INV-01…INV-12 and S-01…S-08 (`AGENTS.md §3`, `docs/production-guide/00-INDEX.md §11`, lines 298–317). Never break them.
- **Frozen decisions:** D-001…D-023 (`00-INDEX.md §4`, lines 98–120). **D-021 (store payments) is open and blocks launch.** D-022 = Flutter Web dashboard; D-023 = GCP KMS + Play Integrity.
- **UX reference:** `nexus-social-shell-v16.html` (22 screens) — a reference, never production code.

## 2. Repositories (never conflate)

| Ref | Path | Role | State |
|---|---|---|---|
| R1 | `C:\Users\KoMaw\Documents\nexus` | **The implementation** | `main` @ `8553997`; 182 staged deletions, 135 modified, 25 untracked; implementation lives in the worktree |
| R2 | `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab` | Approved specs, guide 00–16, prototype | `main` @ `691f456` + 14 uncommitted guide edits |
| R3 | `R2/NEXUS-AGENT-EXECUTION/` | Reports + this context package | own repo `main` @ `c7d79fa`; dirty |

The public GitHub repo (`Nexus`) mirrors only R3's scaffold/reports: **40 files, no source.** Until R1 is committed and pushed to a readable repo (task NX-01), no agent can audit code from GitHub.

## 3. Actual vs approved architecture (short)

| Layer | Approved target | Built today |
|---|---|---|
| API | GraphQL BFF, REST only for auth/media/health (D-003) | REST/JSON monolith, 78 routes, stdlib `net/http` |
| Services | `bff`, `social`, `dating`, `worker`, `admin`, `seed` | `cmd/api` + `cmd/migrate` |
| Realtime | WebSocket subscriptions | none |
| Dashboard | Flutter Web (D-022) | absent |
| Media | presign → R2 → re-encode/scan | local disk |
| Edge | Nginx + Cloudflare | Caddy + Prometheus/Grafana |
| Mobile | offline queue, FCM, ARB l10n | Flutter UI only; none of those three |
| Ledger | double-entry package + `ops` schema | coins logic in handlers; `017_ledger_posting.sql` untracked |

## 4. Implementation state (one line per area; evidence in the matrix)

Auth/recovery: implemented and runtime-tested (7/7, disposable PG+Redis) but **F-1 critical**: device login accepts `device_id` + phone with no proof (`auth.go:161`), `auto_code_hash` is never read. Sessions: HS256 24 h access / 30 d refresh, no rotation or revocation. Social/chat/whisper/dating/market/coins/payments/notifications/moderation/DSR/uploads/attestation: implemented, statically reviewed, **not executed in this engagement** except auth. Flutter: 17 lib files covering all main screens, 5 test files. Missing: dashboard, GraphQL, WebSocket, ledger package, ARB, FCM, offline queue, `ops` schema, EXIF/R2 pipeline.

## 5. Critical blockers

| ID | Blocker | Consequence |
|---|---|---|
| P0-A | GitHub has no source; R1 uncommitted | Perplexity cannot read the codebase (NX-01) |
| P0-B | F-1 device-auth bearer flaw | Account takeover with `device_id` + phone (NX-02) |
| P0-C | Ledger 017 unapplied/unverified; D-021 open with Stripe/coins UI in-app | Financial-integrity and store-policy risk (NX-03/NX-04) |
| P0-D | Local `.env*` present; revoked PAT still embedded in R1 remote; rotations open | Credential exposure (NX-05) |
| P1 | Session model, privacy (plaintext email), CI evidence, migration governance, rate limits | Gate G0–G4 cannot pass |

## 6. Constraints for every agent session

- Specs first; code is evidence of implementation only. Do not redesign frozen decisions.
- Never modify R1 source/migrations, R2 approved specs, staged changes, remotes, or history. No commit/push. No migration execution. No production DB. No credential handling.
- No task is "done" without commit SHA + executed tests/CI + evidence file (`AGENTS.md §12`).
- Report drift (C-1…C-15 in `SPECIFICATION-INDEX.md`) instead of silently "fixing" either side.

## 7. Package map

| File | Answers |
|---|---|
| `SPECIFICATION-INDEX.md` | Which document governs what; decisions; conflicts |
| `REPOSITORY-INVENTORY.md` | What exists in each repo, counts, absent paths |
| `FILE-INDEX.md` | Path → module → responsibility → spec → tests |
| `SYMBOL-INDEX.md` | Exact symbols with verified line numbers and callers |
| `REQUIREMENT-IMPLEMENTATION-MATRIX.md` | Requirement → evidence → status → gap |
| `TECHNICAL-DEPENDENCY-MAP.md` | Correct build order and task DAG |
| `MASTER-ENGINEERING-BACKLOG.md` | NX-01…NX-16 with acceptance, tests, evidence, stop |
| `TEST-EVIDENCE-INDEX.md` | Commands, prerequisites, executed vs unverified |
| `PERPLEXITY-CONTEXT-PACK.md` | One-file session primer |
| `PERPLEXITY-PHASE-PROMPTS.md` | Phase 0–8 paste-ready prompts |
| `SESSION-STATE.md` | Current handoff and next action |

**Next action:** owner authorizes NX-01 (commit/push R1 to a readable repo, excluding `.env*`, after rotations). Until then Phase 0 must return `BLOCKED: source not accessible at a stable SHA`.
