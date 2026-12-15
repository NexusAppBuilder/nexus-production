# APPENDIX REMEDIATION — `rules/NEXUS-RULES-v1.0.md`, map v1.4, repo file state

**Document ID:** `APPENDIX-REMEDIATION-v1.0` · **Date:** 2026-12-15 · **Revised:** 2026-12-15 (review corrections C1–C9 applied; decision pointers aligned to `rules/OWNER-DECISIONS.md`, v1.5 map; post-ratification + `RD-043` alignment, map v1.7) · **Status:** `PROPOSED` · **Author:** Engineering
**Basis:** review 2026-12-15 of map v1.3 (`06fae807…`, superseded) and appendix (`fe030b46…`, pre-pointer-fix); map v1.4 (`e064431d…`, committed `9340b03`), current map v1.7; `NEXUS-BASELINE-v2.0.md` §1A @ `150b52a` (tag `v2.0-revB-partial`); archived `[O]-08`…`[O]-11` (`Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.1.md:74`, `RevC.2.md:72–75`)
**Authorization:** edits and commits listed in §2 were performed on explicit owner instruction (2026-12-15). No push was performed. No owner decision was created, promoted or dated by engineering (`GOV-04`, `GOV-P3`).

---

## 1. Appendix `NEXUS-RULES-v1.0.md` — the 13 edits the review requires

| # | Line | Current text (issue) | Required | Authority | State |
|---|---|---|---|---|---|
| 1 | 4, 417 | "Parent baseline: Revision 3" | point to the baseline of record (root Rev 4, `PROPOSED`; a corrected Rev 5 only after it is adopted) | baseline version | open |
| 2 | 15 | map pointer said `MAP-C01…C10` | `MAP-C01…C18` (map v1.4) | map v1.2+ | **applied** (line 15 now reads `MAP-C01…C18; map v1.4`) |
| 3 | 136 `R-IDN-005` | "Google/Apple only — no guest accounts" | corpus model: Google / Apple / Guest (Android: Google + Guest; iOS: Google + Apple + Guest; guest limits) | Identity corpus (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md`) | open |
| 4 | 142 `R-IDN-011` | email recovery OTP (6-digit / 10 min) | **remove** | `SEC-02`; `RD-028` (2026-12-15, `rules/OWNER-DECISIONS.md`) — email-OTP recovery excluded entirely with phone OTP/SMS (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:3,65–78`) | open (appendix action) |
| 5 | 143 `R-IDN-012` | `phone_verified` | remove phone-system remnant (corpus has no phone column) | Identity corpus | open |
| 6 | 353 `R-REL-001` | Android-only platform; iOS out of scope | Android + iOS, Global; Android ships first | `[O]-03` (`150b52a`) | open |
| 6 | 353 `R-REL-001` | Android-only platform; iOS out of scope | Android + iOS, Global; Android ships first | `[O]-03` (`150b52a`; confirmed by `RD-025`, 2026-12-15) | open (appendix action) |
| 7 | 59 `R-GIT-001` | precedence: owner instruction > AGENTS.md > guide > repo > prototype | owner-stated order: owner written decision > owner corpus > program rules 00–06 > R2 technical proposals > code | `RD-026` (2026-12-15, `rules/OWNER-DECISIONS.md`); `RULES.md` §3 and `00` already corrected (`BL-GAP-022` precedence part closed; `MAP-C17` preflight block closed by `RD-042`) | open (appendix action) |
| 8 | 391 `R-CHG-002` | "conflicts → baseline / AGENTS.md wins" | align with the file's own header ("canonical files win") and the owner order | MAP-C01 | open |
| 9 | §14 lines 324–345 + `R-PRF-001…015` | release targets "frozen" | owner targets are `[O]-10` (`RevC.2` §10A; copied forward by `RD-025`, 2026-12-15) — targets are not measurements (`PERF-02`, `PERF-15`); no PASS without an artifact | `[O]-10` / `RD-025`, `PERF-02`, `PERF-15` | open (appendix action) |
| 10a | 109 `R-INV-10` | "one phone ↔ one account" | corpus: no phone column — one *device binding* per account (`device_bindings` PK, guide line 35: "ဖုန်း ၁ = binding ၁") | Identity corpus | open |
| 10b | 138 `R-IDN-007` | 30-day refresh | closed by `[O]-09` (`RevC.2` §1A; copied forward by `RD-025`, 2026-12-15): access 15 min / refresh 30 d / idle 30 d / absolute 90 d + single-use rotation (`[P]` EdDSA/opaque fields not approved) | `[O]-09` / `RD-025` | open (appendix action) |
| 11 | 402 conformance block | "no guest · Google/Apple only" | corpus guest model | Identity corpus | open |
| 12 | 269 `R-GIT-017` | cite `BL-*/R-*` | `GOV-08` — rule 01–06 governs each change | MAP-C12 | open |

