# rules/ — NEXUS repository rules

Two layers — **canonical** first, **derived appendix** second.

| Layer | Files | Status |
|---|---|---|
| **Owner decisions** | `OWNER-DECISIONS.md` | Non-archived owner decisions register — highest precedence (`RD-026`) |
| **Canonical** | `RULES.md` · `00-program-index.md` · `01-project-governance.md` · `02-architecture.md` · `03-performance-engineering.md` · `04-security-privacy.md` · `05-testing-release.md` · `06-repository-protection.md` · `SHA256SUMS` | **Normative** — this is what governs. All eight files `APPROVED` — Owner-ratified 2026-12-15 (KOMAW / Owner); rule text unchanged from the ratified versions |
| **Derived appendix** | `NEXUS-RULES-v1.0.md` · this `README.md` | Non-normative lookup index (`R-<AREA>-<NNN>` → `BL-*`); the canonical files win on any difference |

## Read order

0. `OWNER-DECISIONS.md` — owner decisions (highest precedence; non-archived register)
1. `RULES.md`
2. `00-program-index.md` → `01` … → `06-repository-protection.md`
3. `NEXUS-RULES-v1.0.md` — lookup only: every rule carries a `BL-*` / `INV-nn` / `S-nn` / `AGENTS.md` source so you can jump to the canonical text.

## Precedence (top wins)

Owner-stated five-layer order (`RD-026`, `OWNER-DECISIONS.md`; `RULES.md` §3, `00` line 6):

1. Owner written decision (`rules/OWNER-DECISIONS.md`)
2. Owner source corpus (`Baseline/`: Identity v1.2/v1.3, Building Documents, Location/Nearby, Abuse/Offline, UX ratification)
3. This program — `RULES.md` + `00`–`06` (`APPROVED`, Owner-ratified 2026-12-15)
4. Technical guide proposals (R2 numbered guide including `AGENTS.md`, blueprints, prototype)
5. Repository code — evidence only, never authority

`NEXUS-RULES-v1.0.md` is a **derived, non-normative appendix** written against `AGENTS.md` / an older baseline; it is not authoritative. If it disagrees with the canonical rules, the owner corpus or the owner decisions → the higher layer wins and the mismatch is recorded (`rules/APPENDIX-REMEDIATION.md`, `rules/NEXUS-RULES-APPENDIX-MAP.md`).

## How to cite

```
Fixes R-IDN-001 (device login requires proof of possession) — see BL-IDN-001.
(canonical rule: rules/04-security-privacy.md)
```

## How to change a rule

A rule is **not** changed in a code PR.
- Canonical rules: `RULES.md` §8 — owner approval + version bump + changelog entry; update `SHA256SUMS` in the same commit as the files it covers.
- Appendix: non-normative; archive as `[H]` or regenerate after a canonical change (`APPENDIX-REMEDIATION.md`).

## What is **not** a rule here

- Ledger / points / vouchers / boosts / business posts / marketplace — held out of v1 by `RD-027` (`OWNER-DECISIONS.md`); not part of this rule set or the corrected baseline.
- SLO alert thresholds — Part 10; performance and reliability targets are `[O]-10` (targets only, no PASS without an artifact — `PERF-15`).
- Gate evidence templates — Part 13 §10 (`NEXUS-RULES-v1.0.md` §13 summarizes them).

## Related

- `../NEXUS-BASELINE-v1.0.md` — Rev 4 baseline of record (`PROPOSED`, not ratified; corrected Rev 5 pending)
- `../Baseline/` — historical baseline records (Rev A → Rev D archive)
- `../docs/` — roadmap, retention matrix, test protocol, verification script
