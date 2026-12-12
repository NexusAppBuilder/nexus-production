# SESSION STATE — Nexus

Handoff file. Read this first in a new session; then verify by reading the repository, not by trusting this file. Replace the content each session — keep it short and current.

---

## Current session

- **Updated:** 2026-12-09
- **Task:** Engineering context package (12 documents) for the GitHub → Perplexity Pro Computer handoff
- **Phase:** Stage 1 paused pending owner decisions; no feature phase started
- **Gate:** G0 not started; no CI run exists for the current tree.
- **Status:** **Package complete and uncommitted in R3. No source, spec, migration, index, remote, or history was modified. No test was executed this round.**

## This round (done)

Wrote/rewrote in `NEXUS-AGENT-EXECUTION/`: `PROJECT-CONTEXT.md` (v2), `SPECIFICATION-INDEX.md` (new; now C-1…C-15), `REPOSITORY-INVENTORY.md` (v2), `FILE-INDEX.md`, `SYMBOL-INDEX.md`, `REQUIREMENT-IMPLEMENTATION-MATRIX.md`, `TECHNICAL-DEPENDENCY-MAP.md`, `MASTER-ENGINEERING-BACKLOG.md` (NX-01…NX-16), `TEST-EVIDENCE-INDEX.md`, `PERPLEXITY-PHASE-PROMPTS.md`, `SESSION-STATE.md`; edited `PERPLEXITY-CONTEXT-PACK.md` (package map, Appendix B pointer, D-1…D-3).

New finding recorded as **C-15**: `migrations/002_dating.sql` stores `geography(Point,4326)`, contradicting INV-08 / S-02 ("no coordinates anywhere"). Logged, not fixed.

Handoff bundle finalized: `PERPLEXITY-HANDOFF/` (13 documents + `SPECIFICATION-MANIFEST.md`, `STARTUP-PROMPT.md`, 5 approved attachments, `SHA256SUMS.txt`) and `NEXUS-PERPLEXITY-HANDOFF.zip` (+ `.sha256`). Perplexity is **not** connected to R1 yet — that is owner step 2 in `HANDOFF-README.md`.

## Round 3 (done) — F-1 design

- Reviewed device authentication, sessions, recovery, schema, Flutter identity, tests, runbook; design delivered in chat (not committed as a file): proof-of-possession + nonce + revocation; options A/B/C; **A2 recommended**.
- **Awaiting owner decision D-1…D-3.** No code was changed.
- Rotating `DEVICE_AUTH_SECRET` does **not** unbind devices with the current code (see Round 2 F-1 note), contrary to runbook §4.1.

## Round 1 (done)

Index untracking: 182 staged deletions (`.env`, `.env.sms-test`, 180 Chrome files); local files preserved with identical hashes; `.gitignore` already covered the paths; no commit, push, or remote change. Details: `STAGE1-EXECUTION-REPORT.md`.

**R1 index still holds these 182 staged deletions. Do not unstage; no `git reset`/`restore`/`clean`.**

## Round 2 (done) — details in `STAGE1-ROUND2-REPORT.md`

- **C-06:** the embedded PAT returns **401** on `/user` and the repo → revoked. Anonymous probe 404. SSH to GitHub works as `bussinessmainacc-code`, but `git ls-remote git@…/NexusHub.git` → "Repository not found" → NexusHub still **UNKNOWN**. `origin` still embeds the dead credential; remote deliberately unchanged.
- **C-01 runtime:** disposable cluster — PG 16.15 on `127.0.0.1:55432` (initdb, trust, PostGIS created, roles `nexus_social`/`nexus_dating`, db `nexus`, migrations **001–016 only**, 017 excluded), separate Redis on `127.0.0.1:6380` in WSL (empty, `nosave`). Dev PG 5432 and Redis 6379 untouched. All destroyed afterwards; ports closed.
- **Result:** `go test ./internal/api -run 'TestEmailRecovery|TestDeviceLogin'` → **7 passed, 0 failed, 0.643s**, including register → 202 → recover → confirm → rebind → new device 200 / old device 202. Run against the R1 **worktree**, not HEAD.
- **F-1 (pre-existing, not fixed):** device login authenticates by `device_id` alone ([`auth.go:174`](file:///C:/Users/KoMaw/Documents/nexus/backend/internal/api/auth.go#L174)); `auto_code_hash` is written ([`auth.go:134`](file:///C:/Users/KoMaw/Documents/nexus/backend/internal/api/auth.go#L134), [`auth.go:304`](file:///C:/Users/KoMaw/Documents/nexus/backend/internal/api/auth.go#L304)) but never compared. So rotating `DEVICE_AUTH_SECRET` **does not unbind anyone** — Option B's "all devices re-bind" will not happen as documented. Runbook §4.1 and the `config.go` comment are wrong on this point.

## Repository map (do not conflate)

| Ref | Path | State |
|---|---|---|
| R1 source | `C:\Users\KoMaw\Documents\nexus` | `main` @ `8553997`; 182 staged deletions; 135 modified; 25 untracked; `origin` = NexusHub over https with a **dead** embedded token |
| R2 docs | `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab` | `main` @ `691f456`; 14 guide files modified; remote `git@github.com:NexusAppBuilder/Nexus-Platform-9a304783.git` |
| R3 reports | `NEXUS-AGENT-EXECUTION/` | `main` @ `c7d79fa`; remote is the public `cmasoftwarecom-cell/Nexus`; working tree dirty; new reports uncommitted/unpushed |

## Held / open

1. **NX-01 (P0):** owner commits/pushes R1 to a readable repo (no `.env*`, after rotations) — gates all external code work.
2. **F-1 decision D-1…D-3** — shapes NX-02 and what rotation actually changes; with current code the rotation's device impact is nil, not "all re-bind".
3. **C-01 / C-02 / C-03 / C-04 rotation** — owner window; runbook §4.1 must be corrected for F-1.
4. **D-021** store payments — blocks G8 and store builds; Stripe/coins UI currently in-app (C-6).
5. **NexusHub identity** — private / deleted / nonexistent; then swap `origin` to SSH.
6. **NX-09** migrations 012–017 tracking, 017 review (NX-03), C-15 geo fix (NX-12) — not authorized.

## Evidence gates (do not relax)

- No source = no code audit.
- No test execution = no test-passed report.
- No verified commit = no implementation-progress claim.
- Local green is not CI green. No CI run ID exists for this tree.

## Next action

Owner: authorize NX-01 (commit/push R1, excluding `.env*`, after rotation); decide F-1 (A2 recommended); decide D-021; schedule rotation of C-01/C-02 and DB passwords; confirm NexusHub state. Until NX-01, every external-agent Phase 0 attempt must return `BLOCKED: source not accessible at a stable SHA`.
