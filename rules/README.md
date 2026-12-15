# rules/ — NEXUS repository rules

Two layers — **canonical** first, **derived appendix** second.

| Layer | Files | Status |
|---|---|---|
| **Canonical** | `RULES.md` · `00-program-index.md` · `01-project-governance.md` · `02-architecture.md` · `03-performance-engineering.md` · `04-security-privacy.md` · `05-testing-release.md` · `06-repository-protection.md` · `SHA256SUMS` | **Normative** — this is what governs |
| **Derived appendix** | `NEXUS-RULES-v1.0.md` · this `README.md` | Non-normative lookup index (`R-<AREA>-<NNN>` → `BL-*`); the canonical files win on any difference |

## Read order

1. `RULES.md`
2. `00-program-index.md` → `01` … → `06-repository-protection.md`
3. `NEXUS-RULES-v1.0.md` — lookup only: every rule carries a `BL-*` / `INV-nn` / `S-nn` / `AGENTS.md` source so you can jump to the canonical text.

## Precedence (top wins)

1. Explicit instruction in the current task from the owner.
2. `AGENTS.md` — build, behaviour and process rules (lives in the spec repo `NexusAppBuilder/Nexus-Platform-9a304783` @ `691f456`).
3. `docs/production-guide/` Parts 00–15 (same spec repo).
4. The actual repository source, contracts and migrations (wins on facts).
5. The prototype and older spec papers (UX intent only).

`NEXUS-RULES-v1.0.md` is **derived** from `NEXUS-BASELINE-v1.0` (Rev 3) and `AGENTS.md`. It never outranks them or the canonical rules. If they disagree → canonical / baseline / AGENTS.md wins, and the mismatch is reported as a defect in the appendix.

## How to cite

```
Fixes R-IDN-001 (device login requires proof of possession) — see BL-IDN-001.
(canonical rule: rules/04-security-privacy.md)
```

## How to change a rule

A rule is **not** changed in a code PR (`R-CHG-001`).
- Canonical rules: follow the baseline change-control procedure (`NEXUS-BASELINE-v1.0` §17) — RFC → class A/B/C → owner sign-off → new baseline version.
- Appendix: regenerated from the baseline after a canonical change.

## What is **not** a rule here

- Market/pricing catalogue values beyond D-008 / D-009 — see baseline §6 and Part 11.
- SLO alert thresholds — Part 10.
- Gate evidence templates — Part 13 §10 (`NEXUS-RULES-v1.0.md` §13 summarizes them).

## Related

- `../NEXUS-BASELINE-v1.0.md` — the frozen baseline (as-is state + approved contracts + evidence rules)
- `../Baseline/` — historical baseline records (Rev A → Rev D archive)
- `../docs/` — roadmap, retention matrix, test protocol, verification script
