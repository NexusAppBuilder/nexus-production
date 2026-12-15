# APPENDIX REMEDIATION — `rules/NEXUS-RULES-v1.0.md`, map v1.4, repo file state

**Document ID:** `APPENDIX-REMEDIATION-v1.0` · **Date:** 2026-12-15 · **Revised:** 2026-12-15 (review corrections C1–C9 applied) · **Status:** `PROPOSED` · **Author:** Engineering
**Basis:** review 2026-12-15 of map v1.3 (`06fae807…`, superseded) and appendix (`fe030b46…`, pre-pointer-fix); map v1.4 (`e064431d…`, committed `9340b03`); `NEXUS-BASELINE-v2.0.md` §1A @ `150b52a` (tag `v2.0-revB-partial`); archived `[O]-08`…`[O]-11` (`Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.1.md:74`, `RevC.2.md:72–75`)
**Authorization:** edits and commits listed in §2 were performed on explicit owner instruction (2026-12-15). No push was performed. No owner decision was created, promoted or dated by engineering (`GOV-04`, `GOV-P3`).

---

## 1. Appendix `NEXUS-RULES-v1.0.md` — the 13 edits the review requires

| # | Line | Current text (issue) | Required | Authority | State |
|---|---|---|---|---|---|
| 1 | 4, 417 | "Parent baseline: Revision 3" | point to the baseline of record (root Rev 4, `PROPOSED`; a corrected Rev 5 only after it is adopted) | baseline version | open |
| 2 | 15 | map pointer said `MAP-C01…C10` | `MAP-C01…C18` (map v1.4) | map v1.2+ | **applied** (line 15 now reads `MAP-C01…C18; map v1.4`) |
| 3 | 136 `R-IDN-005` | "Google/Apple only — no guest accounts" | corpus model: Google / Apple / Guest (Android: Google + Guest; iOS: Google + Apple + Guest; guest limits) | Identity corpus (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md`) | open |
| 4 | 142 `R-IDN-011` | email recovery OTP (6-digit / 10 min) | **remove** | `SEC-02`; owner statement 2026-12-15 (record pending; phone OTP/SMS already removed in corpus) | open |
| 5 | 143 `R-IDN-012` | `phone_verified` | remove phone-system remnant (corpus has no phone column) | Identity corpus | open |
| 6 | 353 `R-REL-001` | Android-only platform; iOS out of scope | Android + iOS, Global; Android ships first | `[O]-03` (`150b52a`) | open |
| 7 | 59 `R-GIT-001` | precedence: owner instruction > AGENTS.md > guide > repo > prototype | owner-stated order: owner written decision > owner corpus > program rules 00–06 > R2 technical proposals > code (record pending; map v1.4 §7.3) | owner statement 2026-12-15; `RULES.md` §3 (precedence text itself under program defect `BL-GAP-022`) | open |
| 8 | 391 `R-CHG-002` | "conflicts → baseline / AGENTS.md wins" | align with the file's own header ("canonical files win") and the owner order | MAP-C01 | open |
| 9 | §14 lines 324–345 + `R-PRF-001…015` | release targets "frozen" | `PROPOSED` / `PENDING` — numbers not approved (`C-04` / `O-14`); cross-check archived `[O]-10` (p95 300 ms, 99.5 %, RPO 5 min, RTO 60 min) before ratifying | MAP-C03, `PERF-02` | open |
| 10a | 109 `R-INV-10` | "one phone ↔ one account" | corpus: no phone column — one *device binding* per account (`device_bindings` PK, guide line 35: "ဖုန်း ၁ = binding ၁") | Identity corpus | open |
| 10b | 138 `R-IDN-007` | 30-day refresh | refresh TTL `PENDING` (`O-13`); reconcile archived `[O]-09` (session policy 15 m / 30 d / 90 d absolute) | Rev B `[Q]` | open |
| 11 | 402 conformance block | "no guest · Google/Apple only" | corpus guest model | Identity corpus | open |
| 12 | 269 `R-GIT-017` | cite `BL-*/R-*` | `GOV-08` — rule 01–06 governs each change | MAP-C12 | open |

**Recommendation — do not patch the appendix line by line.** It was written for `AGENTS.md` / Rev 3 and now conflicts with the corpus on identity, platform, performance state and precedence in ≥ 13 places. **Archive it as `[H]`** (move to `Baseline/[H]/`, keep its hash, add a banner "SUPERSEDED — historical extract, not normative") and regenerate an appendix from a corrected baseline after the corpus re-derivation. That is fewer edits, no silent contradictions, and complies with `REPO-14` (archive, never delete). Row 2 was applied because it was safe and already true of map v1.4.

---

## 2. Repo file state (as of 2026-12-15, after owner-authorized actions)

| Path | State | Action |
|---|---|---|
| root `NEXUS-RULES-APPENDIX-MAP.md` | **removed** (was untracked stale v1.3 copy `06fae807…`; no longer present) | done per owner instruction; `rules/` copy kept |
| `rules/NEXUS-RULES-APPENDIX-MAP.md` | tracked, **v1.4** (`e064431d…`), committed `9340b03` | no further action; §7 controls over §1–§6 |
| `Baseline/[H]/NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md` | Rev 5 draft (`fc013ded…`), **archived unadopted** `[H]` at `d46365f` (was untracked `rules/NEXUS-BASELINE-v1.0.md`; bytes unchanged, moved on owner instruction 2026-12-15) | not adopted; do not cite — wrong `[O]-05/-06/-07` mapping + non-existent `[O]-08` (OTP/SMS) + false corpus-readability claims; superseded by a corrected Rev 5 when issued |
| root `NEXUS-BASELINE-v1.0.md` | tracked Rev 4 (`2eff379d…`), `PROPOSED` — **not ratified**, §4/§8.1/§15.2 still pre-`[O]` | remains the baseline of record until a corrected Rev 5 is issued |
| `rules/NEXUS-RULES-v1.0.md` | tracked, modified — pointer line 15 → `MAP-C01…C18` / map v1.4 (row 2) | remaining rows of §1 open; recommend archive as `[H]` per §1 |
| `rules/APPENDIX-REMEDIATION.md` | this file, tracked (committed same day) | register only |

---

## 3. Owner decisions required to unblock (none can be assigned by engineering)

1. **OTP/SMS exclusion** — phone OTP/SMS removal is already corpus-grounded (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md` lines 3, 65–78); the owner-dated record + free ID is still needed for the ruling that **email-OTP recovery is also excluded entirely**. Allocated IDs run to `[O]-11` in the archive, so `[O]-08` is taken (Nearby Discovery) — use `[O]-12`+ or an `RD-` number — `GOV-02`, `GOV-04`, `GOV-P3`.
2. **Precedence** — record ID/date for the owner-stated order; then rewrite `00` + `RULES.md` §3 to match (and fix `BL-GAP-022`).
3. **Archived `[O]-08`…`[O]-11`** — confirm they are still in force and reconcile with `O-12`/`O-5`, `O-9`, `C-04`/`O-14`, `O-13`.
4. **Rev 5 path** — corrected Rev 5 issued only after 1–3; until then root Rev 4 is the baseline of record.
5. **Appendix** — archive (`[H]`) vs regenerate: recommend archive now, regenerate later.
6. **Layer-3 baseline file (`BL-GAP-021`)** — name the file (Rev B @ `150b52a`?) or declare the layer empty.
