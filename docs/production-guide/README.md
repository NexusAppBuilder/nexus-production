# Provenance record — docs/production-guide/

**Status (2026-12-15, owner instruction):** this folder holds **no provenance copies**. The eight removed files that `rules/` cites as provenance were restored here from git commit `04ad6fd` on 2026-12-15, then audited against the guide set in `project-building/`. Every one of the eight contained content that conflicts with the guide set, so all eight were removed from the working tree on owner instruction. They remain in git history only (`04ad6fd` and earlier).

**The guide set is not here.** Parts 00–16 live in `project-building/` by process folder; main process anchors are root `README.md`, `evidence/`, and `references/`. See the root `README.md`.

These files were **historical provenance only** — never live rules, never the guide set. Precedence is unchanged (`RD-026`): owner decisions > owner corpus (`Baseline/`) > rules program (`rules/`) > guide set (`project-building/` + root `README.md`) > repository code. Citations to these files inside `rules/` remain provenance citations, not live links. `rules/` itself was removed from the working tree on owner instruction, 2026-12-15 (git history only, last at commit `aec8c9c`), so no rules document is live in the working tree either.

## Removed — conflicting content (8 of 8)

| File (removed) | Original path | Cited by | Conflict with the guide set (`project-building/`) |
|---|---|---|---|
| `NEXUS-BASELINE-v2.0-RevC.2.md` | `Baseline/[H]/` | `RD-025`, `[O]-01`…`[O]-11`, `RD-030`, `RD-038`, `RD-039`, `RD-040` | Allows Guest accounts (INV-03, INV-14) vs guide "Google/Apple only, no guest"; Nearby Discovery with geohash-7 + jitter + raw GPS in memory vs guide no GPS / no coordinates (INV-08, SEC-05, 03 §1.4); iOS in scope vs guide Android-first / iOS out of scope; different precedence and `[O]` mapping |
| `NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md` | `Baseline/[H]/` | `RD-026` | Unadopted draft; Guest accounts allowed; Android + iOS both in scope; precedence differs from `AGENTS.md` §0; `[O]-08` mapped to OTP/SMS vs `[O]-08` Nearby Discovery |
| `NEXUS-BASELINE-v1.0.md` | repository root | `rules/README.md` §"canonical sources", `D-1…D-3` | Android + iOS both in scope; six-layer precedence replacing `AGENTS.md` §0; describes email/OTP recovery (`BL-IDN-013/020`) vs guide no OTP, email stored hashed only |
| `NEXUS-RULES-v1.0.md` | `rules/` | `rules/README.md` (derived appendix / lookup only) | `R-IDN-011` email Recovery OTP (6 digits, 10-min TTL) and `R-IDN-012` `phone_verified` vs guide no OTP, no phone numbers, email hashed; `R-GIT-001` precedence uses the `AGENTS.md` order instead of the repository's `RD-026` order |
| `NEXUS-RULES-APPENDIX-MAP.md` | `rules/` | `rules/README.md`, `RD-026`, `RD-042` (`MAP-C17`) | Five-layer `RD-026` precedence vs `AGENTS.md` §0; `RD-037` six gate names vs guide G0–G8; `RD-027` holds ledger/points/vouchers/boosts/business posts/marketplace out of v1 vs guide Part 11 and Parts 03/04/07; Guest corpus model |
| `APPENDIX-REMEDIATION.md` | `rules/` | `rules/README.md` | `PROPOSED` draft remediation of the superseded appendix; references archived appendix content removed from the working tree |
| `REV5-RE-DERIVATION-DRAFT.md` | `rules/` | `RD-027`, §2 | Draft re-derivation; `RD-027` hold puts ledger out of v1 vs guide Part 11; Guest corpus flows |
| `NEXUS-RETENTION-MATRIX.md` | `docs/` | `RD-043` | `DC-10` report evidence vault 30 days + appeal 30 vs guide reports deleted after 12 months (03 §13; 08 §10.3); `DC-05` Location presence stored 30 days in PostGIS vs guide no coordinates / no `geometry` columns (03 §1.4; 08 §5) |

Result: **0 files kept, 8 removed.** No provenance copy in `docs/production-guide/` matches the guide set's facts without conflict.

Recovery if an owner decision later needs one of these files: they are intact in git history — original paths at commit `04ad6fd` (for example `git show 04ad6fd:rules/NEXUS-RULES-v1.0.md`), and flat copies under `docs/production-guide/` at commit `04f8012` (for example `git show 04f8012:docs/production-guide/NEXUS-RULES-v1.0.md`).
