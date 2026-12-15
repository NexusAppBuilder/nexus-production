# Provenance copies — docs/production-guide/

**Purpose:** working-tree copies of the eight removed files that the Owner-ratified rules program still cites as provenance — in `rules/README.md`, `rules/OWNER-DECISIONS.md`, `rules/RULES.md`, and `rules/00-program-index.md`. Restored byte-for-byte from git commit `04ad6fd` (parent of `e6a8c82`) on owner instruction, 2026-12-15.

These files are **historical provenance only**. They are not live rules, not the guide set, and must not be treated as authority. Precedence is unchanged (`RD-026`): owner decisions > owner corpus (`Baseline/`) > rules program (`rules/`) > guide set (`project-building/` + root `README.md`) > repository code.

**The guide set is not here.** Parts 00–16 live in `project-building/` by process folder; main process anchors are root `README.md`, `evidence/`, and `references/`. See the root `README.md`.

| File (in this folder) | Original path | Cited by |
|---|---|---|
| `NEXUS-BASELINE-v2.0-RevC.2.md` | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md` | `rules/OWNER-DECISIONS.md` — `RD-025`, `[O]-01`…`[O]-11`, `RD-030`, `RD-038`, `RD-039`, `RD-040` |
| `NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md` | `Baseline/[H]/NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md` | `rules/OWNER-DECISIONS.md` — `RD-026` |
| `NEXUS-BASELINE-v1.0.md` | `NEXUS-BASELINE-v1.0.md` | `rules/README.md` §"canonical sources" (`../NEXUS-BASELINE-v1.0.md`), `rules/OWNER-DECISIONS.md` — `D-1…D-3` |
| `NEXUS-RULES-v1.0.md` | `rules/NEXUS-RULES-v1.0.md` | `rules/README.md` — derived appendix / lookup only |
| `NEXUS-RULES-APPENDIX-MAP.md` | `rules/NEXUS-RULES-APPENDIX-MAP.md` | `rules/README.md`, `rules/OWNER-DECISIONS.md` — `RD-026`, `RD-042` (`MAP-C17`) |
| `APPENDIX-REMEDIATION.md` | `rules/APPENDIX-REMEDIATION.md` | `rules/README.md` |
| `REV5-RE-DERIVATION-DRAFT.md` | `rules/REV5-RE-DERIVATION-DRAFT.md` | `rules/OWNER-DECISIONS.md` — `RD-027`, §2 |
| `NEXUS-RETENTION-MATRIX.md` | `docs/NEXUS-RETENTION-MATRIX.md` | `rules/OWNER-DECISIONS.md` — `RD-043` |

Not restored here (uncited by `rules/`): `Baseline/[H]/NEXUS-BASELINE-v2.0-RevA.md`, `RevC.md`, `RevC.1.md`, `RevC.3.md`, `RevC.5.md`, `Baseline/[H]/NEXUS-BASELINE-v1.0.md`, `Baseline/[H]/recovery/owner-corpus-8-files.zip`, `docs/COMMIT-PLAN.md`, `docs/archive/COMMIT-PLAN (1).md`, `docs/NEXUS-MASTER-EXECUTION-ROADMAP.md`, `docs/NEXUS-VPNFREE-TEST-PROTOCOL.md`, `docs/verify-baseline.ps1`. They remain in git history only.

Citations inside these files to their original sibling paths (for example `../NEXUS-BASELINE-v1.0.md`) refer to where the file sat at the time it was written; within this folder all eight sit side by side.