**Recommendation — do not patch the appendix line by line.** It was written for `AGENTS.md` / Rev 3 and now conflicts with the corpus on identity, platform, performance state and precedence in ≥ 13 places. **Archive it as `[H]`** (move to `Baseline/[H]/`, keep its hash, add a banner "SUPERSEDED — historical extract, not normative") and regenerate an appendix from a corrected baseline after the corpus re-derivation. That is fewer edits, no silent contradictions, and complies with `REPO-14` (archive, never delete). Row 2 was applied because it was safe and already true of map v1.4.

---

## 2. Repo file state (as of 2026-12-15, after owner-authorized actions)

| Path | State | Action |
|---|---|---|
| root `NEXUS-RULES-APPENDIX-MAP.md` | **removed** (was untracked stale v1.3 copy `06fae807…`; no longer present) | done per owner instruction; `rules/` copy kept |
| `rules/OWNER-DECISIONS.md` | tracked, new (v3, `RD-025`…`RD-043`, 2026-12-15) — non-archived owner decisions register (`GOV-02`) | register only; remaining open items in §2 |
| `rules/NEXUS-RULES-APPENDIX-MAP.md` | tracked, **v1.7** — five-layer precedence + post-register alignment (§8) and §2 open-items review (§9), §10 current controlling state (`RD-043`, ratification) | §10 controls where §8/§7/§9 are stale |
| `Baseline/[H]/NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md` | Rev 5 draft (`fc013ded…`), **archived unadopted** `[H]` at `d46365f` (was untracked `rules/NEXUS-BASELINE-v1.0.md`; bytes unchanged, moved on owner instruction 2026-12-15) | not adopted; do not cite — wrong `[O]-05/-06/-07` mapping + non-existent `[O]-08` (OTP/SMS) + false corpus-readability claims; superseded by a corrected Rev 5 when issued |
| root `NEXUS-BASELINE-v1.0.md` | tracked Rev 4 (`2eff379d…`), `PROPOSED` — **not ratified**, §4/§8.1/§15.2 still pre-`[O]` | remains the baseline of record until a corrected Rev 5 is issued; `RD-027` holds Rev 4 §6 out of v1 |
| `rules/RULES.md` | tracked, **v0.5**, `APPROVED` (Owner-ratified 2026-12-15) — §3 precedence fixed (`RD-026`), layer-3 empty (`RD-041`); §9 decision pointers aligned (`[O]-01`, `[O]-03`, `[O]-10`, `RD-027`, `RD-040`) | canonical |
| `rules/00-program-index.md` | tracked, **v0.4**, `APPROVED` (Owner-ratified 2026-12-15) — precedence fixed; gate names ratified (`RD-037`); preflight block aligned to `RULES.md` §5 (`RD-042`, `MAP-C17` closed) | canonical |
| `rules/01-project-governance.md` · `05-testing-release.md` · `06-repository-protection.md` | tracked, `01` **v0.1** · `05` **v0.1** · `06` **v0.1**, `APPROVED` (Owner-ratified 2026-12-15, rule text unchanged) | canonical |
| `rules/02-architecture.md` · `03-performance-engineering.md` · `04-security-privacy.md` | tracked, `02` **v0.2** · `03` **v0.2** · `04` **v0.3**, `APPROVED` (Owner-ratified 2026-12-15) — §9 source pointers closed (`C-01`→`[O]-01`; `C-04`→`[O]-10`; `C-06`→`[O]-04`/`[O]-05`; App Attest provider approved `RD-030`) | canonical |
| `rules/SHA256SUMS` | regenerated after Owner ratification; `sha256sum -c` 8/8 OK | covers the eight canonical files |
| `rules/NEXUS-RULES-v1.0.md` | tracked, modified — pointer line 15 → `MAP-C01…C18` / map v1.4 (row 2) | remaining rows of §1 open; recommend archive as `[H]` per §1 |
| `rules/APPENDIX-REMEDIATION.md` | this file, tracked (committed same day) | register only |

