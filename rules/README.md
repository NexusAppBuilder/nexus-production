# rules/ — NEXUS repository rules

This folder holds the **enforceable rule extract** of the NEXUS baseline: short, checkable MUST / MUST NOT rules with IDs you cite in PRs, review comments and evidence files.

## Files

| File | What it is | When to use |
|---|---|---|
| `NEXUS-RULES-v1.0.md` | The rules — `R-<AREA>-<NNN>` (hard stops, invariants, identity, privacy, money, data, API, build, tests, git, agent behaviour, evidence, performance, release) | Before writing code, in PR review, in CI gate checks |
| `README.md` | This index | — |

## Precedence (top wins)

1. Explicit instruction in the current task from the owner.
2. `AGENTS.md` — build, behaviour and process rules.
3. `docs/production-guide/` Parts 00–15.
4. The actual repository source, contracts and migrations (wins on facts).
5. The prototype and older spec papers (UX intent only).

`NEXUS-RULES-v1.0.md` is **derived** from `NEXUS-BASELINE-v1.0` (Rev 3) and `AGENTS.md`. It never outranks them. If they disagree → the baseline / AGENTS.md wins, and the mismatch is reported as a defect in the rules file (`R-CHG-002`).

## How to cite a rule

```
Fixes R-IDN-001 (device login requires proof of possession) — see BL-IDN-001.
```

## How to change a rule

Rules are **not** changed in a PR (`R-CHG-001`). Use the baseline change-control procedure (`NEXUS-BASELINE-v1.0` §17): RFC → class A/B/C → owner sign-off → new baseline version → matching `NEXUS-RULES-vX.Y` bump.

## What is **not** a rule here

- Market/pricing catalogue values beyond D-008 / D-009 — see baseline §6 and Part 11.
- SLO alert thresholds — Part 10.
- Gate evidence templates — Part 13 §10 (`NEXUS-RULES-v1.0.md` §13 summarizes them).

## Related

- `../NEXUS-BASELINE-v1.0.md` — the frozen baseline (as-is state + approved contracts + evidence rules)
- `../docs/production-guide/` — Parts 00–15 (the design detail the rules are extracted from)
