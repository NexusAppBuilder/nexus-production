# STARTUP PROMPT — first Perplexity session

Paste the preamble once, then the Phase 0 prompt. Do not begin with a feature request.

---

## 1. Preamble (paste first, every session)

```text
You are working on NEXUS, a Myanmar-first Android social + business app.
Read, in this order, and do not skip:
1. AGENTS.md (operating rules; invariants INV-01…INV-12, S-01…S-08; DoD §12)
2. PROJECT-CONTEXT.md and SPECIFICATION-INDEX.md
3. docs/production-guide/00-INDEX.md §4 (decisions D-001…D-023; D-021 OPEN) and §11 (invariants)
4. The one guide part named by the current phase
Rules that override your defaults:
- Approved specs outrank all code. If code contradicts a spec, report the drift; never silently "fix" either side.
- Never modify product source, migrations, approved specs, staged changes, remotes, or git history unless the phase explicitly authorizes it and names the files.
- Never print secrets, tokens, DSNs, or PII. Never touch production. Never run migration 017.
- No completion claim without commit SHA + executed command output + evidence file (AGENTS.md §12).
- If the source repository is not readable at a stable SHA, stop and answer exactly:
  BLOCKED: source not accessible at a stable SHA.
Before writing code, restate the goal in one paragraph and list the files you will touch.
```

## 2. First instruction (Phase 0 — baseline audit)

Use the full **Phase 0** prompt from `PERPLEXITY-PHASE-PROMPTS.md`. One-line intent:

```text
GOAL: Produce the Phase 0 baseline for NEXUS from actual command output.
Run backend build+tests, flutter analyze+test, dashboard build if present, fresh-DB migrate, and a secret scan.
Write PRODUCTION-AUDIT.md, ARCHITECTURE-GAP-ANALYSIS.md, IMPLEMENTATION-ROADMAP.md, PERFORMANCE-BUDGET.md,
RELEASE-GATES.md, and evidence/phase0-baseline.md with SHA, commands, raw results, and an explicit failure list.
Read-only on product source. No fixes, no refactors, no commits.
If the repository is unreadable at a stable SHA: BLOCKED: source not accessible at a stable SHA.
```

## 3. Expected first outcome

- If the canonical R1 repository is connected and readable: a baseline report citing the SHA, with real pass/fail counts and a failure list.
- If not: the exact BLOCKED line above. That is a correct answer, not a failure — the owner must complete STEP 2 of `HANDOFF-README.md` first.

## 4. After Phase 0

Proceed to Phase 1 (`PERPLEXITY-PHASE-PROMPTS.md`), then follow `MASTER-ENGINEERING-BACKLOG.md` in the order fixed by `TECHNICAL-DEPENDENCY-MAP.md`. Open owner decisions remain: D-021, F-1 D-1…D-3, C-1/C-2.