---

## 3. Owner decisions required to unblock (none can be assigned by engineering)

1. **OTP/SMS exclusion** — **resolved** `RD-028` (2026-12-15, `rules/OWNER-DECISIONS.md`): email-OTP recovery excluded entirely together with phone OTP/SMS; `SEC-02` stands. Phone OTP/SMS removal is corpus-grounded (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md` lines 3, 65–78).
2. **Precedence** — **resolved** `RD-026` (2026-12-15): five-layer order recorded; `00` and `RULES.md` §3 corrected; `BL-GAP-022` precedence part closed. `MAP-C17` (preflight block) **resolved** `RD-042`: `00` v0.4 preflight aligned to `RULES.md` §5.
3. **Archived `[O]-08`…`[O]-11`** — **confirmed** by `RD-025` (2026-12-15): copied forward into `rules/OWNER-DECISIONS.md`; archived `RevC.2` stays `[H]`.
4. **Rev 5 path** — corrected Rev 5 issued only after remaining items in `rules/OWNER-DECISIONS.md` §2 are ruled on (and scope ruling `RD-027` applied — Rev 4 §6 held out of v1); until then root Rev 4 is the baseline of record (`PROPOSED`).
5. **Appendix** — archive (`[H]`) vs regenerate: recommend archive now, regenerate later.
6. **Layer-3 baseline file (`BL-GAP-021`)** — **resolved** `RD-041` (2026-12-15): the layer-3 slot is declared empty; `RD-026` removed `NEXUS baseline v2.0` from precedence.
7. **Remaining open `[Q]`/`[GAP]` items** — ruled on 2026-12-15 (`RD-030`…`RD-043`): App Attest provider (`RD-030`), Location §8 residuals (`RD-031`…`RD-035`), max 10 sessions (`RD-036`), gate names (`RD-037`), `O-1` Premium restore (`RD-038`), `O-3`/`D-12` cooldown (`RD-039`), `O-10` iOS sequencing (`RD-040`), and retention/deletion matrix periods (`RD-043`: T0+30 purge, backup ≤T0+35, `FIN-01`/`LEG-06`, no 3-year tier; resolves `O-2`/`O-4` periods — 3-year tier must not be built pending written legal opinion; `08-SECURITY-PRIVACY.md` is not tracked in this repo, its quoted text carried as recorded). Still open (see `rules/OWNER-DECISIONS.md` §2): store payments (`RD-021`/`[O]-07`), tests T-21…T-35 `[GAP]`, `O-11` `applicationId` `PENDING` (owner confirmed keep pending), Legal `O-17`/`LEG-01`–`LEG-03` `PENDING` counsel, Consolidated §9 `O-*`, F-1 design `D-1…D-3`, Location doc `:139` `phone(hash)` annotation request; appendix archive `[H]` / regenerate; corrected Rev 5.
