# HANDOFF README — NEXUS → Perplexity Pro Computer

**Prepared:** 2026-12-09. **Bundle:** `PERPLEXITY-HANDOFF/` + `NEXUS-PERPLEXITY-HANDOFF.zip`.
**Status:** Context package ready. **Perplexity is not connected to the NEXUS source repository yet** — this is expected and is owner step 2 below, not a defect in the package.

---

## STEP 1 — Obtain the ZIP and context pack

- `NEXUS-PERPLEXITY-HANDOFF.zip` — self-contained bundle (documents + approved-spec attachments + hashes).
- Verify integrity before use: `sha256sum -c NEXUS-PERPLEXITY-HANDOFF.zip.sha256` (or compare the printed hash on Windows with `Get-FileHash`).
- Inside, `SHA256SUMS.txt` covers every file in `PERPLEXITY-HANDOFF/`.

## STEP 2 — Connect the canonical NEXUS source repository to Perplexity

- Connect **R1** (`C:\Users\KoMaw\Documents\nexus`), not the public scaffold repo.
- Prerequisite: R1 must first be committed and pushed at a readable SHA, **excluding `.env` / `.env.sms-test`**, after credential rotation (task NX-01). Do not connect the public `cmasoftwarecom-cell/Nexus` repo — it contains no source (40 scaffold/report files only).
- Record the exact SHA Perplexity is reading; every later evidence file must cite it.

## STEP 3 — Upload or attach the approved context and specification package

Attach, in this order:

1. `PERPLEXITY-CONTEXT-PACK.md` — the session primer.
2. `PROJECT-CONTEXT.md`, `SPECIFICATION-INDEX.md` — scope, decisions, conflicts.
3. `PERPLEXITY-HANDOFF/SPECIFICATION-MANIFEST.md` — exact spec list, paths, status, SHA-256.
4. `PERPLEXITY-HANDOFF/ATTACHMENTS/` — AGENTS.md, 00-INDEX.md, 16-PERPLEXITY-GUIDE.md, the Upgrade Plan, and the approved prototype v16.
5. Guide Parts 01–15 and the remaining top-level docs: attach on demand per phase, using the manifest paths and hashes. Do not bulk-upload the whole guide unless the session needs it.

## STEP 4 — Supply the Perplexity startup prompt

Open `PERPLEXITY-HANDOFF/STARTUP-PROMPT.md`. Paste the **session preamble**, then the **Phase 0** prompt from `PERPLEXITY-PHASE-PROMPTS.md`. The preamble forbids code changes without authorization and requires `BLOCKED: source not accessible at a stable SHA` when the repo is unreadable.

## STEP 5 — Begin engineering from the approved Master Backlog

- Work item order: `MASTER-ENGINEERING-BACKLOG.md` (NX-01…NX-16), sequenced by `TECHNICAL-DEPENDENCY-MAP.md`.
- No feature work before NX-06 (Phase 0 baseline). NX-01 gates all code tasks.
- Every item closes only with SHA + executed test output + CI run + evidence file (`AGENTS.md §12`).
- Owner decisions still open: **D-021** (store payments), **F-1 D-1…D-3** (device auth), C-1/C-2 (API contract).

---

## What is inside the bundle

| Path | Purpose |
|---|---|
| 13 package documents | Context, indexes, matrix, dependency map, backlog, test index, prompts, state, this README |
| `SPECIFICATION-MANIFEST.md` | 23 approved/reference specs: filename, original path, lines, status, SHA-256, sections |
| `ATTACHMENTS/` | Copies of the 5 most-needed approved files (originals untouched) |
| `STARTUP-PROMPT.md` | Preamble + first-session instruction |
| `SHA256SUMS.txt` | Hashes of every bundled file |

## What is NOT inside

- The source repository (connected separately in step 2 — deliberate).
- Any `.env`, credential, token, database dump, or user data.
- The 13 full guide parts as copies — they are referenced by path + hash to avoid drift from the canonical R2 tree.

## Integrity and preservation

- Originals were **copied**, never modified. R1, R2 and R3 trees are unchanged by packaging except new package files under R3.
- Specification hashes were computed from the R2 **worktree** (14 guide files are modified-but-uncommitted vs HEAD `691f456`); the worktree is the latest owner text and is what the manifest describes.
- If a specification file is edited later, its hash will no longer match the manifest — re-generate the manifest before the next handoff.
